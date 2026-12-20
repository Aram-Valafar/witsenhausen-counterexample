import AnchorWings

/-! A large preceding mass forces a posterior shortfall at an action
just after a switch. The bound is constant on each noise cell and uses
the left endpoint of that cell. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape
namespace Guard

def eta := source.real (Ioi 14.9375) / source.real (Ioi 9.9375)

def factor (M d u : ℝ) := M*(1-eta)*tilt (d+0.362) u

def shortfall (M d u : ℝ) :=
    (5.125*factor M d u - Real.exp (-1)/u)/(1+factor M d u)

variable {z u B s x H a b M d : ℝ}

theorem origin (B z s : ℝ) : phi (B-z-s) = phi z * tilt (B-s) z := by
    rw [show B-z-s = -(z-(B-s)) by ring,phi_even,phi_tilt]

theorem earlier (h : u ≤ z) (k : z ≤ 5)
        (p : 5.125 ≤ B-s) (q : B-s ≤ d+0.362) (v : H ≤ 5.125) :
        (5.125-H)*(phi z * tilt (d+0.362) u) ≤ (B-H-s)*phi (B-z-s) := by
    rw [origin]
    have t : tilt (d+0.362) u ≤ tilt (B-s) z := by
        apply Real.exp_le_exp.mpr
        have r := mul_le_mul_of_nonneg_left h (show 0 ≤ d+0.362 by linarith)
        have w := mul_nonneg (sub_nonneg.mpr q) (show 0 ≤ B-s+(d+0.362)-2*z by linarith)
        linarith only [r,w]
    exact mul_le_mul (by linarith only [p]) (mul_le_mul_of_nonneg_left t (phi_pos z).le)
        (mul_pos (phi_pos _) (tilt_pos _ _)).le (by linarith only [v,p])

theorem later (j : 1 ≤ u) (h : u ≤ z) (p : B ≤ s) (w : 0 ≤ H) :
        -(H+Real.exp (-1)/u)*phi z ≤ (B-H-s)*phi (B-z-s) := by
    have v : 0 < u := by linarith
    have r := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr p) (sub_nonneg.mpr h)
    have t : tilt (B-s) z ≤ 1 := by
        apply Real.exp_le_one_iff.mpr
        have uu := mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr p) (v.le.trans h)
        linarith only [uu,sq_nonneg (B-s)]
    have a : (s-B)*tilt (B-s) z ≤ Real.exp (-1)/u := by
        apply (le_div_iff₀ v).mpr
        have b := tangent_exp ((B-s)*z-(B-s)^2/2) (-1) ((s-B)*u-1)
            (by linarith only [r,sq_nonneg (B-s)])
        unfold tilt
        linarith only [b]
    have k := mul_le_mul_of_nonneg_left t w
    rw [origin,← mul_assoc,mul_right_comm (B-H-s)]
    apply mul_le_mul_of_nonneg_right _ (phi_pos z).le
    linarith only [a,k]

theorem balance (o : eta < 0.1) (p : 0 < M) (j : 1 ≤ u) (d : ℝ) :
        shortfall M d u ≤ 5.125 ∧
        (5.125 - shortfall M d u)*factor M d u = shortfall M d u + Real.exp (-1)/u := by
    have v : 0 < u := by linarith
    have y : 0 < factor M d u :=
        mul_pos (mul_pos p (by linarith)) (tilt_pos _ _)
    have r := show 0 < 1+factor M d u by positivity
    constructor
    · apply (div_le_iff₀ r).mpr
      linarith only [div_pos (Real.exp_pos (-1)) v]
    have t := div_mul_cancel₀ (5.125*factor M d u - Real.exp (-1)/u) r.ne'
    unfold shortfall
    linarith only [t]

theorem funds (o : eta < 0.1) (p : 0 < M) (j : 1 ≤ u)
        (q : M*(1-eta)*source.real (Ioi b) ≤ mass a b) (d z : ℝ) :
        0 ≤ mass a b * ((5.125-shortfall M d u)*(phi z * tilt (d+0.362) u)) +
            source.real (Ioi b) * (-(shortfall M d u+Real.exp (-1)/u)*phi z) := by
    obtain ⟨i,e⟩ := balance o p j d
    rw [← e]
    unfold factor
    have h := mul_le_mul_of_nonneg_right q (mul_nonneg (sub_nonneg.mpr i)
        (mul_pos (phi_pos z) (tilt_pos (d+0.362) u)).le)
    linarith only [h]

