import AnchorStageH

/-! Premise inventory for `Witsenhausen.Anchor.global_certificate`.

Run with `lake env lean discharge/Inventory.lean` from the build workspace.
Walks every hypothesis of the final theorem through project structures,
project `Prop` definitions, conjunctions and binders, down to leaves, and
classifies each leaf:

* `closed`     no supplied data, no transcendental or measure-theoretic
               constant, no real binder: rational arithmetic.
* `scalar`     no data, no real binder, but transcendental constants
               (exp, integrals, pi, ...): needs certified bounds.
* `uniform`    no data, quantifies over real numbers: an analytic lemma
               or a uniform bound needing subdivision.
* `table`      mentions supplied data only through rational arithmetic.
* `table+`     mentions supplied data together with transcendental
               constants or real binders.

Leaves that assert an equation are also marked `eq`. The script writes the compact inventory.tsv
and untruncated guarded propositions.tsv in the build directory. -/

open Lean Meta Elab Command

namespace Discharge.Inventory

def projectModule (m : Name) : Bool :=
    m.toString.startsWith "Anchor" || (`LinkA).isPrefixOf m ||
        #[`ParameterBounds, `Contact, `CenterChain, `TailComparison, `Audit].contains m

def inProject (env : Environment) (n : Name) : Bool :=
    match env.getModuleIdxFor? n with
    | some i => projectModule env.header.moduleNames[i.toNat]!
    | none => false

