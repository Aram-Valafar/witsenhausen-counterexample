import Discharge.Crest
import Discharge.Normal

/-! The tail integrals of `Cloud.shell` and `Cloud.Outer.shell` outside `[0, 8]`.

Below 0 the shell is a constant times the even polynomial `P y = (y⁴+a²y²+B)/2`,
so that part is half of `E[P(Z)]`. Above 8 the integrand is at most `exp(-y)/8`,
from `exp w ≥ w⁴/24` with `w = y²/2 - (1+a)y - a²/2`. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set

theorem setIntegral_noise (f : ℝ → ℝ) {s : Set ℝ} (hs : MeasurableSet s) :
        ∫ y in s, f y ∂noise = ∫ y in s, phi y * f y := by
    rw [← integral_indicator hs, integral_gaussianReal_eq_integral_smul one_ne_zero,
        ← integral_indicator hs]
    congr 1
    funext y
    simp only [indicator, smul_eq_mul]
    split_ifs <;> simp [phi]

/-- Half of the integral of an even function lies on the negative half-line. -/
theorem integral_Iio_even {g : ℝ → ℝ} (hg : ∀ x, g (-x) = g x) :
        ∫ x in Iio 0, g x = (∫ x, g x) / 2 := by
    have a : (fun x => g |x|) = g := funext fun x => by
        rcases le_total 0 x with h | h
        · rw [abs_of_nonneg h]
        · rw [abs_of_nonpos h, hg]
    have c := integral_comp_abs (f := g)
    rw [a] at c
    have n := integral_comp_neg_Ioi 0 g
    simp only [neg_zero, hg] at n
    rw [← integral_Iic_eq_integral_Iio, ← n, c]
    ring

theorem shell_poly (a B y : ℝ) : (y^4 + a^2*y^2 + B)/2 = pe [B/2, 0, a^2/2, 0, 1/2] y := by
    simp only [pe]; ring

theorem integral_shell_poly (a B : ℝ) :
        ∫ y, phi y * ((y^4 + a^2*y^2 + B)/2) = (3 + a^2 + B)/2 := by
    have h := integral_pow_pe [B/2, 0, a^2/2, 0, 1/2] 0
    have v : momL [B/2, 0, a^2/2, 0, 1/2] 0 = (3 + a^2 + B)/2 := by
        norm_num [momL, gm]
        ring
    rw [v, integral_gaussianReal_eq_integral_smul one_ne_zero] at h
    rw [← h]
    congr 1
    funext y
    rw [shell_poly, smul_eq_mul, pow_zero, one_mul]
    rfl

theorem integrable_shell_poly (a B : ℝ) :
        Integrable (fun y => phi y * ((y^4 + a^2*y^2 + B)/2)) := by
    have h := (((integrable_pow_phi 4).add ((integrable_pow_phi 2).const_mul (a^2))).add
        ((integrable_pow_phi 0).const_mul B)).div_const 2
    refine h.congr (ae_of_all _ fun y => ?_)
    simp only [Pi.add_apply]
    ring

