import AnchorOrderedRow
import AnchorRatePayment
import AnchorGapTable

/-! Orient the entire secant by its own outgoing action order, including
the signed cut and the initial cost difference. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Distance Lateral Occupied

structure LateralCells : Prop where
    steps : Lateral.JumpCells
    rows : RowProof.Tests

theorem oriented {p q : Policy} {a b : Chart} (s : LateralCells)
        (h : Paired p a q b (dist p a q b)) (c : CostChange p a q b) (i : Distance.Point) :
        Nonempty (Secants (u p a q b i) (w p a q b i) (clip a b i) (Distance.s p a q b i)) := by
    have e := (clip_pos h.one h.two i).le
    have x : clip a b i ∈ Icc 0 (a.len i.l i.n) :=
        ⟨e,(min_le_right _ _).trans (min_le_left _ _)⟩
    have y : clip a b i ∈ Icc 0 (b.len i.l i.n) :=
        ⟨e,(min_le_right _ _).trans (min_le_right _ _)⟩
    unfold u w jumpTerm cutTerm
    dsimp only
    rw [div_div,div_div]
    by_cases o : action q b i ≤ action p a i
    · rw [if_pos o,abs_of_nonneg (sub_nonneg.mpr o)]
      exact RowProof.ordered h s.rows changeCells c i.l i.n x y
    rw [if_neg o,abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr (le_of_not_ge o)),
        ← neg_div,neg_sub]
    have d : |(cost q).toReal-(cost p).toReal| ≤ 0.01*dist p a q b := by
        rw [abs_sub_comm]
        exact c
    unfold Distance.s
    dsimp only
    rw [abs_sub_comm (displacement p a _ _ _)]
    exact RowProof.ordered (RowProof.reverse h) s.rows changeCells d i.l i.n y x

theorem stageG (s : LateralCells) : StageG where
    refineTail _ _ hp _ k h c :=
        Lateral.refineTail ⟨s.steps,Lateral.Triple.Grid.projection⟩ ⟨hp,h.core,k,c⟩
    envelope _ _ _ _ u v h := Distance.Pair.exterior ⟨u,v,h,le_rfl⟩
    costChange _ _ _ _ u v h c := Paired.cost ⟨⟨u,v,h,le_rfl⟩,c⟩ changeCells
    secants _ _ _ _ u v h c := oriented s ⟨⟨u,v,h,le_rfl⟩,c⟩

end

end Witsenhausen.Anchor
