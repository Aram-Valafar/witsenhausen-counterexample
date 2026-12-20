import AnchorStageH
import Discharge.Normal
import Discharge.Exp
import Discharge.Jump

/-! Tools for `ValueCells.excluded.prices.ceiling`, an integral of
`(u + C σ(θ + κz))²` against `φ` with slack 1.8e-4.

On each piece `[a, b] ⊆ [0, 7]` the integrand increases and `φ` decreases, so
by Chebyshev's inequality the piece is at most its Gaussian mass `Q a - Q b`
times the plain average of the integrand. That average is exact: the
antiderivative is `u²z + ((2uC + C²)/κ) softplus(θ + κz) - (C²/κ) σ(θ + κz)`. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set intervalIntegral
open SeventhTest.Window (logistic logistic_mono logistic_pos)

/-- Chebyshev on one piece: an increasing `F` against a decreasing weight `w` is at
most `A ∫ w` for any `A` above the average of `F`. -/
theorem cheb_piece {F w : ℝ → ℝ} {a b A : ℝ} (hab : a ≤ b) (Fc : Continuous F)
        (wc : Continuous w) (Fm : Monotone F) (wm : AntitoneOn w (Icc a b))
        (w0 : ∀ x, 0 ≤ w x) (hA : ∫ x in a..b, F x ≤ A * (b - a)) :
        ∫ x in a..b, w x * F x ≤ A * ∫ x in a..b, w x := by
    rcases eq_or_lt_of_le hab with rfl | hlt
    · simp
    have Fa : F a ≤ A := by
        have h := intervalIntegral.integral_mono_on (μ := volume) hab
            (continuous_const.intervalIntegrable a b) (Fc.intervalIntegrable a b)
            (fun x hx => Fm hx.1)
        simp only [intervalIntegral.integral_const, smul_eq_mul] at h
        nlinarith [sub_pos.mpr hlt]
    obtain ⟨p, hp, Fp, hgt⟩ : ∃ p ∈ Icc a b, F p ≤ A ∧ ∀ x ∈ Icc a b, p < x → A ≤ F x := by
        by_cases hb : F b ≤ A
        · exact ⟨b, ⟨hab, le_rfl⟩, hb, fun x hx hpx => absurd hx.2 (not_le.mpr hpx)⟩
        · obtain ⟨p, hp, e⟩ := intermediate_value_Icc hab Fc.continuousOn ⟨Fa, (not_le.mp hb).le⟩
          exact ⟨p, hp, e.le, fun x _ hpx => e ▸ Fm hpx.le⟩
    have pt : ∀ x ∈ Icc a b, w x * F x ≤ A * w x + w p * (F x - A) := by
        intro x hx
        rcases le_or_gt x p with h | h
        · have h1 : F x ≤ A := (Fm h).trans Fp
          have h2 : w p ≤ w x := wm hx hp h
          nlinarith
        · have h1 : A ≤ F x := hgt x hx h
          have h2 : w x ≤ w p := wm hp hx h.le
          nlinarith
    have i1 : ∫ x in a..b, w x * F x ≤ ∫ x in a..b, (A * w x + w p * (F x - A)) :=
        intervalIntegral.integral_mono_on hab ((wc.mul Fc).intervalIntegrable a b)
            (((continuous_const.mul wc).add (continuous_const.mul
                (Fc.sub continuous_const))).intervalIntegrable a b) pt
    rw [intervalIntegral.integral_add ((continuous_const.mul wc).intervalIntegrable a b)
            ((continuous_const.mul (Fc.sub continuous_const)).intervalIntegrable a b),
        intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub (Fc.intervalIntegrable a b) _root_.intervalIntegrable_const,
        intervalIntegral.integral_const, smul_eq_mul] at i1
    have : w p * ((∫ x in a..b, F x) - (b - a) * A) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos (w0 p) (by linarith)
    linarith

