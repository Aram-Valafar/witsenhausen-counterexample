import Discharge.ShapeCert.Trials.Mask
import Lean

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Lean Elab Term

/-- This elaborator computes candidate integer columns. Every entry is
checked against the recurrence by the kernel before being used. -/
private def tree (f : ℕ → ℕ) (lo : ℕ) : ℕ → Expr
    | 0 => mkRawNatLit (f lo)
    | k + 1 =>
        let cut := lo + 2 ^ k
        let branch := mkApp2 (mkConst ``Nat.ble) (mkBVar 0) (mkRawNatLit (cut - 1))
        mkApp4 (mkConst ``cond [1]) (mkConst ``Nat) branch
            (tree f lo k) (tree f cut k)

elab "factorTable% " n:num k:num : term => do
    let f i := if i < 15001 then rawAtom i else rawSite (i - 15001)
    return .lam `i (mkConst ``Nat) (tree f n.getNat k.getNat) .default

def factor (i : ℕ) := if i < 15001 then rawAtom i else rawSite (i - 15001)

structure Segment (start stop : ℕ) where
    read : ℕ → ℕ
    valid : ∀ i, start ≤ i → i < stop → read i = factor i

def Segment.concat {l m r : ℕ} (x : Segment l m) (y : Segment m r) : Segment l r where
    read i := if i < m then x.read i else y.read i
    valid i hi hj := by
        split
        · exact x.valid _ hi (by omega)
        exact y.valid _ (by omega) hj

def Segment.of_checks (data : ℕ → ℕ) (start size : ℕ)
        (h : ∀ k : Fin size, Gauss.checkBlock (fun i => Nat.beq (data i) (factor i)) 5
            (start + k.val * 32) = true) : Segment start (start + size * 32) where
    read := data
    valid i l u := by
        let k : Fin size := ⟨(i - start) / 32, by omega⟩
        have e := Gauss.block_ok (i := i) (h k)
            (by unfold k; dsimp; omega) (by unfold k; dsimp; omega)
        exact Nat.eq_of_beq_eq_true e

def Segment.columns {stop : ℕ} (x : Segment 0 stop) (hs : 16102 ≤ stop) : Columns := by
    apply verified x.read (fun i => x.read (15001 + i))
    · intro i hi
      exact (x.valid _ (Nat.zero_le i) (by omega)).trans (if_pos (by omega))
    intro i hi
    rw [x.valid _ (Nat.zero_le _) (by omega), factor, if_neg (by omega), Nat.add_sub_cancel_left]

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed