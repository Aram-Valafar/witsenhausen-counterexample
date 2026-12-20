import Discharge
import AnchorStageH

/-! Each discharged theorem must have exactly the type of the premise field it
replaces. The field check resolves paths against the arguments of
`global_certificate` and retains the hypotheses of every telescope.
Run with `lake env lean discharge/Check.lean`. -/

namespace Witsenhausen.Anchor.Discharge

example : GlobalSolution ∧ Enclosure := global_optimality

#print axioms global_optimality
#print axioms stationary_characterization
#print axioms optimal_value
#print axioms optimal_decimals
#print axioms optimal_jumps

example {D : CGrid.Table} (h : CenterCells D) : CenterCells D :=
    { h with iteration := rounds_centers_iteration,
             middle := { h.middle with start := middle_start, stop := middle_stop } }
example (h : FifthBand) : FifthBand := { h with sharp := rounds_fifth_sharp }
example (h : FirstSlope) : FirstSlope :=
    { h with rounds := rounds_firstSide_rounds, finish := rounds_firstSide_finish }
example (h : FourthCells) : FourthCells :=
    { h with rough := rounds_fourth_rough, sharp := rounds_fourth_sharp,
             final := rounds_fourth_final }
example (h : ThirdCells) : ThirdCells :=
    { h with rough := rounds_third_rough, sharp := rounds_third_sharp,
             finish := rounds_third_finish }
example (h : SecondSlope) : SecondSlope :=
    { h with rough := rounds_inverse_rough, sharp := rounds_inverse_sharp }

/-- Specialization of `global_certificate` at completed concrete numerical witnesses.
Each supplied witness eliminates an implicit existential data parameter without
altering or weakening `global_certificate`. -/
theorem global_certificate_witnessed
        (a : CenterCells CenterTableWitness.D) (b : ExteriorCells)
        (c : ShapeCells ShapeCert.Q.scores ShapeCert.Q.ledger)
        (u : ShapeCert.Q.ceilings)
        (d : LocationCells TerminalPricesWitness.T) (e : CalibrationCells)
        (f : CoreCells CoreShrinkWitness.s CoreShrinkWitness.R)
        (g : LateralCells)
        (h : ValueCells ValueFirstWitness.r ValueFirstWitness.M
            ValueSecondWitness.t ValueSecondWitness.N) :
        GlobalSolution ∧ Enclosure :=
    global_certificate (D := CenterTableWitness.D)
        (Q := ShapeCert.Q)
        (T := TerminalPricesWitness.T)
        (s := CoreShrinkWitness.s) (R := CoreShrinkWitness.R)
        (r := ValueFirstWitness.r) (M := ValueFirstWitness.M)
        (t := ValueSecondWitness.t) (N := ValueSecondWitness.N)
        a b c u d e f g h

end Witsenhausen.Anchor.Discharge

namespace Witsenhausen.Anchor.Discharge.Check

open Lean Meta Elab Command

