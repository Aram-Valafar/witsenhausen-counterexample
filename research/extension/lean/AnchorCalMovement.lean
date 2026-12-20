import AnchorCalParts

/-! Rank-coordinate movement identity. The physical endpoint differences
retain the input-square term so that exterior cancellation is never assumed.
The only discarded term is the nonnegative integral of the quantile tangent
remainder against the nominal signal slope. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {a b c e : ℝ} {f d R V : ℝ → ℝ}

def walk (a b : ℝ) (f : ℝ → ℝ) := avg (fun t => (f t-Q a b t)^2)/25
def augmented (f R : ℝ → ℝ) (t : ℝ) := f t^2/25 + R t
def price (a b : ℝ) (f R : ℝ → ℝ) := mass a b * (walk a b f + avg R)
def residual (a b : ℝ) (f V : ℝ → ℝ) (t : ℝ) := (f t-Q a b t)/25 + V t
def line (l r t : ℝ) := (1-t)*l+t*r

theorem line_cont (l r : ℝ) : Continuous (line l r) := by unfold line; fun_prop

theorem mass_change (h : a < b) (k : c < e) :
        mass c e-mass a b = dq b e-dq a c := by
    rw [mass_eq k.le,mass_eq h.le,dq,dq]
    ring

theorem walk_eq (h : a < b) (p : Small f) :
        walk a b f = (avg (fun t => f t^2) - 2*cross f (Q a b)
            + avg (fun t => Q a b t^2))/25 := by
    have q := (Q_arc h).small
    unfold walk cross
    simp_rw [sub_sq,mul_assoc (2:ℝ)]
    rw [avg_add (by fun_prop) (q.pow 2),avg_sub (p.pow 2) (by fun_prop),avg_scale]

theorem price_parts (h : a < b) (p : Smooth f d) (r : Small R) :
        price a b f R = mass a b*avg (augmented f R) + (J b-J a)/25 -
            2/25*(f 1*L b-f 0*L a) + 2/25*cross d (fun t => L (Q a b t)) := by
    have s := small_cont p.cont
    have e : avg (augmented f R) = avg (fun t => f t^2)/25 + avg R := by
        unfold augmented
        rw [avg_add ((s.pow _).div _) r,avg,integral_div]
        rfl
    rw [price,walk_eq h s,e]
    linarith only [second_moment h,cross_moment p h]

theorem line_eq (h : a < b) (k : c < e) {t : ℝ} (j : t ∈ Ioo (0:ℝ) 1) :
        F (Q c e t)-F (Q a b t) = line (dq a c) (dq b e) t := by
    rw [Q_prob h,Q_prob k,clip_id (Ioo_subset_Icc_self j),line,dq,dq,
        mass_eq h.le,mass_eq k.le]
    ring

theorem cross_tangent (h : a < b) (k : c < e) (s : Continuous d)
        (p : ∀ t ∈ Ioo (0:ℝ) 1, 0 ≤ d t) :
        cross d (fun t => L (Q a b t)) +
        cross (fun t => d t*Q a b t) (line (dq a c) (dq b e)) ≤
        cross d (fun t => L (Q c e t)) := by
    have u := small_cont s
    have v := (Q_arc h).small
    have l : Continuous L := by unfold L; fun_prop
    have i := v.comp l
    have j := (Q_arc k).small.comp l
    have w := small_cont (line_cont (dq a c) (dq b e))
    unfold cross
    rw [← avg_add (u.mul i) ((u.mul v).mul w)]
    apply integral_mono_ae ((u.mul i).add ((u.mul v).mul w)).int (u.mul j).int
    filter_upwards [uniform_ae] with t ht
    have r := bend_nn (Q a b t) (Q c e t)
    unfold bend at r
    rw [line_eq h k ht] at r
    linarith only [mul_nonneg (p t ht) r]

theorem augmented_smooth (p : Smooth f d)
        (j : Smooth R (fun t => 2*V t*d t)) :
        Smooth (augmented f R) (fun t => 2*d t*(f t/25 + V t)) := by
    have s := p.cont
    have w := p.slope
    have g : Continuous (fun t => 2*d t*(f t/25+V t)) := by
        simp_rw [mul_add,mul_comm (2*d _) (V _),← mul_assoc,mul_comm (V _) (2:ℝ)]
        exact (by fun_prop : Continuous (fun t => 2*d t*(f t/25))).add j.slope
    refine ⟨(s.pow 2 |>.div_const _).add j.cont,g,fun t ht => ?_⟩
    apply ((((p.rate t ht).pow 2).div_const 25).add (j.rate t ht)).congr_deriv
    ring

