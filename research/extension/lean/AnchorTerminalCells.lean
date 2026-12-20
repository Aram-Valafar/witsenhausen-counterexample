import AnchorTerminalRay
import AnchorPhaseBudget

/-! The terminal grid covers 5,568 subintervals and a separate artificial
endpoint. Each scalar test uses the full finite upper envelope of lines. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace TerminalGrid

open Cal

def tick (i : Fin 5569) : ℝ := 29.78125 + i.val/2048

def cell (i : Fin 5569) (R : ℝ) : Prop :=
    tick i ≤ R ∧ R < tick i + 1/2048 ∧ R ≤ 32.5

theorem cover {R : ℝ} (h : R ∈ Ioc (29.78125:ℝ) 32.5) : ∃ i, cell i R := by
    let t := (R-29.78125)*2048
    have p : 0 ≤ t := by unfold t; linarith only [h.1]
    have q : ⌊t⌋₊ < 5569 := (Nat.floor_lt p).mpr (by unfold t; norm_num; linarith only [h.2])
    refine ⟨⟨⌊t⌋₊,q⟩,?_,?_,h.2⟩ <;> simp only [tick] <;>
        linarith only [Nat.floor_le p,Nat.lt_floor_add_one t,
            show t = (R-29.78125)*2048 from rfl]

def Cell.offer (C : Cell) (R : ℝ) : Quote where
    value := nominal C R
    cut := survival R*C.change
    center := survival R*gamma R
    error := 2e-8*survival R
    drift := survival R*(1.19*gamma R + 1.15*C.change)

def Cell.bill (C : Cell) (R : ℝ) : Price :=
    (C.offer R).price Endpoint.early Terms.early R

structure Check (S : Samples) (i : Fin 5569) (C : Cell) : Prop where
    left : C.y = tick i
    test : Tested S C
    top : cell i 32.5 → C.price 32.5 ≤ (32.5-mean-0.406)^2/25
    price : ∀ R, cell i R →
        (C.bill R).Test Terms.early earlyFloor provisional 0.004047
    outside : ∀ R, cell i R → earlyFloor + (C.bill R).minimum Terms.early + earlySide <
        provisional → 31.7788 < tick i ∧ tick i + 1/2048 < 32.221

structure Inputs (S : Samples) : Prop where
    table : Table S
    cells : ∀ i, ∃ C, Check S i C
    minimum : 4e-7 ≤ Shape.mass 24.453125 29.78125
    refined : 6.553e-7 ≤ Shape.mass 24.19053 31.7788

variable {C : Cell} {S : Samples} {i : Fin 5569} {R : ℝ}

theorem Check.future (h : Check S i C) (k : cell i R) : Future S C R := by
    refine ⟨h.test,h.left ▸ k.1,?_⟩
    intro e
    subst R
    exact h.top k

theorem Future.debit (h : Future S C R) {s g : ℝ → ℝ} {A : Cloud}
        {W θ a w : ℝ}
        (f : nominal C R ≤ fringe s g R A + survival R *
            (C.change*displacement W + gamma R * |A.center-mean|))
        (d : w ≤ origin + 1.15*|θ|) (v : |a-mean| ≤ 1e-8 + 1.19*|θ|)
        (p : 4e-7 ≤ A.mass) :
        (C.bill R).amount Terms.early θ ≤
            sideCost Endpoint.early Terms.early θ R (W-w) a s g A := by
    apply Quote.pay (by norm_num [Terms.early]) (by norm_num [Terms.early])
        (by change 4e-9 ≤ _; linarith only [p])
    have q : 0 < survival R := source_Ioi _
    have w₀ : displacement W ≤ |W-w| + 1.15*|θ| := by
        apply max_le
        · linarith only [le_abs_self (W-w),d]
        positivity
    have a₀ : |A.center-mean| ≤ |A.center-a| + 1e-8 + 1.19*|θ| := by
        linarith only [abs_sub_le A.center a mean,v]
    have t :
            C.change*displacement W + gamma R * |A.center-mean| ≤
            C.change*|W-w| + gamma R*|A.center-a| + 2e-8 +
                (1.19*gamma R + 1.15*C.change)*|θ| := by
        linarith only [mul_le_mul_of_nonneg_left w₀ h.test.nn,
            mul_le_mul_of_nonneg_left a₀ (gamma_bounds R).1,(gamma_bounds R).2]
    dsimp only [Cell.offer]
    linarith only [f,mul_le_mul_of_nonneg_left t q.le]

end TerminalGrid

end

end Witsenhausen.Anchor
