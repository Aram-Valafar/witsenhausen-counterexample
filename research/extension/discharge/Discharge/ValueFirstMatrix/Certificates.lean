import Discharge.ValueFirstMatrix.Geometry

/-! Exact certified inequalities for `ValueCells.first.matrix`:
1. `score_lower_kLo` & `kLo_pos` (bands 0..5, using `ValueFirstPrice.ddRList` + `score_lower_of_dd`).
2. `w0SqrtUp`, `wRem`, `invFactPairs` elementary data bounds.
3. `cutBoxes_spec` (all 6 cut boxes + `rinvSc` exponential bounds).
4. Band 6 constants (`MOST_T_SC_UP`, `LEAST_T_SC_DN`, `KEEP_DN`, `LEAST_KEEP_SC_DN`, `MOST_T_SQRT_UP`,
   `OUTER_ALL_LO_DN`, `OUTER_ALL_HI_UP`) and `outerParts_spec` (16 × 28 quadratic outer grid). -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Certificates

open Witsenhausen.Anchor Witsenhausen.Anchor.Frozen
open Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.CalLinksKernel
open Witsenhausen.Anchor.Discharge.CalLinksBands
open Witsenhausen.Anchor.Discharge.ValueFirstWitness
open Witsenhausen.Anchor.Discharge.ValueFirstSheetR
open Witsenhausen.Anchor.Discharge.ValueFirstPrice
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Data
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Analytic
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsCore
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Geometry

/-! ### 0. Shared Exponential & Polynomial Helpers -/

private theorem scale_le_155 : (ScalarIntegrals.Fixed.scale : ℝ) ≤ (10 : ℝ) ^ 155 := by
  have h : ScalarIntegrals.Fixed.scale ≤ 10 ^ 155 := by decide +kernel
  exact_mod_cast h

/-- Certified bounds on `Real.exp (-a / b)` from `ScalarIntegrals.Fixed.decay a b`. -/
theorem decay_exp_bounds {a b : ℕ} (hb : 0 < b)
    (hdec : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay a b) :
    ((ScalarIntegrals.Fixed.decay a b - 10 ^ 21 : ℕ) : ℝ) / (ScalarIntegrals.Fixed.scale : ℝ) ≤
      Real.exp (-((a : ℝ) / (b : ℝ))) ∧
    Real.exp (-((a : ℝ) / (b : ℝ))) ≤
      ((ScalarIntegrals.Fixed.decay a b + 10 ^ 21 : ℕ) : ℝ) / (ScalarIntegrals.Fixed.scale : ℝ) := by
  have h := (ScalarIntegrals.Fixed.decay_spec a hb).2
  rw [ScalarIntegrals.Fixed.value] at h
  have hsc : (0 : ℝ) < (ScalarIntegrals.Fixed.scale : ℝ) := ScalarIntegrals.Fixed.sreal
  have h134 : (1e-134 : ℝ) ≤ (10 : ℝ) ^ 21 / (ScalarIntegrals.Fixed.scale : ℝ) := by
    rw [le_div_iff₀ hsc]; linarith [scale_le_155]
  constructor
  · rw [Nat.cast_sub hdec]; push_cast; rw [sub_div]; linarith [(abs_le.mp h).2]
  · push_cast; rw [add_div]; linarith [(abs_le.mp h).1]

/-- Pure-`Nat` Horner upper bound on `|evalRawL cs z|` for `|z| ≤ num / den`. -/
def hornerAbsUp (num den : ℕ) : List ℤ → ℕ
  | [] => 0
  | c :: cs => c.natAbs + (num * hornerAbsUp num den cs + den - 1) / den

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

def derivRawGo (m : ℕ) : List ℤ → List ℤ
  | [] => []
  | c :: cs => ((m : ℤ) * c) :: derivRawGo (m + 1) cs

def derivRawL : List ℤ → List ℤ
  | [] => []
  | _ :: cs => derivRawGo 1 cs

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

