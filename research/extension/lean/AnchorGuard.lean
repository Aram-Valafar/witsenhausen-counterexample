import AnchorProjection

/-! For a low-risk entering action a density crossing cannot be too close
on the heavy side. The bound uses an actual crossing before the tested
observation and the one-sided Gaussian mass after 2.1. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

variable {A B C : Cloud} {g : ℝ → ℝ} {v t l r d e y h : ℝ}

theorem Cloud.Side.earlier (w : Side A B C g v l r d e)
        (p : A.den (v+t) ≤ B.den (v+t)) :
        ∃ x ≤ t, B.den (v+x) = A.den (v+x) := by
    have o : 0 ≤ A.odds B (v+t) :=
        sub_nonneg.mpr ((Real.log_le_log_iff (A.den_pos _) (B.den_pos _)).mpr p)
    let b := v+t - A.odds B (v+t)/(d-r)
    have j := sub_pos.mpr w.gap
    have u : b ≤ v+t := sub_le_self _ (div_nonneg o j.le)
    have s := odds_lower u (fun x _ => w.odds_floor x)
    rw [show v+t-b = A.odds B (v+t)/(d-r) by unfold b;ring,
        mul_div_cancel₀ _ j.ne'] at s
    have cont : Continuous (A.odds B) :=
        continuous_iff_continuousAt.mpr fun x => (A.odds_deriv B x).continuousAt
    obtain ⟨x,ix,k⟩ := intermediate_value_Icc u cont.continuousOn
        (show (0:ℝ) ∈ Icc (A.odds B b) (A.odds B (v+t)) from ⟨by linarith,o⟩)
    have f := A.odds_exp B x
    rw [k,Real.exp_zero] at f
    exact ⟨x-v,by linarith [ix.2],by rw [add_sub_cancel];exact
        (div_eq_one_iff_eq (A.den_pos _).ne').mp f.symm⟩

theorem upper_tail_risk (m : Moderate g) (u : Monotone g) (v : ℝ)
        (hh : 0 ≤ h) (e : h ≤ err g v 2.1) :
        noise.real (Ioi 2.1) * h^2 ≤ risk g v := by
    have i := risk_integrable m v
    have t : (∫ _ in Ioi (2.1:ℝ), h^2 ∂noise) ≤
            ∫ z in Ioi (2.1:ℝ), (g (v+z)-v)^2 ∂noise := by
        apply setIntegral_mono_on (integrable_const _).integrableOn i.integrableOn
            measurableSet_Ioi
        intro z hz
        exact pow_le_pow_left₀ hh (e.trans
            (sub_le_sub_right (u (add_le_add_left (mem_Ioi.mp hz).le _)) _)) 2
    rw [setIntegral_const, smul_eq_mul] at t
    exact t.trans (setIntegral_le_integral i (.of_forall fun _ => sq_nonneg _))

theorem monotone_reflect (m : Monotone g) : Monotone (reflect g) :=
    fun _ _ h => neg_le_neg (m (neg_le_neg h))

structure Guard (l r d e P G H : ℝ) : Prop where
    width : r-l ≤ 1.9
    start : 1.9 ≤ d-r
    light : ∀ v ∈ Icc l r, P*phi (d-v-1.9) ≤ phi (1.9-(l-v))
    debit : Opposite (d-l) (l-r) P G 2.1
    gap : 0 ≤ G ∧ G ≤ l-e
    heavy : ∀ x ∈ Icc (l-r) 0, ∀ s : ℝ, 0.2 ≤ s →
        0 ≤ lowerMean x G G s ∧ H < noise.real (Ioi 2.1)*(lowerMean x G G s)^2

variable {G H : ℝ}

theorem Guard.right (z : Guard l r d e (B.mass/A.mass) G H)
        (w : Strip A B C g l r d e) (u : v ∈ Icc l r) :
        B.den (v+1.9) ≤ A.den (v+1.9) := by
    obtain ⟨l₁,r₁⟩ := u
    have p := w.side v
    apply (B.den_far p.ahead (by linarith [z.start] : 1.9 ≤ d-v)).trans
    apply le_trans _ (p.within.den_near (by linarith [z.width] : r-v ≤ 1.9))
    have t := mul_le_mul_of_nonneg_left (z.light v ⟨l₁,r₁⟩) A.mass_pos.le
    rwa [← mul_assoc, mul_div_cancel₀ _ A.mass_pos.ne'] at t

theorem Guard.left (z : Guard l r d e (B.mass/A.mass) G H)
        (w : Strip A B C g l r d e) (m : Moderate g) (y : Monotone g) (p : risk g l ≤ H)
        (u : l ≤ v) : C.mirror.den (-v+1.9) ≤ A.mirror.den (-v+1.9) := by
    by_contra! j
    have s := w.mirror.side (-l)
    obtain ⟨t,lt,k⟩ := s.earlier (t := l-v+1.9) (by
        rw [show -l+(l-v+1.9) = -v+1.9 by ring]
        exact j.le)
    have f := w.mirror.within.predict (-l+t)
    have b : err A.mirror.predict (-l) t ∈ Icc (l-r) 0 := by
        unfold err
        exact ⟨by linarith [f.1],by linarith [f.2]⟩
    have q := z.heavy _ b (2.1-t) (by linarith)
    have r₀ : -l - -l ≤ 2.1 := by linarith
    have d₀ : Opposite (-l - -d) (-r - -l) (B.mirror.mass/A.mirror.mass) G 2.1 := by
        rw [mass_mirror,mass_mirror,show -l - -d = d-l by ring,show -r - -l = l-r by ring]
        exact z.debit
    have g₀ : -l - -l ≤ G := by linarith [z.gap.1]
    have f₁ := s.negative_debit d₀ le_rfl r₀ g₀ le_rfl
    have f₂ := s.negative_bound k (show t ≤ 2.1 by linarith)
        g₀ (by linarith [z.gap.2]) (by linarith [z.gap.2] : G ≤ -e - -l - (-l - -l)) f₁
    have bnd := upper_tail_risk m.reflect (monotone_reflect y) (-l) q.1 f₂
    simp only [risk_reflect m.measurable,neg_neg] at bnd
    exact q.2.not_ge (bnd.trans p)

end

end Witsenhausen.Anchor
