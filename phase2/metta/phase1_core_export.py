"""Export Phase 1 proofs that use Lean's own logic (grind, duper, ...) to MeTTa.

phase1_export.py handles the 55 proofs that use only the library. The other
822 also use constants from Lean itself (Eq, Eq.mp, propext, And, Or,
Exists, Classical.byContradiction, grind's and Duper's lemmas) and the Bridge
lemmas. For each such proof this writes phase1_core/<goal>.metta with

  (P1Decl k (Ax name type))            k = position, dependencies first
  (P1Decl k (Def name body type))
  (P1Decl k (Thm name proof type))
  (P1Struct name ctor nparams)        for projections (And.left = proj And 0)
  (P1Proof goal term)

Every constant outside the library is written L.<Lean name>, at the
universe levels it is used at: Eq at level 1 is L.Eq@1, with its type
instantiated, so the MeTTa kernel needs no universe variables (the proofs
themselves have none: all their levels are concrete). Sorts above Type are
Sort_k.

What is checked and what is assumed:
  - Lean core theorems (Eq.symm, propext, grind's lemmas ...): assumed, as
    axioms with their statements (Ax); inductive types, constructors and
    recursors likewise.
  - Lean core definitions (Not, id, Eq.mpr ...): their bodies are given and
    checked, so they unfold.
  - The Bridge lemmas, the Phase 1 prelude and Lean's auxiliary lemmas made
    for the proof: checked, with their proofs (Thm).
  - The proof itself: checked against the library's own statement of the
    theorem (check_phase1_core.metta).

    python3 phase1_core_export.py [--only goal,goal] [--jobs 4]
"""
import argparse
import json
import os
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from phase1_profile import LEAN, ROOT, DUPER_PATH, load_statements, patched_sexpr  # noqa: E402

OUT = os.path.join(HERE, "phase1_core")

