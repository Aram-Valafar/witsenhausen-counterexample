import AnchorStageH

/-! The two finite `Triple` premises on the phase-zero eleven-band frame:
each trial band is a proper interval, and adjacent band centers are at
least 0.26 apart. At phase 0 every coefficient is (c₀ − c₂ + c₄)/10¹⁵. -/

namespace Witsenhausen.Anchor.Discharge

open Triple Cal Matrix

-- `Frame 5` indexes by `Fin (5+1)`, where the `Fin` literal simprocs do not fire.
theorem triples_base : ∀ i, (Triple.trial i 0).a < (Triple.trial i 0).b := by
    intro i
    fin_cases i <;>
        simp +decide only [Triple.trial, Eleven.atPhase, Frame.long, Frame.left, Frame.row,
            Frame.prev, Reference.phasePoly, outward, Eleven.edges, innerBand, cons_val_zero,
            cons_val_one, cons_val_two, cons_val_three, cons_val_four, head_cons, tail_cons,
            Fin.isValue, Fin.reduceFinMk, if_true, if_false,
            (by decide : (1 - 1 : Fin (5+1)) = 0), (by decide : (2 - 1 : Fin (5+1)) = 1),
            (by decide : (3 - 1 : Fin (5+1)) = 2)] <;>
        norm_num

theorem triple_left (i : Index) : Triple.left i = ⟨i, by omega⟩ := rfl
theorem triple_middle (i : Index) : Triple.middle i = ⟨i+1, by omega⟩ := rfl
theorem triple_right (i : Index) : Triple.right i = ⟨i+2, by omega⟩ := rfl

set_option maxHeartbeats 4000000 in
theorem triples_order : ∀ i, centerOf (Triple.left i)+0.26 ≤ centerOf (Triple.middle i) ∧
        centerOf (Triple.middle i)+0.26 ≤ centerOf (Triple.right i) ∧
        centerOf (Triple.right i)-centerOf (Triple.left i)+0.26 ≤ 15 := by
    intro i
    simp only [triple_left, triple_middle, triple_right]
    fin_cases i <;>
        simp +decide only [centerOf, Triple.trial, Eleven.atPhase, Frame.long, Frame.left,
            Frame.row, Reference.phasePoly, outward, Eleven.curves, innerBand, cons_val_zero,
            cons_val_one, cons_val_two, cons_val_three, cons_val_four, head_cons, tail_cons,
            Fin.isValue, Fin.reduceFinMk, if_true,
            if_false] <;>
        norm_num [cons_val_two, cons_val_four, head_cons, tail_cons]

end Witsenhausen.Anchor.Discharge
