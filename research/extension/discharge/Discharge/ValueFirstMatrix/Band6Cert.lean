import Discharge.ValueFirstMatrix.Certificates

/-! Certified Band-6 constants (`MOST_T_SC_UP`, `LEAST_T_SC_DN`, `KEEP_DN`, `LEAST_KEEP_SC_DN`,
`MOST_T_SQRT_UP`, `OUTER_ALL_LO_DN`, `OUTER_ALL_HI_UP`), `ddR6_antitone`, and the 16 × 28
quadratic outer grid `outerParts_spec` for `ValueCells.first.matrix`. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Band6Cert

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
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Certificates

/-! ### 1. Exact Rational Laplace CF Helpers & Band-6 Scalar Constants -/

def rLoRat (p q : ℕ) : ℕ × ℕ :=
  let p2 := p * p; let q2 := q * q
  (q * p * (p2 * p2 + 14 * p2 * q2 + 33 * q2 * q2),
   p2 * p2 * p2 + 15 * p2 * p2 * q2 + 45 * p2 * q2 * q2 + 15 * q2 * q2 * q2)

def rHiRat (p q : ℕ) : ℕ × ℕ :=
  let p2 := p * p; let q2 := q * q
  (q * (p2 * p2 + 9 * p2 * q2 + 8 * q2 * q2),
   p * (p2 * p2 + 10 * p2 * q2 + 15 * q2 * q2))

