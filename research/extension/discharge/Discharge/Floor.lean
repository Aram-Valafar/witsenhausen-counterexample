import Discharge.Ceiling
import Discharge.Series
import Discharge.Alerts

/-! Tools for `ValueCells.excluded.prices.floor`: for every u ∈ [0, 0.66],
`0.9300719080 ≤ (u − 4.84164)²/25 + avg (inFloor u) − 0.001`, with about 1e-3 room
near u = 0.28.

`avg (inFloor u)` is a constant on [−7, 7] plus `∫₀⁷ φ(z)(2a x + x²)` with
a = u − 0.035 and x a scaled logistic of z − u. Its argument is bounded below by
`Y(z) = 8.646 σ(s₀ + 8.731(z − u) − 0.04 max(u − z, 0))` (`low_ge`).
For z ≥ u, Y depends on y = z − u only. On a piece y ∈ [p, q]:
* σ(s₀ + 8.731y) ≥ σ(s₀ + 8.731p)·e^{8.731c(y−p)} for c ≤ σ(−(s₀ + 8.731q)), by
  convexity of exp (`logistic_ratio`);
* φ(y + u) ≥ φ(p + u₁)·e^{(u₁−u)(p+u₀)}·e^{−(y−p)((p+q)/2+u₁)} for u ∈ [u₀, u₁]
  (`phi_slide`).
Their product is an exponential in y, so each piece integral is a closed form in
one `exp` (`floor_piece`). -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set intervalIntegral
open SeventhTest.Window (logistic logistic_mono logistic_pos inLow inFloor avg trunc
    floorSquare gapLog bottomRatio logRatio)

theorem exp_mul_le_affine {α d : ℝ} (h0 : 0 ≤ α) (h1 : α ≤ 1) :
        exp (α * d) ≤ 1 - α + α * exp d := by
    have := convexOn_exp.2 (mem_univ 0) (mem_univ d) (sub_nonneg.mpr h1) h0 (by ring)
    simpa [smul_eq_mul] using this

/-- `σ` grows at least like `exp (c·)` up to `t` when `c ≤ σ(−t)`. -/
theorem logistic_ratio {s t c : ℝ} (hst : s ≤ t) (hc : c ≤ logistic (-t)) :
        logistic s * exp (c * (t - s)) ≤ logistic t := by
    set w := logistic (-t) with hw
    have w0 : 0 ≤ w := (logistic_pos _).le
    have w1 : w ≤ 1 := by
        rw [hw, SeventhTest.Window.logistic, div_le_one (by positivity)]
        linarith [exp_pos (-(-t))]
    have key : logistic t = logistic s * (1 - w + w * exp (t - s)) := by
        simp only [hw, SeventhTest.Window.logistic, neg_neg]
        rw [show t - s = t + -s by ring, exp_add, exp_neg t]
        have := exp_pos t
        have := exp_pos (-s)
        field_simp
        ring
    rw [key]
    refine mul_le_mul_of_nonneg_left ?_ (logistic_pos s).le
    calc exp (c * (t - s)) ≤ exp (w * (t - s)) :=
            exp_le_exp.mpr (mul_le_mul_of_nonneg_right hc (by linarith))
        _ ≤ 1 - w + w * exp (t - s) := exp_mul_le_affine w0 w1

theorem phi_slide {y u p q u0 u1 : ℝ} (hy : y ∈ Icc p q) (hu : u ∈ Icc u0 u1) :
        phi (p+u1) * exp ((u1-u)*(p+u0)) * exp ((y-p)*(-((p+q)/2+u1))) ≤ phi (y+u) := by
    rw [phi_exp (p+u1), phi_exp (y+u), mul_assoc, mul_assoc, ← exp_add, ← exp_add]
    refine mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) (phi_pos 0).le
    obtain ⟨h1, h2⟩ := hy
    obtain ⟨h3, h4⟩ := hu
    nlinarith [mul_nonneg (sub_nonneg.2 h1) (sub_nonneg.2 h2),
        mul_nonneg (sub_nonneg.2 h4) (sub_nonneg.2 h1),
        mul_nonneg (sub_nonneg.2 h4) (sub_nonneg.2 h3), sq_nonneg (u1 - u)]

