import Discharge.ValueSecondMatrix.Geometry
import Discharge.ValueFirstMatrix.Certificates

/-! Lower curvature polynomials for the six interior pieces and interval
certificates covering the seven possible changes of cut. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Certificates

open Witsenhausen.Anchor Witsenhausen.Anchor.Frozen Witsenhausen.Anchor.Discharge
open CalLinksKernel CalLinksBands ValueSecondWitness ValueSecondSheetR ValueSecondPrice
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel ValueFirstMatrix.Analytic
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Certificates (derivRawGo derivRawL hornerAbsUp decay_exp_bounds)
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsCore (evalPolySN isPosIv)
open ValueSecondMatrix.Data ValueSecondMatrix.MomentsCore ValueSecondMatrix.Geometry
open Witsenhausen.Anchor.Discharge.ValueSecondMatrix.MomentsSound (large_arg_eq)

set_option maxHeartbeats 3000000
set_option maxRecDepth 8192

theorem abs_evalRawL_le_horner (num den : ℕ) (hden : 0 < den) (cs : List ℤ) {z : ℝ}
    (hz : |z| ≤ (num : ℝ) / (den : ℝ)) :
    |evalRawL cs z| ≤ (hornerAbsUp num den cs : ℝ) := by
  induction cs with
  | nil => simp [evalRawL, hornerAbsUp]
  | cons c cs ih =>
    simp only [evalRawL, hornerAbsUp]
    have hdenR : (0 : ℝ) < (den : ℝ) := Nat.cast_pos.mpr hden
    have hceil : (num : ℝ) / (den : ℝ) * (hornerAbsUp num den cs : ℝ) ≤
        (((num * hornerAbsUp num den cs + den - 1) / den : ℕ) : ℝ) := by
      have hnat : num * hornerAbsUp num den cs ≤ den * ((num * hornerAbsUp num den cs + den - 1) / den) := by
        have hd := Nat.div_add_mod (num * hornerAbsUp num den cs + den - 1) den
        have hm := Nat.mod_lt (num * hornerAbsUp num den cs + den - 1) hden
        omega
      have hR : (num : ℝ) * (hornerAbsUp num den cs : ℝ) ≤
          (den : ℝ) * (((num * hornerAbsUp num den cs + den - 1) / den : ℕ) : ℝ) := by exact_mod_cast hnat
      rw [div_mul_eq_mul_div, div_le_iff₀ hdenR]; linarith
    calc |(c : ℝ) + z * evalRawL cs z|
        ≤ |(c : ℝ)| + |z * evalRawL cs z| := abs_add_le _ _
      _ = (c.natAbs : ℝ) + |z| * |evalRawL cs z| := by
          rw [abs_mul, ← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]
      _ ≤ (c.natAbs : ℝ) + ((num : ℝ) / (den : ℝ)) * (hornerAbsUp num den cs : ℝ) := by gcongr
      _ ≤ (c.natAbs : ℝ) + (((num * hornerAbsUp num den cs + den - 1) / den : ℕ) : ℝ) := by linarith
      _ = ((c.natAbs + (num * hornerAbsUp num den cs + den - 1) / den : ℕ) : ℝ) := by push_cast; rfl

private theorem evalRawL_derivRawGo_shift (xs : List ℤ) (x : ℝ) :
    ∀ m : ℕ, evalRawL (derivRawGo (m + 1) xs) x = evalRawL xs x + evalRawL (derivRawGo m xs) x := by
  induction xs with
  | nil => intro m; simp [derivRawGo, evalRawL]
  | cons c cs ih =>
    intro m
    simp only [derivRawGo, evalRawL, Int.cast_mul, Int.cast_natCast, Nat.cast_add, Nat.cast_one]
    rw [ih (m + 1)]; push_cast; ring

theorem hasDerivAt_evalRawL (cs : List ℤ) (z : ℝ) :
    HasDerivAt (fun t => evalRawL cs t) (evalRawL (derivRawL cs) z) z := by
  induction cs with
  | nil => simp [evalRawL, derivRawL]; exact hasDerivAt_const z 0
  | cons a l ih =>
    have hsub : (fun t => evalRawL (a :: l) t) = fun t => (a : ℝ) + t * evalRawL l t := rfl
    rw [hsub]
    have hd : HasDerivAt (fun t => (a : ℝ) + t * evalRawL l t)
        (0 + (1 * evalRawL l z + z * evalRawL (derivRawL l) z)) z :=
      (hasDerivAt_const z (a : ℝ)).add ((hasDerivAt_id z).mul ih)
    refine hd.congr_deriv ?_
    unfold derivRawL
    cases l with
    | nil => simp [derivRawGo, evalRawL]
    | cons b bs =>
      simp only [derivRawGo, evalRawL, Nat.cast_one, one_mul]
      rw [evalRawL_derivRawGo_shift bs z 1]; ring

/-! ### 1. `score_lower_kLo` & `kLo_pos` (Bands 0..5) -/

private def snToZ (p : Bool × ℕ) : ℤ := if p.1 then -(p.2 : ℤ) else (p.2 : ℤ)

private def twoKLoAsSC192 (k : Fin 6) : List ℤ :=
  -- `kLoSNData k` is in `S = 2^40` units; `2 * kLo` in `SC192 = 2^192` units is `* 2^153`!
  (kLoSNData k).map fun p => snToZ p * (2 ^ 153 : ℤ)

private def subListZ : List ℤ → List ℤ → List ℤ
  | [], ys => ys.map (- ·)
  | xs, [] => xs
  | x :: xs, y :: ys => (x - y) :: subListZ xs ys

private theorem evalRawL_subListZ (xs ys : List ℤ) (z : ℝ) :
    evalRawL (subListZ xs ys) z = evalRawL xs z - evalRawL ys z := by
  induction xs generalizing ys with
  | nil =>
    induction ys with
    | nil => simp [subListZ, evalRawL]
    | cons y ys ih => simp only [subListZ, List.map_cons, evalRawL, Int.cast_neg]; rw [← subListZ, ih]; simp [evalRawL]; ring
  | cons x xs ih =>
    cases ys with
    | nil => simp [subListZ, evalRawL]
    | cons y ys => simp only [subListZ, evalRawL, Int.cast_sub]; rw [ih ys]; ring

private theorem evalRawL_twoKLo (k : Fin 6) (z : ℝ) :
    evalRawL (twoKLoAsSC192 k) z / (SC192 : ℝ) = 2 * evalPolySN (kLoSNData k) z := by
  have hgen : ∀ (l : List (Bool × ℕ)),
      evalRawL (l.map fun p => snToZ p * (2 ^ 153 : ℤ)) z / (SC192 : ℝ) = 2 * evalPolySN l z := by
    intro l; induction l with
    | nil => simp [evalRawL, evalPolySN]
    | cons hd tl ih =>
      rcases hd with ⟨sg, mg⟩
      simp only [List.map_cons, evalRawL, evalPolySN, add_div, mul_div_assoc, ih]
      have hterm : ((snToZ (sg, mg) * (2 ^ 153 : ℤ) : ℤ) : ℝ) / (SC192 : ℝ) = 2 * SN.toReal ⟨sg, mg⟩ := by
        unfold snToZ SN.toReal SC192 S
        cases sg <;> simp <;> ring
      rw [hterm]; ring
  exact hgen (kLoSNData k)

private def checkKLoCert : Bool :=
  (List.finRange 6).all fun k =>
    let dd := ddRList k.castSucc.castSucc
    let tk := twoKLoAsSC192 k
    let diff := subListZ dd tk
    let d0 : ℤ := diff.headD 0
    let errTail : ℕ := hornerAbsUp 3 20 (0 :: diff.tail)
    let lip100 : ℕ := hornerAbsUp 3 20 (derivRawL dd)
    let lipRad : ℕ := (lip100 * radUp k.val + SC64 - 1) / SC64
    let rfun2Err : ℕ := (SC192 + 10 ^ 10 - 1) / 10 ^ 10
    let lhs : ℤ := (errTail : ℤ) + (lipRad : ℤ) + (rfun2Err : ℤ)
    let rhs : ℤ := d0 + ((2 * SC192) / 25 : ℕ)
    -- Also check kLo(d) > 0 on [-0.14, 0.14]:
    let k0 : ℤ := tk.headD 0
    let kTail : ℕ := hornerAbsUp 3 20 (0 :: tk.tail)
    decide (lhs ≤ rhs && (kTail : ℤ) < k0)

set_option maxHeartbeats 10000000 in
private theorem checkKLoCert_ok : checkKLoCert = true := by decide +kernel

theorem kLo_pos (k : Fin 6) {d : ℝ} (hd : |d| ≤ 3 / 20) :
    0 < evalPolySN (kLoSNData k) d := by
  have hchk := (List.all_eq_true.mp checkKLoCert_ok) k (List.mem_finRange k)
  simp only [decide_eq_true_eq, Bool.and_eq_true] at hchk
  have hk_lt : ((hornerAbsUp 3 20 (0 :: (twoKLoAsSC192 k).tail) : ℕ) : ℝ) <
      (((twoKLoAsSC192 k).headD 0 : ℤ) : ℝ) := by exact_mod_cast hchk.2
  have hsc : (0 : ℝ) < (SC192 : ℝ) := by unfold SC192; norm_num
  have hsplit : evalRawL (twoKLoAsSC192 k) d =
      (((twoKLoAsSC192 k).headD 0 : ℤ) : ℝ) + evalRawL (0 :: (twoKLoAsSC192 k).tail) d := by
    cases h : twoKLoAsSC192 k with
    | nil => simp [evalRawL]
    | cons a as => simp [evalRawL]
  have htail := abs_evalRawL_le_horner 3 20 (by norm_num) (0 :: (twoKLoAsSC192 k).tail) hd
  have hpos : 0 < evalRawL (twoKLoAsSC192 k) d := by linarith [(abs_le.mp htail).1, hsplit, hk_lt]
  have heq := evalRawL_twoKLo k d
  linarith [div_pos hpos hsc]

