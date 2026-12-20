import AnchorBand
import Discharge.Phi

/-! Exact Gaussian moments.

`GaussianCells.absolute`: the first absolute moment of the standard normal
is `2 * phi 0 = √(2/π) < 0.7979`, from the antiderivative `-phi` of
`x * phi x`. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set Filter Topology

theorem phi_abs (z : ℝ) : phi |z| = phi z := by
    rw [phi_exp, phi_exp z, sq_abs]

theorem hasDerivAt_phi (x : ℝ) : HasDerivAt phi (-(x * phi x)) x := by
    have h := (((hasDerivAt_pow 2 x).div_const 2).neg.exp).const_mul (phi 0)
    convert h using 1
    · exact funext phi_exp
    · rw [phi_exp x]
      simp only [Pi.neg_apply]
      ring

theorem tendsto_phi : Tendsto phi atTop (𝓝 0) := by
    have q : Tendsto (fun x : ℝ => -(x^2/2)) atTop atBot :=
        tendsto_neg_atTop_atBot.comp ((tendsto_pow_atTop two_ne_zero).atTop_div_const two_pos)
    have h := (Real.tendsto_exp_atBot.comp q).const_mul (phi 0)
    rw [mul_zero] at h
    exact h.congr fun x => (phi_exp x).symm

theorem integral_Ioi_mul_phi : ∫ x in Ioi (0:ℝ), x * phi x = phi 0 := by
    have h := integral_Ioi_of_hasDerivAt_of_nonneg' (g := fun x => -phi x)
        (g' := fun x => x * phi x) (a := 0) (l := 0)
        (fun x _ => by simpa using (hasDerivAt_phi x).neg)
        (fun x hx => mul_nonneg (le_of_lt hx) (phi_pos x).le)
        (by simpa using tendsto_phi.neg)
    rw [h]
    ring

/-- `E|Z| = 2 phi 0` for a standard normal `Z`. -/
theorem abs_moment : ∫ z, |z| ∂noise = 2 * phi 0 := by
    rw [integral_gaussianReal_eq_integral_smul (by norm_num)]
    have e : (fun x => gaussianPDFReal 0 1 x • |x|) = fun x => |x| * phi |x| := by
        funext x
        rw [smul_eq_mul, phi_abs, mul_comm]
        rfl
    have c := integral_comp_abs (f := fun y => y * phi y)
    simp only at c
    rw [e, c, integral_Ioi_mul_phi]

/-- `GaussianCells.absolute`. -/
theorem gaussian_absolute : (∫ z, |z| ∂noise) ≤ 0.8 := by
    rw [abs_moment]
    linarith [phi_zero_lt]

end Witsenhausen.Anchor.Discharge
