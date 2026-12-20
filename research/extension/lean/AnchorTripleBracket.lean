import AnchorTripleDerivative

/-! A lower bound across one observation panel. Bound the change of
a difference of two monotone posterior means by the larger individual
slope. Both clipped gaps have nonnegative sign. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Triple

open Cloud

variable {A B C : Cloud} {l r u v s t x y : ℝ}

def radius : ℝ := 1/(2*384)
def gapLow (d : ℝ) := max (d-0.0169*radius) 0

def bracket (a b c d e : ℝ) :=
    2*gapLow d*gapLow e +
        (a/(a+b)*Real.exp (-15*radius))*gapLow d^2 +
        (c/(b+c)*Real.exp (-15*radius))*gapLow e^2

theorem bracket_nn {a b c : ℝ} (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
        (d e : ℝ) : 0 ≤ bracket a b c d e := by
    unfold bracket gapLow
    positivity

theorem gap_change (h : A.Within l r) (k : B.Within u v)
        (a : r-l ≤ 0.26) (b : v-u ≤ 0.26) (o : r ≤ u) (p : |y-x| ≤ radius) :
        gapLow (B.predict x-A.predict x) ≤ B.predict y-A.predict y := by
    have n : A.predict y ≤ B.predict y := (h.predict y).2.trans (o.trans (k.predict y).1)
    refine max_le ?_ (sub_nonneg.mpr n)
    rcases le_total x y with e|e
    · have w : (r-l)^2/4 ≤ 0.0169 := by
          linarith only [pow_le_pow_left₀ (sub_nonneg.mpr h.lt) a 2]
      linarith only [B.predict_mono e,h.increment e,
          mul_le_mul_of_nonneg_right w (sub_nonneg.mpr e),(abs_le.mp p).2]
    have w : (v-u)^2/4 ≤ 0.0169 := by
        linarith only [pow_le_pow_left₀ (sub_nonneg.mpr k.lt) b 2]
    linarith only [A.predict_mono e,k.increment e,
        mul_le_mul_of_nonneg_right w (sub_nonneg.mpr e),(abs_le.mp p).1]

theorem Span.price (h : Span A B C l r u v s t) (p : |y-x| ≤ radius) :
        exterior A B C y * bracket (A.den x) (B.den x) (C.den x)
            (B.predict x-A.predict x) (C.predict x-B.predict x) ≤ A.triad B C y := by
    have a := gap_change h.first h.middle h.narrowA h.narrowB h.left p
    have b := gap_change h.middle h.last h.narrowB h.narrowC h.right p
    have e := fraction (A := A) (B := A.merge B) (fun z => by
        obtain ⟨m,n⟩ := h.first.between h.middle h.left z
        rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr m)]
        linarith only [n,(h.middle.predict z).2,(h.first.predict z).1,h.width,h.right,h.last.lt]) p
    have f := fraction (A := C) (B := B.merge C) (fun z => by
        obtain ⟨m,n⟩ := h.middle.between h.last h.right z
        rw [abs_of_nonneg (sub_nonneg.mpr n)]
        linarith only [m,(h.last.predict z).2,(h.middle.predict z).1,h.width,h.left,h.first.lt]) p
    simp only [merge_den] at e f
    have i : 0 ≤ gapLow (B.predict x-A.predict x) := le_max_right _ _
    have j : 0 ≤ gapLow (C.predict x-B.predict x) := le_max_right _ _
    have z := div_pos (A.den_pos y) (add_pos (A.den_pos y) (B.den_pos y))
    have w := div_pos (C.den_pos y) (add_pos (B.den_pos y) (C.den_pos y))
    unfold exterior bracket triad interaction
    rw [add_comm (B.den y) (A.den y)]
    refine mul_le_mul_of_nonneg_left ?_ (exterior_pos A B C y).le
    refine add_le_add (add_le_add ?_ ?_) ?_
    · exact mul_le_mul (mul_le_mul_of_nonneg_left a (by norm_num)) b j
          (mul_nonneg (by norm_num) (i.trans a))
    · exact mul_le_mul e (pow_le_pow_left₀ i a 2) (sq_nonneg _) z.le
    exact mul_le_mul f (pow_le_pow_left₀ j b 2) (sq_nonneg _) w.le

def sample (a b c d e : ℝ) :=
    a*c/(a+b+c) * bracket a b c d e

theorem Span.lower (h : Span A B C l r u v s t) (p : |y-x| ≤ radius) :
        sample (A.den x) (B.den x) (C.den x)
            (B.predict x-A.predict x) (C.predict x-B.predict x) *
            Real.exp ((y-x)*rate A B C x - 30*(y-x)^2) ≤ A.triad B C y := by
    rw [sample,mul_right_comm]
    exact (mul_le_mul_of_nonneg_right (h.support x y)
        (bracket_nn (A.den_pos _) (B.den_pos _) (C.den_pos _) _ _)).trans (h.price p)

end Triple

end

end Witsenhausen.Anchor
