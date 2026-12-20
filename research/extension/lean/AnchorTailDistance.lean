import AnchorBranchCurvature
import Mathlib.Analysis.Complex.ExponentialBounds

/-! Bounds on changes of a single layer in physical units. The
comparison at fractional positions also accounts for unequal lengths. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Distance

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {x y d : ℝ}

def scale (d : ℝ) (n : ℕ) := 24^n*d

theorem scale_pos (u : 0 < d) (n : ℕ) : 0 < scale d n := by unfold scale; positivity

theorem scale_succ (d : ℝ) (n : ℕ) : scale d (n+1) = 24*scale d n := by
    rw [scale,scale,pow_succ]
    ring

structure Pair (p : Policy) (a : Chart) (q : Policy) (b : Chart) (d : ℝ) : Prop where
    one : Root p a
    two : Root q b
    pos : 0 < d
    bound : dist p a q b ≤ d

theorem dist_swap (p : Policy) (a : Chart) (q : Policy) (b : Chart) :
        dist q b p a = dist p a q b := by
    unfold dist
    congr 2
    funext i
    have e : clip b a i = clip a b i := by unfold clip; rw [min_comm (b.len _ _)]
    simp only [term,jumpTerm,cutTerm,shapeTerm,abs_div,e]
    rw [abs_sub_comm (action q b i),abs_sub_comm (b.cut _ _),abs_sub_comm (displacement q b _ _ _)]

theorem Pair.flip (r : Pair p a q b d) : Pair q b p a d :=
    ⟨r.two,r.one,r.pos,(dist_swap p a q b).trans_le r.bound⟩

theorem Pair.bounds (r : Pair p a q b d) (l : Bool) (n : ℕ) :
        |after p l (a.cut l n)-after q l (b.cut l n)| ≤ scale d n ∧
        |a.cut l n-b.cut l n| ≤ scale d n := by
    have w := (le_dist r.one r.two ⟨l,n,1,by norm_num⟩).trans r.bound
    simp only [term,max_le_iff,jumpTerm,cutTerm,action,abs_div,
        abs_of_pos (by positivity : (0:ℝ) < 24^n)] at w
    rw [scale,mul_comm]
    exact ⟨(div_le_iff₀ (by positivity)).mp w.1,(div_le_iff₀ (by positivity)).mp w.2.1⟩

theorem Pair.length (r : Pair p a q b d) (l : Bool) (n : ℕ) :
        |a.len l n-b.len l n| ≤ 25*scale d n := by
    have u := (r.bounds l n).2
    have v := (r.bounds l (n+1)).2
    rw [scale_succ] at v
    unfold Chart.len
    rw [sub_sub_sub_comm]
    exact (abs_sub _ _).trans (by linarith only [u,v])

theorem disp_zero (p : Policy) (a : Chart) (l : Bool) (n : ℕ) :
        displacement p a l n 0 = 0 := by simp [displacement,trace]

theorem Pair.shape (r : Pair p a q b d) (hx : 0 ≤ x) (l : Bool) (n : ℕ)
        (ha : x ≤ a.len l n) (hb : x ≤ b.len l n) :
        |displacement p a l n x-displacement q b l n x| ≤ 0.04*min x 8*scale d n := by
    rcases hx.eq_or_lt with h|h
    · simp [← h,disp_zero]
    let i : Point := ⟨l,n,x,h⟩
    have k := (le_dist r.one r.two i).trans r.bound
    rw [term,max_le_iff,max_le_iff] at k
    have e : clip a b i = x := min_eq_left (le_min ha hb)
    have u := k.2.2
    rw [shapeTerm] at u
    rw [e,div_le_iff₀ (by positivity),div_le_iff₀ (by positivity)] at u
    exact u.trans_eq (by unfold scale; dsimp [i]; ring)

theorem disp_lip (u : Root p a) (hx : x ∈ Icc 0 (a.len l n))
        (hy : y ∈ Icc 0 (a.len l n)) :
        |displacement p a l n x-displacement p a l n y| ≤ |x-y|/23 := by
    have h := (u.geometry l n).lip
    obtain ⟨k,r⟩ := hx
    obtain ⟨i,j⟩ := hy
    unfold Chart.len at r j
    have m := h (a.cut l n+x) ⟨by linarith,by linarith⟩ (a.cut l n+y)
        ⟨by linarith,by linarith⟩
    rw [add_sub_add_left_eq_sub] at m
    unfold displacement
    rw [sub_sub_sub_cancel_right]
    linarith only [m,abs_nonneg (x-y)]

end Distance

namespace Distance

open Lateral

variable {p q : Policy} {a b : Chart} {l : Bool} {n : ℕ} {x y d : ℝ}

/-! A common geometric factor controls both the density and the survival
at all later cuts. The extra interval uses only a shift of 7.24. -/

theorem Pair.traces (r : Pair p a q b d) (hx : x ∈ Icc 0 (a.len l n))
        (hy : y ∈ Icc 0 (b.len l n)) :
        |trace p l (a.cut l n) (a.cut l (n+1)) (a.cut l n+x) -
            trace q l (b.cut l n) (b.cut l (n+1)) (b.cut l n+y)| ≤
        scale d n + 0.04*min (min x y) 8*scale d n + |x-y|/23 := by
    let z := min x y
    have i := min_le_left x y
    have j := min_le_right x y
    have m : 0 ≤ z := le_min hx.1 hy.1
    have s := r.shape m l n (i.trans hx.2) (j.trans hy.2)
    have u := disp_lip r.one hx ⟨m,i.trans hx.2⟩
    have v := disp_lip r.two hy ⟨m,j.trans hy.2⟩
    have e : |x-z|+|y-z| = |x-y| := by
        unfold z
        rcases le_total x y with k|k
        · simp only [min_eq_left k,sub_self,abs_zero,zero_add,abs_sub_comm y x]
        simp only [min_eq_right k,sub_self,abs_zero,add_zero]
    have h := (r.bounds l n).1
    unfold displacement at s u v
    unfold z at s u v e
    rw [abs_le]
    constructor <;> linarith only [e,(abs_le.mp s).1,(abs_le.mp s).2,
        (abs_le.mp u).1,(abs_le.mp u).2,(abs_le.mp v).1,(abs_le.mp v).2,
        (abs_le.mp h).1,(abs_le.mp h).2]

def decay : ℝ := 0.000001
def H : ℝ := 40.312

theorem decay_pos : 0 < decay := by norm_num [decay]

theorem exp_bound : Real.exp (-13.9) ≤ decay := by
    have i := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 0.9/8+1)
        (Real.add_one_le_exp (0.9/8)) 8
    have j := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2.7182818283)
        Real.exp_one_gt_d9.le 13
    rw [← Real.exp_nat_mul] at i j
    rw [Real.exp_neg,inv_le_comm₀ (Real.exp_pos _) decay_pos]
    have t := mul_le_mul j i (by norm_num) (Real.exp_pos _).le
    rw [← Real.exp_add] at t
    norm_num [decay] at t ⊢
    linarith only [t]

