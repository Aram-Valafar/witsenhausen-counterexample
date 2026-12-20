import AnchorCorners
import Discharge.CrossBounds
import Discharge.Incident

/-! Core analytic and fixed-point primitives shared by `Rows.lean` and `Binary.lean`:
1. Degree-8 Taylor upper bound `cos_le_oct` and `one_minus_cos_div_sq_oct`.
2. Pure-`ℕ`/`ℤ` Fix-40 square root (`nsqrtDn`, `nsqrtUp`), signed exponential
   (`expSignedDn`, `expSignedUp`), and general `K`-Gaussian Cauchy-Schwarz interval
   lower bound (`kGaussIntervalFixDn`) for `cross d (wNum / wDen) 1` on `d ∈ [d0, d1]`.
3. Basic `cross` properties (`cross_nonneg`, `cross_scale`, `cross_concave_left`).
4. Zero-Leibniz-rule pointwise second-derivative Taylor upper bound `cross_taylor_upper`
   matching `debitAt` bit-for-bit. -/

open MeasureTheory ProbabilityTheory Real Set Filter Topology
open Witsenhausen.Anchor
open Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.Fix
open Witsenhausen.Anchor.Discharge.CrossBounds

namespace Witsenhausen.Anchor.Discharge.CenterTable

noncomputable section

/-! ### Section 1: Degree-8 cosine upper bound -/

theorem cos_ge_sextic {x : ℝ} (hx : 0 ≤ x) :
    pe [1, 0, -1/2, 0, 1/24, 0, -1/720] x ≤ Real.cos x := by
  have := nonneg_of_deriv (f := fun x => Real.cos x - pe [1, 0, -1/2, 0, 1/24, 0, -1/720] x)
    (fun x => (Real.hasDerivAt_cos x).sub (hasDerivAt_pe _ x)) (by simp [pe])
    (fun x hx => by
      have h := sin_le_quintic hx
      simp only [pe, pd, padd] at h ⊢
      nlinarith) hx
  simpa using this

theorem sin_ge_septic {x : ℝ} (hx : 0 ≤ x) :
    pe [0, 1, 0, -1/6, 0, 1/120, 0, -1/5040] x ≤ Real.sin x := by
  have := nonneg_of_deriv (f := fun x => Real.sin x - pe [0, 1, 0, -1/6, 0, 1/120, 0, -1/5040] x)
    (fun x => (Real.hasDerivAt_sin x).sub (hasDerivAt_pe _ x)) (by simp [pe])
    (fun x hx => by
      have h := cos_ge_sextic hx
      simp only [pe, pd, padd] at h ⊢
      nlinarith) hx
  simpa using this

theorem cos_le_oct {x : ℝ} (hx : 0 ≤ x) :
    Real.cos x ≤ 1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 := by
  have h := nonneg_of_deriv
    (f := fun x => pe [1, 0, -1/2, 0, 1/24, 0, -1/720, 0, 1/40320] x - Real.cos x)
    (fun x => (hasDerivAt_pe _ x).sub (Real.hasDerivAt_cos x)) (by simp [pe])
    (fun x hx => by
      have hs := sin_ge_septic hx
      simp only [pe, pd, padd] at hs ⊢
      nlinarith) hx
  simp only [pe] at h
  linarith

theorem one_minus_cos_div_sq_oct {x : ℝ} (hx : 0 ≤ x) :
    (1 / 2 - x ^ 2 / 24 + x ^ 4 / 720 - x ^ 6 / 40320) * x ^ 2 ≤ 1 - Real.cos x := by
  have h := cos_le_oct hx
  linarith

/-! ### Section 2: Pure-`ℕ`/`ℤ` Fix-40 sqrt, signed exp, and atom evaluator -/

/-- One Newton-Raphson step for integer square root (pure `Nat`, kernel-fast). -/
def isqrtStep (m x : ℕ) : ℕ :=
  if Nat.beq x 0 then 0 else Nat.div (Nat.add x (Nat.div m x)) 2

/-- Fixed-fuel Newton loop for `⌊√m⌋` (structural recursion, zero `WellFounded.fix`). -/
def isqrtLoop (m : ℕ) : ℕ → ℕ → ℕ
  | 0, x => x
  | k + 1, x => isqrtLoop m k (isqrtStep m x)

/-- `√(val a)` rounded down at scale `2^40` (kernel-fast pure `Nat`). -/
def nsqrtDn (a : ℕ) : ℕ :=
  let m := Nat.mul a N1
  let s := isqrtLoop m 14 a
  if Nat.ble (Nat.mul s s) m && Nat.blt 0 s then s
  else
    let s1 := Nat.sub s 1
    if Nat.ble (Nat.mul s1 s1) m && Nat.blt 0 s1 then s1 else 1

/-- `√(val a)` rounded up at scale `2^40` (kernel-fast pure `Nat`). -/
def nsqrtUp (a : ℕ) : ℕ :=
  let m := Nat.mul a N1
  let s := isqrtLoop m 14 a
  if Nat.ble m (Nat.mul s s) then
    let s1 := Nat.sub s 1
    if Nat.ble m (Nat.mul s1 s1) then s1 else s
  else
    let s2 := Nat.add s 1
    if Nat.ble m (Nat.mul s2 s2) then s2 else Nat.add m 1

/-- `exp (val x)` for signed `x : ℤ`, rounded down at scale `2^40`. -/
def expSignedDn (x : ℤ) : ℕ :=
  if 0 ≤ x then nexpPosDn x.toNat else nexpNegDn (-x).toNat

/-- `exp (val x)` for signed `x : ℤ`, rounded up at scale `2^40`. -/
def expSignedUp (x : ℤ) : ℕ :=
  if 0 ≤ x then nexpPosUp x.toNat else nexpNegUp (-x).toNat

private theorem N1_real : (N1 : ℝ) = 2 ^ 40 := by
  have h : ((N1 : ℕ) : ℤ) = one := one_cast.symm
  have hr : ((N1 : ℕ) : ℝ) = (one : ℝ) := by exact_mod_cast h
  rw [hr, one_eq]

theorem nsqrtDn_le {a : ℕ} (ha : 1 ≤ a) : val (nsqrtDn a : ℤ) ≤ Real.sqrt (val (a : ℤ)) := by
  have h1 : (nsqrtDn a) ^ 2 ≤ a * N1 := by
    unfold nsqrtDn
    dsimp only
    split_ifs with h1 h2
    · rw [sq]; exact Nat.ble_eq.mp (Bool.and_eq_true_iff.mp h1).1
    · rw [sq]; exact Nat.ble_eq.mp (Bool.and_eq_true_iff.mp h2).1
    · have : 1 ≤ N1 := by decide
      nlinarith
  have h1r : ((nsqrtDn a : ℝ)) ^ 2 ≤ (a : ℝ) * (2 ^ 40 : ℝ) := by
    rw [← N1_real]; exact_mod_cast h1
  unfold val
  rw [Int.cast_natCast, Int.cast_natCast,
    Real.le_sqrt (div_nonneg (Nat.cast_nonneg _) (by positivity))
      (div_nonneg (Nat.cast_nonneg _) (by positivity)), div_pow,
    div_le_div_iff₀ (by positivity) (by positivity)]
  have hpos : (0 : ℝ) < 2 ^ 40 := by positivity
  calc ((nsqrtDn a : ℝ)) ^ 2 * 2 ^ 40
      ≤ ((a : ℝ) * 2 ^ 40) * 2 ^ 40 := mul_le_mul_of_nonneg_right h1r hpos.le
    _ = (a : ℝ) * (2 ^ 40) ^ 2 := by ring

theorem le_nsqrtUp (a : ℕ) : Real.sqrt (val (a : ℤ)) ≤ val (nsqrtUp a : ℤ) := by
  have h1 : a * N1 ≤ (nsqrtUp a) ^ 2 := by
    unfold nsqrtUp
    dsimp only
    split_ifs with h1 h2 h3
    · rw [sq]; exact Nat.ble_eq.mp h2
    · rw [sq]; exact Nat.ble_eq.mp h1
    · rw [sq]; exact Nat.ble_eq.mp h3
    · have : a * N1 ≤ (a * N1 + 1) * (a * N1 + 1) := by nlinarith
      simpa [sq] using this
  have h1r : (a : ℝ) * (2 ^ 40 : ℝ) ≤ ((nsqrtUp a : ℝ)) ^ 2 := by
    rw [← N1_real]; exact_mod_cast h1
  unfold val
  rw [Int.cast_natCast, Int.cast_natCast,
    Real.sqrt_le_left (div_nonneg (Nat.cast_nonneg _) (by positivity)), div_pow,
    div_le_div_iff₀ (by positivity) (by positivity)]
  have hpos : (0 : ℝ) < 2 ^ 40 := by positivity
  calc (a : ℝ) * (2 ^ 40) ^ 2
      = ((a : ℝ) * 2 ^ 40) * 2 ^ 40 := by ring
    _ ≤ ((nsqrtUp a : ℝ)) ^ 2 * 2 ^ 40 := mul_le_mul_of_nonneg_right h1r hpos.le

theorem nsqrtDn_pos {a : ℕ} (_ : 1 ≤ a) : 0 < nsqrtDn a := by
  unfold nsqrtDn
  dsimp only
  split_ifs with h1 h2
  · exact Nat.blt_eq.mp (Bool.and_eq_true_iff.mp h1).2
  · exact Nat.blt_eq.mp (Bool.and_eq_true_iff.mp h2).2
  · exact Nat.one_pos

theorem nsqrtUp_pos {a : ℕ} (ha : 1 ≤ a) : 0 < nsqrtUp a := by
  have h1 : a * N1 ≤ (nsqrtUp a) ^ 2 := by
    unfold nsqrtUp
    dsimp only
    split_ifs with h1 h2 h3
    · rw [sq]; exact Nat.ble_eq.mp h2
    · rw [sq]; exact Nat.ble_eq.mp h1
    · rw [sq]; exact Nat.ble_eq.mp h3
    · have : a * N1 ≤ (a * N1 + 1) * (a * N1 + 1) := by nlinarith
      simpa [sq] using this
  have hpos : 0 < a * N1 := by
    have : 0 < N1 := by decide
    nlinarith
  by_contra h0
  have heq : nsqrtUp a = 0 := by omega
  rw [heq] at h1
  omega

theorem expSignedDn_le (x : ℤ) : val (expSignedDn x : ℤ) ≤ Real.exp (val x) := by
  unfold expSignedDn
  split_ifs with hx
  · have h := nexpPosDn_le x.toNat
    rwa [Int.toNat_of_nonneg hx] at h
  · push_neg at hx
    have h := nexpNegDn_le (-x).toNat
    have h2 : ((-x).toNat : ℤ) = -x := Int.toNat_of_nonneg (by omega)
    rw [h2, val_neg, neg_neg] at h
    exact h

theorem le_expSignedUp (x : ℤ) : Real.exp (val x) ≤ val (expSignedUp x : ℤ) := by
  unfold expSignedUp
  split_ifs with hx
  · have h := le_nexpPosUp x.toNat
    rwa [Int.toNat_of_nonneg hx] at h
  · push_neg at hx
    have h := le_nexpNegUp (-x).toNat
    have h2 : ((-x).toNat : ℤ) = -x := Int.toNat_of_nonneg (by omega)
    rw [h2, val_neg, neg_neg] at h
    exact h

/-- Floor division of rational `num / den` at scale `2^40`. -/
def ratFloor40 (num : ℤ) (den : ℕ) : ℤ := (num * one) / (den : ℤ)

/-- Ceiling division of rational `num / den` at scale `2^40`. -/
def ratCeil40 (num : ℤ) (den : ℕ) : ℤ := -((-(num * one)) / (den : ℤ))

theorem ratFloor40_le (num : ℤ) {den : ℕ} (hd : 0 < den) :
    val (ratFloor40 num den) ≤ (num : ℝ) / (den : ℝ) := by
  have h := val_ediv_le (num * one) (d := (den : ℤ)) (by exact_mod_cast hd)
  refine h.trans (le_of_eq ?_)
  unfold val
  push_cast
  rw [one_eq]
  field_simp

theorem le_ratCeil40 (num : ℤ) {den : ℕ} (hd : 0 < den) :
    (num : ℝ) / (den : ℝ) ≤ val (ratCeil40 num den) := by
  have h := le_val_ediv_up (num * one) (d := (den : ℤ)) (by exact_mod_cast hd)
  refine le_trans (le_of_eq ?_) h
  unfold val
  push_cast
  rw [one_eq]
  field_simp

/-- Lower and upper Fix-40 bounds on `exp (v + u^2 / (2*(1+t))) / √(1+t)` where
`t = tNum / tDen ≥ 0`, `u = uNum / uDen`, `v = vNum / vDen`. -/
def atomDnUp (tNum tDen : ℕ) (uNum : ℤ) (uDen : ℕ) (vNum : ℤ) (vDen : ℕ) : ℕ × ℕ :=
  let tp := Nat.add tDen tNum
  let uu := Nat.mul uDen uDen
  let d2 := Nat.mul (Nat.mul 2 tp) uu
  let eNum : ℤ := vNum * (d2 : ℤ) + uNum * uNum * (tDen : ℤ) * (vDen : ℤ)
  let eDen : ℕ := Nat.mul vDen d2
  let eDn := expSignedDn (ratFloor40 eNum eDen)
  let eUp := expSignedUp (ratCeil40 eNum eDen)
  let opDn := Nat.div (Nat.mul tp N1) tDen
  let opUp := cdiv (Nat.mul tp N1) tDen
  let sDn := nsqrtDn opDn
  let sUp := nsqrtUp opUp
  (ndivDn eDn sUp, ndivUp eUp sDn)

