import Discharge.Phi
import Discharge.Rounds
import Discharge.RoundsCells
import Discharge.Exp
import Discharge.Scalars
import Discharge.Gaussian
import Discharge.Tail
import Discharge.Normal
import Discharge.Tails
import Discharge.Crest
import Discharge.Crests
import Discharge.Guard
import Discharge.Guards
import Discharge.Shell
import Discharge.Jump
import Discharge.Jumps
import Discharge.Charge
import Discharge.Truncated
import Discharge.Ceiling
import Discharge.Ceilings
import Discharge.Screen
import Discharge.Screens
import Discharge.Sides
import Discharge.SideScreens
import Discharge.SideProofs
import Discharge.Triples
import Discharge.Elementary
import Discharge.Edges
import Discharge.Afford
import Discharge.Affords
import Discharge.Launch
import Discharge.Alerts
import Discharge.Incident
import Discharge.Pairs
import Discharge.Enter
import Discharge.Reveals
import Discharge.Slope
import Discharge.Inside
import Discharge.Moves
import Discharge.Radius
import Discharge.Middle
import Discharge.HalfRate
import Discharge.Both
import Discharge.Masses
import Discharge.FirstPaid
import Discharge.FirstSides
import Discharge.Steps
import Discharge.StepCells
import Discharge.Linear
import Discharge.LinearCells
import Discharge.Rough
import Discharge.RoughCells
import Discharge.Inner
import Discharge.InnerCells
import Discharge.Series
import Discharge.RankBinary
import Discharge.RankMixed
import Discharge.RankCells
import Discharge.BoardEnds
import Discharge.Floor
import Discharge.Floors
import Discharge.Location
import Discharge.Locations
import Discharge.OneCells
import Discharge.EarlyBoard
import Discharge.QuickLeaves
import Discharge.CrossBounds
import Discharge.DualIncident
import Discharge.SamePartials
import Discharge.OppositeCells
import Discharge.Mixture
import Discharge.Cross
import Discharge.CeilingsAndScalars
import Discharge.ProjectionFirst
import Discharge.CoreAndValueScalars
import Discharge.TailInduction
import Discharge.CoreExclusion
import Discharge.StripAndFamily
import Discharge.LateralTwo
import Discharge.ExteriorRank
import Discharge.Calibration
import Discharge.CalibrationLinks
import Discharge.CalibrationMean
import Discharge.TailInductionRest
import Discharge.NearCurvature
import Discharge.ProjectionOuter
import Discharge.LocationSheets
import Discharge.FifthCompareRest
import Discharge.LateralTwoRest
import Discharge.CoreStart
import Discharge.SeventhExclusion
import Discharge.FirstProjection
import Discharge.ScalarIntegrals
import Discharge.CoreStartPrice
import Discharge.CoreStartBase
import Discharge.Rectangles
import Discharge.SecondProjection
import Discharge.EndsFinal
import Discharge.EndsEarly
import Discharge.FirstProjectionRest
import Discharge.ThirdProjection
import Discharge.SecondProjectionRest
import Discharge.ThirdProjectionRest
import Discharge.CalLinksFinal
import Discharge.CalLinksFixed
import Discharge.WideCurvature
import Discharge.CalSheetResidual
import Discharge.CoreShrinkWitness
import Discharge.TriplesTotal
import Discharge.StripCells
import Discharge.CenterTableWitness
import Discharge.ValueFirstWitness
import Discharge.ValueFirstSheetR
import Discharge.ValueFirstPrice
import Discharge.CalSheetNumeric
import Discharge.CalSheetNumericFixed
import Discharge.TerminalPricesWitness
import Discharge.ShapeCert
import Discharge.ValueSecondWitness
import Discharge.ValueSecondPrice
import Discharge.CenterStepsCert
import Discharge.ValueSecondMatrix
import Discharge.ValueFirstMatrix
import Discharge.CalSheetNumericEarly
import Discharge.CoreStepsCert.Verified
import Discharge.Asymptotic
import Discharge.ShapeCert.Verified
import Discharge.Auto

/-! The canonical Gaussian benchmark.

The finite certificates use one set of witnesses. The theorem
`global_optimality` applies the analytic reduction to these witnesses.
The final theorems give the optimality criterion, the value and the jump law.
-/

namespace Witsenhausen.Anchor.Discharge

theorem center_cells : CenterCells CenterTableWitness.D where
    trial := {
        quadratic := trial_quadratic
        moments := ScalarIntegrals.trial_moments
    }
    table := {
        mesh := CenterTable.mesh_verified
        rows := CenterTable.rows_valid
        cover := CenterTable.cover_valid
        binary := CenterTable.binary_valid
        start := CenterTable.start_valid
        finish := CenterTable.finish_valid
        stepL := CenterStepsCert.stepL
        stepR := CenterStepsCert.stepR
        endL := CenterTable.endL_valid
        endR := CenterTable.endR_valid
        pair := CenterTable.pair_valid
    }
    floor := {
        short := floor_short
        long := CrossBounds.floor_long
        near := floor_near
        apart := CrossBounds.floor_apart
    }
    pairs := {
        away := CrossBounds.pairs_away
        radius := pairs_radius
    }
    incident := {
        initial := incident_initial
        first := DualIncident.incident_first
        second := DualIncident.incident_second
        next := CrossBounds.incident_next
        backward := incident_backward
    }
    middle := {
        mass := middle_mass
        start := middle_start
        stop := middle_stop
        payment l r d e R t a h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11 := {
            limits :=
                QuickLeaves.middle_payment_limits l r d e R t a h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11
            data :=
                StrictSide.middle_payment_data l r d e R t a h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11
        }
    }
    gaussian := {
        absolute := gaussian_absolute
        truncated := gaussian_truncated
    }
    iteration := rounds_centers_iteration

