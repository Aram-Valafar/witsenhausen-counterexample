import AnchorTripleBracket

/-! Integrate the quadratic log support on 3,840 panels per triple.
The affine part cancels at the midpoint, and the remaining observation
rays have nonnegative integrand. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Triple

open Cloud

variable {A B C : Cloud} {l r u v s t : ℝ}

def weight := Real.exp (-60/(24*384^2))/384

def linearSupport (x k y : ℝ) := (y-x)*k - 30*(y-x)^2 + 10*radius^2 + 1

theorem support_integral (x k : ℝ) :
        (∫ y in x-radius..x+radius, linearSupport x k y) = 2*radius := by
    let f (y : ℝ) := (y-x)^2*k/2-10*(y-x)^3+(10*radius^2+1)*(y-x)
    have e (y : ℝ) (_ : y ∈ uIcc (x-radius) (x+radius)) :
            HasDerivAt f (linearSupport x k y) y := by
        have i := (hasDerivAt_id' y).sub_const x
        apply (((((i.pow 2).mul_const k).div_const 2).sub ((i.pow 3).const_mul 10)).add
            (i.const_mul _)).congr_deriv
        unfold linearSupport
        ring
    have i : Continuous (linearSupport x k) := by unfold linearSupport; fun_prop
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt e (i.intervalIntegrable _ _)]
    unfold f
    ring

def actual (A B C : Cloud) (x : ℝ) :=
    sample (A.den x) (B.den x) (C.den x) (B.predict x-A.predict x) (C.predict x-B.predict x)

theorem actual_nn (A B C : Cloud) (x : ℝ) : 0 ≤ actual A B C x :=
    mul_nonneg (exterior_pos _ _ _ _).le
        (bracket_nn (A.den_pos _) (B.den_pos _) (C.den_pos _) _ _)

theorem Span.panel (h : Span A B C l r u v s t) (x : ℝ) :
        weight * actual A B C x ≤ ∫ y in x-radius..x+radius, A.triad B C y := by
    let k := rate A B C x
    let a := actual A B C x
    let b := Real.exp (-10*radius^2)
    have c : Continuous (fun y => a*b*linearSupport x k y) := by unfold linearSupport; fun_prop
    have q := (h.first.triad_integral h.middle h.last).1
    have j : x-radius ≤ x+radius := by unfold radius; linarith
    have m := intervalIntegral.integral_mono_on j (c.intervalIntegrable _ _)
        q.intervalIntegrable (fun y hy => by
            have o : |y-x| ≤ radius := abs_le.mpr ⟨by linarith [hy.1],by linarith [hy.2]⟩
            apply le_trans _ (h.lower o)
            rw [mul_assoc]
            apply mul_le_mul_of_nonneg_left _ (actual_nn _ _ _ _)
            unfold b linearSupport
            exact tangent_exp _ _ _ (by unfold k; linarith))
    rw [intervalIntegral.integral_const_mul,support_integral] at m
    apply le_trans _ m
    unfold weight a b
    rw [show (-60/(24*384^2):ℝ) = -10*radius^2 by norm_num [radius]]
    unfold radius
    exact le_of_eq (by ring)

abbrev Node := Fin 3840

def center (c : ℝ) (i : Node) := c-5+(i.val+0.5)/384

theorem Span.grid (h : Span A B C l r u v s t) (c : ℝ) :
        (∑ i : Node, weight * actual A B C (center c i)) ≤ A.rebate B C := by
    let z (j : ℕ) := c-5+j/384
    obtain ⟨m,e⟩ := h.first.triad_integral h.middle h.last
    have a : ∀ j < 3840, IntervalIntegrable (A.triad B C) volume (z j) (z (j+1)) :=
        fun _ _ => m.intervalIntegrable
    have q := intervalIntegral.sum_integral_adjacent_intervals a
    rw [← Fin.sum_univ_eq_sum_range,intervalIntegral.integral_of_le
        (show z 0 ≤ z 3840 by norm_num [z])] at q
    rw [e]
    refine le_trans ?_ (setIntegral_le_integral (s := Ioc (z 0) (z 3840)) m
        (.of_forall (h.first.triad_nn h.middle h.last h.left h.right)))
    rw [← q]
    apply Finset.sum_le_sum
    intro i _
    have j := h.panel (center c i)
    rw [show center c i-radius = z i.val by unfold center z radius; ring,
        show center c i+radius = z (i.val+1) by unfold center z radius; push_cast; ring] at j
    exact j

end Triple

end

end Witsenhausen.Anchor
