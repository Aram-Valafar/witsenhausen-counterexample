import AnchorStageH

/-! Automatic discharge of premise fields by elementary tactics.

For every hypothesis of `global_certificate` the command below walks the
premise tree: project `Prop` structures (split by their constructor),
conjunctions, universally quantified statements (introduced) and project
`Prop` definitions (unfolded). At each leaf it unfolds project definitions
in the goal and hypotheses and tries `norm_num`, then `linarith`.

A premise *field* whose whole subtree closes this way becomes a theorem
`Witsenhausen.Anchor.Discharge.Auto.<path>` whose type is exactly the field
type. The kernel checks each proof; nothing is trusted from the search.
Fields that depend on the supplied data tables are skipped. -/

open Lean Meta Elab Tactic Term Command

namespace Witsenhausen.Anchor.Discharge.Auto

def projectModule (m : Name) : Bool :=
    m.toString.startsWith "Anchor" || (`LinkA).isPrefixOf m ||
        #[`ParameterBounds, `Contact, `CenterChain, `TailComparison, `Audit].contains m

def inProject (env : Environment) (n : Name) : Bool :=
    match env.getModuleIdxFor? n with
    | some i => projectModule env.header.moduleNames[i.toNat]!
    | none => false

/-- Definitions worth unfolding at a leaf: project definitions, excluding
recursive ones and the Gaussian kernels, which `norm_num` cannot use. -/
def unfoldable (env : Environment) (n : Name) : Bool :=
    inProject env n && match env.find? n with
        | some (.defnInfo d) => !(d.value.getUsedConstants.contains n) &&
            !(n.toString.endsWith "match_1")
        | _ => false

/-- Unfold project definitions and reduce projections of constructors. -/
def expand (e : Expr) : MetaM Expr := do
    let env ← getEnv
    let e ← deltaExpand e (unfoldable env)
    Meta.transform e (post := fun t => do
        let t := t.headBeta
        match ← reduceProj? t with
        | some r => return .visit r
        | none => return .done t)

def leafTactic : TacticM Unit := do
    evalTactic (← `(tactic| first
        | norm_num
        | linarith
        | (norm_num at *; linarith)
        | (norm_num at *; nlinarith)))

/-- Try to close a leaf goal. Leaves the state unchanged on failure. -/
def closeLeaf (g : MVarId) : TermElabM Bool := do
    let s ← saveState
    let ok ← tryCatchRuntimeEx (do
        let g ← g.revertAll
        let t ← expand (← instantiateMVars (← g.getType))
        let g ← g.replaceTargetDefEq t
        let (_, g) ← g.intros
        let rest ← withCurrHeartbeats <|
            withTheReader Core.Context ({· with maxHeartbeats := 100000 * 1000}) <|
                Tactic.run g leafTactic
        pure rest.isEmpty) (fun _ => pure false)
    unless ok do s.restore
    return ok

/-- Close a goal by splitting structure; true when every part closed. -/
partial def solve (g : MVarId) (depth : Nat := 0) : TermElabM Bool := do
    if depth > 40 then return false
    let env ← getEnv
    let (_, g) ← g.intros
    let t ← whnfR (← instantiateMVars (← g.getType))
    if t.isAppOfArity ``And 2 then
        let gs ← g.apply (mkConst ``And.intro)
        return ← gs.allM (solve · (depth+1))
    match t.getAppFn with
    | .const c lvls =>
        if inProject env c && isStructure env c && (← isProp t) then
            let ctor := getStructureCtor env c
            let gs ← g.apply (mkAppN (mkConst ctor.name lvls) t.getAppArgs)
            return ← gs.allM (solve · (depth+1))
        if inProject env c then
            if let some u ← unfoldDefinition? t then
                if ← isProp u then
                    return ← solve (← g.replaceTargetDefEq u) (depth+1)
        closeLeaf g
    | _ => closeLeaf g

structure Report where
    proved : Array (Name × Nat) := #[]
    failed : Array String := #[]

/-- Fields of a `Prop` structure type, with their instantiated types. -/
partial def fieldsOf (T : Expr) : MetaM (Option (Array (Name × Expr))) := do
    let env ← getEnv
    let T ← whnfR T
    -- `inventory.tsv` names the halves of a conjunction `l` and `r`.
    if let some (a, b) := T.and? then return some #[(`l, a), (`r, b)]
    let .const c lvls := T.getAppFn | return none
    unless inProject env c do return none
    unless isStructure env c do
        let some u ← unfoldDefinition? T | return none
        return ← fieldsOf u
    let mut out := #[]
    for f in getStructureFields env c do
        let some proj := getProjFnForField? env c f | continue
        let ty ← withLocalDeclD `self T fun self => do
            let fty ← inferType (mkApp (mkAppN (mkConst proj lvls) T.getAppArgs) self)
            if fty.containsFVar self.fvarId! then return none
            return some fty
        if let some ty := ty then out := out.push (f, ty)
    return some out

/-- Walk structure fields; prove maximal closed fields and add theorems. -/
partial def visit (data : Array Expr) (path : Name) (T : Expr) (r : IO.Ref Report) :
        TermElabM Unit := do
    if data.any (fun d => T.containsFVar d.fvarId!) then
        -- Depends on supplied tables: descend only into data-free fields.
        if let some fs ← fieldsOf T then
            for (f, ty) in fs do visit data (path ++ f) ty r
        return
    -- `T` is closed here; an empty context keeps the telescope's variables out of the proof.
    let g ← withLCtx {} {} (mkFreshExprMVar T)
    let s ← saveState
    if ← solve g.mvarId! then
        let value ← instantiateMVars g
        if !value.hasMVar && !value.hasFVar then
            let name := `Witsenhausen.Anchor.Discharge.Auto ++ path
            addDecl (.thmDecl { name, levelParams := [], type := T, value })
            r.modify fun x => { x with proved := x.proved.push (name, 1) }
            return
    s.restore
    match ← fieldsOf T with
    | some fs => for (f, ty) in fs do visit data (path ++ f) ty r
    | none => r.modify fun x => { x with failed := x.failed.push path.toString }

set_option maxHeartbeats 0 in
run_cmd liftTermElabM do
    let info ← getConstInfo ``Witsenhausen.Anchor.global_certificate
    let r ← IO.mkRef ({} : Report)
    forallTelescope info.type fun args _ => do
        let mut data := #[]
        for x in args do
            unless ← isProp (← inferType x) do data := data.push x
        for x in args do
            let ty ← inferType x
            if ← isProp ty then
                let stage := ty.getAppFn.constName?.getD `input
                visit data (.mkSimple stage.lastComponentAsString) ty r
    let rep ← r.get
    logInfo m!"Proved {rep.proved.size} premise fields automatically:\n{
        "\n".intercalate (rep.proved.toList.map (·.1.toString))}"

end Witsenhausen.Anchor.Discharge.Auto
