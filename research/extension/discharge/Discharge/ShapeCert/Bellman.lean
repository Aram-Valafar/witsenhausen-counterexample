import Discharge.ShapeCert.Costs

/-! Both Bellman passes on the graph of admissible corners. An edge can have
several incident grades, but all of them use one and the same integer price. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Set Shape

noncomputable section

def depth (g : Pass) (rev : Bool) (x : Node) :=
    if rev then 8 - position g x.1 else position g x.1

/-- Initial labels in half-units. The off-boundary value is the replay's
finite infinity (100 cost units), included as a candidate at every relaxation. -/
def initial (rev : Bool) (x : Node) : ℤ :=
    if (if rev then x.1.atRight else x.1.atLeft) then 0 else 100 * 2 ^ 46

def Step (g : Pass) (rev : Bool) (x y : Node) : Prop :=
    ∃ h, if rev then Contact g y x h else Contact g x y h

theorem Step.depth_eq {g rev x y} (h : Step g rev x y) : depth g rev y = depth g rev x + 1 := by
    obtain ⟨h, hs⟩ := h
    cases rev
    · exact (position_step (show Contact g x y h from hs).1).1
    · obtain ⟨p, q⟩ := position_step (show Contact g y x h from hs).1
      change 8 - position g y.1 = 8 - position g x.1 + 1
      omega

private theorem predecessors_finite (g : Pass) (rev : Bool) (y : Node) :
        {x | Step g rev x y}.Finite := by
    apply (nodes_finite g).subset
    rintro x ⟨h, hs⟩
    cases rev
    · obtain ⟨_, _, a, b, _, ha, _⟩ := (show Contact g x y h from hs)
      exact ⟨a, b, ha⟩
    · obtain ⟨_, _, _, b, c, _, hb, _⟩ := (show Contact g y x h from hs)
      exact ⟨b, c, hb⟩

namespace Inputs

variable (D : Inputs) (g : Pass) (rev : Bool)

def cost (x y : Node) :=
    D.raw g x + 2 * (if rev then D.joint g y x else D.joint g x y)

def options (f : Node → ℤ) (y : Node) : Set ℤ :=
    insert (initial rev y) ((fun x => f x + D.cost g rev x y) '' {x | Step g rev x y})

private theorem options_finite (f : Node → ℤ) (y : Node) : (D.options g rev f y).Finite :=
    ((predecessors_finite g rev y).image _).insert _

def relax : ℕ → Node → ℤ
    | 0 => initial rev
    | n + 1 => fun y => sInf (D.options g rev (relax n) y)

def label (x : Node) := D.relax g rev (depth g rev x) x

theorem label_initial (x : Node) : D.label g rev x ≤ initial rev x := by
    unfold label
    cases depth g rev x with
    | zero => exact le_rfl
    | succ n =>
        exact csInf_le (D.options_finite g rev (D.relax g rev n) x).bddBelow
            (mem_insert _ _)

theorem label_step {x y : Node} (h : Step g rev x y) :
        D.label g rev y ≤ D.label g rev x + D.cost g rev x y := by
    unfold label
    rw [h.depth_eq, relax]
    apply csInf_le (D.options_finite _ _ _ _).bddBelow
    exact Or.inr ⟨x, h, rfl⟩

/-- Any certified potential, for example one obtained from separable buckets,
is a lower bound for the corresponding exact label. -/
theorem le_label (f : Node → ℤ) (start : ∀ x, f x ≤ initial rev x)
        (advance : ∀ x y, Step g rev x y → f y ≤ f x + D.cost g rev x y)
        (y : Node) : f y ≤ D.label g rev y := by
    suffices ∀ n z, f z ≤ D.relax g rev n z from this _ y
    intro n
    induction n with
    | zero => exact start
    | succ n ih =>
        intro z
        rw [relax]
        apply le_csInf ⟨_, mem_insert _ _⟩
        rintro w (rfl | ⟨x, hx, rfl⟩)
        · exact start z
        exact (advance x z hx).trans (add_le_add_right (ih x) _)

def entry (x : Node) : Entry :=
    ⟨D.raw g x, D.label g false x, D.label g true x⟩

theorem forward {x y : Node} {h : Grade} (hc : Contact g x y h) :
        (D.entry g y).front ≤ (D.entry g x).front + (D.entry g x).raw + 2 * D.joint g x y := by
    rw [add_assoc]
    exact D.label_step g false (x := x) (y := y) ⟨h, hc⟩

theorem backward {x y : Node} {h : Grade} (hc : Contact g x y h) :
        (D.entry g x).back ≤ 2 * D.joint g x y + (D.entry g y).raw + (D.entry g y).back := by
    rw [add_comm _ (D.entry g y).back, add_comm (2 * _)]
    exact D.label_step g true (x := y) (y := x) ⟨h, hc⟩

end Inputs
end
end Witsenhausen.Anchor.Discharge.ShapeCert
