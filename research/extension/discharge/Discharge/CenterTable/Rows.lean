import Discharge.CenterTable.Data
import Discharge.CenterTable.GaussianCross
import Discharge.CenterTable.CrestTable

/-! Proves all 11 `rows.*` leaves (`∀ j, (D.row j).Valid`) and `cover`
(`∀ h ∈ Icc 0 0.305, ∃ j, h ∈ Icc (D.row j).lo (D.row j).hi`) — 12/34 leaves! -/

open Set Real
open Witsenhausen.Anchor
open Witsenhausen.Anchor.Tariff
open Witsenhausen.Anchor.CGrid
open Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.Fix
open Witsenhausen.Anchor.Discharge.CrossBounds

namespace Witsenhausen.Anchor.Discharge.CenterTable

/-! ### Section 1: Pure-`ℕ`/`ℤ` rational helpers and interval certificate datatypes -/

inductive YCert where
  | cap
  | quad
  | shift (dNum : ℕ) (betaNum : ℕ)

inductive RowCert where
  | nearCos (b256 : ℕ) (ci : Fin 17)
  | cos (a256 b256 : ℕ) (ci : Fin 17) (yc : YCert)
  | bin (a256 b256 o : ℕ) (z0Num : ℤ) (terms : List (ℕ × ℤ)) (yc : YCert)

/-- Exact integer numerator/denominator for `1 - x^2/2 + x^4/24 - x^6/720 + x^8/40320` at `x = p/q`. -/
def cosOctNum (p q : ℕ) : ℤ :=
  let p2 : ℤ := (p : ℤ) * p
  let q2 : ℤ := (q : ℤ) * q
  let p4 := p2 * p2
  let q4 := q2 * q2
  let p6 := p4 * p2
  let q6 := q4 * q2
  let p8 := p4 * p4
  let q8 := q4 * q4
  40320 * q8 - 20160 * p2 * q6 + 1680 * p4 * q4 - 56 * p6 * q2 + p8

def cosOctDen (q : ℕ) : ℕ :=
  let q2 := q * q
  let q4 := q2 * q2
  let q8 := q4 * q4
  40320 * q8

/-- Exact integer numerator/denominator for `1/2 - x^2/24 + x^4/720 - x^6/40320` at `x = p/q`. -/
def omcSqNum (p q : ℕ) : ℤ :=
  let p2 : ℤ := (p : ℤ) * p
  let q2 : ℤ := (q : ℤ) * q
  let p4 := p2 * p2
  let q4 := q2 * q2
  let p6 := p4 * p2
  let q6 := q4 * q2
  20160 * q6 - 1680 * p2 * q4 + 56 * p4 * q2 - p6

def omcSqDen (q : ℕ) : ℕ :=
  let q2 := q * q
  let q4 := q2 * q2
  let q6 := q4 * q2
  40320 * q6

/-- Check `(n1 : ℝ) / d1 ≤ (n2 : ℝ) / d2` for positive `d1, d2 : ℕ`. -/
def ratLe (n1 : ℤ) (d1 : ℕ) (n2 : ℤ) (d2 : ℕ) : Bool :=
  decide (n1 * (d2 : ℤ) ≤ n2 * (d1 : ℤ))

/-- Check `(n1 : ℝ) / d1 < (n2 : ℝ) / d2` for positive `d1, d2 : ℕ`. -/
def ratLt (n1 : ℤ) (d1 : ℕ) (n2 : ℤ) (d2 : ℕ) : Bool :=
  decide (n1 * (d2 : ℤ) < n2 * (d1 : ℤ))

theorem ratLe_sound {n1 n2 : ℤ} {d1 d2 : ℕ} (h1 : 0 < d1) (h2 : 0 < d2)
    (h : ratLe n1 d1 n2 d2 = true) : (n1 : ℝ) / d1 ≤ (n2 : ℝ) / d2 := by
  have hi : n1 * (d2 : ℤ) ≤ n2 * (d1 : ℤ) := by simpa [ratLe] using h
  have hr : (n1 : ℝ) * d2 ≤ (n2 : ℝ) * d1 := by exact_mod_cast hi
  rw [div_le_div_iff₀ (by exact_mod_cast h1) (by exact_mod_cast h2)]
  exact hr

theorem ratLt_sound {n1 n2 : ℤ} {d1 d2 : ℕ} (h1 : 0 < d1) (h2 : 0 < d2)
    (h : ratLt n1 d1 n2 d2 = true) : (n1 : ℝ) / d1 < (n2 : ℝ) / d2 := by
  have hi : n1 * (d2 : ℤ) < n2 * (d1 : ℤ) := by simpa [ratLt] using h
  have hr : (n1 : ℝ) * d2 < (n2 : ℝ) * d1 := by exact_mod_cast hi
  rw [div_lt_div_iff₀ (by exact_mod_cast h1) (by exact_mod_cast h2)]
  exact hr

theorem cosOct_eq (p q : ℕ) (hq : 0 < q) :
    let x : ℝ := (p : ℝ) / q
    1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320 =
      (cosOctNum p q : ℝ) / cosOctDen q := by
  intro x
  have hqr : (0 : ℝ) < q := by exact_mod_cast hq
  unfold x cosOctNum cosOctDen
  push_cast
  field_simp
  ring

theorem omcSq_eq (p q : ℕ) (hq : 0 < q) :
    let x : ℝ := (p : ℝ) / q
    1 / 2 - x ^ 2 / 24 + x ^ 4 / 720 - x ^ 6 / 40320 =
      (omcSqNum p q : ℝ) / omcSqDen q := by
  intro x
  have hqr : (0 : ℝ) < q := by exact_mod_cast hq
  unfold x omcSqNum omcSqDen
  push_cast
  field_simp
  ring

/-! ### Section 2: Analytic `Offer` lemmas (zero-calculus `y` elimination!) -/

theorem omcSq_antitone {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) :
    1 / 2 - b ^ 2 / 24 + b ^ 4 / 720 - b ^ 6 / 40320 ≤
      1 / 2 - a ^ 2 / 24 + a ^ 4 / 720 - a ^ 6 / 40320 := by
  set u := a ^ 2
  set v := b ^ 2
  have huv : 0 ≤ v - u := by unfold u v; nlinarith
  have hpos : 0 ≤ 1680 - 56 * (u + v) + (u ^ 2 + u * v + v ^ 2) := by
    nlinarith [sq_nonneg (u + v - 112 / 3), sq_nonneg (u - v)]
  have hfac : (1 / 2 - a ^ 2 / 24 + a ^ 4 / 720 - a ^ 6 / 40320) -
      (1 / 2 - b ^ 2 / 24 + b ^ 4 / 720 - b ^ 6 / 40320) =
      (v - u) * (1680 - 56 * (u + v) + (u ^ 2 + u * v + v ^ 2)) / 40320 := by
    unfold u v; ring
  have hnn : 0 ≤ (v - u) * (1680 - 56 * (u + v) + (u ^ 2 + u * v + v ^ 2)) / 40320 := by
    positivity
  linarith

theorem quad_elimin {h q d y : ℝ} (hq1 : q < 1 / 25) :
    h + q * y ^ 2 - (y - d) ^ 2 / 25 ≤ h + q / (1 - 25 * q) * d ^ 2 := by
  have hden : 0 < 1 - 25 * q := by linarith
  have hpos : 0 < 25 * (1 - 25 * q) := by linarith
  have hsq : 0 ≤ ((1 - 25 * q) * y - d) ^ 2 := sq_nonneg _
  have h1 : (1 - 25 * q) * (q / (1 - 25 * q)) = q := mul_div_cancel₀ q hden.ne'
  have hid : (25 * (1 - 25 * q)) * (h + q / (1 - 25 * q) * d ^ 2 - (h + q * y ^ 2 - (y - d) ^ 2 / 25)) =
      ((1 - 25 * q) * y - d) ^ 2 := by
    linear_combination 25 * d ^ 2 * h1
  nlinarith

theorem offer_of_near_cos {h hi q d d1 k c : ℝ}
    (hh : h ≤ hi) (hq0 : 0 < q) (hq1 : q < 1 / 25)
    (hd0 : 0 ≤ d) (hd1 : d ≤ d1)
    (hk1 : 1 < k) (hkpi : k * d1 ≤ π) (hc : c ≤ crest k) (hhc : hi < c)
    (hineq : q / (1 - 25 * q) ≤
      (c - hi) * k ^ 2 * (1 / 2 - (k * d1) ^ 2 / 24 + (k * d1) ^ 4 / 720 - (k * d1) ^ 6 / 40320))
    (y : ℝ) :
    Offer d h (h + q * y ^ 2 - (y - d) ^ 2 / 25) := by
  refine Or.inr (Or.inl ⟨k, hk1, by nlinarith, ?_⟩)
  have hq_le := quad_elimin (h := h) (d := d) (y := y) hq1
  have hkd0 : 0 ≤ k * d := by positivity
  have hkd1 : k * d ≤ k * d1 := by nlinarith
  have hant := omcSq_antitone hkd0 hkd1
  have hcos := one_minus_cos_div_sq_oct hkd0
  have h1 : q / (1 - 25 * q) * d ^ 2 ≤ (c - hi) * (1 - Real.cos (k * d)) := by
    calc q / (1 - 25 * q) * d ^ 2
        ≤ ((c - hi) * k ^ 2 * (1 / 2 - (k * d1) ^ 2 / 24 + (k * d1) ^ 4 / 720 - (k * d1) ^ 6 / 40320)) * d ^ 2 :=
          mul_le_mul_of_nonneg_right hineq (sq_nonneg d)
      _ = (c - hi) * ((1 / 2 - (k * d1) ^ 2 / 24 + (k * d1) ^ 4 / 720 - (k * d1) ^ 6 / 40320) * (k * d) ^ 2) := by ring
      _ ≤ (c - hi) * ((1 / 2 - (k * d) ^ 2 / 24 + (k * d) ^ 4 / 720 - (k * d) ^ 6 / 40320) * (k * d) ^ 2) := by
          exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hant (sq_nonneg _)) (by linarith)
      _ ≤ (c - hi) * (1 - Real.cos (k * d)) :=
          mul_le_mul_of_nonneg_left hcos (by linarith)
  have h2 : 0 ≤ 1 - Real.cos (k * d) := by linarith [Real.cos_le_one (k * d)]
  have h3 : (c - hi) * (1 - Real.cos (k * d)) ≤ (crest k - h) * (1 - Real.cos (k * d)) :=
    mul_le_mul_of_nonneg_right (by linarith) h2
  linarith

theorem offer_mono {d h z1 z2 : ℝ} (hle : z1 ≤ z2) (ho : Offer d h z2) : Offer d h z1 := by
  rcases ho with h0 | ⟨k, hk, hpi, hv⟩ | ⟨w, hw, hv⟩
  · exact Or.inl (hle.trans h0)
  · exact Or.inr (Or.inl ⟨k, hk, hpi, hle.trans hv⟩)
  · exact Or.inr (Or.inr ⟨w, hw, by linarith⟩)

theorem shift_quad_bound {h q d d1 Δ y : ℝ}
    (hq0 : 0 < q) (hq1 : q ≤ 1 / 25) (hd1 : d ≤ d1) (hΔ0 : 0 ≤ Δ)
    (hy : y ≤ d + Δ) (hslope : (1 - 25 * q) * Δ ≤ 25 * q * d) :
    h + q * y ^ 2 - (y - d) ^ 2 / 25 ≤ h + q * (d1 + Δ) ^ 2 - Δ ^ 2 / 25 := by
  set u := d + Δ - y
  have hu : 0 ≤ u := by unfold u; linarith
  have hdiff : (h + q * (d + Δ) ^ 2 - Δ ^ 2 / 25) - (h + q * y ^ 2 - (y - d) ^ 2 / 25) =
      (1 / 25 - q) * u ^ 2 + (2 / 25) * u * (25 * q * d - (1 - 25 * q) * Δ) := by
    unfold u; ring
  have h1 : 0 ≤ (1 / 25 - q) * u ^ 2 := mul_nonneg (by linarith) (sq_nonneg u)
  have h2 : 0 ≤ (2 / 25) * u * (25 * q * d - (1 - 25 * q) * Δ) :=
    mul_nonneg (by positivity) (by linarith)
  have hd_nn : 0 ≤ d + Δ := by
    have : 0 ≤ 25 * q * d := by nlinarith
    have : 0 ≤ d := by nlinarith
    linarith
  have hsq : (d + Δ) ^ 2 ≤ (d1 + Δ) ^ 2 := pow_le_pow_left₀ hd_nn (by linarith) 2
  have hmono : q * (d + Δ) ^ 2 ≤ q * (d1 + Δ) ^ 2 := mul_le_mul_of_nonneg_left hsq hq0.le
  linarith

theorem cos_le_cos_oct_of_le {k d0 d d1 : ℝ}
    (hk : 0 < k) (hd0 : 0 ≤ d0) (hd : d ∈ Icc d0 d1) (hpi : k * d1 ≤ π) :
    Real.cos (k * d) ≤
      1 - (k * d0) ^ 2 / 2 + (k * d0) ^ 4 / 24 - (k * d0) ^ 6 / 720 + (k * d0) ^ 8 / 40320 := by
  have hanti : Real.cos (k * d) ≤ Real.cos (k * d0) := by
    rcases eq_or_lt_of_le hd.1 with rfl | hlt
    · exact le_rfl
    · exact (Real.strictAntiOn_cos ⟨mul_nonneg hk.le hd0, by nlinarith [hd.1, hd.2]⟩
        ⟨mul_nonneg hk.le (hd0.trans hd.1), by nlinarith [hd.2]⟩ (by nlinarith)).le
  exact hanti.trans (cos_le_oct (mul_nonneg hk.le hd0))

/-! ### Section 3: Pure-`ℕ`/`ℤ` checkers for `strong` and `minorant` -/

def strongCertIdx (j : Fin 29) : Fin 17 :=
  match j.val with
  | 0 => ⟨11, by decide⟩
  | 1 => ⟨11, by decide⟩
  | 2 => ⟨11, by decide⟩
  | 3 => ⟨11, by decide⟩
  | 4 => ⟨10, by decide⟩
  | 5 => ⟨10, by decide⟩
  | 6 => ⟨10, by decide⟩
  | 7 => ⟨10, by decide⟩
  | 8 => ⟨10, by decide⟩
  | 9 => ⟨10, by decide⟩
  | 10 => ⟨10, by decide⟩
  | 11 => ⟨9, by decide⟩
  | 12 => ⟨9, by decide⟩
  | 13 => ⟨9, by decide⟩
  | 14 => ⟨9, by decide⟩
  | 15 => ⟨9, by decide⟩
  | 16 => ⟨9, by decide⟩
  | 17 => ⟨8, by decide⟩
  | 18 => ⟨8, by decide⟩
  | 19 => ⟨8, by decide⟩
  | 20 => ⟨8, by decide⟩
  | 21 => ⟨8, by decide⟩
  | 22 => ⟨8, by decide⟩
  | 23 => ⟨7, by decide⟩
  | 24 => ⟨7, by decide⟩
  | 25 => ⟨6, by decide⟩
  | 26 => ⟨5, by decide⟩
  | 27 => ⟨4, by decide⟩
  | _ => ⟨4, by decide⟩

def checkStrongRow (j : Fin 29) : Bool :=
  let s := rowSpecs j
  let ci := strongCertIdx j
  let kn := crestKNum ci
  let kd := crestKDen ci
  let cN := crestLBNum ci
  let cD := crestLBDen ci
  let p := kn * 56
  let q := kd * 100
  let fN := omcSqNum p q
  let fD := omcSqDen q
  -- hi < c, k * 56/100 <= 314159/100000, br/(1-25*br) <= (c-hi)*k^2*(fN/fD)
  ratLt (s.hiM : ℤ) 1000 (cN : ℤ) cD &&
  ratLe ((kn * 56 : ℕ) : ℤ) (kd * 100) 314159 100000 &&
  ratLe (s.brU : ℤ) (1000000 - 25 * s.brU)
    (((cN : ℤ) * 1000 - (s.hiM : ℤ) * (cD : ℤ)) * ((kn * kn : ℕ) : ℤ) * fN)
    (cD * 1000 * (kd * kd) * fD)

def checkAllStrong : Bool :=
  (List.finRange 29).all checkStrongRow

theorem checkAllStrong_true : checkAllStrong = true := by decide +kernel

def checkNearCosCert (s : RowSpec) (b256 : ℕ) (ci : Fin 17) : Bool :=
  let kn := crestKNum ci
  let kd := crestKDen ci
  let cN := crestLBNum ci
  let cD := crestLBDen ci
  let p := kn * b256
  let q := kd * 256
  let fN := omcSqNum p q
  let fD := omcSqDen q
  ratLt (s.hiM : ℤ) 1000 (cN : ℤ) cD &&
  ratLe ((kn * b256 : ℕ) : ℤ) (kd * 256) 314159 100000 &&
  ratLe (s.qU : ℤ) (1000000 - 25 * s.qU)
    (((cN : ℤ) * 1000 - (s.hiM : ℤ) * (cD : ℤ)) * ((kn * kn : ℕ) : ℤ) * fN)
    (cD * 1000 * (kd * kd) * fD)

def checkCosCert (s : RowSpec) (a256 b256 : ℕ) (ci : Fin 17) (yc : YCert) : Bool :=
  let kn := crestKNum ci
  let kd := crestKDen ci
  let cN := crestLBNum ci
  let cD := crestLBDen ci
  let coN := cosOctNum (kn * a256) (kd * 256)
  let coD := cosOctDen (kd * 256)
  -- Z_hi = c + (hi - c) * co = (cN*1000*coD + (hiM*cD - cN*1000)*coN) / (cD*1000*coD)
  let zNum : ℤ := (cN : ℤ) * 1000 * (coD : ℤ) + ((s.hiM : ℤ) * (cD : ℤ) - (cN : ℤ) * 1000) * coN
  let zDen : ℕ := cD * 1000 * coD
  let baseOk := ratLt (s.hiM : ℤ) 1000 (cN : ℤ) cD &&
    ratLe ((kn * b256 : ℕ) : ℤ) (kd * 256) 314159 100000
  if !baseOk then false
  else match yc with
  | .cap =>
    decide (coN ≤ 0) && ratLe 48 100 zNum zDen
  | .quad =>
    -- q / (1 - 25*q) * (b256/256)^2 <= (c - hi) * (1 - co)
    ratLe ((s.qU * b256 * b256 : ℕ) : ℤ) ((1000000 - 25 * s.qU) * 65536)
      (((cN : ℤ) * 1000 - (s.hiM : ℤ) * (cD : ℤ)) * ((coD : ℤ) - coN))
      (cD * 1000 * coD)
  | .shift dNum betaNum =>
    -- 1) 48/100 - (dNum/1024)^2 / 25 <= zNum/zDen
    let c1 := ratLe (48 * 25 * 1048576 - 100 * (dNum : ℤ) * dNum) (100 * 25 * 1048576) zNum zDen
    -- 2) co <= 0 OR co <= 2 * (dNum/1024) * (betaNum/1024) / 25
    let c2 := decide (coN ≤ 0) || ratLe coN coD (2 * (dNum : ℤ) * (betaNum : ℤ)) (25 * 1048576)
    -- 3) hi + q*(d1 + D0)^2 - D0^2/25 <= zNum/zDen
    --    d1 + D0 = (4*b256 + dNum) / 1024
    let sd := 4 * b256 + dNum
    let lhs3N : ℤ := (s.hiM : ℤ) * 1000 * 25 * 1048576 +
        (s.qU : ℤ) * 25 * (sd : ℤ) * sd - 1000000 * (dNum : ℤ) * dNum
    let lhs3D : ℕ := 1000000 * 25 * 1048576
    let c3 := ratLe lhs3N lhs3D zNum zDen
    -- 4) 2*q*(d1+D0)*beta - 2*D0*beta/25 <= 1 - co
    let lhs4N : ℤ := 2 * (betaNum : ℤ) * (25 * (s.qU : ℤ) * (sd : ℤ) - 1000000 * (dNum : ℤ))
    let lhs4D : ℕ := 1000000 * 25 * 1048576
    let c4 := ratLe lhs4N lhs4D ((coD : ℤ) - coN) coD
    -- 5) (1 - 25*q) * (D0 + beta*(hi - lo)) <= 25*q*d0
    let lhs5N : ℤ := ((1000000 - 25 * s.qU : ℕ) : ℤ) *
        ((dNum : ℤ) * 1000 + (betaNum : ℤ) * ((s.hiM - s.loM : ℕ) : ℤ))
    let lhs5D : ℕ := 1000000 * 1024 * 1000
    let c5 := ratLe lhs5N lhs5D ((25 * s.qU * a256 : ℕ) : ℤ) (1000000 * 256)
    c1 && c2 && c3 && c4 && c5

def checkBinCert (s : RowSpec) (a256 b256 o : ℕ) (z0Num : ℤ) (terms : List (ℕ × ℤ))
    (yc : YCert) : Bool :=
  let val40 := kGaussIntervalFixDn a256 b256 256 o 64 256 z0Num terms
  -- Z = val40 / N1 - (o / 64) * (hiM / 1000)
  --   = (val40 * 64000 - o * hiM * N1) / (N1 * 64000)
  let zNum : ℤ := (val40 : ℤ) * 64000 - (o : ℤ) * (s.hiM : ℤ) * one
  let zDen : ℕ := N1 * 64000
  match yc with
  | .cap => ratLe 48 100 zNum zDen
  | .quad =>
    let lhsN : ℤ := (s.hiM : ℤ) * ((1000000 - 25 * s.qU : ℕ) : ℤ) * 65536 +
        1000 * ((s.qU * b256 * b256 : ℕ) : ℤ)
    let lhsD : ℕ := 1000 * (1000000 - 25 * s.qU) * 65536
    ratLe lhsN lhsD zNum zDen
  | .shift dNum _ =>
    let c1 := ratLe (48 * 25 * 1048576 - 100 * (dNum : ℤ) * dNum) (100 * 25 * 1048576) zNum zDen
    let sd := 4 * b256 + dNum
    let lhs3N : ℤ := (s.hiM : ℤ) * 1000 * 25 * 1048576 +
        (s.qU : ℤ) * 25 * (sd : ℤ) * sd - 1000000 * (dNum : ℤ) * dNum
    let lhs3D : ℕ := 1000000 * 25 * 1048576
    let c3 := ratLe lhs3N lhs3D zNum zDen
    let c5 := ratLe (((1000000 - 25 * s.qU) * dNum : ℕ) : ℤ) (1000000 * 1024)
        ((25 * s.qU * a256 : ℕ) : ℤ) (1000000 * 256)
    c1 && c3 && c5

def checkCertList (s : RowSpec) (cur target : ℕ) : List RowCert → Bool
  | [] => Nat.beq cur target
  | .nearCos b256 ci :: rest =>
    Nat.beq cur 0 && Nat.blt 0 b256 && checkNearCosCert s b256 ci &&
      checkCertList s b256 target rest
  | .cos a256 b256 ci yc :: rest =>
    Nat.beq cur a256 && Nat.blt a256 b256 && checkCosCert s a256 b256 ci yc &&
      checkCertList s b256 target rest
  | .bin a256 b256 o z0Num terms yc :: rest =>
    Nat.beq cur a256 && Nat.blt a256 b256 && checkBinCert s a256 b256 o z0Num terms yc &&
      checkCertList s b256 target rest

/-! ### Section 4: Soundness of the pure-`ℕ`/`ℤ` checkers -/

private theorem checkNearCosCert_sound {s : RowSpec} {b256 : ℕ} {ci : Fin 17}
    (hq0 : 0 < s.qU) (hq1 : 25 * s.qU < 1000000)
    (hok : checkNearCosCert s b256 ci = true)
    {h d y : ℝ} (hh : h ≤ (s.hiM : ℝ) / 1000)
    (hd : d ∈ Icc (0 : ℝ) ((b256 : ℝ) / 256)) :
    Offer d h (min 0.48 (h + ((s.qU : ℝ) / 1000000) * y ^ 2) - (y - d) ^ 2 / 25) := by
  unfold checkNearCosCert at hok
  simp only [Bool.and_eq_true] at hok
  rcases hok with ⟨⟨h1, h2⟩, h3⟩
  have hkd := crestKDen_pos ci
  have hcd := crestLBDen_pos ci
  have hlt : (s.hiM : ℝ) / 1000 < crestLB ci := by
    simpa [crestLB] using ratLt_sound (by norm_num) hcd h1
  have hpi : crestK ci * ((b256 : ℝ) / 256) ≤ π := by
    have hr := ratLe_sound (by positivity : 0 < crestKDen ci * 256) (by norm_num) h2
    have hEq : (((crestKNum ci * b256 : ℕ) : ℤ) : ℝ) / ((crestKDen ci * 256 : ℕ) : ℝ) =
        crestK ci * ((b256 : ℝ) / 256) := by
      unfold crestK; push_cast; ring
    rw [hEq] at hr
    linarith [Real.pi_gt_d6]
  have hq0r : (0 : ℝ) < (s.qU : ℝ) / 1000000 := by
    have : (0 : ℝ) < s.qU := by exact_mod_cast hq0
    positivity
  have hq1r : (s.qU : ℝ) / 1000000 < 1 / 25 := by
    have : (25 * s.qU : ℝ) < 1000000 := by exact_mod_cast hq1
    linarith
  have hd_pos1 : 0 < 1000000 - 25 * s.qU := by omega
  have hqden : 0 < crestKDen ci * 256 := by positivity
  have hfd : 0 < omcSqDen (crestKDen ci * 256) := by unfold omcSqDen; positivity
  have hden2 : 0 < crestLBDen ci * 1000 * (crestKDen ci * crestKDen ci) * omcSqDen (crestKDen ci * 256) := by
    positivity
  have hineq_r := ratLe_sound hd_pos1 hden2 h3
  have hlhs : ((s.qU : ℤ) : ℝ) / ((1000000 - 25 * s.qU : ℕ) : ℝ) =
      ((s.qU : ℝ) / 1000000) / (1 - 25 * ((s.qU : ℝ) / 1000000)) := by
    rw [Nat.cast_sub (by omega)]; push_cast; field_simp
  have hrhs : ((((crestLBNum ci : ℤ) * 1000 - (s.hiM : ℤ) * (crestLBDen ci : ℤ)) *
      ((crestKNum ci * crestKNum ci : ℕ) : ℤ) * omcSqNum (crestKNum ci * b256) (crestKDen ci * 256) : ℤ) : ℝ) /
      ((crestLBDen ci * 1000 * (crestKDen ci * crestKDen ci) * omcSqDen (crestKDen ci * 256) : ℕ) : ℝ) =
      (crestLB ci - (s.hiM : ℝ) / 1000) * (crestK ci) ^ 2 *
        (1 / 2 - (crestK ci * ((b256 : ℝ) / 256)) ^ 2 / 24 +
          (crestK ci * ((b256 : ℝ) / 256)) ^ 4 / 720 -
          (crestK ci * ((b256 : ℝ) / 256)) ^ 6 / 40320) := by
    have hom := omcSq_eq (crestKNum ci * b256) (crestKDen ci * 256) hqden
    have hx : ((crestKNum ci * b256 : ℕ) : ℝ) / ((crestKDen ci * 256 : ℕ) : ℝ) =
        crestK ci * ((b256 : ℝ) / 256) := by unfold crestK; push_cast; ring
    rw [hx] at hom
    rw [hom]
    unfold crestLB crestK
    have hcdr : (0 : ℝ) < crestLBDen ci := by exact_mod_cast hcd
    have hkdr : (0 : ℝ) < crestKDen ci := by exact_mod_cast hkd
    have hfdr : (0 : ℝ) < omcSqDen (crestKDen ci * 256) := by exact_mod_cast hfd
    push_cast
    field_simp
  rw [hlhs, hrhs] at hineq_r
  refine offer_mono (sub_le_sub_right (min_le_right _ _) _) ?_
  exact offer_of_near_cos hh hq0r hq1r hd.1 hd.2 (crestK_gt_one ci) hpi (crestLB_le ci) hlt hineq_r y

set_option maxHeartbeats 800000 in
private theorem checkCosCert_sound {s : RowSpec} {a256 b256 : ℕ} {ci : Fin 17} {yc : YCert}
    (hlo : s.loM ≤ s.hiM) (hq0 : 0 < s.qU) (hq1 : 25 * s.qU < 1000000)
    (hok : checkCosCert s a256 b256 ci yc = true)
    {h d y : ℝ} (hh : h ∈ Icc ((s.loM : ℝ) / 1000) ((s.hiM : ℝ) / 1000))
    (hd : d ∈ Icc ((a256 : ℝ) / 256) ((b256 : ℝ) / 256)) :
    Offer d h (min 0.48 (h + ((s.qU : ℝ) / 1000000) * y ^ 2) - (y - d) ^ 2 / 25) := by
  unfold checkCosCert at hok
  dsimp only at hok
  set kn := crestKNum ci
  set kd := crestKDen ci
  set cN := crestLBNum ci
  set cD := crestLBDen ci
  set coN := cosOctNum (kn * a256) (kd * 256)
  set coD := cosOctDen (kd * 256)
  set zNum : ℤ := (cN : ℤ) * 1000 * (coD : ℤ) + ((s.hiM : ℤ) * (cD : ℤ) - (cN : ℤ) * 1000) * coN
  set zDen : ℕ := cD * 1000 * coD
  set baseOk := ratLt (s.hiM : ℤ) 1000 (cN : ℤ) cD &&
      ratLe ((kn * b256 : ℕ) : ℤ) (kd * 256) 314159 100000
  have hbase : baseOk = true := by
    by_cases hb : baseOk = true
    · exact hb
    · simp [hb] at hok
  rw [hbase] at hok
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte] at hok
  simp only [baseOk, Bool.and_eq_true] at hbase
  have hkd := crestKDen_pos ci
  have hcd := crestLBDen_pos ci
  have hqden : 0 < kd * 256 := by positivity
  have hcod : 0 < coD := by unfold coD cosOctDen; positivity
  have hzden : 0 < zDen := by unfold zDen; positivity
  have hlt : (s.hiM : ℝ) / 1000 < crestLB ci := by
    simpa [crestLB, cN, cD] using ratLt_sound (by norm_num) hcd hbase.1
  have hpi : crestK ci * ((b256 : ℝ) / 256) ≤ π := by
    have hr := ratLe_sound hqden (by norm_num) hbase.2
    have hEq : (((kn * b256 : ℕ) : ℤ) : ℝ) / ((kd * 256 : ℕ) : ℝ) =
        crestK ci * ((b256 : ℝ) / 256) := by unfold crestK kn kd; push_cast; ring
    rw [hEq] at hr
    linarith [Real.pi_gt_d6]
  have hk1 := crestK_gt_one ci
  have hcos_le : Real.cos (crestK ci * d) ≤ (coN : ℝ) / coD := by
    have h1 := cos_le_cos_oct_of_le (by linarith) (by positivity) hd hpi
    have h2 := cosOct_eq (kn * a256) (kd * 256) hqden
    have hx : ((kn * a256 : ℕ) : ℝ) / ((kd * 256 : ℕ) : ℝ) = crestK ci * ((a256 : ℝ) / 256) := by
      unfold crestK kn kd; push_cast; ring
    rw [hx] at h2
    linarith
  have hcrest : crestLB ci ≤ crest (crestK ci) := crestLB_le ci
  have hcos_rhs : crestLB ci + (h - crestLB ci) * ((coN : ℝ) / coD) ≤
      crest (crestK ci) + (h - crest (crestK ci)) * Real.cos (crestK ci * d) := by
    have hhc : h - crestLB ci ≤ 0 := by linarith [hh.2, hlt]
    have h1 : crestLB ci + (h - crestLB ci) * ((coN : ℝ) / coD) ≤
        crestLB ci + (h - crestLB ci) * Real.cos (crestK ci * d) := by nlinarith
    have h2 : 0 ≤ 1 - Real.cos (crestK ci * d) := by linarith [Real.cos_le_one (crestK ci * d)]
    nlinarith
  have hz_eq : (zNum : ℝ) / zDen = crestLB ci + ((s.hiM : ℝ) / 1000 - crestLB ci) * ((coN : ℝ) / coD) := by
    unfold zNum zDen crestLB cN cD
    have hcdr : (0 : ℝ) < crestLBDen ci := by exact_mod_cast hcd
    have hcodr : (0 : ℝ) < coD := by exact_mod_cast hcod
    push_cast; field_simp
  have hq0r : (0 : ℝ) < (s.qU : ℝ) / 1000000 := by
    have h : (0 : ℝ) < s.qU := by exact_mod_cast hq0
    positivity
  have hq1r : (s.qU : ℝ) / 1000000 < 1 / 25 := by
    have h : (25 * s.qU : ℝ) < 1000000 := by exact_mod_cast hq1
    linarith
  refine Or.inr (Or.inl ⟨crestK ci, hk1, by nlinarith [hd.2], ?_⟩)
  refine le_trans ?_ hcos_rhs
  cases yc with
  | cap =>
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hok
    have hco_le : (coN : ℝ) / coD ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast hok.1) (by positivity)
    have h48 := ratLe_sound (by norm_num) hzden hok.2
    rw [hz_eq] at h48
    have hmin : min 0.48 (h + (s.qU : ℝ) / 1000000 * y ^ 2) - (y - d) ^ 2 / 25 ≤ 48 / 100 := by
      have : min 0.48 (h + (s.qU : ℝ) / 1000000 * y ^ 2) ≤ 48 / 100 :=
        (min_le_left _ _).trans (by norm_num)
      nlinarith [sq_nonneg (y - d)]
    nlinarith [hh.2]
  | quad =>
    have hd_pos1 : 0 < (1000000 - 25 * s.qU) * 65536 := by omega
    have hr := ratLe_sound hd_pos1 hzden hok
    have hlhs : (((s.qU * b256 * b256 : ℕ) : ℤ) : ℝ) / (((1000000 - 25 * s.qU) * 65536 : ℕ) : ℝ) =
        ((s.qU : ℝ) / 1000000) / (1 - 25 * ((s.qU : ℝ) / 1000000)) * ((b256 : ℝ) / 256) ^ 2 := by
      have hne : (1000000 : ℝ) - 25 * s.qU ≠ 0 := by
        have h : (25 * s.qU : ℝ) < 1000000 := by exact_mod_cast hq1
        linarith
      push_cast
      rw [Nat.cast_sub (by omega)]
      push_cast
      field_simp [hne]
      ring
    have hrhs : ((((cN : ℤ) * 1000 - (s.hiM : ℤ) * (cD : ℤ)) * ((coD : ℤ) - coN) : ℤ) : ℝ) / (zDen : ℝ) =
        (crestLB ci - (s.hiM : ℝ) / 1000) * (1 - (coN : ℝ) / coD) := by
      unfold zDen crestLB cN cD
      have hcdr : (0 : ℝ) < crestLBDen ci := by exact_mod_cast hcd
      have hcodr : (0 : ℝ) < coD := by exact_mod_cast hcod
      push_cast; field_simp
    rw [hlhs, hrhs] at hr
    have hq_el := quad_elimin (h := h) (d := d) (y := y) hq1r
    have hd_sq : d ^ 2 ≤ ((b256 : ℝ) / 256) ^ 2 :=
      pow_le_pow_left₀ (le_trans (by positivity) hd.1) hd.2 2
    have h1mco : 0 ≤ 1 - (coN : ℝ) / coD := by
      have : (coN : ℝ) / coD ≤ 1 := by
        -- Wait: from cos_le_cos_oct? No, even easier: if 1 - co < 0 then hr is impossible since LHS >= 0 and c - hi > 0!
        by_contra hlt1; push_neg at hlt1
        have hneg : (crestLB ci - (s.hiM : ℝ) / 1000) * (1 - (coN : ℝ) / coD) < 0 :=
          mul_neg_of_pos_of_neg (by linarith) (by linarith)
        have hpos : 0 ≤ ((s.qU : ℝ) / 1000000) / (1 - 25 * ((s.qU : ℝ) / 1000000)) * ((b256 : ℝ) / 256) ^ 2 := by
          have : 0 < 1 - 25 * ((s.qU : ℝ) / 1000000) := by linarith
          positivity
        linarith
      linarith
    have hle1 : min 0.48 (h + (s.qU : ℝ) / 1000000 * y ^ 2) - (y - d) ^ 2 / 25 ≤
        h + ((s.qU : ℝ) / 1000000) / (1 - 25 * ((s.qU : ℝ) / 1000000)) * d ^ 2 :=
      (sub_le_sub_right (min_le_right _ _) _).trans hq_el
    have hle2 : ((s.qU : ℝ) / 1000000) / (1 - 25 * ((s.qU : ℝ) / 1000000)) * d ^ 2 ≤
        ((s.qU : ℝ) / 1000000) / (1 - 25 * ((s.qU : ℝ) / 1000000)) * ((b256 : ℝ) / 256) ^ 2 :=
      mul_le_mul_of_nonneg_left hd_sq (div_nonneg hq0r.le (by linarith))
    have hle3 : (crestLB ci - (s.hiM : ℝ) / 1000) * (1 - (coN : ℝ) / coD) ≤
        (crestLB ci - h) * (1 - (coN : ℝ) / coD) :=
      mul_le_mul_of_nonneg_right (by linarith [hh.2]) h1mco
    linarith
  | shift dNum betaNum =>
    simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at hok
    rcases hok with ⟨⟨⟨⟨hc1, hc2⟩, hc3⟩, hc4⟩, hc5⟩
    set D0 : ℝ := (dNum : ℝ) / 1024
    set beta : ℝ := (betaNum : ℝ) / 1024
    set q : ℝ := (s.qU : ℝ) / 1000000
    set hi : ℝ := (s.hiM : ℝ) / 1000
    set lo : ℝ := (s.loM : ℝ) / 1000
    set d0 : ℝ := (a256 : ℝ) / 256
    set d1 : ℝ := (b256 : ℝ) / 256
    set co : ℝ := (coN : ℝ) / coD
    set u : ℝ := hi - h
    have hu0 : 0 ≤ u := by unfold u; linarith [hh.2]
    have huhi : u ≤ hi - lo := by unfold u; linarith [hh.1]
    have hD0_nn : 0 ≤ D0 := by unfold D0; positivity
    have hbeta_nn : 0 ≤ beta := by unfold beta; positivity
    have h1 : 48 / 100 - D0 ^ 2 / 25 ≤ crestLB ci + (hi - crestLB ci) * co := by
      have hr := ratLe_sound (by norm_num) hzden hc1
      rw [hz_eq] at hr
      have hl : ((48 * 25 * 1048576 - 100 * (dNum : ℤ) * dNum : ℤ) : ℝ) / ((100 * 25 * 1048576 : ℕ) : ℝ) =
          48 / 100 - D0 ^ 2 / 25 := by unfold D0; push_cast; ring
      rw [hl] at hr; exact hr
    have h2 : co * u ≤ 2 * D0 * beta / 25 * u := by
      rcases hc2 with hco | hle
      · have hco_r : co ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast hco) (by positivity)
        have : 0 ≤ 2 * D0 * beta / 25 := by positivity
        nlinarith
      · have hr := ratLe_sound hcod (by norm_num) hle
        have hrhs : ((2 * (dNum : ℤ) * (betaNum : ℤ) : ℤ) : ℝ) / ((25 * 1048576 : ℕ) : ℝ) =
            2 * D0 * beta / 25 := by unfold D0 beta; push_cast; ring
        rw [hrhs] at hr
        exact mul_le_mul_of_nonneg_right hr hu0
    have h3 : hi + q * (d1 + D0) ^ 2 - D0 ^ 2 / 25 ≤ crestLB ci + (hi - crestLB ci) * co := by
      have hr := ratLe_sound (by norm_num) hzden hc3
      rw [hz_eq] at hr
      have hl : (((s.hiM : ℤ) * 1000 * 25 * 1048576 + (s.qU : ℤ) * 25 * ((4 * b256 + dNum : ℕ) : ℤ) *
          ((4 * b256 + dNum : ℕ) : ℤ) - 1000000 * (dNum : ℤ) * dNum : ℤ) : ℝ) /
          ((1000000 * 25 * 1048576 : ℕ) : ℝ) = hi + q * (d1 + D0) ^ 2 - D0 ^ 2 / 25 := by
        unfold hi q d1 D0; push_cast; ring
      rw [hl] at hr; exact hr
    have h4 : 2 * q * (d1 + D0) * beta - 2 * D0 * beta / 25 ≤ 1 - co := by
      have hr := ratLe_sound (by norm_num) hcod hc4
      have hl : ((2 * (betaNum : ℤ) * (25 * (s.qU : ℤ) * ((4 * b256 + dNum : ℕ) : ℤ) -
          1000000 * (dNum : ℤ)) : ℤ) : ℝ) / ((1000000 * 25 * 1048576 : ℕ) : ℝ) =
          2 * q * (d1 + D0) * beta - 2 * D0 * beta / 25 := by
        unfold q d1 D0 beta; push_cast; ring
      have hrhs : (((coD : ℤ) - coN : ℤ) : ℝ) / (coD : ℝ) = 1 - co := by
        unfold co
        have h : (0 : ℝ) < coD := by exact_mod_cast hcod
        push_cast; field_simp
      rw [hl, hrhs] at hr; exact hr
    have h5 : (1 - 25 * q) * (D0 + beta * (hi - lo)) ≤ 25 * q * d0 := by
      have hr := ratLe_sound (by norm_num) (by norm_num) hc5
      have hl : ((((1000000 - 25 * s.qU : ℕ) : ℤ) * ((dNum : ℤ) * 1000 +
          (betaNum : ℤ) * ((s.hiM - s.loM : ℕ) : ℤ)) : ℤ) : ℝ) / ((1000000 * 1024 * 1000 : ℕ) : ℝ) =
          (1 - 25 * q) * (D0 + beta * (hi - lo)) := by
        unfold q D0 beta hi lo
        push_cast
        rw [Nat.cast_sub (by omega), Nat.cast_sub hlo]
        push_cast; ring
      have hrhs : (((25 * s.qU * a256 : ℕ) : ℤ) : ℝ) / ((1000000 * 256 : ℕ) : ℝ) = 25 * q * d0 := by
        unfold q d0; push_cast; ring
      rw [hl, hrhs] at hr; exact hr
    set Δ := D0 + beta * u
    have hΔ_nn : 0 ≤ Δ := by unfold Δ; positivity
    rcases le_or_gt y (d + Δ) with hyle | hygt
    · have hslope : (1 - 25 * q) * Δ ≤ 25 * q * d := by
        have h1m : 0 ≤ 1 - 25 * q := by linarith
        have hΔle : Δ ≤ D0 + beta * (hi - lo) := by unfold Δ; nlinarith
        have hdd0 : d0 ≤ d := hd.1
        nlinarith [hq0r]
      have hqb := shift_quad_bound (h := h) (q := q) (d := d) (d1 := d1) (Δ := Δ) (y := y)
        hq0r hq1r.le hd.2 hΔ_nn hyle hslope
      have hexp : h + q * (d1 + Δ) ^ 2 - Δ ^ 2 / 25 =
          (hi + q * (d1 + D0) ^ 2 - D0 ^ 2 / 25) +
          u * (2 * q * (d1 + D0) * beta - 2 * D0 * beta / 25 - 1) -
          (1 / 25 - q) * beta ^ 2 * u ^ 2 := by
        unfold Δ u; ring
      have hsq : 0 ≤ (1 / 25 - q) * beta ^ 2 * u ^ 2 :=
        mul_nonneg (mul_nonneg (by linarith) (sq_nonneg beta)) (sq_nonneg u)
      have hlin : u * (2 * q * (d1 + D0) * beta - 2 * D0 * beta / 25 - 1) ≤ u * (-co) := by
        exact mul_le_mul_of_nonneg_left (by linarith) hu0
      have hmin : min 0.48 (h + q * y ^ 2) - (y - d) ^ 2 / 25 ≤ h + q * y ^ 2 - (y - d) ^ 2 / 25 :=
        sub_le_sub_right (min_le_right _ _) _
      have hrhs_eq : crestLB ci + (h - crestLB ci) * co =
          (crestLB ci + (hi - crestLB ci) * co) - u * co := by unfold u; ring
      linarith
    · have hsq : Δ ^ 2 ≤ (y - d) ^ 2 := pow_le_pow_left₀ hΔ_nn (by linarith) 2
      have hmin : min 0.48 (h + q * y ^ 2) - (y - d) ^ 2 / 25 ≤ 48 / 100 - Δ ^ 2 / 25 := by
        have : min 0.48 (h + q * y ^ 2) ≤ 48 / 100 := (min_le_left _ _).trans (by norm_num)
        linarith
      have hexp : 48 / 100 - Δ ^ 2 / 25 =
          (48 / 100 - D0 ^ 2 / 25) - 2 * D0 * beta / 25 * u - beta ^ 2 * u ^ 2 / 25 := by
        unfold Δ; ring
      have hnn : 0 ≤ beta ^ 2 * u ^ 2 / 25 := by positivity
      have hrhs_eq : crestLB ci + (h - crestLB ci) * co =
          (crestLB ci + (hi - crestLB ci) * co) - co * u := by unfold u; ring
      linarith

private theorem checkBinCert_sound {s : RowSpec} {a256 b256 o : ℕ} {z0Num : ℤ}
    {terms : List (ℕ × ℤ)} {yc : YCert}
    (hq0 : 0 < s.qU) (hq1 : 25 * s.qU < 1000000)
    (hok : checkBinCert s a256 b256 o z0Num terms yc = true)
    {h d y : ℝ} (hh : h ≤ (s.hiM : ℝ) / 1000)
    (hd : d ∈ Icc ((a256 : ℝ) / 256) ((b256 : ℝ) / 256)) :
    Offer d h (min 0.48 (h + ((s.qU : ℝ) / 1000000) * y ^ 2) - (y - d) ^ 2 / 25) := by
  unfold checkBinCert at hok
  dsimp only at hok
  set val40 := kGaussIntervalFixDn a256 b256 256 o 64 256 z0Num terms
  set zNum : ℤ := (val40 : ℤ) * 64000 - (o : ℤ) * (s.hiM : ℤ) * one
  set zDen : ℕ := N1 * 64000
  have hzden : 0 < zDen := by
    unfold zDen
    have h : 0 < N1 := by decide
    positivity
  have hcross : val (val40 : ℤ) ≤ cross d ((o : ℝ) / 64) 1 :=
    kGaussIntervalFixDn_sound a256 b256 256 o 64 256 z0Num terms
      (by norm_num) (by norm_num) (by norm_num) hd
  have hsymm : cross d 1 ((o : ℝ) / 64) = cross d ((o : ℝ) / 64) 1 := by
    rcases eq_or_lt_of_le (Nat.zero_le o) with rfl | ho
    · simp [cross_zero_left, cross_zero_right]
    · exact cross_symm d 1 ((o : ℝ) / 64) one_pos (by positivity)
  have hz_eq : (zNum : ℝ) / zDen = val (val40 : ℤ) - ((o : ℝ) / 64) * ((s.hiM : ℝ) / 1000) := by
    unfold zNum zDen val
    have hN1 : (N1 : ℝ) = 2 ^ 40 := by
      have : ((N1 : ℕ) : ℤ) = one := one_cast.symm
      have hr : ((N1 : ℕ) : ℝ) = (one : ℝ) := by exact_mod_cast this
      rw [hr, one_eq]
    push_cast
    rw [hN1, one_eq]
    field_simp
    ring
  have hZ_offer : ∀ z : ℝ, z ≤ (zNum : ℝ) / zDen → Offer d h z := by
    intro z hz
    refine Or.inr (Or.inr ⟨(o : ℝ) / 64, by positivity, ?_⟩)
    rw [hsymm, min_self]
    rw [hz_eq] at hz
    have hwh : ((o : ℝ) / 64) * h ≤ ((o : ℝ) / 64) * ((s.hiM : ℝ) / 1000) :=
      mul_le_mul_of_nonneg_left hh (by positivity)
    linarith
  apply hZ_offer
  set q : ℝ := (s.qU : ℝ) / 1000000
  set hi : ℝ := (s.hiM : ℝ) / 1000
  set d0 : ℝ := (a256 : ℝ) / 256
  set d1 : ℝ := (b256 : ℝ) / 256
  have hq0r : 0 < q := by
    unfold q
    have h : (0 : ℝ) < s.qU := by exact_mod_cast hq0
    positivity
  have hq1r : q < 1 / 25 := by
    unfold q
    have h : (25 * s.qU : ℝ) < 1000000 := by exact_mod_cast hq1
    linarith
  cases yc with
  | cap =>
    have h48 := ratLe_sound (by norm_num) hzden hok
    have hmin : min 0.48 (h + q * y ^ 2) - (y - d) ^ 2 / 25 ≤ 48 / 100 := by
      have : min 0.48 (h + q * y ^ 2) ≤ 48 / 100 := (min_le_left _ _).trans (by norm_num)
      nlinarith [sq_nonneg (y - d)]
    linarith
  | quad =>
    have hd_pos1 : 0 < 1000 * (1000000 - 25 * s.qU) * 65536 := by omega
    have hr := ratLe_sound hd_pos1 hzden hok
    have hlhs : (((s.hiM : ℤ) * ((1000000 - 25 * s.qU : ℕ) : ℤ) * 65536 +
        1000 * ((s.qU * b256 * b256 : ℕ) : ℤ) : ℤ) : ℝ) /
        ((1000 * (1000000 - 25 * s.qU) * 65536 : ℕ) : ℝ) =
        hi + q / (1 - 25 * q) * d1 ^ 2 := by
      have hne : (1000000 : ℝ) - 25 * s.qU ≠ 0 := by
        have h : (25 * s.qU : ℝ) < 1000000 := by exact_mod_cast hq1
        linarith
      unfold hi q d1
      push_cast
      rw [Nat.cast_sub (by omega)]
      push_cast
      field_simp [hne]
      ring
    rw [hlhs] at hr
    have hq_el := quad_elimin (h := h) (d := d) (y := y) hq1r
    have hd_sq : d ^ 2 ≤ d1 ^ 2 := pow_le_pow_left₀ (le_trans (by positivity) hd.1) hd.2 2
    have hle1 : min 0.48 (h + q * y ^ 2) - (y - d) ^ 2 / 25 ≤ h + q / (1 - 25 * q) * d ^ 2 :=
      (sub_le_sub_right (min_le_right _ _) _).trans hq_el
    have hle2 : q / (1 - 25 * q) * d ^ 2 ≤ q / (1 - 25 * q) * d1 ^ 2 :=
      mul_le_mul_of_nonneg_left hd_sq (div_nonneg hq0r.le (by linarith))
    linarith
  | shift dNum _ =>
    simp only [Bool.and_eq_true] at hok
    rcases hok with ⟨⟨hc1, hc3⟩, hc5⟩
    set D0 : ℝ := (dNum : ℝ) / 1024
    have hD0_nn : 0 ≤ D0 := by unfold D0; positivity
    have h1 : 48 / 100 - D0 ^ 2 / 25 ≤ (zNum : ℝ) / zDen := by
      have hr := ratLe_sound (by norm_num) hzden hc1
      have hl : ((48 * 25 * 1048576 - 100 * (dNum : ℤ) * dNum : ℤ) : ℝ) / ((100 * 25 * 1048576 : ℕ) : ℝ) =
          48 / 100 - D0 ^ 2 / 25 := by unfold D0; push_cast; ring
      rw [hl] at hr; exact hr
    have h3 : hi + q * (d1 + D0) ^ 2 - D0 ^ 2 / 25 ≤ (zNum : ℝ) / zDen := by
      have hr := ratLe_sound (by norm_num) hzden hc3
      have hl : (((s.hiM : ℤ) * 1000 * 25 * 1048576 + (s.qU : ℤ) * 25 * ((4 * b256 + dNum : ℕ) : ℤ) *
          ((4 * b256 + dNum : ℕ) : ℤ) - 1000000 * (dNum : ℤ) * dNum : ℤ) : ℝ) /
          ((1000000 * 25 * 1048576 : ℕ) : ℝ) = hi + q * (d1 + D0) ^ 2 - D0 ^ 2 / 25 := by
        unfold hi q d1 D0; push_cast; ring
      rw [hl] at hr; exact hr
    have h5 : (1 - 25 * q) * D0 ≤ 25 * q * d0 := by
      have hr := ratLe_sound (by norm_num) (by norm_num) hc5
      have hl : ((((1000000 - 25 * s.qU) * dNum : ℕ) : ℤ) : ℝ) / ((1000000 * 1024 : ℕ) : ℝ) =
          (1 - 25 * q) * D0 := by
        unfold q D0; push_cast; rw [Nat.cast_sub (by omega)]; push_cast; ring
      have hrhs : (((25 * s.qU * a256 : ℕ) : ℤ) : ℝ) / ((1000000 * 256 : ℕ) : ℝ) = 25 * q * d0 := by
        unfold q d0; push_cast; ring
      rw [hl, hrhs] at hr; exact hr
    rcases le_or_gt y (d + D0) with hyle | hygt
    · have hslope : (1 - 25 * q) * D0 ≤ 25 * q * d := by nlinarith [hd.1, hq0r]
      have hqb := shift_quad_bound (h := h) (q := q) (d := d) (d1 := d1) (Δ := D0) (y := y)
        hq0r hq1r.le hd.2 hD0_nn hyle hslope
      have hmin : min 0.48 (h + q * y ^ 2) - (y - d) ^ 2 / 25 ≤ h + q * y ^ 2 - (y - d) ^ 2 / 25 :=
        sub_le_sub_right (min_le_right _ _) _
      linarith
    · have hsq : D0 ^ 2 ≤ (y - d) ^ 2 := pow_le_pow_left₀ hD0_nn (by linarith) 2
      have hmin : min 0.48 (h + q * y ^ 2) - (y - d) ^ 2 / 25 ≤ 48 / 100 - D0 ^ 2 / 25 := by
        have : min 0.48 (h + q * y ^ 2) ≤ 48 / 100 := (min_le_left _ _).trans (by norm_num)
        linarith
      linarith

private theorem checkCertList_sound {s : RowSpec} (hlo : s.loM ≤ s.hiM)
    (hq0 : 0 < s.qU) (hq1 : 25 * s.qU < 1000000)
    (certs : List RowCert) (cur target : ℕ) (hlt_ct : cur < target)
    (hok : checkCertList s cur target certs = true)
    {h d y : ℝ} (hh : h ∈ Icc ((s.loM : ℝ) / 1000) ((s.hiM : ℝ) / 1000))
    (hd : d ∈ Icc ((cur : ℝ) / 256) ((target : ℝ) / 256)) :
    Offer d h (min 0.48 (h + ((s.qU : ℝ) / 1000000) * y ^ 2) - (y - d) ^ 2 / 25) := by
  induction certs generalizing cur with
  | nil =>
    simp only [checkCertList] at hok
    exfalso
    -- Handled by caller passing `certs ≠ []`? No: if `cur < target` this is impossible!
    -- We require `cur < target` as a hypothesis!
    exact False.elim (by
      have : cur = target := by simpa [Nat.beq_eq] using hok
      omega)
  | cons c rest ih =>
    cases c with
    | nearCos b256 ci =>
      simp only [checkCertList, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at hok
      rcases hok with ⟨⟨⟨hcur, hlt⟩, hck⟩, hrest⟩
      subst hcur
      rcases le_or_gt d ((b256 : ℝ) / 256) with hle | hgt
      · exact checkNearCosCert_sound hq0 hq1 hck hh.2 ⟨by simpa using hd.1, hle⟩
      · have hlt2 : b256 < target := by
          have : (b256 : ℝ) / 256 < (target : ℝ) / 256 := lt_of_lt_of_le hgt hd.2
          have : (b256 : ℝ) < target := by linarith
          exact_mod_cast this
        exact ih b256 hlt2 hrest ⟨hgt.le, hd.2⟩
    | cos a256 b256 ci yc =>
      simp only [checkCertList, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at hok
      rcases hok with ⟨⟨⟨hcur, hlt⟩, hck⟩, hrest⟩
      subst hcur
      rcases le_or_gt d ((b256 : ℝ) / 256) with hle | hgt
      · exact checkCosCert_sound hlo hq0 hq1 hck hh ⟨hd.1, hle⟩
      · have hlt2 : b256 < target := by
          have : (b256 : ℝ) / 256 < (target : ℝ) / 256 := lt_of_lt_of_le hgt hd.2
          have : (b256 : ℝ) < target := by linarith
          exact_mod_cast this
        exact ih b256 hlt2 hrest ⟨hgt.le, hd.2⟩
    | bin a256 b256 o z0Num terms yc =>
      simp only [checkCertList, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at hok
      rcases hok with ⟨⟨⟨hcur, hlt⟩, hck⟩, hrest⟩
      subst hcur
      rcases le_or_gt d ((b256 : ℝ) / 256) with hle | hgt
      · exact checkBinCert_sound hq0 hq1 hck hh.2 ⟨hd.1, hle⟩
      · have hlt2 : b256 < target := by
          have : (b256 : ℝ) / 256 < (target : ℝ) / 256 := lt_of_lt_of_le hgt hd.2
          have : (b256 : ℝ) < target := by linarith
          exact_mod_cast this
        exact ih b256 hlt2 hrest ⟨hgt.le, hd.2⟩

/-! ### Section 5: Certified minorant interval lists for all 29 rows -/

private def rowCerts_0 : List RowCert := [
  .nearCos 64 ⟨14, by decide⟩,
  .cos 64 66 ⟨12, by decide⟩ (.shift 3351 2862),
  .cos 66 69 ⟨12, by decide⟩ (.shift 3340 2808),
  .cos 69 74 ⟨12, by decide⟩ (.shift 3323 2724),
  .cos 74 79 ⟨11, by decide⟩ (.shift 3299 2783),
  .cos 79 84 ⟨10, by decide⟩ (.shift 3277 2868),
  .cos 84 94 ⟨11, by decide⟩ (.shift 3234 2512),
  .cos 94 105 ⟨9, by decide⟩ (.shift 3195 2781),
  .cos 105 125 ⟨9, by decide⟩ (.shift 3112 2543),
  .cos 125 146 ⟨7, by decide⟩ (.shift 3018 2605),
  .cos 146 228 ⟨10, by decide⟩ (.shift 2695 703),
  .cos 228 393 ⟨4, by decide⟩ (.shift 2010 370),
  .cos 393 557 ⟨1, by decide⟩ (.shift 787 0),
  .bin 557 639 32 (56:ℤ) [(11, (-12093:ℤ)), (65, (115921:ℤ)), (240, (244641:ℤ)), (655, (166722:ℤ))] (.cap),
  .bin 639 722 32 (68:ℤ) [(14, (-7467:ℤ)), (85, (97577:ℤ)), (310, (227148:ℤ)), (847, (146380:ℤ))] (.cap),
  .bin 722 804 64 (95:ℤ) [(18, (-4125:ℤ)), (107, (57438:ℤ)), (391, (147952:ℤ)), (1066, (92225:ℤ))] (.cap),
  .bin 804 886 64 (106:ℤ) [(22, (-2768:ℤ)), (131, (48364:ℤ)), (479, (132845:ℤ)), (1307, (79547:ℤ))] (.cap),
  .bin 886 968 64 (116:ℤ) [(26, (-1861:ℤ)), (157, (40446:ℤ)), (577, (117503:ℤ)), (1573, (67530:ℤ))] (.cap),
  .bin 968 1051 128 (137:ℤ) [(31, (-852:ℤ)), (186, (23009:ℤ)), (684, (72741:ℤ)), (1864, (40492:ℤ))] (.cap),
  .bin 1051 1133 256 (157:ℤ) [(36, (-346:ℤ)), (218, (13190:ℤ)), (801, (44583:ℤ)), (2183, (23751:ℤ))] (.cap),
  .bin 1133 1215 512 (176:ℤ) [(42, (-135:ℤ)), (252, (7584:ℤ)), (925, (26969:ℤ)), (2524, (13618:ℤ))] (.cap),
  .bin 1215 1297 1024 (193:ℤ) [(48, (-50:ℤ)), (289, (4265:ℤ)), (1059, (15893:ℤ)), (2889, (7902:ℤ))] (.cap),
  .bin 1297 1338 1024 (199:ℤ) [(53, (-32:ℤ)), (318, (4018:ℤ)), (1165, (14038:ℤ)), (3176, (6573:ℤ))] (.cap),
  .bin 1338 1359 1024 (202:ℤ) [(55, (-25:ℤ)), (333, (3785:ℤ)), (1220, (13072:ℤ)), (3327, (6037:ℤ))] (.cap),
  .bin 1359 1369 1024 (204:ℤ) [(57, (-22:ℤ)), (341, (3712:ℤ)), (1249, (12648:ℤ)), (3407, (5692:ℤ))] (.cap),
  .bin 1369 1374 1024 (205:ℤ) [(57, (-21:ℤ)), (344, (3648:ℤ)), (1262, (12443:ℤ)), (3442, (5522:ℤ))] (.cap),
  .bin 1374 1377 1024 (205:ℤ) [(58, (-21:ℤ)), (346, (3572:ℤ)), (1269, (12274:ℤ)), (3462, (5545:ℤ))] (.cap),
  .bin 1377 1380 1024 (205:ℤ) [(58, (-21:ℤ)), (348, (3521:ℤ)), (1275, (12141:ℤ)), (3477, (5557:ℤ))] (.cap)
]

private def rowCerts_1 : List RowCert := [
  .nearCos 63 ⟨13, by decide⟩,
  .cos 63 65 ⟨12, by decide⟩ (.shift 3342 2901),
  .cos 65 68 ⟨12, by decide⟩ (.shift 3331 2848),
  .cos 68 73 ⟨13, by decide⟩ (.shift 3311 2368),
  .cos 73 78 ⟨11, by decide⟩ (.shift 3291 2820),
  .cos 78 83 ⟨10, by decide⟩ (.shift 3269 2902),
  .cos 83 93 ⟨11, by decide⟩ (.shift 3228 2551),
  .cos 93 103 ⟨9, by decide⟩ (.shift 3188 2813),
  .cos 103 123 ⟨10, by decide⟩ (.shift 3093 2269),
  .cos 123 143 ⟨7, by decide⟩ (.shift 3021 2653),
  .cos 143 183 ⟨7, by decide⟩ (.shift 2847 2246),
  .cos 183 223 ⟨3, by decide⟩ (.shift 2676 2029),
  .cos 223 384 ⟨5, by decide⟩ (.shift 2008 303),
  .cos 384 544 ⟨1, by decide⟩ (.shift 1003 0),
  .bin 544 624 32 (54:ℤ) [(10, (-12896:ℤ)), (62, (119490:ℤ)), (229, (246894:ℤ)), (624, (170675:ℤ))] (.cap),
  .bin 624 705 32 (66:ℤ) [(13, (-8137:ℤ)), (81, (100870:ℤ)), (296, (230674:ℤ)), (807, (150800:ℤ))] (.cap),
  .bin 705 785 64 (93:ℤ) [(17, (-4507:ℤ)), (102, (59862:ℤ)), (373, (151456:ℤ)), (1016, (94981:ℤ))] (.cap),
  .bin 785 865 64 (103:ℤ) [(21, (-3050:ℤ)), (125, (50725:ℤ)), (457, (136687:ℤ)), (1246, (82424:ℤ))] (.cap),
  .bin 865 945 64 (113:ℤ) [(25, (-2063:ℤ)), (150, (42690:ℤ)), (550, (121724:ℤ)), (1500, (70546:ℤ))] (.cap),
  .bin 945 1026 128 (135:ℤ) [(30, (-945:ℤ)), (178, (24634:ℤ)), (651, (76127:ℤ)), (1777, (42433:ℤ))] (.cap),
  .bin 1026 1106 256 (155:ℤ) [(35, (-398:ℤ)), (208, (14304:ℤ)), (763, (47219:ℤ)), (2081, (24843:ℤ))] (.cap),
  .bin 1106 1187 256 (163:ℤ) [(40, (-261:ℤ)), (240, (11594:ℤ)), (882, (39893:ℤ)), (2405, (20814:ℤ))] (.cap),
  .bin 1187 1267 1024 (190:ℤ) [(46, (-59:ℤ)), (276, (4601:ℤ)), (1011, (16982:ℤ)), (2757, (8561:ℤ))] (.cap),
  .bin 1267 1307 1024 (196:ℤ) [(51, (-40:ℤ)), (303, (4363:ℤ)), (1112, (15146:ℤ)), (3033, (7109:ℤ))] (.cap),
  .bin 1307 1327 1024 (199:ℤ) [(53, (-31:ℤ)), (318, (4152:ℤ)), (1165, (14161:ℤ)), (3176, (6527:ℤ))] (.cap),
  .bin 1327 1337 1024 (201:ℤ) [(54, (-27:ℤ)), (325, (4063:ℤ)), (1191, (13732:ℤ)), (3249, (6153:ℤ))] (.cap),
  .bin 1337 1342 1024 (201:ℤ) [(55, (-27:ℤ)), (328, (3896:ℤ)), (1204, (13400:ℤ)), (3283, (6185:ℤ))] (.cap),
  .bin 1342 1345 1024 (202:ℤ) [(55, (-26:ℤ)), (330, (3917:ℤ)), (1211, (13337:ℤ)), (3303, (5994:ℤ))] (.cap),
  .bin 1345 1348 1024 (202:ℤ) [(55, (-25:ℤ)), (332, (3860:ℤ)), (1216, (13187:ℤ)), (3317, (6022:ℤ))] (.cap)
]

private def rowCerts_2 : List RowCert := [
  .nearCos 64 ⟨13, by decide⟩,
  .cos 64 66 ⟨12, by decide⟩ (.shift 3322 2887),
  .cos 66 68 ⟨11, by decide⟩ (.shift 3315 3002),
  .cos 68 70 ⟨11, by decide⟩ (.shift 3305 2955),
  .cos 70 73 ⟨11, by decide⟩ (.shift 3294 2907),
  .cos 73 78 ⟨11, by decide⟩ (.shift 3277 2832),
  .cos 78 83 ⟨10, by decide⟩ (.shift 3255 2914),
  .cos 83 93 ⟨11, by decide⟩ (.shift 3215 2561),
  .cos 93 103 ⟨9, by decide⟩ (.shift 3174 2826),
  .cos 103 122 ⟨10, by decide⟩ (.shift 3082 2277),
  .cos 122 142 ⟨7, by decide⟩ (.shift 3016 2683),
  .cos 142 181 ⟨7, by decide⟩ (.shift 2845 2277),
  .cos 181 221 ⟨3, by decide⟩ (.shift 2684 2079),
  .cos 221 378 ⟨5, by decide⟩ (.shift 2035 387),
  .cos 378 535 ⟨1, by decide⟩ (.shift 1133 0),
  .bin 535 613 32 (52:ℤ) [(10, (-13536:ℤ)), (60, (122688:ℤ)), (221, (249630:ℤ)), (603, (171778:ℤ))] (.cap),
  .bin 613 692 32 (64:ℤ) [(13, (-8749:ℤ)), (78, (103722:ℤ)), (285, (233896:ℤ)), (778, (153210:ℤ))] (.cap),
  .bin 692 770 32 (76:ℤ) [(16, (-6042:ℤ)), (98, (88563:ℤ)), (359, (216308:ℤ)), (978, (135291:ℤ))] (.shift 411 0),
  .bin 770 849 64 (101:ℤ) [(20, (-3288:ℤ)), (120, (52214:ℤ)), (439, (139543:ℤ)), (1198, (84954:ℤ))] (.cap),
  .bin 849 927 64 (111:ℤ) [(24, (-2268:ℤ)), (144, (44361:ℤ)), (529, (125263:ℤ)), (1444, (72942:ℤ))] (.cap),
  .bin 927 1006 128 (133:ℤ) [(28, (-1033:ℤ)), (171, (25861:ℤ)), (627, (78953:ℤ)), (1709, (43930:ℤ))] (.cap),
  .bin 1006 1084 128 (141:ℤ) [(33, (-689:ℤ)), (200, (21539:ℤ)), (733, (68370:ℤ)), (2000, (37358:ℤ))] (.cap),
  .bin 1084 1163 256 (161:ℤ) [(38, (-287:ℤ)), (231, (12451:ℤ)), (847, (42026:ℤ)), (2309, (21792:ℤ))] (.cap),
  .bin 1163 1241 512 (179:ℤ) [(44, (-113:ℤ)), (265, (7214:ℤ)), (970, (25422:ℤ)), (2646, (12624:ℤ))] (.cap),
  .bin 1241 1280 1024 (194:ℤ) [(48, (-44:ℤ)), (291, (4744:ℤ)), (1066, (16200:ℤ)), (2907, (7459:ℤ))] (.cap),
  .bin 1280 1300 1024 (196:ℤ) [(51, (-37:ℤ)), (305, (4412:ℤ)), (1117, (15058:ℤ)), (3047, (7097:ℤ))] (.cap),
  .bin 1300 1310 1024 (198:ℤ) [(52, (-32:ℤ)), (312, (4327:ℤ)), (1143, (14623:ℤ)), (3118, (6690:ℤ))] (.cap),
  .bin 1310 1315 1024 (199:ℤ) [(53, (-32:ℤ)), (315, (4263:ℤ)), (1156, (14403:ℤ)), (3152, (6487:ℤ))] (.cap),
  .bin 1315 1317 1024 (199:ℤ) [(53, (-31:ℤ)), (317, (4201:ℤ)), (1163, (14247:ℤ)), (3171, (6505:ℤ))] (.cap),
  .bin 1317 1318 1024 (199:ℤ) [(53, (-30:ℤ)), (318, (4163:ℤ)), (1165, (14153:ℤ)), (3176, (6523:ℤ))] (.cap),
  .bin 1318 1319 1024 (199:ℤ) [(53, (-31:ℤ)), (318, (4132:ℤ)), (1166, (14114:ℤ)), (3181, (6530:ℤ))] (.cap),
  .bin 1319 1320 1024 (199:ℤ) [(53, (-30:ℤ)), (319, (4118:ℤ)), (1168, (14054:ℤ)), (3186, (6539:ℤ))] (.cap)
]

private def rowCerts_3 : List RowCert := [
  .nearCos 62 ⟨13, by decide⟩,
  .cos 62 63 ⟨11, by decide⟩ (.shift 3321 3104),
  .cos 63 64 ⟨11, by decide⟩ (.shift 3316 3082),
  .cos 64 66 ⟨12, by decide⟩ (.shift 3308 2900),
  .cos 66 68 ⟨11, by decide⟩ (.shift 3300 3015),
  .cos 68 71 ⟨12, by decide⟩ (.shift 3287 2788),
  .cos 71 73 ⟨10, by decide⟩ (.shift 3280 3074),
  .cos 73 76 ⟨10, by decide⟩ (.shift 3269 3034),
  .cos 76 81 ⟨11, by decide⟩ (.shift 3245 2767),
  .cos 81 90 ⟨12, by decide⟩ (.shift 3212 2377),
  .cos 90 100 ⟨10, by decide⟩ (.shift 3164 2643),
  .cos 100 119 ⟨10, by decide⟩ (.shift 3093 2373),
  .cos 119 138 ⟨8, by decide⟩ (.shift 3002 2612),
  .cos 138 176 ⟨8, by decide⟩ (.shift 2839 2184),
  .cos 176 215 ⟨4, by decide⟩ (.shift 2622 1957),
  .cos 215 369 ⟨6, by decide⟩ (.shift 2061 376),
  .cos 369 523 ⟨1, by decide⟩ (.shift 1290 0),
  .bin 523 600 32 (50:ℤ) [(10, (-14090:ℤ)), (58, (126365:ℤ)), (211, (250186:ℤ)), (576, (175317:ℤ))] (.cap),
  .bin 600 677 32 (62:ℤ) [(12, (-9090:ℤ)), (75, (106739:ℤ)), (273, (236940:ℤ)), (745, (156649:ℤ))] (.cap),
  .bin 677 753 32 (73:ℤ) [(16, (-6482:ℤ)), (94, (92297:ℤ)), (343, (220875:ℤ)), (936, (137680:ℤ))] (.shift 87 0),
  .bin 753 830 64 (99:ℤ) [(19, (-3549:ℤ)), (115, (54477:ℤ)), (420, (143119:ℤ)), (1146, (87573:ℤ))] (.cap),
  .bin 830 907 64 (109:ℤ) [(23, (-2485:ℤ)), (138, (46377:ℤ)), (506, (128867:ℤ)), (1380, (75760:ℤ))] (.cap),
  .bin 907 984 128 (130:ℤ) [(27, (-1145:ℤ)), (164, (27102:ℤ)), (600, (81558:ℤ)), (1635, (46215:ℤ))] (.cap),
  .bin 984 1061 128 (139:ℤ) [(32, (-789:ℤ)), (191, (22787:ℤ)), (701, (71478:ℤ)), (1913, (39089:ℤ))] (.cap),
  .bin 1061 1138 256 (158:ℤ) [(37, (-334:ℤ)), (221, (13159:ℤ)), (811, (44071:ℤ)), (2212, (23226:ℤ))] (.cap),
  .bin 1138 1215 512 (176:ℤ) [(42, (-133:ℤ)), (253, (7593:ℤ)), (929, (26834:ℤ)), (2532, (13579:ℤ))] (.cap),
  .bin 1215 1253 512 (182:ℤ) [(46, (-88:ℤ)), (279, (7232:ℤ)), (1022, (24111:ℤ)), (2788, (11510:ℤ))] (.cap),
  .bin 1253 1272 1024 (194:ℤ) [(49, (-43:ℤ)), (292, (4811:ℤ)), (1069, (16159:ℤ)), (2916, (7443:ℤ))] (.cap),
  .bin 1272 1282 1024 (195:ℤ) [(50, (-39:ℤ)), (299, (4627:ℤ)), (1095, (15590:ℤ)), (2986, (7258:ℤ))] (.cap),
  .bin 1282 1287 768 (192:ℤ) [(50, (-47:ℤ)), (302, (5242:ℤ)), (1107, (17637:ℤ)), (3019, (8264:ℤ))] (.cap),
  .bin 1287 1289 1024 (196:ℤ) [(51, (-37:ℤ)), (304, (4496:ℤ)), (1114, (15192:ℤ)), (3038, (7066:ℤ))] (.cap),
  .bin 1289 1292 1024 (197:ℤ) [(51, (-35:ℤ)), (305, (4541:ℤ)), (1117, (15190:ℤ)), (3047, (6840:ℤ))] (.cap)
]

private def rowCerts_4 : List RowCert := [
  .nearCos 63 ⟨12, by decide⟩,
  .cos 63 64 ⟨11, by decide⟩ (.shift 3300 3097),
  .cos 64 65 ⟨11, by decide⟩ (.shift 3295 3075),
  .cos 65 67 ⟨12, by decide⟩ (.shift 3288 2885),
  .cos 67 69 ⟨11, by decide⟩ (.shift 3280 3006),
  .cos 69 72 ⟨12, by decide⟩ (.shift 3268 2770),
  .cos 72 76 ⟨12, by decide⟩ (.shift 3252 2679),
  .cos 76 81 ⟨11, by decide⟩ (.shift 3231 2779),
  .cos 81 85 ⟨10, by decide⟩ (.shift 3208 2873),
  .cos 85 90 ⟨9, by decide⟩ (.shift 3196 3009),
  .cos 90 100 ⟨10, by decide⟩ (.shift 3151 2654),
  .cos 100 119 ⟨11, by decide⟩ (.shift 3074 2032),
  .cos 119 138 ⟨8, by decide⟩ (.shift 2989 2623),
  .cos 138 175 ⟨8, by decide⟩ (.shift 2828 2193),
  .cos 175 213 ⟨4, by decide⟩ (.shift 2622 1987),
  .cos 213 364 ⟨6, by decide⟩ (.shift 2087 460),
  .cos 364 514 ⟨1, by decide⟩ (.shift 1378 0),
  .bin 514 589 32 (48:ℤ) [(9, (-14502:ℤ)), (56, (129728:ℤ)), (204, (253025:ℤ)), (556, (175796:ℤ))] (.shift 270 0),
  .bin 589 665 32 (60:ℤ) [(12, (-10058:ℤ)), (72, (110146:ℤ)), (264, (240803:ℤ)), (720, (158017:ℤ))] (.cap),
  .bin 665 740 32 (72:ℤ) [(15, (-7150:ℤ)), (90, (93838:ℤ)), (331, (223363:ℤ)), (902, (142145:ℤ))] (.cap),
  .bin 740 815 64 (97:ℤ) [(18, (-3748:ℤ)), (111, (56189:ℤ)), (405, (145758:ℤ)), (1105, (89780:ℤ))] (.cap),
  .bin 815 890 64 (107:ℤ) [(22, (-2662:ℤ)), (133, (48093:ℤ)), (487, (132003:ℤ)), (1329, (78166:ℤ))] (.cap),
  .bin 890 966 64 (116:ℤ) [(26, (-1801:ℤ)), (158, (40916:ℤ)), (578, (117669:ℤ)), (1577, (67295:ℤ))] (.cap),
  .bin 966 1041 128 (137:ℤ) [(31, (-872:ℤ)), (184, (23959:ℤ)), (675, (74101:ℤ)), (1842, (40663:ℤ))] (.cap),
  .bin 1041 1117 256 (156:ℤ) [(36, (-375:ℤ)), (213, (13948:ℤ)), (782, (46040:ℤ)), (2132, (24220:ℤ))] (.cap),
  .bin 1117 1192 512 (174:ℤ) [(41, (-149:ℤ)), (244, (8110:ℤ)), (894, (28199:ℤ)), (2438, (14254:ℤ))] (.cap),
  .bin 1192 1230 512 (180:ℤ) [(45, (-101:ℤ)), (269, (7741:ℤ)), (985, (25444:ℤ)), (2685, (12057:ℤ))] (.cap),
  .bin 1230 1249 512 (182:ℤ) [(47, (-87:ℤ)), (281, (7179:ℤ)), (1031, (23829:ℤ)), (2811, (11464:ℤ))] (.cap),
  .bin 1249 1258 1024 (193:ℤ) [(48, (-46:ℤ)), (287, (4918:ℤ)), (1054, (16532:ℤ)), (2875, (7622:ℤ))] (.cap),
  .bin 1258 1263 640 (187:ℤ) [(48, (-62:ℤ)), (291, (6097:ℤ)), (1066, (20356:ℤ)), (2907, (9718:ℤ))] (.cap),
  .bin 1263 1265 768 (190:ℤ) [(49, (-53:ℤ)), (293, (5562:ℤ)), (1073, (18513:ℤ)), (2925, (8696:ℤ))] (.cap),
  .bin 1265 1266 768 (190:ℤ) [(49, (-53:ℤ)), (293, (5491:ℤ)), (1074, (18422:ℤ)), (2930, (8712:ℤ))] (.cap),
  .bin 1266 1267 768 (190:ℤ) [(49, (-54:ℤ)), (293, (5456:ℤ)), (1076, (18386:ℤ)), (2935, (8702:ℤ))] (.cap),
  .bin 1267 1268 768 (191:ℤ) [(49, (-52:ℤ)), (294, (5574:ℤ)), (1078, (18463:ℤ)), (2939, (8433:ℤ))] (.cap)
]

private def rowCerts_5 : List RowCert := [
  .nearCos 64 ⟨12, by decide⟩,
  .cos 64 65 ⟨11, by decide⟩ (.shift 3280 3089),
  .cos 65 66 ⟨11, by decide⟩ (.shift 3275 3066),
  .cos 66 68 ⟨12, by decide⟩ (.shift 3269 2869),
  .cos 68 70 ⟨11, by decide⟩ (.shift 3260 2995),
  .cos 70 73 ⟨12, by decide⟩ (.shift 3249 2752),
  .cos 73 77 ⟨12, by decide⟩ (.shift 3233 2660),
  .cos 77 82 ⟨11, by decide⟩ (.shift 3212 2763),
  .cos 82 86 ⟨10, by decide⟩ (.shift 3187 2864),
  .cos 86 91 ⟨9, by decide⟩ (.shift 3175 3005),
  .cos 91 101 ⟨10, by decide⟩ (.shift 3131 2640),
  .cos 101 119 ⟨10, by decide⟩ (.shift 3062 2362),
  .cos 119 138 ⟨8, by decide⟩ (.shift 2976 2635),
  .cos 138 175 ⟨8, by decide⟩ (.shift 2817 2201),
  .cos 175 212 ⟨4, by decide⟩ (.shift 2612 1995),
  .cos 212 360 ⟨6, by decide⟩ (.shift 2098 501),
  .cos 360 508 ⟨1, by decide⟩ (.shift 1446 0),
  .bin 508 582 32 (47:ℤ) [(9, (-15776:ℤ)), (54, (131212:ℤ)), (199, (255948:ℤ)), (544, (177192:ℤ))] (.shift 394 0),
  .bin 582 656 32 (59:ℤ) [(12, (-10658:ℤ)), (70, (111802:ℤ)), (257, (242788:ℤ)), (702, (160416:ℤ))] (.cap),
  .bin 656 730 32 (70:ℤ) [(15, (-7324:ℤ)), (88, (96329:ℤ)), (322, (226494:ℤ)), (879, (143125:ℤ))] (.cap),
  .bin 730 804 64 (96:ℤ) [(18, (-4042:ℤ)), (108, (57809:ℤ)), (395, (148113:ℤ)), (1077, (91128:ℤ))] (.cap),
  .bin 804 878 64 (105:ℤ) [(22, (-2820:ℤ)), (130, (49689:ℤ)), (475, (134185:ℤ)), (1295, (79718:ℤ))] (.cap),
  .bin 878 952 64 (114:ℤ) [(26, (-2001:ℤ)), (153, (42256:ℤ)), (562, (120372:ℤ)), (1533, (68955:ℤ))] (.cap),
  .bin 952 1026 128 (135:ℤ) [(30, (-939:ℤ)), (179, (24850:ℤ)), (657, (76062:ℤ)), (1791, (41974:ℤ))] (.cap),
  .bin 1026 1100 256 (154:ℤ) [(34, (-396:ℤ)), (207, (14475:ℤ)), (759, (47435:ℤ)), (2069, (25244:ℤ))] (.cap),
  .bin 1100 1174 512 (172:ℤ) [(39, (-160:ℤ)), (237, (8461:ℤ)), (868, (29234:ℤ)), (2367, (14940:ℤ))] (.cap),
  .bin 1174 1211 512 (178:ℤ) [(43, (-114:ℤ)), (260, (8044:ℤ)), (954, (26506:ℤ)), (2602, (12655:ℤ))] (.cap),
  .bin 1211 1229 512 (180:ℤ) [(45, (-94:ℤ)), (273, (7577:ℤ)), (999, (24884:ℤ)), (2725, (12053:ℤ))] (.cap),
  .bin 1229 1238 512 (182:ℤ) [(46, (-88:ℤ)), (278, (7417:ℤ)), (1021, (24310:ℤ)), (2784, (11422:ℤ))] (.cap),
  .bin 1238 1243 640 (185:ℤ) [(47, (-70:ℤ)), (282, (6422:ℤ)), (1032, (21295:ℤ)), (2815, (10234:ℤ))] (.cap),
  .bin 1243 1245 640 (186:ℤ) [(47, (-69:ℤ)), (283, (6466:ℤ)), (1039, (21299:ℤ)), (2834, (9911:ℤ))] (.cap),
  .bin 1245 1246 640 (186:ℤ) [(47, (-68:ℤ)), (284, (6413:ℤ)), (1041, (21165:ℤ)), (2838, (9936:ℤ))] (.cap),
  .bin 1246 1247 640 (186:ℤ) [(47, (-68:ℤ)), (284, (6367:ℤ)), (1042, (21113:ℤ)), (2843, (9943:ℤ))] (.cap),
  .bin 1247 1248 768 (189:ℤ) [(47, (-57:ℤ)), (285, (5865:ℤ)), (1044, (19327:ℤ)), (2847, (8881:ℤ))] (.cap)
]

private def rowCerts_6 : List RowCert := [
  .nearCos 63 ⟨12, by decide⟩,
  .cos 63 64 ⟨12, by decide⟩ (.shift 3269 2966),
  .cos 64 65 ⟨11, by decide⟩ (.shift 3264 3104),
  .cos 65 66 ⟨11, by decide⟩ (.shift 3260 3080),
  .cos 66 67 ⟨11, by decide⟩ (.shift 3255 3057),
  .cos 67 68 ⟨11, by decide⟩ (.shift 3250 3033),
  .cos 68 69 ⟨10, by decide⟩ (.shift 3248 3178),
  .cos 69 70 ⟨10, by decide⟩ (.shift 3243 3159),
  .cos 70 72 ⟨11, by decide⟩ (.shift 3235 2960),
  .cos 72 74 ⟨10, by decide⟩ (.shift 3228 3098),
  .cos 74 76 ⟨10, by decide⟩ (.shift 3218 3056),
  .cos 76 78 ⟨10, by decide⟩ (.shift 3207 3013),
  .cos 78 81 ⟨10, by decide⟩ (.shift 3196 2968),
  .cos 81 85 ⟨10, by decide⟩ (.shift 3179 2900),
  .cos 85 90 ⟨10, by decide⟩ (.shift 3155 2804),
  .cos 90 99 ⟨10, by decide⟩ (.shift 3124 2677),
  .cos 99 108 ⟨9, by decide⟩ (.shift 3077 2747),
  .cos 108 117 ⟨8, by decide⟩ (.shift 3043 2863),
  .cos 117 135 ⟨8, by decide⟩ (.shift 2978 2688),
  .cos 135 171 ⟨8, by decide⟩ (.shift 2832 2285),
  .cos 171 208 ⟨4, by decide⟩ (.shift 2639 2095),
  .cos 208 354 ⟨7, by decide⟩ (.shift 2071 172),
  .cos 354 499 ⟨2, by decide⟩ (.shift 187 0),
  .cos 499 572 ⟨1, by decide⟩ (.cap),
  .bin 572 645 32 (57:ℤ) [(11, (-10671:ℤ)), (68, (114414:ℤ)), (248, (244523:ℤ)), (677, (162158:ℤ))] (.cap),
  .bin 645 717 32 (68:ℤ) [(14, (-7617:ℤ)), (85, (98934:ℤ)), (311, (230011:ℤ)), (849, (145155:ℤ))] (.cap),
  .bin 717 790 64 (94:ℤ) [(17, (-4312:ℤ)), (104, (59366:ℤ)), (381, (150457:ℤ)), (1038, (93292:ℤ))] (.cap),
  .bin 790 863 64 (103:ℤ) [(21, (-3057:ℤ)), (125, (51063:ℤ)), (458, (136922:ℤ)), (1249, (81961:ℤ))] (.cap),
  .bin 863 936 64 (112:ℤ) [(25, (-2146:ℤ)), (148, (43760:ℤ)), (543, (123156:ℤ)), (1480, (71132:ℤ))] (.cap),
  .bin 936 1009 128 (133:ℤ) [(29, (-1016:ℤ)), (173, (25710:ℤ)), (634, (78139:ℤ)), (1730, (43630:ℤ))] (.cap),
  .bin 1009 1082 256 (152:ℤ) [(33, (-435:ℤ)), (200, (15004:ℤ)), (733, (48960:ℤ)), (2000, (26384:ℤ))] (.cap),
  .bin 1082 1155 512 (170:ℤ) [(38, (-179:ℤ)), (229, (8796:ℤ)), (839, (30323:ℤ)), (2289, (15700:ℤ))] (.cap),
  .bin 1155 1191 512 (176:ℤ) [(42, (-127:ℤ)), (252, (8483:ℤ)), (924, (27651:ℤ)), (2519, (13269:ℤ))] (.cap),
  .bin 1191 1209 512 (178:ℤ) [(44, (-107:ℤ)), (264, (7972:ℤ)), (967, (26025:ℤ)), (2637, (12637:ℤ))] (.cap),
  .bin 1209 1218 512 (180:ℤ) [(45, (-100:ℤ)), (269, (7807:ℤ)), (988, (25424:ℤ)), (2694, (11993:ℤ))] (.cap),
  .bin 1218 1223 512 (180:ℤ) [(45, (-93:ℤ)), (273, (7580:ℤ)), (999, (24858:ℤ)), (2725, (12051:ℤ))] (.cap),
  .bin 1223 1228 640 (184:ℤ) [(46, (-77:ℤ)), (275, (6740:ℤ)), (1007, (22128:ℤ)), (2748, (10464:ℤ))] (.cap)
]

private def rowCerts_7 : List RowCert := [
  .nearCos 65 ⟨11, by decide⟩,
  .cos 65 66 ⟨11, by decide⟩ (.shift 3244 3095),
  .cos 66 67 ⟨11, by decide⟩ (.shift 3240 3071),
  .cos 67 68 ⟨11, by decide⟩ (.shift 3235 3047),
  .cos 68 69 ⟨10, by decide⟩ (.shift 3232 3194),
  .cos 69 70 ⟨10, by decide⟩ (.shift 3227 3174),
  .cos 70 71 ⟨10, by decide⟩ (.shift 3223 3153),
  .cos 71 73 ⟨11, by decide⟩ (.shift 3215 2948),
  .cos 73 75 ⟨10, by decide⟩ (.shift 3207 3092),
  .cos 75 77 ⟨10, by decide⟩ (.shift 3197 3049),
  .cos 77 79 ⟨10, by decide⟩ (.shift 3186 3005),
  .cos 79 82 ⟨10, by decide⟩ (.shift 3175 2960),
  .cos 82 86 ⟨10, by decide⟩ (.shift 3159 2889),
  .cos 86 91 ⟨10, by decide⟩ (.shift 3135 2792),
  .cos 91 100 ⟨10, by decide⟩ (.shift 3104 2663),
  .cos 100 109 ⟨9, by decide⟩ (.shift 3057 2736),
  .cos 109 118 ⟨8, by decide⟩ (.shift 3021 2859),
  .cos 118 136 ⟨8, by decide⟩ (.shift 2957 2679),
  .cos 136 172 ⟨8, by decide⟩ (.shift 2812 2269),
  .cos 172 208 ⟨4, by decide⟩ (.shift 2620 2080),
  .cos 208 351 ⟨7, by decide⟩ (.shift 2071 172),
  .cos 351 494 ⟨2, by decide⟩ (.shift 467 0),
  .cos 494 566 ⟨1, by decide⟩ (.cap),
  .bin 566 638 32 (56:ℤ) [(11, (-11552:ℤ)), (66, (116105:ℤ)), (243, (247350:ℤ)), (664, (163153:ℤ))] (.cap),
  .bin 638 709 32 (67:ℤ) [(14, (-8067:ℤ)), (83, (100583:ℤ)), (304, (231186:ℤ)), (829, (147265:ℤ))] (.cap),
  .bin 709 781 64 (93:ℤ) [(17, (-4497:ℤ)), (102, (60781:ℤ)), (373, (152169:ℤ)), (1016, (94468:ℤ))] (.cap),
  .bin 781 853 64 (102:ℤ) [(20, (-3188:ℤ)), (122, (52194:ℤ)), (448, (139193:ℤ)), (1222, (83192:ℤ))] (.cap),
  .bin 853 925 64 (111:ℤ) [(24, (-2214:ℤ)), (145, (44977:ℤ)), (531, (125396:ℤ)), (1447, (72541:ℤ))] (.cap),
  .bin 925 996 128 (132:ℤ) [(28, (-1066:ℤ)), (169, (26651:ℤ)), (619, (79976:ℤ)), (1688, (44476:ℤ))] (.cap),
  .bin 996 1068 128 (140:ℤ) [(33, (-751:ℤ)), (195, (22662:ℤ)), (715, (70476:ℤ)), (1950, (38183:ℤ))] (.cap),
  .bin 1068 1140 512 (169:ℤ) [(37, (-194:ℤ)), (223, (9235:ℤ)), (818, (31433:ℤ)), (2232, (16003:ℤ))] (.cap),
  .bin 1140 1176 512 (174:ℤ) [(41, (-137:ℤ)), (246, (8710:ℤ)), (900, (28394:ℤ)), (2455, (13986:ℤ))] (.cap),
  .bin 1176 1194 512 (177:ℤ) [(43, (-118:ℤ)), (257, (8353:ℤ)), (943, (27014:ℤ)), (2571, (12908:ℤ))] (.cap),
  .bin 1194 1203 512 (178:ℤ) [(44, (-108:ℤ)), (263, (8041:ℤ)), (964, (26154:ℤ)), (2628, (12623:ℤ))] (.cap),
  .bin 1203 1207 512 (179:ℤ) [(44, (-102:ℤ)), (266, (7998:ℤ)), (975, (25881:ℤ)), (2659, (12292:ℤ))] (.cap),
  .bin 1207 1209 512 (179:ℤ) [(45, (-104:ℤ)), (267, (7886:ℤ)), (980, (25670:ℤ)), (2672, (12298:ℤ))] (.cap),
  .bin 1209 1212 512 (179:ℤ) [(45, (-103:ℤ)), (268, (7770:ℤ)), (983, (25450:ℤ)), (2681, (12326:ℤ))] (.cap)
]

private def rowCerts_8 : List RowCert := [
  .nearCos 66 ⟨11, by decide⟩,
  .cos 66 67 ⟨11, by decide⟩ (.shift 3224 3086),
  .cos 67 68 ⟨11, by decide⟩ (.shift 3220 3062),
  .cos 68 69 ⟨11, by decide⟩ (.shift 3215 3037),
  .cos 69 70 ⟨10, by decide⟩ (.shift 3212 3189),
  .cos 70 71 ⟨10, by decide⟩ (.shift 3207 3169),
  .cos 71 72 ⟨10, by decide⟩ (.shift 3202 3149),
  .cos 72 74 ⟨11, by decide⟩ (.shift 3195 2936),
  .cos 74 76 ⟨10, by decide⟩ (.shift 3187 3085),
  .cos 76 78 ⟨10, by decide⟩ (.shift 3177 3041),
  .cos 78 80 ⟨10, by decide⟩ (.shift 3166 2996),
  .cos 80 83 ⟨10, by decide⟩ (.shift 3155 2950),
  .cos 83 87 ⟨10, by decide⟩ (.shift 3138 2879),
  .cos 87 92 ⟨9, by decide⟩ (.shift 3124 3028),
  .cos 92 101 ⟨10, by decide⟩ (.shift 3085 2647),
  .cos 101 109 ⟨9, by decide⟩ (.shift 3036 2726),
  .cos 109 118 ⟨8, by decide⟩ (.shift 3007 2872),
  .cos 118 136 ⟨8, by decide⟩ (.shift 2943 2692),
  .cos 136 171 ⟨8, by decide⟩ (.shift 2801 2278),
  .cos 171 207 ⟨4, by decide⟩ (.shift 2618 2111),
  .cos 207 349 ⟨7, by decide⟩ (.shift 2083 217),
  .cos 349 490 ⟨2, by decide⟩ (.shift 599 0),
  .cos 490 561 ⟨1, by decide⟩ (.cap),
  .bin 561 632 32 (56:ℤ) [(11, (-11921:ℤ)), (65, (116760:ℤ)), (238, (245912:ℤ)), (650, (167578:ℤ))] (.cap),
  .bin 632 702 32 (66:ℤ) [(14, (-8688:ℤ)), (81, (102399:ℤ)), (299, (233966:ℤ)), (815, (147969:ℤ))] (.cap),
  .bin 702 773 64 (92:ℤ) [(17, (-4893:ℤ)), (99, (61599:ℤ)), (365, (153802:ℤ)), (995, (95621:ℤ))] (.cap),
  .bin 773 844 64 (101:ℤ) [(20, (-3269:ℤ)), (120, (53203:ℤ)), (438, (140343:ℤ)), (1195, (84742:ℤ))] (.cap),
  .bin 844 915 64 (110:ℤ) [(24, (-2423:ℤ)), (141, (45808:ℤ)), (519, (127366:ℤ)), (1415, (73894:ℤ))] (.cap),
  .bin 915 985 128 (131:ℤ) [(28, (-1156:ℤ)), (165, (27447:ℤ)), (606, (81659:ℤ)), (1653, (45264:ℤ))] (.cap),
  .bin 985 1056 128 (139:ℤ) [(32, (-783:ℤ)), (191, (23373:ℤ)), (699, (71984:ℤ)), (1905, (39047:ℤ))] (.cap),
  .bin 1056 1127 512 (168:ℤ) [(36, (-205:ℤ)), (218, (9558:ℤ)), (799, (32284:ℤ)), (2179, (16378:ℤ))] (.cap),
  .bin 1127 1162 512 (173:ℤ) [(40, (-148:ℤ)), (240, (9052:ℤ)), (879, (29295:ℤ)), (2396, (14286:ℤ))] (.cap),
  .bin 1162 1180 512 (175:ℤ) [(42, (-128:ℤ)), (251, (8536:ℤ)), (921, (27708:ℤ)), (2511, (13572:ℤ))] (.cap),
  .bin 1180 1189 512 (177:ℤ) [(43, (-115:ℤ)), (257, (8396:ℤ)), (941, (27026:ℤ)), (2567, (12926:ℤ))] (.cap),
  .bin 1189 1193 384 (174:ℤ) [(43, (-135:ℤ)), (260, (9673:ℤ)), (952, (30761:ℤ)), (2597, (14637:ℤ))] (.cap),
  .bin 1193 1195 384 (174:ℤ) [(44, (-138:ℤ)), (261, (9545:ℤ)), (957, (30525:ℤ)), (2610, (14636:ℤ))] (.cap),
  .bin 1195 1198 512 (178:ℤ) [(44, (-109:ℤ)), (262, (8119:ℤ)), (960, (26308:ℤ)), (2619, (12627:ℤ))] (.cap)
]

private def rowCerts_9 : List RowCert := [
  .nearCos 69 ⟨11, by decide⟩,
  .cos 69 70 ⟨10, by decide⟩ (.shift 3196 3205),
  .cos 70 71 ⟨10, by decide⟩ (.shift 3191 3185),
  .cos 71 72 ⟨10, by decide⟩ (.shift 3186 3165),
  .cos 72 73 ⟨10, by decide⟩ (.shift 3181 3144),
  .cos 73 75 ⟨11, by decide⟩ (.shift 3176 2922),
  .cos 75 77 ⟨10, by decide⟩ (.shift 3166 3079),
  .cos 77 79 ⟨10, by decide⟩ (.shift 3156 3034),
  .cos 79 81 ⟨10, by decide⟩ (.shift 3146 2987),
  .cos 81 83 ⟨9, by decide⟩ (.shift 3141 3160),
  .cos 83 86 ⟨9, by decide⟩ (.shift 3131 3121),
  .cos 86 90 ⟨9, by decide⟩ (.shift 3114 3063),
  .cos 90 94 ⟨9, by decide⟩ (.shift 3091 2982),
  .cos 94 103 ⟨10, by decide⟩ (.shift 3059 2603),
  .cos 103 111 ⟨8, by decide⟩ (.shift 3032 2998),
  .cos 111 120 ⟨8, by decide⟩ (.shift 2979 2847),
  .cos 120 138 ⟨8, by decide⟩ (.shift 2915 2662),
  .cos 138 173 ⟨8, by decide⟩ (.shift 2773 2236),
  .cos 173 208 ⟨4, by decide⟩ (.shift 2590 2073),
  .cos 208 347 ⟨7, by decide⟩ (.shift 2069 172),
  .cos 347 486 ⟨2, by decide⟩ (.shift 705 0),
  .cos 486 556 ⟨1, by decide⟩ (.cap),
  .bin 556 626 32 (55:ℤ) [(11, (-12462:ℤ)), (64, (119383:ℤ)), (235, (247947:ℤ)), (640, (167427:ℤ))] (.cap),
  .bin 626 695 32 (65:ℤ) [(13, (-8278:ℤ)), (80, (102995:ℤ)), (292, (234736:ℤ)), (798, (150014:ℤ))] (.cap),
  .bin 695 765 64 (91:ℤ) [(16, (-4755:ℤ)), (98, (62739:ℤ)), (358, (155068:ℤ)), (976, (96734:ℤ))] (.cap),
  .bin 765 835 64 (100:ℤ) [(20, (-3559:ℤ)), (117, (54478:ℤ)), (430, (142527:ℤ)), (1172, (85625:ℤ))] (.cap),
  .bin 835 905 64 (109:ℤ) [(23, (-2412:ℤ)), (139, (46973:ℤ)), (508, (129165:ℤ)), (1386, (75304:ℤ))] (.cap),
  .bin 905 974 128 (130:ℤ) [(27, (-1217:ℤ)), (161, (28073:ℤ)), (592, (83137:ℤ)), (1614, (46189:ℤ))] (.cap),
  .bin 974 1044 128 (137:ℤ) [(31, (-851:ℤ)), (186, (23887:ℤ)), (684, (73573:ℤ)), (1864, (40180:ℤ))] (.cap),
  .bin 1044 1114 256 (156:ℤ) [(36, (-374:ℤ)), (213, (14170:ℤ)), (782, (46206:ℤ)), (2132, (24130:ℤ))] (.cap),
  .bin 1114 1149 256 (162:ℤ) [(39, (-268:ℤ)), (234, (13411:ℤ)), (859, (42291:ℤ)), (2342, (20899:ℤ))] (.cap),
  .bin 1149 1166 512 (174:ℤ) [(41, (-138:ℤ)), (245, (8862:ℤ)), (899, (28569:ℤ)), (2451, (13898:ℤ))] (.cap),
  .bin 1166 1175 512 (175:ℤ) [(42, (-126:ℤ)), (251, (8579:ℤ)), (919, (27720:ℤ)), (2507, (13594:ℤ))] (.cap),
  .bin 1175 1179 384 (172:ℤ) [(42, (-148:ℤ)), (254, (9914:ℤ)), (930, (31600:ℤ)), (2537, (15343:ℤ))] (.cap),
  .bin 1179 1181 384 (172:ℤ) [(42, (-148:ℤ)), (255, (9776:ℤ)), (935, (31366:ℤ)), (2550, (15325:ℤ))] (.cap),
  .bin 1181 1184 512 (177:ℤ) [(43, (-117:ℤ)), (256, (8485:ℤ)), (938, (27198:ℤ)), (2558, (12899:ℤ))] (.cap)
]

private def rowCerts_10 : List RowCert := [
  .nearCos 71 ⟨10, by decide⟩,
  .cos 71 72 ⟨10, by decide⟩ (.shift 3170 3181),
  .cos 72 73 ⟨10, by decide⟩ (.shift 3166 3159),
  .cos 73 74 ⟨10, by decide⟩ (.shift 3161 3137),
  .cos 74 75 ⟨10, by decide⟩ (.shift 3156 3116),
  .cos 75 77 ⟨10, by decide⟩ (.shift 3151 3093),
  .cos 77 79 ⟨10, by decide⟩ (.shift 3141 3048),
  .cos 79 81 ⟨10, by decide⟩ (.shift 3131 3002),
  .cos 81 83 ⟨9, by decide⟩ (.shift 3126 3175),
  .cos 83 85 ⟨9, by decide⟩ (.shift 3115 3137),
  .cos 85 88 ⟨9, by decide⟩ (.shift 3104 3099),
  .cos 88 92 ⟨9, by decide⟩ (.shift 3088 3038),
  .cos 92 96 ⟨9, by decide⟩ (.shift 3064 2954),
  .cos 96 105 ⟨10, by decide⟩ (.shift 3034 2557),
  .cos 105 113 ⟨8, by decide⟩ (.shift 3004 2976),
  .cos 113 122 ⟨7, by decide⟩ (.shift 2968 2952),
  .cos 122 139 ⟨8, by decide⟩ (.shift 2887 2630),
  .cos 139 173 ⟨8, by decide⟩ (.shift 2753 2220),
  .cos 173 208 ⟨4, by decide⟩ (.shift 2579 2082),
  .cos 208 346 ⟨7, by decide⟩ (.shift 2068 172),
  .cos 346 483 ⟨2, by decide⟩ (.shift 770 0),
  .cos 483 552 ⟨1, by decide⟩ (.cap),
  .bin 552 621 32 (54:ℤ) [(10, (-12283:ℤ)), (63, (120263:ℤ)), (231, (248802:ℤ)), (629, (167932:ℤ))] (.cap),
  .bin 621 689 32 (65:ℤ) [(13, (-8592:ℤ)), (79, (103975:ℤ)), (288, (235488:ℤ)), (786, (152812:ℤ))] (.cap),
  .bin 689 758 32 (75:ℤ) [(16, (-6316:ℤ)), (96, (90645:ℤ)), (351, (219194:ℤ)), (957, (136982:ℤ))] (.shift 369 0),
  .bin 758 827 64 (99:ℤ) [(19, (-3560:ℤ)), (115, (55119:ℤ)), (421, (143726:ℤ)), (1149, (86968:ℤ))] (.cap),
  .bin 827 896 64 (108:ℤ) [(23, (-2579:ℤ)), (136, (47898:ℤ)), (498, (130690:ℤ)), (1357, (76545:ℤ))] (.cap),
  .bin 896 965 128 (129:ℤ) [(26, (-1257:ℤ)), (158, (28624:ℤ)), (581, (84418:ℤ)), (1584, (46982:ℤ))] (.cap),
  .bin 965 1034 128 (136:ℤ) [(30, (-864:ℤ)), (183, (24421:ℤ)), (670, (74682:ℤ)), (1827, (41108:ℤ))] (.cap),
  .bin 1034 1103 256 (155:ℤ) [(35, (-388:ℤ)), (209, (14544:ℤ)), (766, (47150:ℤ)), (2089, (24693:ℤ))] (.cap),
  .bin 1103 1137 256 (160:ℤ) [(38, (-280:ℤ)), (230, (13693:ℤ)), (842, (43109:ℤ)), (2297, (21808:ℤ))] (.cap),
  .bin 1137 1154 512 (173:ℤ) [(40, (-146:ℤ)), (240, (9155:ℤ)), (880, (29330:ℤ)), (2401, (14230:ℤ))] (.cap),
  .bin 1154 1163 512 (174:ℤ) [(41, (-133:ℤ)), (246, (8870:ℤ)), (900, (28460:ℤ)), (2455, (13926:ℤ))] (.cap),
  .bin 1163 1167 320 (168:ℤ) [(41, (-180:ℤ)), (249, (11184:ℤ)), (911, (35388:ℤ)), (2485, (17425:ℤ))] (.cap),
  .bin 1167 1169 320 (169:ℤ) [(42, (-180:ℤ)), (250, (11238:ℤ)), (916, (35317:ℤ)), (2498, (17020:ℤ))] (.cap),
  .bin 1169 1170 384 (171:ℤ) [(42, (-161:ℤ)), (250, (10008:ℤ)), (917, (32058:ℤ)), (2502, (15720:ℤ))] (.cap),
  .bin 1170 1172 384 (171:ℤ) [(42, (-159:ℤ)), (251, (9985:ℤ)), (921, (31961:ℤ)), (2511, (15680:ℤ))] (.cap)
]

private def rowCerts_11 : List RowCert := [
  .nearCos 75 ⟨10, by decide⟩,
  .cos 75 76 ⟨10, by decide⟩ (.shift 3135 3109),
  .cos 76 77 ⟨9, by decide⟩ (.shift 3135 3283),
  .cos 77 79 ⟨10, by decide⟩ (.shift 3126 3063),
  .cos 79 81 ⟨10, by decide⟩ (.shift 3116 3016),
  .cos 81 83 ⟨9, by decide⟩ (.shift 3110 3191),
  .cos 83 87 ⟨10, by decide⟩ (.shift 3095 2919),
  .cos 87 91 ⟨9, by decide⟩ (.shift 3078 3073),
  .cos 91 95 ⟨9, by decide⟩ (.shift 3055 2990),
  .cos 95 99 ⟨9, by decide⟩ (.shift 3032 2902),
  .cos 99 108 ⟨9, by decide⟩ (.shift 3008 2810),
  .cos 108 116 ⟨8, by decide⟩ (.shift 2970 2934),
  .cos 116 125 ⟨7, by decide⟩ (.shift 2933 2913),
  .cos 125 142 ⟨7, by decide⟩ (.shift 2871 2738),
  .cos 142 176 ⟨8, by decide⟩ (.shift 2717 2148),
  .cos 176 210 ⟨4, by decide⟩ (.shift 2542 2018),
  .cos 210 346 ⟨7, by decide⟩ (.shift 2042 79),
  .cos 346 481 ⟨2, by decide⟩ (.shift 807 0),
  .cos 481 549 ⟨1, by decide⟩ (.cap),
  .bin 549 617 32 (53:ℤ) [(10, (-12602:ℤ)), (62, (121286:ℤ)), (228, (251297:ℤ)), (622, (167410:ℤ))] (.cap),
  .bin 617 684 32 (64:ℤ) [(13, (-9349:ℤ)), (77, (105465:ℤ)), (284, (237080:ℤ)), (774, (152980:ℤ))] (.cap),
  .bin 684 752 32 (74:ℤ) [(16, (-6729:ℤ)), (94, (91934:ℤ)), (346, (221814:ℤ)), (944, (137499:ℤ))] (.shift 319 0),
  .bin 752 820 64 (98:ℤ) [(19, (-3761:ℤ)), (113, (56217:ℤ)), (415, (145215:ℤ)), (1131, (87726:ℤ))] (.cap),
  .bin 820 888 64 (107:ℤ) [(22, (-2610:ℤ)), (134, (48844:ℤ)), (490, (132342:ℤ)), (1335, (77498:ℤ))] (.cap),
  .bin 888 956 128 (128:ℤ) [(26, (-1292:ℤ)), (156, (29389:ℤ)), (571, (85516:ℤ)), (1557, (47804:ℤ))] (.cap),
  .bin 956 1024 128 (135:ℤ) [(30, (-939:ℤ)), (179, (25063:ℤ)), (658, (76227:ℤ)), (1795, (41791:ℤ))] (.cap),
  .bin 1024 1092 256 (154:ℤ) [(34, (-408:ℤ)), (205, (15009:ℤ)), (752, (48243:ℤ)), (2050, (25159:ℤ))] (.cap),
  .bin 1092 1126 256 (159:ℤ) [(38, (-308:ℤ)), (225, (14090:ℤ)), (826, (44159:ℤ)), (2252, (22261:ℤ))] (.cap),
  .bin 1126 1143 256 (162:ℤ) [(39, (-261:ℤ)), (235, (13453:ℤ)), (863, (42142:ℤ)), (2355, (20823:ℤ))] (.cap),
  .bin 1143 1151 320 (166:ℤ) [(40, (-204:ℤ)), (241, (11637:ℤ)), (883, (36733:ℤ)), (2409, (18221:ℤ))] (.cap),
  .bin 1151 1155 320 (167:ℤ) [(41, (-203:ℤ)), (243, (11550:ℤ)), (893, (36415:ℤ)), (2434, (17775:ℤ))] (.cap),
  .bin 1155 1157 320 (167:ℤ) [(41, (-194:ℤ)), (245, (11424:ℤ)), (897, (36058:ℤ)), (2447, (17818:ℤ))] (.cap),
  .bin 1157 1160 384 (170:ℤ) [(41, (-165:ℤ)), (246, (10329:ℤ)), (900, (32790:ℤ)), (2455, (16105:ℤ))] (.cap)
]

private def rowCerts_12 : List RowCert := [
  .nearCos 77 ⟨10, by decide⟩,
  .cos 77 78 ⟨9, by decide⟩ (.shift 3113 3283),
  .cos 78 79 ⟨9, by decide⟩ (.shift 3109 3264),
  .cos 79 81 ⟨10, by decide⟩ (.shift 3101 3031),
  .cos 81 83 ⟨9, by decide⟩ (.shift 3094 3208),
  .cos 83 85 ⟨9, by decide⟩ (.shift 3083 3170),
  .cos 85 89 ⟨10, by decide⟩ (.shift 3070 2882),
  .cos 89 93 ⟨9, by decide⟩ (.shift 3051 3048),
  .cos 93 97 ⟨9, by decide⟩ (.shift 3029 2961),
  .cos 97 101 ⟨8, by decide⟩ (.shift 3022 3151),
  .cos 101 110 ⟨9, by decide⟩ (.shift 2981 2776),
  .cos 110 118 ⟨8, by decide⟩ (.shift 2943 2908),
  .cos 118 127 ⟨7, by decide⟩ (.shift 2906 2889),
  .cos 127 144 ⟨7, by decide⟩ (.shift 2843 2710),
  .cos 144 177 ⟨7, by decide⟩ (.shift 2713 2325),
  .cos 177 211 ⟨4, by decide⟩ (.shift 2523 2002),
  .cos 211 345 ⟨7, by decide⟩ (.shift 2029 32),
  .cos 345 479 ⟨2, by decide⟩ (.shift 864 0),
  .cos 479 546 ⟨1, by decide⟩ (.cap),
  .bin 546 613 32 (53:ℤ) [(10, (-13185:ℤ)), (61, (121787:ℤ)), (225, (250824:ℤ)), (614, (169930:ℤ))] (.cap),
  .bin 613 680 32 (63:ℤ) [(13, (-9499:ℤ)), (76, (106471:ℤ)), (280, (238309:ℤ)), (764, (153279:ℤ))] (.cap),
  .bin 680 747 32 (73:ℤ) [(16, (-6774:ℤ)), (93, (93024:ℤ)), (341, (222673:ℤ)), (931, (138120:ℤ))] (.shift 300 0),
  .bin 747 814 64 (98:ℤ) [(19, (-3918:ℤ)), (111, (56660:ℤ)), (408, (146305:ℤ)), (1114, (88771:ℤ))] (.cap),
  .bin 814 881 64 (106:ℤ) [(22, (-2809:ℤ)), (131, (49386:ℤ)), (482, (133763:ℤ)), (1314, (78395:ℤ))] (.cap),
  .bin 881 948 64 (114:ℤ) [(25, (-1942:ℤ)), (153, (42730:ℤ)), (561, (120884:ℤ)), (1530, (68868:ℤ))] (.cap),
  .bin 948 1015 128 (134:ℤ) [(29, (-963:ℤ)), (176, (25510:ℤ)), (646, (77263:ℤ)), (1762, (42631:ℤ))] (.cap),
  .bin 1015 1082 256 (153:ℤ) [(34, (-435:ℤ)), (201, (15312:ℤ)), (737, (49073:ℤ)), (2011, (25771:ℤ))] (.cap),
  .bin 1082 1116 256 (158:ℤ) [(37, (-321:ℤ)), (221, (14435:ℤ)), (811, (45057:ℤ)), (2212, (22755:ℤ))] (.cap),
  .bin 1116 1133 256 (161:ℤ) [(39, (-279:ℤ)), (231, (13815:ℤ)), (848, (42993:ℤ)), (2313, (21294:ℤ))] (.cap),
  .bin 1133 1141 256 (162:ℤ) [(39, (-249:ℤ)), (237, (13452:ℤ)), (868, (41889:ℤ)), (2367, (20788:ℤ))] (.cap),
  .bin 1141 1145 320 (166:ℤ) [(40, (-211:ℤ)), (239, (11840:ℤ)), (877, (37159:ℤ)), (2392, (18206:ℤ))] (.cap),
  .bin 1145 1147 320 (166:ℤ) [(40, (-210:ℤ)), (240, (11685:ℤ)), (882, (36901:ℤ)), (2405, (18175:ℤ))] (.cap),
  .bin 1147 1148 320 (166:ℤ) [(40, (-204:ℤ)), (241, (11590:ℤ)), (883, (36661:ℤ)), (2409, (18233:ℤ))] (.cap),
  .bin 1148 1150 384 (169:ℤ) [(40, (-174:ℤ)), (242, (10587:ℤ)), (886, (33485:ℤ)), (2417, (16456:ℤ))] (.cap)
]

private def rowCerts_13 : List RowCert := [
  .nearCos 77 ⟨10, by decide⟩,
  .cos 77 78 ⟨9, by decide⟩ (.shift 3097 3300),
  .cos 78 79 ⟨9, by decide⟩ (.shift 3092 3282),
  .cos 79 80 ⟨9, by decide⟩ (.shift 3087 3263),
  .cos 80 81 ⟨9, by decide⟩ (.shift 3082 3245),
  .cos 81 83 ⟨10, by decide⟩ (.shift 3076 2997),
  .cos 83 85 ⟨9, by decide⟩ (.shift 3068 3186),
  .cos 85 87 ⟨9, by decide⟩ (.shift 3057 3146),
  .cos 87 89 ⟨9, by decide⟩ (.shift 3047 3105),
  .cos 89 93 ⟨9, by decide⟩ (.shift 3036 3063),
  .cos 93 97 ⟨9, by decide⟩ (.shift 3014 2976),
  .cos 97 101 ⟨9, by decide⟩ (.shift 2991 2884),
  .cos 101 110 ⟨9, by decide⟩ (.shift 2967 2789),
  .cos 110 118 ⟨8, by decide⟩ (.shift 2928 2923),
  .cos 118 126 ⟨7, by decide⟩ (.shift 2891 2904),
  .cos 126 143 ⟨7, by decide⟩ (.shift 2837 2743),
  .cos 143 176 ⟨8, by decide⟩ (.shift 2687 2138),
  .cos 176 209 ⟨4, by decide⟩ (.shift 2522 2034),
  .cos 209 342 ⟨8, by decide⟩ (.shift 2018 0),
  .cos 342 475 ⟨2, by decide⟩ (.shift 956 0),
  .cos 475 541 ⟨1, by decide⟩ (.cap),
  .bin 541 608 32 (52:ℤ) [(10, (-13552:ℤ)), (60, (123408:ℤ)), (221, (251701:ℤ)), (603, (170745:ℤ))] (.shift 92 0),
  .bin 608 674 32 (62:ℤ) [(13, (-9768:ℤ)), (75, (108437:ℤ)), (276, (240127:ℤ)), (752, (153761:ℤ))] (.cap),
  .bin 674 741 32 (72:ℤ) [(15, (-6685:ℤ)), (92, (94501:ℤ)), (336, (223825:ℤ)), (915, (139090:ℤ))] (.shift 330 0),
  .bin 741 807 64 (97:ℤ) [(18, (-3844:ℤ)), (110, (57684:ℤ)), (402, (147540:ℤ)), (1097, (89613:ℤ))] (.cap),
  .bin 807 874 64 (105:ℤ) [(22, (-2916:ℤ)), (129, (50182:ℤ)), (474, (134944:ℤ)), (1292, (79502:ℤ))] (.cap),
  .bin 874 940 64 (113:ℤ) [(25, (-2002:ℤ)), (151, (43665:ℤ)), (552, (122356:ℤ)), (1506, (69937:ℤ))] (.cap),
  .bin 940 1007 128 (133:ℤ) [(29, (-1024:ℤ)), (173, (25981:ℤ)), (636, (78347:ℤ)), (1734, (43339:ℤ))] (.cap),
  .bin 1007 1073 256 (152:ℤ) [(33, (-449:ℤ)), (198, (15671:ℤ)), (726, (49898:ℤ)), (1980, (26264:ℤ))] (.cap),
  .bin 1073 1106 256 (157:ℤ) [(36, (-335:ℤ)), (217, (14724:ℤ)), (796, (45862:ℤ)), (2171, (23289:ℤ))] (.cap),
  .bin 1106 1123 256 (160:ℤ) [(38, (-291:ℤ)), (227, (14164:ℤ)), (833, (43874:ℤ)), (2272, (21763:ℤ))] (.cap),
  .bin 1123 1131 256 (161:ℤ) [(39, (-266:ℤ)), (233, (13814:ℤ)), (853, (42745:ℤ)), (2326, (21252:ℤ))] (.cap),
  .bin 1131 1135 256 (162:ℤ) [(39, (-258:ℤ)), (235, (13674:ℤ)), (862, (42360:ℤ)), (2351, (20781:ℤ))] (.cap),
  .bin 1135 1137 320 (165:ℤ) [(39, (-218:ℤ)), (236, (11973:ℤ)), (866, (37647:ℤ)), (2363, (18621:ℤ))] (.cap),
  .bin 1137 1138 320 (165:ℤ) [(39, (-213:ℤ)), (237, (11891:ℤ)), (868, (37426:ℤ)), (2367, (18644:ℤ))] (.cap),
  .bin 1138 1140 320 (166:ℤ) [(40, (-210:ℤ)), (238, (12079:ℤ)), (871, (37493:ℤ)), (2375, (18222:ℤ))] (.cap)
]

private def rowCerts_14 : List RowCert := [
  .nearCos 78 ⟨9, by decide⟩,
  .cos 78 79 ⟨9, by decide⟩ (.shift 3059 3317),
  .cos 79 80 ⟨9, by decide⟩ (.shift 3055 3298),
  .cos 80 81 ⟨9, by decide⟩ (.shift 3050 3279),
  .cos 81 82 ⟨9, by decide⟩ (.shift 3045 3259),
  .cos 82 83 ⟨9, by decide⟩ (.shift 3040 3240),
  .cos 83 84 ⟨9, by decide⟩ (.shift 3036 3219),
  .cos 84 86 ⟨9, by decide⟩ (.shift 3031 3199),
  .cos 86 88 ⟨9, by decide⟩ (.shift 3021 3158),
  .cos 88 90 ⟨9, by decide⟩ (.shift 3011 3115),
  .cos 90 92 ⟨9, by decide⟩ (.shift 3000 3072),
  .cos 92 94 ⟨9, by decide⟩ (.shift 2990 3028),
  .cos 94 98 ⟨9, by decide⟩ (.shift 2979 2982),
  .cos 98 102 ⟨9, by decide⟩ (.shift 2957 2888),
  .cos 102 110 ⟨9, by decide⟩ (.shift 2933 2791),
  .cos 110 118 ⟨8, by decide⟩ (.shift 2899 2952),
  .cos 118 126 ⟨7, by decide⟩ (.shift 2862 2933),
  .cos 126 143 ⟨8, by decide⟩ (.shift 2793 2597),
  .cos 143 175 ⟨8, by decide⟩ (.shift 2666 2155),
  .cos 175 208 ⟨4, by decide⟩ (.shift 2510 2076),
  .cos 208 273 ⟨4, by decide⟩ (.shift 2201 1123),
  .cos 273 338 ⟨2, by decide⟩ (.shift 1906 0),
  .cos 338 468 ⟨2, by decide⟩ (.shift 1080 0),
  .cos 468 533 ⟨1, by decide⟩ (.shift 256 0),
  .bin 533 599 32 (51:ℤ) [(10, (-13690:ℤ)), (59, (125600:ℤ)), (215, (252820:ℤ)), (587, (173363:ℤ))] (.shift 383 0),
  .bin 599 664 32 (61:ℤ) [(12, (-9770:ℤ)), (73, (109371:ℤ)), (267, (241161:ℤ)), (729, (157501:ℤ))] (.cap),
  .bin 664 729 32 (71:ℤ) [(15, (-7185:ℤ)), (89, (96017:ℤ)), (325, (226338:ℤ)), (887, (142972:ℤ))] (.shift 124 0),
  .bin 729 794 64 (95:ℤ) [(18, (-4250:ℤ)), (106, (59293:ℤ)), (389, (149660:ℤ)), (1060, (91611:ℤ))] (.cap),
  .bin 794 859 64 (103:ℤ) [(21, (-3053:ℤ)), (125, (51797:ℤ)), (458, (137579:ℤ)), (1249, (81619:ℤ))] (.cap),
  .bin 859 924 64 (111:ℤ) [(24, (-2224:ℤ)), (145, (45029:ℤ)), (533, (125489:ℤ)), (1454, (71996:ℤ))] (.cap),
  .bin 924 989 128 (131:ℤ) [(28, (-1118:ℤ)), (167, (27082:ℤ)), (614, (80663:ℤ)), (1673, (44919:ℤ))] (.cap),
  .bin 989 1054 256 (150:ℤ) [(32, (-495:ℤ)), (191, (16324:ℤ)), (700, (51580:ℤ)), (1909, (27406:ℤ))] (.cap),
  .bin 1054 1087 256 (155:ℤ) [(35, (-368:ℤ)), (210, (15435:ℤ)), (769, (47527:ℤ)), (2096, (24309:ℤ))] (.cap),
  .bin 1087 1103 256 (158:ℤ) [(37, (-317:ℤ)), (220, (14947:ℤ)), (805, (45582:ℤ)), (2195, (22724:ℤ))] (.cap),
  .bin 1103 1111 256 (159:ℤ) [(37, (-301:ℤ)), (224, (14468:ℤ)), (823, (44606:ℤ)), (2244, (22154:ℤ))] (.cap),
  .bin 1111 1115 256 (160:ℤ) [(38, (-287:ℤ)), (227, (14395:ℤ)), (832, (44094:ℤ)), (2268, (21715:ℤ))] (.cap),
  .bin 1115 1117 256 (160:ℤ) [(38, (-284:ℤ)), (228, (14202:ℤ)), (836, (43778:ℤ)), (2280, (21721:ℤ))] (.cap),
  .bin 1117 1120 320 (163:ℤ) [(38, (-239:ℤ)), (229, (12428:ℤ)), (839, (38890:ℤ)), (2289, (19502:ℤ))] (.cap)
]

private def rowCerts_15 : List RowCert := [
  .nearCos 84 ⟨9, by decide⟩,
  .cos 84 85 ⟨9, by decide⟩ (.shift 2998 3234),
  .cos 85 86 ⟨9, by decide⟩ (.shift 2994 3212),
  .cos 86 87 ⟨9, by decide⟩ (.shift 2989 3191),
  .cos 87 89 ⟨9, by decide⟩ (.shift 2984 3170),
  .cos 89 91 ⟨9, by decide⟩ (.shift 2974 3127),
  .cos 91 93 ⟨9, by decide⟩ (.shift 2964 3082),
  .cos 93 95 ⟨9, by decide⟩ (.shift 2954 3036),
  .cos 95 99 ⟨9, by decide⟩ (.shift 2944 2989),
  .cos 99 103 ⟨9, by decide⟩ (.shift 2922 2893),
  .cos 103 107 ⟨8, by decide⟩ (.shift 2909 3124),
  .cos 107 115 ⟨9, by decide⟩ (.shift 2877 2686),
  .cos 115 123 ⟨8, by decide⟩ (.shift 2838 2877),
  .cos 123 131 ⟨7, by decide⟩ (.shift 2801 2862),
  .cos 131 147 ⟨7, by decide⟩ (.shift 2748 2688),
  .cos 147 179 ⟨8, by decide⟩ (.shift 2613 2057),
  .cos 179 211 ⟨4, by decide⟩ (.shift 2456 1991),
  .cos 211 275 ⟨4, by decide⟩ (.shift 2160 1025),
  .cos 275 339 ⟨2, by decide⟩ (.shift 1888 0),
  .cos 339 466 ⟨2, by decide⟩ (.shift 1112 0),
  .bin 466 594 64 (66:ℤ) [(9, (-15470:ℤ)), (51, (84957:ℤ)), (189, (175987:ℤ)), (514, (141474:ℤ))] (.shift 726 0),
  .bin 594 721 64 (82:ℤ) [(13, (-7041:ℤ)), (79, (63015:ℤ)), (290, (160202:ℤ)), (790, (115399:ℤ))] (.cap),
  .bin 721 849 128 (113:ℤ) [(19, (-2517:ℤ)), (113, (32185:ℤ)), (414, (101022:ℤ)), (1128, (65799:ℤ))] (.cap),
  .bin 849 912 64 (110:ℤ) [(24, (-2339:ℤ)), (142, (46419:ℤ)), (520, (127536:ℤ)), (1418, (73608:ℤ))] (.cap),
  .bin 912 976 128 (130:ℤ) [(27, (-1164:ℤ)), (163, (28037:ℤ)), (598, (82595:ℤ)), (1632, (45877:ℤ))] (.cap),
  .bin 976 1040 256 (149:ℤ) [(31, (-528:ℤ)), (186, (17014:ℤ)), (682, (53082:ℤ)), (1860, (27933:ℤ))] (.cap),
  .bin 1040 1072 256 (154:ℤ) [(34, (-401:ℤ)), (204, (16131:ℤ)), (749, (49116:ℤ)), (2042, (24758:ℤ))] (.cap),
  .bin 1072 1088 256 (156:ℤ) [(36, (-345:ℤ)), (214, (15376:ℤ)), (783, (46831:ℤ)), (2136, (23708:ℤ))] (.cap),
  .bin 1088 1096 256 (157:ℤ) [(36, (-328:ℤ)), (218, (14899:ℤ)), (801, (45831:ℤ)), (2183, (23111:ℤ))] (.cap),
  .bin 1096 1100 256 (158:ℤ) [(37, (-311:ℤ)), (221, (14809:ℤ)), (809, (45306:ℤ)), (2208, (22697:ℤ))] (.cap),
  .bin 1100 1102 256 (158:ℤ) [(37, (-310:ℤ)), (222, (14633:ℤ)), (814, (45010:ℤ)), (2220, (22644:ℤ))] (.cap),
  .bin 1102 1104 256 (158:ℤ) [(37, (-305:ℤ)), (223, (14525:ℤ)), (817, (44766:ℤ)), (2228, (22637:ℤ))] (.cap)
]

private def rowCerts_16 : List RowCert := [
  .nearCos 86 ⟨9, by decide⟩,
  .cos 86 87 ⟨9, by decide⟩ (.shift 2957 3226),
  .cos 87 88 ⟨9, by decide⟩ (.shift 2952 3205),
  .cos 88 89 ⟨9, by decide⟩ (.shift 2948 3182),
  .cos 89 90 ⟨9, by decide⟩ (.shift 2943 3160),
  .cos 90 91 ⟨9, by decide⟩ (.shift 2938 3137),
  .cos 91 93 ⟨9, by decide⟩ (.shift 2933 3115),
  .cos 93 95 ⟨9, by decide⟩ (.shift 2923 3068),
  .cos 95 97 ⟨9, by decide⟩ (.shift 2913 3021),
  .cos 97 99 ⟨8, by decide⟩ (.shift 2909 3273),
  .cos 99 101 ⟨8, by decide⟩ (.shift 2899 3236),
  .cos 101 105 ⟨9, by decide⟩ (.shift 2882 2871),
  .cos 105 109 ⟨8, by decide⟩ (.shift 2867 3118),
  .cos 109 117 ⟨9, by decide⟩ (.shift 2838 2657),
  .cos 117 124 ⟨7, by decide⟩ (.shift 2809 3015),
  .cos 124 132 ⟨7, by decide⟩ (.shift 2766 2870),
  .cos 132 148 ⟨7, by decide⟩ (.shift 2714 2692),
  .cos 148 179 ⟨8, by decide⟩ (.shift 2585 2043),
  .cos 179 211 ⟨4, by decide⟩ (.shift 2436 2007),
  .cos 211 273 ⟨4, by decide⟩ (.shift 2149 1030),
  .cos 273 336 ⟨2, by decide⟩ (.shift 1910 0),
  .cos 336 461 ⟨2, by decide⟩ (.shift 1201 0),
  .bin 461 587 64 (66:ℤ) [(8, (-15001:ℤ)), (50, (84623:ℤ)), (184, (178293:ℤ)), (503, (142241:ℤ))] (.shift 841 0),
  .bin 587 712 64 (81:ℤ) [(13, (-7458:ℤ)), (77, (64580:ℤ)), (283, (161818:ℤ)), (771, (116633:ℤ))] (.cap),
  .bin 712 837 128 (111:ℤ) [(18, (-2593:ℤ)), (110, (32716:ℤ)), (402, (101914:ℤ)), (1097, (67749:ℤ))] (.cap),
  .bin 837 899 64 (108:ℤ) [(23, (-2476:ℤ)), (138, (47820:ℤ)), (506, (130217:ℤ)), (1380, (75177:ℤ))] (.cap),
  .bin 899 962 128 (129:ℤ) [(26, (-1253:ℤ)), (158, (28992:ℤ)), (581, (84648:ℤ)), (1584, (46823:ℤ))] (.cap),
  .bin 962 1025 256 (147:ℤ) [(30, (-560:ℤ)), (181, (17430:ℤ)), (662, (54204:ℤ)), (1806, (29172:ℤ))] (.cap),
  .bin 1025 1056 256 (152:ℤ) [(33, (-434:ℤ)), (198, (16573:ℤ)), (726, (50370:ℤ)), (1980, (25897:ℤ))] (.cap),
  .bin 1056 1072 256 (154:ℤ) [(35, (-388:ℤ)), (207, (15840:ℤ)), (760, (48271:ℤ)), (2073, (24690:ℤ))] (.cap),
  .bin 1072 1080 192 (151:ℤ) [(35, (-430:ℤ)), (212, (17985:ℤ)), (777, (54387:ℤ)), (2120, (27767:ℤ))] (.cap),
  .bin 1080 1084 256 (156:ℤ) [(36, (-350:ℤ)), (214, (15279:ℤ)), (786, (46733:ℤ)), (2144, (23630:ℤ))] (.cap),
  .bin 1084 1086 256 (157:ℤ) [(36, (-329:ℤ)), (216, (15371:ℤ)), (790, (46534:ℤ)), (2156, (23197:ℤ))] (.cap),
  .bin 1086 1088 256 (157:ℤ) [(36, (-335:ℤ)), (216, (15206:ℤ)), (793, (46399:ℤ)), (2164, (23151:ℤ))] (.cap)
]

private def rowCerts_17 : List RowCert := [
  .nearCos 89 ⟨9, by decide⟩,
  .cos 89 90 ⟨9, by decide⟩ (.shift 2911 3194),
  .cos 90 91 ⟨9, by decide⟩ (.shift 2907 3171),
  .cos 91 92 ⟨9, by decide⟩ (.shift 2902 3148),
  .cos 92 93 ⟨9, by decide⟩ (.shift 2897 3125),
  .cos 93 94 ⟨8, by decide⟩ (.shift 2896 3383),
  .cos 94 96 ⟨9, by decide⟩ (.shift 2888 3076),
  .cos 96 98 ⟨9, by decide⟩ (.shift 2878 3028),
  .cos 98 100 ⟨8, by decide⟩ (.shift 2871 3292),
  .cos 100 102 ⟨8, by decide⟩ (.shift 2861 3253),
  .cos 102 104 ⟨8, by decide⟩ (.shift 2851 3214),
  .cos 104 107 ⟨8, by decide⟩ (.shift 2841 3173),
  .cos 107 111 ⟨8, by decide⟩ (.shift 2825 3111),
  .cos 111 115 ⟨7, by decide⟩ (.shift 2812 3167),
  .cos 115 119 ⟨7, by decide⟩ (.shift 2790 3089),
  .cos 119 126 ⟨7, by decide⟩ (.shift 2767 3007),
  .cos 126 134 ⟨7, by decide⟩ (.shift 2725 2856),
  .cos 134 150 ⟨8, by decide⟩ (.shift 2662 2464),
  .cos 150 180 ⟨8, by decide⟩ (.shift 2550 1997),
  .cos 180 211 ⟨4, by decide⟩ (.shift 2408 1997),
  .cos 211 272 ⟨4, by decide⟩ (.shift 2139 1035),
  .cos 272 334 ⟨2, by decide⟩ (.shift 1921 0),
  .cos 334 457 ⟨2, by decide⟩ (.shift 1268 0),
  .bin 457 580 64 (65:ℤ) [(8, (-15816:ℤ)), (49, (87204:ℤ)), (180, (177830:ℤ)), (491, (143499:ℤ))] (.shift 943 0),
  .bin 580 703 64 (80:ℤ) [(13, (-7907:ℤ)), (75, (66170:ℤ)), (276, (163364:ℤ)), (752, (117927:ℤ))] (.cap),
  .bin 703 826 128 (110:ℤ) [(18, (-2794:ℤ)), (107, (33731:ℤ)), (392, (103581:ℤ)), (1069, (68705:ℤ))] (.cap),
  .bin 826 887 64 (107:ℤ) [(22, (-2622:ℤ)), (134, (48869:ℤ)), (492, (132435:ℤ)), (1342, (76924:ℤ))] (.cap),
  .bin 887 949 128 (127:ℤ) [(26, (-1355:ℤ)), (154, (29813:ℤ)), (566, (86201:ℤ)), (1543, (48305:ℤ))] (.cap),
  .bin 949 1010 256 (146:ℤ) [(29, (-615:ℤ)), (175, (18106:ℤ)), (643, (55883:ℤ)), (1755, (29707:ℤ))] (.cap),
  .bin 1010 1041 256 (150:ℤ) [(32, (-475:ℤ)), (192, (16994:ℤ)), (705, (51671:ℤ)), (1924, (26991:ℤ))] (.cap),
  .bin 1041 1056 256 (153:ℤ) [(34, (-416:ℤ)), (201, (16537:ℤ)), (737, (49789:ℤ)), (2011, (25282:ℤ))] (.cap),
  .bin 1056 1064 192 (149:ℤ) [(34, (-466:ℤ)), (206, (18622:ℤ)), (754, (55945:ℤ)), (2057, (28912:ℤ))] (.cap),
  .bin 1064 1068 192 (150:ℤ) [(35, (-462:ℤ)), (208, (18464:ℤ)), (763, (55466:ℤ)), (2081, (28329:ℤ))] (.cap),
  .bin 1068 1070 192 (150:ℤ) [(35, (-457:ℤ)), (209, (18244:ℤ)), (767, (55087:ℤ)), (2092, (28291:ℤ))] (.cap),
  .bin 1070 1072 192 (151:ℤ) [(35, (-443:ℤ)), (210, (18353:ℤ)), (770, (55037:ℤ)), (2100, (27820:ℤ))] (.cap)
]

private def rowCerts_18 : List RowCert := [
  .nearCos 93 ⟨8, by decide⟩,
  .cos 93 94 ⟨8, by decide⟩ (.shift 2861 3425),
  .cos 94 95 ⟨8, by decide⟩ (.shift 2857 3406),
  .cos 95 96 ⟨8, by decide⟩ (.shift 2852 3388),
  .cos 96 97 ⟨8, by decide⟩ (.shift 2848 3368),
  .cos 97 98 ⟨8, by decide⟩ (.shift 2843 3349),
  .cos 98 99 ⟨8, by decide⟩ (.shift 2838 3330),
  .cos 99 100 ⟨8, by decide⟩ (.shift 2834 3310),
  .cos 100 102 ⟨8, by decide⟩ (.shift 2829 3290),
  .cos 102 104 ⟨8, by decide⟩ (.shift 2819 3250),
  .cos 104 106 ⟨8, by decide⟩ (.shift 2809 3209),
  .cos 106 108 ⟨7, by decide⟩ (.shift 2806 3299),
  .cos 108 111 ⟨8, by decide⟩ (.shift 2788 3125),
  .cos 111 115 ⟨8, by decide⟩ (.shift 2773 3059),
  .cos 115 119 ⟨7, by decide⟩ (.shift 2759 3123),
  .cos 119 123 ⟨7, by decide⟩ (.shift 2736 3041),
  .cos 123 130 ⟨7, by decide⟩ (.shift 2714 2954),
  .cos 130 138 ⟨7, by decide⟩ (.shift 2672 2794),
  .cos 138 153 ⟨7, by decide⟩ (.shift 2621 2600),
  .cos 153 168 ⟨5, by decide⟩ (.shift 2558 2568),
  .cos 168 183 ⟨4, by decide⟩ (.shift 2476 2328),
  .cos 183 213 ⟨4, by decide⟩ (.shift 2365 1930),
  .cos 213 273 ⟨4, by decide⟩ (.shift 2110 968),
  .cos 273 334 ⟨3, by decide⟩ (.shift 1643 0),
  .cos 334 454 ⟨2, by decide⟩ (.shift 1306 0),
  .bin 454 575 128 (86:ℤ) [(8, (-9020:ℤ)), (48, (51486:ℤ)), (177, (136693:ℤ)), (484, (102204:ℤ))] (.cap),
  .bin 575 695 64 (79:ℤ) [(12, (-7813:ℤ)), (74, (67689:ℤ)), (271, (164897:ℤ)), (738, (118421:ℤ))] (.cap),
  .bin 695 816 128 (109:ℤ) [(17, (-2931:ℤ)), (104, (34480:ℤ)), (383, (105167:ℤ)), (1044, (69586:ℤ))] (.cap),
  .bin 816 876 64 (106:ℤ) [(22, (-2797:ℤ)), (131, (50321:ℤ)), (481, (134672:ℤ)), (1311, (78255:ℤ))] (.cap),
  .bin 876 937 128 (126:ℤ) [(25, (-1419:ℤ)), (150, (30556:ℤ)), (551, (87830:ℤ)), (1503, (49337:ℤ))] (.cap),
  .bin 937 997 256 (144:ℤ) [(29, (-665:ℤ)), (171, (18549:ℤ)), (628, (56806:ℤ)), (1712, (30906:ℤ))] (.cap),
  .bin 997 1027 256 (149:ℤ) [(31, (-492:ℤ)), (188, (17777:ℤ)), (688, (53030:ℤ)), (1875, (27518:ℤ))] (.cap),
  .bin 1027 1042 256 (151:ℤ) [(33, (-445:ℤ)), (196, (16956:ℤ)), (718, (50909:ℤ)), (1958, (26349:ℤ))] (.cap),
  .bin 1042 1050 160 (145:ℤ) [(33, (-579:ℤ)), (200, (21217:ℤ)), (735, (63015:ℤ)), (2003, (32442:ℤ))] (.cap),
  .bin 1050 1054 160 (146:ℤ) [(34, (-551:ℤ)), (203, (21069:ℤ)), (743, (62268:ℤ)), (2026, (31950:ℤ))] (.cap),
  .bin 1054 1056 192 (149:ℤ) [(34, (-479:ℤ)), (204, (18993:ℤ)), (747, (56621:ℤ)), (2038, (28972:ℤ))] (.cap),
  .bin 1056 1058 192 (149:ℤ) [(34, (-471:ℤ)), (205, (18869:ℤ)), (750, (56342:ℤ)), (2046, (28944:ℤ))] (.cap)
]

private def rowCerts_19 : List RowCert := [
  .nearCos 96 ⟨8, by decide⟩,
  .cos 96 97 ⟨8, by decide⟩ (.shift 2814 3409),
  .cos 97 98 ⟨8, by decide⟩ (.shift 2809 3390),
  .cos 98 99 ⟨8, by decide⟩ (.shift 2805 3369),
  .cos 99 100 ⟨8, by decide⟩ (.shift 2800 3350),
  .cos 100 101 ⟨8, by decide⟩ (.shift 2796 3329),
  .cos 101 102 ⟨8, by decide⟩ (.shift 2791 3309),
  .cos 102 103 ⟨8, by decide⟩ (.shift 2786 3289),
  .cos 103 104 ⟨8, by decide⟩ (.shift 2781 3268),
  .cos 104 106 ⟨8, by decide⟩ (.shift 2777 3246),
  .cos 106 108 ⟨8, by decide⟩ (.shift 2767 3204),
  .cos 108 110 ⟨8, by decide⟩ (.shift 2757 3160),
  .cos 110 113 ⟨8, by decide⟩ (.shift 2747 3116),
  .cos 113 117 ⟨8, by decide⟩ (.shift 2731 3048),
  .cos 117 121 ⟨7, by decide⟩ (.shift 2717 3117),
  .cos 121 125 ⟨7, by decide⟩ (.shift 2695 3031),
  .cos 125 132 ⟨7, by decide⟩ (.shift 2673 2941),
  .cos 132 140 ⟨7, by decide⟩ (.shift 2632 2776),
  .cos 140 155 ⟨8, by decide⟩ (.shift 2575 2338),
  .cos 155 169 ⟨5, by decide⟩ (.shift 2519 2546),
  .cos 169 184 ⟨4, by decide⟩ (.shift 2446 2324),
  .cos 184 214 ⟨4, by decide⟩ (.shift 2338 1917),
  .cos 214 273 ⟨4, by decide⟩ (.shift 2092 935),
  .cos 273 333 ⟨3, by decide⟩ (.shift 1653 0),
  .cos 333 452 ⟨2, by decide⟩ (.shift 1354 0),
  .bin 452 571 128 (86:ℤ) [(8, (-8941:ℤ)), (48, (52399:ℤ)), (175, (137118:ℤ)), (478, (101915:ℤ))] (.cap),
  .bin 571 689 64 (79:ℤ) [(12, (-7898:ℤ)), (73, (68308:ℤ)), (266, (166459:ℤ)), (727, (119218:ℤ))] (.shift 205 0),
  .bin 689 808 128 (109:ℤ) [(17, (-3080:ℤ)), (102, (35529:ℤ)), (376, (106890:ℤ)), (1024, (69654:ℤ))] (.cap),
  .bin 808 867 64 (105:ℤ) [(21, (-2880:ℤ)), (128, (50944:ℤ)), (470, (136234:ℤ)), (1283, (79702:ℤ))] (.cap),
  .bin 867 927 128 (125:ℤ) [(25, (-1504:ℤ)), (147, (31382:ℤ)), (540, (89245:ℤ)), (1473, (50162:ℤ))] (.cap),
  .bin 927 956 128 (130:ℤ) [(27, (-1163:ℤ)), (162, (29760:ℤ)), (595, (83875:ℤ)), (1621, (45342:ℤ))] (.cap),
  .bin 956 986 128 (133:ℤ) [(29, (-985:ℤ)), (173, (27896:ℤ)), (633, (79761:ℤ)), (1726, (42891:ℤ))] (.cap),
  .bin 986 1016 256 (148:ℤ) [(31, (-547:ℤ)), (183, (18209:ℤ)), (673, (54229:ℤ)), (1835, (28044:ℤ))] (.cap),
  .bin 1016 1031 256 (150:ℤ) [(32, (-466:ℤ)), (192, (17428:ℤ)), (703, (51960:ℤ)), (1916, (26906:ℤ))] (.cap),
  .bin 1031 1038 160 (144:ℤ) [(33, (-612:ℤ)), (196, (21844:ℤ)), (718, (64242:ℤ)), (1958, (33234:ℤ))] (.cap),
  .bin 1038 1042 160 (144:ℤ) [(33, (-596:ℤ)), (198, (21464:ℤ)), (726, (63565:ℤ)), (1980, (33075:ℤ))] (.cap),
  .bin 1042 1044 160 (145:ℤ) [(33, (-581:ℤ)), (199, (21451:ℤ)), (730, (63399:ℤ)), (1992, (32561:ℤ))] (.cap),
  .bin 1044 1046 192 (148:ℤ) [(33, (-504:ℤ)), (200, (19439:ℤ)), (733, (57736:ℤ)), (2000, (29548:ℤ))] (.cap)
]

private def rowCerts_20 : List RowCert := [
  .nearCos 100 ⟨8, by decide⟩,
  .cos 100 101 ⟨8, by decide⟩ (.shift 2762 3370),
  .cos 101 102 ⟨8, by decide⟩ (.shift 2758 3349),
  .cos 102 103 ⟨8, by decide⟩ (.shift 2753 3328),
  .cos 103 104 ⟨8, by decide⟩ (.shift 2749 3306),
  .cos 104 105 ⟨8, by decide⟩ (.shift 2744 3285),
  .cos 105 106 ⟨8, by decide⟩ (.shift 2739 3264),
  .cos 106 107 ⟨8, by decide⟩ (.shift 2735 3241),
  .cos 107 108 ⟨7, by decide⟩ (.shift 2734 3361),
  .cos 108 110 ⟨8, by decide⟩ (.shift 2725 3198),
  .cos 110 112 ⟨8, by decide⟩ (.shift 2716 3151),
  .cos 112 114 ⟨7, by decide⟩ (.shift 2710 3260),
  .cos 114 117 ⟨8, by decide⟩ (.shift 2696 3058),
  .cos 117 121 ⟨8, by decide⟩ (.shift 2681 2985),
  .cos 121 125 ⟨7, by decide⟩ (.shift 2664 3066),
  .cos 125 129 ⟨7, by decide⟩ (.shift 2643 2974),
  .cos 129 136 ⟨7, by decide⟩ (.shift 2621 2879),
  .cos 136 143 ⟨7, by decide⟩ (.shift 2581 2704),
  .cos 143 158 ⟨8, by decide⟩ (.shift 2533 2268),
  .cos 158 172 ⟨5, by decide⟩ (.shift 2474 2497),
  .cos 172 187 ⟨4, by decide⟩ (.shift 2403 2267),
  .cos 187 216 ⟨4, by decide⟩ (.shift 2297 1844),
  .cos 216 274 ⟨4, by decide⟩ (.shift 2065 864),
  .cos 274 333 ⟨3, by decide⟩ (.shift 1654 0),
  .cos 333 450 ⟨3, by decide⟩ (.shift 924 0),
  .bin 450 567 128 (86:ℤ) [(8, (-9294:ℤ)), (47, (53170:ℤ)), (173, (138514:ℤ)), (473, (101217:ℤ))] (.cap),
  .bin 567 683 128 (96:ℤ) [(12, (-5281:ℤ)), (72, (44717:ℤ)), (262, (123144:ℤ)), (715, (85757:ℤ))] (.cap),
  .bin 683 800 128 (108:ℤ) [(17, (-3117:ℤ)), (101, (36330:ℤ)), (369, (107483:ℤ)), (1005, (70689:ℤ))] (.cap),
  .bin 800 858 64 (104:ℤ) [(21, (-2977:ℤ)), (126, (52186:ℤ)), (461, (137850:ℤ)), (1258, (80930:ℤ))] (.cap),
  .bin 858 917 128 (124:ℤ) [(24, (-1542:ℤ)), (144, (31981:ℤ)), (528, (90500:ℤ)), (1441, (51114:ℤ))] (.cap),
  .bin 917 946 128 (129:ℤ) [(26, (-1184:ℤ)), (159, (30432:ℤ)), (582, (85173:ℤ)), (1587, (46264:ℤ))] (.cap),
  .bin 946 975 128 (132:ℤ) [(28, (-1035:ℤ)), (169, (28522:ℤ)), (619, (81218:ℤ)), (1688, (43727:ℤ))] (.cap),
  .bin 975 989 128 (134:ℤ) [(29, (-905:ℤ)), (177, (27429:ℤ)), (647, (78456:ℤ)), (1766, (41928:ℤ))] (.cap),
  .bin 989 1004 128 (136:ℤ) [(30, (-848:ℤ)), (182, (26571:ℤ)), (666, (76536:ℤ)), (1816, (40545:ℤ))] (.cap),
  .bin 1004 1011 128 (137:ℤ) [(31, (-809:ℤ)), (186, (25958:ℤ)), (681, (75106:ℤ)), (1857, (39658:ℤ))] (.cap),
  .bin 1011 1019 128 (138:ℤ) [(31, (-767:ℤ)), (189, (25614:ℤ)), (692, (74235:ℤ)), (1886, (38919:ℤ))] (.cap),
  .bin 1019 1026 160 (142:ℤ) [(32, (-662:ℤ)), (191, (22226:ℤ)), (701, (65548:ℤ)), (1913, (34413:ℤ))] (.cap),
  .bin 1026 1030 160 (143:ℤ) [(32, (-620:ℤ)), (194, (22193:ℤ)), (710, (64988:ℤ)), (1935, (33786:ℤ))] (.cap),
  .bin 1030 1032 160 (143:ℤ) [(32, (-612:ℤ)), (195, (21949:ℤ)), (714, (64579:ℤ)), (1946, (33713:ℤ))] (.cap),
  .bin 1032 1033 160 (144:ℤ) [(33, (-622:ℤ)), (195, (21995:ℤ)), (715, (64553:ℤ)), (1950, (33272:ℤ))] (.cap),
  .bin 1033 1034 192 (147:ℤ) [(33, (-552:ℤ)), (195, (19944:ℤ)), (716, (58994:ℤ)), (1954, (30208:ℤ))] (.cap)
]

private def rowCerts_21 : List RowCert := [
  .nearCos 102 ⟨8, by decide⟩,
  .cos 102 103 ⟨8, by decide⟩ (.shift 2736 3349),
  .cos 103 104 ⟨8, by decide⟩ (.shift 2732 3327),
  .cos 104 105 ⟨8, by decide⟩ (.shift 2727 3306),
  .cos 105 106 ⟨8, by decide⟩ (.shift 2723 3283),
  .cos 106 107 ⟨8, by decide⟩ (.shift 2718 3262),
  .cos 107 108 ⟨8, by decide⟩ (.shift 2714 3239),
  .cos 108 109 ⟨7, by decide⟩ (.shift 2713 3361),
  .cos 109 110 ⟨7, by decide⟩ (.shift 2708 3341),
  .cos 110 112 ⟨8, by decide⟩ (.shift 2700 3170),
  .cos 112 114 ⟨8, by decide⟩ (.shift 2690 3124),
  .cos 114 116 ⟨7, by decide⟩ (.shift 2684 3238),
  .cos 116 119 ⟨8, by decide⟩ (.shift 2671 3027),
  .cos 119 123 ⟨8, by decide⟩ (.shift 2655 2953),
  .cos 123 126 ⟨7, by decide⟩ (.shift 2639 3037),
  .cos 126 130 ⟨7, by decide⟩ (.shift 2623 2967),
  .cos 130 137 ⟨8, by decide⟩ (.shift 2597 2661),
  .cos 137 144 ⟨7, by decide⟩ (.shift 2561 2693),
  .cos 144 151 ⟨6, by decide⟩ (.shift 2535 2740),
  .cos 151 159 ⟨5, by decide⟩ (.shift 2505 2684),
  .cos 159 173 ⟨5, by decide⟩ (.shift 2456 2483),
  .cos 173 188 ⟨4, by decide⟩ (.shift 2385 2251),
  .cos 188 217 ⟨4, by decide⟩ (.shift 2280 1822),
  .cos 217 275 ⟨5, by decide⟩ (.shift 2020 567),
  .cos 275 333 ⟨3, by decide⟩ (.shift 1650 0),
  .cos 333 448 ⟨3, by decide⟩ (.shift 958 0),
  .bin 448 564 128 (86:ℤ) [(8, (-9333:ℤ)), (47, (54313:ℤ)), (172, (139046:ℤ)), (469, (100478:ℤ))] (.cap),
  .bin 564 679 128 (96:ℤ) [(12, (-5444:ℤ)), (71, (45229:ℤ)), (259, (123948:ℤ)), (706, (85803:ℤ))] (.cap),
  .bin 679 795 128 (108:ℤ) [(17, (-3309:ℤ)), (99, (37009:ℤ)), (365, (109070:ℤ)), (995, (70380:ℤ))] (.cap),
  .bin 795 852 64 (103:ℤ) [(21, (-3132:ℤ)), (124, (52851:ℤ)), (455, (138808:ℤ)), (1240, (81695:ℤ))] (.cap),
  .bin 852 910 128 (123:ℤ) [(24, (-1612:ℤ)), (142, (32536:ℤ)), (521, (91384:ℤ)), (1421, (51833:ℤ))] (.cap),
  .bin 910 939 64 (116:ℤ) [(26, (-1878:ℤ)), (156, (43875:ℤ)), (573, (121188:ℤ)), (1563, (66772:ℤ))] (.cap),
  .bin 939 968 128 (131:ℤ) [(28, (-1109:ℤ)), (166, (28883:ℤ)), (610, (82185:ℤ)), (1663, (44436:ℤ))] (.cap),
  .bin 968 982 128 (134:ℤ) [(29, (-959:ℤ)), (174, (28032:ℤ)), (638, (79658:ℤ)), (1741, (42120:ℤ))] (.cap),
  .bin 982 997 128 (135:ℤ) [(30, (-907:ℤ)), (179, (26936:ℤ)), (657, (77511:ℤ)), (1791, (41172:ℤ))] (.cap),
  .bin 997 1011 128 (137:ℤ) [(31, (-821:ℤ)), (185, (26282:ℤ)), (677, (75665:ℤ)), (1846, (39770:ℤ))] (.cap),
  .bin 1011 1018 160 (142:ℤ) [(31, (-675:ℤ)), (188, (22832:ℤ)), (690, (66715:ℤ)), (1883, (34583:ℤ))] (.cap),
  .bin 1018 1022 160 (142:ℤ) [(32, (-655:ℤ)), (191, (22587:ℤ)), (699, (65879:ℤ)), (1905, (34435:ℤ))] (.cap),
  .bin 1022 1024 160 (143:ℤ) [(32, (-639:ℤ)), (192, (22585:ℤ)), (703, (65701:ℤ)), (1916, (33889:ℤ))] (.cap),
  .bin 1024 1026 160 (143:ℤ) [(32, (-646:ℤ)), (192, (22339:ℤ)), (705, (65523:ℤ)), (1924, (33850:ℤ))] (.cap)
]

private def rowCerts_22 : List RowCert := [
  .nearCos 109 ⟨8, by decide⟩,
  .cos 109 110 ⟨8, by decide⟩ (.shift 2656 3252),
  .cos 110 111 ⟨8, by decide⟩ (.shift 2652 3227),
  .cos 111 112 ⟨8, by decide⟩ (.shift 2647 3204),
  .cos 112 113 ⟨7, by decide⟩ (.shift 2644 3342),
  .cos 113 114 ⟨7, by decide⟩ (.shift 2640 3319),
  .cos 114 115 ⟨7, by decide⟩ (.shift 2635 3298),
  .cos 115 116 ⟨7, by decide⟩ (.shift 2631 3275),
  .cos 116 117 ⟨7, by decide⟩ (.shift 2626 3253),
  .cos 117 119 ⟨8, by decide⟩ (.shift 2620 3055),
  .cos 119 121 ⟨7, by decide⟩ (.shift 2612 3185),
  .cos 121 123 ⟨7, by decide⟩ (.shift 2602 3139),
  .cos 123 126 ⟨8, by decide⟩ (.shift 2592 2897),
  .cos 126 128 ⟨7, by decide⟩ (.shift 2578 3019),
  .cos 128 130 ⟨7, by decide⟩ (.shift 2568 2969),
  .cos 130 133 ⟨7, by decide⟩ (.shift 2558 2919),
  .cos 133 137 ⟨7, by decide⟩ (.shift 2542 2842),
  .cos 137 144 ⟨8, by decide⟩ (.shift 2520 2496),
  .cos 144 151 ⟨7, by decide⟩ (.shift 2482 2542),
  .cos 151 158 ⟨6, by decide⟩ (.shift 2453 2605),
  .cos 158 165 ⟨5, by decide⟩ (.shift 2424 2549),
  .cos 165 179 ⟨6, by decide⟩ (.shift 2369 2209),
  .cos 179 193 ⟨4, by decide⟩ (.shift 2312 2115),
  .cos 193 221 ⟨5, by decide⟩ (.shift 2194 1487),
  .cos 221 277 ⟨5, by decide⟩ (.shift 1979 398),
  .cos 277 334 ⟨3, by decide⟩ (.shift 1649 0),
  .cos 334 446 ⟨3, by decide⟩ (.shift 1041 0),
  .bin 446 559 128 (85:ℤ) [(8, (-10010:ℤ)), (46, (55458:ℤ)), (169, (137438:ℤ)), (461, (102714:ℤ))] (.shift 459 0),
  .bin 559 671 128 (95:ℤ) [(12, (-5866:ℤ)), (69, (46423:ℤ)), (254, (124938:ℤ)), (693, (86378:ℤ))] (.cap),
  .bin 671 784 128 (107:ℤ) [(16, (-3317:ℤ)), (97, (37891:ℤ)), (355, (110288:ℤ)), (968, (71540:ℤ))] (.cap),
  .bin 784 840 64 (102:ℤ) [(20, (-3233:ℤ)), (121, (54349:ℤ)), (443, (141191:ℤ)), (1207, (83246:ℤ))] (.cap),
  .bin 840 897 128 (122:ℤ) [(23, (-1691:ℤ)), (138, (33485:ℤ)), (506, (93206:ℤ)), (1380, (52851:ℤ))] (.cap),
  .bin 897 925 64 (114:ℤ) [(25, (-1964:ℤ)), (152, (45336:ℤ)), (557, (123882:ℤ)), (1520, (68517:ℤ))] (.cap),
  .bin 925 953 128 (129:ℤ) [(27, (-1194:ℤ)), (161, (29798:ℤ)), (592, (84153:ℤ)), (1614, (45886:ℤ))] (.cap),
  .bin 953 981 128 (133:ℤ) [(29, (-1029:ℤ)), (171, (28277:ℤ)), (628, (80562:ℤ)), (1712, (42939:ℤ))] (.cap),
  .bin 981 995 128 (135:ℤ) [(30, (-895:ℤ)), (179, (27157:ℤ)), (655, (77729:ℤ)), (1787, (41273:ℤ))] (.cap),
  .bin 995 1002 128 (136:ℤ) [(30, (-861:ℤ)), (182, (26423:ℤ)), (669, (76446:ℤ)), (1824, (40341:ℤ))] (.cap),
  .bin 1002 1006 160 (140:ℤ) [(31, (-713:ℤ)), (185, (23341:ℤ)), (677, (67703:ℤ)), (1846, (35755:ℤ))] (.cap),
  .bin 1006 1008 160 (141:ℤ) [(31, (-696:ℤ)), (186, (23342:ℤ)), (681, (67541:ℤ)), (1857, (35195:ℤ))] (.cap),
  .bin 1008 1009 160 (141:ℤ) [(31, (-701:ℤ)), (186, (23112:ℤ)), (682, (67295:ℤ)), (1860, (35220:ℤ))] (.cap),
  .bin 1009 1010 160 (141:ℤ) [(31, (-710:ℤ)), (186, (23027:ℤ)), (684, (67244:ℤ)), (1864, (35117:ℤ))] (.cap)
]

private def rowCerts_23 : List RowCert := [
  .nearCos 121 ⟨7, by decide⟩,
  .cos 121 122 ⟨7, by decide⟩ (.shift 2539 3217),
  .cos 122 123 ⟨7, by decide⟩ (.shift 2534 3194),
  .cos 123 124 ⟨7, by decide⟩ (.shift 2530 3168),
  .cos 124 125 ⟨7, by decide⟩ (.shift 2526 3143),
  .cos 125 126 ⟨7, by decide⟩ (.shift 2521 3118),
  .cos 126 127 ⟨7, by decide⟩ (.shift 2517 3092),
  .cos 127 128 ⟨7, by decide⟩ (.shift 2512 3067),
  .cos 128 129 ⟨7, by decide⟩ (.shift 2508 3040),
  .cos 129 130 ⟨7, by decide⟩ (.shift 2503 3015),
  .cos 130 132 ⟨7, by decide⟩ (.shift 2498 2989),
  .cos 132 134 ⟨7, by decide⟩ (.shift 2489 2935),
  .cos 134 135 ⟨6, by decide⟩ (.shift 2485 3102),
  .cos 135 137 ⟨7, by decide⟩ (.shift 2475 2853),
  .cos 137 139 ⟨6, by decide⟩ (.shift 2471 3028),
  .cos 139 141 ⟨6, by decide⟩ (.shift 2462 2978),
  .cos 141 144 ⟨7, by decide⟩ (.shift 2446 2683),
  .cos 144 148 ⟨7, by decide⟩ (.shift 2431 2595),
  .cos 148 154 ⟨7, by decide⟩ (.shift 2410 2475),
  .cos 154 161 ⟨7, by decide⟩ (.shift 2378 2287),
  .cos 161 168 ⟨6, by decide⟩ (.shift 2347 2373),
  .cos 168 175 ⟨5, by decide⟩ (.shift 2317 2319),
  .cos 175 188 ⟨6, by decide⟩ (.shift 2265 1932),
  .cos 188 202 ⟨4, by decide⟩ (.shift 2215 1875),
  .cos 202 229 ⟨5, by decide⟩ (.shift 2105 1176),
  .cos 229 256 ⟨4, by decide⟩ (.shift 1937 339),
  .cos 256 283 ⟨3, by decide⟩ (.shift 1837 0),
  .cos 283 337 ⟨3, by decide⟩ (.shift 1625 0),
  .cos 337 445 ⟨3, by decide⟩ (.shift 1128 0),
  .cos 445 499 ⟨2, by decide⟩ (.shift 593 0),
  .bin 499 554 64 (66:ℤ) [(8, (-13699:ℤ)), (51, (97922:ℤ)), (186, (184549:ℤ)), (507, (130279:ℤ))] (.cap),
  .bin 554 662 128 (95:ℤ) [(11, (-5698:ℤ)), (68, (47660:ℤ)), (248, (126668:ℤ)), (677, (85965:ℤ))] (.cap),
  .bin 662 771 128 (105:ℤ) [(16, (-3565:ℤ)), (94, (38959:ℤ)), (344, (111262:ℤ)), (939, (73468:ℤ))] (.cap),
  .bin 771 825 64 (100:ℤ) [(19, (-3413:ℤ)), (117, (56079:ℤ)), (428, (143906:ℤ)), (1166, (85261:ℤ))] (.cap),
  .bin 825 879 128 (120:ℤ) [(22, (-1809:ℤ)), (133, (34830:ℤ)), (487, (95520:ℤ)), (1329, (54568:ℤ))] (.cap),
  .bin 879 906 64 (112:ℤ) [(24, (-2136:ℤ)), (146, (47137:ℤ)), (534, (127145:ℤ)), (1457, (71142:ℤ))] (.cap),
  .bin 906 933 128 (127:ℤ) [(26, (-1280:ℤ)), (155, (31143:ℤ)), (567, (86574:ℤ)), (1546, (47763:ℤ))] (.cap),
  .bin 933 960 128 (130:ℤ) [(27, (-1113:ℤ)), (164, (29330:ℤ)), (601, (83039:ℤ)), (1639, (45181:ℤ))] (.cap),
  .bin 960 974 128 (133:ℤ) [(29, (-1022:ℤ)), (171, (28544:ℤ)), (628, (80725:ℤ)), (1712, (42837:ℤ))] (.cap),
  .bin 974 981 128 (134:ℤ) [(29, (-940:ℤ)), (175, (27836:ℤ)), (641, (79181:ℤ)), (1748, (42057:ℤ))] (.cap),
  .bin 981 984 128 (134:ℤ) [(29, (-902:ℤ)), (177, (27389:ℤ)), (647, (78346:ℤ)), (1766, (41929:ℤ))] (.cap),
  .bin 984 986 128 (135:ℤ) [(30, (-903:ℤ)), (178, (27513:ℤ)), (651, (78250:ℤ)), (1777, (41341:ℤ))] (.cap),
  .bin 986 987 128 (135:ℤ) [(30, (-917:ℤ)), (178, (27309:ℤ)), (653, (78021:ℤ)), (1780, (41258:ℤ))] (.cap),
  .bin 987 988 160 (139:ℤ) [(30, (-794:ℤ)), (178, (24293:ℤ)), (654, (69933:ℤ)), (1784, (36608:ℤ))] (.cap)
]

private def rowCerts_24 : List RowCert := [
  .nearCos 134 ⟨7, by decide⟩,
  .cos 134 135 ⟨7, by decide⟩ (.shift 2421 2951),
  .cos 135 136 ⟨7, by decide⟩ (.shift 2417 2922),
  .cos 136 137 ⟨7, by decide⟩ (.shift 2413 2892),
  .cos 137 138 ⟨7, by decide⟩ (.shift 2409 2863),
  .cos 138 139 ⟨7, by decide⟩ (.shift 2404 2834),
  .cos 139 140 ⟨6, by decide⟩ (.shift 2401 3053),
  .cos 140 141 ⟨6, by decide⟩ (.shift 2397 3026),
  .cos 141 142 ⟨6, by decide⟩ (.shift 2392 3001),
  .cos 142 143 ⟨6, by decide⟩ (.shift 2388 2973),
  .cos 143 144 ⟨6, by decide⟩ (.shift 2384 2946),
  .cos 144 145 ⟨6, by decide⟩ (.shift 2379 2919),
  .cos 145 146 ⟨6, by decide⟩ (.shift 2375 2891),
  .cos 146 147 ⟨6, by decide⟩ (.shift 2370 2864),
  .cos 147 148 ⟨6, by decide⟩ (.shift 2365 2837),
  .cos 148 150 ⟨6, by decide⟩ (.shift 2361 2808),
  .cos 150 151 ⟨6, by decide⟩ (.shift 2352 2751),
  .cos 151 153 ⟨6, by decide⟩ (.shift 2347 2722),
  .cos 153 156 ⟨6, by decide⟩ (.shift 2337 2665),
  .cos 156 158 ⟨5, by decide⟩ (.shift 2329 2720),
  .cos 158 160 ⟨5, by decide⟩ (.shift 2320 2663),
  .cos 160 163 ⟨6, by decide⟩ (.shift 2303 2454),
  .cos 163 166 ⟨5, by decide⟩ (.shift 2295 2518),
  .cos 166 169 ⟨5, by decide⟩ (.shift 2280 2428),
  .cos 169 173 ⟨5, by decide⟩ (.shift 2265 2336),
  .cos 173 179 ⟨5, by decide⟩ (.shift 2244 2211),
  .cos 179 186 ⟨5, by decide⟩ (.shift 2212 2017),
  .cos 186 192 ⟨4, by decide⟩ (.shift 2189 1973),
  .cos 192 199 ⟨4, by decide⟩ (.shift 2155 1773),
  .cos 199 212 ⟨5, by decide⟩ (.shift 2099 1305),
  .cos 212 225 ⟨4, by decide⟩ (.shift 2038 1044),
  .cos 225 238 ⟨4, by decide⟩ (.shift 1956 514),
  .cos 238 264 ⟨4, by decide⟩ (.shift 1870 0),
  .cos 264 290 ⟨3, by decide⟩ (.shift 1788 0),
  .cos 290 342 ⟨4, by decide⟩ (.shift 1486 0),
  .cos 342 446 ⟨4, by decide⟩ (.shift 1038 0),
  .cos 446 498 ⟨2, by decide⟩ (.shift 890 0),
  .bin 498 550 64 (66:ℤ) [(8, (-14224:ℤ)), (50, (98534:ℤ)), (184, (186068:ℤ)), (503, (130164:ℤ))] (.cap),
  .bin 550 654 128 (94:ℤ) [(11, (-6145:ℤ)), (66, (48775:ℤ)), (243, (127312:ℤ)), (664, (86808:ℤ))] (.cap),
  .bin 654 758 128 (104:ℤ) [(15, (-3782:ℤ)), (91, (40643:ℤ)), (335, (113371:ℤ)), (913, (73878:ℤ))] (.cap),
  .bin 758 810 64 (98:ℤ) [(19, (-3704:ℤ)), (113, (57961:ℤ)), (413, (146451:ℤ)), (1125, (87418:ℤ))] (.cap),
  .bin 810 862 128 (118:ℤ) [(21, (-1952:ℤ)), (128, (36019:ℤ)), (469, (97711:ℤ)), (1280, (56282:ℤ))] (.cap),
  .bin 862 888 64 (109:ℤ) [(23, (-2373:ℤ)), (140, (49017:ℤ)), (514, (130849:ℤ)), (1402, (73373:ℤ))] (.cap),
  .bin 888 914 128 (125:ℤ) [(25, (-1399:ℤ)), (149, (32539:ℤ)), (545, (89195:ℤ)), (1486, (49417:ℤ))] (.cap),
  .bin 914 940 128 (128:ℤ) [(26, (-1249:ℤ)), (157, (30719:ℤ)), (577, (85896:ℤ)), (1573, (46813:ℤ))] (.cap),
  .bin 940 953 128 (130:ℤ) [(27, (-1106:ℤ)), (164, (29595:ℤ)), (601, (83199:ℤ)), (1639, (45076:ℤ))] (.cap),
  .bin 953 959 128 (131:ℤ) [(28, (-1085:ℤ)), (167, (29114:ℤ)), (614, (82104:ℤ)), (1673, (44121:ℤ))] (.cap),
  .bin 959 962 128 (132:ℤ) [(28, (-1025:ℤ)), (169, (28906:ℤ)), (619, (81450:ℤ)), (1688, (43578:ℤ))] (.cap),
  .bin 962 964 128 (132:ℤ) [(28, (-1013:ℤ)), (170, (28761:ℤ)), (623, (81144:ℤ)), (1698, (43424:ℤ))] (.cap),
  .bin 964 966 128 (132:ℤ) [(28, (-985:ℤ)), (171, (28569:ℤ)), (625, (80738:ℤ)), (1705, (43427:ℤ))] (.cap)
]

private def rowCerts_25 : List RowCert := [
  .nearCos 157 ⟨6, by decide⟩,
  .cos 157 158 ⟨6, by decide⟩ (.shift 2267 2603),
  .cos 158 159 ⟨5, by decide⟩ (.shift 2266 2726),
  .cos 159 160 ⟨5, by decide⟩ (.shift 2262 2696),
  .cos 160 161 ⟨5, by decide⟩ (.shift 2257 2667),
  .cos 161 163 ⟨6, by decide⟩ (.shift 2250 2475),
  .cos 163 164 ⟨5, by decide⟩ (.shift 2244 2575),
  .cos 164 166 ⟨6, by decide⟩ (.shift 2236 2378),
  .cos 166 167 ⟨5, by decide⟩ (.shift 2231 2482),
  .cos 167 169 ⟨6, by decide⟩ (.shift 2223 2278),
  .cos 169 170 ⟨5, by decide⟩ (.shift 2218 2386),
  .cos 170 172 ⟨5, by decide⟩ (.shift 2213 2354),
  .cos 172 175 ⟨6, by decide⟩ (.shift 2200 2107),
  .cos 175 178 ⟨6, by decide⟩ (.shift 2187 2001),
  .cos 178 181 ⟨5, by decide⟩ (.shift 2176 2089),
  .cos 181 184 ⟨5, by decide⟩ (.shift 2162 1985),
  .cos 184 187 ⟨5, by decide⟩ (.shift 2148 1879),
  .cos 187 193 ⟨6, by decide⟩ (.shift 2129 1559),
  .cos 193 199 ⟨5, by decide⟩ (.shift 2103 1551),
  .cos 199 206 ⟨5, by decide⟩ (.shift 2073 1321),
  .cos 206 212 ⟨4, by decide⟩ (.shift 2048 1290),
  .cos 212 218 ⟨4, by decide⟩ (.shift 2017 1055),
  .cos 218 230 ⟨5, by decide⟩ (.shift 1971 536),
  .cos 230 242 ⟨4, by decide⟩ (.shift 1917 298),
  .cos 242 255 ⟨4, by decide⟩ (.shift 1848 0),
  .cos 255 279 ⟨4, by decide⟩ (.shift 1769 0),
  .cos 279 304 ⟨4, by decide⟩ (.shift 1618 0),
  .cos 304 354 ⟨4, by decide⟩ (.shift 1452 0),
  .cos 354 403 ⟨3, by decide⟩ (.shift 1231 0),
  .cos 403 452 ⟨3, by decide⟩ (.shift 900 0),
  .cos 452 501 ⟨3, by decide⟩ (.shift 609 0),
  .bin 501 551 64 (66:ℤ) [(8, (-13605:ℤ)), (51, (98747:ℤ)), (186, (185257:ℤ)), (507, (129483:ℤ))] (.cap),
  .bin 551 649 128 (94:ℤ) [(11, (-6208:ℤ)), (66, (50553:ℤ)), (242, (127531:ℤ)), (659, (86071:ℤ))] (.cap),
  .bin 649 698 64 (84:ℤ) [(14, (-6398:ℤ)), (83, (72259:ℤ)), (304, (165915:ℤ)), (829, (104999:ℤ))] (.cap),
  .bin 698 748 64 (90:ℤ) [(16, (-4950:ℤ)), (96, (65567:ℤ)), (351, (157641:ℤ)), (957, (96832:ℤ))] (.cap),
  .bin 748 797 64 (97:ℤ) [(18, (-3952:ℤ)), (109, (59150:ℤ)), (400, (148867:ℤ)), (1091, (89180:ℤ))] (.cap),
  .bin 797 847 128 (117:ℤ) [(21, (-2113:ℤ)), (124, (37538:ℤ)), (454, (99772:ℤ)), (1237, (57273:ℤ))] (.cap),
  .bin 847 871 64 (107:ℤ) [(23, (-2605:ℤ)), (135, (50817:ℤ)), (495, (133818:ℤ)), (1351, (75713:ℤ))] (.cap),
  .bin 871 896 128 (123:ℤ) [(24, (-1526:ℤ)), (143, (33611:ℤ)), (523, (91509:ℤ)), (1428, (51239:ℤ))] (.cap),
  .bin 896 908 128 (125:ℤ) [(25, (-1397:ℤ)), (149, (32654:ℤ)), (546, (89268:ℤ)), (1490, (49236:ℤ))] (.cap),
  .bin 908 921 128 (127:ℤ) [(25, (-1291:ℤ)), (153, (31848:ℤ)), (561, (87704:ℤ)), (1530, (47728:ℤ))] (.cap),
  .bin 921 933 128 (128:ℤ) [(26, (-1242:ℤ)), (157, (30981:ℤ)), (577, (86042:ℤ)), (1573, (46706:ℤ))] (.cap),
  .bin 933 939 128 (129:ℤ) [(27, (-1200:ℤ)), (160, (30435:ℤ)), (588, (84847:ℤ)), (1604, (45881:ℤ))] (.cap),
  .bin 939 942 128 (130:ℤ) [(27, (-1134:ℤ)), (162, (30237:ℤ)), (593, (84165:ℤ)), (1618, (45311:ℤ))] (.cap),
  .bin 942 944 128 (130:ℤ) [(27, (-1120:ℤ)), (163, (30093:ℤ)), (597, (83859:ℤ)), (1628, (45152:ℤ))] (.cap),
  .bin 944 946 128 (130:ℤ) [(27, (-1099:ℤ)), (164, (29957:ℤ)), (600, (83496:ℤ)), (1635, (45056:ℤ))] (.cap)
]

private def rowCerts_26 : List RowCert := [
  .nearCos 209 ⟨5, by decide⟩,
  .cos 209 211 ⟨4, by decide⟩ (.shift 1997 1194),
  .cos 211 214 ⟨5, by decide⟩ (.shift 1984 847),
  .cos 214 217 ⟨5, by decide⟩ (.shift 1972 716),
  .cos 217 220 ⟨5, by decide⟩ (.shift 1959 585),
  .cos 220 222 ⟨4, by decide⟩ (.shift 1951 737),
  .cos 222 225 ⟨5, by decide⟩ (.shift 1938 360),
  .cos 225 228 ⟨4, by decide⟩ (.shift 1930 521),
  .cos 228 231 ⟨4, by decide⟩ (.shift 1917 388),
  .cos 231 233 ⟨4, by decide⟩ (.shift 1904 254),
  .cos 233 236 ⟨4, by decide⟩ (.shift 1895 163),
  .cos 236 239 ⟨4, by decide⟩ (.shift 1882 26),
  .cos 239 242 ⟨4, by decide⟩ (.shift 1869 0),
  .cos 242 247 ⟨5, by decide⟩ (.shift 1851 0),
  .cos 247 253 ⟨5, by decide⟩ (.shift 1829 0),
  .cos 253 258 ⟨4, by decide⟩ (.shift 1806 0),
  .cos 258 264 ⟨4, by decide⟩ (.shift 1783 0),
  .cos 264 269 ⟨4, by decide⟩ (.shift 1755 0),
  .cos 269 275 ⟨4, by decide⟩ (.shift 1731 0),
  .cos 275 280 ⟨4, by decide⟩ (.shift 1703 0),
  .cos 280 286 ⟨4, by decide⟩ (.shift 1680 0),
  .cos 286 297 ⟨4, by decide⟩ (.shift 1651 0),
  .cos 297 308 ⟨4, by decide⟩ (.shift 1599 0),
  .cos 308 319 ⟨4, by decide⟩ (.shift 1546 0),
  .cos 319 330 ⟨4, by decide⟩ (.shift 1494 0),
  .cos 330 341 ⟨4, by decide⟩ (.shift 1442 0),
  .cos 341 352 ⟨4, by decide⟩ (.shift 1391 0),
  .cos 352 363 ⟨4, by decide⟩ (.shift 1341 0),
  .cos 363 385 ⟨4, by decide⟩ (.shift 1294 0),
  .cos 385 407 ⟨4, by decide⟩ (.shift 1206 0),
  .bin 407 429 64 (52:ℤ) [(5, (-30438:ℤ)), (32, (140029:ℤ)), (117, (185213:ℤ)), (320, (148072:ℤ))] (.shift 836 0),
  .bin 429 473 64 (56:ℤ) [(6, (-24784:ℤ)), (37, (124857:ℤ)), (137, (186427:ℤ)), (372, (143202:ℤ))] (.shift 945 0),
  .bin 473 517 64 (62:ℤ) [(7, (-16919:ℤ)), (45, (108017:ℤ)), (165, (187260:ℤ)), (449, (134411:ℤ))] (.cap),
  .bin 517 562 64 (67:ℤ) [(9, (-13262:ℤ)), (53, (96350:ℤ)), (195, (184141:ℤ)), (532, (127248:ℤ))] (.cap),
  .bin 562 606 64 (73:ℤ) [(10, (-10221:ℤ)), (62, (87317:ℤ)), (229, (179859:ℤ)), (624, (119212:ℤ))] (.cap),
  .bin 606 650 64 (78:ℤ) [(12, (-8106:ℤ)), (72, (79901:ℤ)), (265, (173693:ℤ)), (722, (111752:ℤ))] (.cap),
  .bin 650 694 64 (84:ℤ) [(14, (-6314:ℤ)), (83, (72996:ℤ)), (303, (166648:ℤ)), (827, (104767:ℤ))] (.cap),
  .bin 694 739 64 (90:ℤ) [(16, (-5175:ℤ)), (94, (66601:ℤ)), (344, (158993:ℤ)), (939, (97814:ℤ))] (.cap),
  .bin 739 783 64 (95:ℤ) [(18, (-4226:ℤ)), (106, (61237:ℤ)), (389, (151293:ℤ)), (1060, (90611:ℤ))] (.cap),
  .bin 783 827 128 (115:ℤ) [(20, (-2252:ℤ)), (119, (39063:ℤ)), (435, (102143:ℤ)), (1187, (59041:ℤ))] (.cap),
  .bin 827 849 64 (105:ℤ) [(21, (-2752:ℤ)), (129, (53100:ℤ)), (471, (137742:ℤ)), (1286, (78736:ℤ))] (.cap),
  .bin 849 871 128 (121:ℤ) [(23, (-1776:ℤ)), (135, (35724:ℤ)), (497, (95194:ℤ)), (1354, (52911:ℤ))] (.cap),
  .bin 871 882 64 (110:ℤ) [(23, (-2281:ℤ)), (141, (49168:ℤ)), (515, (130447:ℤ)), (1405, (73235:ℤ))] (.cap),
  .bin 882 893 128 (124:ℤ) [(24, (-1494:ℤ)), (144, (33741:ℤ)), (528, (91368:ℤ)), (1441, (50330:ℤ))] (.cap),
  .bin 893 904 128 (125:ℤ) [(25, (-1406:ℤ)), (148, (32952:ℤ)), (541, (89685:ℤ)), (1477, (49474:ℤ))] (.cap),
  .bin 904 910 96 (121:ℤ) [(25, (-1585:ℤ)), (151, (37722:ℤ)), (552, (102161:ℤ)), (1506, (56132:ℤ))] (.cap),
  .bin 910 913 96 (121:ℤ) [(25, (-1570:ℤ)), (152, (37123:ℤ)), (557, (101392:ℤ)), (1520, (55832:ℤ))] (.cap),
  .bin 913 914 96 (121:ℤ) [(25, (-1541:ℤ)), (153, (37012:ℤ)), (560, (100953:ℤ)), (1526, (55668:ℤ))] (.cap),
  .bin 914 916 96 (122:ℤ) [(26, (-1588:ℤ)), (153, (37092:ℤ)), (562, (101113:ℤ)), (1533, (55133:ℤ))] (.cap)
]

private def rowCerts_27 : List RowCert := [
  .nearCos 369 ⟨4, by decide⟩,
  .cos 369 377 ⟨4, by decide⟩ (.shift 1488 0),
  .cos 377 381 ⟨4, by decide⟩ (.shift 1469 0),
  .cos 381 385 ⟨4, by decide⟩ (.shift 1460 0),
  .bin 385 393 64 (49:ℤ) [(5, (-42188:ℤ)), (28, (164525:ℤ)), (102, (177181:ℤ)), (277, (153754:ℤ))] (.shift 1393 0),
  .bin 393 401 64 (50:ℤ) [(5, (-38192:ℤ)), (29, (156272:ℤ)), (106, (180950:ℤ)), (289, (151509:ℤ))] (.quad),
  .bin 401 417 64 (51:ℤ) [(5, (-32724:ℤ)), (31, (146277:ℤ)), (112, (182588:ℤ)), (306, (150088:ℤ))] (.shift 1220 0),
  .bin 417 434 64 (53:ℤ) [(6, (-30322:ℤ)), (33, (138167:ℤ)), (121, (185488:ℤ)), (331, (146812:ℤ))] (.quad),
  .bin 434 466 64 (56:ℤ) [(6, (-23881:ℤ)), (37, (124780:ℤ)), (136, (187791:ℤ)), (371, (142088:ℤ))] (.shift 922 0),
  .bin 466 499 64 (60:ℤ) [(7, (-18236:ℤ)), (43, (112743:ℤ)), (156, (186652:ℤ)), (425, (136951:ℤ))] (.cap),
  .bin 499 531 64 (64:ℤ) [(8, (-14347:ℤ)), (49, (102973:ℤ)), (178, (186639:ℤ)), (486, (130228:ℤ))] (.cap),
  .bin 531 564 64 (68:ℤ) [(9, (-12094:ℤ)), (55, (95430:ℤ)), (201, (183599:ℤ)), (548, (125015:ℤ))] (.cap),
  .bin 564 629 64 (75:ℤ) [(11, (-9574:ℤ)), (65, (82447:ℤ)), (238, (176605:ℤ)), (650, (119245:ℤ))] (.shift 258 0),
  .bin 629 694 64 (83:ℤ) [(13, (-6721:ℤ)), (80, (72068:ℤ)), (293, (167135:ℤ)), (800, (107984:ℤ))] (.shift 199 0),
  .bin 694 726 64 (89:ℤ) [(15, (-5283:ℤ)), (92, (68165:ℤ)), (338, (161139:ℤ)), (923, (98197:ℤ))] (.cap),
  .bin 726 759 64 (93:ℤ) [(17, (-4554:ℤ)), (101, (64125:ℤ)), (370, (154826:ℤ)), (1008, (93235:ℤ))] (.cap),
  .bin 759 791 64 (97:ℤ) [(18, (-3823:ℤ)), (110, (59970:ℤ)), (403, (149362:ℤ)), (1100, (88142:ℤ))] (.cap),
  .bin 791 824 128 (115:ℤ) [(20, (-2265:ℤ)), (119, (39091:ℤ)), (437, (101889:ℤ)), (1192, (58846:ℤ))] (.cap),
  .bin 824 840 64 (104:ℤ) [(21, (-2897:ℤ)), (127, (54052:ℤ)), (465, (139099:ℤ)), (1268, (79364:ℤ))] (.cap),
  .bin 840 857 128 (119:ℤ) [(22, (-1803:ℤ)), (132, (36362:ℤ)), (483, (96276:ℤ)), (1317, (54660:ℤ))] (.cap),
  .bin 857 865 64 (108:ℤ) [(23, (-2549:ℤ)), (136, (51090:ℤ)), (498, (133625:ℤ)), (1357, (75223:ℤ))] (.cap),
  .bin 865 873 80 (113:ℤ) [(23, (-2194:ℤ)), (138, (44758:ℤ)), (507, (118467:ℤ)), (1383, (66160:ℤ))] (.cap),
  .bin 873 881 96 (117:ℤ) [(23, (-1841:ℤ)), (141, (40019:ℤ)), (516, (106792:ℤ)), (1408, (59665:ℤ))] (.cap),
  .bin 881 885 96 (118:ℤ) [(24, (-1806:ℤ)), (143, (39650:ℤ)), (523, (105907:ℤ)), (1428, (58868:ℤ))] (.cap),
  .bin 885 887 96 (118:ℤ) [(24, (-1784:ℤ)), (144, (39381:ℤ)), (527, (105362:ℤ)), (1437, (58628:ℤ))] (.cap),
  .bin 887 888 96 (118:ℤ) [(24, (-1791:ℤ)), (144, (39046:ℤ)), (528, (105092:ℤ)), (1441, (58569:ℤ))] (.cap),
  .bin 888 890 96 (119:ℤ) [(24, (-1749:ℤ)), (145, (39296:ℤ)), (531, (105056:ℤ)), (1447, (57955:ℤ))] (.cap)
]

private def rowCerts_28 : List RowCert := [
  .nearCos 382 ⟨4, by decide⟩,
  .bin 382 385 64 (48:ℤ) [(4, (-41282:ℤ)), (27, (162855:ℤ)), (98, (177986:ℤ)), (269, (155446:ℤ))] (.quad),
  .bin 385 389 64 (48:ℤ) [(5, (-46198:ℤ)), (27, (168616:ℤ)), (101, (177424:ℤ)), (274, (154138:ℤ))] (.quad),
  .bin 389 397 64 (49:ℤ) [(5, (-41894:ℤ)), (28, (161333:ℤ)), (104, (179979:ℤ)), (283, (152494:ℤ))] (.quad),
  .bin 397 412 64 (51:ℤ) [(5, (-36138:ℤ)), (30, (151870:ℤ)), (110, (180951:ℤ)), (299, (150966:ℤ))] (.quad),
  .bin 412 427 64 (52:ℤ) [(5, (-31348:ℤ)), (32, (141764:ℤ)), (118, (183621:ℤ)), (321, (148294:ℤ))] (.quad),
  .bin 427 442 64 (54:ℤ) [(6, (-28396:ℤ)), (34, (133171:ℤ)), (126, (187156:ℤ)), (345, (144985:ℤ))] (.quad),
  .bin 442 472 64 (57:ℤ) [(6, (-22613:ℤ)), (38, (121830:ℤ)), (140, (187984:ℤ)), (382, (141038:ℤ))] (.quad),
  .bin 472 503 64 (61:ℤ) [(7, (-18465:ℤ)), (43, (111073:ℤ)), (159, (187911:ℤ)), (434, (135752:ℤ))] (.quad),
  .bin 503 533 64 (65:ℤ) [(8, (-14676:ℤ)), (49, (102616:ℤ)), (180, (186675:ℤ)), (491, (129781:ℤ))] (.cap),
  .bin 533 564 64 (69:ℤ) [(9, (-12262:ℤ)), (55, (95642:ℤ)), (202, (183695:ℤ)), (550, (124592:ℤ))] (.cap),
  .bin 564 625 64 (74:ℤ) [(11, (-9517:ℤ)), (65, (83719:ℤ)), (237, (176661:ℤ)), (646, (119064:ℤ))] (.shift 676 0),
  .bin 625 655 64 (80:ℤ) [(12, (-7328:ℤ)), (75, (78625:ℤ)), (275, (172476:ℤ)), (750, (109219:ℤ))] (.cap),
  .bin 655 685 64 (84:ℤ) [(14, (-6517:ℤ)), (82, (74116:ℤ)), (301, (167809:ℤ)), (822, (104499:ℤ))] (.cap),
  .bin 685 715 64 (88:ℤ) [(15, (-5491:ℤ)), (90, (69995:ℤ)), (329, (162525:ℤ)), (897, (99697:ℤ))] (.cap),
  .bin 715 746 64 (91:ℤ) [(16, (-4681:ℤ)), (98, (65656:ℤ)), (358, (156977:ℤ)), (976, (95058:ℤ))] (.cap),
  .bin 746 776 64 (95:ℤ) [(18, (-4209:ℤ)), (106, (62032:ℤ)), (389, (151875:ℤ)), (1060, (90191:ℤ))] (.cap),
  .bin 776 791 64 (98:ℤ) [(19, (-3807:ℤ)), (112, (59609:ℤ)), (412, (148127:ℤ)), (1123, (86530:ℤ))] (.cap),
  .bin 791 807 64 (100:ℤ) [(19, (-3398:ℤ)), (117, (57813:ℤ)), (429, (145331:ℤ)), (1169, (84146:ℤ))] (.cap),
  .bin 807 822 64 (102:ℤ) [(20, (-3233:ℤ)), (121, (55832:ℤ)), (445, (142375:ℤ)), (1213, (81997:ℤ))] (.cap),
  .bin 822 829 64 (103:ℤ) [(21, (-2999:ℤ)), (125, (54838:ℤ)), (457, (140083:ℤ)), (1246, (80472:ℤ))] (.cap),
  .bin 829 837 64 (104:ℤ) [(21, (-2912:ℤ)), (127, (54005:ℤ)), (466, (139134:ℤ)), (1271, (79140:ℤ))] (.cap),
  .bin 837 844 64 (105:ℤ) [(22, (-2884:ℤ)), (129, (53145:ℤ)), (474, (137507:ℤ)), (1292, (78174:ℤ))] (.cap),
  .bin 844 852 80 (110:ℤ) [(22, (-2386:ℤ)), (132, (46821:ℤ)), (483, (121770:ℤ)), (1317, (68966:ℤ))] (.cap),
  .bin 852 856 80 (111:ℤ) [(22, (-2289:ℤ)), (134, (46323:ℤ)), (490, (120754:ℤ)), (1335, (68139:ℤ))] (.cap),
  .bin 856 860 80 (112:ℤ) [(22, (-2235:ℤ)), (135, (45869:ℤ)), (494, (120242:ℤ)), (1348, (67518:ℤ))] (.cap),
  .bin 860 864 96 (115:ℤ) [(23, (-2053:ℤ)), (136, (41367:ℤ)), (499, (109164:ℤ)), (1361, (61353:ℤ))] (.cap),
  .bin 864 866 96 (116:ℤ) [(23, (-1994:ℤ)), (137, (41194:ℤ)), (502, (108789:ℤ)), (1370, (60832:ℤ))] (.cap),
  .bin 866 867 96 (116:ℤ) [(23, (-2028:ℤ)), (137, (40976:ℤ)), (504, (108523:ℤ)), (1373, (60674:ℤ))] (.cap),
  .bin 867 868 96 (116:ℤ) [(23, (-1956:ℤ)), (138, (40922:ℤ)), (505, (108124:ℤ)), (1376, (60714:ℤ))] (.cap)
]

private def rowCerts (j : Fin 29) : List RowCert :=
  match j.val with
  | 0 => rowCerts_0
  | 1 => rowCerts_1
  | 2 => rowCerts_2
  | 3 => rowCerts_3
  | 4 => rowCerts_4
  | 5 => rowCerts_5
  | 6 => rowCerts_6
  | 7 => rowCerts_7
  | 8 => rowCerts_8
  | 9 => rowCerts_9
  | 10 => rowCerts_10
  | 11 => rowCerts_11
  | 12 => rowCerts_12
  | 13 => rowCerts_13
  | 14 => rowCerts_14
  | 15 => rowCerts_15
  | 16 => rowCerts_16
  | 17 => rowCerts_17
  | 18 => rowCerts_18
  | 19 => rowCerts_19
  | 20 => rowCerts_20
  | 21 => rowCerts_21
  | 22 => rowCerts_22
  | 23 => rowCerts_23
  | 24 => rowCerts_24
  | 25 => rowCerts_25
  | 26 => rowCerts_26
  | 27 => rowCerts_27
  | _ => rowCerts_28

private theorem checkMinorantRow_0 :
    let s := rowSpecs ⟨0, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_0 = true := by
  decide +kernel

private theorem checkMinorantRow_1 :
    let s := rowSpecs ⟨1, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_1 = true := by
  decide +kernel

private theorem checkMinorantRow_2 :
    let s := rowSpecs ⟨2, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_2 = true := by
  decide +kernel

private theorem checkMinorantRow_3 :
    let s := rowSpecs ⟨3, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_3 = true := by
  decide +kernel

private theorem checkMinorantRow_4 :
    let s := rowSpecs ⟨4, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_4 = true := by
  decide +kernel

private theorem checkMinorantRow_5 :
    let s := rowSpecs ⟨5, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_5 = true := by
  decide +kernel

private theorem checkMinorantRow_6 :
    let s := rowSpecs ⟨6, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_6 = true := by
  decide +kernel

private theorem checkMinorantRow_7 :
    let s := rowSpecs ⟨7, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_7 = true := by
  decide +kernel

private theorem checkMinorantRow_8 :
    let s := rowSpecs ⟨8, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_8 = true := by
  decide +kernel

private theorem checkMinorantRow_9 :
    let s := rowSpecs ⟨9, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_9 = true := by
  decide +kernel

private theorem checkMinorantRow_10 :
    let s := rowSpecs ⟨10, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_10 = true := by
  decide +kernel

private theorem checkMinorantRow_11 :
    let s := rowSpecs ⟨11, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_11 = true := by
  decide +kernel

private theorem checkMinorantRow_12 :
    let s := rowSpecs ⟨12, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_12 = true := by
  decide +kernel

private theorem checkMinorantRow_13 :
    let s := rowSpecs ⟨13, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_13 = true := by
  decide +kernel

private theorem checkMinorantRow_14 :
    let s := rowSpecs ⟨14, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_14 = true := by
  decide +kernel

private theorem checkMinorantRow_15 :
    let s := rowSpecs ⟨15, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_15 = true := by
  decide +kernel

private theorem checkMinorantRow_16 :
    let s := rowSpecs ⟨16, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_16 = true := by
  decide +kernel

private theorem checkMinorantRow_17 :
    let s := rowSpecs ⟨17, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_17 = true := by
  decide +kernel

private theorem checkMinorantRow_18 :
    let s := rowSpecs ⟨18, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_18 = true := by
  decide +kernel

private theorem checkMinorantRow_19 :
    let s := rowSpecs ⟨19, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_19 = true := by
  decide +kernel

private theorem checkMinorantRow_20 :
    let s := rowSpecs ⟨20, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_20 = true := by
  decide +kernel

private theorem checkMinorantRow_21 :
    let s := rowSpecs ⟨21, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_21 = true := by
  decide +kernel

private theorem checkMinorantRow_22 :
    let s := rowSpecs ⟨22, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_22 = true := by
  decide +kernel

private theorem checkMinorantRow_23 :
    let s := rowSpecs ⟨23, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_23 = true := by
  decide +kernel

private theorem checkMinorantRow_24 :
    let s := rowSpecs ⟨24, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_24 = true := by
  decide +kernel

private theorem checkMinorantRow_25 :
    let s := rowSpecs ⟨25, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_25 = true := by
  decide +kernel

private theorem checkMinorantRow_26 :
    let s := rowSpecs ⟨26, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_26 = true := by
  decide +kernel

private theorem checkMinorantRow_27 :
    let s := rowSpecs ⟨27, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_27 = true := by
  decide +kernel

private theorem checkMinorantRow_28 :
    let s := rowSpecs ⟨28, by decide⟩
    checkCertList s 0 (2 * s.reach128) rowCerts_28 = true := by
  decide +kernel

private theorem checkMinorantRow_true (j : Fin 29) :
    let s := rowSpecs j
    checkCertList s 0 (2 * s.reach128) (rowCerts j) = true := by
  fin_cases j
  · exact checkMinorantRow_0
  · exact checkMinorantRow_1
  · exact checkMinorantRow_2
  · exact checkMinorantRow_3
  · exact checkMinorantRow_4
  · exact checkMinorantRow_5
  · exact checkMinorantRow_6
  · exact checkMinorantRow_7
  · exact checkMinorantRow_8
  · exact checkMinorantRow_9
  · exact checkMinorantRow_10
  · exact checkMinorantRow_11
  · exact checkMinorantRow_12
  · exact checkMinorantRow_13
  · exact checkMinorantRow_14
  · exact checkMinorantRow_15
  · exact checkMinorantRow_16
  · exact checkMinorantRow_17
  · exact checkMinorantRow_18
  · exact checkMinorantRow_19
  · exact checkMinorantRow_20
  · exact checkMinorantRow_21
  · exact checkMinorantRow_22
  · exact checkMinorantRow_23
  · exact checkMinorantRow_24
  · exact checkMinorantRow_25
  · exact checkMinorantRow_26
  · exact checkMinorantRow_27
  · exact checkMinorantRow_28

/-! ### Section 6: Main exported theorems (`rows_valid` and `cover_valid`) -/

private theorem rowSpec_bounds (j : Fin 29) :
    let s := rowSpecs j
    s.loM ≤ s.hiM ∧ 0 < s.qU ∧ 25 * s.qU < 1000000 ∧ 0 < s.brU ∧ 25 * s.brU < 1000000 ∧ 0 < 2 * s.reach128 := by
  fin_cases j <;> decide

set_option maxHeartbeats 1200000 in
theorem rows_valid : ∀ j : Fin 29, (D.row j).Valid := by
  intro j
  have hsb := rowSpec_bounds j
  dsimp only at hsb
  refine
    { lo := by fin_cases j <;> norm_num [D, rowTariff, rowSpecs]
      hi := by fin_cases j <;> norm_num [D, rowTariff, rowSpecs]
      lt := by fin_cases j <;> norm_num [D, rowTariff, rowSpecs]
      positive := by fin_cases j <;> norm_num [D, rowTariff, rowSpecs]
      cap := by fin_cases j <;> norm_num [D, rowTariff, rowSpecs]
      range := by fin_cases j <;> norm_num [D, rowTariff, rowSpecs]
      start := by fin_cases j <;> norm_num [D, rowTariff, rowSpecs, Tariff.radius]
      slope := by fin_cases j <;> norm_num [D, rowTariff, rowSpecs, Tariff.radius]
      minorant := ?_
      strong := ?_
      branch_pos := by fin_cases j <;> norm_num [D, rowTariff, rowSpecs] }
  · intro h hh d hd y _
    have hck := checkMinorantRow_true j
    dsimp only at hck
    have hd' : d ∈ Icc ((0 : ℕ) / 256 : ℝ) (((2 * (rowSpecs j).reach128 : ℕ) : ℝ) / 256) := by
      refine ⟨by simpa using hd.1, ?_⟩
      have heq : (((2 * (rowSpecs j).reach128 : ℕ) : ℝ) / 256) = (D.row j).reach := by
        simp only [D, rowTariff]; push_cast; ring
      rw [heq]; exact hd.2
    exact checkCertList_sound hsb.1 hsb.2.1 hsb.2.2.1 (rowCerts j) 0 (2 * (rowSpecs j).reach128)
      hsb.2.2.2.2.2 hck hh hd'
  · intro h hh d hd y _
    have hall := List.all_eq_true.mp checkAllStrong_true j (List.mem_finRange j)
    unfold checkStrongRow at hall
    simp only [Bool.and_eq_true] at hall
    rcases hall with ⟨⟨h1, h2⟩, h3⟩
    set ci := strongCertIdx j
    set s := rowSpecs j
    have hkd := crestKDen_pos ci
    have hcd := crestLBDen_pos ci
    have hlt : (s.hiM : ℝ) / 1000 < crestLB ci := by
      simpa [crestLB] using ratLt_sound (by norm_num) hcd h1
    have hpi : crestK ci * (56 / 100 : ℝ) ≤ π := by
      have hr := ratLe_sound (by positivity : 0 < crestKDen ci * 100) (by norm_num) h2
      have hEq : (((crestKNum ci * 56 : ℕ) : ℤ) : ℝ) / ((crestKDen ci * 100 : ℕ) : ℝ) =
          crestK ci * (56 / 100 : ℝ) := by unfold crestK; push_cast; ring
      rw [hEq] at hr
      linarith [Real.pi_gt_d6]
    have hbr0 : (0 : ℝ) < (s.brU : ℝ) / 1000000 := by
      have h : (0 : ℝ) < s.brU := by exact_mod_cast hsb.2.2.2.1
      positivity
    have hbr1 : (s.brU : ℝ) / 1000000 < 1 / 25 := by
      have h : (25 * s.brU : ℝ) < 1000000 := by exact_mod_cast hsb.2.2.2.2.1
      linarith
    have hd_pos1 : 0 < 1000000 - 25 * s.brU := by omega
    have hqden : 0 < crestKDen ci * 100 := by positivity
    have hfd : 0 < omcSqDen (crestKDen ci * 100) := by unfold omcSqDen; positivity
    have hden2 : 0 < crestLBDen ci * 1000 * (crestKDen ci * crestKDen ci) * omcSqDen (crestKDen ci * 100) := by
      positivity
    have hineq_r := ratLe_sound hd_pos1 hden2 h3
    have hlhs : ((s.brU : ℤ) : ℝ) / ((1000000 - 25 * s.brU : ℕ) : ℝ) =
        ((s.brU : ℝ) / 1000000) / (1 - 25 * ((s.brU : ℝ) / 1000000)) := by
      rw [Nat.cast_sub (by omega)]; push_cast; field_simp
    have hrhs : ((((crestLBNum ci : ℤ) * 1000 - (s.hiM : ℤ) * (crestLBDen ci : ℤ)) *
        ((crestKNum ci * crestKNum ci : ℕ) : ℤ) * omcSqNum (crestKNum ci * 56) (crestKDen ci * 100) : ℤ) : ℝ) /
        ((crestLBDen ci * 1000 * (crestKDen ci * crestKDen ci) * omcSqDen (crestKDen ci * 100) : ℕ) : ℝ) =
        (crestLB ci - (s.hiM : ℝ) / 1000) * (crestK ci) ^ 2 *
          (1 / 2 - (crestK ci * (56 / 100 : ℝ)) ^ 2 / 24 +
            (crestK ci * (56 / 100 : ℝ)) ^ 4 / 720 -
            (crestK ci * (56 / 100 : ℝ)) ^ 6 / 40320) := by
      have hom := omcSq_eq (crestKNum ci * 56) (crestKDen ci * 100) hqden
      have hx : ((crestKNum ci * 56 : ℕ) : ℝ) / ((crestKDen ci * 100 : ℕ) : ℝ) =
          crestK ci * (56 / 100 : ℝ) := by unfold crestK; push_cast; ring
      rw [hx] at hom
      rw [hom]
      unfold crestLB crestK
      have hcdr : (0 : ℝ) < crestLBDen ci := by exact_mod_cast hcd
      have hkdr : (0 : ℝ) < crestKDen ci := by exact_mod_cast hkd
      have hfdr : (0 : ℝ) < omcSqDen (crestKDen ci * 100) := by exact_mod_cast hfd
      push_cast; field_simp
    rw [hlhs, hrhs] at hineq_r
    have hd56 : d ≤ (56 / 100 : ℝ) := by linarith [hd.2]
    exact offer_of_near_cos hh.2 hbr0 hbr1 hd.1 hd56 (crestK_gt_one ci) hpi (crestLB_le ci) hlt hineq_r y

set_option maxHeartbeats 1200000 in
theorem cover_valid : ∀ h ∈ Icc (0 : ℝ) 0.305, ∃ j : Fin 29, h ∈ Icc (D.row j).lo (D.row j).hi := by
  intro h hh
  have hlo0 : (0 : ℝ) ≤ h := hh.1
  have hhi0 : h ≤ 305 / 1000 := by linarith [hh.2]
  rcases le_or_gt h (5 / 1000 : ℝ) with h0 | h0
  · exact ⟨⟨0, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [hlo0], by linarith [h0]⟩⟩
  rcases le_or_gt h (10 / 1000 : ℝ) with h1 | h1
  · exact ⟨⟨1, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h0], by linarith [h1]⟩⟩
  rcases le_or_gt h (15 / 1000 : ℝ) with h2 | h2
  · exact ⟨⟨2, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h1], by linarith [h2]⟩⟩
  rcases le_or_gt h (20 / 1000 : ℝ) with h3 | h3
  · exact ⟨⟨3, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h2], by linarith [h3]⟩⟩
  rcases le_or_gt h (25 / 1000 : ℝ) with h4 | h4
  · exact ⟨⟨4, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h3], by linarith [h4]⟩⟩
  rcases le_or_gt h (30 / 1000 : ℝ) with h5 | h5
  · exact ⟨⟨5, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h4], by linarith [h5]⟩⟩
  rcases le_or_gt h (35 / 1000 : ℝ) with h6 | h6
  · exact ⟨⟨6, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h5], by linarith [h6]⟩⟩
  rcases le_or_gt h (40 / 1000 : ℝ) with h7 | h7
  · exact ⟨⟨7, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h6], by linarith [h7]⟩⟩
  rcases le_or_gt h (45 / 1000 : ℝ) with h8 | h8
  · exact ⟨⟨8, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h7], by linarith [h8]⟩⟩
  rcases le_or_gt h (50 / 1000 : ℝ) with h9 | h9
  · exact ⟨⟨9, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h8], by linarith [h9]⟩⟩
  rcases le_or_gt h (55 / 1000 : ℝ) with h10 | h10
  · exact ⟨⟨10, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h9], by linarith [h10]⟩⟩
  rcases le_or_gt h (60 / 1000 : ℝ) with h11 | h11
  · exact ⟨⟨11, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h10], by linarith [h11]⟩⟩
  rcases le_or_gt h (65 / 1000 : ℝ) with h12 | h12
  · exact ⟨⟨12, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h11], by linarith [h12]⟩⟩
  rcases le_or_gt h (70 / 1000 : ℝ) with h13 | h13
  · exact ⟨⟨13, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h12], by linarith [h13]⟩⟩
  rcases le_or_gt h (80 / 1000 : ℝ) with h14 | h14
  · exact ⟨⟨14, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h13], by linarith [h14]⟩⟩
  rcases le_or_gt h (90 / 1000 : ℝ) with h15 | h15
  · exact ⟨⟨15, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h14], by linarith [h15]⟩⟩
  rcases le_or_gt h (100 / 1000 : ℝ) with h16 | h16
  · exact ⟨⟨16, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h15], by linarith [h16]⟩⟩
  rcases le_or_gt h (110 / 1000 : ℝ) with h17 | h17
  · exact ⟨⟨17, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h16], by linarith [h17]⟩⟩
  rcases le_or_gt h (120 / 1000 : ℝ) with h18 | h18
  · exact ⟨⟨18, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h17], by linarith [h18]⟩⟩
  rcases le_or_gt h (130 / 1000 : ℝ) with h19 | h19
  · exact ⟨⟨19, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h18], by linarith [h19]⟩⟩
  rcases le_or_gt h (140 / 1000 : ℝ) with h20 | h20
  · exact ⟨⟨20, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h19], by linarith [h20]⟩⟩
  rcases le_or_gt h (145 / 1000 : ℝ) with h21 | h21
  · exact ⟨⟨21, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h20], by linarith [h21]⟩⟩
  rcases le_or_gt h (160 / 1000 : ℝ) with h22 | h22
  · exact ⟨⟨22, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h21], by linarith [h22]⟩⟩
  rcases le_or_gt h (180 / 1000 : ℝ) with h23 | h23
  · exact ⟨⟨23, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h22], by linarith [h23]⟩⟩
  rcases le_or_gt h (200 / 1000 : ℝ) with h24 | h24
  · exact ⟨⟨24, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h23], by linarith [h24]⟩⟩
  rcases le_or_gt h (220 / 1000 : ℝ) with h25 | h25
  · exact ⟨⟨25, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h24], by linarith [h25]⟩⟩
  rcases le_or_gt h (250 / 1000 : ℝ) with h26 | h26
  · exact ⟨⟨26, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h25], by linarith [h26]⟩⟩
  rcases le_or_gt h (280 / 1000 : ℝ) with h27 | h27
  · exact ⟨⟨27, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h26], by linarith [h27]⟩⟩
  exact ⟨⟨28, by decide⟩, by norm_num [D, rowTariff, rowSpecs]; exact ⟨by linarith [h27], by linarith [hhi0]⟩⟩

end Witsenhausen.Anchor.Discharge.CenterTable
