import AnchorGrid
import AnchorMotion
import AnchorShapeDomain

/-! True mass ratios and the larger knot ratios used after transport.
One row must cover both directions at a cut. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

inductive Grade
    | small | medium | wide | outer | extreme
    deriving DecidableEq

namespace Grade

def gap : Grade → ℝ
    | small => 5.125
    | medium => 5.375
    | wide => 5.625
    | outer => 6
    | extreme => 6.25

def ratio : Grade → ℝ
    | small => 45
    | medium => 110
    | wide => 490
    | outer => 1600
    | extreme => 5500

def allowance : Grade → ℝ
    | small => 50
    | medium => 125
    | wide => 550
    | outer => 2000
    | extreme => 8000

def Both (a b R : ℝ) := a ≤ R*b ∧ b ≤ R*a

def Fits (t : Grade) (a b d : ℝ) := t.gap ≤ d ∧ Both a b t.ratio

theorem Fits.reverse {t : Grade} {a b d : ℝ} (h : t.Fits a b d) :
        t.Fits b a d := ⟨h.1,h.2.2,h.2.1⟩

theorem exp_floor {x v : ℝ} (p : 0 ≤ x) (h : v ≤ ((x/512+1)^256)^2) : v ≤ Real.exp x := by
    have m := pow_le_pow_left₀ (show 0 ≤ x/512+1 by positivity) (Real.add_one_le_exp (x/512)) 256
    have y := h.trans (pow_le_pow_left₀ (by positivity) m 2)
    rw [← Real.exp_nat_mul,← Real.exp_nat_mul] at y
    convert y using 2
    norm_num
    ring

theorem valid (t : Grade) : 5.125 ≤ t.gap ∧ t.ratio ≤ t.allowance ∧
        t.allowance ≤ 8000 ∧ t.allowance ≤ Cloud.oddsLimit t.gap := by
    refine ⟨?_,?_,?_,?_⟩
    · cases t <;> norm_num [gap]
    · cases t <;> norm_num [ratio,allowance]
    · cases t <;> norm_num [allowance]
    unfold Cloud.oddsLimit
    apply exp_floor <;> cases t <;> norm_num [gap,allowance]

variable {t : Grade} {m n l r u v : ℝ}

theorem rates (h : Both m n t.allowance) (a : 0 < m) (b : 0 < n)
        (x : r-l ≤ 0.362) (y : v-u ≤ 0.362) (p : t.gap ≤ u-r) (z : v-l ≤ 10) :
        Cloud.Rates m n l r u v := by
    obtain ⟨d,_,f,g⟩ := t.valid
    have q := g.trans (Cloud.oddsLimit_mono d p)
    exact ⟨⟨x,y,d.trans p,z,h.1.trans (mul_le_mul_of_nonneg_right q b.le),
        h.2.trans (mul_le_mul_of_nonneg_right q a.le)⟩,
        h.1.trans (mul_le_mul_of_nonneg_right f b.le),
        h.2.trans (mul_le_mul_of_nonneg_right f a.le)⟩

theorem Fits.zone (h : t.Fits m n (u-r)) (a : 0 < m) (b : 0 < n)
        (x : r-l ≤ 0.362) (y : v-u ≤ 0.362) (z : v-l ≤ 10) : Cloud.Zone m n l r u v := by
    have k := t.valid.2.1
    exact (rates (t := t) ⟨h.2.1.trans (mul_le_mul_of_nonneg_right k b.le),
        h.2.2.trans (mul_le_mul_of_nonneg_right k a.le)⟩ a b x y h.1 z).toZone

end Grade

variable {ι : Type} [Fintype ι]

/-- A scalar lower-envelope comparison. The two trial indices may
depend on the scalar distance at which the envelope is tested. -/
def Lines (B : Book ι) (m : Weights ι) (e : Bid ι) (t : Grade) (a b price : ℝ) : Prop :=
    ∀ d ∈ Icc (5:ℝ) 10, ∃ i j : TrialIndex, ∃ p q : ℝ,
        Grade.Both (B.share i) (1-B.share i) t.allowance ∧
        Grade.Both (B.share j) (1-B.share j) t.allowance ∧
        0 ≤ p ∧ 0 ≤ q ∧ p*B.share i+q*B.share j ≤ a ∧ p*(1-B.share i)+q*(1-B.share j) ≤ b ∧
        price ≤ p*B.value m i e.left e.right d + q*B.value m j e.left e.right d +
            e.impulse*d - 0.25*(a+b-p-q)

theorem Lines.offer {B : Book ι} {m : Weights ι} {e : Bid ι} {t : Grade}
        {a b price l r u v : ℝ} (k : Lines B m e t a b price)
        (x : r-l ≤ 0.362) (y : v-u ≤ 0.362) (p : t.gap ≤ u-r) (z : v-l ≤ 10) :
        Offer B m e l r u v a b price := by
    intro d hd
    obtain ⟨i,j,c,f,h,g,w⟩ := k d hd
    exact ⟨i,j,c,f,Grade.rates h (B.first_pos i) (B.second_pos i) x y p z,
        Grade.rates g (B.first_pos j) (B.second_pos j) x y p z,w⟩

end Shape

end

end Witsenhausen.Anchor