/-- Above 8 the shell integrand is at most `exp(-y)/8`. -/
theorem shell_far {a B y : ℝ} (ha : 0 ≤ a) (ha' : a ≤ 0.412) (hB : 0 ≤ B) (hB' : B ≤ 5)
        (hy : 8 ≤ y) :
        phi y * (exp (a*y + a^2/2) * ((y^4 + a^2*y^2 + B)/2)) ≤ exp (-y) / 8 := by
    have a2 : a^2 ≤ 0.17 := by nlinarith
    have y0 : 0 ≤ y := by linarith
    have hw : 0.32 * y^2 ≤ y^2/2 - (1+a)*y - a^2/2 := by
        nlinarith [mul_le_mul_of_nonneg_right ha' y0, mul_nonneg (sub_nonneg.2 hy) y0]
    have hw0 : 0 ≤ y^2/2 - (1+a)*y - a^2/2 := le_trans (by positivity) hw
    have y4 : (8:ℝ)^4 ≤ y^4 := pow_le_pow_left₀ (by norm_num) hy 4
    have y2 : 64 ≤ y^2 := by nlinarith
    have hP : (y^4 + a^2*y^2 + B)/2 ≤ 0.51 * y^4 := by
        nlinarith [mul_le_mul_of_nonneg_right a2 (sq_nonneg y),
            mul_le_mul_of_nonneg_left y2 (sq_nonneg y)]
    have f4 : ((Nat.factorial 4 : ℕ) : ℝ) = 24 := by norm_num [Nat.factorial]
    have hE := pow_div_factorial_le_exp (hx := hw0) (n := 4)
    rw [f4] at hE
    have h1 : (0.32 * y^2)^4 ≤ (y^2/2 - (1+a)*y - a^2/2)^4 :=
        pow_le_pow_left₀ (by positivity) hw 4
    have key : phi 0 * ((y^4 + a^2*y^2 + B)/2) ≤ exp (y^2/2 - (1+a)*y - a^2/2) / 8 := by
        have p := phi_zero_lt
        have p0 := (phi_pos 0).le
        have P0 : 0 ≤ (y^4 + a^2*y^2 + B)/2 := div_nonneg (add_nonneg (by positivity) hB) (by norm_num)
        calc phi 0 * ((y^4 + a^2*y^2 + B)/2) ≤ 0.4 * (0.51 * y^4) :=
                mul_le_mul (by linarith) hP P0 (by norm_num)
            _ ≤ (0.32 * y^2)^4 / 24 / 8 := by
                nlinarith [mul_le_mul_of_nonneg_right y4 (by positivity : (0:ℝ) ≤ y^4)]
            _ ≤ exp (y^2/2 - (1+a)*y - a^2/2) / 8 := by linarith
    have split : phi y * (exp (a*y + a^2/2) * ((y^4 + a^2*y^2 + B)/2)) =
            phi 0 * ((y^4 + a^2*y^2 + B)/2) * exp (-(y^2/2 - (1+a)*y - a^2/2)) * exp (-y) := by
        rw [phi_exp y]
        have : exp (-(y^2/2)) * exp (a*y + a^2/2) =
                exp (-(y^2/2 - (1+a)*y - a^2/2)) * exp (-y) := by
            rw [← exp_add, ← exp_add]; ring_nf
        linear_combination (phi 0 * ((y^4 + a^2*y^2 + B)/2)) * this
    rw [split]
    have m := mul_le_mul_of_nonneg_right key (exp_pos (-(y^2/2 - (1+a)*y - a^2/2))).le
    rw [div_mul_eq_mul_div, ← exp_add, add_neg_cancel, exp_zero] at m
    have := mul_le_mul_of_nonneg_right m (exp_pos (-y)).le
    linarith

/-- The tail integral of a shell with slope `a`, floor `c0` below 0 and constant `B`. -/
theorem shell_tails {a c0 B U : ℝ} (ha : 0 ≤ a) (ha' : a ≤ 0.412) (hB : 0 ≤ B) (hB' : B ≤ 5)
        (hc : 0 < c0) (hU : c0 * ((3 + a^2 + B)/2) / 2 + exp (-8) / 8 < U) :
        (∫ y in (Icc (0:ℝ) 8)ᶜ, (if y < 0 then c0 else exp (a*y + a^2/2)) *
            ((y^4 + a^2*y^2 + B)/2) ∂noise) ∈ Ioo 0 U := by
    have hs : (Icc (0:ℝ) 8)ᶜ = Iio 0 ∪ Ioi 8 := by
        ext y
        simp only [mem_compl_iff, mem_Icc, mem_union, mem_Iio, mem_Ioi, not_and_or, not_le]
    have d : Disjoint (Iio (0:ℝ)) (Ioi 8) :=
        disjoint_left.mpr fun y h1 h2 => by simp only [mem_Iio, mem_Ioi] at h1 h2; linarith
    rw [setIntegral_noise _ measurableSet_Icc.compl, hs]
    have low : ∀ y ∈ Iio (0:ℝ), phi y * ((if y < 0 then c0 else exp (a*y + a^2/2)) *
            ((y^4 + a^2*y^2 + B)/2)) = c0 * (phi y * ((y^4 + a^2*y^2 + B)/2)) :=
        fun y hy => by rw [if_pos (show y < 0 from hy)]; ring
    have high : ∀ y ∈ Ioi (8:ℝ), phi y * ((if y < 0 then c0 else exp (a*y + a^2/2)) *
            ((y^4 + a^2*y^2 + B)/2)) = phi y * (exp (a*y + a^2/2) * ((y^4 + a^2*y^2 + B)/2)) :=
        fun y hy => by rw [if_neg (by simp only [mem_Ioi] at hy; linarith)]
    have far : ∀ y ∈ Ioi (8:ℝ),
            phi y * (exp (a*y + a^2/2) * ((y^4 + a^2*y^2 + B)/2)) ≤ exp (-y) / 8 :=
        fun y hy => shell_far ha ha' hB hB' (le_of_lt hy)
    have P0 : ∀ y : ℝ, 0 ≤ (y^4 + a^2*y^2 + B)/2 := fun y =>
        div_nonneg (add_nonneg (by positivity) hB) (by norm_num)
    have i1 := (((integrable_shell_poly a B).const_mul c0).integrableOn (s := Iio 0)).congr_fun
        (fun y hy => (low y hy).symm) measurableSet_Iio
    have i2' : IntegrableOn (fun y => phi y * (exp (a*y + a^2/2) * ((y^4 + a^2*y^2 + B)/2)))
            (Ioi 8) := by
        refine Integrable.mono' ((integrableOn_exp_neg_Ioi 8).div_const 8)
            ((measurable_gaussianPDFReal 0 1).mul (by fun_prop)).aestronglyMeasurable
            (ae_restrict_of_forall_mem measurableSet_Ioi fun y hy => ?_)
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (phi_pos y).le
            (mul_nonneg (exp_pos _).le (P0 y)))]
        exact far y hy
    have i2 := i2'.congr_fun (fun y hy => (high y hy).symm) measurableSet_Ioi
    rw [setIntegral_union d measurableSet_Ioi i1 i2]
    have e1 : ∫ y in Iio 0, phi y * ((if y < 0 then c0 else exp (a*y + a^2/2)) *
            ((y^4 + a^2*y^2 + B)/2)) = c0 * ((3 + a^2 + B)/2) / 2 := by
        rw [setIntegral_congr_fun measurableSet_Iio low, integral_const_mul,
            integral_Iio_even (g := fun y => phi y * ((y^4 + a^2*y^2 + B)/2))
                (fun x => by simp only [phi_neg]; ring), integral_shell_poly]
        ring
    have e2 : 0 ≤ ∫ y in Ioi 8, phi y * ((if y < 0 then c0 else exp (a*y + a^2/2)) *
            ((y^4 + a^2*y^2 + B)/2)) := by
        rw [setIntegral_congr_fun measurableSet_Ioi high]
        exact setIntegral_nonneg measurableSet_Ioi fun y _ =>
            mul_nonneg (phi_pos y).le (mul_nonneg (exp_pos _).le (P0 y))
    have e3 : ∫ y in Ioi 8, phi y * ((if y < 0 then c0 else exp (a*y + a^2/2)) *
            ((y^4 + a^2*y^2 + B)/2)) ≤ exp (-8) / 8 := by
        rw [setIntegral_congr_fun measurableSet_Ioi high]
        refine (setIntegral_mono_on i2' ((integrableOn_exp_neg_Ioi 8).div_const 8)
            measurableSet_Ioi far).trans (le_of_eq ?_)
        rw [integral_div, integral_exp_neg_Ioi]
    have pos : 0 < c0 * ((3 + a^2 + B)/2) / 2 := by
        have := sq_nonneg a
        exact div_pos (mul_pos hc (by linarith)) (by norm_num)
    rw [e1]
    constructor <;> linarith

