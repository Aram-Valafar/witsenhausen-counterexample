import Discharge.CenterTable.BoxBounds

/-! Pure-`Nat` dyadic quadtree certificate verifier `PairsCert.check` and soundness theorem
`PairsCert.check_sound` for all `D.short i j = true` straddling pairs (`i < 912`, `mj < 912`, `i ≤ mj`).
Combined with `pair_long_valid` (from `StartEnd`) and reflection symmetry (`passes_mirror`,
`retained_mirror`), this discharges all 12 `pair` leaves of `CGrid.Checks D`. -/

open Set
open scoped Classical
open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid
open Witsenhausen.Anchor.Mesh
open Witsenhausen.Anchor.Tariff

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem nat_add_pc (a b : ℕ) : Nat.add a b = a + b := rfl
private theorem nat_mul_pc (a b : ℕ) : Nat.mul a b = a * b := rfl
private theorem nat_sub_pc (a b : ℕ) : Nat.sub a b = a - b := rfl
private theorem nat_div_pc (a b : ℕ) : Nat.div a b = a / b := rfl

private theorem shiftLeft_eq_mul_pow_pc (a k : ℕ) : Nat.shiftLeft a k = a * 2 ^ k := by
  change a <<< k = a * 2 ^ k
  exact Nat.shiftLeft_eq a k

/-! ### Section 1: Antitonicity of `leftBase192Flat` and unified `minFBoxShift` -/

def checkLeftBase192Anti : ℕ → Bool
  | 0 => true
  | i + 1 =>
    if Nat.ble (leftBase192Flat (Nat.add i 1)) (leftBase192Flat i) then
      checkLeftBase192Anti i
    else false

private theorem checkLeftBase192Anti_ok : checkLeftBase192Anti 191 = true := by decide +kernel

theorem leftBase192Flat_anti {i1 i2 : ℕ} (h12 : i1 ≤ i2) (h2 : i2 < 192) :
    leftBase192Flat i2 ≤ leftBase192Flat i1 := by
  have hstep : ∀ k < 191, leftBase192Flat (k + 1) ≤ leftBase192Flat k := by
    suffices ∀ n, checkLeftBase192Anti n = true → ∀ k < n, leftBase192Flat (k + 1) ≤ leftBase192Flat k from
      this 191 checkLeftBase192Anti_ok
    intro n; induction n with
    | zero => intro _ k hk; omega
    | succ m ih =>
      intro hok k hk; unfold checkLeftBase192Anti at hok; split_ifs at hok with hc
      by_cases hkm : k = m; · subst hkm; exact Nat.ble_eq.mp hc
      · exact ih hok k (by omega)
  have hgen : ∀ step, i1 + step < 192 → leftBase192Flat (i1 + step) ≤ leftBase192Flat i1 := by
    intro step; induction step with
    | zero => intro _; exact le_rfl
    | succ m ih => intro hlt; exact (hstep (i1 + m) (by omega)).trans (ih (by omega))
  have heq : i1 + (i2 - i1) = i2 := by omega
  rw [← heq]; exact hgen (i2 - i1) (by omega)

/-- O(1) shifted lower bound on `leftShiftNat i r p x` for ANY dyadic box `(ki, bi, kr, br)`
either completely in `[0, 192)` or completely in `[192, 912)` (with `ki ≤ 5, kr ≤ 5`). -/
def minFBoxShift (ki bi kr br p : ℕ) : ℕ :=
  let i0 := Nat.shiftLeft bi ki
  let i1_raw := Nat.sub (Nat.shiftLeft (Nat.add bi 1) ki) 1
  let i1 := if Nat.blt i1_raw 912 then i1_raw else 911
  if Nat.blt i1 192 then leftBase192Flat i1
  else if Nat.ble 192 i0 then dpMinBoxShift ki bi kr br p
  else 0

theorem minFBoxShift_le (ki bi kr br i r p x : ℕ)
    (hi0 : bi * 2 ^ ki ≤ i) (hi1 : i < (bi + 1) * 2 ^ ki) (h912 : i < 912)
    (hr0 : br * 2 ^ kr ≤ r) (hr1 : r < (br + 1) * 2 ^ kr) (hrlt : r < 29) (hp : p < 12) (hx : x < 4) :
    minFBoxShift ki bi kr br p ≤ leftShiftNat i r p x := by
  unfold minFBoxShift; dsimp only
  rw [shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc]
  set i1_raw := Nat.sub ((bi + 1) * 2 ^ ki) 1
  set i1 := if Nat.blt i1_raw 912 then i1_raw else 911
  have hi_le_i1 : i ≤ i1 := by
    unfold i1 i1_raw; simp only [nat_sub_pc]
    by_cases h : (bi + 1) * 2 ^ ki - 1 < 912
    · rw [if_pos (Nat.blt_eq.mpr h)]; omega
    · have hb : Nat.blt ((bi + 1) * 2 ^ ki - 1) 912 = false := by
        rw [Bool.eq_false_iff]; intro h'; exact h (Nat.blt_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]; omega
  by_cases hlt192 : i1 < 192
  · rw [if_pos (Nat.blt_eq.mpr hlt192)]
    exact (leftBase192Flat_anti hi_le_i1 hlt192).trans_eq (leftBase192Flat_eq i (by omega) r p x)
  · have hb1 : Nat.blt i1 192 = false := by rw [Bool.eq_false_iff]; intro h'; exact hlt192 (Nat.blt_eq.mp h')
    rw [hb1, if_neg Bool.false_ne_true]
    by_cases h192 : 192 ≤ bi * 2 ^ ki
    · rw [if_pos (Nat.ble_eq.mpr h192)]
      exact dpMinBoxShift_le ki bi kr br i r p x hi0 hi1 (by omega) h912 hr0 hr1 hrlt hp hx
    · have hb2 : Nat.ble 192 (bi * 2 ^ ki) = false := by
        rw [Bool.eq_false_iff]; intro h'; exact h192 (Nat.ble_eq.mp h')
      rw [hb2, if_neg Bool.false_ne_true]; exact Nat.zero_le _

/-! ### Section 2: `1×1` exact corner checkers (`checkFine4`, `checkFine16`) -/

/-- Exact shifted `leftShiftNat` using a pre-fetched `dpWord` (for `i ≥ 192`) or `leftBase192Flat` (for `i < 192`). -/
def leftShiftWord (i dpWord rm p x : ℕ) : ℕ :=
  if Nat.blt i 192 then leftBase192Flat i
  else
    let v := Nat.mod (Nat.shiftRight dpWord
      (Nat.mul (Nat.add (Nat.mul (Nat.add (Nat.mul rm 12) p) 4) x) 27)) 134217728
    Nat.add (Nat.mul v 32768) 723200000000

private theorem leftShiftWord_eq (i r p x : ℕ) :
    leftShiftWord i (if Nat.blt i 192 then 0 else dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub i 192) 8) (Nat.div r 4)))
      (Nat.mod r 4) p x = leftShiftNat i r p x := by
  unfold leftShiftWord
  by_cases h : i < 192
  · rw [if_pos (Nat.blt_eq.mpr h)]
    exact leftBase192Flat_eq i h r p x
  · have hb : Nat.blt i 192 = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.blt_eq.mp h')
    rw [hb, if_neg Bool.false_ne_true, if_neg Bool.false_ne_true]
    unfold leftShiftNat; rw [hb, if_neg Bool.false_ne_true]; rfl

/-- Check one `(a, b)` position-corner pair (4 height combinations simultaneously via `rowLoFlat` and `min_hl`). -/
def checkFineAB (i j r1 r2 p q k a b L R f1_lo f1_hi f2_lo f2_hi m1 m2 : ℕ) : Bool :=
  let f1 := if Nat.ble f1_lo f1_hi then f1_lo else f1_hi
  let f2 := if Nat.ble f2_lo f2_hi then f2_lo else f2_hi
  let h1 := rowLoFlat r1
  let h2 := rowLoFlat r2
  let q1 := rowQUFlat r1
  let q2 := rowQUFlat r2
  let C1 := Nat.add (Nat.add (Nat.mul 4 i) (Nat.mul 4 a)) 1
  let C2 := Nat.add (Nat.add (Nat.mul 4 j) (Nat.mul 4 b)) 1
  shortLinkValid L L m1 m2 R R h1 q1 C1 h2 q2 C2 &&
  let lv := shortLinkShift L L m1 m2 R R h1 q1 C1 h2 q2 C2
  let qv := exactQLb i j p q (Nat.sub (Nat.add 1 b) a) k
  Nat.ble 10785647562816 (Nat.add (Nat.add f1 f2) (Nat.add lv qv))

