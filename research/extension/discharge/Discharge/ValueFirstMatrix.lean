import Discharge.ValueFirstMatrix.Soundness
import Discharge.ValueFirstMatrix.M0
import Discharge.ValueFirstMatrix.M1
import Discharge.ValueFirstMatrix.M2
import Discharge.ValueFirstMatrix.M3
import Discharge.ValueFirstMatrix.M4
import Discharge.ValueFirstMatrix.M5
import Discharge.ValueFirstMatrix.Band6Cert
import Discharge.ValueSecondMatrix.Exterior
import Discharge.ValueSecondMatrix.CutBounds
import Discharge.ValueSecondMatrix.Assemble
import Discharge.ValueFirstMatrix.S0
import Discharge.ValueFirstMatrix.S1
import Discharge.ValueFirstMatrix.S2
import Discharge.ValueFirstMatrix.S3
import Discharge.ValueFirstMatrix.S4
import Discharge.ValueFirstMatrix.S5
import Discharge.ValueFirstMatrix.S6
import Discharge.ValueFirstMatrix.S7
import Discharge.ValueFirstMatrix.S8
import Discharge.ValueFirstMatrix.S9
import Discharge.ValueFirstMatrix.S10
import Discharge.ValueFirstMatrix.S11
import Discharge.ValueFirstMatrix.S12
import Discharge.ValueFirstMatrix.S13
import Discharge.ValueFirstMatrix.S14
import Discharge.ValueFirstMatrix.S15
import Discharge.ValueFirstMatrix.S16
import Discharge.ValueFirstMatrix.S17
import Discharge.ValueFirstMatrix.S18
import Discharge.ValueFirstMatrix.S19
import Discharge.ValueFirstMatrix.S20
import Discharge.ValueFirstMatrix.S21
import Discharge.ValueFirstMatrix.S22
import Discharge.ValueFirstMatrix.S23
import Discharge.ValueFirstMatrix.S24
import Discharge.ValueFirstMatrix.S25
import Discharge.ValueFirstMatrix.S26
import Discharge.ValueFirstMatrix.S27
import Discharge.ValueFirstMatrix.S28
import Discharge.ValueFirstMatrix.S29
import Discharge.ValueFirstMatrix.S30
import Discharge.ValueFirstMatrix.S31
import Discharge.ValueFirstMatrix.S32
import Discharge.ValueFirstMatrix.S33
import Discharge.ValueFirstMatrix.S34
import Discharge.ValueFirstMatrix.S35
import Discharge.ValueFirstMatrix.S36
import Discharge.ValueFirstMatrix.S37
import Discharge.ValueFirstMatrix.S38
import Discharge.ValueFirstMatrix.S39
import Discharge.ValueFirstMatrix.S40
import Discharge.ValueFirstMatrix.S41
import Discharge.ValueFirstMatrix.S42
import Discharge.ValueFirstMatrix.S43
import Discharge.ValueFirstMatrix.S44
import Discharge.ValueFirstMatrix.S45
import Discharge.ValueFirstMatrix.S46
import Discharge.ValueFirstMatrix.S47
import Discharge.ValueFirstMatrix.S48
import Discharge.ValueFirstMatrix.S49
import Discharge.ValueFirstMatrix.S50
import Discharge.ValueFirstMatrix.S51
import Discharge.ValueFirstMatrix.S52
import Discharge.ValueFirstMatrix.S53
import Discharge.ValueFirstMatrix.S54
import Discharge.ValueFirstMatrix.S55
import Discharge.ValueFirstMatrix.S56
import Discharge.ValueFirstMatrix.S57
import Discharge.ValueFirstMatrix.S58
import Discharge.ValueFirstMatrix.S59
import Discharge.ValueFirstMatrix.S60
import Discharge.ValueFirstMatrix.S61
import Discharge.ValueFirstMatrix.S62
import Discharge.ValueFirstMatrix.S63
import Discharge.ValueFirstMatrix.S64
import Discharge.ValueFirstMatrix.S65
import Discharge.ValueFirstMatrix.S66
import Discharge.ValueFirstMatrix.S67
import Discharge.ValueFirstMatrix.S68
import Discharge.ValueFirstMatrix.S69
import Discharge.ValueFirstMatrix.S70
import Discharge.ValueFirstMatrix.S71
import Discharge.ValueFirstMatrix.S72
import Discharge.ValueFirstMatrix.S73
import Discharge.ValueFirstMatrix.S74
import Discharge.ValueFirstMatrix.S75
import Discharge.ValueFirstMatrix.S76
import Discharge.ValueFirstMatrix.S77
import Discharge.ValueFirstMatrix.S78
import Discharge.ValueFirstMatrix.S79
import Discharge.ValueFirstMatrix.S80
import Discharge.ValueFirstMatrix.S81

/-! # First value matrix

The first sheet has six interior panels, one exterior panel and six cut
coordinates. Every column uses the same exterior phase for a given layout.
The integer checks cover all 23,040 observation sites and all 16 phases.

The interior proof below specializes the shared Taylor estimates to the
first-sheet moment tables and receiver brackets. -/

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Interior

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal Interval
open Frozen ValueFirstWitness ValueFirstSheetR
open NatKernel Data SiteEval Soundness EvalHelpers Geometry MomentsCore MomentsSound
open private narrow_v_in vLoE15 vHiE15 from Discharge.ValueFirstMatrix.Geometry

set_option maxHeartbeats 1800000

private theorem right_bounds {X : Layout 6} (hX : narrow.accepts X) (k : Fin 6) :
    stop X.cuts small.R k.castSucc ∈
      Icc ((hiInE15 k : ℝ) / E15N) ((hiOutE15 k : ℝ) / E15N) := by
  have h := narrow_v_in hX k
  rw [show vLoE15 k = hiInE15 k by fin_cases k <;> rfl,
      show vHiE15 k = hiOutE15 k by fin_cases k <;> rfl] at h
  rwa [stop, Fin.snoc_castSucc]

private theorem left_bounds {X : Layout 6} (hX : narrow.accepts X) (k : Fin 6) :
    start X.cuts k.castSucc ∈
      Icc ((loOutE15 k : ℝ) / E15N) ((loInE15 k : ℝ) / E15N) := by
  cases k using Fin.cases with
  | zero => norm_num [start, loOutE15, loInE15]
  | succ j =>
    have h := narrow_v_in hX j.castSucc
    rw [show vLoE15 j.castSucc = loOutE15 j.succ by fin_cases j <;> rfl,
        show vHiE15 j.castSucc = loInE15 j.succ by fin_cases j <;> rfl] at h
    rw [show j.succ.castSucc = j.castSucc.succ by rfl, start, Fin.cons_succ]
    exact h

theorem in_subset_part {X : Layout 6} (hX : narrow.accepts X) (k : Fin 6) :
    Ioo ((loInE15 k : ℝ) / E15N) ((hiInE15 k : ℝ) / E15N) ⊆
      part X.cuts small.R k.castSucc :=
  Ioo_subset_Ioo (left_bounds hX k).2 (right_bounds hX k).1

theorem part_subset_out {X : Layout 6} (hX : narrow.accepts X) (k : Fin 6) :
    part X.cuts small.R k.castSucc ⊆
      Ioo ((loOutE15 k : ℝ) / E15N) ((hiOutE15 k : ℝ) / E15N) :=
  Ioo_subset_Ioo (left_bounds hX k).1 (right_bounds hX k).2

theorem loIn_lt_hiIn (bi : Fin 6) :
    ((loInE15 bi : ℝ) / (E15N : ℝ)) < ((hiInE15 bi : ℝ) / (E15N : ℝ)) := by
  fin_cases bi <;> norm_num [loInE15, hiInE15, E15N]

theorem loOut_lt_hiOut (bi : Fin 6) :
    ((loOutE15 bi : ℝ) / (E15N : ℝ)) < ((hiOutE15 bi : ℝ) / (E15N : ℝ)) := by
  fin_cases bi <;> norm_num [loOutE15, hiOutE15, E15N]

theorem out_curve_diff_le_014 (bi : Fin 6) {x : ℝ}
    (hx : x ∈ Icc ((loOutE15 bi : ℝ) / (E15N : ℝ)) ((hiOutE15 bi : ℝ) / (E15N : ℝ))) :
    |small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)| ≤ 14 / 100 := by
  have harg : small.arg bi.castSucc x ∈ Icc (-(65 / 64 : ℝ)) (65 / 64) := by
    rw [small_arg_eq]
    fin_cases bi <;> (
      unfold loOutE15 hiOutE15 E15N at hx
      unfold ValueFirstPrice.lRefE15 ValueFirstPrice.rRefE15 E15N
      norm_num at hx ⊢; constructor <;> linarith [hx.1, hx.2])
  exact (small_cheb_props bi.castSucc harg).2 bi.isLt |>.2

