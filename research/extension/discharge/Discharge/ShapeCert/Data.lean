import Lean
import Discharge.ShapeCert.Packing

/-! Import packed observations as natural number literals. The elaborator
produces data only. All proof terms below are checked by the kernel.

Each of 3,771 records has four little-endian 32-bit fields, nineteen
21-bit offsets, two 1,024-entry 19-bit profiles, and two 1,024-entry
53-bit bid profiles. The final 1,025 blocks each have 256 40-bit impulses.
The source file is relative to this module. Regenerate the module's olean
after replacing the binary data. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Lean Elab Term Meta

private def readNat (data : ByteArray) (start len : Nat) : Expr := Id.run do
    let mut n := 0
    let mut stop := start + len
    for _ in [0:(len + 63) / 64] do
        let pos := max start (stop - 64)
        let mut block := 0
        for j in [0:stop - pos] do
            block := block * 256 + data[stop - 1 - j]!.toNat
        n := (n <<< (8 * (stop - pos))) + block
        stop := pos
    return mkRawNatLit n

elab "shapeData% " file:str : term => do
    let some dir := (System.FilePath.mk (← readThe Lean.Core.Context).fileName).parent
        | throwError "missing module directory"
    let data ← IO.FS.readBinFile (dir / file.getString)
    let stride := 18498
    unless data.size == 3771 * stride + 1025 * 1280 do
        throwError "incorrect shape payload length {data.size}"
    let mut rows := #[]
    for i in [0:3771] do
        let readAt (n len : Nat) := readNat data (stride * i + n) len
        let row := mkAppN (mkConst ``Knot.mk) #[
            readAt 0 4, readAt 4 4, readAt 8 4, readAt 12 4, readAt 16 50,
            readAt 66 2432, readAt 2498 2432, readAt 4930 6784, readAt 11714 6784]
        rows := rows.push row
    let mut impulses := #[]
    for i in [0:1025] do
        impulses := impulses.push (readNat data (stride * 3771 + i * 1280) 1280)
    let groups (ty : Expr) (xs : Array Expr) := do
        let mut result ← mkListLit ty []
        for j in [0:(xs.size + 63) / 64] do
            let stop := xs.size - 64 * j
            let chunk ← mkListLit ty (xs.extract (stop - 64) stop).toList
            result ← mkAppM ``List.append #[chunk, result]
        pure result
    let ks ← groups (mkConst ``Knot) rows
    let ps ← mkAppM ``List.toArray #[← groups (mkConst ``Nat) impulses]
    mkAppM ``Prod.mk #[ks, ps]

set_option maxRecDepth 16384
set_option maxHeartbeats 5000000

private noncomputable def payload : List Knot × Array Nat := shapeData% "ShapeData.bin"

noncomputable def capture : Capture where
    rows := payload.1
    count := by decide +kernel
    valid := by decide +kernel
    center := by decide +kernel
    impulses := payload.2

end Witsenhausen.Anchor.Discharge.ShapeCert