/-- Check all 4 `(a, b)` pairs for a `1×1×1×1` leaf `(i, mj, r1, r2)`.
`arg = p + 16 * (q + 16 * k)`, `ms` packs 4 pairs `(m1, m2)` (each 12 bits, total 96 bits):
`(0,0)` at bits `0..23`, `(0,1)` at `24..47`, `(1,0)` at `48..71`, `(1,1)` at `72..95`. -/
def checkFine4 (i mj r1 r2 arg ms : ℕ) : Bool :=
  let p := Nat.mod arg 16
  let q := Nat.mod (Nat.shiftRight arg 4) 16
  let k := Nat.shiftRight arg 8
  if Nat.blt p 12 && Nat.blt q 12 then
    let j := Nat.sub 1663 mj
    let L := clampM (Nat.mul 2 i) 0
    let R := clampM (Nat.mul 2 j) 0
    let w1 := if Nat.blt i 192 then 0 else dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub i 192) 8) (Nat.div r1 4))
    let w2 := if Nat.blt mj 192 then 0 else dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub mj 192) 8) (Nat.div r2 4))
    let rm1 := Nat.mod r1 4
    let rm2 := Nat.mod r2 4
    let f1_00 := leftShiftWord i w1 rm1 p 0
    let f1_01 := leftShiftWord i w1 rm1 p 1
    let f1_10 := leftShiftWord i w1 rm1 p 2
    let f1_11 := leftShiftWord i w1 rm1 p 3
    let f2_00 := leftShiftWord mj w2 rm2 q 2  -- b=0 -> flipCorner has pos 1 -> corners 2, 3
    let f2_01 := leftShiftWord mj w2 rm2 q 3
    let f2_10 := leftShiftWord mj w2 rm2 q 0  -- b=1 -> flipCorner has pos 0 -> corners 0, 1
    let f2_11 := leftShiftWord mj w2 rm2 q 1
    checkFineAB i j r1 r2 p q k 0 0 L R f1_00 f1_01 f2_00 f2_01
      (Nat.mod ms 4096) (Nat.mod (Nat.shiftRight ms 12) 4096) &&
    checkFineAB i j r1 r2 p q k 0 1 L R f1_00 f1_01 f2_10 f2_11
      (Nat.mod (Nat.shiftRight ms 24) 4096) (Nat.mod (Nat.shiftRight ms 36) 4096) &&
    checkFineAB i j r1 r2 p q k 1 0 L R f1_10 f1_11 f2_00 f2_01
      (Nat.mod (Nat.shiftRight ms 48) 4096) (Nat.mod (Nat.shiftRight ms 60) 4096) &&
    checkFineAB i j r1 r2 p q k 1 1 L R f1_10 f1_11 f2_10 f2_11
      (Nat.mod (Nat.shiftRight ms 72) 4096) (Nat.mod (Nat.shiftRight ms 84) 4096)
  else false

/-- Check one exact corner `(a, hl1, b, hl2)` with precomputed `qv`. -/
def checkFineOne (L R h1 q1 C1 h2 q2 C2 f1 f2 qv m1 m2 : ℕ) : Bool :=
  shortLinkValid L L m1 m2 R R h1 q1 C1 h2 q2 C2 &&
  let lv := shortLinkShift L L m1 m2 R R h1 q1 C1 h2 q2 C2
  Nat.ble 10785647562816 (Nat.add (Nat.add f1 f2) (Nat.add lv qv))

/-- Check all 4 height pairs `(hl1, hl2)` for one `(a, b)` in `checkFine16`.
`ms96` holds 4 pairs `(m1, m2)` (96 bits): `(0,0)`, `(0,1)`, `(1,0)`, `(1,1)`. -/
def checkFine16AB (i j r1 r2 p q k a b L R f1_0 f1_1 f2_0 f2_1 ms96 : ℕ) : Bool :=
  let h1_0 := rowLoFlat r1
  let h1_1 := rowHiFlat r1
  let h2_0 := rowLoFlat r2
  let h2_1 := rowHiFlat r2
  let q1 := rowQUFlat r1
  let q2 := rowQUFlat r2
  let C1 := Nat.add (Nat.add (Nat.mul 4 i) (Nat.mul 4 a)) 1
  let C2 := Nat.add (Nat.add (Nat.mul 4 j) (Nat.mul 4 b)) 1
  let qv := exactQLb i j p q (Nat.sub (Nat.add 1 b) a) k
  checkFineOne L R h1_0 q1 C1 h2_0 q2 C2 f1_0 f2_0 qv
    (Nat.mod ms96 4096) (Nat.mod (Nat.shiftRight ms96 12) 4096) &&
  checkFineOne L R h1_0 q1 C1 h2_1 q2 C2 f1_0 f2_1 qv
    (Nat.mod (Nat.shiftRight ms96 24) 4096) (Nat.mod (Nat.shiftRight ms96 36) 4096) &&
  checkFineOne L R h1_1 q1 C1 h2_0 q2 C2 f1_1 f2_0 qv
    (Nat.mod (Nat.shiftRight ms96 48) 4096) (Nat.mod (Nat.shiftRight ms96 60) 4096) &&
  checkFineOne L R h1_1 q1 C1 h2_1 q2 C2 f1_1 f2_1 qv
    (Nat.mod (Nat.shiftRight ms96 72) 4096) (Nat.mod (Nat.shiftRight ms96 84) 4096)

/-- Check all 16 exact corners for a `1×1×1×1` leaf.
`ms` packs 4 × 96 = 384 bits: `(a,b) = (0,0), (0,1), (1,0), (1,1)` in order. -/
def checkFine16 (i mj r1 r2 arg ms : ℕ) : Bool :=
  let p := Nat.mod arg 16
  let q := Nat.mod (Nat.shiftRight arg 4) 16
  let k := Nat.shiftRight arg 8
  if Nat.blt p 12 && Nat.blt q 12 then
    let j := Nat.sub 1663 mj
    let L := clampM (Nat.mul 2 i) 0
    let R := clampM (Nat.mul 2 j) 0
    let w1 := if Nat.blt i 192 then 0 else dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub i 192) 8) (Nat.div r1 4))
    let w2 := if Nat.blt mj 192 then 0 else dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub mj 192) 8) (Nat.div r2 4))
    let rm1 := Nat.mod r1 4
    let rm2 := Nat.mod r2 4
    let f1_00 := leftShiftWord i w1 rm1 p 0
    let f1_01 := leftShiftWord i w1 rm1 p 1
    let f1_10 := leftShiftWord i w1 rm1 p 2
    let f1_11 := leftShiftWord i w1 rm1 p 3
    let f2_00 := leftShiftWord mj w2 rm2 q 2
    let f2_01 := leftShiftWord mj w2 rm2 q 3
    let f2_10 := leftShiftWord mj w2 rm2 q 0
    let f2_11 := leftShiftWord mj w2 rm2 q 1
    checkFine16AB i j r1 r2 p q k 0 0 L R f1_00 f1_01 f2_00 f2_01 ms &&
    checkFine16AB i j r1 r2 p q k 0 1 L R f1_00 f1_01 f2_10 f2_11 (Nat.shiftRight ms 96) &&
    checkFine16AB i j r1 r2 p q k 1 0 L R f1_10 f1_11 f2_00 f2_01 (Nat.shiftRight ms 192) &&
    checkFine16AB i j r1 r2 p q k 1 1 L R f1_10 f1_11 f2_10 f2_11 (Nat.shiftRight ms 288)
  else false

/-! ### Section 3: Dyadic quadtree certificate AST & O(1)-per-leaf verifier -/

inductive PairsCert where
  | emp
  | ret
  | noq (arg : ℕ)
  | q (arg : ℕ)
  | f4 (arg ms : ℕ)
  | f16 (arg ms : ℕ)
  | sI (l r : PairsCert)
  | sJ (l r : PairsCert)
  | s1 (l r : PairsCert)
  | s2 (l r : PairsCert)

def checkEmptyBox (i0 i1 mj0 mj1 r1a r2a : ℕ) : Bool :=
  Nat.ble 912 i0 || Nat.ble 912 mj0 || Nat.ble 29 r1a || Nat.ble 29 r2a ||
  Nat.blt mj1 i0 ||
  let j0 := Nat.sub 1663 mj1
  let j1 := Nat.sub 1663 mj0
  Nat.blt j1 (Nat.add i0 122) ||
  let d_min := if Nat.ble (Nat.add i1 122) j0 then Nat.sub j0 i1 else 122
  Nat.blt (Nat.add (rowReachFlat r1a) (rowReachFlat r2a)) (Nat.mul 4 (Nat.add d_min 1))

