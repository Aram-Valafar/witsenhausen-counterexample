import AnchorLayers

/-! Bounds on the crossing, log odds and second moments for the kernel
of two tests from one population. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

theorem tangent {f : ℝ → ℝ} {l r x y d : ℝ} (p : ConvexOn ℝ (Icc l r) f)
        (h : x ∈ Icc l r) (k : y ∈ Icc l r) (j : HasDerivAt f d x) :
        f x + (y-x)*d ≤ f y := by
    rcases lt_trichotomy x y with u|u|u
    · have e := p.le_slope_of_hasDerivAt h k u j
      rw [slope_def_field,le_div_iff₀ (sub_pos.mpr u)] at e
      linarith only [e]
    · rw [u,sub_self,zero_mul,add_zero]
    have e := p.slope_le_of_hasDerivAt k h u j
    rw [slope_def_field,div_le_iff₀ (sub_pos.mpr u)] at e
    linarith only [e]

namespace Cloud

structure Same (A B : Cloud) (l r u v b : ℝ) : Prop extends Two A B l r u v where
    ratio : A.mass ≤ 8000*B.mass
    testL : l ≤ -b
    testR : b ≤ r
    pos : 0 ≤ b

variable {A B : Cloud} {l r u v b t y : ℝ}

theorem Within.spread_small (w : A.Within l r) (e : r-l ≤ 0.362) (y : ℝ) :
        A.spread y ≤ 0.032761 := by
    linarith only [w.spread y,pow_le_pow_left₀ (sub_nonneg.mpr w.lt) e 2]

theorem Within.step (w : A.Within l r) (e : r-l ≤ 0.362) (t y : ℝ) :
        A.predict t - A.predict y ≤ 0.032761*|y-t| := by
    rcases le_total t y with f|f
    · exact le_trans (sub_nonpos.mpr (A.predict_mono f)) (by positivity)
    rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr f)]
    apply (w.increment f).trans
    exact mul_le_mul_of_nonneg_right (by
        linarith only [pow_le_pow_left₀ (sub_nonneg.mpr w.lt) e 2]) (sub_nonneg.mpr f)