theorem extra (h : H ≤ x) : sourcePDF (x+7.24) ≤ 0.0001*sourcePDF x := by
    rw [density_fall x]
    apply mul_le_mul_of_nonneg_right _ (sourcePDF_pos _).le
    have k : 10 ≤ exponent x (x+7.24) := by
        unfold H at h
        unfold exponent
        linarith only [h]
    have j := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2.7182818283)
        Real.exp_one_gt_d9.le 10
    rw [← Real.exp_nat_mul] at j
    rw [Real.exp_neg,inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
    exact le_trans (by norm_num) (j.trans (Real.exp_le_exp.mpr (by norm_num at k ⊢; exact k)))

theorem decay_bound (r : Root p a) (l : Bool) (n : ℕ) :
        survival (a.cut l n) ≤ decay^n*survival H ∧
        sourcePDF (a.cut l n) ≤ decay^n*sourcePDF H := by
    induction n with
    | zero =>
        have v : H ≤ a.cut l 0 := (root_zone r l 0).level
        rw [pow_zero,one_mul,one_mul]
        exact ⟨survival_mono v,sourcePDF_mono (by norm_num [H]) v⟩
    | succ n ih =>
        have i := ((div_le_iff₀ (survival_pos _)).mp
            ((r.geometry l n).probability.trans exp_bound))
        have j := (Real.exp_le_exp.mpr (neg_le_neg
            (show 13.9 ≤ exponent (a.cut l n) (a.cut l (n+1))
                from (r.geometry l n).spacing))).trans exp_bound
        rw [pow_succ',mul_assoc,mul_assoc]
        refine ⟨i.trans (mul_le_mul_of_nonneg_left ih.1 decay_pos.le),?_⟩
        rw [density_fall (a.cut l n)]
        exact mul_le_mul j ih.2 (sourcePDF_pos _).le decay_pos.le

end Distance

namespace Distance

variable {f g : ℝ → ℝ} {u v d L : ℝ}

/-! Compare test integrals on a common length. Translate the origin
of both intervals before bounding the change of Gaussian density. -/

theorem translated (f : ℝ → ℝ) (u : ℝ) (h : 0 ≤ L) :
        (∫ x in Ioo u (u+L), f x ∂source) =
        ∫ x in Ioo 0 L, sourcePDF (u+x)*f (u+x) := by
    rw [source_integral measurableSet_Ioo,← integral_Ioc_eq_integral_Ioo,
        ← intervalIntegral.integral_of_le (show u ≤ u+L by linarith),
        ← integral_Ioc_eq_integral_Ioo,← intervalIntegral.integral_of_le h,
        intervalIntegral.integral_comp_add_left (fun x => sourcePDF x*f x) u,add_zero]

theorem moved_mass (u : ℝ) (h : 0 ≤ L) :
        (∫ x in Ioo 0 L, sourcePDF (u+x)) = survival u-survival (u+L) := by
    have a := translated (fun _ => 1) u h
    rw [setIntegral_const,smul_eq_mul,mul_one] at a
    simp only [mul_one] at a
    exact a.symm.trans (Cal.mass_tail (le_add_of_nonneg_right h))

theorem travel_mean (h : H ≤ u) (m : 0 ≤ L) :
        (∫ x in Ioo 0 L, sourcePDF (u+x)*(1+0.04*x)) ≤
        (1+1/H)*survival u := by
    have a := translated (fun x => 1+0.04*(x-u)) u m
    simp only [add_sub_cancel_left] at a
    have w : 0 < H := by norm_num [H]
    have k : Moderate (fun x => 1+0.04*(x-u)) := by fun_prop
    rw [← a]
    refine (setIntegral_mono_set (s := Ioo u (u+L)) (t := Ioi u)
        (k.integrable 0 25).integrableOn ?_ (.of_forall fun _ e => e.1)).trans ?_
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
      change 0 ≤ 1+0.04*(x-u)
      linarith only [mem_Ioi.mp hx]
    rw [← Excess.physical,integral_add (integrable_const _)
        ((Excess.moderate u (moderate_id.sub (moderate_const u))).const_mul _),
        integral_const_mul,Moments.constant,Excess.average,mul_comm _ (survival u)]
    apply mul_le_mul_of_nonneg_left _ (survival_pos _).le
    have y : 25/u ≤ 25/H := by gcongr
    have b := (Excess.mean_le (w.trans_le h)).trans y
    simp only [div_eq_mul_inv] at b ⊢
    linarith only [b]

theorem moved_int (u L : ℝ) :
        IntegrableOn (fun x => sourcePDF (u+x)) (Ioo 0 L) :=
    (sourcePDF_cont.comp (continuous_const.add continuous_id)).integrableOn_Icc.mono_set
        Ioo_subset_Icc_self

theorem bounded_int {μ : Measure ℝ} [IsFiniteMeasure μ] (m : Measurable f)
        (h : ∀ x, |f x| ≤ 1) : Integrable f μ :=
    (integrable_const (1:ℝ)).mono' m.aestronglyMeasurable (.of_forall h)

theorem test_int (u L : ℝ) (m : Measurable f) (h : ∀ x, |f x| ≤ 1) :
        IntegrableOn (fun x => sourcePDF (u+x)*f (u+x)) (Ioo 0 L) := by
    apply (moved_int u L).mono' (by have := sourcePDF_cont.measurable; fun_prop)
    filter_upwards with x
    rw [Real.norm_eq_abs,abs_mul,abs_of_pos (sourcePDF_pos _)]
    exact mul_le_of_le_one_right (sourcePDF_pos _).le (h _)

theorem common_shift (a : H ≤ u) (b : u ≤ v) (k : 0 ≤ L) (p : 0 ≤ d)
        (e : v-u ≤ d) (m : Measurable f) (r : Measurable g)
        (s : ∀ x, |f x| ≤ 1) (t : ∀ x, |g x| ≤ 1)
        (w : ∀ x ∈ Ioo 0 L, |f (u+x)-g (v+x)| ≤ (1+0.04*x)*d) :
        |(∫ x in Ioo u (u+L), f x ∂source) - ∫ x in Ioo v (v+L), g x ∂source| ≤
        ((1+1/H)*survival u+sourcePDF u)*d := by
    have hu : 0 ≤ u := le_trans (by norm_num [H]) a
    let F := fun x => sourcePDF (u+x)*(1+0.04*x)
    have i : IntegrableOn F (Ioo 0 L) :=
        (show Continuous F by unfold F; have := sourcePDF_cont; fun_prop).integrableOn_Icc.mono_set
            Ioo_subset_Icc_self
    have j := i.integrable.mul_const d
    have c := (moved_int u L).integrable.sub' (moved_int v L).integrable
    rw [translated f u k,translated g v k,← integral_sub
        (test_int u L m s) (test_int v L r t)]
    refine abs_integral_le_integral_abs.trans (le_trans (integral_mono_ae
        ((test_int u L m s).integrable.sub' (test_int v L r t)).abs (j.add c) ?_) ?_)
    · filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
      have g₀ := sourcePDF_mono (add_nonneg hu hx.1.le) (add_le_add_right b x)
      simp only [Pi.add_apply,F]
      rw [show sourcePDF (u+x)*f (u+x)-sourcePDF (v+x)*g (v+x) =
          sourcePDF (u+x)*(f (u+x)-g (v+x)) +
          (sourcePDF (u+x)-sourcePDF (v+x))*g (v+x) by ring]
      refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
      · rw [abs_mul,abs_of_pos (sourcePDF_pos _),mul_assoc]
        exact mul_le_mul_of_nonneg_left (w x hx) (sourcePDF_pos _).le
      rw [abs_mul,abs_of_nonneg (sub_nonneg.mpr g₀)]
      exact mul_le_of_le_one_right (sub_nonneg.mpr g₀) (t _)
    rw [integral_add' j c,integral_mul_const,integral_sub (moved_int u L)
        (moved_int v L),moved_mass u k,moved_mass v k,add_mul]
    refine add_le_add (mul_le_mul_of_nonneg_right (travel_mean a k) p) ?_
    have y := survival_mono (add_le_add_right b L)
    linarith only [y,survival_secant hu b,mul_le_mul_of_nonneg_left e (sourcePDF_pos u).le]

end Distance

namespace Distance

open Lateral

variable {p q : Policy} {a b : Chart} {f : ℝ → ℝ} {l : Bool} {n : ℕ} {d L : ℝ}

/-! The shorter relative interval and both possible protrusions are
estimated separately. No ordering on the two end cuts is required. -/

def slice (p : Policy) (a : Chart) (l : Bool) (n : ℕ) (L : ℝ) (f : ℝ → ℝ) :=
    ∫ x in Ioo (a.cut l n) (a.cut l n+L), f (enc p l x) ∂source

theorem common (r : Pair p a q b d) (l : Bool) (n : ℕ) (m : Measurable f)
        (bnd : ∀ x, |f x| ≤ 1) (lip : ∀ x y, |f x-f y| ≤ |x-y|)
        (ord : a.cut l n ≤ b.cut l n) (k : 0 ≤ L) (u : L ≤ a.len l n) (v : L ≤ b.len l n) :
        |slice p a l n L f - slice q b l n L f| ≤
            ((1+1/H)*survival H+sourcePDF H)*decay^n*scale d n := by
    have z := (root_zone r.one l n).level
    have e := (abs_le.mp (r.bounds l n).2).1
    have t := scale_pos r.pos n
    refine le_trans (common_shift z ord k t.le (by linarith only [e])
        (m.comp (r.one.equations.ordered_side l).measurable)
        (m.comp (r.two.equations.ordered_side l).measurable)
        (fun _ => bnd _) (fun _ => bnd _) ?_) ?_
    · intro x hx
      apply (lip _ _).trans
      have s := r.traces (l := l) (n := n)
          ⟨hx.1.le,hx.2.le.trans u⟩ ⟨hx.1.le,hx.2.le.trans v⟩
      unfold Chart.len at u v
      have y := hx.2
      have i := hx.1
      rw [Panel.trace_inside p l ⟨by linarith,by linarith⟩,
          Panel.trace_inside q l ⟨by linarith,by linarith⟩,
          min_self,sub_self,abs_zero,zero_div,add_zero] at s
      refine s.trans ?_
      rw [add_mul,one_mul]
      gcongr
      exact min_le_left _ _
    apply mul_le_mul_of_nonneg_right _ t.le
    obtain ⟨w,g⟩ := decay_bound r.one l n
    have e' := mul_le_mul_of_nonneg_left w (by norm_num [H] : 0 ≤ 1+1/H)
    linarith only [e',g]

theorem protrusion (r : Root p a) (l : Bool) (n : ℕ) (m : Measurable f)
        (bnd : ∀ x, |f x| ≤ 1) (k : 7.24 ≤ L) (u : L ≤ a.len l n)
        (e : a.len l n-L ≤ 25*scale d n) :
        |slice p a l n (a.len l n) f - slice p a l n L f| ≤
            0.0025*sourcePDF H*decay^n*scale d n := by
    let g := fun x => f (enc p l x)
    have i : Integrable g source :=
        bounded_int (m.comp (r.equations.ordered_side l).measurable) (fun _ => bnd _)
    have h : H ≤ a.cut l n := (root_zone r l n).level
    let T := a.cut l n
    have y : 0 ≤ T := le_trans (by norm_num [H]) h
    have w : sourcePDF (T+L) ≤ 0.0001*(decay^n*sourcePDF H) :=
        (sourcePDF_mono (by linarith : 0 ≤ T+7.24) (by linarith : T+7.24 ≤ T+L)).trans
            ((extra h).trans (mul_le_mul_of_nonneg_left (decay_bound r l n).2 (by norm_num)))
    have p : 0 ≤ 0.0001*(decay^n*sourcePDF H) := (sourcePDF_pos _).le.trans w
    rcases u.eq_or_lt with b|b
    · rw [b,sub_self,abs_zero]
      have f := show 0 ≤ scale d n by linarith only [b,e]
      exact le_trans (mul_nonneg p f) (by
          linarith only [mul_nonneg p f])
    have a₀ : T < T+L := by linarith
    have b₀ : T+L < T+a.len l n := by linarith
    change |(∫ x in Ioo T (T+a.len l n), g x ∂source) -
        ∫ x in Ioo T (T+L), g x ∂source| ≤ _
    rw [Panel.interval_add g a₀ b₀ i.integrableOn,add_sub_cancel_left]
    refine abs_integral_le_integral_abs.trans (le_trans
        (integral_mono i.abs.integrableOn (integrable_const 1) (fun _ => bnd _)) ?_)
    rw [setIntegral_const,smul_eq_mul,mul_one]
    change Shape.mass _ _ ≤ _
    rw [Cal.mass_tail b₀.le]
    refine (survival_secant (y.trans a₀.le) b₀.le).trans ?_
    rw [add_sub_add_left_eq_sub]
    exact (mul_le_mul w e (sub_nonneg.mpr b.le) p).trans_eq (by ring)

end Distance

namespace Distance

variable {p q : Policy} {a b : Chart} {f g : ℝ → ℝ} {l : Bool} {n : ℕ} {d L : ℝ}

/-! A finite-prefix comparison followed by exhaustion. The argument
needs convergence of the two integrals but not attainment of any of
the pointwise profile suprema. -/

def part (a : Chart) (l : Bool) (n : ℕ) (f : ℝ → ℝ) :=
    ∫ x in Ioo (a.cut l n) (a.cut l (n+1)), f x ∂source

theorem advancing (h : Root p a) (l : Bool) : StrictMono (a.cut l) :=
    strictMono_nat_of_lt_succ fun n => Lateral.root_ord h l (n+1)

theorem prefix_eq (h : Root p a) (l : Bool) (i : Integrable f source) (N : ℕ) :
        ∑ n ∈ Finset.range N, part a l n f =
        ∫ x in Ioo (a.h l) (a.cut l N), f x ∂source := by
    rw [← a.start]
    induction N with
    | zero => simp
    | succ N k =>
        rw [Finset.sum_range_succ,k]
        cases N with
        | zero => simp [part]
        | succ n =>
            have e := advancing h l
            exact (Panel.interval_add f (e (Nat.succ_pos n)) (e (Nat.lt_succ_self _))
                i.integrableOn).symm

theorem exhaustion (h : Root p a) (l : Bool) (i : Integrable f source) :
        Tendsto (fun N => ∑ n ∈ Finset.range N, part a l n f) atTop
            (𝓝 (∫ x in Ioi (a.h l), f x ∂source)) := by
    have e : (⋃ n, Ioo (a.h l) (a.cut l n)) = Ioi (a.h l) := by
        ext x
        simp only [mem_iUnion,mem_Ioo,mem_Ioi]
        constructor
        · rintro ⟨_,y,_⟩
          exact y
        intro k
        obtain ⟨n,u⟩ := exists_nat_gt x
        exact ⟨n,k,by linarith only [u,(h.cut_growth l n).1]⟩
    simp_rw [prefix_eq h l i]
    rw [← e]
    exact tendsto_setIntegral_of_monotone (fun _ => measurableSet_Ioo)
        (fun _ _ t => Ioo_subset_Ioo_right ((advancing h l).monotone t)) i.integrableOn

theorem geometric {U V : ℕ → ℝ} {x y C r : ℝ}
        (u : Tendsto (fun N => ∑ n ∈ Finset.range N, U n) atTop (𝓝 x))
        (v : Tendsto (fun N => ∑ n ∈ Finset.range N, V n) atTop (𝓝 y))
        (c : 0 ≤ C) (z : 0 ≤ r) (k : ∀ n, |U n-V n| ≤ C*(1-r)*r^n) :
        |x-y| ≤ C := by
    apply le_of_tendsto (u.sub v).abs
    filter_upwards with N
    simp only [← Finset.sum_sub_distrib]
    have d (n : ℕ) : |U n-V n| ≤ C*r^n-C*r^(n+1) :=
        (k n).trans_eq (by rw [pow_succ]; ring)
    refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum fun n _ => d n).trans ?_)
    rw [Finset.sum_range_sub' (fun n => C*r^n) N,pow_zero,mul_one]
    exact sub_le_self _ (by positivity)

end Distance

namespace Distance

variable {p q : Policy} {a b : Chart} {f : ℝ → ℝ} {d : ℝ}

/-! The bounded-Lipschitz exterior estimate. The Gaussian normalization
and the factor 2.68 are derived here without a numerical premise. -/

theorem bl_rate :
        (1+1/H)*survival H+sourcePDF H+2*(0.0025*sourcePDF H) ≤
        2.68*survival H*(1-24*decay) := by
    have h := Excess.mills (T := H) (by norm_num [H])
    have j := survival_pos H
    norm_num [H,decay] at *
    linarith only [h,j]

theorem Pair.local_bl (r : Pair p a q b d) (l : Bool) (n : ℕ) (m : Measurable f)
        (bnd : ∀ x, |f x| ≤ 1) (lip : ∀ x y, |f x-f y| ≤ |x-y|) :
        |part a l n (fun x => f (enc p l x)) - part b l n (fun x => f (enc q l x))| ≤
        2.68*d*survival H*(1-24*decay)*(24*decay)^n := by
    let L := min (a.len l n) (b.len l n)
    have k : 7.24 ≤ L := le_min (r.one.length l n).1 (r.two.length l n).1
    have j : 0 ≤ L := by linarith only [k]
    have u : L ≤ a.len l n := min_le_left _ _
    have v : L ≤ b.len l n := min_le_right _ _
    have e := (abs_le.mp (r.length l n))
    have w := (scale_pos r.pos n).le
    have t : a.len l n-L ≤ 25*scale d n ∧ b.len l n-L ≤ 25*scale d n := by
        unfold L
        rcases le_total (a.len l n) (b.len l n) with h|h
        · rw [min_eq_left h]
          constructor <;> linarith only [e.1,w]
        rw [min_eq_right h]
        constructor <;> linarith only [e.2,w]
    have i := protrusion r.one l n m bnd k u t.1
    have y := protrusion r.two l n m bnd k v t.2
    have c : |slice p a l n L f - slice q b l n L f| ≤
            ((1+1/H)*survival H+sourcePDF H)*decay^n*scale d n := by
        rcases le_total (a.cut l n) (b.cut l n) with h|h
        · exact common r l n m bnd lip h j u v
        rw [abs_sub_comm]
        exact common r.flip l n m bnd lip h j v u
    have z := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right bl_rate
        (pow_nonneg decay_pos.le n)) w
    have a₀ : slice p a l n (a.len l n) f = part a l n (fun x => f (enc p l x)) := by
        rw [slice,Chart.len,add_sub_cancel,part]
    have b₀ : slice q b l n (b.len l n) f = part b l n (fun x => f (enc q l x)) := by
        rw [slice,Chart.len,add_sub_cancel,part]
    rw [← a₀,← b₀,mul_pow]
    unfold scale at z i y c
    rw [abs_le]
    constructor <;> linarith only [z,(abs_le.mp c).1,(abs_le.mp c).2,
        (abs_le.mp i).1,(abs_le.mp i).2,(abs_le.mp y).1,(abs_le.mp y).2]

theorem Pair.exterior (r : Pair p a q b d) : BLBound p a q b (2.68*d) := by
    intro l f bnd lip
    have m : Measurable f := (LipschitzWith.continuous (K := 1)
        (LipschitzWith.of_dist_le_mul (by simpa only [Real.dist_eq,NNReal.coe_one,one_mul]
            using lip))).measurable
    have k : Integrable (fun x => f (enc p l x)) source :=
        bounded_int (m.comp (r.one.equations.ordered_side l).measurable) (fun _ => bnd _)
    have j : Integrable (fun x => f (enc q l x)) source :=
        bounded_int (m.comp (r.two.equations.ordered_side l).measurable) (fun _ => bnd _)
    exact geometric (exhaustion r.one l k) (exhaustion r.two l j)
        (mul_nonneg (mul_nonneg (by norm_num) r.pos.le) (survival_pos _).le)
        (by norm_num [decay] : 0 ≤ 24*decay) (fun n => r.local_bl l n m bnd lip)

end Distance

end

end Witsenhausen.Anchor
