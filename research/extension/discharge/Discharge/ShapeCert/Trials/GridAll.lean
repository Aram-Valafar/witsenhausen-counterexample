import Discharge.ShapeCert.Trials.NextRow
import Lean

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Gauss

open Lean Elab Term

/-! This elaborator produces only candidate data. The proofs below
validate all four inequalities on every step, including the joins
between adjacent blocks. -/

private def payload : Array ℕ := Id.run do
    let mut r := start
    let mut data := #[]
    let mut block := 0
    for i in [0:18433] do
        let v := r.fl + (r.fh <<< 112) + (r.pl <<< 224) + (r.ph <<< 336)
        block := block + (v <<< (448 * (i % 32)))
        if i % 32 == 31 || i == 18432 then
            data := data.push block
            block := 0
        r := nextRow 8192 (16 * i) 16 r
    return data

private def tree (d : Array ℕ) (lo : ℕ) : ℕ → Expr
    | 0 => mkRawNatLit (d.getD lo 0)
    | k + 1 =>
        let cut := lo + 2 ^ k
        let branch := mkApp2 (mkConst ``Nat.ble) (mkBVar 0) (mkRawNatLit (cut - 1))
        mkApp4 (mkConst ``cond [1]) (mkConst ``Nat) branch
            (tree d lo k) (tree d cut k)

elab "gaussRows%" : term =>
    return .lam `i (mkConst ``Nat) (tree payload 0 10) .default

def blocks : ℕ → ℕ := gaussRows%

theorem base : read blocks 0 = start := by
    rfl

/- Each packet is an independent kernel reduction. -/
set_option maxHeartbeats 2000000 in
private theorem packets (k : Fin 72) :
        checkBlock (stepAt blocks) 8 (k.val * 256) = true := by
    fin_cases k <;> decide +kernel

def gridRow (i : ℕ) := read blocks i

theorem grid_ok {i : ℕ} (h : i ≤ 18432) :
        (gridRow i).Contains (↑(16 * i : ℕ) / (8192 : ℝ)) := by
    apply table_at base
    intro j hj
    let k : Fin 72 := ⟨j / 256, by omega⟩
    apply block_ok (packets k)
    · change j / 256 * 256 ≤ j
      omega
    change j < j / 256 * 256 + 256
    omega

end Witsenhausen.Anchor.Discharge.ShapeCert.Gauss