import Discharge.ShapeCert.Trials.Split
import Discharge.ShapeCert.Trials.Output

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

open Lean Elab Term Shape

/-- Read a bounded list of untrusted integer suggestions. A malformed value
can only fail the separate kernel checks. -/
private def word (bytes : ByteArray) (start len : ℕ) : ℕ := Id.run do
    let mut result := 0
    let mut stop := start + len
    for _ in [0:(len + 63) / 64] do
        let pos := max start (stop - 64)
        let mut block := 0
        for j in [0:stop - pos] do
            block := block * 256 + bytes[stop - 1 - j]!.toNat
        result := (result <<< (8 * (stop - pos))) + block
        stop := pos
    return result

private def lookup (xs : Array ℕ) (lo : ℕ) : ℕ → Expr
    | 0 => mkRawNatLit (xs.getD lo 0)
    | k + 1 =>
        let cut := lo + 2 ^ k
        let test := mkApp2 (mkConst ``Nat.ble) (mkBVar 0) (mkRawNatLit (cut - 1))
        mkApp4 (mkConst ``cond [1]) (mkConst ``Nat) test
            (lookup xs lo k) (lookup xs cut k)

elab "compactData% " file:str : term => do
    let some dir := (System.FilePath.mk (← readThe Lean.Core.Context).fileName).parent
        | throwError "missing module directory"
    let data ← IO.FS.readBinFile (dir / file.getString)
    let mut values := #[]
    let mut i := 0
    for _ in [0:31] do
        if i + 4 > data.size then throwError "incomplete word size"
        let n := word data i 4
        i := i + 4
        if n > 32768 || i + n > data.size then throwError "invalid word size"
        values := values.push (word data i n)
        i := i + n
    if i != data.size then throwError "trailing trial data"
    return .lam `i (mkConst ``Nat) (lookup values 0 5) .default


def block (v : ℕ → ℕ) (n : ℕ) : Packet :=
    ⟨Proposal.int v n, Proposal.int v (n + 1), Proposal.int v (n + 2), Proposal.int v (n + 3),
        Proposal.int v (n + 4)⟩

def suggested (v : ℕ → ℕ) : Check :=
    ⟨Proposal.forward v 12, Proposal.forward v 14, Proposal.prediction v 16,
        Proposal.prediction v 17, Proposal.prediction v 18,
        block v 21, block v 26, Proposal.samples v 19, Proposal.samples v 20⟩

def part (f : ℕ → Bool) (j : ℕ) : Prop :=
    ∀ k : Fin 16, Gauss.checkBlock f 5 ((j * 16 + k.val) * 32) = true

theorem grouped (f : ℕ → Bool) (v : part f 0) (w : part f 1) :
        ∀ k : Fin 32, Gauss.checkBlock f 5 (k.val * 32) = true := by
    intro k
    have h (i : Fin 2) : part f i := by
        fin_cases i
        · exact v
        exact w
    have e := h ⟨k.val / 16, by omega⟩ ⟨k.val % 16, by omega⟩
    change Gauss.checkBlock f 5 ((k.val / 16 * 16 + k.val % 16) * 32) = true at e
    rwa [show k.val / 16 * 16 + k.val % 16 = k.val by omega] at e

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence