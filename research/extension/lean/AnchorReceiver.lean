import AnchorBayes

/-! Posterior optimality with strictness in the receiver. The receiver of a
competitor need not be continuous, bounded, or integrable on its own. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {p : Policy}

def movement (s : ℝ → ℝ) : ℝ≥0∞ :=
    ((1/25 : ℝ≥0) : ℝ≥0∞) * ∫⁻ x, ENNReal.ofReal ((s x - x)^2) ∂source

theorem cost_parts (p : Policy) : cost p = movement p.signal + p.distortion 25 := by
    rw [cost, ← p.anchor_cost, Policy.cost_eq]
    rfl

theorem movement_le (p : Policy) : movement p.signal ≤ cost p :=
    (cost_parts p).symm ▸ le_add_right le_rfl

theorem movement_sq (hs : Measurable s) (h : movement s ≠ ⊤) :
        Integrable (fun x => (s x - x)^2) source := by
    refine ⟨by fun_prop, (hasFiniteIntegral_iff_ofReal
        (Eventually.of_forall fun x => sq_nonneg (s x - x))).mpr ?_⟩
    apply lt_top_iff_ne_top.mpr
    intro k
    apply h
    rw [movement, k, ENNReal.mul_top (by norm_num)]

theorem signal_sq (hp : cost p ≠ ⊤) : Integrable (fun x => p.signal x ^ 2) source := by
    have h := movement_sq p.measurable_signal (ne_top_of_le_ne_top hp (movement_le p))
    have a : MemLp (fun x => p.signal x - x) 2 source :=
        (memLp_two_iff_integrable_sq (by have := p.measurable_signal; fun_prop)).mpr h
    have b : MemLp id 2 source := memLp_id_gaussianReal' _ (by norm_num)
    simpa only [Pi.add_apply, id_eq, sub_add_cancel] using (a.add b).integrable_sq

def likelihoodLoss (s : ℝ → ℝ) (y u x : ℝ) := phi (y - s x) * (u - s x)^2

theorem likelihoodLoss_nonneg (s : ℝ → ℝ) (y u x : ℝ) : 0 ≤ likelihoodLoss s y u x :=
    mul_nonneg (phi_pos _).le (sq_nonneg _)

theorem likelihoodLoss_integrable (hs : Measurable s)
        (hsq : Integrable (fun x => s x ^ 2) source) (y u : ℝ) :
        Integrable (likelihoodLoss s y u) source := by
    have a := (memLp_two_iff_integrable_sq hs.aestronglyMeasurable).mpr hsq
    have b : MemLp (fun _ => u) 2 source := memLp_const _
    apply (b.sub a).integrable_sq.bdd_mul (kernel_integrable hs y).aestronglyMeasurable
    refine ⟨phi 0, fun x => ?_⟩
    rw [Real.norm_eq_abs, abs_of_pos (phi_pos _)]
    exact phi_le _

def observed (s g : ℝ → ℝ) (y : ℝ) :=
    ∫⁻ x, ENNReal.ofReal (likelihoodLoss s y (g y) x) ∂source

theorem measurable_observation (hs : Measurable s) (hg : Measurable g) :
        Measurable (fun z : ℝ × ℝ => ENNReal.ofReal (likelihoodLoss s z.2 (g z.2) z.1)) := by
    unfold likelihoodLoss
    fun_prop

theorem measurable_observed (hs : Measurable s) (hg : Measurable g) :
        Measurable (observed s g) :=
    (measurable_observation hs hg).lintegral_prod_left'

theorem noise_shift (hg : Measurable g) (a : ℝ) :
        (∫⁻ z, ENNReal.ofReal ((g (a+z) - a)^2) ∂noise) =
        ∫⁻ y, ENNReal.ofReal (phi (y-a) * (g y - a)^2) := by
    have h : noise.map (fun z => a+z) = gaussianReal a 1 := by
        rw [noise, gaussianReal_map_const_add, zero_add]
    have m : Measurable (fun y => ENNReal.ofReal ((g y - a)^2)) := by fun_prop
    rw [← lintegral_map m (show Measurable (fun z : ℝ => a+z) by fun_prop), h,
        gaussianReal_of_var_ne_zero _ one_ne_zero,
        lintegral_withDensity_eq_lintegral_mul _ (measurable_gaussianPDF _ _) m]
    apply lintegral_congr
    intro y
    rw [Pi.mul_apply, phi, gaussianPDFReal_sub, zero_add,
        ENNReal.ofReal_mul (gaussianPDFReal_nonneg _ _ _)]
    rfl

theorem observed_cost (p : Policy) :
        cost p = movement p.signal + ∫⁻ y, observed p.signal p.receiver y := by
    rw [cost_parts, Policy.distortion]
    congr 1
    unfold Policy.decodeLoss
    simp_rw [noise_shift p.measurable_receiver]
    exact lintegral_lintegral_swap
        (measurable_observation p.measurable_signal p.measurable_receiver).aemeasurable

