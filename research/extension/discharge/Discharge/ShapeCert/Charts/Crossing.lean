import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Trials.RowData
import Discharge.ShapeCert.Trials.Stage

/-!
# Independent verification of all incident vertex pairs

A cut uses one certified price row. The inequalities for the two directions
and the four Gaussian cutoffs are checked without an import of any trial.
Billing and this calculation meet through the same constant RowData.row.
-/

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Charts

open Shape Transform.Fixed.Debit

set_option maxHeartbeats 1000000

def Gate.test (z : Gate) (n factor : ℕ) : Bool :=
    let a := z.bar n
    Nat.beq a 0 ||
        (Nat.ble z.y 294912 && Nat.ble a 294912 &&
        Nat.blt ((Gauss.atTick a).ph + factor * (Gauss.unit - (Gauss.atTick z.y).pl))
            Gauss.unit)

def Gate.guarded (z : Gate) :=
    z.test 0 46 && z.test 1 111 && z.test 2 491 && z.test 3 1601

structure Linked (j : ℤ) (z : Gate) : Prop where
    direct : Joint j z.left z.right
    reverse : Joint (-j) z.right z.left
    guards : z.guarded = true

theorem gate_origin {w : ℕ} (h : stamp w = 0) : (gate w).left = (gate w).right := by
    simp only [gate,h,if_true]

namespace Crossing

noncomputable def acceptable (w p q : ℕ) : Bool :=
    let z := gate w
    let r := RowData.row (priceRow w)
    let vs := Batch.values r (Batch.count r) 0
    decide (priceRow w < 27456 ∧ r ≠ 0 ∧ (↑(Batch.tick r) : ℤ) = stamp w) &&
        z.guarded &&
        pairs vs (Batch.impulse r) p z.left.demand z.right.receive &&
        (decide (stamp w = 0) ||
            pairs vs (Batch.impulse r) q z.left.receive z.right.demand)

theorem linked (h : RowData.Span 0 27456) {w p q : ℕ}
        (ok : acceptable w p q = true) : Linked (stamp w) (gate w) := by
    simp only [acceptable, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at ok
    obtain ⟨⟨⟨⟨idx,nz,tick⟩,guarded⟩,front⟩,back⟩ := ok
    have hr := h _ (Nat.zero_le _) idx nz
    rw [tick] at hr
    have a := passes hr.1 hr.2 front
    refine ⟨⟨a.1,?_⟩,⟨?_,a.2⟩,guarded⟩
    · rcases back with hz | b
      · simpa only [gate_origin hz,hz,neg_zero] using a.2
      exact (passes hr.1 hr.2 b).1
    rcases back with hz | b
    · simpa only [gate_origin hz,hz,neg_zero] using a.1
    exact (passes hr.1 hr.2 b).2

def Span (l r : ℕ) : Prop :=
    ∀ n, l ≤ n → n < r → n < 49090 → ∃ p q, acceptable (raw n) p q = true

theorem join {l r : ℕ} (m : ℕ) (a : Span l m) (b : Span m r) : Span l r := by
    intro i hi hr
    exact (lt_or_ge i m).elim (a i hi) (fun e => b i e hr)

noncomputable def test (data : ℕ → ℕ) (l i : ℕ) : Bool :=
    decide (49090 ≤ l+i) || acceptable (raw (l+i)) (data (2*i)) (data (2*i+1))

theorem certify (l k : ℕ) (d : ℕ → ℕ)
        (h : Gauss.checkBlock (test d l) k 0 = true) : Span l (l+2^k) := by
    intro n nl nr hn
    have e := Gauss.block_ok (i := n-l) h (Nat.zero_le _) (by omega)
    rw [test, Nat.add_sub_of_le nl, Bool.or_eq_true, decide_eq_true_eq] at e
    exact ⟨_,_,e.resolve_left (not_le.mpr hn)⟩

end Crossing

end Witsenhausen.Anchor.Discharge.ShapeCert.Charts
