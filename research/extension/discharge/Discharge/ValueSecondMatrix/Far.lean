import Discharge.ValueSecondMatrix.Bracket
import Discharge.ValueSecondMatrix.Intervals
import Discharge.ValueSecondMatrix.Safety
import Discharge.ValueSecondMatrix.Decay
import Discharge.ValueSecondMatrix.Columns

/-! Away from a profile the mean value theorem bounds the normalized change
by a single Gaussian envelope. This estimate also handles the two tails. -/

open Set MeasureTheory
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Far

open Frozen ValueSecondWitness ValueSecondSheetR ValueSecondPrice
open ValueFirstMatrix.NatKernel ValueFirstMatrix.Analytic
open ValueFirstMatrix.SiteEval (P050_UP decayHalfShiftUp)
open Bracket Data Geometry Intervals Columns SiteEval

private theorem phi_at_distance {d z : ℝ} (hd : 0 ≤ d) (h : d ≤ |z|) :
    phi z ≤ phi d := by
  rw [phi_exp z, phi_exp d]
  have hs := pow_le_pow_left₀ hd h 2
  rw [sq_abs] at hs
  exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith)) (phi_pos 0).le

private theorem derivative_bound {y g w d : ℝ} (hy : |y| ≤ 72) (hg : |g| ≤ 60)
    (hw : |w| ≤ 55) (hd : 0 ≤ d) (h1 : d ≤ |y - w|) (h2 : d ≤ |y + w|) :
    |(1 + (w - g) * (y - w)) * phi (y - w) +
      ((w + g) * (y + w) - 1) * phi (y + w)| ≤ 30000 * phi d := by
  have hp : |(w - g) * (y - w)| ≤ 115 * 127 := by
    rw [abs_mul]
    exact mul_le_mul ((abs_sub _ _).trans (by linarith))
      ((abs_sub _ _).trans (by linarith)) (abs_nonneg _) (by norm_num)
  have hn : |(w + g) * (y + w)| ≤ 115 * 127 := by
    rw [abs_mul]
    exact mul_le_mul ((abs_add_le _ _).trans (by linarith))
      ((abs_add_le _ _).trans (by linarith)) (abs_nonneg _) (by norm_num)
  have hp' : |1 + (w - g) * (y - w)| ≤ 15000 := by
    refine (abs_add_le _ _).trans ?_
    rw [abs_one]
    linarith
  have hn' : |(w + g) * (y + w) - 1| ≤ 15000 := by
    refine (abs_sub _ _).trans ?_
    rw [abs_one]
    linarith
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul, abs_of_pos (phi_pos _), abs_of_pos (phi_pos _)]
  have hw1 := mul_le_mul hp' (phi_at_distance hd h1) (phi_pos _).le (by norm_num)
  have hw2 := mul_le_mul hn' (phi_at_distance hd h2) (phi_pos _).le (by norm_num)
  linarith

