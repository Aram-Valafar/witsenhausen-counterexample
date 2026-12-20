import Discharge.ShapeCert.Moments

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Gauss

open Shape Cal Set

noncomputable section

/-- Relative enclosures for moving a Gaussian density by one short step.
The derivative of the relative error has an exact sixth-order zero. -/
def poly (x : ℝ) := 120 + 60 * x + 12 * x ^ 2 + x ^ 3

private theorem poly_deriv (x : ℝ) :
        HasDerivAt poly (60 + 24 * x + 3 * x ^ 2) x := by
    have t := hasDerivAt_id' x
    apply ((((t.const_mul 60).const_add 120).add ((t.pow 2).const_mul 12)).add
        (t.pow 3)).congr_deriv
    norm_num
    ring

theorem denominator {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) : 1 ≤ poly (-x) := by
    unfold poly
    have h : x ^ 3 ≤ 1 ^ 3 := pow_le_pow_left₀ hx.1 hx.2 _
    linarith only [h, hx.2, sq_nonneg x]

def relative (x : ℝ) := Real.exp (-x) * poly x / poly (-x)

private theorem relative_deriv {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) :
        HasDerivAt relative (Real.exp (-x) * x ^ 6 / poly (-x) ^ 2) x := by
    have den : 0 < poly (-x) := zero_lt_one.trans_le (denominator hx)
    have u := (hasDerivAt_id' x).neg
    apply ((u.exp.mul (poly_deriv x)).div ((poly_deriv (-x)).comp x u) den.ne').congr_deriv
    dsimp only [Pi.neg_apply, Function.comp_apply, Pi.mul_apply]
    unfold poly
    ring

theorem relative_mem {q : ℝ} (hq : q ∈ Icc (0 : ℝ) 1) :
        relative q ∈ Icc (1 : ℝ) (1 + q ^ 7) := by
    rcases hq.1.eq_or_lt with e | hp
    · subst q
      norm_num [relative, poly]
    have sub : Icc 0 q ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc_right hq.2
    obtain ⟨x, hx, v⟩ := exists_hasDerivAt_eq_slope relative
        (fun x => Real.exp (-x) * x ^ 6 / poly (-x) ^ 2) hp
        (fun x h => (relative_deriv (sub h)).continuousAt.continuousWithinAt)
        (fun x h => relative_deriv (sub (Ioo_subset_Icc_self h)))
    have d := denominator (sub (Ioo_subset_Icc_self hx))
    have u : 0 ≤ Real.exp (-x) * x ^ 6 / poly (-x) ^ 2 := by positivity
    have w : Real.exp (-x) * x ^ 6 / poly (-x) ^ 2 ≤ q ^ 6 := by
        apply div_le_of_le_mul₀ (sq_nonneg (poly (-x))) (by positivity)
        calc
            _ ≤ 1 * q ^ 6 := mul_le_mul (Real.exp_le_one_iff.mpr (neg_nonpos.mpr hx.1.le))
                (pow_le_pow_left₀ hx.1.le hx.2.le _) (by positivity) zero_le_one
            _ ≤ q ^ 6 * poly (-x) ^ 2 := by
                rw [one_mul]
                exact le_mul_of_one_le_right (by positivity) (one_le_pow₀ d)
    have base : relative 0 = 1 := by norm_num [relative, poly]
    rw [sub_zero, base, eq_div_iff hp.ne'] at v
    constructor <;> linarith only [v, mul_nonneg u hp.le, mul_le_mul_of_nonneg_right w hp.le]

theorem density_step {x h : ℝ} (hx : 0 ≤ x) (hh : 0 ≤ h) (hy : x + h ≤ 36)
        (hs : h ≤ 0.5) :
        let q := h * (2 * x + h) / 50
        sourcePDF (x + h) * poly q ∈ Icc (sourcePDF x * poly (-q))
            (sourcePDF x * poly (-q) * (1 + q ^ 7)) := by
    intro q
    have hq : q ∈ Icc (0 : ℝ) 1 := by
        unfold q
        refine ⟨by positivity, ?_⟩
        have t : 2 * x + h ≤ 72 := by linarith
        linarith only [mul_le_mul hs t (by positivity) (by norm_num)]
    have eq : sourcePDF (x + h) = sourcePDF x * Real.exp (-q) := by
        rw [sourcePDF_exp (x + h), sourcePDF_exp x, mul_assoc, ← Real.exp_add]
        unfold q
        ring_nf
    have e : sourcePDF (x + h) * poly q = sourcePDF x * poly (-q) * relative q := by
        rw [eq, relative]
        have p := zero_lt_one.trans_le (denominator hq)
        field_simp
    rw [e]
    have u := mul_nonneg (sourcePDF_pos x).le (zero_le_one.trans (denominator hq))
    exact ⟨le_mul_of_one_le_right u (relative_mem hq).1,
        mul_le_mul_of_nonneg_left (relative_mem hq).2 u⟩

def c2 (x : ℝ) := x / 50
def c3 (x : ℝ) := (x * c2 x + 1) / 75
def c4 (x : ℝ) := (x * c3 x + c2 x) / 100
def c5 (x : ℝ) := (x * c4 x + c3 x) / 125
def c6 (x : ℝ) := (x * c5 x + c4 x) / 150

def integralPoly (x h : ℝ) := h + c2 x * h ^ 2 + c3 x * h ^ 3 + c4 x * h ^ 4 +
    c5 x * h ^ 5 + c6 x * h ^ 6

theorem integral_bound {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 36) :
        c5 x ∈ Icc (0 : ℝ) 1 ∧ c6 x ∈ Icc (0 : ℝ) 1 := by
    have t {u v w : ℝ} (l : u ∈ Icc (0 : ℝ) 1) (r : v ∈ Icc (0 : ℝ) 1) (hw : 50 ≤ w) :
            (x * u + v) / w ∈ Icc (0 : ℝ) 1 := by
        have p : 0 < w := by linarith
        refine ⟨div_nonneg (add_nonneg (mul_nonneg hx.1 l.1) r.1) p.le,
            (div_le_iff₀ p).mpr ?_⟩
        linarith only [mul_le_mul hx.2 l.2 l.1 (by norm_num), r.2, hw]
    have b : c2 x ∈ Icc (0 : ℝ) 1 := by
        unfold c2
        constructor <;> linarith only [hx.1, hx.2]
    have c : c3 x ∈ Icc (0 : ℝ) 1 := t b ⟨zero_le_one, le_rfl⟩ (by norm_num)
    have d : c4 x ∈ Icc (0 : ℝ) 1 := t c b (by norm_num)
    have e : c5 x ∈ Icc (0 : ℝ) 1 := t d c (by norm_num)
    exact ⟨e, t e d (by norm_num)⟩

def integralError (x h : ℝ) :=
    F (x + h) - F x - sourcePDF (x + h) * integralPoly x h

private theorem error_deriv (x h : ℝ) :
        HasDerivAt (integralError x)
            (sourcePDF (x + h) * (((x + h) * c6 x + c5 x) / 25) * h ^ 6) h := by
    have u := hasDerivAt_id' h
    have z := u.const_add x
    have y := ((F_deriv (x + h)).comp h z).sub_const (F x)
    have f := (sourcePDF_deriv (x + h)).comp h z
    have l := (u.add ((u.pow 2).const_mul (c2 x))).add ((u.pow 3).const_mul (c3 x))
    have m := l.add ((u.pow 4).const_mul (c4 x))
    have n := (m.add ((u.pow 5).const_mul (c5 x))).add ((u.pow 6).const_mul (c6 x))
    apply (y.sub (f.mul n)).congr_deriv
    dsimp only [Pi.add_apply, Pi.pow_apply, Function.comp_apply]
    unfold c6 c5 c4 c3 c2
    ring

theorem probability_step {x h : ℝ} (hx : 0 ≤ x) (hh : 0 ≤ h) (hy : x + h ≤ 36) :
        F (x + h) - F x ∈ Icc (sourcePDF (x + h) * integralPoly x h)
            (sourcePDF (x + h) * integralPoly x h + 2 * sourcePDF x * h ^ 7) := by
    rcases hh.eq_or_lt with e | hp
    · subst h
      norm_num [integralPoly]
    obtain ⟨u, hu, s⟩ := between (error_deriv x) hp.ne'
    rw [uIcc_of_le hh] at hu
    have z : integralError x 0 = 0 := by norm_num [integralError, integralPoly]
    rw [slope_def_field, z, sub_zero, sub_zero, eq_div_iff hp.ne'] at s
    obtain ⟨l, r⟩ := integral_bound (x := x) ⟨hx, by linarith⟩
    have dens : sourcePDF (x + u) ≤ sourcePDF x := by
        rw [sourcePDF_exp (x + u), sourcePDF_exp x]
        apply mul_le_mul_of_nonneg_left _ (sourcePDF_pos _).le
        apply Real.exp_le_exp.mpr
        linarith only [pow_le_pow_left₀ hx (le_add_of_nonneg_right hu.1) 2]
    have xu := add_nonneg hx hu.1
    have nn := div_nonneg (add_nonneg (mul_nonneg xu r.1) l.1) (by norm_num : (0 : ℝ) ≤ 25)
    have cap : ((x + u) * c6 x + c5 x) / 25 ≤ 2 := by
        linarith only [l.2, mul_le_mul_of_nonneg_left r.2 xu, hy, hu.2]
    have lower := mul_nonneg
        (mul_nonneg (mul_nonneg (sourcePDF_pos (x + u)).le nn) (pow_nonneg hu.1 6)) hh
    have upper := mul_le_mul_of_nonneg_right
        (mul_le_mul (mul_le_mul dens cap nn (sourcePDF_pos _).le)
            (pow_le_pow_left₀ hu.1 hu.2 6) (pow_nonneg hu.1 6)
            (mul_nonneg (sourcePDF_pos _).le (by norm_num))) hh
    unfold integralError at s
    constructor <;> linarith only [s, lower, upper]

end
end Witsenhausen.Anchor.Discharge.ShapeCert.Gauss