import Discharge.ValueFirstMatrix.NatKernel
import Discharge.ValueFirstPrice
import Discharge.Normal

/-! Pure analytic lemmas for `ValueCells.first.matrix`:
1. Laplace continued-fraction bounds for `Q t` (`t ≥ 8`) and hazard-rate monotonicity.
2. Band-6 2-step IBP + Jensen `floorMass` bound and exact `Q(u) - Q(v)` `cosh`/`sinhc` identity.
3. Odd-degree global exponential lower bound `∑_{m<2n} x^m/m! ≤ exp x` and even `cosh` lower bound.
4. Minkowski `coefficient` reduction, `Q'(d)` bounds, and MVT cut-swap bound. -/

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Analytic

open Witsenhausen.Anchor Witsenhausen.Anchor.Discharge Witsenhausen.Anchor.Frozen

/-! ### 1. Laplace Continued Fraction Bounds for `Q t` (`t ≥ 8`) & Hazard Monotonicity -/

private theorem Q_pos (t : ℝ) : 0 < Q t := by
  unfold Q
  refine (integral_pos_iff_support_of_nonneg (fun x => (phi_pos x).le) phi_integrable.integrableOn).mpr ?_
  rw [show Function.support phi = univ from eq_univ_of_forall fun x => (phi_pos x).ne',
      Measure.restrict_apply_univ, Real.volume_Ioi]
  exact ENNReal.zero_lt_top

private theorem sourcePDF_cont : Continuous sourcePDF := by
  have heq : sourcePDF = fun x => phi (x / 5) / 5 := funext fun x => by
    unfold sourcePDF; rw [source_pdf]; ring_nf
  rw [heq]; unfold phi gaussianPDFReal; fun_prop

def N5L : List ℝ := [8, 0, 9, 0, 1]
def D5L : List ℝ := [0, 15, 0, 10, 0, 1]
def R5L : List ℝ := [0, 7, 0, 1]

def N6L : List ℝ := [0, 33, 0, 14, 0, 1]
def D6L : List ℝ := [15, 0, 45, 0, 15, 0, 1]
def R6L : List ℝ := [15, 0, 12, 0, 1]

theorem Q_le_cf5 {t : ℝ} (ht : 8 ≤ t) :
    Q t ≤ phi t * (t ^ 4 + 9 * t ^ 2 + 8) / (t ^ 5 + 10 * t ^ 3 + 15 * t) := by
  have ht0 : 0 < t := by linarith
  have hD5 : 0 < pe D5L t := by
    have : pe D5L t = t ^ 5 + 10 * t ^ 3 + 15 * t := by simp only [D5L, pe]; ring
    rw [this]; positivity
  have hcf := cf_aux (N := N5L) (D := D5L) (R := R5L) ht0
    (by simp [N5L]) (by simp [D5L]) (by simp [R5L]) hD5
    (fun x => by simp only [N5L, D5L, R5L, pe]; ring)
  have hq := Q_le_ratio (N := N5L) (D := D5L) (c := 120) ht0 hcf.1 hcf.2
    (fun x => by simp only [N5L, D5L, pe, pd, padd]; ring) (by norm_num)
  have hN : pe N5L t = t ^ 4 + 9 * t ^ 2 + 8 := by simp only [N5L, pe]; ring
  have hD : pe D5L t = t ^ 5 + 10 * t ^ 3 + 15 * t := by simp only [D5L, pe]; ring
  rwa [hN, hD] at hq

theorem cf6_le_Q {t : ℝ} (ht : 8 ≤ t) :
    phi t * (t ^ 5 + 14 * t ^ 3 + 33 * t) / (t ^ 6 + 15 * t ^ 4 + 45 * t ^ 2 + 15) ≤ Q t := by
  have ht0 : 0 < t := by linarith
  have hD6 : 0 < pe D6L t := by
    have : pe D6L t = t ^ 6 + 15 * t ^ 4 + 45 * t ^ 2 + 15 := by simp only [D6L, pe]; ring
    rw [this]; positivity
  have hcf := cf_aux (N := N6L) (D := D6L) (R := R6L) ht0
    (by simp [N6L]) (by simp [D6L]) (by simp [R6L]) hD6
    (fun x => by simp only [N6L, D6L, R6L, pe]; ring)
  have hbig : ∀ x, t ≤ x → -(-720 : ℝ) ≤ pe D6L x ^ 2 := fun x hx => by
    have hx8 : 8 ≤ x := ht.trans hx
    have hD : pe D6L x = x ^ 6 + 15 * x ^ 4 + 45 * x ^ 2 + 15 := by simp only [D6L, pe]; ring
    have hd : 30 ≤ pe D6L x := by rw [hD]; nlinarith [pow_nonneg (show 0 ≤ x by linarith) 4, sq_nonneg x]
    nlinarith
  have hq := ratio_le_Q (N := N6L) (D := D6L) (c := -720) ht0 hcf.1 hcf.2
    (fun x => by simp only [N6L, D6L, pe, pd, padd]; ring) (by norm_num) hbig
  have hN : pe N6L t = t ^ 5 + 14 * t ^ 3 + 33 * t := by simp only [N6L, pe]; ring
  have hD : pe D6L t = t ^ 6 + 15 * t ^ 4 + 45 * t ^ 2 + 15 := by simp only [D6L, pe]; ring
  rwa [hN, hD] at hq

theorem sourcePDF_eq_phi_div5 (x : ℝ) : sourcePDF x = phi (x / 5) / 5 := by
  unfold sourcePDF; rw [source_pdf]; ring_nf

private theorem setIntegral_Ioi_shift (f : ℝ → ℝ) (t : ℝ) :
    (∫ x in Ioi t, f x) = ∫ w in Ioi (0 : ℝ), f (w + t) := by
  rw [← integral_indicator measurableSet_Ioi, ← integral_indicator measurableSet_Ioi]
  rw [← MeasureTheory.integral_add_right_eq_self (fun x => (Ioi t).indicator f x) t]
  congr 1; ext w
  by_cases hw : 0 < w
  · simp [Set.indicator, hw, show t < w + t by linarith]
  · simp [Set.indicator, hw, show ¬ t < w + t by linarith]

private theorem setIntegral_Ioo_shift (f : ℝ → ℝ) (t a b : ℝ) :
    (∫ x in Ioo (t + a) (t + b), f x) = ∫ w in Ioo a b, f (w + t) := by
  rw [← integral_indicator measurableSet_Ioo, ← integral_indicator measurableSet_Ioo]
  rw [← MeasureTheory.integral_add_right_eq_self (fun x => (Ioo (t + a) (t + b)).indicator f x) t]
  congr 1; ext w
  by_cases hw : w ∈ Ioo a b
  · have hwt : w + t ∈ Ioo (t + a) (t + b) := ⟨by linarith [hw.1], by linarith [hw.2]⟩
    simp [Set.indicator, hw, hwt]
  · have hwt : w + t ∉ Ioo (t + a) (t + b) := fun h => hw ⟨by linarith [h.1], by linarith [h.2]⟩
    simp [Set.indicator, hw, hwt]

private theorem integrableOn_Ioi_shift {f : ℝ → ℝ} (hf : Integrable f) (t : ℝ) :
    IntegrableOn (fun w => f (w + t)) (Ioi (0 : ℝ)) :=
  (hf.comp_add_right t).integrableOn

private theorem integrableOn_Ioo_shift {f : ℝ → ℝ} (hf : Integrable f) (t a b : ℝ) :
    IntegrableOn (fun w => f (w + t)) (Ioo a b) :=
  (hf.comp_add_right t).integrableOn