EXPORT = r'''
namespace SexprL
open Lean Meta Elab

/-- A declaration of the Megalodon library itself (written by its own name). -/
def isLib (env : Environment) (n : Name) : Bool :=
  (`Megalodon).isPrefixOf n && match env.getModuleIdxFor? n with
    | some i => env.header.moduleNames[i.toNat]! == `MegLib
    | none => false

/-- Checked (proofs given) rather than assumed: the Bridge lemmas, the
prelude, and this file's own declarations (Lean's auxiliary lemmas). -/
def isChecked (env : Environment) (n : Name) : Bool :=
  (`Megalodon).isPrefixOf n || (env.getModuleIdxFor? n).isNone

def lvl (l : Level) : MetaM Nat := do
  match l.normalize.toNat with
  | some k => pure k
  | none => throwError "SexprL: universe {l} is not a number"

def clean (s : String) : String :=
  s.map fun c => if c == '(' || c == ')' || c == ' ' || c == '"' || c == ';' || c == '\n' then '_' else c

def instName (n : Name) (ls : List Nat) : String :=
  ls.foldl (fun s k => s ++ "@" ++ toString k) ("L." ++ clean (n.toString (escape := false)))

abbrev W := StateT (Array (Name × List Nat)) MetaM

partial def goL (e : Expr) (bs : Array String) : W String := do
  let env ← getEnv
  match e with
  | .bvar i => return bs[bs.size - 1 - i]!
  | .fvar _ => throwError "SexprL: free variable"
  | .mvar _ => throwError "SexprL: metavariable"
  | .const c us =>
    if isLib env c then
      unless us.isEmpty do throwError "SexprL: universe levels on library constant {c}"
      liftM (Sexpr.strictSym c)
    else
      let ls ← us.mapM fun l => (lvl l : MetaM Nat)
      modify (·.push (c, ls))
      return instName c ls
  | .sort l =>
    let k ← (lvl l : MetaM Nat)
    return if k == 0 then "Prop" else if k == 1 then "meg_Type" else s!"Sort_{k}"
  | .lit (.natVal n) =>
    -- a numeral is a constant of type Nat: L._natlit@n
    modify (·.push (`_natlit, [n]))
    return instName `_natlit [n]
  | .lit (.strVal str) =>
    -- a string is a constant of type String, named by its hash: only its
    -- type matters to the checker
    let h := str.hash.toNat
    modify (·.push (`_strlit, [h]))
    return instName `_strlit [h]
  | .mdata _ b => goL b bs
  | .proj s i b =>
    let some (.inductInfo iv) := env.find? s | throwError "SexprL: projection on {s}"
    -- a structure with universe levels (Subtype, Trans) is exported at the
    -- levels its type is used at; the kernel finds that instance from the
    -- type of the projected term, so only a level-free one is a dependency
    if iv.levelParams.isEmpty then modify (·.push (s, []))
    return s!"(proj {instName s []} {i} {← goL b bs})"
  | .letE _ t v b _ =>
    let x := s!"_b{bs.size}"
    return s!"(letin ({x} {← goL t bs} {← goL v bs}) {← goL b (bs.push x)})"
  | .app .. =>
    let args ← e.getAppArgs.mapM (goL · bs)
    return s!"({← goL e.getAppFn bs} {" ".intercalate args.toList})"
  | .forallE _ t b _ =>
    if b.hasLooseBVar 0 then
      let v := s!"_b{bs.size}"
      return s!"(∀ ({v} {← goL t bs}) {← goL b (bs.push v)})"
    else
      return s!"(→ {← goL t bs} {← goL b (bs.push "_")})"
  | .lam _ t b _ =>
    let v := s!"_b{bs.size}"
    return s!"(λ ({v} {← goL t bs}) {← goL b (bs.push v)})"

def write (e : Expr) : MetaM (String × Array (Name × List Nat)) := (goL e #[]).run #[]

/-- The proof of a theorem, then every declaration outside the library it
depends on, dependencies first. -/
elab "#export_p1 " id:ident : command => Elab.Command.liftTermElabM do
  let env ← getEnv
  let some (.thmInfo t) := env.find? id.getId | throwError "not a theorem"
  let (val, deps) ← write t.value
  -- depth-first, post-order: a declaration after everything it mentions
  let mut done : Std.HashSet String := {}
  let mut busy : Std.HashSet String := {}
  let mut ready : Std.HashMap String (String × Array (Name × List Nat)) := {}
  let mut stack : Array (Name × List Nat) := deps.reverse
  let mut k := 0
  while !stack.isEmpty do
    let (n, ls) := stack.back!
    let key := instName n ls
    if done.contains key then stack := stack.pop; continue
    if n == `_strlit then
      if !done.contains (instName `String []) then stack := stack.push (`String, []); continue
      stack := stack.pop
      IO.println s!"(P1Decl {k} (Ax {key} {instName `String []}))"
      k := k + 1
      done := done.insert key
      continue
    if n == `_natlit then
      -- after Nat itself
      if !done.contains (instName `Nat []) then stack := stack.push (`Nat, []); continue
      stack := stack.pop
      IO.println s!"(P1Decl {k} (Ax {key} {instName `Nat []}))"
      k := k + 1
      done := done.insert key
      continue
    let some c := env.find? n | throwError "unknown {n}"
    let us := ls.map Level.ofNat
    unless c.levelParams.length == us.length do throwError "SexprL: levels of {n}"
    if !busy.contains key then
      busy := busy.insert key
      let ty := c.instantiateTypeLevelParams us
      let (tyS, d1) ← write ty
      -- bodies read directly: ConstantInfo.value? leaves theorems out here
      let body : Option Expr := match c with
        | .defnInfo d => some (d.value.instantiateLevelParams c.levelParams us)
        | .thmInfo t => if isChecked env n then some (t.value.instantiateLevelParams c.levelParams us) else none
        | _ => none
      let (rec_, d2) ← match body with
        | some v =>
          let (vS, d2) ← write v
          let kind := if c matches .defnInfo _ then "Def" else "Thm"
          pure (s!"({kind} {key} {vS} {tyS})", d2)
        | none => pure (s!"(Ax {key} {tyS})", #[])
      -- a structure: its constructor too, for projections
      let mut extra : Array (Name × List Nat) := #[]
      let mut rec2 := rec_
      let mut ruleDeps : Array (Name × List Nat) := #[]
      -- a recursor: how it computes on each constructor (iota reduction),
      --   (P1Rec rec nparams nmotives nminors nindices)
      --   (P1RecRule rec ctor nfields rhs)   ctor without levels
      if let .recInfo rv := c then
        rec2 := rec2 ++ s!"\n(P1Rec {key} {rv.numParams} {rv.numMotives} {rv.numMinors} {rv.numIndices})"
        for rl in rv.rules do
          let rhs := rl.rhs.instantiateLevelParams c.levelParams us
          let (rS, dr) ← write rhs
          ruleDeps := ruleDeps ++ dr
          rec2 := rec2 ++ s!"\n(P1RecRule {key} {instName rl.ctor []} {rl.nfields} {rS})"
      if let .inductInfo iv := c then
        if isStructure env n && iv.ctors.length == 1 then
          let ctor := iv.ctors.head!
          extra := #[(ctor, ls)]
          rec2 := rec2 ++ s!"\n(P1Struct {key} {instName ctor ls} {iv.numParams})"
      ready := ready.insert key (rec2, extra ++ ruleDeps)
      for d in (d1 ++ d2).reverse do
        if !done.contains (instName d.1 d.2) && !busy.contains (instName d.1 d.2) then
          stack := stack.push d
    else
      stack := stack.pop
      let (rec_, after) := ready[key]!
      let lines := rec_.splitOn "\n"
      IO.println s!"(P1Decl {k} {lines.head!})"
      for l in lines.tail do IO.println l
      k := k + 1
      done := done.insert key
      -- a structure's constructor comes after the structure (its type names it)
      for d in after do
        if !done.contains (instName d.1 d.2) then stack := stack.push d
  IO.println s!"(P1Proof {Sexpr.sym id.getId} {val})"
  IO.println "P1END"

end SexprL
'''


