import AnchorResponse

/-! Sequential compactness at bounded cost and attainment for the physical problem.
Only the restrictions to rational inputs need a diagonal subsequence. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

theorem value_finite : value ≠ ⊤ := by
    let p : Policy := ⟨fun _ => 0, fun _ => 0, measurable_const, measurable_const⟩
    apply ne_top_of_le_ne_top _ (value_le p)
    change (∫⁻ x, lossAt (fun _ => 0) (fun _ => 0) x ∂source) ≠ ⊤
    have h : MemLp id 2 source := memLp_id_gaussianReal' _ (by norm_num)
    have u : Integrable (fun x : ℝ => x^2 / 25) source := h.integrable_sq.div_const _
    simpa [loss_eq (moderate_const 0), conditional, risk] using
        ((hasFiniteIntegral_iff_ofReal
            (.of_forall fun x => div_nonneg (sq_nonneg x) (by norm_num))).mp
            u.hasFiniteIntegral).ne

theorem cost_inf : sInf (range cost) = value := by
    apply le_antisymm
    · apply le_iInf
      intro p
      rw [p.anchor_cost]
      exact sInf_le (mem_range_self p)
    · exact le_sInf (by rintro _ ⟨p,rfl⟩; exact value_le p)

theorem improving_sequence :
        ∃ p : ℕ → Policy, (∀ n, Monotone (p n).signal) ∧
        (∀ n, (p n).receiver = posterior (p n).signal) ∧
        (∀ n, cost (p n) ≤ value + 1) ∧ Tendsto (cost ∘ p) atTop (𝓝 value) := by
    haveI : Nonempty Policy :=
        ⟨⟨fun _ => 0, fun _ => 0, measurable_const, measurable_const⟩⟩
    obtain ⟨u,anti,t,h⟩ := exists_seq_tendsto_sInf (range_nonempty cost) (OrderBot.bddBelow _)
    rw [cost_inf] at t
    obtain ⟨k,hk⟩ := (t.eventually_lt_const
        (show value < value + 1 by exact ENNReal.lt_add_right value_finite one_ne_zero)).exists
    choose p hp using h
    have cap (n : ℕ) : cost (p (n+k)) ≤ value + 1 := by
        rw [hp]
        exact (anti (Nat.le_add_left k n)).trans hk.le
    choose q hm hb hq using fun n => monotone_improvement (p (n+k))
        (ne_top_of_le_ne_top (ENNReal.add_ne_top.mpr ⟨value_finite, ENNReal.one_ne_top⟩) (cap n))
    refine ⟨q, hm, hb, fun n => (hq n).trans (cap n), ?_⟩
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        (t.comp (tendsto_add_atTop_nat k)) (fun n => value_le (q n))
        (fun n => (hq n).trans (hp (n+k)).le)

theorem source_Ioo {a b : ℝ} (h : a < b) : 0 < source.real (Ioo a b) := by
    refine ENNReal.toReal_pos ?_ (measure_ne_top _ _)
    intro hz
    have v := gaussianReal_absolutelyContinuous' 0 (v := 25) (by norm_num) hz
    rw [Real.volume_Ioo] at v
    exact (ENNReal.ofReal_pos.mpr (sub_pos.mpr h)).ne' v

theorem movement_real {s : ℝ → ℝ} (hs : Measurable s) (h : movement s ≠ ⊤) :
        (movement s).toReal = (∫ x, (s x - x)^2 ∂source) / 25 := by
    have u := movement_sq hs h
    rw [movement, ← ofReal_integral_eq_lintegral_ofReal u
        (.of_forall fun x => sq_nonneg _), ENNReal.toReal_mul, ENNReal.toReal_ofReal
        (integral_nonneg (fun _ => sq_nonneg _))]
    norm_num
    ring

