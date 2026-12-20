import AnchorGaussian

/-! Best responses are ordered even when every minimizer at a tie is
retained. The right-continuous version selects the largest minimizer. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {p : Policy} {x y a b : ℝ}

theorem conditional_nonneg (g : ℝ → ℝ) (x a : ℝ) : 0 ≤ conditional g x a :=
    add_nonneg (by positivity) (risk_nonneg _ _)

theorem best_exists (h : Moderate g) (x : ℝ) : ∃ a, Best g x a := by
    let r := 5 * Real.sqrt (risk g x)
    have hr : 0 ≤ r := by unfold r; positivity
    have c : Continuous (conditional g x) :=
        (conditional_continuous h).comp (continuous_const.prodMk continuous_id)
    have z : x ∈ Icc (x-r) (x+r) := ⟨by linarith, by linarith⟩
    obtain ⟨a,_,ha⟩ := isCompact_Icc.exists_isMinOn ⟨x,z⟩ c.continuousOn
    refine ⟨a, fun u => ?_⟩
    by_cases hu : u ∈ Icc (x-r) (x+r)
    · exact ha hu
    refine (ha z).trans ?_
    have e : r^2 = 25 * risk g x := by
        unfold r
        rw [mul_pow, Real.sq_sqrt (risk_nonneg _ _)]
        norm_num
    have d : r ≤ |u-x| := by
        by_contra! w
        obtain ⟨l,k⟩ := abs_lt.mp w
        exact hu ⟨by linarith, by linarith⟩
    have l := pow_le_pow_left₀ hr d 2
    rw [sq_abs] at l
    unfold conditional
    nlinarith [risk_nonneg g u]

theorem Best.order (ha : Best g x a) (hb : Best g y b) (h : x < y) : a ≤ b := by
    have u := ha b
    have v := hb a
    unfold conditional at u v
    by_contra! w
    nlinarith only [u,v,mul_pos (sub_pos.mpr h) (sub_pos.mpr w)]

