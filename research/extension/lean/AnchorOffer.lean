import AnchorQuotes

/-! Two share knots and the omitted mass debit for a single integer
transition. The witness may depend on the scalar mean distance. No
profile to be bounded occurs in the numerical predicate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

variable {ι : Type} [Fintype ι]

structure Bid (ι : Type) where
    impulse : ℝ
    left : ι → ℝ
    right : ι → ℝ

def Bid.capped (e : Bid ι) :=
    (∀ i, |e.left i| ≤ 0.25) ∧ ∀ i, |e.right i| ≤ 0.25

def Offer (B : Book ι) (m : Weights ι) (e : Bid ι) (l r u v a b price : ℝ) : Prop :=
    ∀ d ∈ Icc (5:ℝ) 10, ∃ i j : TrialIndex, ∃ p q : ℝ,
        B.ValidFor i l r u v ∧ B.ValidFor j l r u v ∧ 0 ≤ p ∧ 0 ≤ q ∧
        p*B.share i+q*B.share j ≤ a ∧ p*(1-B.share i)+q*(1-B.share j) ≤ b ∧
        price ≤ p*B.value m i e.left e.right d + q*B.value m j e.left e.right d +
            e.impulse*d - 0.25*(a+b-p-q)

theorem combine_lines {a b p q s t U V F G : ℝ}
        (h : F ≤ s*U+(1-s)*V) (k : G ≤ t*U+(1-t)*V)
        (x : 0 ≤ p) (y : 0 ≤ q) (l : p*s+q*t ≤ a) (r : p*(1-s)+q*(1-t) ≤ b)
        (u : -0.25 ≤ U) (v : -0.25 ≤ V) :
        p*F+q*G - 0.25*(a+b-p-q) ≤ a*U+b*V := by
    have j := mul_nonneg (sub_nonneg.mpr l) (sub_nonneg.mpr u)
    have i := mul_nonneg (sub_nonneg.mpr r) (sub_nonneg.mpr v)
    linarith only [j,i,mul_le_mul_of_nonneg_left h x,mul_le_mul_of_nonneg_left k y]

variable [Nonempty ι] {B : Book ι} {m : Weights ι} {e : Bid ι}
variable {l r u v a b price : ℝ} {x y : ι → ℝ} {g : ℝ → ℝ}

theorem mean_in (h : ∀ i, x i ∈ Icc l r) : m.mean x ∈ Icc l r := by
    have q := (m.within h).center
    rw [Cloud.center,m.mass,m.eval] at q
    exact q

theorem Offer.bound (h : Offer B m e l r u v a b price) (k : KernelCells)
        (c : B.Checked) (z : m.total = 1) (o : e.capped)
        (i : ∀ t, x t ∈ Icc l r) (j : ∀ t, y t ∈ Icc u v)
        (p : 5.125 ≤ u-r) (q : v-l ≤ 10) (f : Moderate g) :
        price ≤ a*(m.gross x g-m.fee x e.left) + b*(m.gross y g-m.fee y e.right) +
            e.impulse*(m.mean y-m.mean x) := by
    have t := mean_in (m := m) i
    have s := mean_in (m := m) j
    have d : m.mean y-m.mean x ∈ Icc (5:ℝ) 10 :=
        ⟨by linarith [s.1,t.2],by linarith [s.2,t.1]⟩
    obtain ⟨α,β,P,Q,A,D,hp,hq,L,R,H⟩ := h _ d
    have g₁ := c.line m k z _ A i j e.left e.right f
    have g₂ := c.line m k z _ D i j e.left e.right f
    have u₁ := m.fee_le x e.left i A.left o.1 z
    have v₁ := m.fee_le y e.right j A.right o.2 z
    have t₁ := m.gross_nn x f
    have t₂ := m.gross_nn y f
    have w := combine_lines g₁ g₂ hp hq L R (by linarith only [u₁,t₁])
        (by linarith only [v₁,t₂])
    linarith only [w,H]

end Shape

end

end Witsenhausen.Anchor
