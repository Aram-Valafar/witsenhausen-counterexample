import Discharge.EndsGCell
import Discharge.EndsGlue

/-! From the risk of a pair of board curves to the integral enclosed by `totalG`,
for curves given as `CurveR`. Adapted from `EndsGlue`. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory Set

/-- A left curve on the curve `R` at phase offset `t`. -/
structure OnBandG (p : Cal.Curve) (R : CurveR) (t : ℝ) : Prop where
    mirror : p.mirror = true
    lt : p.a < p.b
    a : p.a = R.a t
    b : p.b = R.b t
    coeff : ∀ j : Fin 16, p.coeff j = R.co j t

theorem left_physG (p : Cal.Curve) (R : CurveR) (x0 : ℝ → ℝ) (cX : ℤ) (t : ℝ) (hm : p.mirror = true)
        (hab : p.a < p.b) (hc : ∀ j : Fin 16, p.coeff j = R.co j t) (u : ℝ) :
        p.physical ((p.b - p.a) * (1 / 2) * u + (p.a + p.b) * (1 / 2)) =
            alRG R x0 cX t u + x0 t + F cX := by
    have hu : p.up ((p.b - p.a) * (1 / 2) * u + (p.a + p.b) * (1 / 2)) = u := by
        unfold Cal.Curve.up; field_simp [(sub_pos.mpr hab).ne']; ring
    simp only [Cal.Curve.physical, hm, if_true, hu, alRG]
    rw [← Fin.sum_univ_eq_sum_range (fun m => R.co m t * Reference.mode (-u) m) 16]
    simp [hc]
    ring

theorem m_avg_bandG {p : Cal.Curve} {R : CurveR} {t : ℝ} (hp : OnBandG p R t) (x0 : ℝ → ℝ) (cX : ℤ)
        (rr w : ℝ) {h : ℝ → ℝ} (hh : Continuous h) :
        p.m * Cal.avg (fun s => h (p.signal s) * phi (x0 t + w - p.signal s)) =
            Kc rr * exp (-(w - F cX) ^ 2 / 2) * ∫ u in (-1 : ℝ)..1,
                eRG R x0 cX rr t u * exp ((w - F cX) * alRG R x0 cX t u) *
                    h (alRG R x0 cX t u + x0 t + F cX) := by
    have hphi : Continuous phi := by
        have : phi = fun x => (√(2 * π))⁻¹ * exp (-x ^ 2 / 2) := funext phi_eq
        rw [this]; fun_prop
    rw [m_avg p hp.lt (g := fun x => h x * phi (x0 t + w - x)) (hh.mul (hphi.comp (by fun_prop))),
        ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
    congr 1; funext u
    rw [left_physG p R x0 cX t hp.mirror hp.lt hp.coeff u]
    have := pt_eq ((p.b - p.a) * (1 / 2)) ((p.a + p.b) * (1 / 2)) (x0 t) w (F cX) (alRG R x0 cX t u) rr u
    unfold eRG midRG halfRG
    rw [← hp.a, ← hp.b]
    linear_combination h (alRG R x0 cX t u + x0 t + F cX) * this

theorem den_bandG {p : Cal.Curve} {R : CurveR} {t : ℝ} (hp : OnBandG p R t) (x0 : ℝ → ℝ) (cX : ℤ)
        (rr w : ℝ) : p.m * Cal.den p.signal (x0 t + w) =
            Kc rr * exp (-(w - F cX) ^ 2 / 2) * SX (eRG R x0 cX rr) (alRG R x0 cX) 0 (w - F cX) t := by
    have e := m_avg_bandG hp x0 cX rr w (h := fun _ => 1) continuous_const
    simp only [one_mul, mul_one] at e
    unfold Cal.den
    rw [e]
    unfold SX
    congr 2; funext u; ring

theorem num_bandG {p : Cal.Curve} {R : CurveR} {t : ℝ} (hp : OnBandG p R t) (x0 : ℝ → ℝ) (cX : ℤ)
        (rr w : ℝ) : p.m * Cal.num p.signal (x0 t + w) =
            Kc rr * exp (-(w - F cX) ^ 2 / 2) * (SX (eRG R x0 cX rr) (alRG R x0 cX) 1 (w - F cX) t +
                (x0 t + F cX) * SX (eRG R x0 cX rr) (alRG R x0 cX) 0 (w - F cX) t) := by
    have e := m_avg_bandG hp x0 cX rr w (h := id) continuous_id
    simp only [id] at e
    unfold Cal.num
    rw [e]
    congr 1
    have c1 := eRG_cont R x0 cX rr t
    have c2 := alRG_cont R x0 cX t
    unfold SX
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_add]
    · congr 1; funext u; ring
    · apply Continuous.intervalIntegrable; fun_prop
    · apply Continuous.intervalIntegrable; fun_prop

/-- The ratio of the two band normalizations. -/
noncomputable def kapG (P : Par) (rrA rrB : ℝ) : ℝ := (rrB - rrA) / 50 + ((F P.cA) ^ 2 - (F P.cB) ^ 2) / 2

theorem F_sub (a b : ℤ) : F (a - b) = F a - F b := by rw [sub_eq_add_neg, F_add, F_neg]; ring

/-- The pair of bands `RA` (centre `P.cA`) and `RB` (centre `P.cB`), shifted by `x0`. -/
noncomputable abbrev gG (P : Par) (RA RB : CurveR) (x0 : ℝ → ℝ) (rrA rrB w t : ℝ) : ℝ :=
    gtRG P (eRG RA x0 P.cA rrA) (alRG RA x0 P.cA) (eRG RB x0 P.cB rrB) (alRG RB x0 P.cB)
        (kapG P rrA rrB) w t

theorem fit_coreG (P : Par) (RA RB : CurveR) (x0 : ℝ → ℝ) (t rrA rrB w : ℝ)
        (pa : 0 < SX (eRG RA x0 P.cA rrA) (alRG RA x0 P.cA) 0 (w - F P.cA) t)
        (pb : 0 < SX (eRG RB x0 P.cB rrB) (alRG RB x0 P.cB) 0 (w - F P.cB) t) :
        (Kc rrB * exp (-(w - F P.cB) ^ 2 / 2) * (SX (eRG RB x0 P.cB rrB) (alRG RB x0 P.cB) 1 (w - F P.cB) t +
            (x0 t + F P.cB) * SX (eRG RB x0 P.cB rrB) (alRG RB x0 P.cB) 0 (w - F P.cB) t) +
          Kc rrA * exp (-(w - F P.cA) ^ 2 / 2) * (SX (eRG RA x0 P.cA rrA) (alRG RA x0 P.cA) 1 (w - F P.cA) t +
            (x0 t + F P.cA) * SX (eRG RA x0 P.cA rrA) (alRG RA x0 P.cA) 0 (w - F P.cA) t)) /
        (Kc rrB * exp (-(w - F P.cB) ^ 2 / 2) * SX (eRG RB x0 P.cB rrB) (alRG RB x0 P.cB) 0 (w - F P.cB) t +
          Kc rrA * exp (-(w - F P.cA) ^ 2 / 2) * SX (eRG RA x0 P.cA rrA) (alRG RA x0 P.cA) 0 (w - F P.cA) t) -
            x0 t = gG P RA RB x0 rrA rrB w t := by
    unfold gG gtRG
    refine fit_alg ?_ (by unfold Kc; positivity) pa pb (exp_pos _)
    unfold Kc
    have : exp (rrB / 50) * exp (-(w - F P.cB) ^ 2 / 2) =
            exp (kapG P rrA rrB + F (P.cB - P.cA) * w) * (exp (rrA / 50) * exp (-(w - F P.cA) ^ 2 / 2)) := by
        simp only [← exp_add]; congr 1; unfold kapG; rw [F_sub]; ring
    linear_combination ((√(2 * π * 25))⁻¹ * (√(2 * π))⁻¹) * this

theorem fit_shiftG (P : Par) {pA pB : Cal.Curve} {RA RB : CurveR} {t : ℝ} (hA : OnBandG pA RA t)
        (hB : OnBandG pB RB t) (x0 : ℝ → ℝ) (rrA rrB w : ℝ)
        (pa : 0 < SX (eRG RA x0 P.cA rrA) (alRG RA x0 P.cA) 0 (w - F P.cA) t)
        (pb : 0 < SX (eRG RB x0 P.cB rrB) (alRG RB x0 P.cB) 0 (w - F P.cB) t) :
        Cal.fit pB.m pA.m pB.signal pA.signal (x0 t + w) - x0 t = gG P RA RB x0 rrA rrB w t := by
    unfold Cal.fit
    rw [num_bandG hB x0 P.cB rrB w, num_bandG hA x0 P.cA rrA w, den_bandG hB x0 P.cB rrB w,
        den_bandG hA x0 P.cA rrA w]
    exact fit_coreG P RA RB x0 t rrA rrB w pa pb

/-! ### Positivity -/

theorem eRG_pos (R : CurveR) (x0 : ℝ → ℝ) (cX : ℤ) (rr : ℝ) {t : ℝ} (hh : 0 < halfRG R t) (u : ℝ) :
        0 < eRG R x0 cX rr t u := by
    unfold eRG; exact mul_pos (exp_pos _) (mul_pos (exp_pos _) hh)

theorem abs_int_eRG (R : CurveR) (x0 : ℝ → ℝ) (cX : ℤ) (rr : ℝ) {t : ℝ} (hh : 0 < halfRG R t) :
        ∫ u in (-1 : ℝ)..1, |eRG R x0 cX rr t u| = |∫ u in (-1 : ℝ)..1, eRG R x0 cX rr t u| := by
    have e : (fun u => |eRG R x0 cX rr t u|) = fun u => eRG R x0 cX rr t u :=
        funext fun u => abs_of_pos (eRG_pos R x0 cX rr hh u)
    rw [e, abs_of_nonneg (intervalIntegral.integral_nonneg (by norm_num)
        fun u _ => (eRG_pos R x0 cX rr hh u).le)]

theorem SX0_posG (R : CurveR) (x0 : ℝ → ℝ) (cX : ℤ) (rr : ℝ) {t : ℝ} (hh : 0 < halfRG R t) (ω : ℝ) :
        0 < SX (eRG R x0 cX rr) (alRG R x0 cX) 0 ω t := by
    have c1 := eRG_cont R x0 cX rr t
    have c2 := alRG_cont R x0 cX t
    unfold SX
    apply intervalIntegral.intervalIntegral_pos_of_pos_on
    · apply Continuous.intervalIntegrable; fun_prop
    · intro u _
      simp only [pow_zero, mul_one]
      exact mul_pos (eRG_pos R x0 cX rr hh u) (exp_pos _)
    · norm_num

/-- A lower bound read off a model in the phase alone. -/
theorem lo_of_has {d : Dom} {X : TM} {g : ℝ → ℝ} (h : X.Has d (fun _ t => g t)) (m : ℤ)
        (hok : X.ok = true) {t : ℝ} (ht : |t| ≤ G d.t0) :
        F m - G (rng d (sub X (cst m 0))) ≤ g t := by
    have h1 := has_sub h (has_cst d (m := m) (r := 0) (x := F m) (by simp [G]))
    have h2 := rng_le h1 (by simpa [sub, add, neg, cst] using hok) (v := 0) ⟨by rw [abs_zero]; exact G_nonneg _, ht⟩
    rw [abs_le] at h2
    linarith [h2.1]

/-- The half-width of the curve `R` is positive, as checked on its models. -/
theorem half_pos {T : ℕ} {M : CurveM} {R : CurveR} (hM : M.Sound R) (hc : halfOK T M = true)
        {t : ℝ} (ht : |t| ≤ G T) : 0 < halfRG R t := by
    unfold halfOK at hc
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
    obtain ⟨hok, hlt⟩ := hc
    have hs : (sub (M.b (uDT T)) (M.a (uDT T))).Has (uDT T) (fun _ t => R.b t - R.a t) :=
        has_sub (hM (uDT T)).2.1 (hM (uDT T)).1
    have h := lo_of_has (g := fun t => R.b t - R.a t) hs
        ((sub (M.b (uDT T)) (M.a (uDT T))).c.headD (0, 0)).1 hok ht
    have k : G (rng (uDT T) (sub (sub (M.b (uDT T)) (M.a (uDT T)))
            (cst ((sub (M.b (uDT T)) (M.a (uDT T))).c.headD (0, 0)).1 0))) <
            F ((sub (M.b (uDT T)) (M.a (uDT T))).c.headD (0, 0)).1 := by
        unfold G F
        exact (div_lt_div_iff_of_pos_right Bn_pos).2 (by exact_mod_cast hlt)
    unfold halfRG
    linarith

/-! ### Assembling `GoodG` -/

theorem good_ofG (P : Par) (Bd : Bands) {MA MB : CurveM} {RA RB : CurveR} (hA : MA.Sound RA)
        (hB : MB.Sound RB) (rA rB : ℤ)
        (hnA : bandG P.T MA (x0G P.T MA) P.cA rA = Bd.nA) (hnB : bandG P.T MB (x0G P.T MA) P.cB rB = Bd.nB)
        (haA : amaxG P.T MA (x0G P.T MA) P.cA = Bd.aA) (haB : amaxG P.T MB (x0G P.T MA) P.cB = Bd.aB)
        (hokA : ∀ k < 16, (alCellG P.T MA (x0G P.T MA) P.cA k).ok = true)
        (hokB : ∀ k < 16, (alCellG P.T MB (x0G P.T MA) P.cB k).ok = true)
        (hpA : halfOK P.T MA = true) (hpB : halfOK P.T MB = true)
        (hk1 : F Bd.kLo ≤ kapG P (F (-(rA * rA / Bn))) (F (-(rB * rB / Bn))))
        (hk2 : kapG P (F (-(rA * rA / Bn))) (F (-(rB * rB / Bn))) ≤ F Bd.kHi) :
        GoodG P Bd (eRG RA (x0RG RA) P.cA (F (-(rA * rA / Bn)))) (alRG RA (x0RG RA) P.cA)
            (eRG RB (x0RG RA) P.cB (F (-(rB * rB / Bn)))) (alRG RB (x0RG RA) P.cB)
            (kapG P (F (-(rA * rA / Bn))) (F (-(rB * rB / Bn)))) where
    nA := by rw [← hnA]; exact band_hasG hA (has_x0G hA) P.cA rA
    nB := by rw [← hnB]; exact band_hasG hB (has_x0G hA) P.cB rB
    alA := fun z hz u hu => haA ▸ alRG_le_amax hA (has_x0G hA) P.cA hokA hz hu
    alB := fun z hz u hu => haB ▸ alRG_le_amax hB (has_x0G hA) P.cB hokB hz hu
    absA := fun z hz => abs_int_eRG RA _ P.cA _ (half_pos hA hpA hz)
    absB := fun z hz => abs_int_eRG RB _ P.cB _ (half_pos hB hpB hz)
    cA' := fun z => ⟨alRG_cont RA _ P.cA z, eRG_cont RA _ P.cA _ z⟩
    cB' := fun z => ⟨alRG_cont RB _ P.cB z, eRG_cont RB _ P.cB _ z⟩
    k1 := hk1
    k2 := hk2
    pos := fun z hz ω => ⟨SX0_posG RA _ P.cA _ (half_pos hA hpA hz) ω, SX0_posG RB _ P.cB _ (half_pos hB hpB hz) ω⟩

/-! ### Rows, read through `u ↦ -u` -/

structure OnRowG (p : Cal.Curve) (R : CurveR) (t : ℝ) : Prop where
    mirror : p.mirror = false
    lt : p.a < p.b
    a : p.a = -R.b t
    b : p.b = -R.a t
    coeff : ∀ j : Fin 16, p.coeff j = R.co j t

theorem m_avg_rowG {p : Cal.Curve} {R : CurveR} {t : ℝ} (hp : OnRowG p R t) (x0 : ℝ → ℝ) (cX : ℤ)
        {g : ℝ → ℝ} (hg : Continuous g) :
        p.m * Cal.avg (fun s => g (p.signal s)) = halfRG R t * ∫ u in (-1 : ℝ)..1,
            sourcePDF (halfRG R t * u + midRG R t) * g (-(alRG R x0 cX t u + x0 t + F cX)) := by
    rw [m_avg p hp.lt hg]
    have hh : (p.b - p.a) * (1 / 2) = halfRG R t := by rw [hp.a, hp.b]; unfold halfRG; ring
    have hm : (p.a + p.b) * (1 / 2) = -midRG R t := by rw [hp.a, hp.b]; unfold midRG; ring
    have hlt := hp.lt
    rw [hh, hm]
    congr 1
    have key := intervalIntegral.integral_comp_neg (a := (-1 : ℝ)) (b := 1)
        (fun u => sourcePDF (halfRG R t * u + -midRG R t) * g (p.physical (halfRG R t * u + -midRG R t)))
    simp only [neg_neg] at key
    rw [← key]
    congr 1; funext u
    have hu : p.up (halfRG R t * -u + -midRG R t) = -u := by
        rw [← hh, ← hm]; unfold Cal.Curve.up; field_simp [(sub_pos.mpr hlt).ne']; ring
    rw [show halfRG R t * -u + -midRG R t = -(halfRG R t * u + midRG R t) by ring, src_neg,
        ← show halfRG R t * -u + -midRG R t = -(halfRG R t * u + midRG R t) by ring]
    simp only [Cal.Curve.physical, hp.mirror, Bool.false_eq_true, if_false, hu, alRG]
    rw [← Fin.sum_univ_eq_sum_range (fun m => R.co m t * Reference.mode (-u) m) 16]
    congr 2
    simp [hp.coeff]
    ring

theorem den_rowG {p : Cal.Curve} {R : CurveR} {t : ℝ} (hp : OnRowG p R t) (x0 : ℝ → ℝ) (cX : ℤ)
        (rr w : ℝ) : p.m * Cal.den p.signal (-(x0 t + w)) =
            Kc rr * exp (-(w - F cX) ^ 2 / 2) * SX (eRG R x0 cX rr) (alRG R x0 cX) 0 (w - F cX) t := by
    have hphi : Continuous phi := by
        have : phi = fun x => (√(2 * π))⁻¹ * exp (-x ^ 2 / 2) := funext phi_eq
        rw [this]; fun_prop
    unfold Cal.den SX
    rw [m_avg_rowG hp x0 cX (g := fun x => phi (-(x0 t + w) - x)) (hphi.comp (by fun_prop)),
        ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
    congr 1; funext u
    have := pt_eq (halfRG R t) (midRG R t) (x0 t) w (F cX) (alRG R x0 cX t u) rr u
    rw [show -(x0 t + w) - -(alRG R x0 cX t u + x0 t + F cX) =
        -(x0 t + w - (alRG R x0 cX t u + x0 t + F cX)) by ring, phi_neg']
    unfold eRG
    linear_combination this

theorem num_rowG {p : Cal.Curve} {R : CurveR} {t : ℝ} (hp : OnRowG p R t) (x0 : ℝ → ℝ) (cX : ℤ)
        (rr w : ℝ) : p.m * Cal.num p.signal (-(x0 t + w)) =
            -(Kc rr * exp (-(w - F cX) ^ 2 / 2) * (SX (eRG R x0 cX rr) (alRG R x0 cX) 1 (w - F cX) t +
                (x0 t + F cX) * SX (eRG R x0 cX rr) (alRG R x0 cX) 0 (w - F cX) t)) := by
    have hphi : Continuous phi := by
        have : phi = fun x => (√(2 * π))⁻¹ * exp (-x ^ 2 / 2) := funext phi_eq
        rw [this]; fun_prop
    have c1 := eRG_cont R x0 cX rr t
    have c2 := alRG_cont R x0 cX t
    have comb : SX (eRG R x0 cX rr) (alRG R x0 cX) 1 (w - F cX) t +
            (x0 t + F cX) * SX (eRG R x0 cX rr) (alRG R x0 cX) 0 (w - F cX) t =
            ∫ u in (-1 : ℝ)..1, eRG R x0 cX rr t u * exp ((w - F cX) * alRG R x0 cX t u) *
                (alRG R x0 cX t u + x0 t + F cX) := by
        unfold SX
        rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_add]
        · congr 1; funext u; ring
        · apply Continuous.intervalIntegrable; fun_prop
        · apply Continuous.intervalIntegrable; fun_prop
    unfold Cal.num
    rw [m_avg_rowG hp x0 cX (g := fun x => x * phi (-(x0 t + w) - x))
            (continuous_id.mul (hphi.comp (by fun_prop))),
        comb, ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul,
        ← intervalIntegral.integral_neg]
    congr 1; funext u
    have := pt_eq (halfRG R t) (midRG R t) (x0 t) w (F cX) (alRG R x0 cX t u) rr u
    rw [show -(x0 t + w) - -(alRG R x0 cX t u + x0 t + F cX) =
        -(x0 t + w - (alRG R x0 cX t u + x0 t + F cX)) by ring, phi_neg']
    unfold eRG
    linear_combination (-(alRG R x0 cX t u + x0 t + F cX)) * this

theorem fit_rowG (P : Par) {pA pB : Cal.Curve} {RA RB : CurveR} {t : ℝ} (hA : OnRowG pA RA t)
        (hB : OnRowG pB RB t) (x0 : ℝ → ℝ) (rrA rrB w : ℝ)
        (pa : 0 < SX (eRG RA x0 P.cA rrA) (alRG RA x0 P.cA) 0 (w - F P.cA) t)
        (pb : 0 < SX (eRG RB x0 P.cB rrB) (alRG RB x0 P.cB) 0 (w - F P.cB) t) :
        Cal.fit pB.m pA.m pB.signal pA.signal (-(x0 t + w)) + x0 t = -gG P RA RB x0 rrA rrB w t := by
    unfold Cal.fit
    rw [num_rowG hB x0 P.cB rrB w, num_rowG hA x0 P.cA rrA w, den_rowG hB x0 P.cB rrB w,
        den_rowG hA x0 P.cA rrA w]
    exact neg_fit (fit_coreG P RA RB x0 t rrA rrB w pa pb)

end Witsenhausen.Anchor.Discharge.EndsTM