/-- The type of the field at `path` below a structure type, unfolding
definitions until a structure appears. Resolve /∀ by binding the entire
telescope, including its hypotheses. Dependent fields are refused. -/
partial def fieldAt (T : Expr) : List Name → MetaM Expr
    | [] => pure T
    | f :: rest => do
        let env ← getEnv
        let T ← whnfR T
        if f == Name.mkSimple "∀" && T.isForall then
            return ← forallTelescope T fun xs body => do
                mkForallFVars xs (← fieldAt body rest) (usedOnly := false)
        -- `inventory.tsv` names the halves of a conjunction `l` and `r`.
        if let some (a, b) := T.and? then
            if f == `l then return ← fieldAt a rest
            if f == `r then return ← fieldAt b rest
        let .const c lvls := T.getAppFn | throwError "not a structure: {T}"
        unless isStructure env c do
            let some u ← unfoldDefinition? T | throwError "not a structure: {T}"
            return ← fieldAt u (f :: rest)
        let some proj := getProjFnForField? env c f | throwError "{c} has no field {f}"
        let fty ← withLocalDeclD `self T fun self => do
            let t ← inferType (mkApp (mkAppN (mkConst proj lvls) T.getAppArgs) self)
            if t.containsFVar self.fvarId! then throwError "field {f} of {c} is dependent"
            pure t
        fieldAt fty rest

/-- Premise field paths (as in `inventory.tsv`) and the theorems that prove them. -/
def discharged : List (String × Name) := [
    ("ExteriorCells.first.right.starts", `first_right_starts),
    ("ExteriorCells.first.left.starts", `first_left_starts),
    ("ExteriorCells.first.sharp.starts", `first_sharp_starts),
    ("ShapeCells.convexity.kernel.same.cross", `kernel_same_cross),
    ("LocationCells.kernel.common.same.cross", `kernel_same_cross),
    ("LocationCells.kernel.wide.cross", `kernel_wide_cross),
    ("LocationCells.kernel.wide.near", `kernel_wide_near),
    ("LocationCells.prices.table.check.left", `terminal_left),
    ("LocationCells.prices.table.check.right", `terminal_right),
    ("CalibrationCells.strip.binary.left.left", `earlier_left),
    ("CalibrationCells.strip.binary.left.right", `earlier_right),
    ("CalibrationCells.strip.binary.right.left", `reflected_left),
    ("CalibrationCells.strip.binary.right.right", `reflected_right),
    ("CalibrationCells.tail.induction.jump.early", `jump_early),
    ("CalibrationCells.tail.induction.jump.fifth", `jump_fifth),
    ("CalibrationCells.tail.induction.jump.end_lt", `jump_end_lt),
    ("CalibrationCells.tail.induction.concentration.slope.far", `slope_far),
    ("CalibrationCells.tail.induction.concentration.low", `concentration_low),
    ("CalibrationCells.tail.induction.alert.small", `alert_small),
    ("CalibrationCells.tail.induction.probe.mass", `probe_mass),
    ("ValueCells.excluded.loss.negative.next", `negative_next),
    ("ValueCells.excluded.loss.corners.excess", `corners_excess),
    ("CenterCells.gaussian.absolute", `gaussian_absolute),
    ("CenterCells.gaussian.truncated", `gaussian_truncated),
    ("ValueCells.excluded.prices.ceiling", `prices_ceiling),
    ("ShapeCells.ratios.cuts.center", `cuts_center),
    ("ShapeCells.ratios.cuts.incident", `cuts_incident),
    ("ShapeCells.ratios.cuts.decreasing", `cuts_decreasing),
    ("ShapeCells.ratios.cuts.v", `cuts_v),
    ("ShapeCells.ratios.cuts.u", `cuts_u),
    ("ShapeCells.ratios.cuts.pilot", `cuts_pilot),
    ("ShapeCells.ratios.cuts.late", `cuts_late),
    ("ShapeCells.ratios.cuts.truncated", `cuts_truncated),
    ("ShapeCells.ratios.tests.omitted", `guard_omitted),
    ("LocationCells.prices.minimum", `prices_minimum),
    ("LocationCells.prices.refined", `prices_refined),
    ("CalibrationCells.tail.induction.jump.cost", `jump_cost),
    ("CalibrationCells.tail.induction.jump.floor", `jump_floor),
    ("CalibrationCells.tail.induction.miss.half", `miss_half),
    ("CalibrationCells.tail.induction.miss.tail", `miss_tail),
    ("CalibrationCells.tail.induction.trigger.small", `trigger_small),
    ("CalibrationCells.tail.induction.trigger.large", `trigger_large),
    ("CalibrationCells.fixed.mass", `fixed_mass),
    ("CalibrationCells.strip.mass.least", `strip_least),
    ("CalibrationCells.strip.mass.most", `strip_most),
    ("CalibrationCells.strip.mass.charge", `strip_charge),
    ("CalibrationCells.strip.mass.density", `strip_density),
    ("ValueCells.excluded.loss.corners.early", `corners_early),
    ("ValueCells.excluded.loss.corners.old", `corners_old),
    ("ValueCells.excluded.loss.corners.recent", `corners_recent),
    ("ValueCells.excluded.loss.negative.prior", `negative_prior),
    ("CenterCells.floor.short", `floor_short),
    ("CenterCells.floor.near", `floor_near),
    ("ExteriorCells.second.level.l.local_rate", `second_local_rate),
    ("ExteriorCells.third.level.l.local_rate", `third_local_rate),
    ("ExteriorCells.fourth.early.l.local_rate", `early_local_rate),
    ("ExteriorCells.fourth.late.l.local_rate", `late_local_rate),
    ("LocationCells.crossing.band.exit.enter.local_rate", `enter_local_rate),
    ("ShapeCells.ratios.tests.medium", `guard_medium),
    ("ShapeCells.ratios.tests.wide", `guard_wide),
    ("ShapeCells.ratios.tests.outer", `guard_outer),
    ("ShapeCells.ratios.tests.extreme", `guard_extreme),
    ("ShapeCells.convexity.kernel.same.tails", `same_tails),
    ("LocationCells.kernel.common.same.tails", `same_tails),
    ("LocationCells.kernel.wide.tails", `outer_tails),
    ("CalibrationCells.tail.induction.jump.sum", `jump_sum),
    ("ValueCells.excluded.loss.price", `loss_price),
    ("ValueCells.excluded.loss.rate", `loss_rate),
    ("ExteriorCells.second.slope.near", `screen_second_near_proved),
    ("ExteriorCells.second.slope.mid", `screen_second_mid_proved),
    ("ExteriorCells.second.slope.far", `screen_second_far_proved),
    ("ExteriorCells.second.slope.final", `screen_second_final_proved),
    ("ExteriorCells.third.first", `screen_third_first_proved),
    ("ExteriorCells.third.second", `screen_third_second_proved),
    ("ExteriorCells.third.last", `screen_third_last_proved),
    ("ExteriorCells.fourth.first", `screen_fourth_first_proved),
    ("ExteriorCells.fourth.second", `screen_fourth_second_proved),
    ("ExteriorCells.fourth.last", `screen_fourth_last_proved),
    ("LocationCells.crossing.band.screen", `screen_fifth_screen_proved),
    ("CalibrationCells.triples.profiles.base", `triples_base),
    ("CalibrationCells.triples.order", `triples_order),
    ("ShapeCells.convexity.individual.tilt", `individual_tilt),
    ("ShapeCells.convexity.individual.var", `individual_var),
    ("ShapeCells.convexity.individual.bill", `individual_bill),
    ("CalibrationCells.tail.induction.probe.remote", `probe_remote),
    ("LocationCells.family.w", `family_w),
    ("LocationCells.family.cut", `family_cut),
    ("CalibrationCells.final.y", `final_y),
    ("CalibrationCells.tail.induction.concentration.left", `concentration_left),
    ("CalibrationCells.tail.induction.concentration.right", `concentration_right),
    ("CalibrationCells.tail.induction.wide.exceptional", `wide_exceptional),
    ("CalibrationCells.tail.launch.mass", `launch_mass),
    ("CalibrationCells.tail.induction.alert.early", `alert_early),
    ("CalibrationCells.tail.induction.alert.middle", `alert_middle),
    ("CenterCells.incident.initial", `incident_initial),
    ("CenterCells.incident.backward", `incident_backward),
    ("CenterCells.pairs.radius", `pairs_radius),
    ("LocationCells.crossing.band.exit.enter.radius", `enter_radius),
    ("ExteriorCells.first.reveal", `first_reveal),
    ("ValueCells.coordinates.slope", `coordinates_slope),
    ("CalibrationCells.triples.profiles.inside", `triples_inside),
    ("CalibrationCells.triples.profiles.moves", `triples_moves),
    ("ExteriorCells.second.level.l.radius", `second_radius),
    ("ExteriorCells.third.level.l.radius", `third_radius),
    ("ExteriorCells.fourth.early.l.radius", `early_radius),
    ("ExteriorCells.fourth.late.l.radius", `late_radius),
    ("CenterCells.middle.mass", `middle_mass),
    ("CalibrationCells.tail.induction.concentration.slope.near", `half_near),
    ("CalibrationCells.tail.induction.concentration.pair.both", `pair_both),
    ("ExteriorCells.first.masses", `first_masses),
    ("ExteriorCells.first.right.paid", `first_right_paid),
    ("ExteriorCells.first.left.paid", `first_left_paid),
    ("ExteriorCells.first.sharp.paid", `first_sharp_paid),
    ("LateralCells.steps.gap", `steps_gap),
    ("LateralCells.steps.middle", `steps_middle),
    ("LateralCells.steps.infinite", `steps_infinite),
    ("ExteriorCells.second.projection.sharp", `second_sharp_moments),
    ("ExteriorCells.third.projection.sharp", `third_sharp_moments),
    ("ExteriorCells.third.projection.late", `third_late_moments),
    ("LocationCells.crossing.projection.moments", `fifth_moments),
    ("CalibrationCells.tail.projection.moments", `fifth_moments),
    ("ExteriorCells.second.projection.rough", `second_rough),
    ("ExteriorCells.third.projection.rough", `third_rough),
    ("ExteriorCells.first.toFirstProjection.coarse", `first_coarse),
    ("ExteriorCells.first.toFirstProjection.fine", `first_fine),
    ("ExteriorCells.rank.second.first", `RankMixed.second_first),
    ("ExteriorCells.rank.second.last", `RankBinary.second_last),
    ("CalibrationCells.fixed.sheet/∀.plan.adjacent", `BoardEnds.fixed_adjacent),
    ("CalibrationCells.fixed.sheet/∀.plan.matchCut", `BoardEnds.fixed_match),
    ("CalibrationCells.final.sheet/∀.plan.adjacent", `BoardEnds.final_adjacent),
    ("CalibrationCells.final.sheet/∀.plan.matchCut", `BoardEnds.final_match),
    ("CalibrationCells.final.ends/∀.left", `BoardEnds.ends_left),
    ("CalibrationCells.final.ends/∀.right", `BoardEnds.ends_right),
    ("CalibrationCells.final.ends/∀.l", `BoardEnds.ends_l),
    ("CalibrationCells.final.ends/∀.r", `BoardEnds.ends_r),
    ("CalibrationCells.final.ends/∀.lower", `EndsTM.final_lower),
    ("CalibrationCells.final.ends/∀.upper", `EndsTM.final_upper),
    ("CalibrationCells.ranks.fixed", `rank_fixed),
    ("CalibrationCells.ranks.final", `rank_final),
    ("ValueCells.excluded.prices.floor", `prices_floor),
    ("LocationCells.crossing.location", `Loc.location_columns),
    ("LateralCells.rows.one", `One.one_cells),
    ("LocationCells.family.sheet/∀.plan.adjacent", `EarlyBoard.early_adjacent),
    ("LocationCells.family.sheet/∀.plan.matchCut", `EarlyBoard.early_match),
    ("LocationCells.family.ends/∀.left", `EarlyBoard.early_ends_left),
    ("LocationCells.family.ends/∀.right", `EarlyBoard.early_ends_right),
    ("LocationCells.family.ends/∀.l", `EarlyBoard.early_ends_l),
    ("LocationCells.family.ends/∀.r", `EarlyBoard.early_ends_r),
    ("LocationCells.family.sheet/∀.plan.actual", `EarlyBoard.early_actual),
    ("LocationCells.family.sheet/∀.plan.nominal", `EarlyBoard.early_nominal),
    ("LocationCells.prices.table.rows/∀.range", `QuickLeaves.terminal_knot_range),
    ("LocationCells.prices.table.rows/∀.close/∀.l", `QuickLeaves.terminal_close_threshold),
    ("CenterCells.middle.payment/∀.limits", `QuickLeaves.middle_payment_limits),
    ("ValueCells.first.price/∀.width", `QuickLeaves.first_price_width),
    ("ValueCells.second.price/∀.width", `QuickLeaves.second_price_width),
    ("CoreCells.start.tube", `QuickLeaves.core_start_tube),
    ("CenterCells.floor.apart", `CrossBounds.floor_apart),
    ("CenterCells.incident.next", `CrossBounds.incident_next),
    ("CenterCells.pairs.away", `CrossBounds.pairs_away),
    ("CenterCells.floor.long", `CrossBounds.floor_long),
    ("CenterCells.incident.first", `DualIncident.incident_first),
    ("CenterCells.incident.second", `DualIncident.incident_second),
    ("ShapeCells.convexity.kernel.same.partials", `SamePartials.same_partials),
    ("LocationCells.kernel.common.same.partials", `SamePartials.same_partials),
    ("LocationCells.kernel.wide.partials", `SamePartials.outer_partials),
    ("ShapeCells.convexity.kernel.opposite", `OppositeCells.opposite_cells),
    ("LocationCells.kernel.common.opposite", `OppositeCells.opposite_cells),
    ("ShapeCells.convexity.mixture", `Mixture.mixture_cells),
    ("LocationCells.kernel.cross", `Cross.cross_cells),
    ("CenterCells.trial.quadratic", `trial_quadratic),
    ("LocationCells.crossing.projection.compare/∀.l.length", `fifth_compare_length),
    ("LocationCells.crossing.projection.compare/∀.l.price", `fifth_compare_price),
    ("CalibrationCells.tail.projection.compare/∀.l.length", `fifth_compare_length),
    ("CalibrationCells.tail.projection.compare/∀.l.price", `fifth_compare_price),
    ("CoreCells.shrink.axes.positive", `CoreAndValueScalars.axes_positive),
    ("CalibrationCells.tail.induction.concentration.pair.bounds/∀.limits", `pair_limits),
    ("CalibrationCells.tail.induction.concentration.pair.solo", `pair_solo),
    ("CalibrationCells.tail.induction.concentration.zero", `concentration_zero),
    ("CalibrationCells.tail.induction.concentration.reserve", `concentration_reserve),
    ("CalibrationCells.tail.induction.concentration.first", `concentration_first),
    ("CalibrationCells.tail.induction.concentration.second", `concentration_second),
    ("CoreCells.exclusion", `core_exclusion),
    ("CalibrationCells.strip.binary.left.test", `StrictSide.binary_left_test),
    ("CalibrationCells.strip.binary.right.test", `StrictSide.binary_right_test),
    ("LocationCells.family.mean", `family_mean),
    ("LocationCells.crossing.band.exit.force", `FifthGain.exit_force),
    ("CenterCells.middle.payment/∀.data", `StrictSide.middle_payment_data),
    ("ExteriorCells.first.toFirstProjection.exit", `LateralTwo.first_exit),
    ("ExteriorCells.second.level.r", `LateralTwo.second_exit),
    ("ExteriorCells.third.level.r", `LateralTwo.third_exit),
    ("ExteriorCells.fourth.early.r", `LateralTwo.early_exit),
    ("ExteriorCells.fourth.late.r", `LateralTwo.late_exit),
    ("LateralCells.rows.two.floor", `LateralTwo.two_floor),
    ("LateralCells.rows.two.tests/∀.l.weight", `LateralTwo.tests_weight),
    ("LateralCells.rows.two.tests/∀.l.omega", `LateralTwo.tests_omega),
    ("ExteriorCells.rank.third.first", `ExteriorRank.third_first),
    ("ExteriorCells.rank.third.last", `ExteriorRank.third_last),
    ("ExteriorCells.rank.early.first", `ExteriorRank.early_first),
    ("ExteriorCells.rank.early.last", `ExteriorRank.early_last),
    ("ExteriorCells.rank.late.first", `ExteriorRank.late_first),
    ("ExteriorCells.rank.late.last", `ExteriorRank.late_last),
    ("CalibrationCells.fixed.sheet/∀.plan.nominal", `Calibration.fixed_nominal),
    ("CalibrationCells.fixed.sheet/∀.plan.actual", `Calibration.fixed_actual),
    ("CalibrationCells.final.sheet/∀.plan.nominal", `Calibration.moving_nominal),
    ("CalibrationCells.final.sheet/∀.plan.actual", `Calibration.moving_actual),
    ("CalibrationCells.fixed.sheet/∀.plan.pair/∀.box", `Calibration.fixed_box),
    ("CalibrationCells.fixed.sheet/∀.plan.pair/∀.ratio", `Calibration.fixed_ratio),
    ("CalibrationCells.final.sheet/∀.plan.pair/∀.box", `Calibration.moving_box),
    ("CalibrationCells.final.sheet/∀.plan.pair/∀.ratio", `Calibration.moving_ratio),
    ("CalibrationCells.final.mean", `Calibration.Mean.mean),
    ("CalibrationCells.tail.induction.concentration.atom.decay", `TailInductionRest.atom_decay),
    ("CalibrationCells.tail.induction.concentration.atom.curvature",
        `TailInductionRest.atom_curvature),
    ("CalibrationCells.tail.launch.derivative", `TailInductionRest.launch_derivative),
    ("CalibrationCells.tail.induction.wide.near.curvature", `NearCurvature.near_curvature),
    ("ShapeCells.ledger.motion", `LocationSheets.ledger_motion),
    ("LocationCells.family.sheet/∀.plan.pair/∀.box", `LocationSheets.early_box),
    ("LocationCells.family.sheet/∀.plan.pair/∀.ratio", `LocationSheets.early_ratio),
    ("LocationCells.crossing.band.tests.first", `LocationSheets.fifth_first),
    ("LocationCells.crossing.band.tests.last", `LocationSheets.fifth_last),
    ("LocationCells.prices.table.check.test", `LocationSheets.terminal_test),
    ("LocationCells.crossing.projection.compare/∀.l.spacing", `FifthCompareRest.spacing),
    ("LocationCells.crossing.projection.compare/∀.l.risk", `FifthCompareRest.risk),
    ("LocationCells.crossing.projection.compare/∀.r", `FifthCompareRest.outgoing),
    ("CalibrationCells.tail.projection.compare/∀.l.spacing", `FifthCompareRest.spacing),
    ("CalibrationCells.tail.projection.compare/∀.l.risk", `FifthCompareRest.risk),
    ("CalibrationCells.tail.projection.compare/∀.r", `FifthCompareRest.outgoing),
    ("LateralCells.rows.two.tests/∀.l.slope", `LateralTwoRest.tests_slope),
    ("LateralCells.rows.two.tests/∀.r", `LateralTwoRest.tests_limits),
    ("CoreCells.start.slope", `CoreStart.slope),
    ("ValueCells.excluded.excluded", `SeventhExclusion.seventh_excluded),
    ("ExteriorCells.first.toFirstProjection.final/∀.r.r.r.r", `FirstProjection.price),
    ("ValueCells.witness.exterior", `ScalarIntegrals.witness_exterior),
    ("ValueCells.witness.base", `ScalarIntegrals.witness_base),
    ("ValueCells.first.reference", `ScalarIntegrals.first_reference),
    ("ValueCells.second.reference", `ScalarIntegrals.second_reference),
    ("CenterCells.trial.moments", `ScalarIntegrals.trial_moments),
    ("CoreCells.start.price", `CoreStartPrice.price),
    ("CoreCells.start.base", `CoreStartBase.base),
    ("CalibrationCells.tail.induction.rectangles", `Rectangles.rectangles),
    ("ExteriorCells.second.projection.final/∀.l.length", `SecondProjection.length),
    ("ExteriorCells.second.projection.final/∀.l.spacing", `SecondProjection.spacing),
    ("ExteriorCells.second.projection.final/∀.l.price", `SecondProjection.price),
    ("ExteriorCells.first.toFirstProjection.initial/∀", `FirstProjectionRest.initial),
    ("ExteriorCells.first.toFirstProjection.final/∀.l", `FirstProjectionRest.risk),
    ("ExteriorCells.first.toFirstProjection.final/∀.r.l", `FirstProjectionRest.spacing),
    ("ExteriorCells.first.toFirstProjection.final/∀.r.r.l", `FirstProjectionRest.offset),
    ("ExteriorCells.first.toFirstProjection.final/∀.r.r.r.l", `FirstProjectionRest.length),
    ("ExteriorCells.third.projection.final/∀.r.l/∀.length", `ThirdProjection.earlyLength),
    ("ExteriorCells.third.projection.final/∀.r.l/∀.spacing", `ThirdProjection.earlySpacing),
    ("ExteriorCells.third.projection.final/∀.r.l/∀.price", `ThirdProjection.earlyPrice),
    ("ExteriorCells.third.projection.final/∀.r.r/∀.length", `ThirdProjection.lateLength),
    ("ExteriorCells.third.projection.final/∀.r.r/∀.spacing", `ThirdProjection.lateSpacing),
    ("ExteriorCells.third.projection.final/∀.r.r/∀.price", `ThirdProjection.latePrice),
    ("ExteriorCells.third.projection.sharpen/∀.l.length", `ThirdProjection.sharpLength),
    ("ExteriorCells.third.projection.sharpen/∀.l.spacing", `ThirdProjection.sharpSpacing),
    ("ExteriorCells.third.projection.sharpen/∀.l.price", `ThirdProjection.sharpPrice),
    ("ExteriorCells.second.projection.initial/∀", `SecondProjectionRest.initial),
    ("ExteriorCells.second.projection.final/∀.l.risk", `SecondProjectionRest.risk),
    ("ExteriorCells.second.projection.final/∀.r", `SecondProjectionRest.outgoing),
    ("ExteriorCells.third.projection.initial/∀", `ThirdProjectionRest.initial),
    ("ExteriorCells.third.projection.final/∀.l", `ThirdProjectionRest.outgoing),
    ("ExteriorCells.third.projection.final/∀.r.l/∀.risk", `ThirdProjectionRest.earlyRisk),
    ("ExteriorCells.third.projection.final/∀.r.r/∀.risk", `ThirdProjectionRest.lateRisk),
    ("ExteriorCells.third.projection.sharpen/∀.l.risk", `ThirdProjectionRest.sharpRisk),
    ("ExteriorCells.third.projection.sharpen/∀.r", `ThirdProjectionRest.sharpOutgoing),
    ("CalibrationCells.final.sheet/∀.plan.pair/∀.debit", `CalLinksFinal.final_debit),
    ("CalibrationCells.final.sheet/∀.plan.pair/∀.avgA", `CalLinksFinal.final_avgA),
    ("CalibrationCells.final.sheet/∀.plan.pair/∀.avgB", `CalLinksFinal.final_avgB),
    ("CalibrationCells.final.sheet/∀.plan.pair/∀.sdA", `CalLinksFinal.final_sdA),
    ("CalibrationCells.final.sheet/∀.plan.pair/∀.sdB", `CalLinksFinal.final_sdB),
    ("CalibrationCells.fixed.sheet/∀.plan.pair/∀.debit", `CalLinksFixed.fixed_debit),
    ("CalibrationCells.fixed.sheet/∀.plan.pair/∀.avgA", `CalLinksFixed.fixed_avgA),
    ("CalibrationCells.fixed.sheet/∀.plan.pair/∀.avgB", `CalLinksFixed.fixed_avgB),
    ("CalibrationCells.fixed.sheet/∀.plan.pair/∀.sdA", `CalLinksFixed.fixed_sdA),
    ("CalibrationCells.fixed.sheet/∀.plan.pair/∀.sdB", `CalLinksFixed.fixed_sdB),
    ("CalibrationCells.tail.induction.wide.wide", `WideCurvature.wide),
    ("LocationCells.family.sheet/∀.plan.residual", `CalSheetResidual.early_residual),
    ("CalibrationCells.fixed.sheet/∀.plan.residual", `CalSheetResidual.fixed_residual),
    ("CalibrationCells.final.sheet/∀.plan.residual", `CalSheetResidual.final_residual),
    ("CoreCells.shrink.axes", `CoreShrinkWitness.axes),
    ("CoreCells.shrink.identities", `CoreShrinkWitness.identities),
    ("CoreCells.shrink.initial", `CoreShrinkWitness.initial),
    ("CoreCells.shrink.steps/∀.prices", `CoreShrinkWitness.steps_prices),
    ("CoreCells.shrink.steps/∀.phase", `CoreShrinkWitness.steps_phase),
    ("CoreCells.shrink.steps/∀.edge", `CoreShrinkWitness.steps_edge),
    ("CoreCells.shrink.steps/∀.offset", `CoreShrinkWitness.steps_offset),
    ("CoreCells.shrink.steps/∀.raw", `CoreShrinkWitness.steps_raw),
    ("CoreCells.shrink.phase", `CoreShrinkWitness.finish_phase),
    ("CoreCells.shrink.shapes", `CoreShrinkWitness.finish_shapes),
    ("CoreCells.shrink.cuts", `CoreShrinkWitness.finish_cuts),
    ("CoreCells.shrink.fifth", `CoreShrinkWitness.finish_fifth),
    ("CoreCells.shrink.entry", `CoreShrinkWitness.finish_entry),
    ("CoreCells.secant.prices", `CoreShrinkWitness.secant_prices),
    ("CalibrationCells.triples.total", `TriplesTotal.total),
    ("CalibrationCells.strip.cells", `StripCells.cells),
    ("CenterCells.table.mesh", `CenterTable.mesh_verified),
    ("CenterCells.table.rows", `CenterTable.rows_valid),
    ("CenterCells.table.cover", `CenterTable.cover_valid),
    ("CenterCells.table.binary", `CenterTable.binary_valid),
    ("CenterCells.table.start", `CenterTable.start_valid),
    ("CenterCells.table.finish", `CenterTable.finish_valid),
    ("CenterCells.table.endL", `CenterTable.endL_valid),
    ("CenterCells.table.endR", `CenterTable.endR_valid),
    ("CenterCells.table.pair", `CenterTable.pair_valid),
    ("ValueCells.first.price/∀.gradient", `ValueFirstWitness.first_gradient),
    ("ValueCells.first.price/∀.charge", `ValueFirstWitness.charge),
    ("ValueCells.first.price/∀.slopes", `ValueFirstWitness.first_slopes),
    ("ValueCells.first.price/∀.ties", `ValueFirstPrice.first_ties),
    ("ValueCells.first.price/∀.quadratic", `ValueFirstPrice.first_quadratic),
    ("ValueCells.first.price/∀.steep", `ValueFirstPrice.first_steep),
    ("ValueCells.first.rows", `ValueFirstWitness.rows),
    ("ValueCells.coordinates", `ValueFirstWitness.coordinates_cells),
    ("CalibrationCells.final.sheet/∀.numeric", `CalSheetNumeric.final_numeric),
    ("CalibrationCells.fixed.sheet/∀.numeric", `CalSheetNumeric.fixed_numeric),
    ("LocationCells.prices.table.rows/∀.close/∀.r", `TerminalPricesWitness.rows_close),
    ("LocationCells.prices.table.rows/∀.lines", `TerminalPricesWitness.rows_lines),
    ("LocationCells.prices.table.rows/∀.far", `TerminalPricesWitness.rows_far),
    ("LocationCells.prices.cells", `TerminalPricesWitness.cells),
    ("LocationCells.family.ends/∀.lower", `EndsTM.early_lower),
    ("LocationCells.family.ends/∀.upper", `EndsTM.early_upper),
    ("ShapeCells.ledger.partition.low/∀", `ShapeCert.partition_low),
    ("ShapeCells.ledger.partition.high/∀", `ShapeCert.partition_high),
    ("ShapeCells.ledger.trials/∀", `ShapeCert.trials),
    ("ShapeCells.ledger.edge/∀.localCost", `ShapeCert.localCost),
    ("ShapeCells.ledger.edge/∀.origin/∀", `ShapeCert.origin),
    ("ShapeCells.ledger.edge/∀.score/∀", `ShapeCert.score),
    ("ShapeCells.ledger.edge/∀.finish/∀", `ShapeCert.finish),
    ("ShapeCells.ledger.cut/∀.capped.l/∀", `ShapeCert.capped_left),
    ("ShapeCells.ledger.cut/∀.capped.r/∀", `ShapeCert.capped_right),
    ("ShapeCells.ledger.cut/∀.support/∀", `ShapeCert.support),
    ("ShapeCells.ledger.cut/∀.forward", `ShapeCert.forward),
    ("ShapeCells.ledger.cut/∀.backward", `ShapeCert.backward),
    ("ceilings/∀.l", `ShapeCert.minimum),
    ("ceilings/∀.r/∀.l.l", `ShapeCert.left_lo),
    ("ceilings/∀.r/∀.l.r", `ShapeCert.left_hi),
    ("ceilings/∀.r/∀.r.l.l", `ShapeCert.right_lo),
    ("ceilings/∀.r/∀.r.l.r", `ShapeCert.right_hi),
    ("ceilings/∀.r/∀.r.r.l", `ShapeCert.span_lo),
    ("ceilings/∀.r/∀.r.r.r", `ShapeCert.span_hi),
    ("ValueCells.second.price/∀.gradient", `ValueSecondWitness.second_gradient),
    ("ValueCells.second.price/∀.charge", `ValueSecondWitness.charge),
    ("ValueCells.second.price/∀.slopes", `ValueSecondWitness.second_slopes),
    ("ValueCells.second.rows", `ValueSecondWitness.rows),
    ("ValueCells.second.price/∀.ties", `ValueSecondPrice.second_ties),
    ("ValueCells.second.price/∀.quadratic", `ValueSecondPrice.second_quadratic),
    ("ValueCells.second.price/∀.steep", `ValueSecondPrice.second_steep),
    ("CenterCells.table.stepL/∀", `CenterStepsCert.stepL),
    ("CenterCells.table.stepR/∀", `CenterStepsCert.stepR),
    ("ValueCells.second.matrix", `ValueSecondMatrix.second_matrix),
    ("ValueCells.first.matrix", `ValueFirstMatrix.first_matrix),
    ("LocationCells.family.sheet/∀.plan.pair/∀.debit", `CalLinksEarly.early_debit),
    ("LocationCells.family.sheet/∀.plan.pair/∀.avgA", `CalLinksEarly.early_avgA),
    ("LocationCells.family.sheet/∀.plan.pair/∀.avgB", `CalLinksEarly.early_avgB),
    ("LocationCells.family.sheet/∀.plan.pair/∀.sdA", `CalLinksEarly.early_sdA),
    ("LocationCells.family.sheet/∀.plan.pair/∀.sdB", `CalLinksEarly.early_sdB),
    ("LocationCells.family.sheet/∀.numeric", `CalSheetNumeric.early_numeric),
    ("CoreCells.shrink.steps/∀.rows", `CoreStepsCert.steps),
    ("CoreCells.secant.tests", `CoreStepsCert.tests)]

/-- Theorems made by `Discharge.Auto`, named by their field path. -/
def automatic (env : Environment) : List (String × Name) :=
    env.constants.fold (init := []) fun acc n c =>
        let base := `Witsenhausen.Anchor.Discharge
        if (base ++ `Auto).isPrefixOf n && !n.isInternal && c.isThm then
            let path := (n.componentsRev.take (n.getNumParts - 4)).reverse
            if (path.head?.map (·.toString.endsWith "Cells")).getD false then
                (".".intercalate (path.map (·.toString)), n.replacePrefix base .anonymous) :: acc
            else acc
        else acc

def checkFields : MetaM Unit := do
    let info ← getConstInfo ``Witsenhausen.Anchor.Discharge.global_certificate_witnessed
    let all := discharged ++ automatic (← getEnv)
    forallTelescope info.type fun args _ => do
        for (path, thm) in all do
            let root :: rest := (path.replace "/∀" ".∀").splitOn "." | throwError "bad path {path}"
            let mut hyp := none
            for x in args do
                let ty ← inferType x
                if ty.getAppFn.constName?.map (·.lastComponentAsString) == some root then
                    hyp := some ty
            let some T := hyp | throwError "no premise {root}"
            let fty ← fieldAt T (rest.map Name.mkSimple)
            let thm := `Witsenhausen.Anchor.Discharge ++ thm
            let tty := (← getConstInfo thm).type
            unless ← isDefEq fty tty do
                throwError "{thm} does not match {path}:{indentExpr fty}\nvs{indentExpr tty}"
        logInfo m!"{all.length} premise fields match their theorems ({discharged.length} by hand)"

/-- Fields of a structure type that do not depend on earlier fields. -/
partial def fieldsOf (T : Expr) : MetaM (Array (Name × Expr)) := do
    let env ← getEnv
    let T ← whnfR T
    if let some (a, b) := T.and? then return #[(`l, a), (`r, b)]
    let .const c lvls := T.getAppFn | return #[]
    unless isStructure env c do
        let some u ← unfoldDefinition? T | return #[]
        return ← fieldsOf u
    let mut out := #[]
    for f in getStructureFields env c do
        let some proj := getProjFnForField? env c f | continue
        let ty ← withLocalDeclD `self T fun self => do
            let t ← inferType (mkApp (mkAppN (mkConst proj lvls) T.getAppArgs) self)
            return if t.containsFVar self.fvarId! then none else some t
        if let some ty := ty then out := out.push (f, ty)
    return out

abbrev TheoremIndex := Std.HashMap HeadIndex (List (Name × Expr))

/-- Group closed theorem types by the head of their reducible weak head
normal form. Preserve the original environment order within each group.
Candidates still have to pass the same definitional equality check. -/
def indexTheorems (env : Environment) : MetaM TheoremIndex := do
    env.constants.foldM (init := {}) fun index n c => do
        unless c.isThm && !n.isInternal && (`Witsenhausen.Anchor.Discharge).isPrefixOf n &&
                !c.type.hasFVar do return index
        let key := (← whnfR c.type).toHeadIndex
        return index.insert key ((n,c.type) :: index.getD key [])

/-- Every premise field (at any depth) that some Discharge theorem proves. -/
partial def scan (thms : TheoremIndex) (path : String) (T : Expr)
        (hits : IO.Ref (Array (String × Name))) : MetaM Unit := do
    if !T.hasFVar then
        let key := (← whnfR T).toHeadIndex
        for (n, ty) in thms.getD key [] do
            if ← withReducible (isDefEq T ty) then
                hits.modify (·.push (path, n))
                return
    for (f, ty) in ← fieldsOf T do
        scan thms (path ++ "." ++ f.toString) ty hits

/-- Check all declarations in the project modules, including generated and
private declarations. Keep one visited set for the entire dependency graph.
Lean can merge declarations of the same name and type across modules. In
that case inspect the dependencies of each original proof as well. -/
def checkAxioms (env : Environment) : MetaM Unit := do
    let allowed := #[``propext, ``Classical.choice, ``Quot.sound]
    let kernel := env.checked.get
    let inspect (name : Name) (visited : NameSet) : MetaM NameSet := do
        unless (kernel.find? name).isSome do throwError "missing declaration {name}"
        let (_, state) := ((CollectAxioms.collect name).run env).run { visited }
        for a in state.axioms do
            unless allowed.contains a do throwError "{name} uses axiom {a}"
        return state.visited
    let names := env.header.moduleNames
    let mut visited : NameSet := {}
    let mut modules := 0
    let mut declarations := 0
    let mut shared := 0
    let mut replaced := 0
    for i in [:names.size] do
        let mod := names[i]!
        unless (`Discharge).isPrefixOf mod || Auto.projectModule mod do continue
        modules := modules + 1
        for ci in env.header.moduleData[i]!.constants do
            let name := ci.name
            let some idx := env.getModuleIdxFor? name | throwError "missing owner of {name}"
            let some current := kernel.find? name | throwError "missing {name} in {mod}"
            if let .axiomInfo _ := ci then throwError "new axiom {name} in {mod}"
            visited ← inspect name visited
            declarations := declarations + 1
            if idx.toNat != i then shared := shared + 1
            if ci.value? true != current.value? true then
                let some proof := ci.value? true | throwError "missing proof of {name}"
                replaced := replaced + 1
                for dep in proof.getUsedConstants do
                    visited ← inspect dep visited
    -- Check declarations made by this file, including global_certificate_witnessed.
    let localNames := env.constants.foldStage2 (fun acc n _ => n :: acc) []
    for n in localNames do
        visited ← inspect n visited
    unless modules > 0 && declarations > 0 do throwError "empty project audit"
    logInfo m!"{declarations} declarations in {modules} imported project modules \
        ({shared} shared names, {replaced} replaced proofs) and {localNames.length} local \
        declarations use only propext, Classical.choice, Quot.sound"

set_option maxHeartbeats 20000000 in
run_cmd liftTermElabM do
    let env ← getEnv
    checkFields
    checkAxioms env
    let thms ← indexTheorems env
    let info ← getConstInfo ``Witsenhausen.Anchor.Discharge.global_certificate_witnessed
    let hits ← IO.mkRef #[]
    forallTelescope info.type fun args _ => do
        for x in args do
            let ty ← inferType x
            if ← isProp ty then
                let path := ty.getAppFn.constName?.map (·.lastComponentAsString) |>.getD "?"
                scan thms path ty hits
    let hits ← hits.get
    let hits := hits ++ (discharged.toArray.filterMap fun (p, n) =>
        if hits.any (·.1 == p) then none else some (p, `Witsenhausen.Anchor.Discharge ++ n))
    if (← Core.getMessageLog).hasErrors then return
    IO.FS.writeFile "discharge/coverage.txt"
        ("\n".intercalate (hits.toList.map fun (p, n) => s!"{p}\t{n}") ++ "\n")
    logInfo m!"{hits.size} premise fields are proved by Discharge theorems:\n{
        "\n".intercalate (hits.toList.map fun (p, n) => s!"{p} ← {n}")}"

end Witsenhausen.Anchor.Discharge.Check