/-- Foreign constants that make a statement transcendental or analytic. -/
def analyticHeads : List Name :=
    [`Real.exp, `Real.log, `Real.sqrt, `Real.pi, `Real.cos, `Real.sin, `Real.tan,
     `Real.arctan, `Real.cosh, `Real.sinh, `Real.tanh, `Real.rpow, `Real.Gamma,
     `MeasureTheory.integral, `MeasureTheory.lintegral, `MeasureTheory.Measure.real,
     `MeasureTheory.Measure.restrict, `ProbabilityTheory.gaussianReal,
     `ProbabilityTheory.gaussianPDFReal, `iSup, `iInf, `sSup, `sInf, `deriv,
     `HasDerivAt, `Filter.Tendsto, `tsum, `Real.cos, `Complex.exp]

structure Leaf where
    stage : String
    path : String
    binders : String
    flags : List String
    kind : String
    size : Nat
    text : String
    proposition : String

abbrev M := StateRefT (Std.HashMap Name (List Name)) MetaM

/-- Transcendental heads reachable from a constant through project definitions. -/
partial def headsOf (n : Name) : M (List Name) := do
    if let some r := (← get).get? n then return r
    let env ← getEnv
    if !inProject env n then
        let r := if analyticHeads.contains n then [n] else []
        modify (·.insert n r)
        return r
    modify (·.insert n [])  -- cycle guard
    let some info := env.find? n | return []
    let consts := match info with
        | .defnInfo d => d.value.getUsedConstants ++ d.type.getUsedConstants
        | .inductInfo i => i.type.getUsedConstants ++
            (i.ctors.toArray.filterMap fun c => (env.find? c).map ConstantInfo.type).flatMap
                Expr.getUsedConstants
        | .ctorInfo c => c.type.getUsedConstants
        | .opaqueInfo o => o.value.getUsedConstants
        | _ => #[]
    let mut acc : List Name := []
    for c in consts do
        if c == n then continue
        for h in ← headsOf c do
            unless acc.contains h do acc := h :: acc
    modify (·.insert n acc)
    return acc

def exprHeads (e : Expr) : M (List Name) := do
    let mut acc : List Name := []
    for c in e.getUsedConstants do
        for h in ← headsOf c do
            unless acc.contains h do acc := h :: acc
    return acc

def realBinder (e : Expr) : Bool :=
    (e.find? fun t => match t with
        | .forallE _ ty _ _ => ty.isConstOf ``Real
        | .lam _ ty _ _ => ty.isConstOf ``Real
        | _ => false).isSome

/-- A universal quantifier over the reals anywhere in the statement. -/
def forallReal (e : Expr) : Bool :=
    (e.find? fun t => match t with
        | .forallE _ ty _ _ => ty.isConstOf ``Real
        | _ => false).isSome

def binderName (ty : Expr) : MetaM String := do
    if ty.isConstOf ``Real then return "ℝ"
    if ty.isConstOf ``Nat then return "ℕ"
    if ty.isConstOf ``Int then return "ℤ"
    if ← isProp ty then return ""
    match ty.getAppFn.constName? with
    | some n => return n.lastComponentAsString
    | none => return "?"

partial def walk (data : Array Expr) (stage path binders : String) (depth : Nat)
        (T : Expr) (out : IO.Ref (Array Leaf)) (hypData : Bool := false)
        (locals : Array Expr := #[]) : M Unit := do
    let env ← getEnv
    let T ← instantiateMVars T
    let T' ← whnfR T
    let leaf : M Unit := do
        let heads ← exprHeads T'
        let usesData := hypData || data.any fun d => T'.containsFVar d.fvarId!
        let realQ := forallReal T' || (binders.splitOn "ℝ").length > 1
        let witness := realBinder T'
        let kind :=
            if usesData then
                if heads.isEmpty && !realQ && !witness then "table" else "table+"
            else if realQ then "uniform"
            else if heads.isEmpty && !witness then "closed" else "scalar"
        let isEq := T'.isAppOfArity ``Eq 3
        let flags := (if isEq then ["eq"] else []) ++ (if witness && !realQ then ["∃ℝ"] else []) ++
            heads.map (·.toString)
        let text := toString (← ppExpr T')
        let text := (text.replace "\n" " ").replace "\t" " "
        let text := if text.length > 220 then text.take 220 ++ "…" else text
        -- Rebind implication hypotheses as well as parameters at each leaf.
        let full ← mkForallFVars locals T'
        let proposition ← withOptions (fun o =>
                o.setBool `pp.funBinderTypes true |>.setBool `pp.piBinderTypes true
                |>.setBool `pp.proofs true |>.setNat `pp.maxSteps 1000000) do
            return ((toString (← ppExpr full)).replace "\n" " ").replace "\t" " "
        out.modify (·.push ⟨stage, path, binders, flags, kind, T'.approxDepth.toNat,
            text, proposition⟩)
    if depth > 60 then return ← leaf
    if T'.isAppOfArity ``And 2 then
        walk data stage (path ++ ".l") binders (depth+1) T'.appFn!.appArg! out hypData locals
        walk data stage (path ++ ".r") binders (depth+1) T'.appArg! out hypData locals
        return
    if T'.isForall then
        forallTelescope T' fun xs body => do
            let mut bs := binders
            let mut hd := hypData
            for x in xs do
                let ty ← inferType x
                if data.any (fun d => ty.containsFVar d.fvarId!) then hd := true
                let b ← binderName ty
                unless b.isEmpty do bs := bs ++ (if bs.isEmpty then "" else ",") ++ b
            walk data stage (path ++ "/∀") bs (depth+1) body out hd (locals ++ xs)
        return
    match T'.getAppFn with
    | .const c lvls =>
        if inProject env c && isStructure env c then
            let fields := getStructureFields env c
            withLocalDeclD `self T' fun self => do
                for f in fields do
                    let some proj := getProjFnForField? env c f | continue
                    let fty ← inferType (mkApp (mkAppN (mkConst proj lvls) T'.getAppArgs) self)
                    walk data stage (path ++ "." ++ f.toString) binders (depth+1) fty out hypData locals
            return
        if inProject env c then
            if let some u ← unfoldDefinition? T' then
                if ← isProp u then
                    return ← walk data stage path binders (depth+1) u out hypData locals
        leaf
    | _ => leaf

run_cmd liftTermElabM do
    let info ← getConstInfo ``Witsenhausen.Anchor.global_certificate
    let out ← IO.mkRef (#[] : Array Leaf)
    forallTelescope info.type fun args _ => do
        let mut data := #[]
        for x in args do
            unless ← isProp (← inferType x) do data := data.push x
        let go : M Unit := do
            for x in args do
                let ty ← inferType x
                if ← isProp ty then
                    let stage := (ty.getAppFn.constName?.getD `input).lastComponentAsString
                    walk data stage stage "" 0 ty out
        go.run' {}
    let leaves ← out.get
    let header := "stage\tkind\tbinders\tflags\tpath\tstatement"
    let rows := leaves.toList.map fun l =>
        s!"{l.stage}\t{l.kind}\t{l.binders}\t{",".intercalate l.flags}\t{l.path}\t{l.text}"
    IO.FS.writeFile "inventory.tsv" ("\n".intercalate (header :: rows) ++ "\n")
    let props := leaves.toList.map fun l => s!"{l.path}\t{l.proposition}"
    IO.FS.writeFile "propositions.tsv" ("\n".intercalate ("path\tstatement" :: props) ++ "\n")
    let stages := (leaves.map (·.stage)).toList.eraseDups
    let kinds := ["closed", "scalar", "uniform", "table", "table+"]
    let mut summary := s!"{leaves.size} leaves\n"
    for s in stages do
        let ls := leaves.filter (·.stage == s)
        let counts := kinds.map fun k => s!"{k} {(ls.filter (·.kind == k)).size}"
        summary := summary ++ s!"{s}: {ls.size} ({", ".intercalate counts})\n"
    logInfo summary

end Discharge.Inventory