theorem envelope (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (hv : valid X.cuts large.R)
    (i : Fin 8) (j : Fin (72 * 608)) {d : ℝ} (hd : 0 ≤ d)
    (hall : ∀ x ∈ part X.cuts large.R i, ∀ u, X.box large.R i x u →
      ∀ w ∈ [[u, large.curve i x]], |w| ≤ 55 ∧ d ≤ |large.siteAt j - w| ∧ d ≤ |large.siteAt j + w|) :
    coefficient (part X.cuts large.R i) (X.box large.R i) (large.score t i) (large.change j i) ≤
      ENNReal.ofReal ((30000 * phi d) ^ 2) * source (part X.cuts large.R i) := by
  have hg : |large.g j| ≤ 60 := by
    obtain ⟨h1, h2⟩ := large_g_bounds ok.grid j
    rwa [abs_of_nonneg h1]
  have hy : |large.siteAt j| ≤ 72 := by
    unfold Model.siteAt site large
    push_cast
    rw [abs_of_nonneg (by positivity)]
    have hk : (j.val : ℝ) + 1 ≤ 43776 := by exact_mod_cast j.isLt
    linarith
  unfold Frozen.coefficient
  rw [← setLIntegral_const]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
  refine iSup_le fun ⟨u, hu⟩ => ENNReal.ofReal_le_ofReal ?_
  let v := large.curve i x
  have hch : |large.change j i x u| ≤ 30000 * phi d * |u - v| := by
    refine mvt_abs_sub_le (hasDerivAt_residual (large.siteAt j) (large.g j)) ?_
    intro w hw
    obtain ⟨hw1, hw2, hw3⟩ := hall x hx u hu w hw
    exact derivative_bound hy hg hw1 hd hw2 hw3
  have hq := quadratic ok stat hX hv i x hx u hu
  by_cases hu' : u = v
  · have he : large.change j i x u = 0 := by
      rw [hu']
      exact sub_self _
    rw [he, zero_pow (by decide : 2 ≠ 0), zero_div]
    exact sq_nonneg _
  · have hE : 0 < large.score t i x u := (sq_pos_of_ne_zero (sub_ne_zero.mpr hu')).trans_le hq
    rw [div_le_iff₀ hE]
    have hsq := pow_le_pow_left₀ (abs_nonneg _) hch 2
    rw [sq_abs, mul_pow, sq_abs] at hsq
    exact hsq.trans (mul_le_mul_of_nonneg_left hq (sq_nonneg _))

theorem shifted {z shift bk : ℕ} (h : safeExp bk shift z = true) :
    30000 * phi (val64 z) ≤ Real.exp (-((bk : ℝ) / 2000) + (shift : ℝ) / 2000) *
      val64 (30000 * mul64Up PHI0_UP (decayHalfShiftUp z shift bk)) := by
  have hdec := Decay.half_up (zDn := z) (shift := shift) (bk := bk) le_rfl
    (Safety.exp_bound h le_rfl)
  have hh := (mul_le_mul PHI0_UP_ge hdec (Real.exp_pos _).le (val64_nonneg _)).trans
    (mul64Up_ge _ _)
  rw [show ∀ m, val64 (30000 * m) = 30000 * val64 m by
    intro m; unfold val64; push_cast; ring]
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left hh (by norm_num : (0 : ℝ) ≤ 30000)) (Real.exp_pos _).le)
  rw [phi_exp (val64 z)]
  have he : Real.exp (-((bk : ℝ) / 2000) + (shift : ℝ) / 2000) *
      Real.exp ((bk : ℝ) / 2000 - (shift : ℝ) / 2000 - val64 z ^ 2 / 2) =
      Real.exp (-(val64 z ^ 2 / 2)) := by rw [← Real.exp_add]; congr 1; ring
  rw [← he]
  ring


private theorem truncated {a b r : ℕ} {d : ℝ} (hd : 0 ≤ d)
    (h : val64 a - val64 b - val64 r ≤ d) : val64 (a - b - r) ≤ d := by
  rw [Nat.sub_sub]
  by_cases hle : b + r ≤ a
  · unfold val64 at *
    rw [Nat.cast_sub hle, Nat.cast_add, sub_div, add_div]
    linarith
  · rw [Nat.sub_eq_zero_of_le (not_le.mp hle).le, val64_zero]
    exact hd

theorem inner (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (hv : valid X.cuts large.R)
    (bi : Fin 6) (j : Fin (72 * 608)) (hsafe : safeSite (j.val+1) = true) :
    let yd := ((j.val + 1) * SC64) / 608
    let yu := ((j.val + 1) * SC64 + 607) / 608
    let bk := computeBk yd yu
    let d := max (yd - c0Up bi.val) (c0Dn bi.val - yu) - P050_UP
    coefficient (part X.cuts large.R bi.castSucc.castSucc) (X.box large.R bi.castSucc.castSucc)
        (large.score t bi.castSucc.castSucc) (large.change j bi.castSucc.castSucc) ≤
      ENNReal.ofReal ((Real.exp (-((bk : ℝ) / 2000)) *
        val64 (30000 * mul64Up PHI0_UP (decayHalfShiftUp d 0 bk))) ^ 2) := by
  intro yd yu bk d
  obtain ⟨_, hy1, hy2, _⟩ := site_y_g_bracket ok.grid j
  have hy0 := (val64_nonneg _).trans hy1
  have hband := (Safety.site hsafe).2.1 bi
  have hsafe' : safeExp bk 0 d = true := decide_eq_true (Safety.band hband).1
  have hB := shifted hsafe'
  rw [Nat.cast_zero, zero_div, add_zero] at hB
  refine (envelope ok stat hX hv _ j (val64_nonneg d) ?_).trans ?_
  · intro x hx u hu w hw
    let v := large.curve bi.castSucc.castSucc x
    let c := large.coeff bi.castSucc.castSucc (0 : Fin 26)
    have hc := c0_bounds bi.castSucc.castSucc
    have hc0 : 0 ≤ c := (val64_nonneg _).trans hc.1
    have hc37 : c ≤ 37 := hc.2.trans (by
      fin_cases bi <;> norm_num [val64, c0Up, SC64])
    have hv14 : |v - c| ≤ 14 / 100 :=
      out_curve_diff_le_014 bi (Ioo_subset_Icc_self (part_subset_out hX bi hx))
    have hrad : val64 (radUp bi.val) ≤ 1 / 100 := by
      fin_cases bi <;> norm_num [val64, radUp, SC64]
    have hu1 : |u - v| ≤ 1 / 100 := (box_curve_diff_le hX bi hx hu).trans hrad
    have hwv : w ∈ Icc (v - 1 / 100) (v + 1 / 100) :=
      uIcc_subset_Icc (by constructor <;> linarith [(abs_le.mp hu1).1, (abs_le.mp hu1).2])
        (by constructor <;> linarith) hw
    have hwc : |w - c| ≤ 15 / 100 := by
      rw [abs_le]
      constructor <;> linarith [hwv.1, hwv.2, (abs_le.mp hv14).1, (abs_le.mp hv14).2]
    have hr : (1 / 2 : ℝ) ≤ val64 P050_UP := by norm_num [val64, P050_UP, SC64]
    have hl : val64 (c0Dn bi.val) ≤ c := hc.1
    have hh : c ≤ val64 (c0Up bi.val) := hc.2
    have hdy : val64 yd ≤ large.siteAt j := hy1
    have huy : large.siteAt j ≤ val64 yu := hy2
    obtain ⟨hw1, hw2⟩ := abs_le.mp hwc
    refine ⟨by rw [abs_le]; constructor <;> linarith, ?_, ?_⟩
    · unfold d
      rcases max_choice (yd - c0Up bi.val) (c0Dn bi.val - yu) with he | he <;>
        rw [he] <;> apply truncated (abs_nonneg _) <;>
        linarith [le_abs_self (large.siteAt j - w), neg_le_abs (large.siteAt j - w)]
    · unfold d
      rcases max_choice (yd - c0Up bi.val) (c0Dn bi.val - yu) with he | he <;>
        rw [he] <;> apply truncated (abs_nonneg _) <;>
        linarith [le_abs_self (large.siteAt j + w)]
  · have hmass : source (part X.cuts large.R bi.castSucc.castSucc) ≤ 1 :=
      (measure_mono (subset_univ _)).trans_eq measure_univ
    refine (mul_le_mul_of_nonneg_left hmass (zero_le _)).trans ?_
    rw [mul_one]
    exact ENNReal.ofReal_le_ofReal (pow_le_pow_left₀
      (mul_nonneg (by norm_num) (phi_pos _).le) hB 2)


open ValueFirstMatrix.SiteEval (NINE64)

def TailWindow (i : Fin 8) (lo hi : ℕ) : Prop :=
  val64 lo ≤ val64 (c0Dn i.val) - (radNum i : ℝ) / 100 ∧
  val64 (c0Up i.val) + (radNum i : ℝ) / 100 ≤ val64 hi ∧
  val64 hi ≤ 55 ∧ lo ≤ hi

theorem window6 : TailWindow 6 (44 * SC64) (46 * SC64) := by
  norm_num [TailWindow, val64, c0Dn, c0Up, radNum, SC64]

theorem window7 : TailWindow 7 (53 * SC64) (55 * SC64) := by
  norm_num [TailWindow, val64, c0Dn, c0Up, radNum, SC64]

theorem outer (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (hv : valid X.cuts large.R)
    {i : Fin 8} {lo hi yd yu bk shift : ℕ} {j : Fin (72 * 608)}
    (hwin : TailWindow i lo hi)
    (hy1 : val64 yd ≤ large.siteAt j) (hy2 : large.siteAt j ≤ val64 yu)
    (h : safeExp bk shift (max (yd - hi) (lo - yu)) = true)
    (hfar : yu ≤ lo - NINE64 ∨ hi + NINE64 ≤ yd) :
    let num := if yu ≤ lo - NINE64 then
        30000 * mul64Up PHI0_UP (decayHalfShiftUp (lo - yu) shift bk)
      else if hi + NINE64 ≤ yd then
        30000 * mul64Up PHI0_UP (decayHalfShiftUp (yd - hi) shift bk)
      else 0
    let mass := source.real (Ioi (start X.cuts i)) * Real.exp ((shift : ℝ) / 1000)
    coefficient (part X.cuts large.R i) (X.box large.R i) (large.score t i)
        (large.change j i) ≤ ENNReal.ofReal (unscale bk * (mass * val64 num ^ 2)) := by
  intro num mass
  let d := max (yd - hi) (lo - yu)
  obtain ⟨hl, hh, h55, hle⟩ := hwin
  have hyy : yd ≤ yu := by
    have hyy := hy1.trans hy2
    unfold val64 at hyy
    exact_mod_cast (div_le_div_iff_of_pos_right (by norm_num [SC64] : (0 : ℝ) < SC64)).mp hyy
  have hnum : num = 30000 * mul64Up PHI0_UP (decayHalfShiftUp d shift bk) := by
    unfold num
    split_ifs with hf hf'
    · rw [show d = lo - yu by unfold d; omega]
    · rw [show d = yd - hi by unfold d; omega]
    · exact (hfar.elim hf hf').elim
  have hb := shifted h
  rw [← hnum] at hb
  refine (envelope ok stat hX hv i j (val64_nonneg d) ?_).trans ?_
  · intro x hx u hu w hw
    have hrad := (stationarity_band ok stat i (wider_part_subset hX i hx)).1
    have bounds {r : ℝ} (hr : |r - large.coeff i (0 : Fin 26)| ≤ (radNum i : ℝ) / 100) :
        r ∈ Icc (val64 lo) (val64 hi) := by
      obtain ⟨hc, hc'⟩ := c0_bounds i
      constructor <;> linarith [(abs_le.mp hr).1, (abs_le.mp hr).2]
    have hw' := uIcc_subset_Icc (bounds (wider_box_rad hX i hx hu)) (bounds hrad) hw
    have hw0 := (val64_nonneg _).trans hw'.1
    have hy0 := (val64_nonneg _).trans hy1
    refine ⟨by rw [abs_of_nonneg hw0]; exact hw'.2.trans h55, ?_, ?_⟩
    · rcases max_choice (yd - hi) (lo - yu) with he | he <;>
        unfold d <;> rw [he, ← Nat.sub_zero (_ - _)] <;> apply truncated (abs_nonneg _) <;>
        rw [val64_zero] <;> linarith [hw'.1, hw'.2, le_abs_self (large.siteAt j - w),
          neg_le_abs (large.siteAt j - w)]
    · rcases max_choice (yd - hi) (lo - yu) with he | he <;>
        unfold d <;> rw [he, ← Nat.sub_zero (_ - _)] <;> apply truncated (abs_nonneg _) <;>
        rw [val64_zero] <;> linarith [hw'.1, hw'.2, le_abs_self (large.siteAt j + w),
          val64_nonneg hi, val64_nonneg yu]
  · have hmass : source (part X.cuts large.R i) ≤ source (Ioi (start X.cuts i)) :=
      measure_mono Ioo_subset_Ioi_self
    refine (mul_le_mul_of_nonneg_left hmass (zero_le _)).trans ?_
    rw [← ofReal_measureReal (μ := source) (s := Ioi (start X.cuts i)),
      ← ENNReal.ofReal_mul (sq_nonneg _)]
    apply ENNReal.ofReal_le_ofReal
    refine (mul_le_mul_of_nonneg_right (pow_le_pow_left₀
      (mul_nonneg (by norm_num) (phi_pos _).le) hb 2) measureReal_nonneg).trans_eq ?_
    rw [mul_pow, ← Real.exp_nat_mul]
    unfold mass unscale
    rw [show ((2 : ℕ) : ℝ) * (-((bk : ℝ) / 2000) + (shift : ℝ) / 2000) =
        -((bk : ℝ) / 1000) + (shift : ℝ) / 1000 by push_cast; ring, Real.exp_add]
    ring

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Far
