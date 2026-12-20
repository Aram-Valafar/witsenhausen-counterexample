import Discharge.ValueFirstMatrix.MomentsCore
import Discharge.ValueFirstMatrix.Geometry

/-! Soundness proofs connecting `MomentsCore.checkPieceMoments bi = true` (certified in
`M0..M5.lean`) to the real Gaussian source integrals for `mInZ` (20 moments) and
`wOutZ` (27 moments) across all 6 interior bands. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsSound

open Witsenhausen.Anchor Witsenhausen.Anchor.Frozen
open Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.CalLinksCore
open Witsenhausen.Anchor.Discharge.CalLinksKernel
open Witsenhausen.Anchor.Discharge.CalLinksEval
open Witsenhausen.Anchor.Discharge.CalLinksDriver
open Witsenhausen.Anchor.Discharge.CalLinksBands
open Witsenhausen.Anchor.Discharge.ValueFirstSheetR
open Witsenhausen.Anchor.Discharge.ValueFirstPrice
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Data
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Analytic
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsCore
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Geometry

/-! ### 1. `pdfMidScaled128` & `checkIvScaled128InSIv` Soundness -/

private theorem scale_le_155 : (ScalarIntegrals.Fixed.scale : ℝ) ≤ (10 : ℝ) ^ 155 := by
  have h : ScalarIntegrals.Fixed.scale ≤ 10 ^ 155 := by decide +kernel
  exact_mod_cast h

theorem pdfMidScaled128_sound {loE hiE : ℤ} {sB : ℕ}
    (hge : 200 * sB * (10 ^ 27) ≤ (loE + hiE).natAbs ^ 2)
    (hdec : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay ((loE + hiE).natAbs * (loE + hiE).natAbs - 200 * sB * (10 ^ 27)) (200 * (10 ^ 30))) :
    let mid : ℝ := ((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 15)
    let (pDn, pUp) := pdfMidScaled128 loE hiE sB
    (pDn : ℝ) / (2 : ℝ) ^ 128 ≤ sourcePDF mid * Real.exp ((sB : ℝ) / 1000) ∧
    sourcePDF mid * Real.exp ((sB : ℝ) / 1000) ≤ (pUp : ℝ) / (2 : ℝ) ^ 128 := by
  intro mid
  dsimp only [pdfMidScaled128]
  set sumE := (loE + hiE).natAbs
  set num := sumE * sumE - 200 * sB * (10 ^ 27)
  set den := 200 * (10 ^ 30)
  set sc := ScalarIntegrals.Fixed.scale
  set dec := ScalarIntegrals.Fixed.decay num den
  have hden_pos : 0 < den := by unfold den; positivity
  have hsc_pos : (0 : ℝ) < (sc : ℝ) := ScalarIntegrals.Fixed.sreal
  have hsc_nat : 0 < sc := by
    have : (0 : ℝ) < (sc : ℝ) := hsc_pos; exact_mod_cast this
  have hdecay := (ScalarIntegrals.Fixed.decay_spec num hden_pos).2
  rw [ScalarIntegrals.Fixed.value] at hdecay
  change |(dec : ℝ) / (sc : ℝ) - Real.exp (-((num : ℝ) / (den : ℝ)))| ≤ 1e-134 at hdecay
  have h134 : (1e-134 : ℝ) * (sc : ℝ) ≤ (10 : ℝ) ^ 21 := by linarith [scale_le_155]
  have hnum_eq : (num : ℝ) / (den : ℝ) = mid ^ 2 / 50 - (sB : ℝ) / 1000 := by
    have hge' : 200 * sB * (10 ^ 27) ≤ sumE * sumE := by simpa [sq] using hge
    have hsumR : (sumE : ℝ) ^ 2 = ((loE : ℝ) + (hiE : ℝ)) ^ 2 := by
      have : ((sumE : ℤ) : ℝ) ^ 2 = ((loE + hiE : ℤ) : ℝ) ^ 2 := by
        rw [← Int.cast_pow, ← Int.cast_pow]; congr 1
        simp [sumE, sq_abs]
      simpa using this
    unfold num den mid
    rw [Nat.cast_sub hge']; push_cast
    have hsq : (sumE : ℝ) * (sumE : ℝ) = ((loE : ℝ) + (hiE : ℝ)) ^ 2 := by rw [← sq]; exact hsumR
    rw [hsq]; ring
  rw [hnum_eq] at hdecay
  have hexp_eq : sourcePDF mid * Real.exp ((sB : ℝ) / 1000) =
      (phi 0 / 5) * Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) := by
    rw [sourcePDF_eq_phi_div5, phi_exp, mul_div_right_comm, mul_assoc, ← Real.exp_add]
    congr 2; ring
  have he_lo : ((dec - 10 ^ 21 : ℕ) : ℝ) / (sc : ℝ) ≤ Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) := by
    rw [Nat.cast_sub hdec, Nat.cast_pow, Nat.cast_ofNat]
    have h1 := (abs_le.mp hdecay).2
    have h2 : (1e-134 : ℝ) ≤ (10 : ℝ) ^ 21 / (sc : ℝ) := (le_div_iff₀ hsc_pos).mpr h134
    rw [sub_div]; linarith
  have he_hi : Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) ≤ ((dec + 10 ^ 21 : ℕ) : ℝ) / (sc : ℝ) := by
    rw [Nat.cast_add, Nat.cast_pow, Nat.cast_ofNat]
    have h1 := (abs_le.mp hdecay).1
    have h2 : (1e-134 : ℝ) ≤ (10 : ℝ) ^ 21 / (sc : ℝ) := (le_div_iff₀ hsc_pos).mpr h134
    rw [add_div]; linarith
  have hpi := abs_le.mp ScalarIntegrals.Fixed.Pi.density
  have hpi_ge : 1 ≤ ScalarIntegrals.Fixed.Pi.constant := by norm_num [ScalarIntegrals.Fixed.Pi.constant]
  have hphi_lo : ((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) / 10 ^ 90 ≤ phi 0 := by
    rw [Nat.cast_sub hpi_ge]; push_cast; rw [sub_div]; linarith [hpi.2]
  have hphi_hi : phi 0 ≤ ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) / 10 ^ 90 := by
    push_cast; rw [add_div]; linarith [hpi.1]
  set denom := 5 * (10 ^ 90) * sc
  have hdenom_pos : 0 < denom := Nat.mul_pos (by norm_num) hsc_nat
  have hdenomR : (0 : ℝ) < (denom : ℝ) := Nat.cast_pos.mpr hdenom_pos
  have h2_128 : (0 : ℝ) < (2 : ℝ) ^ 128 := pow_pos two_pos 128
  rw [hexp_eq]; constructor
  · have hprod : ((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) * ((dec - 10 ^ 21 : ℕ) : ℝ) / (denom : ℝ) ≤
        (phi 0 / 5) * Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) := by
      have h1 := mul_le_mul (div_le_div_of_nonneg_right hphi_lo (by norm_num : (0 : ℝ) ≤ 5))
        he_lo (div_nonneg (Nat.cast_nonneg _) hsc_pos.le) (div_nonneg (phi_pos 0).le (by norm_num))
      refine le_trans (le_of_eq ?_) h1
      unfold denom; rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, Nat.cast_ofNat]; ring
    refine le_trans ?_ hprod
    rw [div_le_div_iff₀ h2_128 hdenomR]
    set prodM := (ScalarIntegrals.Fixed.Pi.constant - 1) * (dec - 10 ^ 21)
    have hnat : ((prodM <<< 128) / denom) * denom ≤ prodM * 2 ^ 128 := by
      rw [← Nat.shiftLeft_eq]; exact Nat.div_mul_le_self _ _
    have hR : (((prodM <<< 128) / denom : ℕ) : ℝ) * (denom : ℝ) ≤
        ((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) * ((dec - 10 ^ 21 : ℕ) : ℝ) * (2 : ℝ) ^ 128 := by
      have h1 : ((((prodM <<< 128) / denom) * denom : ℕ) : ℝ) ≤ ((prodM * 2 ^ 128 : ℕ) : ℝ) :=
        Nat.cast_le (α := ℝ) |>.mpr hnat
      rw [Nat.cast_mul] at h1
      conv_rhs at h1 => rw [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
      simpa only [prodM, Nat.cast_mul] using h1
    linarith
  · have hprod : (phi 0 / 5) * Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) ≤
        ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) * ((dec + 10 ^ 21 : ℕ) : ℝ) / (denom : ℝ) := by
      have h1 := mul_le_mul (div_le_div_of_nonneg_right hphi_hi (by norm_num : (0 : ℝ) ≤ 5))
        he_hi (Real.exp_pos _).le (div_nonneg (div_nonneg (Nat.cast_nonneg _) (by positivity)) (by norm_num))
      refine h1.trans_eq ?_
      unfold denom; rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, Nat.cast_ofNat]; ring
    refine hprod.trans ?_
    rw [div_le_div_iff₀ hdenomR h2_128]
    set prodN := (ScalarIntegrals.Fixed.Pi.constant + 1) * (dec + 10 ^ 21)
    have hnat : prodN * 2 ^ 128 ≤ (((prodN <<< 128) + denom - 1) / denom) * denom := by
      rw [← Nat.shiftLeft_eq]
      have hd := Nat.div_add_mod ((prodN <<< 128) + denom - 1) denom
      have hm := Nat.mod_lt ((prodN <<< 128) + denom - 1) hdenom_pos
      rw [mul_comm] at hd; omega
    have hR : ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) * ((dec + 10 ^ 21 : ℕ) : ℝ) * (2 : ℝ) ^ 128 ≤
        ((((prodN <<< 128) + denom - 1) / denom : ℕ) : ℝ) * (denom : ℝ) := by
      have h1 := Nat.cast_le (α := ℝ) |>.mpr hnat
      rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h1
      simpa only [prodN, Nat.cast_mul] using h1
    linarith

theorem checkIvScaled128InSIv_sound {I : Iv} {pDn pUp scaleDen : ℕ} {target : SIv} {x p : ℝ}
    (hchk : checkIvScaled128InSIv I pDn pUp scaleDen target = true)
    (hx : I.Has x) (hp1 : (pDn : ℝ) / (2 : ℝ) ^ 128 ≤ p) (hp2 : p ≤ (pUp : ℝ) / (2 : ℝ) ^ 128)
    (hsd : 0 < scaleDen) :
    target.mem (x * p / (scaleDen : ℝ)) := by
  have h2_40 : (0 : ℝ) < (2 : ℝ) ^ 40 := pow_pos two_pos 40
  have h2_64 : (0 : ℝ) < (2 : ℝ) ^ 64 := pow_pos two_pos 64
  have h2_128 : (0 : ℝ) < (2 : ℝ) ^ 128 := pow_pos two_pos 128
  have h2_168 : (0 : ℝ) < (2 : ℝ) ^ 168 := pow_pos two_pos 168
  have h168_eq : (2 : ℝ) ^ 168 = (2 : ℝ) ^ 104 * (2 : ℝ) ^ 64 := by rw [← pow_add]
  have hp0 : 0 ≤ p := (div_nonneg (Nat.cast_nonneg _) h2_128.le).trans hp1
  have hsdR : (0 : ℝ) < (scaleDen : ℝ) := Nat.cast_pos.mpr hsd
  have hS : (S : ℝ) = (2 : ℝ) ^ 40 := by
    have h : S = 2 ^ 40 := by decide
    rw [h, Nat.cast_pow, Nat.cast_ofNat]
  have hSC64 : (SC64 : ℝ) = (2 : ℝ) ^ 64 := by
    have h : SC64 = 2 ^ 64 := by decide
    rw [h, Nat.cast_pow, Nat.cast_ofNat]
  have hd104 : ((scaleDen <<< 104 : ℕ) : ℝ) = (scaleDen : ℝ) * (2 : ℝ) ^ 104 := by
    rw [Nat.shiftLeft_eq, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
  unfold checkIvScaled128InSIv at hchk
  simp only [Bool.and_eq_true] at hchk
  obtain ⟨hlo, hhi⟩ := hchk
  constructor
  · -- target.lo.toReal ≤ x * p / scaleDen
    cases hIn : I.lo.neg
    · simp only [hIn, Bool.false_eq_true, ↓reduceIte, Bool.or_eq_true] at hlo
      have hxlo : (I.lo.mag : ℝ) / (2 : ℝ) ^ 40 ≤ x := by
        have := hx.1; simp only [SN.toReal, hIn, Bool.false_eq_true, ↓reduceIte, hS] at this; exact this
      have hxlo_nn : 0 ≤ (I.lo.mag : ℝ) / (2 : ℝ) ^ 40 := div_nonneg (Nat.cast_nonneg _) h2_40.le
      have hnn : 0 ≤ x * p / (scaleDen : ℝ) := div_nonneg (mul_nonneg (hxlo_nn.trans hxlo) hp0) hsdR.le
      rcases hlo with htNeg | hle
      · simp only [SNat.toReal, htNeg, ↓reduceIte]; linarith [val64_nonneg target.lo.mag]
      · have hnat : target.lo.mag * (scaleDen <<< 104) ≤ I.lo.mag * pDn := decide_eq_true_eq.mp hle
        have hR : (target.lo.mag : ℝ) * ((scaleDen : ℝ) * (2 : ℝ) ^ 104) ≤ (I.lo.mag : ℝ) * (pDn : ℝ) := by
          rw [← hd104]; exact_mod_cast hnat
        have h1 : (target.lo.mag : ℝ) / (2 : ℝ) ^ 64 ≤ ((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) * ((pDn : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) := by
          rw [show ((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) * ((pDn : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) =
              ((I.lo.mag : ℝ) * (pDn : ℝ)) / ((scaleDen : ℝ) * (2 : ℝ) ^ 168) by rw [show (2 : ℝ) ^ 168 = (2 : ℝ) ^ 40 * (2 : ℝ) ^ 128 by rw [← pow_add] ]; ring]
          rw [div_le_div_iff₀ h2_64 (mul_pos hsdR h2_168), h168_eq]
          have := mul_le_mul_of_nonneg_right hR h2_64.le; linarith
        have h2 : ((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) * ((pDn : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) ≤ x * p / (scaleDen : ℝ) := by
          refine div_le_div_of_nonneg_right ?_ hsdR.le
          exact mul_le_mul hxlo hp1 (div_nonneg (Nat.cast_nonneg _) h2_128.le) (hxlo_nn.trans hxlo)
        cases ht : target.lo.isNeg
        · simp only [SNat.toReal, ht, Bool.false_eq_true, ↓reduceIte, val64, hSC64]; exact h1.trans h2
        · simp only [SNat.toReal, ht, ↓reduceIte]; linarith [val64_nonneg target.lo.mag]
    · simp only [hIn, ↓reduceIte, Bool.and_eq_true] at hlo
      have hxlo : -((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) ≤ x := by
        have := hx.1; simp only [SN.toReal, hIn, ↓reduceIte, hS] at this; exact this
      have hnat : I.lo.mag * pUp ≤ target.lo.mag * (scaleDen <<< 104) := decide_eq_true_eq.mp hlo.2
      have hR : (I.lo.mag : ℝ) * (pUp : ℝ) ≤ (target.lo.mag : ℝ) * ((scaleDen : ℝ) * (2 : ℝ) ^ 104) := by
        rw [← hd104]; exact_mod_cast hnat
      have h1 : ((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) * ((pUp : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) ≤ (target.lo.mag : ℝ) / (2 : ℝ) ^ 64 := by
        rw [show ((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) * ((pUp : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) =
            ((I.lo.mag : ℝ) * (pUp : ℝ)) / ((scaleDen : ℝ) * (2 : ℝ) ^ 168) by rw [show (2 : ℝ) ^ 168 = (2 : ℝ) ^ 40 * (2 : ℝ) ^ 128 by rw [← pow_add] ]; ring]
        rw [div_le_div_iff₀ (mul_pos hsdR h2_168) h2_64, h168_eq]
        have := mul_le_mul_of_nonneg_right hR h2_64.le; linarith
      have h2 : -(((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) * ((pUp : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ)) ≤ x * p / (scaleDen : ℝ) := by
        rw [← neg_div]; refine div_le_div_of_nonneg_right ?_ hsdR.le
        have hm1 : -((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) * p ≤ x * p := mul_le_mul_of_nonneg_right hxlo hp0
        have hm2 : ((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) * p ≤ ((I.lo.mag : ℝ) / (2 : ℝ) ^ 40) * ((pUp : ℝ) / (2 : ℝ) ^ 128) :=
          mul_le_mul_of_nonneg_left hp2 (div_nonneg (Nat.cast_nonneg _) h2_40.le)
        linarith
      simp only [SNat.toReal, hlo.1, ↓reduceIte, val64, hSC64]; linarith
  · -- x * p / scaleDen ≤ target.hi.toReal
    cases hIn : I.hi.neg
    · simp only [hIn, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true, Bool.not_eq_true'] at hhi
      have hxhi : x ≤ (I.hi.mag : ℝ) / (2 : ℝ) ^ 40 := by
        have := hx.2; simp only [SN.toReal, hIn, Bool.false_eq_true, ↓reduceIte, hS] at this; exact this
      have hnat : I.hi.mag * pUp ≤ target.hi.mag * (scaleDen <<< 104) := decide_eq_true_eq.mp hhi.2
      have hR : (I.hi.mag : ℝ) * (pUp : ℝ) ≤ (target.hi.mag : ℝ) * ((scaleDen : ℝ) * (2 : ℝ) ^ 104) := by
        rw [← hd104]; exact_mod_cast hnat
      have h1 : ((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) * ((pUp : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) ≤ (target.hi.mag : ℝ) / (2 : ℝ) ^ 64 := by
        rw [show ((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) * ((pUp : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) =
            ((I.hi.mag : ℝ) * (pUp : ℝ)) / ((scaleDen : ℝ) * (2 : ℝ) ^ 168) by rw [show (2 : ℝ) ^ 168 = (2 : ℝ) ^ 40 * (2 : ℝ) ^ 128 by rw [← pow_add] ]; ring]
        rw [div_le_div_iff₀ (mul_pos hsdR h2_168) h2_64, h168_eq]
        have := mul_le_mul_of_nonneg_right hR h2_64.le; linarith
      have h2 : x * p / (scaleDen : ℝ) ≤ ((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) * ((pUp : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) := by
        refine div_le_div_of_nonneg_right ?_ hsdR.le
        exact (mul_le_mul_of_nonneg_right hxhi hp0).trans (mul_le_mul_of_nonneg_left hp2 (div_nonneg (Nat.cast_nonneg _) h2_40.le))
      simp only [SNat.toReal, hhi.1, Bool.false_eq_true, ↓reduceIte, val64, hSC64]; exact h2.trans h1
    · simp only [hIn, ↓reduceIte, Bool.or_eq_true, Bool.not_eq_true'] at hhi
      have hxhi : x ≤ -((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) := by
        have := hx.2; simp only [SN.toReal, hIn, ↓reduceIte, hS] at this; exact this
      have hnp : x * p / (scaleDen : ℝ) ≤ 0 := by
        have hx0 : x ≤ 0 := hxhi.trans (neg_nonpos.mpr (div_nonneg (Nat.cast_nonneg _) h2_40.le))
        exact div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonpos_of_nonneg hx0 hp0) hsdR.le
      rcases hhi with htPos | hle
      · simp only [SNat.toReal, htPos, Bool.false_eq_true, ↓reduceIte]; linarith [val64_nonneg target.hi.mag]
      · have hnat : target.hi.mag * (scaleDen <<< 104) ≤ I.hi.mag * pDn := decide_eq_true_eq.mp hle
        have hR : (target.hi.mag : ℝ) * ((scaleDen : ℝ) * (2 : ℝ) ^ 104) ≤ (I.hi.mag : ℝ) * (pDn : ℝ) := by
          rw [← hd104]; exact_mod_cast hnat
        have h1 : (target.hi.mag : ℝ) / (2 : ℝ) ^ 64 ≤ ((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) * ((pDn : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) := by
          rw [show ((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) * ((pDn : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ) =
              ((I.hi.mag : ℝ) * (pDn : ℝ)) / ((scaleDen : ℝ) * (2 : ℝ) ^ 168) by rw [show (2 : ℝ) ^ 168 = (2 : ℝ) ^ 40 * (2 : ℝ) ^ 128 by rw [← pow_add] ]; ring]
          rw [div_le_div_iff₀ h2_64 (mul_pos hsdR h2_168), h168_eq]
          have := mul_le_mul_of_nonneg_right hR h2_64.le; linarith
        have h2 : x * p / (scaleDen : ℝ) ≤ -(((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) * ((pDn : ℝ) / (2 : ℝ) ^ 128) / (scaleDen : ℝ)) := by
          rw [← neg_div]; refine div_le_div_of_nonneg_right ?_ hsdR.le
          have hm1 : x * p ≤ -((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) * p := mul_le_mul_of_nonneg_right hxhi hp0
          have hm2 : ((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) * ((pDn : ℝ) / (2 : ℝ) ^ 128) ≤ ((I.hi.mag : ℝ) / (2 : ℝ) ^ 40) * p :=
            mul_le_mul_of_nonneg_left hp1 (div_nonneg (Nat.cast_nonneg _) h2_40.le)
          linarith
        cases ht : target.hi.isNeg
        · simp only [SNat.toReal, ht, Bool.false_eq_true, ↓reduceIte]; linarith [val64_nonneg target.hi.mag]
        · simp only [SNat.toReal, ht, ↓reduceIte, val64, hSC64]; linarith

/-! ### 2. `ValidGrid`, `updateMoments`, `runMinLoop`, `runWoutLoop`, and Full Moment Soundness -/

private theorem sub_toReal_eq_mag {s0 s1 : SN} (hle : s0.toReal ≤ s1.toReal) :
    s1.toReal - s0.toReal = ((SN.sub s1 s0).mag : ℝ) / S := by
  have h := SN.toReal_sub s1 s0
  rcases hd : SN.sub s1 s0 with ⟨_ | _, m⟩
  · rw [hd] at h; rw [show (SN.mk false m).toReal = (m : ℝ) / S from by simp [SN.toReal]] at h; linarith
  · rw [hd] at h; rw [show (SN.mk true m).toReal = -((m : ℝ) / S) from by simp [SN.toReal]] at h
    have hnn : (0 : ℝ) ≤ (m : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
    linarith

private def ValidGrid : List SN → ℝ → ℝ → Prop
  | [], _, _ => False
  | [s], a, b => s.toReal = a ∧ s.toReal = b
  | s0 :: s1 :: rest, a, b =>
      s0.toReal = a ∧ s0.toReal ≤ s1.toReal ∧
      s1.toReal - s0.toReal = ((SN.sub s1 s0).mag : ℝ) / S ∧
      ValidGrid (s1 :: rest) s1.toReal b

private theorem validGrid_pos_part (step k m : ℕ) :
    ValidGrid ((List.range (k + 1)).map (fun i => SN.pos ((m + i) * step)))
      (((m * step : ℕ) : ℝ) / S) ((((m + k) * step : ℕ) : ℝ) / S) := by
  induction k generalizing m with
  | zero =>
    simp only [List.range_succ, List.range_zero, List.nil_append, List.map_cons, List.map_nil,
      Nat.add_zero, ValidGrid, SN.toReal_pos, and_self]
  | succ k ih =>
    rw [List.range_succ_eq_map, List.map_cons, List.map_map]
    have hcomp : (fun i => SN.pos ((m + i) * step)) ∘ (· + 1) =
        fun i => SN.pos (((m + 1) + i) * step) := by
      funext i; simp only [Function.comp_def]; congr 1; ring
    rw [hcomp]
    have hrest := ih (m + 1)
    rw [show m + 1 + k = m + (k + 1) by omega] at hrest
    rcases htl : (List.range (k + 1)).map (fun i => SN.pos (((m + 1) + i) * step)) with _ | ⟨s1, rest⟩
    · simp at htl
    · rw [htl] at hrest
      have hs1 : s1 = SN.pos ((m + 1) * step) := by
        rw [List.range_succ_eq_map, List.map_cons] at htl
        simpa using (List.cons.inj htl).1.symm
      subst hs1
      refine ⟨by simp [SN.toReal_pos], ?_, ?_, hrest⟩
      · simp only [SN.toReal_pos, Nat.add_zero]
        exact div_le_div_of_nonneg_right (by exact_mod_cast Nat.mul_le_mul_right step (Nat.le_succ m)) S_pos.le
      · exact sub_toReal_eq_mag (by
          simp only [SN.toReal_pos, Nat.add_zero]
          exact div_le_div_of_nonneg_right (by exact_mod_cast Nat.mul_le_mul_right step (Nat.le_succ m)) S_pos.le)

private theorem validGrid_neg_part (step k : ℕ) {tl : List SN} {b : ℝ}
    (htl : ValidGrid (SN.pos 0 :: tl) 0 b) :
    ValidGrid ((List.range k).map (fun i => SN.negOf ((k - i) * step)) ++ (SN.pos 0 :: tl))
      (-(((k * step : ℕ) : ℝ) / S)) b := by
  induction k with
  | zero => simpa [ValidGrid] using htl
  | succ k ih =>
    rw [List.range_succ_eq_map, List.map_cons, List.map_map, List.cons_append]
    have hcomp : (fun i => SN.negOf ((k + 1 - i) * step)) ∘ (· + 1) =
        fun i => SN.negOf ((k - i) * step) := by
      funext i; simp only [Function.comp_def]; congr 1; congr 1; omega
    rw [hcomp]
    rcases hrest : (List.range k).map (fun i => SN.negOf ((k - i) * step)) ++ (SN.pos 0 :: tl) with _ | ⟨s1, rest⟩
    · simp at hrest
    · rw [hrest] at ih
      have hs1_eq : s1.toReal = -(((k * step : ℕ) : ℝ) / S) := by
        cases rest with
        | nil => exact ih.1
        | cons _ _ => exact ih.1
      have hle : (SN.negOf ((k + 1 - 0) * step)).toReal ≤ s1.toReal := by
        rw [hs1_eq, SN.toReal_negOf, Nat.sub_zero, neg_le_neg_iff]
        exact div_le_div_of_nonneg_right (by exact_mod_cast Nat.mul_le_mul_right step (Nat.le_succ k)) S_pos.le
      refine ⟨by simp [SN.toReal_negOf], hle, sub_toReal_eq_mag hle, ?_⟩
      simpa [hs1_eq] using ih

private theorem validGrid_mkSGrid (nh : ℕ) (hdvd : nh * (S / nh) = S) :
    ValidGrid (MomentsCore.mkSGrid nh) (-1) 1 := by
  unfold MomentsCore.mkSGrid
  dsimp only
  set step := S / nh
  have hpos := validGrid_pos_part step nh 0
  simp only [Nat.zero_mul, Nat.cast_zero, zero_div, Nat.zero_add] at hpos
  rw [hdvd, div_self S_pos.ne'] at hpos
  have hhead : (List.range (nh + 1)).map (fun i => SN.pos (i * step)) =
      SN.pos 0 :: (List.range nh).map (fun i => SN.pos ((i + 1) * step)) := by
    rw [List.range_succ_eq_map, List.map_cons, List.map_map]
    simp only [Nat.zero_mul, Function.comp_def]
  rw [hhead] at hpos ⊢
  have hneg := validGrid_neg_part step nh hpos
  rwa [hdvd, div_self S_pos.ne'] at hneg

private theorem updateMoments_length (dy : ℕ) (d8m : Iv) (d8J : Jet2) (acc : List Iv) (pm : Iv) (pJ : Jet2) :
    (updateMoments dy d8m d8J acc pm pJ).length = acc.length := by
  induction acc generalizing pm pJ with
  | nil => rfl
  | cons a as ih => simp [updateMoments, ih]

private theorem updateMoments_sound {dy : ℕ} {d8m pm : Iv} {d8J pJ : Jet2}
    {base g : ℝ → ℝ} {y0 y1 : ℝ} (hy : y0 ≤ y1) (hdy : y1 - y0 = (dy : ℝ) / S)
    (hd8m : d8m.Has (g ((y0 + y1) / 2))) (hd8J : Jet2On d8J g y0 y1)
    (k0 : ℕ) (acc : List Iv) (prev : ℕ → ℝ)
    (hacc : ∀ i (hi : i < acc.length), (acc[i]).Has (prev (k0 + i)))
    (hpm : pm.Has (base ((y0 + y1) / 2) * g ((y0 + y1) / 2) ^ k0))
    (hpJ : Jet2On pJ (fun s => base s * g s ^ k0) y0 y1) :
    ∀ i (hi : i < (updateMoments dy d8m d8J acc pm pJ).length),
      ((updateMoments dy d8m d8J acc pm pJ)[i]).Has
        (prev (k0 + i) + ∫ s in y0..y1, base s * g s ^ (k0 + i)) := by
  induction acc generalizing k0 pm pJ with
  | nil => intro i hi; simp [updateMoments] at hi
  | cons a as ih =>
    intro i hi
    cases i with
    | zero =>
      simpa only [updateMoments, List.getElem_cons_zero, Nat.add_zero] using
        midAdd_sound_on (hacc 0 (by simp)) hpm ⟨pJ, rfl, hpJ⟩ hy hdy
    | succ j =>
      simp only [updateMoments, List.getElem_cons_succ]
      have hj : j < (updateMoments dy d8m d8J as (pm.mul d8m) (pJ.mul d8J)).length := by
        simpa [updateMoments] using hi
      have hpm' : (pm.mul d8m).Has (base ((y0 + y1) / 2) * g ((y0 + y1) / 2) ^ (k0 + 1)) := by
        have heq : base ((y0 + y1) / 2) * g ((y0 + y1) / 2) ^ k0 * g ((y0 + y1) / 2) =
            base ((y0 + y1) / 2) * g ((y0 + y1) / 2) ^ (k0 + 1) := by rw [pow_succ]; ring
        exact heq ▸ hpm.mul hd8m
      have hpJ' : Jet2On (pJ.mul d8J) (fun s => base s * g s ^ (k0 + 1)) y0 y1 := by
        have heq : (fun s => base s * g s ^ k0 * g s) = fun s => base s * g s ^ (k0 + 1) :=
          funext fun s => by rw [pow_succ]; ring
        exact heq ▸ hpJ.mul hd8J
      have hacc' : ∀ t (ht : t < as.length), (as[t]).Has (prev ((k0 + 1) + t)) := fun t ht => by
        have := hacc (t + 1) (by simpa using Nat.succ_lt_succ ht)
        simpa only [List.getElem_cons_succ, show k0 + (t + 1) = k0 + 1 + t by omega] using this
      have hres := ih (k0 + 1) hacc' hpm' hpJ' j hj
      simpa only [show k0 + 1 + j = k0 + (j + 1) by omega] using hres

private theorem isExpOk_spec {I : Iv} (h : isExpOk I = true) :
    I.hi.neg = true ∨ 0 < expNegDn I.hi.mag := by
  unfold isExpOk at h
  rcases Bool.or_eq_true _ _ |>.mp h with h1 | h2
  · exact Or.inl h1
  · exact Or.inr (Nat.blt_eq.mp h2)

private theorem isPosIv_spec {I : Iv} (h : isPosIv I = true) :
    (!I.lo.neg && Nat.blt 0 I.lo.mag && !I.hi.neg && Nat.blt 0 I.hi.mag) = true := h

private theorem intervalIntegrable_of_jet2On {J : Jet2} {f : ℝ → ℝ} {a b : ℝ}
    (hJ : Jet2On J f a b) (hab : a ≤ b) : IntervalIntegrable f volume a b := by
  obtain ⟨f', _, hd1, _, _, _, _⟩ := hJ
  have hcont : ContinuousOn f (Icc a b) := fun x hx => (hd1 x hx).continuousAt.continuousWithinAt
  exact hcont.intervalIntegrable_of_Icc hab

private theorem negHalfSN_eq : negHalfSN.toReal = -(1 / 2 : ℝ) := by
  unfold negHalfSN; simp only [SN.toReal_negOf, S]; norm_num

private theorem runMinLoop_length (cZ : Fin 16 → Iv) (halfIv twoMid alpIv betIv : Iv)
    (gs : List SN) (ok : Bool) (acc : List Iv) :
    (runMinLoop cZ halfIv twoMid alpIv betIv gs (ok, acc)).2.length = acc.length := by
  induction gs generalizing ok acc with
  | nil => rfl
  | cons s0 rest ih =>
    cases rest with
    | nil => rfl
    | cons s1 rest' =>
      unfold runMinLoop
      rw [ih, updateMoments_length]

private theorem runWoutLoop_length (cZ : Fin 16 → Iv) (kc : List (Bool × ℕ))
    (halfIv twoMid alpIv betIv : Iv) (gs : List SN) (ok : Bool) (acc : List Iv) :
    (runWoutLoop cZ kc halfIv twoMid alpIv betIv gs (ok, acc)).2.length = acc.length := by
  induction gs generalizing ok acc with
  | nil => rfl
  | cons s0 rest ih =>
    cases rest with
    | nil => rfl
    | cons s1 rest' =>
      unfold runWoutLoop
      rw [ih, updateMoments_length]

private theorem runMinLoop_sound {cZ : Fin 16 → Iv} {c : Fin 16 → ℝ}
    {halfIv twoMid alpIv betIv : Iv} {half mid alp bet : ℝ}
    (hc : ∀ k : Fin 16, (cZ k).Has (c k))
    (hhalf : halfIv.Has half) (htwoMid : twoMid.Has (2 * mid))
    (halp : alpIv.Has alp) (hbet : betIv.Has bet) :
    ∀ (gs : List SN) {a b : ℝ} (hg : ValidGrid gs a b) (ok : Bool) (acc : List Iv) (prev : ℕ → ℝ),
      (∀ i (hi : i < acc.length), (acc[i]).Has (prev i)) →
      (runMinLoop cZ halfIv twoMid alpIv betIv gs (ok, acc)).1 = true →
      let dFun (s : ℝ) := ∑ k : Fin 16, c k * Reference.mode (alp + bet * s) k.val
      let base (s : ℝ) := Real.exp (-(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s))) *
          Real.exp (-(1 / 2 : ℝ) * (dFun s) ^ 2)
      let res := (runMinLoop cZ halfIv twoMid alpIv betIv gs (ok, acc)).2
      ∀ i (hi : i < res.length),
        (res[i]).Has (prev i + ∫ s in a..b, base s * (8 * dFun s) ^ i) := by
  intro gs
  induction gs with
  | nil => intro _ _ hg; exact False.elim hg
  | cons s0 rest ih =>
    cases rest with
    | nil =>
      intro a b hg ok acc prev hacc _ dFun base res i hi
      obtain ⟨ha, hb⟩ := hg
      have hab : a = b := ha.symm.trans hb
      subst hab
      simp only [intervalIntegral.integral_same, add_zero]
      exact hacc i hi
    | cons s1 rest' =>
      intro a b hg ok acc prev hacc hok dFun base res i hi
      obtain ⟨ha, hle, hdy, hrest⟩ := hg
      subst ha
      unfold runMinLoop at hok
      dsimp only [res, runMinLoop] at hok hi ⊢
      set smIv := (Iv.add (Iv.pt s0) (Iv.pt s1)).divNat 2
      set sIv : Iv := ⟨s0, s1⟩
      set um := alpIv.add (betIv.mul smIv)
      set dm := chebEvalIv 16 cZ um
      set d8m := eightIv.mul dm
      set hsm := halfIv.mul smIv
      set wArgM := negInv50Iv.mul (hsm.mul (twoMid.add hsm))
      set wm := wArgM.exp
      set eArgM := (Iv.pt negHalfSN).mul dm.sq
      set wem := wm.mul eArgM.exp
      set sJ := Jet2.var sIv
      set uJ := (Jet2.const alpIv).add ((Jet2.const betIv).mul sJ)
      set dJ := chebEvalJet2 16 cZ uJ
      set d8J := (Jet2.const eightIv).mul dJ
      set hsJ := (Jet2.const halfIv).mul sJ
      set wArgJ := (Jet2.const negInv50Iv).mul (hsJ.mul ((Jet2.const twoMid).add hsJ))
      set wJ := wArgJ.exp
      set eArgJ := (Jet2.const (Iv.pt negHalfSN)).mul dJ.sq
      set weJ := wJ.mul eArgJ.exp
      have hok_step : (ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v) = true := by
        by_contra hf
        have hfalse : (ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v) = false :=
          Bool.eq_false_iff.mpr hf
        have hkeep : ∀ (l : List SN) (as : List Iv),
            (runMinLoop cZ halfIv twoMid alpIv betIv l (false, as)).1 = false := by
          intro l; induction l with
          | nil => intro _; rfl
          | cons _ r ih' => cases r with
            | nil => intro _; rfl
            | cons _ _ => intro _; unfold runMinLoop; simp [ih']
        rw [hfalse, hkeep] at hok; exact Bool.false_ne_true hok
      simp only [Bool.and_eq_true] at hok_step
      obtain ⟨⟨⟨⟨_, he1⟩, he2⟩, he3⟩, he4⟩ := hok_step
      set sm : ℝ := (s0.toReal + s1.toReal) / 2
      have hsm_has : smIv.Has sm := by
        have h1 := (Iv.Has.pt (a := s0)).add (Iv.Has.pt (a := s1))
        simpa only [sm, Nat.cast_ofNat] using h1.divNat (k := 2) (by norm_num)
      have hum_has : um.Has (alp + bet * sm) := halp.add (hbet.mul hsm_has)
      have hdm_has : dm.Has (dFun sm) := chebEvalIv_sound (by norm_num) hc hum_has
      have hd8m_has : d8m.Has (8 * dFun sm) := eightIv_sound.mul hdm_has
      have hhsm_has : hsm.Has (half * sm) := hhalf.mul hsm_has
      have hwArgM_has : wArgM.Has (-(1 / 50 : ℝ) * ((half * sm) * (2 * mid + half * sm))) :=
        negInv50Iv_sound.mul (hhsm_has.mul (htwoMid.add hhsm_has))
      have hwm_has : wm.Has (Real.exp (-(1 / 50 : ℝ) * ((half * sm) * (2 * mid + half * sm)))) :=
        hwArgM_has.exp (isExpOk_spec he1)
      have heArgM_has : eArgM.Has (-(1 / 2 : ℝ) * (dFun sm) ^ 2) :=
        (negHalfSN_eq ▸ Iv.Has.pt).mul hdm_has.sq
      have hwem_has : wem.Has (base sm) := hwm_has.mul (heArgM_has.exp (isExpOk_spec he2))
      have hsJ_has : sJ.Has id s0.toReal s1.toReal := Jet2.Has.var (fun s hs => hs)
      have huJ_has : uJ.Has (fun s => alp + bet * s) s0.toReal s1.toReal :=
        (Jet2.Has.const halp).add ((Jet2.Has.const hbet).mul hsJ_has)
      have hdJ_has : dJ.Has dFun s0.toReal s1.toReal := chebEvalJet2_has (by norm_num) hc huJ_has
      have hd8J_has : d8J.Has (fun s => 8 * dFun s) s0.toReal s1.toReal :=
        (Jet2.Has.const eightIv_sound).mul hdJ_has
      have hhsJ_has : hsJ.Has (fun s => half * s) s0.toReal s1.toReal :=
        (Jet2.Has.const hhalf).mul hsJ_has
      have hwArgJ_has : wArgJ.Has (fun s => -(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s))) s0.toReal s1.toReal :=
        (Jet2.Has.const negInv50Iv_sound).mul (hhsJ_has.mul ((Jet2.Has.const htwoMid).add hhsJ_has))
      have hwJ_has : wJ.Has (fun s => Real.exp (-(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s)))) s0.toReal s1.toReal :=
        hwArgJ_has.exp (isExpOk_spec he3)
      have heArgJ_has : eArgJ.Has (fun s => -(1 / 2 : ℝ) * (dFun s) ^ 2) s0.toReal s1.toReal :=
        (Jet2.Has.const (negHalfSN_eq ▸ Iv.Has.pt)).mul hdJ_has.sq
      have hweJ_has : weJ.Has base s0.toReal s1.toReal :=
        hwJ_has.mul (heArgJ_has.exp (isExpOk_spec he4))
      have hupd := updateMoments_sound hle hdy hd8m_has (Jet2On.of_has hd8J_has) 0 acc prev
        (by simpa using hacc) (by simpa using hwem_has) (by simpa using Jet2On.of_has hweJ_has)
      have hnext := ih hrest _ (updateMoments (SN.sub s1 s0).mag d8m d8J acc wem weJ)
        (fun k => prev k + ∫ s in s0.toReal..s1.toReal, base s * (8 * dFun s) ^ k)
        (by simpa using hupd) hok i hi
      -- Combine ∫_{s0}^{s1} + ∫_{s1}^{b} = ∫_{s0}^{b} via continuity of `base s * (8 * dFun s) ^ i`
      have hcont_all : Continuous (fun s => base s * (8 * dFun s) ^ i) := by
        have hd_cont : Continuous dFun := by
          have : Continuous (fun u => ∑ k : Fin 16, c k * Reference.mode u k.val) := by
            have h1 := (chebEvalJet2_has (by norm_num) hc (Jet2.Has.var (a := 0) (b := 0) (I := Iv.zero)
              (fun _ h => by have hx0 : _ = (0 : ℝ) := le_antisymm h.2 h.1; rw [hx0]; exact Iv.Has.zero))).1
            exact continuous_iff_continuousAt.mpr fun x => (h1 x).continuousAt
          exact this.comp (by fun_prop)
        have hb_cont : Continuous base := by
          unfold base; exact (Real.continuous_exp.comp (by fun_prop)).mul (Real.continuous_exp.comp (by fun_prop))
        exact hb_cont.mul ((continuous_const.mul hd_cont).pow i)
      have hadj := intervalIntegral.integral_add_adjacent_intervals
        (hcont_all.intervalIntegrable (μ := volume) s0.toReal s1.toReal)
        (hcont_all.intervalIntegrable (μ := volume) s1.toReal b)
      have heq : prev i + (∫ s in s0.toReal..s1.toReal, base s * (8 * dFun s) ^ i) +
          (∫ s in s1.toReal..b, base s * (8 * dFun s) ^ i) =
          prev i + ∫ s in s0.toReal..b, base s * (8 * dFun s) ^ i := by
        rw [add_assoc, hadj]
      exact heq ▸ hnext

private theorem jet2On_pow {J : Jet2} {f : ℝ → ℝ} {a b : ℝ}
    (hf : Jet2On J f a b) (n : ℕ) :
    ∃ K : Jet2, Jet2On K (fun s => f s ^ n) a b := by
  induction n with
  | zero => exact ⟨Jet2.const Iv.one, Jet2On.of_has (Jet2.Has.const Iv.Has.one)⟩
  | succ n ih =>
    obtain ⟨K, hK⟩ := ih
    refine ⟨K.mul J, ?_⟩
    have heq : (fun s => f s ^ n * f s) = fun s => f s ^ (n + 1) := funext fun s => (pow_succ (f s) n).symm
    exact heq ▸ hK.mul hf

private theorem runWoutLoop_sound {cZ : Fin 16 → Iv} {c : Fin 16 → ℝ}
    {kc : List (Bool × ℕ)} {halfIv twoMid alpIv betIv : Iv} {half mid alp bet : ℝ}
    (hc : ∀ k : Fin 16, (cZ k).Has (c k))
    (hhalf : halfIv.Has half) (htwoMid : twoMid.Has (2 * mid))
    (halp : alpIv.Has alp) (hbet : betIv.Has bet) :
    ∀ (gs : List SN) {a b : ℝ} (hg : ValidGrid gs a b) (ok : Bool) (acc : List Iv) (prev : ℕ → ℝ),
      (∀ i (hi : i < acc.length), (acc[i]).Has (prev i)) →
      (runWoutLoop cZ kc halfIv twoMid alpIv betIv gs (ok, acc)).1 = true →
      let dFun (s : ℝ) := ∑ k : Fin 16, c k * Reference.mode (alp + bet * s) k.val
      let base (s : ℝ) := Real.exp (-(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s))) *
          Real.exp (-((dFun s) ^ 2)) / evalPolySN kc (dFun s)
      let res := (runWoutLoop cZ kc halfIv twoMid alpIv betIv gs (ok, acc)).2
      ∀ i (hi : i < res.length),
        IntervalIntegrable (fun s => base s * (8 * dFun s) ^ i) volume a b ∧
        (res[i]).Has (prev i + ∫ s in a..b, base s * (8 * dFun s) ^ i) := by
  intro gs
  induction gs with
  | nil => intro _ _ hg; exact False.elim hg
  | cons s0 rest ih =>
    cases rest with
    | nil =>
      intro a b hg ok acc prev hacc _ dFun base res i hi
      obtain ⟨ha, hb⟩ := hg
      have hab : a = b := ha.symm.trans hb
      subst hab
      exact ⟨IntervalIntegrable.refl, by simp only [intervalIntegral.integral_same, add_zero]; exact hacc i hi⟩
    | cons s1 rest' =>
      intro a b hg ok acc prev hacc hok dFun base res i hi
      obtain ⟨ha, hle, hdy, hrest⟩ := hg
      subst ha
      unfold runWoutLoop at hok
      dsimp only [res, runWoutLoop] at hok hi ⊢
      set smIv := (Iv.add (Iv.pt s0) (Iv.pt s1)).divNat 2
      set sIv : Iv := ⟨s0, s1⟩
      set um := alpIv.add (betIv.mul smIv)
      set dm := chebEvalIv 16 cZ um
      set d8m := eightIv.mul dm
      set km := polyEvalIv kc dm
      set hsm := halfIv.mul smIv
      set wArgM := negInv50Iv.mul (hsm.mul (twoMid.add hsm))
      set wm := wArgM.exp
      set eArgM := dm.sq.neg
      set wem := (wm.mul eArgM.exp).divPos km
      set sJ := Jet2.var sIv
      set uJ := (Jet2.const alpIv).add ((Jet2.const betIv).mul sJ)
      set dJ := chebEvalJet2 16 cZ uJ
      set d8J := (Jet2.const eightIv).mul dJ
      set kJ := polyEvalJet2 kc dJ
      set hsJ := (Jet2.const halfIv).mul sJ
      set wArgJ := (Jet2.const negInv50Iv).mul (hsJ.mul ((Jet2.const twoMid).add hsJ))
      set wJ := wArgJ.exp
      set eArgJ := dJ.sq.neg
      set weJ := (wJ.mul eArgJ.exp).divPos kJ
      have hok_step : (ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v &&
          isPosIv km && isPosIv kJ.v && isPosIv kJ.v.sq) = true := by
        by_contra hf
        have hfalse : (ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v &&
            isPosIv km && isPosIv kJ.v && isPosIv kJ.v.sq) = false := Bool.eq_false_iff.mpr hf
        have hkeep : ∀ (l : List SN) (as : List Iv),
            (runWoutLoop cZ kc halfIv twoMid alpIv betIv l (false, as)).1 = false := by
          intro l; induction l with
          | nil => intro _; rfl
          | cons _ r ih' => cases r with
            | nil => intro _; rfl
            | cons _ _ => intro _; unfold runWoutLoop; simp [ih']
        rw [hfalse, hkeep] at hok; exact Bool.false_ne_true hok
      simp only [Bool.and_eq_true] at hok_step
      obtain ⟨⟨⟨⟨⟨⟨⟨_, he1⟩, he2⟩, he3⟩, he4⟩, hp1⟩, hp2⟩, hp3⟩ := hok_step
      set sm : ℝ := (s0.toReal + s1.toReal) / 2
      have hsm_has : smIv.Has sm := by
        have h1 := (Iv.Has.pt (a := s0)).add (Iv.Has.pt (a := s1))
        simpa only [sm, Nat.cast_ofNat] using h1.divNat (k := 2) (by norm_num)
      have hum_has : um.Has (alp + bet * sm) := halp.add (hbet.mul hsm_has)
      have hdm_has : dm.Has (dFun sm) := chebEvalIv_sound (by norm_num) hc hum_has
      have hd8m_has : d8m.Has (8 * dFun sm) := eightIv_sound.mul hdm_has
      have hkm_has : km.Has (evalPolySN kc (dFun sm)) := polyEvalIv_sound kc hdm_has
      have hhsm_has : hsm.Has (half * sm) := hhalf.mul hsm_has
      have hwArgM_has : wArgM.Has (-(1 / 50 : ℝ) * ((half * sm) * (2 * mid + half * sm))) :=
        negInv50Iv_sound.mul (hhsm_has.mul (htwoMid.add hhsm_has))
      have hwm_has : wm.Has (Real.exp (-(1 / 50 : ℝ) * ((half * sm) * (2 * mid + half * sm)))) :=
        hwArgM_has.exp (isExpOk_spec he1)
      have heArgM_has : eArgM.Has (-((dFun sm) ^ 2)) := hdm_has.sq.neg
      have hwem_has : wem.Has (base sm) :=
        (hwm_has.mul (heArgM_has.exp (isExpOk_spec he2))).divPos hkm_has (isPosIv_spec hp1)
      have hsJ_has : sJ.Has id s0.toReal s1.toReal := Jet2.Has.var (fun s hs => hs)
      have huJ_has : uJ.Has (fun s => alp + bet * s) s0.toReal s1.toReal :=
        (Jet2.Has.const halp).add ((Jet2.Has.const hbet).mul hsJ_has)
      have hdJ_has : dJ.Has dFun s0.toReal s1.toReal := chebEvalJet2_has (by norm_num) hc huJ_has
      have hd8J_has : d8J.Has (fun s => 8 * dFun s) s0.toReal s1.toReal :=
        (Jet2.Has.const eightIv_sound).mul hdJ_has
      have hkJ_has : kJ.Has (fun s => evalPolySN kc (dFun s)) s0.toReal s1.toReal :=
        polyEvalJet2_sound kc hdJ_has
      have hhsJ_has : hsJ.Has (fun s => half * s) s0.toReal s1.toReal :=
        (Jet2.Has.const hhalf).mul hsJ_has
      have hwArgJ_has : wArgJ.Has (fun s => -(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s))) s0.toReal s1.toReal :=
        (Jet2.Has.const negInv50Iv_sound).mul (hhsJ_has.mul ((Jet2.Has.const htwoMid).add hhsJ_has))
      have hwJ_has : wJ.Has (fun s => Real.exp (-(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s)))) s0.toReal s1.toReal :=
        hwArgJ_has.exp (isExpOk_spec he3)
      have heArgJ_has : eArgJ.Has (fun s => -((dFun s) ^ 2)) s0.toReal s1.toReal := hdJ_has.sq.neg
      have hweJ_on : Jet2On weJ base s0.toReal s1.toReal :=
        (Jet2On.of_has (hwJ_has.mul (heArgJ_has.exp (isExpOk_spec he4)))).divPos
          (Jet2On.of_has hkJ_has) (isPosIv_spec hp2) (isPosIv_spec hp3)
      have hupd := updateMoments_sound hle hdy hd8m_has (Jet2On.of_has hd8J_has) 0 acc prev
        (by simpa using hacc) (by simpa using hwem_has) (by simpa using hweJ_on)
      have hnext := ih hrest _ (updateMoments (SN.sub s1 s0).mag d8m d8J acc wem weJ)
        (fun k => prev k + ∫ s in s0.toReal..s1.toReal, base s * (8 * dFun s) ^ k)
        (by simpa using hupd) hok i hi
      obtain ⟨Kp, hKp⟩ := jet2On_pow (Jet2On.of_has hd8J_has) i
      have hint_seg : IntervalIntegrable (fun s => base s * (8 * dFun s) ^ i) volume s0.toReal s1.toReal :=
        intervalIntegrable_of_jet2On (hweJ_on.mul hKp) hle
      have hint_all : IntervalIntegrable (fun s => base s * (8 * dFun s) ^ i) volume s0.toReal b :=
        hint_seg.trans hnext.1
      have hadj := intervalIntegral.integral_add_adjacent_intervals hint_seg hnext.1
      have heq : prev i + (∫ s in s0.toReal..s1.toReal, base s * (8 * dFun s) ^ i) +
          (∫ s in s1.toReal..b, base s * (8 * dFun s) ^ i) =
          prev i + ∫ s in s0.toReal..b, base s * (8 * dFun s) ^ i := by
        rw [add_assoc, hadj]
      exact ⟨hint_all, heq ▸ hnext.2⟩

private theorem cZeroIv_sound (bi : Fin 6) (j : Fin 16) :
    (cZeroIv bi j).Has (if j.val = 0 then 0 else small.coeff bi.castSucc j) := by
  unfold cZeroIv
  split_ifs with h0
  · exact Iv.Has.zero
  · have h := smallCoeffIv_sound bi.castSucc j
    unfold smallCoeffIv at h
    exact h

private theorem curve_sub_c0_eq (bi : Fin 6) (x : ℝ) :
    small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16) =
      ∑ j : Fin 16, (if j.val = 0 then 0 else small.coeff bi.castSucc j) *
        Reference.mode (small.arg bi.castSucc x) j.val := by
  unfold Model.curve
  change (∑ j : Fin 16, small.coeff bi.castSucc j * Reference.mode (small.arg bi.castSucc x) j.val) -
      small.coeff bi.castSucc (0 : Fin 16) = _
  have h0 : ∑ j : Fin 16, (if j.val = 0 then small.coeff bi.castSucc j else 0) *
      Reference.mode (small.arg bi.castSucc x) j.val = small.coeff bi.castSucc (0 : Fin 16) := by
    rw [Finset.sum_eq_single (0 : Fin 16)]
    · simp [Reference.mode]
    · intro b _ hb; have : b.val ≠ 0 := fun h => hb (Fin.ext h); simp [this]
    · intro h; exact False.elim (h (Finset.mem_univ _))
  rw [← h0, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  by_cases hj : j.val = 0 <;> simp [hj]

private theorem lRef_eq (bi : Fin 6) : MomentsCore.lRefE15 bi = ValueFirstPrice.lRefE15 bi.castSucc := by
  fin_cases bi <;> rfl

private theorem rRef_eq (bi : Fin 6) : MomentsCore.rRefE15 bi = ValueFirstPrice.rRefE15 bi.castSucc := by
  fin_cases bi <;> rfl

private theorem sourcePDF_shift_mid (mid dx : ℝ) :
    sourcePDF (mid + dx) = sourcePDF mid * Real.exp (-(1 / 50 : ℝ) * (dx * (2 * mid + dx))) := by
  rw [sourcePDF_eq_phi_div5, sourcePDF_eq_phi_div5, phi_exp ((mid + dx) / 5), phi_exp (mid / 5),
    div_mul_eq_mul_div, mul_assoc, ← Real.exp_add]
  congr 3; ring

private theorem arg_affine_eq (bi : Fin 6) (loE hiE : ℤ) (s : ℝ) :
    let lo : ℝ := (loE : ℝ) / (E15N : ℝ)
    let hi : ℝ := (hiE : ℝ) / (E15N : ℝ)
    let mid : ℝ := (lo + hi) / 2
    let half : ℝ := (hi - lo) / 2
    let alp : ℝ := ((loE + hiE - MomentsCore.lRefE15 bi - MomentsCore.rRefE15 bi : ℤ) : ℝ) / (E15N : ℝ) / (((MomentsCore.rRefE15 bi - MomentsCore.lRefE15 bi : ℤ) : ℝ) / (E15N : ℝ))
    let bet : ℝ := ((hiE - loE : ℤ) : ℝ) / (E15N : ℝ) / (((MomentsCore.rRefE15 bi - MomentsCore.lRefE15 bi : ℤ) : ℝ) / (E15N : ℝ))
    small.arg bi.castSucc (mid + half * s) = alp + bet * s := by
  intro lo hi mid half alp bet
  rw [small_arg_eq, ← lRef_eq, ← rRef_eq]
  have hE : (E15N : ℝ) ≠ 0 := by unfold E15N; norm_num
  have hRL : ((MomentsCore.rRefE15 bi : ℝ) - (MomentsCore.lRefE15 bi : ℝ)) ≠ 0 := by
    fin_cases bi <;> (unfold MomentsCore.rRefE15 MomentsCore.lRefE15; norm_num)
  unfold alp bet mid half lo hi
  push_cast
  field_simp [hE, hRL]; ring

private theorem integral_change_mid_half {lo hi : ℝ} (hpos : lo < hi) (F : ℝ → ℝ) :
    ((hi - lo) / 2) * (∫ s in (-1 : ℝ)..1, F ((lo + hi) / 2 + ((hi - lo) / 2) * s)) =
      ∫ x in lo..hi, F x := by
  set mid := (lo + hi) / 2
  set half := (hi - lo) / 2
  have hhalf : half ≠ 0 := by unfold half; linarith
  have h1 := intervalIntegral.integral_comp_mul_add (f := F) (a := (-1 : ℝ)) (b := (1 : ℝ)) (c := half) (d := mid) hhalf
  have hrew : (fun s => F (mid + half * s)) = fun s => F (half * s + mid) := funext fun s => by ring_nf
  rw [hrew, h1]
  have hlo : half * (-1 : ℝ) + mid = lo := by unfold mid half; ring
  have hhi : half * (1 : ℝ) + mid = hi := by unfold mid half; ring
  rw [hlo, hhi, smul_eq_mul, ← mul_assoc, mul_inv_cancel₀ hhalf, one_mul]

private theorem nPanels_dvd (bi : Fin 6) : nPanelsHalf bi * (S / nPanelsHalf bi) = S := by
  fin_cases bi <;> decide

private theorem evalMinPiece_sound (bi : Fin 6) (hok : (evalMinPiece bi).1 = true) :
    (evalMinPiece bi).2.length = 20 ∧
    ∀ m : Fin 20,
      ((evalMinPiece bi).2.getD m.val Iv.zero).Has
        (∫ x in ((loInE15 bi : ℝ) / (E15N : ℝ))..((hiInE15 bi : ℝ) / (E15N : ℝ)),
          (sourcePDF x / sourcePDF (((loInE15 bi : ℝ) + (hiInE15 bi : ℝ)) / (2 * 10 ^ 15))) *
            Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2) / 2) *
            (8 * (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val) := by
  unfold evalMinPiece at hok ⊢
  dsimp only at hok ⊢
  set loE := loInE15 bi; set hiE := hiInE15 bi
  set lR := MomentsCore.lRefE15 bi; set rR := MomentsCore.rRefE15 bi
  set midIv := (intDiv15Iv loE |>.add (intDiv15Iv hiE)).divNat 2
  set halfIv := (intDiv15Iv hiE |>.sub (intDiv15Iv loE)).divNat 2
  set twoMid := midIv.add midIv
  set denR := intDiv15Iv (rR - lR)
  set alpIv := (intDiv15Iv (loE + hiE - lR - rR)).divPos denR
  set betIv := (intDiv15Iv (hiE - loE)).divPos denR
  have hdenPos : isPosIv denR = true := by
    by_contra hf
    have hfalse : isPosIv denR = false := Bool.eq_false_iff.mpr hf
    have hkeep : ∀ (l : List SN) (as : List Iv),
        (runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv l (false, as)).1 = false := by
      intro l; induction l with
      | nil => intro _; rfl
      | cons _ r ih' => cases r with
        | nil => intro _; rfl
        | cons _ _ => intro _; unfold runMinLoop; simp [ih']
    rw [hfalse, hkeep] at hok; exact Bool.false_ne_true hok
  have hE15 : (E15N : ℝ) = (10 : ℝ) ^ 15 := by unfold E15N; norm_num
  set lo : ℝ := (loE : ℝ) / (E15N : ℝ)
  set hi : ℝ := (hiE : ℝ) / (E15N : ℝ)
  set mid : ℝ := (lo + hi) / 2
  set half : ℝ := (hi - lo) / 2
  set alp : ℝ := ((loE + hiE - lR - rR : ℤ) : ℝ) / (E15N : ℝ) / (((rR - lR : ℤ) : ℝ) / (E15N : ℝ))
  set bet : ℝ := ((hiE - loE : ℤ) : ℝ) / (E15N : ℝ) / (((rR - lR : ℤ) : ℝ) / (E15N : ℝ))
  have hlo : (intDiv15Iv loE).Has lo := by unfold lo; rw [hE15]; exact intDiv15Iv_sound loE
  have hhi : (intDiv15Iv hiE).Has hi := by unfold hi; rw [hE15]; exact intDiv15Iv_sound hiE
  have hmid : midIv.Has mid := by simpa [mid, Nat.cast_ofNat] using (hlo.add hhi).divNat (k := 2) (by norm_num)
  have hhalf : halfIv.Has half := by simpa [half, Nat.cast_ofNat] using (hhi.sub hlo).divNat (k := 2) (by norm_num)
  have htwoMid : twoMid.Has (2 * mid) := by simpa [two_mul] using hmid.add hmid
  have hdenR : denR.Has (((rR - lR : ℤ) : ℝ) / (E15N : ℝ)) := by rw [hE15]; exact intDiv15Iv_sound (rR - lR)
  have hnumA : (intDiv15Iv (loE + hiE - lR - rR)).Has (((loE + hiE - lR - rR : ℤ) : ℝ) / (E15N : ℝ)) := by
    rw [hE15]; exact intDiv15Iv_sound _
  have hnumB : (intDiv15Iv (hiE - loE)).Has (((hiE - loE : ℤ) : ℝ) / (E15N : ℝ)) := by
    rw [hE15]; exact intDiv15Iv_sound _
  have halp : alpIv.Has alp := hnumA.divPos hdenR (isPosIv_spec hdenPos)
  have hbet : betIv.Has bet := hnumB.divPos hdenR (isPosIv_spec hdenPos)
  have hlen : (runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv (MomentsCore.mkSGrid (nPanelsHalf bi))
      (isPosIv denR, List.replicate 20 Iv.zero)).2.length = 20 := by
    rw [runMinLoop_length, List.length_replicate]
  refine ⟨by rw [List.length_map, hlen], fun m => ?_⟩
  have hloop := runMinLoop_sound (cZeroIv_sound bi) hhalf htwoMid halp hbet
    (MomentsCore.mkSGrid (nPanelsHalf bi)) (validGrid_mkSGrid (nPanelsHalf bi) (nPanels_dvd bi))
    (isPosIv denR) (List.replicate 20 Iv.zero) (fun _ => 0)
    (fun i hi' => by simp only [List.getElem_replicate]; exact Iv.Has.zero) hok m.val (by rw [hlen]; exact m.isLt)
  have hm_lt : m.val < ((runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv (MomentsCore.mkSGrid (nPanelsHalf bi))
      (isPosIv denR, List.replicate 20 Iv.zero)).2.map (halfIv.mul ·)).length := by
    rw [List.length_map, hlen]; exact m.isLt
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hm_lt, Option.getD_some, List.getElem_map]
  have hmul := hhalf.mul hloop
  simp only [zero_add] at hmul
  have hlo_lt_hi : lo < hi := by
    unfold lo hi loE hiE E15N; fin_cases bi <;> (unfold loInE15 hiInE15; norm_num)
  have hmid_eq : mid = ((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 15) := by
    unfold mid lo hi E15N; ring
  have hchg := integral_change_mid_half hlo_lt_hi (fun x =>
    (sourcePDF x / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 15))) *
      Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2) / 2) *
      (8 * (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val)
  have hintegrand : ∀ s : ℝ,
      Real.exp (-(1 / 50 : ℝ) * (half * s * (2 * mid + half * s))) *
          Real.exp (-(1 / 2 : ℝ) * (∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
            Reference.mode (alp + bet * s) k.val) ^ 2) *
          (8 * ∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
            Reference.mode (alp + bet * s) k.val) ^ m.val =
      (sourcePDF (mid + half * s) / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 15))) *
        Real.exp (-((small.curve bi.castSucc (mid + half * s) - small.coeff bi.castSucc (0 : Fin 16)) ^ 2) / 2) *
        (8 * (small.curve bi.castSucc (mid + half * s) - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val := fun s => by
    rw [← hmid_eq, sourcePDF_shift_mid mid (half * s), mul_div_cancel_left₀ _ (sourcePDF_pos mid).ne']
    rw [curve_sub_c0_eq bi (mid + half * s), arg_affine_eq bi loE hiE s]
    congr 2; congr 1; ring
  have heq : half * (∫ s in (-1 : ℝ)..1,
      Real.exp (-(1 / 50 : ℝ) * (half * s * (2 * mid + half * s))) *
        Real.exp (-(1 / 2 : ℝ) * (∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
          Reference.mode (alp + bet * s) k.val) ^ 2) *
        (8 * ∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
          Reference.mode (alp + bet * s) k.val) ^ m.val) =
      ∫ x in lo..hi,
        (sourcePDF x / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 15))) *
          Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2) / 2) *
          (8 * (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val := by
    rw [← hchg]; congr 1; exact intervalIntegral.integral_congr fun s _ => hintegrand s
  exact heq ▸ hmul

private theorem evalWoutPiece_sound (bi : Fin 6) (hok : (evalWoutPiece bi).1 = true) :
    (evalWoutPiece bi).2.length = 27 ∧
    ∀ m : Fin 27,
      ((evalWoutPiece bi).2.getD m.val Iv.zero).Has
        (∫ x in ((loOutE15 bi : ℝ) / (E15N : ℝ))..((hiOutE15 bi : ℝ) / (E15N : ℝ)),
          (sourcePDF x / sourcePDF (((loOutE15 bi : ℝ) + (hiOutE15 bi : ℝ)) / (2 * 10 ^ 15))) *
            Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2)) /
            evalPolySN (kLoSNData bi) (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) *
            (8 * (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val) := by
  unfold evalWoutPiece at hok ⊢
  dsimp only at hok ⊢
  set loE := loOutE15 bi; set hiE := hiOutE15 bi
  set lR := MomentsCore.lRefE15 bi; set rR := MomentsCore.rRefE15 bi
  set midIv := (intDiv15Iv loE |>.add (intDiv15Iv hiE)).divNat 2
  set halfIv := (intDiv15Iv hiE |>.sub (intDiv15Iv loE)).divNat 2
  set twoMid := midIv.add midIv
  set denR := intDiv15Iv (rR - lR)
  set alpIv := (intDiv15Iv (loE + hiE - lR - rR)).divPos denR
  set betIv := (intDiv15Iv (hiE - loE)).divPos denR
  have hdenPos : isPosIv denR = true := by
    by_contra hf
    have hfalse : isPosIv denR = false := Bool.eq_false_iff.mpr hf
    have hkeep : ∀ (l : List SN) (as : List Iv),
        (runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv l (false, as)).1 = false := by
      intro l; induction l with
      | nil => intro _; rfl
      | cons _ r ih' => cases r with
        | nil => intro _; rfl
        | cons _ _ => intro _; unfold runWoutLoop; simp [ih']
    rw [hfalse, hkeep] at hok; exact Bool.false_ne_true hok
  have hE15 : (E15N : ℝ) = (10 : ℝ) ^ 15 := by unfold E15N; norm_num
  set lo : ℝ := (loE : ℝ) / (E15N : ℝ)
  set hi : ℝ := (hiE : ℝ) / (E15N : ℝ)
  set mid : ℝ := (lo + hi) / 2
  set half : ℝ := (hi - lo) / 2
  set alp : ℝ := ((loE + hiE - lR - rR : ℤ) : ℝ) / (E15N : ℝ) / (((rR - lR : ℤ) : ℝ) / (E15N : ℝ))
  set bet : ℝ := ((hiE - loE : ℤ) : ℝ) / (E15N : ℝ) / (((rR - lR : ℤ) : ℝ) / (E15N : ℝ))
  have hlo : (intDiv15Iv loE).Has lo := by unfold lo; rw [hE15]; exact intDiv15Iv_sound loE
  have hhi : (intDiv15Iv hiE).Has hi := by unfold hi; rw [hE15]; exact intDiv15Iv_sound hiE
  have hmid : midIv.Has mid := by simpa [mid, Nat.cast_ofNat] using (hlo.add hhi).divNat (k := 2) (by norm_num)
  have hhalf : halfIv.Has half := by simpa [half, Nat.cast_ofNat] using (hhi.sub hlo).divNat (k := 2) (by norm_num)
  have htwoMid : twoMid.Has (2 * mid) := by simpa [two_mul] using hmid.add hmid
  have hdenR : denR.Has (((rR - lR : ℤ) : ℝ) / (E15N : ℝ)) := by rw [hE15]; exact intDiv15Iv_sound (rR - lR)
  have hnumA : (intDiv15Iv (loE + hiE - lR - rR)).Has (((loE + hiE - lR - rR : ℤ) : ℝ) / (E15N : ℝ)) := by
    rw [hE15]; exact intDiv15Iv_sound _
  have hnumB : (intDiv15Iv (hiE - loE)).Has (((hiE - loE : ℤ) : ℝ) / (E15N : ℝ)) := by
    rw [hE15]; exact intDiv15Iv_sound _
  have halp : alpIv.Has alp := hnumA.divPos hdenR (isPosIv_spec hdenPos)
  have hbet : betIv.Has bet := hnumB.divPos hdenR (isPosIv_spec hdenPos)
  have hlen : (runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv (MomentsCore.mkSGrid (nPanelsHalf bi))
      (isPosIv denR, List.replicate 27 Iv.zero)).2.length = 27 := by
    rw [runWoutLoop_length, List.length_replicate]
  refine ⟨by rw [List.length_map, hlen], fun m => ?_⟩
  have hloop := (runWoutLoop_sound (cZeroIv_sound bi) hhalf htwoMid halp hbet
    (MomentsCore.mkSGrid (nPanelsHalf bi)) (validGrid_mkSGrid (nPanelsHalf bi) (nPanels_dvd bi))
    (isPosIv denR) (List.replicate 27 Iv.zero) (fun _ => 0)
    (fun i hi' => by simp only [List.getElem_replicate]; exact Iv.Has.zero) hok m.val (by rw [hlen]; exact m.isLt)).2
  have hm_lt : m.val < ((runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv (MomentsCore.mkSGrid (nPanelsHalf bi))
      (isPosIv denR, List.replicate 27 Iv.zero)).2.map (halfIv.mul ·)).length := by
    rw [List.length_map, hlen]; exact m.isLt
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hm_lt, Option.getD_some, List.getElem_map]
  have hmul := hhalf.mul hloop
  simp only [zero_add] at hmul
  have hlo_lt_hi : lo < hi := by
    unfold lo hi loE hiE E15N; fin_cases bi <;> (unfold loOutE15 hiOutE15; norm_num)
  have hmid_eq : mid = ((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 15) := by
    unfold mid lo hi E15N; ring
  have hchg := integral_change_mid_half hlo_lt_hi (fun x =>
    (sourcePDF x / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 15))) *
      Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2)) /
      evalPolySN (kLoSNData bi) (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) *
      (8 * (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val)
  have hintegrand : ∀ s : ℝ,
      Real.exp (-(1 / 50 : ℝ) * (half * s * (2 * mid + half * s))) *
          Real.exp (-((∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
            Reference.mode (alp + bet * s) k.val) ^ 2)) /
          evalPolySN (kLoSNData bi) (∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
            Reference.mode (alp + bet * s) k.val) *
          (8 * ∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
            Reference.mode (alp + bet * s) k.val) ^ m.val =
      (sourcePDF (mid + half * s) / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 15))) *
        Real.exp (-((small.curve bi.castSucc (mid + half * s) - small.coeff bi.castSucc (0 : Fin 16)) ^ 2)) /
        evalPolySN (kLoSNData bi) (small.curve bi.castSucc (mid + half * s) - small.coeff bi.castSucc (0 : Fin 16)) *
        (8 * (small.curve bi.castSucc (mid + half * s) - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val := fun s => by
    rw [← hmid_eq, sourcePDF_shift_mid mid (half * s), mul_div_cancel_left₀ _ (sourcePDF_pos mid).ne']
    rw [curve_sub_c0_eq bi (mid + half * s), arg_affine_eq bi loE hiE s]
  have heq : half * (∫ s in (-1 : ℝ)..1,
      Real.exp (-(1 / 50 : ℝ) * (half * s * (2 * mid + half * s))) *
        Real.exp (-((∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
          Reference.mode (alp + bet * s) k.val) ^ 2)) /
        evalPolySN (kLoSNData bi) (∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
          Reference.mode (alp + bet * s) k.val) *
        (8 * ∑ k : Fin 16, (if k.val = 0 then 0 else small.coeff bi.castSucc k) *
          Reference.mode (alp + bet * s) k.val) ^ m.val) =
      ∫ x in lo..hi,
        (sourcePDF x / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 15))) *
          Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2)) /
          evalPolySN (kLoSNData bi) (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) *
          (8 * (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val := by
    rw [← hchg]; congr 1; exact intervalIntegral.integral_congr fun s _ => hintegrand s
  exact heq ▸ hmul

private theorem pdfIn_precond (bi : Fin 6) :
    200 * sBand bi.val * (10 ^ 27) ≤ (loInE15 bi + hiInE15 bi).natAbs ^ 2 ∧
    10 ^ 21 ≤ ScalarIntegrals.Fixed.decay
      ((loInE15 bi + hiInE15 bi).natAbs * (loInE15 bi + hiInE15 bi).natAbs - 200 * sBand bi.val * (10 ^ 27))
      (200 * (10 ^ 30)) := by
  fin_cases bi <;> decide +kernel

private theorem pdfOut_precond (bi : Fin 6) :
    200 * sBand bi.val * (10 ^ 27) ≤ (loOutE15 bi + hiOutE15 bi).natAbs ^ 2 ∧
    10 ^ 21 ≤ ScalarIntegrals.Fixed.decay
      ((loOutE15 bi + hiOutE15 bi).natAbs * (loOutE15 bi + hiOutE15 bi).natAbs - 200 * sBand bi.val * (10 ^ 27))
      (200 * (10 ^ 30)) := by
  fin_cases bi <;> decide +kernel

private theorem checkPieceMoments_extract_in (bi : Fin 6) (hchk : checkPieceMoments bi = true) :
    let (pDn, pUp) := pdfMidScaled128 (loInE15 bi) (hiInE15 bi) (sBand bi.val)
    let (okIn, minIvs) := evalMinPiece bi
    okIn = true ∧
    ∀ m : Fin 20, checkIvScaled128InSIv (minIvs.getD m.val Iv.zero) pDn pUp
      (8 ^ m.val * m.val.factorial) ((mInZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩) = true := by
  unfold checkPieceMoments at hchk
  dsimp only at hchk
  set pIn := pdfMidScaled128 (loInE15 bi) (hiInE15 bi) (sBand bi.val)
  set evIn := evalMinPiece bi
  have hlenI : evIn.2.length = 20 := by
    unfold evIn evalMinPiece; dsimp only; rw [List.length_map, runMinLoop_length, List.length_replicate]
  simp only [Bool.and_eq_true] at hchk
  refine ⟨hchk.1.1.1, ?_⟩
  change ∀ m : Fin 20, checkIvScaled128InSIv (evIn.2.getD m.val Iv.zero) pIn.1 pIn.2
      (8 ^ m.val * m.val.factorial) ((mInZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩) = true
  have hlist := hchk.1.2
  rcases hEqI : evIn.2 with _ | ⟨I0, _ | ⟨I1, _ | ⟨I2, _ | ⟨I3, _ | ⟨I4, _ | ⟨I5, _ | ⟨I6, _ | ⟨I7, _ | ⟨I8, _ | ⟨I9,
    _ | ⟨I10, _ | ⟨I11, _ | ⟨I12, _ | ⟨I13, _ | ⟨I14, _ | ⟨I15, _ | ⟨I16, _ | ⟨I17, _ | ⟨I18, _ | ⟨I19, _ | _⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩
  all_goals try (simp [hEqI] at hlenI)
  rw [hEqI] at hlist
  have hTlen : (mInZ bi.val).length = 20 := by fin_cases bi <;> decide
  rcases hEqT : mInZ bi.val with _ | ⟨T0, _ | ⟨T1, _ | ⟨T2, _ | ⟨T3, _ | ⟨T4, _ | ⟨T5, _ | ⟨T6, _ | ⟨T7, _ | ⟨T8, _ | ⟨T9,
    _ | ⟨T10, _ | ⟨T11, _ | ⟨T12, _ | ⟨T13, _ | ⟨T14, _ | ⟨T15, _ | ⟨T16, _ | ⟨T17, _ | ⟨T18, _ | ⟨T19, _ | _⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩
  all_goals try (simp [hEqT] at hTlen)
  rw [hEqT] at hlist
  have hflat : (checkIvScaled128InSIv I0 pIn.1 pIn.2 (8^0 * Nat.factorial 0) T0 &&
    (checkIvScaled128InSIv I1 pIn.1 pIn.2 (8^1 * Nat.factorial 1) T1 &&
    (checkIvScaled128InSIv I2 pIn.1 pIn.2 (8^2 * Nat.factorial 2) T2 &&
    (checkIvScaled128InSIv I3 pIn.1 pIn.2 (8^3 * Nat.factorial 3) T3 &&
    (checkIvScaled128InSIv I4 pIn.1 pIn.2 (8^4 * Nat.factorial 4) T4 &&
    (checkIvScaled128InSIv I5 pIn.1 pIn.2 (8^5 * Nat.factorial 5) T5 &&
    (checkIvScaled128InSIv I6 pIn.1 pIn.2 (8^6 * Nat.factorial 6) T6 &&
    (checkIvScaled128InSIv I7 pIn.1 pIn.2 (8^7 * Nat.factorial 7) T7 &&
    (checkIvScaled128InSIv I8 pIn.1 pIn.2 (8^8 * Nat.factorial 8) T8 &&
    (checkIvScaled128InSIv I9 pIn.1 pIn.2 (8^9 * Nat.factorial 9) T9 &&
    (checkIvScaled128InSIv I10 pIn.1 pIn.2 (8^10 * Nat.factorial 10) T10 &&
    (checkIvScaled128InSIv I11 pIn.1 pIn.2 (8^11 * Nat.factorial 11) T11 &&
    (checkIvScaled128InSIv I12 pIn.1 pIn.2 (8^12 * Nat.factorial 12) T12 &&
    (checkIvScaled128InSIv I13 pIn.1 pIn.2 (8^13 * Nat.factorial 13) T13 &&
    (checkIvScaled128InSIv I14 pIn.1 pIn.2 (8^14 * Nat.factorial 14) T14 &&
    (checkIvScaled128InSIv I15 pIn.1 pIn.2 (8^15 * Nat.factorial 15) T15 &&
    (checkIvScaled128InSIv I16 pIn.1 pIn.2 (8^16 * Nat.factorial 16) T16 &&
    (checkIvScaled128InSIv I17 pIn.1 pIn.2 (8^17 * Nat.factorial 17) T17 &&
    (checkIvScaled128InSIv I18 pIn.1 pIn.2 (8^18 * Nat.factorial 18) T18 &&
    (checkIvScaled128InSIv I19 pIn.1 pIn.2 (8^19 * Nat.factorial 19) T19 && true)))))))))))))))))))) = true := hlist
  simp only [Bool.and_eq_true, and_true] at hflat
  intro m; fin_cases m <;> simp only [List.getD, List.getElem?_cons_zero, List.getElem?_cons_succ, Option.getD_some]
  · exact hflat.1
  · exact hflat.2.1
  · exact hflat.2.2.1
  · exact hflat.2.2.2.1
  · exact hflat.2.2.2.2.1
  · exact hflat.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2

private theorem checkPieceMoments_extract_out (bi : Fin 6) (hchk : checkPieceMoments bi = true) :
    let (pDn, pUp) := pdfMidScaled128 (loOutE15 bi) (hiOutE15 bi) (sBand bi.val)
    let (okOut, woutIvs) := evalWoutPiece bi
    okOut = true ∧
    ∀ m : Fin 27, checkIvScaled128InSIv (woutIvs.getD m.val Iv.zero) pDn pUp
      (8 ^ m.val) ((wOutZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩) = true := by
  unfold checkPieceMoments at hchk
  dsimp only at hchk
  set pOut := pdfMidScaled128 (loOutE15 bi) (hiOutE15 bi) (sBand bi.val)
  set evOut := evalWoutPiece bi
  have hlenI : evOut.2.length = 27 := by
    unfold evOut evalWoutPiece; dsimp only; rw [List.length_map, runWoutLoop_length, List.length_replicate]
  simp only [Bool.and_eq_true] at hchk
  refine ⟨hchk.1.1.2, ?_⟩
  change ∀ m : Fin 27, checkIvScaled128InSIv (evOut.2.getD m.val Iv.zero) pOut.1 pOut.2
      (8 ^ m.val) ((wOutZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩) = true
  have hlist := hchk.2
  rcases hEqI : evOut.2 with _ | ⟨I0, _ | ⟨I1, _ | ⟨I2, _ | ⟨I3, _ | ⟨I4, _ | ⟨I5, _ | ⟨I6, _ | ⟨I7, _ | ⟨I8, _ | ⟨I9,
    _ | ⟨I10, _ | ⟨I11, _ | ⟨I12, _ | ⟨I13, _ | ⟨I14, _ | ⟨I15, _ | ⟨I16, _ | ⟨I17, _ | ⟨I18, _ | ⟨I19,
    _ | ⟨I20, _ | ⟨I21, _ | ⟨I22, _ | ⟨I23, _ | ⟨I24, _ | ⟨I25, _ | ⟨I26, _ | _⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩
  all_goals try (simp [hEqI] at hlenI)
  rw [hEqI] at hlist
  have hTlen : (wOutZ bi.val).length = 27 := by fin_cases bi <;> decide
  rcases hEqT : wOutZ bi.val with _ | ⟨T0, _ | ⟨T1, _ | ⟨T2, _ | ⟨T3, _ | ⟨T4, _ | ⟨T5, _ | ⟨T6, _ | ⟨T7, _ | ⟨T8, _ | ⟨T9,
    _ | ⟨T10, _ | ⟨T11, _ | ⟨T12, _ | ⟨T13, _ | ⟨T14, _ | ⟨T15, _ | ⟨T16, _ | ⟨T17, _ | ⟨T18, _ | ⟨T19,
    _ | ⟨T20, _ | ⟨T21, _ | ⟨T22, _ | ⟨T23, _ | ⟨T24, _ | ⟨T25, _ | ⟨T26, _ | _⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩
  all_goals try (simp [hEqT] at hTlen)
  rw [hEqT] at hlist
  have hflat : (checkIvScaled128InSIv I0 pOut.1 pOut.2 (8^0) T0 &&
    (checkIvScaled128InSIv I1 pOut.1 pOut.2 (8^1) T1 &&
    (checkIvScaled128InSIv I2 pOut.1 pOut.2 (8^2) T2 &&
    (checkIvScaled128InSIv I3 pOut.1 pOut.2 (8^3) T3 &&
    (checkIvScaled128InSIv I4 pOut.1 pOut.2 (8^4) T4 &&
    (checkIvScaled128InSIv I5 pOut.1 pOut.2 (8^5) T5 &&
    (checkIvScaled128InSIv I6 pOut.1 pOut.2 (8^6) T6 &&
    (checkIvScaled128InSIv I7 pOut.1 pOut.2 (8^7) T7 &&
    (checkIvScaled128InSIv I8 pOut.1 pOut.2 (8^8) T8 &&
    (checkIvScaled128InSIv I9 pOut.1 pOut.2 (8^9) T9 &&
    (checkIvScaled128InSIv I10 pOut.1 pOut.2 (8^10) T10 &&
    (checkIvScaled128InSIv I11 pOut.1 pOut.2 (8^11) T11 &&
    (checkIvScaled128InSIv I12 pOut.1 pOut.2 (8^12) T12 &&
    (checkIvScaled128InSIv I13 pOut.1 pOut.2 (8^13) T13 &&
    (checkIvScaled128InSIv I14 pOut.1 pOut.2 (8^14) T14 &&
    (checkIvScaled128InSIv I15 pOut.1 pOut.2 (8^15) T15 &&
    (checkIvScaled128InSIv I16 pOut.1 pOut.2 (8^16) T16 &&
    (checkIvScaled128InSIv I17 pOut.1 pOut.2 (8^17) T17 &&
    (checkIvScaled128InSIv I18 pOut.1 pOut.2 (8^18) T18 &&
    (checkIvScaled128InSIv I19 pOut.1 pOut.2 (8^19) T19 &&
    (checkIvScaled128InSIv I20 pOut.1 pOut.2 (8^20) T20 &&
    (checkIvScaled128InSIv I21 pOut.1 pOut.2 (8^21) T21 &&
    (checkIvScaled128InSIv I22 pOut.1 pOut.2 (8^22) T22 &&
    (checkIvScaled128InSIv I23 pOut.1 pOut.2 (8^23) T23 &&
    (checkIvScaled128InSIv I24 pOut.1 pOut.2 (8^24) T24 &&
    (checkIvScaled128InSIv I25 pOut.1 pOut.2 (8^25) T25 &&
    (checkIvScaled128InSIv I26 pOut.1 pOut.2 (8^26) T26 && true))))))))))))))))))))))))))) = true := hlist
  simp only [Bool.and_eq_true, and_true] at hflat
  intro m; fin_cases m <;> simp only [List.getD, List.getElem?_cons_zero, List.getElem?_cons_succ, Option.getD_some]
  · exact hflat.1
  · exact hflat.2.1
  · exact hflat.2.2.1
  · exact hflat.2.2.2.1
  · exact hflat.2.2.2.2.1
  · exact hflat.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  · exact hflat.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2

theorem mInZ_sound_of_check (bi : Fin 6) (hchk : checkPieceMoments bi = true) :
    ∀ m : Fin 20,
      ((mInZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩).mem
        (Real.exp ((sBand bi.val : ℝ) / 1000) *
          ∫ x in ((loInE15 bi : ℝ) / (E15N : ℝ))..((hiInE15 bi : ℝ) / (E15N : ℝ)),
            sourcePDF x * Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2) / 2) *
              (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ m.val / (m.val.factorial : ℝ)) := by
  obtain ⟨hokIn, hAll⟩ := checkPieceMoments_extract_in bi hchk
  have hev := (evalMinPiece_sound bi hokIn).2
  have hpdf := pdfMidScaled128_sound (pdfIn_precond bi).1 (pdfIn_precond bi).2
  intro m
  have hsd : 0 < 8 ^ m.val * m.val.factorial := Nat.mul_pos (pow_pos (by norm_num) _) (Nat.factorial_pos _)
  have hmem := checkIvScaled128InSIv_sound (hAll m) (hev m) hpdf.1 hpdf.2 hsd
  set pmid := sourcePDF (((loInE15 bi : ℝ) + (hiInE15 bi : ℝ)) / (2 * 10 ^ 15))
  have hpmid_pos : pmid ≠ 0 := (sourcePDF_pos _).ne'
  have hfact_ne : (m.val.factorial : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have h8_ne : (8 : ℝ) ^ m.val ≠ 0 := pow_ne_zero _ (by norm_num)
  have heq : (∫ x in ((loInE15 bi : ℝ) / (E15N : ℝ))..((hiInE15 bi : ℝ) / (E15N : ℝ)),
        (sourcePDF x / pmid) * Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2) / 2) *
          (8 * (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val) *
      (pmid * Real.exp ((sBand bi.val : ℝ) / 1000)) / ((8 ^ m.val * m.val.factorial : ℕ) : ℝ) =
      Real.exp ((sBand bi.val : ℝ) / 1000) *
        ∫ x in ((loInE15 bi : ℝ) / (E15N : ℝ))..((hiInE15 bi : ℝ) / (E15N : ℝ)),
          sourcePDF x * Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2) / 2) *
            (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ m.val / (m.val.factorial : ℝ) := by
    rw [mul_div_assoc, ← intervalIntegral.integral_mul_const, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun x _ => ?_
    rw [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, mul_pow]
    field_simp [hpmid_pos, hfact_ne, h8_ne]
  exact heq ▸ hmem

theorem wOutZ_sound_of_check (bi : Fin 6) (hchk : checkPieceMoments bi = true) :
    ∀ m : Fin 27,
      ((wOutZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩).mem
        (Real.exp ((sBand bi.val : ℝ) / 1000) *
          ∫ x in ((loOutE15 bi : ℝ) / (E15N : ℝ))..((hiOutE15 bi : ℝ) / (E15N : ℝ)),
            sourcePDF x * Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2)) /
              evalPolySN (kLoSNData bi) (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) *
              (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ m.val) := by
  obtain ⟨hokOut, hAll⟩ := checkPieceMoments_extract_out bi hchk
  have hev := (evalWoutPiece_sound bi hokOut).2
  have hpdf := pdfMidScaled128_sound (pdfOut_precond bi).1 (pdfOut_precond bi).2
  intro m
  have hsd : 0 < 8 ^ m.val := pow_pos (by norm_num) _
  have hmem := checkIvScaled128InSIv_sound (hAll m) (hev m) hpdf.1 hpdf.2 hsd
  set pmid := sourcePDF (((loOutE15 bi : ℝ) + (hiOutE15 bi : ℝ)) / (2 * 10 ^ 15))
  have hpmid_pos : pmid ≠ 0 := (sourcePDF_pos _).ne'
  have h8_ne : (8 : ℝ) ^ m.val ≠ 0 := pow_ne_zero _ (by norm_num)
  have heq : (∫ x in ((loOutE15 bi : ℝ) / (E15N : ℝ))..((hiOutE15 bi : ℝ) / (E15N : ℝ)),
        (sourcePDF x / pmid) * Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2)) /
          evalPolySN (kLoSNData bi) (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) *
          (8 * (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16))) ^ m.val) *
      (pmid * Real.exp ((sBand bi.val : ℝ) / 1000)) / ((8 ^ m.val : ℕ) : ℝ) =
      Real.exp ((sBand bi.val : ℝ) / 1000) *
        ∫ x in ((loOutE15 bi : ℝ) / (E15N : ℝ))..((hiOutE15 bi : ℝ) / (E15N : ℝ)),
          sourcePDF x * Real.exp (-((small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ 2)) /
            evalPolySN (kLoSNData bi) (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) *
            (small.curve bi.castSucc x - small.coeff bi.castSucc (0 : Fin 16)) ^ m.val := by
    rw [mul_div_assoc, ← intervalIntegral.integral_mul_const, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun x _ => ?_
    rw [Nat.cast_pow, Nat.cast_ofNat, mul_pow]
    field_simp [hpmid_pos, h8_ne]
  exact heq ▸ hmem

theorem mIn0Even_sound_of_check (hchk : checkPieceMoments 0 = true) :
    ∀ k : Fin 10,
      val64 (mIn0Even.getD k.val 0) ≤
        ∫ x in (0 : ℝ)..((hiInE15 0 : ℝ) / (E15N : ℝ)),
          sourcePDF x * Real.exp (-((small.curve 0 x - small.coeff 0 (0 : Fin 16)) ^ 2) / 2) *
            (small.curve 0 x - small.coeff 0 (0 : Fin 16)) ^ (2 * k.val) / ((2 * k.val).factorial : ℝ) := by
  have hm := mInZ_sound_of_check 0 hchk
  intro k
  have hmem := (hm ⟨2 * k.val, by omega⟩).1
  simp only [Fin.val_zero, Fin.castSucc_zero, sBand, loInE15, Nat.cast_zero, Int.cast_zero, zero_div,
    Real.exp_zero, one_mul] at hmem
  have hmatch : val64 (mIn0Even.getD k.val 0) ≤
      ((mInZ 0).getD (2 * k.val) ⟨SNat.zero, SNat.zero⟩).lo.toReal := by
    have hchkM : (List.finRange 10).all (fun j : Fin 10 =>
        let lo := ((mInZ 0).getD (2 * j.val) ⟨SNat.zero, SNat.zero⟩).lo
        !lo.isNeg && decide (mIn0Even.getD j.val 0 ≤ lo.mag)) = true := by decide
    have hk := (List.all_eq_true.mp hchkM) k (List.mem_finRange k)
    simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hk
    simp only [SNat.toReal, hk.1, Bool.false_eq_true, ↓reduceIte, val64]
    exact div_le_div_of_nonneg_right (Nat.cast_le.mpr hk.2) (by unfold SC64; norm_num)
  exact hmatch.trans hmem

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsSound

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Panels

open Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.CalLinksBands
open CalLinksKernel ValueFirstMatrix.Data ValueFirstMatrix.MomentsCore
open private checkListScaled128 from Discharge.ValueFirstMatrix.MomentsCore

/- A block uses seventeen grid points for sixteen consecutive panels.
The next block starts at exactly the final point of its predecessor. -/
abbrev Acc := Bool × List Iv
abbrev State := Acc × Acc

private theorem splitMin (cZ : Fin 16 → Iv) (h m a b : Iv)
    (n : ℕ) (g : List SN) (s : Acc) :
    runMinLoop cZ h m a b g s =
      runMinLoop cZ h m a b (g.drop n)
        (runMinLoop cZ h m a b (g.take (n + 1)) s) := by
  induction n generalizing g s with
  | zero => cases g <;> rfl
  | succ n ih =>
    match g, s with
    | [], _ => rfl
    | [_], _ =>
      simp only [List.drop_succ_cons, List.drop_nil, List.take_succ_cons, List.take_nil]
      rfl
    | x :: y :: xs, (ok, acc) =>
      simp only [List.drop_succ_cons, List.take_succ_cons, runMinLoop]
      exact ih (y :: xs) _

private theorem splitWout (cZ : Fin 16 → Iv) (kc : List (Bool × ℕ)) (h m a b : Iv)
    (n : ℕ) (g : List SN) (s : Acc) :
    runWoutLoop cZ kc h m a b g s =
      runWoutLoop cZ kc h m a b (g.drop n)
        (runWoutLoop cZ kc h m a b (g.take (n + 1)) s) := by
  induction n generalizing g s with
  | zero => cases g <;> rfl
  | succ n ih =>
    match g, s with
    | [], _ => rfl
    | [_], _ =>
      simp only [List.drop_succ_cons, List.drop_nil, List.take_succ_cons, List.take_nil]
      rfl
    | x :: y :: xs, (ok, acc) =>
      simp only [List.drop_succ_cons, List.take_succ_cons, runWoutLoop]
      exact ih (y :: xs) _

def runMin (bi : Fin 6) (g : List SN) (s : Acc) : Acc :=
  let loE := loInE15 bi
  let hiE := hiInE15 bi
  let lR := lRefE15 bi
  let rR := rRefE15 bi
  let midIv := (intDiv15Iv loE |>.add (intDiv15Iv hiE)).divNat 2
  let halfIv := (intDiv15Iv hiE |>.sub (intDiv15Iv loE)).divNat 2
  let twoMid := midIv.add midIv
  let denR := intDiv15Iv (rR - lR)
  let alpIv := (intDiv15Iv (loE + hiE - lR - rR)).divPos denR
  let betIv := (intDiv15Iv (hiE - loE)).divPos denR
  runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv g s

private theorem runMin_split (bi : Fin 6) (g : List SN) (s : Acc) (n : ℕ) :
    runMin bi g s = runMin bi (g.drop n) (runMin bi (g.take (n + 1)) s) := by
  unfold runMin
  exact splitMin _ _ _ _ _ n g s

def runWout (bi : Fin 6) (g : List SN) (s : Acc) : Acc :=
  let loE := loOutE15 bi
  let hiE := hiOutE15 bi
  let lR := lRefE15 bi
  let rR := rRefE15 bi
  let midIv := (intDiv15Iv loE |>.add (intDiv15Iv hiE)).divNat 2
  let halfIv := (intDiv15Iv hiE |>.sub (intDiv15Iv loE)).divNat 2
  let twoMid := midIv.add midIv
  let denR := intDiv15Iv (rR - lR)
  let alpIv := (intDiv15Iv (loE + hiE - lR - rR)).divPos denR
  let betIv := (intDiv15Iv (hiE - loE)).divPos denR
  runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv g s

private theorem runWout_split (bi : Fin 6) (g : List SN) (s : Acc) (n : ℕ) :
    runWout bi g s = runWout bi (g.drop n) (runWout bi (g.take (n + 1)) s) := by
  unfold runWout
  exact splitWout _ _ _ _ _ _ n g s

def initial (bi : Fin 6) : State :=
  let ok := isPosIv (intDiv15Iv (rRefE15 bi - lRefE15 bi))
  ((ok, List.replicate 20 Iv.zero), (ok, List.replicate 27 Iv.zero))

def grid (bi : Fin 6) (j : ℕ) : List SN := (MomentsCore.mkSGrid (nPanelsHalf bi)).drop (16 * j)

def step (bi : Fin 6) (j : ℕ) (s : State) : State :=
  let g := (grid bi j).take 17
  (runMin bi g s.1, runWout bi g s.2)

def finish (bi : Fin 6) (s : State) : Bool :=
  let hi := (intDiv15Iv (hiInE15 bi) |>.sub (intDiv15Iv (loInE15 bi))).divNat 2
  let ho := (intDiv15Iv (hiOutE15 bi) |>.sub (intDiv15Iv (loOutE15 bi))).divNat 2
  let (mi, ma) := pdfMidScaled128 (loInE15 bi) (hiInE15 bi) (sBand bi.val)
  let (wi, wa) := pdfMidScaled128 (loOutE15 bi) (hiOutE15 bi) (sBand bi.val)
  s.1.1 && s.2.1 &&
  checkListScaled128 mi ma true 0 1 (s.1.2.map (hi.mul ·)) (mInZ bi.val) &&
  checkListScaled128 wi wa false 0 1 (s.2.2.map (ho.mul ·)) (wOutZ bi.val)

def complete (bi : Fin 6) (j : ℕ) (s : State) : Bool :=
  finish bi (runMin bi (grid bi j) s.1, runWout bi (grid bi j) s.2)

theorem start (bi : Fin 6) : checkPieceMoments bi = complete bi 0 (initial bi) := by
  simp only [checkPieceMoments, evalMinPiece, evalWoutPiece, complete, finish, runMin,
    runWout, initial, grid, Nat.mul_zero, List.drop_zero]

theorem advance (bi : Fin 6) (j : ℕ) (s : State) :
    complete bi j s = complete bi (j + 1) (step bi j s) := by
  have h : grid bi (j + 1) = (grid bi j).drop 16 := by
    simp [grid, List.drop_drop, Nat.mul_add]
  unfold complete
  rw [runMin_split bi (grid bi j) s.1 16, runWout_split bi (grid bi j) s.2 16, h]
  rfl


theorem advance_checked (bi : Fin 6) (j : ℕ) (s t : State)
    (prior : checkPieceMoments bi = complete bi j s)
    (block : step bi j s = t) :
    checkPieceMoments bi = complete bi (j + 1) t :=
  prior.trans ((advance bi j s).trans (congrArg (complete bi (j + 1)) block))

open Lean Elab Command

private def quoteAcc (acc : Acc) : CommandElabM (TSyntax `term) := do
  let words ← acc.2.toArray.mapM fun x => do
    `(⟨⟨$(quote x.lo.neg), $(quote x.lo.mag)⟩, ⟨$(quote x.hi.neg), $(quote x.hi.mag)⟩⟩)
  `(($(quote acc.1), [$[$words],*]))

/-- Compute proposed boundary states. The kernel verifies each transition
independently, then checks the remaining grid and both moment tables. -/
def certify (bi : Fin 6) : CommandElabM Unit := do
  let b := quote bi.val
  let mut state := initial bi
  let mut prev ← `(initial $b)
  let mut proof ← `(start $b)
  for j in [:2 * nPanelsHalf bi / 16] do
    state := step bi j state
    let next := mkIdent (.mkSimple s!"state{j+1}")
    let cert := mkIdent (.mkSimple s!"prefix{j+1}")
    let minSum ← quoteAcc state.1
    let woutSum ← quoteAcc state.2
    elabCommand (← `(def $next : State := ($minSum, $woutSum)))
    elabCommand (← `(theorem $cert :
        checkPieceMoments $b = complete $b $(quote (j+1)) $next :=
      advance_checked $b $(quote j) $prev $next $proof (by decide +kernel)))
    prev ← `($next)
    proof ← `($cert)
  elabCommand (← `(theorem $(mkIdent `check) : checkPieceMoments $b = true :=
    Eq.trans $proof (by decide +kernel)))

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Panels