structure Inputs (s : ℝ → ℝ) (a b M d : ℝ) : Prop where
    mono : Monotone s
    order : a < b
    base : 5.125 ≤ rightLim s b-leftLim s b
    short : rightLim s b-rightLim s a ≤ d+0.362
    price : M*(1-eta)*source.real (Ioi b) ≤ mass a b
    pos : 0 < M
    tail : eta < 0.1

variable {f : ℝ → ℝ}

theorem Inputs.bound (v : Inputs f a b M d) (j : 1 ≤ u) (h : u ≤ z) (k : z ≤ 5)
        (q : 0 ≤ shortfall M d u) :
        posterior f (rightLim f b-z) ≤ rightLim f b-shortfall M d u := by
    let C := rightLim f b
    let R := shortfall M d u
    let A (x : ℝ) := (C-R-f x)*phi (C-z-f x)
    let P := (5.125-R)*(phi z * tilt (d+0.362) u)
    let N := -(R+Real.exp (-1)/u)*phi z
    have l : R ≤ 5.125 := (balance v.tail v.pos j d).1
    have i := kernel_integrable v.mono.measurable (C-z)
    have n := numerator_integrable v.mono.measurable (C-z)
    have split : A = fun x => (C-R)*phi (C-z-f x) - f x*phi (C-z-f x) :=
        funext fun _ => sub_mul _ _ _
    have ii : Integrable A source := split.symm ▸ (i.const_mul (C-R)).sub' n
    have pre (x : ℝ) (e : x < b) : 5.125 ≤ C-f x :=
        v.base.trans (sub_le_sub_left (v.mono.le_leftLim e) _)
    have left : source.real (Ioo a b)*P ≤ ∫ x in Ioo a b, A x ∂source := by
        rw [← smul_eq_mul,← setIntegral_const]
        refine setIntegral_mono_on (integrable_const _) ii.restrict measurableSet_Ioo ?_
        intro x hx
        exact earlier h k (pre x hx.2)
            (le_trans (sub_le_sub_left (v.mono.rightLim_le hx.1) _) v.short) l
    have right : source.real (Ioi b)*N ≤ ∫ x in Ioi b, A x ∂source := by
        rw [← smul_eq_mul,← setIntegral_const]
        exact setIntegral_mono_on (integrable_const _) ii.restrict measurableSet_Ioi
            (fun _ hx => later j h (v.mono.rightLim_le hx) q)
    have other : 0 ≤ ∫ x in Iio a, A x ∂source := by
        refine setIntegral_nonneg measurableSet_Iio fun x hx =>
            mul_nonneg ?_ (phi_pos _).le
        linarith only [l,pre x ((mem_Iio.mp hx).trans v.order)]
    have all : 0 ≤ ∫ x, A x ∂source := by
        rw [← population_sum v.order.le ii]
        exact add_nonneg ((funds v.tail v.pos j v.price d z).trans (add_le_add left right)) other
    rw [split,integral_sub (i.const_mul _) n,integral_const_mul] at all
    change numerator f (C-z) / density f (C-z) ≤ C-R
    exact (div_le_iff₀ (density_pos v.mono.measurable _)).mpr (sub_nonneg.mp all)

theorem Inputs.loss (v : Inputs f a b M d) (j : 1 ≤ u) (h : u ≤ z) (k : z ≤ 5) :
        (max 0 (shortfall M d u))^2 ≤
            (posterior f (rightLim f b-z)-rightLim f b)^2 := by
    rcases le_total 0 (shortfall M d u) with c|c
    · rw [max_eq_right c,← neg_sq (posterior _ _-_)]
      exact pow_le_pow_left₀ c (by linarith only [v.bound j h k c]) 2
    rw [max_eq_left c,zero_pow (by decide : 2 ≠ 0)]
    exact sq_nonneg _

end Guard
end Shape

end

end Witsenhausen.Anchor