theorem score_lower_kLo (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (k : Fin 6) {x u : ℝ}
    (hx : x ∈ part X.cuts large.R k.castSucc.castSucc) (hu : X.box large.R k.castSucc.castSucc x u) :
    evalPolySN (kLoSNData k) (large.curve k.castSucc.castSucc x - large.coeff k.castSucc.castSucc (0 : Fin 26)) *
      (u - large.curve k.castSucc.castSucc x) ^ 2 ≤ large.score ValueSecondWitness.t k.castSucc.castSucc x u := by
  refine score_lower_of_dd ok stat hX k.castSucc.castSucc hx fun t ht => ?_
  set c0 := large.coeff k.castSucc.castSucc (0 : Fin 26)
  set d := large.curve k.castSucc.castSucc x - c0
  set z := t - c0
  have hx_band := wider_part_subset hX k.castSucc.castSucc hx
  have harg : large.arg k.castSucc.castSucc x ∈ Icc (-(66 / 64 : ℝ)) (66 / 64) := by
    rw [large_arg_eq]
    fin_cases k <;> (
      unfold bandLE28 bandRE28 at hx_band
      unfold ValueSecondPrice.lRefE28 ValueSecondPrice.rRefE28
      unfold E28N at hx_band ⊢
      norm_num at hx_band ⊢; constructor <;> linarith [hx_band.1, hx_band.2])
  have hd14 : |d| ≤ 14 / 100 := (large_cheb_props k.castSucc.castSucc harg).2 k.isLt |>.2
  have hrad := box_curve_diff_le hX k hx hu
  have hrad_le : val64 (radUp k.val) ≤ 1 / 100 := by
    fin_cases k <;> (unfold val64 radUp SC64; norm_num)
  have hzd : |z - d| ≤ val64 (radUp k.val) := by
    have hsub : z - d = t - large.curve k.castSucc.castSucc x := by unfold z d; ring
    rw [hsub]
    have h1 : |t - large.curve k.castSucc.castSucc x| ≤ |u - large.curve k.castSucc.castSucc x| := by
      rcases le_total (large.curve k.castSucc.castSucc x) u with hle | hle
      · rw [uIcc_of_le hle] at ht
        rw [abs_of_nonneg (sub_nonneg.mpr ht.1), abs_of_nonneg (sub_nonneg.mpr hle)]; linarith [ht.2]
      · rw [uIcc_of_ge hle] at ht
        rw [abs_of_nonpos (sub_nonpos.mpr ht.2), abs_of_nonpos (sub_nonpos.mpr hle)]; linarith [ht.1]
    exact h1.trans hrad
  have hz15 : |z| ≤ 3 / 20 := by
    have htri := abs_add_le (z - d) d; rw [sub_add_cancel] at htri; linarith
  have hd15 : |d| ≤ 3 / 20 := by linarith
  have hrf2 := Rfun2_ddRList_40 ok k.castSucc.castSucc (z := z) (by linarith)
  have ht_eq : c0 + z = t := by unfold z; ring
  rw [ht_eq] at hrf2
  -- MVT on evalPowL (ddRList k.castSucc.castSucc) between z and d
  have hsc : (0 : ℝ) < (SC192 : ℝ) := by unfold SC192; norm_num
  have hsc64 : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  set dd := ddRList k.castSucc.castSucc
  have hmvt : |evalPowL dd z - evalPowL dd d| ≤
      ((hornerAbsUp 3 20 (derivRawL dd) : ℕ) : ℝ) / (SC192 : ℝ) * |z - d| := by
    refine mvt_abs_sub_le (fun s => (hasDerivAt_evalRawL dd s).div_const (SC192 : ℝ)) fun s hs => ?_
    have hs15 : |s| ≤ 3 / 20 := by
      have h1 := uIcc_subset_Icc (abs_le.mp hz15) (abs_le.mp hd15) hs
      exact abs_le.mpr h1
    rw [abs_div, abs_of_pos hsc]
    exact div_le_div_of_nonneg_right (abs_evalRawL_le_horner 3 20 (by norm_num) (derivRawL dd) hs15) hsc.le
  -- Bound evalPowL dd d - 2 * evalPolySN (kLoSNData k) d
  set diff := subListZ dd (twoKLoAsSC192 k)
  have hdiff_eq : evalPowL dd d - 2 * evalPolySN (kLoSNData k) d =
      ((diff.headD 0 : ℤ) : ℝ) / (SC192 : ℝ) + evalRawL (0 :: diff.tail) d / (SC192 : ℝ) := by
    rw [← evalRawL_twoKLo k d, evalPowL, ← sub_div, ← evalRawL_subListZ]
    have hsp : evalRawL diff d = ((diff.headD 0 : ℤ) : ℝ) + evalRawL (0 :: diff.tail) d := by
      cases diff with
      | nil => simp [evalRawL]
      | cons a as => simp [evalRawL]
    rw [hsp, add_div]
  have htail := abs_evalRawL_le_horner 3 20 (by norm_num) (0 :: diff.tail) hd15
  have hchk := (List.all_eq_true.mp checkKLoCert_ok) k (List.mem_finRange k)
  simp only [decide_eq_true_eq, Bool.and_eq_true] at hchk
  have hchkR : ((hornerAbsUp 3 20 (0 :: diff.tail) : ℕ) : ℝ) +
      (((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) : ℝ) +
      (((SC192 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℝ) ≤
      ((diff.headD 0 : ℤ) : ℝ) + (((2 * SC192) / 25 : ℕ) : ℝ) := by
    have h1 : ((hornerAbsUp 3 20 (0 :: diff.tail) : ℤ) +
        ((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) +
        ((SC192 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℤ) ≤
        diff.headD 0 + (((2 * SC192) / 25 : ℕ) : ℤ) := hchk.1
    have h2 : ((((hornerAbsUp 3 20 (0 :: diff.tail) : ℤ) +
        ((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) +
        ((SC192 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℤ) : ℝ)) ≤
        ((diff.headD 0 + (((2 * SC192) / 25 : ℕ) : ℤ) : ℤ) : ℝ) := by exact_mod_cast h1
    push_cast at h2; exact h2
  have hlip_le : ((hornerAbsUp 3 20 (derivRawL dd) : ℕ) : ℝ) / (SC192 : ℝ) * val64 (radUp k.val) ≤
      (((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) : ℝ) / (SC192 : ℝ) := by
    unfold val64
    have hnat : hornerAbsUp 3 20 (derivRawL dd) * radUp k.val ≤
        SC64 * ((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64) := by
      have hsc_pos : 0 < SC64 := by unfold SC64; norm_num
      have hd := Nat.div_add_mod (hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) SC64
      have hm := Nat.mod_lt (hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) hsc_pos
      omega
    have hR : ((hornerAbsUp 3 20 (derivRawL dd) : ℕ) : ℝ) * (radUp k.val : ℝ) ≤
        (SC64 : ℝ) * (((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) : ℝ) := by
      exact_mod_cast hnat
    rw [div_mul_div_comm, div_le_div_iff₀ (mul_pos hsc hsc64) hsc]
    nlinarith [hsc]
  have hmvt2 : |evalPowL dd z - evalPowL dd d| ≤
      (((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) : ℝ) / (SC192 : ℝ) :=
    (hmvt.trans (mul_le_mul_of_nonneg_left hzd (by positivity))).trans hlip_le
  have h1e10 : (1e-10 : ℝ) ≤ (((SC192 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℝ) / (SC192 : ℝ) := by
    have hnat : SC192 ≤ 10 ^ 10 * ((SC192 + 10 ^ 10 - 1) / 10 ^ 10) := by
      have h10p : 0 < 10 ^ 10 := by norm_num
      have hd := Nat.div_add_mod (SC192 + 10 ^ 10 - 1) (10 ^ 10)
      have hm := Nat.mod_lt (SC192 + 10 ^ 10 - 1) h10p
      omega
    have hR : (SC192 : ℝ) ≤ (10 : ℝ) ^ 10 * (((SC192 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℝ) := by exact_mod_cast hnat
    rw [le_div_iff₀ hsc]; linarith
  have h2_25 : (((2 * SC192) / 25 : ℕ) : ℝ) / (SC192 : ℝ) ≤ 2 / 25 := by
    have hnat : 25 * ((2 * SC192) / 25) ≤ 2 * SC192 := Nat.mul_div_le _ _
    have hR : (25 : ℝ) * (((2 * SC192) / 25 : ℕ) : ℝ) ≤ 2 * (SC192 : ℝ) := by exact_mod_cast hnat
    rw [div_le_iff₀ hsc]; linarith
  have hchk_div := div_le_div_of_nonneg_right hchkR hsc.le
  simp only [add_div] at hchk_div
  have htail_div : |evalRawL (0 :: diff.tail) d / (SC192 : ℝ)| ≤
      ((hornerAbsUp 3 20 (0 :: diff.tail) : ℕ) : ℝ) / (SC192 : ℝ) := by
    rw [abs_div, abs_of_pos hsc]; exact div_le_div_of_nonneg_right htail hsc.le
  linarith [(abs_le.mp hrf2).1, (abs_le.mp hmvt2).1, (abs_le.mp htail_div).1, hdiff_eq, hchk_div, h1e10, h2_25]

/-! ### 2. `w0SqrtUp`, `wRem`, `invFactPairs` Data Bounds -/

private def checkAuxData : Bool :=
  let okSqrt := (List.finRange 6).all fun bi =>
    let w0Hi := ((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi
    !w0Hi.isNeg && w0Hi.mag * SC64 ≤ w0SqrtUp bi.val * w0SqrtUp bi.val
  let okRem := (List.finRange 6).all fun bi =>
    let w0Hi := ((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi.mag
    (List.finRange 5).all fun r =>
      let rem := (wRem bi.val).getD r.val 0
      -- Need: 2 * (14/100)^r / 10^9 * (w0Hi / SC64) ≤ rem / SC64
      2 * (14 ^ r.val) * w0Hi ≤ rem * (10 ^ 9 * (100 ^ r.val))
  let okFact := (List.finRange 23).all fun m =>
    let (fd, fu) := invFactPairs.getD m.val (0, 0)
    let f := Nat.factorial m.val
    fd * f ≤ SC64 && SC64 ≤ fu * f
  okSqrt && okRem && okFact

private theorem checkAuxData_ok : checkAuxData = true := by decide +kernel

theorem w0SqrtUp_spec (bi : Fin 6) :
    Real.sqrt (((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi.toReal) ≤ val64 (w0SqrtUp bi.val) := by
  have hall := checkAuxData_ok
  unfold checkAuxData at hall
  simp only [Bool.and_eq_true] at hall
  have h := (List.all_eq_true.mp hall.1.1) bi (List.mem_finRange bi)
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have hneg : ((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi.isNeg = false := by
    revert h; cases ((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi.isNeg <;> simp
  simp only [SNat.toReal, hneg, Bool.false_eq_true, ↓reduceIte, val64]
  rw [Real.sqrt_le_iff]
  have hsc : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  refine ⟨div_nonneg (Nat.cast_nonneg _) hsc.le, ?_⟩
  have hR : (((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi.mag : ℝ) * (SC64 : ℝ) ≤
      (w0SqrtUp bi.val : ℝ) * (w0SqrtUp bi.val : ℝ) := by exact_mod_cast h.2
  rw [div_pow, div_le_div_iff₀ hsc (sq_pos_of_pos hsc)]; nlinarith

theorem wRem_spec (bi : Fin 6) (r : Fin 5) :
    (2 * ((14 / 100 : ℝ) ^ r.val) / 10 ^ 9) *
      (((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi.mag : ℝ) / (SC64 : ℝ) ≤
      val64 ((wRem bi.val).getD r.val 0) := by
  have hall := checkAuxData_ok
  unfold checkAuxData at hall
  simp only [Bool.and_eq_true] at hall
  have h2 := (List.all_eq_true.mp ((List.all_eq_true.mp hall.1.2) bi (List.mem_finRange bi))) r (List.mem_finRange r)
  simp only [decide_eq_true_eq] at h2
  have hR : (2 : ℝ) * (14 : ℝ) ^ r.val * (((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi.mag : ℝ) ≤
      (((wRem bi.val).getD r.val 0 : ℕ) : ℝ) * ((10 : ℝ) ^ 9 * (100 : ℝ) ^ r.val) := by exact_mod_cast h2
  unfold val64
  have hsc : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  have hden : (0 : ℝ) < (10 : ℝ) ^ 9 * (100 : ℝ) ^ r.val := by positivity
  rw [div_pow, show (2 * ((14 : ℝ) ^ r.val / (100 : ℝ) ^ r.val) / 10 ^ 9) *
      (((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi.mag : ℝ) / (SC64 : ℝ) =
      (2 * (14 : ℝ) ^ r.val * (((wOutZ bi.val).headD ⟨SNat.zero, SNat.zero⟩).hi.mag : ℝ)) /
        ((10 : ℝ) ^ 9 * (100 : ℝ) ^ r.val * (SC64 : ℝ)) by ring]
  rw [div_le_div_iff₀ (mul_pos hden hsc) hsc]; nlinarith [hsc]

theorem invFactPairs_spec (m : Fin 23) :
    let (fd, fu) := invFactPairs.getD m.val (0, 0)
    val64 fd ≤ 1 / (Nat.factorial m.val : ℝ) ∧ 1 / (Nat.factorial m.val : ℝ) ≤ val64 fu := by
  have hall := checkAuxData_ok
  unfold checkAuxData at hall
  simp only [Bool.and_eq_true] at hall
  have h := (List.all_eq_true.mp hall.2) m (List.mem_finRange m)
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  rcases hpair : invFactPairs.getD m.val (0, 0) with ⟨fd, fu⟩
  rw [hpair] at h
  dsimp only
  have hsc : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  have hf : (0 : ℝ) < (Nat.factorial m.val : ℝ) := Nat.cast_pos.mpr (Nat.factorial_pos _)
  unfold val64
  constructor
  · have hR : (fd : ℝ) * (Nat.factorial m.val : ℝ) ≤ (SC64 : ℝ) := by exact_mod_cast h.1
    rw [div_le_div_iff₀ hsc hf]; linarith
  · have hR : (SC64 : ℝ) ≤ (fu : ℝ) * (Nat.factorial m.val : ℝ) := by exact_mod_cast h.2
    rw [div_le_div_iff₀ hf hsc]; linarith


def cutLoE28 : Fin 7 → ℤ
    | ⟨0, _⟩ => 32946245235182830000000000000
    | ⟨1, _⟩ => 99636102054499270000000000000
    | ⟨2, _⟩ => 168723170208056440000000000000
    | ⟨3, _⟩ => 241688411390962520000000000000
    | ⟨4, _⟩ => 319720571922356280000000000000
    | ⟨5, _⟩ => 403688400000000000000000000000
    | ⟨6, _⟩ => 493530000000000000000000000000

def cutHiE28 : Fin 7 → ℤ
    | ⟨0, _⟩ => 32946247235182830000000000000
    | ⟨1, _⟩ => 99636104054499270000000000000
    | ⟨2, _⟩ => 168723172208056440000000000000
    | ⟨3, _⟩ => 241688413390962520000000000000
    | ⟨4, _⟩ => 319721371922356280000000000000
    | ⟨5, _⟩ => 403744900000000000000000000000
    | ⟨6, _⟩ => 495340000000000000000000000000

private def rootNum : Fin 7 → ℕ
    | ⟨0, _⟩ => 198637
    | ⟨1, _⟩ => 487513
    | ⟨2, _⟩ => 319035
    | ⟨3, _⟩ => 657982
    | ⟨4, _⟩ => 54505
    | ⟨5, _⟩ => 24605000
    | ⟨6, _⟩ => 81000000000

private def rootDen : Fin 7 → ℕ
    | ⟨0, _⟩ => 100000
    | ⟨1, _⟩ => 100000
    | ⟨2, _⟩ => 10000
    | ⟨3, _⟩ => 1000
    | ⟨4, _⟩ => 1
    | ⟨5, _⟩ => 1
    | ⟨6, _⟩ => 1

private theorem root_eq_rat (ci : Fin 7) : root ci = (rootNum ci : ℝ) / (rootDen ci : ℝ) := by
  fin_cases ci <;> norm_num [root, rootNum, rootDen, Matrix.cons_val]

def chebBoxCheck (bi : Fin 8) (xLoE xHiE : ℤ) (lo64 hi64 : ℕ) : Bool :=
  let lR := ValueSecondPrice.lRefE28 bi
  let rR := ValueSecondPrice.rRefE28 bi
  let denR := intDiv28Iv (rR - lR)
  let uLo := (intDiv28Iv (2 * xLoE - lR - rR)).divPos denR
  let uHi := (intDiv28Iv (2 * xHiE - lR - rR)).divPos denR
  let cAll := largeCoeffIv bi
  let rLo := chebEvalIv 26 cAll uLo
  let rHi := chebEvalIv 26 cAll uHi
  isPosIv denR && !rLo.lo.neg && !rHi.hi.neg &&
  decide (lo64 ≤ rLo.lo.mag <<< 24) && decide (rHi.hi.mag <<< 24 ≤ hi64)

theorem chebBoxCheck_sound {bi : Fin 8} {xLoE xHiE : ℤ} {lo64 hi64 : ℕ}
    (hchk : chebBoxCheck bi xLoE xHiE lo64 hi64 = true)
    (hle : xLoE ≤ xHiE)
    (hsubL : bandLE28 bi ≤ xLoE) (hsubR : xHiE ≤ bandRE28 bi)
    {x : ℝ} (hx : x ∈ Icc ((xLoE : ℝ) / (E28N : ℝ)) ((xHiE : ℝ) / (E28N : ℝ))) :
    val64 lo64 ≤ large.curve bi x ∧ large.curve bi x ≤ val64 hi64 := by
  unfold chebBoxCheck at hchk
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hchk
  obtain ⟨⟨⟨⟨hdenPos, hrLoPos⟩, hrHiPos⟩, hloLe⟩, hhiLe⟩ := hchk
  have hE28 : (E28N : ℝ) = (10 : ℝ) ^ 28 := by norm_num [E28N]
  have hsub : Icc ((xLoE : ℝ) / (E28N : ℝ)) ((xHiE : ℝ) / (E28N : ℝ)) ⊆
      Icc ((bandLE28 bi : ℝ) / (E28N : ℝ)) ((bandRE28 bi : ℝ) / (E28N : ℝ)) := by
    intro t ht
    have hE : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
    exact ⟨(div_le_div_of_nonneg_right (by exact_mod_cast hsubL) hE.le).trans ht.1,
           ht.2.trans (div_le_div_of_nonneg_right (by exact_mod_cast hsubR) hE.le)⟩
  have hmono := large_curve_strictMono_band bi
  have hlo_in : (xLoE : ℝ) / (E28N : ℝ) ∈ Icc ((bandLE28 bi : ℝ) / (E28N : ℝ)) ((bandRE28 bi : ℝ) / (E28N : ℝ)) :=
    hsub ⟨le_rfl, div_le_div_of_nonneg_right (by exact_mod_cast hle) (by norm_num [E28N])⟩
  have hhi_in : (xHiE : ℝ) / (E28N : ℝ) ∈ Icc ((bandLE28 bi : ℝ) / (E28N : ℝ)) ((bandRE28 bi : ℝ) / (E28N : ℝ)) :=
    hsub ⟨div_le_div_of_nonneg_right (by exact_mod_cast hle) (by norm_num [E28N]), le_rfl⟩
  have hcle : large.curve bi ((xLoE : ℝ) / (E28N : ℝ)) ≤ large.curve bi x :=
    hmono.monotoneOn hlo_in (hsub hx) hx.1
  have hchi : large.curve bi x ≤ large.curve bi ((xHiE : ℝ) / (E28N : ℝ)) :=
    hmono.monotoneOn (hsub hx) hhi_in hx.2
  -- Evaluate large.arg at endpoints
  set lR := ValueSecondPrice.lRefE28 bi
  set rR := ValueSecondPrice.rRefE28 bi
  have harg_eq (xE : ℤ) : large.arg bi ((xE : ℝ) / (E28N : ℝ)) =
      ((2 * xE - lR - rR : ℤ) : ℝ) / 10 ^ 28 / (((rR - lR : ℤ) : ℝ) / 10 ^ 28) := by
    rw [large_arg_eq, hE28]; push_cast
    have h10 : ((10 : ℝ) ^ 28) ≠ 0 := by positivity
    have hden0 : (rR : ℝ) - (lR : ℝ) ≠ 0 := by
      unfold lR rR; fin_cases bi <;> norm_num [ValueSecondPrice.lRefE28, ValueSecondPrice.rRefE28]
    change 2 * ((xE : ℝ) / 10 ^ 28 - (lR : ℝ) / 10 ^ 28) / (((rR : ℝ) - (lR : ℝ)) / 10 ^ 28) - 1 = _
    field_simp [h10, hden0]; ring
  have huLo_has : ((intDiv28Iv (2 * xLoE - lR - rR)).divPos (intDiv28Iv (rR - lR))).Has
      (large.arg bi ((xLoE : ℝ) / (E28N : ℝ))) := by
    rw [harg_eq]; exact (intDiv28Iv_sound _).divPos (intDiv28Iv_sound _) hdenPos
  have huHi_has : ((intDiv28Iv (2 * xHiE - lR - rR)).divPos (intDiv28Iv (rR - lR))).Has
      (large.arg bi ((xHiE : ℝ) / (E28N : ℝ))) := by
    rw [harg_eq]; exact (intDiv28Iv_sound _).divPos (intDiv28Iv_sound _) hdenPos
  have hrLo_has := chebEvalIv_sound (N := 26) (by decide) (largeCoeffIv_sound bi) huLo_has
  have hrHi_has := chebEvalIv_sound (N := 26) (by decide) (largeCoeffIv_sound bi) huHi_has
  have hsh_eq (m : ℕ) : ((m <<< 24 : ℕ) : ℝ) / (SC64 : ℝ) = (m : ℝ) / (S : ℝ) := by
    rw [Nat.shiftLeft_eq]; unfold SC64 S; push_cast; ring
  constructor
  · have hneg : (chebEvalIv 26 (largeCoeffIv bi) ((intDiv28Iv (2 * xLoE - lR - rR)).divPos (intDiv28Iv (rR - lR)))).lo.neg = false := by
      revert hrLoPos; cases (chebEvalIv 26 (largeCoeffIv bi) _).lo.neg <;> simp
    have h1 : val64 lo64 ≤ (chebEvalIv 26 (largeCoeffIv bi) ((intDiv28Iv (2 * xLoE - lR - rR)).divPos (intDiv28Iv (rR - lR)))).lo.toReal := by
      simp only [SN.toReal, hneg, Bool.false_eq_true, ↓reduceIte, val64, ← hsh_eq]
      exact div_le_div_of_nonneg_right (by exact_mod_cast hloLe) (by unfold SC64; norm_num)
    exact (h1.trans hrLo_has.1).trans hcle
  · have hneg : (chebEvalIv 26 (largeCoeffIv bi) ((intDiv28Iv (2 * xHiE - lR - rR)).divPos (intDiv28Iv (rR - lR)))).hi.neg = false := by
      revert hrHiPos; cases (chebEvalIv 26 (largeCoeffIv bi) _).hi.neg <;> simp
    have h1 : (chebEvalIv 26 (largeCoeffIv bi) ((intDiv28Iv (2 * xHiE - lR - rR)).divPos (intDiv28Iv (rR - lR)))).hi.toReal ≤ val64 hi64 := by
      simp only [SN.toReal, hneg, Bool.false_eq_true, ↓reduceIte, val64, ← hsh_eq]
      exact div_le_div_of_nonneg_right (by exact_mod_cast hhiLe) (by unfold SC64; norm_num)
    exact (hchi.trans hrHi_has.2).trans h1

private def dummyCutBox : CutBox := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩

private def checkCutBoxes : Bool :=
  (List.finRange 7).all fun ci =>
    let cb := cutBoxes.getD ci.val dummyCutBox
    let xLo := cutLoE28 ci
    let xHi := cutHiE28 ci
    let okA := chebBoxCheck ci.castSucc xLo xHi cb.al cb.ah
    let okB := chebBoxCheck ci.succ xLo xHi cb.bl cb.bh
    let okMid := decide (2 * cb.amD ≤ cb.al + cb.ah && cb.al + cb.ah ≤ 2 * cb.amU &&
                         cb.ah ≤ cb.al + 2 * cb.ar && cb.al ≤ cb.ah &&
                         2 * cb.bmD ≤ cb.bl + cb.bh && cb.bl + cb.bh ≤ 2 * cb.bmU &&
                         cb.bh ≤ cb.bl + 2 * cb.br && cb.bl ≤ cb.bh)
    let dec := ScalarIntegrals.Fixed.decay cb.sCut 2000
    let okRinv := decide (10 ^ 21 ≤ dec &&
                          SC64 * ScalarIntegrals.Fixed.scale * rootDen ci ≤
                            cb.rinvSc * rootNum ci * (dec - 10 ^ 21))
    okA && okB && okMid && okRinv

set_option maxHeartbeats 10000000 in
private theorem checkCutBoxes_ok : checkCutBoxes = true := by decide +kernel

theorem cutBoxes_spec {X : Layout 7} (hX : wider.accepts X) (ci : Fin 7) :
    let cb := cutBoxes.getD ci.val dummyCutBox
    (∀ x ∈ [[large.cuts ci, X.cuts ci]],
      val64 cb.al ≤ large.curve ci.castSucc x ∧ large.curve ci.castSucc x ≤ val64 cb.ah ∧
      val64 cb.bl ≤ large.curve ci.succ x ∧ large.curve ci.succ x ≤ val64 cb.bh) ∧
    val64 cb.amD ≤ (val64 cb.al + val64 cb.ah) / 2 ∧
    (val64 cb.al + val64 cb.ah) / 2 ≤ val64 cb.amU ∧
    (val64 cb.ah - val64 cb.al) / 2 ≤ val64 cb.ar ∧
    val64 cb.al ≤ val64 cb.ah ∧
    val64 cb.bmD ≤ (val64 cb.bl + val64 cb.bh) / 2 ∧
    (val64 cb.bl + val64 cb.bh) / 2 ≤ val64 cb.bmU ∧
    (val64 cb.bh - val64 cb.bl) / 2 ≤ val64 cb.br ∧
    val64 cb.bl ≤ val64 cb.bh ∧
    Real.exp ((cb.sCut : ℝ) / 2000) / root ci ≤ val64 cb.rinvSc := by
  intro cb
  have hchk := (List.all_eq_true.mp checkCutBoxes_ok) ci (List.mem_finRange ci)
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hchk
  obtain ⟨⟨⟨hokA, hokB⟩, hokMid⟩, hdecGe, hrinvNat⟩ := hchk
  have hx_in_box : ∀ x ∈ [[large.cuts ci, X.cuts ci]],
      x ∈ Icc ((cutLoE28 ci : ℝ) / (E28N : ℝ)) ((cutHiE28 ci : ℝ) / (E28N : ℝ)) := by
    intro x hx
    have hsm : large.cuts ci ∈ Icc ((cutLoE28 ci : ℝ) / (E28N : ℝ)) ((cutHiE28 ci : ℝ) / (E28N : ℝ)) := by
      fin_cases ci <;>
        (simp only [large, cutLoE28, cutHiE28, E28N, knots, Matrix.cons_val]; norm_num)
    have hXc : X.cuts ci ∈ Icc ((cutLoE28 ci : ℝ) / (E28N : ℝ)) ((cutHiE28 ci : ℝ) / (E28N : ℝ)) := by
      rcases ci with ⟨cv, hcv⟩; interval_cases cv
      · have h : X.cuts ⟨0, hcv⟩ ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
        simp only [cutLoE28, cutHiE28, E28N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨1, hcv⟩ ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
        simp only [cutLoE28, cutHiE28, E28N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨2, hcv⟩ ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
        simp only [cutLoE28, cutHiE28, E28N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨3, hcv⟩ ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
        simp only [cutLoE28, cutHiE28, E28N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨4, hcv⟩ ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
        simp only [cutLoE28, cutHiE28, E28N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨5, hcv⟩ ∈ Icc (40.36884 : ℝ) 40.37449 := hX.1 5
        simp only [cutLoE28, cutHiE28, E28N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨6, hcv⟩ ∈ Icc (49.353 : ℝ) 49.534 := hX.1 6
        simp only [cutLoE28, cutHiE28, E28N]; norm_num at h ⊢; exact h
    exact uIcc_subset_Icc hsm hXc hx
  have hle : cutLoE28 ci ≤ cutHiE28 ci := by fin_cases ci <;> decide
  have hsubA1 : bandLE28 ci.castSucc ≤ cutLoE28 ci := by fin_cases ci <;> decide
  have hsubA2 : cutHiE28 ci ≤ bandRE28 ci.castSucc := by fin_cases ci <;> decide
  have hsubB1 : bandLE28 ci.succ ≤ cutLoE28 ci := by fin_cases ci <;> decide
  have hsubB2 : cutHiE28 ci ≤ bandRE28 ci.succ := by fin_cases ci <;> decide
  have hsc : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  have h2sc : (0 : ℝ) < (SC64 : ℝ) * 2 := by linarith
  refine ⟨fun x hx => ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have hxb := hx_in_box x hx
    have hA := chebBoxCheck_sound hokA hle hsubA1 hsubA2 hxb
    have hB := chebBoxCheck_sound hokB hle hsubB1 hsubB2 hxb
    exact ⟨hA.1, hA.2, hB.1, hB.2⟩
  · unfold val64; have h : (2 * cb.amD : ℝ) ≤ (cb.al : ℝ) + (cb.ah : ℝ) := by exact_mod_cast hokMid.1.1.1.1.1.1.1
    rw [← add_div, div_div, div_le_div_iff₀ hsc h2sc]; have := mul_le_mul_of_nonneg_right h hsc.le; linarith
  · unfold val64; have h : (cb.al : ℝ) + (cb.ah : ℝ) ≤ (2 * cb.amU : ℝ) := by exact_mod_cast hokMid.1.1.1.1.1.1.2
    rw [← add_div, div_div, div_le_div_iff₀ h2sc hsc]; have := mul_le_mul_of_nonneg_right h hsc.le; linarith
  · unfold val64; have h : (cb.ah : ℝ) ≤ (cb.al : ℝ) + 2 * (cb.ar : ℝ) := by exact_mod_cast hokMid.1.1.1.1.1.2
    rw [← sub_div, div_div, div_le_div_iff₀ h2sc hsc]; have := mul_le_mul_of_nonneg_right h hsc.le; linarith
  · unfold val64; exact div_le_div_of_nonneg_right (by exact_mod_cast hokMid.1.1.1.1.2) hsc.le
  · unfold val64; have h : (2 * cb.bmD : ℝ) ≤ (cb.bl : ℝ) + (cb.bh : ℝ) := by exact_mod_cast hokMid.1.1.1.2
    rw [← add_div, div_div, div_le_div_iff₀ hsc h2sc]; have := mul_le_mul_of_nonneg_right h hsc.le; linarith
  · unfold val64; have h : (cb.bl : ℝ) + (cb.bh : ℝ) ≤ (2 * cb.bmU : ℝ) := by exact_mod_cast hokMid.1.1.2
    rw [← add_div, div_div, div_le_div_iff₀ h2sc hsc]; have := mul_le_mul_of_nonneg_right h hsc.le; linarith
  · unfold val64; have h : (cb.bh : ℝ) ≤ (cb.bl : ℝ) + 2 * (cb.br : ℝ) := by exact_mod_cast hokMid.1.2
    rw [← sub_div, div_div, div_le_div_iff₀ h2sc hsc]; have := mul_le_mul_of_nonneg_right h hsc.le; linarith
  · unfold val64; exact div_le_div_of_nonneg_right (by exact_mod_cast hokMid.2) hsc.le
  · -- exp(sCut / 2000) / root ci ≤ val64 cb.rinvSc
    have hexp := (decay_exp_bounds (a := cb.sCut) (b := 2000) (by norm_num) hdecGe).1
    have hscS : (0 : ℝ) < (ScalarIntegrals.Fixed.scale : ℝ) := ScalarIntegrals.Fixed.sreal
    have hrd_pos : (0 : ℝ) < (rootDen ci : ℝ) := by fin_cases ci <;> norm_num [rootDen]
    have hrn_pos : (0 : ℝ) < (rootNum ci : ℝ) := by fin_cases ci <;> norm_num [rootNum]
    have hR : (SC64 : ℝ) * (ScalarIntegrals.Fixed.scale : ℝ) * (rootDen ci : ℝ) ≤
        (cb.rinvSc : ℝ) * (rootNum ci : ℝ) * ((ScalarIntegrals.Fixed.decay cb.sCut 2000 - 10 ^ 21 : ℕ) : ℝ) := by
      exact_mod_cast hrinvNat
    have he_inv : Real.exp ((cb.sCut : ℝ) / 2000) = (Real.exp (-((cb.sCut : ℝ) / 2000)))⁻¹ := by
      rw [Real.exp_neg, inv_inv]
    rw [he_inv, root_eq_rat, val64, div_le_div_iff₀ (div_pos hrn_pos hrd_pos) hsc]
    set scR : ℝ := (SC64 : ℝ)
    set scS : ℝ := (ScalarIntegrals.Fixed.scale : ℝ)
    set decR : ℝ := ((ScalarIntegrals.Fixed.decay cb.sCut 2000 - 10 ^ 21 : ℕ) : ℝ)
    have hpos_d : 0 < decR := by
      have hpos_l : 0 < scR * scS * (rootDen ci : ℝ) := mul_pos (mul_pos hsc hscS) hrd_pos
      have hnn : 0 ≤ (cb.rinvSc : ℝ) * (rootNum ci : ℝ) := mul_nonneg (Nat.cast_nonneg _) hrn_pos.le
      by_contra hle; push_neg at hle
      have : (cb.rinvSc : ℝ) * (rootNum ci : ℝ) * decR ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hnn hle
      linarith
    have h1 : (Real.exp (-((cb.sCut : ℝ) / 2000)))⁻¹ ≤ scS / decR := by
      rw [inv_le_comm₀ (Real.exp_pos _) (div_pos hscS hpos_d), inv_div]
      exact hexp
    calc (Real.exp (-((cb.sCut : ℝ) / 2000)))⁻¹ * scR
        ≤ (scS / decR) * scR := mul_le_mul_of_nonneg_right h1 hsc.le
      _ ≤ (cb.rinvSc : ℝ) * ((rootNum ci : ℝ) / (rootDen ci : ℝ)) := by
          rw [div_mul_eq_mul_div, mul_div_assoc', div_le_div_iff₀ hpos_d hrd_pos]
          linarith [show scS * scR * (rootDen ci : ℝ) = scR * scS * (rootDen ci : ℝ) by ring]

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Certificates
