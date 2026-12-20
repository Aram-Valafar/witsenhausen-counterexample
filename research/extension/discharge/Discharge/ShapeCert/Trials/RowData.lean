import Discharge.ShapeCert.Trials.Batch

/-!
# Shared trial prices

Both the cut calculation and the independent billing checks use the same
row literals. The twelve-bit length in each row covers all candidate rates.
A missing record cannot prove a cut. Padding after the last batch is allowed.
-/

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.RowData

open Shape Batch

set_option maxRecDepth 32768
set_option maxHeartbeats 80000000

noncomputable def row : ℕ → ℕ := rateData% "RowData.bin"

def Valid (x : ℕ) : Prop :=
    x ≠ 0 →
        Rates (↑(Batch.tick x)) (values x (count x) 0) ∧
        (capture.price (Batch.tick x)).impulse = impulse x

def Span (l r : ℕ) : Prop := ∀ i, l ≤ i → i < r → Valid (row i)

theorem join {l r : ℕ} (m : ℕ) (a : Span l m) (b : Span m r) : Span l r := by
    intro i hi hr
    exact (lt_or_ge i m).elim (a i hi) (fun e => b i e hr)

theorem certify {l : ℕ} (c : Catalog)
        (h : Gauss.checkBlock (fun i => passes c (row i)) 6 l = true) :
        Span l (l+64) := by
    intro i a b hx
    have p := Gauss.block_ok (i := i) h a b
    simp only [passes, Bool.or_eq_true, Bool.and_eq_true] at p
    rcases p with z | t
    · exact (hx (Nat.eq_of_beq_eq_true z)).elim
    refine ⟨values_ok t.1.1 t.2, ?_⟩
    change capture.impulse (Int.natAbs ↑(Batch.tick (row i))) = _
    rw [Int.natAbs_natCast, ← KnotTree.impulse_eq]
    exact of_decide_eq_true t.1.2

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.RowData