theorem Two.log_low (h : Two A B l r u v) (t y : ℝ) :
        A.odds B t + (y-t)*(B.predict t-A.predict t) - 0.032761*(y-t)^2/2 ≤
        A.odds B y := by
    let f (z : ℝ) := A.odds B z + 0.032761*z^2/2
    let g (z : ℝ) := B.predict z-A.predict z + 0.032761*z
    have j (z : ℝ) : HasDerivAt f (g z) z := by
        apply ((A.odds_deriv B z).add
            ((((hasDerivAt_id' z).pow 2).const_mul 0.032761).div_const 2)).congr_deriv
        norm_num [g]
        ring
    have k (z : ℝ) : HasDerivAt g (B.spread z-A.spread z+0.032761) z := by
        simpa only [mul_one] using ((B.predict_deriv z).sub (A.predict_deriv z)).add
            ((hasDerivAt_id' z).const_mul 0.032761)
    have p : ConvexOn ℝ (Icc (min t y) (max t y)) f :=
        convex_slope j k fun z _ => by
            linarith only [B.spread_nn z,h.left.spread_small h.zone.left z]
    have o := tangent p ⟨min_le_left _ _,le_max_left _ _⟩
        ⟨min_le_right _ _,le_max_right _ _⟩ (j t)
    unfold f g at o
    linarith only [o]

theorem Two.log_high (h : Two A B l r u v) (t y : ℝ) :
        A.odds B y ≤ A.odds B t + (y-t)*(B.predict t-A.predict t) +
            0.032761*(y-t)^2/2 := by
    have e := h.reverse.log_low (-t) (-y)
    simp only [odds,den_mirror,predict_mirror,reflect,neg_neg] at e
    unfold odds
    linarith only [e]

namespace Same

variable (s : Same A B l r u v b)
include s

theorem basic : -0.362 ≤ l ∧ r ≤ 0.362 ∧ 0 ≤ r ∧ 5.125 ≤ u ∧ v ≤ 10 ∧ b^2 ≤ 0.032761 := by
    have h : b ≤ 0.181 := by linarith [s.zone.left,s.testL,s.testR]
    refine ⟨by linarith [s.zone.left,s.testR,s.pos],by linarith [s.zone.left,s.testL,s.pos],
        s.pos.trans s.testR,by linarith [s.zone.gap,s.pos,s.testR],
        by linarith [s.zone.span,s.testL,s.pos],?_⟩
    linarith only [pow_le_pow_left₀ s.pos h 2]

theorem crossing_at (z : 8000*phi (6.125-0.362) ≤ phi (10-6.125)) :
        ∃ t ∈ Icc (1.57:ℝ) 6.125, A.odds B t = 0 := by
    obtain ⟨a,c,d,e,f,_⟩ := s.basic
    have low : B.mass*phi (10-6.125) ≤ B.den 6.125 := by
        rw [← integral_const_mass]
        apply integral_mono_ae (integrable_const _) (B.den_int _)
        filter_upwards [s.right.bound] with x hx
        apply phi_mono
        rw [abs_of_nonneg (by norm_num : (0:ℝ) ≤ 10-6.125)]
        exact abs_le.mpr ⟨by linarith [hx.2],by linarith [hx.1]⟩
    have high : A.den 6.125 ≤ A.mass*phi (6.125-0.362) := by
        refine (A.den_upper _).trans (mul_le_mul_of_nonneg_left (phi_mono ?_) A.mass_pos.le)
        rw [abs_of_nonneg (by norm_num : (0:ℝ) ≤ 6.125-0.362)]
        exact le_trans (by linarith [(s.left.predict 6.125).2]) (le_abs_self _)
    have k : A.den 6.125 ≤ B.den 6.125 := by
        refine high.trans (le_trans ?_ low)
        exact (mul_le_mul_of_nonneg_right s.ratio (phi_pos _).le).trans
            (by linarith only [mul_le_mul_of_nonneg_left z B.mass_pos.le])
    have j : A.odds B (r+1.57) ≤ 0 :=
        sub_nonpos.mpr (Real.log_le_log (B.den_pos _) s.test)
    have i : 0 ≤ A.odds B 6.125 :=
        sub_nonneg.mpr (Real.log_le_log (A.den_pos _) k)
    have m : Continuous (A.odds B) :=
        continuous_iff_continuousAt.mpr fun x => (A.odds_deriv B x).continuousAt
    obtain ⟨x,hx,w⟩ := intermediate_value_Icc (show r+1.57 ≤ 6.125 by linarith)
        m.continuousOn (show (0:ℝ) ∈ Icc (A.odds B (r+1.57)) (A.odds B 6.125) from ⟨j,i⟩)
    exact ⟨x,⟨by linarith [hx.1],hx.2⟩,w⟩

theorem second_bounds (y : ℝ) :
        A.second y ∈ Icc (0:ℝ) (0.362^2) ∧ B.second y ∈ Icc (5.125^2:ℝ) 100 := by
    obtain ⟨a,c,_,e,f,_⟩ := s.basic
    have i : A.second y ≤ 0.362^2 := by
        have h := A.raw_mono (moderate_pow 2) (moderate_const (0.362^2)) (y := y)
            (s.left.bound.mono fun x hx => by
                nlinarith only [mul_nonneg (sub_nonneg.mpr (a.trans hx.1))
                    (sub_nonneg.mpr (hx.2.trans c))])
        rw [← den_mul_second,raw_const,mul_comm,mul_le_mul_iff_left₀ (A.den_pos _)] at h
        exact h
    have j : B.second y ≤ 100 := by
        have h := B.raw_mono (moderate_pow 2) (moderate_const 100) (y := y)
            (s.right.bound.mono fun x hx => by
                nlinarith only [pow_le_pow_left₀ (show 0 ≤ x by linarith [hx.1])
                    (hx.2.trans f) 2])
        rw [← den_mul_second,raw_const,mul_comm,mul_le_mul_iff_left₀ (B.den_pos _)] at h
        exact h
    have l := A.spread_nn y
    have r := B.spread_nn y
    unfold spread at l r
    have p := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 5.125)
        (e.trans (s.right.predict y).1) 2
    exact ⟨⟨by linarith [sq_nonneg (A.predict y)],i⟩,⟨by linarith,j⟩⟩

end Same

end Cloud

end

end Witsenhausen.Anchor
