import AnchorStripRatio

/-! Bounding the change of conditional mean under the unit cap.
Completing a square avoids division by a possibly zero mass discount. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

variable {x y α v R t dx c a : ℝ}

theorem capped (h : α ∈ Icc (0:ℝ) 1) (u : v ≤ 1) (r : 0 ≤ R)
        (k : v ≤ α*x^2/25 + R) :
        v ≤ α*y^2/25 + R + 0.4*|x-y| := by
    by_contra! e
    have d := abs_nonneg (x-y)
    have g : 2*α*|y| + α*|x-y| ≤ 10 := by
        have z := mul_nonneg h.1 (sq_nonneg (|y|-5))
        rw [sub_sq,sq_abs] at z
        linarith only [z,e,u,r,h.2,mul_le_mul_of_nonneg_right h.2 d,d]
    have p := pow_le_pow_left₀ (abs_nonneg x) (sub_le_iff_le_add.mp
        (abs_sub_abs_le_abs_sub x y)) 2
    rw [sq_abs,add_sq,sq_abs,sq_abs] at p
    have q := mul_le_mul_of_nonneg_right g d
    rw [add_mul,mul_assoc α,← sq] at q
    rw [← sq_abs (x-y)] at p
    linarith only [e,k,q,mul_le_mul_of_nonneg_left p h.1]

theorem adjust (h : α ∈ Icc (0:ℝ) 1) (u : v ∈ Icc (0:ℝ) 1) (r : 0 ≤ R)
        (k : v ≤ α*(x^2/25 + R)) (dx t y : ℝ) :
        v ≤ α*(y^2/25 + discount dx t * R) + debit dx t + 0.4*|x-y| := by
    have z := discount_bounds dx t
    have b := mul_nonneg h.1 z.1
    have f := mul_le_of_le_one_right h.1 z.2
    have p := mul_le_of_le_one_right z.1 u.2
    have g := capped (y := y) ⟨b,f.trans h.2⟩ (p.trans z.2) (mul_nonneg b r)
        (by linarith only [mul_le_mul_of_nonneg_left k z.1] :
            discount dx t * v ≤ α*discount dx t*x^2/25 + α*discount dx t*R)
    have d : 0 ≤ debit dx t := by unfold debit; positivity
    have e := mul_le_mul_of_nonneg_right
        (show 1-debit dx t ≤ discount dx t from le_max_right _ _) u.1
    linarith only [g,e,mul_le_of_le_one_right d u.2,mul_le_mul_of_nonneg_right f (sq_nonneg y)]

def reference : ℝ := 35.89975556

theorem change (h : |a-reference| ≤ 3e-9+1.27*|t|) (dx c : ℝ) :
        debit dx t + 0.4*|reference-c| ≤ 1.4*|dx|+0.4*|c-a|+1e-8+2.3*|t| := by
    unfold debit
    rw [abs_sub_comm reference]
    linarith only [abs_sub_le c a reference,h,abs_nonneg t]

end StripPrice

end

end Witsenhausen.Anchor
