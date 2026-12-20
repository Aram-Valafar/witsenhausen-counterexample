import AnchorCalConvergence
import AnchorExcess

/-! Rank averages, their signs and covariance errors. The bounds are
almost everywhere on the open rank interval. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {u v w : ℝ → ℝ} {l r : ℝ}

instance uniformProbability : IsProbabilityMeasure uniform :=
    ⟨by simp [uniform]⟩

structure Small (f : ℝ → ℝ) : Prop where
    meas : Measurable f
    bound : ∃ c, ∀ᵐ t ∂uniform, |f t| ≤ c

theorem small_of_profile (h : Profile u l r) : Small u := by
    refine ⟨h.measurable,|l|+|r|,?_⟩
    filter_upwards [h.range] with t ht
    rw [abs_le]
    constructor <;> linarith [ht.1,ht.2,abs_nonneg l,abs_nonneg r,neg_le_abs l,le_abs_self r]

theorem Arc.small (h : Arc u l r) : Small u := small_of_profile h.profile

theorem Small.lp (h : Small u) : MemLp u 2 uniform := by
    obtain ⟨c,p⟩ := h.bound
    exact MemLp.of_bound h.meas.aestronglyMeasurable c (by simpa only [Real.norm_eq_abs])

theorem Small.int (h : Small u) : Integrable u uniform := h.lp.integrable (by norm_num)

theorem Small.comp (h : Small u) (k : Continuous v) : Small (fun t => v (u t)) := by
    obtain ⟨c,p⟩ := h.bound
    obtain ⟨M,b⟩ := isCompact_Icc.bddAbove_image (K := Icc (-c) c) k.abs.continuousOn
    exact ⟨k.measurable.comp h.meas,M,p.mono fun t q =>
        b (mem_image_of_mem _ (abs_le.mp q))⟩

attribute [fun_prop] Small

@[fun_prop] theorem small_const (c : ℝ) : Small (fun _ => c) :=
    ⟨measurable_const,|c|,.of_forall fun _ => le_rfl⟩

@[fun_prop] theorem Small.mul (h : Small u) (k : Small v) :
        Small (fun t => u t*v t) := by
    obtain ⟨c,p⟩ := h.bound
    obtain ⟨d,q⟩ := k.bound
    refine ⟨h.meas.mul k.meas,c*d,?_⟩
    filter_upwards [p,q] with t ht jt
    rw [abs_mul]
    exact mul_le_mul ht jt (abs_nonneg _) ((abs_nonneg _).trans ht)

@[fun_prop] theorem Small.sub (h : Small u) (k : Small v) :
        Small (fun t => u t-v t) := by
    obtain ⟨c,p⟩ := h.bound
    obtain ⟨d,q⟩ := k.bound
    exact ⟨h.meas.sub k.meas,c+d,(p.and q).mono fun _ ht =>
        (abs_sub _ _).trans (add_le_add ht.1 ht.2)⟩

@[fun_prop] theorem Small.add (h : Small u) (k : Small v) :
        Small (fun t => u t+v t) := by
    obtain ⟨c,p⟩ := h.bound
    obtain ⟨d,q⟩ := k.bound
    exact ⟨h.meas.add k.meas,c+d,(p.and q).mono fun _ ht =>
        (abs_add_le _ _).trans (add_le_add ht.1 ht.2)⟩

@[fun_prop] theorem Small.div (h : Small u) (c : ℝ) : Small (fun t => u t/c) :=
    h.comp (v := fun x => x/c) (by fun_prop)

@[fun_prop] theorem Small.pow (h : Small u) (n : ℕ) : Small (fun t => u t^n) :=
    h.comp (v := fun x => x^n) (by fun_prop)

@[fun_prop] theorem Small.abs (h : Small u) : Small (fun t => |u t|) :=
    h.comp (v := fun x => |x|) (by fun_prop)

