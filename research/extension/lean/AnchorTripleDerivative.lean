import AnchorRankMatching

/-! The logarithm of the exterior density factor has curvature at
least minus sixty. A first derivative bound handles each ratio in
the remaining bracket, with the same constants in both orientations. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Triple

open Cloud

variable {A B C : Cloud} {l r u v s t : ℝ}

structure Span (A B C : Cloud) (l r u v s t : ℝ) : Prop where
    first : A.Within l r
    middle : B.Within u v
    last : C.Within s t
    left : r ≤ u
    right : v ≤ s
    narrowA : r-l ≤ 0.26
    narrowB : v-u ≤ 0.26
    narrowC : t-s ≤ 0.26
    width : t-l ≤ 15

def exterior (A B C : Cloud) (z : ℝ) :=
    A.den z*C.den z/(A.den z+B.den z+C.den z)

def rate (A B C : Cloud) (z : ℝ) :=
    A.predict z+C.predict z-((A.merge B).merge C).predict z-z

theorem exterior_pos (A B C : Cloud) (z : ℝ) : 0 < exterior A B C z :=
    div_pos (mul_pos (A.den_pos _) (C.den_pos _))
        (add_pos (add_pos (A.den_pos _) (B.den_pos _)) (C.den_pos _))

theorem Span.all (h : Span A B C l r u v s t) :
        ((A.merge B).merge C).Within l t := by
    have w := (h.first.merge h.middle).merge h.last
    rw [min_eq_left (h.first.lt.trans h.left),max_eq_right (h.left.trans h.middle.lt),
        min_eq_left (h.first.lt.trans (h.left.trans (h.middle.lt.trans h.right))),
        max_eq_right (h.right.trans h.last.lt)] at w
    exact w

theorem log_rate (A B C : Cloud) (z : ℝ) :
        HasDerivAt (fun x => Real.log (exterior A B C x)) (rate A B C z) z := by
    let D := (A.merge B).merge C
    have e : (fun x => Real.log (exterior A B C x)) =
            fun x => D.odds A x + Real.log (C.den x) := by
        ext x
        rw [exterior,← merge_den,← merge_den,
            Real.log_div (mul_pos (A.den_pos _) (C.den_pos _)).ne' (D.den_pos _).ne',
            Real.log_mul (A.den_pos _).ne' (C.den_pos _).ne',odds]
        unfold D
        ring
    rw [e]
    apply ((D.odds_deriv A z).add ((C.den_deriv z).log (C.den_pos z).ne')).congr_deriv
    rw [mul_div_cancel_left₀ _ (C.den_pos _).ne']
    unfold D rate
    ring

theorem Span.support (h : Span A B C l r u v s t) (x y : ℝ) :
        exterior A B C x * Real.exp ((y-x)*rate A B C x - 30*(y-x)^2) ≤
            exterior A B C y := by
    let f (z : ℝ) := Real.log (exterior A B C z)+30*z^2
    let g (z : ℝ) := rate A B C z + 60*z
    let D := (A.merge B).merge C
    have j (z : ℝ) : HasDerivAt f (g z) z := by
        apply ((log_rate A B C z).add (((hasDerivAt_id' z).pow 2).const_mul 30)).congr_deriv
        norm_num [g]
        ring
    have k (z : ℝ) : HasDerivAt g (A.spread z+C.spread z-D.spread z-1+60) z := by
        simpa only [mul_one] using ((((A.predict_deriv z).add (C.predict_deriv z)).sub
            (D.predict_deriv z)).sub (hasDerivAt_id' z)).add ((hasDerivAt_id' z).const_mul 60)
    have e : ConvexOn ℝ (Icc (min x y) (max x y)) f := convex_slope j k fun z _ => by
        unfold D
        linarith only [A.spread_nn z,C.spread_nn z,h.all.spread z,
            pow_le_pow_left₀ (sub_nonneg.mpr h.all.lt) h.width 2]
    have w := tangent e ⟨min_le_left _ _,le_max_left _ _⟩ ⟨min_le_right _ _,le_max_right _ _⟩
        (j x)
    apply (Real.log_le_log_iff (mul_pos (exterior_pos _ _ _ _) (Real.exp_pos _))
        (exterior_pos _ _ _ _)).mp
    rw [Real.log_mul (exterior_pos _ _ _ _).ne' (Real.exp_pos _).ne',Real.log_exp]
    unfold f g at w
    linarith only [w]

theorem fraction {x y d : ℝ} (w : ∀ z, |A.predict z-B.predict z| ≤ 15)
        (n : |y-x| ≤ d) :
        A.den x/B.den x * Real.exp (-15*d) ≤ A.den y/B.den y := by
    have a (z : ℝ) : B.odds A z = Real.log (A.den z/B.den z) :=
        (Real.log_div (A.den_pos z).ne' (B.den_pos z).ne').symm
    have t : B.odds A x + -15*d ≤ B.odds A y := by
        rcases eq_or_ne y x with e|e
        · rw [e]
          linarith only [(abs_nonneg _).trans n]
        obtain ⟨z,_,k⟩ := Cal.between (B.odds_deriv A) e
        rw [slope_def_field,eq_div_iff (sub_ne_zero.mpr e)] at k
        have m := mul_le_mul (w z) n (abs_nonneg _) (by norm_num)
        rw [← abs_mul,k] at m
        linarith only [(abs_le.mp m).1]
    rw [a x,a y] at t
    simpa only [Real.exp_add,Real.exp_log (div_pos (A.den_pos _) (B.den_pos _))]
        using Real.exp_monotone t

end Triple

end

end Witsenhausen.Anchor
