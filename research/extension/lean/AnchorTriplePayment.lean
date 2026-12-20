import AnchorTripleTests

/-! Use the five interior rebates once each. Their signal laws are the
same for the fixed and moving comparisons, although their trial curves
and the two extreme populations differ. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Triple

open Cal

variable {p : Policy} {q : Six} {A B C : Cloud} {θ : ℝ} {i : Index}

theorem contribution (v : Tests) (a : Output A θ (left i)) (b : Output B θ (middle i))
        (c : Output C θ (right i)) : part i ≤ A.rebate B C := by
    obtain ⟨u,w,h⟩ := v.order i
    have z : Span A B C (θ+centerOf (left i)-0.13) (θ+centerOf (left i)+0.13)
            (θ+centerOf (middle i)-0.13) (θ+centerOf (middle i)+0.13)
            (θ+centerOf (right i)-0.13) (θ+centerOf (right i)+0.13) :=
        ⟨a.1,b.1,c.1,by linarith,by linarith,by linarith,by linarith,by linarith,by linarith⟩
    obtain ⟨f,m,e⟩ := v.total i
    refine m.trans (le_trans ?_ (z.grid (θ+centerOf (middle i))))
    apply Finset.sum_le_sum
    intro k _
    have j := e k _ _ _ _ _ _ (a.2 (location i k)) (b.2 (location i k)) (c.2 (location i k))
    rw [sub_sub_sub_cancel_right,sub_sub_sub_cancel_right] at j
    rw [show center (θ+centerOf (middle i)) k = θ+location i k by
        unfold location center; ring]
    exact mul_le_mul_of_nonneg_left j (by unfold weight; positivity)

def credit (i : Index) : Fin 10 := ⟨i.val+3,by omega⟩

theorem distinct : Injective credit := by
    intro i j h
    have e := congrArg Fin.val h
    simp only [credit,add_left_inj] at e
    exact Fin.ext e

theorem equal_law {P U : Board 10} (g : P.Geometry p.signal) (f : U.Geometry p.signal)
        (i : Fin 11) (e : ((P.tile i).c,(P.tile i).e) = ((U.tile i).c,(U.tile i).e)) :
        g.pop i = f.pop i := by
    have aux {a b c d : ℝ} (x : a < b) (y : c < d) (t : (a,b) = (c,d)) :
            middlePop p.measurable_signal x = middlePop p.measurable_signal y := by
        obtain ⟨rfl,rfl⟩ := Prod.mk.inj t
        rfl
    exact ((g.band i).eq_pop p.measurable_signal).trans
        ((aux _ _ e).trans ((f.band i).eq_pop p.measurable_signal).symm)

theorem inner_limits (q : Six) (H K : Bool → ℝ) (F G : Fin 11 → Curve) (a b : Bool)
        (i : BandNo) :
        let I := (eleven q H F a).tile (innerBand i)
        let J := (eleven q K G b).tile (innerBand i)
        (I.c,I.e) = (J.c,J.e) := by
    fin_cases i <;> norm_num [eleven,Board.make,innerBand,Matrix.cons_val]

theorem same_pop (g : (movingBoard q).Geometry p.signal)
        (f : Fixed p q) (i : BandNo) :
        g.pop (innerBand i) = f.geometry.pop (innerBand i) := by
    exact equal_law g f.geometry _ (inner_limits q _ _ _ _ _ _ i)

theorem entry (g : (movingBoard q).Geometry p.signal) (f : Fixed p q) (i : Index) :
        g.award (credit i) = (f.geometry.pop (innerBand (left i))).rebate
            (f.geometry.pop (innerBand (middle i))) (f.geometry.pop (innerBand (right i))) := by
    simp_rw [← same_pop g f]
    fin_cases i <;> rfl

theorem payment (v : Tests) (u : Cal.RankCells) (f : Fixed p q) (r : Regular p)
        (j : Located p q) (cap : (cost p).toReal < provisional)
        (g : (movingBoard q).Geometry p.signal) :
        interactionFloor ≤ ∑ k, g.award k := by
    have b := observe v.profiles u f r j cap
    have w : (∑ k ∈ Finset.univ.image credit, g.award k) ≤ ∑ k, g.award k :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
            (fun i _ _ => Board.Live.award_nn g i)
    rw [Finset.sum_image distinct.injOn] at w
    refine part_sum.trans ((Finset.sum_le_sum ?_).trans w)
    intro i _
    rw [entry g f]
    exact contribution v (b _) (b _) (b _)

end Triple

end

end Witsenhausen.Anchor
