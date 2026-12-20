import Discharge.ShapeCert.Trials.Tabulate

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.KnotTree

open Lean Elab Term Meta Shape

private def tree (values : Array Expr) (type : Expr) (lo : ℕ) : ℕ → Expr
    | 0 => values[min lo (values.size-1)]!
    | n+1 =>
        let cut := lo + 2^n
        let test := mkApp2 (mkConst ``Nat.ble) (mkBVar 0) (mkRawNatLit (cut-1))
        mkApp4 (mkConst ``cond [1]) type test
            (tree values type lo n) (tree values type cut n)

/-- Index the elements of a closed list by a balanced binary tree.
The checked view below validates the result independently. -/
elab "balancedList% " count:num source:term : term => do
    let mut xs ← elabTerm source none
    let mut values := #[]
    for _ in [0:count.getNat] do
        let x ← whnf xs
        unless x.isAppOfArity ``List.cons 3 do throwError "expected a list constructor"
        values := values.push x.appFn!.appArg!
        xs := x.appArg!
    if values.isEmpty then throwError "empty table"
    let type ← inferType values[0]!
    return .lam `i (mkConst ``Nat) (tree values type 0 (Nat.log2 (values.size-1)+1)) .default

set_option maxRecDepth 32768
set_option maxHeartbeats 8000000

noncomputable def knot : ℕ → Knot := balancedList% 3771 (capture.rows)

def equal (a b : Knot) : Bool :=
    decide (a.tick = b.tick ∧ a.share = b.share ∧ a.lowA = b.lowA ∧ a.lowB = b.lowB ∧
        a.shifts = b.shifts ∧ a.profileA = b.profileA ∧ a.profileB = b.profileB ∧
        a.bidA = b.bidA ∧ a.bidB = b.bidB)

theorem equal_eq {a b : Knot} (h : equal a b = true) : a = b := by
    cases a
    cases b
    simp only [equal, decide_eq_true_eq] at h
    obtain ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩ := h
    rfl

def fit {α : Type} (eq : α → α → Bool) (view : ℕ → α) : List α → ℕ → Bool
    | [], _ => true
    | x :: xs, i => eq (view i) x && fit eq view xs (i+1)

theorem fit_at {α : Type} {eq : α → α → Bool} {view : ℕ → α} {xs : List α} {i : ℕ}
        (ok : ∀ {a b}, eq a b = true → a = b) (h : fit eq view xs i = true)
        {j : ℕ} (hj : j < xs.length) : view (i+j) = xs[j] := by
    induction xs generalizing i j with
    | nil => simp at hj
    | cons x xs ih =>
        rw [fit, Bool.and_eq_true] at h
        cases j with
        | zero => exact ok h.1
        | succ j =>
            rw [List.getElem_cons_succ, ← Nat.add_assoc, Nat.add_right_comm]
            exact ih h.2 (by simpa using hj)

private theorem captured : fit equal knot capture.rows 0 = true := by
    decide +kernel

theorem knot_eq (i : Fin 3771) : knot i.val = capture.knot i := by
    have h := fit_at equal_eq captured (j := i.val) (by rw [capture.count]; exact i.isLt)
    rw [zero_add] at h
    exact h

noncomputable def fees : ℕ → ℕ := balancedList% 1025 (capture.impulses.toList)

private theorem fee_count : capture.impulses.size = 1025 := by decide +kernel

private theorem fee_fit : fit Nat.beq fees capture.impulses.toList 0 = true := by
    decide +kernel

noncomputable def chunk (i : ℕ) := if i < 1025 then fees i else 0

theorem chunk_eq (i : ℕ) : chunk i = capture.impulses.getD i 0 := by
    rw [chunk, Array.getD_eq_getD_getElem?]
    by_cases h : i < capture.impulses.size
    · rw [getElem?_pos capture.impulses i h, if_pos (by rwa [fee_count] at h)]
      have u := fit_at Nat.eq_of_beq_eq_true fee_fit (j := i) (by simpa using h)
      rw [zero_add] at u
      exact u
    rw [getElem?_neg capture.impulses i h, if_neg (by rwa [fee_count] at h)]
    rfl

noncomputable def impulse (t : ℕ) : ℤ :=
    ((chunk (t/256) >>> (40*(t%256))) % (2^40) : ℕ)

theorem impulse_eq (t : ℕ) : impulse t = capture.impulse t := by
    rw [impulse, chunk_eq]
    rfl

noncomputable def bracket (n : ℕ) : ℕ → Fin 3771 → Fin 3771 → Fin 3771 × Fin 3771
    | 0, l, r => (l, r)
    | fuel+1, l, r =>
        let mid : Fin 3771 := ⟨(l.val + r.val) / 2, by omega⟩
        if (knot mid.val).tick ≤ n then bracket n fuel mid r else bracket n fuel l mid

theorem same (n k : ℕ) (l r : Fin 3771) :
        Prod.map capture.knot capture.knot (bracket n k l r) = capture.bracket n k l r := by
    induction k generalizing l r with
    | zero => rfl
    | succ k ih =>
        rw [bracket, Capture.bracket]
        dsimp only
        rw [← knot_eq]
        split <;> apply ih

noncomputable def window (t : ℕ) : Span :=
    let p := bracket t 12 0 3770
    ⟨knot p.1.val, knot p.2.val, t⟩

theorem window_eq (t : ℕ) : window t = span t := by
    unfold span
    rw [← same]
    unfold window
    dsimp only
    rw [knot_eq, knot_eq]
    rfl

noncomputable def needed (j : ℤ) : Bool := (window j.natAbs).checked

noncomputable def table (j : ℤ) : Table :=
    let s := window j.natAbs
    let l := if j ≤ 0 then negate (s.packed false) else s.packed true
    let r := if j < 0 then negate (s.packed true) else s.packed false
    ⟨impulse j.natAbs, readWord l, readWord r⟩

theorem valid (j : ℤ) (h : needed j = true) : (table j).Valid j := by
    have h₁ : Debit.needed j = true := by simpa only [needed, window_eq] using h
    simpa only [table, window_eq, impulse_eq] using Debit.valid j h₁

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.KnotTree
