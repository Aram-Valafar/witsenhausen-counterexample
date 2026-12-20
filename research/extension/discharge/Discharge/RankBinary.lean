import AnchorMixed
import Discharge.Exp

/-! A Gaussian lower bound on the binary comparison for the second rank.
Testing the reciprocal of the mixture density against a Gaussian reduces
the uniform comparison to convexity and two endpoint inequalities. -/

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped Topology

namespace Witsenhausen.Anchor.Discharge.RankBinary

noncomputable section

private def atom (t u v z : ℝ) := exp (-t*z^2/2 + u*z + v)

private theorem integrable_atom {t : ℝ} (ht : 0 ≤ t) (u v : ℝ) :
        Integrable (atom t u v) noise := by
    have hm : Moderate (atom t u v) := by
        refine ⟨by unfold atom; fun_prop, exp v, |u|, (exp_pos _).le, fun z => ?_⟩
        rw [atom, abs_of_pos (exp_pos _), ← exp_add, exp_le_exp, ← abs_mul]
        linarith only [le_abs_self (u*z), mul_nonneg ht (sq_nonneg z)]
    exact hm.integrable _ _

private theorem atom_mean {t : ℝ} (ht : 0 ≤ t) (u v : ℝ) :
        ∫ z, atom t u v z ∂noise = exp (v + u^2 / (2*(1+t))) / √(1+t) := by
    have pos : 0 < 1 + t := by linarith
    rw [noise, integral_gaussianReal_eq_integral_smul one_ne_zero]
    have factor (z : ℝ) :
            gaussianPDFReal 0 1 z • atom t u v z =
            ((√(2*π))⁻¹ * exp (v + u^2 / (2*(1+t)))) *
                exp (-((1+t)/2) * (z-u/(1+t))^2) := by
        simp only [gaussianPDFReal, NNReal.coe_one, mul_one, sub_zero, smul_eq_mul, atom,
            mul_assoc, ← exp_add]
        congr 2
        field_simp
        ring
    simp_rw [factor]
    rw [integral_const_mul,
        integral_sub_right_eq_self (fun z => exp (-((1+t)/2) * z^2)),
        integral_gaussian, show π/((1+t)/2) = 2*π/(1+t) by field_simp,
        Real.sqrt_div (by positivity)]
    field_simp

/- With q = tilt d z, the two denominator contributions are G²/q and G².
For arbitrary r, (1-r*G*(w/q+1))² ≥ 0 gives a quadratic minorant.
Choosing r after integration proves the bound. -/

private theorem binary_test (d w : ℝ) (hw : 0 < w)
        (G X Y : ℝ → ℝ) (i : Integrable G noise)
        (ix : Integrable X noise) (iy : Integrable Y noise)
        (hx : ∀ z, X z * tilt d z = G z ^ 2) (hy : ∀ z, Y z = G z ^ 2)
        (p : 0 < w * (∫ z, X z ∂noise) + ∫ z, Y z ∂noise) :
        d^2*w*(∫ z, G z ∂noise)^2 /
            (w*(∫ z, X z ∂noise) + ∫ z, Y z ∂noise) ≤ cross d w 1 := by
    let A := ∫ z, G z ∂noise
    let B := w*(∫ z, X z ∂noise) + ∫ z, Y z ∂noise
    have test (r : ℝ) : d^2*w*(2*r*A - r^2*B) ≤ cross d w 1 := by
        have isum : Integrable (fun z => w*X z + Y z) noise := (ix.const_mul w).add iy
        unfold A B cross
        rw [← integral_const_mul, ← integral_const_mul w,
            ← integral_add (ix.const_mul w) iy, ← integral_const_mul,
            ← integral_sub (i.const_mul _) (isum.const_mul _),
            ← integral_const_mul]
        refine integral_mono (((i.const_mul _).sub (isum.const_mul _)).const_mul _)
            (inward_integrable d hw.le zero_le_one) fun z => ?_
        have ht := tilt_pos d z
        change d^2*w*(2*r*G z - r^2*(w*X z + Y z)) ≤ inward w (1*tilt d z) d
        rw [one_mul, inward, mul_div_assoc]
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        apply (mul_le_mul_iff_left₀ ht).mp
        rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity), hy, sub_mul, mul_assoc (r^2),
            add_mul, mul_assoc w, hx]
        nlinarith only [sq_nonneg (tilt d z - r*G z*(w+tilt d z))]
    have pos : 0 < B := p
    calc
        _ = d^2*w*(2*(A/B)*A - (A/B)^2*B) := by
            change d^2*w*A^2/B = _
            field_simp
            ring
        _ ≤ _ := test _

/- The free test Gaussian G is normalized so that its mean is independent
of d. Its quadratic coefficient is −0.39 and its linear coefficient is
1.085d. Both normalizing factors for G²/q and G² reduce to √2.56 = 1.6. -/

private def denom (d : ℝ) :=
    3.5 * exp (19321 / 182272 * d^2) + exp (47089 / 182272 * d^2)