theorem exterior_cells : ExteriorCells where
    first := {
        toFirstProjection := {
            exit := LateralTwo.first_exit
            coarse := first_coarse
            fine := first_fine
            initial := FirstProjectionRest.initial
            final q h1 h2 := ⟨
                FirstProjectionRest.risk q h1 h2,
                ⟨
                    FirstProjectionRest.spacing q h1 h2,
                    ⟨
                        FirstProjectionRest.offset q h1 h2,
                        ⟨
                            FirstProjectionRest.length q h1 h2,
                            FirstProjection.price q h1 h2
                        ⟩
                    ⟩
                ⟩
            ⟩
        }
        masses := first_masses
        right := {
            starts := first_right_starts
            paid := first_right_paid
        }
        left := {
            starts := first_left_starts
            paid := first_left_paid
        }
        reveal := first_reveal
        rounds := rounds_firstSide_rounds
        sharp := {
            starts := first_sharp_starts
            paid := first_sharp_paid
        }
        finish := rounds_firstSide_finish
    }
    rank := {
        second := {
            width := Auto.ExteriorCells.rank.second.width
            positive := Auto.ExteriorCells.rank.second.positive
            price := Auto.ExteriorCells.rank.second.price
            next := Auto.ExteriorCells.rank.second.next
            first := RankMixed.second_first
            last := RankBinary.second_last
        }
        third := {
            width := Auto.ExteriorCells.rank.third.width
            positive := Auto.ExteriorCells.rank.third.positive
            price := Auto.ExteriorCells.rank.third.price
            next := Auto.ExteriorCells.rank.third.next
            first := ExteriorRank.third_first
            last := ExteriorRank.third_last
        }
        early := {
            width := Auto.ExteriorCells.rank.early.width
            positive := Auto.ExteriorCells.rank.early.positive
            price := Auto.ExteriorCells.rank.early.price
            next := Auto.ExteriorCells.rank.early.next
            first := ExteriorRank.early_first
            last := ExteriorRank.early_last
        }
        late := {
            width := Auto.ExteriorCells.rank.late.width
            positive := Auto.ExteriorCells.rank.late.positive
            price := Auto.ExteriorCells.rank.late.price
            next := Auto.ExteriorCells.rank.late.next
            first := ExteriorRank.late_first
            last := ExteriorRank.late_last
        }
    }
    second := {
        level := ⟨
            {
                low := Auto.ExteriorCells.second.level.l.low
                positive := Auto.ExteriorCells.second.level.l.positive
                slope := Auto.ExteriorCells.second.level.l.slope
                radius := second_radius
                local_rate := second_local_rate
            },
            LateralTwo.second_exit
        ⟩
        projection := {
            rough := second_rough
            sharp := second_sharp_moments
            initial := SecondProjectionRest.initial
            final q h1 := ⟨
                {
                    length := SecondProjection.length q h1
                    spacing := SecondProjection.spacing q h1
                    price := SecondProjection.price q h1
                    risk := SecondProjectionRest.risk q h1
                },
                SecondProjectionRest.outgoing q h1
            ⟩
        }
        slope := {
            near := screen_second_near_proved
            mid := screen_second_mid_proved
            far := screen_second_far_proved
            final := screen_second_final_proved
            rough := rounds_inverse_rough
            sharp := rounds_inverse_sharp
        }
    }
    third := {
        level := ⟨
            {
                low := Auto.ExteriorCells.third.level.l.low
                positive := Auto.ExteriorCells.third.level.l.positive
                slope := Auto.ExteriorCells.third.level.l.slope
                radius := third_radius
                local_rate := third_local_rate
            },
            LateralTwo.third_exit
        ⟩
        projection := {
            rough := third_rough
            sharp := third_sharp_moments
            late := third_late_moments
            initial := ThirdProjectionRest.initial
            final q t d h1 h2 := ⟨
                ThirdProjectionRest.outgoing q t d h1 h2,
                ⟨
                    fun h3 => {
                        length := ThirdProjection.earlyLength q t d h1 h2 h3
                        spacing := ThirdProjection.earlySpacing q t d h1 h2 h3
                        price := ThirdProjection.earlyPrice q t d h1 h2 h3
                        risk := ThirdProjectionRest.earlyRisk q t d h1 h2 h3
                    },
                    fun h3 => {
                        length := ThirdProjection.lateLength q t d h1 h2 h3
                        spacing := ThirdProjection.lateSpacing q t d h1 h2 h3
                        price := ThirdProjection.latePrice q t d h1 h2 h3
                        risk := ThirdProjectionRest.lateRisk q t d h1 h2 h3
                    }
                ⟩
            ⟩
            sharpen q t d h1 h2 h3 h4 h5 h6 := ⟨
                {
                    length := ThirdProjection.sharpLength q t d h1 h2 h3 h4 h5 h6
                    spacing := ThirdProjection.sharpSpacing q t d h1 h2 h3 h4 h5 h6
                    price := ThirdProjection.sharpPrice q t d h1 h2 h3 h4 h5 h6
                    risk := ThirdProjectionRest.sharpRisk q t d h1 h2 h3 h4 h5 h6
                },
                ThirdProjectionRest.sharpOutgoing q t d h1 h2 h3 h4 h5 h6
            ⟩
        }
        first := screen_third_first_proved
        second := screen_third_second_proved
        last := screen_third_last_proved
        rough := rounds_third_rough
        sharp := rounds_third_sharp
        finish := rounds_third_finish
    }
    fourth := {
        early := ⟨
            {
                low := Auto.ExteriorCells.fourth.early.l.low
                positive := Auto.ExteriorCells.fourth.early.l.positive
                slope := Auto.ExteriorCells.fourth.early.l.slope
                radius := early_radius
                local_rate := early_local_rate
            },
            LateralTwo.early_exit
        ⟩
        late := ⟨
            {
                low := Auto.ExteriorCells.fourth.late.l.low
                positive := Auto.ExteriorCells.fourth.late.l.positive
                slope := Auto.ExteriorCells.fourth.late.l.slope
                radius := late_radius
                local_rate := late_local_rate
            },
            LateralTwo.late_exit
        ⟩
        first := screen_fourth_first_proved
        second := screen_fourth_second_proved
        last := screen_fourth_last_proved
        rough := rounds_fourth_rough
        sharp := rounds_fourth_sharp
        final := rounds_fourth_final
    }

theorem shape_convexity : Shape.Convexity where
    individual := {
        tilt := individual_tilt
        var := individual_var
        bill := individual_bill
    }
    mixture := Mixture.mixture_cells
    kernel := {
        same := {
            cross := kernel_same_cross
            partials := SamePartials.same_partials
            tails := same_tails
        }
        opposite := OppositeCells.opposite_cells
    }

theorem shape_ratios : Shape.RatioCells where
    cuts := {
        center := cuts_center
        incident := cuts_incident
        decreasing := cuts_decreasing
        v := cuts_v
        u := cuts_u
        pilot := cuts_pilot
        late := cuts_late
        truncated := cuts_truncated
    }
    tests := {
        omitted := guard_omitted
        medium := guard_medium
        wide := guard_wide
        outer := guard_outer
        extreme := guard_extreme
    }

theorem calibration_cells : CalibrationCells where
    tail := {
        projection := {
            moments := fifth_moments
            compare q h1 h2 := ⟨
                {
                    length := fifth_compare_length q h1 h2
                    price := fifth_compare_price q h1 h2
                    spacing := FifthCompareRest.spacing q h1 h2
                    risk := FifthCompareRest.risk q h1 h2
                },
                FifthCompareRest.outgoing q h1 h2
            ⟩
        }
        launch := {
            mass := launch_mass
            derivative := TailInductionRest.launch_derivative
        }
        induction := {
            jump := {
                early := jump_early
                cost := jump_cost
                fifth := jump_fifth
                floor := jump_floor
                end_lt := jump_end_lt
                sum := jump_sum
            }
            concentration := {
                atom := {
                    curvature := TailInductionRest.atom_curvature
                    decay := TailInductionRest.atom_decay
                }
                pair := {
                    solo := pair_solo
                    both := pair_both
                    bounds r w x h1 h2 h3 := {
                        limits := pair_limits r w x h1 h2 h3
                    }
                }
                slope := {
                    near := half_near
                    far := slope_far
                }
                zero := concentration_zero
                reserve := concentration_reserve
                first := concentration_first
                second := concentration_second
                left := concentration_left
                right := concentration_right
                low := concentration_low
            }
            wide := {
                near := {
                    curvature := NearCurvature.near_curvature
                }
                exceptional := wide_exceptional
                wide := WideCurvature.wide
            }
            miss := {
                half := miss_half
                tail := miss_tail
            }
            alert := {
                early := alert_early
                middle := alert_middle
                small := alert_small
            }
            probe := {
                mass := probe_mass
                remote := probe_remote
            }
            trigger := {
                small := trigger_small
                large := trigger_large
            }
            rectangles := Rectangles.rectangles
        }
    }
    final := {
        y := final_y
        mean := Calibration.Mean.mean
        sheet q h1 := {
            plan := {
                adjacent := BoardEnds.final_adjacent q h1
                matchCut := BoardEnds.final_match q h1
                nominal := Calibration.moving_nominal q h1
                actual := Calibration.moving_actual q h1
                pair j := {
                    box := Calibration.moving_box q h1 j
                    ratio := Calibration.moving_ratio q h1 j
                    debit := CalLinksFinal.final_debit q h1 j
                    avgA := CalLinksFinal.final_avgA q h1 j
                    avgB := CalLinksFinal.final_avgB q h1 j
                    sdA := CalLinksFinal.final_sdA q h1 j
                    sdB := CalLinksFinal.final_sdB q h1 j
                }
                residual := CalSheetResidual.final_residual q h1
            }
            numeric := CalSheetNumeric.final_numeric q h1
        }
        ends q h1 := {
            left := BoardEnds.ends_left q h1
            right := BoardEnds.ends_right q h1
            l := BoardEnds.ends_l q h1
            r := BoardEnds.ends_r q h1
            lower := EndsTM.final_lower q h1
            upper := EndsTM.final_upper q h1
        }
    }
    ranks := {
        fixed := rank_fixed
        final := rank_final
    }
    triples := {
        profiles := {
            base := triples_base
            inside := triples_inside
            moves := triples_moves
        }
        order := triples_order
        total := TriplesTotal.total
    }
    strip := {
        mass := {
            least := strip_least
            most := strip_most
            charge := strip_charge
            density := strip_density
        }
        binary := {
            left := {
                positive := Auto.CalibrationCells.strip.binary.left.positive
                left := earlier_left
                right := earlier_right
                test := StrictSide.binary_left_test
            }
            right := {
                positive := Auto.CalibrationCells.strip.binary.right.positive
                left := reflected_left
                right := reflected_right
                test := StrictSide.binary_right_test
            }
        }
        cells := StripCells.cells
    }
    fixed := {
        mass := fixed_mass
        sheet q h1 := {
            plan := {
                adjacent := BoardEnds.fixed_adjacent q h1
                matchCut := BoardEnds.fixed_match q h1
                nominal := Calibration.fixed_nominal q h1
                actual := Calibration.fixed_actual q h1
                pair j := {
                    box := Calibration.fixed_box q h1 j
                    ratio := Calibration.fixed_ratio q h1 j
                    debit := CalLinksFixed.fixed_debit q h1 j
                    avgA := CalLinksFixed.fixed_avgA q h1 j
                    avgB := CalLinksFixed.fixed_avgB q h1 j
                    sdA := CalLinksFixed.fixed_sdA q h1 j
                    sdB := CalLinksFixed.fixed_sdB q h1 j
                }
                residual := CalSheetResidual.fixed_residual q h1
            }
            numeric := CalSheetNumeric.fixed_numeric q h1
        }
    }

theorem location_cells : LocationCells TerminalPricesWitness.T where
    kernel := {
        common := {
            same := {
                cross := kernel_same_cross
                partials := SamePartials.same_partials
                tails := same_tails
            }
            opposite := OppositeCells.opposite_cells
        }
        wide := {
            cross := kernel_wide_cross
            near := kernel_wide_near
            partials := SamePartials.outer_partials
            tails := outer_tails
        }
        cross := Cross.cross_cells
    }
    family := {
        w := family_w
        mean := family_mean
        cut := family_cut
        sheet e h1 h2 := {
            plan := {
                adjacent := EarlyBoard.early_adjacent e h1 h2
                matchCut := EarlyBoard.early_match e h1 h2
                actual := EarlyBoard.early_actual e h1 h2
                nominal := EarlyBoard.early_nominal e h1 h2
                pair j := {
                    box := LocationSheets.early_box e h1 h2 j
                    ratio := LocationSheets.early_ratio e h1 h2 j
                    avgA := CalLinksEarly.early_avgA e h1 h2 j
                    avgB := CalLinksEarly.early_avgB e h1 h2 j
                    debit := CalLinksEarly.early_debit e h1 h2 j
                    sdA := CalLinksEarly.early_sdA e h1 h2 j
                    sdB := CalLinksEarly.early_sdB e h1 h2 j
                }
                residual := CalSheetResidual.early_residual e h1 h2
            }
            numeric := CalSheetNumeric.early_numeric e h1 h2
        }
        ends := fun e h1 h2 => {
            left := EarlyBoard.early_ends_left e h1 h2
            right := EarlyBoard.early_ends_right e h1 h2
            l := EarlyBoard.early_ends_l e h1 h2
            r := EarlyBoard.early_ends_r e h1 h2
            lower := EndsTM.early_lower e h1 h2
            upper := EndsTM.early_upper e h1 h2
        }
    }
    prices := {
        table := {
            check := {
                positive := Auto.LocationCells.prices.table.check.positive
                left := terminal_left
                right := terminal_right
                test := LocationSheets.terminal_test
            }
            rows := fun i => {
                range := QuickLeaves.terminal_knot_range i
                close := fun d h1 => ⟨
                    QuickLeaves.terminal_close_threshold i d h1,
                    TerminalPricesWitness.rows_close i d h1
                ⟩
                lines := TerminalPricesWitness.rows_lines i
                far := TerminalPricesWitness.rows_far i
            }
        }
        cells := TerminalPricesWitness.cells
        minimum := prices_minimum
        refined := prices_refined
    }
    crossing := {
        projection := {
            moments := fifth_moments
            compare := fun q h1 h2 => ⟨
                {
                    length := fifth_compare_length q h1 h2
                    price := fifth_compare_price q h1 h2
                    spacing := FifthCompareRest.spacing q h1 h2
                    risk := FifthCompareRest.risk q h1 h2
                },
                FifthCompareRest.outgoing q h1 h2
            ⟩
        }
        band := {
            exit := {
                enter := {
                    low := Auto.LocationCells.crossing.band.exit.enter.low
                    positive := Auto.LocationCells.crossing.band.exit.enter.positive
                    slope := Auto.LocationCells.crossing.band.exit.enter.slope
                    radius := enter_radius
                    local_rate := enter_local_rate
                }
                force := FifthGain.exit_force
            }
            tests := {
                width := Auto.LocationCells.crossing.band.tests.width
                positive := Auto.LocationCells.crossing.band.tests.positive
                price := Auto.LocationCells.crossing.band.tests.price
                next := Auto.LocationCells.crossing.band.tests.next
                first := LocationSheets.fifth_first
                last := LocationSheets.fifth_last
            }
            screen := screen_fifth_screen_proved
            sharp := rounds_fifth_sharp
        }
        location := Loc.location_columns
    }

theorem lateral_cells : LateralCells where
    steps := {
        gap := steps_gap
        middle := Steps.test_middle
        infinite := steps_infinite
    }
    rows := {
        one := One.one_cells
        two := {
            floor := LateralTwo.two_floor
            tests D c u h1 h2 h3 a p q h4 := ⟨
                {
                    weight := LateralTwo.tests_weight D c u h1 h2 h3 a p q h4
                    omega := LateralTwo.tests_omega D c u h1 h2 h3 a p q h4
                    slope := LateralTwoRest.tests_slope D c u h1 h2 h3 a p q h4
                },
                LateralTwoRest.tests_limits D c u h1 h2 h3 a p q h4
            ⟩
        }
    }

/-- Both matrix bounds use the fee vectors and Gram witnesses of their row
tests. The exclusion and feasible-cost bounds are independent of the layout. -/
theorem value_cells :
        ValueCells ValueFirstWitness.r ValueFirstWitness.M
            ValueSecondWitness.t ValueSecondWitness.N where
    first := {
        reference := ValueFirstWitness.first_reference
        price X hX hv := {
            width := QuickLeaves.first_price_width X hX hv
            gradient := ValueFirstWitness.gradient
            quadratic := ValueFirstPrice.first_quadratic X hX hv
            charge := ValueFirstWitness.charge X hX hv
            slopes := ValueFirstWitness.slopes
            ties := ValueFirstPrice.first_ties X hX hv
            steep := ValueFirstPrice.first_steep X hX hv
        }
        matrix := ValueFirstMatrix.first_matrix
        rows := ValueFirstWitness.rows
    }
    coordinates := ValueFirstWitness.coordinates_cells
    excluded := {
        loss := {
            negative := ⟨negative_prior, negative_next⟩
            corners := ⟨corners_early, corners_old, corners_recent, corners_excess⟩
            price := loss_price
            rate := loss_rate
        }
        prices := ⟨prices_floor, prices_ceiling⟩
        excluded := SeventhExclusion.seventh_excluded
    }
    second := {
        reference := ScalarIntegrals.second_reference
        price X hX hv := {
            width := QuickLeaves.second_price_width X hX hv
            gradient := ValueSecondWitness.gradient
            quadratic := ValueSecondPrice.second_quadratic X hX hv
            charge := ValueSecondWitness.charge X hX hv
            slopes := ValueSecondWitness.slopes
            ties := ValueSecondPrice.second_ties X hX hv
            steep := ValueSecondPrice.second_steep X hX hv
        }
        matrix := ValueSecondMatrix.second_matrix
        rows := ValueSecondWitness.rows
    }
    witness := ⟨ScalarIntegrals.witness_base, ScalarIntegrals.witness_exterior⟩

theorem core_cells : CoreCells CoreShrinkWitness.s CoreShrinkWitness.R where
    exclusion := core_exclusion
    start := {
        tube := QuickLeaves.core_start_tube
        base := CoreStartBase.base
        slope := CoreStart.slope
        price := CoreStartPrice.price
    }
    shrink := {
        axes := CoreShrinkWitness.axes
        identities := CoreShrinkWitness.identities
        initial := CoreShrinkWitness.initial
        phase := CoreShrinkWitness.finish_phase
        shapes := CoreShrinkWitness.finish_shapes
        cuts := CoreShrinkWitness.finish_cuts
        fifth := CoreShrinkWitness.finish_fifth
        entry := CoreShrinkWitness.finish_entry
        steps := fun j => {
            prices := CoreShrinkWitness.steps_prices j
            phase := CoreShrinkWitness.steps_phase j
            edge := CoreShrinkWitness.steps_edge j
            offset := CoreShrinkWitness.steps_offset j
            raw := CoreShrinkWitness.steps_raw j
            rows := CoreStepsCert.steps j
        }
    }
    secant := {
        prices := CoreShrinkWitness.secant_prices
        tests := CoreStepsCert.tests
    }