theorem out_kLo_pos (bi : Fin 6) {x : ℝ}
    (hx : x ∈ Icc ((loOutE15 bi : ℝ) / (E15N : ℝ)) ((hiOutE15 bi : ℝ) / (E15N : ℝ))) :
    0 < evalPolySN (kLoSNData bi)
      (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) :=
  Certificates.kLo_pos bi ((out_curve_diff_le_014 bi hx).trans (by norm_num))

private theorem poly_cont (cs : List (Bool × ℕ)) : Continuous (evalPolySN cs) := by
  induction cs with
  | nil => exact continuous_const
  | cons c cs ih =>
    obtain ⟨s, n⟩ := c
    exact continuous_const.add (continuous_id.mul ih)

noncomputable def piece {X : Layout 6} (hX : narrow.accepts X) (i : Fin 6) : Piece where
  S := part X.cuts small.R i.castSucc
  box := X.box small.R i.castSucc
  score := small.score ValueFirstWitness.r i.castSucc
  v := small.curve i.castSucc
  center := small.coeff i.castSucc (0 : Fin 16)
  kappa x := evalPolySN (kLoSNData i)
    (small.curve i.castSucc x - small.coeff i.castSucc (0 : Fin 16))
  shift := sBand i.val
  rad := radUp i.val
  lo := (loInE15 i : ℝ) / E15N
  hi := (hiInE15 i : ℝ) / E15N
  left := (loOutE15 i : ℝ) / E15N
  right := (hiOutE15 i : ℝ) / E15N
  measurable := measurableSet_Ioo
  inside := in_subset_part hX i
  outside := part_subset_out hX i
  lo_hi := loIn_lt_hiIn i
  left_right := loOut_lt_hiOut i
  regular := small.cont _
  k_cont := (poly_cont _).comp ((small.cont _).sub continuous_const)
  k_pos := fun _ hx => out_kLo_pos i hx
  centered := fun _ hx => out_curve_diff_le_014 i hx
  small_rad := by fin_cases i <;> norm_num [val64, radUp, SC64]
  tube := fun _ hx _ hu => box_curve_diff_le hX i hx hu
  charge := fun _ hx _ hu => Certificates.score_lower_kLo hX i hx hu

theorem checked_moments (i : Fin 6) : checkPieceMoments i = true := by
  fin_cases i
  · exact M0.check
  · exact M1.check
  · exact M2.check
  · exact M3.check
  · exact M4.check
  · exact M5.check

variable {X : Layout 6} (hX : narrow.accepts X)

theorem inner_moment (i : Fin 6) (m : Fin 20) :
    ((mInZ i.val).getD m.val ⟨SNat.zero, SNat.zero⟩).mem
      ((piece hX i).inner.moment m.val / m.val.factorial) := by
  unfold WeightedInterval.moment WeightedInterval.avg
  rw [mul_div_assoc, ← intervalIntegral.integral_div]
  exact mInZ_sound_of_check i (checked_moments i) m

theorem outer_moment (i : Fin 6) (m : Fin 27) :
    ((wOutZ i.val).getD m.val ⟨SNat.zero, SNat.zero⟩).mem
      ((piece hX i).outer.moment m.val) :=
  wOutZ_sound_of_check i (checked_moments i) m

theorem zero_moment (j : Fin 10) :
    val64 (mIn0Even.getD j.val 0) ≤
      (piece hX 0).inner.moment (2 * j.val) / (2 * j.val).factorial := by
  unfold WeightedInterval.moment WeightedInterval.avg
  rw [mul_div_assoc, ← intervalIntegral.integral_div]
  have hscale : (piece hX 0).inner.scale = 1 := by
    change Real.exp (((0 : ℕ) : ℝ) / 1000) = 1
    norm_num
  have hzero : (piece hX 0).inner.a = 0 := by
    change ((0 : ℤ) : ℝ) / E15N = 0
    norm_num
  rw [hscale, one_mul, hzero]
  exact mIn0Even_sound_of_check M0.check j

noncomputable def table (i : Fin 6) : OuterTable (piece hX i).outer where
  moments := wOutZ i.val
  errors := wRem i.val
  root := w0SqrtUp i.val
  length := by fin_cases i <;> rfl
  length_err := by fin_cases i <;> rfl
  enclosed := outer_moment hX i
  sqrt_bound := Certificates.w0SqrtUp_spec i
  error := Certificates.wRem_spec i

noncomputable def central : ValueFirstMatrix.Soundness.Central (piece hX 0) where
  center := by
    apply le_antisymm
    · exact (c0_bounds 0).2.trans_eq val64_zero
    · exact val64_zero.ge.trans (c0_bounds 0).1
  shift := rfl
  inner := mIn0Even
  length := rfl
  enclosed := zero_moment hX
  outer := table hX 0

noncomputable def shifted (i : Fin 6) (hi : 1 ≤ i.val) : Shifted (piece hX i) where
  cd := c0Dn i.val
  cu := c0Up i.val
  lower := (c0_bounds i.castSucc).1
  upper := (c0_bounds i.castSucc).2
  center_min := by
    refine le_trans ?_ (c0_bounds i.castSucc).1
    fin_cases i
    · exact False.elim ((by decide : ¬ 1 ≤ (0 : ℕ)) hi)
    all_goals norm_num [val64, c0Dn, SC64]
  center_max := by
    refine (c0_bounds i.castSucc).2.trans ?_
    fin_cases i <;> norm_num [val64, c0Up, SC64]
  inner := mInZ i.val
  length := by fin_cases i <;> rfl
  enclosed := inner_moment hX i
  outer := table hX i

noncomputable def site (j : Fin (60 * 384)) : Observation :=
  let k := j.val + 1
  let yd := k * SC64 / 384
  let yu := (k * SC64 + 383) / 384
  let g48 := evalG144 k >>> 96
  let gd := (g48 - 1) <<< 16
  let gu := (g48 + 2) <<< 16
  let h := site_y_g_bracket j
  ⟨small.siteAt j, small.g j, yd, yu, gd, gu, computeBk yd yu,
    h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2, by
      have hk : (k : ℝ) ≤ 23040 := by exact_mod_cast j.isLt
      rw [h.1]
      linarith,
    (small_g_bounds j).2.trans (by norm_num)⟩

theorem at_zero (o : Observation)
    (hs : o.bk * SC64 - (1000 * mul64Dn o.yd o.yd + 0 * SC64) ≤ 20 * DEN2000) :
    SoundAt (piece hX 0) o (o.yu ≤ EIGHT64) (evalBand0 o.yd o.yu o.gd o.gu o.bk) := by
  rw [← (central hX).first_eq o rfl rfl rfl rfl rfl]
  exact (central hX).sound o hs

theorem at_positive (o : Observation) (i : Fin 6) (hi : 1 ≤ i.val)
    (hs : Chunks.safeBand o.yd o.yu o.bk i.val = true) :
    SoundAt (piece hX i) o
      (zivAbsUp ((o.yd : ℤ) - (c0Up i.val : ℤ), (o.yu : ℤ) - (c0Dn i.val : ℤ)) ≤
        bandCutLim i.val) (evalBandPos i.val o.yd o.yu o.gd o.gu o.bk) := by
  rw [← (shifted hX i hi).first_eq o i rfl rfl rfl rfl rfl rfl rfl rfl]
  apply (shifted hX i hi).sound o i
  simp only [Chunks.safeBand, Chunks.safeExp, Bool.and_eq_true, decide_eq_true_eq] at hs
  exact ⟨hs.1.2, hs.2⟩

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Interior

/-! Far from a panel, a Gaussian derivative bound controls the coefficient
after the quadratic price cancels the squared displacement. -/

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Far

open Set MeasureTheory
open scoped ENNReal Interval
open Frozen ValueFirstWitness ValueFirstSheetR
open Data Geometry Analytic NatKernel SiteEval EvalHelpers Chunks Interior
open ValueFirstPrice (first_quadratic stationarity_band narrow_part_subset narrow_box_rad radNum)
open ValueSecondMatrix.Columns (unscale)
open private derivative_bound truncated from Discharge.ValueSecondMatrix.Far

