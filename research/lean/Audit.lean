import LinkA
import Lean.Util.CollectAxioms

open Lean Elab Command

/- Fail on any project theorem with an unexpected axiom in its transitive
closure. The three permitted axioms are Lean's standard classical foundations. -/
run_cmd do
  let env ← getEnv
  let allowed := #[`propext, `Classical.choice, `Quot.sound]
  let targets := env.constants.toList.filterMap fun (name, info) ↦
    if (`Witsenhausen).isPrefixOf name && info matches .thmInfo _ then some name else none
  for required in #[``Witsenhausen.released_gaussian_lower_bound,
      ``Witsenhausen.lower_quarter_eligibility_of_cells, ``Witsenhausen.CellRecipe.to_fine,
      ``Witsenhausen.FineCell.to_source_words, ``Witsenhausen.two_quarter_connector,
      ``Witsenhausen.clip_output,
      ``Witsenhausen.paired_moment_charges, ``Witsenhausen.physical_sine_gate,
      ``Witsenhausen.ordinary_reverse_rise, ``Witsenhausen.quarter_endpoints] do
    unless targets.contains required do
      throwError "Missing theorem {required}"
  let (_, state) := ((targets.forM CollectAxioms.collect).run env).run {}
  for axiomName in state.axioms do
    unless allowed.contains axiomName do
      throwError "Project theorem depends on {axiomName}"
  logInfo m!"Checked the axiom dependencies of {targets.length} project theorems."
