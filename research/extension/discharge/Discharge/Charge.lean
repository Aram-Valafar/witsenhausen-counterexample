import Discharge.Shell
import Discharge.Gaussian
import Discharge.Jump

/-! `ValueCells.excluded.loss.price` and `.rate`: `∫ chargeAt b ∂noise ≤ 1e-3`.

One majorant serves both charges. On `[-7,-5)` the charge is at most 1409; on
`[-5,0)` it is at most `41.3 δ` with `δ` exponential in `-z`, which against the
Gaussian is at most an exponential in `z+5`; on `[0,7]` it is tiny; beyond 7 it
is at most `112z⁴+8z² ≤ (112z³⁶+8z³⁴)/49¹⁶`, a Gaussian moment. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set

/-- The exponential part of `δ`. -/
noncomputable def chargeExp (z : ℝ) := exp (-49.18 + 8.4 * (0.66 + max (-z) 0))

noncomputable def chargeMaj (z : ℝ) : ℝ :=
    (Iio (-5:ℝ)).indicator (fun _ => 1409) z + (Icc (-5:ℝ) 0).indicator (fun z => 1239 * chargeExp z) z +
        7e-5 + 2.61e-5 * |z| + (112 * z^36 + 8 * z^34) / 49^16

theorem charge_le_of {b : Bool} {z m d B : ℝ} (h1 : m ≤ B) (h2 : |z| * m + 2 * d ≤ B) :
        SeventhTest.Window.charge b z m d ≤ B := by
    cases b <;> simp [SeventhTest.Window.charge] <;> assumption

theorem charge_nonneg {b : Bool} {z m d : ℝ} (h1 : 0 ≤ m) (h2 : 0 ≤ d) :
        0 ≤ SeventhTest.Window.charge b z m d := by
    cases b <;> simp [SeventhTest.Window.charge] <;> positivity

theorem delta_eq (z : ℝ) : SeventhTest.Window.delta z = 1e-6 + 30 * chargeExp z := rfl