set_option maxHeartbeats 1400000

theorem envelope {X : Layout 6} (hX : narrow.accepts X) (hv : valid X.cuts small.R)
    (i : Fin 7) (j : Fin (60 * 384)) {d : ℝ} (hd : 0 ≤ d)
    (hall : ∀ x ∈ part X.cuts small.R i, ∀ u, X.box small.R i x u →
      ∀ w ∈ [[u, small.curve i x]],
        |w| ≤ 55 ∧ d ≤ |small.siteAt j - w| ∧ d ≤ |small.siteAt j + w|) :
    coefficient (part X.cuts small.R i) (X.box small.R i) (small.score r i) (small.change j i) ≤
      ENNReal.ofReal ((30000 * phi d) ^ 2) * source (part X.cuts small.R i) := by
  have hg : |small.g j| ≤ 60 := by
    change |(Interior.site j).g| ≤ 60
    rw [abs_of_nonneg (Interior.site j).g_nn]
    exact (Interior.site j).g_cap
  have hy : |small.siteAt j| ≤ 72 := by
    change |(Interior.site j).y| ≤ 72
    rw [abs_of_nonneg (Interior.site j).y_nn]
    exact (Interior.site j).y_cap
  unfold Frozen.coefficient
  rw [← setLIntegral_const]
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
  refine iSup_le fun ⟨u, hu⟩ => ENNReal.ofReal_le_ofReal ?_
  let v := small.curve i x
  have hch : |small.change j i x u| ≤ 30000 * phi d * |u - v| := by
    refine mvt_abs_sub_le (hasDerivAt_residual (small.siteAt j) (small.g j)) ?_
    intro w hw
    obtain ⟨hw1, hw2, hw3⟩ := hall x hx u hu w hw
    exact derivative_bound hy hg hw1 hd hw2 hw3
  have hq := first_quadratic X hX hv i x hx u hu
  by_cases hu' : u = v
  · have he : small.change j i x u = 0 := by
      rw [hu']
      exact sub_self _
    rw [he, zero_pow (by decide : 2 ≠ 0), zero_div]
    exact sq_nonneg _
  · have hE : 0 < small.score r i x u := (sq_pos_of_ne_zero (sub_ne_zero.mpr hu')).trans_le hq
    rw [div_le_iff₀ hE]
    have hsq := pow_le_pow_left₀ (abs_nonneg _) hch 2
    rw [sq_abs, mul_pow, sq_abs] at hsq
    exact hsq.trans (mul_le_mul_of_nonneg_left hq (sq_nonneg _))

theorem inner {X : Layout 6} (hX : narrow.accepts X) (hv : valid X.cuts small.R)
    (bi : Fin 6) (j : Fin (60 * 384)) :
    let yd := ((j.val + 1) * SC64) / 384
    let yu := ((j.val + 1) * SC64 + 383) / 384
    let bk := computeBk yd yu
    let d := max (yd - c0Up bi.val) (c0Dn bi.val - yu) - P050_UP
    safeBand yd yu bk bi.val = true →
    coefficient (part X.cuts small.R bi.castSucc) (X.box small.R bi.castSucc)
        (small.score r bi.castSucc) (small.change j bi.castSucc) ≤
      ENNReal.ofReal ((Real.exp (-((bk : ℝ) / 2000)) *
        val64 (30000 * mul64Up PHI0_UP (decayHalfShiftUp d 0 bk))) ^ 2) := by
  intro yd yu bk d hsafe
  obtain ⟨_, hy1, hy2, _⟩ := site_y_g_bracket j
  have hy0 := (val64_nonneg _).trans hy1
  have hsafe' : safeExp bk 0 d = true := by
    simp only [safeBand, Bool.and_eq_true] at hsafe
    exact hsafe.1.1
  have hB := ValueSecondMatrix.Far.shifted hsafe'
  rw [Nat.cast_zero, zero_div, add_zero] at hB
  refine (envelope hX hv _ j (val64_nonneg d) ?_).trans ?_
  · intro x hx u hu w hw
    let v := small.curve bi.castSucc x
    let c := small.coeff bi.castSucc (0 : Fin 16)
    have hc := c0_bounds bi.castSucc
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
    have hdy : val64 yd ≤ small.siteAt j := hy1
    have huy : small.siteAt j ≤ val64 yu := hy2
    obtain ⟨hw1, hw2⟩ := abs_le.mp hwc
    refine ⟨by rw [abs_le]; constructor <;> linarith, ?_, ?_⟩
    · unfold d
      rcases max_choice (yd - c0Up bi.val) (c0Dn bi.val - yu) with he | he <;>
        rw [he] <;> apply truncated (abs_nonneg _) <;>
        linarith [le_abs_self (small.siteAt j - w), neg_le_abs (small.siteAt j - w)]
    · unfold d
      rcases max_choice (yd - c0Up bi.val) (c0Dn bi.val - yu) with he | he <;>
        rw [he] <;> apply truncated (abs_nonneg _) <;>
        linarith [le_abs_self (small.siteAt j + w)]
  · have hmass : source (part X.cuts small.R bi.castSucc) ≤ 1 :=
      (measure_mono (subset_univ _)).trans_eq measure_univ
    refine (mul_le_mul_of_nonneg_left hmass (zero_le _)).trans ?_
    rw [mul_one]
    exact ENNReal.ofReal_le_ofReal (pow_le_pow_left₀
      (mul_nonneg (by norm_num) (phi_pos _).le) hB 2)

def TailWindow (i : Fin 7) (lo hi : ℕ) : Prop :=
  val64 lo ≤ val64 (c0Dn i.val) - (radNum i : ℝ) / 100 ∧
  val64 (c0Up i.val) + (radNum i : ℝ) / 100 ≤ val64 hi ∧
  val64 hi ≤ 55 ∧ lo ≤ hi

theorem window6 : TailWindow 6 (44 * SC64) (46 * SC64) := by
  norm_num [TailWindow, val64, c0Dn, c0Up, radNum, SC64]

theorem outer {X : Layout 6} (hX : narrow.accepts X) (hv : valid X.cuts small.R)
    {i : Fin 7} {lo hi yd yu bk shift : ℕ} {j : Fin (60 * 384)}
    (hwin : TailWindow i lo hi)
    (hy1 : val64 yd ≤ small.siteAt j) (hy2 : small.siteAt j ≤ val64 yu)
    (h : safeExp bk shift (max (yd - hi) (lo - yu)) = true)
    (hfar : yu ≤ lo - NINE64 ∨ hi + NINE64 ≤ yd) :
    let num := if yu ≤ lo - NINE64 then
        30000 * mul64Up PHI0_UP (decayHalfShiftUp (lo - yu) shift bk)
      else if hi + NINE64 ≤ yd then
        30000 * mul64Up PHI0_UP (decayHalfShiftUp (yd - hi) shift bk)
      else 0
    let mass := source.real (Ioi (start X.cuts i)) * Real.exp ((shift : ℝ) / 1000)
    coefficient (part X.cuts small.R i) (X.box small.R i) (small.score r i)
        (small.change j i) ≤ ENNReal.ofReal (unscale bk * (mass * val64 num ^ 2)) := by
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
  have hb := ValueSecondMatrix.Far.shifted h
  rw [show ValueSecondMatrix.Data.PHI0_UP = PHI0_UP from rfl, ← hnum] at hb
  refine (envelope hX hv i j (val64_nonneg d) ?_).trans ?_
  · intro x hx u hu w hw
    have hrad := (stationarity_band i (narrow_part_subset hX i hx)).1
    have bounds {r : ℝ} (hr : |r - small.coeff i (0 : Fin 16)| ≤ (radNum i : ℝ) / 100) :
        r ∈ Icc (val64 lo) (val64 hi) := by
      obtain ⟨hc, hc'⟩ := c0_bounds i
      constructor <;> linarith [(abs_le.mp hr).1, (abs_le.mp hr).2]
    have hw' := uIcc_subset_Icc (bounds (narrow_box_rad hX i hx hu)) (bounds hrad) hw
    have hw0 := (val64_nonneg _).trans hw'.1
    have hy0 := (val64_nonneg _).trans hy1
    refine ⟨by rw [abs_of_nonneg hw0]; exact hw'.2.trans h55, ?_, ?_⟩
    · rcases max_choice (yd - hi) (lo - yu) with he | he <;>
        unfold d <;> rw [he, ← Nat.sub_zero (_ - _)] <;> apply truncated (abs_nonneg _) <;>
        rw [val64_zero] <;> linarith [hw'.1, hw'.2, le_abs_self (small.siteAt j - w),
          neg_le_abs (small.siteAt j - w)]
    · rcases max_choice (yd - hi) (lo - yu) with he | he <;>
        unfold d <;> rw [he, ← Nat.sub_zero (_ - _)] <;> apply truncated (abs_nonneg _) <;>
        rw [val64_zero] <;> linarith [hw'.1, hw'.2, le_abs_self (small.siteAt j + w),
          val64_nonneg hi, val64_nonneg yu]
  · have hmass : source (part X.cuts small.R i) ≤ source (Ioi (start X.cuts i)) :=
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

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Far

/-! The first sheet has one exterior band. Each of its sixteen possible
outgoing ranges fixes both the mass floor and all twenty-eight bins. -/

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.FirstOuter

open MeasureTheory Set
open scoped ENNReal
open Frozen ValueFirstWitness ValueFirstSheetR NatKernel Data SiteEval EvalHelpers Band6Cert
open ValueSecondMatrix.Exterior (Sample Frame active active_valid first_loop rescale)
open ValueSecondMatrix.Floors (phaseWeight floor_bound)
open ValueSecondMatrix.Columns (unscale limit normalized_outer)

set_option maxHeartbeats 1600000
set_option maxRecDepth 8192

abbrev Index := Fin (60 * 384)

def sample (j : Index) : Sample :=
  let k := j.val + 1
  let yd := k * SC64 / 384
  let yu := (k * SC64 + 383) / 384
  let g48 := evalG144 k >>> 96
  ⟨yd, yu, (g48 - 1) <<< 16, (g48 + 2) <<< 16, computeBk yd yu⟩

def phase (p : Fin 16) : OuterPart := outerParts.getD p.val ⟨0, 0, []⟩

def lowerBound (s : Sample) :=
  ValueSecondMatrix.SiteEval.lower s.yd s.yu s.bk OUTER_ALL_LO_DN OUTER_ALL_HI_UP
    LEAST_KEEP_SC_DN 34500

noncomputable def scaledMass (X : Layout 6) :=
  source.real (Ioi (X.cuts 5)) * Real.exp 34.5

noncomputable def mass (s : Sample) (X : Layout 6) (p : Fin 16) :=
  max (scaledMass X * phaseWeight s.yd s.yu s.bk 34500 KEEP_DN (phase p))
    (val64 (lowerBound s))

theorem lower_le (s : Sample) (X : Layout 6) (p : Fin 16) :
    val64 (lowerBound s) ≤ mass s X p := le_max_right _ _

theorem floor {X : Layout 6} (hX : narrow.accepts X) (p : Fin 16)
    (hp : X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val))
    (j : Index) :
    let s := sample j
    0 ≤ scaledMass X ∧ scaledMass X ≤ val64 MOST_T_SC_UP ∧
    ENNReal.ofReal (unscale s.bk * mass s X p) ≤
      floorMass (part X.cuts small.R 6) (X.box small.R 6) (small.siteAt j) := by
  intro s
  have hy := site_y_g_bracket j
  have ha : X.cuts 5 ∈ Icc (40.312 : ℝ) 40.432 := hX.1 5
  have hb : (47.55 : ℝ) ≤ 47.55 := le_rfl
  have htail := ValueSecondMatrix.Intervals.tail_bounds ha hb (by norm_num)
    most_t_sc_up_ge least_t_sc_dn_le keep_dn_le
  have ht : val64 LEAST_T_SC_DN ≤ scaledMass X := htail.1
  have hop := outerParts_spec hX p hp
  refine ⟨(val64_nonneg _).trans ht, htail.2.1, ?_⟩
  refine floor_bound (shift := 34500) (bk := s.bk) (op := phase p)
    (by norm_num : (0 : ℝ) < 40.312) ha.1
    (by linarith [ha.2] : X.cuts 5 < 47.55) hp hy.2.1 hy.2.2.1
    hop.2.1 hop.2.2.1 hop.2.2.2.1 hop.2.2.2.2.1 band6_misc_bounds.1 (scaledMass X) ht ?_
  rw [show ((34500 : ℕ) : ℝ) / 1000 = 34.5 by norm_num]
  exact htail.2.2

def checks (p : Fin 16) : Bool :=
  (List.finRange 28).all fun i =>
    let b := (phase p).blocks.getD i.val ⟨0, 0, 0, 0⟩
    ValueSecondMatrix.OuterBounds.check THIRTYFIVE64 FIFTYFIVE64
      (mrefOfMid ((b.mLo + b.mHi) >>> 1)) b

set_option maxHeartbeats 5000000 in
theorem checks_ok (p : Fin 16) : checks p = true := by
  fin_cases p <;> decide +kernel

def farLo (s : Sample) : Bool := decide (s.yu ≤ THIRTYFIVE64)
def farHi (s : Sample) : Bool := decide (FIFTYFIVE64 ≤ s.yd)

def farNum (s : Sample) :=
  if s.yu ≤ THIRTYFIVE64 then
    30000 * mul64Up PHI0_UP (decayHalfShiftUp (FLOOR6_64 - s.yu) 34500 s.bk)
  else if FIFTYFIVE64 ≤ s.yd then
    30000 * mul64Up PHI0_UP (decayHalfShiftUp (s.yd - CEIL6_64) 34500 s.bk)
  else 0

def frame (s : Sample) : Frame :=
  let f := active 0 s.yd s.yu s.gd s.gu s.bk 34500 FLOOR6_64
  { f with
    other := if farLo s || farHi s then 0 else f.other
    anchor := fun m => if farLo s || farHi s then 0 else f.anchor m }

def entry (s : Sample) (base : ℕ) : OuterPart → ℕ :=
  let f := frame s
  evalOuterPart s.yd s.yu s.gd s.gu s.bk base (farLo s) (farHi s) (farNum s)
    f.other f.tmDn f.tmUp (f.anchor MREF0) (f.anchor MREF1) (f.anchor MREF2)
    (f.anchor MREF3) (f.anchor MREF4) (f.anchor MREF5) (f.anchor MREF6)
    (f.anchor MREF7) (f.anchor MREF8)

noncomputable def value (s : Sample) (X : Layout 6) (p : Fin 16) :=
  scaledMass X * (if farLo s || farHi s then val64 (farNum s) ^ 2
    else val64 ((frame s).loop (phase p).blocks 0))

private theorem eval_eq (yd yu gd gu bk base : ℕ) (lo hi : Bool) (num other td tu : ℕ)
    (e : ℕ → ℕ) (op : OuterPart) :
    evalOuterPart yd yu gd gu bk base lo hi num other td tu
      (e MREF0) (e MREF1) (e MREF2) (e MREF3) (e MREF4) (e MREF5)
      (e MREF6) (e MREF7) (e MREF8) op =
    ValueSecondMatrix.SiteEval.evalOuterPart 34500 0 MOST_T_SC_UP MOST_T_SQRT_UP KEEP_DN
      yd yu gd gu bk base lo hi num other td tu
      (e MREF0) (e MREF1) (e MREF2) (e MREF3) (e MREF4) (e MREF5)
      (e MREF6) (e MREF7) (e MREF8) op := by
  have a := first_loop yd yu gd gu td tu other e op.blocks 0
  have b := Frame.loop_sum ⟨0, yd, yu, gd, gu, td, tu, other, e⟩ op.blocks 0
  dsimp only [Frame.loop] at b
  dsimp only [evalOuterPart, ValueSecondMatrix.SiteEval.evalOuterPart]
  rw [a, b]
  rfl

def Positive (s : Sample) (base : ℕ) : Prop :=
  (decide (0 < base) || outerParts.all fun op =>
    decide (0 < Chunks.phaseMass s.yd s.yu s.bk base op)) = true

theorem bound {s : Sample} {base : ℕ} {X : Layout 6} {p : Fin 16} {d : ℝ}
    (hpos : Positive s base)
    (ht : 0 ≤ scaledMass X) (hm : scaledMass X ≤ val64 MOST_T_SC_UP)
    (hd : 0 < d) (hb : val64 base + mass s X p ≤ d) :
    Real.sqrt (value s X p / d) ≤ limit (entry s base (phase p)) := by
  have h : 0 < ValueSecondMatrix.SiteEval.phaseMass s.yd s.yu s.bk base 34500 MOST_T_SC_UP
      KEEP_DN (farLo s) (phase p) := by
    have hop : phase p ∈ outerParts := by
      have hi : p.val < outerParts.length := p.isLt
      rw [phase, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]
      exact List.getElem_mem hi
    simp only [Positive, Bool.or_eq_true, decide_eq_true_eq] at hpos
    rcases hpos with h | h
    · unfold ValueSecondMatrix.SiteEval.phaseMass
      split
      · exact h
      · exact h.trans_le (Nat.le_add_right _ _)
    · have hx := of_decide_eq_true (List.all_eq_true.mp h _ hop)
      simpa only [Chunks.phaseMass, ValueSecondMatrix.SiteEval.phaseMass, farLo,
        decide_eq_true_eq] using hx
  dsimp only [entry]
  rw [eval_eq]
  exact normalized_outer ht hm band6_misc_bounds.2.1 hd h
    ((add_le_add le_rfl (le_max_left _ _)).trans hb)

def Safe (s : Sample) : Prop :=
  Chunks.safeExp s.bk 34500 (max (s.yd - CEIL6_64) (FLOOR6_64 - s.yu)) = true

def Far (X : Layout 6) (j : Index) : Prop :=
  let s := sample j
  s.yu ≤ THIRTYFIVE64 ∨ FIFTYFIVE64 ≤ s.yd →
    coefficient (part X.cuts small.R 6) (X.box small.R 6) (small.score r 6)
      (small.change j 6) ≤
        ENNReal.ofReal (unscale s.bk * (scaledMass X * val64 (farNum s) ^ 2))

private theorem in_range {z : ℝ}
    (h : |z - small.coeff 6 (0 : Fin 16)| ≤ (ValueFirstPrice.radNum 6 : ℝ) / 100) :
    z ∈ Icc (val64 FLOOR6_64) 55 := by
  obtain ⟨hl, hu⟩ := Geometry.c0_bounds 6
  have h1 : val64 FLOOR6_64 + (ValueFirstPrice.radNum 6 : ℝ) / 100 ≤ val64 (c0Dn 6) := by
    norm_num [val64, FLOOR6_64, SC64, ValueFirstPrice.radNum, c0Dn]
  have h2 : val64 (c0Up 6) + (ValueFirstPrice.radNum 6 : ℝ) / 100 ≤ 55 := by
    norm_num [val64, SC64, ValueFirstPrice.radNum, c0Up]
  change val64 (c0Dn 6) ≤ _ at hl
  change _ ≤ val64 (c0Up 6) at hu
  constructor <;> linarith [(abs_le.mp h).1, (abs_le.mp h).2]

theorem integral {X : Layout 6} (hX : narrow.accepts X) (p : Fin 16)
    (hp : X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val))
    (j : Index) (hsafe : Safe (sample j)) (hfar : Far X j) :
    let s := sample j
    coefficient (part X.cuts small.R 6) (X.box small.R 6) (small.score r 6)
      (small.change j 6) ≤ ENNReal.ofReal (unscale s.bk * value s X p) := by
  intro s
  by_cases h : (farLo s || farHi s) = true
  · rw [value, if_pos h]
    simp only [Bool.or_eq_true, farLo, farHi, decide_eq_true_eq] at h
    exact hfar h
  have hframe : frame s = active 0 s.yd s.yu s.gd s.gu s.bk 34500 FLOOR6_64 := by
    simp only [frame, if_neg h]
  have h0 := site_y_g_bracket j
  have hy : small.siteAt j ≤ 72 := by
    have hk : ((j.val + 1 : ℕ) : ℝ) ≤ 23040 := by exact_mod_cast j.isLt
    rw [h0.1]
    linarith
  have hg := (small_g_bounds j).2.trans (by norm_num : (46 : ℝ) ≤ 60)
  have hf : (frame s).Valid (small.siteAt j) (small.g j) (val64 FLOOR6_64)
      (Real.exp ((s.bk : ℝ) / 2000 - ((34500 : ℕ) : ℝ) / 2000)) := by
    rw [hframe]
    exact active_valid (ceil := CEIL6_64) h0.2.1 h0.2.2.1 h0.2.2.2.1 h0.2.2.2.2 hy hg
      (by simpa only [Safe, Chunks.safeExp, decide_eq_true_eq, ValueSecondMatrix.CutBounds.Safe]
        using hsafe) (by decide +kernel)
  have ht : scaledMass X =
      source.real (Ioi (X.cuts 5)) * Real.exp (((34500 : ℕ) : ℝ) / 1000) := by
    norm_num [scaledMass]
  rw [value, if_neg h, Frame.loop_sum, zero_add, ht, unscale, ← rescale]
  simp only [farLo, farHi, Bool.or_eq_true, decide_eq_true_eq, not_or] at h
  have hgap : s.yu ≤ s.yd + 1 := by unfold s sample; dsimp only; omega
  have ha : THIRTYFIVE64 ≤ (frame s).yDn := by change _ ≤ s.yd; omega
  have hb : (frame s).yUp ≤ FIFTYFIVE64 := by change s.yu ≤ _; omega
  have hop := outerParts_spec hX p hp
  have hc : X.cuts 5 ∈ Icc (40.312 : ℝ) 40.432 := hX.1 5
  refine Frame.integral (v := small.curve 6) (op := phase p) (R := 47.55) outerXa
    hf (Real.exp_pos _) ha hb hop.1 hc (by norm_num) (by norm_num [outerXa]) ?_ ?_ ?_ ?_
    hop.2.2.2.2.2
  · change (47.55 : ℝ) ≤ X.cuts 5 + outerXa 28
    norm_num [outerXa]
    linarith only [hc.1]
  · intro i _
    unfold outerXa
    push_cast
    exact ⟨by positivity, by nlinarith [(Nat.cast_nonneg (α := ℝ) i)]⟩
  · intro z hz u hu
    have hcurve := (ValueFirstPrice.stationarity_band 6
      (ValueFirstPrice.narrow_part_subset hX 6 hz)).1
    exact ⟨in_range (ValueFirstPrice.narrow_box_rad hX 6 hz hu), in_range hcurve, rfl⟩
  · intro i
    have hi := List.all_eq_true.mp (checks_ok p) i (List.mem_finRange i)
    simpa only [Frame.Check, show (frame s).offset = 0 from rfl, Nat.sub_zero, Nat.add_zero]
      using hi

theorem panel {X : Layout 6} (hX : narrow.accepts X) (p : Fin 16)
    (hp : X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val))
    (j : Index) {base : ℕ} {d : ℝ} (hsafe : Safe (sample j))
    (hpos : Positive (sample j) base) (hfar : Far X j)
    (hd : 0 < d) (hb : val64 base + mass (sample j) X p ≤ d) :
    let s := sample j
    0 ≤ value s X p ∧
    ENNReal.ofReal (unscale s.bk * mass s X p) ≤
      floorMass (part X.cuts small.R 6) (X.box small.R 6) (small.siteAt j) ∧
    coefficient (part X.cuts small.R 6) (X.box small.R 6) (small.score r 6)
      (small.change j 6) ≤ ENNReal.ofReal (unscale s.bk * value s X p) ∧
    Real.sqrt (value s X p / d) ≤ limit (entry s base (phase p)) := by
  intro s
  obtain ⟨ht, hm, hf⟩ := floor hX p hp j
  refine ⟨mul_nonneg ht ?_, hf, integral hX p hp j hsafe hfar, bound hpos ht hm hd hb⟩
  split <;> first | exact sq_nonneg _ | exact val64_nonneg _

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.FirstOuter

/-! The two adjacent curve intervals give one normalized slope bound per cut. -/

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Cuts

open scoped Interval
open Frozen ValueFirstWitness ValueFirstSheetR NatKernel Data SiteEval EvalHelpers Chunks
open ValueSecondMatrix
open ValueSecondMatrix.Columns (Sweep unscale)
open private root_pos sqrt_price from Discharge.ValueFirstWitness

def box (i : Fin 6) : CutBox :=
  cutBoxes.getD i.val ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩

private theorem range_valid (i : Fin 6) : CutBounds.Range (box i) := by
  fin_cases i <;> unfold CutBounds.Range <;> decide +kernel

theorem sweep {X : Layout 6} (hX : narrow.accepts X) (i : Fin 6) (j : Fin (60 * 384)) :
    let k := j.val + 1
    let yd := (k * SC64) / 384
    let yu := (k * SC64 + 383) / 384
    let g48 := evalG144 k >>> 96
    let gd := (g48 - 1) <<< 16
    let gu := (g48 + 2) <<< 16
    let bk := computeBk yd yu
    cutBoxes.all (safeCut yd yu bk) = true →
    ∀ {d : ℝ} {inv : ℕ}, unscale bk / d ≤ val64 inv ^ 2 →
      Sweep small r 384 X j i d (evalCut yd yu gd gu bk inv (box i)) := by
  intro k yd yu g48 gd gu bk hsafe d inv hi
  let c := box i
  let v := CutBounds.value yd yu gd gu bk c
  have hmem : c ∈ cutBoxes := by
    have h : i.val < cutBoxes.length := i.isLt
    unfold c box
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h]
    exact List.getElem_mem h
  have he : CutBounds.Safe bk c.sCut (CutBounds.distance yd yu c) := by
    simpa only [safeCut, safeExp, decide_eq_true_eq, CutBounds.Safe, CutBounds.distance]
      using List.all_eq_true.mp hsafe c hmem
  have hs := Certificates.cutBoxes_spec hX i
  have hbr := site_y_g_bracket j
  have hr := root_pos i
  refine ⟨root i * (Real.exp (-((bk : ℝ) / 2000)) * val64 v),
    mul_nonneg hr.le (mul_nonneg (Real.exp_pos _).le (val64_nonneg _)), ?_, ?_⟩
  · intro x hx
    have h : |small.swap j i x| / root i ≤
        Real.exp (-((bk : ℝ) / 2000)) * val64 v :=
      CutBounds.bound hbr.2.1 hbr.2.2.1 hbr.2.2.2.1 hbr.2.2.2.2
        ((small_g_bounds j).2.trans (by norm_num)) (range_valid i) hs.2 he (hs.1 x hx)
    rw [mul_comm (root i)]
    exact (div_le_iff₀ hr).mp h
  · rw [sqrt_price i]
    change Real.sqrt (1 / 384 / d) * _ ≤
      ((evalCut yd yu gd gu bk inv c : ℕ) : ℝ) / (Real.sqrt 384 * (2 : ℝ)^48)
    rw [CutBounds.eval_eq]
    exact CutBounds.normalized (bk := bk) (by norm_num) hr hi

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Cuts

/-! The stored row puts the six cuts before the sixteen exterior entries.
Read back the coordinate selected by the common exterior phase. -/

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Packed

open Frozen ValueFirstWitness Data Chunks
open ValueSecondMatrix.Columns (Panel Sweep unscale)
open private head_read tail_read map_read from Discharge.ValueSecondMatrix.Assemble

def row (inner : Fin 6 → ℕ) (cut : CutBox → ℕ) (outer : OuterPart → ℕ) : List ℕ :=
  [inner 0, inner 1, inner 2, inner 3, inner 4, inner 5] ++
    cutBoxes.map cut ++ outerParts.map outer

private theorem panel_index (p : Fin 16) (i : Fin 6) :
    rowIdx p (finSumFinEquiv (Sum.inl i.castSucc : Fin 7 ⊕ Fin 6)) = i.val := by
  fin_cases i <;> rfl

private theorem cut_index (p : Fin 16) (i : Fin 6) :
    rowIdx p (finSumFinEquiv (Sum.inr i : Fin 7 ⊕ Fin 6)) = 6 + i.val := by
  fin_cases i <;> rfl

private def extend (f : Fin 6 → ℝ) (a : ℝ) : Fin 7 → ℝ := Fin.snoc f a

private theorem sum_extend (f : Fin 6 → ℝ) (a : ℝ) :
    (∑ i, extend f a i) = (∑ i, f i) + a := by
  rw [Fin.sum_univ_castSucc]
  simp only [extend, Fin.snoc_castSucc, Fin.snoc_last]

theorem column {X : Layout 6} {j : FirstOuter.Index} {bk : ℕ}
    (p : Fin 16) (inner : Fin 6 → ℕ) (cut : CutBox → ℕ) (outer : OuterPart → ℕ)
    (mass value : Fin 6 → ℝ) (m v : ℝ) :
    let den := (∑ i, mass i) + m
    0 < den →
    (∀ i : Fin 6, Panel small r X j i.castSucc bk (mass i) (value i) den (inner i)) →
    Panel small r X j 6 bk m v den (outer (FirstOuter.phase p)) →
    (∀ i : Fin 6, Sweep small r 384 X j i (unscale bk * den) (cut (Cuts.box i))) →
    ∃ c : Column 6, ColumnTests small X r j c ∧
      ∀ a : Fin 13, c.Z r small.h a ≤
        (((row inner cut outer).getD (rowIdx p a) 0 : ℕ) : ℝ) /
          (Real.sqrt 384 * (2 : ℝ)^48) := by
  intro den hd hi ho hc
  let front := [inner 0, inner 1, inner 2, inner 3, inner 4, inner 5]
  let cuts := cutBoxes.map cut
  let last := outerParts.map outer
  have len : front.length = 6 := rfl
  have lenc : (front ++ cuts).length = 12 := by
    rw [List.length_append, len, show cuts.length = 6 by unfold cuts; rw [List.length_map]; rfl]
  let ent (a : Fin 13) := (front ++ cuts ++ last).getD (rowIdx p a) 0
  refine ValueSecondMatrix.Columns.assemble (P := small) (fees := r) (rate := 384)
    (bk := bk) (by norm_num) rfl
    (extend mass m) (extend value v) ent ?_ ?_ ?_
  · rw [sum_extend]
    exact hd
  · intro i
    rw [sum_extend]
    cases i using Fin.lastCases with
    | last =>
      have hidx : rowIdx p (finSumFinEquiv (Sum.inl (Fin.last 6) : Fin 7 ⊕ Fin 6)) =
          12 + p.val := rfl
      simp only [extend, Fin.snoc_last, ent]
      rw [hidx, ← lenc, tail_read,
        show last.getD p.val 0 = _ from map_read outerParts outer ⟨0, 0, []⟩ p.isLt]
      exact ho
    | cast i =>
      simp only [extend, Fin.snoc_castSucc, ent]
      rw [panel_index, head_read _ _ (by omega), head_read _ _ (by omega)]
      rw [show front.getD i.val 0 = inner i by fin_cases i <;> rfl]
      exact hi i
  · intro i
    rw [sum_extend]
    unfold ent
    rw [cut_index, head_read _ _ (by omega), show 6 + i.val = front.length + i.val from rfl,
      tail_read, show cuts.getD i.val 0 = _ from map_read cutBoxes cut
        ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩ i.isLt]
    exact hc i

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Packed

/-! Use the denominator checked at the site for all inner panels and cuts.
The exterior bound can also use its own phase-specific mass floor. -/

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Inside

open MeasureTheory Set
open scoped ENNReal
open Frozen ValueFirstWitness NatKernel Data SiteEval EvalHelpers Chunks
open ValueSecondMatrix.Exterior (Sample)
open ValueSecondMatrix.Columns (Panel unscale normalized_inner)
open FirstOuter (Index sample)

set_option maxHeartbeats 1400000
set_option maxRecDepth 8192

def estimate (s : Sample) (i : Fin 6) : ℕ × ℕ :=
  if i.val = 0 then evalBand0 s.yd s.yu s.gd s.gu s.bk
  else evalBandPos i.val s.yd s.yu s.gd s.gu s.bk

def radius (s : Sample) (i : Fin 6) :=
  max (natAbsDiff s.yd (c0Up i.val)) (natAbsDiff s.yu (c0Dn i.val))

def amplitude (s : Sample) (i : Fin 6) :=
  if radius s i > bandCutLim i.val then
    let d := max (s.yd - c0Up i.val) (c0Dn i.val - s.yu) - P050_UP
    30000 * mul64Up PHI0_UP (decayHalfShiftUp d 0 s.bk)
  else (estimate s i).2

def total (s : Sample) :=
  (estimate s 0).1 + (estimate s 1).1 + (estimate s 2).1 +
    (estimate s 3).1 + (estimate s 4).1 + (estimate s 5).1

def denominator (s : Sample) := total s + FirstOuter.lowerBound s

def inv (s : Sample) := sqrt64Up (div64Up SC64 (denominator s))

def entry (s : Sample) (i : Fin 6) :=
  farOrNear s.yd s.yu s.bk (inv s) i.val (estimate s i).2