theorem Best.euler (ha : Best g x a) (h : Moderate g) :
        HasDerivAt (risk g) (0.08 * (x-a)) a := by
    have min : IsLocalMin (conditional g x) a :=
        (isMinOn_univ_iff.mpr ha).isLocalMin univ_mem
    have d := (risk_differentiable h a).hasDerivAt
    have e := min.hasDerivAt_eq_zero
        (((((hasDerivAt_id' a).sub_const x).pow 2).div_const 25).add d)
    apply d.congr_deriv
    norm_num at e
    linarith

def Response (s g : ℝ → ℝ) : Prop := ∀ x, Best g x (s x)

theorem Response.monotone (h : Response s g) : Monotone s := by
    intro x y hxy
    rcases hxy.eq_or_lt with rfl|e
    · exact le_rfl
    · exact (h x).order (h y) e

theorem Response.limit (h : Response s g) (k : Moderate g) {l : Filter ℝ} [l.NeBot]
        (hx : Tendsto id l (𝓝 x)) (hy : Tendsto s l (𝓝 a)) : Best g x a := by
    intro t
    have c := conditional_continuous k
    have v := (c.tendsto (x,a)).comp (hx.prodMk_nhds hy)
    have w := (c.tendsto (x,t)).comp (hx.prodMk_nhds tendsto_const_nhds)
    exact le_of_tendsto_of_tendsto' v w (fun z => h z t)

theorem Response.left (h : Response s g) (k : Moderate g) : Response (leftLim s) g :=
    fun x => h.limit k (tendsto_id.mono_left nhdsWithin_le_nhds) (h.monotone.tendsto_leftLim x)

theorem Response.right (h : Response s g) (k : Moderate g) : Response (rightLim s) g :=
    fun x => h.limit k (tendsto_id.mono_left nhdsWithin_le_nhds) (h.monotone.tendsto_rightLim x)

theorem Response.bracket (h : Response s g) (ha : Best g x a) :
        leftLim s x ≤ a ∧ a ≤ rightLim s x := by
    constructor
    · refine le_of_tendsto (h.monotone.tendsto_leftLim x) ?_
      filter_upwards [self_mem_nhdsWithin] with y hy
      exact (h y).order ha hy
    · refine ge_of_tendsto (h.monotone.tendsto_rightLim x) ?_
      filter_upwards [self_mem_nhdsWithin] with y hy
      exact ha.order (h y) hy

theorem Response.right_version (h : Response s g) (k : Moderate g) (x : ℝ) :
        rightLim s x = rightLim (rightLim s) x :=
    le_antisymm (h.monotone.rightLim.le_rightLim le_rfl)
        (h.bracket (((h.right k).right k) x)).2

theorem response_exists (k : Moderate g) :
        ∃ s, Response s g ∧ ∀ x, s x = rightLim s x := by
    choose t ht using best_exists k
    have h : Response t g := ht
    exact ⟨rightLim t, h.right k, h.right_version k⟩

theorem ae_continuous_mono (h : Monotone s) : ∀ᵐ x ∂source, ContinuousAt s x := by
    haveI : NoAtoms source := noAtoms_gaussianReal (by norm_num)
    exact h.countable_not_continuousAt.measure_zero source

theorem Response.ae_eq {t : ℝ → ℝ} (h : Response s g)
        (ht : ∀ᵐ x ∂source, Best g x (t x)) : t =ᵐ[source] s := by
    filter_upwards [ht, ae_continuous_mono h.monotone] with x hx cx
    obtain ⟨l,r⟩ := h.bracket hx
    rw [h.monotone.continuousWithinAt_Ioi_iff_rightLim_eq.mp cx.continuousWithinAt] at r
    rw [h.monotone.continuousWithinAt_Iio_iff_leftLim_eq.mp cx.continuousWithinAt] at l
    exact le_antisymm r l

theorem response_loss (h : Response s g) (k : Moderate g) (t : ℝ → ℝ) :
        lossAt s g ≤ lossAt t g := by
    intro x
    rw [loss_eq k, loss_eq k]
    exact ENNReal.ofReal_le_ofReal (h x (t x))

theorem response_cost (h : Response s g) (k : Moderate g) (t : ℝ → ℝ) :
        gaussianCost s g ≤ gaussianCost t g :=
    lintegral_mono (response_loss h k t)

theorem Response.optimizing_signal (h : Response s g) (k : Moderate g) {t : ℝ → ℝ}
        (opt : Optimal t g) (fin : gaussianCost t g ≠ ⊤) : t =ᵐ[source] s := by
    have min := opt.2.2 s g h.monotone.measurable k.measurable
    have l : (∫⁻ x, lossAt s g x ∂source) ≠ ⊤ :=
        ne_top_of_le_ne_top fin (response_cost h k t)
    have u := ae_eq_of_ae_le_of_lintegral_le (Eventually.of_forall (response_loss h k t)) l
        (measurable_lossAt opt.1 opt.2.1).aemeasurable min
    apply h.ae_eq
    filter_upwards [u] with x hx
    rw [loss_eq k, loss_eq k, ENNReal.ofReal_eq_ofReal_iff
        (conditional_nonneg _ _ _) (conditional_nonneg _ _ _)] at hx
    exact fun a => hx.symm.le.trans (h x a)

theorem posterior_eq_ae {t : ℝ → ℝ} (e : s =ᵐ[source] t) : posterior s = posterior t := by
    funext y
    unfold posterior
    congr 1
    · apply integral_congr_ae
      filter_upwards [e] with x hx
      rw [hx]
    · apply integral_congr_ae
      filter_upwards [e] with x hx
      rw [hx]

theorem monotone_improvement (p : Policy) (fin : cost p ≠ ⊤) :
        ∃ q, Monotone q.signal ∧ q.receiver = posterior q.signal ∧ cost q ≤ cost p := by
    have k := (posterior_growth p.measurable_signal (signal_sq fin)).moderate
        (posterior_continuous p.measurable_signal).measurable
    obtain ⟨s,h,_⟩ := response_exists k
    let q : Policy := ⟨s, posterior p.signal, h.monotone.measurable, k.measurable⟩
    have le : cost q ≤ cost p := (response_cost h k p.signal).trans (bayes_le fin)
    exact ⟨bayes q, h.monotone, rfl, (bayes_le (ne_top_of_le_ne_top fin le)).trans le⟩

theorem regular_representative (hp : Minimizes p) (fin : cost p ≠ ⊤) :
        ∃ q, Regular q ∧ Agrees p q := by
    have hk := posterior_continuous p.measurable_signal
    have growth := posterior_growth p.measurable_signal (signal_sq fin)
    have k := growth.moderate hk.measurable
    obtain ⟨s,h,r⟩ := response_exists k
    have a : Agrees p (bayes p) := ⟨.rfl, receiver_unique hp fin⟩
    have opt := (minimizes_iff _).mp (a.minimizes hp)
    have eq := h.optimizing_signal k opt (ne_top_of_le_ne_top fin (bayes_le fin))
    let q : Policy := ⟨s, posterior p.signal, h.monotone.measurable, k.measurable⟩
    have same : Agrees p q := ⟨eq, a.2⟩
    have ht : ∀ x a, a = leftLim s x ∨ a = rightLim s x → Best q.receiver x a := by
        intro x a ha
        rcases ha with rfl|rfl
        · exact h.left k x
        · exact h.right k x
    have tie (x : ℝ) :
            conditional q.receiver x (leftLim s x) = conditional q.receiver x (rightLim s x) :=
        le_antisymm (h.left k x _) (h.right k x _)
    have st : Stationary q :=
        ⟨h.monotone, r, signal_sq (same.cost_eq ▸ fin), posterior_eq_ae eq, hk, growth,
          risk_integrable k, fun x a ha => (ht x a ha).euler k, tie⟩
    exact ⟨q, ⟨st, same.minimizes hp, ht⟩, same⟩

theorem stageA_representative (p : Policy) (hp : Minimizes p)
        (h : cost p < ENNReal.ofReal 0.166923) : ∃ q, Regular q ∧ Agrees p q :=
    regular_representative hp (ne_top_of_lt h)

end

end Witsenhausen.Anchor