theorem local_bound (p : Policy) {c : ℝ≥0∞} (hc : c ≠ ⊤) (hp : cost p ≤ c)
        {a b r : ℝ} (hab : a < b) (hr : ∀ y ∈ Ioo a b, r ≤ (p.signal y - y)^2) :
        r ≤ 25 * c.toReal / source.real (Ioo a b) := by
    have h := (movement_le p).trans hp
    have hf := ne_top_of_le_ne_top hc h
    have hi := movement_sq p.measurable_signal hf
    have v := ENNReal.toReal_mono hc h
    rw [movement_real p.measurable_signal hf] at v
    have w := (setIntegral_mono_on (integrable_const r).integrableOn hi.integrableOn
        measurableSet_Ioo hr).trans (setIntegral_le_integral hi
            (.of_forall fun _ => sq_nonneg _))
    rw [setIntegral_const, smul_eq_mul, mul_comm] at w
    exact (le_div_iff₀ (source_Ioo hab)).mpr (w.trans (by linarith))

theorem local_boxes {p : ℕ → Policy} (hm : ∀ n, Monotone (p n).signal)
        {c : ℝ≥0∞} (hc : c ≠ ⊤) (cap : ∀ n, cost (p n) ≤ c) (x : ℝ) :
        ∃ a b, ∀ n, (p n).signal x ∈ Icc a b := by
    refine ⟨x - 2 - 25*c.toReal / source.real (Ioo (x-1) x),
        x + 2 + 25*c.toReal / source.real (Ioo x (x+1)), fun n => ⟨?_, ?_⟩⟩
    · rw [sub_le_comm]
      apply local_bound (p n) hc (cap n) (by linarith)
      intro y hy
      nlinarith [hy.1, hm n hy.2.le, sq_nonneg ((p n).signal y - y + 1/2)]
    · rw [add_comm (x+2), ← sub_le_iff_le_add]
      apply local_bound (p n) hc (cap n) (by linarith)
      intro y hy
      nlinarith [hy.2, hm n hy.1.le, sq_nonneg ((p n).signal y - y - 1/2)]

theorem rational_sandwich {s : ℝ → ℝ} {f : ℕ → ℝ → ℝ}
        (hs : Monotone s) (hf : ∀ n, Monotone (f n))
        (h : ∀ q : ℚ, Tendsto (fun n => f n q) atTop (𝓝 (s q))) {x : ℝ}
        (hx : ContinuousAt s x) : Tendsto (fun n => f n x) atTop (𝓝 (s x)) := by
    rw [tendsto_order]
    constructor
    · intro a ha
      have t : Tendsto s (𝓝[<] x) (𝓝 (s x)) := hx.continuousWithinAt
      obtain ⟨y,hy,ya⟩ :=
          (eventually_mem_nhdsWithin.and (t.eventually_const_lt ha)).exists
      obtain ⟨q,yq,qx⟩ := exists_rat_btwn (show y < x from hy)
      filter_upwards [(h q).eventually_const_lt (ya.trans_le (hs yq.le))] with n hn
      exact hn.trans_le (hf n qx.le)
    · intro a ha
      have t : Tendsto s (𝓝[>] x) (𝓝 (s x)) := hx.continuousWithinAt
      obtain ⟨y,hy,ya⟩ :=
          (eventually_mem_nhdsWithin.and (t.eventually_lt_const ha)).exists
      obtain ⟨q,xq,qy⟩ := exists_rat_btwn (show x < y from hy)
      filter_upwards [(h q).eventually_lt_const ((hs qy.le).trans_lt ya)] with n hn
      exact (hf n xq.le).trans_lt hn