private theorem binary_lower (d : ℝ) :
        d^2 * (280/89) / denom d ≤ cross d 3.5 1 := by
    let b := 1.085*d
    let v := -(47089/142400)*d^2
    let G := atom 0.78 b v
    let X := atom 1.56 (2*b-d) (2*v+d^2/2)
    let Y := atom 1.56 (2*b) (2*v)
    have hx (z : ℝ) : X z * tilt d z = G z ^ 2 := by
        unfold X G atom tilt
        rw [pow_two (exp _), ← exp_add, ← exp_add]
        congr 1
        ring
    have hy (z : ℝ) : Y z = G z ^ 2 := by
        unfold Y G atom
        rw [pow_two (exp _), ← exp_add]
        congr 1
        ring
    have g : ∫ z, G z ∂noise = 1 / √(1.78 : ℝ) := by
        rw [show G = atom 0.78 b v from rfl, atom_mean (by norm_num)]
        rw [show v + b^2/(2*(1+0.78)) = 0 by unfold v b; ring, exp_zero]
        norm_num
    have h : 3.5 * (∫ z, X z ∂noise) + ∫ z, Y z ∂noise = denom d / 1.6 := by
        unfold X Y denom
        rw [atom_mean (by norm_num), atom_mean (by norm_num),
            show √(1+1.56 : ℝ) = 1.6 by
                exact (sqrt_eq_iff_mul_self_eq (by norm_num) (by norm_num)).mpr (by norm_num),
            show 2*v+d^2/2+(2*b-d)^2/(2*(1+1.56)) = 19321/182272*d^2 by unfold v b; ring,
            show 2*v+(2*b)^2/(2*(1+1.56)) = 47089/182272*d^2 by unfold v b; ring]
        ring
    have lb := binary_test d 3.5 (by norm_num) G X Y (integrable_atom (by norm_num) _ _)
        (integrable_atom (by norm_num) _ _) (integrable_atom (by norm_num) _ _) hx hy
        (by rw [h]; unfold denom; positivity)
    rw [g, h, div_pow, Real.sq_sqrt (by norm_num), div_div_eq_mul_div] at lb
    convert lb using 2
    ring

/- Each exponential is multiplied by the same comparison price divided by d².
The resulting functions are convex throughout the interval, so the endpoint
checks suffice even though the denominator by itself increases rapidly. -/

private def price (x : ℝ) := 0.81 / x^2 + 0.42 / x - 0.04
private def rate (x : ℝ) := -1.62 / x^3 - 0.42 / x^2
private def accel (x : ℝ) := 4.86 / x^4 + 0.84 / x^3

