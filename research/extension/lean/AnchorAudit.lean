import AnchorStageH
import AnchorValue
import AnchorCalibrated
import LinkA
import Lean.Util.CollectAxioms

namespace Witsenhausen.Anchor

/-- Substitute the scalar and integer reductions for A–C in the
conditional global implication. D–H are still analytic inputs. -/
theorem master_of_cells {D : CGrid.Table} {S : Scores} {L : Shape.Ledger}
        (a : CenterCells D) (b : ExteriorCells) (c : ShapeCells S L) (t : SixChecks S)
        (d : StageD) (e : StageE) (f : StageF) (g : StageG) (h : StageH) :
        GlobalSolution ∧ Enclosure :=
    master (stageA a) (stageB a b) (stageC a b c) t d e f g h

/-- Only the stationary core, infinite comparison and value comparison
remain conditional on analytic hypotheses. -/
theorem master_of_calibrated {D : CGrid.Table} {S : Scores} {L : Shape.Ledger}
        {T : TerminalGrid.Samples} (a : CenterCells D) (b : ExteriorCells)
        (c : ShapeCells S L) (t : SixChecks S) (d : LocationCells T) (e : CalibrationCells)
        (f : StageF) (g : StageG) (h : StageH) : GlobalSolution ∧ Enclosure :=
    master (stageA a) (stageB a b) (stageC a b c) t
        (stageD a b c.ratios d) (stageE a b c.ratios d e) f g h

end Witsenhausen.Anchor

open Lean Elab Command Meta

private def localModule (m : Name) : Bool :=
    m.toString.startsWith "Anchor" || (`LinkA).isPrefixOf m ||
        #[`ParameterBounds,`Contact,`CenterChain,`TailComparison,`Audit].contains m