theorem chargeAt_le (b : Bool) (z : ℝ) : SeventhTest.Window.chargeAt b z ≤ chargeMaj z := by
    have i1 : 0 ≤ (Iio (-5:ℝ)).indicator (fun _ => (1409:ℝ)) z :=
        indicator_nonneg (fun _ _ => by norm_num) z
    have i2 : 0 ≤ (Icc (-5:ℝ) 0).indicator (fun z => 1239 * chargeExp z) z :=
        indicator_nonneg (fun _ _ => by unfold chargeExp; positivity) z
    have az := abs_nonneg z
    have t0 : 0 ≤ (112 * z^36 + 8 * z^34) / 49^16 := by positivity
    unfold chargeMaj SeventhTest.Window.chargeAt
    split_ifs with h
    · have hz := abs_le.2 ⟨by linarith [h.1], h.2⟩
      unfold SeventhTest.Window.middleLoss
      split_ifs with h5 h0
      · rw [indicator_of_mem (show z ∈ Iio (-5) from h5)]
        have : SeventhTest.Window.charge b z (14^2+1) 15 ≤ 1409 :=
            charge_le_of (by norm_num) (by nlinarith)
        refine le_trans this ?_
        linarith
      · -- `-5 ≤ z < 0`
        rw [indicator_of_mem (show z ∈ Icc (-5) 0 from ⟨by linarith, h0.le⟩), delta_eq]
        have e : chargeExp z ≤ 0.19476 := by
            unfold chargeExp
            rw [max_eq_left (by linarith)]
            have : exp (-1.636) ≤ 0.19476 := by exp_bound
            exact (exp_le_exp.2 (by linarith)).trans this
        have e0 : 0 ≤ chargeExp z := (exp_pos _).le
        have : SeventhTest.Window.charge b z ((1e-6 + 30 * chargeExp z) *
                (2 * 1 + (1e-6 + 30 * chargeExp z))) (1e-6 + 30 * chargeExp z) ≤
                41.3e-6 + 1239 * chargeExp z := by
            have hz5 : |z| ≤ 5 := abs_le.2 ⟨by linarith, by linarith⟩
            refine charge_le_of (by nlinarith) ?_
            have m := mul_le_mul_of_nonneg_right hz5
                (by positivity : (0:ℝ) ≤ (1e-6 + 30 * chargeExp z) * (2 * 1 + (1e-6 + 30 * chargeExp z)))
            nlinarith
        refine le_trans this ?_
        linarith
      · -- `0 ≤ z ≤ 7`
        rw [indicator_of_notMem (show z ∉ Iio (-5) from h5), delta_eq]
        have e : chargeExp z ≤ 1e-17 := by
            unfold chargeExp
            rw [max_eq_right (by linarith)]
            exp_bound
        have e0 : 0 ≤ chargeExp z := (exp_pos _).le
        have : SeventhTest.Window.charge b z ((1e-6 + 30 * chargeExp z) *
                (2 * 13 + (1e-6 + 30 * chargeExp z))) (1e-6 + 30 * chargeExp z) ≤
                7e-5 + 2.61e-5 * |z| := by
            have m : (1e-6 + 30 * chargeExp z) * (2 * 13 + (1e-6 + 30 * chargeExp z)) ≤ 2.61e-5 := by
                nlinarith
            refine charge_le_of (by linarith) ?_
            nlinarith [mul_le_mul_of_nonneg_left m az]
        refine le_trans this ?_
        linarith
    · -- `|z| > 7`
      have ht : 7 < |z| := by
          by_contra! c
          exact h ⟨by linarith [neg_abs_le z], (le_abs_self z).trans c⟩
      set t := |z| with tdef
      have e2 : z^2 = t^2 := (sq_abs z).symm
      have big : 112 * t^4 + 8 * t^2 ≤ (112 * z^36 + 8 * z^34) / 49^16 := by
          have p : (49:ℝ)^16 ≤ (t^2)^16 := pow_le_pow_left₀ (by norm_num) (by nlinarith) 16
          rw [show z^36 = (z^2)^18 by ring, show z^34 = (z^2)^17 by ring, e2,
              le_div_iff₀ (by norm_num)]
          have q : 0 ≤ 112 * t^4 + 8 * t^2 := by positivity
          nlinarith [mul_le_mul_of_nonneg_left p q]
      unfold SeventhTest.Window.tailLoss
      have c : SeventhTest.Window.charge b z ((182 + 2 * t)^2) (182 + 2 * t) ≤ 112 * t^4 + 8 * t^2 := by
          have s : 182 + 2 * t ≤ 28 * t := by linarith
          have s2 := pow_le_pow_left₀ (by linarith) s 2
          refine charge_le_of (by nlinarith) ?_
          have t3 : 0 ≤ t^3 := by positivity
          nlinarith [mul_le_mul_of_nonneg_left s2 (by linarith : (0:ℝ) ≤ t),
              mul_nonneg t3 (by linarith : (0:ℝ) ≤ 112 * t - 784)]
      refine le_trans c ?_
      linarith

theorem chargeAt_nonneg (b : Bool) (z : ℝ) : 0 ≤ SeventhTest.Window.chargeAt b z := by
    have d0 : 0 ≤ SeventhTest.Window.delta z := by unfold SeventhTest.Window.delta; positivity
    unfold SeventhTest.Window.chargeAt SeventhTest.Window.middleLoss SeventhTest.Window.tailLoss
    split_ifs <;> exact charge_nonneg (by positivity) (by positivity)

