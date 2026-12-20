import Discharge.ShapeCert.Trials.Paired
import Discharge.ShapeCert.Trials.Short

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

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

elab "rateData% " file:str : term => do
    let some dir := (System.FilePath.mk (← readThe Lean.Core.Context).fileName).parent
        | throwError "missing module directory"
    let data ← IO.FS.readBinFile (dir / file.getString)
    let mut values := #[]
    let mut i := 0
    while i < data.size do
        if i + 4 > data.size then throwError "incomplete word size"
        let n := word data i 4
        i := i + 4
        if n > 32768 || i + n > data.size then throwError "invalid word size"
        values := values.push (word data i n)
        i := i + n
    if i != data.size then throwError "trailing trial data"
    return .lam `i (mkConst ``Nat) (lookup values 0 (Nat.log2 values.size + 1)) .default



def scalar (d : ℕ → ℕ) (i : ℕ) : ℤ :=
    let z := (↑(d i / 2 : ℕ) : ℤ)
    if Nat.beq (d i % 2) 1 then -z else z

structure Charge where
    weighted : ℕ
    fixed : ℤ

structure Pair where
    share : ℤ
    base : ℤ
    slope : ℤ
    left : ℕ
    right : ℕ

def Pair.price (q : Pair) (a b : Charge) :=
    q.base - q.share * (↑(inner a.weighted q.left) + a.fixed) -
        (2 ^ 24 - q.share) * (↑(inner b.weighted q.right) + b.fixed)

def Pair.bill (q : Pair) (a b : Charge) : Rate :=
    ⟨q.share, q.price a b, q.slope⟩

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit