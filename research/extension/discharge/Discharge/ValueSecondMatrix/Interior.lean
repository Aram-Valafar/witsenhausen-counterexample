import Discharge.ValueFirstMatrix.Soundness
import Discharge.ValueSecondMatrix.ColumnProof
import Discharge.ValueSecondMatrix.Safety
import Discharge.ValueSecondMatrix.Bracket
import Discharge.ValueSecondMatrix.Intervals
import Discharge.ValueSecondMatrix.M0
import Discharge.ValueSecondMatrix.M1
import Discharge.ValueSecondMatrix.M2
import Discharge.ValueSecondMatrix.M3
import Discharge.ValueSecondMatrix.M4
import Discharge.ValueSecondMatrix.M5

/-! Match the polynomial and moment enclosures for the large sheet to
the common Taylor bounds. -/

open MeasureTheory Set

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Interior

open Frozen ValueFirstMatrix.NatKernel ValueFirstMatrix.Soundness
open ValueFirstMatrix.MomentsCore (evalPolySN)
open Data Geometry Intervals MomentsCore MomentsSound ValueSecondSheetR

private theorem poly_cont (cs : List (Bool × ℕ)) : Continuous (evalPolySN cs) := by
  induction cs with
  | nil => exact continuous_const
  | cons c cs ih =>
    obtain ⟨s, n⟩ := c
    exact continuous_const.add (continuous_id.mul ih)

noncomputable def piece (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (i : Fin 6) : Piece where
  S := part X.cuts large.R i.castSucc.castSucc
  box := X.box large.R i.castSucc.castSucc
  score := large.score ValueSecondWitness.t i.castSucc.castSucc
  v := large.curve i.castSucc.castSucc
  center := large.coeff i.castSucc.castSucc (0 : Fin 26)
  kappa x := evalPolySN (kLoSNData i)
    (large.curve i.castSucc.castSucc x - large.coeff i.castSucc.castSucc (0 : Fin 26))
  shift := sBand i.val
  rad := radUp i.val
  lo := (loInE28 i : ℝ) / E28N
  hi := (hiInE28 i : ℝ) / E28N
  left := (loOutE28 i : ℝ) / E28N
  right := (hiOutE28 i : ℝ) / E28N
  measurable := measurableSet_Ioo
  inside := in_subset_part hX i
  outside := part_subset_out hX i
  lo_hi := loIn_lt_hiIn i
  left_right := loOut_lt_hiOut i
  regular := large.cont _
  k_cont := (poly_cont _).comp ((large.cont _).sub continuous_const)
  k_pos := fun _ hx => out_kLo_pos i hx
  centered := fun _ hx => out_curve_diff_le_014 i hx
  small_rad := by fin_cases i <;> norm_num [val64, radUp, SC64]
  tube := fun _ hx _ hu => box_curve_diff_le hX i hx hu
  charge := fun _ hx _ hu => Certificates.score_lower_kLo ok stat hX i hx hu

theorem checked_moments (i : Fin 6) : checkPieceMoments i = true := by
  fin_cases i
  · exact M0.check
  · exact M1.check
  · exact M2.check
  · exact M3.check
  · exact M4.check
  · exact M5.check

variable (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X)

theorem inner_moment (i : Fin 6) (m : Fin 20) :
    ((mInZ i.val).getD m.val ⟨SNat.zero, SNat.zero⟩).mem
      ((piece ok stat hX i).inner.moment m.val / m.val.factorial) := by
  unfold WeightedInterval.moment WeightedInterval.avg
  rw [mul_div_assoc, ← intervalIntegral.integral_div]
  exact mInZ_sound_of_check i (checked_moments i) m

theorem outer_moment (i : Fin 6) (m : Fin 27) :
    ((wOutZ i.val).getD m.val ⟨SNat.zero, SNat.zero⟩).mem
      ((piece ok stat hX i).outer.moment m.val) :=
  wOutZ_sound_of_check i (checked_moments i) m

theorem zero_moment (j : Fin 10) :
    val64 (mIn0Even.getD j.val 0) ≤
      (piece ok stat hX 0).inner.moment (2 * j.val) / (2 * j.val).factorial := by
  unfold WeightedInterval.moment WeightedInterval.avg
  rw [mul_div_assoc, ← intervalIntegral.integral_div]
  have hscale : (piece ok stat hX 0).inner.scale = 1 := by
    change Real.exp (((0 : ℕ) : ℝ) / 1000) = 1
    norm_num
  have hzero : (piece ok stat hX 0).inner.a = 0 := by
    change ((0 : ℤ) : ℝ) / E28N = 0
    norm_num
  rw [hscale, one_mul, hzero]
  exact mIn0Even_sound_of_check M0.check j


private def upper (i : Fin 6) := ((wOutZ i.val).headD ⟨SNat.zero, SNat.zero⟩).hi

private theorem root_bound (i : Fin 6) :
    Real.sqrt (upper i).toReal ≤ val64 (w0SqrtUp i.val) := by
  have h : (upper i).mag * SC64 ≤ (w0SqrtUp i.val)^2 := by fin_cases i <;> decide +kernel
  have hn : (upper i).isNeg = false := by fin_cases i <;> decide +kernel
  rw [Real.sqrt_le_left (val64_nonneg _), SNat.toReal, if_neg (by simp [hn])]
  unfold val64
  rw [div_pow]
  have hr : ((upper i).mag : ℝ) * (SC64 : ℝ) ≤ (w0SqrtUp i.val : ℝ)^2 := by exact_mod_cast h
  have hp : (0 : ℝ) < SC64 := by norm_num [SC64]
  rw [div_le_div_iff₀ hp (by positivity)]
  rw [sq (SC64 : ℝ), ← mul_assoc]
  exact mul_le_mul_of_nonneg_right hr hp.le

private theorem errors (i : Fin 6) (j : Fin 5) :
    (2 * (14 / 100 : ℝ)^j.val / 10^9) * ((upper i).mag : ℝ) / (SC64 : ℝ) ≤
      val64 ((wRem i.val).getD j.val 0) := by
  have h : 2 * 14^j.val * (upper i).mag ≤ (wRem i.val).getD j.val 0 * (100^j.val * 10^9) := by
    fin_cases i <;> fin_cases j <;> decide +kernel
  unfold val64
  refine div_le_div_of_nonneg_right ?_ (by norm_num [SC64])
  rw [div_pow, ← mul_div_assoc, div_div, div_mul_eq_mul_div, div_le_iff₀ (by positivity)]
  exact_mod_cast h

noncomputable def table (i : Fin 6) : OuterTable (piece ok stat hX i).outer where
  moments := wOutZ i.val
  errors := wRem i.val
  root := w0SqrtUp i.val
  length := by fin_cases i <;> rfl
  length_err := by fin_cases i <;> rfl
  enclosed := outer_moment ok stat hX i
  sqrt_bound := root_bound i
  error := errors i

noncomputable def central : ValueFirstMatrix.Soundness.Central (piece ok stat hX 0) where
  center := by
    apply le_antisymm
    · exact (c0_bounds 0).2.trans_eq val64_zero
    · exact val64_zero.ge.trans (c0_bounds 0).1
  shift := rfl
  inner := mIn0Even
  length := rfl
  enclosed := zero_moment ok stat hX
  outer := table ok stat hX 0

noncomputable def shifted (i : Fin 6) (hi : 1 ≤ i.val) : Shifted (piece ok stat hX i) where
  cd := c0Dn i.val
  cu := c0Up i.val
  lower := (c0_bounds i.castSucc.castSucc).1
  upper := (c0_bounds i.castSucc.castSucc).2
  center_min := by
    refine le_trans ?_ (c0_bounds i.castSucc.castSucc).1
    fin_cases i
    · exact False.elim ((by decide : ¬ 1 ≤ (0 : ℕ)) hi)
    all_goals norm_num [val64, c0Dn, SC64]
  center_max := by
    refine (c0_bounds i.castSucc.castSucc).2.trans ?_
    fin_cases i <;> norm_num [val64, c0Up, SC64]
  inner := mInZ i.val
  length := by fin_cases i <;> rfl
  enclosed := inner_moment ok stat hX i
  outer := table ok stat hX i

open Bracket SiteEval ValueSecondGrid

noncomputable def site (grid : Verified) (j : Fin (72 * 608)) : Observation :=
  let s := Exterior.sample j
  let h := site_y_g_bracket grid j
  ⟨large.siteAt j, large.g j, s.yd, s.yu, s.gd, s.gu, s.bk,
    h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2, by
      have hk : ((j.val + 1 : ℕ) : ℝ) ≤ 43776 := by exact_mod_cast j.isLt
      rw [h.1]
      linarith,
    (large_g_bounds grid j).2⟩

theorem shifted_safe (j : Fin (72 * 608)) (h : safeSite (j.val + 1) = true)
    (i : Fin 6) (hi : 1 ≤ i.val) : (shifted ok stat hX i hi).safe (site ok.grid j) :=
  (Safety.band ((Safety.site h).2.1 i)).2

open ValueFirstMatrix.SiteEval hiding
  evalBand0 evalBandPos evalCut outerBlocksLoop evalOuterPart farOrNear computeBk evalSiteRow
  accumChunkAux accumChunk

theorem compatible (j : Exterior.Index) (i : Fin 6) {active : Prop}
    (h : SoundAt (piece ok stat hX i) (site ok.grid j) active
      (Inside.estimate (Exterior.sample j) i))
    (ha : Inside.radius (Exterior.sample j) i ≤ bandCutLim i.val → active) :
    Inside.Sound X j i :=
  ⟨h.1, fun hr => h.2 (ha hr)⟩

theorem central_eq (o : Observation) :
    (central ok stat hX).eval o =
      evalBand0 o.yd o.yu o.gd o.gu o.bk := by
  unfold Central.eval Central.floorDn Central.width OuterTable.centralBox OuterTable.raw OuterTable.widen
    OuterTable.symmetric
  dsimp only [central, table, piece]
  rw [show (0 : Fin 6).val = 0 from rfl, show wOutZ 0 = wOutZ0 from rfl]
  unfold evalBand0
  split
  · rfl
  · generalize band0CSLoop (2 * o.yd) (2 * o.yu) wOutZ0 invFact19 true SC64 SC64
      zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero zivZero = z
    rcases z with ⟨⟨c0, c1, c2, c3, c4⟩, s0, s1, s2, s3, s4⟩
    delta centralWidth centralForm curvatureUp massDn densityDn densityArg
    generalize mul64Up = up
    generalize mul64Dn = dn
    generalize zivMul = imul
    generalize decay64Dn = decay
    generalize sqrt64Up = root
    generalize expPos64Up = expP
    generalize band0PSumLoop = loop
    as_aux_lemma =>
      rfl

theorem shifted_eq (o : Observation) (i : Fin 6) (hi : 1 ≤ i.val) :
    (shifted ok stat hX i hi).eval o i = evalBandPos i.val o.yd o.yu o.gd o.gu o.bk := by
  unfold Shifted.eval Shifted.floorDn Shifted.direct Shifted.reflected Shifted.slopeBox
    Shifted.variation Shifted.aBox Shifted.bBox Shifted.momentBox Shifted.distDn
    Shifted.tBox Shifted.gBox OuterTable.widen OuterTable.shifted
  dsimp only [shifted, table, piece]
  unfold evalBandPos
  dsimp only
  split
  · rfl
  · obtain ⟨r0, r1, r2, r3, r4, hr⟩ :
        ∃ a b c d e, wRem i.val = [a, b, c, d, e] := by
      fin_cases i <;> exact ⟨_, _, _, _, _, rfl⟩
    rw [hr, show ValueFirstMatrix.Data.invFactPairs = invFactPairs from rfl]
    generalize ((o.yd : ℤ) - (c0Up i.val : ℤ), (o.yu : ℤ) - (c0Dn i.val : ℤ)) = t
    generalize bandIrLoop (zivScale2 t) (wOutZ i.val)
      (if zivAbsUp t ≤ EIGHT64 then invFact19 else invFactPairs) zivOne
      zivZero zivZero zivZero zivZero zivZero = z
    rcases z with ⟨z0, z1, z2, z3, z4⟩
    delta shiftedForm expWidth massDn densityDn densityArg
    generalize mul64Up = up
    generalize mul64Dn = dn
    generalize zivMul = imul
    generalize decay64Dn = decay
    generalize sqrt64Up = root
    generalize expPos64Up = expP
    generalize bandPSumLoop = loop
    as_aux_lemma => rfl

include ok stat in
theorem bounds : Inside.Bounds := by
  intro X hX j hs i
  by_cases h : i.val = 0
  · obtain rfl : i = 0 := Fin.ext h
    have hc := (central ok stat hX).sound (site ok.grid j)
      (Safety.exp_bound (Safety.site hs).1 le_rfl)
    rw [central_eq ok stat hX] at hc
    refine compatible ok stat hX j 0 (active := (Exterior.sample j).yu ≤ EIGHT64)
      ?_ (Inside.zero_radius _)
    delta Inside.estimate
    generalize evalBand0 = f at hc ⊢
    as_aux_lemma => exact hc
  · have hi : 1 ≤ i.val := Nat.one_le_iff_ne_zero.mpr h
    have hb := (shifted ok stat hX i hi).sound (site ok.grid j) i
      (shifted_safe ok stat hX j hs i hi)
    rw [shifted_eq ok stat hX _ i hi] at hb
    refine compatible ok stat hX j i (active := zivAbsUp
      ((site ok.grid j).yd - (c0Up i.val : ℤ), (site ok.grid j).yu - (c0Dn i.val : ℤ)) ≤
      bandCutLim i.val) ?_ ?_
    · rw [Inside.estimate, if_neg h]
      generalize evalBandPos = f at hb ⊢
      as_aux_lemma => exact hb
    · intro hr
      exact (Inside.shift_radius _ _).le.trans hr

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Interior