theorem integral_phi {a b : ℝ} (h : a ≤ b) : ∫ x in a..b, phi x = Q a - Q b := by
    have u := measureReal_union (μ := noise)
        (disjoint_left.mpr fun _ hx hx' => absurd hx.2 (not_le.mpr hx')) measurableSet_Ioi
        (s₁ := Ioc a b) (s₂ := Ioi b)
    rw [Ioc_union_Ioi_eq_Ioi h, noise_Ioi, noise_Ioi, noise_real_eq] at u
    rw [intervalIntegral.integral_of_le h]
    linarith

theorem phi_antitoneOn {a b : ℝ} (h0 : 0 ≤ a) : AntitoneOn phi (Icc a b) := by
    intro x hx y hy hxy
    rw [phi_exp x, phi_exp y]
    refine mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) (phi_pos 0).le
    have := hx.1
    nlinarith

theorem logistic_continuous : Continuous logistic :=
    continuous_const.div (by fun_prop) fun x => by positivity

noncomputable def softplus (x : ℝ) := Real.log (1 + Real.exp x)

theorem ceil_deriv (u C κ θ z : ℝ) (hκ : κ ≠ 0) :
        HasDerivAt (fun z => u^2*z + (2*u*C + C^2)/κ * softplus (θ + κ*z)
            - C^2/κ * logistic (θ + κ*z)) ((u + C * logistic (θ + κ*z))^2) z := by
    have hx : HasDerivAt (fun z => θ + κ*z) κ z := by
        simpa using ((hasDerivAt_id' z).const_mul κ).const_add θ
    have e1 : HasDerivAt (fun z => softplus (θ + κ*z))
            (exp (θ + κ*z) * κ / (1 + exp (θ + κ*z))) z :=
        (hx.exp.const_add 1).log (by positivity)
    have e2 : HasDerivAt (fun z => logistic (θ + κ*z))
            (-(exp (-(θ + κ*z)) * -κ) / (1 + exp (-(θ + κ*z)))^2) z := by
        have := (hx.neg.exp.const_add 1).inv (by positivity)
        simpa [logistic, one_div] using this
    refine ((((hasDerivAt_id' z).const_mul (u^2)).add (e1.const_mul ((2*u*C + C^2)/κ))).sub
        (e2.const_mul (C^2/κ))).congr_deriv ?_
    simp only [logistic, exp_neg]
    have E0 := exp_pos (θ + κ*z)
    field_simp
    ring

theorem ceil_mono {u C κ θ : ℝ} (hu : 0 ≤ u) (hC : 0 ≤ C) (hκ : 0 ≤ κ) :
        Monotone fun z => (u + C * logistic (θ + κ*z))^2 := by
    intro x y h
    have l := logistic_mono (show θ + κ*x ≤ θ + κ*y by nlinarith)
    have p := logistic_pos (θ + κ*x)
    exact pow_le_pow_left₀ (by positivity) (by nlinarith) 2

/-- One piece of the ceiling integral. -/
theorem ceil_piece {u C κ θ a b A sa sb la lb : ℝ} (hu : 0 ≤ u) (hC : 0 ≤ C) (hκ : 0 < κ)
        (h0 : 0 ≤ a) (hab : a ≤ b)
        (hsa : sa ≤ softplus (θ + κ*a)) (hsb : softplus (θ + κ*b) ≤ sb)
        (hla : logistic (θ + κ*a) ≤ la) (hlb : lb ≤ logistic (θ + κ*b))
        (hA : u^2*(b-a) + (2*u*C + C^2)/κ * (sb - sa) - C^2/κ * (lb - la) ≤ A*(b-a)) :
        ∫ z in a..b, phi z * (u + C * logistic (θ + κ*z))^2 ≤ A * (Q a - Q b) := by
    have Fc : Continuous fun z => (u + C * logistic (θ + κ*z))^2 :=
        (continuous_const.add (continuous_const.mul
            (logistic_continuous.comp (by fun_prop)))).pow 2
    rw [← integral_phi hab]
    refine cheb_piece hab Fc phi_continuous (ceil_mono hu hC hκ.le)
        (phi_antitoneOn h0) (fun x => (phi_pos x).le) ?_
    rw [integral_eq_sub_of_hasDerivAt (fun z _ => ceil_deriv u C κ θ z hκ.ne')
        (Fc.intervalIntegrable a b)]
    have k1 : 0 ≤ (2*u*C + C^2)/κ := by positivity
    have k2 : 0 ≤ C^2/κ := by positivity
    have := mul_le_mul_of_nonneg_left (sub_le_sub hsb hsa) k1
    have := mul_le_mul_of_nonneg_left (sub_le_sub hlb hla) k2
    nlinarith

theorem split_le {f : ℝ → ℝ} (hf : Continuous f) {a b c X Y : ℝ}
        (h1 : ∫ x in a..b, f x ≤ X) (h2 : ∫ x in b..c, f x ≤ Y) : ∫ x in a..c, f x ≤ X + Y := by
    rw [← integral_add_adjacent_intervals (hf.intervalIntegrable a b) (hf.intervalIntegrable b c)]
    linarith

/-! Point bounds from `exp_bound`. -/

theorem softplus_le {x E U : ℝ} (hE : exp x ≤ E) (hU : 1 + E ≤ exp U) : softplus x ≤ U := by
    unfold softplus
    rw [Real.log_le_iff_le_exp (by positivity)]
    linarith

theorem le_softplus {x E L : ℝ} (hE : E ≤ exp x) (hL : exp L ≤ 1 + E) : L ≤ softplus x := by
    unfold softplus
    rw [Real.le_log_iff_exp_le (by positivity)]
    linarith

theorem logistic_eq (x : ℝ) : logistic x = exp x / (1 + exp x) := by
    rw [logistic, exp_neg]
    field_simp
    ring

theorem logistic_le {x E l : ℝ} (hE : exp x ≤ E) (hl : E / (1 + E) ≤ l) : logistic x ≤ l := by
    rw [logistic_eq]
    refine le_trans ?_ hl
    have := exp_pos x
    rw [div_le_div_iff₀ (by positivity) (by linarith)]
    nlinarith

theorem le_logistic {x E l : ℝ} (hE0 : 0 ≤ E) (hE : E ≤ exp x) (hl : l ≤ E / (1 + E)) :
        l ≤ logistic x := by
    rw [logistic_eq]
    refine hl.trans ?_
    have := exp_pos x
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith

theorem logRatio_le_of {s t a b E T : ℝ} (hst : s < t) (ha : survival s ≤ a)
        (hb : b ≤ survival t) (hb0 : 0 < b) (hE : a / b - 1 ≤ E) (hT : E ≤ exp T) :
        SeventhTest.Window.logRatio s t ≤ T := by
    unfold SeventhTest.Window.logRatio
    rw [Real.log_le_iff_le_exp (SeventhTest.Window.logRatio_pos hst)]
    have := survival_pos s
    have : survival s / survival t ≤ a / b :=
        div_le_div₀ (by linarith) ha hb0 hb
    linarith

theorem neg_gapLog_le {m W : ℝ} (hm : m < 1) (hW : exp W ≤ 1 - m) :
        -SeventhTest.Window.gapLog m ≤ -W := by
    unfold SeventhTest.Window.gapLog
    have := (Real.le_log_iff_exp_le (by linarith)).mpr hW
    linarith

/-- The incoming ceiling price is at most half the left constant plus the right integral,
once `θ + 8.697 z` dominates `inHigh`'s logistic argument. -/
theorem avg_ceiling_le {θ : ℝ}
        (h : ∀ z, SeventhTest.Window.inHigh (35/128) z ≤ logistic (θ + 8697/1000*z)) :
        SeventhTest.Window.avg (SeventhTest.Window.inCeiling (35/128))
            ≤ (35/128 + 1/10000000)^2/2
                + ∫ z in (0:ℝ)..7, phi z * (35/128 + 8731/1000 * logistic (θ + 8697/1000*z))^2 := by
    set F := fun z : ℝ => (35/128 + 8731/1000 * logistic (θ + 8697/1000*z))^2 with hF
    have Fc : Continuous F :=
        (continuous_const.add (continuous_const.mul
            (logistic_continuous.comp (by fun_prop)))).pow 2
    set H := fun z => (Icc (-7:ℝ) 0).indicator (fun _ => ((35:ℝ)/128 + 1/10000000)^2) z
        + (Icc (0:ℝ) 7).indicator F z with hH
    have i1 : Integrable (fun z => (Icc (-7:ℝ) 0).indicator
            (fun _ => ((35:ℝ)/128 + 1/10000000)^2) z) noise :=
        (integrable_const _).indicator measurableSet_Icc
    have i2 : Integrable (fun z => (Icc (0:ℝ) 7).indicator F z) noise :=
        (Fc.continuousOn.integrableOn_compact isCompact_Icc).integrable_indicator measurableSet_Icc
    have F0 : ∀ z, 0 ≤ F z := fun z => sq_nonneg _
    have le : SeventhTest.Window.avg (SeventhTest.Window.inCeiling (35/128)) ≤ ∫ z, H z ∂noise := by
        refine integral_mono_of_nonneg (ae_of_all _ fun z => ?_) (i1.add i2)
            (ae_of_all _ fun z => ?_)
        · simp only [SeventhTest.Window.trunc, SeventhTest.Window.inCeiling, Pi.zero_apply]
          split_ifs <;> positivity
        · have p0 : 0 ≤ (Icc (-7:ℝ) 0).indicator (fun _ => ((35:ℝ)/128 + 1/10000000)^2) z :=
              indicator_nonneg (fun _ _ => sq_nonneg _) z
          have p1 : 0 ≤ (Icc (0:ℝ) 7).indicator F z := indicator_nonneg (fun _ _ => F0 _) z
          simp only [SeventhTest.Window.trunc, SeventhTest.Window.inCeiling, hH]
          split_ifs with hz hneg
          · rw [indicator_of_mem (show z ∈ Icc (-7:ℝ) 0 from ⟨hz.1, hneg.le⟩)]
            norm_num
            linarith
          · rw [indicator_of_mem (show z ∈ Icc (0:ℝ) 7 from ⟨not_lt.mp hneg, hz.2⟩)]
            have l := h z
            have lp : 0 < SeventhTest.Window.inHigh (35/128) z := logistic_pos _
            have : (35/128 + 8.731 * SeventhTest.Window.inHigh (35/128) z)^2 ≤ F z := by
                simp only [hF]
                exact pow_le_pow_left₀ (by norm_num; linarith) (by norm_num; linarith) 2
            linarith
          · linarith
    have e : ∫ z, H z ∂noise = ((35:ℝ)/128 + 1/10000000)^2 * noise.real (Icc (-7) 0)
            + ∫ z in (0:ℝ)..7, phi z * F z := by
        rw [integral_add i1 i2, MeasureTheory.integral_indicator measurableSet_Icc,
            MeasureTheory.integral_indicator measurableSet_Icc, setIntegral_const, smul_eq_mul, mul_comm,
            intervalIntegral.integral_of_le (by norm_num), ← integral_Icc_eq_integral_Ioc]
        congr 1
        rw [← MeasureTheory.integral_indicator measurableSet_Icc, integral_gaussianReal_eq_integral_smul one_ne_zero,
            ← MeasureTheory.integral_indicator measurableSet_Icc]
        congr 1
        funext y
        simp only [indicator, smul_eq_mul]
        split_ifs <;> simp [phi]
    have half : noise.real (Icc (-7:ℝ) 0) ≤ 1/2 := by
        have := noise_Iic_neg 0
        rw [neg_zero, Q_zero] at this
        rw [← this]
        exact measureReal_mono Icc_subset_Iic_self
    have c0 : (0:ℝ) ≤ ((35:ℝ)/128 + 1/10000000)^2 := sq_nonneg _
    rw [e] at le
    nlinarith [mul_le_mul_of_nonneg_left half c0]

end Witsenhausen.Anchor.Discharge
