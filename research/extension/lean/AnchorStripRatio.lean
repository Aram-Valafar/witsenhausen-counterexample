import AnchorStripPair

/-! A lower ratio at the left grid endpoint. A negative mass allowance
can always be replaced by zero since binary confusion is nonnegative. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open TerminalGrid

variable {Y H L t d : ℝ}

def ideal (L : ℝ) := ratio 31.972098 L
def debit (d t : ℝ) := 1.4*(|d|+1.226*|t|)
def discount (d t : ℝ) := max 0 (1-debit d t)

structure Ratios : Prop where
    least : 30000 ≤ ratio 32.01 39.125
    most : ratio 31.935 42.3125 ≤ 7000000
    charge : 7.5e-11 ≤ Shape.mass 32.00906 39.125
    density : sourcePDF 31.972098 ≤ 1.4*(survival 31.972098 - survival 39.125)

theorem survival_pos (x : ℝ) : 0 < survival x := source_Ioi x

theorem bounds (z : Ratios) (y : Y ∈ Icc (31.935:ℝ) 32.01)
        (h : H ∈ Icc (39.125:ℝ) 42.3125) :
        ratio Y H ∈ Icc (30000:ℝ) 7000000 := by
    refine ⟨z.least.trans (sub_le_sub_right ?_ _),le_trans (sub_le_sub_right ?_ _) z.most⟩
    · exact div_le_div₀ (survival_pos _).le (survival_mono y.2) (survival_pos _)
          (survival_mono h.1)
    exact div_le_div₀ (survival_pos _).le (survival_mono y.1) (survival_pos _)
        (survival_mono h.2)

theorem ideal_bounds (z : Ratios) (h : L ∈ Icc (39.125:ℝ) 42.3125) :
        ideal L ∈ Icc (30000:ℝ) 7000000 := bounds z (by norm_num) h

theorem enough (z : Ratios) (y : Y ≤ 32.00906) (h : 39.125 ≤ H) :
        7.5e-11 ≤ Shape.mass Y H := by
    have f := z.charge
    rw [Cal.mass_tail (by norm_num)] at f
    rw [Cal.mass_tail (by linarith)]
    exact f.trans (sub_le_sub (survival_mono y) (survival_mono h))

theorem discount_bounds (d t : ℝ) : discount d t ∈ Icc (0:ℝ) 1 :=
    ⟨le_max_left _ _, max_le zero_le_one (sub_le_self _ (by unfold debit; positivity))⟩

theorem adjusted (z : Ratios) (y : Y ≤ 31.972098 + (|d|+1.226*|t|))
        (o : Y ≤ H) (x : 39.125 ≤ L) (u : L ≤ H) :
        discount d t * ideal L ≤ ratio Y H := by
    have e : 0 ≤ |d|+1.226*|t| := by positivity
    have c := survival_secant (x := 31.972098) (by norm_num) (le_add_of_nonneg_right e)
    rw [add_sub_cancel_left] at c
    have b : sourcePDF 31.972098 ≤ 1.4*(survival 31.972098-survival L) :=
        z.density.trans (mul_le_mul_of_nonneg_left
            (sub_le_sub_left (survival_mono x) _) (by norm_num))
    have a := mul_le_mul_of_nonneg_right b e
    have g : ratio Y L ≤ ratio Y H :=
        sub_le_sub_right (div_le_div_of_nonneg_left (survival_pos _).le (survival_pos _)
            (survival_mono u)) _
    unfold discount
    rcases le_total (1-debit d t) 0 with v|v
    · rw [max_eq_left v,zero_mul]
      exact ratio_nn o
    rw [max_eq_right v]
    apply le_trans _ g
    unfold ideal ratio debit
    have p := survival_pos L
    field_simp
    linarith only [a,c,survival_mono y]

theorem threshold_nn {M w : ℝ} (p : 0 < M) (q : M ≤ 7000000) (j : 6 ≤ d) :
        0 ≤ Binary.threshold w M d := by
    have b : Real.log M ≤ 18 := by
        rw [Real.log_le_iff_le_exp p]
        have h := pow_le_pow_left₀ (show 0 ≤ (18:ℝ)/100+1 by norm_num)
            (Real.add_one_le_exp (18/100)) 100
        rw [← Real.exp_nat_mul,show ((100:ℕ):ℝ)*(18/100) = 18 by norm_num] at h
        exact q.trans (le_trans (by norm_num) h)
    rw [Binary.threshold,sub_nonneg,div_le_iff₀ (by linarith)]
    nlinarith only [j,b,sq_nonneg w]

end StripPrice

end

end Witsenhausen.Anchor