@[fun_prop] theorem Small.neg (h : Small u) : Small (fun t => -u t) :=
    h.comp (v := fun x => -x) (by fun_prop)

theorem avg_add (h : Small u) (k : Small v) :
        avg (fun t => u t+v t) = avg u + avg v := integral_add h.int k.int

theorem avg_sub (h : Small u) (k : Small v) :
        avg (fun t => u t-v t) = avg u - avg v := integral_sub h.int k.int

theorem avg_const (c : ℝ) : avg (fun _ => c) = c := Moments.constant _

theorem avg_scale (c : ℝ) (f : ℝ → ℝ) : avg (fun t => c*f t) = c*avg f :=
    integral_const_mul _ _

theorem avg_congr (h : ∀ t, u t = v t) : avg u = avg v :=
    congrArg avg (funext h)

theorem variance_eq (h : Small u) : variance u = ProbabilityTheory.variance u uniform := by
    rw [variance_eq_sub h.lp]
    rfl

def sd (u : ℝ → ℝ) := Real.sqrt (variance u)

theorem variance_pos (h : Small u) : 0 ≤ variance u := by
    rw [variance_eq h]
    exact variance_nonneg _ _

theorem sd_sq (h : Small u) : sd u ^ 2 = variance u := Real.sq_sqrt (variance_pos h)

theorem variance_add (h : Small u) (c : ℝ) :
        variance (fun t => u t+c) = variance u := by
    rw [variance,avg_add h (small_const _),avg_const]
    have a := Moments.square h.lp (-c)
    simp only [sub_neg_eq_add,← variance_eq h] at a
    unfold avg
    linarith only [a]

def cross (u v : ℝ → ℝ) := avg (fun t => u t * v t)

theorem cross_add (h : Small u) (k : Small v) (j : Small w) :
        cross u (fun t => v t+w t) = cross u v + cross u w := by
    unfold cross
    simp_rw [mul_add]
    exact avg_add (h.mul k) (h.mul j)

theorem cross_sub (h : Small u) (k : Small v) (j : Small w) :
        cross u (fun t => v t-w t) = cross u v - cross u w := by
    unfold cross
    simp_rw [mul_sub]
    exact avg_sub (h.mul k) (h.mul j)

theorem cross_scale (c : ℝ) (u v : ℝ → ℝ) :
        cross u (fun t => c*v t) = c*cross u v := by
    simp_rw [cross,mul_left_comm (u _) c,avg_scale]

theorem cross_shift (h : Small u) (k : Small v) (c : ℝ) :
        cross (fun t => u t-c) v = cross u v - c*avg v := by
    unfold cross
    simp_rw [sub_mul]
    rw [avg_sub (h.mul k) ((small_const _).mul k),avg_scale]

theorem cross_error (h : Small u) (k : Small v) :
        |cross u v - avg u*avg v| ≤ sd u * sd v := by
    let a := fun t => u t - avg u
    let b := fun t => v t - avg v
    have i : Small a := h.sub (small_const _)
    have j : Small b := k.sub (small_const _)
    have a2 : avg (fun t => a t^2) = variance u := by
        simpa [avg,a,variance_eq h] using Moments.square h.lp (avg u)
    have b2 : avg (fun t => b t^2) = variance v := by
        simpa [avg,b,variance_eq k] using Moments.square k.lp (avg v)
    have e : cross a b = cross u v - avg u*avg v := by
        rw [cross_shift h j,show avg b = 0 from Moments.centered k.int,cross_sub h k
            (small_const _)]
        simp only [cross,avg,integral_mul_const]
        ring
    have m := Moments.cauchy i.lp j.lp
    have n := Moments.cauchy i.neg.lp j.lp
    simp only [neg_sq,neg_mul,integral_neg] at n
    rw [← e,sd,sd,← a2,← b2,abs_le]
    exact ⟨neg_le.mp n,m⟩

end Cal

end

end Witsenhausen.Anchor