theorem stageA_verified : StageA := stageA center_cells

theorem stageB_verified : StageB := stageB center_cells exterior_cells

theorem stageD_verified : StageD :=
    stageD center_cells exterior_cells shape_ratios location_cells

theorem stageE_verified : StageE :=
    stageE center_cells exterior_cells shape_ratios location_cells calibration_cells

theorem stageF_verified : StageF :=
    stageF ⟨center_cells, exterior_cells, shape_ratios, location_cells, calibration_cells⟩
        core_cells

theorem stageG_verified : StageG := stageG lateral_cells

theorem stageH_verified : StageH := stageH value_cells

theorem shape_cells : ShapeCells ShapeCert.Q.scores ShapeCert.Q.ledger where
    ledger := ShapeCert.ledger_of_polygons ShapeCert.all_tables
    convexity := shape_convexity
    ratios := shape_ratios

theorem stageC_verified : StageC ShapeCert.Q.scores :=
    stageC center_cells exterior_cells shape_cells

theorem global_optimality : GlobalSolution ∧ Enclosure :=
    global_certificate (Q := ShapeCert.Q)
        center_cells exterior_cells shape_cells ShapeCert.ceilings
        location_cells calibration_cells core_cells lateral_cells value_cells

private theorem verified_stages : ThroughG ShapeCert.Q.scores :=
    ⟨stageA_verified, stageB_verified, stageC_verified, ShapeCert.Q.six ShapeCert.ceilings,
        stageD_verified, stageE_verified, stageF_verified, stageG_verified⟩

open MeasureTheory Function Set Filter Parameters
open scoped Topology

namespace Jumps

variable {s r : ℝ → ℝ} {p : Policy} {a : Chart}

private theorem common {x y : ℝ} (h : s =ᵐ[source] r) (xy : x < y) :
        ∃ z ∈ Ioo x y, s z = r z := by
    by_contra! none
    have zero : source (Ioo x y) = 0 :=
        measure_mono_null (fun z hz => none z hz) h
    exact (Anchor.source_Ioo xy).ne' (by rw [measureReal_def, zero, ENNReal.toReal_zero])

private theorem trace_le (hs : Monotone s) (hr : Monotone r)
        (h : s =ᵐ[source] r) (x : ℝ) :
        leftLim s x ≤ leftLim r x ∧ rightLim r x ≤ rightLim s x := by
    constructor
    · apply le_of_tendsto (hs.tendsto_leftLim x)
      filter_upwards [self_mem_nhdsWithin] with y hy
      obtain ⟨z, ⟨u,v⟩, e⟩ := common h (show y < x from hy)
      exact (hs u.le).trans (e ▸ hr.le_leftLim v)
    · apply ge_of_tendsto (hs.tendsto_rightLim x)
      filter_upwards [self_mem_nhdsWithin] with y hy
      obtain ⟨z, ⟨u,v⟩, e⟩ := common h (show x < y from hy)
      exact (hr.rightLim_le u).trans (e ▸ hs v.le)

private theorem traces (hs : Monotone s) (hr : Monotone r)
        (h : s =ᵐ[source] r) (x : ℝ) :
        leftLim s x = leftLim r x ∧ rightLim s x = rightLim r x := by
    obtain ⟨u,v⟩ := trace_le hs hr h x
    obtain ⟨w,z⟩ := trace_le hr hs h.symm x
    exact ⟨le_antisymm u w, le_antisymm z v⟩

private theorem strict (hp : Stationary p) (hs : Monotone s)
        (h : s =ᵐ[source] p.signal) : StrictMono s := by
    intro x y xy
    have sep : rightLim p.signal x < leftLim p.signal y := by
        apply lt_of_le_of_ne (hp.ordered.rightLim_le_leftLim xy)
        intro e
        have u := hp.euler x _ (Or.inr rfl)
        have v := hp.euler y _ (Or.inl e)
        linarith only [u.unique v, xy]
    rw [← (traces hs hp.ordered h x).2, ← (traces hs hp.ordered h y).1] at sep
    exact lt_of_le_of_lt (hs.le_rightLim le_rfl) (sep.trans_le (hs.leftLim_le le_rfl))

private def size (s : ℝ → ℝ) (x : ℝ) : Prop :=
    max (0.063 * |x|) (0.0608 * max |leftLim s x| |rightLim s x|) <
        rightLim s x - leftLim s x

private theorem tail_size (u : Root p a) (n : ℕ) : size p.signal (a.cut false n) := by
    let x := a.cut false n
    let y := a.prev false n
    let b := after p false x
    let c := before p false x
    let d := jumpDistance p false y x
    have z := u.geometry false n
    have hi : x ≤ 15*d := z.scale.2
    have lo : 4*d ≤ x := z.scale.1
    have pos : 8.4 ≤ d := z.distance.1
    have off : 0.41*d ≤ b-x := z.offset.1
    have cap : b-x ≤ 0.55*d := z.offset.2
    have length : x-y ≤ 1.24*d := z.step.2
    have span : c - after p false y ≤ (x-y)/23 := Lateral.past_span u false n
    have eq : d = b - after p false y := rfl
    have ord : after p false y ≤ c :=
        (u.equations.ordered_side false).rightLim_le_leftLim (Lateral.root_ord u false n)
    have cp : 0 ≤ c := by linarith only [lo, pos, off, eq, ord]
    have bp : c ≤ b := (u.equations.ordered_side false).leftLim_le_rightLim le_rfl
    change max (0.063 * |x|) (0.0608 * max |c| |b|) < b-c
    rw [abs_of_nonneg (show 0 ≤ x by linarith only [lo,pos]), abs_of_nonneg cp,
        abs_of_nonneg (cp.trans bp), max_eq_right bp, max_lt_iff]
    constructor <;> linarith only [hi, pos, cap, length, span, eq]

private theorem inner_size (u : Root p a) {x : ℝ} (small : x ∈ Icc (0 : ℝ) 32)
        (jump : 5 < gap p false x) : size p.signal x := by
    have l : p.signal (-33) ≤ leftLim p.signal x :=
        u.equations.ordered.le_leftLim (by linarith [small.1])
    have b : rightLim p.signal x ≤ p.signal 33 :=
        u.equations.ordered.rightLim_le (by linarith [small.2])
    have k := u.equations.ordered.leftLim_le_rightLim (le_refl x)
    have t := u.core.growth (-33)
    have v := u.core.growth 33
    norm_num at t v
    have le : max |leftLim p.signal x| |rightLim p.signal x| ≤ 72 := by
        simp only [max_le_iff, abs_le]
        obtain ⟨o,_⟩ := abs_le.mp t
        obtain ⟨_,e⟩ := abs_le.mp v
        constructor <;> constructor <;> linarith
    change 5 < rightLim p.signal x - leftLim p.signal x at jump
    rw [size, abs_of_nonneg small.1, max_lt_iff]
    constructor <;> linarith only [small.2, le, jump]

private def point (a : Chart) : ℕ → ℝ
    | 0 => a.t false
    | 1 => a.v false
    | 2 => a.u false
    | 3 => a.w false
    | 4 => a.y false
    | n+5 => a.cut false n

private theorem sizes (u : Root p a) (v : Located p a.toSix) (n : ℕ) :
        size p.signal (point a n) := by
    by_cases h : n < 5
    · have f := v.ranked.initial.center.incident false
      have e := v.ranked.initial.exterior false
      have b := u.core.sides false
      interval_cases n <;> simp only [point]
      · exact inner_size u ⟨by linarith [b.first.1], by linarith [b.first.2]⟩
            (lt_trans (by norm_num) f.jump_gap.1)
      · exact inner_size u ⟨by linarith [e.v_cut.1], by linarith [e.v_cut.2]⟩
            (lt_trans (by norm_num) e.v_gap)
      · exact inner_size u ⟨by linarith [e.u_cut.1], by linarith [e.u_cut.2]⟩
            (lt_trans (by norm_num) e.u_gap)
      · exact inner_size u ⟨by linarith [b.fourth.1], by linarith [b.fourth.2]⟩
            (lt_trans (by norm_num) e.w_gap)
      · exact inner_size u ⟨by linarith [b.fifth.1], b.fifth.2⟩
            (lt_of_lt_of_le (by norm_num) b.fifth_gap)
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_lt h)
    rw [Nat.add_comm]
    exact tail_size u m