def lean_file(r, sig):
    imports = "import Lean\nimport Bridge\n" + ("import Duper\n" if r["duper"] else "")
    parts = [imports + patched_sexpr(), EXPORT,
             "set_option Elab.async false", "set_option maxRecDepth 8000",
             f"set_option maxHeartbeats {r.get('heartbeats') or (1000000 if r['duper'] else 200000)}",
             "set_option linter.unusedVariables false"]
    if r["prelude"]:
        parts.append(f"namespace Megalodon\n{r['prelude'].rstrip()}\nend Megalodon")
    body = "".join(f"  {ln}\n" for ln in r["script"].strip().splitlines())
    parts.append(f"namespace Megalodon\ntheorem p1__{r['goal']}{sig} := by\n{body}end Megalodon")
    parts.append(f"#export_p1 Megalodon.p1__{r['goal']}")
    return "\n".join(parts) + "\n"


def export(r, sigs):
    path_out = os.path.join(OUT, f"{r['goal']}.metta")
    with tempfile.TemporaryDirectory() as d:
        path = os.path.join(d, "p.lean")
        open(path, "w").write(lean_file(r, sigs[r["goal"]]))
        env = {**os.environ, "LEAN_PATH": os.path.join(ROOT, "lib") + (DUPER_PATH if r["duper"] else "")}
        try:
            p = subprocess.run([LEAN, path], capture_output=True, text=True, timeout=900, env=env)
        except subprocess.TimeoutExpired:
            return r["goal"], "timeout"
    out = p.stdout
    if "P1END" not in out:
        err = [l for l in (out + p.stderr).splitlines() if "error" in l or "SexprL" in l]
        return r["goal"], ("error: " + " | ".join(err[:2]))[:300]
    body = out[out.index("(P1Decl") if "(P1Decl" in out else out.index("(P1Proof"):out.index("P1END")]
    # the proof's own name: p1__goal -> goal
    body = body.replace(f"(P1Proof p1__{r['goal']} ", f"(P1Proof {r['goal']} ")
    with open(path_out, "w") as f:
        f.write(f";; Phase 1 proof of {r['goal']} with the Lean declarations it uses "
                f"(phase1_core_export.py)\n" + body)
    return r["goal"], "ok"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", default="")
    ap.add_argument("--jobs", type=int, default=4)
    a = ap.parse_args()
    prof = {json.loads(l)["goal"]: json.loads(l) for l in open(os.path.join(HERE, "results", "phase1_profile.jsonl"))}
    rows = [r for r in map(json.loads, open(os.path.join(ROOT, "results", "proof_bundle.jsonl")))
            if prof.get(r["goal"], {}).get("foreign")]
    if a.only:
        keep = set(a.only.split(","))
        rows = [r for r in rows if r["goal"] in keep]
    os.makedirs(OUT, exist_ok=True)
    sigs = load_statements()
    log = os.path.join(HERE, "results", "phase1_core_export.jsonl")
    with ThreadPoolExecutor(a.jobs) as ex, open(log, "a") as f:
        for goal, status in ex.map(lambda r: export(r, sigs), rows):
            f.write(json.dumps({"goal": goal, "export": status}) + "\n")
            f.flush()
            print(f"{goal}: {status}", flush=True)


if __name__ == "__main__":
    main()
