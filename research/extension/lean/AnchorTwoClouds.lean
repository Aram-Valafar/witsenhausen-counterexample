import AnchorMixture

/-! The crossing of two separated populations and the secant of their
conditional second moments. All intervals here are closed, including at
an atom placed at a support endpoint. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

def oddsLimit (d : ℝ) := Real.exp (((d-1.57)^2 - (1.57+0.362)^2)/2)

structure Zone (m n l r u v : ℝ) : Prop where
    left : r-l ≤ 0.362
    right : v-u ≤ 0.362
    gap : 5.125 ≤ u-r
    span : v-l ≤ 10
    small : m ≤ oddsLimit (u-r)*n
    large : n ≤ oddsLimit (u-r)*m

variable {A B : Cloud} {l r u v a y m n : ℝ}

theorem Zone.reverse (h : Zone m n l r u v) : Zone n m (-v) (-u) (-r) (-l) := by
    have e : -r - -u = u-r := by ring
    refine ⟨by linarith [h.right],by linarith [h.left],by linarith [h.gap],
        by linarith [h.span],?_,?_⟩
    · rw [e]
      exact h.large
    · rw [e]
      exact h.small

structure Two (A B : Cloud) (l r u v : ℝ) : Prop where
    left : A.Within l r
    right : B.Within u v
    zone : Zone A.mass B.mass l r u v

namespace Two

variable (h : Two A B l r u v)
include h

theorem reverse : Two B.mirror A.mirror (-v) (-u) (-r) (-l) := by
    refine ⟨h.right.mirror,h.left.mirror,?_⟩
    rw [mass_mirror,mass_mirror]
    exact h.zone.reverse

theorem predict_gap (y : ℝ) : u-r ≤ B.predict y - A.predict y :=
    sub_le_sub (h.right.predict y).1 (h.left.predict y).2

theorem predict_cap (y : ℝ) : B.predict y - A.predict y ≤ u-r+0.824 := by
    linarith [(h.right.predict y).2,(h.left.predict y).1,h.zone.left,h.zone.right]

theorem test : B.den (r+1.57) ≤ A.den (r+1.57) := by
    have lim := h.zone.large
    have e : oddsLimit (u-r) * phi (u-r-1.57) = phi (1.57+0.362) := by
        rw [oddsLimit,phi_exp,phi_exp (1.57+0.362),mul_left_comm,← Real.exp_add]
        congr 2
        ring
    have s := B.den_far (v := r) (d := u-r)
        (h.right.bound.mono fun z hz => by linarith [hz.1]) (by linarith [h.zone.gap] : 1.57 ≤ u-r)
    have w := h.left.enlarge (show r+ -0.362 ≤ l by linarith [h.zone.left])
        (show r ≤ r+0 by linarith)
    have t := w.den_near (x := 1.57) (by norm_num)
    rw [sub_neg_eq_add] at t
    apply s.trans
    apply le_trans _ t
    rw [← e,← mul_assoc,mul_comm A.mass]
    exact mul_le_mul_of_nonneg_right lim (phi_pos _).le

theorem crossing : ∃ b ∈ Icc (r+1.57) (u-1.57), A.odds B b = 0 := by
    obtain ⟨b,hb,k⟩ := A.odds_root B h.test (by linarith [h.zone.gap] : 0 < u-r)
        h.predict_gap
    have z : A.odds B b = 0 := by rw [odds,k,sub_self]
    refine ⟨b,⟨hb,?_⟩,z⟩
    have e := h.reverse.test
    rw [den_mirror,den_mirror,show -(-u+1.57) = u-1.57 by ring] at e
    by_contra! g
    have o : 0 ≤ A.odds B (u-1.57) := sub_nonneg.mpr (Real.log_le_log (A.den_pos _) e)
    have f := odds_lower g.le (fun s _ => h.predict_gap s)
    linarith [mul_pos (show 0 < u-r by linarith [h.zone.gap]) (sub_pos.mpr g)]

end Two

theorem posterior_cmp {f g : ℝ → ℝ} (i : Moderate f) (j : Moderate g)
        (t : ∀ᵐ x ∂A.μ, ∀ᵐ z ∂B.μ, f x ≤ g z) (y : ℝ) :
        A.raw f y / A.den y ≤ B.raw g y / B.den y := by
    rw [div_le_iff₀ (A.den_pos y),← raw_const]
    apply A.raw_mono i (moderate_const _)
    filter_upwards [t] with x hx
    rw [le_div_iff₀ (B.den_pos y),← raw_const]
    exact B.raw_mono (moderate_const _) j hx

theorem secant {c : ℝ}
        (h : ∀ᵐ x ∂A.μ, ∀ᵐ z ∂B.μ, x^2-c*x ≤ z^2-c*z) (y : ℝ) :
        A.second y - c*A.predict y ≤ B.second y - c*B.predict y := by
    have f := (moderate_pow 2).sub ((moderate_const c).mul moderate_id)
    have p := posterior_cmp f f h y
    rw [A.raw_sub (moderate_pow 2) ((moderate_const c).mul moderate_id),
        B.raw_sub (moderate_pow 2) ((moderate_const c).mul moderate_id),
        raw_scale,raw_scale,sub_div,sub_div,mul_div_assoc,mul_div_assoc] at p
    exact p

