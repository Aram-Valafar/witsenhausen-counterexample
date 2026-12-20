import AnchorStageH
import Discharge.Tail

/-! Lower bounds for `crest k = E[forcing k Z] / k²` from polynomial minorants.

With `A = k² - 1`, `forcing k z = 4A/(z²+A) - 2`. For nodes `xᵢ` put
`W(u) = ∏ (u - xᵢ²)²`. Then
`p(z) = (W(-A) - W(z²)) / (W(-A) (z²+A))` is a polynomial in `z²`, and
`1/(z²+A) - p(z) = W(z²) / (W(-A) (z²+A)) ≥ 0`. So `E[p(Z)]`, a rational
combination of the moments `E[Z^(2j)] = (2j-1)!!`, bounds `E[1/(Z²+A)]` from
below. Nodes near the Gauss–Hermite nodes make the bound tight. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set

/-- Moments of the standard normal. -/
def gm : ℕ → ℝ
    | 0 => 1
    | 1 => 0
    | n + 2 => (n + 1) * gm n

theorem integrable_pow_phi (n : ℕ) : Integrable (fun z => z^n * phi z) := by
    have h := (integrable_rpow_mul_exp_neg_mul_sq (b := 1/2) (by norm_num)
        (s := (n:ℝ)) (by linarith [Nat.cast_nonneg (α := ℝ) n])).const_mul (phi 0)
    refine h.congr (ae_of_all _ fun z => ?_)
    simp only [Real.rpow_natCast]
    rw [phi_exp z]
    ring_nf

theorem moment_two (n : ℕ) :
        ∫ z, z^(n+2) * phi z = (n+1) * ∫ z, z^n * phi z := by
    have d : ∀ z, HasDerivAt (fun z => z^(n+1) * phi z)
            ((n+1) * (z^n * phi z) - z^(n+2) * phi z) z := fun z => by
        have h := (hasDerivAt_pow (n+1) z).mul (hasDerivAt_phi z)
        convert h using 1
        push_cast
        ring
    have i : Integrable fun z => (n+1) * (z^n * phi z) - z^(n+2) * phi z :=
        ((integrable_pow_phi n).const_mul _).sub (integrable_pow_phi (n+2))
    have z := integral_eq_zero_of_hasDerivAt_of_integrable d i (integrable_pow_phi (n+1))
    rw [integral_sub ((integrable_pow_phi n).const_mul _) (integrable_pow_phi (n+2)),
        integral_const_mul] at z
    linarith

theorem moment_eq (n : ℕ) : ∫ z, z^n * phi z = gm n := by
    induction n using Nat.strong_induction_on with
    | _ n ih =>
        match n with
        | 0 =>
            simp only [pow_zero, one_mul, gm]
            exact integral_gaussianPDFReal_eq_one 0 one_ne_zero
        | 1 =>
            have d : ∀ z, HasDerivAt phi (-(z^1 * phi z)) z := fun z => by
                simpa using hasDerivAt_phi z
            have z := integral_eq_zero_of_hasDerivAt_of_integrable d
                (integrable_pow_phi 1).neg phi_integrable
            rw [integral_neg] at z
            simp only [gm]
            linarith
        | n + 2 =>
            rw [moment_two, ih n (by omega), gm]

theorem noise_moment (n : ℕ) : ∫ z, z^n ∂noise = gm n := by
    rw [integral_gaussianReal_eq_integral_smul one_ne_zero, ← moment_eq]
    congr 1
    funext z
    rw [smul_eq_mul, mul_comm]
    rfl

theorem noise_integrable_pow (n : ℕ) : Integrable (fun z : ℝ => z^n) noise := by
    have h := (memLp_id_gaussianReal' (μ := 0) (v := 1) (n : ENNReal)
        (ENNReal.natCast_ne_top n)).integrable_norm_pow'
    refine h.mono' (by fun_prop) (ae_of_all _ fun z => ?_)
    simp [norm_pow]

/-- `E[Z^n p(Z)]` for a coefficient list `p`. -/
def momL : List ℝ → ℕ → ℝ
    | [], _ => 0
    | a :: p, n => a * gm n + momL p (n+1)

theorem pow_pe_integrable (p : List ℝ) (n : ℕ) :
        Integrable (fun z => z^n * pe p z) noise := by
    induction p generalizing n with
    | nil => simp [pe]
    | cons a p ih =>
        have e : (fun z => z^n * pe (a :: p) z) = fun z => a * z^n + z^(n+1) * pe p z := by
            funext z
            simp only [pe]
            ring
        rw [e]
        exact ((noise_integrable_pow n).const_mul a).add (ih (n+1))

theorem integral_pow_pe (p : List ℝ) (n : ℕ) : ∫ z, z^n * pe p z ∂noise = momL p n := by
    induction p generalizing n with
    | nil => simp [pe, momL]
    | cons a p ih =>
        have e : (fun z => z^n * pe (a :: p) z) = fun z => a * z^n + z^(n+1) * pe p z := by
            funext z
            simp only [pe]
            ring
        rw [e, integral_add ((noise_integrable_pow n).const_mul a) (pow_pe_integrable p (n+1)),
            integral_const_mul, noise_moment, ih, momL]

/-- A polynomial below `1/(z²+A)` everywhere, from a nonnegative `W`. -/
theorem minorant {A Wa : ℝ} {p : List ℝ} {W : ℝ → ℝ} (hA : 0 < A) (hWa : 0 < Wa)
        (hW : ∀ z, 0 ≤ W z) (hid : ∀ z, pe p z * ((z^2 + A) * Wa) = Wa - W z) (z : ℝ) :
        pe p z ≤ 1 / (z^2 + A) := by
    have d : 0 < (z^2 + A) * Wa := by positivity
    rw [le_div_iff₀ (by positivity)]
    have := hid z
    have := hW z
    nlinarith

theorem crest_ge {k : ℝ} (hk : 1 < k) {p : List ℝ}
        (hp : ∀ z, pe p z ≤ 1 / (z^2 + (k^2 - 1))) :
        (4 * (k^2 - 1) * momL p 0 - 2) / k^2 ≤ crest k := by
    unfold crest
    have A : 0 < k^2 - 1 := by nlinarith
    have i : Integrable (fun z => 4 * (k^2 - 1) * pe p z - 2) noise := by
        have := (pow_pe_integrable p 0).const_mul (4 * (k^2 - 1))
        simp only [pow_zero, one_mul] at this
        exact this.sub (integrable_const 2)
    have v : ∫ z, (4 * (k^2 - 1) * pe p z - 2) ∂noise = 4 * (k^2 - 1) * momL p 0 - 2 := by
        have := (pow_pe_integrable p 0)
        simp only [pow_zero, one_mul] at this
        rw [integral_sub (this.const_mul _) (integrable_const 2), integral_const_mul,
            ← integral_pow_pe p 0]
        simp
    rw [← v, div_le_div_iff_of_pos_right (by positivity)]
    refine integral_mono i (forcing_integrable hk) fun z => ?_
    unfold forcing
    have := mul_le_mul_of_nonneg_left (hp z) (by linarith : 0 ≤ 4 * (k^2 - 1))
    rw [mul_one_div] at this
    linarith

end Witsenhausen.Anchor.Discharge
