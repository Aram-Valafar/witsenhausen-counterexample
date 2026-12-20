import Discharge.Alerts
import Discharge.Truncated
import AnchorProjection

/-! `linearMoments l k M N`: for every l ≤ a < b, the source law on (a, b) has
E[k(x − a)] ≤ M and E[(k(x − a))²] ≤ N.

`moment_le_of` turns E[g] ≤ M into F(b) ≤ F(a) for an antiderivative F of
(g − M)·pdf with F(∞) = 0. If g(b) ≤ M then F decreases on [a, b]. Otherwise
F increases on [b, ∞), so F(b) ≤ 0 ≤ F(a). Here F(a) is a closed form in
φ(a/5) and Q(a/5).

That closed form must have the right sign for every a ≥ l, not just a = l.
Two monotonicity facts from Mills' bounds settle it. Q/φ decreases, and t·Q/φ
increases for t ≥ 1. So each closed form has a derivative that changes sign
at most once, and its sign at α = l/5 and at ∞ covers every α ≥ l/5
(`mean_tail`, `sq_tail`). -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory Real Set Filter Topology ProbabilityTheory

theorem Q_nn (t : ℝ) : 0 ≤ Q t := setIntegral_nonneg measurableSet_Ioi fun x _ => (phi_pos x).le

/-! ### Limits at ∞ -/

theorem tendsto_mul_phi : Tendsto (fun t => t * phi t) atTop (𝓝 0) := by
    have h := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1).const_mul (phi 0)
    rw [mul_zero] at h
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h ?_ ?_
    · filter_upwards [eventually_ge_atTop 0] with t ht using mul_nonneg ht (phi_pos t).le
    · filter_upwards [eventually_ge_atTop 2] with t ht
      rw [phi_exp, pow_one]
      have e : exp (-(t^2/2)) ≤ exp (-t) := exp_le_exp.mpr (by nlinarith)
      have p := (phi_pos 0).le
      calc t * (phi 0 * exp (-(t^2/2))) = phi 0 * (t * exp (-(t^2/2))) := by ring
        _ ≤ phi 0 * (t * exp (-t)) := by gcongr

theorem tendsto_Q : Tendsto Q atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_phi
        (Eventually.of_forall Q_nn) ?_
    filter_upwards [eventually_ge_atTop 1] with t ht
    exact (Q_le_phi_div (by linarith)).trans (div_le_self (phi_pos t).le ht)

theorem mul_Q_le {t : ℝ} (ht : 0 < t) : t * Q t ≤ phi t := by
    have := Q_le_phi_div ht
    rwa [le_div_iff₀ ht, mul_comm] at this

theorem tendsto_mul_Q : Tendsto (fun t => t * Q t) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_phi ?_ ?_
    · filter_upwards [eventually_ge_atTop 0] with t ht using mul_nonneg ht (Q_nn t)
    · filter_upwards [eventually_gt_atTop 0] with t ht using mul_Q_le ht

theorem tendsto_sq_Q : Tendsto (fun t => t^2 * Q t) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds tendsto_mul_phi ?_ ?_
    · exact Eventually.of_forall fun t => mul_nonneg (sq_nonneg t) (Q_nn t)
    · filter_upwards [eventually_gt_atTop 0] with t ht
      have := mul_le_mul_of_nonneg_left (mul_Q_le ht) ht.le
      nlinarith

/-! ### Monotonicity from the derivative -/

theorem le_lim_of_deriv {F f : ℝ → ℝ} {b L : ℝ} (hF : ∀ x, b ≤ x → HasDerivAt F (f x) x)
        (hf : ∀ x, b ≤ x → 0 ≤ f x) (hL : Tendsto F atTop (𝓝 L)) : F b ≤ L := by
    have m : MonotoneOn F (Ici b) := by
        apply monotoneOn_of_deriv_nonneg (convex_Ici b)
        · exact fun x hx => (hF x hx).continuousAt.continuousWithinAt
        · rw [interior_Ici]
          exact fun x hx => (hF x (le_of_lt hx)).differentiableAt.differentiableWithinAt
        · rw [interior_Ici]
          intro x hx
          rw [(hF x (le_of_lt hx)).deriv]
          exact hf x (le_of_lt hx)
    exact ge_of_tendsto hL (eventually_atTop.2 ⟨b, fun x hx => m left_mem_Ici hx hx⟩)