private theorem arc {x y d h : ℝ} (w : Band p false x y d h) :
        x < y ∧ ∀ z ∈ Ioo x y, ContinuousAt p.signal z := by
    refine ⟨w.ordered, fun z hz => ?_⟩
    obtain ⟨_,_,f⟩ := w.smooth z hz
    exact f.continuousAt

private theorem between (v : Located p a.toSix) (c : Chain p a) (n : ℕ) :
        point a n < point a (n+1) ∧
        ∀ x ∈ Ioo (point a n) (point a (n+1)), ContinuousAt p.signal x := by
    by_cases h : n < 5
    · have e := v.ranked.initial.exterior false
      interval_cases n
      · exact arc e.v_band
      · exact arc e.u_band
      · exact arc e.w_band
      · exact arc (v.ranked.fourth false).band
      · simpa only [point, a.start] using arc (v.step false).band
    obtain ⟨m,rfl⟩ := Nat.exists_eq_add_of_le (Nat.le_of_not_lt h)
    rw [Nat.add_comm 5 m]
    exact arc (c.step false m).branch

private theorem growth (u : Root p a) (n : ℕ) :
        1.053 * point a (n+5) ≤ point a (n+6) ∧
        point a (n+6) ≤ 1.372 * point a (n+5) := by
    let x := a.cut false n
    let y := a.cut false (n+1)
    let d := jumpDistance p false x y
    have z := u.geometry false (n+1)
    have step : 0.76*d ≤ y-x ∧ y-x ≤ 1.24*d := z.step
    have lo : y ≤ 15*d := z.scale.2
    have hi : d ≤ 0.30*x := z.distance.2
    have pos : 8.4 ≤ d := z.distance.1
    change 1.053 * x ≤ y ∧ y ≤ 1.372 * x
    constructor <;> linarith only [step.1,step.2,lo,hi,pos]

private theorem points (u : Root p a) (v : Located p a.toSix) (c : Chain p a) :
        StrictMono (point a) ∧ Tendsto (point a) atTop atTop := by
    have m : StrictMono (point a) := strictMono_nat_of_lt_succ fun n => (between v c n).1
    refine ⟨m, tendsto_atTop.2 fun b => ?_⟩
    obtain ⟨n,hn⟩ := exists_nat_gt b
    filter_upwards [eventually_ge_atTop (n+5)] with i hi
    exact le_trans (show b ≤ a.cut false n by linarith [(u.cut_growth false n).1])
        (m.monotone hi)

private theorem discontinuous (hs : Monotone s) (x : ℝ) :
        ¬ContinuousAt s x ↔ Jump s x := by
    rw [hs.continuousAt_iff_leftLim_eq_rightLim, Jump]
    exact ⟨lt_of_le_of_ne (hs.leftLim_le_rightLim le_rfl), ne_of_lt⟩

private theorem positive (u : Root p a) (v : Located p a.toSix) (c : Chain p a)
        {x : ℝ} (hx : 0 ≤ x) (j : Jump p.signal x) : ∃ n, x = point a n := by
    have nc := (discontinuous u.equations.ordered _).mpr j
    have found : ∃ n, x < point a n := ((points u v c).2.eventually (eventually_gt_atTop x)).exists
    have next := Nat.find_spec found
    cases e : Nat.find found with
    | zero =>
        rw [e] at next
        have lt : -a.t true < x := by linarith [(v.ranked.middle.sides true).1]
        exact (nc ((arc v.ranked.middle.band).2 x ⟨lt, next⟩)).elim
    | succ n =>
        rw [e] at next
        have le : point a n ≤ x := by
            by_contra! h
            have t := Nat.find_min' found h
            omega
        exact ⟨n, le_antisymm (le_of_not_gt fun h => nc ((between v c n).2 x ⟨h, next⟩)) le⟩

private theorem reflected (h : Regular p) (e : Agrees p (mirror p)) (x : ℝ) :
        Jump p.signal (-x) ↔ Jump p.signal x := by
    have t := traces h.ordered (h.ordered_side true) e.1 (-x)
    rw [Jump, Jump, t.1, t.2]
    change leftLim (reflect p.signal) (-x) < rightLim (reflect p.signal) (-x) ↔ _
    rw [Anchor.reflected_left h.response h.moderate,
        Anchor.reflected_right h.response h.moderate,
        neg_lt_neg_iff]

private theorem reflected_size (h : Regular p) (e : Agrees p (mirror p)) (x : ℝ) :
        size p.signal x → size p.signal (-x) := by
    have t := traces h.ordered (h.ordered_side true) e.1 (-x)
    unfold size
    rw [t.1, t.2]
    change _ → max _ (0.0608 * max |leftLim (reflect p.signal) (-x)|
        |rightLim (reflect p.signal) (-x)|) <
        rightLim (reflect p.signal) (-x) - leftLim (reflect p.signal) (-x)
    rw [Anchor.reflected_left h.response h.moderate,
        Anchor.reflected_right h.response h.moderate,
        abs_neg, abs_neg, abs_neg, neg_sub_neg, max_comm |rightLim p.signal x|]
    exact id

private theorem all_points (h : Regular p) (e : Agrees p (mirror p))
        (u : Root p a) (v : Located p a.toSix) (c : Chain p a) (x : ℝ) :
        (Jump p.signal x ↔ ∃ n, |x| = point a n) ∧
        (Jump p.signal x → size p.signal x) := by
    have main : Jump p.signal x ↔ ∃ n, |x| = point a n := by
        have symm : Jump p.signal x ↔ Jump p.signal |x| := by
            rcases le_total 0 x with hx|hx
            · rw [abs_of_nonneg hx]
            rw [abs_of_nonpos hx, reflected h e]
        rw [symm]
        refine ⟨positive u v c (abs_nonneg x), ?_⟩
        rintro ⟨n, hn⟩
        have w := sizes u v n
        rw [← hn, size] at w
        exact sub_pos.mp (lt_of_le_of_lt (le_max_of_le_left (by positivity)) w)
    refine ⟨main, fun j => ?_⟩
    obtain ⟨n, hn⟩ := main.mp j
    have w := sizes u v n
    rw [← hn] at w
    rcases le_total 0 x with hx|hx
    · rwa [abs_of_nonneg hx] at w
    rw [abs_of_nonpos hx] at w
    simpa only [neg_neg] using reflected_size h e _ w

end Jumps

/-- Certified physical errors about the first seven positive reference cuts. -/
noncomputable def cutError : Fin 7 → ℝ :=
    ![6e-15, 2e-14, 7e-14, 1e-12, 8e-11, 4e-8, 3e-4]

namespace ValueBounds

open Frozen
variable {p : Policy} {a : Chart}

