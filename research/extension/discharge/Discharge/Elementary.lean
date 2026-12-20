import AnchorStageH
import Discharge.Phi
import Discharge.Exp

/-! Small premise fields with short analytic proofs: the three
`IndividualCells` bounds (Taylor and monotonicity) and the two
`ProbeCells.remote` Gaussian ratios. -/

namespace Witsenhausen.Anchor.Discharge

open Real

theorem individual_tilt : ∀ x : ℝ, |x| ≤ 0.362 → Real.exp (x^2)-1 ≤ 1.08*x^2 := by
    intro x hx
    have y0 : 0 ≤ x^2 := sq_nonneg x
    have y1 : x^2 ≤ 0.131044 := by nlinarith [sq_abs x, abs_nonneg x]
    -- exp y ≤ 1 + y + y²/2 + (2/9) y³ for |y| ≤ 1
    have h := Real.exp_bound (x := x^2) (by rw [abs_of_nonneg y0]; linarith) (n := 3) (by norm_num)
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, abs_of_nonneg y0]
        at h
    norm_num at h
    nlinarith [(abs_le.mp h).2, mul_nonneg y0 y0, mul_nonneg (mul_nonneg y0 y0) y0]

theorem individual_var : ∀ v ∈ Set.Icc (0:ℝ) varCap, Real.exp (v/2)*v*1.08 ≤ 0.011908 := by
    rintro v ⟨h0, h1⟩
    have c : varCap = 0.131044/12 := by norm_num [varCap]
    rw [c] at h1
    have e : Real.exp (v/2) ≤ 1.0054752 :=
        (Real.exp_le_exp.mpr (by linarith : v/2 ≤ 0.131044/24)).trans (by exp_bound)
    nlinarith [Real.exp_pos (v/2)]

theorem individual_bill : ∀ v ∈ Set.Icc (0:ℝ) varCap, ∀ d ∈ Set.Icc (0:ℝ) 0.362,
        v*Real.exp (v/2+d^2)*(2+d*Real.sqrt (1+d^2)) ≤ 0.03 := by
    rintro v ⟨v0, v1⟩ d ⟨d0, d1⟩
    have c : varCap = 0.131044/12 := by norm_num [varCap]
    rw [c] at v1
    have e : Real.exp (v/2+d^2) ≤ 1.1462645 :=
        (Real.exp_le_exp.mpr (by nlinarith : v/2+d^2 ≤ 0.131044/24 + 0.131044)).trans
            (by exp_bound)
    have s : Real.sqrt (1+d^2) ≤ 1.06351 :=
        Real.sqrt_le_iff.mpr ⟨by norm_num, by nlinarith⟩
    have w : 2+d*Real.sqrt (1+d^2) ≤ 2.385 := by
        nlinarith [mul_le_mul d1 s (Real.sqrt_nonneg _) (by norm_num : (0:ℝ) ≤ 0.362)]
    have p : 0 ≤ 2+d*Real.sqrt (1+d^2) := by positivity
    calc v*Real.exp (v/2+d^2)*(2+d*Real.sqrt (1+d^2))
        ≤ (0.131044/12)*1.1462645*2.385 := by
            apply mul_le_mul (mul_le_mul v1 e (Real.exp_pos _).le (by norm_num)) w p
            positivity
      _ ≤ 0.03 := by norm_num

/-- `x e^(−x²/2) ≤ 1`, from `e^(x²/2) ≥ 1 + x²/2 ≥ x`. -/
theorem mul_exp_neg_sq_le (x : ℝ) : x * Real.exp (-(x^2/2)) ≤ 1 := by
    rw [Real.exp_neg, ← div_eq_mul_inv, div_le_one (Real.exp_pos _)]
    nlinarith [Real.add_one_le_exp (x^2/2), sq_nonneg (x-1)]

theorem probe_remote : ∀ z w : ℝ, 0 ≤ w →
        phi (z+w) ≤ Real.exp ((Excess.back z)^2/2)*phi z ∧
        w*phi (z+w) ≤ (1+Excess.back z)*Real.exp ((Excess.back z)^2/2)*phi z := by
    intro z w hw
    have b0 : 0 ≤ Excess.back z := le_max_right _ _
    have bz : -z ≤ Excess.back z := le_max_left _ _
    set b := Excess.back z
    have hp : 0 ≤ phi z := by
        unfold phi; exact (ProbabilityTheory.gaussianPDFReal_pos 0 1 z (by norm_num)).le
    rw [phi_shift (z+w) z]
    have q : (z^2-(z+w)^2)/2 ≤ b^2/2 + -((w-b)^2/2) := by nlinarith
    have e : Real.exp ((z^2-(z+w)^2)/2) ≤ Real.exp (b^2/2) * Real.exp (-((w-b)^2/2)) := by
        rw [← Real.exp_add]; exact Real.exp_le_exp.mpr q
    have e1 : Real.exp (-((w-b)^2/2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
    have E := Real.exp_pos (b^2/2)
    constructor
    · calc phi z * Real.exp ((z^2-(z+w)^2)/2)
            ≤ phi z * (Real.exp (b^2/2) * 1) :=
                mul_le_mul_of_nonneg_left (e.trans (mul_le_mul_of_nonneg_left e1 E.le)) hp
          _ = Real.exp (b^2/2) * phi z := by ring
    · have m : w * Real.exp (-((w-b)^2/2)) ≤ 1 + b := by
            have := mul_exp_neg_sq_le (w-b)
            nlinarith [Real.exp_pos (-((w-b)^2/2))]
      calc w * (phi z * Real.exp ((z^2-(z+w)^2)/2))
          ≤ w * (phi z * (Real.exp (b^2/2) * Real.exp (-((w-b)^2/2)))) :=
              mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left e hp) hw
        _ = phi z * Real.exp (b^2/2) * (w * Real.exp (-((w-b)^2/2))) := by ring
        _ ≤ phi z * Real.exp (b^2/2) * (1 + b) :=
              mul_le_mul_of_nonneg_left m (mul_nonneg hp E.le)
        _ = (1+b) * Real.exp (b^2/2) * phi z := by ring

end Witsenhausen.Anchor.Discharge
