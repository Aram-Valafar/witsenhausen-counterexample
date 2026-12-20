import Discharge.ShapeCert.Trials.Invoice
import Discharge.ShapeCert.Trials.FactorTable
import Discharge.ShapeCert.Data

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape Lean Elab Term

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

elab "trialData% " file:str : term => do
    let some dir := (System.FilePath.mk (← readThe Lean.Core.Context).fileName).parent
        | throwError "missing module directory"
    let data ← IO.FS.readBinFile (dir / file.getString)
    let mut values := #[]
    let mut i := 0
    for _ in [0:55] do
        if i + 4 > data.size then throwError "incomplete word size"
        let n := word data i 4
        i := i + 4
        if n > 32768 || i + n > data.size then throwError "invalid word size"
        values := values.push (word data i n)
        i := i + n
    if i != data.size then throwError "trailing trial data"
    return .lam `i (mkConst ``Nat) (lookup values 0 6) .default

namespace Proposal

variable (v : ℕ → ℕ)

def int (i : ℕ) : ℤ :=
    let a := (↑(v i / 2 : ℕ) : ℤ)
    if Nat.beq (v i % 2) 1 then -a else a

def field (i width j : ℕ) : ℤ :=
    ↑((v i >>> (width * j)) % (2 ^ width) : ℕ) - ↑((2 : ℕ) ^ (width - 1))

def bid : BidLine :=
    ⟨int v 0, int v 1, fun i => field v 2 36 i.val, fun i => field v 3 36 i.val⟩

def summary (n : ℕ) : Summary := ⟨int v n, int v (n+1), int v (n+2), int v (n+3)⟩
def forward (n : ℕ) : Forward := ⟨int v n, int v (n+1)⟩

def prediction (n : ℕ) (j : ℤ) : ℤ := field v n 132 (j + 900).toNat
def samples (n : ℕ) (i : Bin) (s : Bool) : ℤ := field v n 70 (2 * i.val + s.toNat)
def backward (n : ℕ) : Backward := ⟨fun s r => int v (n + 4 * s.toNat + r.val)⟩

def trial : Trial :=
    ⟨forward v 12, forward v 14, ⟨prediction v 16, samples v 19⟩,
        ⟨prediction v 17, samples v 20⟩, ⟨prediction v 18, Sum.elim (samples v 21) (samples v 22)⟩,
        backward v 23, backward v 31, backward v 39, backward v 47⟩

end Proposal

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed