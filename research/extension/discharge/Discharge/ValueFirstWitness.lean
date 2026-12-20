import Discharge.Normal
import Discharge.Slope
import Discharge.Series
import Discharge.QuickLeaves
import Discharge.ScalarIntegrals

/-! Concrete rational witnesses `(r, M)` and proofs for `ValueCells.first`
and `ValueCells.coordinates`. -/

namespace Witsenhausen.Anchor.Discharge.ValueFirstWitness

open Frozen Set MeasureTheory
open scoped Interval
noncomputable section

def root : Fin 6 → ℝ :=
    ![1.98637, 4.87513, 31.9035, 657.982, 54505, 23495000]

def residual : Fin 13 → ℝ :=
    fun i => ![660, 1270, 570, 80, 5, 20, 10720, 33, 7, 6, 3, 2, 850] i / 10^18

def r : Fees 6 where
    G := ![1.31e-15, 2.62e-15, 3.72e-15, 4.1e-15, 5e-15, 2.1e-12, 5.54e-7]
    H k := residual (cutIndex k) * root k
    c k := root k ^ 2
    debit i := residual (Fin.castAdd 6 i)

theorem gradient : ∀ i, 0 ≤ r.G i := by
    intro i
    fin_cases i <;> norm_num [r, Matrix.cons_val]

private theorem root_pos (k) : 0 < root k := by
    fin_cases k <;> norm_num [root, Matrix.cons_val]

theorem slopes : ∀ k, 0 < r.c k := fun k => pow_pos (root_pos k) _

private theorem sqrt_price (k) : Real.sqrt (r.c k) = root k :=
    Real.sqrt_sq (root_pos k).le

private theorem linear_eq : r.linear = residual := by
    have h (k) : r.H k / Real.sqrt (r.c k) = residual (cutIndex k) := by
        rw [sqrt_price]
        exact mul_div_cancel_right₀ _ (root_pos k).ne'
    unfold Fees.linear
    simp only [h]
    funext i
    fin_cases i <;> rfl

def gramUnits : Fin 13 → Fin 13 → ℕ :=
    ![
        ![162357, 92204, 21, 21, 21, 21, 21, 89734, 10316, 21, 21, 21, 21],
        ![92204, 9344107, 268879, 21, 21, 21, 21, 1270527, 830520, 14663, 21, 21, 21],
        ![21, 268879, 9099083, 150234, 21, 21, 21, 68611, 1217550, 485795, 3084, 21, 21],
        ![21, 21, 150234, 8813308, 62529, 21, 21, 21, 47819, 1219429, 210592, 368, 21],
        ![21, 21, 21, 62529, 8539280, 19735, 21, 21, 21, 22634, 1238913, 65900, 42],
        ![21, 21, 21, 21, 19735, 8569281, 5697, 21, 21, 21, 7584, 1304256, 16775],
        ![21, 21, 21, 21, 21, 5697, 9205000, 21, 21, 21, 21, 2133, 1785950],
        ![89734, 1270527, 68611, 21, 21, 21, 21, 462673, 149433, 3604, 21, 21, 21],
        ![10316, 830520, 1217550, 47819, 21, 21, 21, 149433, 464446, 91686, 963, 21, 21],
        ![21, 14663, 485795, 1219429, 22634, 21, 21, 3604, 91686, 557367, 42484, 143, 21],
        ![21, 21, 3084, 210592, 1238913, 7584, 21, 21, 963, 42484, 704267, 13812, 29],
        ![21, 21, 21, 368, 65900, 1304256, 2133, 21, 21, 143, 13812, 870832, 3632],
        ![21, 21, 21, 21, 42, 16775, 1785950, 21, 21, 21, 29, 3632, 1406738] ]

def M : Gram 13 := fun i k => gramUnits i k / (10^7 : ℝ)

/-! ### Diagonal weight certificates (`rows`, `fifth`, `sixth`, `profile`) -/

private def weights {margin : ℝ} (w s : Fin 13 → ℕ) (a : ℕ)
        (ha : margin = a / (10^9 : ℝ))
        (h : ∀ i, 0 < w i ∧ a < s i ∧
            100 * (∑ k, gramUnits i k * w k) + s i * w i ≤ 10^9 * w i) :
        Frozen.Weights M margin where
    w i := w i
    c i := 1 - s i / (10^9 : ℝ)
    positive i := Nat.cast_pos.mpr (h i).1
    spare i := by
        rw [ha, sub_sub_cancel]
        exact div_lt_div_of_pos_right (Nat.cast_lt.mpr (h i).2.1) (by norm_num)
    test i := by
        have z := Nat.cast_le (α := ℝ) |>.mpr (h i).2.2
        push_cast at z
        simp only [M, div_mul_eq_mul_div, ← Finset.sum_div]
        linarith only [z]

set_option maxHeartbeats 3000000 in
private def energyWeights : Frozen.Weights M 0.01 :=
    weights
        ![905940971212, 73482968856691, 52718728386888, 13540059757283, 1203829498180,
            496464496448, 49114025968077, 10509041840866, 13557333811911, 4769338392572,
            516384241458, 100000000000, 10475348792721]
        ![116037666, 12595162, 11675935, 11052132, 11884850, 18755826, 41394620, 10686112,
            10279618, 10580548, 13706167, 27289242, 21859949]
        10000000 (by norm_num) (by decide +kernel)

set_option maxHeartbeats 3000000 in
private def fifthWeights : Frozen.Weights M 0 :=
    weights
        ![100000000000, 7092232675092, 6292744255165, 6605639053660, 49311979135466,
            666079560369481, 26869174473734, 1019136608453, 1487909646708, 1371247258875,
            8358113669487, 729653985969934, 7221940514139]
        ![191494546, 5195494, 2628144, 351465, 2953, 872, 11575522, 940033, 136885, 127372,
            10483, 793382077, 3414873]
        0 (by norm_num) (by decide +kernel)

set_option maxHeartbeats 3000000 in
private def sixthWeights : Frozen.Weights M 0 :=
    weights
        ![100000000000, 5369123731199, 3795460780198, 1138508169513, 1206809901713,
            39086506441114, 3550452302718158, 772058372251, 985553071264, 376378821022,
            245184133055, 7050616042196, 1577586961412196]
        ![300463050, 10768183, 6836898, 3199459, 189209, 23312, 137451, 1946744, 324068,
            727626, 559956, 13015, 457344436]
        0 (by norm_num) (by decide +kernel)

set_option maxHeartbeats 3000000 in
private def profileWeights : Frozen.Weights M 0 :=
    weights
        ![100000000000, 5350805807618, 3804243514981, 1162491832067, 1222133868063,
            38978407299097, 5049522822576422, 771751659122, 987367428315, 382116407257,
            249626024789, 7175467877719, 1049570979291466]
        ![281767121, 10132796, 6396662, 2938125, 174835, 21910, 42373344, 1825767, 302881,
            670905, 513924, 11929, 34574]
        0 (by norm_num) (by decide +kernel)

theorem rows : ∃ w : Frozen.Weights M 0.01, 2 * allowance r.linear w.c < 6.12e-27 := by
    refine ⟨energyWeights, ?_⟩
    rw [linear_eq]
    norm_num [allowance, Fin.sum_univ_succ, energyWeights, weights, residual, Matrix.cons_val]

private theorem fifthCap : coordinateCap r fifthWeights.c 11 < 2.5225e-11 := by
    rw [coordinateCap, radius, linear_eq]
    simp only [fifthWeights, weights, residual, Matrix.cons_val]
    rw [← lt_sub_iff_add_lt', Real.sqrt_lt]
    all_goals norm_num [allowance, residual, Fin.sum_univ_succ, Matrix.cons_val, trialCap, reference13]

private theorem sixthCap : coordinateCap r sixthWeights.c 12 < 3.326e-11 := by
    rw [coordinateCap, radius, linear_eq]
    simp only [sixthWeights, weights, residual, Matrix.cons_val]
    rw [← lt_sub_iff_add_lt', Real.sqrt_lt]
    all_goals norm_num [allowance, residual, Fin.sum_univ_succ, Matrix.cons_val, trialCap, reference13]

private theorem profileCap : coordinateCap r profileWeights.c 6 < 1.0945e-10 := by
    rw [coordinateCap, radius, linear_eq]
    simp only [profileWeights, weights, residual, Matrix.cons_val]
    rw [← lt_sub_iff_add_lt', Real.sqrt_lt]
    all_goals norm_num [allowance, residual, Fin.sum_univ_succ, Matrix.cons_val, trialCap, reference13]

/-! ### Reusable exponential, density, and tail helpers -/

private theorem scale_lt_155 : (ScalarIntegrals.Fixed.scale : ℝ) ≤ (10 : ℝ)^155 := by
    have h : ScalarIntegrals.Fixed.scale ≤ 10^155 := by decide +kernel
    exact_mod_cast h

private theorem exp_lo_of {a b lo d : ℕ} {x : ℝ} (hb : 0 < b)
        (heq : (a : ℝ) / b = x)
        (hk : lo * ScalarIntegrals.Fixed.scale + 10^d * 10^21 ≤
            10^d * ScalarIntegrals.Fixed.decay a b) :
        (lo / 10^d : ℝ) ≤ Real.exp (-x) := by
    have h := (ScalarIntegrals.Fixed.decay_spec a hb).2
    rw [heq, ScalarIntegrals.Fixed.value] at h
    have kr : (lo : ℝ) * ScalarIntegrals.Fixed.scale + (10 : ℝ)^d * (10 : ℝ)^21 ≤
            (10 : ℝ)^d * (ScalarIntegrals.Fixed.decay a b : ℝ) := by exact_mod_cast hk
    have hs := ScalarIntegrals.Fixed.sreal
    have hsc := scale_lt_155
    generalize (ScalarIntegrals.Fixed.scale : ℝ) = sc at h kr hs hsc
    generalize (ScalarIntegrals.Fixed.decay a b : ℝ) = dec at h kr
    have h10 : (0 : ℝ) < (10 : ℝ)^d := by positivity
    have h2 : (1e-134 : ℝ) * sc ≤ (10 : ℝ)^21 := by linarith
    have hv : (lo : ℝ) / (10 : ℝ)^d + 1e-134 ≤ dec / sc := by
        rw [le_div_iff₀ hs, add_mul, div_mul_eq_mul_div, ← le_sub_iff_add_le, div_le_iff₀ h10]
        have h3 := mul_le_mul_of_nonneg_left h2 h10.le
        linarith only [kr, h3]
    linarith [(abs_le.mp h).2, hv]

private theorem exp_hi_of {a b hi d : ℕ} {x : ℝ} (hb : 0 < b)
        (heq : (a : ℝ) / b = x)
        (hk : 10^d * ScalarIntegrals.Fixed.decay a b + 10^d * 10^21 ≤
            hi * ScalarIntegrals.Fixed.scale) :
        Real.exp (-x) ≤ (hi / 10^d : ℝ) := by
    have h := (ScalarIntegrals.Fixed.decay_spec a hb).2
    rw [heq, ScalarIntegrals.Fixed.value] at h
    have kr : (10 : ℝ)^d * (ScalarIntegrals.Fixed.decay a b : ℝ) + (10 : ℝ)^d * (10 : ℝ)^21 ≤
            (hi : ℝ) * ScalarIntegrals.Fixed.scale := by exact_mod_cast hk
    have hs := ScalarIntegrals.Fixed.sreal
    have hsc := scale_lt_155
    generalize (ScalarIntegrals.Fixed.scale : ℝ) = sc at h kr hs hsc
    generalize (ScalarIntegrals.Fixed.decay a b : ℝ) = dec at h kr
    have h10 : (0 : ℝ) < (10 : ℝ)^d := by positivity
    have h2 : (1e-134 : ℝ) * sc ≤ (10 : ℝ)^21 := by linarith
    have hv : dec / sc + 1e-134 ≤ (hi : ℝ) / (10 : ℝ)^d := by
        rw [← le_sub_iff_add_le, div_le_iff₀ hs, sub_mul, div_mul_eq_mul_div,
            le_sub_iff_add_le, le_div_iff₀ h10]
        have h3 := mul_le_mul_of_nonneg_left h2 h10.le
        linarith only [kr, h3]
    linarith [(abs_le.mp h).1, hv]

private theorem cf_up11 {t E U : ℝ} (ht : 0 < t) (hE : Real.exp (-(t^2/2)) ≤ E)
        (hU : 0.398942281 * E * pe [3840, 0, 12645, 0, 6090, 0, 938, 0, 54, 0, 1] t /
            pe [0, 10395, 0, 17325, 0, 6930, 0, 990, 0, 55, 0, 1] t ≤ U)
        (hDt : 0 < pe [0, 10395, 0, 17325, 0, 6930, 0, 990, 0, 55, 0, 1] t) : Q t ≤ U :=
    Q_le_of (N := [3840, 0, 12645, 0, 6090, 0, 938, 0, 54, 0, 1])
        (D := [0, 10395, 0, 17325, 0, 6930, 0, 990, 0, 55, 0, 1])
        (R := [0, 6555, 0, 4680, 0, 840, 0, 52, 0, 1]) (c := 39916800)
        ht (by norm_num) (by norm_num) (by norm_num) hDt
        (fun x => by simp only [pe]; ring) (fun x => by simp only [pe, pd, padd]; ring)
        (by norm_num) hE hU

private theorem cf_lo10 {t E L : ℝ} (ht : 0 < t) (hE : E ≤ Real.exp (-(t^2/2))) (hE0 : 0 ≤ E)
        (hDt : 0 < pe [945, 0, 4725, 0, 3150, 0, 630, 0, 45, 0, 1] t)
        (hbig : -(-3628800 : ℝ) ≤ pe [945, 0, 4725, 0, 3150, 0, 630, 0, 45, 0, 1] t ^ 2)
        (hL : L ≤ 0.39894228 * E * pe [0, 2895, 0, 2640, 0, 588, 0, 44, 0, 1] t /
            pe [945, 0, 4725, 0, 3150, 0, 630, 0, 45, 0, 1] t) : L ≤ Q t :=
    le_Q_of (N := [0, 2895, 0, 2640, 0, 588, 0, 44, 0, 1])
        (D := [945, 0, 4725, 0, 3150, 0, 630, 0, 45, 0, 1])
        (R := [945, 0, 1830, 0, 510, 0, 42, 0, 1]) (c := -3628800)
        ht (by norm_num) (by norm_num) (by norm_num) hDt
        (fun x => by simp only [pe]; ring) (fun x => by simp only [pe, pd, padd]; ring)
        (by norm_num) hbig hE hE0 hL

private def S13 : List ℝ :=
    [0, 1, 0, 1/3, 0, 1/15, 0, 1/105, 0, 1/945, 0, 1/10395, 0, 1/135135]

private theorem S13_id (y : ℝ) : pe (pd S13) y - y * pe S13 y = 1 - (1/135135 : ℝ) * y^14 := by
    simp only [S13, pe, pd, padd]; ring

private theorem exp_r0_hi : Real.exp (-(((329463/500000 : ℝ)^2) / 2)) ≤ (8048561310421916 / 10^16 : ℝ) :=
    exp_hi_of (a := 108545868369) (b := 500000000000) (hi := 8048561310421916) (d := 16) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_l1_lo : (8048571917225425 / 10^16 : ℝ) ≤ Real.exp (-(((164731/250000 : ℝ)^2) / 2)) :=
    exp_lo_of (a := 27136302361) (b := 125000000000) (lo := 8048571917225425) (d := 16) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_r1_lo : (1373154465861291 / 10^16 : ℝ) ≤ Real.exp (-(((498181/250000 : ℝ)^2) / 2)) :=
    exp_lo_of (a := 248184308761) (b := 125000000000) (lo := 1373154465861291) (d := 16) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_l2_hi : Real.exp (-(((24909/12500 : ℝ)^2) / 2)) ≤ (1373165411165370 / 10^16 : ℝ) :=
    exp_hi_of (a := 620458281) (b := 312500000) (hi := 1373165411165370) (d := 16) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_l3_hi : Real.exp (-(((1687231/500000 : ℝ)^2) / 2)) ≤ (3367795527787066 / 10^18 : ℝ) :=
    exp_hi_of (a := 2846748447361) (b := 500000000000) (hi := 3367795527787066) (d := 18) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_l4_hi : Real.exp (-(((2416883/500000 : ℝ)^2) / 2)) ≤ (843899888951583 / 10^20 : ℝ) :=
    exp_hi_of (a := 5841323435689) (b := 500000000000) (hi := 843899888951583) (d := 20) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_l5_hi : Real.exp (-(((639441/100000 : ℝ)^2) / 2)) ≤ (1321841992722642 / 10^24 : ℝ) :=
    exp_hi_of (a := 408884792481) (b := 20000000000) (hi := 1321841992722642) (d := 24) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_l6_hi : Real.exp (-(((5039/625 : ℝ)^2) / 2)) ≤ (76724003149160 / 10^28 : ℝ) :=
    exp_hi_of (a := 25391521) (b := 781250) (hi := 76724003149160) (d := 28) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_fifth_lo : (1321694604014873 / 10^24 : ℝ) ≤ Real.exp (-(((7993034298058907/1250000000000000 : ℝ)^2) / 2)) :=
    exp_lo_of (a := 63888597289946044146788042034649) (b := 3125000000000000000000000000000) (lo := 1321694604014873) (d := 24) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_sixth_lo : (63207881958176 / 10^28 : ℝ) ≤ Real.exp (-(((5054/625 : ℝ)^2) / 2)) :=
    exp_lo_of (a := 12771458) (b := 390625) (lo := 63207881958176) (d := 28) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_p1_lo : (69364657345282 / 10^28 : ℝ) ≤ Real.exp (-(((40374487/5000000 : ℝ)^2) / 2)) :=
    exp_lo_of (a := 1630099200513169) (b := 50000000000000) (lo := 69364657345282) (d := 28) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

private theorem exp_p2_hi : Real.exp (-(((40524487/5000000 : ℝ)^2) / 2)) ≤ (54417214980085 / 10^28 : ℝ) :=
    exp_hi_of (a := 1642234046613169) (b := 50000000000000) (hi := 54417214980085) (d := 28) (by decide)
        (by push_cast; norm_num) (by decide +kernel)

/-! ### `coordinates` (`FirstTest r M`): `fifth`, `sixth`, `slope`, `profile` -/

theorem fifth : cutTest r M 4 (Reference.base 4 + 0.00004) 4.39e-6 := by
    refine ⟨fifthWeights, ?_⟩
    have hc : coordinateCap r fifthWeights.c (cutIndex 4) < 2.5225e-11 := fifthCap
    have hr : Real.sqrt (r.c 4) = 54505 := by rw [sqrt_price]; rfl
    have hx : (Reference.base 4 + 0.00004) / 5 = (7993034298058907 / 1250000000000000 : ℝ) := by
        change (31.972097192235628 + 0.00004 : ℝ) / 5 = _
        norm_num
    have hpdf : (1.05455e-10 : ℝ) ≤ sourcePDF (Reference.base 4 + 0.00004) := by
        rw [sourcePDF, source_pdf, ← div_eq_inv_mul, hx, phi_exp]
        have he := exp_fifth_lo
        have hp := phi_zero_gt16
        have h1 : 0.3989422804014326 * (1321694604014873 / 10^24 : ℝ) ≤
                phi 0 * Real.exp (-(((7993034298058907/1250000000000000 : ℝ)^2) / 2)) :=
            mul_le_mul hp.le he (by norm_num) (phi_pos 0).le
        linarith
    rw [hr]
    linarith

theorem sixth : cutTest r M 5 40.432 0.002823 := by
    refine ⟨sixthWeights, ?_⟩
    have hc : coordinateCap r sixthWeights.c (cutIndex 5) < 3.326e-11 := sixthCap
    have hr : Real.sqrt (r.c 5) = 23495000 := by rw [sqrt_price]; rfl
    have hx : (40.432 : ℝ) / 5 = (5054 / 625 : ℝ) := by norm_num
    have hpdf : (5.0432e-16 : ℝ) ≤ sourcePDF 40.432 := by
        rw [sourcePDF, source_pdf, ← div_eq_inv_mul, hx, phi_exp]
        have he := exp_sixth_lo
        have hp := phi_zero_gt16
        have h1 : 0.3989422804014326 * (63207881958176 / 10^28 : ℝ) ≤
                phi 0 * Real.exp (-(((5054/625 : ℝ)^2) / 2)) :=
            mul_le_mul hp.le he (by norm_num) (phi_pos 0).le
        linarith
    rw [hr]
    linarith

private theorem panelMass_antitone {t u : ℝ} (ht : 0 ≤ t) (htu : t ≤ u) :
        panelMass u ≤ panelMass t := by
    have eq (a : ℝ) : panelMass a = ∫ x in (0 : ℝ)..0.15, sourcePDF (a + x) := by
        rw [panelMass, source_real_eq, Measure.restrict_congr_set Ioo_ae_eq_Ioc,
            ← intervalIntegral.integral_of_le (by linarith : a ≤ a + 0.15)]
        change (∫ x in a..(a + 0.15), sourcePDF x) = _
        have h := intervalIntegral.integral_comp_add_left sourcePDF a (a := (0:ℝ)) (b := 0.15)
        simpa only [add_zero] using h.symm
    rw [eq u, eq t]
    refine intervalIntegral.integral_mono_on (by norm_num)
        ((sourcePDF_cont.comp (continuous_const.add continuous_id)).intervalIntegrable _ _)
        ((sourcePDF_cont.comp (continuous_const.add continuous_id)).intervalIntegrable _ _) ?_
    intro x hx
    exact sourcePDF_mono (by linarith [hx.1]) (by linarith)

private theorem panelMass_lower {t : ℝ} (ht : |t - 40.371663097874120| < 0.002823) :
        (7.371e-17 : ℝ) ≤ panelMass t := by
    have hab := abs_lt.mp ht
    have hmono : panelMass 40.374487 ≤ panelMass t :=
        panelMass_antitone (by linarith) (by linarith)
    refine le_trans ?_ hmono
    rw [panelMass, source_Ioo (by norm_num)]
    have q1 : (3.37666e-16 : ℝ) ≤ Q (40.374487 / 5) := by
        rw [show (40.374487 : ℝ) / 5 = 40374487 / 5000000 by norm_num]
        exact cf_lo10 (by norm_num) exp_p1_lo (by norm_num) (by norm_num [pe])
            (by norm_num [pe]) (by norm_num [pe])
    have q2 : Q ((40.374487 + 0.15) / 5) ≤ 2.63951e-16 := by
        rw [show (40.374487 + 0.15 : ℝ) / 5 = 40524487 / 5000000 by norm_num]
        exact cf_up11 (by norm_num) exp_p2_hi (by norm_num [pe]) (by norm_num [pe])
    linarith

private theorem slot6_near {t : ℝ} (ht : |t - 40.371663097874120| < 0.002823) :
        |small.curve 6 t - 44.591626904961479| ≤ 0.000142 := by
    let t0 : ℝ := 40371663097874120 / 10^15
    have ht0 : small.curve 6 t0 = 44.591626904961479 := by
        rw [slot6_eq]
        norm_num [t0, pe]
    have hab := abs_lt.mp ht
    have hdiff : ∀ y ∈ [[t0, t]], HasDerivWithinAt (small.curve 6)
            ((2 / (49 - 40371663097874120 / 10^15)) *
                pe [(1511684751829/12500000000000:ℝ), (1068345391853/125000000000000:ℝ),
                    (21123460383/250000000000000:ℝ), (-2133648691/31250000000000:ℝ),
                    (-3447593/625000000000:ℝ), (6531849/15625000000000:ℝ),
                    (654087/7812500000000:ℝ), (553/19531250000:ℝ), (-16083/781250000000:ℝ),
                    (971/97656250000:ℝ), (-407/122070312500:ℝ), (39/61035156250:ℝ),
                    (-13/244140625000:ℝ)]
                ((2 / (49 - 40371663097874120 / 10^15)) * (y - 40371663097874120 / 10^15)))
            [[t0, t]] y := fun y _ => (slot6_deriv y).hasDerivWithinAt
    have hbound : ∀ y ∈ [[t0, t]], ‖(2 / (49 - 40371663097874120 / 10^15)) *
            pe [(1511684751829/12500000000000:ℝ), (1068345391853/125000000000000:ℝ),
                (21123460383/250000000000000:ℝ), (-2133648691/31250000000000:ℝ),
                (-3447593/625000000000:ℝ), (6531849/15625000000000:ℝ),
                (654087/7812500000000:ℝ), (553/19531250000:ℝ), (-16083/781250000000:ℝ),
                (971/97656250000:ℝ), (-407/122070312500:ℝ), (39/61035156250:ℝ),
                (-13/244140625000:ℝ)]
            ((2 / (49 - 40371663097874120 / 10^15)) * (y - 40371663097874120 / 10^15))‖ ≤ 0.05 := by
        intro y hy
        have h1 : 40371663097874120 / 10^15 - 0.002823 ≤ y := by
            have := hy.1
            rcases le_total t0 t with h | h
            · rw [min_eq_left h] at this; norm_num [t0] at this hab ⊢; linarith
            · rw [min_eq_right h] at this; norm_num [t0] at this hab ⊢; linarith
        have h2 : y ≤ 40371663097874120 / 10^15 + 0.002823 + 0.15 := by
            have := hy.2
            rcases le_total t0 t with h | h
            · rw [max_eq_right h] at this; norm_num [t0] at this hab ⊢; linarith
            · rw [max_eq_left h] at this; norm_num [t0] at this hab ⊢; linarith
        have hs := slot6_slope h1 h2
        rw [Real.norm_eq_abs, abs_le]
        constructor <;> linarith [hs.1, hs.2]
    have hlip := (convex_uIcc t0 t).norm_image_sub_le_of_norm_hasDerivWithin_le
        hdiff hbound left_mem_uIcc right_mem_uIcc
    rw [Real.norm_eq_abs, Real.norm_eq_abs, ht0] at hlip
    have hd : |t - t0| < 0.002823 := by simpa [t0, show (40371663097874120:ℝ)/10^15 = 40.371663097874120 by norm_num] using ht
    linarith

theorem profile : ∃ w : Frozen.Weights M 0, ∀ t : ℝ, |t - 40.371663097874120| < 0.002823 →
        let v := release t (coordinateCap r w.c lastIndex)
        44.57489 < small.curve 6 t - v ∧ small.curve 6 t + v < 44.60836 := by
    refine ⟨profileWeights, fun t ht => ?_⟩
    dsimp only
    have hc : coordinateCap r profileWeights.c lastIndex < 1.0945e-10 := profileCap
    have hm : (7.371e-17 : ℝ) ≤ panelMass t := panelMass_lower ht
    have hsq : (8.585e-9 : ℝ) ≤ Real.sqrt (panelMass t) := by
        rw [Real.le_sqrt (by norm_num) (by linarith)]
        norm_num
        linarith
    have hdiv : coordinateCap r profileWeights.c lastIndex / Real.sqrt (panelMass t) < 0.01275 := by
        have h1 : coordinateCap r profileWeights.c lastIndex / Real.sqrt (panelMass t) <
                1.0945e-10 / Real.sqrt (panelMass t) :=
            div_lt_div_of_pos_right hc (by linarith)
        have h2 : (1.0945e-10 : ℝ) / Real.sqrt (panelMass t) ≤ 1.0945e-10 / 8.585e-9 :=
            div_le_div_of_nonneg_left (by norm_num) (by norm_num) hsq
        linarith [h1, h2, show (1.0945e-10 : ℝ) / 8.585e-9 < 0.01275 by norm_num]
    have hv : release t (coordinateCap r profileWeights.c lastIndex) < 0.01650 := by
        unfold release
        linarith
    have hs := abs_le.mp (slot6_near ht)
    constructor <;> linarith

theorem coordinates_cells : Frozen.FirstTest r M where
    fifth := fifth
    sixth := sixth
    slope := coordinates_slope
    profile := profile

/-! ### `charge` leaf of `first.price` -/

private theorem narrow_cut_bounds {X : Layout 6} (ha : narrow.accepts X) :
        (3.29462 ≤ X.cuts 0 ∧ X.cuts 0 ≤ 3.29463) ∧
        (9.96360 ≤ X.cuts 1 ∧ X.cuts 1 ≤ 9.96362) ∧
        (16.87231 ≤ X.cuts 2 ∧ X.cuts 2 ≤ 16.87232) ∧
        (24.16883 ≤ X.cuts 3 ∧ X.cuts 3 ≤ 24.16885) ∧
        (31.97205 ≤ X.cuts 4 ∧ X.cuts 4 ≤ 31.97214) ∧
        (40.312 ≤ X.cuts 5 ∧ X.cuts 5 ≤ 40.432) := by
    have hi (j : Fin 5) : X.cuts j.castSucc ∈ Icc (innerWindows j).1 (innerWindows j).2 := by
        simpa only [narrow, Fin.snoc_castSucc] using ha.1 j.castSucc
    have h0 : X.cuts 0 ∈ Icc (Reference.base 0 - cutRadius 0) (Reference.base 0 + cutRadius 0) := hi 0
    have h1 : X.cuts 1 ∈ Icc (Reference.base 1 - cutRadius 1) (Reference.base 1 + cutRadius 1) := hi 1
    have h2 : X.cuts 2 ∈ Icc (Reference.base 2 - cutRadius 2) (Reference.base 2 + cutRadius 2) := hi 2
    have h3 : X.cuts 3 ∈ Icc (Reference.base 3 - cutRadius 3) (Reference.base 3 + cutRadius 3) := hi 3
    have h4 : X.cuts 4 ∈ Icc (Reference.base 4 - cutRadius 4) (Reference.base 4 + cutRadius 4) := hi 4
    have h5 : X.cuts 5 ∈ Icc (40.312 : ℝ) 40.432 := by
        simpa only [narrow, Fin.snoc_last] using ha.1 (Fin.last 5)
    have hb0 : Reference.base 0 = 3.294624623518283 ∧ cutRadius 0 = 1e-7 := by
        constructor
        · change (3.294624623518283 : ℝ) = _; rfl
        · rw [cutRadius, if_pos (by decide)]
    have hb1 : Reference.base 1 = 9.963610305449927 ∧ cutRadius 1 = 1e-7 := by
        constructor
        · change (9.963610305449927 : ℝ) = _; rfl
        · rw [cutRadius, if_pos (by decide)]
    have hb2 : Reference.base 2 = 16.872317120805644 ∧ cutRadius 2 = 1e-7 := by
        constructor
        · change (16.872317120805644 : ℝ) = _; rfl
        · rw [cutRadius, if_pos (by decide)]
    have hb3 : Reference.base 3 = 24.168841239096252 ∧ cutRadius 3 = 1e-7 := by
        constructor
        · change (24.168841239096252 : ℝ) = _; rfl
        · rw [cutRadius, if_pos (by decide)]
    have hb4 : Reference.base 4 = 31.972097192235628 ∧ cutRadius 4 = 0.00004 := by
        constructor
        · change (31.972097192235628 : ℝ) = _; rfl
        · rw [cutRadius, if_neg (by decide), if_pos rfl]
    rw [hb0.1, hb0.2] at h0; rw [hb1.1, hb1.2] at h1; rw [hb2.1, hb2.2] at h2
    rw [hb3.1, hb3.2] at h3; rw [hb4.1, hb4.2] at h4
    exact ⟨⟨by linarith [h0.1], by linarith [h0.2]⟩, ⟨by linarith [h1.1], by linarith [h1.2]⟩,
        ⟨by linarith [h2.1], by linarith [h2.2]⟩, ⟨by linarith [h3.1], by linarith [h3.2]⟩,
        ⟨by linarith [h4.1], by linarith [h4.2]⟩, ⟨h5.1, h5.2⟩⟩

private theorem part_mass_le (X : Layout 6) (i : Slot 6) {a b : ℝ}
        (ha : a ≤ start X.cuts i) (hb : stop X.cuts small.R i ≤ b) (hab : a < b) :
        source.real (part X.cuts small.R i) ≤ Q (a / 5) - Q (b / 5) := by
    rw [← source_Ioo hab]
    exact measureReal_mono (Ioo_subset_Ioo ha hb)

private theorem part_mass_le_tail (X : Layout 6) (i : Slot 6) {a : ℝ}
        (ha : a ≤ start X.cuts i) :
        source.real (part X.cuts small.R i) ≤ Q (a / 5) := by
    rw [← source_Ioi]
    exact measureReal_mono (fun x hx => lt_of_le_of_lt ha hx.1)

set_option maxHeartbeats 1200000 in
theorem charge (X : Layout 6) (ha : narrow.accepts X) (_ : valid X.cuts small.R)
        (i : Slot 6) : r.G i * Real.sqrt (source.real (part X.cuts small.R i)) ≤ r.debit i := by
    obtain ⟨c0, c1, c2, c3, c4, c5⟩ := narrow_cut_bounds ha
    have step (j : Slot 6) {g d cap : ℝ} (hg : 0 < g) (hcap : g^2 * cap ≤ d^2) (hd : 0 ≤ d)
            (hm : source.real (part X.cuts small.R j) ≤ cap) :
            g * Real.sqrt (source.real (part X.cuts small.R j)) ≤ d := by
        have hsq : Real.sqrt (source.real (part X.cuts small.R j)) ≤ d / g := by
            rw [Real.sqrt_le_left (div_nonneg hd hg.le), div_pow, le_div_iff₀ (pow_pos hg 2)]
            nlinarith
        exact (mul_le_mul_of_nonneg_left hsq hg.le).trans_eq (mul_div_cancel₀ d hg.ne')
    fin_cases i
    · change (1.31e-15 : ℝ) * Real.sqrt (source.real (part X.cuts small.R 0)) ≤ 660 / 10^18
      refine step 0 (cap := 0.25) (by norm_num) (by norm_num) (by norm_num) ?_
      have hm := part_mass_le X 0 (a := 0) (b := 3.29463) (by simp [start])
          (by change X.cuts 0 ≤ _; exact c0.2) (by norm_num)
      have q0 : Q (0 / 5) = 1 / 2 := by norm_num [Q_zero]
      have q1 : (0.254 : ℝ) ≤ Q (3.29463 / 5) := by
          rw [show (3.29463 : ℝ) / 5 = 329463 / 500000 by norm_num]
          exact le_Q_series (S := S13) (c := 1/135135) (m := 14) (by norm_num) (by norm_num)
              (by simp [S13, pe]) S13_id (by norm_num [S13, pe]) exp_r0_hi (by norm_num [S13, pe])
      linarith
    · change (2.62e-15 : ℝ) * Real.sqrt (source.real (part X.cuts small.R 1)) ≤ 1270 / 10^18
      refine step 1 (cap := 0.2349) (by norm_num) (by norm_num) (by norm_num) ?_
      have hm := part_mass_le X 1 (a := 3.29462) (b := 9.96362)
          (by change _ ≤ X.cuts 0; exact c0.1) (by change X.cuts 1 ≤ _; exact c1.2) (by norm_num)
      have q0 : Q (3.29462 / 5) ≤ 0.2550 := by
          rw [show (3.29462 : ℝ) / 5 = 164731 / 250000 by norm_num]
          exact Q_le_series (S := S13) (c := 1/135135) (m := 14) (by norm_num) (by norm_num)
              (by simp [S13, pe]) S13_id (by norm_num [S13, pe]) exp_l1_lo (by norm_num) (by norm_num [S13, pe])
      have q1 : (0.0231 : ℝ) ≤ Q (9.96362 / 5) := by
          rw [show (9.96362 : ℝ) / 5 = 498181 / 250000 by norm_num]
          exact cf_lo10 (by norm_num) exp_r1_lo (by norm_num) (by norm_num [pe])
              (by norm_num [pe]) (by norm_num [pe])
      linarith
    · change (3.72e-15 : ℝ) * Real.sqrt (source.real (part X.cuts small.R 2)) ≤ 570 / 10^18
      refine step 2 (cap := 0.0234) (by norm_num) (by norm_num) (by norm_num) ?_
      have hm := part_mass_le_tail X 2 (a := 9.96360) (by change _ ≤ X.cuts 1; exact c1.1)
      have q0 : Q (9.96360 / 5) ≤ 0.0234 := by
          rw [show (9.96360 : ℝ) / 5 = 24909 / 12500 by norm_num]
          exact cf_up11 (by norm_num) exp_l2_hi (by norm_num [pe]) (by norm_num [pe])
      linarith
    · change (4.1e-15 : ℝ) * Real.sqrt (source.real (part X.cuts small.R 3)) ≤ 80 / 10^18
      refine step 3 (cap := 0.00038) (by norm_num) (by norm_num) (by norm_num) ?_
      have hm := part_mass_le_tail X 3 (a := 16.87231) (by change _ ≤ X.cuts 2; exact c2.1)
      have q0 : Q (16.87231 / 5) ≤ 0.00038 := by
          rw [show (16.87231 : ℝ) / 5 = 1687231 / 500000 by norm_num]
          exact cf_up11 (by norm_num) exp_l3_hi (by norm_num [pe]) (by norm_num [pe])
      linarith
    · change (5e-15 : ℝ) * Real.sqrt (source.real (part X.cuts small.R 4)) ≤ 5 / 10^18
      refine step 4 (cap := 1e-6) (by norm_num) (by norm_num) (by norm_num) ?_
      have hm := part_mass_le_tail X 4 (a := 24.16883) (by change _ ≤ X.cuts 3; exact c3.1)
      have q0 : Q (24.16883 / 5) ≤ 1e-6 := by
          rw [show (24.16883 : ℝ) / 5 = 2416883 / 500000 by norm_num]
          exact cf_up11 (by norm_num) exp_l4_hi (by norm_num [pe]) (by norm_num [pe])
      linarith
    · change (2.1e-12 : ℝ) * Real.sqrt (source.real (part X.cuts small.R 5)) ≤ 20 / 10^18
      refine step 5 (cap := 9e-11) (by norm_num) (by norm_num) (by norm_num) ?_
      have hm := part_mass_le_tail X 5 (a := 31.97205) (by change _ ≤ X.cuts 4; exact c4.1)
      have q0 : Q (31.97205 / 5) ≤ 9e-11 := by
          rw [show (31.97205 : ℝ) / 5 = 639441 / 100000 by norm_num]
          exact cf_up11 (by norm_num) exp_l5_hi (by norm_num [pe]) (by norm_num [pe])
      linarith
    · change (5.54e-7 : ℝ) * Real.sqrt (source.real (part X.cuts small.R 6)) ≤ 10720 / 10^18
      refine step 6 (cap := 3.744e-16) (by norm_num) (by norm_num) (by norm_num) ?_
      have hm := part_mass_le_tail X 6 (a := 40.312) (by change _ ≤ X.cuts 5; exact c5.1)
      have q0 : Q (40.312 / 5) ≤ 3.744e-16 := by
          rw [show (40.312 : ℝ) / 5 = 5039 / 625 by norm_num]
          exact cf_up11 (by norm_num) exp_l6_hi (by norm_num [pe]) (by norm_num [pe])
      linarith

theorem first_reference : reference13 ≤ small.base := ScalarIntegrals.first_reference

theorem first_width (X : Layout 6) (ha : narrow.accepts X) (hv : valid X.cuts small.R) :
        ∀ i x, x ∈ part X.cuts small.R i → ∀ u, X.box small.R i x u → |u| ≤ 46 :=
    QuickLeaves.first_price_width X ha hv

theorem first_gradient (X : Layout 6) (_ : narrow.accepts X) (_ : valid X.cuts small.R) :
        ∀ i, 0 ≤ r.G i := gradient

theorem first_slopes (X : Layout 6) (_ : narrow.accepts X) (_ : valid X.cuts small.R) :
        ∀ k, 0 < r.c k := slopes

end

end Witsenhausen.Anchor.Discharge.ValueFirstWitness