theorem atomDnUp_sound (tNum tDen : ℕ) (uNum : ℤ) (uDen : ℕ) (vNum : ℤ) (vDen : ℕ)
    (htd : 0 < tDen) (hud : 0 < uDen) (hvd : 0 < vDen) :
    let t : ℝ := (tNum : ℝ) / tDen
    let u : ℝ := (uNum : ℝ) / uDen
    let v : ℝ := (vNum : ℝ) / vDen
    let res := atomDnUp tNum tDen uNum uDen vNum vDen
    val (res.1 : ℤ) ≤ Real.exp (v + u ^ 2 / (2 * (1 + t))) / Real.sqrt (1 + t) ∧
    Real.exp (v + u ^ 2 / (2 * (1 + t))) / Real.sqrt (1 + t) ≤ val (res.2 : ℤ) := by
  intro t u v res
  have htdr : (0 : ℝ) < tDen := by exact_mod_cast htd
  have hudr : (0 : ℝ) < uDen := by exact_mod_cast hud
  have hvdr : (0 : ℝ) < vDen := by exact_mod_cast hvd
  have ht0 : 0 ≤ t := by positivity
  have htp : 0 < tDen + tNum := by omega
  have heDen : 0 < vDen * (2 * (tDen + tNum) * (uDen * uDen)) := by positivity
  set eNum : ℤ := vNum * ((2 * (tDen + tNum) * (uDen * uDen) : ℕ) : ℤ) +
      uNum * uNum * (tDen : ℤ) * (vDen : ℤ)
  set eDen : ℕ := vDen * (2 * (tDen + tNum) * (uDen * uDen))
  have he_eq : v + u ^ 2 / (2 * (1 + t)) = (eNum : ℝ) / (eDen : ℝ) := by
    have h1t : (1 : ℝ) + t = ((tDen + tNum : ℕ) : ℝ) / tDen := by
      unfold t; push_cast; field_simp
    rw [h1t]
    unfold u v eNum eDen
    push_cast
    have htp' : (tDen : ℝ) + tNum ≠ 0 := by positivity
    field_simp
  have hop_eq : (1 : ℝ) + t = ((tDen + tNum : ℕ) : ℝ) / tDen := by
    unfold t; push_cast; field_simp
  have hopDn_le : val (((tDen + tNum) * N1 / tDen : ℕ) : ℤ) ≤ 1 + t := by
    have h := ratFloor40_le ((tDen + tNum : ℕ) : ℤ) htd
    have hcast : (((tDen + tNum) * N1 / tDen : ℕ) : ℤ) =
        ratFloor40 ((tDen + tNum : ℕ) : ℤ) tDen := by
      unfold ratFloor40
      rw [Int.natCast_div, Nat.cast_mul, one_cast]
    rw [hcast, hop_eq]
    simpa using h
  have le_hopUp : 1 + t ≤ val ((cdiv ((tDen + tNum) * N1) tDen : ℕ) : ℤ) := by
    have h := le_ratCeil40 ((tDen + tNum : ℕ) : ℤ) htd
    have hcast : ((cdiv ((tDen + tNum) * N1) tDen : ℕ) : ℤ) =
        ratCeil40 ((tDen + tNum : ℕ) : ℤ) tDen := by
      unfold ratCeil40
      rw [← cdiv_cast _ htd, Nat.cast_mul, one_cast]
    rw [hcast, hop_eq]
    simpa using h
  have hopDn_pos : 1 ≤ (tDen + tNum) * N1 / tDen := by
    have h1 : tDen ≤ tDen + tNum := Nat.le_add_right _ _
    have h2 : tDen * 1 ≤ (tDen + tNum) * N1 := by
      have : 1 ≤ N1 := by decide
      nlinarith
    exact (Nat.le_div_iff_mul_le htd).mpr (by linarith)
  have hopUp_pos : 1 ≤ cdiv ((tDen + tNum) * N1) tDen := by
    unfold cdiv
    exact hopDn_pos.trans (Nat.div_le_div_right (Nat.le_add_right _ _))
  have hsDn_pos : 0 < nsqrtDn ((tDen + tNum) * N1 / tDen) := nsqrtDn_pos hopDn_pos
  have hsUp_pos : 0 < nsqrtUp (cdiv ((tDen + tNum) * N1) tDen) := nsqrtUp_pos hopUp_pos
  have hsDn_le : val (nsqrtDn ((tDen + tNum) * N1 / tDen) : ℤ) ≤ Real.sqrt (1 + t) :=
    (nsqrtDn_le hopDn_pos).trans (Real.sqrt_le_sqrt hopDn_le)
  have le_hsUp : Real.sqrt (1 + t) ≤ val (nsqrtUp (cdiv ((tDen + tNum) * N1) tDen) : ℤ) :=
    (Real.sqrt_le_sqrt le_hopUp).trans (le_nsqrtUp _)
  have heDn_le : val (expSignedDn (ratFloor40 eNum eDen) : ℤ) ≤
      Real.exp (v + u ^ 2 / (2 * (1 + t))) := by
    rw [he_eq]
    exact (expSignedDn_le _).trans (Real.exp_le_exp.mpr (ratFloor40_le eNum heDen))
  have le_heUp : Real.exp (v + u ^ 2 / (2 * (1 + t))) ≤
      val (expSignedUp (ratCeil40 eNum eDen) : ℤ) := by
    rw [he_eq]
    exact (Real.exp_le_exp.mpr (le_ratCeil40 eNum heDen)).trans (le_expSignedUp _)
  constructor
  · have h := ndivDn_le (expSignedDn (ratFloor40 eNum eDen)) hsUp_pos
    refine h.trans ?_
    have hsp : 0 < Real.sqrt (1 + t) := Real.sqrt_pos.mpr (by linarith)
    exact div_le_div₀ (Real.exp_pos _).le heDn_le hsp le_hsUp
  · have h := le_ndivUp (expSignedUp (ratCeil40 eNum eDen)) hsDn_pos
    refine le_trans ?_ h
    have hsdp : 0 < val (nsqrtDn ((tDen + tNum) * N1 / tDen) : ℤ) :=
      val_pos (by exact_mod_cast hsDn_pos)
    exact div_le_div₀ (val_nat_nonneg _) le_heUp hsdp hsDn_le

/-! ### Section 3: General `K`-Gaussian Cauchy-Schwarz interval lower bound -/

def gAtom (t u v z : ℝ) : ℝ := Real.exp (-t * z ^ 2 / 2 + u * z + v)

theorem integrable_gAtom {t : ℝ} (ht : 0 ≤ t) (u v : ℝ) :
    Integrable (gAtom t u v) noise := by
  have hm : Moderate (gAtom t u v) := by
    refine ⟨by unfold gAtom; fun_prop, Real.exp v, |u|, (Real.exp_pos _).le, fun z => ?_⟩
    rw [gAtom, abs_of_pos (Real.exp_pos _), ← Real.exp_add, Real.exp_le_exp, ← abs_mul]
    linarith only [le_abs_self (u * z), mul_nonneg ht (sq_nonneg z)]
  exact hm.integrable _ _

theorem gAtom_mean {t : ℝ} (ht : 0 ≤ t) (u v : ℝ) :
    ∫ z, gAtom t u v z ∂noise = Real.exp (v + u ^ 2 / (2 * (1 + t))) / Real.sqrt (1 + t) := by
  have pos : 0 < 1 + t := by linarith
  rw [noise, integral_gaussianReal_eq_integral_smul one_ne_zero]
  have factor (z : ℝ) :
      gaussianPDFReal 0 1 z • gAtom t u v z =
      ((Real.sqrt (2 * π))⁻¹ * Real.exp (v + u ^ 2 / (2 * (1 + t)))) *
          Real.exp (-((1 + t) / 2) * (z - u / (1 + t)) ^ 2) := by
    simp only [gaussianPDFReal, NNReal.coe_one, mul_one, sub_zero, smul_eq_mul, gAtom,
      mul_assoc, ← Real.exp_add]
    congr 2
    field_simp
    ring
  simp_rw [factor]
  rw [integral_const_mul,
      integral_sub_right_eq_self (fun z => Real.exp (-((1 + t) / 2) * z ^ 2)),
      integral_gaussian, show π / ((1 + t) / 2) = 2 * π / (1 + t) by field_simp,
      Real.sqrt_div (by positivity)]
  field_simp

theorem binary_test_one (d w : ℝ) (hw : 0 ≤ w)
    (G X Y : ℝ → ℝ) (iG : Integrable G noise)
    (iX : Integrable X noise) (iY : Integrable Y noise)
    (hx : ∀ z, X z * tilt d z = G z ^ 2) (hy : ∀ z, Y z = G z ^ 2) :
    d ^ 2 * w * (2 * (∫ z, G z ∂noise) - (w * (∫ z, X z ∂noise) + ∫ z, Y z ∂noise)) ≤
      cross d w 1 := by
  have isum : Integrable (fun z => w * X z + Y z) noise := (iX.const_mul w).add iY
  unfold cross
  rw [← integral_const_mul, ← integral_const_mul w,
      ← integral_add (iX.const_mul w) iY,
      ← integral_sub (iG.const_mul 2) isum,
      ← integral_const_mul]
  refine integral_mono (((iG.const_mul 2).sub isum).const_mul _)
      (inward_integrable d hw zero_le_one) fun z => ?_
  have ht := tilt_pos d z
  change d ^ 2 * w * (2 * G z - (w * X z + Y z)) ≤ inward w (1 * tilt d z) d
  rw [one_mul, inward, mul_div_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply (mul_le_mul_iff_left₀ ht).mp
  rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity), hy, sub_mul, add_mul, mul_assoc w, hx]
  nlinarith only [sq_nonneg (tilt d z - G z * (w + tilt d z))]