theorem sourcePDF_div_Q_mono {a b : ℝ} (_ha : 0 ≤ a) (hab : a ≤ b) :
    sourcePDF a / source.real (Ioi a) ≤ sourcePDF b / source.real (Ioi b) := by
  have hQa : 0 < source.real (Ioi a) := by rw [source_Ioi]; exact Q_pos (a / 5)
  have hQb : 0 < source.real (Ioi b) := by rw [source_Ioi]; exact Q_pos (b / 5)
  have hpa : 0 < sourcePDF a := sourcePDF_pos a
  have hpb : 0 < sourcePDF b := sourcePDF_pos b
  rw [div_le_div_iff₀ hQa hQb]
  have hfactor (t w : ℝ) : sourcePDF (w + t) = sourcePDF t * Real.exp (-(t * w / 25 + w ^ 2 / 50)) := by
    rw [sourcePDF_eq_phi_div5, sourcePDF_eq_phi_div5, phi_exp (t / 5), phi_exp ((w + t) / 5)]
    rw [mul_div_right_comm, mul_div_right_comm, mul_assoc, ← Real.exp_add]
    congr 2; ring
  have hrep (t : ℝ) : source.real (Ioi t) =
      sourcePDF t * ∫ w in Ioi (0 : ℝ), Real.exp (-(t * w / 25 + w ^ 2 / 50)) := by
    rw [source_real_eq, ← integral_const_mul]
    change (∫ x in Ioi t, sourcePDF x) = _
    rw [setIntegral_Ioi_shift]
    exact setIntegral_congr_fun measurableSet_Ioi fun w _ => hfactor t w
  have hint (t : ℝ) : IntegrableOn (fun w => Real.exp (-(t * w / 25 + w ^ 2 / 50))) (Ioi (0 : ℝ)) := by
    have h1 : IntegrableOn (fun w => (sourcePDF t)⁻¹ * sourcePDF (w + t)) (Ioi (0 : ℝ)) :=
      (integrableOn_Ioi_shift (integrable_gaussianPDFReal 0 25) t).const_mul (sourcePDF t)⁻¹
    refine h1.congr_fun (fun w _ => ?_) measurableSet_Ioi
    rw [hfactor t w, inv_mul_cancel_left₀ (sourcePDF_pos t).ne']
  have hmono : (∫ w in Ioi (0 : ℝ), Real.exp (-(b * w / 25 + w ^ 2 / 50))) ≤
      ∫ w in Ioi (0 : ℝ), Real.exp (-(a * w / 25 + w ^ 2 / 50)) := by
    refine setIntegral_mono_on (hint b) (hint a) measurableSet_Ioi fun w hw => ?_
    exact Real.exp_le_exp.mpr (by nlinarith [hw.out])
  rw [hrep a, hrep b]
  have hmul := mul_le_mul_of_nonneg_left hmono (mul_pos hpa hpb).le
  linarith

theorem band6_source_ratio_le {T U t xa za : ℝ} (hT : 0 < T) (hTt : T ≤ t) (htU : t ≤ U)
    (hxa : 0 ≤ xa) (_hxza : xa < za) :
    source.real (Ioo (t + xa) (t + za)) / source.real (Ioi t) ≤
      ((sourcePDF U / source.real (Ioi U)) / (sourcePDF T / source.real (Ioi T))) *
        (source.real (Ioo (T + xa) (T + za)) / source.real (Ioi T)) := by
  have hQt : 0 < source.real (Ioi t) := by rw [source_Ioi]; exact Q_pos (t / 5)
  have hQT : 0 < source.real (Ioi T) := by rw [source_Ioi]; exact Q_pos (T / 5)
  have hpT : 0 < sourcePDF T := sourcePDF_pos T
  have hfactor (s w : ℝ) : sourcePDF (w + s) = sourcePDF s * Real.exp (-(s * w / 25 + w ^ 2 / 50)) := by
    rw [sourcePDF_eq_phi_div5, sourcePDF_eq_phi_div5, phi_exp (s / 5), phi_exp ((w + s) / 5)]
    rw [mul_div_right_comm, mul_div_right_comm, mul_assoc, ← Real.exp_add]
    congr 2; ring
  have hptw : ∀ w ∈ Ioo xa za, sourcePDF (w + t) ≤ (sourcePDF t / sourcePDF T) * sourcePDF (w + T) := by
    intro w hw
    have hw0 : 0 ≤ w := hxa.trans hw.1.le
    rw [hfactor t w, hfactor T w, show sourcePDF t / sourcePDF T * (sourcePDF T * Real.exp (-(T * w / 25 + w ^ 2 / 50))) =
        sourcePDF t * Real.exp (-(T * w / 25 + w ^ 2 / 50)) by field_simp [hpT.ne'] ]
    exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by nlinarith)) (sourcePDF_pos t).le
  have hI : source.real (Ioo (t + xa) (t + za)) ≤ (sourcePDF t / sourcePDF T) * source.real (Ioo (T + xa) (T + za)) := by
    rw [source_real_eq, source_real_eq]
    change (∫ x in Ioo (t + xa) (t + za), sourcePDF x) ≤
      (sourcePDF t / sourcePDF T) * ∫ x in Ioo (T + xa) (T + za), sourcePDF x
    rw [setIntegral_Ioo_shift, setIntegral_Ioo_shift, ← integral_const_mul]
    exact setIntegral_mono_on (integrableOn_Ioo_shift (integrable_gaussianPDFReal 0 25) t xa za)
      ((integrableOn_Ioo_shift (integrable_gaussianPDFReal 0 25) T xa za).const_mul _) measurableSet_Ioo hptw
  have hhaz : sourcePDF t / source.real (Ioi t) ≤ sourcePDF U / source.real (Ioi U) :=
    sourcePDF_div_Q_mono (by linarith) htU
  have hposI : 0 ≤ source.real (Ioo (T + xa) (T + za)) := measureReal_nonneg
  calc source.real (Ioo (t + xa) (t + za)) / source.real (Ioi t)
      ≤ ((sourcePDF t / sourcePDF T) * source.real (Ioo (T + xa) (T + za))) / source.real (Ioi t) :=
        div_le_div_of_nonneg_right hI hQt.le
    _ = ((sourcePDF t / source.real (Ioi t)) / (sourcePDF T / source.real (Ioi T))) *
          (source.real (Ioo (T + xa) (T + za)) / source.real (Ioi T)) := by
        field_simp [hQt.ne', hQT.ne', hpT.ne']
    _ ≤ ((sourcePDF U / source.real (Ioi U)) / (sourcePDF T / source.real (Ioi T))) *
          (source.real (Ioo (T + xa) (T + za)) / source.real (Ioi T)) := by
        gcongr

/-! ### 2. Band-6 Two-Step IBP + Jensen `floorMass` Lower Bound -/

private theorem hasDerivAt_sourcePDF (x : ℝ) :
    HasDerivAt sourcePDF (-(x / 25) * sourcePDF x) x := by
  have heq : sourcePDF = fun u => phi (u / 5) / 5 := funext sourcePDF_eq_phi_div5
  rw [heq]
  have h1 : HasDerivAt (fun u => u / 5) (1 / 5) x := (hasDerivAt_id x).div_const 5
  have h2 := ((hasDerivAt_phi (x / 5)).comp x h1).div_const 5
  exact h2.congr_deriv (by ring)

private theorem source_setIntegral_Ioo {t R : ℝ} (hR : t < R) (f : ℝ → ℝ) :
    (∫ x in Ioo t R, f x ∂source) = ∫ x in t..R, f x * sourcePDF x := by
  haveI : NoAtoms source := noAtoms_gaussianReal (μ := 0) (v := 25) (by norm_num)
  rw [intervalIntegral.integral_of_le hR.le, ← integral_Ioc_eq_integral_Ioo,
      ← integral_indicator measurableSet_Ioc, ← integral_indicator measurableSet_Ioc]
  unfold source
  rw [integral_gaussianReal_eq_integral_smul (by norm_num : (25 : NNReal) ≠ 0)]
  congr 1; ext x
  by_cases hx : x ∈ Ioc t R
  · simp [Set.indicator, hx, sourcePDF, smul_eq_mul, mul_comm]
  · simp [Set.indicator, hx]

theorem source_Ioo_moment1_le {t R : ℝ} (ht : 0 < t) (hR : t < R) :
    (∫ x in Ioo t R, (x - t) ∂source) ≤ (25 / t) * source.real (Ioo t R) := by
  rw [source_setIntegral_Ioo hR, source_real_eq, ← integral_Ioc_eq_integral_Ioo,
      ← intervalIntegral.integral_of_le hR.le]
  change (∫ x in t..R, (x - t) * sourcePDF x) ≤ (25 / t) * ∫ x in t..R, sourcePDF x
  have hc : Continuous sourcePDF := sourcePDF_cont
  have hibp : (∫ x in t..R, (x - t) * (x / 25 * sourcePDF x)) =
      -((R - t) * sourcePDF R) + ∫ x in t..R, sourcePDF x := by
    have hF : ∀ x ∈ uIcc t R, HasDerivAt (fun u => -(u - t) * sourcePDF u)
        ((x - t) * (x / 25 * sourcePDF x) - sourcePDF x) x := fun x _ => by
      have h1 : HasDerivAt (fun u => -(u - t)) (-1) x := ((hasDerivAt_id x).sub_const t).neg
      exact (h1.mul (hasDerivAt_sourcePDF x)).congr_deriv (by ring)
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF
      ((by fun_prop : Continuous _).intervalIntegrable _ _)
    have hsplit : (∫ x in t..R, ((x - t) * (x / 25 * sourcePDF x) - sourcePDF x)) =
        (∫ x in t..R, (x - t) * (x / 25 * sourcePDF x)) - ∫ x in t..R, sourcePDF x :=
      intervalIntegral.integral_sub ((by fun_prop : Continuous _).intervalIntegrable _ _)
        (hc.intervalIntegrable _ _)
    rw [hsplit] at hftc
    simp only [sub_self, neg_zero, zero_mul, sub_zero] at hftc
    linarith
  have hle : (∫ x in t..R, (x - t) * sourcePDF x) ≤
      (25 / t) * ∫ x in t..R, (x - t) * (x / 25 * sourcePDF x) := by
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_mono_on hR.le
      ((by fun_prop : Continuous _).intervalIntegrable _ _)
      ((by fun_prop : Continuous _).intervalIntegrable _ _) fun x hx => ?_
    have hx1 : 1 ≤ (25 / t) * (x / 25) := by
      rw [show (25 / t) * (x / 25) = x / t by field_simp [ht.ne'] ]
      exact (one_le_div ht).mpr hx.1
    have hnn : 0 ≤ (x - t) * sourcePDF x := mul_nonneg (sub_nonneg.mpr hx.1) (sourcePDF_pos x).le
    have hmul := mul_le_mul_of_nonneg_right hx1 hnn
    linarith
  have hpos_term : 0 ≤ (R - t) * sourcePDF R := mul_nonneg (sub_nonneg.mpr hR.le) (sourcePDF_pos R).le
  exact hle.trans (mul_le_mul_of_nonneg_left (by linarith) (by positivity))

theorem source_Ioo_moment2_le {t R : ℝ} (ht : 0 < t) (hR : t < R) :
    (∫ x in Ioo t R, (x - t) ^ 2 ∂source) ≤ 2 * (25 / t) ^ 2 * source.real (Ioo t R) := by
  have hm1 := source_Ioo_moment1_le ht hR
  rw [source_setIntegral_Ioo hR] at hm1 ⊢
  have hc : Continuous sourcePDF := sourcePDF_cont
  have hibp : (∫ x in t..R, (x - t) ^ 2 * (x / 25 * sourcePDF x)) =
      -((R - t) ^ 2 * sourcePDF R) + 2 * ∫ x in t..R, (x - t) * sourcePDF x := by
    have hF : ∀ x ∈ uIcc t R, HasDerivAt (fun u => -((u - t) ^ 2) * sourcePDF u)
        ((x - t) ^ 2 * (x / 25 * sourcePDF x) - 2 * ((x - t) * sourcePDF x)) x := fun x _ => by
      have h1 : HasDerivAt (fun u => -((u - t) ^ 2)) (-(2 * (x - t))) x := by
        have := (((hasDerivAt_id x).sub_const t).pow 2).neg
        exact this.congr_deriv (by simp [pow_one])
      exact (h1.mul (hasDerivAt_sourcePDF x)).congr_deriv (by ring)
    have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hF
      ((by fun_prop : Continuous _).intervalIntegrable _ _)
    have hsplit : (∫ x in t..R, ((x - t) ^ 2 * (x / 25 * sourcePDF x) - 2 * ((x - t) * sourcePDF x))) =
        (∫ x in t..R, (x - t) ^ 2 * (x / 25 * sourcePDF x)) -
        2 * ∫ x in t..R, (x - t) * sourcePDF x := by
      rw [intervalIntegral.integral_sub ((by fun_prop : Continuous _).intervalIntegrable _ _)
            ((by fun_prop : Continuous _).intervalIntegrable _ _),
          intervalIntegral.integral_const_mul]
    rw [hsplit] at hftc
    simp only [sub_self, zero_pow (by norm_num : 2 ≠ 0), neg_zero, zero_mul, sub_zero] at hftc
    linarith
  have hle : (∫ x in t..R, (x - t) ^ 2 * sourcePDF x) ≤
      (25 / t) * ∫ x in t..R, (x - t) ^ 2 * (x / 25 * sourcePDF x) := by
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_mono_on hR.le
      ((by fun_prop : Continuous _).intervalIntegrable _ _)
      ((by fun_prop : Continuous _).intervalIntegrable _ _) fun x hx => ?_
    have hx1 : 1 ≤ (25 / t) * (x / 25) := by
      rw [show (25 / t) * (x / 25) = x / t by field_simp [ht.ne'] ]
      exact (one_le_div ht).mpr hx.1
    have hnn : 0 ≤ (x - t) ^ 2 * sourcePDF x := mul_nonneg (sq_nonneg _) (sourcePDF_pos x).le
    have hmul := mul_le_mul_of_nonneg_right hx1 hnn
    linarith
  have hpos_term : 0 ≤ (R - t) ^ 2 * sourcePDF R := mul_nonneg (sq_nonneg _) (sourcePDF_pos R).le
  have hI_le : (∫ x in t..R, (x - t) ^ 2 * (x / 25 * sourcePDF x)) ≤
      2 * ∫ x in t..R, (x - t) * sourcePDF x := by linarith
  have hstep := hle.trans (mul_le_mul_of_nonneg_left hI_le (by positivity))
  have hstep2 := hstep.trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hm1 (by norm_num)) (by positivity))
  linarith [show (25 / t) * (2 * ((25 / t) * source.real (Ioo t R))) =
    2 * (25 / t) ^ 2 * source.real (Ioo t R) by ring]

set_option maxHeartbeats 600000 in
theorem band6_floorMass_ge {y t R u0 st en T : ℝ}
    (hT : 0 < T) (hTt : T ≤ t) (htR : t < R) (hu : u0 ∈ Icc st en) :
    ENNReal.ofReal (source.real (Ioo t R) * Real.exp (-((25 / (T * 23)) ^ 2)) *
        phi (max |y - st| |y - (en + 25 / (T * 23))|)) ≤
      floorMass (Ioo t R) (fun x u => u ∈ Icc u0 (u0 + (x - t) / 23)) y := by
  have ht0 : 0 < t := lt_of_lt_of_le hT hTt
  set M := source.real (Ioo t R)
  have hM_pos : 0 < M := by
    unfold M; rw [source_real_eq]
    refine (integral_pos_iff_support_of_nonneg (fun x => (sourcePDF_pos x).le)
      (integrable_gaussianPDFReal 0 25).integrableOn).mpr ?_
    rw [show Function.support sourcePDF = univ from
          eq_univ_of_forall fun x => (sourcePDF_pos x).ne',
        Measure.restrict_apply_univ, Real.volume_Ioo]
    exact ENNReal.ofReal_pos.mpr (sub_pos.mpr htR)
  set D := max |y - st| |y - (en + 25 / (T * 23))|
  set g : ℝ → ℝ := fun x => -(max ((y - u0) ^ 2) ((y - u0 - (x - t) / 23) ^ 2) / 2)
  have hcont_g : Continuous g :=
    ((continuous_const.max ((continuous_const.sub ((continuous_id.sub continuous_const).div_const 23)).pow 2)).div_const 2).neg
  have hptw : ∀ x ∈ Ioo t R, ENNReal.ofReal (phi 0 * Real.exp (g x)) ≤
      ⨅ u : {v // v ∈ Icc u0 (u0 + (x - t) / 23)}, ENNReal.ofReal (both y u.val) := by
    intro x _
    refine le_iInf fun ⟨u, huI⟩ => ENNReal.ofReal_le_ofReal ?_
    have hboth : phi (y - u) ≤ both y u := by unfold both; linarith [phi_pos (y + u)]
    refine le_trans ?_ hboth
    rw [phi_exp (y - u)]
    refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (phi_pos 0).le
    unfold g
    have hsq : (y - u) ^ 2 ≤ max ((y - u0) ^ 2) ((y - u0 - (x - t) / 23) ^ 2) := by
      have h1 : y - u ≤ y - u0 := by linarith [huI.1]
      have h2 : y - u0 - (x - t) / 23 ≤ y - u := by linarith [huI.2]
      rcases le_total (y - u) 0 with hle | hge
      · exact (by nlinarith : (y - u) ^ 2 ≤ (y - u0 - (x - t) / 23) ^ 2).trans (le_max_right _ _)
      · exact (by nlinarith : (y - u) ^ 2 ≤ (y - u0) ^ 2).trans (le_max_left _ _)
    linarith
  have hg_int : IntegrableOn g (Ioo t R) source := (hcont_g.integrableOn_Icc).mono_set Ioo_subset_Icc_self
  have hexp_int : IntegrableOn (fun x => Real.exp (g x)) (Ioo t R) source :=
    ((Real.continuous_exp.comp hcont_g).integrableOn_Icc).mono_set Ioo_subset_Icc_self
  let μ : Measure ℝ := (ENNReal.ofReal M)⁻¹ • source.restrict (Ioo t R)
  have hμ_univ : μ univ = 1 := by
    simp only [μ, Measure.smul_apply, Measure.restrict_apply_univ, smul_eq_mul]
    have hne_top : source (Ioo t R) ≠ ⊤ := measure_ne_top source _
    have hpos_e : source (Ioo t R) ≠ 0 := by
      intro h0; simp [M, Measure.real, h0] at hM_pos
    have hM_eq : ENNReal.ofReal M = source (Ioo t R) := ENNReal.ofReal_toReal hne_top
    rw [hM_eq, ENNReal.inv_mul_cancel hpos_e hne_top]
  haveI : IsProbabilityMeasure μ := ⟨hμ_univ⟩
  have hμ_int (f : ℝ → ℝ) :
      ∫ x, f x ∂μ = M⁻¹ * ∫ x in Ioo t R, f x ∂source := by
    simp only [μ, integral_smul_measure, ENNReal.toReal_inv, ENNReal.toReal_ofReal hM_pos.le, smul_eq_mul]
  have hμ_integrable (f : ℝ → ℝ) (hf : IntegrableOn f (Ioo t R) source) : Integrable f μ :=
    hf.smul_measure (ENNReal.inv_ne_top.mpr (ENNReal.ofReal_pos.mpr hM_pos).ne')
  have hjensen := ConvexOn.map_integral_le (convexOn_exp) (Real.continuous_exp.continuousOn)
    isClosed_univ (ae_of_all μ fun _ => Set.mem_univ _) (hμ_integrable g hg_int) (hμ_integrable _ hexp_int)
  rw [hμ_int g, hμ_int (fun x => Real.exp (g x))] at hjensen
  have havg_le : -(D ^ 2 / 2 + (25 / (T * 23)) ^ 2) ≤ M⁻¹ * ∫ x in Ioo t R, g x ∂source := by
    have hm1 := source_Ioo_moment1_le ht0 htR
    have hm2 := source_Ioo_moment2_le ht0 htR
    have hinv_le : 25 / t ≤ 25 / T := div_le_div_of_nonneg_left (by norm_num) hT hTt
    have hd1 : (∫ x in Ioo t R, (x - t) / 23 ∂source) ≤ (25 / (T * 23)) * M := by
      rw [integral_div]
      have h1 := div_le_div_of_nonneg_right hm1 (by norm_num : (0 : ℝ) ≤ 23)
      have h2 : (25 / t) * M / 23 ≤ (25 / (T * 23)) * M := by
        rw [show (25 / t) * M / 23 = (25 / t) / 23 * M by ring,
            show (25 / (T * 23)) * M = (25 / T) / 23 * M by ring]
        gcongr
      exact h1.trans h2
    have hd2 : (∫ x in Ioo t R, ((x - t) / 23) ^ 2 ∂source) ≤ 2 * (25 / (T * 23)) ^ 2 * M := by
      have heq : (fun x => ((x - t) / 23) ^ 2) = fun x => (1 / 529 : ℝ) * (x - t) ^ 2 := by ext x; ring
      rw [heq, integral_const_mul]
      have h1 := mul_le_mul_of_nonneg_left hm2 (by norm_num : (0 : ℝ) ≤ 1 / 529)
      have hsq : (25 / t) ^ 2 ≤ (25 / T) ^ 2 := pow_le_pow_left₀ (by positivity) hinv_le 2
      have : (1 / 529 : ℝ) * (2 * (25 / T) ^ 2 * M) = 2 * (25 / (T * 23)) ^ 2 * M := by ring
      nlinarith
    have hi_sq : IntegrableOn (fun x => ((x - t) / 23) ^ 2) (Ioo t R) source :=
      ((((continuous_id.sub continuous_const).div_const 23).pow 2).integrableOn_Icc).mono_set Ioo_subset_Icc_self
    have hI_bound : (∫ x in Ioo t R, (-g x) ∂source) ≤ (D ^ 2 / 2 + (25 / (T * 23)) ^ 2) * M := by
      rcases le_total y u0 with hyu | huy
      · have heq_on : EqOn (fun x => -g x)
            (fun x => ((y - u0) ^ 2 - 2 * (y - u0) * ((x - t) / 23) + ((x - t) / 23) ^ 2) / 2) (Ioo t R) := by
          intro x hx
          have hdx : 0 ≤ (x - t) / 23 := by linarith [hx.1]
          have hmx : max ((y - u0) ^ 2) ((y - u0 - (x - t) / 23) ^ 2) = (y - u0 - (x - t) / 23) ^ 2 :=
            max_eq_right (by nlinarith)
          simp only [g, neg_neg, hmx]; ring
        rw [setIntegral_congr_fun measurableSet_Ioo heq_on, integral_div]
        have hi1 : IntegrableOn (fun _ : ℝ => (y - u0) ^ 2) (Ioo t R) source := integrableOn_const
        have hi2 : IntegrableOn (fun x => 2 * (y - u0) * ((x - t) / 23)) (Ioo t R) source :=
          ((continuous_const.mul ((continuous_id.sub continuous_const).div_const 23)).integrableOn_Icc).mono_set Ioo_subset_Icc_self
        have ha := integral_add (hi1.sub hi2) hi_sq
        have hb := integral_sub hi1 hi2
        dsimp only [Pi.sub_apply] at ha
        rw [ha, hb, setIntegral_const, smul_eq_mul, integral_const_mul]
        set md := M⁻¹ * ∫ x in Ioo t R, (x - t) / 23 ∂source
        have hmd0 : 0 ≤ md := mul_nonneg (inv_nonneg.mpr hM_pos.le)
          (setIntegral_nonneg measurableSet_Ioo fun x hx => by linarith [hx.1])
        have hmd_le : md ≤ 25 / (T * 23) := by unfold md; rw [inv_mul_le_iff₀ hM_pos]; linarith
        have hmd_eq : ∫ x in Ioo t R, (x - t) / 23 ∂source = md * M := by unfold md; field_simp [hM_pos.ne']
        have hD_ge : |y - (u0 + md)| ≤ D := by
          have hin : u0 + md ∈ Icc st (en + 25 / (T * 23)) := ⟨by linarith [hu.1], by linarith [hu.2]⟩
          rw [abs_le]
          have h1 : -D ≤ y - (en + 25 / (T * 23)) := by
            linarith [(abs_le.mp (le_max_right |y - st| |y - (en + 25 / (T * 23))|)).1]
          have h2 : y - st ≤ D := by
            linarith [(abs_le.mp (le_max_left |y - st| |y - (en + 25 / (T * 23))|)).2]
          constructor <;> linarith [hin.1, hin.2]
        have hD_sq : (y - (u0 + md)) ^ 2 ≤ D ^ 2 :=
          sq_le_sq.mpr (hD_ge.trans_eq (abs_of_nonneg (le_trans (abs_nonneg _) (le_max_left _ _))).symm)
        rw [hmd_eq]
        have hquad : M * (y - u0) ^ 2 - 2 * (y - u0) * (md * M) ≤ (D ^ 2 - md ^ 2) * M := by nlinarith
        nlinarith [sq_nonneg md]
      · have hD_ge : |y - u0| ≤ D := by
          have hin : u0 ∈ Icc st (en + 25 / (T * 23)) := ⟨hu.1, by linarith [hu.2, show (0 : ℝ) < 25 / (T * 23) by positivity]⟩
          rw [abs_le]
          have h1 : -D ≤ y - (en + 25 / (T * 23)) := by
            linarith [(abs_le.mp (le_max_right |y - st| |y - (en + 25 / (T * 23))|)).1]
          have h2 : y - st ≤ D := by
            linarith [(abs_le.mp (le_max_left |y - st| |y - (en + 25 / (T * 23))|)).2]
          constructor <;> linarith [hin.1, hin.2]
        have hD_sq : (y - u0) ^ 2 ≤ D ^ 2 :=
          sq_le_sq.mpr (hD_ge.trans_eq (abs_of_nonneg (le_trans (abs_nonneg _) (le_max_left _ _))).symm)
        have hle_on : ∀ x ∈ Ioo t R, -g x ≤ (D ^ 2 + ((x - t) / 23) ^ 2) / 2 := fun x hx => by
          have hdx : 0 ≤ (x - t) / 23 := by linarith [hx.1]
          have hmx : max ((y - u0) ^ 2) ((y - u0 - (x - t) / 23) ^ 2) ≤ D ^ 2 + ((x - t) / 23) ^ 2 :=
            max_le (by nlinarith) (by nlinarith)
          simp only [g, neg_neg]; linarith
        have hi_c : IntegrableOn (fun _ : ℝ => D ^ 2) (Ioo t R) source := integrableOn_const
        have hi_rhs : IntegrableOn (fun x => (D ^ 2 + ((x - t) / 23) ^ 2) / 2) (Ioo t R) source :=
          (hi_c.add hi_sq).div_const 2
        have hstep := setIntegral_mono_on hg_int.neg hi_rhs measurableSet_Ioo hle_on
        have hlin2 : (∫ x in Ioo t R, (D ^ 2 + ((x - t) / 23) ^ 2) / 2 ∂source) =
            ((∫ _ in Ioo t R, D ^ 2 ∂source) + ∫ x in Ioo t R, ((x - t) / 23) ^ 2 ∂source) / 2 := by
          rw [integral_div, integral_add hi_c hi_sq]
        dsimp only [Pi.neg_apply] at hstep
        rw [hlin2, setIntegral_const, smul_eq_mul] at hstep
        linarith
    have hneg_eq : ∫ x in Ioo t R, (-g x) ∂source = -(∫ x in Ioo t R, g x ∂source) := integral_neg _
    rw [hneg_eq] at hI_bound
    have h1 := mul_le_mul_of_nonneg_left hI_bound (inv_nonneg.mpr hM_pos.le)
    rw [mul_comm _ M, ← mul_assoc, inv_mul_cancel₀ hM_pos.ne', one_mul] at h1
    linarith
  have hexp_ge : M * Real.exp (-((25 / (T * 23)) ^ 2)) * phi D ≤
      ∫ x in Ioo t R, phi 0 * Real.exp (g x) ∂source := by
    have h1 : Real.exp (-(D ^ 2 / 2 + (25 / (T * 23)) ^ 2)) ≤ M⁻¹ * ∫ x in Ioo t R, Real.exp (g x) ∂source :=
      (Real.exp_le_exp.mpr havg_le).trans hjensen
    have h2 := mul_le_mul_of_nonneg_left h1 hM_pos.le
    rw [← mul_assoc, mul_inv_cancel₀ hM_pos.ne', one_mul] at h2
    have h3 := mul_le_mul_of_nonneg_left h2 (phi_pos 0).le
    rw [integral_const_mul, phi_exp]
    have hsplit : Real.exp (-(D ^ 2 / 2 + (25 / (T * 23)) ^ 2)) =
        Real.exp (-((25 / (T * 23)) ^ 2)) * Real.exp (-(D ^ 2 / 2)) := by
      rw [← Real.exp_add]; congr 1; ring
    rw [hsplit] at h3; linarith
  have hofReal : ENNReal.ofReal (∫ x in Ioo t R, phi 0 * Real.exp (g x) ∂source) =
      ∫⁻ x in Ioo t R, ENNReal.ofReal (phi 0 * Real.exp (g x)) ∂source :=
    ofReal_integral_eq_lintegral_ofReal (hexp_int.const_mul (phi 0))
      (ae_of_all _ fun x => mul_nonneg (phi_pos 0).le (Real.exp_pos _).le)
  refine (ENNReal.ofReal_le_ofReal hexp_ge).trans ?_
  rw [hofReal]
  refine lintegral_mono_ae ?_
  filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
  exact hptw x hx

/-! ### 3. Band-6 Exact `Q(u) - Q(v)` Identity & Monotonicity -/

theorem band6_q1_diff_eq (y g u v : ℝ) :
    (u - g) * phi (y - u) - (v - g) * phi (y - v) =
      (u - v) * phi (y - (u + v) / 2) * Real.exp (-(((u - v) / 2) ^ 2 / 2)) *
        (Real.cosh ((y - (u + v) / 2) * ((u - v) / 2)) +
          (y - (u + v) / 2) * ((u + v) / 2 - g) *
            (if (y - (u + v) / 2) * ((u - v) / 2) = 0 then 1
             else Real.sinh ((y - (u + v) / 2) * ((u - v) / 2)) / ((y - (u + v) / 2) * ((u - v) / 2)))) := by
  set m := (u + v) / 2
  set r := (u - v) / 2
  set z := y - m
  have hu : y - u = z - r := by unfold z m r; ring
  have hv : y - v = z + r := by unfold z m r; ring
  have hug : u - g = (m - g) + r := by unfold m r; ring
  have hvg : v - g = (m - g) - r := by unfold m r; ring
  have huv : u - v = 2 * r := by unfold r; ring
  rw [hu, hv, hug, hvg, huv, phi_exp (z - r), phi_exp (z + r), phi_exp z]
  have he1 : Real.exp (-((z - r) ^ 2 / 2)) =
      Real.exp (-(z ^ 2 / 2)) * Real.exp (-(r ^ 2 / 2)) * Real.exp (z * r) := by
    rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
  have he2 : Real.exp (-((z + r) ^ 2 / 2)) =
      Real.exp (-(z ^ 2 / 2)) * Real.exp (-(r ^ 2 / 2)) * Real.exp (-(z * r)) := by
    rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
  rw [he1, he2, Real.cosh_eq]
  by_cases hzr : z * r = 0
  · rw [if_pos hzr, hzr, Real.exp_zero, neg_zero, Real.exp_zero]
    rcases mul_eq_zero.mp hzr with hz | hr
    · rw [hz]; ring
    · rw [hr]; ring
  · rw [if_neg hzr, Real.sinh_eq]
    have hz : z ≠ 0 := left_ne_zero_of_mul hzr
    have hr : r ≠ 0 := right_ne_zero_of_mul hzr
    field_simp [hz, hr]; ring

theorem band6_ratio_mono {S K v t1 t2 : ℝ} (hS : 0 ≤ S) (hK : 0 < K) (hv : 0 ≤ v)
    (ht1 : 0 < t1) (ht12 : t1 ≤ t2) :
    (t1 * v) / (S + t1 * K) ≤ (t2 * v) / (S + t2 * K) := by
  have hd1 : 0 < S + t1 * K := by nlinarith
  have hd2 : 0 < S + t2 * K := by nlinarith
  rw [div_le_div_iff₀ hd1 hd2]
  nlinarith [mul_nonneg hv hS]

/-! ### 4. Global Exponential & Hyperbolic Cosine Lower Bounds -/

theorem exp_ge_sum_even_range (n : ℕ) (x : ℝ) :
    (∑ m ∈ Finset.range (2 * n), x ^ m / (m.factorial : ℝ)) ≤ Real.exp x := by
  induction n generalizing x with
  | zero => simp [(Real.exp_pos x).le]
  | succ k ih =>
    rcases le_total 0 x with hx | hx
    · exact Real.sum_le_exp_of_nonneg hx (2 * (k + 1))
    · let f (t : ℝ) := Real.exp t - ∑ m ∈ Finset.range (2 * (k + 1)), t ^ m / (m.factorial : ℝ)
      let f' (t : ℝ) := Real.exp t - ∑ m ∈ Finset.range (2 * k + 1), t ^ m / (m.factorial : ℝ)
      let f'' (t : ℝ) := Real.exp t - ∑ m ∈ Finset.range (2 * k), t ^ m / (m.factorial : ℝ)
      have hderiv_sum (N : ℕ) (t : ℝ) :
          HasDerivAt (fun u => ∑ m ∈ Finset.range (N + 1), u ^ m / (m.factorial : ℝ))
            (∑ m ∈ Finset.range N, t ^ m / (m.factorial : ℝ)) t := by
        rw [show (fun u : ℝ => ∑ m ∈ Finset.range (N + 1), u ^ m / (m.factorial : ℝ)) =
            fun u => (1 : ℝ) + ∑ m ∈ Finset.range N, u ^ (m + 1) / ((m + 1).factorial : ℝ) by
              ext u; rw [Finset.sum_range_succ', add_comm]; simp]
        refine ((hasDerivAt_const t (1 : ℝ)).add ?_).congr_deriv (by ring)
        refine HasDerivAt.fun_sum (u := Finset.range N) fun m _ => ?_
        have h1 := ((hasDerivAt_pow (m + 1) t).div_const ((m + 1).factorial : ℝ))
        refine h1.congr_deriv ?_
        rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.add_sub_cancel]
        have hne : ((m : ℝ) + 1) ≠ 0 := by positivity
        field_simp [hne]
      have hf1 (t : ℝ) : HasDerivAt f (f' t) t := by
        have h2 : 2 * (k + 1) = (2 * k + 1) + 1 := by ring
        unfold f f'; rw [h2]; exact (Real.hasDerivAt_exp t).sub (hderiv_sum (2 * k + 1) t)
      have hf2 (t : ℝ) : HasDerivAt f' (f'' t) t :=
        (Real.hasDerivAt_exp t).sub (hderiv_sum (2 * k) t)
      have hf'_mono : Monotone f' := monotone_of_deriv_nonneg
        (fun t => (hf2 t).differentiableAt) (fun t => by rw [(hf2 t).deriv]; exact sub_nonneg.mpr (ih t))
      have hf'_zero : f' 0 = 0 := by
        unfold f'; rw [Finset.sum_range_succ', Real.exp_zero]; simp
      have hf_anti : AntitoneOn f (Icc x 0) :=
        antitoneOn_of_deriv_nonpos (convex_Icc x 0)
          (fun t _ => (hf1 t).continuousAt.continuousWithinAt)
          (fun t _ => (hf1 t).differentiableAt.differentiableWithinAt)
          (fun t ht => by rw [(hf1 t).deriv]; exact (hf'_mono (interior_subset ht).2).trans_eq hf'_zero)
      have hf0 : f 0 = 0 := by
        unfold f; rw [show 2 * (k + 1) = (2 * k + 1) + 1 by ring, Finset.sum_range_succ', Real.exp_zero]; simp
      have hfx := hf_anti ⟨le_rfl, hx⟩ ⟨hx, le_rfl⟩ hx
      rw [hf0] at hfx; unfold f at hfx; linarith

theorem cosh_ge_sum_even (n : ℕ) (x : ℝ) :
    (∑ j ∈ Finset.range n, x ^ (2 * j) / ((2 * j).factorial : ℝ)) ≤ Real.cosh x := by
  have h1 := exp_ge_sum_even_range n x
  have h2 := exp_ge_sum_even_range n (-x)
  have hsum : (∑ m ∈ Finset.range (2 * n), x ^ m / (m.factorial : ℝ)) +
      (∑ m ∈ Finset.range (2 * n), (-x) ^ m / (m.factorial : ℝ)) =
      2 * ∑ j ∈ Finset.range n, x ^ (2 * j) / ((2 * j).factorial : ℝ) := by
    clear h1 h2
    induction n with
    | zero => simp
    | succ k ih =>
      rw [show 2 * (k + 1) = (2 * k + 1) + 1 by ring, Finset.sum_range_succ, Finset.sum_range_succ,
          Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ]
      have heven : (-x) ^ (2 * k) = x ^ (2 * k) := by rw [pow_mul, neg_sq, ← pow_mul]
      have hodd : (-x) ^ (2 * k + 1) = -(x ^ (2 * k + 1)) := by rw [pow_succ, heven]; ring
      rw [heven, hodd, neg_div]
      linarith [ih]
  rw [Real.cosh_eq]; linarith

/-! ### 5. Exact Derivatives of `Q` and MVT Cut-Swap Bound -/

theorem hasDerivAt_q1 (y g u : ℝ) :
    HasDerivAt (fun t => (t - g) * phi (y - t)) ((1 + (u - g) * (y - u)) * phi (y - u)) u := by
  have h1 : HasDerivAt (fun t => t - g) 1 u := (hasDerivAt_id u).sub_const g
  have h2 : HasDerivAt (fun t => y - t) (-1) u := by
    simpa using (hasDerivAt_const u y).sub (hasDerivAt_id u)
  exact (h1.mul ((hasDerivAt_phi (y - u)).comp u h2)).congr_deriv (by simp only [Function.comp_apply]; ring)

theorem hasDerivAt_q2 (y g u : ℝ) :
    HasDerivAt (fun t => (-t - g) * phi (y + t)) (((u + g) * (y + u) - 1) * phi (y + u)) u := by
  have h1 : HasDerivAt (fun t => -t - g) (-1) u := (hasDerivAt_id u).neg.sub_const g
  have h2 : HasDerivAt (fun t => y + t) 1 u := by
    simpa using (hasDerivAt_const u y).add (hasDerivAt_id u)
  exact (h1.mul ((hasDerivAt_phi (y + u)).comp u h2)).congr_deriv (by simp only [Function.comp_apply]; ring)

theorem hasDerivAt_residual (y g u : ℝ) :
    HasDerivAt (fun t => Frozen.residual y g t)
      ((1 + (u - g) * (y - u)) * phi (y - u) + ((u + g) * (y + u) - 1) * phi (y + u)) u := by
  have heq : (fun t => Frozen.residual y g t) = fun t => (t - g) * phi (y - t) + (-t - g) * phi (y + t) := by
    ext t; unfold Frozen.residual Panel.term; ring
  rw [heq]
  exact (hasDerivAt_q1 y g u).add (hasDerivAt_q2 y g u)

theorem mvt_abs_sub_le {f f' : ℝ → ℝ} {a b B : ℝ}
    (hd : ∀ x, HasDerivAt f (f' x) x)
    (hB : ∀ x ∈ [[a, b]], |f' x| ≤ B) :
    |f a - f b| ≤ B * |a - b| := by
  rcases eq_or_ne a b with rfl | hne
  · simp
  · have haux (u v : ℝ) (huv : u < v) (hBv : ∀ x ∈ Icc u v, |f' x| ≤ B) :
        |f v - f u| ≤ B * (v - u) := by
      obtain ⟨c, hc, hsl⟩ := exists_hasDerivAt_eq_slope f f' huv
        (fun x _ => (hd x).continuousAt.continuousWithinAt) (fun x _ => hd x)
      have hne' : v - u ≠ 0 := (sub_pos.mpr huv).ne'
      have heq : f v - f u = f' c * (v - u) := by field_simp [hne'] at hsl; linarith
      rw [heq, abs_mul, abs_of_pos (sub_pos.mpr huv)]
      exact mul_le_mul_of_nonneg_right (hBv c ⟨hc.1.le, hc.2.le⟩) (sub_pos.mpr huv).le
    rcases lt_or_gt_of_ne hne with h | h
    · rw [abs_sub_comm a b, abs_sub_comm (f a) (f b), abs_of_pos (sub_pos.mpr h)]
      exact haux a b h fun x hx => hB x (by rwa [uIcc_of_le h.le])
    · rw [abs_of_pos (sub_pos.mpr h)]
      exact haux b a h fun x hx => hB x (by rwa [uIcc_comm, uIcc_of_le h.le])

theorem cut_swap_le {y g a b am bm al ah bl bh ar br B1 B2 : ℝ}
    (ha : a ∈ Icc al ah) (ham : am ∈ Icc al ah) (har : |a - am| ≤ ar)
    (hb : b ∈ Icc bl bh) (hbm : bm ∈ Icc bl bh) (hbr : |b - bm| ≤ br)
    (hB1 : ∀ u ∈ Icc al ah, |(1 + (u - g) * (y - u)) * phi (y - u) + ((u + g) * (y + u) - 1) * phi (y + u)| ≤ B1)
    (hB2 : ∀ u ∈ Icc bl bh, |(1 + (u - g) * (y - u)) * phi (y - u) + ((u + g) * (y + u) - 1) * phi (y + u)| ≤ B2) :
    |Frozen.residual y g a - Frozen.residual y g b| ≤ |Frozen.residual y g am - Frozen.residual y g bm| + ar * B1 + br * B2 := by
  have h1 : |Frozen.residual y g a - Frozen.residual y g am| ≤ B1 * |a - am| :=
    mvt_abs_sub_le (hasDerivAt_residual y g) fun u hu => hB1 u (uIcc_subset_Icc ha ham hu)
  have h2 : |Frozen.residual y g b - Frozen.residual y g bm| ≤ B2 * |b - bm| :=
    mvt_abs_sub_le (hasDerivAt_residual y g) fun u hu => hB2 u (uIcc_subset_Icc hb hbm hu)
  have hB1_nn : 0 ≤ B1 := (abs_nonneg _).trans (hB1 a ha)
  have hB2_nn : 0 ≤ B2 := (abs_nonneg _).trans (hB2 b hb)
  have htri : |Frozen.residual y g a - Frozen.residual y g b| ≤
      |Frozen.residual y g a - Frozen.residual y g am| + |Frozen.residual y g am - Frozen.residual y g bm| +
      |Frozen.residual y g b - Frozen.residual y g bm| := by
    have heq : Frozen.residual y g a - Frozen.residual y g b =
        (Frozen.residual y g a - Frozen.residual y g am) + (Frozen.residual y g am - Frozen.residual y g bm) -
        (Frozen.residual y g b - Frozen.residual y g bm) := by ring
    rw [heq]
    calc _ ≤ |(Frozen.residual y g a - Frozen.residual y g am) + (Frozen.residual y g am - Frozen.residual y g bm)| +
            |Frozen.residual y g b - Frozen.residual y g bm| := abs_sub _ _
      _ ≤ _ := add_le_add_right (abs_add_le _ _) _
  nlinarith [mul_le_mul_of_nonneg_left har hB1_nn, mul_le_mul_of_nonneg_left hbr hB2_nn]

/-! ### 6. Minkowski `coefficient` Triangle Inequality -/

theorem coefficient_le_of_add {S : Set ℝ} {box : ℝ → ℝ → Prop} {E N : ℝ → ℝ → ℝ}
    {f1 f2 : ℝ → ℝ} {L1 L2 : ℝ}
    (hS : MeasurableSet S)
    (hf1 : IntegrableOn (fun x => f1 x ^ 2) S source)
    (hf2 : IntegrableOn (fun x => f2 x ^ 2) S source)
    (hf1_nn : ∀ x ∈ S, 0 ≤ f1 x) (hf2_nn : ∀ x ∈ S, 0 ≤ f2 x)
    (hL1 : 0 ≤ L1) (hL2 : 0 ≤ L2)
    (hI1 : (∫ x in S, f1 x ^ 2 ∂source) ≤ L1 ^ 2)
    (hI2 : (∫ x in S, f2 x ^ 2 ∂source) ≤ L2 ^ 2)
    (hptw : ∀ x ∈ S, ∀ u, box x u → (N x u) ^ 2 / E x u ≤ (f1 x + f2 x) ^ 2) :
    Frozen.coefficient S box E N ≤ ENNReal.ofReal ((L1 + L2) ^ 2) := by
  have hprod_int : IntegrableOn (fun x => f1 x * f2 x) S source := by
    have hdom : IntegrableOn (fun x => (f1 x ^ 2 + f2 x ^ 2) / 2) S source := (hf1.add hf2).div_const 2
    have h1 : AEStronglyMeasurable f1 (source.restrict S) := by
      refine (Real.continuous_sqrt.comp_aestronglyMeasurable hf1.aestronglyMeasurable).congr ?_
      filter_upwards [ae_restrict_mem hS] with x hx; exact Real.sqrt_sq (hf1_nn x hx)
    have h2 : AEStronglyMeasurable f2 (source.restrict S) := by
      refine (Real.continuous_sqrt.comp_aestronglyMeasurable hf2.aestronglyMeasurable).congr ?_
      filter_upwards [ae_restrict_mem hS] with x hx; exact Real.sqrt_sq (hf2_nn x hx)
    refine Integrable.mono' hdom (h1.mul h2) ?_
    filter_upwards [ae_restrict_mem hS] with x hx
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (hf1_nn x hx) (hf2_nn x hx))]
    nlinarith [sq_nonneg (f1 x - f2 x)]
  have hcs : (∫ x in S, f1 x * f2 x ∂source) ≤ L1 * L2 := by
    rcases eq_or_lt_of_le hL1 with rfl | hL1p
    · have h0 : ∫ x in S, f1 x ^ 2 ∂source = 0 :=
        le_antisymm (by simpa using hI1) (setIntegral_nonneg hS fun x _ => sq_nonneg _)
      have hae : ∀ᵐ x ∂source.restrict S, f1 x ^ 2 = 0 :=
        (integral_eq_zero_iff_of_nonneg_ae (ae_of_all _ fun _ => sq_nonneg _) hf1).mp h0
      have hzero : ∫ x in S, f1 x * f2 x ∂source = 0 :=
        integral_eq_zero_of_ae (hae.mono fun x hx => by simp [sq_eq_zero_iff.mp hx])
      linarith
    · rcases eq_or_lt_of_le hL2 with rfl | hL2p
      · have h0 : ∫ x in S, f2 x ^ 2 ∂source = 0 :=
          le_antisymm (by simpa using hI2) (setIntegral_nonneg hS fun x _ => sq_nonneg _)
        have hae : ∀ᵐ x ∂source.restrict S, f2 x ^ 2 = 0 :=
          (integral_eq_zero_iff_of_nonneg_ae (ae_of_all _ fun _ => sq_nonneg _) hf2).mp h0
        have hzero : ∫ x in S, f1 x * f2 x ∂source = 0 :=
          integral_eq_zero_of_ae (hae.mono fun x hx => by simp [sq_eq_zero_iff.mp hx])
        linarith
      · have hquad : 0 ≤ ∫ x in S, (L2 * f1 x - L1 * f2 x) ^ 2 ∂source :=
          setIntegral_nonneg hS fun _ _ => sq_nonneg _
        have h1 : (∫ x in S, (L2 * f1 x - L1 * f2 x) ^ 2 ∂source) =
            (∫ x in S, L2 ^ 2 * f1 x ^ 2 ∂source) - (∫ x in S, 2 * L1 * L2 * (f1 x * f2 x) ∂source) +
            (∫ x in S, L1 ^ 2 * f2 x ^ 2 ∂source) := by
          have ha := integral_add ((hf1.const_mul (L2 ^ 2)).sub (hprod_int.const_mul (2 * L1 * L2)))
            (hf2.const_mul (L1 ^ 2))
          have hb := integral_sub (hf1.const_mul (L2 ^ 2)) (hprod_int.const_mul (2 * L1 * L2))
          dsimp only [Pi.sub_apply] at ha
          rw [← hb, ← ha]
          exact integral_congr_ae (ae_of_all _ fun x => by ring)
        rw [h1, integral_const_mul, integral_const_mul, integral_const_mul] at hquad
        have h2 : L2 ^ 2 * (∫ x in S, f1 x ^ 2 ∂source) ≤ L2 ^ 2 * L1 ^ 2 :=
          mul_le_mul_of_nonneg_left hI1 (sq_nonneg L2)
        have h3 : L1 ^ 2 * (∫ x in S, f2 x ^ 2 ∂source) ≤ L1 ^ 2 * L2 ^ 2 :=
          mul_le_mul_of_nonneg_left hI2 (sq_nonneg L1)
        have h4 : 2 * L1 * L2 * (∫ x in S, f1 x * f2 x ∂source) ≤ 2 * L1 * L2 * (L1 * L2) := by linarith
        exact le_of_mul_le_mul_left h4 (by positivity)
  have hsum_int : IntegrableOn (fun x => (f1 x + f2 x) ^ 2) S source := by
    have heq : (fun x => (f1 x + f2 x) ^ 2) = fun x => f1 x ^ 2 + 2 * (f1 x * f2 x) + f2 x ^ 2 := by ext x; ring
    rw [heq]; exact (hf1.add (hprod_int.const_mul 2)).add hf2
  have htot : (∫ x in S, (f1 x + f2 x) ^ 2 ∂source) ≤ (L1 + L2) ^ 2 := by
    have h1 : (∫ x in S, (f1 x + f2 x) ^ 2 ∂source) =
        (∫ x in S, f1 x ^ 2 ∂source) + (∫ x in S, 2 * (f1 x * f2 x) ∂source) + (∫ x in S, f2 x ^ 2 ∂source) := by
      have ha := integral_add (hf1.add (hprod_int.const_mul 2)) hf2
      have hb := integral_add hf1 (hprod_int.const_mul 2)
      dsimp only [Pi.add_apply] at ha
      rw [← hb, ← ha]
      exact integral_congr_ae (ae_of_all _ fun x => by ring)
    rw [h1, integral_const_mul]
    nlinarith
  unfold Frozen.coefficient
  refine (lintegral_mono_ae (g := fun x => ENNReal.ofReal ((f1 x + f2 x) ^ 2)) ?_).trans ?_
  · filter_upwards [ae_restrict_mem hS] with x hx
    exact iSup_le fun ⟨u, hu⟩ => ENNReal.ofReal_le_ofReal (hptw x hx u hu)
  · rw [← ofReal_integral_eq_lintegral_ofReal hsum_int (ae_of_all _ fun _ => sq_nonneg _)]
    exact ENNReal.ofReal_le_ofReal htot

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Analytic