theorem price_change (h : a < b) (k : c < e) (p : Smooth f d)
        (s : ∀ t ∈ Ioo (0:ℝ) 1, 0 ≤ d t)
        (j : Smooth R (fun t => 2*V t*d t)) :
        price a b f R + toll b e (f 1) (R 1) - toll a c (f 0) (R 0) -
            cross (fun t => 2*d t*residual a b f V t) (line (dq a c) (dq b e)) ≤
        price c e f R := by
    let W := line (dq a c) (dq b e)
    have m := small_cont (line_cont (dq a c) (dq b e))
    have v := augmented_smooth p j
    have o := v.affine (dq a c) (dq b e)
    rw [← mass_change h k] at o
    have y : cross (fun t => 2*d t*residual a b f V t) W =
            cross (fun t => 2*d t*(f t/25+V t)) W -
            2/25*cross (fun t => d t*Q a b t) W := by
        have w := ((small_cont p.slope).mul (Q_arc h).small).mul m
        unfold cross
        rw [← avg_scale,← avg_sub ((small_cont v.slope).mul m) ((small_const _).mul w)]
        apply avg_congr
        intro t
        unfold residual W
        ring
    unfold W at y
    rw [price_parts h p (small_cont j.cont),price_parts k p (small_cont j.cont),y]
    have x := cross_tangent h k p.slope s
    simp only [toll,augmented] at o ⊢
    unfold line at x ⊢
    linarith only [o,x]

theorem mean_range (h : a < b) : avg (Q a b) ∈ Icc a b := by
    have i := (Q_arc h).small.int
    have e := integral_mono (integrable_const a) i (fun x => (Q_in h x).1)
    have j := integral_mono i (integrable_const b) (fun x => (Q_in h x).2)
    rw [Moments.constant] at e j
    exact ⟨e,j⟩

theorem derivative_price (h : a < b) (p : Continuous d)
        (s : ∀ t ∈ Ioo (0:ℝ) 1, d t ∈ Icc 0 (0.05*speed a b t))
        {E : ℝ} (u : 0 ≤ E) {w : ℝ → ℝ} (m : Small w)
        (q : ∀ t ∈ Ioo (0:ℝ) 1, |w t| ≤ E) (x y : ℝ) :
        cross (fun t => 2*d t*w t) (line x y) ≤ 0.1*E*(b-a)*(|x|+|y|) := by
    have i := small_cont p
    have j := small_cont (line_cont x y)
    have z := small_cont (speed_cont h)
    have e := small_cont (line_cont |x| |y|)
    have g : cross (fun t => 2*d t*w t) (line x y) ≤
            0.1*E*cross (speed a b) (line |x| |y|) := by
        unfold cross
        rw [← avg_scale]
        apply integral_mono_ae ((((small_const 2).mul i).mul m).mul j).int
            ((small_const _).mul (z.mul e)).int
        filter_upwards [uniform_ae] with t ht
        obtain ⟨l,r⟩ := s t ht
        have n : |line x y t| ≤ line |x| |y| t := by
            unfold line
            apply (abs_add_le _ _).trans
            rw [abs_mul,abs_mul,abs_of_nonneg ht.1.le,abs_of_nonneg (sub_nonneg.mpr ht.2.le)]
        apply (le_abs_self _).trans
        rw [abs_mul,abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2),abs_of_nonneg l]
        have v := mul_le_mul (q _ ht) n (abs_nonneg _) u
        have bnd := mul_le_mul r v (by positivity)
            (mul_nonneg (by norm_num) (speed_pos h _).le)
        linarith only [bnd]
    have a1 := (Q_smooth h).affine |x| |y|
    rw [Q_zero h,Q_one h] at a1
    have o : cross (speed a b) (line |x| |y|) ≤ (b-a)*(|x|+|y|) := by
        obtain ⟨d1,d2⟩ := mean_range h
        unfold line
        linarith only [a1,mul_nonneg (abs_nonneg x) (sub_nonneg.mpr d2),
            mul_nonneg (abs_nonneg y) (sub_nonneg.mpr d1)]
    rw [mul_assoc (0.1*E)]
    exact g.trans (mul_le_mul_of_nonneg_left o (by positivity))

theorem walk_shift (h : a < b) (p : Small f) (q : Small d) :
        walk a b (f+d) = walk a b f +
            2*cross d (fun t => (f t-Q a b t)/25) +
            (avg d ^ 2 + variance d)/25 := by
    have r := (Q_arc h).small
    have j : avg (fun t => ((f+d) t-Q a b t)^2) =
            avg (fun t => (f t-Q a b t)^2) +
            50*cross d (fun t => (f t-Q a b t)/25) + avg (fun t => d t^2) := by
        rw [cross,← avg_scale,← avg_add (by fun_prop) (by fun_prop),
            ← avg_add (by fun_prop) (by fun_prop)]
        apply avg_congr
        intro t
        rw [Pi.add_apply]
        ring
    rw [walk,j,walk,variance]
    ring

end Cal

end

end Witsenhausen.Anchor