theorem helly_source {f : ℕ → ℝ → ℝ} (hf : ∀ n, Monotone (f n))
        (bound : ∀ x, ∃ a b, ∀ n, f n x ∈ Icc a b) :
        ∃ (φ : ℕ → ℕ) (s : ℝ → ℝ), StrictMono φ ∧ Monotone s ∧
            ∀ᵐ x ∂source, Tendsto (fun n => f (φ n) x) atTop (𝓝 (s x)) := by
    choose a b hb using bound
    have comp := isCompact_pi_infinite (X := fun _ : ℚ => ℝ)
        (s := fun q : ℚ => Icc (a q) (b q)) (fun _ => isCompact_Icc)
    obtain ⟨u, _, φ, hp, hφ⟩ := comp.tendsto_subseq (x := fun n (q : ℚ) => f n q)
        (fun n q => hb q n)
    let s (x : ℝ) := liminf (fun n => f (φ n) x) atTop
    have hs : Monotone s := by
        intro x y h
        exact liminf_le_liminf (.of_forall fun n => hf (φ n) h)
            (isBoundedUnder_of_eventually_ge (.of_forall fun n => (hb x (φ n)).1))
            (isBoundedUnder_of_eventually_le
                (.of_forall fun n => (hb y (φ n)).2)).isCoboundedUnder_ge
    have hq (q : ℚ) : Tendsto (fun n => f (φ n) q) atTop (𝓝 (s q)) := by
        have k : Tendsto (fun n => f (φ n) q) atTop (𝓝 (u q)) := tendsto_pi_nhds.mp hφ q
        rwa [show s q = u q from k.liminf_eq]
    exact ⟨φ,s,hp,hs,(ae_continuous_mono hs).mono fun _ hx =>
        rational_sandwich hs (fun n => hf (φ n)) hq hx⟩

theorem bayes_fatou {s : ℝ → ℝ} {f : ℕ → ℝ → ℝ}
        (hs : Measurable s) (hf : ∀ n, Measurable (f n))
        (h : ∀ᵐ x ∂source, Tendsto (fun n => f n x) atTop (𝓝 (s x))) :
        gaussianCost s (posterior s) ≤
            liminf (fun n => gaussianCost (f n) (posterior (f n))) atTop := by
    refine le_trans ?_ (lintegral_liminf_le (μ := source) fun n =>
        measurable_lossAt (hf n) (posterior_continuous (hf n)).measurable)
    apply lintegral_mono_ae
    filter_upwards [h] with x hx
    let e (u : ℝ → ℝ) (z : ℝ) := ENNReal.ofReal
        ((u x - x)^2 / 25 + (posterior u (u x + z) - u x)^2)
    have he (n : ℕ) : Measurable (e (f n)) := by
        have := (posterior_continuous (hf n)).measurable
        unfold e
        fun_prop
    refine le_trans ?_ (lintegral_liminf_le (μ := noise) he)
    apply lintegral_mono
    intro z
    have t := posterior_limit hf hs h (hx.add_const z)
    have l : Tendsto (fun n => e (f n) z) atTop (𝓝 (e s z)) :=
        ENNReal.continuous_ofReal.continuousAt.tendsto.comp
            ((((hx.sub_const x).pow 2).div_const 25).add ((t.sub hx).pow 2))
    exact l.liminf_eq.ge

theorem stageA_attained : ∃ p, Minimizes p := by
    obtain ⟨p, hm, hb, hc, ht⟩ := improving_sequence
    obtain ⟨φ,s,hφ,hs,h⟩ := helly_source hm
        (local_boxes hm (ENNReal.add_ne_top.mpr ⟨value_finite, ENNReal.one_ne_top⟩) hc)
    let q : Policy := ⟨s, posterior s, hs.measurable,
        (posterior_continuous hs.measurable).measurable⟩
    have l : cost q ≤ liminf (fun n => cost (p (φ n))) atTop := by
        simp only [cost, hb]
        exact bayes_fatou hs.measurable (fun n => (p (φ n)).measurable_signal) h
    have t : Tendsto (fun n => cost (p (φ n))) atTop (𝓝 value) :=
        ht.comp hφ.tendsto_atTop
    exact ⟨q, fun r => l.trans (t.liminf_eq.le.trans (value_le r))⟩

end

end Witsenhausen.Anchor