/-- Verify `PairsCert` on dyadic box `(ki, bi, kj, bj, kr1, br1, kr2, br2)`. -/
def PairsCert.check : PairsCert → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → ℕ → Bool
  | .emp, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    let i0 := Nat.shiftLeft bi ki
    let i1_raw := Nat.sub (Nat.shiftLeft (Nat.add bi 1) ki) 1
    let i1 := if Nat.blt i1_raw 912 then i1_raw else 911
    let mj0 := Nat.shiftLeft bj kj
    let mj1_raw := Nat.sub (Nat.shiftLeft (Nat.add bj 1) kj) 1
    let mj1 := if Nat.blt mj1_raw 912 then mj1_raw else 911
    let r1a := Nat.shiftLeft br1 kr1
    let r2a := Nat.shiftLeft br2 kr2
    checkEmptyBox i0 i1 mj0 mj1 r1a r2a
  | .ret, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    let i0 := Nat.shiftLeft bi ki
    let i1_raw := Nat.sub (Nat.shiftLeft (Nat.add bi 1) ki) 1
    let i1 := if Nat.blt i1_raw 912 then i1_raw else 911
    let mj0 := Nat.shiftLeft bj kj
    let mj1_raw := Nat.sub (Nat.shiftLeft (Nat.add bj 1) kj) 1
    let mj1 := if Nat.blt mj1_raw 912 then mj1_raw else 911
    let r1a := Nat.shiftLeft br1 kr1
    let r1b_raw := Nat.sub (Nat.shiftLeft (Nat.add br1 1) kr1) 1
    let r1b := if Nat.blt r1b_raw 29 then r1b_raw else 28
    let r2a := Nat.shiftLeft br2 kr2
    let r2b_raw := Nat.sub (Nat.shiftLeft (Nat.add br2 1) kr2) 1
    let r2b := if Nat.blt r2b_raw 29 then r2b_raw else 28
    checkRetainedBox i0 i1 mj0 mj1 r1a r1b r2a r2b
  | .noq arg, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    let p := Nat.mod arg 16
    let q := Nat.mod (Nat.shiftRight arg 4) 16
    let m1 := Nat.mod (Nat.shiftRight arg 8) 4096
    let m2 := Nat.shiftRight arg 20
    if Nat.blt p 12 && Nat.blt q 12 then
      let i0 := Nat.shiftLeft bi ki
      let i1_raw := Nat.sub (Nat.shiftLeft (Nat.add bi 1) ki) 1
      let i1 := if Nat.blt i1_raw 912 then i1_raw else 911
      let mj0 := Nat.shiftLeft bj kj
      let mj1_raw := Nat.sub (Nat.shiftLeft (Nat.add bj 1) kj) 1
      let mj1 := if Nat.blt mj1_raw 912 then mj1_raw else 911
      let r1a := Nat.shiftLeft br1 kr1
      let r1b_raw := Nat.sub (Nat.shiftLeft (Nat.add br1 1) kr1) 1
      let r1b := if Nat.blt r1b_raw 29 then r1b_raw else 28
      let r2a := Nat.shiftLeft br2 kr2
      let r2b_raw := Nat.sub (Nat.shiftLeft (Nat.add br2 1) kr2) 1
      let r2b := if Nat.blt r2b_raw 29 then r2b_raw else 28
      let j0 := Nat.sub 1663 mj1
      let j1 := Nat.sub 1663 mj0
      let L_lo := clampM (Nat.mul 2 i0) 0
      let L_hi := clampM (Nat.mul 2 i1) 0
      let R_lo := clampM (Nat.mul 2 j0) 0
      let R_hi := clampM (Nat.mul 2 j1) 0
      let h1 := rowLoFlat r1a
      let q1 := rowQUFlat r1b
      let C1 := Nat.add (Nat.mul 4 i1) 5
      let h2 := rowLoFlat r2a
      let q2 := rowQUFlat r2b
      let C2 := Nat.add (Nat.mul 4 j0) 1
      shortLinkValid L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2 &&
      let lv := shortLinkShift L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2
      let f1 := minFBoxShift ki bi kr1 br1 p
      let f2 := minFBoxShift kj bj kr2 br2 q
      Nat.ble 10785647562816 (Nat.add (Nat.add f1 f2) lv)
    else false
  | .q arg, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    let p := Nat.mod arg 16
    let q := Nat.mod (Nat.shiftRight arg 4) 16
    let k := Nat.mod (Nat.shiftRight arg 8) 64
    let m1 := Nat.mod (Nat.shiftRight arg 14) 4096
    let m2 := Nat.shiftRight arg 26
    if Nat.blt p 12 && Nat.blt q 12 then
      let i0 := Nat.shiftLeft bi ki
      let i1_raw := Nat.sub (Nat.shiftLeft (Nat.add bi 1) ki) 1
      let i1 := if Nat.blt i1_raw 912 then i1_raw else 911
      let mj0 := Nat.shiftLeft bj kj
      let mj1_raw := Nat.sub (Nat.shiftLeft (Nat.add bj 1) kj) 1
      let mj1 := if Nat.blt mj1_raw 912 then mj1_raw else 911
      let r1a := Nat.shiftLeft br1 kr1
      let r1b_raw := Nat.sub (Nat.shiftLeft (Nat.add br1 1) kr1) 1
      let r1b := if Nat.blt r1b_raw 29 then r1b_raw else 28
      let r2a := Nat.shiftLeft br2 kr2
      let r2b_raw := Nat.sub (Nat.shiftLeft (Nat.add br2 1) kr2) 1
      let r2b := if Nat.blt r2b_raw 29 then r2b_raw else 28
      let j0 := Nat.sub 1663 mj1
      let j1 := Nat.sub 1663 mj0
      let L_lo := clampM (Nat.mul 2 i0) 0
      let L_hi := clampM (Nat.mul 2 i1) 0
      let R_lo := clampM (Nat.mul 2 j0) 0
      let R_hi := clampM (Nat.mul 2 j1) 0
      let h1 := rowLoFlat r1a
      let q1 := rowQUFlat r1b
      let C1 := Nat.add (Nat.mul 4 i1) 5
      let h2 := rowLoFlat r2a
      let q2 := rowQUFlat r2b
      let C2 := Nat.add (Nat.mul 4 j0) 1
      shortLinkValid L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2 &&
      let lv := shortLinkShift L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2
      let f1 := minFBoxShift ki bi kr1 br1 p
      let f2 := minFBoxShift kj bj kr2 br2 q
      let qv := boxQLb i0 i1 j0 j1 p q k
      Nat.ble 10785647562816 (Nat.add (Nat.add f1 f2) (Nat.add lv qv))
    else false
  | .f4 arg ms, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    Nat.beq ki 0 && Nat.beq kj 0 && Nat.beq kr1 0 && Nat.beq kr2 0 &&
    checkFine4 bi bj br1 br2 arg ms
  | .f16 arg ms, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    Nat.beq ki 0 && Nat.beq kj 0 && Nat.beq kr1 0 && Nat.beq kr2 0 &&
    checkFine16 bi bj br1 br2 arg ms
  | .sI l r, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    Nat.blt 0 ki &&
    l.check (Nat.sub ki 1) (Nat.mul 2 bi) kj bj kr1 br1 kr2 br2 &&
    r.check (Nat.sub ki 1) (Nat.add (Nat.mul 2 bi) 1) kj bj kr1 br1 kr2 br2
  | .sJ l r, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    Nat.blt 0 kj &&
    l.check ki bi (Nat.sub kj 1) (Nat.mul 2 bj) kr1 br1 kr2 br2 &&
    r.check ki bi (Nat.sub kj 1) (Nat.add (Nat.mul 2 bj) 1) kr1 br1 kr2 br2
  | .s1 l r, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    Nat.blt 0 kr1 &&
    l.check ki bi kj bj (Nat.sub kr1 1) (Nat.mul 2 br1) kr2 br2 &&
    r.check ki bi kj bj (Nat.sub kr1 1) (Nat.add (Nat.mul 2 br1) 1) kr2 br2
  | .s2 l r, ki, bi, kj, bj, kr1, br1, kr2, br2 =>
    Nat.blt 0 kr2 &&
    l.check ki bi kj bj kr1 br1 (Nat.sub kr2 1) (Nat.mul 2 br2) &&
    r.check ki bi kj bj kr1 br1 (Nat.sub kr2 1) (Nat.add (Nat.mul 2 br2) 1)

/-! ### Section 4: Master Soundness Proof (`PairsCert.check_sound`) -/