theorem Two.secant_lo (h : Two A B l r u v) (t : a ∈ Icc l r) (y : ℝ) :
        (u-r-0.412)*(B.predict y-A.predict y) ≤
        B.second y - A.second y - 2*a*(B.predict y-A.predict y) := by
    have q : ∀ᵐ x ∂A.μ, ∀ᵐ z ∂B.μ, x^2-(2*a+(u-r-0.412))*x ≤ z^2-(2*a+(u-r-0.412))*z := by
        filter_upwards [h.left.bound] with x hx
        filter_upwards [h.right.bound] with z hz
        have b : 0 ≤ z-x := by linarith [hz.1,hx.2,h.zone.gap]
        have c : 0 ≤ x+z-(2*a+(u-r-0.412)) := by linarith [hz.1,hx.1,t.2,h.zone.left]
        nlinarith only [mul_nonneg b c]
    linarith only [secant q y]

theorem Two.secant_hi (h : Two A B l r u v) (t : a ∈ Icc l r) (y : ℝ) :
        B.second y - A.second y - 2*a*(B.predict y-A.predict y) ≤
        (u-r+1.236)*(B.predict y-A.predict y) := by
    have q : ∀ᵐ z ∂B.μ, ∀ᵐ x ∂A.μ, z^2-(2*a+(u-r+1.236))*z ≤ x^2-(2*a+(u-r+1.236))*x := by
        filter_upwards [h.right.bound] with z hz
        filter_upwards [h.left.bound] with x hx
        have b : 0 ≤ z-x := by linarith [hz.1,hx.2,h.zone.gap]
        have c : 0 ≤ 2*a+(u-r+1.236)-(x+z) := by
            linarith [hz.2,hx.2,t.1,h.zone.left,h.zone.right]
        nlinarith only [mul_nonneg b c]
    linarith only [secant q y]

def share (A B : Cloud) (y : ℝ) := B.den y / (A.den y+B.den y)

theorem share_pos (A B : Cloud) (y : ℝ) : 0 < A.share B y :=
    div_pos (B.den_pos y) (add_pos (A.den_pos y) (B.den_pos y))

theorem share_le (A B : Cloud) (y : ℝ) : A.share B y ≤ 1 := by
    unfold share
    exact (div_le_one (add_pos (A.den_pos y) (B.den_pos y))).mpr
        (le_add_of_nonneg_left (A.den_pos y).le)

theorem share_eq (A B : Cloud) (y : ℝ) :
        A.share B y = Real.exp (A.odds B y)/(1+Real.exp (A.odds B y)) := by
    rw [odds_exp,share]
    have a := A.den_pos y
    have b := B.den_pos y
    field_simp

theorem share_predict (A B : Cloud) (y : ℝ) :
        (A.merge B).predict y - A.predict y = A.share B y * (B.predict y-A.predict y) := by
    rw [merge_predict,share]
    have a := A.den_pos y
    have b := B.den_pos y
    field_simp
    ring

theorem share_second (A B : Cloud) (y : ℝ) :
        (A.merge B).second y - A.second y = A.share B y * (B.second y-A.second y) := by
    rw [share,div_mul_eq_mul_div,eq_div_iff (add_pos (A.den_pos y) (B.den_pos y)).ne',
        mul_comm,← merge_den,mul_sub,merge_second,merge_den]
    ring

theorem Two.share_bound (h : Two A B l r u v) {b : ℝ} (p : A.odds B b = 0) (y : ℝ) :
        Real.exp (min ((u-r+0.824)*(y-b)) 0)/2 ≤ A.share B y ∧
        A.share B y ≤ Real.exp (min ((u-r)*(y-b)) 0) := by
    have d : 0 < u-r := by linarith [h.zone.gap]
    rcases le_total b y with s|s
    · have nn := sub_nonneg.mpr s
      rw [min_eq_right (by positivity : 0 ≤ (u-r+0.824)*(y-b)),
          min_eq_right (by positivity : 0 ≤ (u-r)*(y-b)), Real.exp_zero]
      refine ⟨?_,A.share_le B y⟩
      have a := odds_lower s fun z _ => h.predict_gap z
      have t : 1 ≤ Real.exp (A.odds B y) := Real.one_le_exp_iff.mpr
          (by linarith [mul_nonneg d.le nn])
      rw [share_eq, le_div_iff₀ (by positivity : 0 < 1 + Real.exp (A.odds B y))]
      linarith
    have e : y-b ≤ 0 := sub_nonpos.mpr s
    have t := odds_lower s (fun z _ => h.predict_gap z)
    have k := odds_lower (A := B) (B := A) (d := -(u-r+0.824)) s
        (fun z _ => by linarith only [h.predict_cap z])
    have a : B.odds A = fun x => -A.odds B x := funext fun x => by unfold odds; ring
    rw [a] at k
    dsimp only at k
    have q := mul_nonpos_of_nonneg_of_nonpos d.le e
    have o : A.odds B y ≤ (u-r)*(y-b) := by linarith
    have j : (u-r+0.824)*(y-b) ≤ A.odds B y := by linarith
    have E := Real.exp_le_exp.mpr j
    have K := Real.exp_le_exp.mpr o
    have M := Real.exp_le_one_iff.mpr (o.trans q)
    rw [min_eq_left (j.trans (o.trans q)),min_eq_left q,share_eq]
    constructor
    · exact div_le_div₀ (Real.exp_pos _).le E (by positivity) (by linarith)
    · exact (div_le_self (Real.exp_pos _).le (le_add_of_nonneg_right
          (Real.exp_pos _).le)).trans K

end Cloud

end

end Witsenhausen.Anchor
