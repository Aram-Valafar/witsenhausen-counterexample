import AnchorTwoClouds

/-! The scalar mixture score in the original observation variable. The
positive and negative parts use different bounds on the likelihood share.
Stein's identity removes the derivative of the posterior difference. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

def mixPolynomial (d z : ℝ) := (z^2-1)*(d-0.412)-1.648*max (1-z^2) 0-z*(1+z^2)

def mixFloor (d t z : ℝ) :=
    let f := mixPolynomial d z
    if 0 ≤ f then Real.exp (min ((d+0.824)*(z-t)) 0)/2*d*f
    else Real.exp (min (d*(z-t)) 0)*(d+0.824)*f

/-- Two scalar arguments. This is the unscaled lower integrated in
MIXTURE_SCORE, retaining the actual upper displacement d + 0.824. -/
def MixtureCells : Prop := ∀ d ∈ Icc (5.125:ℝ) 10, ∀ t ∈ Icc (1.57:ℝ) (d+0.362-1.57),
    0 < ∫ z, mixFloor d t z ∂noise

theorem mixFloor_le {d t z b j w : ℝ} (h : 5.125 ≤ d)
        (a : d ≤ j) (c : j ≤ d+0.824)
        (p : Real.exp (min ((d+0.824)*(z-t)) 0)/2 ≤ b)
        (q : b ≤ Real.exp (min (d*(z-t)) 0))
        (e : (d-0.412)*j ≤ w) (f : w ≤ (d+1.236)*j) :
        mixFloor d t z ≤ (z^2-1)*(b*w) - z*(1+z^2)*(b*j) := by
    have o : 0 ≤ b := le_trans (by positivity) p
    have i : 0 ≤ j := by linarith
    have l : j*mixPolynomial d z ≤ (z^2-1)*w - z*(1+z^2)*j := by
        unfold mixPolynomial
        rcases le_total (z^2) 1 with k|k
        · rw [max_eq_left (sub_nonneg.mpr k)]
          linarith only [mul_le_mul_of_nonpos_left f (sub_nonpos.mpr k)]
        rw [max_eq_right (sub_nonpos.mpr k)]
        linarith only [mul_le_mul_of_nonneg_left e (sub_nonneg.mpr k)]
    calc
        _ ≤ b*j*mixPolynomial d z := by
            unfold mixFloor
            dsimp only
            split
            · exact mul_le_mul_of_nonneg_right
                (mul_le_mul p a (by linarith) o) (by assumption)
            · exact mul_le_mul_of_nonpos_right (mul_le_mul q c i (by positivity))
                (le_of_not_ge (by assumption))
        _ ≤ _ := by linarith only [mul_le_mul_of_nonneg_left l o]

namespace Cloud

def mixScore (A B : Cloud) (a z : ℝ) :=
    let y := a+z
    let j := B.predict y - A.predict y
    let w := B.second y - A.second y - 2*a*j
    (z^2-1)*(A.share B y*w) - z*(1+z^2)*(A.share B y*j)

variable {A B : Cloud} {l r u v a : ℝ}

theorem Two.mixScore_lower (h : Two A B l r u v) (m : MixtureCells)
        (k : a ∈ Icc l r) (i : Integrable (A.mixScore B a) noise) :
        0 ≤ ∫ z, A.mixScore B a z ∂noise := by
    obtain ⟨b,hb,p⟩ := h.crossing
    have s : u-r ≤ 10 := by linarith [h.zone.span,h.left.lt,h.right.lt]
    have o := m (u-r) ⟨h.zone.gap,s⟩ (b-a)
        ⟨by linarith [hb.1,k.2],by linarith [hb.2,k.1,h.zone.left]⟩
    have j : Integrable (mixFloor (u-r) (b-a)) noise := by
        by_contra g
        exact o.ne' (integral_undef g)
    apply o.le.trans
    apply integral_mono j i
    intro z
    have t := h.share_bound p (a+z)
    rw [show a+z-b = z-(b-a) by ring] at t
    exact mixFloor_le h.zone.gap (h.predict_gap _) (h.predict_cap _) t.1 t.2
        (h.secant_lo k _) (h.secant_hi k _)

theorem mixScore_point (A B : Cloud) (a z : ℝ) :
        let f := err (A.merge B).predict a z
        let g := err A.predict a z
        let h := (A.merge B).spread (a+z) - A.spread (a+z)
        A.mixScore B a z = 2*(psi z f-psi z g) +
            ((2*z*(f-g) + (z^2-1)*h) - z*((z^2-1)*(f-g))) := by
    dsimp only [mixScore,err,psi]
    rw [mul_sub (A.share B _),mul_left_comm (A.share B _) (2*a),
        ← share_second,← share_predict, spread, spread]
    ring