private theorem price_deriv {x : ℝ} (hx : 0 < x) : HasDerivAt price (rate x) x := by
    have h := hasDerivAt_id' x
    have h₁ := (hasDerivAt_const x (0.81 : ℝ)).div (h.pow 2) (pow_ne_zero 2 hx.ne')
    have h₂ := (hasDerivAt_const x (0.42 : ℝ)).div h hx.ne'
    apply ((h₁.add h₂).sub_const 0.04).congr_deriv
    norm_num [rate]
    field_simp
    ring

private theorem rate_deriv {x : ℝ} (hx : 0 < x) : HasDerivAt rate (accel x) x := by
    have h := hasDerivAt_id' x
    have h₁ := (hasDerivAt_const x (-1.62 : ℝ)).div (h.pow 3) (pow_ne_zero 3 hx.ne')
    have h₂ := (hasDerivAt_const x (0.42 : ℝ)).div (h.pow 2) (pow_ne_zero 2 hx.ne')
    apply (h₁.sub h₂).congr_deriv
    norm_num [accel]
    field_simp
    ring

private def term (a x : ℝ) := price x * exp (a*x^2)
private def gradient (a x : ℝ) := (rate x + 2*a*x*price x) * exp (a*x^2)

private theorem term_deriv (a : ℝ) {x : ℝ} (hx : 0 < x) :
        HasDerivAt (term a) (gradient a x) x := by
    have h := (((hasDerivAt_id' x).pow 2).const_mul a).exp
    apply ((price_deriv hx).mul h).congr_deriv
    norm_num [gradient]
    ring

private theorem grad_deriv (a : ℝ) {x : ℝ} (hx : 0 < x) :
        HasDerivAt (gradient a)
            ((accel x + 4*a*x*rate x + (2*a+4*a^2*x^2)*price x) * exp (a*x^2)) x := by
    have h := hasDerivAt_id' x
    have h₁ := (rate_deriv hx).add ((h.const_mul (2*a)).mul (price_deriv hx))
    apply (h₁.mul ((h.pow 2).const_mul a).exp).congr_deriv
    norm_num
    ring

private theorem curvature {a x : ℝ} (ha : 0 ≤ a) (hx : 0 < x) (h : x ≤ 21/8) :
        0 ≤ accel x + 4*a*x*rate x + (2*a+4*a^2*x^2)*price x := by
    let z := a*x^2
    have hz : 0 ≤ z := by unfold z; positivity
    have e : (accel x + 4*a*x*rate x + (2*a+4*a^2*x^2)*price x) * x^4 =
            0.81 * (4*z^2-6*z+6) + 0.42*x*(3*z^2-2.5*z+2) +
                x*(0.105-0.04*x)*(4*z^2+2*z) := by
        unfold z accel rate price
        field_simp
        ring
    apply nonneg_of_mul_nonneg_left _ (show 0 < x^4 by positivity)
    rw [e]
    have q₁ : 0 ≤ 4*z^2-6*z+6 := by nlinarith only [sq_nonneg (2*z-1.5)]
    have q₂ : 0 ≤ 3*z^2-2.5*z+2 := by nlinarith only [sq_nonneg (z-0.5), sq_nonneg z]
    have q₃ : 0 ≤ 0.105-0.04*x := by linarith
    positivity

private theorem term_convex {a : ℝ} (ha : 0 ≤ a) :
        ConvexOn ℝ (Icc (15/8 : ℝ) (21/8)) (term a) := by
    have pos : ∀ x ∈ Icc (15/8 : ℝ) (21/8), 0 < x :=
        fun _ hx => lt_of_lt_of_le (by norm_num) hx.1
    have second (x : ℝ) (hx : 0 < x) :
            HasDerivAt (deriv (term a))
                ((accel x + 4*a*x*rate x + (2*a+4*a^2*x^2)*price x) * exp (a*x^2)) x := by
        apply (grad_deriv a hx).congr_of_eventuallyEq
        filter_upwards [lt_mem_nhds hx] with y hy
        exact (term_deriv a hy).deriv
    refine convexOn_of_deriv2_nonneg' (convex_Icc _ _)
        (fun x h => (term_deriv a (pos x h)).differentiableAt.differentiableWithinAt)
        (fun x h => (second x (pos x h)).differentiableAt.differentiableWithinAt) ?_
    intro x h
    change 0 ≤ deriv (deriv (term a)) x
    rw [(second x (pos x h)).deriv]
    exact mul_nonneg (curvature ha (pos x h) h.2) (exp_pos _).le

private theorem endpoint_low :
        price (15/8) * denom (15/8) < 280/89 := by
    have a : exp (19321/182272 * (15/8)^2) < 1.4516 := by exp_bound
    have b : exp (47089/182272 * (15/8)^2) < 2.4800 := by exp_bound
    unfold price denom
    linarith only [a,b]

private theorem endpoint_high :
        price (21/8) * denom (21/8) < 280/89 := by
    have a : exp (19321/182272 * (21/8)^2) < 2.076 := by exp_bound
    have b : exp (47089/182272 * (21/8)^2) < 5.931 := by exp_bound
    unfold price denom
    linarith only [a,b]

private theorem price_test {d : ℝ} (h : d ∈ Icc (15/8 : ℝ) (21/8)) :
        0.81 + 0.42*d - 0.04*d^2 < cross d 3.5 1 := by
    have pos : 0 < d := lt_of_lt_of_le (by norm_num) h.1
    have cvx : ConvexOn ℝ (Icc (15/8 : ℝ) (21/8)) (fun x => price x * denom x) := by
        have ha := term_convex (show (0 : ℝ) ≤ 19321/182272 by norm_num)
        have hb := term_convex (show (0 : ℝ) ≤ 47089/182272 by norm_num)
        have hs := (ha.smul (show (0 : ℝ) ≤ 3.5 by norm_num)).add hb
        convert hs using 1
        ext x
        simp only [Pi.add_apply, smul_eq_mul, term, denom]
        ring
    have le : (15/8 : ℝ) ≤ 21/8 := by norm_num
    have up := cvx.le_on_segment (left_mem_Icc.mpr le) (right_mem_Icc.mpr le)
        (show d ∈ segment ℝ _ _ by rw [segment_eq_Icc le]; exact h)
    have lt := up.trans_lt (max_lt endpoint_low endpoint_high)
    apply lt_of_lt_of_le _ (binary_lower d)
    rw [lt_div_iff₀ (show 0 < denom d by unfold denom; positivity)]
    have eq : 0.81 + 0.42*d - 0.04*d^2 = d^2 * price d := by
        unfold price
        field_simp
    rw [eq, mul_assoc]
    exact mul_lt_mul_of_pos_left lt (by positivity)

theorem second_last (a b c d : ℝ)
        (_ : a ∈ Icc Level.second.minimum Level.second.maximum)
        (_ : c-a ∈ Ioo Level.second.offset Level.second.top)
        (hr : b-c ∈ Ioo 2.16 Level.second.length) (hd : 15/8 < d)
        (upper : d ≤ 21/8 ∨ b-c ≤ 2.16) : Level.second.banned a b c d := by
    have bound := price_test ⟨hd.le,upper.resolve_right (not_le.mpr hr.1)⟩
    refine .inr (.inl ⟨3.5, by norm_num, ?_⟩)
    have pos : 0 < d := by linarith
    have len : b-c < 5.25 := hr.2
    change 3.5*0.18 + (0.18 + d*(2*(b-c)-d)/25) < cross d 3.5 1
    nlinarith only [bound, mul_lt_mul_of_pos_left len pos]

end

end Witsenhausen.Anchor.Discharge.RankBinary
