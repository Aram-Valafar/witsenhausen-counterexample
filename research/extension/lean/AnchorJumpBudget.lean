import AnchorFirstMoments

/-! Split the Gaussian Euler identity into two positive-part budgets.
Cauchy and the one-sided Stein inequality control the first moment. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

def factor (D : ℝ) := 2/(max 6 (0.8*D)-3.5)

theorem factor_bounds (d : ℝ) : factor d ∈ Ioc (0:ℝ) 0.8 := by
    have e : 6 ≤ max 6 (0.8*d) := le_max_left _ _
    have h : 0 < max 6 (0.8*d)-3.5 := by linarith
    exact ⟨div_pos (by norm_num) h,(div_le_iff₀ h).mpr (by linarith)⟩

namespace Budget

variable {w : ℝ → ℝ}

def pos (w : ℝ → ℝ) := ∫ z, (max (w z) 0)^2 ∂noise
def neg (w : ℝ → ℝ) := ∫ z, (max (-w z) 0)^2 ∂noise
def drag (w : ℝ → ℝ) := ∫ z, max (-z) 0*(max (-w z) 0)^2 ∂noise
def bill (w : ℝ → ℝ) (k z : ℝ) := (z-k)*(max (w z) 0)^2
def cutoff (z : ℝ) := max (z-3.5) 0

theorem lp (m : Moderate w) : MemLp w 2 noise :=
    (memLp_two_iff_integrable_sq m.measurable.aestronglyMeasurable).mpr (m.sq.integrable 0 1)

theorem bill_int (m : Moderate w) (k : ℝ) : Integrable (bill w k) noise :=
    (((moderate_id.sub (moderate_const k)).mul m.positivePart.sq).integrable 0 1)

theorem split (m : Moderate w) :
        pos w + neg w = ∫ z, (w z)^2 ∂noise := by
    unfold pos neg
    rw [← integral_add (m.positivePart.sq.integrable 0 1) (m.neg.positivePart.sq.integrable 0 1)]
    apply integral_congr_ae
    filter_upwards with z
    rcases le_total 0 (w z) with h|h
    · rw [max_eq_left h,max_eq_right (neg_nonpos.mpr h)]
      ring
    rw [max_eq_right h,max_eq_left (neg_nonneg.mpr h)]
    ring

theorem positive (m : Moderate w) (c : (∫ z, w z ^ 2 ∂noise) ≤ x)
        (σ : (∫ z, cutoff z ^ 2 ∂noise) ≤ 0.0053^2)
        (d : max 6 (0.8*y) ≤ a) (s : 0 ≤ ∫ z, rebate a z (w z) ∂noise) :
        2*(∫ z, max (w z) 0 ∂noise) ≤ factor y*(pos w+0.0053*Real.sqrt x) := by
    have g : Moderate cutoff := (moderate_id.sub (moderate_const _)).positivePart
    have j := m.positivePart
    have v := j.integrable 0 1
    have n : 0 ≤ neg w := integral_nonneg (fun _ => sq_nonneg _)
    have t : pos w ≤ x := by linarith only [split m,n,c]
    have b := (Moments.cauchy (lp g) (lp j)).trans
        (mul_le_mul ((Real.sqrt_le_sqrt σ).trans_eq (Real.sqrt_sq (by norm_num)))
            (Real.sqrt_le_sqrt t)
            (Real.sqrt_nonneg _) (by norm_num))
    have l := (moderate_id.mul j).integrable 0 1
    have e := j.sq.integrable 0 1
    have u : (∫ z, z*max (w z) 0 ∂noise) - 3.5*(∫ z, max (w z) 0 ∂noise) ≤
            0.0053*Real.sqrt x := by
        rw [← integral_const_mul,← integral_sub l (v.const_mul _)]
        refine le_trans (integral_mono (l.sub' (v.const_mul _))
            ((g.mul j).integrable 0 1) fun z => ?_) b
        simpa only [sub_mul] using mul_le_mul_of_nonneg_right
            (le_max_left (z-3.5) 0) (le_max_right (w z) 0)
    unfold rebate at s
    rw [integral_sub (show Integrable (fun z => z*max (w z) 0+(max (w z) 0)^2) noise
        from l.add e) (v.const_mul _),integral_add l e,integral_const_mul] at s
    have h : 0 < max 6 (0.8*y)-3.5 := by linarith only [le_max_left (6:ℝ) (0.8*y)]
    unfold factor pos
    rw [div_mul_eq_mul_div,le_div_iff₀ h]
    have q : 0 ≤ ∫ z, max (w z) 0 ∂noise := integral_nonneg fun _ => le_max_right _ _
    linarith only [s,u,mul_le_mul_of_nonneg_right d q]

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

namespace Budget

variable {w : ℝ → ℝ}

/-! Signed estimates for the Euler equation. A negative residual to the
right of the origin can contribute positively pointwise. Reflection
and monotonicity make its signed second moment nonpositive. -/

theorem second (m : Moderate w) (h : Monotone w) :
        (∫ z, z*max (-w z) 0 ^ 2 ∂noise) ≤ 0 := by
    let v := fun z => z*max (-w z) 0 ^ 2
    have i : Moderate v := moderate_id.mul m.neg.positivePart.sq
    have a (x y : ℝ) (b : x ≤ y) : max (-w y) 0 ^ 2 ≤ max (-w x) 0 ^ 2 :=
        pow_le_pow_left₀ (le_max_right _ _) (max_le_max (neg_le_neg (h b)) le_rfl) _
    have e : (∫ z, v z + v (-z) ∂noise) ≤ 0 := by
        apply integral_nonpos
        intro z
        simp only [v,Pi.zero_apply]
        rcases le_total 0 z with g|g
        · linarith only [mul_le_mul_of_nonneg_left (a (-z) z (by linarith)) g]
        linarith only [mul_le_mul_of_nonpos_left (a z (-z) (by linarith)) g]
    rw [integral_add (i.integrable 0 1) (show Integrable (fun z => v (-z)) noise by
        simpa only [reflect,neg_neg] using i.reflect.neg.integrable 0 1),
        symmetric_integral i.measurable] at e
    exact nonpos_of_mul_nonpos_left (by rw [mul_two]; exact e) (by norm_num : (0:ℝ) < 2)

theorem negative_mean (m : Moderate w) :
        (∫ z, max (-w z) 0 ∂noise) ≤ Real.sqrt (neg w) := by
    have e := Moments.cauchy (lp (moderate_const 1)) (lp m.neg.positivePart)
    simpa only [one_mul,one_pow,Moments.constant,Real.sqrt_one,neg] using e

theorem upper (m : Moderate w) (h : Monotone w) (s : (∫ z, force z (w z) ∂noise) = x) :
        x ≤ (∫ z, max z 0 * max (w z) 0 ^ 2 ∂noise) + 2*Real.sqrt (neg w) := by
    let a := (moderate_id.positivePart.mul m.positivePart.sq).integrable 0 1
    let b := (moderate_id.mul m.neg.positivePart.sq).integrable 0 1
    let c := (m.neg.positivePart.integrable 0 1).const_mul 2
    have q : Integrable (fun z => force z (w z)) noise :=
        ((moderate_id.mul m.sq).sub ((moderate_const _).mul m)).integrable 0 1
    have e := integral_mono q (a.add (b.add c)) (fun z => by
        simp only [Pi.add_apply,force]
        rcases le_total 0 (w z) with t|t
        · rw [max_eq_left t,max_eq_right (neg_nonpos.mpr t)]
          linarith only [t,mul_le_mul_of_nonneg_right (le_max_left z 0) (sq_nonneg (w z))]
        rw [max_eq_right t,max_eq_left (neg_nonneg.mpr t)]
        linarith)
    rw [s,integral_add' a (b.add c),integral_add' b c,integral_const_mul] at e
    linarith only [e,second m h,negative_mean m]

theorem lower (m : Moderate w) (s : (∫ z, force z (w z) ∂noise) = x)
        (e : 2*(∫ z, max (w z) 0 ∂noise) ≤ k*(pos w+y)) :
        (∫ z, bill w k z ∂noise) ≤ x+drag w+k*y := by
    have a := (moderate_id.mul m.positivePart.sq).integrable 0 1
    have b := (moderate_id.neg.positivePart.mul m.neg.positivePart.sq).integrable 0 1
    have c := (m.positivePart.integrable 0 1).const_mul 2
    have q : Integrable (fun z => force z (w z)) noise :=
        ((moderate_id.mul m.sq).sub ((moderate_const _).mul m)).integrable 0 1
    have i := integral_mono a (q.add (b.add c)) (fun z => by
        simp only [Pi.add_apply,force]
        rcases le_total 0 (w z) with t|t
        · rw [max_eq_left t,max_eq_right (neg_nonpos.mpr t)]
          linarith
        rw [max_eq_right t,max_eq_left (neg_nonneg.mpr t)]
        linarith only [t,mul_le_mul_of_nonneg_right (le_max_left (-z) 0) (sq_nonneg (w z))])
    rw [integral_add' q (b.add c),s,integral_add' b c,integral_const_mul] at i
    unfold bill drag
    simp only [sub_mul]
    rw [integral_sub a ((m.positivePart.sq.integrable 0 1).const_mul k),integral_const_mul]
    unfold pos at e
    linarith only [e,i]

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

/-! Moments of a nonnegative affine function of the Gaussian excess.
The recurrence also applies at the second threshold T+L. -/

def affine (T A B x : ℝ) := A+B*(x-T)

theorem affine_mod (T A B : ℝ) : Moderate (affine T A B) :=
    (moderate_const _).add ((moderate_const _).mul (moderate_id.sub (moderate_const _)))

def bound (A B : ℝ) : ℕ → ℝ
    | 0 => 1
    | k+1 => A^(k+1) + (k+1:ℝ)*B*bound A B k

theorem bound_pos (a : 0 ≤ A) (b : 0 ≤ B) (n : ℕ) : 0 ≤ bound A B n := by
    induction n with
    | zero => exact zero_le_one
    | succ k ih => rw [bound]; positivity

theorem affine_step (a : 0 ≤ A) (b : 0 ≤ B) (n : ℕ) :
        T*((∫ x, affine T A B x^(n+1) ∂law T)-A^(n+1)) ≤
        25*((n+1:ℝ)*B)*(∫ x, affine T A B x^n ∂law T) := by
    let w := affine T A B
    let f (x : ℝ) := w x^(n+1)-A^(n+1)
    let g (x : ℝ) := (n+1:ℝ)*B*w x^n
    have m : Moderate w := affine_mod _ _ _
    have v : Moderate f := (m.pow _).sub (moderate_const _)
    have y : Moderate g := (moderate_const _).mul (m.pow _)
    have d (x : ℝ) : HasDerivAt f (g x) x := by
        have e : HasDerivAt w B x := by
            apply ((((hasDerivAt_id' _).sub_const T).const_mul B).const_add A).congr_deriv
            ring
        apply ((e.pow (n+1)).sub_const _).congr_deriv
        simp only [g,Nat.cast_add,Nat.cast_one,Nat.add_sub_cancel]
        ring
    have z := ibp v y d (T := T) (by simp [f,w,affine])
    have i := integral_mono_ae (Excess.moderate T ((moderate_const T).mul v))
        (Excess.moderate T (moderate_id.mul v)) (by
            filter_upwards [above T] with x h
            exact mul_le_mul_of_nonneg_right h.le (sub_nonneg.mpr
                (pow_le_pow_left₀ a (le_add_of_nonneg_right
                    (mul_nonneg b (sub_nonneg.mpr h.le))) _)))
    rw [z,integral_const_mul] at i
    unfold f g at i
    rw [integral_sub (Excess.moderate T (m.pow _)) (integrable_const _),Moments.constant,
        integral_const_mul,← mul_assoc] at i
    exact i

theorem affine_bound (a : 0 ≤ A) (b : 0 ≤ B) (q : 0 < t) (r : t ≤ T) (n : ℕ) :
        (∫ x, affine T A B x^n ∂law T) ≤ bound A (25*B/t) n := by
    induction n with
    | zero => simp [bound]
    | succ k ih =>
        have e := affine_step (T := T) a b k
        have j := bound_pos a (show 0 ≤ 25*B/t by positivity) k
        have p := mul_le_mul_of_nonneg_left ih
            (show 0 ≤ 25*((k+1:ℝ)*B) by positivity)
        have v : 0 ≤ (k+1:ℝ)*(25*B/t)*bound A (25*B/t) k := by positivity
        rw [bound,← sub_le_iff_le_add']
        apply le_of_mul_le_mul_left _ (q.trans_le r)
        refine le_trans (e.trans p) (le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right r v))
        field_simp

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

/-! Two-piece majorant for the later signal. Condition the second piece
again at T+L, accounting for its exact source probability. -/

def capPower (t L q : ℝ) (n : ℕ) :=
    bound 0 (25*(1/13)/t) n + q*bound (2*L-4.4) (25*2/(t+L)) n

theorem cap_nonneg (d : 5.2 ≤ L) (T : ℝ) : ∀ᵐ x ∂law T, 0 ≤ cap T L x := by
    filter_upwards [above T] with x h
    unfold cap
    split <;> linarith

theorem beyond {f : ℝ → ℝ} (d : 0 < L) :
        (∫ x, (Ici (T+L)).indicator f x ∂law T) =
            survival (T+L)/survival T * ∫ x, f x ∂law (T+L) := by
    haveI : NoAtoms source := noAtoms_gaussianReal (by norm_num)
    rw [Excess.integral,setIntegral_indicator measurableSet_Ici,
        inter_eq_self_of_subset_right (Ici_subset_Ioi.mpr (lt_add_of_pos_right _ d)),
        integral_Ici_eq_integral_Ioi,div_mul_eq_mul_div,Excess.physical]

theorem cap_split (d : 5.2 ≤ L) (T : ℝ) (n : ℕ) :
        (∫ x, cap T L x ^ n ∂law T) ≤
            (∫ x, affine T 0 (1/13) x ^ n ∂law T) +
            survival (T+L)/survival T *
                (∫ x, affine (T+L) (2*L-4.4) 2 x ^ n ∂law (T+L)) := by
    let v (x : ℝ) := affine T 0 (1/13) x ^ n
    let w (x : ℝ) := affine (T+L) (2*L-4.4) 2 x ^ n
    have i : Integrable v (law T) := Excess.moderate T ((affine_mod _ _ _).pow _)
    have k : Integrable w (law T) := Excess.moderate T ((affine_mod _ _ _).pow _)
    rw [← beyond (f := w) (by linarith : 0 < L),← integral_add i
        (k.indicator measurableSet_Ici)]
    refine integral_mono_ae (Excess.moderate T ((cap_mod T L).pow n))
        (i.add (k.indicator measurableSet_Ici)) ?_
    filter_upwards [above T] with x e
    simp only [cap,v,w,affine]
    split
    · rw [indicator_of_notMem (show x ∉ Ici (T+L) by rw [mem_Ici]; linarith),
          show (x-T)/13 = 0+1/13*(x-T) by ring,add_zero]
    rw [indicator_of_mem (show x ∈ Ici (T+L) by rw [mem_Ici]; linarith),
        show 2*(x-T)-4.4 = 2*L-4.4+2*(x-(T+L)) by ring]
    exact le_add_of_nonneg_left (pow_nonneg (by linarith) n)

structure Price (t L q : ℝ) : Prop where
    pos : 0 < t
    lower : 5.2 ≤ L
    rate : 25 ≤ t*L
    tail : Real.exp (-exponent t (t+L)) ≤ q

variable {q : ℝ} (h : Price t L q) (r : t ≤ T)

include h r

theorem Price.relative : survival (T+L)/survival T ≤ q := by
    have v : 0 ≤ L := by linarith only [h.lower]
    apply (survival_fall (le_add_of_nonneg_right v)).trans
    refine le_trans (Real.exp_le_exp.mpr (neg_le_neg ?_)) h.tail
    unfold exponent
    linarith only [mul_le_mul_of_nonneg_right r v]

theorem Price.weighted : T*(survival (T+L)/survival T) ≤ t*q := by
    have a := h.pos
    have b := a.trans_le r
    have l : 0 ≤ L := by linarith only [h.lower]
    have k : T ≤ t*Real.exp (exponent T (T+L)-exponent t (t+L)) := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) a.le)
        unfold exponent
        linarith only [mul_le_mul_of_nonneg_right h.rate (sub_nonneg.mpr r)]
    refine le_trans (mul_le_mul k (survival_fall (le_add_of_nonneg_right l))
        (div_nonneg (survival_pos _).le (survival_pos _).le) (by positivity)) ?_
    rw [mul_assoc,← Real.exp_add,show exponent T (T+L)-exponent t (t+L)+
        -exponent T (T+L) = -exponent t (t+L) by ring]
    exact mul_le_mul_of_nonneg_left h.tail a.le

theorem Price.moment (n : ℕ) :
        (∫ x, cap T L x^n ∂law T) ≤ capPower t L q n := by
    have s := h.pos
    have l := h.lower
    have m : 0 < t+L := by linarith
    refine (cap_split l _ _).trans (add_le_add
        (affine_bound le_rfl (by norm_num) s r n) ?_)
    exact (mul_le_mul_of_nonneg_left
        (affine_bound (show 0 ≤ 2*L-4.4 by linarith) (by norm_num : (0:ℝ) ≤ 2)
            m (add_le_add_right r _) n)
        (div_nonneg (survival_pos _).le (survival_pos _).le)).trans
        (mul_le_mul_of_nonneg_right (h.relative r)
            (bound_pos (by linarith) (by positivity) _))

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

/-! Uniform negative-error and mean bounds. For the mean the survival
ratio carries a factor T which must be kept inside the estimate. -/

theorem half_noise : noise.real (Iio 0) ≤ 1/2 := by
    let f := (Iio (0:ℝ)).indicator (fun _ => (1:ℝ))
    have g : Measurable f := measurable_const.indicator measurableSet_Iio
    have e : (∫ z, f z ∂noise) = noise.real (Iio 0) := by
        unfold f
        rw [integral_indicator measurableSet_Iio,setIntegral_const,
            smul_eq_mul,mul_one]
    have i : Integrable f noise := (integrable_const _).indicator measurableSet_Iio
    have j : Integrable (fun z => f (-z)) noise := by
        have u : (fun z => f (-z)) = (Ioi (0:ℝ)).indicator (fun _ => (1:ℝ)) := by
            ext z
            simp [f,indicator]
        rw [u]
        exact (integrable_const _).indicator measurableSet_Ioi
    have t : (∫ z, f z+f (-z) ∂noise) ≤ ∫ _ : ℝ, (1:ℝ) ∂noise := by
        refine integral_mono (i.add j) (integrable_const _) fun z => ?_
        simp [f,indicator]
        split_ifs <;> linarith
    rw [integral_add i j,symmetric_integral g,e,Moments.constant] at t
    linarith only [t]

variable {q : ℝ} (h : Price t L q) (r : t ≤ T)
include h r

theorem Price.first :
        T*(∫ x, cap T L x ∂law T) ≤ t*capPower t L q 1 := by
    have a := h.pos
    have b := a.trans_le r
    have l := h.lower
    have s : 0 < t+L := by linarith
    have v : 0 ≤ 2*L-4.4 := by linarith
    have z := cap_split h.lower T 1
    have e := affine_bound (show (0:ℝ) ≤ 0 by norm_num)
        (by norm_num : (0:ℝ) ≤ 1/13) b le_rfl 1
    have g := mul_le_mul_of_nonneg_left (affine_bound v (by norm_num : (0:ℝ) ≤ 2)
        s (add_le_add_right r _) 1) (div_nonneg (survival_pos (T+L)).le (survival_pos T).le)
    have w := mul_le_mul_of_nonneg_right (h.weighted r)
        (bound_pos v (show 0 ≤ 25*2/(t+L) by positivity) 1)
    simp only [pow_one] at z e g
    refine le_trans (mul_le_mul_of_nonneg_left (z.trans (add_le_add e g)) b.le) ?_
    rw [capPower,mul_add,mul_add,← mul_assoc,← mul_assoc]
    refine add_le_add (le_of_eq ?_) w
    simp [bound]
    field_simp

theorem Price.charge (m : 0 ≤ x)
        (v : 0.055^2/2 + 1.024*capPower t L q 2 ≤ a)
        (w : 1.024*(capPower t L q 3 + 0.4*capPower t L q 2) ≤ b) :
        credit T L x ≤ a+x*b := by
    let f := cap T L
    have i := Excess.moderate T ((cap_mod T L).pow 2)
    have j := Excess.moderate T ((cap_mod T L).pow 3)
    have e : (∫ y, tariff x (f y) ∂law T) =
            (∫ y, 1.024*(1+x*0.4)*f y^2 + 1.024*x*f y^3 ∂law T) := by
        apply integral_congr_ae
        filter_upwards [cap_nonneg h.lower T] with y hy
        unfold tariff f
        rw [abs_of_nonneg hy]
        ring
    unfold credit
    rw [e,integral_add (i.const_mul _) (j.const_mul _),integral_const_mul,integral_const_mul]
    linarith only [half_noise,v,mul_le_mul_of_nonneg_left w m,h.moment r 2,
        mul_le_mul_of_nonneg_left (h.moment r 2) m,mul_le_mul_of_nonneg_left (h.moment r 3) m]

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

/-! Rational certificates for the three price tests. The exponential
bounds use the integer part and a positive Taylor polynomial. -/

theorem discount (n : ℕ) (x : ℝ) (r : 0 ≤ x)
        (k : (n:ℝ)+x ≤ y) (a : 0 < z)
        (e : 1 ≤ z* (2.71828^n*(1+x+x^2/2+x^3/6+x^4/24+x^5/120))) :
        Real.exp (-y) ≤ z := by
    have v := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2.71828)
        (show 2.71828 ≤ Real.exp 1 by linarith only [Real.exp_one_gt_d9]) n
    rw [← Real.exp_nat_mul,mul_one] at v
    have b : 1+x+x^2/2+x^3/6+x^4/24+x^5/120 ≤ Real.exp x := by
        refine le_trans (le_of_eq ?_) (Real.sum_le_exp_of_nonneg r 6)
        norm_num [Finset.sum_range_succ,Nat.factorial]
    rw [Real.exp_neg,inv_le_iff_one_le_mul₀ (Real.exp_pos _)]
    refine e.trans (mul_le_mul_of_nonneg_left ?_ a.le)
    exact (mul_le_mul v b (by positivity) (by positivity)).trans
        ((Real.exp_add _ _).symm.trans_le (Real.exp_le_exp.mpr k))

theorem short_price : Price 45.2 5.2 0.00004825 := by
    refine ⟨by norm_num,by norm_num,by norm_num,?_⟩
    apply discount 9 0.9424 <;> norm_num [exponent]

theorem long_price : Price 40.312 6.55 0.00001099 := by
    refine ⟨by norm_num,by norm_num,by norm_num,?_⟩
    apply discount 11 0.419794 <;> norm_num [exponent]

theorem far_price : Price 46.55 6.55 0.00000215 := by
    refine ⟨by norm_num,by norm_num,by norm_num,?_⟩
    apply discount 13 0.05415 <;> norm_num [exponent]

def Allowance (T L a b : ℝ) := ∀ x : ℝ, 0 ≤ x → credit T L x ≤ a+x*b

theorem short_bill (e : 45.2 ≤ T) : Allowance T 5.2 0.008 0.021 := by
    intro x h
    apply short_price.charge e h <;> norm_num [capPower,bound]

theorem long_bill (e : 40.312 ≤ T) : Allowance T 6.55 0.00726 0.014 := by
    intro x h
    apply long_price.charge e h <;> norm_num [capPower,bound]

theorem far_bill (e : 46.55 ≤ T) : Allowance T 6.55 0.00522 0.004 := by
    intro x h
    apply far_price.charge e h <;> norm_num [capPower,bound]

theorem mean_bound (e : 40.312 ≤ T) :
        T*(∫ x, cap T 6.55 x ∂law T) ≤ 1.93 := by
    refine (long_price.first e).trans ?_
    norm_num [capPower,bound]

/-! Integration by parts for truncated Gaussian moments. At the origin
of the shifted coordinate retain the order-zero boundary term. -/

theorem normal (f : ℝ → ℝ) :
        (∫ z, f z ∂noise) = ∫ z, phi z * f z :=
    integral_gaussianReal_eq_integral_smul one_ne_zero

theorem normal_int {f : ℝ → ℝ} (i : Integrable f noise) :
        Integrable (fun z => phi z * f z) volume :=
    pdf_integrable (v := 1) (m := 0) one_ne_zero i

theorem decay {f : ℝ → ℝ} (m : Moderate f) :
        Tendsto (fun x => phi x * f x) atTop (𝓝 0) := by
    have v := (m.abs.source_limit).const_mul (phi 0/sourcePDF 0)
    rw [mul_zero] at v
    apply squeeze_zero_norm' _ v
    filter_upwards with x
    rw [Real.norm_eq_abs,abs_mul,abs_of_pos (phi_pos _),← mul_assoc]
    refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
    rw [phi_exp x,sourcePDF_exp x,← mul_assoc,div_mul_cancel₀ _ (sourcePDF_pos 0).ne']
    apply mul_le_mul_of_nonneg_left _ (phi_pos 0).le
    exact Real.exp_le_exp.mpr (by linarith only [sq_nonneg x])

def power (t : ℝ) (n : ℕ) := ∫ z in Ioi t, phi z * (z-t)^n

theorem power_nonneg (t : ℝ) (n : ℕ) : 0 ≤ power t n := by
    apply integral_nonneg_of_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with z hz
    exact mul_nonneg (phi_pos _).le (pow_nonneg (sub_nonneg.mpr (mem_Ioi.mp hz).le) _)

theorem power_eq (t : ℝ) (n : ℕ) :
        power t (n+1) + t * power t n =
        (n:ℝ) * power t (n-1) + phi t * (0:ℝ)^n := by
    let w (k : ℕ) (x : ℝ) := phi x * (x-t)^k
    have m (k : ℕ) : Moderate (fun x => (x-t)^k) :=
        (moderate_id.sub (moderate_const t)).pow k
    have i (k : ℕ) : Integrable (w k) (volume.restrict (Ioi t)) :=
        (normal_int ((m k).integrable 0 1)).integrableOn
    let g (x : ℝ) := w (n+1) x + t * w n x - (n:ℝ) * w (n-1) x
    have d (x : ℝ) (_ : x ∈ Ici t) : HasDerivAt (fun y => -(w n y)) (g x) x := by
        apply ((phi_deriv x).mul (((hasDerivAt_id' x).sub_const t).pow n)).neg.congr_deriv
        simp only [g,w,pow_succ,Pi.pow_apply]
        ring
    have c : Tendsto (fun y => -(w n y)) atTop (𝓝 0) := by
        simpa only [neg_zero] using (decay (m n)).neg
    have a : Integrable (fun x => w (n+1) x+t*w n x) (volume.restrict (Ioi t)) :=
        (i (n+1)).add ((i n).const_mul t)
    have b := (i (n-1)).const_mul (n:ℝ)
    have h : IntegrableOn g (Ioi t) volume := a.sub b
    have e := integral_Ioi_of_hasDerivAt_of_tendsto' d h c
    change (∫ x in Ioi t, w (n+1) x + t * w n x - (n:ℝ)*w (n-1) x) = _ at e
    rw [integral_sub a b,integral_add (i (n+1)) ((i n).const_mul t),
        integral_const_mul,integral_const_mul,
        zero_sub,neg_neg,show w n t = phi t*(0:ℝ)^n by simp only [w,sub_self]] at e
    unfold power
    unfold w at e
    linarith only [e]

theorem sigma : (∫ z, cutoff z ^ 2 ∂noise) ≤ 0.0053^2 := by
    have e (z : ℝ) : phi z * cutoff z ^ 2 =
            (Ioi (3.5:ℝ)).indicator (fun x => phi x * (x-3.5)^2) z := by
        by_cases hz : 3.5 < z
        · rw [indicator_of_mem (mem_Ioi.mpr hz),cutoff,max_eq_left (sub_nonneg.mpr hz.le)]
        rw [indicator_of_notMem (show z ∉ Ioi (3.5:ℝ) from hz),cutoff,
            max_eq_right (sub_nonpos.mpr (le_of_not_gt hz))]
        ring
    rw [normal]
    simp only [e,integral_indicator measurableSet_Ioi]
    change power 3.5 2 ≤ _
    have a : phi 3.5 ≤ 0.4*0.00219 := by
        rw [phi_exp]
        refine mul_le_mul phi_price ?_ (Real.exp_pos _).le (by norm_num)
        apply discount 6 0.125 <;> norm_num
    have b := power_eq 3.5 0
    have c := power_eq 3.5 1
    have d := power_eq 3.5 2
    have i := power_eq 3.5 3
    have j := power_eq 3.5 4
    have k := power_eq 3.5 5
    have l := power_eq 3.5 6
    norm_num at b c d i j k l
    linarith only [a,b,c,d,i,j,k,l,power_nonneg 3.5 7]

end Budget

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {x y z t k a b u v : ℝ}

namespace Budget

variable {T L A B : ℝ} {n : ℕ}

variable (f : Physical p l j true 13) (h : ChainStep p l j.T j.V)
    (c : j.Coarse (price p l j))

/-! Budget inequalities at the actual outgoing signal. Extract both
negative moments by varying the nonnegative multiplier. -/

include f

theorem total : pos (residue (dec p l) j.b) + neg (residue (dec p l) j.b) =
        price p l j :=
    (split (residue_mod (f.stat.side_mod l) _)).trans (risk_residue (f.stat.side_mod l) _)

theorem spent : 0.08*j.h ≤
        (∫ z, max z 0 * max (residue (dec p l) j.b z) 0 ^ 2 ∂noise) +
        2*Real.sqrt (neg (residue (dec p l) j.b)) :=
    upper (residue_mod (f.stat.side_mod l) _) (residue_mono f.stat l j.b) f.euler

include h

theorem negative_bounds (aL : 5.2 ≤ L) (bL : L ≤ j.length)
        (s : Allowance j.T L a b) :
        neg (residue (dec p l) j.b) ≤ a ∧ drag (residue (dec p l) j.b) ≤ b := by
    let w := residue (dec p l) j.b
    have m : Moderate w := residue_mod (f.stat.side_mod l) _
    have v (x : ℝ) (hx : 0 ≤ x) : neg w+x*drag w ≤ a+x*b := by
        refine le_trans ?_ ((f.debit_le h hx positive_noise aL bL).trans (s x hx))
        unfold neg drag
        rw [← integral_const_mul,← integral_add (m.neg.positivePart.sq.integrable 0 1)
            (((moderate_id.neg.positivePart.mul m.neg.positivePart.sq).integrable 0 1).const_mul _)]
        apply le_of_eq
        apply integral_congr_ae
        filter_upwards with z
        unfold negative hinge w
        ring
    have e : neg w ≤ a := by simpa using v 0 le_rfl
    refine ⟨e,?_⟩
    change drag w ≤ b
    by_contra! g
    let x := (a-neg w+1)/(drag w-b)
    have i : 0 < drag w-b := sub_pos.mpr g
    have t : 0 ≤ x := div_nonneg (by linarith only [e]) i.le
    have z : x*(drag w-b) = a-neg w+1 := div_mul_cancel₀ _ i.ne'
    linarith only [v x t,z]

include c

theorem scaled_mean (u : 6.55 ≤ j.length) :
        j.T*(tailMean p l j.T - j.b) ≤ 1.93 := by
    have i : (∫ x, excess p l j x ∂law j.T) = tailMean p l j.T-j.b := by
        unfold excess
        rw [integral_sub (Excess.moderate j.T f.moderate) (integrable_const _),
            Moments.constant,Excess.integral]
        rfl
    rw [← i]
    apply le_trans _ (mean_bound c.Tlow)
    exact mul_le_mul_of_nonneg_left
        (integral_mono_ae (Excess.moderate _ (f.moderate.sub (moderate_const _)))
            (Excess.moderate _ (cap_mod _ _)) (f.cap_le h (by norm_num) u))
        (by linarith only [c.Tlow])

theorem available (aL : 5.2 ≤ L) (bL : L ≤ j.length)
        (s : Allowance j.T L a b) :
        (∫ z, bill (residue (dec p l) j.b) (factor j.D) z ∂noise) ≤
            0.08*j.h+b+factor j.D*(0.0053*Real.sqrt (0.1*j.h+0.04)) := by
    have m := residue_mod (f.stat.side_mod l) j.b
    have i := (risk_residue (f.stat.side_mod l) j.b).trans_le c.price.2
    have k := positive m i sigma (max_le c.height c.wide) f.stein
    exact (lower m f.euler k).trans
        (add_le_add_right (add_le_add_left (negative_bounds f h aL bL s).2 _) _)

end Budget

end Lateral

end

end Witsenhausen.Anchor
