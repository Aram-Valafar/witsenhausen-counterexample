import Discharge.EndsCell
import Discharge.Calibration
import Discharge.Normal
import Discharge.Exp

/-! From the risk of the outer final pair to the integral enclosed by `total`. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Witsenhausen.Anchor Real MeasureTheory Set

theorem m_avg (p : Cal.Curve) (hab : p.a < p.b) {g : ℝ → ℝ} (hg : Continuous g) :
        p.m * Cal.avg (fun t => g (p.signal t)) =
            (p.b - p.a) * (1 / 2) * ∫ u in (-1 : ℝ)..1,
                sourcePDF ((p.b - p.a) * (1 / 2) * u + (p.a + p.b) * (1 / 2)) *
                g (p.physical ((p.b - p.a) * (1 / 2) * u + (p.a + p.b) * (1 / 2))) := by
    have hf : Continuous fun x => g (p.physical x) := hg.comp p.smooth_physical.continuous
    have e := Shape.Q_push hab hf.measurable
    rw [source_integral measurableSet_Ioo, Measure.restrict_congr_set Ioo_ae_eq_Ioc,
        ← intervalIntegral.integral_of_le hab.le] at e
    have hs := intervalIntegral.smul_integral_comp_mul_add (a := -1) (b := 1)
        (fun x => sourcePDF x * g (p.physical x)) ((p.b - p.a) * (1 / 2)) ((p.a + p.b) * (1 / 2))
    rw [show (p.b - p.a) * (1 / 2) * -1 + (p.a + p.b) * (1 / 2) = p.a by ring,
        show (p.b - p.a) * (1 / 2) * 1 + (p.a + p.b) * (1 / 2) = p.b by ring, smul_eq_mul] at hs
    unfold Cal.Curve.m Cal.avg Cal.Curve.signal
    rw [← e, ← hs]