theorem tilt_inv_convex {d0 d1 d : ℝ} (hd : d ∈ Icc d0 d1) :
    ∃ lam : ℝ, lam ∈ Icc 0 1 ∧
      ∀ z : ℝ, (tilt d z)⁻¹ ≤ (1 - lam) * (tilt d0 z)⁻¹ + lam * (tilt d1 z)⁻¹ := by
  by_cases heq : d0 = d1
  · subst heq
    have hdeq : d = d0 := le_antisymm hd.2 hd.1
    subst hdeq
    exact ⟨0, ⟨le_rfl, zero_le_one⟩, fun _ => by ring_nf; exact le_rfl⟩
  · have hlt : d0 < d1 := lt_of_le_of_ne (hd.1.trans hd.2) heq
    set lam := (d - d0) / (d1 - d0)
    have hlam0 : 0 ≤ lam := div_nonneg (sub_nonneg.mpr hd.1) (sub_pos.mpr hlt).le
    have hlam1 : lam ≤ 1 := (div_le_one (sub_pos.mpr hlt)).mpr (sub_le_sub_right hd.2 d0)
    have hd_eq : d = (1 - lam) * d0 + lam * d1 := by
      unfold lam; field_simp [sub_ne_zero.mpr hlt.ne']; ring
    refine ⟨lam, ⟨hlam0, hlam1⟩, fun z => ?_⟩
    simp only [tilt, ← Real.exp_neg]
    have hquad : -(d * z - d ^ 2 / 2) ≤
        (1 - lam) * -(d0 * z - d0 ^ 2 / 2) + lam * -(d1 * z - d1 ^ 2 / 2) := by
      rw [hd_eq]
      have hsq : 0 ≤ lam * (1 - lam) * (d1 - d0) ^ 2 / 2 := by
        have : 0 ≤ 1 - lam := by linarith
        positivity
      linarith
    have hcvx := convexOn_exp.2 (mem_univ (-(d0 * z - d0 ^ 2 / 2)))
      (mem_univ (-(d1 * z - d1 ^ 2 / 2))) (by linarith : 0 ≤ 1 - lam) hlam0 (by ring)
    simp only [smul_eq_mul] at hcvx
    exact (Real.exp_le_exp.mpr hquad).trans hcvx

/-- Signed product `(c / 2^20) * a` rounded down at scale `2^40`, given `a ∈ [aDn, aUp]`. -/
def mulCScaledDn (c : ℤ) (aDn aUp : ℕ) : ℤ :=
  mulDn (c * 1048576) (if 0 ≤ c then (aDn : ℤ) else (aUp : ℤ))

theorem mulCScaledDn_le {a : ℝ} (c : ℤ) (aDn aUp : ℕ)
    (hDn : val (aDn : ℤ) ≤ a) (hUp : a ≤ val (aUp : ℤ)) :
    val (mulCScaledDn c aDn aUp) ≤ ((c : ℝ) / 2 ^ 20) * a := by
  unfold mulCScaledDn
  refine (mulDn_le _ _).trans ?_
  have hvc : val (c * 1048576) = (c : ℝ) / 2 ^ 20 := by
    unfold val; push_cast; norm_num; ring
  rw [hvc]
  split_ifs with hc
  · have hc' : (0 : ℝ) ≤ (c : ℝ) / 2 ^ 20 := by
      have : (0 : ℝ) ≤ c := by exact_mod_cast hc
      positivity
    exact mul_le_mul_of_nonneg_left hDn hc'
  · push_neg at hc
    have hc' : (c : ℝ) / 2 ^ 20 ≤ 0 := by
      have : (c : ℝ) ≤ 0 := by exact_mod_cast hc.le
      linarith
    exact mul_le_mul_of_nonpos_left hUp hc'

/-- Signed product `(c1 * c2 / 2^40) * b` rounded up at scale `2^40`, given `b ∈ [bDn, bUp]`. -/
def mulProdUp (c1 c2 : ℤ) (bDn bUp : ℕ) : ℤ :=
  let prod := c1 * c2
  mulUp prod (if 0 ≤ prod then (bUp : ℤ) else (bDn : ℤ))

theorem le_mulProdUp {b : ℝ} (c1 c2 : ℤ) (bDn bUp : ℕ)
    (hDn : val (bDn : ℤ) ≤ b) (hUp : b ≤ val (bUp : ℤ)) :
    ((c1 : ℝ) / 2 ^ 20) * ((c2 : ℝ) / 2 ^ 20) * b ≤ val (mulProdUp c1 c2 bDn bUp) := by
  unfold mulProdUp
  dsimp only
  refine le_trans ?_ (le_mulUp _ _)
  have hvp : val (c1 * c2) = ((c1 : ℝ) / 2 ^ 20) * ((c2 : ℝ) / 2 ^ 20) := by
    unfold val; push_cast; norm_num; ring
  rw [hvp]
  split_ifs with hp
  · have hp' : (0 : ℝ) ≤ ((c1 : ℝ) / 2 ^ 20) * ((c2 : ℝ) / 2 ^ 20) := by
      rw [← hvp]; exact val_nonneg hp
    exact mul_le_mul_of_nonneg_left hUp hp'
  · push_neg at hp
    have hp' : ((c1 : ℝ) / 2 ^ 20) * ((c2 : ℝ) / 2 ^ 20) ≤ 0 := by
      rw [← hvp]; unfold val
      have : ((c1 * c2 : ℤ) : ℝ) ≤ 0 := by exact_mod_cast hp.le
      linarith
    exact mul_le_mul_of_nonpos_left hDn hp'

/-- Sum of lower bounds on `∑ c_j * E[g_j]` at scale `2^40`. -/
def kGaussSumA (dmNum dmDen tDen : ℕ) (z0Num : ℤ) : List (ℕ × ℤ) → ℤ
  | [] => 0
  | (tNum, cInt) :: rest =>
    let uNum : ℤ := (tNum : ℤ) * z0Num * (dmDen : ℤ) + 32 * (dmNum : ℤ) * (tDen : ℤ)
    let uDen : ℕ := Nat.mul 64 (Nat.mul tDen dmDen)
    let vNum : ℤ := -((tNum : ℤ) * z0Num * z0Num * (dmDen : ℤ) * (dmDen : ℤ) +
        1536 * (tDen : ℤ) * (dmNum : ℤ) * (dmNum : ℤ))
    let vDen : ℕ := Nat.mul 8192 (Nat.mul tDen (Nat.mul dmDen dmDen))
    let (aDn, aUp) := atomDnUp tNum tDen uNum uDen vNum vDen
    mulCScaledDn cInt aDn aUp + kGaussSumA dmNum dmDen tDen z0Num rest

/-- Inner row sum of upper bounds on `∑_k c_j c_k (w * E[g_j g_k / tilt d] + E[g_j g_k])`. -/
def kGaussRowB (dNum dmNum dmDen wNum wDen tDen : ℕ) (z0Num : ℤ)
    (t1 : ℕ) (c1 : ℤ) : List (ℕ × ℤ) → ℤ
  | [] => 0
  | (t2, c2) :: rest =>
    let tNum := Nat.add t1 t2
    let uDen : ℕ := Nat.mul 64 (Nat.mul tDen dmDen)
    let vDen : ℕ := Nat.mul 8192 (Nat.mul tDen (Nat.mul dmDen dmDen))
    let uYNum : ℤ := (tNum : ℤ) * z0Num * (dmDen : ℤ) + 64 * (dmNum : ℤ) * (tDen : ℤ)
    let vYNum : ℤ := -((tNum : ℤ) * z0Num * z0Num * (dmDen : ℤ) * (dmDen : ℤ) +
        3072 * (tDen : ℤ) * (dmNum : ℤ) * (dmNum : ℤ))
    let (yDn, yUp) := atomDnUp tNum tDen uYNum uDen vYNum vDen
    let uXNum : ℤ := (tNum : ℤ) * z0Num * (dmDen : ℤ) +
        64 * ((dmNum : ℤ) - 2 * (dNum : ℤ)) * (tDen : ℤ)
    let vXNum : ℤ := 16384 * (tDen : ℤ) * (dNum : ℤ) * (dNum : ℤ) + vYNum
    let (xDn, xUp) := atomDnUp tNum tDen uXNum uDen vXNum vDen
    let bDn := Nat.add (Nat.div (Nat.mul wNum xDn) wDen) yDn
    let bUp := Nat.add (cdiv (Nat.mul wNum xUp) wDen) yUp
    mulProdUp c1 c2 bDn bUp + kGaussRowB dNum dmNum dmDen wNum wDen tDen z0Num t1 c1 rest

/-- Outer double sum of upper bounds on `w * E[G^2 / tilt d] + E[G^2]`. -/
def kGaussSumB (dNum dmNum dmDen wNum wDen tDen : ℕ) (z0Num : ℤ)
    (all : List (ℕ × ℤ)) : List (ℕ × ℤ) → ℤ
  | [] => 0
  | (t1, c1) :: rest =>
    kGaussRowB dNum dmNum dmDen wNum wDen tDen z0Num t1 c1 all +
      kGaussSumB dNum dmNum dmDen wNum wDen tDen z0Num all rest

/-- General Fix-40 lower bound on `cross d (wNum / wDen) 1` uniformly for
`d ∈ [d0Num / dDen, d1Num / dDen]` using a `K`-Gaussian test function. -/
def kGaussIntervalFixDn (d0Num d1Num dDen wNum wDen tDen : ℕ) (z0Num : ℤ)
    (terms : List (ℕ × ℤ)) : ℕ :=
  let dmNum := Nat.add d0Num d1Num
  let dmDen := Nat.mul 2 dDen
  let termA := kGaussSumA dmNum dmDen tDen z0Num terms
  let termB0 := kGaussSumB d0Num dmNum dmDen wNum wDen tDen z0Num terms terms
  let termB1 :=
    if Nat.beq d0Num d1Num then termB0
    else kGaussSumB d1Num dmNum dmDen wNum wDen tDen z0Num terms terms
  let inner := 2 * termA - max termB0 termB1
  if inner ≤ 0 then 0
  else Nat.div (Nat.mul (Nat.mul inner.toNat (Nat.mul d0Num d0Num)) wNum)
         (Nat.mul (Nat.mul dDen dDen) wDen)

private def gTermFun (dm z0 : ℝ) (tDen : ℕ) (tc : ℕ × ℤ) (z : ℝ) : ℝ :=
  let t : ℝ := (tc.1 : ℝ) / tDen
  let u : ℝ := t * z0 + dm / 2
  let v : ℝ := -t * z0 ^ 2 / 2 - 3 * dm ^ 2 / 16
  ((tc.2 : ℝ) / 2 ^ 20) * gAtom t u v z

private def gSumFun (dm z0 : ℝ) (tDen : ℕ) : List (ℕ × ℤ) → ℝ → ℝ
  | [], _ => 0
  | tc :: rest, z => gTermFun dm z0 tDen tc z + gSumFun dm z0 tDen rest z

private theorem integrable_gTermFun (dm z0 : ℝ) (tDen : ℕ) (tc : ℕ × ℤ) :
    Integrable (gTermFun dm z0 tDen tc) noise :=
  (integrable_gAtom (by positivity) _ _).const_mul _

private theorem integrable_gSumFun (dm z0 : ℝ) (tDen : ℕ) (terms : List (ℕ × ℤ)) :
    Integrable (gSumFun dm z0 tDen terms) noise := by
  induction terms with
  | nil => exact integrable_zero _ _ _
  | cons tc rest ih => exact (integrable_gTermFun dm z0 tDen tc).add ih

private theorem gTermFun_mul (dm z0 : ℝ) (tDen : ℕ) (tc1 tc2 : ℕ × ℤ) (z : ℝ) :
    gTermFun dm z0 tDen tc1 z * gTermFun dm z0 tDen tc2 z =
      ((tc1.2 : ℝ) / 2 ^ 20) * ((tc2.2 : ℝ) / 2 ^ 20) *
        gAtom (((tc1.1 + tc2.1 : ℕ) : ℝ) / tDen)
              ((((tc1.1 + tc2.1 : ℕ) : ℝ) / tDen) * z0 + dm)
              (-(((tc1.1 + tc2.1 : ℕ) : ℝ) / tDen) * z0 ^ 2 / 2 - 3 * dm ^ 2 / 8) z := by
  unfold gTermFun gAtom
  push_cast
  have hr : ((tc1.1 : ℝ) + tc2.1) / tDen = (tc1.1 : ℝ) / tDen + (tc2.1 : ℝ) / tDen := add_div _ _ _
  rw [hr]
  have h1 : ∀ a b c d : ℝ, a * b * (c * d) = a * c * (b * d) := fun _ _ _ _ => by ring
  rw [h1, ← Real.exp_add]
  congr 2
  ring

private theorem gTermFun_mul_div_tilt (dm z0 d : ℝ) (tDen : ℕ) (tc1 tc2 : ℕ × ℤ) (z : ℝ) :
    gTermFun dm z0 tDen tc1 z * gTermFun dm z0 tDen tc2 z * (tilt d z)⁻¹ =
      ((tc1.2 : ℝ) / 2 ^ 20) * ((tc2.2 : ℝ) / 2 ^ 20) *
        gAtom (((tc1.1 + tc2.1 : ℕ) : ℝ) / tDen)
              ((((tc1.1 + tc2.1 : ℕ) : ℝ) / tDen) * z0 + dm - d)
              (-(((tc1.1 + tc2.1 : ℕ) : ℝ) / tDen) * z0 ^ 2 / 2 - 3 * dm ^ 2 / 8 + d ^ 2 / 2) z := by
  rw [gTermFun_mul]
  unfold gAtom tilt
  rw [← Real.exp_neg, mul_assoc, ← Real.exp_add]
  congr 2
  ring

private theorem kGaussSumA_le (dmNum dmDen tDen : ℕ) (z0Num : ℤ)
    (hdm : 0 < dmDen) (htd : 0 < tDen) (terms : List (ℕ × ℤ)) :
    val (kGaussSumA dmNum dmDen tDen z0Num terms) ≤
      ∫ z, gSumFun ((dmNum : ℝ) / dmDen) ((z0Num : ℝ) / 64) tDen terms z ∂noise := by
  induction terms with
  | nil =>
    simp [kGaussSumA, gSumFun, val]
  | cons tc rest ih =>
    rcases tc with ⟨tNum, cInt⟩
    simp only [kGaussSumA, val_add, gSumFun]
    rw [integral_add (integrable_gTermFun _ _ _ _) (integrable_gSumFun _ _ _ _)]
    refine add_le_add ?_ ih
    set dm : ℝ := (dmNum : ℝ) / dmDen
    set z0 : ℝ := (z0Num : ℝ) / 64
    set uNum : ℤ := (tNum : ℤ) * z0Num * (dmDen : ℤ) + 32 * (dmNum : ℤ) * (tDen : ℤ)
    set uDen : ℕ := 64 * (tDen * dmDen)
    set vNum : ℤ := -((tNum : ℤ) * z0Num * z0Num * (dmDen : ℤ) * (dmDen : ℤ) +
        1536 * (tDen : ℤ) * (dmNum : ℤ) * (dmNum : ℤ))
    set vDen : ℕ := 8192 * (tDen * (dmDen * dmDen))
    have hud : 0 < uDen := by positivity
    have hvd : 0 < vDen := by positivity
    have ha := atomDnUp_sound tNum tDen uNum uDen vNum vDen htd hud hvd
    have hu_eq : (uNum : ℝ) / uDen = ((tNum : ℝ) / tDen) * z0 + dm / 2 := by
      unfold uNum uDen dm z0
      have htdr : (0 : ℝ) < tDen := by exact_mod_cast htd
      have hdmr : (0 : ℝ) < dmDen := by exact_mod_cast hdm
      push_cast; field_simp; ring
    have hv_eq : (vNum : ℝ) / vDen = -((tNum : ℝ) / tDen) * z0 ^ 2 / 2 - 3 * dm ^ 2 / 16 := by
      unfold vNum vDen dm z0
      have htdr : (0 : ℝ) < tDen := by exact_mod_cast htd
      have hdmr : (0 : ℝ) < dmDen := by exact_mod_cast hdm
      push_cast; field_simp; ring
    have hint : ∫ z, gTermFun dm z0 tDen (tNum, cInt) z ∂noise =
        ((cInt : ℝ) / 2 ^ 20) *
          (Real.exp ((vNum : ℝ) / vDen + ((uNum : ℝ) / uDen) ^ 2 / (2 * (1 + (tNum : ℝ) / tDen))) /
            Real.sqrt (1 + (tNum : ℝ) / tDen)) := by
      unfold gTermFun
      rw [integral_const_mul, gAtom_mean (by positivity), hu_eq, hv_eq]
    rw [hint]
    exact mulCScaledDn_le cInt (atomDnUp tNum tDen uNum uDen vNum vDen).1
      (atomDnUp tNum tDen uNum uDen vNum vDen).2 ha.1 ha.2

private theorem integrable_row_prod (dm z0 d w : ℝ) (tDen : ℕ) (tc1 : ℕ × ℤ)
    (all : List (ℕ × ℤ)) :
    Integrable (fun z => gTermFun dm z0 tDen tc1 z * gSumFun dm z0 tDen all z *
        (w * (tilt d z)⁻¹ + 1)) noise := by
  induction all with
  | nil =>
    simp only [gSumFun, mul_zero, zero_mul]
    exact integrable_zero _ _ _
  | cons tc2 rest ih =>
    have hsplit : (fun z => gTermFun dm z0 tDen tc1 z *
        (gTermFun dm z0 tDen tc2 z + gSumFun dm z0 tDen rest z) * (w * (tilt d z)⁻¹ + 1)) =
      (fun z => (w * (gTermFun dm z0 tDen tc1 z * gTermFun dm z0 tDen tc2 z * (tilt d z)⁻¹) +
                 gTermFun dm z0 tDen tc1 z * gTermFun dm z0 tDen tc2 z) +
                gTermFun dm z0 tDen tc1 z * gSumFun dm z0 tDen rest z * (w * (tilt d z)⁻¹ + 1)) := by
      funext z; ring
    simp only [gSumFun]
    rw [hsplit]
    have i1 : Integrable (fun z => gTermFun dm z0 tDen tc1 z * gTermFun dm z0 tDen tc2 z *
        (tilt d z)⁻¹) noise := by
      simp_rw [gTermFun_mul_div_tilt]
      exact (integrable_gAtom (by positivity) _ _).const_mul _
    have i2 : Integrable (fun z => gTermFun dm z0 tDen tc1 z * gTermFun dm z0 tDen tc2 z) noise := by
      simp_rw [gTermFun_mul]
      exact (integrable_gAtom (by positivity) _ _).const_mul _
    exact ((i1.const_mul w).add i2).add ih

private theorem le_kGaussRowB (dNum dmNum dmDen wNum wDen tDen : ℕ) (z0Num : ℤ)
    (hdm : 0 < dmDen) (hwd : 0 < wDen) (htd : 0 < tDen)
    (t1 : ℕ) (c1 : ℤ) (all : List (ℕ × ℤ)) :
    let dm : ℝ := (dmNum : ℝ) / dmDen
    let z0 : ℝ := (z0Num : ℝ) / 64
    let d : ℝ := 2 * (dNum : ℝ) / dmDen
    let w : ℝ := (wNum : ℝ) / wDen
    ∫ z, gTermFun dm z0 tDen (t1, c1) z * gSumFun dm z0 tDen all z *
        (w * (tilt d z)⁻¹ + 1) ∂noise ≤
      val (kGaussRowB dNum dmNum dmDen wNum wDen tDen z0Num t1 c1 all) := by
  intro dm z0 d w
  induction all with
  | nil =>
    simp [kGaussRowB, gSumFun, val]
  | cons tc2 rest ih =>
    rcases tc2 with ⟨t2, c2⟩
    simp only [kGaussRowB, val_add, gSumFun]
    have i1 : Integrable (fun z => gTermFun dm z0 tDen (t1, c1) z * gTermFun dm z0 tDen (t2, c2) z *
        (tilt d z)⁻¹) noise := by
      simp_rw [gTermFun_mul_div_tilt]
      exact (integrable_gAtom (by positivity) _ _).const_mul _
    have i2 : Integrable (fun z => gTermFun dm z0 tDen (t1, c1) z * gTermFun dm z0 tDen (t2, c2) z) noise := by
      simp_rw [gTermFun_mul]
      exact (integrable_gAtom (by positivity) _ _).const_mul _
    have i12 : Integrable (fun z => w * (gTermFun dm z0 tDen (t1, c1) z * gTermFun dm z0 tDen (t2, c2) z *
        (tilt d z)⁻¹) + gTermFun dm z0 tDen (t1, c1) z * gTermFun dm z0 tDen (t2, c2) z) noise :=
      (i1.const_mul w).add i2
    have hsplit : (fun z => gTermFun dm z0 tDen (t1, c1) z *
        (gTermFun dm z0 tDen (t2, c2) z + gSumFun dm z0 tDen rest z) * (w * (tilt d z)⁻¹ + 1)) =
      (fun z => (w * (gTermFun dm z0 tDen (t1, c1) z * gTermFun dm z0 tDen (t2, c2) z * (tilt d z)⁻¹) +
                 gTermFun dm z0 tDen (t1, c1) z * gTermFun dm z0 tDen (t2, c2) z) +
                gTermFun dm z0 tDen (t1, c1) z * gSumFun dm z0 tDen rest z * (w * (tilt d z)⁻¹ + 1)) := by
      funext z; ring
    rw [hsplit, integral_add i12 (integrable_row_prod dm z0 d w tDen (t1, c1) rest)]
    refine add_le_add ?_ ih
    rw [integral_add (i1.const_mul w) i2, integral_const_mul]
    set tNum := t1 + t2
    set uDen : ℕ := 64 * (tDen * dmDen)
    set vDen : ℕ := 8192 * (tDen * (dmDen * dmDen))
    set uYNum : ℤ := (tNum : ℤ) * z0Num * (dmDen : ℤ) + 64 * (dmNum : ℤ) * (tDen : ℤ)
    set vYNum : ℤ := -((tNum : ℤ) * z0Num * z0Num * (dmDen : ℤ) * (dmDen : ℤ) +
        3072 * (tDen : ℤ) * (dmNum : ℤ) * (dmNum : ℤ))
    set uXNum : ℤ := (tNum : ℤ) * z0Num * (dmDen : ℤ) +
        64 * ((dmNum : ℤ) - 2 * (dNum : ℤ)) * (tDen : ℤ)
    set vXNum : ℤ := 16384 * (tDen : ℤ) * (dNum : ℤ) * (dNum : ℤ) + vYNum
    have hud : 0 < uDen := by positivity
    have hvd : 0 < vDen := by positivity
    have hy := atomDnUp_sound tNum tDen uYNum uDen vYNum vDen htd hud hvd
    have hx := atomDnUp_sound tNum tDen uXNum uDen vXNum vDen htd hud hvd
    have htdr : (0 : ℝ) < tDen := by exact_mod_cast htd
    have hdmr : (0 : ℝ) < dmDen := by exact_mod_cast hdm
    have hwdr : (0 : ℝ) < wDen := by exact_mod_cast hwd
    have huY : (uYNum : ℝ) / uDen = ((tNum : ℝ) / tDen) * z0 + dm := by
      unfold uYNum uDen dm z0; push_cast; field_simp
    have hvY : (vYNum : ℝ) / vDen = -((tNum : ℝ) / tDen) * z0 ^ 2 / 2 - 3 * dm ^ 2 / 8 := by
      unfold vYNum vDen dm z0; push_cast; field_simp; ring
    have huX : (uXNum : ℝ) / uDen = ((tNum : ℝ) / tDen) * z0 + dm - d := by
      unfold uXNum uDen dm z0 d; push_cast; field_simp; ring
    have hvX : (vXNum : ℝ) / vDen =
        -((tNum : ℝ) / tDen) * z0 ^ 2 / 2 - 3 * dm ^ 2 / 8 + d ^ 2 / 2 := by
      unfold vXNum vYNum vDen dm z0 d; push_cast; field_simp; ring
    set EX := Real.exp ((vXNum : ℝ) / vDen + ((uXNum : ℝ) / uDen) ^ 2 / (2 * (1 + (tNum : ℝ) / tDen))) /
        Real.sqrt (1 + (tNum : ℝ) / tDen)
    set EY := Real.exp ((vYNum : ℝ) / vDen + ((uYNum : ℝ) / uDen) ^ 2 / (2 * (1 + (tNum : ℝ) / tDen))) /
        Real.sqrt (1 + (tNum : ℝ) / tDen)
    have hI1 : ∫ z, gTermFun dm z0 tDen (t1, c1) z * gTermFun dm z0 tDen (t2, c2) z * (tilt d z)⁻¹ ∂noise =
        ((c1 : ℝ) / 2 ^ 20) * ((c2 : ℝ) / 2 ^ 20) * EX := by
      simp_rw [gTermFun_mul_div_tilt]
      rw [integral_const_mul, gAtom_mean (by positivity)]
      unfold EX; rw [huX, hvX]
    have hI2 : ∫ z, gTermFun dm z0 tDen (t1, c1) z * gTermFun dm z0 tDen (t2, c2) z ∂noise =
        ((c1 : ℝ) / 2 ^ 20) * ((c2 : ℝ) / 2 ^ 20) * EY := by
      simp_rw [gTermFun_mul]
      rw [integral_const_mul, gAtom_mean (by positivity)]
      unfold EY; rw [huY, hvY]
    rw [hI1, hI2]
    have hfac : w * (((c1 : ℝ) / 2 ^ 20) * ((c2 : ℝ) / 2 ^ 20) * EX) +
        ((c1 : ℝ) / 2 ^ 20) * ((c2 : ℝ) / 2 ^ 20) * EY =
        ((c1 : ℝ) / 2 ^ 20) * ((c2 : ℝ) / 2 ^ 20) * (w * EX + EY) := by ring
    rw [hfac]
    set xDn := (atomDnUp tNum tDen uXNum uDen vXNum vDen).1
    set xUp := (atomDnUp tNum tDen uXNum uDen vXNum vDen).2
    set yDn := (atomDnUp tNum tDen uYNum uDen vYNum vDen).1
    set yUp := (atomDnUp tNum tDen uYNum uDen vYNum vDen).2
    have hbDn : val ((wNum * xDn / wDen + yDn : ℕ) : ℤ) ≤ w * EX + EY := by
      rw [Nat.cast_add, val_add]
      refine add_le_add ?_ hy.1
      have hd1 : val ((wNum * xDn / wDen : ℕ) : ℤ) ≤ val ((wNum * xDn : ℕ) : ℤ) / wDen := by
        rw [Int.natCast_div]
        exact val_ediv_le _ (by exact_mod_cast hwd)
      refine hd1.trans ?_
      have hd2 : val ((wNum * xDn : ℕ) : ℤ) / wDen = w * val (xDn : ℤ) := by
        unfold val w; push_cast; ring
      rw [hd2]
      exact mul_le_mul_of_nonneg_left hx.1 (by unfold w; positivity)
    have hbUp : w * EX + EY ≤ val ((cdiv (wNum * xUp) wDen + yUp : ℕ) : ℤ) := by
      rw [Nat.cast_add, val_add]
      refine add_le_add ?_ hy.2
      have hd1 : val ((wNum * xUp : ℕ) : ℤ) / wDen ≤ val ((cdiv (wNum * xUp) wDen : ℕ) : ℤ) := by
        rw [← cdiv_cast _ hwd]
        exact le_val_ediv_up _ (by exact_mod_cast hwd)
      refine le_trans ?_ hd1
      have hd2 : val ((wNum * xUp : ℕ) : ℤ) / wDen = w * val (xUp : ℤ) := by
        unfold val w; push_cast; ring
      rw [hd2]
      exact mul_le_mul_of_nonneg_left hx.2 (by unfold w; positivity)
    exact le_mulProdUp c1 c2 _ _ hbDn hbUp

private theorem integrable_sum_prod (dm z0 d w : ℝ) (tDen : ℕ)
    (all rows : List (ℕ × ℤ)) :
    Integrable (fun z => gSumFun dm z0 tDen rows z * gSumFun dm z0 tDen all z *
        (w * (tilt d z)⁻¹ + 1)) noise := by
  induction rows with
  | nil =>
    simp only [gSumFun, zero_mul]
    exact integrable_zero _ _ _
  | cons tc1 rest ih =>
    simp only [gSumFun]
    have hsplit : (fun z => (gTermFun dm z0 tDen tc1 z + gSumFun dm z0 tDen rest z) *
        gSumFun dm z0 tDen all z * (w * (tilt d z)⁻¹ + 1)) =
      (fun z => gTermFun dm z0 tDen tc1 z * gSumFun dm z0 tDen all z * (w * (tilt d z)⁻¹ + 1) +
        gSumFun dm z0 tDen rest z * gSumFun dm z0 tDen all z * (w * (tilt d z)⁻¹ + 1)) := by
      funext z; ring
    rw [hsplit]
    exact (integrable_row_prod dm z0 d w tDen tc1 all).add ih

private theorem le_kGaussSumB (dNum dmNum dmDen wNum wDen tDen : ℕ) (z0Num : ℤ)
    (hdm : 0 < dmDen) (hwd : 0 < wDen) (htd : 0 < tDen)
    (all rows : List (ℕ × ℤ)) :
    let dm : ℝ := (dmNum : ℝ) / dmDen
    let z0 : ℝ := (z0Num : ℝ) / 64
    let d : ℝ := 2 * (dNum : ℝ) / dmDen
    let w : ℝ := (wNum : ℝ) / wDen
    ∫ z, gSumFun dm z0 tDen rows z * gSumFun dm z0 tDen all z *
        (w * (tilt d z)⁻¹ + 1) ∂noise ≤
      val (kGaussSumB dNum dmNum dmDen wNum wDen tDen z0Num all rows) := by
  intro dm z0 d w
  induction rows with
  | nil =>
    simp [kGaussSumB, gSumFun, val]
  | cons tc1 rest ih =>
    rcases tc1 with ⟨t1, c1⟩
    simp only [kGaussSumB, val_add, gSumFun]
    have hsplit : (fun z => (gTermFun dm z0 tDen (t1, c1) z + gSumFun dm z0 tDen rest z) *
        gSumFun dm z0 tDen all z * (w * (tilt d z)⁻¹ + 1)) =
      (fun z => gTermFun dm z0 tDen (t1, c1) z * gSumFun dm z0 tDen all z * (w * (tilt d z)⁻¹ + 1) +
        gSumFun dm z0 tDen rest z * gSumFun dm z0 tDen all z * (w * (tilt d z)⁻¹ + 1)) := by
      funext z; ring
    rw [hsplit, integral_add (integrable_row_prod dm z0 d w tDen (t1, c1) all)
        (integrable_sum_prod dm z0 d w tDen all rest)]
    exact add_le_add (le_kGaussRowB dNum dmNum dmDen wNum wDen tDen z0Num hdm hwd htd t1 c1 all) ih

theorem kGaussIntervalFixDn_sound (d0Num d1Num dDen wNum wDen tDen : ℕ) (z0Num : ℤ)
    (terms : List (ℕ × ℤ))
    (hdd : 0 < dDen) (hwd : 0 < wDen) (htd : 0 < tDen)
    {d : ℝ} (hd : d ∈ Icc ((d0Num : ℝ) / dDen) ((d1Num : ℝ) / dDen)) :
    val (kGaussIntervalFixDn d0Num d1Num dDen wNum wDen tDen z0Num terms : ℤ) ≤
      cross d ((wNum : ℝ) / wDen) 1 := by
  set dmNum := d0Num + d1Num
  set dmDen := 2 * dDen
  set dm : ℝ := (dmNum : ℝ) / dmDen
  set z0 : ℝ := (z0Num : ℝ) / 64
  set w : ℝ := (wNum : ℝ) / wDen
  set d0 : ℝ := (d0Num : ℝ) / dDen
  set d1 : ℝ := (d1Num : ℝ) / dDen
  have hdm : 0 < dmDen := by positivity
  have hw0 : 0 ≤ w := by unfold w; positivity
  set termA := kGaussSumA dmNum dmDen tDen z0Num terms
  set termB0 := kGaussSumB d0Num dmNum dmDen wNum wDen tDen z0Num terms terms
  set termB1 :=
    if Nat.beq d0Num d1Num then termB0
    else kGaussSumB d1Num dmNum dmDen wNum wDen tDen z0Num terms terms
  set inner := 2 * termA - max termB0 termB1
  have htermB1 : termB1 = kGaussSumB d1Num dmNum dmDen wNum wDen tDen z0Num terms terms := by
    unfold termB1
    split_ifs with heq
    · have : d0Num = d1Num := by simpa [Nat.beq_eq] using heq
      subst this; rfl
    · rfl
  unfold kGaussIntervalFixDn
  dsimp only
  change val ((if inner ≤ 0 then (0 : ℕ)
      else inner.toNat * (d0Num * d0Num) * wNum / (dDen * dDen * wDen) : ℕ) : ℤ) ≤ cross d w 1
  split_ifs with hinner
  · simp only [Nat.cast_zero, val, Int.cast_zero, zero_div]
    unfold cross
    exact integral_nonneg fun z => by unfold inward; have := tilt_pos d z; positivity
  · push_neg at hinner
    set G : ℝ → ℝ := gSumFun dm z0 tDen terms
    set X : ℝ → ℝ := fun z => G z ^ 2 * (tilt d z)⁻¹
    set Y : ℝ → ℝ := fun z => G z ^ 2
    have hI0 : Integrable (fun z => G z ^ 2 * (w * (tilt d0 z)⁻¹ + 1)) noise := by
      simpa only [sq] using integrable_sum_prod dm z0 d0 w tDen terms terms
    have hI1 : Integrable (fun z => G z ^ 2 * (w * (tilt d1 z)⁻¹ + 1)) noise := by
      simpa only [sq] using integrable_sum_prod dm z0 d1 w tDen terms terms
    have iY : Integrable Y noise := by
      simpa only [Y, sq, zero_mul, zero_add, mul_one] using
        integrable_sum_prod dm z0 d0 0 tDen terms terms
    have iX : Integrable X noise := by
      have hX0 : Integrable (fun z => G z ^ 2 * (tilt d0 z)⁻¹) noise := by
        have hsum := integrable_sum_prod dm z0 d0 1 tDen terms terms
        have hsub : (fun z => G z ^ 2 * (tilt d0 z)⁻¹) =
            fun z => G z * G z * (1 * (tilt d0 z)⁻¹ + 1) - G z ^ 2 := by
          funext z; ring
        rw [hsub]; exact hsum.sub iY
      have hX1 : Integrable (fun z => G z ^ 2 * (tilt d1 z)⁻¹) noise := by
        have hsum := integrable_sum_prod dm z0 d1 1 tDen terms terms
        have hsub : (fun z => G z ^ 2 * (tilt d1 z)⁻¹) =
            fun z => G z * G z * (1 * (tilt d1 z)⁻¹ + 1) - G z ^ 2 := by
          funext z; ring
        rw [hsub]; exact hsum.sub iY
      obtain ⟨lam, hlam, hcvx⟩ := tilt_inv_convex hd
      have hdom : Integrable (fun z => (1 - lam) * (G z ^ 2 * (tilt d0 z)⁻¹) +
          lam * (G z ^ 2 * (tilt d1 z)⁻¹)) noise :=
        (hX0.const_mul (1 - lam)).add (hX1.const_mul lam)
      refine hdom.mono' ?_ ?_
      · exact (iY.aestronglyMeasurable).mul
          (Measurable.aestronglyMeasurable (by unfold tilt; fun_prop))
      · filter_upwards with z
        have ht : 0 < (tilt d z)⁻¹ := inv_pos.mpr (tilt_pos d z)
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (sq_nonneg _) ht.le)]
        have := mul_le_mul_of_nonneg_left (hcvx z) (sq_nonneg (G z))
        linarith
    have hbt := binary_test_one d w hw0 G X Y (integrable_gSumFun dm z0 tDen terms) iX iY
      (fun z => by unfold X; rw [mul_assoc, inv_mul_cancel₀ (tilt_pos d z).ne', mul_one])
      (fun _ => rfl)
    have hA : val termA ≤ ∫ z, G z ∂noise := kGaussSumA_le dmNum dmDen tDen z0Num hdm htd terms
    have hd0_eq : 2 * (d0Num : ℝ) / dmDen = d0 := by
      unfold dmDen d0; push_cast; field_simp
    have hd1_eq : 2 * (d1Num : ℝ) / dmDen = d1 := by
      unfold dmDen d1; push_cast; field_simp
    have hB0 : ∫ z, G z ^ 2 * (w * (tilt d0 z)⁻¹ + 1) ∂noise ≤ val termB0 := by
      have h := le_kGaussSumB d0Num dmNum dmDen wNum wDen tDen z0Num hdm hwd htd terms terms
      simpa only [G, dm, z0, w, hd0_eq, sq] using h
    have hB1 : ∫ z, G z ^ 2 * (w * (tilt d1 z)⁻¹ + 1) ∂noise ≤ val termB1 := by
      rw [htermB1]
      have h := le_kGaussSumB d1Num dmNum dmDen wNum wDen tDen z0Num hdm hwd htd terms terms
      simpa only [G, dm, z0, w, hd1_eq, sq] using h
    have hB : w * (∫ z, X z ∂noise) + ∫ z, Y z ∂noise ≤ val (max termB0 termB1) := by
      obtain ⟨lam, hlam, hcvx⟩ := tilt_inv_convex hd
      have hsum : w * (∫ z, X z ∂noise) + ∫ z, Y z ∂noise =
          ∫ z, G z ^ 2 * (w * (tilt d z)⁻¹ + 1) ∂noise := by
        rw [← integral_const_mul, ← integral_add (iX.const_mul w) iY]
        congr 1; funext z; unfold X Y; ring
      rw [hsum]
      have hpt : ∀ z, G z ^ 2 * (w * (tilt d z)⁻¹ + 1) ≤
          (1 - lam) * (G z ^ 2 * (w * (tilt d0 z)⁻¹ + 1)) +
          lam * (G z ^ 2 * (w * (tilt d1 z)⁻¹ + 1)) := by
        intro z
        have h1 := mul_le_mul_of_nonneg_left (hcvx z) (mul_nonneg (sq_nonneg (G z)) hw0)
        linarith
      have hIntL : Integrable (fun z => G z ^ 2 * (w * (tilt d z)⁻¹ + 1)) noise := by
        have h := (iX.const_mul w).add iY
        refine h.congr (Eventually.of_forall fun z => ?_)
        simp only [Pi.add_apply, X, Y]; ring
      have hIntR : Integrable (fun z => (1 - lam) * (G z ^ 2 * (w * (tilt d0 z)⁻¹ + 1)) +
          lam * (G z ^ 2 * (w * (tilt d1 z)⁻¹ + 1))) noise :=
        (hI0.const_mul (1 - lam)).add (hI1.const_mul lam)
      have hmono := integral_mono hIntL hIntR hpt
      rw [integral_add (hI0.const_mul (1 - lam)) (hI1.const_mul lam),
          integral_const_mul, integral_const_mul] at hmono
      have hm0 : val termB0 ≤ val (max termB0 termB1) := val_le (le_max_left _ _)
      have hm1 : val termB1 ≤ val (max termB0 termB1) := val_le (le_max_right _ _)
      have h1ml : 0 ≤ 1 - lam := by linarith [hlam.2]
      have hcomb : (1 - lam) * (∫ z, G z ^ 2 * (w * (tilt d0 z)⁻¹ + 1) ∂noise) +
          lam * (∫ z, G z ^ 2 * (w * (tilt d1 z)⁻¹ + 1) ∂noise) ≤ val (max termB0 termB1) := by
        nlinarith [hB0, hB1, hm0, hm1, h1ml, hlam.1]
      exact hmono.trans hcomb
    have hinner_val : val inner ≤ 2 * (∫ z, G z ∂noise) - (w * (∫ z, X z ∂noise) + ∫ z, Y z ∂noise) := by
      have hsub : val inner = 2 * val termA - val (max termB0 termB1) := by
        unfold inner val; push_cast; ring
      linarith
    have hden_pos : 0 < dDen * dDen * wDen := by positivity
    have hdiv : val ((inner.toNat * (d0Num * d0Num) * wNum / (dDen * dDen * wDen) : ℕ) : ℤ) ≤
        val inner * (d0 ^ 2 * w) := by
      have h1 : val ((inner.toNat * (d0Num * d0Num) * wNum / (dDen * dDen * wDen) : ℕ) : ℤ) ≤
          val ((inner.toNat * (d0Num * d0Num) * wNum : ℕ) : ℤ) / ((dDen * dDen * wDen : ℕ) : ℝ) := by
        rw [Int.natCast_div]
        exact val_ediv_le _ (by exact_mod_cast hden_pos)
      refine h1.trans (le_of_eq ?_)
      have hi : (inner.toNat : ℤ) = inner := Int.toNat_of_nonneg hinner.le
      unfold val d0 w
      have hddr : (0 : ℝ) < dDen := by exact_mod_cast hdd
      have hwdr : (0 : ℝ) < wDen := by exact_mod_cast hwd
      push_cast
      have hir : (inner.toNat : ℝ) = (inner : ℝ) := by exact_mod_cast hi
      rw [hir]
      field_simp
    have hd0_nn : 0 ≤ d0 := by unfold d0; positivity
    have hd_sq : d0 ^ 2 ≤ d ^ 2 := pow_le_pow_left₀ hd0_nn hd.1 2
    have hval_nn : 0 ≤ val inner := val_nonneg hinner.le
    calc val ((inner.toNat * (d0Num * d0Num) * wNum / (dDen * dDen * wDen) : ℕ) : ℤ)
        ≤ val inner * (d0 ^ 2 * w) := hdiv
      _ ≤ (2 * (∫ z, G z ∂noise) - (w * (∫ z, X z ∂noise) + ∫ z, Y z ∂noise)) * (d ^ 2 * w) := by
          have h1 : val inner * (d0 ^ 2 * w) ≤ val inner * (d ^ 2 * w) :=
            mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hd_sq hw0) hval_nn
          have h2 : val inner * (d ^ 2 * w) ≤
              (2 * (∫ z, G z ∂noise) - (w * (∫ z, X z ∂noise) + ∫ z, Y z ∂noise)) * (d ^ 2 * w) :=
            mul_le_mul_of_nonneg_right hinner_val (by positivity)
          exact h1.trans h2
      _ ≤ cross d w 1 := by linarith [hbt]

/-! ### Section 4: Basic `cross` properties and zero-Leibniz-rule Taylor upper bound -/

theorem cross_nonneg (d p q : ℝ) (hp : 0 ≤ p) (hq : 0 ≤ q) : 0 ≤ cross d p q := by
  unfold cross
  exact integral_nonneg fun z => by unfold inward; have := tilt_pos d z; positivity

theorem cross_scale (d c p q : ℝ) (hc : 0 < c) : cross d (c * p) (c * q) = c * cross d p q := by
  unfold cross
  rw [← integral_const_mul]
  congr 1
  funext z
  unfold inward
  have h1 : c * p + c * q * tilt d z = c * (p + q * tilt d z) := by ring
  rw [h1]
  have hcne : c ≠ 0 := hc.ne'
  by_cases h0 : p + q * tilt d z = 0
  · simp [h0]
  · field_simp

theorem cross_concave_left (d q : ℝ) (hq : 0 < q) :
    ConcaveOn ℝ (Ici (0 : ℝ)) (fun p => cross d p q) := by
  refine ⟨convex_Ici 0, fun p0 hp0 p1 hp1 a b ha hb hab => ?_⟩
  simp only [smul_eq_mul]
  have hp0' : 0 ≤ p0 := hp0
  have hp1' : 0 ≤ p1 := hp1
  unfold cross
  rw [← integral_const_mul, ← integral_const_mul,
      ← integral_add ((inward_integrable d hp0' hq.le).const_mul a)
                     ((inward_integrable d hp1' hq.le).const_mul b)]
  refine integral_mono
    (((inward_integrable d hp0' hq.le).const_mul a).add
     ((inward_integrable d hp1' hq.le).const_mul b))
    (inward_integrable d (by nlinarith) hq.le) fun z => ?_
  set r := q * tilt d z
  have hr : 0 < r := mul_pos hq (tilt_pos d z)
  show a * inward p0 r d + b * inward p1 r d ≤ inward (a * p0 + b * p1) r d
  unfold inward
  have hd0 : 0 < p0 + r := by linarith
  have hd1 : 0 < p1 + r := by linarith
  have hdp : 0 < a * p0 + b * p1 + r := by nlinarith
  have hdiff :
      d ^ 2 * (a * p0 + b * p1) * r / (a * p0 + b * p1 + r) -
      (a * (d ^ 2 * p0 * r / (p0 + r)) + b * (d ^ 2 * p1 * r / (p1 + r))) =
      a * b * r ^ 2 * d ^ 2 * (p1 - p0) ^ 2 / ((a * p0 + b * p1 + r) * (p0 + r) * (p1 + r)) := by
    field_simp
    have hb_eq : b = 1 - a := by linarith
    rw [hb_eq]
    ring
  have hnn : 0 ≤ a * b * r ^ 2 * d ^ 2 * (p1 - p0) ^ 2 /
      ((a * p0 + b * p1 + r) * (p0 + r) * (p1 + r)) := by positivity
  linarith

/-- Elementary 1D Taylor upper bound from a uniform upper bound on the second derivative. -/
theorem taylor_upper_of_deriv2 {a b M : ℝ} {f f' f'' : ℝ → ℝ}
    (hf : ∀ s ∈ Icc a b, HasDerivAt f (f' s) s)
    (hf' : ∀ s ∈ Icc a b, HasDerivAt f' (f'' s) s)
    (hM : ∀ s ∈ Icc a b, f'' s ≤ M)
    {d t : ℝ} (hd : d ∈ Icc a b) (ht : t ∈ Icc a b) :
    f t ≤ f d + f' d * (t - d) + M / 2 * (t - d) ^ 2 := by
  set h : ℝ → ℝ := fun s => f d + f' d * (s - d) + M / 2 * (s - d) ^ 2 - f s
  set h' : ℝ → ℝ := fun s => f' d + M * (s - d) - f' s
  have hh : ∀ s ∈ Icc a b, HasDerivAt h (h' s) s := by
    intro s hs
    have h1 := ((hasDerivAt_id s).sub_const d).const_mul (f' d)
    have h2 := (((hasDerivAt_id s).sub_const d).pow 2).const_mul (M / 2)
    have h3 := ((hasDerivAt_const s (f d)).add h1).add h2
    refine (h3.sub (hf s hs)).congr_deriv ?_
    simp only [h', id_eq]; ring
  have hh' : ∀ s ∈ Icc a b, HasDerivAt h' (M - f'' s) s := by
    intro s hs
    have h1 := ((hasDerivAt_id s).sub_const d).const_mul M
    have h2 := (hasDerivAt_const s (f' d)).add h1
    refine (h2.sub (hf' s hs)).congr_deriv ?_
    ring
  have hm_h' : MonotoneOn h' (Icc a b) := by
    refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc a b)
      (fun s hs => (hh' s hs).continuousAt.continuousWithinAt)
      (fun s hs => (hh' s (interior_subset hs)).hasDerivWithinAt)
      (fun s hs => ?_)
    linarith [hM s (interior_subset hs)]
  have hh'd : h' d = 0 := by simp [h']
  have hhd : h d = 0 := by simp [h]
  rcases le_total d t with hdt | htd
  · have hm : MonotoneOn h (Icc d b) := by
      refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc d b)
        (fun s hs => (hh s ⟨hd.1.trans hs.1, hs.2⟩).continuousAt.continuousWithinAt)
        (fun s hs => (hh s ⟨hd.1.trans (interior_subset hs).1, (interior_subset hs).2⟩).hasDerivWithinAt)
        (fun s hs => ?_)
      have hsi : s ∈ Icc d b := interior_subset hs
      have := hm_h' hd ⟨hd.1.trans hsi.1, hsi.2⟩ hsi.1
      linarith
    have := hm ⟨le_rfl, hd.2⟩ ⟨hdt, ht.2⟩ hdt
    simp only [h, hhd] at this
    linarith
  · have hm : AntitoneOn h (Icc a d) := by
      refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Icc a d)
        (fun s hs => (hh s ⟨hs.1, hs.2.trans hd.2⟩).continuousAt.continuousWithinAt)
        (fun s hs => (hh s ⟨(interior_subset hs).1, (interior_subset hs).2.trans hd.2⟩).hasDerivWithinAt)
        (fun s hs => ?_)
      have hsi : s ∈ Icc a d := interior_subset hs
      have := hm_h' ⟨hsi.1, hsi.2.trans hd.2⟩ hd hsi.2
      linarith
    have := hm ⟨ht.1, htd⟩ ⟨hd.1, le_rfl⟩ htd
    simp only [h, hhd] at this
    linarith

/-- Elementary uniform second-derivative bound constant on `[s0, s1]`, matching `debitAt`! -/
def Kbox (s0 s1 : ℝ) : ℝ :=
  (2 / 5) * Real.exp (-(s0 ^ 2 / 8)) *
    ((2 / s0) * max 0 (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16)
     + s1 * (s1 ^ 2 - 8) / s0 ^ 2 + 4 * s1 ^ 2 / s0 ^ 3)

private theorem tendsto_exp_neg_mul_zero {a : ℝ} (ha : 0 < a) :
    Tendsto (fun y => Real.exp (-a * y)) atTop (𝓝 0) :=
  tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg (neg_lt_zero.mpr ha))

private theorem tendsto_mul_exp_neg_mul_zero {a : ℝ} (ha : 0 < a) :
    Tendsto (fun y => y * Real.exp (-a * y)) atTop (𝓝 0) := by
  have hc := (tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).comp (tendsto_id.const_mul_atTop ha)
  have hsc := hc.const_mul (1 / a)
  rw [mul_zero] at hsc
  refine hsc.congr fun y => ?_
  simp only [Function.comp_apply, id_eq, pow_one]
  have hane : a ≠ 0 := ha.ne'
  rw [show -(a * y) = -a * y by ring]
  field_simp

private theorem tendsto_sq_mul_exp_neg_mul_zero {a : ℝ} (ha : 0 < a) :
    Tendsto (fun y => y ^ 2 * Real.exp (-a * y)) atTop (𝓝 0) := by
  have hc := (tendsto_pow_mul_exp_neg_atTop_nhds_zero 2).comp (tendsto_id.const_mul_atTop ha)
  have hsc := hc.const_mul (1 / a ^ 2)
  rw [mul_zero] at hsc
  refine hsc.congr fun y => ?_
  simp only [Function.comp_apply, id_eq]
  have hane : a ≠ 0 := ha.ne'
  rw [show -(a * y) = -a * y by ring]
  field_simp

private theorem exp0_Ioi {a : ℝ} (ha : 0 < a) :
    IntegrableOn (fun y => Real.exp (-a * y)) (Ioi (0 : ℝ)) ∧
    ∫ y in Ioi (0 : ℝ), Real.exp (-a * y) = 1 / a := by
  have hF : ∀ y ∈ Ici (0 : ℝ),
      HasDerivAt (fun y => -(1 / a) * Real.exp (-a * y)) (Real.exp (-a * y)) y := by
    intro y _
    have h1 := ((hasDerivAt_id y).const_mul (-a)).exp.const_mul (-(1 / a))
    refine h1.congr_deriv ?_
    simp only [id_eq]
    have hane : a ≠ 0 := ha.ne'
    field_simp
  have hlim : Tendsto (fun y => -(1 / a) * Real.exp (-a * y)) atTop (𝓝 0) := by
    simpa [mul_zero] using (tendsto_exp_neg_mul_zero ha).const_mul (-(1 / a))
  have hnn : ∀ y ∈ Ioi (0 : ℝ), 0 ≤ Real.exp (-a * y) := fun _ _ => (Real.exp_pos _).le
  refine ⟨integrableOn_exp_mul_Ioi (neg_lt_zero.mpr ha) 0, ?_⟩
  rw [integral_Ioi_of_hasDerivAt_of_nonneg' hF hnn hlim]
  simp [Real.exp_zero]

private theorem exp1_Ioi {a : ℝ} (ha : 0 < a) :
    IntegrableOn (fun y => y * Real.exp (-a * y)) (Ioi (0 : ℝ)) ∧
    ∫ y in Ioi (0 : ℝ), y * Real.exp (-a * y) = 1 / a ^ 2 := by
  have hF : ∀ y ∈ Ici (0 : ℝ),
      HasDerivAt (fun y => -(y / a + 1 / a ^ 2) * Real.exp (-a * y))
        (y * Real.exp (-a * y)) y := by
    intro y _
    have h1 := (((hasDerivAt_id y).div_const a).add_const (1 / a ^ 2)).neg
    have h2 := ((hasDerivAt_id y).const_mul (-a)).exp
    refine (h1.mul h2).congr_deriv ?_
    simp only [id_eq, Pi.neg_apply]
    have hane : a ≠ 0 := ha.ne'
    field_simp; ring
  have hlim : Tendsto (fun y => -(y / a + 1 / a ^ 2) * Real.exp (-a * y)) atTop (𝓝 0) := by
    have hcomb := ((tendsto_mul_exp_neg_mul_zero ha).const_mul (-(1 / a))).add
        ((tendsto_exp_neg_mul_zero ha).const_mul (-(1 / a ^ 2)))
    simp only [mul_zero, add_zero] at hcomb
    refine hcomb.congr fun y => ?_; ring
  have hnn : ∀ y ∈ Ioi (0 : ℝ), 0 ≤ y * Real.exp (-a * y) :=
    fun y hy => mul_nonneg (le_of_lt hy) (Real.exp_pos _).le
  have hint : IntegrableOn (fun y => y * Real.exp (-a * y)) (Ioi (0 : ℝ)) := by
    have hb : -(a / 2) < 0 := by linarith
    refine ((integrableOn_exp_mul_Ioi hb 0).const_mul (2 / a)).mono'
      (Measurable.aestronglyMeasurable (by fun_prop)) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with y hy
    have hy0 : 0 ≤ y := le_of_lt hy
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg hy0 (Real.exp_pos _).le)]
    have he := Real.add_one_le_exp (a / 2 * y)
    have hsplit : Real.exp (-(a / 2) * y) = Real.exp (a / 2 * y) * Real.exp (-a * y) := by
      rw [← Real.exp_add]; congr 1; ring
    rw [hsplit]
    have h1 : y ≤ (2 / a) * Real.exp (a / 2 * y) := by
      have h2 : a / 2 * y ≤ Real.exp (a / 2 * y) := by linarith
      have h3 := mul_le_mul_of_nonneg_left h2 (show 0 ≤ 2 / a by positivity)
      have h4 : 2 / a * (a / 2 * y) = y := by field_simp [ha.ne']
      linarith
    have h5 := mul_le_mul_of_nonneg_right h1 (Real.exp_pos (-a * y)).le
    linarith
  refine ⟨hint, ?_⟩
  rw [integral_Ioi_of_hasDerivAt_of_nonneg' hF hnn hlim]
  simp [Real.exp_zero]

private theorem exp2_Ioi {a : ℝ} (ha : 0 < a) :
    IntegrableOn (fun y => y ^ 2 * Real.exp (-a * y)) (Ioi (0 : ℝ)) ∧
    ∫ y in Ioi (0 : ℝ), y ^ 2 * Real.exp (-a * y) = 2 / a ^ 3 := by
  have hF : ∀ y ∈ Ici (0 : ℝ),
      HasDerivAt (fun y => -(y ^ 2 / a + 2 * y / a ^ 2 + 2 / a ^ 3) * Real.exp (-a * y))
        (y ^ 2 * Real.exp (-a * y)) y := by
    intro y _
    have h1 := ((((hasDerivAt_id y).pow 2).div_const a).add
        (((hasDerivAt_id y).const_mul 2).div_const (a ^ 2))).add_const (2 / a ^ 3)
    have h2 := ((hasDerivAt_id y).const_mul (-a)).exp
    refine (h1.neg.mul h2).congr_deriv ?_
    simp only [id_eq, Pi.neg_apply, Pi.add_apply, Pi.pow_apply]
    have hane : a ≠ 0 := ha.ne'
    field_simp; ring
  have hlim : Tendsto (fun y => -(y ^ 2 / a + 2 * y / a ^ 2 + 2 / a ^ 3) * Real.exp (-a * y))
      atTop (𝓝 0) := by
    have hcomb := (((tendsto_sq_mul_exp_neg_mul_zero ha).const_mul (-(1 / a))).add
        ((tendsto_mul_exp_neg_mul_zero ha).const_mul (-(2 / a ^ 2)))).add
        ((tendsto_exp_neg_mul_zero ha).const_mul (-(2 / a ^ 3)))
    simp only [mul_zero, add_zero] at hcomb
    refine hcomb.congr fun y => ?_; ring
  have hnn : ∀ y ∈ Ioi (0 : ℝ), 0 ≤ y ^ 2 * Real.exp (-a * y) :=
    fun y _ => mul_nonneg (sq_nonneg y) (Real.exp_pos _).le
  have hint : IntegrableOn (fun y => y ^ 2 * Real.exp (-a * y)) (Ioi (0 : ℝ)) := by
    have hb : -(a / 2) < 0 := by linarith
    refine ((integrableOn_exp_mul_Ioi hb 0).const_mul (16 / a ^ 2)).mono'
      (Measurable.aestronglyMeasurable (by fun_prop)) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with y hy
    have hy0 : 0 ≤ y := le_of_lt hy
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (sq_nonneg y) (Real.exp_pos _).le)]
    have he := Real.add_one_le_exp (a / 4 * y)
    have hsq : (a / 4 * y) ^ 2 ≤ Real.exp (a / 2 * y) := by
      have h1 : (a / 4 * y) ^ 2 ≤ (Real.exp (a / 4 * y)) ^ 2 :=
        pow_le_pow_left₀ (by positivity) (by linarith) 2
      have h2 : (Real.exp (a / 4 * y)) ^ 2 = Real.exp (a / 2 * y) := by
        rw [sq, ← Real.exp_add]; congr 1; ring
      linarith
    have hsplit : Real.exp (-(a / 2) * y) = Real.exp (a / 2 * y) * Real.exp (-a * y) := by
      rw [← Real.exp_add]; congr 1; ring
    rw [hsplit]
    have h1 : y ^ 2 ≤ (16 / a ^ 2) * Real.exp (a / 2 * y) := by
      have h3 := mul_le_mul_of_nonneg_left hsq (show 0 ≤ 16 / a ^ 2 by positivity)
      have h4 : 16 / a ^ 2 * (a / 4 * y) ^ 2 = y ^ 2 := by field_simp [ha.ne']; ring
      linarith
    have h5 := mul_le_mul_of_nonneg_right h1 (Real.exp_pos (-a * y)).le
    linarith
  refine ⟨hint, ?_⟩
  rw [integral_Ioi_of_hasDerivAt_of_nonneg' hF hnn hlim]
  simp [Real.exp_zero]

private def gCross (p q y s : ℝ) : ℝ :=
  phi y * (s ^ 2 * Real.exp (-(s ^ 2 / 8))) *
    (p * q / (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)))

private theorem cross_eq_integral_gCross (s p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
    cross s p q = ∫ y, gCross p q y s := by
  unfold cross
  rw [noise, integral_gaussianReal_eq_integral_smul one_ne_zero]
  have e1 : (fun z => gaussianPDFReal 0 1 z • inward p (q * tilt s z) s) =
      fun z => phi z * inward p (q * tilt s z) s := by funext z; rfl
  rw [e1, ← integral_add_right_eq_self _ (s / 2)]
  congr 1; funext y
  unfold gCross inward tilt
  rw [phi_exp (y + s / 2), phi_exp y]
  have hE1 : Real.exp (-((y + s / 2) ^ 2 / 2)) =
      Real.exp (-(y ^ 2 / 2)) * Real.exp (-(s ^ 2 / 8)) * Real.exp (-(s * y / 2)) := by
    rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
  have hE2 : Real.exp (s * (y + s / 2) - s ^ 2 / 2) =
      Real.exp (s * y / 2) * (Real.exp (-(s * y / 2)))⁻¹ := by
    rw [← Real.exp_neg, ← Real.exp_add]; congr 1; ring
  rw [hE1, hE2]
  have hpos1 : 0 < Real.exp (-(s * y / 2)) := Real.exp_pos _
  have hpos2 : 0 < Real.exp (s * y / 2) := Real.exp_pos _
  have hden1 : 0 < p + q * (Real.exp (s * y / 2) * (Real.exp (-(s * y / 2)))⁻¹) := by positivity
  have hden2 : 0 < p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2) := by positivity
  have hprod : Real.exp (-(y * s / 2)) * Real.exp (y * s / 2) = 1 := by
    rw [← Real.exp_add]; simp
  field_simp
  linear_combination phi 0 * s ^ 2 * hprod

private theorem B_le_add (p q y s : ℝ) (hp : 0 < p) (hq : 0 < q) :
    p * q / (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)) ≤ p + q := by
  have hd : 0 < p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2) := by positivity
  rw [div_le_iff₀ hd]
  rcases le_total 0 (s * y / 2) with h | h
  · have he : 1 ≤ Real.exp (s * y / 2) := Real.one_le_exp h
    have h1 : q ≤ p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2) := by
      nlinarith [mul_pos hp (Real.exp_pos (-(s * y / 2)))]
    nlinarith
  · have he : 1 ≤ Real.exp (-(s * y / 2)) := Real.one_le_exp (by linarith)
    have h1 : p ≤ p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2) := by
      nlinarith [mul_pos hq (Real.exp_pos (s * y / 2))]
    nlinarith

private theorem integrable_gCross (s p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
    Integrable (fun y => gCross p q y s) := by
  refine (phi_integrable.const_mul (s ^ 2 * Real.exp (-(s ^ 2 / 8)) * (p + q))).mono'
    (Measurable.aestronglyMeasurable (by unfold gCross phi; fun_prop)) ?_
  filter_upwards with y
  unfold gCross
  have hd : 0 < p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2) := by positivity
  have hnn : 0 ≤ phi y * (s ^ 2 * Real.exp (-(s ^ 2 / 8))) *
      (p * q / (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2))) := by
    have := phi_pos y; positivity
  rw [Real.norm_eq_abs, abs_of_nonneg hnn]
  have hB := B_le_add p q y s hp hq
  have hc : 0 ≤ phi y * (s ^ 2 * Real.exp (-(s ^ 2 / 8))) := by
    have := phi_pos y; positivity
  have hm := mul_le_mul_of_nonneg_left hB hc
  linarith

private def gCrossD1 (p q y s : ℝ) : ℝ :=
  let D := p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)
  let B := p * q / D
  let u := (p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2)) / D
  phi y * (s * (2 - s ^ 2 / 4) * Real.exp (-(s ^ 2 / 8)) * B +
    (s ^ 2 * Real.exp (-(s ^ 2 / 8))) * ((y / 2) * u * B))

private def gCrossD2 (p q y s : ℝ) : ℝ :=
  let D := p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)
  let B := p * q / D
  let u := (p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2)) / D
  phi y * ((2 - 5 * s ^ 2 / 4 + s ^ 4 / 16) * Real.exp (-(s ^ 2 / 8)) * B +
    2 * (s * (2 - s ^ 2 / 4) * Real.exp (-(s ^ 2 / 8))) * ((y / 2) * u * B) +
    (s ^ 2 * Real.exp (-(s ^ 2 / 8))) * ((y ^ 2 / 4) * (2 * u ^ 2 - 1) * B))

private theorem hasDerivAt_exp_neg_half (y s : ℝ) :
    HasDerivAt (fun s => Real.exp (-(s * y / 2))) (-(y / 2) * Real.exp (-(s * y / 2))) s := by
  have h := (((hasDerivAt_id s).mul_const y).div_const 2).neg.exp
  refine h.congr_deriv ?_
  simp only [id_eq, Pi.neg_apply]; ring

private theorem hasDerivAt_exp_pos_half (y s : ℝ) :
    HasDerivAt (fun s => Real.exp (s * y / 2)) ((y / 2) * Real.exp (s * y / 2)) s := by
  have h := (((hasDerivAt_id s).mul_const y).div_const 2).exp
  refine h.congr_deriv ?_
  simp only [id_eq]; ring

private theorem hasDerivAt_A (s : ℝ) :
    HasDerivAt (fun s => s ^ 2 * Real.exp (-(s ^ 2 / 8)))
      (s * (2 - s ^ 2 / 4) * Real.exp (-(s ^ 2 / 8))) s := by
  have h1 := (hasDerivAt_id s).pow 2
  have h2 := (((hasDerivAt_id s).pow 2).div_const 8).neg.exp
  refine (h1.mul h2).congr_deriv ?_
  simp only [id_eq, Pi.pow_apply, Pi.neg_apply]; ring

private theorem hasDerivAt_A' (s : ℝ) :
    HasDerivAt (fun s => s * (2 - s ^ 2 / 4) * Real.exp (-(s ^ 2 / 8)))
      ((2 - 5 * s ^ 2 / 4 + s ^ 4 / 16) * Real.exp (-(s ^ 2 / 8))) s := by
  have h1 := (hasDerivAt_id s).mul ((hasDerivAt_const s 2).sub (((hasDerivAt_id s).pow 2).div_const 4))
  have h2 := (((hasDerivAt_id s).pow 2).div_const 8).neg.exp
  refine (h1.mul h2).congr_deriv ?_
  simp only [id_eq, Pi.pow_apply, Pi.neg_apply, Pi.sub_apply, Pi.mul_apply]; ring

private theorem hasDerivAt_gCross (p q y s : ℝ) (hp : 0 < p) (hq : 0 < q) :
    HasDerivAt (gCross p q y) (gCrossD1 p q y s) s := by
  have hD : HasDerivAt (fun s => p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2))
      (p * (-(y / 2) * Real.exp (-(s * y / 2))) + q * ((y / 2) * Real.exp (s * y / 2))) s :=
    ((hasDerivAt_exp_neg_half y s).const_mul p).add ((hasDerivAt_exp_pos_half y s).const_mul q)
  have hDpos : 0 < p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2) := by positivity
  have hB : HasDerivAt (fun s => p * q / (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)))
      ((y / 2) * ((p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2)) /
        (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2))) *
        (p * q / (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)))) s := by
    refine ((hasDerivAt_const s (p * q)).div hD hDpos.ne').congr_deriv ?_
    field_simp [hDpos.ne']; ring
  have hAB := ((hasDerivAt_A s).mul hB).const_mul (phi y)
  refine (hAB.congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)).congr_deriv ?_
  · simp only [gCross, Pi.mul_apply]; ring
  · unfold gCrossD1; ring

private theorem hasDerivAt_gCrossD1 (p q y s : ℝ) (hp : 0 < p) (hq : 0 < q) :
    HasDerivAt (gCrossD1 p q y) (gCrossD2 p q y s) s := by
  have hE1 := hasDerivAt_exp_neg_half y s
  have hE2 := hasDerivAt_exp_pos_half y s
  have hD : HasDerivAt (fun s => p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2))
      (p * (-(y / 2) * Real.exp (-(s * y / 2))) + q * ((y / 2) * Real.exp (s * y / 2))) s :=
    (hE1.const_mul p).add (hE2.const_mul q)
  have hN : HasDerivAt (fun s => p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2))
      (p * (-(y / 2) * Real.exp (-(s * y / 2))) - q * ((y / 2) * Real.exp (s * y / 2))) s :=
    (hE1.const_mul p).sub (hE2.const_mul q)
  have hDpos : 0 < p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2) := by positivity
  have hB : HasDerivAt (fun s => p * q / (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)))
      ((y / 2) * ((p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2)) /
        (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2))) *
        (p * q / (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)))) s := by
    refine ((hasDerivAt_const s (p * q)).div hD hDpos.ne').congr_deriv ?_
    field_simp [hDpos.ne']; ring
  have hu : HasDerivAt (fun s => (p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2)) /
      (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)))
      (-(y / 2) * (1 - ((p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2)) /
        (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2))) ^ 2)) s := by
    refine (hN.div hD hDpos.ne').congr_deriv ?_
    field_simp [hDpos.ne']; ring
  have hB' : HasDerivAt
      (fun s => (y / 2) * ((p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2)) /
        (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2))) *
        (p * q / (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2))))
      ((y ^ 2 / 4) * (2 * ((p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2)) /
        (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2))) ^ 2 - 1) *
        (p * q / (p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)))) s := by
    refine ((hu.const_mul (y / 2)).mul hB).congr_deriv ?_
    field_simp [hDpos.ne']; ring
  have htot := (((hasDerivAt_A' s).mul hB).add ((hasDerivAt_A s).mul hB')).const_mul (phi y)
  refine (htot.congr_of_eventuallyEq (Eventually.of_forall fun t => ?_)).congr_deriv ?_
  · simp only [gCrossD1, Pi.add_apply, Pi.mul_apply]
  · unfold gCrossD2; ring

private theorem integrable_gCrossD1 (p q d : ℝ) (hp : 0 < p) (hq : 0 < q) :
    Integrable (fun y => gCrossD1 p q y d) := by
  have hphi_y : Integrable (fun y => (1 + |y|) * phi y) := by
    have hgauss : Integrable (fun y : ℝ => Real.exp (-(1 / 4) * y ^ 2)) :=
      integrable_exp_neg_mul_sq (by norm_num)
    refine (hgauss.const_mul (2 * phi 0)).mono'
      (Measurable.aestronglyMeasurable (by unfold phi; fun_prop)) ?_
    filter_upwards with y
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (phi_pos y).le), phi_exp y]
    have h1 : 1 + |y| ≤ 2 * Real.exp (y ^ 2 / 4) := by
      have he := Real.add_one_le_exp (y ^ 2 / 4)
      have hsq : 0 ≤ (|y| - 1) ^ 2 := sq_nonneg _
      have hy2 : |y| ^ 2 = y ^ 2 := sq_abs y
      nlinarith
    have h2 : Real.exp (y ^ 2 / 4) * Real.exp (-(y ^ 2 / 2)) = Real.exp (-(1 / 4) * y ^ 2) := by
      rw [← Real.exp_add]; congr 1; ring
    have h3 : (1 + |y|) * Real.exp (-(y ^ 2 / 2)) ≤ 2 * Real.exp (-(1 / 4) * y ^ 2) := by
      rw [← h2, ← mul_assoc]
      exact mul_le_mul_of_nonneg_right h1 (Real.exp_pos _).le
    have := mul_le_mul_of_nonneg_left h3 (phi_pos 0).le
    linarith
  set C := (|d * (2 - d ^ 2 / 4)| + d ^ 2 / 2) * Real.exp (-(d ^ 2 / 8)) * (p + q)
  refine (hphi_y.const_mul C).mono'
    (Measurable.aestronglyMeasurable (by unfold gCrossD1 phi; fun_prop)) ?_
  filter_upwards with y
  unfold gCrossD1
  set D := p * Real.exp (-(d * y / 2)) + q * Real.exp (d * y / 2)
  set B := p * q / D
  set u := (p * Real.exp (-(d * y / 2)) - q * Real.exp (d * y / 2)) / D
  have hD : 0 < D := by positivity
  have hB0 : 0 ≤ B := by unfold B; positivity
  have hB_le : B ≤ p + q := B_le_add p q y d hp hq
  have hu_abs : |u| ≤ 1 := by
    unfold u
    rw [abs_div, abs_of_pos hD, div_le_one hD, abs_le]
    constructor <;> linarith [mul_pos hp (Real.exp_pos (-(d * y / 2))),
                              mul_pos hq (Real.exp_pos (d * y / 2))]
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (phi_pos y)]
  have htri : |d * (2 - d ^ 2 / 4) * Real.exp (-(d ^ 2 / 8)) * B +
      d ^ 2 * Real.exp (-(d ^ 2 / 8)) * (y / 2 * u * B)| ≤
      |d * (2 - d ^ 2 / 4)| * Real.exp (-(d ^ 2 / 8)) * B +
      d ^ 2 * Real.exp (-(d ^ 2 / 8)) * (|y| / 2 * 1 * B) := by
    refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [abs_mul, abs_mul, abs_of_pos (Real.exp_pos _), abs_of_nonneg hB0]
    · rw [abs_mul, abs_mul, abs_mul, abs_mul, abs_of_nonneg (sq_nonneg d),
        abs_of_pos (Real.exp_pos _), abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2),
        abs_of_nonneg hB0]
      have : |y| / 2 * |u| ≤ |y| / 2 * 1 :=
        mul_le_mul_of_nonneg_left hu_abs (by positivity)
      have := mul_le_mul_of_nonneg_right this hB0
      exact mul_le_mul_of_nonneg_left this (by positivity)
  have h1 : |d * (2 - d ^ 2 / 4)| * Real.exp (-(d ^ 2 / 8)) * B +
      d ^ 2 * Real.exp (-(d ^ 2 / 8)) * (|y| / 2 * 1 * B) ≤
      C * (1 + |y|) := by
    have hE : 0 < Real.exp (-(d ^ 2 / 8)) := Real.exp_pos _
    have hc1 : |d * (2 - d ^ 2 / 4)| * Real.exp (-(d ^ 2 / 8)) * B ≤
        |d * (2 - d ^ 2 / 4)| * Real.exp (-(d ^ 2 / 8)) * (p + q) :=
      mul_le_mul_of_nonneg_left hB_le (by positivity)
    have hc2 : d ^ 2 * Real.exp (-(d ^ 2 / 8)) * (|y| / 2 * 1 * B) ≤
        (d ^ 2 / 2) * Real.exp (-(d ^ 2 / 8)) * (p + q) * |y| := by
      have := mul_le_mul_of_nonneg_left hB_le
        (show 0 ≤ d ^ 2 / 2 * Real.exp (-(d ^ 2 / 8)) * |y| by positivity)
      linarith
    have hnn1 : 0 ≤ |d * (2 - d ^ 2 / 4)| * Real.exp (-(d ^ 2 / 8)) * (p + q) * |y| := by positivity
    have hnn2 : 0 ≤ (d ^ 2 / 2) * Real.exp (-(d ^ 2 / 8)) * (p + q) := by positivity
    unfold C
    linarith
  have hm := mul_le_mul_of_nonneg_left (htri.trans h1) (phi_pos y).le
  linarith

private def Kfn (s0 s1 p q y : ℝ) : ℝ :=
  (2 / 5) * Real.exp (-(s0 ^ 2 / 8)) *
    (if 0 ≤ y then p * Real.exp (-(s0 * y / 2)) else q * Real.exp (s0 * y / 2)) *
    (max 0 (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16) + s1 * (s1 ^ 2 / 4 - 2) * |y| + s1 ^ 2 / 4 * y ^ 2)

set_option maxHeartbeats 800000 in
private theorem gCrossD2_le_Kfn {s0 s1 p q y s : ℝ}
    (hs0 : 3 ≤ s0) (hs : s0 ≤ s1) (hsm : s ∈ Icc s0 s1) (hp : 0 < p) (hq : 0 < q) :
    gCrossD2 p q y s ≤ Kfn s0 s1 p q y := by
  unfold gCrossD2 Kfn
  set D := p * Real.exp (-(s * y / 2)) + q * Real.exp (s * y / 2)
  set B := p * q / D
  set u := (p * Real.exp (-(s * y / 2)) - q * Real.exp (s * y / 2)) / D
  have hD : 0 < D := by positivity
  have hB0 : 0 ≤ B := by unfold B; positivity
  have hs_pos : 0 < s := by linarith [hsm.1]
  have hs1_pos : 0 < s1 := by linarith
  have hphi_le : phi y ≤ 2 / 5 := by
    rw [phi_exp y]
    have h1 : Real.exp (-(y ^ 2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
    have h2 : phi 0 ≤ 2 / 5 := by linarith [phi_zero_lt16]
    nlinarith [phi_pos 0, Real.exp_pos (-(y ^ 2 / 2))]
  have hB_exp : B ≤ if 0 ≤ y then p * Real.exp (-(s0 * y / 2)) else q * Real.exp (s0 * y / 2) := by
    split_ifs with hy
    · have h1 : q * Real.exp (s * y / 2) ≤ D := by
        unfold D; linarith [mul_pos hp (Real.exp_pos (-(s * y / 2)))]
      have h2 : B ≤ p * Real.exp (-(s * y / 2)) := by
        unfold B
        rw [div_le_iff₀ hD]
        have he : Real.exp (-(s * y / 2)) * Real.exp (s * y / 2) = 1 := by
          rw [← Real.exp_add]; simp
        have hstep : p * (q * Real.exp (s * y / 2)) * Real.exp (-(s * y / 2)) ≤
            p * D * Real.exp (-(s * y / 2)) :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h1 hp.le) (Real.exp_pos _).le
        have heq : p * q = p * (q * Real.exp (s * y / 2)) * Real.exp (-(s * y / 2)) := by
          linear_combination -p * q * he
        linarith
      exact h2.trans (mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.mpr (by nlinarith [hsm.1, hy])) hp.le)
    · push_neg at hy
      have h1 : p * Real.exp (-(s * y / 2)) ≤ D := by
        unfold D; linarith [mul_pos hq (Real.exp_pos (s * y / 2))]
      have h2 : B ≤ q * Real.exp (s * y / 2) := by
        unfold B
        rw [div_le_iff₀ hD]
        have he : Real.exp (s * y / 2) * Real.exp (-(s * y / 2)) = 1 := by
          rw [← Real.exp_add]; simp
        have hstep : q * (p * Real.exp (-(s * y / 2))) * Real.exp (s * y / 2) ≤
            q * D * Real.exp (s * y / 2) :=
          mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h1 hq.le) (Real.exp_pos _).le
        have heq : p * q = q * (p * Real.exp (-(s * y / 2))) * Real.exp (s * y / 2) := by
          linear_combination -p * q * he
        linarith
      exact h2.trans (mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.mpr (by nlinarith [hsm.1, hy])) hq.le)
  have hE_le : Real.exp (-(s ^ 2 / 8)) ≤ Real.exp (-(s0 ^ 2 / 8)) :=
    Real.exp_le_exp.mpr (by nlinarith [hsm.1])
  have hu_abs : |u| ≤ 1 := by
    unfold u
    rw [abs_div, abs_of_pos hD, div_le_one hD, abs_le]
    constructor <;> linarith [mul_pos hp (Real.exp_pos (-(s * y / 2))),
                              mul_pos hq (Real.exp_pos (s * y / 2))]
  have hu2 : 2 * u ^ 2 - 1 ≤ 1 := by
    have : u ^ 2 ≤ 1 := by nlinarith [abs_le.mp hu_abs]
    linarith
  have ht1 : 2 - 5 * s ^ 2 / 4 + s ^ 4 / 16 ≤ max 0 (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16) := by
    refine le_trans ?_ (le_max_right _ _)
    have hs2_ge : s0 ^ 2 ≤ s ^ 2 := by nlinarith [hsm.1]
    have hs4_le : s ^ 4 ≤ s1 ^ 4 := by
      have : s ^ 2 ≤ s1 ^ 2 := by nlinarith [hsm.2]
      nlinarith
    linarith
  have ht2 : 2 * (s * (2 - s ^ 2 / 4)) * (y / 2 * u) ≤ s1 * (s1 ^ 2 / 4 - 2) * |y| := by
    have hneg : 0 ≤ s * (s ^ 2 / 4 - 2) := by nlinarith [hsm.1]
    have hmono : s * (s ^ 2 / 4 - 2) ≤ s1 * (s1 ^ 2 / 4 - 2) := by
      have : s ^ 2 ≤ s1 ^ 2 := by nlinarith [hsm.2]
      nlinarith [hsm.2]
    have hyu : -(y * u) ≤ |y| := by
      have h1 : -(y * u) ≤ |y * u| := neg_le_abs _
      rw [abs_mul] at h1
      exact h1.trans (by nlinarith [abs_nonneg y, hu_abs])
    calc 2 * (s * (2 - s ^ 2 / 4)) * (y / 2 * u)
        = s * (s ^ 2 / 4 - 2) * (-(y * u)) := by ring
      _ ≤ s * (s ^ 2 / 4 - 2) * |y| := mul_le_mul_of_nonneg_left hyu hneg
      _ ≤ s1 * (s1 ^ 2 / 4 - 2) * |y| := mul_le_mul_of_nonneg_right hmono (abs_nonneg y)
  have ht3 : s ^ 2 * (y ^ 2 / 4 * (2 * u ^ 2 - 1)) ≤ s1 ^ 2 / 4 * y ^ 2 := by
    have h1 : y ^ 2 / 4 * (2 * u ^ 2 - 1) ≤ y ^ 2 / 4 * 1 :=
      mul_le_mul_of_nonneg_left hu2 (by positivity)
    have h2 : s ^ 2 * (y ^ 2 / 4 * (2 * u ^ 2 - 1)) ≤ s ^ 2 * (y ^ 2 / 4) := by
      have := mul_le_mul_of_nonneg_left h1 (sq_nonneg s)
      linarith
    have hs2 : s ^ 2 ≤ s1 ^ 2 := by nlinarith [hsm.2]
    have h3 : s ^ 2 * (y ^ 2 / 4) ≤ s1 ^ 2 * (y ^ 2 / 4) :=
      mul_le_mul_of_nonneg_right hs2 (by positivity)
    linarith
  set L := (2 - 5 * s ^ 2 / 4 + s ^ 4 / 16) +
      2 * (s * (2 - s ^ 2 / 4)) * (y / 2 * u) + s ^ 2 * (y ^ 2 / 4 * (2 * u ^ 2 - 1))
  set M := max 0 (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16) +
      s1 * (s1 ^ 2 / 4 - 2) * |y| + s1 ^ 2 / 4 * y ^ 2
  have hLM : L ≤ M := by unfold L M; linarith only [ht1, ht2, ht3]
  have hM_nn : 0 ≤ M := by
    have h1 : 0 ≤ max 0 (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16) := le_max_left _ _
    have h2 : 0 ≤ s1 * (s1 ^ 2 / 4 - 2) * |y| := by
      have h2a : 0 ≤ s1 ^ 2 / 4 - 2 := by nlinarith only [hs0, hs]
      exact mul_nonneg (mul_nonneg hs1_pos.le h2a) (abs_nonneg y)
    have h3 : 0 ≤ s1 ^ 2 / 4 * y ^ 2 := mul_nonneg (by positivity) (sq_nonneg y)
    exact add_nonneg (add_nonneg h1 h2) h3
  have hfac : phi y * ((2 - 5 * s ^ 2 / 4 + s ^ 4 / 16) * Real.exp (-(s ^ 2 / 8)) * B +
      2 * (s * (2 - s ^ 2 / 4) * Real.exp (-(s ^ 2 / 8))) * (y / 2 * u * B) +
      s ^ 2 * Real.exp (-(s ^ 2 / 8)) * (y ^ 2 / 4 * (2 * u ^ 2 - 1) * B)) =
      phi y * Real.exp (-(s ^ 2 / 8)) * B * L := by
    dsimp only [L]; ring
  rw [hfac]
  have hcoeff_nn : 0 ≤ phi y * Real.exp (-(s ^ 2 / 8)) * B :=
    mul_nonneg (mul_nonneg (phi_pos y).le (Real.exp_pos _).le) hB0
  have step1 : phi y * Real.exp (-(s ^ 2 / 8)) * B * L ≤
      phi y * Real.exp (-(s ^ 2 / 8)) * B * M :=
    mul_le_mul_of_nonneg_left hLM hcoeff_nn
  refine step1.trans ?_
  have hcoeff : phi y * Real.exp (-(s ^ 2 / 8)) * B ≤
      (2 / 5) * Real.exp (-(s0 ^ 2 / 8)) *
        (if 0 ≤ y then p * Real.exp (-(s0 * y / 2)) else q * Real.exp (s0 * y / 2)) := by
    have h1 : phi y * Real.exp (-(s ^ 2 / 8)) ≤ (2 / 5) * Real.exp (-(s0 ^ 2 / 8)) :=
      mul_le_mul hphi_le hE_le (Real.exp_pos _).le (by norm_num)
    exact mul_le_mul h1 hB_exp hB0 (mul_nonneg (by norm_num) (Real.exp_pos _).le)
  exact mul_le_mul_of_nonneg_right hcoeff hM_nn