theorem le_of_deriv_Icc {F f : ℝ → ℝ} {a b : ℝ} (hab : a ≤ b)
        (hF : ∀ x, a ≤ x → x ≤ b → HasDerivAt F (f x) x)
        (hf : ∀ x, a ≤ x → x ≤ b → 0 ≤ f x) : F a ≤ F b := by
    have m : MonotoneOn F (Icc a b) := by
        apply monotoneOn_of_deriv_nonneg (convex_Icc a b)
        · exact fun x hx => (hF x hx.1 hx.2).continuousAt.continuousWithinAt
        · rw [interior_Icc]
          exact fun x hx => (hF x hx.1.le hx.2.le).differentiableAt.differentiableWithinAt
        · rw [interior_Icc]
          intro x hx
          rw [(hF x hx.1.le hx.2.le).deriv]
          exact hf x hx.1.le hx.2.le
    exact m (left_mem_Icc.2 hab) (right_mem_Icc.2 hab) hab

/-! ### Mills' ratio -/

/-- Q/φ decreases on (0, ∞). -/
theorem ratio_anti {s t : ℝ} (hs : 0 < s) (hst : s ≤ t) : Q t * phi s ≤ Q s * phi t := by
    have h : ∀ x, HasDerivAt (fun x => Q x / phi x)
            ((-phi x * phi x - Q x * (-(x * phi x))) / phi x ^ 2) x :=
        fun x => (hasDerivAt_Q x).div (hasDerivAt_phi x) (phi_pos x).ne'
    have m := le_of_deriv_Icc (F := fun x => -(Q x / phi x)) hst (fun x _ _ => (h x).neg)
        (fun x hx _ => by
            have p := phi_pos x
            have q := mul_Q_le (hs.trans_le hx)
            rw [neg_nonneg]
            exact div_nonpos_of_nonpos_of_nonneg (by nlinarith) (sq_nonneg _))
    simp only [neg_le_neg_iff] at m
    rwa [div_le_div_iff₀ (phi_pos t) (phi_pos s)] at m