theorem posterior_identity (hs : Measurable s) (hsq : Integrable (fun x => s x ^ 2) source)
        (y u : ℝ) :
        (∫ x, likelihoodLoss s y u x ∂source) =
        (∫ x, likelihoodLoss s y (posterior s y) x ∂source) +
            density s y * (u - posterior s y)^2 := by
    let v := posterior s y
    have k := kernel_integrable hs y
    have n := numerator_integrable hs y
    have l := likelihoodLoss_integrable hs hsq y v
    have eq (x : ℝ) : likelihoodLoss s y u x =
            likelihoodLoss s y v x + ((u^2-v^2)*phi (y-s x) -
                (2*(u-v)) * (s x * phi (y-s x))) := by
        unfold likelihoodLoss
        ring
    have w : Integrable (fun x => (u^2-v^2)*phi (y-s x) -
            (2*(u-v)) * (s x * phi (y-s x))) source :=
        (k.const_mul _).sub (n.const_mul _)
    simp_rw [eq]
    rw [integral_add l w, integral_sub (k.const_mul _) (n.const_mul _),
        integral_const_mul, integral_const_mul]
    change _ + ((u^2-v^2)*density s y - 2*(u-v)*numerator s y) = _
    rw [← density_mul_posterior hs]
    unfold v
    ring

theorem observed_identity (hs : Measurable s) (hsq : Integrable (fun x => s x ^ 2) source)
        (g : ℝ → ℝ) (y : ℝ) :
        observed s g y = observed s (posterior s) y +
            ENNReal.ofReal (density s y * (g y - posterior s y)^2) := by
    have eq (f : ℝ → ℝ) : observed s f y =
            ENNReal.ofReal (∫ x, likelihoodLoss s y (f y) x ∂source) :=
        (ofReal_integral_eq_lintegral_ofReal (likelihoodLoss_integrable hs hsq y (f y))
            (Eventually.of_forall (likelihoodLoss_nonneg s y (f y)))).symm
    rw [eq g, eq (posterior s), posterior_identity hs hsq y (g y),
        ENNReal.ofReal_add (integral_nonneg (likelihoodLoss_nonneg _ _ _))
            (mul_nonneg (density_pos hs y).le (sq_nonneg _))]

def bayes (p : Policy) : Policy :=
    ⟨p.signal, posterior p.signal, p.measurable_signal,
        (posterior_continuous p.measurable_signal).measurable⟩

theorem observed_minimal (hp : cost p ≠ ⊤) (y : ℝ) :
        observed p.signal (posterior p.signal) y ≤ observed p.signal p.receiver y := by
    rw [observed_identity p.measurable_signal (signal_sq hp) p.receiver y]
    exact le_add_right le_rfl

theorem bayes_le (hp : cost p ≠ ⊤) : cost (bayes p) ≤ cost p := by
    rw [observed_cost, observed_cost p]
    exact add_le_add le_rfl (lintegral_mono (observed_minimal hp))

theorem receiver_unique (hp : Minimizes p) (fin : cost p ≠ ⊤) :
        p.receiver =ᵐ[volume] posterior p.signal := by
    have eq := hp (bayes p)
    have mn : movement p.signal ≠ ⊤ := ne_top_of_le_ne_top fin (movement_le p)
    have fk : (∫⁻ y, observed p.signal p.receiver y) ≠ ⊤ := by
        rw [observed_cost] at fin
        exact ne_top_of_le_ne_top fin (le_add_left le_rfl)
    rw [observed_cost p, observed_cost (bayes p)] at eq
    have le := ENNReal.le_of_add_le_add_left mn eq
    have h := ae_eq_of_ae_le_of_lintegral_le (Eventually.of_forall (observed_minimal fin))
        (ne_top_of_le_ne_top fk (lintegral_mono (observed_minimal fin)))
        (measurable_observed p.measurable_signal p.measurable_receiver).aemeasurable le
    filter_upwards [h] with y hy
    have hx := observed_identity p.measurable_signal (signal_sq fin) p.receiver y
    rw [← hy] at hx
    have fv : observed p.signal (posterior p.signal) y ≠ ⊤ := by
        unfold observed
        rw [← ofReal_integral_eq_lintegral_ofReal
            (likelihoodLoss_integrable p.measurable_signal (signal_sq fin) _ _)
            (Eventually.of_forall (likelihoodLoss_nonneg _ _ _))]
        exact ENNReal.ofReal_ne_top
    have hz := (ENNReal.add_le_add_iff_left fv).mp
        (hx.symm.le.trans (add_zero _).symm.le)
    by_contra ne
    exact (ENNReal.ofReal_pos.mpr (mul_pos (density_pos p.measurable_signal y)
        (sq_pos_of_ne_zero (sub_ne_zero.mpr ne)))).not_ge hz

end

end Witsenhausen.Anchor
