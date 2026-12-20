import AnchorLevels

/-! The conditional rank argument. Subtraction of a proposed cap turns
the estimate into a sign test. The suprema and infima are pointwise
over a scalar displacement. Only Gaussian integrals remain. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {j : Level} {a b y t h : ℝ}

theorem posterior_mono (m : Measurable s) : Monotone (posterior s) := by
    have u : 0 < source.real univ := by simp
    have eq : posterior s = (population m u).predict := by
        funext x
        rw [Cloud.predict,population_num,population_den,Measure.restrict_univ]
        rfl
    rw [eq]
    exact Cloud.predict_mono _

theorem Facing.increasing (w : Facing s g) : Monotone g :=
    w.bayes.symm ▸ posterior_mono w.measurable

def signedWeight (y h d : ℝ) := (d-h)*phi (y-d)

def Level.upper (j : Level) (a b y h : ℝ) :=
    (∫⁻ x in Ioi a, ⨆ d : {d // j.accepts a b x d},
        ENNReal.ofReal (signedWeight y h d) ∂source) ≤
    ∫⁻ x in Ioi a, ⨅ d : {d // j.accepts a b x d},
        ENNReal.ofReal (-signedWeight y h d) ∂source

def Level.ceiling (j : Level) (a b y h : ℝ) : Prop :=
    0 ≤ h ∧ ∃ t : ℝ, y ≤ t ∧ j.upper a b t h

theorem Reaches.raw_cap (w : Reaches j s g a b) (p : 0 ≤ h) (z : j.upper a b t h) :
        g (rightLim s a+t) - rightLim s a ≤ h := by
    let c := rightLim s a
    let y := c+t
    let f (x : ℝ) := s x*phi (y-s x) - (c+h)*phi (y-s x)
    have m := w.facing.measurable
    have i := numerator_integrable m y
    have l := (kernel_integrable m y).const_mul (c+h)
    have e : Integrable f source := i.sub l
    have r : Integrable f (source.restrict (Ioi a)) := e.restrict
    have v (x : ℝ) : f x = signedWeight t h (s x-c) := by
        unfold f signedWeight y
        rw [show t-(s x-c) = c+t-s x by ring]
        ring
    have u : (∫ x in Ioi a, f x ∂source) ≤ 0 := by
        rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part r,sub_nonpos]
        apply ENNReal.toReal_mono r.neg.lintegral_lt_top.ne
        refine le_trans ?_ (z.trans ?_)
        · apply lintegral_mono_ae
          filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
          rw [v]
          exact le_iSup (fun d : {d // j.accepts a b x d} =>
              ENNReal.ofReal (signedWeight t h d)) ⟨_,w.allowed x hx⟩
        · apply lintegral_mono_ae
          filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
          rw [Pi.neg_apply,v]
          exact iInf_le (fun d : {d // j.accepts a b x d} =>
              ENNReal.ofReal (-signedWeight t h d)) ⟨_,w.allowed x hx⟩
    have d : (∫ x in Iio a, f x ∂source) ≤ 0 := by
        apply integral_nonpos_of_ae
        filter_upwards [ae_restrict_mem measurableSet_Iio] with x hx
        rw [v]
        have le : s x ≤ c := w.facing.response.monotone.le_rightLim (mem_Iio.mp hx).le
        exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (phi_pos _).le
    have q := add_nonpos d u
    rw [← integral_add_measure e.integrableOn e.integrableOn,source_split] at q
    unfold f at q
    rw [integral_sub i l, integral_const_mul] at q
    change numerator s y - (c+h)*density s y ≤ 0 at q
    rw [← density_mul_posterior m, ← w.facing.bayes] at q
    have o := (mul_le_mul_iff_right₀ (density_pos m y)).mp
        ((sub_nonpos.mp q).trans_eq (mul_comm _ _))
    exact sub_le_iff_le_add'.mpr o

theorem Reaches.cap_at (w : Reaches j s g a b) (z : j.ceiling a b y h) :
        err g (rightLim s a) y ≤ h := by
    obtain ⟨p,t,lt,h₀⟩ := z
    exact (sub_le_sub_right (w.facing.increasing (add_le_add_left lt _)) _).trans
        (w.raw_cap p h₀)

end

end Witsenhausen.Anchor