private theorem integrable_Kfn {s0 s1 p q : ℝ} (hs0 : 3 ≤ s0) :
    Integrable (Kfn s0 s1 p q) := by
  set a := s0 / 2
  have ha : 0 < a := by unfold a; linarith
  set c0 := max 0 (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16)
  set c1 := s1 * (s1 ^ 2 / 4 - 2)
  set c2 := s1 ^ 2 / 4
  have i0 := (exp0_Ioi ha).1.const_mul c0
  have i1 := (exp1_Ioi ha).1.const_mul c1
  have i2 := (exp2_Ioi ha).1.const_mul c2
  have ibase : IntegrableOn (fun y => c0 * Real.exp (-a * y) + c1 * (y * Real.exp (-a * y)) +
      c2 * (y ^ 2 * Real.exp (-a * y))) (Ioi (0 : ℝ)) := (i0.add i1).add i2
  have hpos_int : IntegrableOn (Kfn s0 s1 p q) (Ioi (0 : ℝ)) := by
    have isum : IntegrableOn (fun y => (2 / 5) * Real.exp (-(s0 ^ 2 / 8)) * p *
        (c0 * Real.exp (-a * y) + c1 * (y * Real.exp (-a * y)) +
          c2 * (y ^ 2 * Real.exp (-a * y)))) (Ioi (0 : ℝ)) :=
      ibase.const_mul ((2 / 5) * Real.exp (-(s0 ^ 2 / 8)) * p)
    refine isum.congr_fun (fun y hy => ?_) measurableSet_Ioi
    have hy0 : 0 ≤ y := le_of_lt hy
    unfold Kfn
    rw [if_pos hy0, abs_of_nonneg hy0]
    have he : -(s0 / 2) * y = -(s0 * y / 2) := by ring
    simp only [a, he]; ring
  have hneg_int : IntegrableOn (Kfn s0 s1 p q) (Iic (0 : ℝ)) := by
    rw [integrableOn_Iic_iff_integrableOn_Iio]
    have isum : IntegrableOn (fun y => (2 / 5) * Real.exp (-(s0 ^ 2 / 8)) * q *
        (c0 * Real.exp (-a * y) + c1 * (y * Real.exp (-a * y)) +
          c2 * (y ^ 2 * Real.exp (-a * y)))) (Ioi (0 : ℝ)) :=
      ibase.const_mul ((2 / 5) * Real.exp (-(s0 ^ 2 / 8)) * q)
    have hcomp : IntegrableOn (fun y => Kfn s0 s1 p q (-y)) (Ioi (0 : ℝ)) := by
      refine isum.congr_fun (fun y hy => ?_) measurableSet_Ioi
      have hy0 : 0 < y := hy
      have hny : ¬(0 ≤ -y) := by linarith
      unfold Kfn
      rw [if_neg hny, abs_neg, abs_of_pos hy0, neg_sq]
      have he : -(s0 / 2) * y = s0 * (-y) / 2 := by ring
      simp only [a, he]; ring
    have hmp := (Measure.measurePreserving_neg (volume : Measure ℝ)).integrableOn_comp_preimage
      (MeasurableEquiv.neg ℝ).measurableEmbedding (f := Kfn s0 s1 p q) (s := Iio (0 : ℝ))
    have hpre : (fun x : ℝ => -x) ⁻¹' Iio (0 : ℝ) = Ioi (0 : ℝ) := by ext x; simp
    rw [hpre] at hmp
    exact hmp.mp hcomp
  have hunion : IntegrableOn (Kfn s0 s1 p q) (Iic (0 : ℝ) ∪ Ioi (0 : ℝ)) :=
    hneg_int.union hpos_int
  rw [Iic_union_Ioi, integrableOn_univ] at hunion
  exact hunion

private theorem integral_Kfn {s0 s1 p q : ℝ} (hs0 : 3 ≤ s0) :
    ∫ y, Kfn s0 s1 p q y = (p + q) * Kbox s0 s1 := by
  set a := s0 / 2
  have ha : 0 < a := by unfold a; linarith
  set c0 := max 0 (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16)
  set c1 := s1 * (s1 ^ 2 / 4 - 2)
  set c2 := s1 ^ 2 / 4
  have hI := integrable_Kfn (s1 := s1) (p := p) (q := q) hs0
  have hsplit : ∫ y, Kfn s0 s1 p q y =
      (∫ y in Iic (0 : ℝ), Kfn s0 s1 p q y) + ∫ y in Ioi (0 : ℝ), Kfn s0 s1 p q y := by
    have h := integral_add_compl (s := Iic (0 : ℝ)) measurableSet_Iic hI
    rw [compl_Iic] at h; exact h.symm
  have hval_base :
      ∫ y in Ioi (0 : ℝ),
        (c0 * Real.exp (-a * y) + c1 * (y * Real.exp (-a * y)) +
          c2 * (y ^ 2 * Real.exp (-a * y))) =
      c0 * (1 / a) + c1 * (1 / a ^ 2) + c2 * (2 / a ^ 3) := by
    have i0 : IntegrableOn (fun y => c0 * Real.exp (-a * y)) (Ioi (0 : ℝ)) :=
      (exp0_Ioi ha).1.const_mul c0
    have i1 : IntegrableOn (fun y => c1 * (y * Real.exp (-a * y))) (Ioi (0 : ℝ)) :=
      (exp1_Ioi ha).1.const_mul c1
    have i2 : IntegrableOn (fun y => c2 * (y ^ 2 * Real.exp (-a * y))) (Ioi (0 : ℝ)) :=
      (exp2_Ioi ha).1.const_mul c2
    have i01 : IntegrableOn (fun y => c0 * Real.exp (-a * y) + c1 * (y * Real.exp (-a * y)))
        (Ioi (0 : ℝ)) := i0.add i1
    rw [integral_add i01 i2, integral_add i0 i1,
        integral_const_mul, integral_const_mul, integral_const_mul,
        (exp0_Ioi ha).2, (exp1_Ioi ha).2, (exp2_Ioi ha).2]
  have hpos : ∫ y in Ioi (0 : ℝ), Kfn s0 s1 p q y =
      (2 / 5) * Real.exp (-(s0 ^ 2 / 8)) * p *
        (c0 * (1 / a) + c1 * (1 / a ^ 2) + c2 * (2 / a ^ 3)) := by
    rw [← hval_base, ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun y hy => ?_
    have hy0 : 0 ≤ y := le_of_lt hy
    unfold Kfn
    rw [if_pos hy0, abs_of_nonneg hy0]
    have he : -(s0 / 2) * y = -(s0 * y / 2) := by ring
    simp only [a, he]; ring
  have hneg : ∫ y in Iic (0 : ℝ), Kfn s0 s1 p q y =
      (2 / 5) * Real.exp (-(s0 ^ 2 / 8)) * q *
        (c0 * (1 / a) + c1 * (1 / a ^ 2) + c2 * (2 / a ^ 3)) := by
    rw [integral_Iic_eq_integral_Iio]
    have hmp := (Measure.measurePreserving_neg (volume : Measure ℝ)).setIntegral_preimage_emb
      (MeasurableEquiv.neg ℝ).measurableEmbedding (Kfn s0 s1 p q) (Iio (0 : ℝ))
    have hpre : (fun x : ℝ => -x) ⁻¹' Iio (0 : ℝ) = Ioi (0 : ℝ) := by ext x; simp
    change ∫ x in (fun x : ℝ => -x) ⁻¹' Iio (0 : ℝ), Kfn s0 s1 p q (-x) =
      ∫ x in Iio (0 : ℝ), Kfn s0 s1 p q x at hmp
    rw [hpre] at hmp
    rw [← hmp, ← hval_base, ← integral_const_mul]
    refine setIntegral_congr_fun measurableSet_Ioi fun y hy => ?_
    have hny : ¬(0 ≤ -y) := by linarith [show 0 < y from hy]
    unfold Kfn
    rw [if_neg hny, abs_neg, abs_of_pos hy, neg_sq]
    have he : -(s0 / 2) * y = s0 * (-y) / 2 := by ring
    simp only [a, he]; ring
  rw [hsplit, hneg, hpos]
  unfold Kbox a c0 c1 c2
  have hs0ne : s0 ≠ 0 := by linarith
  field_simp
  ring

theorem cross_taylor_upper {s0 s1 d p q : ℝ}
    (hs0 : 3 ≤ s0) (hs : s0 ≤ s1) (hd : d ∈ Icc s0 s1) (hp : 0 < p) (hq : 0 < q) :
    ∃ l : ℝ, ∀ t ∈ Icc s0 s1,
      cross t p q ≤ cross d p q + l * (t - d) +
        ((p + q) * Kbox s0 s1) / 2 * (t - d) ^ 2 := by
  refine ⟨∫ y, gCrossD1 p q y d, fun t ht => ?_⟩
  rw [cross_eq_integral_gCross t p q hp hq, cross_eq_integral_gCross d p q hp hq,
      ← integral_Kfn (s1 := s1) (p := p) (q := q) hs0]
  have i1 : Integrable (fun y => gCross p q y t) := integrable_gCross t p q hp hq
  have i2 : Integrable (fun y => gCross p q y d) := integrable_gCross d p q hp hq
  have i3 : Integrable (fun y => gCrossD1 p q y d * (t - d)) :=
    (integrable_gCrossD1 p q d hp hq).mul_const (t - d)
  have i4 : Integrable (fun y => Kfn s0 s1 p q y / 2 * (t - d) ^ 2) :=
    ((integrable_Kfn (s1 := s1) (p := p) (q := q) hs0).div_const 2).mul_const ((t - d) ^ 2)
  have i23 : Integrable (fun y => gCross p q y d + gCrossD1 p q y d * (t - d)) := i2.add i3
  have i234 : Integrable (fun y => gCross p q y d + gCrossD1 p q y d * (t - d) +
      Kfn s0 s1 p q y / 2 * (t - d) ^ 2) := i23.add i4
  have hrhs : (∫ y, gCross p q y d) + (∫ y, gCrossD1 p q y d) * (t - d) +
      (∫ y, Kfn s0 s1 p q y) / 2 * (t - d) ^ 2 =
      ∫ y, (gCross p q y d + gCrossD1 p q y d * (t - d) +
        Kfn s0 s1 p q y / 2 * (t - d) ^ 2) := by
    rw [integral_add i23 i4, integral_add i2 i3,
        integral_mul_const, integral_mul_const, integral_div]
  rw [hrhs]
  refine integral_mono i1 i234 fun y => ?_
  exact taylor_upper_of_deriv2
    (fun s _ => hasDerivAt_gCross p q y s hp hq)
    (fun s _ => hasDerivAt_gCrossD1 p q y s hp hq)
    (fun s hsm => gCrossD2_le_Kfn hs0 hs hsm hp hq)
    hd ht

end

end Witsenhausen.Anchor.Discharge.CenterTable
