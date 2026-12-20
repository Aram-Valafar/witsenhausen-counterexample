import Discharge.ShapeCert.Trials.BandBox

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Height

open Shape Cal Set

noncomputable section

/-! Taylor expansion in probability with the expansion point moving from
the tabulated reference to the actual quantile. All derivatives except
the last cancel. This avoids differentiating the inverse CDF. -/

def second (x : ℝ) := -1 / sourcePDF x
def third (x : ℝ) := -x / (25 * sourcePDF x ^ 2)
def fourth (x : ℝ) := -(25 + 2 * x ^ 2) / (625 * sourcePDF x ^ 3)
def fifth (x : ℝ) := -(175 * x + 6 * x ^ 3) / (15625 * sourcePDF x ^ 4)
def remainder (z f : ℝ) := (4375 + 1150 * z ^ 2 + 24 * z ^ 4) / (390625 * f ^ 5)

private theorem d2 (x : ℝ) : HasDerivAt second (third x * sourcePDF x) x := by
    have h := (sourcePDF_pos x).ne'
    apply ((hasDerivAt_const x (-1 : ℝ)).div (sourcePDF_deriv x) h).congr_deriv
    unfold third
    field_simp
    ring

private theorem d3 (x : ℝ) : HasDerivAt third (fourth x * sourcePDF x) x := by
    have h := sourcePDF_pos x
    apply ((hasDerivAt_id' x).neg.div (((sourcePDF_deriv x).pow 2).const_mul 25)
        (by simp only [Pi.pow_apply]; positivity)).congr_deriv
    unfold fourth
    dsimp only [Pi.pow_apply, Pi.neg_apply]
    field_simp
    ring

private theorem d4 (x : ℝ) : HasDerivAt fourth (fifth x * sourcePDF x) x := by
    have h := sourcePDF_pos x
    apply (((((hasDerivAt_id' x).pow 2).const_mul 2).const_add 25).neg.div
        (((sourcePDF_deriv x).pow 3).const_mul 625)
        (by simp only [Pi.pow_apply]; positivity)).congr_deriv
    unfold fifth
    dsimp only [Pi.pow_apply, Pi.neg_apply]
    field_simp
    ring

private theorem d5 (x : ℝ) :
        HasDerivAt fifth (-remainder x (sourcePDF x) * sourcePDF x) x := by
    have h := sourcePDF_pos x
    have i := hasDerivAt_id' x
    apply (((i.const_mul 175).add ((i.pow 3).const_mul 6)).neg.div
        (((sourcePDF_deriv x).pow 4).const_mul 15625)
        (by simp only [Pi.pow_apply]; positivity)).congr_deriv
    unfold remainder
    dsimp only [Pi.pow_apply, Pi.neg_apply, Pi.add_apply]
    field_simp
    ring

def approx (x q k : ℝ) :=
    let u := q - F x
    (-L x) - x * u + second x * u ^ 2 / 2 + third x * u ^ 3 / 6 +
        fourth x * u ^ 4 / 24 + fifth x * u ^ 5 / 120 - k * u ^ 6 / 720

private theorem derivative (x q k : ℝ) :
        HasDerivAt (fun z => approx z q k)
            ((k - remainder x (sourcePDF x)) * sourcePDF x * (q - F x) ^ 5 / 120) x := by
    have u := (F_deriv x).const_sub q
    have g := (L_deriv x).neg.sub ((hasDerivAt_id' x).mul u)
    have s := g.add (((d2 x).mul (u.pow 2)).div_const 2)
    have t := s.add (((d3 x).mul (u.pow 3)).div_const 6)
    have v := t.add (((d4 x).mul (u.pow 4)).div_const 24)
    have w := v.add (((d5 x).mul (u.pow 5)).div_const 120)
    apply (w.sub (((u.pow 6).const_mul k).div_const 720)).congr_deriv
    have e : second x * sourcePDF x = -1 := div_mul_cancel₀ _ (sourcePDF_pos _).ne'
    dsimp only [Pi.neg_apply, Pi.pow_apply]
    linear_combination -(q - F x) * e

private theorem rem_le {x z r : ℝ} (hx : |x| ≤ z) (hr : 0 < r) (hf : r ≤ sourcePDF x) :
        remainder x (sourcePDF x) ≤ remainder z r := by
    have h : x ^ 2 ≤ z ^ 2 := sq_le_sq.mpr (hx.trans (le_abs_self _))
    have h4 : x ^ 4 ≤ z ^ 4 := by
        simpa only [← pow_mul] using pow_le_pow_left₀ (sq_nonneg _) h 2
    apply div_le_div₀ (by positivity) _ (by positivity) _
    · linarith only [h, h4]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hr.le hf 5) (by norm_num)

theorem lower {z y r β : ℝ} (hz : |z| ≤ r) (hy : |y| ≤ r) (hb : 0 < β)
        (hf : ∀ x ∈ uIcc y z, β ≤ sourcePDF x) :
        approx z (F y) (remainder r β) ≤ -L y := by
    let k := remainder r β
    have h : approx z (F y) k ≤ approx y (F y) k := by
        apply compare_both fun x => derivative x (F y) k
        intro x hx
        have hu : |x| ≤ r := abs_le.mpr
            ⟨le_trans (le_min (abs_le.mp hz).1 (abs_le.mp hy).1) hx.1,
                le_trans hx.2 (max_le (abs_le.mp hz).2 (abs_le.mp hy).2)⟩
        have b := rem_le hu hb (hf x (by rw [uIcc_comm]; exact hx))
        have s : 0 ≤ (F y - F x) * (y - z) := by
            rcases le_total z y with e | e
            · rw [uIcc_of_le e] at hx
              exact mul_nonneg (sub_nonneg.mpr (F_strict.monotone hx.2)) (sub_nonneg.mpr e)
            rw [uIcc_of_ge e] at hx
            exact mul_nonneg_of_nonpos_of_nonpos (sub_nonpos.mpr (F_strict.monotone hx.1))
                (sub_nonpos.mpr e)
        have a : 0 ≤ (k - remainder x (sourcePDF x)) * sourcePDF x * (F y - F x) ^ 4 :=
            mul_nonneg (mul_nonneg (sub_nonneg.mpr b) (sourcePDF_pos _).le)
                (by positivity)
        linarith only [mul_nonneg a s]
    simpa [approx, k] using h

end
end Witsenhausen.Anchor.Discharge.ShapeCert.Height