private theorem refute_passes_of_nat {i j : Cell} {p q : Tag}
    (h : ∀ x y : Corner, ∃ f1 f2 lv qv : ℕ,
      ((f1 : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.L i p x ∧
      ((f2 : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.R j q y ∧
      ((lv : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.link i j x y ∧
      (qv : ℝ) / 2 ^ 43 ≤ D.Q i j p q x y ∧
      10785647562816 ≤ f1 + f2 + lv + qv) :
    ¬ Passes D i j := by
  intro hpass
  obtain ⟨x, y, hlt⟩ := hpass p q
  obtain ⟨f1, f2, lv, qv, h1, h2, h3, h4, hsum⟩ := h x y
  have hsum_r : (10785647562816 : ℝ) ≤ (f1 : ℝ) + f2 + lv + qv := by exact_mod_cast hsum
  have hlim : (limitInt : ℝ) / 2 ^ 43 ≤ D.L i p x + D.R j q y + D.link i j x y + D.Q i j p q x y := by
    have hlim_eq : (limitInt : ℝ) = (10785647562816 : ℝ) - 12000000000000 := by unfold limitInt; norm_num
    rw [hlim_eq]
    simp only [Int.cast_natCast] at h1 h2 h3
    linarith
  have hge := limitInt_ge
  linarith

private theorem D_R_eq_leftShiftNat (j : Cell) (hmj : 1663 - j.i.val < 912) (q : Tag) (y : Corner) :
    D.R j q y = ((leftShiftNat (1663 - j.i.val) j.j.val q.val (flipCorner y).val : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 := by
  rw [D_R_eq]
  exact D_L_eq_leftShiftNat (mirrorCell j) hmj q (flipCorner y)

private theorem flipCorner_val_eq (y : Corner) :
    (flipCorner y).val = 2 * (1 - cornerPos y) + cornerH y := by
  fin_cases y <;> decide

private theorem corner_val_eq (x : Corner) :
    x.val = 2 * cornerPos x + cornerH x := by
  fin_cases x <;> decide

private theorem checkFineAB_sound
    {i j : Cell} (hfol : i.follows j) (hsh : D.short i j = true)
    (hi : i.i.val < 912) (hmj : 1663 - j.i.val < 912)
    {p q : Tag} {k a b f1_0 f1_1 f2_0 f2_1 m1 m2 : ℕ}
    (hok : checkFineAB i.i.val j.i.val i.j.val j.j.val p.val q.val k a b
      (clampM (Nat.mul 2 i.i.val) 0) (clampM (Nat.mul 2 j.i.val) 0)
      f1_0 f1_1 f2_0 f2_1 m1 m2 = true)
    (hf10 : f1_0 = leftShiftNat i.i.val i.j.val p.val (2 * a))
    (hf11 : f1_1 = leftShiftNat i.i.val i.j.val p.val (2 * a + 1))
    (hf20 : f2_0 = leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b)))
    (hf21 : f2_1 = leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b) + 1))
    (x y : Corner) (hx : cornerPos x = a) (hy : cornerPos y = b) :
    ∃ f1 f2 lv qv : ℕ,
      ((f1 : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.L i p x ∧
      ((f2 : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.R j q y ∧
      ((lv : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.link i j x y ∧
      (qv : ℝ) / 2 ^ 43 ≤ D.Q i j p q x y ∧
      10785647562816 ≤ f1 + f2 + lv + qv := by
  subst hf10; subst hf11; subst hf20; subst hf21
  unfold checkFineAB at hok; dsimp only at hok
  rw [Bool.and_eq_true, Nat.ble_eq] at hok
  obtain ⟨hval, hsum⟩ := hok
  set f1 := if Nat.ble (leftShiftNat i.i.val i.j.val p.val (2 * a)) (leftShiftNat i.i.val i.j.val p.val (2 * a + 1))
            then leftShiftNat i.i.val i.j.val p.val (2 * a) else leftShiftNat i.i.val i.j.val p.val (2 * a + 1)
  set f2 := if Nat.ble (leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b)))
                       (leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b) + 1))
            then leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b))
            else leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b) + 1)
  set lv := shortLinkShift (clampM (Nat.mul 2 i.i.val) 0) (clampM (Nat.mul 2 i.i.val) 0) m1 m2
              (clampM (Nat.mul 2 j.i.val) 0) (clampM (Nat.mul 2 j.i.val) 0)
              (rowLoFlat i.j.val) (rowQUFlat i.j.val) (Nat.add (Nat.add (Nat.mul 4 i.i.val) (Nat.mul 4 a)) 1)
              (rowLoFlat j.j.val) (rowQUFlat j.j.val) (Nat.add (Nat.add (Nat.mul 4 j.i.val) (Nat.mul 4 b)) 1)
  set qv := exactQLb i.i.val j.i.val p.val q.val (Nat.sub (Nat.add 1 b) a) k
  refine ⟨f1, f2, lv, qv, ?_, ?_, ?_, ?_, by simp only [nat_add_pc] at hsum; omega⟩
  · rw [D_L_eq_leftShiftNat i hi p x]
    have hx_val : x.val = 2 * a ∨ x.val = 2 * a + 1 := by
      have := corner_val_eq x; have hch : cornerH x < 2 := Nat.mod_lt _ (by decide); omega
    have hle : f1 ≤ leftShiftNat i.i.val i.j.val p.val x.val := by
      unfold f1
      by_cases h : leftShiftNat i.i.val i.j.val p.val (2 * a) ≤ leftShiftNat i.i.val i.j.val p.val (2 * a + 1)
      · rw [if_pos (Nat.ble_eq.mpr h)]
        rcases hx_val with h' | h'
        · rw [h']
        · rw [h']; exact h
      · have hb : Nat.ble (leftShiftNat i.i.val i.j.val p.val (2 * a)) (leftShiftNat i.i.val i.j.val p.val (2 * a + 1)) = false := by
          rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb, if_neg Bool.false_ne_true]
        rcases hx_val with h' | h'
        · rw [h']; omega
        · rw [h']
    exact div_le_div_of_nonneg_right (sub_le_sub_right (by exact_mod_cast hle) _) (by positivity)
  · rw [D_R_eq_leftShiftNat j hmj q y]
    have hy_val : (flipCorner y).val = 2 * (1 - b) ∨ (flipCorner y).val = 2 * (1 - b) + 1 := by
      have := flipCorner_val_eq y; have hch : cornerH y < 2 := Nat.mod_lt _ (by decide); omega
    have hle : f2 ≤ leftShiftNat (1663 - j.i.val) j.j.val q.val (flipCorner y).val := by
      unfold f2
      by_cases h : leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b)) ≤
                   leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b) + 1)
      · rw [if_pos (Nat.ble_eq.mpr h)]
        rcases hy_val with h' | h'
        · rw [h']
        · rw [h']; exact h
      · have hb : Nat.ble (leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b)))
                          (leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b) + 1)) = false := by
          rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb, if_neg Bool.false_ne_true]
        rcases hy_val with h' | h'
        · rw [h']; omega
        · rw [h']
    exact div_le_div_of_nonneg_right (sub_le_sub_right (by exact_mod_cast hle) _) (by positivity)
  · subst hx; subst hy
    have hlo1 : rowLoFlat i.j.val ≤ rowH i.j.val (cornerH x) := by
      have hs := (rowSpecFlat_spec i.j.val i.j.isLt).1
      have hv := (rows_valid i.j).lt
      unfold D rowTariff at hv; dsimp only at hv
      have h1 : (rowSpecs i.j).loM = rowLoM i.j.val := by unfold rowLoM rowSpecNat; rw [dif_pos i.j.isLt]
      have h2 : (rowSpecs i.j).hiM = rowHiM i.j.val := by unfold rowHiM rowSpecNat; rw [dif_pos i.j.isLt]
      rw [h1, h2] at hv
      have hnat : rowLoM i.j.val < rowHiM i.j.val := by exact_mod_cast (by linarith : (rowLoM i.j.val : ℝ) < rowHiM i.j.val)
      unfold rowH; split_ifs <;> omega
    have hlo2 : rowLoFlat j.j.val ≤ rowH j.j.val (cornerH y) := by
      have hs := (rowSpecFlat_spec j.j.val j.j.isLt).1
      have hv := (rows_valid j.j).lt
      unfold D rowTariff at hv; dsimp only at hv
      have h1 : (rowSpecs j.j).loM = rowLoM j.j.val := by unfold rowLoM rowSpecNat; rw [dif_pos j.j.isLt]
      have h2 : (rowSpecs j.j).hiM = rowHiM j.j.val := by unfold rowHiM rowSpecNat; rw [dif_pos j.j.isLt]
      rw [h1, h2] at hv
      have hnat : rowLoM j.j.val < rowHiM j.j.val := by exact_mod_cast (by linarith : (rowLoM j.j.val : ℝ) < rowHiM j.j.val)
      unfold rowH; split_ifs <;> omega
    exact cornerShortLinkShift_le i j hfol hsh x y (rowLoFlat i.j.val) (rowLoFlat j.j.val) m1 m2 hlo1 hlo2 hval
  · subst hx; subst hy; exact exactQLb_le i j p q x y k

private theorem checkFine4_sound
    {i j : Cell} (hfol : i.follows j) (hsh : D.short i j = true)
    (hi : i.i.val < 912) (hmj : 1663 - j.i.val < 912) {arg ms : ℕ}
    (hok : checkFine4 i.i.val (1663 - j.i.val) i.j.val j.j.val arg ms = true) :
    ¬ Passes D i j := by
  unfold checkFine4 at hok; dsimp only at hok
  set pv := Nat.mod arg 16
  set qv := Nat.mod (Nat.shiftRight arg 4) 16
  set k := Nat.shiftRight arg 8
  by_cases hpq : (Nat.blt pv 12 && Nat.blt qv 12) = true
  · rw [if_pos hpq] at hok
    rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq] at hpq
    have hj_eq : Nat.sub 1663 (1663 - j.i.val) = j.i.val := by
      have := j.i.isLt; simp only [nat_sub_pc]; omega
    rw [hj_eq] at hok
    simp only [leftShiftWord_eq, Bool.and_eq_true] at hok
    have h00 := hok.1.1.1; have h01 := hok.1.1.2; have h10 := hok.1.2; have h11 := hok.2
    refine refute_passes_of_nat (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) fun x y => ?_
    have ha : cornerPos x = 0 ∨ cornerPos x = 1 := by fin_cases x <;> decide
    have hb : cornerPos y = 0 ∨ cornerPos y = 1 := by fin_cases y <;> decide
    rcases ha with ha0 | ha1 <;> rcases hb with hb0 | hb1
    · exact checkFineAB_sound hfol hsh hi hmj (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) (k := k) (a := 0) (b := 0) h00 (by congr 1) (by congr 1) (by congr 1) (by congr 1) x y ha0 hb0
    · exact checkFineAB_sound hfol hsh hi hmj (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) (k := k) (a := 0) (b := 1) h01 (by congr 1) (by congr 1) (by congr 1) (by congr 1) x y ha0 hb1
    · exact checkFineAB_sound hfol hsh hi hmj (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) (k := k) (a := 1) (b := 0) h10 (by congr 1) (by congr 1) (by congr 1) (by congr 1) x y ha1 hb0
    · exact checkFineAB_sound hfol hsh hi hmj (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) (k := k) (a := 1) (b := 1) h11 (by congr 1) (by congr 1) (by congr 1) (by congr 1) x y ha1 hb1
  · rw [if_neg hpq] at hok; simp at hok

private theorem checkFine16AB_sound
    {i j : Cell} (hfol : i.follows j) (hsh : D.short i j = true)
    (hi : i.i.val < 912) (hmj : 1663 - j.i.val < 912)
    {p q : Tag} {k a b f1_0 f1_1 f2_0 f2_1 ms96 : ℕ}
    (hok : checkFine16AB i.i.val j.i.val i.j.val j.j.val p.val q.val k a b
      (clampM (Nat.mul 2 i.i.val) 0) (clampM (Nat.mul 2 j.i.val) 0)
      f1_0 f1_1 f2_0 f2_1 ms96 = true)
    (hf10 : f1_0 = leftShiftNat i.i.val i.j.val p.val (2 * a))
    (hf11 : f1_1 = leftShiftNat i.i.val i.j.val p.val (2 * a + 1))
    (hf20 : f2_0 = leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b)))
    (hf21 : f2_1 = leftShiftNat (1663 - j.i.val) j.j.val q.val (2 * (1 - b) + 1))
    (x y : Corner) (hx : cornerPos x = a) (hy : cornerPos y = b) :
    ∃ f1 f2 lv qv : ℕ,
      ((f1 : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.L i p x ∧
      ((f2 : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.R j q y ∧
      ((lv : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.link i j x y ∧
      (qv : ℝ) / 2 ^ 43 ≤ D.Q i j p q x y ∧
      10785647562816 ≤ f1 + f2 + lv + qv := by
  subst hf10; subst hf11; subst hf20; subst hf21
  unfold checkFine16AB at hok; dsimp only at hok
  simp only [Bool.and_eq_true] at hok
  have hs1 := (rowSpecFlat_spec i.j.val i.j.isLt).1
  have hs2 := (rowSpecFlat_spec j.j.val j.j.isLt).1
  have h1_0 : rowLoFlat i.j.val = rowH i.j.val 0 := by unfold rowH; rw [if_pos (by decide)]; exact hs1.1
  have h1_1 : rowHiFlat i.j.val = rowH i.j.val 1 := by unfold rowH; rw [if_neg (by decide)]; exact hs1.2.1
  have h2_0 : rowLoFlat j.j.val = rowH j.j.val 0 := by unfold rowH; rw [if_pos (by decide)]; exact hs2.1
  have h2_1 : rowHiFlat j.j.val = rowH j.j.val 1 := by unfold rowH; rw [if_neg (by decide)]; exact hs2.2.1
  have hOne : ∀ {h1 h2 f1 f2 m1 m2},
      h1 = rowH i.j.val (cornerH x) → h2 = rowH j.j.val (cornerH y) →
      f1 = leftShiftNat i.i.val i.j.val p.val x.val →
      f2 = leftShiftNat (1663 - j.i.val) j.j.val q.val (flipCorner y).val →
      checkFineOne (clampM (Nat.mul 2 i.i.val) 0) (clampM (Nat.mul 2 j.i.val) 0)
        h1 (rowQUFlat i.j.val) (Nat.add (Nat.add (Nat.mul 4 i.i.val) (Nat.mul 4 a)) 1)
        h2 (rowQUFlat j.j.val) (Nat.add (Nat.add (Nat.mul 4 j.i.val) (Nat.mul 4 b)) 1)
        f1 f2 (exactQLb i.i.val j.i.val p.val q.val (Nat.sub (Nat.add 1 b) a) k) m1 m2 = true →
      ∃ f1' f2' lv qv : ℕ,
        ((f1' : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.L i p x ∧
        ((f2' : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.R j q y ∧
        ((lv : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤ D.link i j x y ∧
        (qv : ℝ) / 2 ^ 43 ≤ D.Q i j p q x y ∧
        10785647562816 ≤ f1' + f2' + lv + qv := by
    intro h1 h2 f1 f2 m1 m2 eh1 eh2 ef1 ef2 hc
    unfold checkFineOne at hc; dsimp only at hc
    rw [Bool.and_eq_true, Nat.ble_eq] at hc
    set lv := shortLinkShift (clampM (Nat.mul 2 i.i.val) 0) (clampM (Nat.mul 2 i.i.val) 0) m1 m2
                (clampM (Nat.mul 2 j.i.val) 0) (clampM (Nat.mul 2 j.i.val) 0)
                h1 (rowQUFlat i.j.val) (Nat.add (Nat.add (Nat.mul 4 i.i.val) (Nat.mul 4 a)) 1)
                h2 (rowQUFlat j.j.val) (Nat.add (Nat.add (Nat.mul 4 j.i.val) (Nat.mul 4 b)) 1)
    set qv := exactQLb i.i.val j.i.val p.val q.val (Nat.sub (Nat.add 1 b) a) k
    refine ⟨f1, f2, lv, qv, ?_, ?_, ?_, ?_, by have h2 := hc.2; simp only [nat_add_pc] at h2 ⊢; omega⟩
    · rw [ef1, D_L_eq_leftShiftNat i hi p x]
    · rw [ef2, D_R_eq_leftShiftNat j hmj q y]
    · subst hx; subst hy
      exact cornerShortLinkShift_le i j hfol hsh x y h1 h2 m1 m2 (le_of_eq eh1) (le_of_eq eh2) hc.1
    · subst hx; subst hy; exact exactQLb_le i j p q x y k
  have hcx : cornerH x = 0 ∨ cornerH x = 1 := by fin_cases x <;> decide
  have hcy : cornerH y = 0 ∨ cornerH y = 1 := by fin_cases y <;> decide
  have hx_eq := corner_val_eq x
  have hy_eq := flipCorner_val_eq y
  rcases hcx with hx0 | hx1 <;> rcases hcy with hy0 | hy1
  · exact hOne (by rw [hx0]; exact h1_0) (by rw [hy0]; exact h2_0)
      (by rw [hx_eq, hx, hx0]; rfl) (by rw [hy_eq, hy, hy0]; rfl) hok.1.1.1
  · exact hOne (by rw [hx0]; exact h1_0) (by rw [hy1]; exact h2_1)
      (by rw [hx_eq, hx, hx0]; rfl) (by rw [hy_eq, hy, hy1]) hok.1.1.2
  · exact hOne (by rw [hx1]; exact h1_1) (by rw [hy0]; exact h2_0)
      (by rw [hx_eq, hx, hx1]) (by rw [hy_eq, hy, hy0]; rfl) hok.1.2
  · exact hOne (by rw [hx1]; exact h1_1) (by rw [hy1]; exact h2_1)
      (by rw [hx_eq, hx, hx1]) (by rw [hy_eq, hy, hy1]) hok.2

private theorem checkFine16_sound
    {i j : Cell} (hfol : i.follows j) (hsh : D.short i j = true)
    (hi : i.i.val < 912) (hmj : 1663 - j.i.val < 912) {arg ms : ℕ}
    (hok : checkFine16 i.i.val (1663 - j.i.val) i.j.val j.j.val arg ms = true) :
    ¬ Passes D i j := by
  unfold checkFine16 at hok; dsimp only at hok
  set pv := Nat.mod arg 16
  set qv := Nat.mod (Nat.shiftRight arg 4) 16
  set k := Nat.shiftRight arg 8
  by_cases hpq : (Nat.blt pv 12 && Nat.blt qv 12) = true
  · rw [if_pos hpq] at hok
    rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq] at hpq
    have hj_eq : Nat.sub 1663 (1663 - j.i.val) = j.i.val := by
      have := j.i.isLt; simp only [nat_sub_pc]; omega
    rw [hj_eq] at hok
    simp only [leftShiftWord_eq, Bool.and_eq_true] at hok
    have h00 := hok.1.1.1; have h01 := hok.1.1.2; have h10 := hok.1.2; have h11 := hok.2
    refine refute_passes_of_nat (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) fun x y => ?_
    have ha : cornerPos x = 0 ∨ cornerPos x = 1 := by fin_cases x <;> decide
    have hb : cornerPos y = 0 ∨ cornerPos y = 1 := by fin_cases y <;> decide
    rcases ha with ha0 | ha1 <;> rcases hb with hb0 | hb1
    · exact checkFine16AB_sound hfol hsh hi hmj (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) (k := k) (a := 0) (b := 0) h00 (by congr 1) (by congr 1) (by congr 1) (by congr 1) x y ha0 hb0
    · exact checkFine16AB_sound hfol hsh hi hmj (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) (k := k) (a := 0) (b := 1) h01 (by congr 1) (by congr 1) (by congr 1) (by congr 1) x y ha0 hb1
    · exact checkFine16AB_sound hfol hsh hi hmj (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) (k := k) (a := 1) (b := 0) h10 (by congr 1) (by congr 1) (by congr 1) (by congr 1) x y ha1 hb0
    · exact checkFine16AB_sound hfol hsh hi hmj (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) (k := k) (a := 1) (b := 1) h11 (by congr 1) (by congr 1) (by congr 1) (by congr 1) x y ha1 hb1
  · rw [if_neg hpq] at hok; simp at hok

/-- Master structural soundness theorem for `PairsCert.check`! -/
theorem PairsCert.check_sound :
    (c : PairsCert) → (ki bi kj bj kr1 br1 kr2 br2 : ℕ) →
      c.check ki bi kj bj kr1 br1 kr2 br2 = true →
      ∀ (i j : Cell),
        i.follows j → D.short i j = true →
        i.i.val < 912 → 1663 - j.i.val < 912 → i.i.val ≤ 1663 - j.i.val →
        bi * 2 ^ ki ≤ i.i.val → i.i.val < (bi + 1) * 2 ^ ki →
        bj * 2 ^ kj ≤ 1663 - j.i.val → 1663 - j.i.val < (bj + 1) * 2 ^ kj →
        br1 * 2 ^ kr1 ≤ i.j.val → i.j.val < (br1 + 1) * 2 ^ kr1 →
        br2 * 2 ^ kr2 ≤ j.j.val → j.j.val < (br2 + 1) * 2 ^ kr2 →
        Passes D i j → RetainedPair D i j
  | .emp, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j hfol hsh hi912 hmj912 hsym hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 _
    exfalso
    simp only [PairsCert.check, checkEmptyBox] at hok
    rw [shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc,
        shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc] at hok
    set i0 := bi * 2 ^ ki
    set i1 := if Nat.blt (Nat.sub ((bi + 1) * 2 ^ ki) 1) 912 then Nat.sub ((bi + 1) * 2 ^ ki) 1 else 911
    set mj0 := bj * 2 ^ kj
    set mj1 := if Nat.blt (Nat.sub ((bj + 1) * 2 ^ kj) 1) 912 then Nat.sub ((bj + 1) * 2 ^ kj) 1 else 911
    set r1a := br1 * 2 ^ kr1
    set r2a := br2 * 2 ^ kr2
    have hi_le : i.i.val ≤ i1 := by
      unfold i1; simp only [nat_sub_pc]; split_ifs with h
      · omega
      · omega
    have hmj_le : 1663 - j.i.val ≤ mj1 := by
      unfold mj1; simp only [nat_sub_pc]; split_ifs with h
      · omega
      · omega
    have hmj1_le : mj1 ≤ 911 := by
      unfold mj1; simp only [nat_sub_pc]; split_ifs with h
      · have := Nat.blt_eq.mp h; omega
      · exact le_rfl
    have hjlt := j.i.isLt
    have hfol_v : i.i.val + 122 ≤ j.i.val := hfol
    have hsh_v := (D_short_iff i j).mp hsh
    have hr1_eq := (rowSpecFlat_spec i.j.val i.j.isLt).1.2.2.2.1
    have hr2_eq := (rowSpecFlat_spec j.j.val j.j.isLt).1.2.2.2.1
    have hr1_m := (rowSpecFlat_mono hr10 i.j.isLt).2.2.2.1
    have hr2_m := (rowSpecFlat_mono hr20 j.j.isLt).2.2.2.1
    have hr1_lt := i.j.isLt; have hr2_lt := j.j.isLt
    simp only [Bool.or_eq_true, Nat.ble_eq, Nat.blt_eq, nat_add_pc, nat_mul_pc, nat_sub_pc] at hok
    rcases hok with ((((h | h) | h) | h) | h) | (h | h)
    · omega
    · omega
    · omega
    · omega
    · omega
    · omega
    · split_ifs at h with h122
      · have : 1663 - mj1 - i1 ≤ j.i.val - i.i.val := by omega
        omega
      · omega
  | .ret, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j _ _ hi912 hmj912 _ hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 _
    simp only [PairsCert.check] at hok
    rw [shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc,
        shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc] at hok
    set i1 := if Nat.blt (Nat.sub ((bi + 1) * 2 ^ ki) 1) 912 then Nat.sub ((bi + 1) * 2 ^ ki) 1 else 911
    set mj1 := if Nat.blt (Nat.sub ((bj + 1) * 2 ^ kj) 1) 912 then Nat.sub ((bj + 1) * 2 ^ kj) 1 else 911
    set r1b := if Nat.blt (Nat.sub ((br1 + 1) * 2 ^ kr1) 1) 29 then Nat.sub ((br1 + 1) * 2 ^ kr1) 1 else 28
    set r2b := if Nat.blt (Nat.sub ((br2 + 1) * 2 ^ kr2) 1) 29 then Nat.sub ((br2 + 1) * 2 ^ kr2) 1 else 28
    have hi_le : i.i.val ≤ i1 := by unfold i1; simp only [nat_sub_pc]; split_ifs <;> omega
    have hmj_le : 1663 - j.i.val ≤ mj1 := by unfold mj1; simp only [nat_sub_pc]; split_ifs <;> omega
    have hmj1_le : mj1 ≤ 1663 := by
      unfold mj1; simp only [nat_sub_pc]; split_ifs with h
      · have := Nat.blt_eq.mp h; omega
      · omega
    have hr1_le : i.j.val ≤ r1b := by unfold r1b; simp only [nat_sub_pc]; split_ifs <;> have := i.j.isLt <;> omega
    have hr2_le : j.j.val ≤ r2b := by unfold r2b; simp only [nat_sub_pc]; split_ifs <;> have := j.j.isLt <;> omega
    exact checkRetainedBox_sound hok i j hi0 hi_le hmj0 hmj_le hmj1_le hr10 hr1_le hr20 hr2_le
  | .noq arg, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j hfol hsh hi912 hmj912 _ hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
    exfalso
    simp only [PairsCert.check] at hok
    set pv := Nat.mod arg 16
    set qv := Nat.mod (Nat.shiftRight arg 4) 16
    set m1 := Nat.mod (Nat.shiftRight arg 8) 4096
    set m2 := Nat.shiftRight arg 20
    by_cases hpq : (Nat.blt pv 12 && Nat.blt qv 12) = true
    · rw [if_pos hpq] at hok
      rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq] at hpq
      rw [Bool.and_eq_true, Nat.ble_eq] at hok
      rw [shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc,
          shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc] at hok
      set i0 := bi * 2 ^ ki
      set i1 := if Nat.blt (Nat.sub ((bi + 1) * 2 ^ ki) 1) 912 then Nat.sub ((bi + 1) * 2 ^ ki) 1 else 911
      set mj0 := bj * 2 ^ kj
      set mj1 := if Nat.blt (Nat.sub ((bj + 1) * 2 ^ kj) 1) 912 then Nat.sub ((bj + 1) * 2 ^ kj) 1 else 911
      set r1a := br1 * 2 ^ kr1
      set r1b := if Nat.blt (Nat.sub ((br1 + 1) * 2 ^ kr1) 1) 29 then Nat.sub ((br1 + 1) * 2 ^ kr1) 1 else 28
      set r2a := br2 * 2 ^ kr2
      set r2b := if Nat.blt (Nat.sub ((br2 + 1) * 2 ^ kr2) 1) 29 then Nat.sub ((br2 + 1) * 2 ^ kr2) 1 else 28
      have hi_le : i.i.val ≤ i1 := by unfold i1; simp only [nat_sub_pc]; split_ifs <;> omega
      have hmj_le : 1663 - j.i.val ≤ mj1 := by unfold mj1; simp only [nat_sub_pc]; split_ifs <;> omega
      have hmj1_le : mj1 ≤ 911 := by
        unfold mj1; simp only [nat_sub_pc]; split_ifs with h
        · have := Nat.blt_eq.mp h; omega
        · exact le_rfl
      have hj_lo : Nat.sub 1663 mj1 ≤ j.i.val := by have := j.i.isLt; simp only [nat_sub_pc]; omega
      have hj_hi : j.i.val ≤ Nat.sub 1663 mj0 := by have := j.i.isLt; simp only [nat_sub_pc]; omega
      have hr1_le : i.j.val ≤ r1b := by unfold r1b; simp only [nat_sub_pc]; split_ifs <;> have := i.j.isLt <;> omega
      have hr2_le : j.j.val ≤ r2b := by unfold r2b; simp only [nat_sub_pc]; split_ifs <;> have := j.j.isLt <;> omega
      have hr1b_lt : r1b < 29 := by
        unfold r1b; simp only [nat_sub_pc]; split_ifs with h
        · exact Nat.blt_eq.mp h
        · omega
      have hr2b_lt : r2b < 29 := by
        unfold r2b; simp only [nat_sub_pc]; split_ifs with h
        · exact Nat.blt_eq.mp h
        · omega
      have hnot := refute_passes_of_nat (i := i) (j := j) (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) fun x y => by
        refine ⟨minFBoxShift ki bi kr1 br1 pv, minFBoxShift kj bj kr2 br2 qv,
          shortLinkShift (clampM (Nat.mul 2 i0) 0) (clampM (Nat.mul 2 i1) 0) m1 m2
            (clampM (Nat.mul 2 (Nat.sub 1663 mj1)) 0) (clampM (Nat.mul 2 (Nat.sub 1663 mj0)) 0)
            (rowLoFlat r1a) (rowQUFlat r1b) (Nat.add (Nat.mul 4 i1) 5)
            (rowLoFlat r2a) (rowQUFlat r2b) (Nat.add (Nat.mul 4 (Nat.sub 1663 mj1)) 1),
          0, ?_, ?_, ?_, ?_, by have h2 := hok.2; simp only [nat_add_pc] at h2 ⊢; omega⟩
        · rw [D_L_eq_leftShiftNat i hi912 ⟨pv, hpq.1⟩ x]
          have hle := minFBoxShift_le ki bi kr1 br1 i.i.val i.j.val pv x.val hi0 hi1 hi912 hr10 hr11 i.j.isLt hpq.1 x.isLt
          exact div_le_div_of_nonneg_right (sub_le_sub_right (by exact_mod_cast hle) _) (by positivity)
        · rw [D_R_eq_leftShiftNat j hmj912 ⟨qv, hpq.2⟩ y]
          have hle := minFBoxShift_le kj bj kr2 br2 (1663 - j.i.val) j.j.val qv (flipCorner y).val
            hmj0 hmj1 hmj912 hr20 hr21 j.j.isLt hpq.2 (flipCorner y).isLt
          exact div_le_div_of_nonneg_right (sub_le_sub_right (by exact_mod_cast hle) _) (by positivity)
        · exact boxShortLinkShift_le i0 i1 (Nat.sub 1663 mj1) (Nat.sub 1663 mj0) r1a r1b r2a r2b m1 m2
            hr1b_lt hr2b_lt hok.1 i j hfol hsh hi0 hi_le hj_lo hj_hi hr10 hr1_le hr20 hr2_le x y
        · simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j _ _ x y
      exact hnot hpass
    · rw [if_neg hpq] at hok; simp at hok
  | .q arg, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j hfol hsh hi912 hmj912 _ hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
    exfalso
    simp only [PairsCert.check] at hok
    set pv := Nat.mod arg 16
    set qv := Nat.mod (Nat.shiftRight arg 4) 16
    set k := Nat.mod (Nat.shiftRight arg 8) 64
    set m1 := Nat.mod (Nat.shiftRight arg 14) 4096
    set m2 := Nat.shiftRight arg 26
    by_cases hpq : (Nat.blt pv 12 && Nat.blt qv 12) = true
    · rw [if_pos hpq] at hok
      rw [Bool.and_eq_true, Nat.blt_eq, Nat.blt_eq] at hpq
      rw [Bool.and_eq_true, Nat.ble_eq] at hok
      rw [shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc,
          shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc, shiftLeft_eq_mul_pow_pc] at hok
      set i0 := bi * 2 ^ ki
      set i1 := if Nat.blt (Nat.sub ((bi + 1) * 2 ^ ki) 1) 912 then Nat.sub ((bi + 1) * 2 ^ ki) 1 else 911
      set mj0 := bj * 2 ^ kj
      set mj1 := if Nat.blt (Nat.sub ((bj + 1) * 2 ^ kj) 1) 912 then Nat.sub ((bj + 1) * 2 ^ kj) 1 else 911
      set r1a := br1 * 2 ^ kr1
      set r1b := if Nat.blt (Nat.sub ((br1 + 1) * 2 ^ kr1) 1) 29 then Nat.sub ((br1 + 1) * 2 ^ kr1) 1 else 28
      set r2a := br2 * 2 ^ kr2
      set r2b := if Nat.blt (Nat.sub ((br2 + 1) * 2 ^ kr2) 1) 29 then Nat.sub ((br2 + 1) * 2 ^ kr2) 1 else 28
      have hi_le : i.i.val ≤ i1 := by unfold i1; simp only [nat_sub_pc]; split_ifs <;> omega
      have hmj_le : 1663 - j.i.val ≤ mj1 := by unfold mj1; simp only [nat_sub_pc]; split_ifs <;> omega
      have hmj1_le : mj1 ≤ 911 := by
        unfold mj1; simp only [nat_sub_pc]; split_ifs with h
        · have := Nat.blt_eq.mp h; omega
        · exact le_rfl
      have hj_lo : Nat.sub 1663 mj1 ≤ j.i.val := by have := j.i.isLt; simp only [nat_sub_pc]; omega
      have hj_hi : j.i.val ≤ Nat.sub 1663 mj0 := by have := j.i.isLt; simp only [nat_sub_pc]; omega
      have hr1_le : i.j.val ≤ r1b := by unfold r1b; simp only [nat_sub_pc]; split_ifs <;> have := i.j.isLt <;> omega
      have hr2_le : j.j.val ≤ r2b := by unfold r2b; simp only [nat_sub_pc]; split_ifs <;> have := j.j.isLt <;> omega
      have hr1b_lt : r1b < 29 := by
        unfold r1b; simp only [nat_sub_pc]; split_ifs with h
        · exact Nat.blt_eq.mp h
        · omega
      have hr2b_lt : r2b < 29 := by
        unfold r2b; simp only [nat_sub_pc]; split_ifs with h
        · exact Nat.blt_eq.mp h
        · omega
      have hnot := refute_passes_of_nat (i := i) (j := j) (p := ⟨pv, hpq.1⟩) (q := ⟨qv, hpq.2⟩) fun x y => by
        refine ⟨minFBoxShift ki bi kr1 br1 pv, minFBoxShift kj bj kr2 br2 qv,
          shortLinkShift (clampM (Nat.mul 2 i0) 0) (clampM (Nat.mul 2 i1) 0) m1 m2
            (clampM (Nat.mul 2 (Nat.sub 1663 mj1)) 0) (clampM (Nat.mul 2 (Nat.sub 1663 mj0)) 0)
            (rowLoFlat r1a) (rowQUFlat r1b) (Nat.add (Nat.mul 4 i1) 5)
            (rowLoFlat r2a) (rowQUFlat r2b) (Nat.add (Nat.mul 4 (Nat.sub 1663 mj1)) 1),
          boxQLb i0 i1 (Nat.sub 1663 mj1) (Nat.sub 1663 mj0) pv qv k,
          ?_, ?_, ?_, ?_, by have h2 := hok.2; simp only [nat_add_pc] at h2 ⊢; omega⟩
        · rw [D_L_eq_leftShiftNat i hi912 ⟨pv, hpq.1⟩ x]
          have hle := minFBoxShift_le ki bi kr1 br1 i.i.val i.j.val pv x.val hi0 hi1 hi912 hr10 hr11 i.j.isLt hpq.1 x.isLt
          exact div_le_div_of_nonneg_right (sub_le_sub_right (by exact_mod_cast hle) _) (by positivity)
        · rw [D_R_eq_leftShiftNat j hmj912 ⟨qv, hpq.2⟩ y]
          have hle := minFBoxShift_le kj bj kr2 br2 (1663 - j.i.val) j.j.val qv (flipCorner y).val
            hmj0 hmj1 hmj912 hr20 hr21 j.j.isLt hpq.2 (flipCorner y).isLt
          exact div_le_div_of_nonneg_right (sub_le_sub_right (by exact_mod_cast hle) _) (by positivity)
        · exact boxShortLinkShift_le i0 i1 (Nat.sub 1663 mj1) (Nat.sub 1663 mj0) r1a r1b r2a r2b m1 m2
            hr1b_lt hr2b_lt hok.1 i j hfol hsh hi0 hi_le hj_lo hj_hi hr10 hr1_le hr20 hr2_le x y
        · exact boxQLb_le i0 i1 (Nat.sub 1663 mj1) (Nat.sub 1663 mj0) k i j hfol hi0 hi_le hj_lo hj_hi ⟨pv, hpq.1⟩ ⟨qv, hpq.2⟩ x y
      exact hnot hpass
    · rw [if_neg hpq] at hok; simp at hok
  | .f4 arg ms, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j hfol hsh hi912 hmj912 _ hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
    exfalso
    simp only [PairsCert.check, Bool.and_eq_true, Nat.beq_eq] at hok
    obtain ⟨⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩, hf4⟩ := hok
    have e1 : bi = i.i.val := by omega
    have e2 : bj = 1663 - j.i.val := by omega
    have e3 : br1 = i.j.val := by omega
    have e4 : br2 = j.j.val := by omega
    rw [e1, e2, e3, e4] at hf4
    exact checkFine4_sound hfol hsh hi912 hmj912 hf4 hpass
  | .f16 arg ms, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j hfol hsh hi912 hmj912 _ hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
    exfalso
    simp only [PairsCert.check, Bool.and_eq_true, Nat.beq_eq] at hok
    obtain ⟨⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩, hf16⟩ := hok
    have e1 : bi = i.i.val := by omega
    have e2 : bj = 1663 - j.i.val := by omega
    have e3 : br1 = i.j.val := by omega
    have e4 : br2 = j.j.val := by omega
    rw [e1, e2, e3, e4] at hf16
    exact checkFine16_sound hfol hsh hi912 hmj912 hf16 hpass
  | .sI l r, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j hfol hsh hi912 hmj912 hsym hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
    simp only [PairsCert.check, Bool.and_eq_true, Nat.blt_eq, nat_sub_pc, nat_mul_pc, nat_add_pc] at hok
    have hpow : 2 ^ ki = 2 * 2 ^ (ki - 1) := by
      have : ki = (ki - 1) + 1 := by omega
      rw [this, Nat.pow_succ]; exact Nat.mul_comm _ 2
    by_cases hside : i.i.val < (2 * bi + 1) * 2 ^ (ki - 1)
    · have hlo : 2 * bi * 2 ^ (ki - 1) ≤ i.i.val := by
        have : 2 * bi * 2 ^ (ki - 1) = bi * (2 * 2 ^ (ki - 1)) := by ring
        rw [hpow] at hi0; omega
      exact l.check_sound (ki - 1) (2 * bi) kj bj kr1 br1 kr2 br2 hok.1.2 i j hfol hsh hi912 hmj912 hsym
        hlo hside hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
    · have hhi : i.i.val < (2 * bi + 1 + 1) * 2 ^ (ki - 1) := by
        have : (2 * bi + 1 + 1) * 2 ^ (ki - 1) = (bi + 1) * (2 * 2 ^ (ki - 1)) := by ring
        rw [hpow] at hi1; omega
      exact r.check_sound (ki - 1) (2 * bi + 1) kj bj kr1 br1 kr2 br2 hok.2 i j hfol hsh hi912 hmj912 hsym
        (by omega) hhi hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
  | .sJ l r, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j hfol hsh hi912 hmj912 hsym hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
    simp only [PairsCert.check, Bool.and_eq_true, Nat.blt_eq, nat_sub_pc, nat_mul_pc, nat_add_pc] at hok
    have hpow : 2 ^ kj = 2 * 2 ^ (kj - 1) := by
      have : kj = (kj - 1) + 1 := by omega
      rw [this, Nat.pow_succ]; exact Nat.mul_comm _ 2
    by_cases hside : 1663 - j.i.val < (2 * bj + 1) * 2 ^ (kj - 1)
    · have hlo : 2 * bj * 2 ^ (kj - 1) ≤ 1663 - j.i.val := by
        have : 2 * bj * 2 ^ (kj - 1) = bj * (2 * 2 ^ (kj - 1)) := by ring
        rw [hpow] at hmj0; omega
      exact l.check_sound ki bi (kj - 1) (2 * bj) kr1 br1 kr2 br2 hok.1.2 i j hfol hsh hi912 hmj912 hsym
        hi0 hi1 hlo hside hr10 hr11 hr20 hr21 hpass
    · have hhi : 1663 - j.i.val < (2 * bj + 1 + 1) * 2 ^ (kj - 1) := by
        have : (2 * bj + 1 + 1) * 2 ^ (kj - 1) = (bj + 1) * (2 * 2 ^ (kj - 1)) := by ring
        rw [hpow] at hmj1; omega
      exact r.check_sound ki bi (kj - 1) (2 * bj + 1) kr1 br1 kr2 br2 hok.2 i j hfol hsh hi912 hmj912 hsym
        hi0 hi1 (by omega) hhi hr10 hr11 hr20 hr21 hpass
  | .s1 l r, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j hfol hsh hi912 hmj912 hsym hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
    simp only [PairsCert.check, Bool.and_eq_true, Nat.blt_eq, nat_sub_pc, nat_mul_pc, nat_add_pc] at hok
    have hpow : 2 ^ kr1 = 2 * 2 ^ (kr1 - 1) := by
      have : kr1 = (kr1 - 1) + 1 := by omega
      rw [this, Nat.pow_succ]; exact Nat.mul_comm _ 2
    by_cases hside : i.j.val < (2 * br1 + 1) * 2 ^ (kr1 - 1)
    · have hlo : 2 * br1 * 2 ^ (kr1 - 1) ≤ i.j.val := by
        have : 2 * br1 * 2 ^ (kr1 - 1) = br1 * (2 * 2 ^ (kr1 - 1)) := by ring
        rw [hpow] at hr10; omega
      exact l.check_sound ki bi kj bj (kr1 - 1) (2 * br1) kr2 br2 hok.1.2 i j hfol hsh hi912 hmj912 hsym
        hi0 hi1 hmj0 hmj1 hlo hside hr20 hr21 hpass
    · have hhi : i.j.val < (2 * br1 + 1 + 1) * 2 ^ (kr1 - 1) := by
        have : (2 * br1 + 1 + 1) * 2 ^ (kr1 - 1) = (br1 + 1) * (2 * 2 ^ (kr1 - 1)) := by ring
        rw [hpow] at hr11; omega
      exact r.check_sound ki bi kj bj (kr1 - 1) (2 * br1 + 1) kr2 br2 hok.2 i j hfol hsh hi912 hmj912 hsym
        hi0 hi1 hmj0 hmj1 (by omega) hhi hr20 hr21 hpass
  | .s2 l r, ki, bi, kj, bj, kr1, br1, kr2, br2, hok => by
    intro i j hfol hsh hi912 hmj912 hsym hi0 hi1 hmj0 hmj1 hr10 hr11 hr20 hr21 hpass
    simp only [PairsCert.check, Bool.and_eq_true, Nat.blt_eq, nat_sub_pc, nat_mul_pc, nat_add_pc] at hok
    have hpow : 2 ^ kr2 = 2 * 2 ^ (kr2 - 1) := by
      have : kr2 = (kr2 - 1) + 1 := by omega
      rw [this, Nat.pow_succ]; exact Nat.mul_comm _ 2
    by_cases hside : j.j.val < (2 * br2 + 1) * 2 ^ (kr2 - 1)
    · have hlo : 2 * br2 * 2 ^ (kr2 - 1) ≤ j.j.val := by
        have : 2 * br2 * 2 ^ (kr2 - 1) = br2 * (2 * 2 ^ (kr2 - 1)) := by ring
        rw [hpow] at hr20; omega
      exact l.check_sound ki bi kj bj kr1 br1 (kr2 - 1) (2 * br2) hok.1.2 i j hfol hsh hi912 hmj912 hsym
        hi0 hi1 hmj0 hmj1 hr10 hr11 hlo hside hpass
    · have hhi : j.j.val < (2 * br2 + 1 + 1) * 2 ^ (kr2 - 1) := by
        have : (2 * br2 + 1 + 1) * 2 ^ (kr2 - 1) = (br2 + 1) * (2 * 2 ^ (kr2 - 1)) := by ring
        rw [hpow] at hr21; omega
      exact r.check_sound ki bi kj bj kr1 br1 (kr2 - 1) (2 * br2 + 1) hok.2 i j hfol hsh hi912 hmj912 hsym
        hi0 hi1 hmj0 hmj1 hr10 hr11 (by omega) hhi hpass

end Witsenhausen.Anchor.Discharge.CenterTable
