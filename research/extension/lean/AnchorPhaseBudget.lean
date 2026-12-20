import AnchorCalPayment

/-! The two-sided budget. A common phase need only pass the cheaper
side's quadratic test. The other side may occupy a different endpoint cell. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

def squareDebit (k b : ℝ) := b^2/(4*k)

theorem square_payment {k : ℝ} (h : 0 < k) (b x : ℝ) :
        b * |x| ≤ k*x^2 + squareDebit k b := by
    unfold squareDebit
    have p := sq_nonneg (2*k*|x|-b)
    rw [show (2*k*|x|-b)^2 = 4*k^2*|x|^2 - 4*k*|x| * b + b^2 by ring,sq_abs] at p
    field_simp
    linarith only [p]

structure Price where
    constant : ℝ
    drift : ℝ

namespace Price

variable (z : Price) (w : Terms)

def amount (θ : ℝ) := z.constant - z.drift*|θ| + w.stiffness*θ^2
def minimum := z.constant - squareDebit w.stiffness z.drift

structure Test (base cap radius : ℝ) : Prop where
    floor : w.limit ≤ z.minimum w
    root : base + 2*z.minimum w < cap →
        z.drift ≤ 2*w.stiffness*radius ∧
        2*w.stiffness*(cap-base-2*z.minimum w) ≤ (2*w.stiffness*radius-z.drift)^2

variable {z w} {θ base cap radius : ℝ}
theorem least (h : 0 < w.stiffness) (z : Price) (θ : ℝ) :
        z.minimum w ≤ z.amount w θ := by
    unfold amount minimum
    linarith only [square_payment h z.drift θ]

theorem Test.phase (u : z.Test w base cap radius) (h : 0 < w.stiffness)
        (p : base + 2*z.amount w θ < cap) : |θ| < radius := by
    obtain ⟨a,b⟩ := u.root (by linarith only [p,least h z θ])
    by_contra! e
    have v := mul_le_mul_of_nonneg_left e (show 0 ≤ 2*w.stiffness by positivity)
    have t := pow_le_pow_left₀ (sub_nonneg.mpr a) (sub_le_sub v (le_refl z.drift)) 2
    have j : 2*w.stiffness*(2*z.amount w θ - 2*z.minimum w) =
            (2*w.stiffness*|θ|-z.drift)^2 := by
        rw [amount,minimum,squareDebit]
        field_simp
        nlinarith only [congrArg (fun y => 4*w.stiffness^2*y) (sq_abs θ)]
    linarith only [j,b,t,mul_lt_mul_of_pos_left p h]

end Price

structure Receipt (w : Terms) (base cap radius θ side : ℝ) : Prop where
    floor : w.limit ≤ side
    phase : base + 2*side < cap → |θ| < radius

variable {w : Terms} {base cap radius θ side : ℝ} {z : Price}

theorem Price.Test.receive (v : z.Test w base cap radius)
        (h : 0 < w.stiffness) (a : z.amount w θ ≤ side) :
        Receipt w base cap radius θ side :=
    ⟨v.floor.trans ((least h z θ).trans a),fun p => v.phase h (by linarith only [p,a])⟩

structure Split (w : Terms) (base cap radius θ : ℝ) (s : Bool → ℝ) : Prop where
    receipt : ∀ l, Receipt w base cap radius θ (s l)
    total : base + s false + s true < cap

namespace Split

variable {s : Bool → ℝ} (u : Split w base cap radius θ s)
include u

theorem phase : |θ| < radius := by
    rcases le_total (s false) (s true) with h|h
    · exact (u.receipt false).phase (by linarith only [u.total,h])
    exact (u.receipt true).phase (by linarith only [u.total,h])

theorem one (l : Bool) : base + s l + w.limit < cap := by
    cases l <;> linarith only [u.total,(u.receipt true).floor,(u.receipt false).floor]

end Split

structure Quote where
    value : ℝ
    cut : ℝ
    center : ℝ
    error : ℝ
    drift : ℝ

namespace Quote

def price (q : Quote) (H : Endpoint) (w : Terms) (R : ℝ) : Price where
    constant := H.charge 0 R + q.value - q.error -
        squareDebit w.cut q.cut - squareDebit w.sensitivity q.center
    drift := q.drift + H.drift*|dq H.x R|

theorem pay {q : Quote} {H : Endpoint} {A : Cloud} {R dx a : ℝ} {s g : ℝ → ℝ}
        (p : 0 < w.cut) (j : 0 < w.sensitivity) (n : w.sensitivity ≤ 0.01*A.mass)
        (h : q.value ≤ fringe s g R A + q.cut*|dx| + q.center*|A.center-a| +
            q.error + q.drift*|θ|) :
        (q.price H w R).amount w θ ≤ sideCost H w θ R dx a s g A := by
    have t : H.charge θ R = H.charge 0 R - H.drift*|dq H.x R| * |θ| := by
        simp only [Endpoint.charge,Endpoint.rate,abs_zero]
        ring
    rw [Price.amount,price,sideCost,t]
    dsimp only
    linarith only [h,square_payment p q.cut dx,square_payment j q.center (A.center-a),
        mul_le_mul_of_nonneg_right n (sq_nonneg (A.center-a))]

end Quote

end Cal

end

end Witsenhausen.Anchor
