import AnchorOuterTest

/-! Location and moments for the final same-group observation integral. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud.Outer

structure Same (A B : Cloud) (l r u v b : ℝ) : Prop extends Joint A B l r u v where
    testL : l ≤ -b
    testR : b ≤ r
    pos : 0 ≤ b

variable {A B : Cloud} {l r u v b t y : ℝ}

theorem wide_spread_small (w : A.Within l r) (e : r-l ≤ 0.412) (y : ℝ) :
        A.spread y ≤ 0.042436 := by
    linarith only [w.spread y,pow_le_pow_left₀ (sub_nonneg.mpr w.lt) e 2]

theorem wide_step (w : A.Within l r) (e : r-l ≤ 0.412) (t y : ℝ) :
        A.predict t - A.predict y ≤ 0.042436*|y-t| := by
    rcases le_total t y with f|f
    · exact le_trans (sub_nonpos.mpr (A.predict_mono f)) (by positivity)
    rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr f)]
    apply (w.increment f).trans
    exact mul_le_mul_of_nonneg_right (by
        linarith only [pow_le_pow_left₀ (sub_nonneg.mpr w.lt) e 2]) (sub_nonneg.mpr f)

theorem Joint.log_low (h : Joint A B l r u v) (t y : ℝ) :
        A.odds B t + (y-t)*(B.predict t-A.predict t) - 0.042436*(y-t)^2/2 ≤
        A.odds B y := by
    let f (z : ℝ) := A.odds B z + 0.042436*z^2/2
    let g (z : ℝ) := B.predict z-A.predict z + 0.042436*z
    have j (z : ℝ) : HasDerivAt f (g z) z := by
        apply ((A.odds_deriv B z).add
            ((((hasDerivAt_id' z).pow 2).const_mul 0.042436).div_const 2)).congr_deriv
        norm_num [g]
        ring
    have k (z : ℝ) : HasDerivAt g (B.spread z-A.spread z+0.042436) z := by
        simpa only [mul_one] using ((B.predict_deriv z).sub (A.predict_deriv z)).add
            ((hasDerivAt_id' z).const_mul 0.042436)
    have p : ConvexOn ℝ (Icc (min t y) (max t y)) f :=
        convex_slope j k fun z _ => by
            linarith only [B.spread_nn z,wide_spread_small h.left h.zone.left z]
    have o := tangent p ⟨min_le_left _ _,le_max_left _ _⟩
        ⟨min_le_right _ _,le_max_right _ _⟩ (j t)
    unfold f g at o
    linarith only [o]

theorem Joint.log_high (h : Joint A B l r u v) (t y : ℝ) :
        A.odds B y ≤ A.odds B t + (y-t)*(B.predict t-A.predict t) +
            0.042436*(y-t)^2/2 := by
    have e := h.reverse.log_low (-t) (-y)
    simp only [odds,den_mirror,predict_mirror,reflect,neg_neg] at e
    unfold odds
    linarith only [e]

namespace Same

variable (s : Same A B l r u v b)
include s

theorem basic : -0.412 ≤ l ∧ r ≤ 0.412 ∧ 0 ≤ r ∧ 7 ≤ u ∧ v ≤ 9.75 ∧ b^2 ≤ 0.042436 := by
    have h : b ≤ 0.206 := by linarith [s.zone.left,s.testL,s.testR]
    refine ⟨by linarith [s.zone.left,s.testR,s.pos],by linarith [s.zone.left,s.testL,s.pos],
        s.pos.trans s.testR,by linarith [s.zone.gap,s.pos,s.testR],
        by linarith [s.zone.span,s.testL,s.pos],?_⟩
    linarith only [pow_le_pow_left₀ s.pos h 2]

theorem crossing_at (cells : SameCells) :
        ∃ t ∈ Icc (1.98:ℝ) 6.125, A.odds B t = 0 := by
    obtain ⟨a,c,d,e,f,_⟩ := s.basic
    have low : B.mass*phi (9.75-6.125) ≤ B.den 6.125 := by
        rw [← integral_const_mass]
        apply integral_mono_ae (integrable_const _) (B.den_int _)
        filter_upwards [s.right.bound] with x hx
        apply phi_mono
        rw [abs_of_nonneg (by norm_num : (0:ℝ) ≤ 9.75-6.125)]
        exact abs_le.mpr ⟨by linarith [hx.2],by linarith [hx.1]⟩
    have high : A.den 6.125 ≤ A.mass*phi (6.125-0.412) := by
        refine (A.den_upper _).trans (mul_le_mul_of_nonneg_left (phi_mono ?_) A.mass_pos.le)
        rw [abs_of_nonneg (by norm_num : (0:ℝ) ≤ 6.125-0.412)]
        exact le_trans (by linarith [(s.left.predict 6.125).2]) (le_abs_self _)
    have k : A.den 6.125 ≤ B.den 6.125 := by
        refine high.trans (le_trans ?_ low)
        exact (mul_le_mul_of_nonneg_right s.zone.small (phi_pos _).le).trans
            (by linarith only [mul_le_mul_of_nonneg_left cells.cross B.mass_pos.le])
    have near : B.den (r+1.98) ≤ A.den (r+1.98) := by
        have m := B.den_far (v := r) (d := 7)
            (s.right.bound.mono fun z hz => by linarith [hz.1,s.zone.gap])
            (by norm_num : (1.98:ℝ) ≤ 7)
        have w := s.left.enlarge (show r+ -0.412 ≤ l by linarith [s.zone.left])
            (show r ≤ r+0 by linarith)
        have t := w.den_near (x := 1.98) (by norm_num)
        rw [sub_neg_eq_add] at t
        exact m.trans ((mul_le_mul_of_nonneg_right s.zone.large (phi_pos _).le).trans
            (by linarith only [t,mul_le_mul_of_nonneg_left cells.near A.mass_pos.le]))
    have j : A.odds B (r+1.98) ≤ 0 :=
        sub_nonpos.mpr (Real.log_le_log (B.den_pos _) near)
    have i : 0 ≤ A.odds B 6.125 :=
        sub_nonneg.mpr (Real.log_le_log (A.den_pos _) k)
    have m : Continuous (A.odds B) :=
        continuous_iff_continuousAt.mpr fun x => (A.odds_deriv B x).continuousAt
    obtain ⟨x,hx,w⟩ := intermediate_value_Icc (show r+1.98 ≤ 6.125 by linarith)
        m.continuousOn (show (0:ℝ) ∈ Icc (A.odds B (r+1.98)) (A.odds B 6.125) from ⟨j,i⟩)
    exact ⟨x,⟨by linarith [hx.1],hx.2⟩,w⟩

theorem second_bounds (y : ℝ) :
        A.second y ∈ Icc (0:ℝ) (0.412^2) ∧ B.second y ∈ Icc (7^2:ℝ) 100 := by
    obtain ⟨a,c,_,e,f,_⟩ := s.basic
    have i := second_range (L := 0) (H := 0.412) (s.left.bound.mono fun x hx =>
        ⟨by simp [sq_nonneg],by
            nlinarith only [mul_nonneg (sub_nonneg.mpr (a.trans hx.1))
                (sub_nonneg.mpr (hx.2.trans c))]⟩) y
    have j := second_range (L := 7) (H := 10) (s.right.bound.mono fun x hx =>
        ⟨pow_le_pow_left₀ (by norm_num) (e.trans hx.1) 2,
            pow_le_pow_left₀ (by linarith [hx.1]) (by linarith [hx.2]) 2⟩) y
    norm_num at i j ⊢
    exact ⟨i,j⟩

theorem share_neg (p : A.odds B t = 0) (k : 1.98 ≤ t) (h : y < 0) :
        A.share B y ≤ Real.exp (7*(y-t)) := by
    have m := odds_lower (A := A) (B := B) (d := 7) (by linarith : y ≤ t)
        fun x _ => s.zone.gap.trans (sub_le_sub (s.right.predict x).1 (s.left.predict x).2)
    rw [share_eq]
    refine (div_le_self (Real.exp_pos _).le (le_add_of_nonneg_right
        (Real.exp_pos _).le)).trans ?_
    exact Real.exp_le_exp.mpr (by linarith only [m,p])

end Same

end Cloud.Outer

end

end Witsenhausen.Anchor
