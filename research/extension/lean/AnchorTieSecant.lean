import AnchorCostChange

/-! A Lipschitz trace need not have an action derivative at every point.
The zero action derivative of the frozen conditional cost kills the
composition remainder. Ties make the two endpoint conventions agree. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Occupied

open Asymptotics

variable {p : Policy} {l : Bool} {a b m x : ℝ}

def G (p : Policy) (l : Bool) (x : ℝ) := envelope (enc p l) (dec p l) x - x^2/25

theorem G_right (h : Stationary p) (l : Bool) (x : ℝ) :
        G p l x = conditional (dec p l) x (after p l x) - x^2/25 := by
    rw [G,envelope]
    cases l
    · rw [h.right_trace]
    rw [h.left_trace,h.side_tie]

theorem G_traced (h : Stationary p) (l : Bool) (a b : ℝ) :
        G p l = fun t => conditional (dec p l) t (trace p l a b t) - t^2/25 := by
    funext t
    unfold trace
    split
    · next e => rw [e,G_right h]
    split
    · next e => rw [e,G_right h,h.side_tie]
    rfl

theorem G_cont (h : Stationary p) (r : PhysicalLip p l a b m) :
        ContinuousOn (G p l) (Icc a b) := by
    rw [G_traced h l a b]
    exact ((conditional_continuous (h.side_mod l)).comp_continuousOn
        (continuousOn_id.prodMk r.cont)).sub (by fun_prop)

theorem stationary_comp {F : ℝ → ℝ} (r : PhysicalLip p l a b m) (e : x ∈ Ioo a b)
        (f : HasDerivAt F 0 (trace p l a b x)) :
        HasDerivAt (F ∘ trace p l a b) 0 x := by
    rw [hasDerivAt_iff_isLittleO] at f ⊢
    simp only [smul_zero,sub_zero] at f ⊢
    have t := r.cont.continuousAt (Icc_mem_nhds e.1 e.2)
    apply (f.comp_tendsto t).trans_isBigO
    apply IsBigO.of_bound m
    filter_upwards [Icc_mem_nhds e.1 e.2] with y hy
    simp only [comp_apply,Real.norm_eq_abs]
    exact r y hy x (Ioo_subset_Icc_self e)

theorem G_deriv (h : Stationary p) (r : PhysicalLip p l a b m) (e : x ∈ Ioo a b) :
        HasDerivAt (G p l) (-0.08*trace p l a b x) x := by
    let u := trace p l a b
    let g := dec p l
    have f : HasDerivAt (conditional g x) 0 (u x) := by
        have k := (hasDerivAt_id' (u x)).sub_const x
        apply (((k.pow 2).div_const 25).add (risk_deriv (h.side_mod l) (u x))).congr_deriv
        rw [show velocity (dec p l) (u x) = 0.08*(x-u x) from h.trace_euler _ _ _ _]
        norm_num
        ring
    have t : ContinuousAt u x := r.cont.continuousAt (Icc_mem_nhds e.1 e.2)
    have w : HasDerivAt (fun z => (z-x)*u z) (u x) x := by
        rw [hasDerivAt_iff_isLittleO]
        have y : (fun z => u z-u x) =o[𝓝 x] (fun _ => (1:ℝ)) :=
            (isLittleO_one_iff ℝ).mpr (by simpa using t.tendsto.sub_const (u x))
        have z := (isBigO_refl (fun z : ℝ => z-x) (𝓝 x)).mul_isLittleO y
        simp only [mul_one] at z
        exact z.congr_left (fun y => by simp only [smul_eq_mul]; ring)
    have d := ((stationary_comp r e f).sub_const (x^2/25)).sub (w.const_mul 0.08)
    have v : G p l = fun z => (conditional g x ∘ u) z - x^2/25 - 0.08*((z-x)*u z) := by
        rw [G_traced h l a b]
        funext y
        simp only [conditional,comp_apply,u,g]
        ring
    rw [v]
    exact d.congr_deriv (by unfold u; ring)

end Occupied

namespace Occupied

open Panel Distance

variable {p : Policy} {a : Chart} {l : Bool} {u v m : ℝ}

/-! Integration by parts for the centered occupied cost. The two
one-sided primitives have opposite orientations and include the
boundary values of the occupied conditional cost. -/

def front (p : Policy) (l : Bool) (t : ℝ) :=
    ((∫ x in Iio t, G p l x ∂source)-Shape.F t*G p l t)/0.08

def back (p : Policy) (l : Bool) (t : ℝ) :=
    ((∫ x in Ioi t, G p l x ∂source)-survival t*G p l t)/0.08

def primitive (p : Policy) (l : Bool) (t : ℝ) := front p l t+back p l t

theorem G_integrable (h : Root p a) (l : Bool) : Integrable (G p l) source :=
    (price_int h (fixed h l) l).sub' ((moderate_id.sq.integrable 0 25).div_const _)

theorem G_measurable (h : Stationary p) (l : Bool) : Measurable (G p l) :=
    ((conditional_continuous (h.side_mod l)).measurable.comp
        (measurable_id.prodMk (h.ordered_side l).measurable)).sub (by fun_prop)

theorem G_diff (h : Stationary p) (w : PhysicalLip p l u v m) (b : u < v) :
        G p l v-G p l u = -0.08*(∫ x in u..v, trace p l u v x) := by
    have t := (continuousOn_const (c := (-0.08:ℝ))).mul w.cont
    have e := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le b.le
        (G_cont h w) (fun _ x => G_deriv h w x)
        ((intervalIntegrable_iff_integrableOn_Icc_of_le b.le).mpr t.integrableOn_Icc)
    rw [← e,intervalIntegral.integral_const_mul]

theorem parts (h : Stationary p) (w : PhysicalLip p l u v m) (b : u < v)
        (k : Kind) (e : k ≠ .money) :
        (∫ x in Ioo u v, G p l x ∂source) =
            G p l v*k.weight v-G p l u*k.weight u +
            0.08*total k (dec p l) p l u v := by
    have wm (x : ℝ) : HasDerivAt k.weight (sourcePDF x) x := by
        cases k
        · contradiction
        · exact Kind.weight_deriv .head _
        exact Kind.weight_deriv .rest _
    have t : ContinuousOn (fun x => -0.08*trace p l u v x) (Icc u v) :=
        continuousOn_const.mul w.cont
    have i := intervalIntegral.integral_mul_deriv_eq_deriv_mul_of_hasDerivAt
        (a := u) (b := v) (u := G p l) (v := k.weight)
        (u' := fun x => -0.08*trace p l u v x) (v' := sourcePDF)
        (by rw [uIcc_of_le b.le]; exact G_cont h w)
        (continuous_iff_continuousAt.mpr fun x => (wm x).continuousAt).continuousOn
        (by rw [min_eq_left b.le,max_eq_right b.le]; exact fun _ x => G_deriv h w x)
        (fun x _ => wm x) ((intervalIntegrable_iff_integrableOn_Icc_of_le
            b.le).mpr t.integrableOn_Icc) (sourcePDF_cont.intervalIntegrable _ _)
    have x : (∫ x in Ioo u v, G p l x ∂source) =
            ∫ x in u..v, G p l x*sourcePDF x := by
        rw [source_integral measurableSet_Ioo,intervalIntegral.integral_of_le b.le,
            integral_Ioc_eq_integral_Ioo]
        exact integral_congr_ae (.of_forall fun _ => mul_comm _ _)
    rw [x,i,sub_eq_add_neg _ (∫ x in u..v, -0.08*trace p l u v x*k.weight x)]
    congr 1
    rw [total,← intervalIntegral.integral_neg,← intervalIntegral.integral_const_mul,
        intervalIntegral.integral_of_le b.le,intervalIntegral.integral_of_le b.le,
        integral_Ioc_eq_integral_Ioo,integral_Ioc_eq_integral_Ioo]
    apply setIntegral_congr_fun measurableSet_Ioo
    intro x hx
    simp only [Kind.charge,Kind.amount,e,if_false,trace_inside p l hx]
    ring

theorem front_diff (h : Root p a) (w : PhysicalLip p l u v m) (b : u < v) :
        total .head (dec p l) p l u v = front p l v-front p l u := by
    have i := G_integrable h l
    have y := parts h.equations w b .head (by decide)
    simp only [Kind.weight] at y
    unfold front
    rw [← source_cut b.le,integral_add_measure i.restrict i.restrict]
    rw [y]
    ring

theorem back_diff (h : Root p a) (w : PhysicalLip p l u v m) (b : u < v) :
        total .rest (dec p l) p l u v = back p l u-back p l v := by
    have i := G_integrable h l
    have y := parts h.equations w b .rest (by decide)
    simp only [Kind.weight] at y
    unfold back
    rw [ray_add i b.le]
    rw [y]
    ring

end Occupied

namespace Occupied

open Panel Distance Reference

variable {p : Policy} {a : Chart} {l : Bool}

/-! The opposite-side contribution and the exact initial constant in
the integrated Euler equation. The global cost is retained as a term. -/

theorem G_flip (p : Policy) (l : Bool) (x : ℝ) : G p l (-x) = G p (!l) x := by
    cases l <;> simp only [G,envelope,conditional,enc,dec,turn,Bool.not_true,
        Bool.not_false,Bool.false_eq_true,if_true,if_false,risk_reflect p.measurable_receiver,
        reflect,neg_neg] <;> ring

theorem front_flip (h : Stationary p) (l : Bool) (x : ℝ) :
        front p l (-x) = back p (!l) x := by
    rw [front,back,Cal.F_flip,G_flip,Cal.neg_source,
        integral_map (φ := fun x : ℝ => -x) measurable_neg.aemeasurable
            (G_measurable h l).aestronglyMeasurable,
        show ((-·) ⁻¹' Iio (-x)) = Ioi x by ext; simp]
    simp only [G_flip]

def second := ∫ x : ℝ, x^2/25 ∂source

theorem G_total (h : Root p a) (l : Bool) :
        (∫ x, G p l x ∂source) = (cost p).toReal-second := by
    have j : (∫ x, G p false x ∂source) = (cost p).toReal-second := by
        rw [show (cost p).toReal = _ from price_real h (g := p.receiver) (fixed h false)]
        exact integral_sub (price_int h (fixed h false) false)
            ((moderate_id.sq.integrable 0 25).div_const _)
    cases l
    · exact j
    rw [← symmetric_integral (G_measurable h.equations true)]
    simp only [G_flip,Bool.not_true]
    exact j

theorem G_id (h : Root p a) (l : Bool) (x : ℝ) :
        G p l x = (cost p).toReal-second-0.08*primitive p l x := by
    have i := G_integrable h l
    have e := G_total h l
    conv_lhs at e =>
        rw [← source_split x,integral_add_measure i.restrict i.restrict]
    rw [← e,primitive,front,back,Cal.F_tail]
    ring

theorem primitive_step (h : Root p a) (l : Bool) (n : ℕ) :
        primitive p l (a.cut l (n+1)) = primitive p l (a.cut l n) +
        ∫ x in a.cut l n..a.cut l (n+1), trace p l (a.cut l n) (a.cut l (n+1)) x := by
    have e := G_diff h.equations (h.geometry l n).lip (advancing h l (Nat.lt_succ_self n))
    rw [G_id h,G_id h] at e
    linarith only [e]

theorem front_link (h : Root p a) (l : Bool) :
        forward .head (dec p l) p a l = front p l (a.h l)-back p (!l) (a.t (!l)) := by
    have e (i : Index) :
            block .head (dec p l) p a l i = front p l (a.atCut l i)-front p l (a.atPrev l i) :=
        front_diff h ((h.core.sides l).lip i) (order h l i)
    simp_rw [forward,e]
    rw [← front_flip h.equations]
    change (∑ i : Fin 6, (front p l (a.atCut l i)-front p l (a.atPrev l i))) =
        front p l (a.h l)-front p l (-a.t (!l))
    simp only [Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,add_zero]
    change front p l (a.t l)-front p l (-a.t (!l)) +
        (front p l (a.v l)-front p l (a.t l) +
        (front p l (a.u l)-front p l (a.v l) +
        (front p l (a.w l)-front p l (a.u l) +
        (front p l (a.y l)-front p l (a.w l) +
        (front p l (a.h l)-front p l (a.y l)))))) = _
    ring

theorem back_link (h : Root p a) (l : Bool) :
        opposite .rest (dec p l) p a l = back p l (a.t l)-back p l (a.h l) := by
    have e (i : Index) :
            block .rest (dec p l) p a l i = back p l (a.atPrev l i)-back p l (a.atCut l i) :=
        back_diff h ((h.core.sides l).lip i) (order h l i)
    simp only [opposite,e,Fin.sum_univ_succ,Finset.univ_eq_empty,Finset.sum_empty,add_zero]
    change back p l (a.t l)-back p l (a.v l) +
        (back p l (a.v l)-back p l (a.u l) +
        (back p l (a.u l)-back p l (a.w l) +
        (back p l (a.w l)-back p l (a.y l) +
        (back p l (a.y l)-back p l (a.h l))))) = _
    ring

end Occupied

namespace Occupied

open Panel Distance

variable {p : Policy} {a : Chart} {l : Bool}

/-! Pass to the limit in the boundary term of the primitive. Absolute
integrability handles the remaining cost integral and the Gaussian
density times a moderate function tends to zero. -/

theorem G_mod (h : Root p a) (l : Bool) : Moderate (G p l) := by
    have i := (Lateral.physical_root h l 0).moderate
    have m : Moderate (fun x => (enc p l x-x)^2/25 + Fixed.riskCap (enc p l x)+x^2/25) := by
        unfold Fixed.riskCap
        fun_prop
    refine m.majorant (G_measurable h.equations l) (fun x => ?_)
    refine (abs_sub _ _).trans ?_
    rw [abs_of_nonneg (envelope_nn _ _ _),abs_of_nonneg (by positivity : 0 ≤ x^2/25)]
    exact add_le_add (add_le_add le_rfl ((fixed h l).price _)) le_rfl

theorem product_limit (h : Root p a) (l : Bool) :
        Tendsto (fun n => survival (a.cut l n)*G p l (a.cut l n)) atTop (𝓝 0) := by
    have k : Tendsto (a.cut l) atTop atTop :=
        tendsto_atTop_mono (fun n => by linarith only [(h.cut_growth l n).1])
            (tendsto_natCast_atTop_atTop (R := ℝ))
    have b := ((G_mod h l).abs.source_limit.comp k)
    refine squeeze_zero_norm' ?_ b
    filter_upwards with n
    have e : 25 ≤ a.cut l n := by
        linarith only [(h.cut_growth l n).1,Nat.cast_nonneg (α := ℝ) n]
    rw [Real.norm_eq_abs,abs_mul,abs_of_pos (survival_pos _)]
    apply mul_le_mul_of_nonneg_right _ (abs_nonneg _)
    linarith only [mills_upper (show 0 ≤ a.cut l n by linarith only [e]),
        mul_le_mul_of_nonneg_left e (survival_pos (a.cut l n)).le]

theorem back_limit (h : Root p a) (l : Bool) :
        Tendsto (fun n => back p l (a.cut l n)) atTop (𝓝 0) := by
    have i := G_integrable h l
    have k : Tendsto (fun n => ∫ x in Ioi (a.cut l n), G p l x ∂source) atTop (𝓝 0) := by
        let y := ∫ x in Ioi (a.h l), G p l x ∂source
        have t := tendsto_const_nhds (x := y) (f := atTop) |>.sub (exhaustion h l i)
        change Tendsto _ _ (𝓝 (y-y)) at t
        rw [sub_self] at t
        refine t.congr' (.of_forall fun n => ?_)
        have e : a.h l ≤ a.cut l n := by
            rw [← a.start]
            exact (advancing h l).monotone (Nat.zero_le _)
        change y - ∑ j ∈ Finset.range n, part a l j (G p l) = _
        rw [prefix_eq h l i]
        unfold y
        rw [ray_add i e,add_sub_cancel_left]
    simpa only [back,sub_zero,zero_div] using (k.sub (product_limit h l)).div_const 0.08

theorem primitive_limit (h : Root p a) (l : Bool) :
        Tendsto (fun N => ∑ n ∈ Finset.range N, layerSum .rest (dec p l) p a l n)
            atTop (𝓝 (back p l (a.h l))) := by
    have w (n : ℕ) : layerSum .rest (dec p l) p a l n =
            back p l (a.cut l n)-back p l (a.cut l (n+1)) :=
        back_diff h (h.geometry l n).lip (advancing h l (Nat.lt_succ_self n))
    simp_rw [w,Finset.sum_range_sub' (fun n => back p l (a.cut l n)),a.start]
    simpa using (back_limit h l).const_sub (back p l (a.h l))

theorem primitive_split (h : Root p a) (l : Bool) (g j : ℝ → ℝ) :
        primitive p l (a.h l) =
        forward .head g p a l+opposite .rest j p a (!l)+
        back p l (a.h l)+back p (!l) (a.h (!l)) := by
    change primitive p l (a.h l) =
        forward .head (dec p l) p a l+opposite .rest (dec p (!l)) p a (!l)+
        back p l (a.h l)+back p (!l) (a.h (!l))
    rw [front_link h,back_link h,primitive]
    ring

end Occupied

namespace Occupied

open Distance Lateral

variable {p q : Policy} {a b : Chart} {d : ℝ}

/-! The first accumulated tie. Subtracting the actual price divided
by 0.08 normalizes the primitive for arbitrary stationary pairs. -/

theorem Paired.back_le (h : Paired p a q b d) (s : ChangeCells) (l : Bool) :
        |back p l (a.h l)-back q l (b.h l)| ≤ 0.0002*d := by
    refine geometric (primitive_limit h.one l) (primitive_limit h.two l)
        (mul_nonneg (by norm_num) h.pos.le) (by norm_num : (0:ℝ) ≤ 0.024) (fun n => ?_)
    exact h.layer_le s (fixed h.one l) .rest (by decide) l n

theorem Paired.first_le (h : Paired p a q b d) (s : ChangeCells) (l : Bool) :
        |primitive p l (a.h l)-primitive q l (b.h l)-bill p a q b l| ≤ 0.84*d := by
    have u := h.forward_le s (fixed h.one l) .head l
    have v := h.opposite_le s (fixed h.one (!l)) .rest (by decide) (!l)
    have x := h.back_le s l
    have y := h.back_le s (!l)
    simp +decide only [centerBound, if_true, if_false] at u v
    rw [primitive_split h.one l (dec p l) (dec p (!l)),
        primitive_split h.two l (dec p l) (dec p (!l)),abs_le]
    constructor <;> linarith only [h.pos,(abs_le.mp u).1,(abs_le.mp u).2,
        (abs_le.mp v).1,(abs_le.mp v).2,(abs_le.mp x).1,(abs_le.mp x).2,
        (abs_le.mp y).1,(abs_le.mp y).2]

def amount (p : Policy) (l : Bool) (t : ℝ) := primitive p l t-(Anchor.cost p).toReal/0.08

def Accumulated (p : Policy) (a : Chart) (q : Policy) (b : Chart) (l : Bool) (n : ℕ)
        (d : ℝ) : Prop :=
    let j := band p a l n
    let k := band q b l n
    let D := (j.D+k.D)/2
    ∃ e ∈ Icc (0:ℝ) (0.054*D),
        |amount p l j.T-amount q l k.T-((j.B+k.B)/2+e)*(j.T-k.T)| ≤ 0.147*D*Distance.scale d n

theorem Paired.start (h : Paired p a q b d) (s : ChangeCells)
        (c : |(Anchor.cost p).toReal-(Anchor.cost q).toReal| ≤ 0.01*d) (l : Bool) :
        Accumulated p a q b l 0 d := by
    have u : 8.4 ≤ after p l (a.h l)-leftValue p a l := by
        rw [← a.start]
        exact (h.one.geometry l 0).distance.1
    have v : 8.4 ≤ after q l (b.h l)-leftValue q b l := by
        rw [← b.start]
        exact (h.two.geometry l 0).distance.1
    let D := ((after p l (a.h l)-leftValue p a l)+(after q l (b.h l)-leftValue q b l))/2
    have w : 8.4 ≤ D := by unfold D; linarith only [u,v]
    simp only [Accumulated,band,atCuts,Chart.prev,a.start,b.start,Distance.scale,
        pow_zero,one_mul]
    refine ⟨0,⟨le_rfl,show 0 ≤ 0.054*D by linarith only [w]⟩,?_⟩
    rw [add_zero]
    change |amount p l (a.h l)-amount q l (b.h l)-bill p a q b l| ≤ 0.147*D*d
    have x := h.first_le s l
    unfold amount
    rw [show ∀ z : ℝ, z/0.08 = 12.5*z from fun z => by ring]
    rw [show (Anchor.cost q).toReal/0.08 = 12.5*(Anchor.cost q).toReal by ring,abs_le]
    constructor <;> linarith only [h.pos,mul_le_mul_of_nonneg_right w h.pos.le,
        (abs_le.mp x).1,(abs_le.mp x).2,(abs_le.mp c).1,(abs_le.mp c).2]

end Occupied

namespace Occupied

open Distance Lateral

variable {p q : Policy} {a b : Chart} {d : ℝ} {l : Bool} {n : ℕ}

/-! The common part and the extra interval are integrated separately.
The latter has mean input exactly half the sum of the lengths. -/

theorem disp_bounds (h : Root p a) (l : Bool) (n : ℕ)
        {x : ℝ} (e : x ∈ Icc 0 (a.len l n)) :
        0 ≤ displacement p a l n x ∧ displacement p a l n x ≤ x/23 := by
    have u := physical_root h l n
    have k : a.cut l n+x ∈ Icc (a.cut l n) (a.cut l (n+1)) :=
        ⟨le_add_of_nonneg_right e.1,le_sub_iff_add_le'.mp e.2⟩
    have b := probe_at (u.stat.ordered_side l) u.here u.hi k 0
    refine ⟨b.1,?_⟩
    simpa only [band,atCuts,add_sub_cancel_left] using b.2.1

theorem disp_int (h : Root p a) {x y : ℝ} (e : 0 ≤ x) (i : x ≤ y) (j : y ≤ a.len l n) :
        IntervalIntegrable (displacement p a l n) volume x y := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le i]
    have r : ContinuousOn (fun t => trace p l (a.cut l n) (a.cut l (n+1))
            (a.cut l n+t)) (Icc x y) := by
        apply (h.geometry l n).lip.cont.comp (continuous_const.add continuous_id).continuousOn
        intro t ht
        exact ⟨le_add_of_nonneg_right (e.trans ht.1),le_sub_iff_add_le'.mp (ht.2.trans j)⟩
    exact (r.sub continuousOn_const).integrableOn_Icc

theorem extra (h : Root p a) {x : ℝ} (e : 0 ≤ x) (i : x ≤ a.len l n) :
        ∃ z ∈ Icc 0 ((a.len l n+x)/2/23),
        (∫ t in x..a.len l n, displacement p a l n t) = z*(a.len l n-x) := by
    rcases i.eq_or_lt with r|r
    · rw [r]
      exact ⟨0,⟨le_rfl,by linarith⟩,by simp⟩
    have k := disp_int h e r.le (le_refl (a.len l n))
    have u := intervalIntegral.integral_nonneg (μ := volume) r.le (fun t ht =>
        (disp_bounds h l n ⟨e.trans ht.1,ht.2⟩).1)
    have v := intervalIntegral.integral_mono_on r.le k
        ((continuous_id' : Continuous (fun x : ℝ => x)).div_const 23 |>.intervalIntegrable _ _)
        (fun t ht => (disp_bounds h l n ⟨e.trans ht.1,ht.2⟩).2)
    rw [intervalIntegral.integral_div,integral_id] at v
    have w := sub_pos.mpr r
    exact ⟨(∫ t in x..a.len l n, displacement p a l n t)/(a.len l n-x),
        ⟨div_nonneg u w.le,(div_le_iff₀ w).mpr (by linarith only [v])⟩,
        (div_mul_cancel₀ _ w.ne').symm⟩

def area (p : Policy) (a : Chart) (l : Bool) (n : ℕ) :=
    ∫ t in (0:ℝ)..a.len l n, displacement p a l n t

theorem common (h : Pair p a q b d) (l : Bool) (n : ℕ) (i : a.len l n ≤ b.len l n) :
        ∃ z ∈ Icc 0 ((a.len l n+b.len l n)/2/23),
        |area p a l n-area q b l n-z*(a.len l n-b.len l n)| ≤
            0.32*((a.len l n+b.len l n)/2)*Distance.scale d n := by
    have u : 0 ≤ a.len l n := (sub_pos.mpr (physical_root h.one l n).hi).le
    obtain ⟨z,zr,e⟩ := extra h.two u i
    rw [add_comm] at zr
    refine ⟨z,zr,?_⟩
    have x := disp_int h.one le_rfl u le_rfl
    have y := disp_int h.two le_rfl u i
    have k := disp_int h.two u i le_rfl
    unfold area
    rw [← intervalIntegral.integral_add_adjacent_intervals y k,e,
        show ∀ r s : ℝ, r-(s+z*(b.len l n-a.len l n))-z*(a.len l n-b.len l n) = r-s
            from fun _ _ => by ring,← intervalIntegral.integral_sub x y]
    refine (intervalIntegral.abs_integral_le_integral_abs u).trans ?_
    have w := scale_pos h.pos n
    refine (intervalIntegral.integral_mono_on u (x.sub y).abs
        (intervalIntegrable_const (c := 0.32*Distance.scale d n)) (fun t ht => ?_)).trans ?_
    · exact (h.shape ht.1 l n ht.2 (ht.2.trans i)).trans (mul_le_mul_of_nonneg_right
            (by linarith only [min_le_right t (8:ℝ)]) w.le)
    rw [intervalIntegral.integral_const,smul_eq_mul]
    linarith only [mul_le_mul_of_nonneg_right i w.le]

theorem areas (h : Pair p a q b d) (l : Bool) (n : ℕ) :
        ∃ z ∈ Icc 0 ((a.len l n+b.len l n)/2/23),
        |area p a l n-area q b l n-z*(a.len l n-b.len l n)| ≤
            0.32*((a.len l n+b.len l n)/2)*Distance.scale d n := by
    rcases le_total (a.len l n) (b.len l n) with r|r
    · exact common h l n r
    obtain ⟨z,zr,e⟩ := common h.flip l n r
    rw [add_comm (b.len l n)] at zr e
    refine ⟨z,zr,?_⟩
    rwa [← abs_neg,show -(area p a l n-area q b l n-z*(a.len l n-b.len l n)) =
        area q b l n-area p a l n-z*(b.len l n-a.len l n) by ring]

/-! Propagation of the primitive error at its physical scale. -/

theorem amount_step (h : Root p a) (l : Bool) (n : ℕ) :
        amount p l (a.cut l (n+1)) = amount p l (a.cut l n) +
            a.len l n*after p l (a.cut l n) + area p a l n := by
    have x : 0 ≤ a.len l n := (sub_pos.mpr (physical_root h l n).hi).le
    have r := (disp_int h le_rfl x le_rfl).add
        (intervalIntegrable_const (c := after p l (a.cut l n)))
    simp only [displacement,sub_add_cancel] at r
    unfold amount area displacement
    rw [primitive_step h,intervalIntegral.integral_sub r intervalIntegrable_const,
        intervalIntegral.integral_comp_add_left,intervalIntegral.integral_const,
        smul_eq_mul,add_zero,sub_zero,Chart.len,add_sub_cancel]
    ring

theorem recur {D E L U V e f R R' z t : ℝ}
        (i : 0 ≤ t) (j : 0 ≤ D) (k : 0 ≤ E) (m : 0 ≤ L)
        (u : |U| ≤ t) (v : |V| ≤ t)
        (r : e ∈ Icc 0 (0.054*D)) (s : f ∈ Icc 0 (L/23))
        (a : 0.41*D ≤ 0.65*E) (b : L ≤ 1.24*E)
        (w : |R| ≤ 0.147*D*t) (y : |z| ≤ 0.32*L*t)
        (c : R' = R+(e-D-f)*V+L*U+z) :
        |R'| ≤ 0.147*E*(24*t) := by
    have p : |e-D-f| ≤ D+0.054*E := by
        rw [abs_le]
        constructor <;> linarith only [r.1,r.2,s.1,s.2,b,j,k]
    have q := mul_le_mul p v (abs_nonneg _) (by linarith only [j,k])
    have n := mul_le_mul_of_nonneg_left u m
    rw [← abs_mul] at q
    rw [← abs_of_nonneg m,← abs_mul,abs_of_nonneg m] at n
    rw [c,abs_le]
    constructor <;> linarith only [(abs_le.mp w).1,(abs_le.mp w).2,(abs_le.mp y).1,
        (abs_le.mp y).2,(abs_le.mp q).1,(abs_le.mp q).2,(abs_le.mp n).1,(abs_le.mp n).2,
        mul_le_mul_of_nonneg_right a i,mul_le_mul_of_nonneg_right b i,mul_nonneg k i]

theorem advance (h : Pair p a q b d) (r : Accumulated p a q b l n d) :
        Accumulated p a q b l (n+1) d := by
    let j := band p a l n
    let k := band q b l n
    let D := (j.D+k.D)/2
    let E := (j.E+k.E)/2
    let L := (a.len l n+b.len l n)/2
    have x : Zone j := root_zone h.one l n
    have y : Zone k := root_zone h.two l n
    have m : 0 ≤ L := by
        change 0 ≤ (j.length+k.length)/2
        linarith only [x.length,y.length]
    have z : L ≤ 1.24*E := by
        change (j.V-j.T+(k.V-k.T))/2 ≤ 1.24*((j.E+k.E)/2)
        linarith only [x.next.step.2,y.next.step.2]
    have s : 0.41*D ≤ 0.65*E := by
        unfold D E
        linarith only [x.here.offset.1,y.here.offset.1,x.next.earlier.2,y.next.earlier.2]
    obtain ⟨e,er,old⟩ := r
    obtain ⟨f,fr,err⟩ := areas h l n
    have w : f ∈ Icc 0 (L/23) := fr
    refine ⟨f,⟨w.1,show f ≤ 0.054*E by linarith only [z,w.2,m]⟩,?_⟩
    rw [scale_succ]
    apply recur (D := D) (E := E) (L := L) (scale_pos h.pos n).le
        (by unfold D; linarith only [x.here.distance.1,y.here.distance.1])
        (by linarith only [m,z]) m (h.bounds l n).1 (h.bounds l n).2 er fr s z old err
    simp only [L,D,j,k,Triple.D,band,atCuts,Chart.prev,amount_step h.one,amount_step h.two]
    unfold Chart.len
    ring

theorem Paired.all (h : Paired p a q b d) (s : ChangeCells)
        (c : |(Anchor.cost p).toReal-(Anchor.cost q).toReal| ≤ 0.01*d) (l : Bool) (n : ℕ) :
        Accumulated p a q b l n d := by
    induction n with
    | zero => exact h.start s c l
    | succ i u => exact advance h.toPair u

end Occupied

namespace Lateral

open Distance Occupied Triple

variable {p q : Policy} {a b : Chart} {d : ℝ} {l : Bool} {n : ℕ} {j k : Triple}

/-! The arithmetic product rule in the occupied-cost identity.
Both solutions are evaluated at their own cut and cutRisk. -/

def gap (j k : Triple) := (j.D+k.D)/2

def tilt (j k : Triple) := ((j.h+k.h)/2)/gap j k

structure Tie (j k : Triple) (t r : ℝ) : Prop where
    shift : 0.41 ≤ tilt j k ∧ tilt j k ≤ 0.55
    bound : ∃ e ∈ Icc (0:ℝ) 0.054,
        |gap j k*((1-e)*((j.T-k.T)/t)-tilt j k*((j.b-k.b)/t))-r/0.08| ≤ 0.147*gap j k

theorem gap_ge (x : Zone j) (y : Zone k) : 8.4 ≤ gap j k := by
    unfold gap
    linarith only [x.here.distance.1,y.here.distance.1]

theorem gap_pos (x : Zone j) (y : Zone k) : 0 < gap j k :=
    lt_of_lt_of_le (by norm_num) (gap_ge x y)

theorem amount_cost (x : Root p a) (l : Bool) (t : ℝ) :
        amount p l t = ((t^2-(after p l t-t)^2)/25-risk (dec p l) (after p l t)-second)/0.08 := by
    have m := G_id x l t
    rw [G_right x.equations,conditional] at m
    unfold amount
    rw [sub_eq_iff_eq_add,← add_div,eq_div_iff (by norm_num : (0.08:ℝ) ≠ 0)]
    linarith only [m]

def cutRisk (p : Policy) (l : Bool) (j : Triple) := risk (dec p l) j.b

theorem tie_at (x : Root p a) (y : Root q b) (d₀ : 0 < d)
        (r : Accumulated p a q b l n d) :
        let j := band p a l n
        let k := band q b l n
        Tie j k (Distance.scale d n) ((cutRisk p l j-cutRisk q l k)/Distance.scale d n) := by
    let j := band p a l n
    let k := band q b l n
    let t := Distance.scale d n
    have pos : 0 < t := scale_pos d₀ n
    have X : Zone j := root_zone x l n
    have Y : Zone k := root_zone y l n
    have h := gap_pos X Y
    constructor
    · change 0.41 ≤ tilt j k ∧ tilt j k ≤ 0.55
      rw [tilt,le_div_iff₀ h,div_le_iff₀ h,gap]
      constructor <;> linarith only [X.here.offset.1,X.here.offset.2,
        Y.here.offset.1,Y.here.offset.2]
    obtain ⟨e,w,v⟩ := r
    have w' : 0 ≤ e ∧ e ≤ 0.054*gap j k := w
    refine ⟨e/gap j k,⟨div_nonneg w'.1 h.le,(div_le_iff₀ h).mpr w'.2⟩,?_⟩
    rw [amount_cost x,amount_cost y] at v
    let A (j : Triple) (r : ℝ) := ((j.T^2-j.h^2)/25-r-second)/0.08
    change |A j (cutRisk p l j)-A k (cutRisk q l k)-((j.B+k.B)/2+e)*(j.T-k.T)| ≤
        0.147*gap j k*t at v
    change |gap j k*((1-e/gap j k)*((j.T-k.T)/t)-tilt j k*((j.b-k.b)/t))-
        (cutRisk p l j-cutRisk q l k)/t/0.08| ≤ 0.147*gap j k
    apply (mul_le_mul_iff_left₀ pos).mp
    rw [← abs_of_pos pos,← abs_mul,abs_of_pos pos]
    refine le_trans (le_of_eq (congrArg abs ?_)) v
    unfold tilt
    field_simp
    unfold A gap D Triple.h
    ring

end Lateral

end

end Witsenhausen.Anchor