/-- The excess movement is priced against two tangent lines. Before the eighth
cut the signal is bounded above by the preceding branch. From the cut onwards
the outgoing action is a lower bound. -/
private theorem movement (k : Regular p) (h : Root p a) (w : Seventh p a)
        {x : ℝ} (hx : 57.55 < x) :
        min (9.24 + 6.3 * (x-57.55)) (14.595 - 6.9 * (x-58.4)) ≤
            25 * move x (p.signal x) := by
    unfold move
    rcases lt_or_ge x (a.cut false 2) with lt|ge
    · apply le_trans (min_le_left _ _)
      have e := (h.geometry false 1).lip
      have j : a.cut false 1 < x := lt_trans w.cut.2 ((by norm_num : (49.534:ℝ) < 57.55).trans hx)
      have l := e x ⟨j.le,lt.le⟩ _ ⟨le_rfl,(j.trans lt).le⟩
      rw [trace, if_neg j.ne', if_neg lt.ne, trace, if_pos rfl, abs_of_pos (sub_pos.mpr j)] at l
      change |p.signal x - seventhAction p a| ≤ 0.08 / 1.85 * (x - seventhCut a) at l
      linarith only [sq_nonneg (x-p.signal x-3.3), (abs_le.mp l).2, w.action.2, w.cut.1, hx]
    · apply le_trans (min_le_right _ _)
      have r : after p false (a.cut false 2) ≤ p.signal x := by
          change rightLim p.signal (a.cut false 2) ≤ p.signal x
          rw [← k.right]
          exact k.ordered ge
      have g := (h.geometry false 2).distance.1
      change 8.4 ≤ after p false (a.cut false 2) - seventhAction p a at g
      linarith only [sq_nonneg (p.signal x-x-3.45), g, r, w.action.1]

private theorem density :
        1.3622e-30 ≤ sourcePDF 57.55 ∧ sourcePDF 58.4 ≤ 1.8976e-31 := by
    have z : sourcePDF 0 = phi 0 / 5 := by
        simpa only [mul_zero] using source_pdf 0
    rw [sourcePDF_exp 57.55, sourcePDF_exp 58.4, z]
    have l : (1.7073e-29:ℝ) ≤ Real.exp (-(57.55^2/50)) := by exp_bound
    have u : Real.exp (-(58.4^2/50)) ≤ (2.37824e-30:ℝ) := by exp_bound
    constructor
    · exact le_trans (by norm_num : (1.3622e-30:ℝ) ≤ 0.39894228 / 5 * 1.7073e-29)
        (mul_le_mul (div_le_div_of_nonneg_right phi_zero_gt.le (by norm_num)) l
            (by norm_num) (by linarith only [phi_zero_gt]))
    · exact le_trans (mul_le_mul (div_le_div_of_nonneg_right phi_zero_lt.le (by norm_num))
        u (Real.exp_pos _).le (by norm_num)) (by norm_num)

private theorem price :
        5.24e-31 ≤ 2 / 25 * (9.24 * survival 57.55 +
            6.3 * (25 * sourcePDF 57.55 - 57.55 * survival 57.55) -
            13.2 * (25 * sourcePDF 58.4 - 58.4 * survival 58.4)) := by
    have l := mills_three (show (0:ℝ) < 57.55 by norm_num)
    have u := Excess.mills (show (0:ℝ) < 58.4 by norm_num)
    norm_num [millsThree] at l u
    linarith only [l, u, density.1, density.2]

private theorem travel (k : Regular p) (h : Root p a) (w : Seventh p a) :
        5.24e-31 ≤ 2 * Frozen.expense p.signal (Ioi 57.55) := by
    let f (x : ℝ) := 9.24 + 6.3 * (x - 57.55)
    let d (x : ℝ) := 13.2 * (x - 58.4)
    let m (x : ℝ) := move x (p.signal x)
    have xint : Integrable (fun x : ℝ => x) source := moderate_id.integrable 0 25
    have fi : Integrable f source :=
        (integrable_const _).add ((xint.sub (integrable_const _)).const_mul _)
    have di : Integrable d source := (xint.sub (integrable_const _)).const_mul _
    have mi : Integrable m source := move_int p.measurable_signal k.square
    have L : (∫ x in Ioo 57.55 58.4, f x ∂source) ≤
            25 * ∫ x in Ioo 57.55 58.4, m x ∂source := by
        rw [← integral_const_mul]
        refine setIntegral_mono_on fi.integrableOn (mi.const_mul _).integrableOn
            measurableSet_Ioo ?_
        rintro x ⟨hx,hy⟩
        exact le_trans (le_min le_rfl (by dsimp [f]; linarith only [hy])) (movement k h w hx)
    have R : (∫ x in Ioi 58.4, f x ∂source) - (∫ x in Ioi 58.4, d x ∂source) ≤
            25 * ∫ x in Ioi 58.4, m x ∂source := by
        rw [← integral_sub fi.integrableOn di.integrableOn, ← integral_const_mul]
        refine setIntegral_mono_on (fi.sub di).integrableOn (mi.const_mul _).integrableOn
            measurableSet_Ioi ?_
        intro x hx
        have u := mem_Ioi.mp hx
        exact le_trans (by apply le_min <;> dsimp [f,d] <;> linarith only [u])
            (movement k h w (by linarith only [u]))
    have split := Cal.cut_ray (show (57.55:ℝ) ≤ 58.4 by norm_num)
    have joint : (∫ x in Ioi 57.55, f x ∂source) - (∫ x in Ioi 58.4, d x ∂source) ≤
            25 * ∫ x in Ioi 57.55, m x ∂source := by
        rw [← split, integral_add_measure fi.integrableOn fi.integrableOn,
            integral_add_measure mi.integrableOn mi.integrableOn]
        linarith only [L,R]
    have i : Integrable (fun x : ℝ => 6.3 * (x-57.55)) source :=
        (xint.sub (integrable_const _)).const_mul _
    dsimp only [f,d] at joint
    rw [integral_add (integrable_const _) i.integrableOn,
        setIntegral_const, smul_eq_mul, integral_const_mul, integral_const_mul,
        integral_sub xint.integrableOn (integrable_const _),
        integral_sub xint.integrableOn (integrable_const _),
        setIntegral_const, setIntegral_const, smul_eq_mul, smul_eq_mul,
        tail_first (by norm_num), tail_first (by norm_num)] at joint
    have t := price
    unfold survival at t
    change _ ≤ 2 * ∫ x in Ioi 57.55, m x ∂source
    linarith only [t, joint]

private theorem omitted (k : Regular p) (o : OddCanonical p) (h : Root p a) (w : Seventh p a) :
        Frozen.expense p.signal (Ioo (-57.55) 57.55) + 5.24e-31 ≤ Frozen.expense p.signal univ := by
    have i := move_int p.measurable_signal k.square
    have j : Measurable (uncurry move) := by unfold uncurry move; fun_prop
    have e : ∀ x v, move (-x) (-v) = move x v := by intros; unfold move; ring
    have u := (Mirrors.whole p.measurable_signal o.1).half j i e
    have v := (Mirrors.inner p.measurable_signal o.1 (by norm_num : (0:ℝ) < 57.55)).half j i e
    rw [← Cal.cut_ray (by norm_num : (0:ℝ) ≤ 57.55),
        integral_add_measure i.integrableOn i.integrableOn] at u
    unfold Frozen.expense
    rw [v,u,mul_add]
    exact add_le_add le_rfl (travel k h w)

/-- The receiver can be refitted on the retained population. The movement
of all other source points can still be charged in full. -/
private theorem grid_cost {B u η : ℝ} {n m : ℕ} {P : Model n m} (k : Regular p) (o : OddCanonical p)
        (live : 0 < P.R) (d : Bounded (retainedCloud p live) B)
        (q : GridTest m P.h B u η) :
        (∫ x in Ioo 0 P.R, Frozen.price P.h P.g x (p.signal x) ∂source) -
            ∑ j, gain (retainedCloud p live) P.h P.g j ^ 2 ≤
            ((cost p).toReal + η + Frozen.expense p.signal (Ioo (-P.R) P.R) -
                Frozen.expense p.signal univ) / 2 := by
    have t := Anchor.source_Ioo (neg_lt_self live)
    let A := retainedCloud p live
    have bound : Frozen.expense p.signal univ + (∫ y, valueAt A y) ≤ (cost p).toReal := by
        apply (ENNReal.ofReal_le_iff_le_toReal k.finite_cost).mp
        rw [observed_cost, movement_eq p.measurable_signal k.square,
            ENNReal.ofReal_add (expense_pos _ _) (integral_nonneg (nonneg A)),
            ofReal_integral_eq_lintegral_ofReal d.value_int (ae_of_all _ (nonneg A))]
        exact add_le_add le_rfl (lintegral_mono (Frozen.floor k t))
    have eq := (Mirrors.inner p.measurable_signal o.1 live).half_cost t k.square q.pitch P.g
    dsimp only [A, retainedCloud] at bound ⊢
    linarith! only [eq, bound, (abs_le.mp (q.exact_bound d)).1]

/-- Apply the finite Gram certificate after deducting a lower bound on
the movement outside the comparison interval. -/
private theorem localized {n m : ℕ} {P : Model n m} {W : Windows n} {X : Layout n}
        {B u base η margin saving Δ : ℝ} {r : Fees n} {M : Gram (n+1+n)}
        (t : MatrixCells P W B base margin saving r M)
        (b : 0 < B) (e : 0 < P.R) (z : valid P.cuts P.R) (q : GridTest m P.h B u η)
        (d : Fit P W X p.signal) (k : Regular p) (o : OddCanonical p)
        (hd : Frozen.expense p.signal (Ioo (-P.R) P.R) + Δ ≤ Frozen.expense p.signal univ) :
        Nonempty (Frozen.Projection (coordinates P X r p.signal) r.linear M
            ((cost p).toReal - Δ) base η m) := by
    obtain ⟨C, cols, rows⟩ := t.matrix X d.within d.pieces
    have l := t.price X d.within d.pieces
    refine ⟨⟨fun j => (C j).Z r P.h, gain (retainedCloud p e) P.h P.g,
        fun j => (cols j).sign, fun j => Frozen.projection d.toInside l k o e z (cols j) q.pitch,
        rows, ?_⟩⟩
    have keep := d.toInside.keep l e b p.measurable_signal o.1
    linarith only [d.toInside.sum_debit l k e z, grid_cost k o e keep q, t.reference, hd]

open ValueSecondWitness (N t root gramUnits)

/-- A single alternative scaling for the fifteen-band majorant spends
more of its diagonal margin on the seven moving endpoints. -/
private def scaleVector : Fin 15 → ℕ :=
    ![42673, 3509704, 2669695, 986624, 301509, 85932, 94362, 10000000,
        662612, 794746, 491138, 256837, 59145, 38830, 3411754]

private def margin : Fin 15 → ℕ :=
    ![1, 1, 1, 1, 1, 1, 1, 1, 2300, 1500, 4000, 6800, 6350, 4500, 1500]

set_option maxHeartbeats 3000000 in
private theorem comparison : ∀ i, 0 < scaleVector i ∧ 0 < margin i ∧
        (∑ j, gramUnits i j * scaleVector j) + 1000 * margin i * scaleVector i ≤
            10^7 * scaleVector i := by
    decide +kernel

private noncomputable def diagonal : Frozen.Weights N 0 where
    w i := scaleVector i
    c i := 1 - margin i / (10^4 : ℝ)
    positive i := Nat.cast_pos.mpr (comparison i).1
    spare i := by
        rw [sub_sub_cancel]
        exact div_pos (Nat.cast_pos.mpr (comparison i).2.1) (by norm_num)
    test i := by
        have z := Nat.cast_le (α := ℝ) |>.mpr (comparison i).2.2
        push_cast at z
        simp only [N, div_mul_eq_mul_div, ← Finset.sum_div]
        linarith only [z]

private theorem pos (k : Fin 7) : 0 < root k := by
    fin_cases k <;> norm_num [root, Matrix.cons_val]

private theorem linear_bound (i : Fin 15) : |t.linear i| ≤ 1e-27 := by
    have e (k) : t.H k / Real.sqrt (t.c k) =
            ValueSecondWitness.residual (ValueSecondWitness.cutIndex k) := by
        rw [show Real.sqrt (t.c k) = root k from Real.sqrt_sq (pos k).le]
        exact mul_div_cancel_right₀ _ (pos k).ne'
    have b (j : Fin 15) : |ValueSecondWitness.residual j| ≤ 1e-27 := by
        fin_cases j <;> norm_num [ValueSecondWitness.residual, Matrix.cons_val]
    unfold Fees.linear vector
    simp only [e]
    cases (finSumFinEquiv.symm i : Slot 7 ⊕ Fin 7) with
    | inl j => exact b (Fin.castAdd 7 j)
    | inr k => exact b (ValueSecondWitness.cutIndex k)

private theorem spare (i) : 1e-4 ≤ 1 - diagonal.c i := by
    have h : (1:ℝ) ≤ margin i := by exact_mod_cast (comparison i).2.1
    simp only [diagonal, sub_sub_cancel]
    linarith

private theorem reserve : allowance t.linear diagonal.c ≤ 1.5e-49 := by
    calc
        _ ≤ ∑ _i : Fin 15, (1e-50:ℝ) := by
            apply Finset.sum_le_sum
            intro i _
            rw [div_le_iff₀ (diagonal.spare i)]
            have h := sq_le_sq.mpr ((linear_bound i).trans (le_abs_self _))
            linarith only [h, spare i]
        _ = _ := by norm_num

private noncomputable def cap : Fin 7 → ℝ :=
    ![3.29463, 9.96362, 16.87232, 24.16885, 31.97214, 40.37449, 49.534]

private noncomputable def floorExp : Fin 7 → ℝ :=
    ![0.804, 0.137, 0.00336, 8.43e-6, 1.32e-9, 6.93e-15, 4.87e-22]

set_option maxHeartbeats 2000000 in
private theorem density_floor (k) : 0.079788 * floorExp k ≤ sourcePDF (cap k) := by
    have z : sourcePDF 0 = phi 0 / 5 := by
        simpa only [mul_zero] using source_pdf 0
    have b : floorExp k ≤ Real.exp (-(cap k ^ 2 / 50)) := by
        fin_cases k <;> norm_num [floorExp, cap, Matrix.cons_val] <;> exp_bound
    rw [sourcePDF_exp, z]
    exact mul_le_mul (by linarith [phi_zero_gt]) b
        (by fin_cases k <;> norm_num [floorExp]) (by linarith [phi_zero_gt])

private theorem regions (k) :
        0 ≤ (wider.cuts k).1 ∧ (wider.cuts k).2 ≤ cap k ∧
        0 ≤ large.cuts k ∧ large.cuts k ≤ cap k := by
    fin_cases k <;>
        norm_num [wider, innerWindows, Reference.base, cutRadius, large, knots,
            Fin.snoc, Fin.castLT, Fin.castSucc, Fin.castAdd, Fin.castLE, Fin.lt_def,
            Fin.ext_iff, cap, Matrix.cons_val]

private noncomputable def target (k) := 0.079788 * floorExp k * root k * cutError k

set_option maxHeartbeats 3000000 in
private theorem valid_limits (k) :
        0 < cutError k ∧ 1e-22 < target k ∧
        1.322e-31 < (target k - 1e-22)^2 * (1-diagonal.c (ValueSecondWitness.cutIndex k)) := by
    fin_cases k <;>
        norm_num [target, root, cutError, floorExp, diagonal, margin,
            ValueSecondWitness.cutIndex, finSumFinEquiv, Fin.natAdd, Matrix.cons_val]

private theorem coordinate_bound {budget : ℝ} (e : budget ≤ 2.6439e-31) (k : Fin 7) :
        radius t.linear diagonal.c budget (ValueSecondWitness.cutIndex k) < target k := by
    let i := ValueSecondWitness.cutIndex k
    have j := diagonal.spare i
    have s : t.linear i / (1-diagonal.c i) ≤ 1e-22 := by
        rw [div_le_iff₀ j]
        linarith only [spare i, (le_abs_self _).trans (linear_bound i)]
    have v := (valid_limits k).2
    have q : Real.sqrt ((budget / 2 + allowance t.linear diagonal.c) / (1-diagonal.c i)) <
            target k - 1e-22 := by
        rw [Real.sqrt_lt' (sub_pos.mpr v.1), div_lt_iff₀ j]
        exact lt_trans (by linarith only [reserve, e] : _ < (1.322e-31:ℝ)) v.2
    unfold radius
    rw [add_comm]
    exact lt_sub_iff_add_lt.mp (q.trans_le (sub_le_sub_left s _))

private theorem location {p : Policy} {X : Layout 7} {c : ℝ}
        (fit : wider.accepts X)
        (z : Frozen.Projection (coordinates large X t p.signal) t.linear N c
            (reference15 - 2e-52) 1e-37 (72*608))
        (budget : c - (reference15 - 2e-52) + 1e-37 ≤ 2.6439e-31) (k : Fin 7) :
        |X.cuts k - large.cuts k| < cutError k := by
    have f := (z.coordinate diagonal le_rfl le_rfl
        (ValueSecondWitness.cutIndex k)).trans_lt (coordinate_bound budget k)
    rw [coordinates, ValueSecondWitness.cutIndex, vector, Equiv.symm_apply_apply] at f
    change slip large X t k < target k at f
    rw [slip, show Real.sqrt (t.c k) = root k from Real.sqrt_sq (pos k).le] at f
    obtain ⟨lo, hi, h₀, h₁⟩ := regions k
    have left := lo.trans (fit.1 k).1
    have upper := max_le h₁ ((fit.1 k).2.trans hi)
    have j := sourcePDF_mono (le_max_of_le_left h₀) upper
    have bound := mul_le_mul_of_nonneg_left (physical h₀ left) (pos k).le
    have low := (density_floor k).trans j
    have r := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right low (pos k).le)
        (abs_nonneg (X.cuts k - large.cuts k))
    have pr : 0 < 0.079788 * floorExp k * root k :=
        mul_pos (mul_pos (by norm_num) (by fin_cases k <;> norm_num [floorExp])) (pos k)
    apply (mul_lt_mul_iff_right₀ pr).mp
    unfold target at f
    linarith only [r, bound, f]

/-- Both conclusions use the same restricted-receiver comparison. -/
theorem quantitative {book : Scores} {r : Fees 6} {M : Gram 13}
        (g : ThroughG book) (cells : ValueCells r M t N) (k : Regular p) (h : Root p a) :
        (0.1669223100955406476826182680956915487 < value.toReal ∧
            value.toReal < 0.1669223100955406476826182680959559264) ∧
        (∀ i : Fin 7, |(secondView p a).cuts i - large.cuts i| < cutError i) ∧
        57.55 < a.cut false 2 := by
    have o := g.odd k
    have f := stageH cells
    have first := f.thirteen p a k h o h.first_stop (g.A.trial.real_bound k.minimum)
    have v := first.input h h.prior
    have w := f.seventh p a k h v
    have fit := fit_large h o v w (w.eighth h k)
    obtain ⟨proj⟩ := localized cells.second (by norm_num) (by change (0:ℝ) < 57.55; norm_num)
        large_ordered test15 fit k o (omitted k o h w)
    obtain ⟨weights, paid⟩ := cells.second.rows
    have lower := (proj.table weights paid).price (by norm_num)
    rw [k.minimum.eq_value] at lower
    obtain ⟨policy, feasible⟩ := f.feasible
    have upper := ENNReal.toReal_mono ENNReal.ofReal_ne_top ((value_le policy).trans feasible)
    rw [ENNReal.toReal_ofReal (by norm_num [reference15])] at upper
    unfold reference15 at lower upper
    refine ⟨?_, location fit.within proj ?_, w.eighth h k⟩
    · constructor <;> linarith only [lower,upper]
    · rw [k.minimum.eq_value]
      unfold reference15
      linarith only [upper]

theorem decimal {x : ℝ} (h : 0.1669223100955406476826182680956915487 < x ∧
        x < 0.1669223100955406476826182680959559264) :
        ⌊x * 10^30⌋ = 166922310095540647682618268095 ∧
        ⌊x * 10^30 + 1/2⌋ = 166922310095540647682618268096 := by
    constructor <;> apply Int.floor_eq_iff.mpr <;> constructor <;> norm_num <;>
        linarith only [h.1, h.2]

end ValueBounds

/-- The infimum, with the contribution of the two discarded tails retained. -/
theorem optimal_value :
        0.1669223100955406476826182680956915487 < value.toReal ∧
        value.toReal < 0.1669223100955406476826182680959559264 := by
    obtain ⟨q,hq⟩ := verified_stages.A.attained
    obtain ⟨p,k,_,a,h⟩ := verified_stages.locate hq
    exact (ValueBounds.quantitative verified_stages value_cells k h).1

/-- Truncation and rounding to nearest at thirty decimal places. -/
theorem optimal_decimals :
        ⌊value.toReal * 10^30⌋ = 166922310095540647682618268095 ∧
        ⌊value.toReal * 10^30 + 1/2⌋ = 166922310095540647682618268096 :=
    ValueBounds.decimal optimal_value

/-- The unique right-continuous solution in the certified region represents
exactly the optimal class. Its cost is the infimum over all Borel policies. -/
theorem stationary_characterization :
        ∃ p : Policy, (∀ q, InRegion q ↔ q = p) ∧
            (∀ q, Minimizes q ↔ Agrees q p) ∧ cost p = value := by
    have stages := verified_stages
    obtain ⟨r,hr⟩ := stages.A.attained
    obtain ⟨p,hp,_,region⟩ := stages.locate hr
    refine ⟨p, fun q => ⟨fun h => unique_root stages.F stages.G h region, ?_⟩,
        fun q => ⟨fun h => stages.unique q p h hp.minimum,
            fun h => h.symm.minimizes hp.minimum⟩, hp.minimum.eq_value⟩
    rintro rfl
    exact region

open Jumps in
/-- All monotone versions of optimal signals have the same jump set.
The tail law controls the locations and the relative heights on one common sequence. -/
theorem optimal_jumps :
        ∃ (T : ℕ → ℝ) (ρ θ : ℝ), StrictMono T ∧ Tendsto T atTop atTop ∧
        T 0 ∈ Icc (3 : ℝ) 4 ∧ 5 < T 1 ∧ T 5 ∈ Icc (40.3123 : ℝ) 40.4314 ∧
        (∀ i : Fin 6, |T i.val - Reference.base i| ≤ cutRadius i) ∧
        (∀ i : Fin 7, |T i.val - Frozen.large.cuts i| < cutError i) ∧ 57.55 < T 7 ∧
        (∀ n, 1.053 * T (n+5) ≤ T (n+6) ∧ T (n+6) ≤ 1.372 * T (n+5)) ∧
        Asymptotic.Spacing T ρ θ ∧
        ∀ s g, Optimal s g → Monotone s → StrictMono s ∧
            Tendsto (fun n => (rightLim s (T n) - leftLim s (T n)) / T n) atTop (𝓝 θ) ∧
            ∀ x, (¬ContinuousAt s x ↔ ∃ n, |x| = T n) ∧
                (¬ContinuousAt s x → max (0.063 * |x|)
                    (0.0608 * max |leftLim s x| |rightLim s x|) < rightLim s x - leftLim s x) := by
    have stages := verified_stages
    obtain ⟨r,hr⟩ := stages.A.attained
    obtain ⟨p,hp,_,_,rank⟩ := through_C stages.A stages.B stages.C stages.cells hr
    have cap := stages.A.trial.real_bound hp.minimum
    obtain ⟨_,loc⟩ := stages.D.locate hp rank cap
    obtain ⟨a,_,cal⟩ := stages.E.apply hp loc cap
    have u := stages.G.include stages.F hp cal
    have side := u.core.sides false
    have eq := stages.unique p (mirror p) hp.minimum hp.minimum.mirror
    obtain ⟨mono,top⟩ := points u cal.located cal.chain
    have sharp := (ValueBounds.quantitative stages value_cells hp u).2
    obtain ⟨ρ,θ,law,height⟩ := Asymptotic.spacing hp u (point a) (fun _ => rfl)
    refine ⟨point a, ρ, θ, mono, top, side.first,
        (cal.located.ranked.initial.exterior false).v_cut.1,
        ?_, ?_, ?_, sharp.2, growth u, law, ?_⟩
    · simpa only [point, a.start] using side.sixth
    · intro i
      have key : point a i.val = a.atCut false i := by
          fin_cases i <;> first | rfl | exact a.start false
      rw [key]
      exact side.cut i
    · intro i
      have key : point a i.val = (Frozen.secondView p a).cuts i := by
          fin_cases i <;> first | rfl | exact a.start false
      rw [key]
      exact sharp.1 i
    intro s g opt hs
    let q : Policy := ⟨s, g, opt.1, opt.2.1⟩
    have same : s =ᵐ[source] p.signal :=
        (stages.unique q p ((minimizes_iff q).mpr opt) hp.minimum).1
    refine ⟨strict hp.toStationary hs same, ?_, fun x => ?_⟩
    · apply height.congr'
      filter_upwards with n
      obtain ⟨lo,hi⟩ := traces hs hp.ordered same (point a n)
      rw [lo,hi]
    have e := traces hs hp.ordered same x
    rw [discontinuous hs, Jump, e.1, e.2]
    exact all_points hp eq u cal.located cal.chain x

end Witsenhausen.Anchor.Discharge