private def twoKLoAsSC100 (k : Fin 6) : List ℤ :=
  -- `kLoSNData k` is in `S = 2^40` units; `2 * kLo` in `SC100 = 2^100` units is `* 2^61`!
  (kLoSNData k).map fun p => snToZ p * (2 ^ 61 : ℤ)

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
    evalRawL (twoKLoAsSC100 k) z / (SC100 : ℝ) = 2 * evalPolySN (kLoSNData k) z := by
  have hgen : ∀ (l : List (Bool × ℕ)),
      evalRawL (l.map fun p => snToZ p * (2 ^ 61 : ℤ)) z / (SC100 : ℝ) = 2 * evalPolySN l z := by
    intro l; induction l with
    | nil => simp [evalRawL, evalPolySN]
    | cons hd tl ih =>
      rcases hd with ⟨sg, mg⟩
      simp only [List.map_cons, evalRawL, evalPolySN, add_div, mul_div_assoc, ih]
      have hterm : ((snToZ (sg, mg) * (2 ^ 61 : ℤ) : ℤ) : ℝ) / (SC100 : ℝ) = 2 * SN.toReal ⟨sg, mg⟩ := by
        unfold snToZ SN.toReal SC100 S
        cases sg <;> simp <;> ring
      rw [hterm]; ring
  exact hgen (kLoSNData k)

private def checkKLoCert : Bool :=
  (List.finRange 6).all fun k =>
    let dd := ddRList k.castSucc
    let tk := twoKLoAsSC100 k
    let diff := subListZ dd tk
    let d0 : ℤ := diff.headD 0
    let errTail : ℕ := hornerAbsUp 3 20 (0 :: diff.tail)
    let lip100 : ℕ := hornerAbsUp 3 20 (derivRawL dd)
    let lipRad : ℕ := (lip100 * radUp k.val + SC64 - 1) / SC64
    let rfun2Err : ℕ := (SC100 + 10 ^ 10 - 1) / 10 ^ 10
    let lhs : ℤ := (errTail : ℤ) + (lipRad : ℤ) + (rfun2Err : ℤ)
    let rhs : ℤ := d0 + ((2 * SC100) / 25 : ℕ)
    -- Also check kLo(d) > 0 on [-0.14, 0.14]:
    let k0 : ℤ := tk.headD 0
    let kTail : ℕ := hornerAbsUp 3 20 (0 :: tk.tail)
    decide (lhs ≤ rhs && (kTail : ℤ) < k0)

set_option maxHeartbeats 2000000 in
private theorem checkKLoCert_ok : checkKLoCert = true := by decide +kernel

theorem kLo_pos (k : Fin 6) {d : ℝ} (hd : |d| ≤ 3 / 20) :
    0 < evalPolySN (kLoSNData k) d := by
  have hchk := (List.all_eq_true.mp checkKLoCert_ok) k (List.mem_finRange k)
  simp only [decide_eq_true_eq, Bool.and_eq_true] at hchk
  have hk_lt : ((hornerAbsUp 3 20 (0 :: (twoKLoAsSC100 k).tail) : ℕ) : ℝ) <
      (((twoKLoAsSC100 k).headD 0 : ℤ) : ℝ) := by exact_mod_cast hchk.2
  have hsc : (0 : ℝ) < (SC100 : ℝ) := by unfold SC100; norm_num
  have hsplit : evalRawL (twoKLoAsSC100 k) d =
      (((twoKLoAsSC100 k).headD 0 : ℤ) : ℝ) + evalRawL (0 :: (twoKLoAsSC100 k).tail) d := by
    cases h : twoKLoAsSC100 k with
    | nil => simp [evalRawL]
    | cons a as => simp [evalRawL]
  have htail := abs_evalRawL_le_horner 3 20 (by norm_num) (0 :: (twoKLoAsSC100 k).tail) hd
  have hpos : 0 < evalRawL (twoKLoAsSC100 k) d := by linarith [(abs_le.mp htail).1, hsplit, hk_lt]
  have heq := evalRawL_twoKLo k d
  linarith [div_pos hpos hsc]