/-- `ShapeCells.convexity.kernel.same.tails` and `LocationCells.kernel.common.same.tails`. -/
theorem same_tails : (∫ y in (Icc (0:ℝ) 8)ᶜ, Cloud.shell y ∂noise) ∈ Ioo (0:ℝ) 0.001 := by
    simp only [Cloud.shell, Cloud.upperW]
    refine shell_tails (by norm_num) (by norm_num) (by norm_num) (by norm_num) (exp_pos _) ?_
    have h1 : exp (-5.125*1.57+0.362^2/2) ≤ 3.43e-4 := by exp_bound
    have h2 : exp (-8) ≤ 3.36e-4 := by exp_bound
    norm_num at h1 h2 ⊢
    linarith

/-- `LocationCells.kernel.wide.tails`. -/
theorem outer_tails : (∫ y in (Icc (0:ℝ) 8)ᶜ, Cloud.Outer.shell y ∂noise) ∈ Ioo (0:ℝ) 0.001 := by
    simp only [Cloud.Outer.shell, Cloud.Outer.upperW]
    refine shell_tails (by norm_num) (by norm_num) (by norm_num) (by norm_num) (exp_pos _) ?_
    have h1 : exp (-7*1.98+0.412^2/2) ≤ 1.1e-6 := by exp_bound
    have h2 : exp (-8) ≤ 3.36e-4 := by exp_bound
    norm_num at h1 h2 ⊢
    linarith

end Witsenhausen.Anchor.Discharge
