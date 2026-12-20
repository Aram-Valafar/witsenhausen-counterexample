import AnchorRevealed

/-! Crossing of two observation densities and bounds on both sides of the
crossing. No bounded-support hypothesis is needed for the right population. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A B C : Cloud} {g : ℝ → ℝ} {v l r d e x y t z : ℝ}

def odds (A B : Cloud) (x : ℝ) := Real.log (B.den x) - Real.log (A.den x)

theorem odds_deriv (A B : Cloud) (x : ℝ) :
        HasDerivAt (A.odds B) (B.predict x - A.predict x) x := by
    apply (((B.den_deriv x).log (B.den_pos x).ne').sub
        ((A.den_deriv x).log (A.den_pos x).ne')).congr_deriv
    rw [mul_div_cancel_left₀ _ (B.den_pos x).ne',mul_div_cancel_left₀ _ (A.den_pos x).ne']
    ring

theorem odds_exp (A B : Cloud) (x : ℝ) :
        Real.exp (A.odds B x) = B.den x / A.den x := by
    rw [odds,Real.exp_sub,Real.exp_log (A.den_pos _),Real.exp_log (B.den_pos _)]

theorem odds_lower (h : x ≤ y) (u : ∀ s ∈ Icc x y, d ≤ B.predict s - A.predict s) :
        d*(y-x) ≤ A.odds B y - A.odds B x := by
    apply (convex_Icc x y).mul_sub_le_image_sub_of_le_deriv
        (fun t _ => (A.odds_deriv B t).continuousAt.continuousWithinAt)
        (fun t _ => (A.odds_deriv B t).differentiableAt.differentiableWithinAt)
        _ x (left_mem_Icc.mpr h) y (right_mem_Icc.mpr h) h
    intro s hs
    rw [(A.odds_deriv B s).deriv]
    exact u _ (interior_subset hs)

theorem odds_root (A B : Cloud) (h : B.den x ≤ A.den x)
        (p : 0 < d) (u : ∀ s, d ≤ B.predict s - A.predict s) :
        ∃ y, x ≤ y ∧ B.den y = A.den y := by
    have o : A.odds B x ≤ 0 := sub_nonpos.mpr ((Real.log_le_log_iff (B.den_pos _)
        (A.den_pos _)).mpr h)
    let b := x + (-A.odds B x)/d
    have hx : x ≤ b := le_add_of_nonneg_right (div_nonneg (neg_nonneg.mpr o) p.le)
    have le := odds_lower hx (fun s _ => u s)
    rw [show b-x = -A.odds B x/d by unfold b; ring,mul_div_cancel₀ _ p.ne'] at le
    have cont : Continuous (A.odds B) :=
        continuous_iff_continuousAt.mpr fun y => (A.odds_deriv B y).continuousAt
    obtain ⟨y,hy,k⟩ := intermediate_value_Icc hx cont.continuousOn
        (show (0:ℝ) ∈ Icc (A.odds B x) (A.odds B b) from ⟨o,by linarith⟩)
    have w := A.odds_exp B y
    rw [k,Real.exp_zero] at w
    exact ⟨y,hy.1,(div_eq_one_iff_eq (A.den_pos _).ne').mp w.symm⟩

theorem den_far (A : Cloud) (h : ∀ᵐ a ∂A.μ, v+d ≤ a) (t : x ≤ d) :
        A.den (v+x) ≤ A.mass*phi (d-x) := by
    apply (A.den_upper _).trans
    apply mul_le_mul_of_nonneg_left _ A.mass_pos.le
    apply phi_mono
    rw [abs_of_nonneg (sub_nonneg.mpr t)]
    linarith [A.le_predict h (v+x),neg_le_abs (v+x-A.predict (v+x))]

theorem Within.den_near (w : Within A (v+l) (v+r)) (t : r ≤ x) :
        A.mass*phi (x-l) ≤ A.den (v+x) := by
    rw [← A.integral_const_mass]
    apply integral_mono_ae (integrable_const _) (A.den_int _)
    filter_upwards [w.bound] with a ha
    apply phi_mono
    have : l ≤ r := by linarith [w.lt]
    rw [abs_of_nonneg (by linarith [ha.2] : 0 ≤ v+x-a),
        abs_of_nonneg (by linarith : 0 ≤ x-l)]
    linarith [ha.1]

def Balances (A B C : Cloud) (g : ℝ → ℝ) : Prop :=
    ∀ y, (A.den y + B.den y + C.den y)*g y =
        A.den y*A.predict y + B.den y*B.predict y + C.den y*C.predict y

structure Side (A B C : Cloud) (g : ℝ → ℝ) (v l r d e : ℝ) : Prop where
    within : Within A (v+l) (v+r)
    ahead : ∀ᵐ a ∂B.μ, v+d ≤ a
    behind : ∀ᵐ a ∂C.μ, a ≤ v-e
    gap : r < d
    other : -e ≤ l
    full : Balances A B C g

namespace Side

variable (w : Side A B C g v l r d e)
include w

theorem odds_floor (y : ℝ) : d-r ≤ B.predict y-A.predict y := by
    linarith [B.le_predict w.ahead y,(w.within.predict y).2]

theorem root (h : B.den (v+x) ≤ A.den (v+x)) :
        ∃ t, x ≤ t ∧ B.den (v+t) = A.den (v+t) := by
    obtain ⟨y,hy,k⟩ := A.odds_root B h (sub_pos.mpr w.gap) w.odds_floor
    exact ⟨y-v,by linarith,by rw [add_sub_cancel]; exact k⟩

theorem at_right (ht : B.den (v+t) = A.den (v+t)) (h : t ≤ z) :
        A.den (v+z) ≤ Real.exp (-((d-r)*(z-t))) * B.den (v+z) := by
    have o : A.odds B (v+t) = 0 := by rw [odds,ht,sub_self]
    have u := odds_lower (add_le_add_left h v) (fun s _ => w.odds_floor s)
    have q : -A.odds B (v+z) ≤ -((d-r)*(z-t)) := by linarith
    have y := Real.exp_le_exp.mpr q
    rw [Real.exp_neg,A.odds_exp B,inv_div] at y
    exact (div_le_iff₀ (B.den_pos _)).mp y

omit w in
theorem at_left (ht : B.den (v+t) = A.den (v+t)) (h : z ≤ t) :
        Real.exp ((B.predict (v+z)-A.predict (v+t))*(t-z))*B.den (v+z) ≤ A.den (v+z) := by
    have o : A.odds B (v+t) = 0 := by rw [odds,ht,sub_self]
    have u := odds_lower (add_le_add_left h v) (fun s hs =>
        sub_le_sub (B.predict_mono hs.1) (A.predict_mono hs.2))
    have q : (B.predict (v+z)-A.predict (v+t))*(t-z) ≤ -A.odds B (v+z) := by linarith
    have y := Real.exp_le_exp.mpr q
    rw [Real.exp_neg,A.odds_exp B,inv_div] at y
    exact (le_div_iff₀ (B.den_pos _)).mp y

theorem exists_below (h : B.den (v+t) = A.den (v+t)) (x : ℝ)
        (hx : B.den (v+x) > A.den (v+x)) : t < x := by
    by_contra! u
    have y := odds_lower (add_le_add_left u v) (fun s _ => w.odds_floor s)
    have l : 0 ≤ (d-r)*(v+t-(v+x)) :=
        mul_nonneg (sub_nonneg.mpr w.gap.le) (sub_nonneg.mpr (add_le_add_left u v))
    rw [odds,odds,h] at y
    linarith [(Real.log_lt_log_iff (A.den_pos _) (B.den_pos _)).mpr hx]

theorem positive_bound (h : B.den (v+t) = A.den (v+t)) (hz : z ≤ t) :
        (1 + Real.exp ((B.predict (v+z)-A.predict (v+t))*(t-z))) *
            (g (v+z)-A.predict (v+z)) ≤ B.predict (v+z)-A.predict (v+z) := by
    let y := v+z
    let R := Real.exp ((B.predict y-A.predict (v+t))*(t-z))
    have order : C.predict y ≤ A.predict y := by
        linarith [C.predict_le w.behind y,(w.within.predict y).1,w.other]
    have hi := w.odds_floor y
    rcases le_total (g y) (A.predict y) with l|l
    · exact (mul_nonpos_of_nonneg_of_nonpos (by positivity)
          (sub_nonpos.mpr l)).trans (by linarith [w.gap])
    have q : R*B.den y ≤ A.den y := at_left h hz
    have e := mul_le_mul_of_nonneg_right q (sub_nonneg.mpr l)
    have j := mul_le_mul_of_nonneg_left (order.trans l) (C.den_pos y).le
    change (1+R)*(g y-A.predict y) ≤ B.predict y-A.predict y
    apply le_of_mul_le_mul_left _ (B.den_pos y)
    linarith [w.full y]

end Side

def lowerMean (a d g s : ℝ) := a+(d-a)/(1+Real.exp (-(g*s))) - 0.0001

def Opposite (e l R d t : ℝ) : Prop :=
    ∀ z : ℝ, t ≤ z → ∀ u : ℝ, e ≤ u → R*(d+u)*phi (z+u) ≤ 0.0001*phi (z-l)

theorem Side.negative_debit (w : Side A B C g v l r d e) {D K : ℝ}
        (p : Opposite e l (C.mass/A.mass) D t) (hz : t ≤ z) (rt : r ≤ t)
        (lo : r ≤ D) (hi : K ≤ D) :
        C.den (v+z)*(v+K-C.predict (v+z)) ≤ 0.0001*A.den (v+z) := by
    let u := v-C.predict (v+z)
    have ep : e ≤ u := by unfold u; linarith [C.predict_le w.behind (v+z)]
    have pos : 0 ≤ D+u := by linarith [w.other,w.within.lt]
    have cmp := mul_le_mul_of_nonneg_right (C.den_upper (v+z)) pos
    rw [show v+z-C.predict (v+z) = z+u by unfold u; ring] at cmp
    have j := mul_le_mul_of_nonneg_left (p _ hz _ ep) A.mass_pos.le
    rw [← mul_assoc,← mul_assoc,mul_div_cancel₀ _ A.mass_pos.ne'] at j
    apply le_trans (mul_le_mul_of_nonneg_left
        (by unfold u; linarith : v+K-C.predict (v+z) ≤ D+u) (C.den_pos _).le)
    apply cmp.trans
    linarith [w.within.den_near (rt.trans hz)]

namespace Side

variable (w : Side A B C g v l r d e)
include w

theorem negative_bound (h : B.den (v+t) = A.den (v+t))
        (hz : t ≤ z) {D G : ℝ} (lo : r ≤ D) (hi : D ≤ d)
        (gap : G ≤ d-r)
        (p : C.den (v+z)*(v+D-C.predict (v+z)) ≤ 0.0001*A.den (v+z)) :
        lowerMean (err A.predict v t) D G (z-t) ≤ err g v z := by
    let u := err A.predict v t
    let R := Real.exp (-(G*(z-t)))
    let J := (D-u)/(1+R)
    let K := u+J-0.0001
    let y := v+z
    have ur : u ≤ r := by unfold u err; linarith [(w.within.predict (v+t)).2]
    have rp : 0 < R := Real.exp_pos _
    have jp : 0 ≤ J := div_nonneg (by linarith) (by positivity)
    have jr : J*(1+R) = D-u := div_mul_cancel₀ _ (by positivity)
    have kt : K ≤ D := by unfold K; nlinarith
    have discount : C.den y*(v+K-C.predict y) ≤ 0.0001*A.den y :=
        (mul_le_mul_of_nonneg_left (by linarith : v+K-C.predict y ≤ v+D-C.predict y)
            (C.den_pos y).le).trans p
    have ord : v+u ≤ A.predict y := by
        unfold u err y
        linarith [A.predict_mono (add_le_add_left hz v)]
    have o : A.den y ≤ R*B.den y := by
        apply (w.at_right h hz).trans
        exact mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr
            (neg_le_neg (mul_le_mul_of_nonneg_right gap (sub_nonneg.mpr hz)))) (B.den_pos _).le
    have a := mul_le_mul_of_nonneg_left ord (A.den_pos y).le
    have b := mul_le_mul_of_nonneg_left
        (show v+D ≤ B.predict y by linarith [B.le_predict w.ahead y]) (B.den_pos y).le
    have j := mul_le_mul_of_nonneg_right o jp
    have j' := congrArg (fun x => B.den y*x) jr
    change K ≤ g y-v
    have pd := add_pos (add_pos (A.den_pos y) (B.den_pos y)) (C.den_pos y)
    apply le_of_mul_le_mul_left _ pd
    unfold K at discount ⊢
    linarith [w.full y,B.den_pos y]

end Side

end Cloud

end

end Witsenhausen.Anchor