theorem score_lower_kLo {X : Layout 6} (hX : narrow.accepts X) (k : Fin 6) {x u : ℝ}
    (hx : x ∈ part X.cuts small.R k.castSucc) (hu : X.box small.R k.castSucc x u) :
    evalPolySN (kLoSNData k) (small.curve k.castSucc x - small.coeff k.castSucc (0 : Fin 16)) *
      (u - small.curve k.castSucc x) ^ 2 ≤ small.score r k.castSucc x u := by
  refine score_lower_of_dd hX k.castSucc hx fun t ht => ?_
  set c0 := small.coeff k.castSucc (0 : Fin 16)
  set d := small.curve k.castSucc x - c0
  set z := t - c0
  have hx_band := narrow_part_subset hX k.castSucc hx
  have harg : small.arg k.castSucc x ∈ Icc (-(65 / 64 : ℝ)) (65 / 64) := by
    rw [small_arg_eq]
    fin_cases k <;> (
      unfold bandLE15 bandRE15 at hx_band
      unfold ValueFirstPrice.lRefE15 ValueFirstPrice.rRefE15
      unfold E15N at hx_band ⊢
      norm_num at hx_band ⊢; constructor <;> linarith [hx_band.1, hx_band.2])
  have hd14 : |d| ≤ 14 / 100 := (small_cheb_props k.castSucc harg).2 k.isLt |>.2
  have hrad := box_curve_diff_le hX k hx hu
  have hrad_le : val64 (radUp k.val) ≤ 1 / 100 := by
    fin_cases k <;> (unfold val64 radUp SC64; norm_num)
  have hzd : |z - d| ≤ val64 (radUp k.val) := by
    have hsub : z - d = t - small.curve k.castSucc x := by unfold z d; ring
    rw [hsub]
    have h1 : |t - small.curve k.castSucc x| ≤ |u - small.curve k.castSucc x| := by
      rcases le_total (small.curve k.castSucc x) u with hle | hle
      · rw [uIcc_of_le hle] at ht
        rw [abs_of_nonneg (sub_nonneg.mpr ht.1), abs_of_nonneg (sub_nonneg.mpr hle)]; linarith [ht.2]
      · rw [uIcc_of_ge hle] at ht
        rw [abs_of_nonpos (sub_nonpos.mpr ht.2), abs_of_nonpos (sub_nonpos.mpr hle)]; linarith [ht.1]
    exact h1.trans hrad
  have hz15 : |z| ≤ 3 / 20 := by
    have htri := abs_add_le (z - d) d; rw [sub_add_cancel] at htri; linarith
  have hd15 : |d| ≤ 3 / 20 := by linarith
  have hrf2 := Rfun2_ddRList_35 k.castSucc (z := z) (by linarith)
  have ht_eq : c0 + z = t := by unfold z; ring
  rw [ht_eq] at hrf2
  -- MVT on evalPowL (ddRList k.castSucc) between z and d
  have hsc : (0 : ℝ) < (SC100 : ℝ) := by unfold SC100; norm_num
  have hsc64 : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  set dd := ddRList k.castSucc
  have hmvt : |evalPowL dd z - evalPowL dd d| ≤
      ((hornerAbsUp 3 20 (derivRawL dd) : ℕ) : ℝ) / (SC100 : ℝ) * |z - d| := by
    refine mvt_abs_sub_le (fun s => (hasDerivAt_evalRawL dd s).div_const (SC100 : ℝ)) fun s hs => ?_
    have hs15 : |s| ≤ 3 / 20 := by
      have h1 := uIcc_subset_Icc (abs_le.mp hz15) (abs_le.mp hd15) hs
      exact abs_le.mpr h1
    rw [abs_div, abs_of_pos hsc]
    exact div_le_div_of_nonneg_right (abs_evalRawL_le_horner 3 20 (by norm_num) (derivRawL dd) hs15) hsc.le
  -- Bound evalPowL dd d - 2 * evalPolySN (kLoSNData k) d
  set diff := subListZ dd (twoKLoAsSC100 k)
  have hdiff_eq : evalPowL dd d - 2 * evalPolySN (kLoSNData k) d =
      ((diff.headD 0 : ℤ) : ℝ) / (SC100 : ℝ) + evalRawL (0 :: diff.tail) d / (SC100 : ℝ) := by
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
      (((SC100 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℝ) ≤
      ((diff.headD 0 : ℤ) : ℝ) + (((2 * SC100) / 25 : ℕ) : ℝ) := by
    have h1 : ((hornerAbsUp 3 20 (0 :: diff.tail) : ℤ) +
        ((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) +
        ((SC100 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℤ) ≤
        diff.headD 0 + (((2 * SC100) / 25 : ℕ) : ℤ) := hchk.1
    have h2 : ((((hornerAbsUp 3 20 (0 :: diff.tail) : ℤ) +
        ((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) +
        ((SC100 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℤ) : ℝ)) ≤
        ((diff.headD 0 + (((2 * SC100) / 25 : ℕ) : ℤ) : ℤ) : ℝ) := by exact_mod_cast h1
    push_cast at h2; exact h2
  have hlip_le : ((hornerAbsUp 3 20 (derivRawL dd) : ℕ) : ℝ) / (SC100 : ℝ) * val64 (radUp k.val) ≤
      (((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) : ℝ) / (SC100 : ℝ) := by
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
      (((hornerAbsUp 3 20 (derivRawL dd) * radUp k.val + SC64 - 1) / SC64 : ℕ) : ℝ) / (SC100 : ℝ) :=
    (hmvt.trans (mul_le_mul_of_nonneg_left hzd (by positivity))).trans hlip_le
  have h1e10 : (1e-10 : ℝ) ≤ (((SC100 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℝ) / (SC100 : ℝ) := by
    have hnat : SC100 ≤ 10 ^ 10 * ((SC100 + 10 ^ 10 - 1) / 10 ^ 10) := by
      have h10p : 0 < 10 ^ 10 := by norm_num
      have hd := Nat.div_add_mod (SC100 + 10 ^ 10 - 1) (10 ^ 10)
      have hm := Nat.mod_lt (SC100 + 10 ^ 10 - 1) h10p
      omega
    have hR : (SC100 : ℝ) ≤ (10 : ℝ) ^ 10 * (((SC100 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℝ) := by exact_mod_cast hnat
    rw [le_div_iff₀ hsc]; linarith
  have h2_25 : (((2 * SC100) / 25 : ℕ) : ℝ) / (SC100 : ℝ) ≤ 2 / 25 := by
    have hnat : 25 * ((2 * SC100) / 25) ≤ 2 * SC100 := Nat.mul_div_le _ _
    have hR : (25 : ℝ) * (((2 * SC100) / 25 : ℕ) : ℝ) ≤ 2 * (SC100 : ℝ) := by exact_mod_cast hnat
    rw [div_le_iff₀ hsc]; linarith
  have hchk_div := div_le_div_of_nonneg_right hchkR hsc.le
  simp only [add_div] at hchk_div
  have htail_div : |evalRawL (0 :: diff.tail) d / (SC100 : ℝ)| ≤
      ((hornerAbsUp 3 20 (0 :: diff.tail) : ℕ) : ℝ) / (SC100 : ℝ) := by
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

/-! ### 3. Cut Boxes (`cutBoxes_spec`) -/

def cutLoE15 : Fin 6 → ℤ
  | ⟨0, _⟩ => 3294624523518283 | ⟨1, _⟩ => 9963610205449927
  | ⟨2, _⟩ => 16872317020805644 | ⟨3, _⟩ => 24168841139096252
  | ⟨4, _⟩ => 31972057192235628 | ⟨5, _⟩ => 40312000000000000

def cutHiE15 : Fin 6 → ℤ
  | ⟨0, _⟩ => 3294624723518283 | ⟨1, _⟩ => 9963610405449927
  | ⟨2, _⟩ => 16872317220805644 | ⟨3, _⟩ => 24168841339096252
  | ⟨4, _⟩ => 31972137192235628 | ⟨5, _⟩ => 40432000000000000

private def rootNum : Fin 6 → ℕ
  | ⟨0, _⟩ => 198637 | ⟨1, _⟩ => 487513 | ⟨2, _⟩ => 319035
  | ⟨3, _⟩ => 657982 | ⟨4, _⟩ => 54505 | ⟨5, _⟩ => 23495000

private def rootDen : Fin 6 → ℕ
  | ⟨0, _⟩ => 100000 | ⟨1, _⟩ => 100000 | ⟨2, _⟩ => 10000
  | ⟨3, _⟩ => 1000 | ⟨4, _⟩ => 1 | ⟨5, _⟩ => 1

private theorem root_eq_rat (ci : Fin 6) : root ci = (rootNum ci : ℝ) / (rootDen ci : ℝ) := by
  fin_cases ci <;> norm_num [root, rootNum, rootDen, Matrix.cons_val]

def chebBoxCheck (bi : Fin 7) (xLoE xHiE : ℤ) (lo64 hi64 : ℕ) : Bool :=
  let lR := ValueFirstPrice.lRefE15 bi
  let rR := ValueFirstPrice.rRefE15 bi
  let denR := intDiv15Iv (rR - lR)
  let uLo := (intDiv15Iv (2 * xLoE - lR - rR)).divPos denR
  let uHi := (intDiv15Iv (2 * xHiE - lR - rR)).divPos denR
  let cAll := smallCoeffIv bi
  let rLo := chebEvalIv 16 cAll uLo
  let rHi := chebEvalIv 16 cAll uHi
  isPosIv denR && !rLo.lo.neg && !rHi.hi.neg &&
  decide (lo64 ≤ rLo.lo.mag <<< 24) && decide (rHi.hi.mag <<< 24 ≤ hi64)

theorem chebBoxCheck_sound {bi : Fin 7} {xLoE xHiE : ℤ} {lo64 hi64 : ℕ}
    (hchk : chebBoxCheck bi xLoE xHiE lo64 hi64 = true)
    (hle : xLoE ≤ xHiE)
    (hsubL : bandLE15 bi ≤ xLoE) (hsubR : xHiE ≤ bandRE15 bi)
    {x : ℝ} (hx : x ∈ Icc ((xLoE : ℝ) / (E15N : ℝ)) ((xHiE : ℝ) / (E15N : ℝ))) :
    val64 lo64 ≤ small.curve bi x ∧ small.curve bi x ≤ val64 hi64 := by
  unfold chebBoxCheck at hchk
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hchk
  obtain ⟨⟨⟨⟨hdenPos, hrLoPos⟩, hrHiPos⟩, hloLe⟩, hhiLe⟩ := hchk
  have hE15 : (E15N : ℝ) = (10 : ℝ) ^ 15 := by norm_num [E15N]
  have hsub : Icc ((xLoE : ℝ) / (E15N : ℝ)) ((xHiE : ℝ) / (E15N : ℝ)) ⊆
      Icc ((bandLE15 bi : ℝ) / (E15N : ℝ)) ((bandRE15 bi : ℝ) / (E15N : ℝ)) := by
    intro t ht
    have hE : (0 : ℝ) < (E15N : ℝ) := by norm_num [E15N]
    exact ⟨(div_le_div_of_nonneg_right (by exact_mod_cast hsubL) hE.le).trans ht.1,
           ht.2.trans (div_le_div_of_nonneg_right (by exact_mod_cast hsubR) hE.le)⟩
  have hmono := small_curve_strictMono_band bi
  have hlo_in : (xLoE : ℝ) / (E15N : ℝ) ∈ Icc ((bandLE15 bi : ℝ) / (E15N : ℝ)) ((bandRE15 bi : ℝ) / (E15N : ℝ)) :=
    hsub ⟨le_rfl, div_le_div_of_nonneg_right (by exact_mod_cast hle) (by norm_num [E15N])⟩
  have hhi_in : (xHiE : ℝ) / (E15N : ℝ) ∈ Icc ((bandLE15 bi : ℝ) / (E15N : ℝ)) ((bandRE15 bi : ℝ) / (E15N : ℝ)) :=
    hsub ⟨div_le_div_of_nonneg_right (by exact_mod_cast hle) (by norm_num [E15N]), le_rfl⟩
  have hcle : small.curve bi ((xLoE : ℝ) / (E15N : ℝ)) ≤ small.curve bi x :=
    hmono.monotoneOn hlo_in (hsub hx) hx.1
  have hchi : small.curve bi x ≤ small.curve bi ((xHiE : ℝ) / (E15N : ℝ)) :=
    hmono.monotoneOn (hsub hx) hhi_in hx.2
  -- Evaluate small.arg at endpoints
  set lR := ValueFirstPrice.lRefE15 bi
  set rR := ValueFirstPrice.rRefE15 bi
  have harg_eq (xE : ℤ) : small.arg bi ((xE : ℝ) / (E15N : ℝ)) =
      ((2 * xE - lR - rR : ℤ) : ℝ) / 10 ^ 15 / (((rR - lR : ℤ) : ℝ) / 10 ^ 15) := by
    rw [small_arg_eq, hE15]; push_cast
    have h10 : ((10 : ℝ) ^ 15) ≠ 0 := by positivity
    have hden0 : (rR : ℝ) - (lR : ℝ) ≠ 0 := by
      unfold lR rR; fin_cases bi <;> norm_num [ValueFirstPrice.lRefE15, ValueFirstPrice.rRefE15]
    change 2 * ((xE : ℝ) / 10 ^ 15 - (lR : ℝ) / 10 ^ 15) / (((rR : ℝ) - (lR : ℝ)) / 10 ^ 15) - 1 = _
    field_simp [h10, hden0]; ring
  have huLo_has : ((intDiv15Iv (2 * xLoE - lR - rR)).divPos (intDiv15Iv (rR - lR))).Has
      (small.arg bi ((xLoE : ℝ) / (E15N : ℝ))) := by
    rw [harg_eq]; exact (intDiv15Iv_sound _).divPos (intDiv15Iv_sound _) hdenPos
  have huHi_has : ((intDiv15Iv (2 * xHiE - lR - rR)).divPos (intDiv15Iv (rR - lR))).Has
      (small.arg bi ((xHiE : ℝ) / (E15N : ℝ))) := by
    rw [harg_eq]; exact (intDiv15Iv_sound _).divPos (intDiv15Iv_sound _) hdenPos
  have hrLo_has := chebEvalIv_sound (N := 16) (by decide) (smallCoeffIv_sound bi) huLo_has
  have hrHi_has := chebEvalIv_sound (N := 16) (by decide) (smallCoeffIv_sound bi) huHi_has
  have hsh_eq (m : ℕ) : ((m <<< 24 : ℕ) : ℝ) / (SC64 : ℝ) = (m : ℝ) / (S : ℝ) := by
    rw [Nat.shiftLeft_eq]; unfold SC64 S; push_cast; ring
  constructor
  · have hneg : (chebEvalIv 16 (smallCoeffIv bi) ((intDiv15Iv (2 * xLoE - lR - rR)).divPos (intDiv15Iv (rR - lR)))).lo.neg = false := by
      revert hrLoPos; cases (chebEvalIv 16 (smallCoeffIv bi) _).lo.neg <;> simp
    have h1 : val64 lo64 ≤ (chebEvalIv 16 (smallCoeffIv bi) ((intDiv15Iv (2 * xLoE - lR - rR)).divPos (intDiv15Iv (rR - lR)))).lo.toReal := by
      simp only [SN.toReal, hneg, Bool.false_eq_true, ↓reduceIte, val64, ← hsh_eq]
      exact div_le_div_of_nonneg_right (by exact_mod_cast hloLe) (by unfold SC64; norm_num)
    exact (h1.trans hrLo_has.1).trans hcle
  · have hneg : (chebEvalIv 16 (smallCoeffIv bi) ((intDiv15Iv (2 * xHiE - lR - rR)).divPos (intDiv15Iv (rR - lR)))).hi.neg = false := by
      revert hrHiPos; cases (chebEvalIv 16 (smallCoeffIv bi) _).hi.neg <;> simp
    have h1 : (chebEvalIv 16 (smallCoeffIv bi) ((intDiv15Iv (2 * xHiE - lR - rR)).divPos (intDiv15Iv (rR - lR)))).hi.toReal ≤ val64 hi64 := by
      simp only [SN.toReal, hneg, Bool.false_eq_true, ↓reduceIte, val64, ← hsh_eq]
      exact div_le_div_of_nonneg_right (by exact_mod_cast hhiLe) (by unfold SC64; norm_num)
    exact (hchi.trans hrHi_has.2).trans h1

private def dummyCutBox : CutBox := ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩

private def checkCutBoxes : Bool :=
  (List.finRange 6).all fun ci =>
    let cb := cutBoxes.getD ci.val dummyCutBox
    let xLo := cutLoE15 ci
    let xHi := cutHiE15 ci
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

set_option maxHeartbeats 2000000 in
private theorem checkCutBoxes_ok : checkCutBoxes = true := by decide +kernel

theorem cutBoxes_spec {X : Layout 6} (hX : narrow.accepts X) (ci : Fin 6) :
    let cb := cutBoxes.getD ci.val dummyCutBox
    (∀ x ∈ [[small.cuts ci, X.cuts ci]],
      val64 cb.al ≤ small.curve ci.castSucc x ∧ small.curve ci.castSucc x ≤ val64 cb.ah ∧
      val64 cb.bl ≤ small.curve ci.succ x ∧ small.curve ci.succ x ≤ val64 cb.bh) ∧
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
  have hx_in_box : ∀ x ∈ [[small.cuts ci, X.cuts ci]],
      x ∈ Icc ((cutLoE15 ci : ℝ) / (E15N : ℝ)) ((cutHiE15 ci : ℝ) / (E15N : ℝ)) := by
    intro x hx
    have hsm : small.cuts ci ∈ Icc ((cutLoE15 ci : ℝ) / (E15N : ℝ)) ((cutHiE15 ci : ℝ) / (E15N : ℝ)) := by
      fin_cases ci <;>
        (simp only [small, cutLoE15, cutHiE15, E15N, Trial.edge, Trial.edges, Matrix.cons_val]; norm_num)
    have hXc : X.cuts ci ∈ Icc ((cutLoE15 ci : ℝ) / (E15N : ℝ)) ((cutHiE15 ci : ℝ) / (E15N : ℝ)) := by
      rcases ci with ⟨cv, hcv⟩; interval_cases cv
      · have h : X.cuts ⟨0, hcv⟩ ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
        simp only [cutLoE15, cutHiE15, E15N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨1, hcv⟩ ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
        simp only [cutLoE15, cutHiE15, E15N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨2, hcv⟩ ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
        simp only [cutLoE15, cutHiE15, E15N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨3, hcv⟩ ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
        simp only [cutLoE15, cutHiE15, E15N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨4, hcv⟩ ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
        simp only [cutLoE15, cutHiE15, E15N]; norm_num at h ⊢; exact h
      · have h : X.cuts ⟨5, hcv⟩ ∈ Icc (40.312 : ℝ) 40.432 := hX.1 5
        simp only [cutLoE15, cutHiE15, E15N]; norm_num at h ⊢; exact h
    exact uIcc_subset_Icc hsm hXc hx
  have hle : cutLoE15 ci ≤ cutHiE15 ci := by fin_cases ci <;> decide
  have hsubA1 : bandLE15 ci.castSucc ≤ cutLoE15 ci := by fin_cases ci <;> decide
  have hsubA2 : cutHiE15 ci ≤ bandRE15 ci.castSucc := by fin_cases ci <;> decide
  have hsubB1 : bandLE15 ci.succ ≤ cutLoE15 ci := by fin_cases ci <;> decide
  have hsubB2 : cutHiE15 ci ≤ bandRE15 ci.succ := by fin_cases ci <;> decide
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

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Certificates