/-- t·Q/φ increases on [1, ∞). -/
theorem xratio_mono {s t : ℝ} (hs : 1 ≤ s) (hst : s ≤ t) :
        s * Q s * phi t ≤ t * Q t * phi s := by
    have h : ∀ x, HasDerivAt (fun x => x * Q x / phi x)
            (((1 * Q x + x * (-phi x)) * phi x - x * Q x * (-(x * phi x))) / phi x ^ 2) x :=
        fun x => ((hasDerivAt_id' x).mul (hasDerivAt_Q x)).div (hasDerivAt_phi x) (phi_pos x).ne'
    have m := le_of_deriv_Icc hst (fun x _ _ => h x) (fun x hx _ => by
        have p := phi_pos x
        have q := Q_ge_mills (hs.trans hx)
        rw [div_le_iff₀ (by positivity)] at q
        exact div_nonneg (by nlinarith) (sq_nonneg _))
    rwa [div_le_div_iff₀ (phi_pos s) (phi_pos t)] at m

/-- L(t) = 5kφ(t) − (5kt + M)Q(t) ≤ 0 for every t ≥ α once it holds at α. -/
theorem mean_tail {k M α : ℝ} (hk : 0 < k) (hα : 0 < α)
        (h0 : 5*k*phi α - (5*k*α + M)*Q α ≤ 0) {t : ℝ} (ht : α ≤ t) :
        5*k*phi t - (5*k*t + M)*Q t ≤ 0 := by
    have hL : ∀ x, HasDerivAt (fun x => 5*k*phi x - (5*k*x + M)*Q x) (M*phi x - 5*k*Q x) x := by
        intro x
        have := ((hasDerivAt_phi x).const_mul (5*k)).sub
            ((((hasDerivAt_id' x).const_mul (5*k)).add_const M).mul (hasDerivAt_Q x))
        convert this using 1
        ring
    have t0 : 0 < t := hα.trans_le ht
    by_cases c : 5*k*Q t ≤ M*phi t
    · have lim : Tendsto (fun x => 5*k*phi x - (5*k*x + M)*Q x) atTop (𝓝 0) := by
          have := (tendsto_phi.const_mul (5*k)).sub
              ((tendsto_mul_Q.const_mul (5*k)).add (tendsto_Q.const_mul M))
          simp only [mul_zero, add_zero, sub_zero] at this
          exact this.congr fun x => by ring
      refine le_lim_of_deriv (F := fun x => 5*k*phi x - (5*k*x + M)*Q x) (fun x _ => hL x)
          (fun x hx => ?_) lim
      have r := ratio_anti t0 hx
      have px := phi_pos x
      have pt := phi_pos t
      have q := Q_nn x
      nlinarith [mul_le_mul_of_nonneg_right c px.le]
    · push_neg at c
      have m := le_of_deriv_Icc (F := fun x => -(5*k*phi x - (5*k*x + M)*Q x)) ht
          (fun x _ _ => (hL x).neg) (fun x hx hxt => ?_)
      · simp only at m
        linarith
      have r := ratio_anti (hα.trans_le hx) hxt
      have px := phi_pos x
      have pt := phi_pos t
      nlinarith [mul_le_mul_of_nonneg_right c.le px.le]

/-- S(t) = tφ(t) − (1 + t² − n)Q(t) ≥ 0 for every t ≥ α ≥ 1 once it holds at α. -/
theorem sq_tail {n α : ℝ} (hα : 1 ≤ α) (h0 : 0 ≤ α*phi α - (1 + α^2 - n)*Q α) {t : ℝ}
        (ht : α ≤ t) : 0 ≤ t*phi t - (1 + t^2 - n)*Q t := by
    have hS : ∀ x, HasDerivAt (fun x => x*phi x - (1 + x^2 - n)*Q x)
            ((2 - n)*phi x - 2*x*Q x) x := by
        intro x
        have := ((hasDerivAt_id' x).mul (hasDerivAt_phi x)).sub
            ((((hasDerivAt_pow 2 x).const_add 1).sub_const n).mul (hasDerivAt_Q x))
        convert this using 1
        push_cast
        ring
    have t1 : 1 ≤ t := hα.trans ht
    by_cases c : (2 - n)*phi t ≤ 2*t*Q t
    · have lim : Tendsto (fun x => -(x*phi x - (1 + x^2 - n)*Q x)) atTop (𝓝 0) := by
          have := ((tendsto_mul_phi.sub tendsto_Q).sub tendsto_sq_Q).add (tendsto_Q.const_mul n)
          simp only [mul_zero, add_zero, sub_zero] at this
          have h := this.neg
          rw [neg_zero] at h
          exact h.congr fun x => by ring
      have m := le_lim_of_deriv (b := t) (F := fun x => -(x*phi x - (1 + x^2 - n)*Q x))
          (fun x _ => (hS x).neg) (fun x hx => ?_) lim
      · simp only at m
        linarith
      have r := xratio_mono t1 hx
      have px := phi_pos x
      have pt := phi_pos t
      have q := Q_nn x
      nlinarith [mul_le_mul_of_nonneg_right c px.le]
    · push_neg at c
      have m := le_of_deriv_Icc (F := fun x => x*phi x - (1 + x^2 - n)*Q x) ht
          (fun x _ _ => hS x) (fun x hx hxt => ?_)
      · linarith
      have r := xratio_mono (hα.trans hx) hxt
      have px := phi_pos x
      have pt := phi_pos t
      nlinarith [mul_le_mul_of_nonneg_right c.le px.le]

theorem lin_phi_le {t E : ℝ} (h : exp (-(t^2/2)) ≤ E) : phi t ≤ 0.398942281 * E := by
    rw [phi_exp]
    exact mul_le_mul phi_zero_lt.le h (exp_pos _).le (by norm_num)

theorem lin_le_phi {t E : ℝ} (h : E ≤ exp (-(t^2/2))) (hE : 0 ≤ E) : 0.39894228 * E ≤ phi t := by
    rw [phi_exp]
    exact mul_le_mul phi_zero_gt.le h hE (phi_pos 0).le

/-! ### Moments of the source law on (a, b) -/

theorem pdf_continuous : Continuous (gaussianPDFReal 0 25) := by
    rw [show gaussianPDFReal 0 25 = fun x => phi 0 / 5 * exp (-(x^2/50)) from
        funext source_pdf_exp]
    fun_prop

theorem moment_le_of {a b M : ℝ} {g F : ℝ → ℝ} (hab : a < b) (gc : Continuous g)
        (g0 : ∀ x, a ≤ x → 0 ≤ g x) (gm : ∀ x y, a ≤ x → x ≤ y → g x ≤ g y)
        (hF : ∀ x, HasDerivAt F (gaussianPDFReal 0 25 x * (g x - M)) x)
        (hlim : Tendsto F atTop (𝓝 0)) (hFa : 0 ≤ F a) :
        moment a b g ≤ ENNReal.ofReal (source.real (Ioo a b) * M) := by
    have pdf0 : ∀ x, 0 ≤ gaussianPDFReal 0 25 x := fun x => gaussianPDFReal_nonneg 0 25 x
    have int : IntegrableOn g (Ioo a b) source :=
        (gc.continuousOn.integrableOn_compact isCompact_Icc).mono_set Ioo_subset_Icc_self
    have e1 : moment a b g = ENNReal.ofReal (∫ x in Ioo a b, g x ∂source) := by
        unfold moment
        rw [ofReal_integral_eq_lintegral_ofReal int]
        exact (ae_restrict_iff' measurableSet_Ioo).2 (Eventually.of_forall fun x hx => g0 x hx.1.le)
    rw [e1]
    apply ENNReal.ofReal_le_ofReal
    have e2 : (∫ x in Ioo a b, g x ∂source) - source.real (Ioo a b) * M = F b - F a := by
        have c : (∫ _ in Ioo a b, M ∂source) = source.real (Ioo a b) * M := by
            rw [setIntegral_const, smul_eq_mul]
        rw [← c, ← integral_sub int (integrable_const M).integrableOn,
            setIntegral_source _ measurableSet_Ioo, ← integral_Ioc_eq_integral_Ioo,
            ← intervalIntegral.integral_of_le hab.le,
            intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hF x)
                ((pdf_continuous.mul (gc.sub continuous_const)).intervalIntegrable _ _)]
    rcases le_or_gt (g b) M with h | h
    · have m := le_of_deriv_Icc (F := fun x => -F x) hab.le (fun x _ _ => (hF x).neg)
          (fun x hx hxb => by
              have := gm x b hx hxb
              nlinarith [pdf0 x])
      simp only at m
      linarith
    · have m := le_lim_of_deriv (b := b) (fun x _ => hF x)
          (fun x hx => mul_nonneg (pdf0 x) (by linarith [gm b x hab.le hx])) hlim
      linarith

theorem hasDerivAt_phi5 (x : ℝ) : HasDerivAt (fun x => phi (x/5)) (-(x/5 * phi (x/5)) / 5) x := by
    have := (hasDerivAt_phi (x/5)).comp x ((hasDerivAt_id' x).div_const 5)
    convert this using 1
    ring

theorem hasDerivAt_Q5 (x : ℝ) : HasDerivAt (fun x => Q (x/5)) (-phi (x/5) / 5) x := by
    have := (hasDerivAt_Q (x/5)).comp x ((hasDerivAt_id' x).div_const 5)
    convert this using 1
    ring

theorem pdf_eq (x : ℝ) : gaussianPDFReal 0 25 x = phi (x/5) / 5 := by
    rw [source_pdf, show (5:ℝ)⁻¹ * x = x/5 by ring]

theorem tendsto_div5 : Tendsto (fun x : ℝ => x/5) atTop atTop :=
    tendsto_id.atTop_div_const (by norm_num)

theorem linear_moments {l k M N : ℝ} (hl : 5 ≤ l) (hk : 0 < k)
        (hL : 5*k*phi (l/5) - (5*k*(l/5) + M)*Q (l/5) ≤ 0)
        (hS : 0 ≤ (l/5)*phi (l/5) - (1 + (l/5)^2 - N/(25*k^2))*Q (l/5)) :
        linearMoments l k M N := by
    intro a b ha hab
    have hα : l/5 ≤ a/5 := by linarith
    have l1 : 1 ≤ l/5 := by linarith
    have lp := tendsto_phi.comp tendsto_div5
    have lq := tendsto_Q.comp tendsto_div5
    refine ⟨?_, ?_⟩
    · refine moment_le_of (F := fun x => -5*k*phi (x/5) + (k*a + M)*Q (x/5)) hab (by fun_prop)
          (fun x hx => by nlinarith) (fun x y hx hxy => by nlinarith) (fun x => ?_) ?_ ?_
      · have := ((hasDerivAt_phi5 x).const_mul (-5*k)).add ((hasDerivAt_Q5 x).const_mul (k*a + M))
        convert this using 1
        rw [pdf_eq]
        ring
      · have := (lp.const_mul (-5*k)).add (lq.const_mul (k*a + M))
        simp only [mul_zero, add_zero] at this
        exact this
      · have := mean_tail hk (by linarith) hL hα
        simp only
        nlinarith
    · refine moment_le_of (g := fun x => (k*(x-a))^2)
          (F := fun x => k^2*((10*a - 5*x)*phi (x/5) - (25 + a^2)*Q (x/5)) + N*Q (x/5))
          hab (by fun_prop) (fun x _ => sq_nonneg _)
          (fun x y hx hxy => by
              have : 0 ≤ k*(x-a) := mul_nonneg hk.le (by linarith)
              exact pow_le_pow_left₀ this (by nlinarith) 2)
          (fun x => ?_) ?_ ?_
      · have := (((((hasDerivAt_id' x).const_mul (-5)).const_add (10*a)).mul (hasDerivAt_phi5 x)).sub
            ((hasDerivAt_Q5 x).const_mul (25 + a^2))).const_mul (k^2) |>.add
            ((hasDerivAt_Q5 x).const_mul N)
        convert this using 1
        · funext y
          simp only [Pi.add_apply, Pi.sub_apply, Pi.mul_apply]
          ring
        rw [pdf_eq]
        ring
      · have lxp := (tendsto_mul_phi.comp tendsto_div5)
        have := ((((lp.const_mul (10*a)).sub (lxp.const_mul 25)).sub
            (lq.const_mul (25 + a^2))).const_mul (k^2)).add (lq.const_mul N)
        simp only [mul_zero, sub_zero, add_zero] at this
        refine this.congr fun x => ?_
        simp only [Function.comp]
        ring
      · have := sq_tail (n := N/(25*k^2)) l1 hS hα
        have k2 : 0 < 25*k^2 := by positivity
        have e : 25*k^2*((a/5)*phi (a/5) - (1 + (a/5)^2 - N/(25*k^2))*Q (a/5)) =
                k^2*((10*a - 5*a)*phi (a/5) - (25 + a^2)*Q (a/5)) + N*Q (a/5) := by
            field_simp
            ring
        simp only
        rw [← e]
        positivity

end Witsenhausen.Anchor.Discharge