theorem mixScore_integral (h : A.Within l r) (k : B.Within u v) (a : ℝ) :
        Integrable (A.mixScore B a) noise ∧
        (∫ z, A.mixScore B a z ∂noise) =
            curvature (A.merge B).predict a - curvature A.predict a := by
    let F := err (A.merge B).predict a
    let G := err A.predict a
    let J (z : ℝ) := (A.merge B).spread (a+z) - A.spread (a+z)
    let Q (z : ℝ) := (z^2-1)*(F z-G z)
    let P (z : ℝ) := 2*z*(F z-G z)+(z^2-1)*J z
    have f : Moderate F := (h.merge k).bounded_predict.err a
    have g : Moderate G := h.bounded_predict.err a
    have j : Moderate J :=
        ((h.merge k).bounded_spread.translate a).sub (h.bounded_spread.translate a)
    have q : Moderate Q := ((moderate_pow 2).sub (moderate_const _)).mul (f.sub g)
    have p : Moderate P := (((moderate_const _).mul moderate_id).mul (f.sub g)).add
        (((moderate_pow 2).sub (moderate_const _)).mul j)
    have d (z : ℝ) : HasDerivAt Q (P z) z := by
        have F' : HasDerivAt F ((A.merge B).spread (a+z)) z :=
            (((A.merge B).predict_deriv _).comp_const_add a z).sub_const a
        have G' : HasDerivAt G (A.spread (a+z)) z :=
            ((A.predict_deriv _).comp_const_add a z).sub_const a
        apply ((((hasDerivAt_id' z).pow 2).sub_const 1).mul (F'.sub G')).congr_deriv
        norm_num [P,J]
    have e : A.mixScore B a =
            fun z => 2*(psi z (F z)-psi z (G z))+(P z-z*Q z) :=
        funext (mixScore_point A B a)
    rw [e]
    have fi := f.psi.integrable 0 1
    have gi := g.psi.integrable 0 1
    have pi := p.integrable 0 1
    have qi := (moderate_id.mul q).integrable 0 1
    have wi := (fi.sub' gi).const_mul 2
    refine ⟨wi.add (pi.sub' qi),?_⟩
    rw [integral_add wi (pi.sub' qi),integral_sub pi qi,stein q p d,
        integral_const_mul,integral_sub fi gi]
    unfold F G
    linarith only [curvature_psi (h.merge k).bounded_predict a,curvature_psi h.bounded_predict a]

theorem convex_slope {f g h : ℝ → ℝ} (p : ∀ x, HasDerivAt f (g x) x)
        (q : ∀ x, HasDerivAt g (h x) x) (e : ∀ x ∈ Icc l r, 0 ≤ h x) :
        ConvexOn ℝ (Icc l r) f := by
    have d : deriv f = g := funext fun x => (p x).deriv
    apply convexOn_of_deriv2_nonneg (convex_Icc _ _)
        (fun x _ => (p x).continuousAt.continuousWithinAt)
        (fun x _ => (p x).differentiableAt.differentiableWithinAt)
    · rw [d]
      exact fun x _ => (q x).differentiableAt.differentiableWithinAt
    intro x hx
    rw [iterate_succ_apply,iterate_one,d,(q x).deriv]
    exact e x (interior_subset hx)

theorem Two.convex_difference (h : Two A B l r u v) (m : MixtureCells) :
        ConvexOn ℝ (Icc l r) (fun x => risk (A.merge B).predict x - risk A.predict x) := by
    have p := (h.left.merge h.right).bounded_predict
    have q := h.left.bounded_predict
    refine convex_slope (fun x => (risk_deriv p x).sub (risk_deriv q x))
        (fun x => (velocity_deriv p x).sub (velocity_deriv q x)) ?_
    intro x hx
    obtain ⟨i,e⟩ := mixScore_integral h.left h.right x
    exact (h.mixScore_lower m hx i).trans_eq e

theorem Two.shrink_left {P : Cloud} (h : Two A B l r u v) (m : MixtureCells)
        (a : A.Compression P l r) :
        (P.merge B).D - P.D ≤ (A.merge B).D - A.D := by
    refine a.swap h.right (fun Q q eq => ?_)
    have z : Two Q B l r u v := ⟨q,h.right,eq.symm ▸ h.zone⟩
    exact z.convex_difference m

theorem Two.shrink {P Q : Cloud} (h : Two A B l r u v) (m : MixtureCells)
        (a : A.Compression P l r) (b : B.Compression Q u v) :
        P.C Q + (A.D-P.D)/2 + (B.D-Q.D)/2 ≤ A.C B := by
    have g : Two P B l r u v := ⟨a.new,h.right,by rw [a.mass]; exact h.zone⟩
    have x := h.shrink_left m a
    have y := g.reverse.shrink_left m b.mirror
    rw [← merge_mirror,← merge_mirror,(b.new.merge a.new).D_mirror,
        (b.old.merge a.new).D_mirror,b.new.D_mirror,b.old.D_mirror,
        merge_comm Q P,merge_comm B P] at y
    unfold C
    linarith only [x,y]

end Cloud

end

end Witsenhausen.Anchor