noncomputable def mass (s : Sample) (i : Fin 6) := val64 (estimate s i).1
noncomputable def value (s : Sample) (i : Fin 6) := val64 (amplitude s i) ^ 2

theorem shift_radius (s : Sample) (i : Fin 6) :
    zivAbsUp ((s.yd : ℤ) - (c0Up i.val : ℤ), (s.yu : ℤ) - (c0Dn i.val : ℤ)) =
      radius s i := by
  simp only [zivAbsUp, radius, natAbsDiff]
  split_ifs <;> omega

theorem zero_radius (s : Sample) (h : radius s 0 ≤ bandCutLim 0) : s.yu ≤ EIGHT64 := by
  have hh := (le_max_right _ _).trans h
  simpa only [show c0Dn (0 : Fin 6).val = 0 by rfl, natAbsDiff, ge_iff_le, Nat.zero_le,
    if_true, Nat.sub_zero] using hh

theorem sum_mass (s : Sample) : (∑ i, mass s i) = val64 (total s) := by
  simp only [Fin.sum_univ_succ, mass, total, val64_add]
  ring_nf
  rfl

structure Safety (s : Sample) : Prop where
  center : safeExp s.bk 0 s.yd = true
  bands : ∀ i : Fin 6, safeBand s.yd s.yu s.bk i.val = true
  cuts : cutBoxes.all (safeCut s.yd s.yu s.bk) = true
  exterior : FirstOuter.Safe s
  positive : 0 < denominator s
  phases : FirstOuter.Positive s (total s)

theorem safety (j : Index) (h : safeSite (j.val + 1) = true) : Safety (sample j) := by
  simp only [safeSite, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨hz, hb⟩, hc⟩, ho⟩, hd⟩, hp⟩ := h
  refine ⟨hz, fun i => List.all_eq_true.mp hb _ (List.mem_range.mpr i.isLt), hc, ho, ?_, ?_⟩
  · delta denominator total estimate FirstOuter.sample
    generalize evalBand0 = central at hd ⊢
    generalize evalBandPos = shifted at hd ⊢
    as_aux_lemma => exact hd
  · delta total estimate FirstOuter.sample
    generalize evalBand0 = central at hp ⊢
    generalize evalBandPos = shifted at hp ⊢
    as_aux_lemma => exact hp

theorem packed (j : Index) :
    let s := sample j
    evalSiteRow (j.val + 1) = Packed.row (entry s) (evalCut s.yd s.yu s.gd s.gu s.bk (inv s))
      (FirstOuter.entry s (total s)) := by
  intro s
  have raw : evalSiteRow (j.val + 1) =
      assembleFirstRow s.yd s.yu s.gd s.gu s.bk (estimate s 0) (estimate s 1) (estimate s 2)
        (estimate s 3) (estimate s 4) (estimate s 5) := by
    unfold s
    delta evalSiteRow estimate FirstOuter.sample
    generalize evalBand0 = central
    generalize evalBandPos = shifted
    as_aux_lemma => rfl
  rw [raw]
  rfl

private theorem half_square (bk : ℕ) (v : ℝ) :
    (Real.exp (-((bk : ℝ) / 2000)) * v) ^ 2 = unscale bk * v ^ 2 := by
  rw [mul_pow, ← Real.exp_nat_mul, unscale]
  congr 2
  push_cast
  ring

private theorem active {X : Layout 6} (hX : narrow.accepts X) (j : Index)
    (hs : Safety (sample j)) (i : Fin 6) :
    Soundness.SoundAt (Interior.piece hX i) (Interior.site j)
      (radius (sample j) i ≤ bandCutLim i.val) (estimate (sample j) i) := by
  by_cases h : i.val = 0
  · obtain rfl : i = 0 := Fin.ext h
    have h0 := Interior.at_zero hX (Interior.site j) (of_decide_eq_true hs.center)
    have hval : estimate (sample j) 0 =
        evalBand0 (Interior.site j).yd (Interior.site j).yu (Interior.site j).gd
          (Interior.site j).gu (Interior.site j).bk := by
      delta estimate
      generalize evalBand0 = f
      as_aux_lemma => rfl
    rw [hval]
    exact ⟨h0.1, fun hr => h0.2 (zero_radius _ hr)⟩
  · have hi := Nat.one_le_iff_ne_zero.mpr h
    have hb := Interior.at_positive hX (Interior.site j) i hi (hs.bands i)
    rw [estimate, if_neg h]
    refine ⟨hb.1, fun hr => hb.2 ?_⟩
    exact (shift_radius (sample j) i).le.trans hr

theorem panel {X : Layout 6} (hX : narrow.accepts X) (hv : valid X.cuts small.R)
    {j : Index} (hs : Safety (sample j))
    {d : ℝ} (hd : val64 (denominator (sample j)) ≤ d) (i : Fin 6) :
    let s := sample j
    Panel small r X j i.castSucc s.bk (mass s i) (value s i) d (entry s i) := by
  intro s
  have h := active hX j hs i
  refine ⟨sq_nonneg _, h.1, ?_, normalized_inner (sv := amplitude s i) hs.positive hd rfl⟩
  rw [value, ← half_square]
  unfold amplitude
  split
  · exact Far.inner hX hv i j (hs.bands i)
  · rename_i hi
    exact h.2 (le_of_not_gt hi)

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Inside

/-! Combine the site receipts and compare the 13-by-13 Gram matrix with
the same rational witness used in the row inequalities. -/

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix

open Frozen ValueFirstWitness SiteEval Chunks

def checkGram (values : List ℕ) : Bool :=
  (List.finRange 16).all fun p =>
    (List.finRange 13).all fun a =>
      (List.finRange 13).all fun b =>
        decide (values.getD (pairIdx p a b) 0 * 10^7 ≤ gramUnits a b * (384 * 2^96))

def ColumnBounds : Prop :=
  ∀ X : Layout 6, narrow.accepts X → valid X.cuts small.R →
    ∃ p : Fin 16, ∀ j : Fin (60 * 384), safeSite (j.val + 1) = true →
      ∃ c : Column 6, ColumnTests small X r j c ∧
        ∀ a : Fin 13, c.Z r small.h a ≤
          (((evalSiteRow (j.val + 1)).getD (rowIdx p a) 0 : ℕ) : ℝ) /
            (Real.sqrt 384 * (2 : ℝ)^48)

private theorem sum_sites (f : ℕ → ℕ) :
    (∑ j : Fin (60 * 384), f (j.val + 1)) = ∑ k ∈ Finset.Ico 1 23041, f k := by
  refine Finset.sum_bij (fun j _ => j.val + 1) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro j _
    change j.val + 1 ∈ Finset.Ico 1 23041
    exact Finset.mem_Ico.mpr ⟨by omega, by omega⟩
  · intro i _ j _ h
    exact Fin.ext (Nat.add_right_cancel h)
  · intro k hk
    rw [Finset.mem_Ico] at hk
    exact ⟨⟨k - 1, by omega⟩, Finset.mem_univ _, by simp; omega⟩

theorem matrix_of_chunks {values : List ℕ} (cert : Valid 1 23041 values)
    (bound : checkGram values = true) (cols : ColumnBounds) :
    ∀ X : Layout 6, narrow.accepts X → valid X.cuts small.R →
      ∃ C : Fin (60 * 384) → Column 6,
        (∀ j, ColumnTests small X r j (C j)) ∧
        ∀ a b, (∑ j, (C j).Z r small.h a * (C j).Z r small.h b) ≤ M a b := by
  intro X hX hv
  obtain ⟨p, hp⟩ := cols X hX hv
  have hs (j : Fin (60 * 384)) := hp j (cert.safe _ (by omega) (by omega))
  choose C hCT hz using hs
  refine ⟨C, hCT, fun a b => ?_⟩
  let term (k : ℕ) := (evalSiteRow k).getD (rowIdx p a) 0 * (evalSiteRow k).getD (rowIdx p b) 0
  have hterm (j : Fin (60 * 384)) :
      (C j).Z r small.h a * (C j).Z r small.h b ≤
        (term (j.val + 1) : ℝ) / (384 * (2 : ℝ)^96) := by
    refine (mul_le_mul (hz j a) (hz j b) ((hCT j).sign b) (by positivity)).trans_eq ?_
    unfold term
    rw [div_mul_div_comm, Nat.cast_mul]
    have hsq : Real.sqrt 384 * (2 : ℝ)^48 * (Real.sqrt 384 * (2 : ℝ)^48) =
        384 * (2 : ℝ)^96 := by
      rw [mul_mul_mul_comm, Real.mul_self_sqrt (by norm_num)]
      norm_num
    rw [hsq]
  have hn : (∑ j : Fin (60 * 384), term (j.val + 1)) = values.getD (pairIdx p a b) 0 :=
    (sum_sites term).trans (cert.total p a b).symm
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun j _ => hterm j)
  rw [← Finset.sum_div, ← Nat.cast_sum, hn] at hsum
  apply hsum.trans
  unfold checkGram at bound
  simp only [List.all_eq_true, List.mem_finRange, forall_const, decide_eq_true_eq] at bound
  unfold M
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  exact_mod_cast bound p a b

namespace Totals

set_option maxRecDepth 8192
set_option maxHeartbeats 40000000

open Lean Elab Command in
run_cmd do
  let values : List (List ℕ) := [
    S0.totals, S1.totals, S2.totals, S3.totals, S4.totals, S5.totals,
    S6.totals, S7.totals, S8.totals, S9.totals, S10.totals, S11.totals,
    S12.totals, S13.totals, S14.totals, S15.totals, S16.totals, S17.totals,
    S18.totals, S19.totals, S20.totals, S21.totals, S22.totals, S23.totals,
    S24.totals, S25.totals, S26.totals, S27.totals, S28.totals, S29.totals,
    S30.totals, S31.totals, S32.totals, S33.totals, S34.totals, S35.totals,
    S36.totals, S37.totals, S38.totals, S39.totals, S40.totals, S41.totals,
    S42.totals, S43.totals, S44.totals, S45.totals, S46.totals, S47.totals,
    S48.totals, S49.totals, S50.totals, S51.totals, S52.totals, S53.totals,
    S54.totals, S55.totals, S56.totals, S57.totals, S58.totals, S59.totals,
    S60.totals, S61.totals, S62.totals, S63.totals, S64.totals, S65.totals,
    S66.totals, S67.totals, S68.totals, S69.totals, S70.totals, S71.totals,
    S72.totals, S73.totals, S74.totals, S75.totals, S76.totals, S77.totals,
    S78.totals, S79.totals, S80.totals, S81.totals]

  let sum := values.foldl (List.zipWith Nat.add) zeroAcc286
  let words : Array (TSyntax `term) := sum.toArray.map quote
  elabCommand (← `(def $(mkIdent `totals) : List ℕ := [$[$words],*]))

theorem valid : Valid 1 23041 totals :=
  Valid.sum_eq
    (Valid.join
      (Valid.join
        (Valid.join
          (Valid.join
            (Valid.join
              (Valid.join S0.valid S1.valid)
              (Valid.join
                S2.valid
                (Valid.join S3.valid S4.valid)))
            (Valid.join
              (Valid.join S5.valid S6.valid)
              (Valid.join
                S7.valid
                (Valid.join S8.valid S9.valid))))
          (Valid.join
            (Valid.join
              (Valid.join S10.valid S11.valid)
              (Valid.join
                S12.valid
                (Valid.join S13.valid S14.valid)))
            (Valid.join
              (Valid.join S15.valid S16.valid)
              (Valid.join
                S17.valid
                (Valid.join S18.valid S19.valid)))))
        (Valid.join
          (Valid.join
            (Valid.join
              (Valid.join S20.valid S21.valid)
              (Valid.join
                S22.valid
                (Valid.join S23.valid S24.valid)))
            (Valid.join
              (Valid.join S25.valid S26.valid)
              (Valid.join
                S27.valid
                (Valid.join S28.valid S29.valid))))
          (Valid.join
            (Valid.join
              (Valid.join S30.valid S31.valid)
              (Valid.join
                S32.valid
                (Valid.join S33.valid S34.valid)))
            (Valid.join
              (Valid.join
                S35.valid
                (Valid.join S36.valid S37.valid))
              (Valid.join
                S38.valid
                (Valid.join S39.valid S40.valid))))))
      (Valid.join
        (Valid.join
          (Valid.join
            (Valid.join
              (Valid.join S41.valid S42.valid)
              (Valid.join
                S43.valid
                (Valid.join S44.valid S45.valid)))
            (Valid.join
              (Valid.join S46.valid S47.valid)
              (Valid.join
                S48.valid
                (Valid.join S49.valid S50.valid))))
          (Valid.join
            (Valid.join
              (Valid.join S51.valid S52.valid)
              (Valid.join
                S53.valid
                (Valid.join S54.valid S55.valid)))
            (Valid.join
              (Valid.join S56.valid S57.valid)
              (Valid.join
                S58.valid
                (Valid.join S59.valid S60.valid)))))
        (Valid.join
          (Valid.join
            (Valid.join
              (Valid.join S61.valid S62.valid)
              (Valid.join
                S63.valid
                (Valid.join S64.valid S65.valid)))
            (Valid.join
              (Valid.join S66.valid S67.valid)
              (Valid.join
                S68.valid
                (Valid.join S69.valid S70.valid))))
          (Valid.join
            (Valid.join
              (Valid.join S71.valid S72.valid)
              (Valid.join
                S73.valid
                (Valid.join S74.valid S75.valid)))
            (Valid.join
              (Valid.join
                S76.valid
                (Valid.join S77.valid S78.valid))
              (Valid.join
                S79.valid
                (Valid.join S80.valid S81.valid)))))))
    (by decide +kernel)

theorem bound : checkGram totals = true := by
  unfold checkGram
  apply List.all_eq_true.mpr
  intro p _
  fin_cases p <;> decide +kernel

end Totals

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix

open Frozen ValueFirstWitness NatKernel EvalHelpers SiteEval Inside
open ValueSecondMatrix.Columns (unscale)

set_option maxRecDepth 8192

private theorem far_bound {X : Layout 6} (hX : narrow.accepts X) (hv : valid X.cuts small.R)
    (j : FirstOuter.Index) (hs : FirstOuter.Safe (FirstOuter.sample j)) : FirstOuter.Far X j := by
  unfold FirstOuter.Far
  intro s hf
  have hy := site_y_g_bracket j
  have h := Far.outer hX hv (yd := s.yd) (yu := s.yu) (bk := s.bk) (shift := 34500)
    (j := j) Far.window6 hy.2.1 hy.2.2.1 hs hf
  rw [show ((34500 : ℕ) : ℝ) / 1000 = 34.5 by norm_num] at h
  exact h

theorem columns : ColumnBounds := by
  intro X hX hv
  obtain ⟨p, hp⟩ := Band6Cert.exists_outer_part hX
  refine ⟨p, ?_⟩
  intro j hsafe
  let s := FirstOuter.sample j
  let m := FirstOuter.mass s X p
  let d := (∑ i, mass s i) + m
  have hs := safety j hsafe
  have hlo : val64 (denominator s) ≤ d := by
    unfold d denominator
    rw [val64_add, sum_mass]
    exact add_le_add le_rfl (FirstOuter.lower_le s X p)
  have hd : 0 < d := (div_pos (Nat.cast_pos.mpr hs.positive) sc64_pos_r).trans_le hlo
  rw [packed]
  refine Packed.column (j := j) (bk := s.bk) (X := X) p (entry s)
    (evalCut s.yd s.yu s.gd s.gu s.bk (inv s))
    (FirstOuter.entry s (total s)) (mass s) (Inside.value s) m (FirstOuter.value s X p) hd
    (fun i => Inside.panel hX hv hs hlo i) ?_ ?_
  · have hb : val64 (total s) + m ≤ d := by unfold d; rw [sum_mass]
    obtain ⟨hn, hm, hc, hz⟩ := FirstOuter.panel hX p hp j hs.exterior hs.phases
      (far_bound hX hv j hs.exterior) hd hb
    exact ⟨hn, hm, hc, hz⟩
  · intro i
    have he : 0 < unscale s.bk := Real.exp_pos _
    exact Cuts.sweep hX i j hs.cuts (ValueSecondMatrix.Normalization.inverse_bound
      (mul_pos he hd) hs.positive (mul_le_mul_of_nonneg_left hlo he.le))

theorem first_matrix :
    ∀ X : Layout 6, narrow.accepts X → valid X.cuts small.R →
      ∃ C : Fin (60 * 384) → Column 6,
        (∀ j, ColumnTests small X r j (C j)) ∧
        ∀ a b, (∑ j, (C j).Z r small.h a * (C j).Z r small.h b) ≤ M a b :=
  matrix_of_chunks Totals.valid Totals.bound columns

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix
