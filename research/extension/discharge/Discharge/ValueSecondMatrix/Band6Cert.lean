import Discharge.ValueSecondMatrix.Outer
import Discharge.ValueSecondMatrix.Certificates
import Discharge.ValueFirstMatrix.Band6Cert

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Band6Cert

open Witsenhausen.Anchor Witsenhausen.Anchor.Frozen Witsenhausen.Anchor.Discharge
open CalLinksKernel CalLinksBands ValueSecondSheetR ValueSecondPrice
open ValueFirstMatrix.NatKernel ValueFirstMatrix.Analytic
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Certificates
    (derivRawL hornerAbsUp decay_exp_bounds)
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsCore (isPosIv)
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Data (OuterBlock OuterPart)
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Band6Cert
    (rLoRat rHiRat tail_bounds_rat)
open private rLoRat_pos rHiRat_pos ediv_le_div_real div_le_ediv_ceil_real
    sc64_real_eq scale_le_155_b6 from Discharge.ValueFirstMatrix.Band6Cert
open ValueSecondMatrix.MomentsCore ValueSecondMatrix.Geometry ValueSecondMatrix.Certificates

set_option maxHeartbeats 3000000
set_option maxRecDepth 2500

def mulZ192 (z192 : ℤ) (iv : ℤ × ℤ) : ℤ × ℤ :=
  let (lo, hi) := iv
  if z192 ≥ 0 then
    ((z192 * lo) / SC192Z, (z192 * hi + SC192Z - 1) / SC192Z)
  else
    ((z192 * hi) / SC192Z, (z192 * lo + SC192Z - 1) / SC192Z)

/-- 192-bit exact integer interval Horner evaluation of `evalRawL cs (z192 / 2^192)`. -/
def horner192 (z192 : ℤ) : List ℤ → ℤ × ℤ
  | [] => (0, 0)
  | c :: cs => let (lo, hi) := mulZ192 z192 (horner192 z192 cs); (c + lo, c + hi)

theorem horner192_sound (z192 : ℤ) (cs : List ℤ) :
    ((horner192 z192 cs).1 : ℝ) ≤ evalRawL cs ((z192 : ℝ) / (SC192 : ℝ)) ∧
    evalRawL cs ((z192 : ℝ) / (SC192 : ℝ)) ≤ ((horner192 z192 cs).2 : ℝ) := by
  have hd : (0 : ℤ) < SC192Z := by unfold SC192Z SC192; norm_num
  have hSCeq : (SC192Z : ℝ) = (SC192 : ℝ) := by unfold SC192Z; norm_cast
  have hSCpos : (0 : ℝ) < (SC192 : ℝ) := by unfold SC192; norm_num
  induction cs with
  | nil => simp [horner192, evalRawL]
  | cons c cs ih =>
    simp only [horner192, evalRawL, mulZ192]
    set lo := (horner192 z192 cs).1
    set hi := (horner192 z192 cs).2
    split_ifs with hz
    · have hzR : (0 : ℝ) ≤ (z192 : ℝ) := by exact_mod_cast hz
      have h1 : (((z192 * lo) / SC192Z : ℤ) : ℝ) ≤ ((z192 : ℝ) / (SC192 : ℝ)) * (lo : ℝ) := by
        have := ediv_le_div_real (z192 * lo) SC192Z hd
        rw [hSCeq, Int.cast_mul, mul_div_right_comm] at this; exact this
      have h2 : ((z192 : ℝ) / (SC192 : ℝ)) * (hi : ℝ) ≤ (((z192 * hi + SC192Z - 1) / SC192Z : ℤ) : ℝ) := by
        have := div_le_ediv_ceil_real (z192 * hi) SC192Z hd
        rw [hSCeq, Int.cast_mul, mul_div_right_comm] at this; exact this
      have hm1 : ((z192 : ℝ) / (SC192 : ℝ)) * (lo : ℝ) ≤ ((z192 : ℝ) / (SC192 : ℝ)) * evalRawL cs ((z192 : ℝ) / (SC192 : ℝ)) :=
        mul_le_mul_of_nonneg_left ih.1 (div_nonneg hzR hSCpos.le)
      have hm2 : ((z192 : ℝ) / (SC192 : ℝ)) * evalRawL cs ((z192 : ℝ) / (SC192 : ℝ)) ≤ ((z192 : ℝ) / (SC192 : ℝ)) * (hi : ℝ) :=
        mul_le_mul_of_nonneg_left ih.2 (div_nonneg hzR hSCpos.le)
      constructor <;> (push_cast; linarith)
    · have hzR : (z192 : ℝ) ≤ 0 := by
        have : z192 ≤ 0 := by omega
        exact_mod_cast this
      have h1 : (((z192 * hi) / SC192Z : ℤ) : ℝ) ≤ ((z192 : ℝ) / (SC192 : ℝ)) * (hi : ℝ) := by
        have := ediv_le_div_real (z192 * hi) SC192Z hd
        rw [hSCeq, Int.cast_mul, mul_div_right_comm] at this; exact this
      have h2 : ((z192 : ℝ) / (SC192 : ℝ)) * (lo : ℝ) ≤ (((z192 * lo + SC192Z - 1) / SC192Z : ℤ) : ℝ) := by
        have := div_le_ediv_ceil_real (z192 * lo) SC192Z hd
        rw [hSCeq, Int.cast_mul, mul_div_right_comm] at this; exact this
      have hm1 : ((z192 : ℝ) / (SC192 : ℝ)) * (hi : ℝ) ≤ ((z192 : ℝ) / (SC192 : ℝ)) * evalRawL cs ((z192 : ℝ) / (SC192 : ℝ)) :=
        mul_le_mul_of_nonpos_left ih.2 (div_nonpos_of_nonpos_of_nonneg hzR hSCpos.le)
      have hm2 : ((z192 : ℝ) / (SC192 : ℝ)) * evalRawL cs ((z192 : ℝ) / (SC192 : ℝ)) ≤ ((z192 : ℝ) / (SC192 : ℝ)) * (lo : ℝ) :=
        mul_le_mul_of_nonpos_left ih.1 (div_nonpos_of_nonpos_of_nonneg hzR hSCpos.le)
      constructor <;> (push_cast; linarith)

theorem ceil220_mul_ge (a b : ℕ) (hb : 0 < b) :
    a * 2 ^ 220 ≤ (((a <<< 220) + b - 1) / b) * b := by
  rw [← Nat.shiftLeft_eq]
  have hd := Nat.div_add_mod ((a <<< 220) + b - 1) b
  have hm := Nat.mod_lt ((a <<< 220) + b - 1) hb
  rw [mul_comm] at hd; omega

theorem sc192_real_eq : (SC192 : ℝ) = (2 : ℝ) ^ 192 := by
  have h : SC192 = 2 ^ 192 := by decide
  rw [h, Nat.cast_pow, Nat.cast_ofNat]

open ValueSecondMatrix.Outer6

private def checkBand6Scalars : Bool :=
  let sc := ScalarIntegrals.Fixed.scale
  let piC := ScalarIntegrals.Fixed.Pi.constant
  let (rHiTN, rHiTD) := rHiRat 4036884 500000
  let (rLoUN, rLoUD) := rLoRat 4037449 500000
  let (rHiEN, rHiED) := rHiRat 4935300 500000
  let decT := ScalarIntegrals.Fixed.decay 953567570544 500000000000
  let decU := ScalarIntegrals.Fixed.decay 949005572399 500000000000
  let decEU := ScalarIntegrals.Fixed.decay 8056191662399 500000000000
  let decK := ScalarIntegrals.Fixed.decay 6250000000000 ((4036884 * 23) ^ 2)
  let okDec := decide (10 ^ 21 < decT ∧ 10 ^ 21 ≤ decU ∧ 10 ^ 21 ≤ decEU ∧ 10 ^ 21 ≤ decK ∧ 1 ≤ piC)
  let okMost := decide ((piC + 1) * sc * rHiTN * SC64 ≤ MOST_T_SC_UP * (10 ^ 90) * (decT - 10 ^ 21) * rHiTD)
  let okLeast := decide (LEAST_T_SC_DN * (10 ^ 90) * (decU + 10 ^ 21) * rLoUD ≤ (piC - 1) * sc * rLoUN * SC64)
  let rNum := sc * rHiED * rLoUN
  let rSub := (decEU + 10 ^ 21) * rHiEN * rLoUD
  let okKeep := decide (rSub ≤ rNum ∧
                        KEEP_DN * sc * sc * rHiED * rLoUN ≤ (rNum - rSub) * (decK - 10 ^ 21) * SC64)
  let okMisc := decide (LEAST_KEEP_SC_DN * SC64 ≤ LEAST_T_SC_DN * KEEP_DN ∧
                        MOST_T_SC_UP * SC64 ≤ MOST_T_SQRT_UP * MOST_T_SQRT_UP ∧
                        OUTER_ALL_LO_DN * 100000 ≤ 4457489 * SC64 ∧
                        (4460836 * 4036884 * 23 + 2500000 * 100000) * SC64 ≤ OUTER_ALL_HI_UP * (100000 * 4036884 * 23))
  okDec && okMost && okLeast && okKeep && okMisc

set_option maxHeartbeats 2000000 in
private theorem checkBand6Scalars_ok : checkBand6Scalars = true := by decide +kernel

theorem most_t_sc_up_ge :
    Q ((40.36884 : ℝ) / 5) * Real.exp (34.5 : ℝ) ≤ val64 MOST_T_SC_UP := by
  have hall := checkBand6Scalars_ok; unfold checkBand6Scalars at hall
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
  have hdecGt : 10 ^ 21 < ScalarIntegrals.Fixed.decay 953567570544 500000000000 := hall.1.1.1.1.1
  have hmostNat := hall.1.1.1.2
  have htb := (tail_bounds_rat (p := 4036884) (q := 100000) (by norm_num) (by norm_num)).2
  have h40 : ((4036884 : ℕ) : ℝ) / ((100000 : ℕ) : ℝ) = 40.36884 := by norm_num
  rw [h40] at htb
  have hexp_eq : phi (40.36884 / 5) * Real.exp 34.5 =
      phi 0 * (Real.exp (-((953567570544 : ℝ) / (500000000000 : ℝ))))⁻¹ := by
    rw [phi_exp, mul_assoc, ← Real.exp_add, ← Real.exp_neg]; congr 2; norm_num
  have hphi_hi : phi 0 ≤ ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) / 10 ^ 90 := by
    have h := (abs_le.mp ScalarIntegrals.Fixed.Pi.density).1
    push_cast; rw [add_div]; linarith
  have hexp_lo := (decay_exp_bounds (a := 953567570544) (b := 500000000000) (by norm_num) hdecGt.le).1
  set scS : ℝ := (ScalarIntegrals.Fixed.scale : ℝ)
  set decR : ℝ := ((ScalarIntegrals.Fixed.decay 953567570544 500000000000 - 10 ^ 21 : ℕ) : ℝ)
  set scR : ℝ := (SC64 : ℝ)
  have hscS : 0 < scS := ScalarIntegrals.Fixed.sreal
  have hscR : 0 < scR := by unfold scR SC64; norm_num
  have hdec_pos : 0 < decR := Nat.cast_pos.mpr (Nat.sub_pos_of_lt hdecGt)
  have hinv : (Real.exp (-((953567570544 : ℝ) / (500000000000 : ℝ))))⁻¹ ≤ scS / decR := by
    rw [inv_le_comm₀ (Real.exp_pos _) (div_pos hscS hdec_pos), inv_div]; exact hexp_lo
  set rN : ℝ := ((rHiRat 4036884 500000).1 : ℝ)
  set rD : ℝ := ((rHiRat 4036884 500000).2 : ℝ)
  have hrN : 0 ≤ rN := Nat.cast_nonneg _
  have hrD : 0 < rD := (rHiRat_pos (by norm_num) (by norm_num)).2
  have hR : ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) * scS * rN * scR ≤
      (MOST_T_SC_UP : ℝ) * (10 : ℝ) ^ 90 * decR * rD := by
    have h1 := Nat.cast_le (α := ℝ) |>.mpr hmostNat
    simp only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h1
    exact h1
  have hden : 0 < (10 : ℝ) ^ 90 * decR * rD := mul_pos (mul_pos (by norm_num) hdec_pos) hrD
  calc Q (40.36884 / 5) * Real.exp 34.5
      ≤ phi (40.36884 / 5) * (rN / rD) * Real.exp 34.5 := mul_le_mul_of_nonneg_right htb (Real.exp_pos _).le
    _ = phi 0 * (Real.exp (-((953567570544 : ℝ) / (500000000000 : ℝ))))⁻¹ * (rN / rD) := by
        rw [mul_right_comm, hexp_eq]
    _ ≤ (((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) / 10 ^ 90) * (scS / decR) * (rN / rD) := by
        refine mul_le_mul_of_nonneg_right ?_ (div_nonneg hrN hrD.le)
        exact mul_le_mul hphi_hi hinv (inv_nonneg.mpr (Real.exp_pos _).le) (div_nonneg (Nat.cast_nonneg _) (by norm_num))
    _ ≤ (MOST_T_SC_UP : ℝ) / scR := by
        rw [show (((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) / 10 ^ 90) * (scS / decR) * (rN / rD) =
            (((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) * scS * rN) / ((10 : ℝ) ^ 90 * decR * rD) by ring]
        rw [div_le_div_iff₀ hden hscR]; linarith

theorem least_t_sc_dn_le :
    val64 LEAST_T_SC_DN ≤ Q ((40.37449 : ℝ) / 5) * Real.exp (34.5 : ℝ) := by
  have hall := checkBand6Scalars_ok; unfold checkBand6Scalars at hall
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
  have hdecGe : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay 949005572399 500000000000 := hall.1.1.1.1.2.1
  have hpiGe : 1 ≤ ScalarIntegrals.Fixed.Pi.constant := hall.1.1.1.1.2.2.2.2
  have hleastNat := hall.1.1.2
  have htb := (tail_bounds_rat (p := 4037449) (q := 100000) (by norm_num) (by norm_num)).1
  have h40 : ((4037449 : ℕ) : ℝ) / ((100000 : ℕ) : ℝ) = 40.37449 := by norm_num
  rw [h40] at htb
  have hexp_eq : phi (40.37449 / 5) * Real.exp 34.5 =
      phi 0 * (Real.exp (-((949005572399 : ℝ) / (500000000000 : ℝ))))⁻¹ := by
    rw [phi_exp, mul_assoc, ← Real.exp_add, ← Real.exp_neg]; congr 2; norm_num
  have hphi_lo : ((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) / 10 ^ 90 ≤ phi 0 := by
    have h := (abs_le.mp ScalarIntegrals.Fixed.Pi.density).2
    rw [Nat.cast_sub hpiGe]; push_cast; rw [sub_div]; linarith
  have hexp_hi := (decay_exp_bounds (a := 949005572399) (b := 500000000000) (by norm_num) hdecGe).2
  set scS : ℝ := (ScalarIntegrals.Fixed.scale : ℝ)
  set decR : ℝ := ((ScalarIntegrals.Fixed.decay 949005572399 500000000000 + 10 ^ 21 : ℕ) : ℝ)
  set scR : ℝ := (SC64 : ℝ)
  have hscS : 0 < scS := ScalarIntegrals.Fixed.sreal
  have hscR : 0 < scR := by unfold scR SC64; norm_num
  have hdec_pos : 0 < decR := Nat.cast_pos.mpr (by omega)
  have hinv : scS / decR ≤ (Real.exp (-((949005572399 : ℝ) / (500000000000 : ℝ))))⁻¹ := by
    rw [le_inv_comm₀ (div_pos hscS hdec_pos) (Real.exp_pos _), inv_div]; exact hexp_hi
  set rN : ℝ := ((rLoRat 4037449 500000).1 : ℝ)
  set rD : ℝ := ((rLoRat 4037449 500000).2 : ℝ)
  have hrN : 0 ≤ rN := Nat.cast_nonneg _
  have hrD : 0 < rD := (rLoRat_pos (by norm_num) (by norm_num)).2
  have hR : (LEAST_T_SC_DN : ℝ) * (10 : ℝ) ^ 90 * decR * rD ≤
      ((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) * scS * rN * scR := by
    have h1 := Nat.cast_le (α := ℝ) |>.mpr hleastNat
    simp only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h1
    exact h1
  have hden : 0 < (10 : ℝ) ^ 90 * decR * rD := mul_pos (mul_pos (by norm_num) hdec_pos) hrD
  calc (LEAST_T_SC_DN : ℝ) / scR
      ≤ (((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) / 10 ^ 90) * (scS / decR) * (rN / rD) := by
        rw [show (((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) / 10 ^ 90) * (scS / decR) * (rN / rD) =
            (((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) * scS * rN) / ((10 : ℝ) ^ 90 * decR * rD) by ring]
        rw [div_le_div_iff₀ hscR hden]; linarith
    _ ≤ phi 0 * (Real.exp (-((949005572399 : ℝ) / (500000000000 : ℝ))))⁻¹ * (rN / rD) := by
        refine mul_le_mul_of_nonneg_right ?_ (div_nonneg hrN hrD.le)
        exact mul_le_mul hphi_lo hinv (div_nonneg hscS.le hdec_pos.le) (phi_pos 0).le
    _ = phi (40.37449 / 5) * (rN / rD) * Real.exp 34.5 := by rw [← hexp_eq]; ring
    _ ≤ Q (40.37449 / 5) * Real.exp 34.5 := mul_le_mul_of_nonneg_right htb (Real.exp_pos _).le

theorem keep_dn_le :
    val64 KEEP_DN ≤ (1 - Q ((49.353 : ℝ) / 5) / Q ((40.37449 : ℝ) / 5)) *
      Real.exp (-((25 / ((40.36884 : ℝ) * 23)) ^ 2)) := by
  have hall := checkBand6Scalars_ok; unfold checkBand6Scalars at hall
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
  have hdecEUGe : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay 8056191662399 500000000000 := hall.1.1.1.1.2.2.1
  have hdecKGe : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay 6250000000000 ((4036884 * 23) ^ 2) := hall.1.1.1.1.2.2.2.1
  have hrSubLe := hall.1.2.1
  have hkeepNat := hall.1.2.2
  have htbE := (tail_bounds_rat (p := 4935300) (q := 100000) (by norm_num) (by norm_num)).2
  have htbU := (tail_bounds_rat (p := 4037449) (q := 100000) (by norm_num) (by norm_num)).1
  have h47 : ((4935300 : ℕ) : ℝ) / ((100000 : ℕ) : ℝ) = 49.353 := by norm_num
  have h40 : ((4037449 : ℕ) : ℝ) / ((100000 : ℕ) : ℝ) = 40.37449 := by norm_num
  rw [h47] at htbE; rw [h40] at htbU
  have hdecEU := (decay_exp_bounds (a := 8056191662399) (b := 500000000000) (by norm_num) hdecEUGe).2
  have hdecK := (decay_exp_bounds (a := 6250000000000) (b := (4036884 * 23) ^ 2) (by norm_num) hdecKGe).1
  have hrat_eq : (25 / ((40.36884 : ℝ) * 23)) ^ 2 = ((6250000000000 : ℕ) : ℝ) / ((((4036884 * 23) ^ 2 : ℕ) : ℝ)) := by norm_num
  rw [hrat_eq]
  have hphi_ratio : phi (49.353 / 5) / phi (40.37449 / 5) = Real.exp (-(((8056191662399 : ℕ) : ℝ) / ((500000000000 : ℕ) : ℝ))) := by
    rw [phi_exp (49.353 / 5), phi_exp (40.37449 / 5), mul_div_mul_left _ _ (phi_pos 0).ne', ← Real.exp_sub]
    congr 1; norm_num
  set scS : ℝ := (ScalarIntegrals.Fixed.scale : ℝ)
  set scR : ℝ := (SC64 : ℝ)
  have hscS : 0 < scS := ScalarIntegrals.Fixed.sreal
  have hscR : 0 < scR := by unfold scR SC64; norm_num
  set eN : ℝ := ((rHiRat 4935300 500000).1 : ℝ); set eD : ℝ := ((rHiRat 4935300 500000).2 : ℝ)
  set uN : ℝ := ((rLoRat 4037449 500000).1 : ℝ); set uD : ℝ := ((rLoRat 4037449 500000).2 : ℝ)
  have heN : 0 < eN := (rHiRat_pos (by norm_num) (by norm_num)).1
  have heD : 0 < eD := (rHiRat_pos (by norm_num) (by norm_num)).2
  have huN : 0 < uN := (rLoRat_pos (by norm_num) (by norm_num)).1
  have huD : 0 < uD := (rLoRat_pos (by norm_num) (by norm_num)).2
  have hQ_ratio : Q (49.353 / 5) / Q (40.37449 / 5) ≤
      (((ScalarIntegrals.Fixed.decay 8056191662399 500000000000 + 10 ^ 21 : ℕ) : ℝ) * eN * uD) / (scS * eD * uN) := by
    have h1 : Q (49.353 / 5) / Q (40.37449 / 5) ≤ (phi (49.353 / 5) * (eN / eD)) / (phi (40.37449 / 5) * (uN / uD)) :=
      div_le_div₀ (mul_nonneg (phi_pos _).le (div_nonneg heN.le heD.le)) htbE
        (mul_pos (phi_pos _) (div_pos huN huD)) htbU
    have h2 : (phi (49.353 / 5) * (eN / eD)) / (phi (40.37449 / 5) * (uN / uD)) =
        Real.exp (-(((8056191662399 : ℕ) : ℝ) / ((500000000000 : ℕ) : ℝ))) * (eN * uD / (eD * uN)) := by
      rw [← hphi_ratio]; field_simp [heD.ne', huN.ne', huD.ne', (phi_pos _).ne']
    rw [h2] at h1
    calc Q (49.353 / 5) / Q (40.37449 / 5)
        ≤ Real.exp (-(((8056191662399 : ℕ) : ℝ) / ((500000000000 : ℕ) : ℝ))) * (eN * uD / (eD * uN)) := h1
      _ ≤ (((ScalarIntegrals.Fixed.decay 8056191662399 500000000000 + 10 ^ 21 : ℕ) : ℝ) / scS) * (eN * uD / (eD * uN)) :=
          mul_le_mul_of_nonneg_right hdecEU (div_nonneg (mul_nonneg heN.le huD.le) (mul_nonneg heD.le huN.le))
      _ = (((ScalarIntegrals.Fixed.decay 8056191662399 500000000000 + 10 ^ 21 : ℕ) : ℝ) * eN * uD) / (scS * eD * uN) := by ring
  set decKR : ℝ := ((ScalarIntegrals.Fixed.decay 6250000000000 ((4036884 * 23) ^ 2) - 10 ^ 21 : ℕ) : ℝ)
  set rNumR : ℝ := scS * eD * uN
  set rSubR : ℝ := ((ScalarIntegrals.Fixed.decay 8056191662399 500000000000 + 10 ^ 21 : ℕ) : ℝ) * eN * uD
  have hrNum_pos : 0 < rNumR := mul_pos (mul_pos hscS heD) huN
  have hrSub_le : rSubR ≤ rNumR := by
    have h1 := Nat.cast_le (α := ℝ) |>.mpr hrSubLe
    simp only [Nat.cast_mul] at h1; exact h1
  have hkeepR : (KEEP_DN : ℝ) * scS * scS * eD * uN ≤ (rNumR - rSubR) * decKR * scR := by
    have h1 := Nat.cast_le (α := ℝ) |>.mpr hkeepNat
    simp only [Nat.cast_mul] at h1
    rw [Nat.cast_sub hrSubLe] at h1
    simp only [Nat.cast_mul] at h1
    exact h1
  have h1sub : (rNumR - rSubR) / rNumR ≤ 1 - Q (49.353 / 5) / Q (40.37449 / 5) := by
    rw [sub_div, div_self hrNum_pos.ne']; linarith
  calc (KEEP_DN : ℝ) / scR
      ≤ ((rNumR - rSubR) / rNumR) * (decKR / scS) := by
        rw [div_mul_div_comm, div_le_div_iff₀ hscR (mul_pos hrNum_pos hscS)]
        linarith [show (KEEP_DN : ℝ) * (rNumR * scS) = (KEEP_DN : ℝ) * scS * scS * eD * uN by unfold rNumR; ring]
    _ ≤ (1 - Q (49.353 / 5) / Q (40.37449 / 5)) * Real.exp (-(((6250000000000 : ℕ) : ℝ) / ((((4036884 * 23) ^ 2 : ℕ) : ℝ)))) :=
        mul_le_mul h1sub hdecK (div_nonneg (Nat.cast_nonneg _) hscS.le)
          ((div_nonneg (sub_nonneg.mpr hrSub_le) hrNum_pos.le).trans h1sub)

theorem band6_misc_bounds :
    val64 LEAST_KEEP_SC_DN ≤ val64 LEAST_T_SC_DN * val64 KEEP_DN ∧
    Real.sqrt (val64 MOST_T_SC_UP) ≤ val64 MOST_T_SQRT_UP ∧
    val64 OUTER_ALL_LO_DN ≤ 44.57489 ∧
    44.60836 + 25 / ((40.36884 : ℝ) * 23) ≤ val64 OUTER_ALL_HI_UP := by
  have hall := checkBand6Scalars_ok; unfold checkBand6Scalars at hall
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
  obtain ⟨h1, h2, h3, h4⟩ := hall.2
  have hscR : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold val64; rw [div_mul_div_comm, div_le_div_iff₀ hscR (mul_pos hscR hscR)]
    have hR : (LEAST_KEEP_SC_DN : ℝ) * (SC64 : ℝ) ≤ (LEAST_T_SC_DN : ℝ) * (KEEP_DN : ℝ) := by exact_mod_cast h1
    have := mul_le_mul_of_nonneg_right hR hscR.le; linarith
  · unfold val64; rw [Real.sqrt_le_iff]
    refine ⟨div_nonneg (Nat.cast_nonneg _) hscR.le, ?_⟩
    rw [div_pow, div_le_div_iff₀ hscR (sq_pos_of_pos hscR)]
    have hR : (MOST_T_SC_UP : ℝ) * (SC64 : ℝ) ≤ (MOST_T_SQRT_UP : ℝ) * (MOST_T_SQRT_UP : ℝ) := by exact_mod_cast h2
    have := mul_le_mul_of_nonneg_right hR hscR.le
    linarith [show (MOST_T_SQRT_UP : ℝ) ^ 2 * (SC64 : ℝ) = (MOST_T_SQRT_UP : ℝ) * (MOST_T_SQRT_UP : ℝ) * (SC64 : ℝ) by ring,
              show (MOST_T_SC_UP : ℝ) * (SC64 : ℝ) ^ 2 = (MOST_T_SC_UP : ℝ) * (SC64 : ℝ) * (SC64 : ℝ) by ring]
  · unfold val64
    have hR : (OUTER_ALL_LO_DN : ℝ) * 100000 ≤ 4457489 * (SC64 : ℝ) := by exact_mod_cast h3
    rw [div_le_iff₀ hscR]; linarith
  · unfold val64
    have hR : ((4460836 * 4036884 * 23 + 2500000 * 100000 : ℕ) : ℝ) * (SC64 : ℝ) ≤
        (OUTER_ALL_HI_UP : ℝ) * (100000 * 4036884 * 23) := by exact_mod_cast h4
    push_cast at hR
    rw [le_div_iff₀ hscR]; linarith

private def checkDdR6Antitone : Bool :=
  let d1 := derivRawL (ddRList 6)
  let c0 : ℤ := d1.headD 0
  let tailB : ℕ := hornerAbsUp 8 20 (0 :: d1.tail)
  decide (c0 + (tailB : ℤ) ≤ 0)

set_option maxHeartbeats 2000000 in
private theorem checkDdR6Antitone_ok : checkDdR6Antitone = true := by decide +kernel

theorem ddR6_antitone : AntitoneOn (evalPowL (ddRList 6)) (Icc (-(8 / 20 : ℝ)) (8 / 20)) := by
  have hchk := checkDdR6Antitone_ok; unfold checkDdR6Antitone at hchk
  simp only [decide_eq_true_eq] at hchk
  have hsc : (0 : ℝ) < (SC192 : ℝ) := by unfold SC192; norm_num
  have hd_le : ∀ z ∈ Icc (-(8 / 20 : ℝ)) (8 / 20), deriv (evalPowL (ddRList 6)) z ≤ 0 := fun z hz => by
    have hd := (hasDerivAt_evalRawL (ddRList 6) z).div_const (SC192 : ℝ)
    rw [show (fun t => evalRawL (ddRList 6) t / (SC192 : ℝ)) = evalPowL (ddRList 6) from rfl] at hd
    rw [hd.deriv]
    refine div_nonpos_of_nonpos_of_nonneg ?_ hsc.le
    set d1 := derivRawL (ddRList 6)
    have hsp : evalRawL d1 z = ((d1.headD 0 : ℤ) : ℝ) + evalRawL (0 :: d1.tail) z := by
      cases d1 with
      | nil => simp [evalRawL]
      | cons a as => simp [evalRawL]
    have htail := abs_evalRawL_le_horner 8 20 (by norm_num) (0 :: d1.tail) (abs_le.mpr hz)
    have hR : ((d1.headD 0 : ℤ) : ℝ) + ((hornerAbsUp 8 20 (0 :: d1.tail) : ℕ) : ℝ) ≤ 0 := by
      have h1 : (d1.headD 0 + (hornerAbsUp 8 20 (0 :: d1.tail) : ℤ) : ℤ) ≤ 0 := hchk
      have h2 : ((d1.headD 0 + (hornerAbsUp 8 20 (0 :: d1.tail) : ℤ) : ℤ) : ℝ) ≤ 0 := by exact_mod_cast h1
      push_cast at h2; exact h2
    linarith [(abs_le.mp htail).2]
  exact antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    (fun z _ => ((hasDerivAt_evalRawL (ddRList 6) z).div_const (SC192 : ℝ)).continuousAt.continuousWithinAt)
    (fun z _ => ((hasDerivAt_evalRawL (ddRList 6) z).div_const (SC192 : ℝ)).differentiableAt.differentiableWithinAt)
    (fun z hz => hd_le z (interior_subset hz))



noncomputable def outerSt (p : ℕ) : ℝ := (4457489 * 4 + 3347 * (p : ℝ)) / 400000
noncomputable def outerEn (p : ℕ) : ℝ := (4457489 * 4 + 3347 * ((p + 1 : ℕ) : ℝ)) / 400000
noncomputable def outerXa (j : ℕ) : ℝ := (916516 * ((j : ℝ) ^ 2)) / 102400000

def outerPj (j : ℕ) : ℕ := 4133769216 + 916516 * j * j
def outerQ0 : ℕ := 102400000

private def outerXLoE28 (j : ℕ) : ℤ := ((outerPj j * 10 ^ 28) / outerQ0 : ℕ)
private def outerXHiE28 (j : ℕ) : ℤ :=
  min ((((4037449 * 1024 + 916516 * (j + 1) * (j + 1)) * 10 ^ 28 + outerQ0 - 1) / outerQ0 : ℕ) : ℤ) 495340000000000000000000000000

def outerTA (j : ℕ) : ℕ :=
  let pA := outerPj j; let pB := outerPj (j + 1); let pT := outerPj 0
  let denExp := 50 * outerQ0 * outerQ0
  (ScalarIntegrals.Fixed.decay (pA * pA - pT * pT) denExp + 10 ^ 21) *
    (rHiRat pA (5 * outerQ0)).1 * (rLoRat pB (5 * outerQ0)).2

def outerTB (j : ℕ) : ℕ :=
  let pA := outerPj j; let pB := outerPj (j + 1); let pT := outerPj 0
  let denExp := 50 * outerQ0 * outerQ0
  (ScalarIntegrals.Fixed.decay (pB * pB - pT * pT) denExp - 10 ^ 21) *
    (rLoRat pB (5 * outerQ0)).1 * (rHiRat pA (5 * outerQ0)).2

def outerNumAll (j : ℕ) : ℕ :=
  (outerTA j - outerTB j) * (rLoRat (outerPj 0) (5 * outerQ0)).2 *
    (rHiRat 4036884 500000).1 * (rLoRat 4037449 500000).2

def outerDenAll (j : ℕ) : ℕ :=
  ScalarIntegrals.Fixed.scale * (rHiRat (outerPj j) (5 * outerQ0)).2 *
    (rLoRat (outerPj (j + 1)) (5 * outerQ0)).2 * (rLoRat (outerPj 0) (5 * outerQ0)).1 *
    (rHiRat 4036884 500000).2 * (rLoRat 4037449 500000).1

def outerBandInfo (j : ℕ) : Bool × ℕ × ℕ × ℕ :=
  let lR := ValueSecondPrice.lRefE28 6
  let rR := ValueSecondPrice.rRefE28 6
  let denR := intDiv28Iv (rR - lR)
  let xLoE := outerXLoE28 j
  let xHiE := outerXHiE28 j
  let uLo := (intDiv28Iv (2 * xLoE - lR - rR)).divPos denR
  let uHi := (intDiv28Iv (2 * xHiE - lR - rR)).divPos denR
  let cAll := largeCoeffIv 6
  let rLo := chebEvalIv 26 cAll uLo
  let rHi := chebEvalIv 26 cAll uHi
  let vLo64 := rLo.lo.mag <<< 24
  let vHi64 := rHi.hi.mag <<< 24
  let okV := isPosIv denR && !rLo.lo.neg && !rHi.hi.neg && decide (4457489 * SC64 ≤ vLo64 * 100000)
  let pB := outerPj (j + 1); let pT := outerPj 0
  let denExp := 50 * outerQ0 * outerQ0
  let okDec := decide (10 ^ 21 ≤ ScalarIntegrals.Fixed.decay (pB * pB - pT * pT) denExp)
  let okSub := decide (outerTB j ≤ outerTA j)
  let numAll := outerNumAll j
  let denAll := outerDenAll j
  let qFac220 := ((numAll <<< 220) + denAll - 1) / denAll
  (okV && okDec && okSub, vLo64, vHi64, qFac220)

def zHiUpper192 (uHiNum vHi64 : ℕ) : ℤ :=
  let u192Up : ℕ := (uHiNum * SC192 + 9420800000 - 1) / 9420800000
  let v192Up : ℕ := vHi64 <<< 128
  let m192Up : ℕ := max u192Up v192Up
  let c0192Dn : ℕ := (447257919574348988205615322336 * SC192) / (10 ^ 28)
  (m192Up : ℤ) - (c0192Dn : ℤ)

private def dummyOuterBlock : OuterBlock := ⟨0, 0, 0, 0⟩
private def dummyOuterPart : OuterPart := ⟨0, 0, []⟩

private def checkOuterPart (p : Fin 4) : Bool :=
  let infos := (List.range 32).map outerBandInfo
  let dd6 := ddRList 6
  let err10 : ℤ := ((SC192 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ)
  let two25 : ℤ := ((2 * SC192) / 25 : ℕ)
  let op := outerParts.getD p.val dummyOuterPart
  let okLen := decide (op.blocks.length == 32)
  let stNum := 4457489 * 4 + 3347 * p.val
  let enNum := 4457489 * 4 + 3347 * (p.val + 1)
  let okLoP := decide (op.loP * 400000 ≤ stNum * SC64 ∧ OUTER_ALL_LO_DN ≤ op.loP)
  let okHiP := decide ((enNum * 4036884 * 23 + 25 * 400000 * 100000) * SC64 ≤ op.hiP * (400000 * 4036884 * 23) ∧
                       op.hiP ≤ OUTER_ALL_HI_UP)
  let okBlocks := (List.finRange 32).all fun j =>
    let blk := op.blocks.getD j.val dummyOuterBlock
    let (_, vLo64, vHi64, qFac220) := infos.getD j.val (false, 0, 0, 0)
    let uLoNum := 23552 * stNum
    let uHiNum := 23552 * enNum + 4 * 916516 * (j.val + 1) * (j.val + 1)
    let UDEN := 9420800000
    let okM := decide (2 * blk.mLo * UDEN ≤ uLoNum * SC64 + vLo64 * UDEN ∧
                       uHiNum * SC64 + vHi64 * UDEN ≤ 2 * blk.mHi * UDEN)
    let okR := decide (uHiNum * SC64 ≤ vLo64 * UDEN + 2 * blk.rMax * UDEN ∧
                       vHi64 * UDEN ≤ uLoNum * SC64 + 2 * blk.rMax * UDEN)
    let z192 := zHiUpper192 uHiNum vHi64
    let okZ := decide (-((8 * SC192 : ℕ) : ℤ) ≤ 20 * z192 ∧ 20 * z192 ≤ ((8 * SC192 : ℕ) : ℤ))
    let ddLo := (horner192 z192 dd6).1
    let h192 : ℤ := (two25 + ddLo - err10) / 2
    let okW := decide (0 < h192 ∧ ((qFac220 <<< 36 : ℕ) : ℤ) ≤ (blk.wUp : ℤ) * h192)
    okM && okR && okZ && okW
  okLen && okLoP && okHiP && okBlocks

private def checkOuterGrid : Bool :=
  ((List.range 32).map outerBandInfo).all (fun t => t.1) &&
    (List.finRange 4).all checkOuterPart

set_option maxHeartbeats 18000000 in
private theorem checkOuterGrid_ok : checkOuterGrid = true := by
  rw [checkOuterGrid, Bool.and_eq_true]
  refine ⟨by decide +kernel, List.all_eq_true.mpr ?_⟩
  intro p _
  fin_cases p <;> decide +kernel

theorem exists_outer_part {X : Layout 7} (hX : wider.accepts X) :
    ∃ p : Fin 4, X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val) := by
  have hout : X.outgoing 6 ∈ Icc (44.57489 : ℝ) 44.60836 := hX.2 6
  set y := X.outgoing 6
  have h16 : outerSt 4 = 44.60836 := by unfold outerSt; norm_num
  have h01 : y ∈ Icc (44.57489 : ℝ) (outerSt 4) := by rw [h16]; exact hout
  have hstep : ∀ k : ℕ, 1 ≤ k → k ≤ 4 → y ∈ Icc (44.57489 : ℝ) (outerSt k) →
      ∃ p : Fin 4, y ∈ Icc (outerSt p.val) (outerEn p.val) := by
    intro k hk1; induction k with
    | zero => omega
    | succ m ih =>
      intro hm hy
      by_cases hm0 : m = 0
      · subst hm0
        exact ⟨⟨0, by norm_num⟩, by unfold outerSt; linarith [hy.1], by simpa [outerEn, outerSt] using hy.2⟩
      · by_cases hle : y ≤ outerSt m
        · exact ih (by omega) (by omega) ⟨hy.1, hle⟩
        · exact ⟨⟨m, by omega⟩, le_of_not_ge hle, by simpa [outerEn, outerSt] using hy.2⟩
  exact hstep 4 (by norm_num) (by norm_num) h01

set_option maxHeartbeats 3400000 in
private theorem outerBlock_wUp_spec (j : Fin 32) (wUp qFac220 : ℕ) (h192 : ℤ)
    (hdecBGe : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay (outerPj (j.val + 1) * outerPj (j.val + 1) - outerPj 0 * outerPj 0) (50 * outerQ0 * outerQ0))
    (hsubLe : outerTB j.val ≤ outerTA j.val)
    (hqFac_eq : ((outerNumAll j.val <<< 220) + outerDenAll j.val - 1) / outerDenAll j.val = qFac220)
    (hhPos : (0 : ℤ) < h192) (hwNat : ((qFac220 <<< 36 : ℕ) : ℤ) ≤ (wUp : ℤ) * h192) :
    ((Q (((40.36884 : ℝ) + outerXa j.val) / 5) - Q (((40.36884 : ℝ) + outerXa (j.val + 1)) / 5)) / Q ((40.36884 : ℝ) / 5)) *
      ((sourcePDF 40.37449 / Q ((40.37449 : ℝ) / 5)) / (sourcePDF 40.36884 / Q ((40.36884 : ℝ) / 5))) /
      ((h192 : ℝ) / (SC192 : ℝ)) ≤ val64 wUp := by
  set xa := outerXa j.val; set za := outerXa (j.val + 1)
  have hsc192 : (0 : ℝ) < (SC192 : ℝ) := by unfold SC192; norm_num
  set pA := outerPj j.val; set pB := outerPj (j.val + 1); set pT := outerPj 0
  have hpT_le_pA : pT ≤ pA := by unfold pT pA outerPj; omega
  have hpT_le_pB : pT ≤ pB := by unfold pT pB outerPj; omega
  have hpA40 : 40 * outerQ0 ≤ pA := by unfold pA outerPj outerQ0; omega
  have hpB40 : 40 * outerQ0 ≤ pB := by unfold pB outerPj outerQ0; omega
  have hpT40 : 40 * outerQ0 ≤ pT := by unfold pT outerPj outerQ0; norm_num
  have hQ0pos : 0 < outerQ0 := by unfold outerQ0; norm_num
  have h5Q0pos : 0 < 5 * outerQ0 := by omega
  have htbA := (tail_bounds_rat hQ0pos hpA40).2
  have htbB := (tail_bounds_rat hQ0pos hpB40).1
  have htbT_lo := (tail_bounds_rat hQ0pos hpT40).1
  have htbT_hi := (tail_bounds_rat (p := 4036884) (q := 100000) (by norm_num) (by norm_num)).2
  have htbU_lo := (tail_bounds_rat (p := 4037449) (q := 100000) (by norm_num) (by norm_num)).1
  have hxA_eq : (pA : ℝ) / (outerQ0 : ℝ) = 40.36884 + xa := by unfold pA outerPj outerQ0 xa outerXa; push_cast; ring
  have hxB_eq : (pB : ℝ) / (outerQ0 : ℝ) = 40.36884 + za := by unfold pB outerPj outerQ0 za outerXa; push_cast; ring
  have hxT_eq : (pT : ℝ) / (outerQ0 : ℝ) = 40.36884 := by unfold pT outerPj outerQ0; norm_num
  have h40T : ((4036884 : ℕ) : ℝ) / ((100000 : ℕ) : ℝ) = 40.36884 := by norm_num
  have h40U : ((4037449 : ℕ) : ℝ) / ((100000 : ℕ) : ℝ) = 40.37449 := by norm_num
  rw [hxA_eq] at htbA; rw [hxB_eq] at htbB; rw [hxT_eq] at htbT_lo
  rw [h40T] at htbT_hi; rw [h40U] at htbU_lo
  set denExp := 50 * outerQ0 * outerQ0
  have hdenExp_pos : 0 < denExp := by unfold denExp outerQ0; norm_num
  have hphiA : phi ((40.36884 + xa) / 5) / phi (40.36884 / 5) =
      Real.exp (-(((pA * pA - pT * pT : ℕ) : ℝ) / (denExp : ℝ))) := by
    rw [phi_exp ((40.36884 + xa) / 5), phi_exp (40.36884 / 5), mul_div_mul_left _ _ (phi_pos 0).ne', ← Real.exp_sub]
    congr 1
    rw [Nat.cast_sub (Nat.mul_le_mul hpT_le_pA hpT_le_pA)]
    have h1 : (pA : ℝ) = (40.36884 + xa) * (outerQ0 : ℝ) := by rw [← hxA_eq]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']
    have h2 : (pT : ℝ) = 40.36884 * (outerQ0 : ℝ) := by rw [← hxT_eq]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']
    unfold denExp; push_cast; rw [h1, h2]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']; ring
  have hphiB : phi ((40.36884 + za) / 5) / phi (40.36884 / 5) =
      Real.exp (-(((pB * pB - pT * pT : ℕ) : ℝ) / (denExp : ℝ))) := by
    rw [phi_exp ((40.36884 + za) / 5), phi_exp (40.36884 / 5), mul_div_mul_left _ _ (phi_pos 0).ne', ← Real.exp_sub]
    congr 1
    rw [Nat.cast_sub (Nat.mul_le_mul hpT_le_pB hpT_le_pB)]
    have h1 : (pB : ℝ) = (40.36884 + za) * (outerQ0 : ℝ) := by rw [← hxB_eq]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']
    have h2 : (pT : ℝ) = 40.36884 * (outerQ0 : ℝ) := by rw [← hxT_eq]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']
    unfold denExp; push_cast; rw [h1, h2]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']; ring
  have hdecA_hi : Real.exp (-(((pA * pA - pT * pT : ℕ) : ℝ) / (denExp : ℝ))) ≤
      ((ScalarIntegrals.Fixed.decay (pA * pA - pT * pT) denExp + 10 ^ 21 : ℕ) : ℝ) / (ScalarIntegrals.Fixed.scale : ℝ) := by
    have h := (ScalarIntegrals.Fixed.decay_spec (pA * pA - pT * pT) hdenExp_pos).2
    rw [ScalarIntegrals.Fixed.value] at h
    have hscS := ScalarIntegrals.Fixed.sreal
    have h134 : (1e-134 : ℝ) ≤ (10 : ℝ) ^ 21 / (ScalarIntegrals.Fixed.scale : ℝ) := by
      rw [le_div_iff₀ hscS]; linarith [scale_le_155_b6]
    push_cast; rw [add_div]; linarith [(abs_le.mp h).1]
  have hdecB_lo := (decay_exp_bounds hdenExp_pos hdecBGe).1
  have hQT_pos : 0 < Q ((40.36884 : ℝ) / 5) :=
    lt_of_lt_of_le (mul_pos (phi_pos _) (div_pos (rLoRat_pos (p := pT) (q := 5 * outerQ0) (by unfold pT outerPj; norm_num) h5Q0pos).1
      (rLoRat_pos (p := pT) (q := 5 * outerQ0) (by unfold pT outerPj; norm_num) h5Q0pos).2)) htbT_lo
  have hQU_pos : 0 < Q ((40.37449 : ℝ) / 5) :=
    lt_of_lt_of_le (mul_pos (phi_pos _) (div_pos (rLoRat_pos (p := 4037449) (q := 500000) (by norm_num) (by norm_num)).1
      (rLoRat_pos (p := 4037449) (q := 500000) (by norm_num) (by norm_num)).2)) htbU_lo
  have hfac_eq : (sourcePDF 40.37449 / Q ((40.37449 : ℝ) / 5)) / (sourcePDF 40.36884 / Q ((40.36884 : ℝ) / 5)) =
      (Q ((40.36884 : ℝ) / 5) / phi ((40.36884 : ℝ) / 5)) / (Q ((40.37449 : ℝ) / 5) / phi ((40.37449 : ℝ) / 5)) := by
    rw [sourcePDF_eq_phi_div5, sourcePDF_eq_phi_div5]
    field_simp [(phi_pos _).ne', hQT_pos.ne', hQU_pos.ne']
  have hfac_le : (sourcePDF 40.37449 / Q ((40.37449 : ℝ) / 5)) / (sourcePDF 40.36884 / Q ((40.36884 : ℝ) / 5)) ≤
      (((rHiRat 4036884 500000).1 : ℝ) / ((rHiRat 4036884 500000).2 : ℝ)) /
      (((rLoRat 4037449 500000).1 : ℝ) / ((rLoRat 4037449 500000).2 : ℝ)) := by
    rw [hfac_eq]
    have hnum : Q (40.36884 / 5) / phi (40.36884 / 5) ≤ ((rHiRat 4036884 500000).1 : ℝ) / ((rHiRat 4036884 500000).2 : ℝ) := by
      rw [div_le_iff₀ (phi_pos _)]; linarith [htbT_hi]
    have hden : ((rLoRat 4037449 500000).1 : ℝ) / ((rLoRat 4037449 500000).2 : ℝ) ≤ Q (40.37449 / 5) / phi (40.37449 / 5) := by
      rw [le_div_iff₀ (phi_pos _)]; linarith [htbU_lo]
    have hpos_r := rLoRat_pos (p := 4037449) (q := 500000) (by norm_num) (by norm_num)
    exact div_le_div₀ (div_nonneg (rHiRat_pos (by norm_num) (by norm_num)).1.le (rHiRat_pos (by norm_num) (by norm_num)).2.le)
      hnum (div_pos hpos_r.1 hpos_r.2) hden
  set scS : ℝ := (ScalarIntegrals.Fixed.scale : ℝ)
  have hscS : 0 < scS := ScalarIntegrals.Fixed.sreal
  set rHiAN : ℝ := ((rHiRat pA (5 * outerQ0)).1 : ℝ); set rHiAD : ℝ := ((rHiRat pA (5 * outerQ0)).2 : ℝ)
  set rLoBN : ℝ := ((rLoRat pB (5 * outerQ0)).1 : ℝ); set rLoBD : ℝ := ((rLoRat pB (5 * outerQ0)).2 : ℝ)
  set rLoTN : ℝ := ((rLoRat pT (5 * outerQ0)).1 : ℝ); set rLoTD : ℝ := ((rLoRat pT (5 * outerQ0)).2 : ℝ)
  set rHiTN : ℝ := ((rHiRat 4036884 500000).1 : ℝ); set rHiTD : ℝ := ((rHiRat 4036884 500000).2 : ℝ)
  set rLoUN : ℝ := ((rLoRat 4037449 500000).1 : ℝ); set rLoUD : ℝ := ((rLoRat 4037449 500000).2 : ℝ)
  have hpApos : 0 < pA := by omega
  have hpBpos : 0 < pB := by omega
  have hpTpos : 0 < pT := by omega
  have hApos := rHiRat_pos hpApos h5Q0pos
  have hBpos := rLoRat_pos hpBpos h5Q0pos
  have hTpos := rLoRat_pos hpTpos h5Q0pos
  have hTHpos := rHiRat_pos (p := 4036884) (q := 500000) (by norm_num) (by norm_num)
  have hULpos := rLoRat_pos (p := 4037449) (q := 500000) (by norm_num) (by norm_num)
  have hA2 : 0 < rHiAD := hApos.2
  have hB2 : 0 < rLoBD := hBpos.2
  have hT1 : 0 < rLoTN := hTpos.1
  have hT2 : 0 < rLoTD := hTpos.2
  have hTH2 : 0 < rHiTD := hTHpos.2
  have hUL1 : 0 < rLoUN := hULpos.1
  have hxa_le_za : xa ≤ za := by
    unfold xa za outerXa
    have hj : (j.val : ℝ) ≤ ((j.val + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.le_succ j.val
    have hsq : (j.val : ℝ) ^ 2 ≤ ((j.val + 1 : ℕ) : ℝ) ^ 2 := pow_le_pow_left₀ (Nat.cast_nonneg _) hj 2
    have hpos : (0 : ℝ) ≤ (9.16516 : ℝ) / 1024 := by norm_num
    have := mul_le_mul_of_nonneg_left hsq hpos; linarith
  have hqratio_le : (Q ((40.36884 + xa) / 5) - Q ((40.36884 + za) / 5)) / Q (40.36884 / 5) ≤
      ((((ScalarIntegrals.Fixed.decay (pA * pA - pT * pT) denExp + 10 ^ 21 : ℕ) : ℝ) * rHiAN * rLoBD -
        ((ScalarIntegrals.Fixed.decay (pB * pB - pT * pT) denExp - 10 ^ 21 : ℕ) : ℝ) * rLoBN * rHiAD) * rLoTD) /
        (scS * rHiAD * rLoBD * rLoTN) := by
    have hdiff_le : Q ((40.36884 + xa) / 5) - Q ((40.36884 + za) / 5) ≤
        phi ((40.36884 + xa) / 5) * (rHiAN / rHiAD) - phi ((40.36884 + za) / 5) * (rLoBN / rLoBD) := by linarith
    have hdiv1 : (Q ((40.36884 + xa) / 5) - Q ((40.36884 + za) / 5)) / Q (40.36884 / 5) ≤
        (phi ((40.36884 + xa) / 5) * (rHiAN / rHiAD) - phi ((40.36884 + za) / 5) * (rLoBN / rLoBD)) /
          (phi (40.36884 / 5) * (rLoTN / rLoTD)) := by
      have hnn : 0 ≤ phi ((40.36884 + xa) / 5) * (rHiAN / rHiAD) - phi ((40.36884 + za) / 5) * (rLoBN / rLoBD) := by
        have hQmono : Q ((40.36884 + za) / 5) ≤ Q ((40.36884 + xa) / 5) := Q_anti (by linarith)
        linarith
      exact div_le_div₀ hnn hdiff_le (mul_pos (phi_pos _) (div_pos hT1 hT2)) htbT_lo
    have hrew : (phi ((40.36884 + xa) / 5) * (rHiAN / rHiAD) - phi ((40.36884 + za) / 5) * (rLoBN / rLoBD)) /
          (phi (40.36884 / 5) * (rLoTN / rLoTD)) =
        ((phi ((40.36884 + xa) / 5) / phi (40.36884 / 5)) * (rHiAN / rHiAD) -
         (phi ((40.36884 + za) / 5) / phi (40.36884 / 5)) * (rLoBN / rLoBD)) * (rLoTD / rLoTN) := by
      field_simp [(phi_pos _).ne', hA2.ne', hB2.ne', hT1.ne', hT2.ne']
    rw [hrew, hphiA, hphiB] at hdiv1
    have htermA : Real.exp (-(((pA * pA - pT * pT : ℕ) : ℝ) / (denExp : ℝ))) * (rHiAN / rHiAD) ≤
        (((ScalarIntegrals.Fixed.decay (pA * pA - pT * pT) denExp + 10 ^ 21 : ℕ) : ℝ) / scS) * (rHiAN / rHiAD) :=
      mul_le_mul_of_nonneg_right hdecA_hi (div_nonneg hApos.1.le hA2.le)
    have htermB : (((ScalarIntegrals.Fixed.decay (pB * pB - pT * pT) denExp - 10 ^ 21 : ℕ) : ℝ) / scS) * (rLoBN / rLoBD) ≤
        Real.exp (-(((pB * pB - pT * pT : ℕ) : ℝ) / (denExp : ℝ))) * (rLoBN / rLoBD) :=
      mul_le_mul_of_nonneg_right hdecB_lo (div_nonneg hBpos.1.le hB2.le)
    refine hdiv1.trans ?_
    have hsub2 : Real.exp (-(((pA * pA - pT * pT : ℕ) : ℝ) / (denExp : ℝ))) * (rHiAN / rHiAD) -
        Real.exp (-(((pB * pB - pT * pT : ℕ) : ℝ) / (denExp : ℝ))) * (rLoBN / rLoBD) ≤
        (((ScalarIntegrals.Fixed.decay (pA * pA - pT * pT) denExp + 10 ^ 21 : ℕ) : ℝ) / scS) * (rHiAN / rHiAD) -
        (((ScalarIntegrals.Fixed.decay (pB * pB - pT * pT) denExp - 10 ^ 21 : ℕ) : ℝ) / scS) * (rLoBN / rLoBD) := by
      linarith
    refine (mul_le_mul_of_nonneg_right hsub2 (div_nonneg hT2.le hT1.le)).trans_eq ?_
    field_simp [hscS.ne', hA2.ne', hB2.ne', hT1.ne']
  have hprod_le : ((Q (((40.36884 : ℝ) + xa) / 5) - Q (((40.36884 : ℝ) + za) / 5)) / Q ((40.36884 : ℝ) / 5)) *
      ((sourcePDF 40.37449 / Q ((40.37449 : ℝ) / 5)) / (sourcePDF 40.36884 / Q ((40.36884 : ℝ) / 5))) ≤
      (qFac220 : ℝ) / (2 : ℝ) ^ 220 := by
    have hQnn : 0 ≤ (Q ((40.36884 + xa) / 5) - Q ((40.36884 + za) / 5)) / Q (40.36884 / 5) :=
      div_nonneg (sub_nonneg.mpr (Q_anti (by linarith))) hQT_pos.le
    have hFnn : 0 ≤ (sourcePDF 40.37449 / Q ((40.37449 : ℝ) / 5)) / (sourcePDF 40.36884 / Q ((40.36884 : ℝ) / 5)) :=
      div_nonneg (div_nonneg (sourcePDF_pos _).le hQU_pos.le) (div_nonneg (sourcePDF_pos _).le hQT_pos.le)
    have hmul := mul_le_mul hqratio_le hfac_le hFnn (hQnn.trans hqratio_le)
    refine hmul.trans ?_
    have hdenAll_pos : 0 < outerDenAll j.val := by
      unfold outerDenAll
      have hscN : 0 < ScalarIntegrals.Fixed.scale := by
        have : (0 : ℝ) < (ScalarIntegrals.Fixed.scale : ℝ) := hscS; exact_mod_cast this
      have h1 : 0 < (rHiRat pA (5 * outerQ0)).2 := by exact_mod_cast hApos.2
      have h2 : 0 < (rLoRat pB (5 * outerQ0)).2 := by exact_mod_cast hBpos.2
      have h3 : 0 < (rLoRat pT (5 * outerQ0)).1 := by exact_mod_cast hTpos.1
      have h4 : 0 < (rHiRat 4036884 500000).2 := by exact_mod_cast hTHpos.2
      have h5 : 0 < (rLoRat 4037449 500000).1 := by exact_mod_cast hULpos.1
      exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hscN h1) h2) h3) h4) h5
    have hceil : outerNumAll j.val * 2 ^ 220 ≤ qFac220 * outerDenAll j.val := by
      rw [← hqFac_eq]
      exact ceil220_mul_ge (outerNumAll j.val) (outerDenAll j.val) hdenAll_pos
    have hceilR : (outerNumAll j.val : ℝ) * (2 : ℝ) ^ 220 ≤ (qFac220 : ℝ) * (outerDenAll j.val : ℝ) := by
      have h1 := Nat.cast_le (α := ℝ) |>.mpr hceil
      simp only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h1; exact h1
    have hnumR : (outerNumAll j.val : ℝ) =
        ((((ScalarIntegrals.Fixed.decay (pA * pA - pT * pT) denExp + 10 ^ 21 : ℕ) : ℝ) * rHiAN * rLoBD -
          ((ScalarIntegrals.Fixed.decay (pB * pB - pT * pT) denExp - 10 ^ 21 : ℕ) : ℝ) * rLoBN * rHiAD) * rLoTD) *
          (rHiTN * rLoUD) := by
      unfold outerNumAll; simp only [Nat.cast_mul]; rw [Nat.cast_sub hsubLe]
      unfold outerTA outerTB; simp only [Nat.cast_mul]; ring
    have hdenR : (outerDenAll j.val : ℝ) = (scS * rHiAD * rLoBD * rLoTN) * (rHiTD * rLoUN) := by
      unfold outerDenAll; simp only [Nat.cast_mul]; ring
    have hdenR_pos : 0 < (outerDenAll j.val : ℝ) := Nat.cast_pos.mpr hdenAll_pos
    have hrew : ((((ScalarIntegrals.Fixed.decay (pA * pA - pT * pT) denExp + 10 ^ 21 : ℕ) : ℝ) * rHiAN * rLoBD -
        ((ScalarIntegrals.Fixed.decay (pB * pB - pT * pT) denExp - 10 ^ 21 : ℕ) : ℝ) * rLoBN * rHiAD) * rLoTD) /
        (scS * rHiAD * rLoBD * rLoTN) * ((rHiTN / rHiTD) / (rLoUN / rLoUD)) = (outerNumAll j.val : ℝ) / (outerDenAll j.val : ℝ) := by
      rw [hnumR, hdenR]; field_simp [hscS.ne', hA2.ne', hB2.ne', hT1.ne', hTH2.ne', hUL1.ne']
    rw [hrew, div_le_div_iff₀ hdenR_pos (by positivity : (0 : ℝ) < (2 : ℝ) ^ 220)]
    exact hceilR
  have hh192_pos : (0 : ℝ) < (h192 : ℝ) := by exact_mod_cast hhPos
  have hhLo_pos : 0 < (h192 : ℝ) / (SC192 : ℝ) := div_pos hh192_pos hsc192
  have hwR : (qFac220 : ℝ) * (2 : ℝ) ^ 36 ≤ (wUp : ℝ) * (h192 : ℝ) := by
    rw [Nat.shiftLeft_eq] at hwNat
    have h1 := Int.cast_le (R := ℝ) |>.mpr hwNat
    rw [Int.cast_mul, Int.cast_natCast, Int.cast_natCast, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h1
    exact h1
  calc _ ≤ ((qFac220 : ℝ) / (2 : ℝ) ^ 220) / ((h192 : ℝ) / (SC192 : ℝ)) :=
        div_le_div_of_nonneg_right hprod_le hhLo_pos.le
    _ ≤ val64 wUp := by
        unfold val64
        rw [sc192_real_eq, sc64_real_eq]
        rw [show ((qFac220 : ℝ) / (2 : ℝ) ^ 220) / ((h192 : ℝ) / (2 : ℝ) ^ 192) =
            (qFac220 : ℝ) / ((h192 : ℝ) * (2 : ℝ) ^ 28) by
              have h220 : (2 : ℝ) ^ 220 = (2 : ℝ) ^ 192 * (2 : ℝ) ^ 28 := by rw [← pow_add]
              rw [h220]; field_simp [hh192_pos.ne'] ]
        rw [div_le_div_iff₀ (mul_pos hh192_pos (by positivity)) (by positivity)]
        have h64 : (2 : ℝ) ^ 64 = (2 : ℝ) ^ 36 * (2 : ℝ) ^ 28 := by rw [← pow_add]
        rw [h64]; have := mul_le_mul_of_nonneg_right hwR (by positivity : (0 : ℝ) ≤ (2 : ℝ) ^ 28); linarith

private theorem outerX_le (j : Fin 32) : outerXLoE28 j.val ≤ outerXHiE28 j.val := by
  have h : (List.finRange 32).all (fun k => decide (outerXLoE28 k.val ≤ outerXHiE28 k.val)) = true := by decide
  exact decide_eq_true_eq.mp ((List.all_eq_true.mp h) j (List.mem_finRange j))

private theorem outerX_subL (j : Fin 32) : bandLE28 6 ≤ outerXLoE28 j.val := by
  have h : (List.finRange 32).all (fun k => decide (bandLE28 6 ≤ outerXLoE28 k.val)) = true := by decide
  exact decide_eq_true_eq.mp ((List.all_eq_true.mp h) j (List.mem_finRange j))

private theorem outerX_subR (j : Fin 32) : outerXHiE28 j.val ≤ bandRE28 6 := by
  have h : (List.finRange 32).all (fun k => decide (outerXHiE28 k.val ≤ bandRE28 6)) = true := by decide
  exact decide_eq_true_eq.mp ((List.all_eq_true.mp h) j (List.mem_finRange j))

set_option maxHeartbeats 3400000 in
private theorem outerBlock_box_spec (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (p : Fin 4)
    (hp : X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val))
    (j : Fin 32) (blk : OuterBlock) (vLo64 vHi64 : ℕ)
    (hcb_ok : chebBoxCheck 6 (outerXLoE28 j.val) (outerXHiE28 j.val) vLo64 vHi64 = true)
    (hvLo44 : 4457489 * SC64 ≤ vLo64 * 100000)
    (hmLo : 2 * blk.mLo * 9420800000 ≤ 23552 * (4457489 * 4 + 3347 * p.val) * SC64 + vLo64 * 9420800000)
    (hmHi : (23552 * (4457489 * 4 + 3347 * (p.val + 1)) + 4 * 916516 * (j.val + 1) * (j.val + 1)) * SC64 + vHi64 * 9420800000 ≤
        2 * blk.mHi * 9420800000)
    (hr1 : (23552 * (4457489 * 4 + 3347 * (p.val + 1)) + 4 * 916516 * (j.val + 1) * (j.val + 1)) * SC64 ≤
        vLo64 * 9420800000 + 2 * blk.rMax * 9420800000)
    (hr2 : vHi64 * 9420800000 ≤ 23552 * (4457489 * 4 + 3347 * p.val) * SC64 + 2 * blk.rMax * 9420800000)
    (hz1 : -(8 * SC192 : ℕ) ≤ 20 * zHiUpper192 (23552 * (4457489 * 4 + 3347 * (p.val + 1)) + 4 * 916516 * (j.val + 1) * (j.val + 1)) vHi64)
    (hz2 : 20 * zHiUpper192 (23552 * (4457489 * 4 + 3347 * (p.val + 1)) + 4 * 916516 * (j.val + 1) * (j.val + 1)) vHi64 ≤ (8 * SC192 : ℕ)) :
    let uHiNum : ℕ := 23552 * (4457489 * 4 + 3347 * (p.val + 1)) + 4 * 916516 * (j.val + 1) * (j.val + 1)
    let z192 : ℤ := zHiUpper192 uHiNum vHi64
    let err10 : ℤ := (((SC192 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℤ)
    let two25 : ℤ := (((2 * SC192) / 25 : ℕ) : ℤ)
    let h192 : ℤ := (two25 + (horner192 z192 (ddRList 6)).1 - err10) / 2
    ∀ x ∈ part X.cuts large.R 6 ∩ Ioo (X.cuts 5 + outerXa j.val) (X.cuts 5 + outerXa (j.val + 1)),
      ∀ u, X.box large.R 6 x u →
        val64 blk.mLo ≤ (u + large.curve 6 x) / 2 ∧
        (u + large.curve 6 x) / 2 ≤ val64 blk.mHi ∧
        |u - large.curve 6 x| / 2 ≤ val64 blk.rMax ∧
        ((h192 : ℝ) / (SC192 : ℝ)) * (u - large.curve 6 x) ^ 2 ≤ large.score ValueSecondWitness.t 6 x u := by
  intro uHiNum z192 err10 two25 h192 x hx u hu
  have hsc64 : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  have hsc192 : (0 : ℝ) < (SC192 : ℝ) := by unfold SC192; norm_num
  have hXc5 : X.cuts 5 ∈ Icc (40.36884 : ℝ) 40.37449 := hX.1 5
  set xa := outerXa j.val; set za := outerXa (j.val + 1)
  set stNum : ℕ := 4457489 * 4 + 3347 * p.val
  set enNum : ℕ := 4457489 * 4 + 3347 * (p.val + 1)
  set uLoNum : ℕ := 23552 * stNum
  have hx6 : x ∈ part X.cuts large.R 6 := hx.1
  have hxend : x < (49.534 : ℝ) := by
    have hc : X.cuts 6 ∈ Icc (49.353 : ℝ) 49.534 := hX.1 6
    exact lt_of_lt_of_le (show x < X.cuts 6 from hx.1.2) hc.2
  have hxu : x ∈ Ioo (X.cuts 5 + xa) (X.cuts 5 + za) := hx.2
  have hbox : u ∈ Icc (X.outgoing 6) (X.outgoing 6 + (x - X.cuts 5) / 23) := by
    simpa [Layout.box, start] using hu
  have hu_lo : (uLoNum : ℝ) / 9420800000 ≤ u := by
    have h1 : (uLoNum : ℝ) / 9420800000 = outerSt p.val := by
      unfold uLoNum stNum outerSt; push_cast; ring
    rw [h1]; exact hp.1.trans hbox.1
  have hu_hi : u ≤ (uHiNum : ℝ) / 9420800000 := by
    have h1 : (uHiNum : ℝ) / 9420800000 = outerEn p.val + za / 23 := by
      unfold uHiNum outerEn za outerXa; push_cast; ring
    rw [h1]
    have hx_sub : x - X.cuts 5 ≤ za := by linarith [hxu.2]
    have hdiv : (x - X.cuts 5) / 23 ≤ za / 23 := div_le_div_of_nonneg_right hx_sub (by norm_num)
    linarith [hbox.2, hp.2]
  have hx_in : x ∈ Icc ((outerXLoE28 j.val : ℝ) / (E28N : ℝ)) ((outerXHiE28 j.val : ℝ) / (E28N : ℝ)) := by
    have hE : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
    have hQ0 : (0 : ℝ) < (outerQ0 : ℝ) := by unfold outerQ0; norm_num
    constructor
    · have h1 : (outerXLoE28 j.val : ℝ) / (E28N : ℝ) ≤ (outerPj j.val : ℝ) / (outerQ0 : ℝ) := by
        unfold outerXLoE28 E28N
        have hnat : (outerPj j.val * 10 ^ 28) / outerQ0 * outerQ0 ≤ outerPj j.val * 10 ^ 28 := Nat.div_mul_le_self _ _
        have hR : (((outerPj j.val * 10 ^ 28) / outerQ0 : ℕ) : ℝ) * (outerQ0 : ℝ) ≤ (outerPj j.val : ℝ) * 10 ^ 28 := by
          exact_mod_cast hnat
        rw [Int.cast_natCast, div_le_div_iff₀ (by norm_num) hQ0]
        linarith [show ((10 ^ 28 : ℕ) : ℝ) = (10 : ℝ) ^ 28 by norm_num]
      have h2 : (outerPj j.val : ℝ) / (outerQ0 : ℝ) = 40.36884 + xa := by
        unfold outerPj outerQ0 xa outerXa; push_cast; ring
      linarith [hxu.1, hXc5.1]
    · unfold outerXHiE28; rw [le_div_iff₀ hE, Int.cast_min, le_min_iff]
      constructor
      · have h1 : ((4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1) : ℕ) : ℝ) / (outerQ0 : ℝ) ≤
            (((((4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1)) * 10 ^ 28 + outerQ0 - 1) / outerQ0 : ℕ) : ℤ) : ℝ) / (E28N : ℝ) := by
          unfold E28N
          have hqpos : 0 < outerQ0 := by unfold outerQ0; norm_num
          have hd := Nat.div_add_mod ((4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1)) * 10 ^ 28 + outerQ0 - 1) outerQ0
          have hm := Nat.mod_lt ((4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1)) * 10 ^ 28 + outerQ0 - 1) hqpos
          have hnat : (4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1)) * 10 ^ 28 ≤
              (((4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1)) * 10 ^ 28 + outerQ0 - 1) / outerQ0) * outerQ0 := by
            rw [mul_comm] at hd; omega
          have hR : ((4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1) : ℕ) : ℝ) * 10 ^ 28 ≤
              ((((4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1)) * 10 ^ 28 + outerQ0 - 1) / outerQ0 : ℕ) : ℝ) * (outerQ0 : ℝ) := by
            exact_mod_cast hnat
          rw [Int.cast_natCast, div_le_div_iff₀ hQ0 (by norm_num)]
          linarith [show ((10 ^ 28 : ℕ) : ℝ) = (10 : ℝ) ^ 28 by norm_num]
        have h2 : ((4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1) : ℕ) : ℝ) / (outerQ0 : ℝ) = 40.37449 + za := by
          unfold outerQ0 za outerXa; push_cast; ring
        have h3 : x ≤ (((((4037449 * 1024 + 916516 * (j.val + 1) * (j.val + 1)) * 10 ^ 28 + outerQ0 - 1) / outerQ0 : ℕ) : ℤ) : ℝ) / (E28N : ℝ) := by
          linarith [hxu.2, hXc5.2]
        exact (le_div_iff₀ hE).mp h3
      · have h47 : ((495340000000000000000000000000 : ℤ) : ℝ) = 49.534 * (E28N : ℝ) := by unfold E28N; norm_num
        rw [h47]; exact mul_le_mul_of_nonneg_right hxend.le hE.le
  have hv_in := chebBoxCheck_sound hcb_ok (outerX_le j) (outerX_subL j) (outerX_subR j) hx_in
  have h2uSc : (0 : ℝ) < 2 * 9420800000 * (SC64 : ℝ) := mul_pos (by norm_num) hsc64
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hR : 2 * (blk.mLo : ℝ) * 9420800000 ≤ (uLoNum : ℝ) * (SC64 : ℝ) + (vLo64 : ℝ) * 9420800000 := by exact_mod_cast hmLo
    unfold val64 at hv_in ⊢
    have h1 : (blk.mLo : ℝ) / (SC64 : ℝ) ≤ ((uLoNum : ℝ) / 9420800000 + (vLo64 : ℝ) / (SC64 : ℝ)) / 2 := by
      rw [show ((uLoNum : ℝ) / 9420800000 + (vLo64 : ℝ) / (SC64 : ℝ)) / 2 =
          ((uLoNum : ℝ) * (SC64 : ℝ) + (vLo64 : ℝ) * 9420800000) / (2 * 9420800000 * (SC64 : ℝ)) by
            field_simp [hsc64.ne'] ]
      rw [div_le_div_iff₀ hsc64 h2uSc]
      have := mul_le_mul_of_nonneg_right hR hsc64.le; linarith
    linarith [hv_in.1]
  · have hR : (uHiNum : ℝ) * (SC64 : ℝ) + (vHi64 : ℝ) * 9420800000 ≤ 2 * (blk.mHi : ℝ) * 9420800000 := by exact_mod_cast hmHi
    unfold val64 at hv_in ⊢
    have h1 : ((uHiNum : ℝ) / 9420800000 + (vHi64 : ℝ) / (SC64 : ℝ)) / 2 ≤ (blk.mHi : ℝ) / (SC64 : ℝ) := by
      rw [show ((uHiNum : ℝ) / 9420800000 + (vHi64 : ℝ) / (SC64 : ℝ)) / 2 =
          ((uHiNum : ℝ) * (SC64 : ℝ) + (vHi64 : ℝ) * 9420800000) / (2 * 9420800000 * (SC64 : ℝ)) by
            field_simp [hsc64.ne'] ]
      rw [div_le_div_iff₀ h2uSc hsc64]
      have := mul_le_mul_of_nonneg_right hR hsc64.le; linarith
    linarith [hv_in.2]
  · have hR1 : (uHiNum : ℝ) * (SC64 : ℝ) ≤ (vLo64 : ℝ) * 9420800000 + 2 * (blk.rMax : ℝ) * 9420800000 := by exact_mod_cast hr1
    have hR2 : (vHi64 : ℝ) * 9420800000 ≤ (uLoNum : ℝ) * (SC64 : ℝ) + 2 * (blk.rMax : ℝ) * 9420800000 := by exact_mod_cast hr2
    unfold val64 at hv_in ⊢
    have h1 : ((uHiNum : ℝ) / 9420800000 - (vLo64 : ℝ) / (SC64 : ℝ)) / 2 ≤ (blk.rMax : ℝ) / (SC64 : ℝ) := by
      rw [show ((uHiNum : ℝ) / 9420800000 - (vLo64 : ℝ) / (SC64 : ℝ)) / 2 =
          ((uHiNum : ℝ) * (SC64 : ℝ) - (vLo64 : ℝ) * 9420800000) / (2 * 9420800000 * (SC64 : ℝ)) by
            field_simp [hsc64.ne'] ]
      rw [div_le_div_iff₀ h2uSc hsc64]
      have := mul_le_mul_of_nonneg_right hR1 hsc64.le; linarith
    have h2 : ((vHi64 : ℝ) / (SC64 : ℝ) - (uLoNum : ℝ) / 9420800000) / 2 ≤ (blk.rMax : ℝ) / (SC64 : ℝ) := by
      rw [show ((vHi64 : ℝ) / (SC64 : ℝ) - (uLoNum : ℝ) / 9420800000) / 2 =
          ((vHi64 : ℝ) * 9420800000 - (uLoNum : ℝ) * (SC64 : ℝ)) / (2 * 9420800000 * (SC64 : ℝ)) by
            field_simp [hsc64.ne'] ]
      rw [div_le_div_iff₀ h2uSc hsc64]
      have := mul_le_mul_of_nonneg_right hR2 hsc64.le; linarith
    rw [div_le_iff₀ (by norm_num : (0 : ℝ) < 2), abs_le]; constructor <;> linarith [hv_in.1, hv_in.2]
  · refine score_lower_of_dd ok stat hX 6 hx6 fun t ht => ?_
    have hc6 : large.coeff 6 (0 : Fin 26) = (447257919574348988205615322336 : ℝ) / 10 ^ 28 := by
      rw [large_coeff_eq_e28]
      have hc : coefficients 6 0 = 447257919574348988205615322336 := rfl
      rw [hc]; unfold E28N; norm_num
    set z := t - large.coeff 6 (0 : Fin 26)
    have ht_lo : 44.57489 ≤ t := by
      have hv_min : 44.57489 ≤ large.curve 6 x := by
        have h44 : (44.57489 : ℝ) ≤ val64 vLo64 := by
          unfold val64
          have hR : 4457489 * (SC64 : ℝ) ≤ (vLo64 : ℝ) * 100000 := by exact_mod_cast hvLo44
          rw [le_div_iff₀ hsc64]; linarith
        linarith [hv_in.1]
      have hu_min : 44.57489 ≤ u := by
        have h44 : (44.57489 : ℝ) ≤ X.outgoing 6 := (hX.2 6).1
        linarith [hbox.1]
      have hmin : min (large.curve 6 x) u ≤ t := ht.1
      exact (le_min hv_min hu_min).trans hmin
    have ht_hi : z ≤ (z192 : ℝ) / (SC192 : ℝ) := by
      have ht_le : t ≤ max ((uHiNum : ℝ) / 9420800000) (val64 vHi64) :=
        ht.2.trans (max_le (hv_in.2.trans (le_max_right _ _)) (hu_hi.trans (le_max_left _ _)))
      unfold z z192 zHiUpper192
      rw [hc6, Int.cast_sub, sub_div]
      have hu_up : (uHiNum : ℝ) / 9420800000 ≤ (((uHiNum * SC192 + 9420800000 - 1) / 9420800000 : ℕ) : ℝ) / (SC192 : ℝ) := by
        have hd := Nat.div_add_mod (uHiNum * SC192 + 9420800000 - 1) 9420800000
        have hm := Nat.mod_lt (uHiNum * SC192 + 9420800000 - 1) (by norm_num : 0 < 9420800000)
        have hnat : uHiNum * SC192 ≤ ((uHiNum * SC192 + 9420800000 - 1) / 9420800000) * 9420800000 := by
          rw [mul_comm] at hd; omega
        have hR : (uHiNum : ℝ) * (SC192 : ℝ) ≤ (((uHiNum * SC192 + 9420800000 - 1) / 9420800000 : ℕ) : ℝ) * 9420800000 := by
          exact_mod_cast hnat
        rw [div_le_div_iff₀ (by norm_num) hsc192]; linarith
      have hv_up : val64 vHi64 = (((vHi64 <<< 128 : ℕ) : ℝ)) / (SC192 : ℝ) := by
        unfold val64; rw [sc64_real_eq, sc192_real_eq, Nat.shiftLeft_eq, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
        have h192 : (2 : ℝ) ^ 192 = (2 : ℝ) ^ 64 * (2 : ℝ) ^ 128 := by rw [← pow_add]
        rw [h192]; field_simp
      have hm_up : max ((uHiNum : ℝ) / 9420800000) (val64 vHi64) ≤
          ((max ((uHiNum * SC192 + 9420800000 - 1) / 9420800000) (vHi64 <<< 128) : ℕ) : ℝ) / (SC192 : ℝ) := by
        rw [Nat.cast_max]
        refine max_le ?_ ?_
        · exact hu_up.trans (div_le_div_of_nonneg_right (le_max_left _ _) hsc192.le)
        · exact (le_of_eq hv_up).trans (div_le_div_of_nonneg_right (le_max_right _ _) hsc192.le)
      have hc0_dn : (((447257919574348988205615322336 * SC192) / (10 ^ 28) : ℕ) : ℝ) / (SC192 : ℝ) ≤ (447257919574348988205615322336 : ℝ) / 10 ^ 28 := by
        have hnat : ((447257919574348988205615322336 * SC192) / 10 ^ 28) * 10 ^ 28 ≤ 447257919574348988205615322336 * SC192 := Nat.div_mul_le_self _ _
        have hR : (((447257919574348988205615322336 * SC192) / 10 ^ 28 : ℕ) : ℝ) * 10 ^ 28 ≤ 447257919574348988205615322336 * (SC192 : ℝ) := by
          exact_mod_cast hnat
        rw [div_le_div_iff₀ hsc192 (by norm_num)]; linarith
      rw [Int.cast_natCast, Int.cast_natCast]; linarith
    have hz_in : z ∈ Icc (-(8 / 20 : ℝ)) (8 / 20) := by
      have hz2R : 20 * (z192 : ℝ) ≤ 8 * (SC192 : ℝ) := by
        have h := Int.cast_le (R := ℝ) |>.mpr hz2; push_cast at h; exact h
      have hz_le35 : (z192 : ℝ) / (SC192 : ℝ) ≤ 8 / 20 := by
        rw [div_le_iff₀ hsc192]; linarith
      constructor
      · unfold z; rw [hc6]; linarith
      · linarith
    have hz192_in : (z192 : ℝ) / (SC192 : ℝ) ∈ Icc (-(8 / 20 : ℝ)) (8 / 20) := by
      have h1 : -(8 * (SC192 : ℝ)) ≤ 20 * (z192 : ℝ) := by
        have h := Int.cast_le (R := ℝ) |>.mpr hz1; push_cast at h; exact h
      have h2 : 20 * (z192 : ℝ) ≤ 8 * (SC192 : ℝ) := by
        have h := Int.cast_le (R := ℝ) |>.mpr hz2; push_cast at h; exact h
      constructor <;> [rw [le_div_iff₀ hsc192]; rw [div_le_iff₀ hsc192] ] <;> linarith
    have hdd_mono := ddR6_antitone hz_in hz192_in ht_hi
    have hdd_lo := (horner192_sound z192 (ddRList 6)).1
    have hdd_pow : ((horner192 z192 (ddRList 6)).1 : ℝ) / (SC192 : ℝ) ≤ evalPowL (ddRList 6) z :=
      (div_le_div_of_nonneg_right hdd_lo hsc192.le).trans hdd_mono
    have hrf2 := Rfun2_ddRList_40 ok 6 (z := z) (by rw [abs_le]; constructor <;> linarith [hz_in.1, hz_in.2])
    rw [show large.coeff 6 (0 : Fin 26) + z = t by unfold z; ring] at hrf2
    have h2h : 2 * ((h192 : ℝ) / (SC192 : ℝ)) ≤
        ((two25 : ℝ) + ((horner192 z192 (ddRList 6)).1 : ℝ) - (err10 : ℝ)) / (SC192 : ℝ) := by
      have hdiv := ediv_le_div_real (two25 + (horner192 z192 (ddRList 6)).1 - err10) 2 (by norm_num)
      have h1 : 2 * (h192 : ℝ) ≤ (two25 : ℝ) + ((horner192 z192 (ddRList 6)).1 : ℝ) - (err10 : ℝ) := by
        unfold h192; push_cast at hdiv; linarith
      rw [mul_div_assoc']; exact div_le_div_of_nonneg_right h1 hsc192.le
    have h2_25 : (two25 : ℝ) / (SC192 : ℝ) ≤ 2 / 25 := by
      unfold two25
      have hnat : 25 * ((2 * SC192) / 25) ≤ 2 * SC192 := Nat.mul_div_le _ _
      have hR : 25 * (((2 * SC192) / 25 : ℕ) : ℝ) ≤ 2 * (SC192 : ℝ) := by exact_mod_cast hnat
      rw [div_le_iff₀ hsc192, Int.cast_natCast]; linarith
    have h1e10 : (1e-10 : ℝ) ≤ (err10 : ℝ) / (SC192 : ℝ) := by
      unfold err10
      have hnat : SC192 ≤ 10 ^ 10 * ((SC192 + 10 ^ 10 - 1) / 10 ^ 10) := by
        have hd := Nat.div_add_mod (SC192 + 10 ^ 10 - 1) (10 ^ 10)
        have hm := Nat.mod_lt (SC192 + 10 ^ 10 - 1) (by norm_num : 0 < 10 ^ 10)
        omega
      have hR : (SC192 : ℝ) ≤ 10 ^ 10 * (((SC192 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℝ) := by exact_mod_cast hnat
      rw [le_div_iff₀ hsc192, Int.cast_natCast]; linarith
    rw [sub_div, add_div] at h2h
    linarith [(abs_le.mp hrf2).1]

set_option maxHeartbeats 3400000 in
theorem outerParts_spec (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (p : Fin 4)
    (hp : X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val)) :
    let op := outerParts.getD p.val dummyOuterPart
    op.blocks.length = 32 ∧
    val64 op.loP ≤ outerSt p.val ∧
    outerEn p.val + 25 / ((40.36884 : ℝ) * 23) ≤ val64 op.hiP ∧
    OUTER_ALL_LO_DN ≤ op.loP ∧ op.hiP ≤ OUTER_ALL_HI_UP ∧
    ∀ j : Fin 32,
      let blk := op.blocks.getD j.val dummyOuterBlock
      let xa := outerXa j.val
      let za := outerXa (j.val + 1)
      ∃ hLo : ℝ, 0 < hLo ∧
        (∀ x ∈ part X.cuts large.R 6 ∩ Ioo (X.cuts 5 + xa) (X.cuts 5 + za),
          ∀ u, X.box large.R 6 x u →
            val64 blk.mLo ≤ (u + large.curve 6 x) / 2 ∧
            (u + large.curve 6 x) / 2 ≤ val64 blk.mHi ∧
            |u - large.curve 6 x| / 2 ≤ val64 blk.rMax ∧
            hLo * (u - large.curve 6 x) ^ 2 ≤ large.score ValueSecondWitness.t 6 x u) ∧
        ((Q (((40.36884 : ℝ) + xa) / 5) - Q (((40.36884 : ℝ) + za) / 5)) / Q ((40.36884 : ℝ) / 5)) *
          ((sourcePDF 40.37449 / Q ((40.37449 : ℝ) / 5)) / (sourcePDF 40.36884 / Q ((40.36884 : ℝ) / 5))) / hLo ≤
          val64 blk.wUp := by
  intro op
  have hall := checkOuterGrid_ok; unfold checkOuterGrid at hall
  simp only [Bool.and_eq_true] at hall
  have hInfos := hall.1
  have hPart := (List.all_eq_true.mp hall.2) p (List.mem_finRange p)
  simp only [checkOuterPart, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hPart
  obtain ⟨⟨⟨hlen, hloP1, hloP2⟩, hhiP1, hhiP2⟩, hBlks⟩ := hPart
  have hsc64 : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  have hsc192 : (0 : ℝ) < (SC192 : ℝ) := by unfold SC192; norm_num
  have hXc5 : X.cuts 5 ∈ Icc (40.36884 : ℝ) 40.37449 := hX.1 5
  refine ⟨hlen, ?_, ?_, hloP2, hhiP2, fun j => ?_⟩
  · unfold val64 outerSt
    have hR : (op.loP : ℝ) * 400000 ≤ ((4457489 * 4 + 3347 * p.val : ℕ) : ℝ) * (SC64 : ℝ) := by exact_mod_cast hloP1
    push_cast at hR; rw [div_le_div_iff₀ hsc64 (by norm_num)]; linarith
  · unfold val64 outerEn
    have hR : (((4457489 * 4 + 3347 * (p.val + 1)) * 4036884 * 23 + 25 * 400000 * 100000 : ℕ) : ℝ) * (SC64 : ℝ) ≤
        (op.hiP : ℝ) * (400000 * 4036884 * 23) := by exact_mod_cast hhiP1
    push_cast at hR ⊢
    rw [show (4457489 * 4 + 3347 * ((p.val : ℝ) + 1)) / 400000 + 25 / (40.36884 * 23) =
        ((4457489 * 4 + 3347 * ((p.val : ℝ) + 1)) * 4036884 * 23 + 25 * 400000 * 100000) / (400000 * 4036884 * 23) by ring]
    rw [div_le_div_iff₀ (by norm_num) hsc64]; linarith
  · intro blk xa za
    have hB := (List.all_eq_true.mp hBlks) j (List.mem_finRange j)
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hB
    have hj_mem : outerBandInfo j.val ∈ (List.range 32).map outerBandInfo :=
      List.mem_map.mpr ⟨j.val, List.mem_range.mpr j.isLt, rfl⟩
    have hInfo := (List.all_eq_true.mp hInfos) (outerBandInfo j.val) hj_mem
    have hget_info : ((List.range 32).map outerBandInfo).getD j.val (false, 0, 0, 0) = outerBandInfo j.val := by
      rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range j.isLt]
      simp
    rw [hget_info] at hB
    rcases hbi : outerBandInfo j.val with ⟨okI, vLo64, vHi64, qFac220⟩
    rw [hbi] at hB hInfo
    dsimp only at hB hInfo
    unfold outerBandInfo at hbi
    dsimp only at hbi
    simp only [Prod.mk.injEq] at hbi
    obtain ⟨hokI_eq, hvLo_eq, hvHi_eq, hqFac_eq⟩ := hbi
    rw [← hokI_eq] at hInfo
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hInfo
    obtain ⟨⟨⟨⟨⟨hdenPos, hrLoNeg⟩, hrHiNeg⟩, hvLo44⟩, hdecBGe⟩, hsubLe⟩ := hInfo
    obtain ⟨⟨⟨⟨hmLo, hmHi⟩, hr1, hr2⟩, hz1, hz2⟩, hhPos, hwNat⟩ := hB
    clear hall hInfos hBlks hget_info hj_mem hokI_eq hloP1 hloP2 hhiP1 hhiP2 hlen
    set stNum : ℕ := 4457489 * 4 + 3347 * p.val
    set enNum : ℕ := 4457489 * 4 + 3347 * (p.val + 1)
    set uLoNum : ℕ := 23552 * stNum
    set uHiNum : ℕ := 23552 * enNum + 4 * 916516 * (j.val + 1) * (j.val + 1)
    set z192 : ℤ := zHiUpper192 uHiNum vHi64
    set err10 : ℤ := (((SC192 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℤ)
    set two25 : ℤ := (((2 * SC192) / 25 : ℕ) : ℤ)
    set h192 : ℤ := (two25 + (horner192 z192 (ddRList 6)).1 - err10) / 2
    refine ⟨(h192 : ℝ) / (SC192 : ℝ), div_pos (by exact_mod_cast hhPos) hsc192, ?_, ?_⟩
    · have hcb_ok : chebBoxCheck 6 (outerXLoE28 j.val) (outerXHiE28 j.val) vLo64 vHi64 = true := by
        unfold chebBoxCheck; rw [← hvLo_eq, ← hvHi_eq]
        simp only [hdenPos, hrLoNeg, hrHiNeg, Bool.and_self, le_refl, decide_true]
      rw [hvLo_eq] at hvLo44
      exact outerBlock_box_spec ok stat hX p hp j blk vLo64 vHi64 hcb_ok hvLo44 hmLo hmHi hr1 hr2 hz1 hz2
    · exact outerBlock_wUp_spec j blk.wUp qFac220 h192 hdecBGe hsubLe hqFac_eq hhPos hwNat


end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Band6Cert