private def inProject (env : Environment) (modules : Array Name) (n : Name) : Bool :=
    (`Witsenhausen).isPrefixOf (privateToUserName n) ||
    match env.getModuleIdxFor? n with
    | some i => localModule modules[i.toNat]!
    | none => true

/- A finite index may be a product, sum or a project enumeration.
Avoid relying on instance search or an external claim of finiteness. -/
private partial def finiteIndex (ty : Expr) : MetaM Bool := do
    let t ← withTransparency .all <| whnf ty
    if t.isAppOf ``Fin || t.isConstOf ``Bool then return true
    let .const n ls := t.getAppFn | return false
    let env ← getEnv
    unless inProject env env.header.moduleNames n ||
            #[``Prod, ``Sum, ``Option, ``PUnit, ``Unit].contains n do return false
    let some (.inductInfo i) := env.find? n | return false
    if i.isRec then return false
    for c in i.ctors do
        let ctor := mkAppN (mkConst c ls) (t.getAppArgs.extract 0 i.numParams)
        let ok ← forallTelescope (← inferType ctor) fun fields _ => do
            fields.allM fun x => do finiteIndex (← inferType x)
        unless ok do return false
    return true

/- Inspect each type at the use site, after substituting its parameters.
Inspecting the generic definition of PairOf α := Bool × (α → ℝ)
alone would miss PairOf ℝ. Keep data arrows distinct from a scalar
universal statement. Only project structures are opened as records.
The representations of scalars such as real numbers are irrelevant. -/
private partial def checkShape (n : Name) (ty : Expr) (path : NameSet := {})
        (closed := false) : MetaM Unit := do
    let t ← withTransparency .all <| whnf ty
    let prop ← isProp t
    if t.isForall then
        forallTelescope t fun args body => do
            for x in args do
                let d ← withTransparency .all <| whnf (← inferType x)
                -- Prior signed-tick interfaces use ℤ as their lookup key.
                -- Generic constructors are checked again at each instantiation.
                let abstractKey := !closed && (d.isConstOf ``Int || d.isFVar)
                if !prop && !abstractKey && !(← finiteIndex d) then
                    throwError "Arbitrary function input to {n}: {ty}"
                checkShape n d path closed
            checkShape n body path closed
        return
    if t.isAppOfArity ``Exists 2 || t.isAppOfArity ``ExistsUnique 2 then
        let args := t.getAppArgs
        checkShape n args[0]! path closed
        withLocalDeclD `w args[0]! fun x => checkShape n (mkApp args[1]! x) path closed
        return
    if t.isAppOf ``And || t.isAppOf ``Or || t.isAppOf ``Iff then
        for a in t.getAppArgs do checkShape n a path closed
        return
    let params ← t.getAppArgs.filterM isType
    if params.isEmpty && (!closed || prop) then return
    for a in params do checkShape n a path closed
    let env ← getEnv
    if closed && !prop then
        let leaves := #[``Real, ``Nat, ``Int, ``Bool, ``Fin, ``Prod, ``Sum, ``Option, ``List]
        if leaves.contains (t.getAppFn.constName?.getD .anonymous) then return
        let some tag := t.getAppFn.constName? | throwError "Unexpected input type to {n}: {t}"
        unless inProject env env.header.moduleNames tag do
            throwError "Non-numerical data type in {n}: {t}"
    let .const decl levels := t.getAppFn | return
    unless inProject env env.header.moduleNames decl do return
    let some (.inductInfo i) := env.find? decl | return
    if path.contains decl then return
    for c in i.ctors do
        let ctor := mkAppN (mkConst c levels) (t.getAppArgs.extract 0 i.numParams)
        forallTelescope (← inferType ctor) fun fields _ => do
            for field in fields do checkShape n (← inferType field) (path.insert decl) closed

private def checkData (n : Name) (ty : Expr) : MetaM Unit := do
    if ← isProp ty then return
    Meta.forEachExpr ty fun e => do
        if ← isType e then checkShape n e

private def checkQuantifiers (n : Name) (e : Expr) : MetaM Unit := do
    Meta.forEachExpr e fun t => do
        if t.isForall && (← isProp t) then
            forallTelescope t fun args _ => do
                for x in args do checkData n (← inferType x)
        if t.isAppOfArity ``Exists 2 || t.isAppOfArity ``ExistsUnique 2 ||
                t.isAppOfArity ``Nonempty 1 then
            checkData n t.getAppArgs[0]!
        if t.isApp && (← isProp t) && (← t.getAppArgs.anyM isType) then
            checkShape n t

/- Exercise the input scan on instantiated aliases as well as direct
arrows. These types are used only for the metaprogram's self-test. -/
private def testPair (α : Type) := Bool × (α → ℝ)
private def testFamily (α : Type) : Prop := ∃ _ : testPair α, True

private structure TestRecord (α : Type) where
    row : Fin 3 → α → Bool

private structure TestBound (α : Type) : Prop where
    bound : ∃! _ : Bool × (α → ℝ), True

private structure TestNested where
    data : Fin 8 → (ℕ × Bool) → ℤ

private def testScan : TermElabM Unit := do
    let examples := #[
        ← `(term| (ℝ → Bool) × ℕ),
        ← `(term| Fin 2 → testPair ℕ),
        ← `(term| ∀ _ : testPair ℝ, True),
        ← `(term| ∃ _ : testPair ℕ, True),
        ← `(term| ∃! _ : ℝ → ℝ, True),
        ← `(term| Nonempty (ℕ → Fin 2)),
        ← `(term| True ∧ testFamily ℝ),
        ← `(term| TestRecord ℕ),
        ← `(term| ∃ _ : Fin 2 × TestRecord ℝ, True),
        ← `(term| TestBound ℝ),
        ← `(term| ∀ _ : ℝ → Prop, True),
        ← `(term| Nonempty (testPair ℝ × ℕ)),
        ← `(term| (ℕ × ℝ) → Fin 4),
        ← `(term| Fin 2 → (Bool × ℕ) → Bool),
        ← `(term| Nonempty ((ℝ ⊕ ℕ) → Bool)),
        ← `(term| ∀ _ : Option (ℕ → ℤ), True),
        ← `(term| Nonempty (ℝ × (Fin 2 → (ℕ → Prop)))),
        ← `(term| TestRecord (Option ℝ)),
        ← `(term| Nonempty (List (testPair ℝ))),
        ← `(term| ∃! _ : (testPair ℕ × Bool), True),
        ← `(term| TestNested),
        ← `(term| ℤ → Option ℤ),
        ← `(term| {r : ℝ // r > 0} → Bool)]
    let check (stx : Term) := do
        let ty ← Term.elabType stx
        Term.synthesizeSyntheticMVarsNoPostponing
        let ty ← instantiateMVars ty
        if !(← isProp ty) then checkShape `selfTest ty {} true
        checkData `selfTest ty
        checkQuantifiers `selfTest ty
    for stx in examples do
        let rejected ← try
            check stx
            pure false
        catch ex =>
            unless (← ex.toMessageData.toString).startsWith "Arbitrary function input" do
                throw ex
            pure true
        unless rejected do throwError "Input scan accepted {stx}"
    check (← `(term| (Fin 7 → Fin 6 → ℝ) × (Bool → ℕ)))
    check (← `(term| ∀ x : ℝ, ∃ n : ℕ, x ≤ n))
    check (← `(term| TestRecord (Fin 7) × TestRecord Bool))
    check (← `(term| (Fin 2 × Bool ⊕ Fin 6) → List ((ℤ × ℤ) × ℤ)))
    logInfo m!"Input scan rejected {examples.size} invalid types and accepted 4 numerical types"

private def checkInputs (n target : Name) : MetaM (List Name) := do
    let info ← getConstInfo n
    forallTelescope info.type fun args body => do
        if n == ``Witsenhausen.Anchor.global_certificate then
            let expected := mkApp2 (mkConst ``And) (mkConst ``Witsenhausen.Anchor.GlobalSolution)
                (mkConst ``Witsenhausen.Anchor.Enclosure)
            unless body == expected do throwError "Changed conclusion of {n}: {body}"
        else unless body.isConstOf target do throwError "Changed conclusion of {n}"
        let mut seeds := []
        for x in args do
            let ty ← inferType x
            if n == ``Witsenhausen.Anchor.global_certificate && !(← isProp ty) then
                checkShape n ty {} true
            checkData n ty
            checkQuantifiers n ty
            seeds := ty.getUsedConstants.toList ++ seeds
        return seeds

set_option maxHeartbeats 0 in
run_cmd do
    let env ← getEnv
    let modules := env.header.moduleNames
    liftTermElabM testScan
    let forbidden := #[``Witsenhausen.Parameters.Policy, ``Witsenhausen.gaussianCost,
        ``Witsenhausen.Anchor.Optimal, ``Witsenhausen.Anchor.Regular, ``Witsenhausen.Anchor.Best,
        ``Witsenhausen.Anchor.Response, ``Witsenhausen.Anchor.posterior,
        ``Witsenhausen.Anchor.Cloud, ``Witsenhausen.Anchor.Ranked, ``Witsenhausen.Anchor.Priced,
        ``Witsenhausen.Anchor.Chart, ``Witsenhausen.Anchor.Located, ``Witsenhausen.Anchor.Terminal,
        ``Witsenhausen.Anchor.SixthStep, ``Witsenhausen.Anchor.Chain,
            ``Witsenhausen.Anchor.ChainStep,
        ``Witsenhausen.Anchor.DensityTest, ``Witsenhausen.Anchor.FixedPrice,
        ``Witsenhausen.Anchor.SixthPrice, ``Witsenhausen.Anchor.Calibrated,
        ``Witsenhausen.Anchor.Core,
        ``Witsenhausen.Anchor.Shrunk,
        ``Witsenhausen.Anchor.Root,
        ``Witsenhausen.Anchor.Geometry,
        ``Witsenhausen.Anchor.BLBound,
        ``Witsenhausen.Anchor.CentralNorm.Comparison,
        ``Witsenhausen.Anchor.CentralNorm.System,
        ``Witsenhausen.Anchor.CostChange,
        ``Witsenhausen.Anchor.Secants,
        ``Witsenhausen.Anchor.OddCanonical,
        ``Witsenhausen.Anchor.Thirteen,
        ``Witsenhausen.Anchor.SeventhInput,
        ``Witsenhausen.Anchor.Seventh,
        ``Witsenhausen.Anchor.Energy,
        ``Witsenhausen.Anchor.ThroughG,
        ``Witsenhausen.Anchor.GlobalSolution,
        ``Witsenhausen.Anchor.Enclosure,
        ``Witsenhausen.Anchor.StageA, ``Witsenhausen.Anchor.StageB, ``Witsenhausen.Anchor.StageC,
        ``Witsenhausen.Anchor.StageD, ``Witsenhausen.Anchor.StageE, ``Witsenhausen.Anchor.StageF,
        ``Witsenhausen.Anchor.StageG, ``Witsenhausen.Anchor.StageH]
    let finalStages := #[
        (``Witsenhausen.Anchor.StageF, #[`outgoing,`shrink,`mass,`comparison]),
        (``Witsenhausen.Anchor.StageG, #[`refineTail,`envelope,`costChange,`secants]),
        (``Witsenhausen.Anchor.StageH, #[`thirteen,`seventh,`fifteen,`feasible])]
    for (stage, fields) in finalStages do
        unless getStructureFields env stage == fields do
            throwError "Changed fields of {stage}"
        logInfo m!"Reduced {stage} {fields}"
    let mut queue := []
    for (n, goal) in #[
            (``Witsenhausen.Anchor.rank_certificate, ``Witsenhausen.Anchor.RankConclusion),
            (``Witsenhausen.Anchor.stageD, ``Witsenhausen.Anchor.StageD),
            (``Witsenhausen.Anchor.stageE, ``Witsenhausen.Anchor.StageE),
            (``Witsenhausen.Anchor.stageF, ``Witsenhausen.Anchor.StageF),
            (``Witsenhausen.Anchor.stageG, ``Witsenhausen.Anchor.StageG),
            (``Witsenhausen.Anchor.stageH, ``Witsenhausen.Anchor.StageH),
            (``Witsenhausen.Anchor.global_certificate, ``And),
            (``Witsenhausen.Anchor.calibrated_certificate,
                ``Witsenhausen.Anchor.CalibratedConclusion)] do
        let seeds ← liftTermElabM do checkInputs n goal
        queue := seeds ++ queue
        logInfo m!"Input roots of {n}: {seeds.eraseDups.mergeSort Name.lt}"
    let mut seen : NameSet := {}
    let mut inputs : List Name := []
    while !queue.isEmpty do
        let n :: rest := queue | break
        queue := rest
        if seen.contains n then continue
        seen := seen.insert n
        if forbidden.contains (privateToUserName n) then
            throwError "Policy, path or analytic stage dependency {n}"
        unless inProject env modules n do continue
        let some info := env.find? n | throwError "Missing input definition {n}"
        queue := info.type.getUsedConstants.toList ++ queue
        match info with
        | .inductInfo i => queue := i.ctors ++ queue
        | .defnInfo d =>
            liftTermElabM do
                checkQuantifiers n d.type
                checkQuantifiers n d.value
                lambdaTelescope d.value fun _ body => do
                    if ← isType body then checkData n body
            queue := d.value.getUsedConstants.toList ++ queue
        | .ctorInfo c =>
            -- Type parameters are fixed by the application. Only the fields are
            -- supplied as data here. Their propositions still need a full walk.
            liftTermElabM do
                forallTelescope c.type fun args _ => do
                    for x in args[c.numParams:] do
                        let ty ← inferType x
                        checkData n ty
                        checkQuantifiers n ty
            continue
        | .recInfo _ => continue
        | .thmInfo t =>
            liftTermElabM do checkQuantifiers n t.type
            queue := t.value.getUsedConstants.toList ++ queue
            continue
        | _ => throwError "Nontransparent input {n}"
        if !n.isInternal then inputs := n :: inputs
    for n in inputs.mergeSort Name.lt do
        logInfo m!"Input {n}"
    logInfo m!"Inspected {inputs.length} named numerical dependencies"

/- The same transitive whitelist as research/lean/Audit.lean. Check all
project declarations, including generated proofs, and issue the standard
print command for each publicly named theorem in the import closure. -/
set_option maxHeartbeats 0 in
run_cmd do
    let env ← getEnv
    let allowed := #[`propext, `Classical.choice, `Quot.sound]
    let modules := env.header.moduleNames
    let project := env.constants.toList.filter fun (n, _) => inProject env modules n
    for (n, info) in project do
        if info matches .axiomInfo _ then throwError "Project declared {n}"
    let all := project.filterMap fun (n, info) =>
        if info matches .thmInfo _ then some n else none
    let targets := (all.filter fun n => !n.isInternal && !isPrivateName n).mergeSort Name.lt
    for required in #[``Witsenhausen.Anchor.master, ``Witsenhausen.Anchor.global_solution,
            ``Witsenhausen.Anchor.value_enclosure, ``Witsenhausen.Anchor.rank_connector,
            ``Witsenhausen.Anchor.stageA, ``Witsenhausen.Anchor.stageA_attained,
            ``Witsenhausen.Anchor.stageB, ``Witsenhausen.Anchor.third_at,
            ``Witsenhausen.Anchor.stageC, ``Witsenhausen.Anchor.rank_certificate,
            ``Witsenhausen.Anchor.no_split_certificate, ``Witsenhausen.Anchor.optimizer_jumps,
            ``Witsenhausen.Anchor.master_of_cells,
            ``Witsenhausen.Anchor.stageD, ``Witsenhausen.Anchor.stageE,
            ``Witsenhausen.Anchor.calibrated_certificate,
            ``Witsenhausen.Anchor.master_of_calibrated,
            ``Witsenhausen.Anchor.stageF, ``Witsenhausen.Anchor.stageG,
            ``Witsenhausen.Anchor.stageH, ``Witsenhausen.Anchor.global_certificate,
            ``Witsenhausen.Anchor.separation, ``Witsenhausen.Anchor.unique_root,
            ``Witsenhausen.Center.Node.valid_of_prefix, ``Witsenhausen.Center.Node.close,
            ``Witsenhausen.Center.Node.join, ``Witsenhausen.Audit.row_of_secants,
            ``Witsenhausen.Tail.unique_of_rows, ``Witsenhausen.Audit.core_with_endpoint,
            ``Witsenhausen.Contact.receiver_energy,
            ``Witsenhausen.released_gaussian_lower_bound] do
        unless targets.contains required do
            throwError "Missing public theorem {required}"
    let (_, state) := ((all.forM CollectAxioms.collect).run env).run {}
    for n in state.axioms do
        unless allowed.contains n do
            throwError "Forbidden dependency {n}"
    for n in targets do
        elabCommand (← `(command| #print axioms $(mkIdent n):ident))
    let here := targets.filter fun n => (`Witsenhausen.Anchor).isPrefixOf n
    let counts := m!"{targets.length} public, {here.length} in Anchor."
    logInfo m!"Checked {all.length} project theorems, {counts}"
    logInfo m!"Transitive dependencies {state.axioms}"