theorem left_phys (p : Cal.Curve) (i : Fin 6) (cX : ℤ) (z : ℝ) (hm : p.mirror = true)
        (hab : p.a < p.b) (hc : ∀ j, p.coeff j = Reference.phasePoly (Reference.curves i j) z) (u : ℝ) :
        p.physical ((p.b - p.a) * (1 / 2) * u + (p.a + p.b) * (1 / 2)) =
            alR i cX z u + x0R z + F cX := by
    have hu : p.up ((p.b - p.a) * (1 / 2) * u + (p.a + p.b) * (1 / 2)) = u := by
        unfold Cal.Curve.up; field_simp [(sub_pos.mpr hab).ne']; ring
    simp only [Cal.Curve.physical, hm, if_true, hu, alR]
    rw [← Fin.sum_univ_eq_sum_range (fun m => cofN i m z * Reference.mode (-u) m) 16]
    simp [cofN, hc]
    ring

noncomputable def Kc (rr : ℝ) : ℝ := (√(2 * π * 25))⁻¹ * (√(2 * π))⁻¹ * exp (rr / 50)

theorem src_eq (x : ℝ) : sourcePDF x = (√(2 * π * 25))⁻¹ * exp (-x ^ 2 / 50) := by
    simp only [sourcePDF, ProbabilityTheory.gaussianPDFReal, sub_zero]
    norm_num

theorem phi_eq (x : ℝ) : phi x = (√(2 * π))⁻¹ * exp (-x ^ 2 / 2) := by
    simp only [phi, ProbabilityTheory.gaussianPDFReal, sub_zero]
    norm_num

theorem pt_eq (h m x0 w c α rr u : ℝ) :
        h * (sourcePDF (h * u + m) * phi (x0 + w - (α + x0 + c))) =
            Kc rr * exp (-(w - c) ^ 2 / 2) * (exp (α * α * (-(1 / 2))) *
                (exp (((m + h * u) * (m + h * u) + rr) * (-(1 / 50))) * h) * exp ((w - c) * α)) := by
    rw [src_eq, phi_eq]
    have key : exp (-(h * u + m) ^ 2 / 50) * exp (-(x0 + w - (α + x0 + c)) ^ 2 / 2) =
            exp (rr / 50) * exp (-(w - c) ^ 2 / 2) * (exp (α * α * (-(1 / 2))) *
                exp (((m + h * u) * (m + h * u) + rr) * (-(1 / 50))) * exp ((w - c) * α)) := by
        simp only [← exp_add]; congr 1; ring
    unfold Kc
    linear_combination (h * (√(2 * π * 25))⁻¹ * (√(2 * π))⁻¹) * key

/-- A left curve on band `i`: its ends and coefficients at phase `z`. -/
structure OnBand (p : Cal.Curve) (i : Fin 6) (z : ℝ) : Prop where
    mirror : p.mirror = true
    lt : p.a < p.b
    a : p.a = aR i z
    b : p.b = aR (i - 1) z
    coeff : ∀ j, p.coeff j = Reference.phasePoly (Reference.curves i j) z

theorem m_avg_band {p : Cal.Curve} {i : Fin 6} {z : ℝ} (hp : OnBand p i z) (cX : ℤ) (rr w : ℝ)
        {h : ℝ → ℝ} (hh : Continuous h) :
        p.m * Cal.avg (fun t => h (p.signal t) * phi (x0R z + w - p.signal t)) =
            Kc rr * exp (-(w - F cX) ^ 2 / 2) * ∫ u in (-1 : ℝ)..1,
                eR i cX rr z u * exp ((w - F cX) * alR i cX z u) * h (alR i cX z u + x0R z + F cX) := by
    have hphi : Continuous phi := by
        have : phi = fun x => (√(2 * π))⁻¹ * exp (-x ^ 2 / 2) := funext phi_eq
        rw [this]; fun_prop
    rw [m_avg p hp.lt (g := fun x => h x * phi (x0R z + w - x)) (hh.mul (hphi.comp (by fun_prop))),
        ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
    congr 1; funext u
    rw [left_phys p i cX z hp.mirror hp.lt hp.coeff u]
    have := pt_eq ((p.b - p.a) * (1 / 2)) ((p.a + p.b) * (1 / 2)) (x0R z) w (F cX) (alR i cX z u) rr u
    unfold eR midR halfR
    rw [← hp.a, ← hp.b]
    linear_combination h (alR i cX z u + x0R z + F cX) * this

theorem den_band {p : Cal.Curve} {i : Fin 6} {z : ℝ} (hp : OnBand p i z) (cX : ℤ) (rr w : ℝ) :
        p.m * Cal.den p.signal (x0R z + w) =
            Kc rr * exp (-(w - F cX) ^ 2 / 2) * SX (eR i cX rr) (alR i cX) 0 (w - F cX) z := by
    have e := m_avg_band hp cX rr w (h := fun _ => 1) continuous_const
    simp only [one_mul, mul_one] at e
    unfold Cal.den
    rw [e]
    unfold SX
    congr 2; funext u; ring

theorem num_band {p : Cal.Curve} {i : Fin 6} {z : ℝ} (hp : OnBand p i z) (cX : ℤ) (rr w : ℝ) :
        p.m * Cal.num p.signal (x0R z + w) =
            Kc rr * exp (-(w - F cX) ^ 2 / 2) * (SX (eR i cX rr) (alR i cX) 1 (w - F cX) z +
                (x0R z + F cX) * SX (eR i cX rr) (alR i cX) 0 (w - F cX) z) := by
    have e := m_avg_band hp cX rr w (h := id) continuous_id
    simp only [id] at e
    unfold Cal.num
    rw [e]
    congr 1
    have c1 := eR_cont i cX rr z
    have c2 := alR_cont i cX z
    unfold SX
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_add]
    · congr 1; funext u; ring
    · apply Continuous.intervalIntegrable; fun_prop
    · apply Continuous.intervalIntegrable; fun_prop

theorem fit_alg {KA KB ρ a0 a1 b0 b1 x0 cA cB : ℝ} (hK : KB = ρ * KA) (hKA : 0 < KA)
        (ha0 : 0 < a0) (hb0 : 0 < b0) (hρ : 0 < ρ) :
        (KB * (b1 + (x0 + cB) * b0) + KA * (a1 + (x0 + cA) * a0)) / (KB * b0 + KA * a0) - x0 =
            (a1 + cA * a0 + ρ * (b1 + cB * b0)) / (a0 + ρ * b0) := by
    subst hK
    have : 0 < a0 + ρ * b0 := by positivity
    have : 0 < ρ * KA * b0 + KA * a0 := by positivity
    field_simp
    ring

/-- The ratio of the two band normalizations. -/
noncomputable def kap (rrA rrB : ℝ) : ℝ := (rrB - rrA) / 50 + ((F cA) ^ 2 - (F cB) ^ 2) / 2

theorem lamI_eq : F lamI = F cB - F cA := by unfold lamI; rw [sub_eq_add_neg, F_add, F_neg]; ring

theorem fit_core (z rrA rrB w : ℝ) (pa : 0 < SX (eR 5 cA rrA) (alR 5 cA) 0 (w - F cA) z)
        (pb : 0 < SX (eR 4 cB rrB) (alR 4 cB) 0 (w - F cB) z) :
        (Kc rrB * exp (-(w - F cB) ^ 2 / 2) * (SX (eR 4 cB rrB) (alR 4 cB) 1 (w - F cB) z +
            (x0R z + F cB) * SX (eR 4 cB rrB) (alR 4 cB) 0 (w - F cB) z) +
          Kc rrA * exp (-(w - F cA) ^ 2 / 2) * (SX (eR 5 cA rrA) (alR 5 cA) 1 (w - F cA) z +
            (x0R z + F cA) * SX (eR 5 cA rrA) (alR 5 cA) 0 (w - F cA) z)) /
        (Kc rrB * exp (-(w - F cB) ^ 2 / 2) * SX (eR 4 cB rrB) (alR 4 cB) 0 (w - F cB) z +
          Kc rrA * exp (-(w - F cA) ^ 2 / 2) * SX (eR 5 cA rrA) (alR 5 cA) 0 (w - F cA) z) - x0R z =
            gtR (eR 5 cA rrA) (alR 5 cA) (eR 4 cB rrB) (alR 4 cB) (kap rrA rrB) w z := by
    unfold gtR
    refine fit_alg ?_ (by unfold Kc; positivity) pa pb (exp_pos _)
    unfold Kc
    have : exp (rrB / 50) * exp (-(w - F cB) ^ 2 / 2) =
            exp (kap rrA rrB + F lamI * w) * (exp (rrA / 50) * exp (-(w - F cA) ^ 2 / 2)) := by
        simp only [← exp_add]; congr 1; unfold kap; rw [lamI_eq]; ring
    linear_combination ((√(2 * π * 25))⁻¹ * (√(2 * π))⁻¹) * this

theorem fit_shift {p4 p5 : Cal.Curve} {z : ℝ} (h5 : OnBand p5 5 z) (h4 : OnBand p4 4 z)
        (rrA rrB w : ℝ) (pa : 0 < SX (eR 5 cA rrA) (alR 5 cA) 0 (w - F cA) z)
        (pb : 0 < SX (eR 4 cB rrB) (alR 4 cB) 0 (w - F cB) z) :
        Cal.fit p4.m p5.m p4.signal p5.signal (x0R z + w) - x0R z =
            gtR (eR 5 cA rrA) (alR 5 cA) (eR 4 cB rrB) (alR 4 cB) (kap rrA rrB) w z := by
    unfold Cal.fit
    rw [num_band h4 cB rrB w, num_band h5 cA rrA w, den_band h4 cB rrB w, den_band h5 cA rrA w]
    exact fit_core z rrA rrB w pa pb

/-! ### Bounds and the window -/

theorem SX_bound {E al : ℝ → ℝ → ℝ} {z : ℝ} (hc : Continuous (al z) ∧ Continuous (E z)) {c M : ℝ}
        (hE : ∀ u ∈ Icc (-1 : ℝ) 1, 0 ≤ E z u) (hM : ∀ u ∈ Icc (-1 : ℝ) 1, |al z u + c| ≤ M)
        (ω : ℝ) : |SX E al 1 ω z + c * SX E al 0 ω z| ≤ M * SX E al 0 ω z := by
    obtain ⟨c2, c1⟩ := hc
    have e : SX E al 1 ω z + c * SX E al 0 ω z =
            ∫ u in (-1 : ℝ)..1, E z u * exp (ω * al z u) * (al z u + c) := by
        unfold SX
        rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_add]
        · congr 1; funext u; ring
        · apply Continuous.intervalIntegrable; fun_prop
        · apply Continuous.intervalIntegrable; fun_prop
    rw [e]
    refine (intervalIntegral.abs_integral_le_integral_abs (by norm_num)).trans ?_
    unfold SX
    rw [← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_mono_on (by norm_num) ?_ ?_ fun u hu => ?_
    · apply Continuous.intervalIntegrable; fun_prop
    · apply Continuous.intervalIntegrable; fun_prop
    · rw [abs_mul, abs_of_nonneg (mul_nonneg (hE u hu) (exp_pos _).le)]
      have := mul_le_mul_of_nonneg_left (hM u hu) (mul_nonneg (hE u hu) (exp_pos (ω * al z u)).le)
      linarith [this]

theorem gtR_bound {EA aA EB aB : ℝ → ℝ → ℝ} {κ w z M : ℝ}
        (hcA : Continuous (aA z) ∧ Continuous (EA z)) (hcB : Continuous (aB z) ∧ Continuous (EB z))
        (hEA : ∀ u ∈ Icc (-1 : ℝ) 1, 0 ≤ EA z u) (hEB : ∀ u ∈ Icc (-1 : ℝ) 1, 0 ≤ EB z u)
        (hMA : ∀ u ∈ Icc (-1 : ℝ) 1, |aA z u + F cA| ≤ M) (hMB : ∀ u ∈ Icc (-1 : ℝ) 1, |aB z u + F cB| ≤ M)
        (pa : 0 < SX EA aA 0 (w - F cA) z) (pb : 0 < SX EB aB 0 (w - F cB) z) :
        |gtR EA aA EB aB κ w z| ≤ M := by
    have bA := SX_bound hcA hEA hMA (w - F cA)
    have bB := SX_bound hcB hEB hMB (w - F cB)
    set ρ := exp (κ + F lamI * w)
    have hρ : 0 < ρ := exp_pos _
    have hden : 0 < SX EA aA 0 (w - F cA) z + ρ * SX EB aB 0 (w - F cB) z := add_pos pa (mul_pos hρ pb)
    unfold gtR
    rw [abs_div, abs_of_pos hden, div_le_iff₀ hden]
    have := abs_add_le (SX EA aA 1 (w - F cA) z + F cA * SX EA aA 0 (w - F cA) z)
        (ρ * (SX EB aB 1 (w - F cB) z + F cB * SX EB aB 0 (w - F cB) z))
    rw [abs_mul, abs_of_pos hρ] at this
    have := mul_le_mul_of_nonneg_left bB hρ.le
    linarith

theorem risk_int {g : ℝ → ℝ} {a : ℝ} {f : ℝ → ℝ} (h : ∀ y, g (a + y) - a = f y) :
        risk g a = ∫ y, f y ^ 2 * phi y := by
    unfold risk
    simp_rw [h]
    rw [ProbabilityTheory.integral_gaussianReal_eq_integral_smul one_ne_zero]
    congr 1; funext y
    rw [smul_eq_mul, mul_comm]; rfl

theorem Q7 : Q 7 ≤ 1.4e-12 :=
    Q_le_of (N := [1]) (D := [0, 1]) (R := []) (c := 1) (E := 2.3e-11) (by norm_num) (by norm_num)
        (by norm_num) (by norm_num) (by norm_num [pe]) (fun x => by simp only [pe]; ring)
        (fun x => by simp only [pe, pd, padd]; ring) (by norm_num) (by exp_bound) (by norm_num [pe])

theorem window {f : ℝ → ℝ} (hf : Continuous f) {M : ℝ} (h0 : ∀ y, 0 ≤ f y)
        (hM : ∀ y, f y ≤ M * phi y) : |(∫ y, f y) - ∫ y in (-7 : ℝ)..7, f y| ≤ 2 * M * (14 / 10 ^ 13) := by
    have hpi : Integrable phi := ProbabilityTheory.integrable_gaussianPDFReal 0 1
    have hfi : Integrable f := Integrable.mono' (hpi.const_mul M) hf.aestronglyMeasurable
        (ae_of_all _ fun y => by rw [Real.norm_eq_abs, abs_of_nonneg (h0 y)]; exact hM y)
    have e1 : (∫ x in Iic 7, f x) + ∫ x in Ioi 7, f x = ∫ x, f x := by
        rw [← compl_Iic]; exact integral_add_compl measurableSet_Iic hfi
    have e2 : (∫ x in Iic 7, f x) - ∫ x in Iic (-7), f x = ∫ x in (-7 : ℝ)..7, f x :=
        intervalIntegral.integral_Iic_sub_Iic hfi.integrableOn hfi.integrableOn
    have t1 : 0 ≤ ∫ y in Iic (-7), f y := setIntegral_nonneg measurableSet_Iic fun y _ => h0 y
    have t2 : 0 ≤ ∫ y in Ioi 7, f y := setIntegral_nonneg measurableSet_Ioi fun y _ => h0 y
    have u1 : ∫ y in Iic (-7), f y ≤ M * Q 7 := by
        calc ∫ y in Iic (-7), f y ≤ ∫ y in Iic (-7), M * phi y :=
                setIntegral_mono hfi.integrableOn (hpi.const_mul M).integrableOn hM
            _ = M * Q 7 := by rw [integral_const_mul, ← noise_real_eq, noise_Iic_neg]
    have u2 : ∫ y in Ioi 7, f y ≤ M * Q 7 := by
        calc ∫ y in Ioi 7, f y ≤ ∫ y in Ioi 7, M * phi y :=
                setIntegral_mono hfi.integrableOn (hpi.const_mul M).integrableOn hM
            _ = M * Q 7 := by rw [integral_const_mul, ← noise_real_eq, noise_Ioi]
    have hM0 : 0 ≤ M := by
        have := (h0 0).trans (hM 0)
        have p := phi_pos 0
        by_contra hn; push_neg at hn; nlinarith
    have q : M * Q 7 ≤ M * (14 / 10 ^ 13) := mul_le_mul_of_nonneg_left (Q7.trans (by norm_num)) hM0
    have k1 : (∫ y, f y) - ∫ y in (-7 : ℝ)..7, f y = (∫ y in Iic (-7), f y) + ∫ y in Ioi 7, f y := by
        linarith
    rw [k1, abs_of_nonneg (by linarith)]
    linarith

/-! ### The concrete pair: the left curves `5` and `4` of the final frame -/

theorem cut_gap {z : ℝ} (hz : |z| ≤ 1) (i : Fin 6) (hi : i ≠ 0) :
        5.6 ≤ Reference.cut i z - Reference.cut (i - 1) z := by
    have ht : |200 * (-z / 200)| ≤ 1 := by
        rw [show 200 * (-z / 200) = -z by ring, abs_neg]; exact hz
    have L := Calibration.length (Calibration.near_frame true ht) true i
    have e (j : Fin 6) : (Calibration.frame true (-z / 200)).edge true j = Reference.cut j z := by
        show Reference.cut j (200 * Cal.outward (-z / 200) true) = _
        rw [Cal.outward, if_pos rfl]; congr 1; ring
    simp only [Calibration.previous, hi, if_false, e] at L
    exact L

theorem halfR_ge {z : ℝ} (hz : |z| ≤ 1) (i : Fin 6) (hi : i ≠ 0) : 2.8 ≤ halfR i z := by
    have := cut_gap hz i hi
    unfold halfR aR; unfold Reference.cut at this; linarith

theorem eR_pos (i : Fin 6) (cX : ℤ) (rr : ℝ) {z : ℝ} (hh : 0 < halfR i z) (u : ℝ) :
        0 < eR i cX rr z u := by
    unfold eR; exact mul_pos (exp_pos _) (mul_pos (exp_pos _) hh)

theorem abs_int_eR (i : Fin 6) (cX : ℤ) (rr : ℝ) {z : ℝ} (hh : 0 < halfR i z) :
        ∫ u in (-1 : ℝ)..1, |eR i cX rr z u| = |∫ u in (-1 : ℝ)..1, eR i cX rr z u| := by
    have e : (fun u => |eR i cX rr z u|) = fun u => eR i cX rr z u :=
        funext fun u => abs_of_pos (eR_pos i cX rr hh u)
    rw [e, abs_of_nonneg (intervalIntegral.integral_nonneg (by norm_num)
        fun u _ => (eR_pos i cX rr hh u).le)]

theorem SX0_pos (i : Fin 6) (cX : ℤ) (rr : ℝ) {z : ℝ} (hh : 0 < halfR i z) (ω : ℝ) :
        0 < SX (eR i cX rr) (alR i cX) 0 ω z := by
    have c1 := eR_cont i cX rr z
    have c2 := alR_cont i cX z
    unfold SX
    apply intervalIntegral.intervalIntegral_pos_of_pos_on
    · apply Continuous.intervalIntegrable; fun_prop
    · intro u _
      simp only [pow_zero, mul_one]
      exact mul_pos (eR_pos i cX rr hh u) (exp_pos _)
    · norm_num

noncomputable def rrA : ℝ := F (-(36 * Bn * (36 * Bn) / Bn))
noncomputable def rrB : ℝ := F (-(28 * Bn * (28 * Bn) / Bn))

theorem kap_mem : F (-431129001455906471070) ≤ kap rrA rrB ∧ kap rrA rrB ≤ F (-431129001455906471069) := by
    unfold kap rrA rrB F
    norm_num [Bn, cA, cB]

theorem GZ0_le : G Z0 ≤ 1 := by unfold G Z0; norm_num [Bn]

theorem good_of (Bd : Bands) (hA : band 5 cA (36 * Bn) = Bd.nA) (hB : band 4 cB (28 * Bn) = Bd.nB)
        (haA : amax 5 cA = Bd.aA) (haB : amax 4 cB = Bd.aB)
        (hokA : ∀ k < 16, (alCell 5 cA x0T k).ok = true) (hokB : ∀ k < 16, (alCell 4 cB x0T k).ok = true)
        (hk1 : F Bd.kLo ≤ kap rrA rrB) (hk2 : kap rrA rrB ≤ F Bd.kHi) :
        Good Bd (eR 5 cA rrA) (alR 5 cA) (eR 4 cB rrB) (alR 4 cB) (kap rrA rrB) where
    nA := by rw [← hA]; exact band_has 5 cA (36 * Bn)
    nB := by rw [← hB]; exact band_has 4 cB (28 * Bn)
    alA := fun z hz u hu => haA ▸ alR_le_amax 5 cA hokA hz hu
    alB := fun z hz u hu => haB ▸ alR_le_amax 4 cB hokB hz hu
    absA := fun z hz => abs_int_eR 5 cA rrA (by linarith [halfR_ge (hz.trans GZ0_le) 5 (by decide)])
    absB := fun z hz => abs_int_eR 4 cB rrB (by linarith [halfR_ge (hz.trans GZ0_le) 4 (by decide)])
    cA' := fun z => ⟨alR_cont 5 cA z, eR_cont 5 cA rrA z⟩
    cB' := fun z => ⟨alR_cont 4 cB z, eR_cont 4 cB rrB z⟩
    k1 := hk1
    k2 := hk2
    pos := fun z hz ω =>
        ⟨SX0_pos 5 cA rrA (by linarith [halfR_ge (hz.trans GZ0_le) 5 (by decide)]) ω,
         SX0_pos 4 cB rrB (by linarith [halfR_ge (hz.trans GZ0_le) 4 (by decide)]) ω⟩

/-! ### The positive side: rows of the final frame, read through `u ↦ -u` -/

structure OnRow (p : Cal.Curve) (i : Fin 6) (z : ℝ) : Prop where
    mirror : p.mirror = false
    lt : p.a < p.b
    a : p.a = -aR (i - 1) z
    b : p.b = -aR i z
    coeff : ∀ j, p.coeff j = Reference.phasePoly (Reference.curves i j) z

theorem src_neg (x : ℝ) : sourcePDF (-x) = sourcePDF x := by rw [src_eq, src_eq, neg_sq]

theorem phi_neg' (x : ℝ) : phi (-x) = phi x := by rw [phi_eq, phi_eq, neg_sq]

theorem m_avg_row {p : Cal.Curve} {i : Fin 6} {z : ℝ} (hp : OnRow p i z) (cX : ℤ) {g : ℝ → ℝ}
        (hg : Continuous g) :
        p.m * Cal.avg (fun t => g (p.signal t)) = halfR i z * ∫ u in (-1 : ℝ)..1,
            sourcePDF (halfR i z * u + midR i z) * g (-(alR i cX z u + x0R z + F cX)) := by
    rw [m_avg p hp.lt hg]
    have hh : (p.b - p.a) * (1 / 2) = halfR i z := by rw [hp.a, hp.b]; unfold halfR; ring
    have hm : (p.a + p.b) * (1 / 2) = -midR i z := by rw [hp.a, hp.b]; unfold midR; ring
    have hlt := hp.lt
    rw [hh, hm]
    congr 1
    have key := intervalIntegral.integral_comp_neg (a := (-1 : ℝ)) (b := 1)
        (fun u => sourcePDF (halfR i z * u + -midR i z) * g (p.physical (halfR i z * u + -midR i z)))
    simp only [neg_neg] at key
    rw [← key]
    congr 1; funext u
    have hu : p.up (halfR i z * -u + -midR i z) = -u := by
        rw [← hh, ← hm]; unfold Cal.Curve.up; field_simp [(sub_pos.mpr hlt).ne']; ring
    rw [show halfR i z * -u + -midR i z = -(halfR i z * u + midR i z) by ring, src_neg,
        ← show halfR i z * -u + -midR i z = -(halfR i z * u + midR i z) by ring]
    simp only [Cal.Curve.physical, hp.mirror, Bool.false_eq_true, if_false, hu, alR]
    rw [← Fin.sum_univ_eq_sum_range (fun m => cofN i m z * Reference.mode (-u) m) 16]
    congr 2
    simp [cofN, hp.coeff]
    ring

theorem den_row {p : Cal.Curve} {i : Fin 6} {z : ℝ} (hp : OnRow p i z) (cX : ℤ) (rr w : ℝ) :
        p.m * Cal.den p.signal (-(x0R z + w)) =
            Kc rr * exp (-(w - F cX) ^ 2 / 2) * SX (eR i cX rr) (alR i cX) 0 (w - F cX) z := by
    have hphi : Continuous phi := by
        have : phi = fun x => (√(2 * π))⁻¹ * exp (-x ^ 2 / 2) := funext phi_eq
        rw [this]; fun_prop
    unfold Cal.den SX
    rw [m_avg_row hp cX (g := fun x => phi (-(x0R z + w) - x)) (hphi.comp (by fun_prop)),
        ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
    congr 1; funext u
    have := pt_eq (halfR i z) (midR i z) (x0R z) w (F cX) (alR i cX z u) rr u
    rw [show -(x0R z + w) - -(alR i cX z u + x0R z + F cX) =
        -(x0R z + w - (alR i cX z u + x0R z + F cX)) by ring, phi_neg']
    unfold eR
    linear_combination this

theorem num_row {p : Cal.Curve} {i : Fin 6} {z : ℝ} (hp : OnRow p i z) (cX : ℤ) (rr w : ℝ) :
        p.m * Cal.num p.signal (-(x0R z + w)) =
            -(Kc rr * exp (-(w - F cX) ^ 2 / 2) * (SX (eR i cX rr) (alR i cX) 1 (w - F cX) z +
                (x0R z + F cX) * SX (eR i cX rr) (alR i cX) 0 (w - F cX) z)) := by
    have hphi : Continuous phi := by
        have : phi = fun x => (√(2 * π))⁻¹ * exp (-x ^ 2 / 2) := funext phi_eq
        rw [this]; fun_prop
    have c1 := eR_cont i cX rr z
    have c2 := alR_cont i cX z
    have comb : SX (eR i cX rr) (alR i cX) 1 (w - F cX) z +
            (x0R z + F cX) * SX (eR i cX rr) (alR i cX) 0 (w - F cX) z =
            ∫ u in (-1 : ℝ)..1, eR i cX rr z u * exp ((w - F cX) * alR i cX z u) *
                (alR i cX z u + x0R z + F cX) := by
        unfold SX
        rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_add]
        · congr 1; funext u; ring
        · apply Continuous.intervalIntegrable; fun_prop
        · apply Continuous.intervalIntegrable; fun_prop
    unfold Cal.num
    rw [m_avg_row hp cX (g := fun x => x * phi (-(x0R z + w) - x)) (continuous_id.mul (hphi.comp (by fun_prop))),
        comb, ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul,
        ← intervalIntegral.integral_neg]
    congr 1; funext u
    have := pt_eq (halfR i z) (midR i z) (x0R z) w (F cX) (alR i cX z u) rr u
    rw [show -(x0R z + w) - -(alR i cX z u + x0R z + F cX) =
        -(x0R z + w - (alR i cX z u + x0R z + F cX)) by ring, phi_neg']
    unfold eR
    linear_combination (-(alR i cX z u + x0R z + F cX)) * this

theorem neg_fit {KA KB X Y D x g : ℝ} (h : (KB * X + KA * Y) / D - x = g) :
        (-(KB * X) + -(KA * Y)) / D + x = -g := by rw [← h]; ring

theorem fit_row {p4 p5 : Cal.Curve} {z : ℝ} (h5 : OnRow p5 5 z) (h4 : OnRow p4 4 z)
        (rrA rrB w : ℝ) (pa : 0 < SX (eR 5 cA rrA) (alR 5 cA) 0 (w - F cA) z)
        (pb : 0 < SX (eR 4 cB rrB) (alR 4 cB) 0 (w - F cB) z) :
        Cal.fit p4.m p5.m p4.signal p5.signal (-(x0R z + w)) + x0R z =
            -gtR (eR 5 cA rrA) (alR 5 cA) (eR 4 cB rrB) (alR 4 cB) (kap rrA rrB) w z := by
    unfold Cal.fit
    rw [num_row h4 cB rrB w, num_row h5 cA rrA w, den_row h4 cB rrB w, den_row h5 cA rrA w]
    exact neg_fit (fit_core z rrA rrB w pa pb)

theorem risk_int_neg {g : ℝ → ℝ} {a : ℝ} {f : ℝ → ℝ} (h : ∀ y, g (a + y) - a = -f (-y)) :
        risk g a = ∫ y, f y ^ 2 * phi y := by
    unfold risk
    simp_rw [h]
    rw [ProbabilityTheory.integral_gaussianReal_eq_integral_smul one_ne_zero,
        ← integral_neg_eq_self (fun y => f y ^ 2 * phi y)]
    congr 1; funext y
    rw [smul_eq_mul, neg_sq, phi_neg', mul_comm]; rfl

end Witsenhausen.Anchor.Discharge.EndsTM