/-- The exponential part integrates to at most `1239 φ₀ e^{-14.136} / 3.4`. -/
theorem chargeExp_integral :
        ∫ z, (Icc (-5:ℝ) 0).indicator (fun z => 1239 * chargeExp z) z ∂noise ≤
            1239 * (0.398942281 * exp (-14.136)) / 3.4 := by
    rw [integral_indicator measurableSet_Icc, setIntegral_noise _ measurableSet_Icc]
    have pt : ∀ z ∈ Icc (-5:ℝ) 0, phi z * (1239 * chargeExp z) ≤
            1239 * (0.398942281 * exp (-14.136)) * exp (-(3.4 * (z + 5))) := by
        intro z hz
        unfold chargeExp
        rw [max_eq_left (by linarith [hz.2]), phi_exp]
        have q : exp (-(z^2/2)) * exp (-49.18 + 8.4 * (0.66 + -z)) ≤
                exp (-14.136) * exp (-(3.4 * (z + 5))) := by
            rw [← exp_add, ← exp_add]
            exact exp_le_exp.2 (by nlinarith [sq_nonneg (z + 5)])
        have p0 := phi_zero_lt
        have := mul_le_mul_of_nonneg_left q (phi_pos 0).le
        nlinarith [exp_pos (-14.136), exp_pos (-(3.4 * (z + 5))),
            mul_pos (exp_pos (-14.136)) (exp_pos (-(3.4 * (z + 5))))]
    have c1 : Continuous fun z : ℝ => phi z * (1239 * chargeExp z) := by
        unfold chargeExp
        exact phi_continuous.mul (continuous_const.mul (continuous_exp.comp (by fun_prop)))
    have c2 : Continuous fun z : ℝ =>
            1239 * (0.398942281 * exp (-14.136)) * exp (-(3.4 * (z + 5))) := by fun_prop
    refine (setIntegral_mono_on c1.integrableOn_Icc c2.integrableOn_Icc measurableSet_Icc pt).trans ?_
    rw [integral_Icc_eq_integral_Ioc, ← intervalIntegral.integral_of_le (by norm_num),
        intervalIntegral.integral_const_mul]
    have F : ∀ x ∈ uIcc (-5:ℝ) 0, HasDerivAt (fun z : ℝ => -exp (-(3.4 * (z + 5))) / 3.4)
            (exp (-(3.4 * (x + 5)))) x := fun x _ => by
        have h1 : HasDerivAt (fun z : ℝ => -(3.4 * (z + 5))) (-3.4) x :=
            (((hasDerivAt_id' x).add_const 5).const_mul 3.4).neg.congr_deriv (by ring)
        convert h1.exp.neg.div_const 3.4 using 1
        ring
    have ii : IntervalIntegrable (fun z : ℝ => exp (-(3.4 * (z + 5)))) volume (-5) 0 :=
        (by fun_prop : Continuous fun z : ℝ => exp (-(3.4 * (z + 5)))).intervalIntegrable _ _
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt F ii]
    have k : 0 < 1239 * (0.398942281 * exp (-14.136)) := by positivity
    have e := exp_pos (-(3.4 * ((0:ℝ) + 5)))
    have z : exp (-(3.4 * ((-5:ℝ) + 5))) = 1 := by norm_num
    rw [z, show ∀ K E : ℝ, K * (-E / 3.4 - -1 / 3.4) = K / 3.4 - K * E / 3.4 from
        fun K E => by ring]
    linarith [div_pos (mul_pos k e) (by norm_num : (0:ℝ) < 3.4)]

theorem chargeMaj_parts :
        Integrable ((Iio (-5:ℝ)).indicator (fun _ => (1409:ℝ))) noise ∧
        Integrable ((Icc (-5:ℝ) 0).indicator (fun z => 1239 * chargeExp z)) noise ∧
        Integrable (fun z : ℝ => 2.61e-5 * |z|) noise ∧
        Integrable (fun z : ℝ => (112 * z^36 + 8 * z^34) / 49^16) noise := by
    refine ⟨(integrable_const _).indicator measurableSet_Iio,
        (Continuous.integrableOn_Icc (by unfold chargeExp; fun_prop)).integrable_indicator
            measurableSet_Icc,
        ((noise_integrable_pow 1).abs.const_mul 2.61e-5).congr (ae_of_all _ fun z => by simp),
        (((noise_integrable_pow 36).const_mul 112).add
            ((noise_integrable_pow 34).const_mul 8)).div_const _⟩

theorem chargeMaj_integrable : Integrable chargeMaj noise := by
    obtain ⟨j1, j2, j4, j5⟩ := chargeMaj_parts
    exact (((j1.add j2).add (integrable_const _)).add j4).add j5

theorem chargeMaj_integral : ∫ z, chargeMaj z ∂noise ≤ 0.00065 := by
    obtain ⟨j1, j2, j4, j5⟩ := chargeMaj_parts
    have e : ∫ z, chargeMaj z ∂noise =
            (∫ z, (Iio (-5:ℝ)).indicator (fun _ => (1409:ℝ)) z ∂noise) +
            (∫ z, (Icc (-5:ℝ) 0).indicator (fun z => 1239 * chargeExp z) z ∂noise) + 7e-5 +
            (∫ z, 2.61e-5 * |z| ∂noise) + ∫ z, (112 * z^36 + 8 * z^34) / 49^16 ∂noise := by
        have k1 : Integrable (fun z => (Iio (-5:ℝ)).indicator (fun _ => (1409:ℝ)) z +
                (Icc (-5:ℝ) 0).indicator (fun z => 1239 * chargeExp z) z) noise := j1.add j2
        have k2 : Integrable (fun z => (Iio (-5:ℝ)).indicator (fun _ => (1409:ℝ)) z +
                (Icc (-5:ℝ) 0).indicator (fun z => 1239 * chargeExp z) z + 7e-5) noise :=
            k1.add (integrable_const _)
        have k3 : Integrable (fun z => (Iio (-5:ℝ)).indicator (fun _ => (1409:ℝ)) z +
                (Icc (-5:ℝ) 0).indicator (fun z => 1239 * chargeExp z) z + 7e-5 + 2.61e-5 * |z|)
                noise := k2.add j4
        unfold chargeMaj
        rw [integral_add k3 j5, integral_add k2 j4, integral_add k1 (integrable_const _),
            integral_add j1 j2, integral_const]
        simp
    have i1 : ∫ z, (Iio (-5:ℝ)).indicator (fun _ => (1409:ℝ)) z ∂noise = Q 5 * 1409 := by
        rw [integral_indicator_const _ measurableSet_Iio, noise_Iio_neg, smul_eq_mul]
    have q5 : Q 5 ≤ (5733031505641/20000000000000000000) :=
        Q_le_of (N := [3840, 0, 12645, 0, 6090, 0, 938, 0, 54, 0, 1]) (D := [0, 10395, 0, 17325, 0, 6930, 0, 990, 0, 55, 0, 1]) (R := [0, 6555, 0, 4680, 0, 840, 0, 52, 0, 1]) (c := 39916800) (E := (37266532093453/10000000000000000000)) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num [pe]) (fun x => by simp only [pe]; ring) (fun x => by simp only [pe, pd, padd]; ring) (by norm_num) (by exp_bound) (by norm_num [pe])
    have i4 : ∫ z, 2.61e-5 * |z| ∂noise = 2.61e-5 * (2 * phi 0) := by
        rw [integral_const_mul, abs_moment]
    have i5 : ∫ z, (112 * z^36 + 8 * z^34) / 49^16 ∂noise = (112 * gm 36 + 8 * gm 34) / 49^16 := by
        rw [integral_div, integral_add ((noise_integrable_pow 36).const_mul 112)
            ((noise_integrable_pow 34).const_mul 8), integral_const_mul, integral_const_mul,
            noise_moment, noise_moment]
    have g : (112 * gm 36 + 8 * gm 34) / 49^16 ≤ (2.3e-5:ℝ) := by norm_num [gm]
    have x : exp (-14.136) ≤ 7.3e-7 := by exp_bound
    have c := chargeExp_integral
    have p := phi_zero_lt
    -- `linarith` does not read every decimal literal: normalize them first.
    have h1 : Q 5 * 1409 ≤ 4039 / 10^7 := by linarith
    have h2 : 1239 * (0.398942281 * exp (-14.136)) / 3.4 ≤ 10613 / 10^8 := by
        norm_num at x ⊢; linarith
    have h3 : 2.61e-5 * (2 * phi 0) ≤ 20825 / 10^9 := by norm_num at p ⊢; linarith
    have h4 := c.trans h2
    rw [e, i1, i4, i5]
    generalize (∫ z, (Icc (-5:ℝ) 0).indicator (fun z => 1239 * chargeExp z) z ∂noise) = I at h4 ⊢
    generalize (112 * gm 36 + 8 * gm 34) / 49 ^ 16 = T at g ⊢
    norm_num at g h3 ⊢
    linarith

/-- `ValueCells.excluded.loss.price` (`b = false`) and `.rate` (`b = true`). -/
theorem charge_integral (b : Bool) : ∫ z, SeventhTest.Window.chargeAt b z ∂noise ≤ 0.001 :=
    (integral_mono_of_nonneg (ae_of_all _ (chargeAt_nonneg b)) chargeMaj_integrable
        (ae_of_all _ (chargeAt_le b))).trans (by linarith [chargeMaj_integral])

theorem loss_price : (∫ z, SeventhTest.Window.chargeAt false z ∂noise) ≤ 0.001 :=
    charge_integral false

theorem loss_rate : (∫ z, SeventhTest.Window.chargeAt true z ∂noise) ≤ 0.001 :=
    charge_integral true

end Witsenhausen.Anchor.Discharge
