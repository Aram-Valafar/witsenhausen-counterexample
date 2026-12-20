import AnchorCalLayout

/-! The outward excess of a clamped receiver is monotone when
populations are added on the opposite side. This permits a two-band
running comparison while retaining both unbounded tails. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A B C : Cloud} {l r u v s t : ℝ} {g : ℝ → ℝ}

def low (A : Cloud) (g : ℝ → ℝ) := A.leftBill g - A.D/2
def high (A : Cloud) (g : ℝ → ℝ) := A.rightBill g - A.D/2

theorem Within.split_area (h : A.Within l r) (m : Moderate g) :
        A.area g = A.D + A.low g + A.high g := by
    unfold low high
    linarith only [h.bills m]

theorem Within.high_nn (h : A.Within l r) (m : Moderate g) : 0 ≤ A.high g :=
    sub_nonneg.mpr (h.pay_right m)

theorem Within.low_nn (h : A.Within l r) (m : Moderate g) : 0 ≤ A.low g :=
    sub_nonneg.mpr (h.pay_left m)

theorem Within.high_eq (h : A.Within l r) (m : Moderate g) :
        Integrable (fun y => A.weight y * (max (g y - A.predict y) 0)^2) noise ∧
        A.high g = ∫ y, A.weight y * (max (g y - A.predict y) 0)^2 ∂noise := by
    obtain ⟨i,a⟩ := h.charge_integral (h.high_mod m)
    obtain ⟨j,b⟩ := h.charge_integral h.bounded_predict
    have p : (fun y => A.weight y * (max (g y - A.predict y) 0)^2) =
            (fun y => A.charge y (max (g y) (A.predict y)) - A.charge y (A.predict y)) := by
        ext y
        unfold charge
        rcases le_total (g y) (A.predict y) with e|e
        · rw [max_eq_right (sub_nonpos.mpr e),max_eq_right e]
          ring
        rw [max_eq_left (sub_nonneg.mpr e),max_eq_left e]
        ring
    rw [p,high,rightBill,D,a,b,integral_sub i j]
    exact ⟨i.sub j,by ring⟩

theorem Within.low_eq (h : A.Within l r) (m : Moderate g) :
        Integrable (fun y => A.weight y * (max (A.predict y - g y) 0)^2) noise ∧
        A.low g = ∫ y, A.weight y * (max (A.predict y - g y) 0)^2 ∂noise := by
    obtain ⟨i,a⟩ := h.charge_integral (h.low_mod m)
    obtain ⟨j,b⟩ := h.charge_integral h.bounded_predict
    have p : (fun y => A.weight y * (max (A.predict y - g y) 0)^2) =
            (fun y => A.charge y (min (g y) (A.predict y)) - A.charge y (A.predict y)) := by
        ext y
        unfold charge
        rcases le_total (g y) (A.predict y) with e|e
        · rw [max_eq_left (sub_nonneg.mpr e),min_eq_left e]
          ring
        rw [max_eq_right (sub_nonpos.mpr e),min_eq_right e]
        ring
    rw [p,low,leftBill,D,a,b,integral_sub i j]
    exact ⟨i.sub j,by ring⟩

theorem Within.between (h : A.Within l r) (k : B.Within u v) (e : r ≤ u) (y : ℝ) :
        (A.merge B).predict y ∈ Icc (A.predict y) (B.predict y) := by
    have o := (h.predict y).2.trans (e.trans (k.predict y).1)
    have p := A.den_pos y
    have q := B.den_pos y
    rw [merge_predict]
    exact ⟨(le_div_iff₀ (by positivity)).mpr
        (by linarith only [mul_le_mul_of_nonneg_left o q.le]),
        (div_le_iff₀ (by positivity)).mpr
        (by linarith only [mul_le_mul_of_nonneg_left o p.le])⟩

theorem Within.high_grows (h : A.Within l r) (k : B.Within u v) (e : r ≤ u) (m : Moderate g) :
        B.high g ≤ (A.merge B).high g := by
    obtain ⟨i,x⟩ := k.high_eq m
    obtain ⟨j,y⟩ := (h.merge k).high_eq m
    rw [x,y]
    apply integral_mono i j
    intro z
    have w : B.weight z ≤ (A.merge B).weight z := by
        rw [weight,weight,merge_den]
        exact div_le_div_of_nonneg_right (le_add_of_nonneg_left (A.den_pos _).le) (phi_pos _).le
    exact mul_le_mul w (pow_le_pow_left₀ (le_max_right _ _)
        (max_le_max (sub_le_sub_left (h.between k e z).2 _) le_rfl) 2)
        (sq_nonneg _) ((A.merge B).weight_pos _).le

theorem Within.low_grows (h : A.Within l r) (k : B.Within u v) (e : r ≤ u) (m : Moderate g) :
        A.low g ≤ (A.merge B).low g := by
    obtain ⟨i,x⟩ := h.low_eq m
    obtain ⟨j,y⟩ := (h.merge k).low_eq m
    rw [x,y]
    apply integral_mono i j
    intro z
    have w : A.weight z ≤ (A.merge B).weight z := by
        rw [weight,weight,merge_den]
        exact div_le_div_of_nonneg_right (le_add_of_nonneg_right (B.den_pos _).le) (phi_pos _).le
    exact mul_le_mul w (pow_le_pow_left₀ (le_max_right _ _)
        (max_le_max (sub_le_sub_right (h.between k e z).1 _) le_rfl) 2)
        (sq_nonneg _) ((A.merge B).weight_pos _).le

theorem Within.append (h : A.Within l r) (k : B.Within u v) (e : r ≤ u) (m : Moderate g) :
        (A.merge B).D - A.D + (A.merge B).high g ≤ A.high g + B.area g := by
    linarith only [h.low_grows k e m,h.split_area m,(h.merge k).split_area m,h.area_merge k m]

end Cloud

end

end Witsenhausen.Anchor