theorem rLoRat_eq (p q : ℕ) (hq : 0 < q) :
    ((rLoRat p q).1 : ℝ) / ((rLoRat p q).2 : ℝ) =
      (((p : ℝ) / (q : ℝ)) ^ 5 + 14 * ((p : ℝ) / (q : ℝ)) ^ 3 + 33 * ((p : ℝ) / (q : ℝ))) /
      (((p : ℝ) / (q : ℝ)) ^ 6 + 15 * ((p : ℝ) / (q : ℝ)) ^ 4 + 45 * ((p : ℝ) / (q : ℝ)) ^ 2 + 15) := by
  dsimp only [rLoRat]
  have hqR : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr hq
  have hd1 : ((p * p * (p * p) * (p * p) + 15 * (p * p) * (p * p) * (q * q) +
      45 * (p * p) * (q * q) * (q * q) + 15 * (q * q) * (q * q) * (q * q) : ℕ) : ℝ) ≠ 0 := by positivity
  have hd2 : ((p : ℝ) / (q : ℝ)) ^ 6 + 15 * ((p : ℝ) / (q : ℝ)) ^ 4 + 45 * ((p : ℝ) / (q : ℝ)) ^ 2 + 15 ≠ 0 := by
    positivity
  push_cast; field_simp [hqR.ne', hd1, hd2]

theorem rHiRat_eq (p q : ℕ) (hp : 0 < p) (hq : 0 < q) :
    ((rHiRat p q).1 : ℝ) / ((rHiRat p q).2 : ℝ) =
      (((p : ℝ) / (q : ℝ)) ^ 4 + 9 * ((p : ℝ) / (q : ℝ)) ^ 2 + 8) /
      (((p : ℝ) / (q : ℝ)) ^ 5 + 10 * ((p : ℝ) / (q : ℝ)) ^ 3 + 15 * ((p : ℝ) / (q : ℝ))) := by
  dsimp only [rHiRat]
  have hpR : (0 : ℝ) < (p : ℝ) := Nat.cast_pos.mpr hp
  have hqR : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr hq
  have hd1 : ((p * (p * p * (p * p) + 10 * (p * p) * (q * q) + 15 * (q * q) * (q * q)) : ℕ) : ℝ) ≠ 0 := by positivity
  have hd2 : ((p : ℝ) / (q : ℝ)) ^ 5 + 10 * ((p : ℝ) / (q : ℝ)) ^ 3 + 15 * ((p : ℝ) / (q : ℝ)) ≠ 0 := by
    positivity
  push_cast; field_simp [hpR.ne', hqR.ne', hd1, hd2]

theorem tail_bounds_rat {p q : ℕ} (hq : 0 < q) (hge : 40 * q ≤ p) :
    phi (((p : ℝ) / (q : ℝ)) / 5) * (((rLoRat p (5 * q)).1 : ℝ) / ((rLoRat p (5 * q)).2 : ℝ)) ≤
      Q (((p : ℝ) / (q : ℝ)) / 5) ∧
    Q (((p : ℝ) / (q : ℝ)) / 5) ≤
      phi (((p : ℝ) / (q : ℝ)) / 5) * (((rHiRat p (5 * q)).1 : ℝ) / ((rHiRat p (5 * q)).2 : ℝ)) := by
  have h5q : 0 < 5 * q := by omega
  have hp : 0 < p := by omega
  have hqR : (0 : ℝ) < (q : ℝ) := Nat.cast_pos.mpr hq
  have ht_eq : ((p : ℝ) / (q : ℝ)) / 5 = (p : ℝ) / ((5 * q : ℕ) : ℝ) := by push_cast; ring
  have ht8 : (8 : ℝ) ≤ ((p : ℝ) / (q : ℝ)) / 5 := by
    have hR : (40 : ℝ) * (q : ℝ) ≤ (p : ℝ) := by exact_mod_cast hge
    rw [le_div_iff₀ (by norm_num : (0 : ℝ) < 5), le_div_iff₀ hqR]; linarith
  rw [rLoRat_eq p (5 * q) h5q, rHiRat_eq p (5 * q) hp h5q, ← ht_eq]
  exact ⟨by rw [← mul_div_assoc]; exact cf6_le_Q ht8, by rw [← mul_div_assoc]; exact Q_le_cf5 ht8⟩

private theorem rLoRat_pos {p q : ℕ} (hp : 0 < p) (hq : 0 < q) :
    0 < ((rLoRat p q).1 : ℝ) ∧ 0 < ((rLoRat p q).2 : ℝ) := by
  unfold rLoRat
  have h1 : 0 < q * p * (p * p * (p * p) + 14 * (p * p) * (q * q) + 33 * (q * q) * (q * q)) := by positivity
  have h2 : 0 < p * p * (p * p) * (p * p) + 15 * (p * p) * (p * p) * (q * q) +
      45 * (p * p) * (q * q) * (q * q) + 15 * (q * q) * (q * q) * (q * q) := by positivity
  exact ⟨Nat.cast_pos.mpr h1, Nat.cast_pos.mpr h2⟩

private theorem rHiRat_pos {p q : ℕ} (hp : 0 < p) (hq : 0 < q) :
    0 < ((rHiRat p q).1 : ℝ) ∧ 0 < ((rHiRat p q).2 : ℝ) := by
  unfold rHiRat
  have h1 : 0 < q * (p * p * (p * p) + 9 * (p * p) * (q * q) + 8 * (q * q) * (q * q)) := by positivity
  have h2 : 0 < p * (p * p * (p * p) + 10 * (p * p) * (q * q) + 15 * (q * q) * (q * q)) := by positivity
  exact ⟨Nat.cast_pos.mpr h1, Nat.cast_pos.mpr h2⟩

private def checkBand6Scalars : Bool :=
  let sc := ScalarIntegrals.Fixed.scale
  let piC := ScalarIntegrals.Fixed.Pi.constant
  let (rHiTN, rHiTD) := rHiRat 40312 5000
  let (rLoUN, rLoUD) := rLoRat 40432 5000
  let (rHiEN, rHiED) := rHiRat 47550 5000
  let decT := ScalarIntegrals.Fixed.decay 99942656 50000000
  let decU := ScalarIntegrals.Fixed.decay 90253376 50000000
  let decEU := ScalarIntegrals.Fixed.decay 626255876 50000000
  let decK := ScalarIntegrals.Fixed.decay 625000000 ((40312 * 23) ^ 2)
  let okDec := decide (10 ^ 21 < decT ∧ 10 ^ 21 ≤ decU ∧ 10 ^ 21 ≤ decEU ∧ 10 ^ 21 ≤ decK ∧ 1 ≤ piC)
  let okMost := decide ((piC + 1) * sc * rHiTN * SC64 ≤ MOST_T_SC_UP * (10 ^ 90) * (decT - 10 ^ 21) * rHiTD)
  let okLeast := decide (LEAST_T_SC_DN * (10 ^ 90) * (decU + 10 ^ 21) * rLoUD ≤ (piC - 1) * sc * rLoUN * SC64)
  let rNum := sc * rHiED * rLoUN
  let rSub := (decEU + 10 ^ 21) * rHiEN * rLoUD
  let okKeep := decide (rSub ≤ rNum ∧
                        KEEP_DN * sc * sc * rHiED * rLoUN ≤ (rNum - rSub) * (decK - 10 ^ 21) * SC64)
  let okMisc := decide (LEAST_KEEP_SC_DN * SC64 ≤ LEAST_T_SC_DN * KEEP_DN ∧
                        MOST_T_SC_UP * SC64 ≤ MOST_T_SQRT_UP * MOST_T_SQRT_UP ∧
                        OUTER_ALL_LO_DN * 1000 ≤ 44441 * SC64 ∧
                        (44709 * 40312 * 23 + 25000 * 1000) * SC64 ≤ OUTER_ALL_HI_UP * (1000 * 40312 * 23))
  okDec && okMost && okLeast && okKeep && okMisc

set_option maxHeartbeats 2000000 in
private theorem checkBand6Scalars_ok : checkBand6Scalars = true := by decide +kernel

theorem most_t_sc_up_ge :
    Q ((40.312 : ℝ) / 5) * Real.exp (34.5 : ℝ) ≤ val64 MOST_T_SC_UP := by
  have hall := checkBand6Scalars_ok; unfold checkBand6Scalars at hall
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
  have hdecGt : 10 ^ 21 < ScalarIntegrals.Fixed.decay 99942656 50000000 := hall.1.1.1.1.1
  have hmostNat := hall.1.1.1.2
  have htb := (tail_bounds_rat (p := 40312) (q := 1000) (by norm_num) (by norm_num)).2
  have h40 : ((40312 : ℕ) : ℝ) / ((1000 : ℕ) : ℝ) = 40.312 := by norm_num
  rw [h40] at htb
  have hexp_eq : phi (40.312 / 5) * Real.exp 34.5 =
      phi 0 * (Real.exp (-((99942656 : ℝ) / (50000000 : ℝ))))⁻¹ := by
    rw [phi_exp, mul_assoc, ← Real.exp_add, ← Real.exp_neg]; congr 2; norm_num
  have hphi_hi : phi 0 ≤ ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) / 10 ^ 90 := by
    have h := (abs_le.mp ScalarIntegrals.Fixed.Pi.density).1
    push_cast; rw [add_div]; linarith
  have hexp_lo := (decay_exp_bounds (a := 99942656) (b := 50000000) (by norm_num) hdecGt.le).1
  set scS : ℝ := (ScalarIntegrals.Fixed.scale : ℝ)
  set decR : ℝ := ((ScalarIntegrals.Fixed.decay 99942656 50000000 - 10 ^ 21 : ℕ) : ℝ)
  set scR : ℝ := (SC64 : ℝ)
  have hscS : 0 < scS := ScalarIntegrals.Fixed.sreal
  have hscR : 0 < scR := by unfold scR SC64; norm_num
  have hdec_pos : 0 < decR := Nat.cast_pos.mpr (Nat.sub_pos_of_lt hdecGt)
  have hinv : (Real.exp (-((99942656 : ℝ) / (50000000 : ℝ))))⁻¹ ≤ scS / decR := by
    rw [inv_le_comm₀ (Real.exp_pos _) (div_pos hscS hdec_pos), inv_div]; exact hexp_lo
  set rN : ℝ := ((rHiRat 40312 5000).1 : ℝ)
  set rD : ℝ := ((rHiRat 40312 5000).2 : ℝ)
  have hrN : 0 ≤ rN := Nat.cast_nonneg _
  have hrD : 0 < rD := (rHiRat_pos (by norm_num) (by norm_num)).2
  have hR : ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) * scS * rN * scR ≤
      (MOST_T_SC_UP : ℝ) * (10 : ℝ) ^ 90 * decR * rD := by
    have h1 := Nat.cast_le (α := ℝ) |>.mpr hmostNat
    simp only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h1
    exact h1
  have hden : 0 < (10 : ℝ) ^ 90 * decR * rD := mul_pos (mul_pos (by norm_num) hdec_pos) hrD
  calc Q (40.312 / 5) * Real.exp 34.5
      ≤ phi (40.312 / 5) * (rN / rD) * Real.exp 34.5 := mul_le_mul_of_nonneg_right htb (Real.exp_pos _).le
    _ = phi 0 * (Real.exp (-((99942656 : ℝ) / (50000000 : ℝ))))⁻¹ * (rN / rD) := by
        rw [mul_right_comm, hexp_eq]
    _ ≤ (((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) / 10 ^ 90) * (scS / decR) * (rN / rD) := by
        refine mul_le_mul_of_nonneg_right ?_ (div_nonneg hrN hrD.le)
        exact mul_le_mul hphi_hi hinv (inv_nonneg.mpr (Real.exp_pos _).le) (div_nonneg (Nat.cast_nonneg _) (by norm_num))
    _ ≤ (MOST_T_SC_UP : ℝ) / scR := by
        rw [show (((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) / 10 ^ 90) * (scS / decR) * (rN / rD) =
            (((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) * scS * rN) / ((10 : ℝ) ^ 90 * decR * rD) by ring]
        rw [div_le_div_iff₀ hden hscR]; linarith

theorem least_t_sc_dn_le :
    val64 LEAST_T_SC_DN ≤ Q ((40.432 : ℝ) / 5) * Real.exp (34.5 : ℝ) := by
  have hall := checkBand6Scalars_ok; unfold checkBand6Scalars at hall
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
  have hdecGe : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay 90253376 50000000 := hall.1.1.1.1.2.1
  have hpiGe : 1 ≤ ScalarIntegrals.Fixed.Pi.constant := hall.1.1.1.1.2.2.2.2
  have hleastNat := hall.1.1.2
  have htb := (tail_bounds_rat (p := 40432) (q := 1000) (by norm_num) (by norm_num)).1
  have h40 : ((40432 : ℕ) : ℝ) / ((1000 : ℕ) : ℝ) = 40.432 := by norm_num
  rw [h40] at htb
  have hexp_eq : phi (40.432 / 5) * Real.exp 34.5 =
      phi 0 * (Real.exp (-((90253376 : ℝ) / (50000000 : ℝ))))⁻¹ := by
    rw [phi_exp, mul_assoc, ← Real.exp_add, ← Real.exp_neg]; congr 2; norm_num
  have hphi_lo : ((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) / 10 ^ 90 ≤ phi 0 := by
    have h := (abs_le.mp ScalarIntegrals.Fixed.Pi.density).2
    rw [Nat.cast_sub hpiGe]; push_cast; rw [sub_div]; linarith
  have hexp_hi := (decay_exp_bounds (a := 90253376) (b := 50000000) (by norm_num) hdecGe).2
  set scS : ℝ := (ScalarIntegrals.Fixed.scale : ℝ)
  set decR : ℝ := ((ScalarIntegrals.Fixed.decay 90253376 50000000 + 10 ^ 21 : ℕ) : ℝ)
  set scR : ℝ := (SC64 : ℝ)
  have hscS : 0 < scS := ScalarIntegrals.Fixed.sreal
  have hscR : 0 < scR := by unfold scR SC64; norm_num
  have hdec_pos : 0 < decR := Nat.cast_pos.mpr (by omega)
  have hinv : scS / decR ≤ (Real.exp (-((90253376 : ℝ) / (50000000 : ℝ))))⁻¹ := by
    rw [le_inv_comm₀ (div_pos hscS hdec_pos) (Real.exp_pos _), inv_div]; exact hexp_hi
  set rN : ℝ := ((rLoRat 40432 5000).1 : ℝ)
  set rD : ℝ := ((rLoRat 40432 5000).2 : ℝ)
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
    _ ≤ phi 0 * (Real.exp (-((90253376 : ℝ) / (50000000 : ℝ))))⁻¹ * (rN / rD) := by
        refine mul_le_mul_of_nonneg_right ?_ (div_nonneg hrN hrD.le)
        exact mul_le_mul hphi_lo hinv (div_nonneg hscS.le hdec_pos.le) (phi_pos 0).le
    _ = phi (40.432 / 5) * (rN / rD) * Real.exp 34.5 := by rw [← hexp_eq]; ring
    _ ≤ Q (40.432 / 5) * Real.exp 34.5 := mul_le_mul_of_nonneg_right htb (Real.exp_pos _).le

theorem keep_dn_le :
    val64 KEEP_DN ≤ (1 - Q ((47.55 : ℝ) / 5) / Q ((40.432 : ℝ) / 5)) *
      Real.exp (-((25 / ((40.312 : ℝ) * 23)) ^ 2)) := by
  have hall := checkBand6Scalars_ok; unfold checkBand6Scalars at hall
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hall
  have hdecEUGe : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay 626255876 50000000 := hall.1.1.1.1.2.2.1
  have hdecKGe : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay 625000000 ((40312 * 23) ^ 2) := hall.1.1.1.1.2.2.2.1
  have hrSubLe := hall.1.2.1
  have hkeepNat := hall.1.2.2
  have htbE := (tail_bounds_rat (p := 47550) (q := 1000) (by norm_num) (by norm_num)).2
  have htbU := (tail_bounds_rat (p := 40432) (q := 1000) (by norm_num) (by norm_num)).1
  have h47 : ((47550 : ℕ) : ℝ) / ((1000 : ℕ) : ℝ) = 47.55 := by norm_num
  have h40 : ((40432 : ℕ) : ℝ) / ((1000 : ℕ) : ℝ) = 40.432 := by norm_num
  rw [h47] at htbE; rw [h40] at htbU
  have hdecEU := (decay_exp_bounds (a := 626255876) (b := 50000000) (by norm_num) hdecEUGe).2
  have hdecK := (decay_exp_bounds (a := 625000000) (b := (40312 * 23) ^ 2) (by norm_num) hdecKGe).1
  have hrat_eq : (25 / ((40.312 : ℝ) * 23)) ^ 2 = ((625000000 : ℕ) : ℝ) / ((((40312 * 23) ^ 2 : ℕ) : ℝ)) := by norm_num
  rw [hrat_eq]
  have hphi_ratio : phi (47.55 / 5) / phi (40.432 / 5) = Real.exp (-(((626255876 : ℕ) : ℝ) / ((50000000 : ℕ) : ℝ))) := by
    rw [phi_exp (47.55 / 5), phi_exp (40.432 / 5), mul_div_mul_left _ _ (phi_pos 0).ne', ← Real.exp_sub]
    congr 1; norm_num
  set scS : ℝ := (ScalarIntegrals.Fixed.scale : ℝ)
  set scR : ℝ := (SC64 : ℝ)
  have hscS : 0 < scS := ScalarIntegrals.Fixed.sreal
  have hscR : 0 < scR := by unfold scR SC64; norm_num
  set eN : ℝ := ((rHiRat 47550 5000).1 : ℝ); set eD : ℝ := ((rHiRat 47550 5000).2 : ℝ)
  set uN : ℝ := ((rLoRat 40432 5000).1 : ℝ); set uD : ℝ := ((rLoRat 40432 5000).2 : ℝ)
  have heN : 0 < eN := (rHiRat_pos (by norm_num) (by norm_num)).1
  have heD : 0 < eD := (rHiRat_pos (by norm_num) (by norm_num)).2
  have huN : 0 < uN := (rLoRat_pos (by norm_num) (by norm_num)).1
  have huD : 0 < uD := (rLoRat_pos (by norm_num) (by norm_num)).2
  have hQ_ratio : Q (47.55 / 5) / Q (40.432 / 5) ≤
      (((ScalarIntegrals.Fixed.decay 626255876 50000000 + 10 ^ 21 : ℕ) : ℝ) * eN * uD) / (scS * eD * uN) := by
    have h1 : Q (47.55 / 5) / Q (40.432 / 5) ≤ (phi (47.55 / 5) * (eN / eD)) / (phi (40.432 / 5) * (uN / uD)) :=
      div_le_div₀ (mul_nonneg (phi_pos _).le (div_nonneg heN.le heD.le)) htbE
        (mul_pos (phi_pos _) (div_pos huN huD)) htbU
    have h2 : (phi (47.55 / 5) * (eN / eD)) / (phi (40.432 / 5) * (uN / uD)) =
        Real.exp (-(((626255876 : ℕ) : ℝ) / ((50000000 : ℕ) : ℝ))) * (eN * uD / (eD * uN)) := by
      rw [← hphi_ratio]; field_simp [heD.ne', huN.ne', huD.ne', (phi_pos _).ne']
    rw [h2] at h1
    calc Q (47.55 / 5) / Q (40.432 / 5)
        ≤ Real.exp (-(((626255876 : ℕ) : ℝ) / ((50000000 : ℕ) : ℝ))) * (eN * uD / (eD * uN)) := h1
      _ ≤ (((ScalarIntegrals.Fixed.decay 626255876 50000000 + 10 ^ 21 : ℕ) : ℝ) / scS) * (eN * uD / (eD * uN)) :=
          mul_le_mul_of_nonneg_right hdecEU (div_nonneg (mul_nonneg heN.le huD.le) (mul_nonneg heD.le huN.le))
      _ = (((ScalarIntegrals.Fixed.decay 626255876 50000000 + 10 ^ 21 : ℕ) : ℝ) * eN * uD) / (scS * eD * uN) := by ring
  set decKR : ℝ := ((ScalarIntegrals.Fixed.decay 625000000 ((40312 * 23) ^ 2) - 10 ^ 21 : ℕ) : ℝ)
  set rNumR : ℝ := scS * eD * uN
  set rSubR : ℝ := ((ScalarIntegrals.Fixed.decay 626255876 50000000 + 10 ^ 21 : ℕ) : ℝ) * eN * uD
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
  have h1sub : (rNumR - rSubR) / rNumR ≤ 1 - Q (47.55 / 5) / Q (40.432 / 5) := by
    rw [sub_div, div_self hrNum_pos.ne']; linarith
  calc (KEEP_DN : ℝ) / scR
      ≤ ((rNumR - rSubR) / rNumR) * (decKR / scS) := by
        rw [div_mul_div_comm, div_le_div_iff₀ hscR (mul_pos hrNum_pos hscS)]
        linarith [show (KEEP_DN : ℝ) * (rNumR * scS) = (KEEP_DN : ℝ) * scS * scS * eD * uN by unfold rNumR; ring]
    _ ≤ (1 - Q (47.55 / 5) / Q (40.432 / 5)) * Real.exp (-(((625000000 : ℕ) : ℝ) / ((((40312 * 23) ^ 2 : ℕ) : ℝ)))) :=
        mul_le_mul h1sub hdecK (div_nonneg (Nat.cast_nonneg _) hscS.le)
          ((div_nonneg (sub_nonneg.mpr hrSub_le) hrNum_pos.le).trans h1sub)

theorem band6_misc_bounds :
    val64 LEAST_KEEP_SC_DN ≤ val64 LEAST_T_SC_DN * val64 KEEP_DN ∧
    Real.sqrt (val64 MOST_T_SC_UP) ≤ val64 MOST_T_SQRT_UP ∧
    val64 OUTER_ALL_LO_DN ≤ 44.441 ∧
    44.709 + 25 / ((40.312 : ℝ) * 23) ≤ val64 OUTER_ALL_HI_UP := by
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
    have hR : (OUTER_ALL_LO_DN : ℝ) * 1000 ≤ 44441 * (SC64 : ℝ) := by exact_mod_cast h3
    rw [div_le_iff₀ hscR]; linarith
  · unfold val64
    have hR : ((44709 * 40312 * 23 + 25000 * 1000 : ℕ) : ℝ) * (SC64 : ℝ) ≤
        (OUTER_ALL_HI_UP : ℝ) * (1000 * 40312 * 23) := by exact_mod_cast h4
    push_cast at hR
    rw [le_div_iff₀ hscR]; linarith

/-! ### 2. `ddR6_antitone` on `[-3/10, 3/10]` -/

private def checkDdR6Antitone : Bool :=
  let d1 := derivRawL (ddRList 6)
  let c0 : ℤ := d1.headD 0
  let tailB : ℕ := hornerAbsUp 7 20 (0 :: d1.tail)
  decide (c0 + (tailB : ℤ) ≤ 0)

set_option maxHeartbeats 2000000 in
private theorem checkDdR6Antitone_ok : checkDdR6Antitone = true := by decide +kernel

theorem ddR6_antitone : AntitoneOn (evalPowL (ddRList 6)) (Icc (-(7 / 20 : ℝ)) (7 / 20)) := by
  have hchk := checkDdR6Antitone_ok; unfold checkDdR6Antitone at hchk
  simp only [decide_eq_true_eq] at hchk
  have hsc : (0 : ℝ) < (SC100 : ℝ) := by unfold SC100; norm_num
  have hd_le : ∀ z ∈ Icc (-(7 / 20 : ℝ)) (7 / 20), deriv (evalPowL (ddRList 6)) z ≤ 0 := fun z hz => by
    have hd := (hasDerivAt_evalRawL (ddRList 6) z).div_const (SC100 : ℝ)
    rw [show (fun t => evalRawL (ddRList 6) t / (SC100 : ℝ)) = evalPowL (ddRList 6) from rfl] at hd
    rw [hd.deriv]
    refine div_nonpos_of_nonpos_of_nonneg ?_ hsc.le
    set d1 := derivRawL (ddRList 6)
    have hsp : evalRawL d1 z = ((d1.headD 0 : ℤ) : ℝ) + evalRawL (0 :: d1.tail) z := by
      cases d1 with
      | nil => simp [evalRawL]
      | cons a as => simp [evalRawL]
    have htail := abs_evalRawL_le_horner 7 20 (by norm_num) (0 :: d1.tail) (abs_le.mpr hz)
    have hR : ((d1.headD 0 : ℤ) : ℝ) + ((hornerAbsUp 7 20 (0 :: d1.tail) : ℕ) : ℝ) ≤ 0 := by
      have h1 : (d1.headD 0 + (hornerAbsUp 7 20 (0 :: d1.tail) : ℤ) : ℤ) ≤ 0 := hchk
      have h2 : ((d1.headD 0 + (hornerAbsUp 7 20 (0 :: d1.tail) : ℤ) : ℤ) : ℝ) ≤ 0 := by exact_mod_cast h1
      push_cast at h2; exact h2
    linarith [(abs_le.mp htail).2]
  exact antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    (fun z _ => ((hasDerivAt_evalRawL (ddRList 6) z).div_const (SC100 : ℝ)).continuousAt.continuousWithinAt)
    (fun z _ => ((hasDerivAt_evalRawL (ddRList 6) z).div_const (SC100 : ℝ)).differentiableAt.differentiableWithinAt)
    (fun z hz => hd_le z (interior_subset hz))

/-! ### 3. 16 × 28 Quadratic Outer Grid (`outerParts_spec`) -/

noncomputable def outerSt (p : ℕ) : ℝ := (44441 * 16 + 268 * (p : ℝ)) / 16000
noncomputable def outerEn (p : ℕ) : ℝ := (44441 * 16 + 268 * ((p + 1 : ℕ) : ℝ)) / 16000
noncomputable def outerXa (j : ℕ) : ℝ := (3619 * ((j : ℝ) ^ 2)) / 392000

def outerPj (j : ℕ) : ℕ := 15802304 + 3619 * j * j
def outerQ0 : ℕ := 392000

private def outerXLoE15 (j : ℕ) : ℤ := ((outerPj j * 10 ^ 15) / outerQ0 : ℕ)
private def outerXHiE15 (j : ℕ) : ℤ :=
  min ((((40432 * 392 + 3619 * (j + 1) * (j + 1)) * 10 ^ 15 + outerQ0 - 1) / outerQ0 : ℕ) : ℤ) 47550000000000000

/-- 100-bit exact integer interval multiplication by `z100 / 2^100`. -/
def mulZ100 (z100 : ℤ) (iv : ℤ × ℤ) : ℤ × ℤ :=
  let (lo, hi) := iv
  if z100 ≥ 0 then
    ((z100 * lo) / SC100Z, (z100 * hi + SC100Z - 1) / SC100Z)
  else
    ((z100 * hi) / SC100Z, (z100 * lo + SC100Z - 1) / SC100Z)

/-- 100-bit exact integer interval Horner evaluation of `evalRawL cs (z100 / 2^100)`. -/
def horner100 (z100 : ℤ) : List ℤ → ℤ × ℤ
  | [] => (0, 0)
  | c :: cs => let (lo, hi) := mulZ100 z100 (horner100 z100 cs); (c + lo, c + hi)

private theorem ediv_le_div_real (a d : ℤ) (hd : 0 < d) :
    ((a / d : ℤ) : ℝ) ≤ (a : ℝ) / (d : ℝ) := by
  have h1 := Int.mul_ediv_add_emod a d
  have h2 : 0 ≤ a % d := Int.emod_nonneg a (by omega)
  have hR1 : (d : ℝ) * ((a / d : ℤ) : ℝ) + ((a % d : ℤ) : ℝ) = (a : ℝ) := by exact_mod_cast h1
  have hR2 : (0 : ℝ) ≤ ((a % d : ℤ) : ℝ) := by exact_mod_cast h2
  have hdR : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  rw [le_div_iff₀ hdR]; linarith

private theorem div_le_ediv_ceil_real (a d : ℤ) (hd : 0 < d) :
    (a : ℝ) / (d : ℝ) ≤ (((a + d - 1) / d : ℤ) : ℝ) := by
  have h1 := Int.mul_ediv_add_emod (a + d - 1) d
  have h2 : (a + d - 1) % d < d := Int.emod_lt_of_pos (a + d - 1) hd
  have hR1 : (d : ℝ) * (((a + d - 1) / d : ℤ) : ℝ) + (((a + d - 1) % d : ℤ) : ℝ) = (a : ℝ) + (d : ℝ) - 1 := by
    exact_mod_cast h1
  have hR2 : (((a + d - 1) % d : ℤ) : ℝ) ≤ (d : ℝ) - 1 := by
    have : (a + d - 1) % d ≤ d - 1 := by omega
    exact_mod_cast this
  have hdR : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  rw [div_le_iff₀ hdR]; linarith

theorem horner100_sound (z100 : ℤ) (cs : List ℤ) :
    ((horner100 z100 cs).1 : ℝ) ≤ evalRawL cs ((z100 : ℝ) / (SC100 : ℝ)) ∧
    evalRawL cs ((z100 : ℝ) / (SC100 : ℝ)) ≤ ((horner100 z100 cs).2 : ℝ) := by
  have hd : (0 : ℤ) < SC100Z := by unfold SC100Z SC100; norm_num
  have hSCeq : (SC100Z : ℝ) = (SC100 : ℝ) := by unfold SC100Z; norm_cast
  have hSCpos : (0 : ℝ) < (SC100 : ℝ) := by unfold SC100; norm_num
  induction cs with
  | nil => simp [horner100, evalRawL]
  | cons c cs ih =>
    simp only [horner100, evalRawL, mulZ100]
    set lo := (horner100 z100 cs).1
    set hi := (horner100 z100 cs).2
    split_ifs with hz
    · have hzR : (0 : ℝ) ≤ (z100 : ℝ) := by exact_mod_cast hz
      have h1 : (((z100 * lo) / SC100Z : ℤ) : ℝ) ≤ ((z100 : ℝ) / (SC100 : ℝ)) * (lo : ℝ) := by
        have := ediv_le_div_real (z100 * lo) SC100Z hd
        rw [hSCeq, Int.cast_mul, mul_div_right_comm] at this; exact this
      have h2 : ((z100 : ℝ) / (SC100 : ℝ)) * (hi : ℝ) ≤ (((z100 * hi + SC100Z - 1) / SC100Z : ℤ) : ℝ) := by
        have := div_le_ediv_ceil_real (z100 * hi) SC100Z hd
        rw [hSCeq, Int.cast_mul, mul_div_right_comm] at this; exact this
      have hm1 : ((z100 : ℝ) / (SC100 : ℝ)) * (lo : ℝ) ≤ ((z100 : ℝ) / (SC100 : ℝ)) * evalRawL cs ((z100 : ℝ) / (SC100 : ℝ)) :=
        mul_le_mul_of_nonneg_left ih.1 (div_nonneg hzR hSCpos.le)
      have hm2 : ((z100 : ℝ) / (SC100 : ℝ)) * evalRawL cs ((z100 : ℝ) / (SC100 : ℝ)) ≤ ((z100 : ℝ) / (SC100 : ℝ)) * (hi : ℝ) :=
        mul_le_mul_of_nonneg_left ih.2 (div_nonneg hzR hSCpos.le)
      constructor <;> (push_cast; linarith)
    · have hzR : (z100 : ℝ) ≤ 0 := by
        have : z100 ≤ 0 := by omega
        exact_mod_cast this
      have h1 : (((z100 * hi) / SC100Z : ℤ) : ℝ) ≤ ((z100 : ℝ) / (SC100 : ℝ)) * (hi : ℝ) := by
        have := ediv_le_div_real (z100 * hi) SC100Z hd
        rw [hSCeq, Int.cast_mul, mul_div_right_comm] at this; exact this
      have h2 : ((z100 : ℝ) / (SC100 : ℝ)) * (lo : ℝ) ≤ (((z100 * lo + SC100Z - 1) / SC100Z : ℤ) : ℝ) := by
        have := div_le_ediv_ceil_real (z100 * lo) SC100Z hd
        rw [hSCeq, Int.cast_mul, mul_div_right_comm] at this; exact this
      have hm1 : ((z100 : ℝ) / (SC100 : ℝ)) * (hi : ℝ) ≤ ((z100 : ℝ) / (SC100 : ℝ)) * evalRawL cs ((z100 : ℝ) / (SC100 : ℝ)) :=
        mul_le_mul_of_nonpos_left ih.2 (div_nonpos_of_nonpos_of_nonneg hzR hSCpos.le)
      have hm2 : ((z100 : ℝ) / (SC100 : ℝ)) * evalRawL cs ((z100 : ℝ) / (SC100 : ℝ)) ≤ ((z100 : ℝ) / (SC100 : ℝ)) * (lo : ℝ) :=
        mul_le_mul_of_nonpos_left ih.1 (div_nonpos_of_nonpos_of_nonneg hzR hSCpos.le)
      constructor <;> (push_cast; linarith)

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
    (rHiRat 40312 5000).1 * (rLoRat 40432 5000).2

def outerDenAll (j : ℕ) : ℕ :=
  ScalarIntegrals.Fixed.scale * (rHiRat (outerPj j) (5 * outerQ0)).2 *
    (rLoRat (outerPj (j + 1)) (5 * outerQ0)).2 * (rLoRat (outerPj 0) (5 * outerQ0)).1 *
    (rHiRat 40312 5000).2 * (rLoRat 40432 5000).1

def outerBandInfo (j : ℕ) : Bool × ℕ × ℕ × ℕ :=
  let lR := ValueFirstPrice.lRefE15 6
  let rR := ValueFirstPrice.rRefE15 6
  let denR := intDiv15Iv (rR - lR)
  let xLoE := outerXLoE15 j
  let xHiE := outerXHiE15 j
  let uLo := (intDiv15Iv (2 * xLoE - lR - rR)).divPos denR
  let uHi := (intDiv15Iv (2 * xHiE - lR - rR)).divPos denR
  let cAll := smallCoeffIv 6
  let rLo := chebEvalIv 16 cAll uLo
  let rHi := chebEvalIv 16 cAll uHi
  let vLo64 := rLo.lo.mag <<< 24
  let vHi64 := rHi.hi.mag <<< 24
  let okV := isPosIv denR && !rLo.lo.neg && !rHi.hi.neg && decide (44441 * SC64 ≤ vLo64 * 1000)
  let pB := outerPj (j + 1); let pT := outerPj 0
  let denExp := 50 * outerQ0 * outerQ0
  let okDec := decide (10 ^ 21 ≤ ScalarIntegrals.Fixed.decay (pB * pB - pT * pT) denExp)
  let okSub := decide (outerTB j ≤ outerTA j)
  let numAll := outerNumAll j
  let denAll := outerDenAll j
  let qFac128 := ((numAll <<< 128) + denAll - 1) / denAll
  (okV && okDec && okSub, vLo64, vHi64, qFac128)

def zHiUpper100 (uHiNum vHi64 : ℕ) : ℤ :=
  let u100Up : ℕ := (uHiNum * SC100 + 18032000 - 1) / 18032000
  let v100Up : ℕ := vHi64 <<< 36
  let m100Up : ℕ := max u100Up v100Up
  let c0100Dn : ℕ := (44718960195615008 * SC100) / (10 ^ 15)
  (m100Up : ℤ) - (c0100Dn : ℤ)

private def dummyOuterBlock : OuterBlock := ⟨0, 0, 0, 0⟩
private def dummyOuterPart : OuterPart := ⟨0, 0, []⟩

def checkOuterGrid : Bool :=
  let infos := (List.range 28).map outerBandInfo
  let okInfos := infos.all fun t => t.1
  let dd6 := ddRList 6
  let err10 : ℤ := ((SC100 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ)
  let two25 : ℤ := ((2 * SC100) / 25 : ℕ)
  let okParts := (List.finRange 16).all fun p =>
    let op := outerParts.getD p.val dummyOuterPart
    let okLen := decide (op.blocks.length == 28)
    let stNum := 44441 * 16 + 268 * p.val
    let enNum := 44441 * 16 + 268 * (p.val + 1)
    let okLoP := decide (op.loP * 16000 ≤ stNum * SC64 ∧ OUTER_ALL_LO_DN ≤ op.loP)
    let okHiP := decide ((enNum * 40312 * 23 + 25 * 16000 * 1000) * SC64 ≤ op.hiP * (16000 * 40312 * 23) ∧
                         op.hiP ≤ OUTER_ALL_HI_UP)
    let okBlocks := (List.finRange 28).all fun j =>
      let blk := op.blocks.getD j.val dummyOuterBlock
      let (_, vLo64, vHi64, qFac128) := infos.getD j.val (false, 0, 0, 0)
      let uLoNum := 1127 * stNum
      let uHiNum := 1127 * enNum + 2 * 3619 * (j.val + 1) * (j.val + 1)
      let UDEN := 18032000
      let okM := decide (2 * blk.mLo * UDEN ≤ uLoNum * SC64 + vLo64 * UDEN ∧
                         uHiNum * SC64 + vHi64 * UDEN ≤ 2 * blk.mHi * UDEN)
      let okR := decide (uHiNum * SC64 ≤ vLo64 * UDEN + 2 * blk.rMax * UDEN ∧
                         vHi64 * UDEN ≤ uLoNum * SC64 + 2 * blk.rMax * UDEN)
      let z100 := zHiUpper100 uHiNum vHi64
      let okZ := decide (-((7 * SC100 : ℕ) : ℤ) ≤ 20 * z100 ∧ 20 * z100 ≤ ((7 * SC100 : ℕ) : ℤ))
      let ddLo := (horner100 z100 dd6).1
      let h100 : ℤ := (two25 + ddLo - err10) / 2
      let okW := decide (0 < h100 ∧ ((qFac128 <<< 36 : ℕ) : ℤ) ≤ (blk.wUp : ℤ) * h100)
      okM && okR && okZ && okW
    okLen && okLoP && okHiP && okBlocks
  okInfos && okParts

set_option maxHeartbeats 8000000 in
private theorem checkOuterGrid_ok : checkOuterGrid = true := by decide +kernel

theorem exists_outer_part {X : Layout 6} (hX : narrow.accepts X) :
    ∃ p : Fin 16, X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val) := by
  have hout : X.outgoing 6 ∈ Icc (44.441 : ℝ) 44.709 := hX.2 6
  set y := X.outgoing 6
  have h16 : outerSt 16 = 44.709 := by unfold outerSt; norm_num
  have h01 : y ∈ Icc (44.441 : ℝ) (outerSt 16) := by rw [h16]; exact hout
  have hstep : ∀ k : ℕ, 1 ≤ k → k ≤ 16 → y ∈ Icc (44.441 : ℝ) (outerSt k) →
      ∃ p : Fin 16, y ∈ Icc (outerSt p.val) (outerEn p.val) := by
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
  exact hstep 16 (by norm_num) (by norm_num) h01

private theorem ceil128_mul_ge (a b : ℕ) (hb : 0 < b) :
    a * 2 ^ 128 ≤ (((a <<< 128) + b - 1) / b) * b := by
  rw [← Nat.shiftLeft_eq]
  have hd := Nat.div_add_mod ((a <<< 128) + b - 1) b
  have hm := Nat.mod_lt ((a <<< 128) + b - 1) hb
  rw [mul_comm] at hd; omega

private theorem sc100_real_eq : (SC100 : ℝ) = (2 : ℝ) ^ 100 := by
  have h : SC100 = 2 ^ 100 := by decide
  rw [h, Nat.cast_pow, Nat.cast_ofNat]

private theorem sc64_real_eq : (SC64 : ℝ) = (2 : ℝ) ^ 64 := by
  have h : SC64 = 2 ^ 64 := by decide
  rw [h, Nat.cast_pow, Nat.cast_ofNat]

private theorem scale_le_155_b6 : (ScalarIntegrals.Fixed.scale : ℝ) ≤ (10 : ℝ) ^ 155 := by
  have h : ScalarIntegrals.Fixed.scale ≤ 10 ^ 155 := by decide +kernel
  exact_mod_cast h

set_option maxHeartbeats 1200000 in
private theorem outerBlock_wUp_spec (j : Fin 28) (wUp qFac128 : ℕ) (h100 : ℤ)
    (hdecBGe : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay (outerPj (j.val + 1) * outerPj (j.val + 1) - outerPj 0 * outerPj 0) (50 * outerQ0 * outerQ0))
    (hsubLe : outerTB j.val ≤ outerTA j.val)
    (hqFac_eq : ((outerNumAll j.val <<< 128) + outerDenAll j.val - 1) / outerDenAll j.val = qFac128)
    (hhPos : (0 : ℤ) < h100) (hwNat : ((qFac128 <<< 36 : ℕ) : ℤ) ≤ (wUp : ℤ) * h100) :
    ((Q (((40.312 : ℝ) + outerXa j.val) / 5) - Q (((40.312 : ℝ) + outerXa (j.val + 1)) / 5)) / Q ((40.312 : ℝ) / 5)) *
      ((sourcePDF 40.432 / Q ((40.432 : ℝ) / 5)) / (sourcePDF 40.312 / Q ((40.312 : ℝ) / 5))) /
      ((h100 : ℝ) / (SC100 : ℝ)) ≤ val64 wUp := by
  set xa := outerXa j.val; set za := outerXa (j.val + 1)
  have hsc100 : (0 : ℝ) < (SC100 : ℝ) := by unfold SC100; norm_num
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
  have htbT_hi := (tail_bounds_rat (p := 40312) (q := 1000) (by norm_num) (by norm_num)).2
  have htbU_lo := (tail_bounds_rat (p := 40432) (q := 1000) (by norm_num) (by norm_num)).1
  have hxA_eq : (pA : ℝ) / (outerQ0 : ℝ) = 40.312 + xa := by unfold pA outerPj outerQ0 xa outerXa; push_cast; ring
  have hxB_eq : (pB : ℝ) / (outerQ0 : ℝ) = 40.312 + za := by unfold pB outerPj outerQ0 za outerXa; push_cast; ring
  have hxT_eq : (pT : ℝ) / (outerQ0 : ℝ) = 40.312 := by unfold pT outerPj outerQ0; norm_num
  have h40T : ((40312 : ℕ) : ℝ) / ((1000 : ℕ) : ℝ) = 40.312 := by norm_num
  have h40U : ((40432 : ℕ) : ℝ) / ((1000 : ℕ) : ℝ) = 40.432 := by norm_num
  rw [hxA_eq] at htbA; rw [hxB_eq] at htbB; rw [hxT_eq] at htbT_lo
  rw [h40T] at htbT_hi; rw [h40U] at htbU_lo
  set denExp := 50 * outerQ0 * outerQ0
  have hdenExp_pos : 0 < denExp := by unfold denExp outerQ0; norm_num
  have hphiA : phi ((40.312 + xa) / 5) / phi (40.312 / 5) =
      Real.exp (-(((pA * pA - pT * pT : ℕ) : ℝ) / (denExp : ℝ))) := by
    rw [phi_exp ((40.312 + xa) / 5), phi_exp (40.312 / 5), mul_div_mul_left _ _ (phi_pos 0).ne', ← Real.exp_sub]
    congr 1
    rw [Nat.cast_sub (Nat.mul_le_mul hpT_le_pA hpT_le_pA)]
    have h1 : (pA : ℝ) = (40.312 + xa) * (outerQ0 : ℝ) := by rw [← hxA_eq]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']
    have h2 : (pT : ℝ) = 40.312 * (outerQ0 : ℝ) := by rw [← hxT_eq]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']
    unfold denExp; push_cast; rw [h1, h2]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']; ring
  have hphiB : phi ((40.312 + za) / 5) / phi (40.312 / 5) =
      Real.exp (-(((pB * pB - pT * pT : ℕ) : ℝ) / (denExp : ℝ))) := by
    rw [phi_exp ((40.312 + za) / 5), phi_exp (40.312 / 5), mul_div_mul_left _ _ (phi_pos 0).ne', ← Real.exp_sub]
    congr 1
    rw [Nat.cast_sub (Nat.mul_le_mul hpT_le_pB hpT_le_pB)]
    have h1 : (pB : ℝ) = (40.312 + za) * (outerQ0 : ℝ) := by rw [← hxB_eq]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']
    have h2 : (pT : ℝ) = 40.312 * (outerQ0 : ℝ) := by rw [← hxT_eq]; field_simp [(Nat.cast_pos.mpr hQ0pos).ne']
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
  have hQT_pos : 0 < Q ((40.312 : ℝ) / 5) :=
    lt_of_lt_of_le (mul_pos (phi_pos _) (div_pos (rLoRat_pos (p := pT) (q := 5 * outerQ0) (by unfold pT outerPj; norm_num) h5Q0pos).1
      (rLoRat_pos (p := pT) (q := 5 * outerQ0) (by unfold pT outerPj; norm_num) h5Q0pos).2)) htbT_lo
  have hQU_pos : 0 < Q ((40.432 : ℝ) / 5) :=
    lt_of_lt_of_le (mul_pos (phi_pos _) (div_pos (rLoRat_pos (p := 40432) (q := 5000) (by norm_num) (by norm_num)).1
      (rLoRat_pos (p := 40432) (q := 5000) (by norm_num) (by norm_num)).2)) htbU_lo
  have hfac_eq : (sourcePDF 40.432 / Q ((40.432 : ℝ) / 5)) / (sourcePDF 40.312 / Q ((40.312 : ℝ) / 5)) =
      (Q ((40.312 : ℝ) / 5) / phi ((40.312 : ℝ) / 5)) / (Q ((40.432 : ℝ) / 5) / phi ((40.432 : ℝ) / 5)) := by
    rw [sourcePDF_eq_phi_div5, sourcePDF_eq_phi_div5]
    field_simp [(phi_pos _).ne', hQT_pos.ne', hQU_pos.ne']
  have hfac_le : (sourcePDF 40.432 / Q ((40.432 : ℝ) / 5)) / (sourcePDF 40.312 / Q ((40.312 : ℝ) / 5)) ≤
      (((rHiRat 40312 5000).1 : ℝ) / ((rHiRat 40312 5000).2 : ℝ)) /
      (((rLoRat 40432 5000).1 : ℝ) / ((rLoRat 40432 5000).2 : ℝ)) := by
    rw [hfac_eq]
    have hnum : Q (40.312 / 5) / phi (40.312 / 5) ≤ ((rHiRat 40312 5000).1 : ℝ) / ((rHiRat 40312 5000).2 : ℝ) := by
      rw [div_le_iff₀ (phi_pos _)]; linarith [htbT_hi]
    have hden : ((rLoRat 40432 5000).1 : ℝ) / ((rLoRat 40432 5000).2 : ℝ) ≤ Q (40.432 / 5) / phi (40.432 / 5) := by
      rw [le_div_iff₀ (phi_pos _)]; linarith [htbU_lo]
    have hpos_r := rLoRat_pos (p := 40432) (q := 5000) (by norm_num) (by norm_num)
    exact div_le_div₀ (div_nonneg (rHiRat_pos (by norm_num) (by norm_num)).1.le (rHiRat_pos (by norm_num) (by norm_num)).2.le)
      hnum (div_pos hpos_r.1 hpos_r.2) hden
  set scS : ℝ := (ScalarIntegrals.Fixed.scale : ℝ)
  have hscS : 0 < scS := ScalarIntegrals.Fixed.sreal
  set rHiAN : ℝ := ((rHiRat pA (5 * outerQ0)).1 : ℝ); set rHiAD : ℝ := ((rHiRat pA (5 * outerQ0)).2 : ℝ)
  set rLoBN : ℝ := ((rLoRat pB (5 * outerQ0)).1 : ℝ); set rLoBD : ℝ := ((rLoRat pB (5 * outerQ0)).2 : ℝ)
  set rLoTN : ℝ := ((rLoRat pT (5 * outerQ0)).1 : ℝ); set rLoTD : ℝ := ((rLoRat pT (5 * outerQ0)).2 : ℝ)
  set rHiTN : ℝ := ((rHiRat 40312 5000).1 : ℝ); set rHiTD : ℝ := ((rHiRat 40312 5000).2 : ℝ)
  set rLoUN : ℝ := ((rLoRat 40432 5000).1 : ℝ); set rLoUD : ℝ := ((rLoRat 40432 5000).2 : ℝ)
  have hpApos : 0 < pA := by omega
  have hpBpos : 0 < pB := by omega
  have hpTpos : 0 < pT := by omega
  have hApos := rHiRat_pos hpApos h5Q0pos
  have hBpos := rLoRat_pos hpBpos h5Q0pos
  have hTpos := rLoRat_pos hpTpos h5Q0pos
  have hTHpos := rHiRat_pos (p := 40312) (q := 5000) (by norm_num) (by norm_num)
  have hULpos := rLoRat_pos (p := 40432) (q := 5000) (by norm_num) (by norm_num)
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
    have hpos : (0 : ℝ) ≤ (7.238 : ℝ) / 784 := by norm_num
    have := mul_le_mul_of_nonneg_left hsq hpos; linarith
  have hqratio_le : (Q ((40.312 + xa) / 5) - Q ((40.312 + za) / 5)) / Q (40.312 / 5) ≤
      ((((ScalarIntegrals.Fixed.decay (pA * pA - pT * pT) denExp + 10 ^ 21 : ℕ) : ℝ) * rHiAN * rLoBD -
        ((ScalarIntegrals.Fixed.decay (pB * pB - pT * pT) denExp - 10 ^ 21 : ℕ) : ℝ) * rLoBN * rHiAD) * rLoTD) /
        (scS * rHiAD * rLoBD * rLoTN) := by
    have hdiff_le : Q ((40.312 + xa) / 5) - Q ((40.312 + za) / 5) ≤
        phi ((40.312 + xa) / 5) * (rHiAN / rHiAD) - phi ((40.312 + za) / 5) * (rLoBN / rLoBD) := by linarith
    have hdiv1 : (Q ((40.312 + xa) / 5) - Q ((40.312 + za) / 5)) / Q (40.312 / 5) ≤
        (phi ((40.312 + xa) / 5) * (rHiAN / rHiAD) - phi ((40.312 + za) / 5) * (rLoBN / rLoBD)) /
          (phi (40.312 / 5) * (rLoTN / rLoTD)) := by
      have hnn : 0 ≤ phi ((40.312 + xa) / 5) * (rHiAN / rHiAD) - phi ((40.312 + za) / 5) * (rLoBN / rLoBD) := by
        have hQmono : Q ((40.312 + za) / 5) ≤ Q ((40.312 + xa) / 5) := Q_anti (by linarith)
        linarith
      exact div_le_div₀ hnn hdiff_le (mul_pos (phi_pos _) (div_pos hT1 hT2)) htbT_lo
    have hrew : (phi ((40.312 + xa) / 5) * (rHiAN / rHiAD) - phi ((40.312 + za) / 5) * (rLoBN / rLoBD)) /
          (phi (40.312 / 5) * (rLoTN / rLoTD)) =
        ((phi ((40.312 + xa) / 5) / phi (40.312 / 5)) * (rHiAN / rHiAD) -
         (phi ((40.312 + za) / 5) / phi (40.312 / 5)) * (rLoBN / rLoBD)) * (rLoTD / rLoTN) := by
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
  have hprod_le : ((Q (((40.312 : ℝ) + xa) / 5) - Q (((40.312 : ℝ) + za) / 5)) / Q ((40.312 : ℝ) / 5)) *
      ((sourcePDF 40.432 / Q ((40.432 : ℝ) / 5)) / (sourcePDF 40.312 / Q ((40.312 : ℝ) / 5))) ≤
      (qFac128 : ℝ) / (2 : ℝ) ^ 128 := by
    have hQnn : 0 ≤ (Q ((40.312 + xa) / 5) - Q ((40.312 + za) / 5)) / Q (40.312 / 5) :=
      div_nonneg (sub_nonneg.mpr (Q_anti (by linarith))) hQT_pos.le
    have hFnn : 0 ≤ (sourcePDF 40.432 / Q ((40.432 : ℝ) / 5)) / (sourcePDF 40.312 / Q ((40.312 : ℝ) / 5)) :=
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
      have h4 : 0 < (rHiRat 40312 5000).2 := by exact_mod_cast hTHpos.2
      have h5 : 0 < (rLoRat 40432 5000).1 := by exact_mod_cast hULpos.1
      exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hscN h1) h2) h3) h4) h5
    have hceil : outerNumAll j.val * 2 ^ 128 ≤ qFac128 * outerDenAll j.val := by
      rw [← hqFac_eq]
      exact ceil128_mul_ge (outerNumAll j.val) (outerDenAll j.val) hdenAll_pos
    have hceilR : (outerNumAll j.val : ℝ) * (2 : ℝ) ^ 128 ≤ (qFac128 : ℝ) * (outerDenAll j.val : ℝ) := by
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
    rw [hrew, div_le_div_iff₀ hdenR_pos (by positivity : (0 : ℝ) < (2 : ℝ) ^ 128)]
    exact hceilR
  have hh100_pos : (0 : ℝ) < (h100 : ℝ) := by exact_mod_cast hhPos
  have hhLo_pos : 0 < (h100 : ℝ) / (SC100 : ℝ) := div_pos hh100_pos hsc100
  have hwR : (qFac128 : ℝ) * (2 : ℝ) ^ 36 ≤ (wUp : ℝ) * (h100 : ℝ) := by
    rw [Nat.shiftLeft_eq] at hwNat
    have h1 := Int.cast_le (R := ℝ) |>.mpr hwNat
    rw [Int.cast_mul, Int.cast_natCast, Int.cast_natCast, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h1
    exact h1
  calc _ ≤ ((qFac128 : ℝ) / (2 : ℝ) ^ 128) / ((h100 : ℝ) / (SC100 : ℝ)) :=
        div_le_div_of_nonneg_right hprod_le hhLo_pos.le
    _ ≤ val64 wUp := by
        unfold val64
        rw [sc100_real_eq, sc64_real_eq]
        rw [show ((qFac128 : ℝ) / (2 : ℝ) ^ 128) / ((h100 : ℝ) / (2 : ℝ) ^ 100) =
            (qFac128 : ℝ) / ((h100 : ℝ) * (2 : ℝ) ^ 28) by
              have h128 : (2 : ℝ) ^ 128 = (2 : ℝ) ^ 100 * (2 : ℝ) ^ 28 := by rw [← pow_add]
              rw [h128]; field_simp [hh100_pos.ne'] ]
        rw [div_le_div_iff₀ (mul_pos hh100_pos (by positivity)) (by positivity)]
        have h64 : (2 : ℝ) ^ 64 = (2 : ℝ) ^ 36 * (2 : ℝ) ^ 28 := by rw [← pow_add]
        rw [h64]; have := mul_le_mul_of_nonneg_right hwR (by positivity : (0 : ℝ) ≤ (2 : ℝ) ^ 28); linarith

private theorem outerX_le (j : Fin 28) : outerXLoE15 j.val ≤ outerXHiE15 j.val := by
  have h : (List.finRange 28).all (fun k => decide (outerXLoE15 k.val ≤ outerXHiE15 k.val)) = true := by decide
  exact decide_eq_true_eq.mp ((List.all_eq_true.mp h) j (List.mem_finRange j))

private theorem outerX_subL (j : Fin 28) : bandLE15 6 ≤ outerXLoE15 j.val := by
  have h : (List.finRange 28).all (fun k => decide (bandLE15 6 ≤ outerXLoE15 k.val)) = true := by decide
  exact decide_eq_true_eq.mp ((List.all_eq_true.mp h) j (List.mem_finRange j))

private theorem outerX_subR (j : Fin 28) : outerXHiE15 j.val ≤ bandRE15 6 := by
  have h : (List.finRange 28).all (fun k => decide (outerXHiE15 k.val ≤ bandRE15 6)) = true := by decide
  exact decide_eq_true_eq.mp ((List.all_eq_true.mp h) j (List.mem_finRange j))

set_option maxHeartbeats 1200000 in
private theorem outerBlock_box_spec {X : Layout 6} (hX : narrow.accepts X) (p : Fin 16)
    (hp : X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val))
    (j : Fin 28) (blk : OuterBlock) (vLo64 vHi64 : ℕ)
    (hcb_ok : chebBoxCheck 6 (outerXLoE15 j.val) (outerXHiE15 j.val) vLo64 vHi64 = true)
    (hvLo44 : 44441 * SC64 ≤ vLo64 * 1000)
    (hmLo : 2 * blk.mLo * 18032000 ≤ 1127 * (44441 * 16 + 268 * p.val) * SC64 + vLo64 * 18032000)
    (hmHi : (1127 * (44441 * 16 + 268 * (p.val + 1)) + 2 * 3619 * (j.val + 1) * (j.val + 1)) * SC64 + vHi64 * 18032000 ≤
        2 * blk.mHi * 18032000)
    (hr1 : (1127 * (44441 * 16 + 268 * (p.val + 1)) + 2 * 3619 * (j.val + 1) * (j.val + 1)) * SC64 ≤
        vLo64 * 18032000 + 2 * blk.rMax * 18032000)
    (hr2 : vHi64 * 18032000 ≤ 1127 * (44441 * 16 + 268 * p.val) * SC64 + 2 * blk.rMax * 18032000)
    (hz1 : -(7 * SC100 : ℕ) ≤ 20 * zHiUpper100 (1127 * (44441 * 16 + 268 * (p.val + 1)) + 2 * 3619 * (j.val + 1) * (j.val + 1)) vHi64)
    (hz2 : 20 * zHiUpper100 (1127 * (44441 * 16 + 268 * (p.val + 1)) + 2 * 3619 * (j.val + 1) * (j.val + 1)) vHi64 ≤ (7 * SC100 : ℕ)) :
    let uHiNum : ℕ := 1127 * (44441 * 16 + 268 * (p.val + 1)) + 2 * 3619 * (j.val + 1) * (j.val + 1)
    let z100 : ℤ := zHiUpper100 uHiNum vHi64
    let err10 : ℤ := (((SC100 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℤ)
    let two25 : ℤ := (((2 * SC100) / 25 : ℕ) : ℤ)
    let h100 : ℤ := (two25 + (horner100 z100 (ddRList 6)).1 - err10) / 2
    ∀ x ∈ part X.cuts small.R 6 ∩ Ioo (X.cuts 5 + outerXa j.val) (X.cuts 5 + outerXa (j.val + 1)),
      ∀ u, X.box small.R 6 x u →
        val64 blk.mLo ≤ (u + small.curve 6 x) / 2 ∧
        (u + small.curve 6 x) / 2 ≤ val64 blk.mHi ∧
        |u - small.curve 6 x| / 2 ≤ val64 blk.rMax ∧
        ((h100 : ℝ) / (SC100 : ℝ)) * (u - small.curve 6 x) ^ 2 ≤ small.score r 6 x u := by
  intro uHiNum z100 err10 two25 h100 x hx u hu
  have hsc64 : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  have hsc100 : (0 : ℝ) < (SC100 : ℝ) := by unfold SC100; norm_num
  have hXc5 : X.cuts 5 ∈ Icc (40.312 : ℝ) 40.432 := hX.1 5
  set xa := outerXa j.val; set za := outerXa (j.val + 1)
  set stNum : ℕ := 44441 * 16 + 268 * p.val
  set enNum : ℕ := 44441 * 16 + 268 * (p.val + 1)
  set uLoNum : ℕ := 1127 * stNum
  have hx6 : x ∈ Ioo (X.cuts 5) 47.55 := hx.1
  have hxu : x ∈ Ioo (X.cuts 5 + xa) (X.cuts 5 + za) := hx.2
  have hbox : u ∈ Icc (X.outgoing 6) (X.outgoing 6 + (x - X.cuts 5) / 23) := by
    simpa [Layout.box, start] using hu
  have hu_lo : (uLoNum : ℝ) / 18032000 ≤ u := by
    have h1 : (uLoNum : ℝ) / 18032000 = outerSt p.val := by
      unfold uLoNum stNum outerSt; push_cast; ring
    rw [h1]; exact hp.1.trans hbox.1
  have hu_hi : u ≤ (uHiNum : ℝ) / 18032000 := by
    have h1 : (uHiNum : ℝ) / 18032000 = outerEn p.val + za / 23 := by
      unfold uHiNum outerEn za outerXa; push_cast; ring
    rw [h1]
    have hx_sub : x - X.cuts 5 ≤ za := by linarith [hxu.2]
    have hdiv : (x - X.cuts 5) / 23 ≤ za / 23 := div_le_div_of_nonneg_right hx_sub (by norm_num)
    linarith [hbox.2, hp.2]
  have hx_in : x ∈ Icc ((outerXLoE15 j.val : ℝ) / (E15N : ℝ)) ((outerXHiE15 j.val : ℝ) / (E15N : ℝ)) := by
    have hE : (0 : ℝ) < (E15N : ℝ) := by norm_num [E15N]
    have hQ0 : (0 : ℝ) < (outerQ0 : ℝ) := by unfold outerQ0; norm_num
    constructor
    · have h1 : (outerXLoE15 j.val : ℝ) / (E15N : ℝ) ≤ (outerPj j.val : ℝ) / (outerQ0 : ℝ) := by
        unfold outerXLoE15 E15N
        have hnat : (outerPj j.val * 10 ^ 15) / outerQ0 * outerQ0 ≤ outerPj j.val * 10 ^ 15 := Nat.div_mul_le_self _ _
        have hR : (((outerPj j.val * 10 ^ 15) / outerQ0 : ℕ) : ℝ) * (outerQ0 : ℝ) ≤ (outerPj j.val : ℝ) * 10 ^ 15 := by
          exact_mod_cast hnat
        rw [Int.cast_natCast, div_le_div_iff₀ (by norm_num) hQ0]
        linarith [show ((10 ^ 15 : ℕ) : ℝ) = (10 : ℝ) ^ 15 by norm_num]
      have h2 : (outerPj j.val : ℝ) / (outerQ0 : ℝ) = 40.312 + xa := by
        unfold outerPj outerQ0 xa outerXa; push_cast; ring
      linarith [hxu.1, hXc5.1]
    · unfold outerXHiE15; rw [le_div_iff₀ hE, Int.cast_min, le_min_iff]
      constructor
      · have h1 : ((40432 * 392 + 3619 * (j.val + 1) * (j.val + 1) : ℕ) : ℝ) / (outerQ0 : ℝ) ≤
            (((((40432 * 392 + 3619 * (j.val + 1) * (j.val + 1)) * 10 ^ 15 + outerQ0 - 1) / outerQ0 : ℕ) : ℤ) : ℝ) / (E15N : ℝ) := by
          unfold E15N
          have hqpos : 0 < outerQ0 := by unfold outerQ0; norm_num
          have hd := Nat.div_add_mod ((40432 * 392 + 3619 * (j.val + 1) * (j.val + 1)) * 10 ^ 15 + outerQ0 - 1) outerQ0
          have hm := Nat.mod_lt ((40432 * 392 + 3619 * (j.val + 1) * (j.val + 1)) * 10 ^ 15 + outerQ0 - 1) hqpos
          have hnat : (40432 * 392 + 3619 * (j.val + 1) * (j.val + 1)) * 10 ^ 15 ≤
              (((40432 * 392 + 3619 * (j.val + 1) * (j.val + 1)) * 10 ^ 15 + outerQ0 - 1) / outerQ0) * outerQ0 := by
            rw [mul_comm] at hd; omega
          have hR : ((40432 * 392 + 3619 * (j.val + 1) * (j.val + 1) : ℕ) : ℝ) * 10 ^ 15 ≤
              ((((40432 * 392 + 3619 * (j.val + 1) * (j.val + 1)) * 10 ^ 15 + outerQ0 - 1) / outerQ0 : ℕ) : ℝ) * (outerQ0 : ℝ) := by
            exact_mod_cast hnat
          rw [Int.cast_natCast, div_le_div_iff₀ hQ0 (by norm_num)]
          linarith [show ((10 ^ 15 : ℕ) : ℝ) = (10 : ℝ) ^ 15 by norm_num]
        have h2 : ((40432 * 392 + 3619 * (j.val + 1) * (j.val + 1) : ℕ) : ℝ) / (outerQ0 : ℝ) = 40.432 + za := by
          unfold outerQ0 za outerXa; push_cast; ring
        have h3 : x ≤ (((((40432 * 392 + 3619 * (j.val + 1) * (j.val + 1)) * 10 ^ 15 + outerQ0 - 1) / outerQ0 : ℕ) : ℤ) : ℝ) / (E15N : ℝ) := by
          linarith [hxu.2, hXc5.2]
        exact (le_div_iff₀ hE).mp h3
      · have h47 : ((47550000000000000 : ℤ) : ℝ) = 47.55 * (E15N : ℝ) := by unfold E15N; norm_num
        rw [h47]; exact mul_le_mul_of_nonneg_right hx6.2.le hE.le
  have hv_in := chebBoxCheck_sound hcb_ok (outerX_le j) (outerX_subL j) (outerX_subR j) hx_in
  have h2uSc : (0 : ℝ) < 2 * 18032000 * (SC64 : ℝ) := mul_pos (by norm_num) hsc64
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hR : 2 * (blk.mLo : ℝ) * 18032000 ≤ (uLoNum : ℝ) * (SC64 : ℝ) + (vLo64 : ℝ) * 18032000 := by exact_mod_cast hmLo
    unfold val64 at hv_in ⊢
    have h1 : (blk.mLo : ℝ) / (SC64 : ℝ) ≤ ((uLoNum : ℝ) / 18032000 + (vLo64 : ℝ) / (SC64 : ℝ)) / 2 := by
      rw [show ((uLoNum : ℝ) / 18032000 + (vLo64 : ℝ) / (SC64 : ℝ)) / 2 =
          ((uLoNum : ℝ) * (SC64 : ℝ) + (vLo64 : ℝ) * 18032000) / (2 * 18032000 * (SC64 : ℝ)) by
            field_simp [hsc64.ne'] ]
      rw [div_le_div_iff₀ hsc64 h2uSc]
      have := mul_le_mul_of_nonneg_right hR hsc64.le; linarith
    linarith [hv_in.1]
  · have hR : (uHiNum : ℝ) * (SC64 : ℝ) + (vHi64 : ℝ) * 18032000 ≤ 2 * (blk.mHi : ℝ) * 18032000 := by exact_mod_cast hmHi
    unfold val64 at hv_in ⊢
    have h1 : ((uHiNum : ℝ) / 18032000 + (vHi64 : ℝ) / (SC64 : ℝ)) / 2 ≤ (blk.mHi : ℝ) / (SC64 : ℝ) := by
      rw [show ((uHiNum : ℝ) / 18032000 + (vHi64 : ℝ) / (SC64 : ℝ)) / 2 =
          ((uHiNum : ℝ) * (SC64 : ℝ) + (vHi64 : ℝ) * 18032000) / (2 * 18032000 * (SC64 : ℝ)) by
            field_simp [hsc64.ne'] ]
      rw [div_le_div_iff₀ h2uSc hsc64]
      have := mul_le_mul_of_nonneg_right hR hsc64.le; linarith
    linarith [hv_in.2]
  · have hR1 : (uHiNum : ℝ) * (SC64 : ℝ) ≤ (vLo64 : ℝ) * 18032000 + 2 * (blk.rMax : ℝ) * 18032000 := by exact_mod_cast hr1
    have hR2 : (vHi64 : ℝ) * 18032000 ≤ (uLoNum : ℝ) * (SC64 : ℝ) + 2 * (blk.rMax : ℝ) * 18032000 := by exact_mod_cast hr2
    unfold val64 at hv_in ⊢
    have h1 : ((uHiNum : ℝ) / 18032000 - (vLo64 : ℝ) / (SC64 : ℝ)) / 2 ≤ (blk.rMax : ℝ) / (SC64 : ℝ) := by
      rw [show ((uHiNum : ℝ) / 18032000 - (vLo64 : ℝ) / (SC64 : ℝ)) / 2 =
          ((uHiNum : ℝ) * (SC64 : ℝ) - (vLo64 : ℝ) * 18032000) / (2 * 18032000 * (SC64 : ℝ)) by
            field_simp [hsc64.ne'] ]
      rw [div_le_div_iff₀ h2uSc hsc64]
      have := mul_le_mul_of_nonneg_right hR1 hsc64.le; linarith
    have h2 : ((vHi64 : ℝ) / (SC64 : ℝ) - (uLoNum : ℝ) / 18032000) / 2 ≤ (blk.rMax : ℝ) / (SC64 : ℝ) := by
      rw [show ((vHi64 : ℝ) / (SC64 : ℝ) - (uLoNum : ℝ) / 18032000) / 2 =
          ((vHi64 : ℝ) * 18032000 - (uLoNum : ℝ) * (SC64 : ℝ)) / (2 * 18032000 * (SC64 : ℝ)) by
            field_simp [hsc64.ne'] ]
      rw [div_le_div_iff₀ h2uSc hsc64]
      have := mul_le_mul_of_nonneg_right hR2 hsc64.le; linarith
    rw [div_le_iff₀ (by norm_num : (0 : ℝ) < 2), abs_le]; constructor <;> linarith [hv_in.1, hv_in.2]
  · refine score_lower_of_dd hX 6 hx6 fun t ht => ?_
    have hc6 : small.coeff 6 (0 : Fin 16) = (44718960195615008 : ℝ) / 10 ^ 15 := by
      rw [small_coeff_eq_e15]
      have hc : Trial.curves ⟨6 + (6 : Fin 7).val, by omega⟩ 0 = 44718960195615008 := rfl
      rw [hc]; unfold E15N; norm_num
    set z := t - small.coeff 6 (0 : Fin 16)
    have ht_lo : 44.441 ≤ t := by
      have hv_min : 44.441 ≤ small.curve 6 x := by
        have h44 : (44.441 : ℝ) ≤ val64 vLo64 := by
          unfold val64
          have hR : 44441 * (SC64 : ℝ) ≤ (vLo64 : ℝ) * 1000 := by exact_mod_cast hvLo44
          rw [le_div_iff₀ hsc64]; linarith
        linarith [hv_in.1]
      have hu_min : 44.441 ≤ u := by
        have h44 : (44.441 : ℝ) ≤ X.outgoing 6 := (hX.2 6).1
        linarith [hbox.1]
      have hmin : min (small.curve 6 x) u ≤ t := ht.1
      exact (le_min hv_min hu_min).trans hmin
    have ht_hi : z ≤ (z100 : ℝ) / (SC100 : ℝ) := by
      have ht_le : t ≤ max ((uHiNum : ℝ) / 18032000) (val64 vHi64) :=
        ht.2.trans (max_le (hv_in.2.trans (le_max_right _ _)) (hu_hi.trans (le_max_left _ _)))
      unfold z z100 zHiUpper100
      rw [hc6, Int.cast_sub, sub_div]
      have hu_up : (uHiNum : ℝ) / 18032000 ≤ (((uHiNum * SC100 + 18032000 - 1) / 18032000 : ℕ) : ℝ) / (SC100 : ℝ) := by
        have hd := Nat.div_add_mod (uHiNum * SC100 + 18032000 - 1) 18032000
        have hm := Nat.mod_lt (uHiNum * SC100 + 18032000 - 1) (by norm_num : 0 < 18032000)
        have hnat : uHiNum * SC100 ≤ ((uHiNum * SC100 + 18032000 - 1) / 18032000) * 18032000 := by
          rw [mul_comm] at hd; omega
        have hR : (uHiNum : ℝ) * (SC100 : ℝ) ≤ (((uHiNum * SC100 + 18032000 - 1) / 18032000 : ℕ) : ℝ) * 18032000 := by
          exact_mod_cast hnat
        rw [div_le_div_iff₀ (by norm_num) hsc100]; linarith
      have hv_up : val64 vHi64 = (((vHi64 <<< 36 : ℕ) : ℝ)) / (SC100 : ℝ) := by
        unfold val64; rw [sc64_real_eq, sc100_real_eq, Nat.shiftLeft_eq, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
        have h100 : (2 : ℝ) ^ 100 = (2 : ℝ) ^ 64 * (2 : ℝ) ^ 36 := by rw [← pow_add]
        rw [h100]; field_simp
      have hm_up : max ((uHiNum : ℝ) / 18032000) (val64 vHi64) ≤
          ((max ((uHiNum * SC100 + 18032000 - 1) / 18032000) (vHi64 <<< 36) : ℕ) : ℝ) / (SC100 : ℝ) := by
        rw [Nat.cast_max]
        refine max_le ?_ ?_
        · exact hu_up.trans (div_le_div_of_nonneg_right (le_max_left _ _) hsc100.le)
        · exact (le_of_eq hv_up).trans (div_le_div_of_nonneg_right (le_max_right _ _) hsc100.le)
      have hc0_dn : (((44718960195615008 * SC100) / (10 ^ 15) : ℕ) : ℝ) / (SC100 : ℝ) ≤ (44718960195615008 : ℝ) / 10 ^ 15 := by
        have hnat : ((44718960195615008 * SC100) / 10 ^ 15) * 10 ^ 15 ≤ 44718960195615008 * SC100 := Nat.div_mul_le_self _ _
        have hR : (((44718960195615008 * SC100) / 10 ^ 15 : ℕ) : ℝ) * 10 ^ 15 ≤ 44718960195615008 * (SC100 : ℝ) := by
          exact_mod_cast hnat
        rw [div_le_div_iff₀ hsc100 (by norm_num)]; linarith
      rw [Int.cast_natCast, Int.cast_natCast]; linarith
    have hz_in : z ∈ Icc (-(7 / 20 : ℝ)) (7 / 20) := by
      have hz2R : 20 * (z100 : ℝ) ≤ 7 * (SC100 : ℝ) := by
        have h := Int.cast_le (R := ℝ) |>.mpr hz2; push_cast at h; exact h
      have hz_le35 : (z100 : ℝ) / (SC100 : ℝ) ≤ 7 / 20 := by
        rw [div_le_iff₀ hsc100]; linarith
      constructor
      · unfold z; rw [hc6]; linarith
      · linarith
    have hz100_in : (z100 : ℝ) / (SC100 : ℝ) ∈ Icc (-(7 / 20 : ℝ)) (7 / 20) := by
      have h1 : -(7 * (SC100 : ℝ)) ≤ 20 * (z100 : ℝ) := by
        have h := Int.cast_le (R := ℝ) |>.mpr hz1; push_cast at h; exact h
      have h2 : 20 * (z100 : ℝ) ≤ 7 * (SC100 : ℝ) := by
        have h := Int.cast_le (R := ℝ) |>.mpr hz2; push_cast at h; exact h
      constructor <;> [rw [le_div_iff₀ hsc100]; rw [div_le_iff₀ hsc100] ] <;> linarith
    have hdd_mono := ddR6_antitone hz_in hz100_in ht_hi
    have hdd_lo := (horner100_sound z100 (ddRList 6)).1
    have hdd_pow : ((horner100 z100 (ddRList 6)).1 : ℝ) / (SC100 : ℝ) ≤ evalPowL (ddRList 6) z :=
      (div_le_div_of_nonneg_right hdd_lo hsc100.le).trans hdd_mono
    have hrf2 := Rfun2_ddRList_35 6 (z := z) (by rw [abs_le]; constructor <;> linarith [hz_in.1, hz_in.2])
    rw [show small.coeff 6 (0 : Fin 16) + z = t by unfold z; ring] at hrf2
    have h2h : 2 * ((h100 : ℝ) / (SC100 : ℝ)) ≤
        ((two25 : ℝ) + ((horner100 z100 (ddRList 6)).1 : ℝ) - (err10 : ℝ)) / (SC100 : ℝ) := by
      have hdiv := ediv_le_div_real (two25 + (horner100 z100 (ddRList 6)).1 - err10) 2 (by norm_num)
      have h1 : 2 * (h100 : ℝ) ≤ (two25 : ℝ) + ((horner100 z100 (ddRList 6)).1 : ℝ) - (err10 : ℝ) := by
        unfold h100; push_cast at hdiv; linarith
      rw [mul_div_assoc']; exact div_le_div_of_nonneg_right h1 hsc100.le
    have h2_25 : (two25 : ℝ) / (SC100 : ℝ) ≤ 2 / 25 := by
      unfold two25
      have hnat : 25 * ((2 * SC100) / 25) ≤ 2 * SC100 := Nat.mul_div_le _ _
      have hR : 25 * (((2 * SC100) / 25 : ℕ) : ℝ) ≤ 2 * (SC100 : ℝ) := by exact_mod_cast hnat
      rw [div_le_iff₀ hsc100, Int.cast_natCast]; linarith
    have h1e10 : (1e-10 : ℝ) ≤ (err10 : ℝ) / (SC100 : ℝ) := by
      unfold err10
      have hnat : SC100 ≤ 10 ^ 10 * ((SC100 + 10 ^ 10 - 1) / 10 ^ 10) := by
        have hd := Nat.div_add_mod (SC100 + 10 ^ 10 - 1) (10 ^ 10)
        have hm := Nat.mod_lt (SC100 + 10 ^ 10 - 1) (by norm_num : 0 < 10 ^ 10)
        omega
      have hR : (SC100 : ℝ) ≤ 10 ^ 10 * (((SC100 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℝ) := by exact_mod_cast hnat
      rw [le_div_iff₀ hsc100, Int.cast_natCast]; linarith
    rw [sub_div, add_div] at h2h
    linarith [(abs_le.mp hrf2).1]

set_option maxHeartbeats 1200000 in
theorem outerParts_spec {X : Layout 6} (hX : narrow.accepts X) (p : Fin 16)
    (hp : X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val)) :
    let op := outerParts.getD p.val dummyOuterPart
    op.blocks.length = 28 ∧
    val64 op.loP ≤ outerSt p.val ∧
    outerEn p.val + 25 / ((40.312 : ℝ) * 23) ≤ val64 op.hiP ∧
    OUTER_ALL_LO_DN ≤ op.loP ∧ op.hiP ≤ OUTER_ALL_HI_UP ∧
    ∀ j : Fin 28,
      let blk := op.blocks.getD j.val dummyOuterBlock
      let xa := outerXa j.val
      let za := outerXa (j.val + 1)
      ∃ hLo : ℝ, 0 < hLo ∧
        (∀ x ∈ part X.cuts small.R 6 ∩ Ioo (X.cuts 5 + xa) (X.cuts 5 + za),
          ∀ u, X.box small.R 6 x u →
            val64 blk.mLo ≤ (u + small.curve 6 x) / 2 ∧
            (u + small.curve 6 x) / 2 ≤ val64 blk.mHi ∧
            |u - small.curve 6 x| / 2 ≤ val64 blk.rMax ∧
            hLo * (u - small.curve 6 x) ^ 2 ≤ small.score r 6 x u) ∧
        ((Q (((40.312 : ℝ) + xa) / 5) - Q (((40.312 : ℝ) + za) / 5)) / Q ((40.312 : ℝ) / 5)) *
          ((sourcePDF 40.432 / Q ((40.432 : ℝ) / 5)) / (sourcePDF 40.312 / Q ((40.312 : ℝ) / 5))) / hLo ≤
          val64 blk.wUp := by
  intro op
  have hall := checkOuterGrid_ok; unfold checkOuterGrid at hall
  simp only [Bool.and_eq_true] at hall
  have hInfos := hall.1
  have hPart := (List.all_eq_true.mp hall.2) p (List.mem_finRange p)
  simp only [Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hPart
  obtain ⟨⟨⟨hlen, hloP1, hloP2⟩, hhiP1, hhiP2⟩, hBlks⟩ := hPart
  have hsc64 : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  have hsc100 : (0 : ℝ) < (SC100 : ℝ) := by unfold SC100; norm_num
  have hXc5 : X.cuts 5 ∈ Icc (40.312 : ℝ) 40.432 := hX.1 5
  refine ⟨hlen, ?_, ?_, hloP2, hhiP2, fun j => ?_⟩
  · unfold val64 outerSt
    have hR : (op.loP : ℝ) * 16000 ≤ ((44441 * 16 + 268 * p.val : ℕ) : ℝ) * (SC64 : ℝ) := by exact_mod_cast hloP1
    push_cast at hR; rw [div_le_div_iff₀ hsc64 (by norm_num)]; linarith
  · unfold val64 outerEn
    have hR : (((44441 * 16 + 268 * (p.val + 1)) * 40312 * 23 + 25 * 16000 * 1000 : ℕ) : ℝ) * (SC64 : ℝ) ≤
        (op.hiP : ℝ) * (16000 * 40312 * 23) := by exact_mod_cast hhiP1
    push_cast at hR ⊢
    rw [show (44441 * 16 + 268 * ((p.val : ℝ) + 1)) / 16000 + 25 / (40.312 * 23) =
        ((44441 * 16 + 268 * ((p.val : ℝ) + 1)) * 40312 * 23 + 25 * 16000 * 1000) / (16000 * 40312 * 23) by ring]
    rw [div_le_div_iff₀ (by norm_num) hsc64]; linarith
  · intro blk xa za
    have hB := (List.all_eq_true.mp hBlks) j (List.mem_finRange j)
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hB
    have hj_mem : outerBandInfo j.val ∈ (List.range 28).map outerBandInfo :=
      List.mem_map.mpr ⟨j.val, List.mem_range.mpr j.isLt, rfl⟩
    have hInfo := (List.all_eq_true.mp hInfos) (outerBandInfo j.val) hj_mem
    have hget_info : ((List.range 28).map outerBandInfo).getD j.val (false, 0, 0, 0) = outerBandInfo j.val := by
      rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range j.isLt]
      simp
    rw [hget_info] at hB
    rcases hbi : outerBandInfo j.val with ⟨okI, vLo64, vHi64, qFac128⟩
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
    set stNum : ℕ := 44441 * 16 + 268 * p.val
    set enNum : ℕ := 44441 * 16 + 268 * (p.val + 1)
    set uLoNum : ℕ := 1127 * stNum
    set uHiNum : ℕ := 1127 * enNum + 2 * 3619 * (j.val + 1) * (j.val + 1)
    set z100 : ℤ := zHiUpper100 uHiNum vHi64
    set err10 : ℤ := (((SC100 + 10 ^ 10 - 1) / 10 ^ 10 : ℕ) : ℤ)
    set two25 : ℤ := (((2 * SC100) / 25 : ℕ) : ℤ)
    set h100 : ℤ := (two25 + (horner100 z100 (ddRList 6)).1 - err10) / 2
    refine ⟨(h100 : ℝ) / (SC100 : ℝ), div_pos (by exact_mod_cast hhPos) hsc100, ?_, ?_⟩
    · have hcb_ok : chebBoxCheck 6 (outerXLoE15 j.val) (outerXHiE15 j.val) vLo64 vHi64 = true := by
        unfold chebBoxCheck; rw [← hvLo_eq, ← hvHi_eq]
        simp only [hdenPos, hrLoNeg, hrHiNeg, Bool.and_self, le_refl, decide_true]
      rw [hvLo_eq] at hvLo44
      exact outerBlock_box_spec hX p hp j blk vLo64 vHi64 hcb_ok hvLo44 hmLo hmHi hr1 hr2 hz1 hz2
    · exact outerBlock_wUp_spec j blk.wUp qFac128 h100 hdecBGe hsubLe hqFac_eq hhPos hwNat

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Band6Cert