theorem integral_exp_shift {m p q : ℝ} (hm : m ≠ 0) :
        ∫ y in p..q, exp (m*(y-p)) = (exp (m*(q-p)) - 1)/m := by
    have d : ∀ y, HasDerivAt (fun y => exp (m*(y-p))/m) (exp (m*(y-p))) y := by
        intro y
        have := ((((hasDerivAt_id' y).sub_const p).const_mul m).exp).div_const m
        convert this using 1
        field_simp
    rw [integral_eq_sub_of_hasDerivAt (fun y _ => d y)
        ((by fun_prop : Continuous fun y => exp (m*(y-p))).intervalIntegrable p q)]
    simp only [sub_self, mul_zero, exp_zero]
    ring

theorem le_expm1_div_pos {m D E I : ℝ} (hm : 0 < m) (hE : E ≤ exp (m*D))
        (hI : I*m ≤ E - 1) : I ≤ (exp (m*D) - 1)/m := by
    rw [le_div_iff₀ hm]
    linarith

theorem le_expm1_div_neg {m D E I : ℝ} (hm : m < 0) (hE : exp (m*D) ≤ E)
        (hI : E - 1 ≤ I*m) : I ≤ (exp (m*D) - 1)/m := by
    rw [le_div_iff_of_neg hm]
    linarith

/-- The lower envelope of the scaled logistic inside `inFloor`. -/
noncomputable def floorY (s0 u z : ℝ) : ℝ :=
    8.646 * logistic (s0 + 8.731*(z-u) - 0.04*max (u-z) 0)

noncomputable def floorG (a s0 u z : ℝ) : ℝ := 2*a*floorY s0 u z + floorY s0 u z ^ 2

theorem floorY_pos (s0 u z : ℝ) : 0 < floorY s0 u z := by
    unfold floorY
    have := logistic_pos (s0 + 8.731*(z-u) - 0.04*max (u-z) 0)
    positivity

theorem floorY_continuous (s0 u : ℝ) : Continuous (floorY s0 u) :=
    continuous_const.mul (logistic_continuous.comp (by fun_prop))

theorem floorG_continuous (a s0 u : ℝ) : Continuous (floorG a s0 u) := by
    have := floorY_continuous s0 u
    unfold floorG
    fun_prop

theorem floorG_nonneg {a : ℝ} (ha : 0 ≤ a) (s0 u z : ℝ) : 0 ≤ floorG a s0 u z := by
    have := floorY_pos s0 u z
    unfold floorG
    positivity

theorem floorY_of_le {s0 u y : ℝ} (hy : 0 ≤ y) :
        floorY s0 u (u+y) = 8.646 * logistic (s0 + 8.731*y) := by
    unfold floorY
    rw [show u - (u+y) = -y by ring, max_eq_right (by linarith), show u + y - u = y by ring]
    ring_nf

/-- `inLow` lies above the envelope on [0, 7]. -/
theorem low_ge {s0 u z : ℝ} (hs0 : s0 ≤ bottomRatio - 8.731*(8.731/2)) (hu : u ≤ 0.66)
        (hz : 0 ≤ z) : logistic (s0 + 8.731*(z-u) - 0.04*max (u-z) 0) ≤ inLow u z := by
    unfold inLow
    apply logistic_mono
    set m := max (u-z) 0 with hm
    have m0 : 0 ≤ m := le_max_right _ _
    have m1 : m ≤ 0.66 := max_le (by linarith) (by norm_num)
    have g : -0.04*m ≤ gapLog (0.027*m) := by
        unfold gapLog
        have pos : 0 < 1 - 0.027*m := by nlinarith
        have l := Real.one_sub_inv_le_log_of_pos pos
        have i : (1 - 0.027*m)⁻¹ ≤ 1 + 0.04*m := by
            rw [inv_le_iff_one_le_mul₀ pos]
            nlinarith
        linarith
    linarith

theorem floorY_le {s0 u z : ℝ} (hs0 : s0 ≤ bottomRatio - 8.731*(8.731/2)) (hu : u ≤ 0.66)
        (hz : 0 ≤ z) : floorY s0 u z ≤ (8.697-0.051) * inLow u z := by
    unfold floorY
    have := low_ge hs0 hu hz
    linarith

theorem split_ge {F : ℝ → ℝ} (hF : Continuous F) {a b c X Y : ℝ}
        (h1 : X ≤ ∫ x in a..b, F x) (h2 : Y ≤ ∫ x in b..c, F x) : X + Y ≤ ∫ x in a..c, F x := by
    rw [← integral_add_adjacent_intervals (hF.intervalIntegrable a b) (hF.intervalIntegrable b c)]
    linarith

theorem integral_le_of_sub {F : ℝ → ℝ} (hF : Continuous F) {a b c d : ℝ} (hac : a ≤ c)
        (hdb : d ≤ b) (h0 : ∀ x, 0 ≤ F x) :
        ∫ x in c..d, F x ≤ ∫ x in a..b, F x := by
    rw [← integral_add_adjacent_intervals (hF.intervalIntegrable a c) (hF.intervalIntegrable c b),
        ← integral_add_adjacent_intervals (hF.intervalIntegrable c d) (hF.intervalIntegrable d b)]
    have := intervalIntegral.integral_nonneg (μ := volume) hac (fun x _ => h0 x)
    have := intervalIntegral.integral_nonneg (μ := volume) hdb (fun x _ => h0 x)
    linarith

/-- The integrand of one piece from below by two exponentials in y. -/
theorem floor_pointwise {a u u0 u1 s0 p q l c f y : ℝ}
        (hu : u ∈ Icc u0 u1) (hp : 0 ≤ p) (hy : y ∈ Icc p q) (ha : 0 ≤ a)
        (hl0 : 0 ≤ l) (hl : l ≤ logistic (s0 + 8.731*p))
        (hc : c ≤ logistic (-(s0 + 8.731*q))) (hf : f ≤ phi (p+u1)) :
        exp ((u1-u)*(p+u0)) * (2*a*(8.646*l*f) * exp ((8.731*c - ((p+q)/2+u1))*(y-p)) +
            (8.646*l)^2*f * exp ((2*(8.731*c) - ((p+q)/2+u1))*(y-p)))
            ≤ phi (u+y) * floorG a s0 u (u+y) := by
    have y0 : 0 ≤ y := hp.trans hy.1
    have hY : floorY s0 u (u+y) = 8.646 * logistic (s0 + 8.731*y) := floorY_of_le y0
    have cq : c ≤ logistic (-(s0 + 8.731*y)) :=
        hc.trans (logistic_mono (by nlinarith [hy.2]))
    have r := logistic_ratio (show s0 + 8.731*p ≤ s0 + 8.731*y by nlinarith [hy.1]) cq
    have e1 : 0 ≤ exp (c * (s0 + 8.731*y - (s0 + 8.731*p))) := (exp_pos _).le
    have lY : 8.646 * l * exp (8.731*c*(y-p)) ≤ floorY s0 u (u+y) := by
        rw [hY, show 8.731*c*(y-p) = c * (s0 + 8.731*y - (s0 + 8.731*p)) by ring]
        nlinarith [mul_le_mul_of_nonneg_right hl e1]
    set Y' := 8.646 * l * exp (8.731*c*(y-p)) with hY'
    have Y'0 : 0 ≤ Y' := by positivity
    have g : 2*a*Y' + Y'^2 ≤ floorG a s0 u (u+y) := by
        unfold floorG
        nlinarith [mul_le_mul_of_nonneg_left lY ha]
    have ph := phi_slide (y := y) hy hu
    rw [add_comm y u] at ph
    have ph' : f * exp ((u1-u)*(p+u0)) * exp ((y-p)*(-((p+q)/2+u1))) ≤ phi (u+y) :=
        le_trans (by gcongr) ph
    have gn : 0 ≤ 2*a*Y' + Y'^2 := by positivity
    have E1 : exp (8.731*c*(y-p)) * exp ((y-p)*(-((p+q)/2+u1))) =
            exp ((8.731*c - ((p+q)/2+u1))*(y-p)) := by
        rw [← exp_add]; ring_nf
    have E2 : exp (8.731*c*(y-p))^2 * exp ((y-p)*(-((p+q)/2+u1))) =
            exp ((2*(8.731*c) - ((p+q)/2+u1))*(y-p)) := by
        rw [sq, ← exp_add, ← exp_add]; ring_nf
    rw [← E1, ← E2]
    calc _ = (f * exp ((u1-u)*(p+u0)) * exp ((y-p)*(-((p+q)/2+u1)))) * (2*a*Y' + Y'^2) := by
                rw [hY']; ring
        _ ≤ phi (u+y) * floorG a s0 u (u+y) := mul_le_mul ph' g gn (phi_pos _).le

theorem integral_two_exp {K C1 C2 m1 m2 p q : ℝ} (hm1 : m1 ≠ 0) (hm2 : m2 ≠ 0) :
        ∫ y in p..q, K * (C1 * exp (m1*(y-p)) + C2 * exp (m2*(y-p))) =
            K * (C1 * ((exp (m1*(q-p)) - 1)/m1) + C2 * ((exp (m2*(q-p)) - 1)/m2)) := by
    rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_add
        ((by fun_prop : Continuous fun y => C1 * exp (m1*(y-p))).intervalIntegrable p q)
        ((by fun_prop : Continuous fun y => C2 * exp (m2*(y-p))).intervalIntegrable p q),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        integral_exp_shift hm1, integral_exp_shift hm2]

theorem expm1_div_nonneg {m p q : ℝ} (hm : m ≠ 0) (hpq : p ≤ q) : 0 ≤ (exp (m*(q-p)) - 1)/m := by
    rw [← integral_exp_shift hm]
    exact intervalIntegral.integral_nonneg hpq (fun y _ => (exp_pos _).le)

/-- One piece `[u + p, u + q]` of `∫ φ·floorG`, for u ∈ [u₀, u₁]. -/
theorem floor_piece {a u u0 u1 s0 p q l c f I1 I2 A B : ℝ}
        (hu : u ∈ Icc u0 u1) (hu0 : 0 ≤ u0) (hp : 0 ≤ p) (hpq : p ≤ q) (ha : 0 ≤ a)
        (hl0 : 0 ≤ l) (hl : l ≤ logistic (s0 + 8.731*p))
        (hc : c ≤ logistic (-(s0 + 8.731*q)))
        (hf0 : 0 ≤ f) (hf : f ≤ phi (p+u1))
        (hm1 : 8.731*c - ((p+q)/2+u1) ≠ 0) (hm2 : 2*(8.731*c) - ((p+q)/2+u1) ≠ 0)
        (hI1 : I1 ≤ (exp ((8.731*c - ((p+q)/2+u1))*(q-p)) - 1)/(8.731*c - ((p+q)/2+u1)))
        (hI2 : I2 ≤ (exp ((2*(8.731*c) - ((p+q)/2+u1))*(q-p)) - 1)/(2*(8.731*c) - ((p+q)/2+u1)))
        (hA : A ≤ 8.646*l*f*I1) (hB : B ≤ (8.646*l)^2*f*I2) :
        (1 + (u1-u)*(p+u0)) * (2*a*A + B) ≤
            ∫ z in (u+p)..(u+q), phi z * floorG a s0 u z := by
    rw [← intervalIntegral.integral_comp_add_left (fun z => phi z * floorG a s0 u z) u]
    have Fc : Continuous fun y => phi (u+y) * floorG a s0 u (u+y) :=
        (phi_continuous.comp (by fun_prop)).mul ((floorG_continuous a s0 u).comp (by fun_prop))
    have mono := intervalIntegral.integral_mono_on (μ := volume) hpq
        ((by fun_prop : Continuous fun y => exp ((u1-u)*(p+u0)) * (2*a*(8.646*l*f) *
            exp ((8.731*c - ((p+q)/2+u1))*(y-p)) + (8.646*l)^2*f *
            exp ((2*(8.731*c) - ((p+q)/2+u1))*(y-p)))).intervalIntegrable p q)
        (Fc.intervalIntegrable p q)
        (fun y hy => floor_pointwise hu hp hy ha hl0 hl hc hf)
    rw [integral_two_exp hm1 hm2] at mono
    refine le_trans ?_ mono
    have J1 := expm1_div_nonneg hm1 hpq
    have J2 := expm1_div_nonneg hm2 hpq
    have C1n : 0 ≤ 2*a*(8.646*l*f) := by positivity
    have C2n : 0 ≤ (8.646*l)^2*f := by positivity
    have t1 : 2*a*A ≤ 2*a*(8.646*l*f) * ((exp ((8.731*c - ((p+q)/2+u1))*(q-p)) - 1)/(8.731*c - ((p+q)/2+u1))) :=
        calc 2*a*A ≤ 2*a*(8.646*l*f*I1) := mul_le_mul_of_nonneg_left hA (by positivity)
            _ = 2*a*(8.646*l*f) * I1 := by ring
            _ ≤ _ := mul_le_mul_of_nonneg_left hI1 C1n
    have t2 : B ≤ (8.646*l)^2*f * ((exp ((2*(8.731*c) - ((p+q)/2+u1))*(q-p)) - 1)/(2*(8.731*c) - ((p+q)/2+u1))) :=
        hB.trans (mul_le_mul_of_nonneg_left hI2 C2n)
    have S0 := add_nonneg (mul_nonneg C1n J1) (mul_nonneg C2n J2)
    have x0 : 0 ≤ (u1-u)*(p+u0) := mul_nonneg (sub_nonneg.2 hu.2) (by linarith)
    have Kx : 1 + (u1-u)*(p+u0) ≤ exp ((u1-u)*(p+u0)) := by
        have := add_one_le_exp ((u1-u)*(p+u0))
        linarith
    rcases le_total 0 (2*a*A + B) with h | h
    · exact mul_le_mul Kx (add_le_add t1 t2) h (exp_pos _).le
    · exact le_trans (mul_nonpos_of_nonneg_of_nonpos (by linarith) h) (mul_nonneg (exp_pos _).le S0)

theorem le_logRatio_of {s t a b E T : ℝ} (hst : s < t) (ha : a ≤ survival s)
        (hb : survival t ≤ b) (hE : E ≤ a / b - 1) (hT : exp T ≤ E) : T ≤ logRatio s t := by
    unfold SeventhTest.Window.logRatio
    rw [Real.le_log_iff_exp_le (SeventhTest.Window.logRatio_pos hst)]
    have := survival_pos t
    have : a / b ≤ survival s / survival t :=
        div_le_div₀ (survival_pos s).le ha this hb
    linarith

theorem Q_seven : Q 7 ≤ 1e-11 := by
    have h := Q_le_phi_div (show (0:ℝ) < 7 by norm_num)
    have p := lin_phi_le (t := 7) (E := 2.3e-11) (by exp_bound)
    have : phi 7 / 7 ≤ 1e-11 := by rw [div_le_iff₀ (by norm_num)]; linarith
    linarith

theorem noise_Icc7 : 1 - 2 * Q 7 ≤ noise.real (Icc (-7:ℝ) 7) := by
    have c : (Icc (-7:ℝ) 7)ᶜ ⊆ Iic (-7) ∪ Ioi 7 := by
        intro x hx
        simp only [mem_compl_iff, mem_Icc, not_and_or, not_le] at hx
        rcases hx with h | h
        · exact Or.inl h.le
        · exact Or.inr h
    have m := measureReal_mono (μ := noise) c
    have u := measureReal_union_le (μ := noise) (Iic (-7:ℝ)) (Ioi 7)
    rw [noise_Iic_neg, noise_Ioi] at u
    have := measureReal_compl (μ := noise) (measurableSet_Icc (a := (-7:ℝ)) (b := 7))
    rw [measureReal_univ_eq_one] at this
    linarith

/-- `avg (inFloor u)` from below: a constant `c0` on [−7, 7] plus `∫₀⁷ φ G`. -/
theorem avg_floor_ge {u c0 : ℝ} {G : ℝ → ℝ} (hu : u ≤ 0.66) (hG : Continuous G)
        (hneg : ∀ z ∈ Ico (-7:ℝ) 0, c0 ≤ inFloor u z)
        (hpos : ∀ z ∈ Icc (0:ℝ) 7, c0 + G z ≤ inFloor u z) :
        c0 * noise.real (Icc (-7) 7) + ∫ z in (0:ℝ)..7, phi z * G z ≤ avg (inFloor u) := by
    set H := fun z => (Icc (-7:ℝ) 7).indicator (fun _ => c0) z + (Icc (0:ℝ) 7).indicator G z
        with hH
    have i1 : Integrable (fun z => (Icc (-7:ℝ) 7).indicator (fun _ => c0) z) noise :=
        (integrable_const _).indicator measurableSet_Icc
    have i2 : Integrable (fun z => (Icc (0:ℝ) 7).indicator G z) noise :=
        (hG.continuousOn.integrableOn_compact isCompact_Icc).integrable_indicator measurableSet_Icc
    have le : ∫ z, H z ∂noise ≤ avg (inFloor u) := by
        refine integral_mono (i1.add i2) (SeventhTest.Window.floor_int hu) (fun z => ?_)
        simp only [hH, SeventhTest.Window.trunc]
        by_cases h7 : z ∈ Icc (-7:ℝ) 7
        · rw [if_pos h7, indicator_of_mem h7]
          by_cases h0 : 0 ≤ z
          · rw [indicator_of_mem (show z ∈ Icc (0:ℝ) 7 from ⟨h0, h7.2⟩)]
            exact hpos z ⟨h0, h7.2⟩
          · rw [indicator_of_notMem (fun h => h0 h.1), add_zero]
            exact hneg z ⟨h7.1, not_le.mp h0⟩
        · rw [if_neg h7, indicator_of_notMem h7,
              indicator_of_notMem (fun h => h7 ⟨by linarith [h.1], h.2⟩), add_zero]
    have e : ∫ z, H z ∂noise = c0 * noise.real (Icc (-7) 7) + ∫ z in (0:ℝ)..7, phi z * G z := by
        rw [integral_add i1 i2, MeasureTheory.integral_indicator measurableSet_Icc,
            MeasureTheory.integral_indicator measurableSet_Icc, setIntegral_const, smul_eq_mul,
            mul_comm, intervalIntegral.integral_of_le (by norm_num), ← integral_Icc_eq_integral_Ioc]
        congr 1
        rw [← MeasureTheory.integral_indicator measurableSet_Icc,
            integral_gaussianReal_eq_integral_smul one_ne_zero,
            ← MeasureTheory.integral_indicator measurableSet_Icc]
        congr 1
        funext y
        simp only [indicator, smul_eq_mul]
        split_ifs <;> simp [phi]
    linarith

theorem floor_zero_at (u : ℝ) (z : ℝ) (hz : z < 0) : inFloor u z = max (u-0.035) 0 ^ 2 := by
    unfold inFloor
    rw [if_pos hz]

theorem floor_pos_at (u : ℝ) (z : ℝ) (hz : 0 ≤ z) :
        inFloor u z = floorSquare (u-0.035) ((8.697-0.051) * inLow u z) := by
    unfold inFloor
    rw [if_neg (not_lt.mpr hz)]

/-- For u ≥ 0.035: the constant part is (u − 0.035)² and the rest is `floorG`. -/
theorem avg_floor_main {u s0 : ℝ} (hs0 : s0 ≤ bottomRatio - 8.731*(8.731/2)) (h1 : 0.035 ≤ u)
        (hu : u ≤ 0.66) :
        (u-0.035)^2 * (1 - 2 * Q 7) + ∫ z in (0:ℝ)..7, phi z * floorG (u-0.035) s0 u z
            ≤ avg (inFloor u) := by
    have a0 : 0 ≤ u - 0.035 := by linarith
    refine le_trans ?_ (avg_floor_ge (c0 := (u-0.035)^2) hu (floorG_continuous (u-0.035) s0 u) ?_ ?_)
    · have := mul_le_mul_of_nonneg_left noise_Icc7 (sq_nonneg (u-0.035))
      linarith
    · intro z hz
      rw [floor_zero_at u z hz.2, max_eq_left a0]
    · intro z hz
      rw [floor_pos_at u z hz.1]
      unfold floorSquare floorG
      rw [max_eq_left a0]
      have l := floorY_le (s0 := s0) hs0 hu hz.1
      have := floorY_pos s0 u z
      nlinarith [mul_le_mul_of_nonneg_left l a0]

/-- For u ≤ 0.035: 2ax + x² ≥ x²/2 − 0.0025 since a ≥ −0.035. -/
theorem avg_floor_low {u s0 : ℝ} (hs0 : s0 ≤ bottomRatio - 8.731*(8.731/2)) (h0 : 0 ≤ u)
        (h1 : u ≤ 0.035) :
        (∫ z in (0:ℝ)..7, phi z * floorG 0 s0 u z)/2 - 0.00125 ≤ avg (inFloor u) := by
    have hu : u ≤ 0.66 := by linarith
    have hG : Continuous fun z => floorG 0 s0 u z / 2 - 0.0025 :=
        ((floorG_continuous 0 s0 u).div_const 2).sub continuous_const
    have a := avg_floor_ge (c0 := 0) hu hG (fun z hz => by
            rw [floor_zero_at u z hz.2, max_eq_right (by linarith)]; norm_num)
        (fun z hz => by
            rw [floor_pos_at u z hz.1]
            unfold floorSquare floorG
            rw [max_eq_right (by linarith)]
            have l := floorY_le (s0 := s0) hs0 hu hz.1
            have := floorY_pos s0 u z
            nlinarith [sq_nonneg ((8.697-0.051) * inLow u z - 0.07)])
    have e : ∫ z in (0:ℝ)..7, phi z * (floorG 0 s0 u z / 2 - 0.0025) =
            (∫ z in (0:ℝ)..7, phi z * floorG 0 s0 u z)/2 - 0.0025 * (Q 0 - Q 7) := by
        have i1 : IntervalIntegrable (fun z => phi z * floorG 0 s0 u z) volume 0 7 :=
            (phi_continuous.mul (floorG_continuous 0 s0 u)).intervalIntegrable _ _
        have i2 : IntervalIntegrable phi volume 0 7 := phi_continuous.intervalIntegrable _ _
        rw [← integral_phi (by norm_num), ← intervalIntegral.integral_div,
            ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_sub (i1.div_const 2)
            (i2.const_mul _)]
        congr 1
        funext z
        ring
    rw [e] at a
    have q7 : 0 ≤ Q 7 := by rw [← noise_Ioi]; exact measureReal_nonneg
    rw [Q_zero] at a
    linarith

end Witsenhausen.Anchor.Discharge
