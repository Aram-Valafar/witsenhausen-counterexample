import Discharge.CenterTable.StartEndCore
import Discharge.CenterTable.Moments

/-! O(1)-per-cell `endL` and `start` checkers powered by `outRayShiftFast` with
shared `momentTree` / `dpTree` / `rateTree` word reads. -/

open Set
open scoped Classical
open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid
open Witsenhausen.Anchor.Mesh
open Witsenhausen.Anchor.Tariff

namespace Witsenhausen.Anchor.Discharge.CenterTable

/-! ### Section 1: Word-shared `outRay` & `dp` helpers (definitionally equal to originals!) -/

def sumSqWords (wL wR C : ℕ) : ℕ :=
  let d0 := Nat.sub (Nat.mod wR 1073741824) (Nat.mod wL 1073741824)
  let d1 := Nat.sub (Nat.mod (Nat.shiftRight wR 30) 2199023255552)
                    (Nat.mod (Nat.shiftRight wL 30) 2199023255552)
  let d2 := Nat.sub (Nat.shiftRight wR 71) (Nat.shiftRight wL 71)
  Nat.sub (Nat.add (Nat.mul 4 d2) (Nat.mul (Nat.mul C C) d0)) (Nat.mul (Nat.mul 4 C) d1)

theorem sumSqWords_eq (L R C : ℕ) :
    (if Nat.ble R L then 0 else sumSqWords (momWord L) (momWord R) C) = sumSq L R C := rfl

def outRayWordFast (i a r hl : ℕ) : ℕ :=
  let twoI := Nat.mul 2 i
  let sp := rowSpecNat r
  let h := if Nat.beq hl 0 then sp.loM else sp.hiM
  let qU := sp.qU
  let rad := Nat.sub sp.reach128 4
  let bpw := rayBpWord r a hl
  let s1 := Nat.mod bpw 1024
  let s2 := Nat.mod (Nat.shiftRight bpw 10) 1024
  let s3 := Nat.mod (Nat.shiftRight bpw 20) 1024
  let L0 := clampM twoI 0
  let L1 := clampM twoI s1
  let L2 := clampM twoI s2
  let L3 := clampM twoI s3
  let w0 := momWord L0
  let w1 := momWord L1
  let w2 := momWord L2
  let w3 := momWord L3
  let P := Nat.add (Nat.add (Nat.mul 4 i) (Nat.mul 4 a)) 1
  let Q := Nat.add P rad
  let u0_0 := Nat.mod w0 1073741824
  let u0_1 := Nat.mod w1 1073741824
  let u0_2 := Nat.mod w2 1073741824
  let d0_1 := Nat.sub u0_1 u0_0
  let d0_2 := Nat.sub u0_2 u0_1
  let sq1 := if Nat.ble L1 L0 then 0 else sumSqWords w0 w1 P
  let sq3 := if Nat.ble L3 L2 then 0 else sumSqWords w2 w3 Q
  let neg := Nat.mul (Nat.mul (Nat.sub 305 h) 16384000) d0_1
  let pos := Nat.add 4000000000000000000
    (Nat.add (Nat.mul qU sq1)
      (Nat.add (Nat.mul 2867200000 d0_2)
               (Nat.mul 40000 sq3)))
  Nat.div (Nat.sub pos neg) 1000000

theorem outRayWordFast_eq (i a r hl : ℕ) :
    outRayWordFast i a r hl = outRayShiftFast i a r hl := rfl

def dpShiftFromWord (word rmod4 p x : ℕ) : ℕ :=
  let v := Nat.mod (Nat.shiftRight word
    (Nat.mul (Nat.add (Nat.mul (Nat.add (Nat.mul rmod4 12) p) 4) x) 27)) 134217728
  Nat.add (Nat.mul v 32768) 723200000000

theorem dpShiftFromWord_eq (idx r p x : ℕ) :
    dpShiftFromWord (dpTree.get 4096 (Nat.add (Nat.mul idx 8) (Nat.div r 4))) (Nat.mod r 4) p x =
      dpShiftNat idx r p x := rfl

/-! ### Section 2: O(1) word-shared `endL` + `closedIR` range checker -/

def checkEndLCellLow (i r bpW clW lbase : ℕ) : Bool :=
  let bp := Nat.mod (Nat.shiftRight bpW (Nat.mul r 4)) 16
  let cl := Nat.mod (Nat.shiftRight clW (Nat.mul r 42)) 4398046511104
  let clNeed := Nat.add cl 5800976744448
  Nat.blt bp 12 &&
  Nat.ble 984670818368 cl &&
  Nat.ble clNeed (Nat.add lbase (outRayWordFast i 0 r 0)) &&
  Nat.ble clNeed (Nat.add lbase (outRayWordFast i 0 r 1)) &&
  Nat.ble clNeed (Nat.add lbase (outRayWordFast i 1 r 0)) &&
  Nat.ble clNeed (Nat.add lbase (outRayWordFast i 1 r 1))

def checkEndLCellHi (i r bpW clW dpWord rm : ℕ) : Bool :=
  let bp := Nat.mod (Nat.shiftRight bpW (Nat.mul r 4)) 16
  let cl := Nat.mod (Nat.shiftRight clW (Nat.mul r 42)) 4398046511104
  let clNeed := Nat.add cl 5800976744448
  Nat.blt bp 12 &&
  Nat.ble 984670818368 cl &&
  Nat.ble clNeed (Nat.add (dpShiftFromWord dpWord rm bp 0) (outRayWordFast i 0 r 0)) &&
  Nat.ble clNeed (Nat.add (dpShiftFromWord dpWord rm bp 1) (outRayWordFast i 0 r 1)) &&
  Nat.ble clNeed (Nat.add (dpShiftFromWord dpWord rm bp 2) (outRayWordFast i 1 r 0)) &&
  Nat.ble clNeed (Nat.add (dpShiftFromWord dpWord rm bp 3) (outRayWordFast i 1 r 1))

def checkEndLRowsLow (i bpW clW lbase : ℕ) : ℕ → Bool
  | 0 => true
  | r + 1 => if checkEndLCellLow i r bpW clW lbase then checkEndLRowsLow i bpW clW lbase r else false

def checkEndLBlock4 (i base r0 bpW clW : ℕ) : Bool :=
  let dpWord := dpTree.get 4096 (Nat.add base (Nat.div r0 4))
  checkEndLCellHi i r0 bpW clW dpWord 0 &&
  checkEndLCellHi i (Nat.add r0 1) bpW clW dpWord 1 &&
  checkEndLCellHi i (Nat.add r0 2) bpW clW dpWord 2 &&
  checkEndLCellHi i (Nat.add r0 3) bpW clW dpWord 3

def checkEndLRowsHi (i bpW clW : ℕ) : Bool :=
  let base := Nat.mul (Nat.sub i 192) 8
  checkEndLBlock4 i base 0 bpW clW &&
  checkEndLBlock4 i base 4 bpW clW &&
  checkEndLBlock4 i base 8 bpW clW &&
  checkEndLBlock4 i base 12 bpW clW &&
  checkEndLBlock4 i base 16 bpW clW &&
  checkEndLBlock4 i base 20 bpW clW &&
  checkEndLBlock4 i base 24 bpW clW &&
  checkEndLCellHi i 28 bpW clW (dpTree.get 4096 (Nat.add base 7)) 0

def checkEndLRowFast (i : ℕ) : Bool :=
  let bpW := bestPRowWord i
  let clW := closedRowWord i
  if Nat.blt i 192 then
    let cm := cumMass192Tree.get 128 i
    let lbase := Nat.sub 4000000000000 (Nat.add (Nat.div (Nat.add (Nat.mul 124928 cm) 24) 25) i)
    checkEndLRowsLow i bpW clW lbase 29
  else
    checkEndLRowsHi i bpW clW

def checkEndLRangeFast (i0 : ℕ) : ℕ → Bool
  | 0 => true
  | cnt + 1 => if checkEndLRowFast (Nat.add i0 cnt) then checkEndLRangeFast i0 cnt else false

private theorem checkEndLCellLow_eq (i r : ℕ) (hi : i < 192) :
    let cm := cumMass192Tree.get 128 i
    let lbase := Nat.sub 4000000000000 (Nat.add (Nat.div (Nat.add (Nat.mul 124928 cm) 24) 25) i)
    checkEndLCellLow i r (bestPRowWord i) (closedRowWord i) lbase = true →
    bestPAt i r < 12 ∧
    984670818368 ≤ closedIRRaw i r ∧
    closedIRRaw i r + 5800976744448 ≤ leftShiftNat i r (bestPAt i r) 0 + outRayShiftFast i 0 r 0 ∧
    closedIRRaw i r + 5800976744448 ≤ leftShiftNat i r (bestPAt i r) 1 + outRayShiftFast i 0 r 1 ∧
    closedIRRaw i r + 5800976744448 ≤ leftShiftNat i r (bestPAt i r) 2 + outRayShiftFast i 1 r 0 ∧
    closedIRRaw i r + 5800976744448 ≤ leftShiftNat i r (bestPAt i r) 3 + outRayShiftFast i 1 r 1 := by
  intro cm lbase hok
  unfold checkEndLCellLow at hok
  simp only [Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq, outRayWordFast_eq] at hok
  have hb : Nat.blt i 192 = true := Nat.blt_eq.mpr hi
  have hl : ∀ x, leftShiftNat i r (bestPAt i r) x = lbase := by
    intro x; unfold leftShiftNat; rw [if_pos hb]
  rw [hl 0, hl 1, hl 2, hl 3]
  exact ⟨hok.1.1.1.1.1, hok.1.1.1.1.2, hok.1.1.1.2, hok.1.1.2, hok.1.2, hok.2⟩

private theorem checkEndLCellHi_eq (i r : ℕ) (hi : ¬ i < 192) :
    let dpWord := dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub i 192) 8) (Nat.div r 4))
    checkEndLCellHi i r (bestPRowWord i) (closedRowWord i) dpWord (Nat.mod r 4) = true →
    bestPAt i r < 12 ∧
    984670818368 ≤ closedIRRaw i r ∧
    closedIRRaw i r + 5800976744448 ≤ leftShiftNat i r (bestPAt i r) 0 + outRayShiftFast i 0 r 0 ∧
    closedIRRaw i r + 5800976744448 ≤ leftShiftNat i r (bestPAt i r) 1 + outRayShiftFast i 0 r 1 ∧
    closedIRRaw i r + 5800976744448 ≤ leftShiftNat i r (bestPAt i r) 2 + outRayShiftFast i 1 r 0 ∧
    closedIRRaw i r + 5800976744448 ≤ leftShiftNat i r (bestPAt i r) 3 + outRayShiftFast i 1 r 1 := by
  intro dpWord hok
  unfold checkEndLCellHi at hok
  simp only [Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq, outRayWordFast_eq] at hok
  have hb : Nat.blt i 192 = false := by
    rw [Bool.eq_false_iff]; intro h; exact hi (Nat.blt_eq.mp h)
  have hl : ∀ x, leftShiftNat i r (bestPAt i r) x = dpShiftNat (Nat.sub i 192) r (bestPAt i r) x := by
    intro x; unfold leftShiftNat; rw [hb, if_neg Bool.false_ne_true]
  rw [hl 0, hl 1, hl 2, hl 3]
  exact ⟨hok.1.1.1.1.1, hok.1.1.1.1.2, hok.1.1.1.2, hok.1.1.2, hok.1.2, hok.2⟩

private theorem checkEndLRowsLow_sound (i bpW clW lbase : ℕ) :
    ∀ n, checkEndLRowsLow i bpW clW lbase n = true → ∀ r < n, checkEndLCellLow i r bpW clW lbase = true := by
  intro n
  induction n with
  | zero => intro _ r hr; omega
  | succ m ih =>
    intro hok r hr
    unfold checkEndLRowsLow at hok
    split_ifs at hok with hcell
    by_cases hrm : r = m
    · subst hrm; exact hcell
    · exact ih hok r (by omega)

private theorem checkEndLBlock4_sound (i r0 bpW clW : ℕ) (hdiv : r0 % 4 = 0)
    (hok : checkEndLBlock4 i (Nat.mul (Nat.sub i 192) 8) r0 bpW clW = true)
    (r : ℕ) (h1 : r0 ≤ r) (h2 : r < r0 + 4) :
    checkEndLCellHi i r bpW clW (dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub i 192) 8) (Nat.div r 4))) (Nat.mod r 4) = true := by
  unfold checkEndLBlock4 at hok
  simp only [Bool.and_eq_true] at hok
  have hd : Nat.div r 4 = Nat.div r0 4 := by change r / 4 = r0 / 4; omega
  rw [hd]
  have hcases : r = r0 ∨ r = r0 + 1 ∨ r = r0 + 2 ∨ r = r0 + 3 := by omega
  rcases hcases with rfl | rfl | rfl | rfl
  · have hm : Nat.mod r 4 = 0 := hdiv
    rw [hm]; exact hok.1.1.1
  · have hm : Nat.mod (r0 + 1) 4 = 1 := by change (r0 + 1) % 4 = 1; omega
    rw [hm]; exact hok.1.1.2
  · have hm : Nat.mod (r0 + 2) 4 = 2 := by change (r0 + 2) % 4 = 2; omega
    rw [hm]; exact hok.1.2
  · have hm : Nat.mod (r0 + 3) 4 = 3 := by change (r0 + 3) % 4 = 3; omega
    rw [hm]; exact hok.2

private theorem checkEndLRowsHi_sound (i bpW clW : ℕ)
    (hok : checkEndLRowsHi i bpW clW = true) (r : ℕ) (hr : r < 29) :
    checkEndLCellHi i r bpW clW (dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub i 192) 8) (Nat.div r 4))) (Nat.mod r 4) = true := by
  unfold checkEndLRowsHi at hok
  simp only [Bool.and_eq_true] at hok
  by_cases h0 : r < 4
  · exact checkEndLBlock4_sound i 0 bpW clW rfl hok.1.1.1.1.1.1.1 r (by omega) h0
  · by_cases h1 : r < 8
    · exact checkEndLBlock4_sound i 4 bpW clW rfl hok.1.1.1.1.1.1.2 r (by omega) h1
    · by_cases h2 : r < 12
      · exact checkEndLBlock4_sound i 8 bpW clW rfl hok.1.1.1.1.1.2 r (by omega) h2
      · by_cases h3 : r < 16
        · exact checkEndLBlock4_sound i 12 bpW clW rfl hok.1.1.1.1.2 r (by omega) h3
        · by_cases h4 : r < 20
          · exact checkEndLBlock4_sound i 16 bpW clW rfl hok.1.1.1.2 r (by omega) h4
          · by_cases h5 : r < 24
            · exact checkEndLBlock4_sound i 20 bpW clW rfl hok.1.1.2 r (by omega) h5
            · by_cases h6 : r < 28
              · exact checkEndLBlock4_sound i 24 bpW clW rfl hok.1.2 r (by omega) h6
              · have h28 : r = 28 := by omega
                subst h28; exact hok.2

private theorem checkEndLRowFast_sound (c : Cell) (hc : c.i.val < 912)
    (hok : checkEndLRowFast c.i.val = true) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  have hcond :
      bestPAt c.i.val c.j.val < 12 ∧
      984670818368 ≤ closedIRRaw c.i.val c.j.val ∧
      closedIRRaw c.i.val c.j.val + 5800976744448 ≤ leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 0 + outRayShiftFast c.i.val 0 c.j.val 0 ∧
      closedIRRaw c.i.val c.j.val + 5800976744448 ≤ leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 1 + outRayShiftFast c.i.val 0 c.j.val 1 ∧
      closedIRRaw c.i.val c.j.val + 5800976744448 ≤ leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 2 + outRayShiftFast c.i.val 1 c.j.val 0 ∧
      closedIRRaw c.i.val c.j.val + 5800976744448 ≤ leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 3 + outRayShiftFast c.i.val 1 c.j.val 1 := by
    unfold checkEndLRowFast at hok
    dsimp only at hok
    by_cases h192 : c.i.val < 192
    · rw [if_pos (Nat.blt_eq.mpr h192)] at hok
      exact checkEndLCellLow_eq c.i.val c.j.val h192 (checkEndLRowsLow_sound _ _ _ _ 29 hok c.j.val c.j.isLt)
    · have hb : Nat.blt c.i.val 192 = false := by
        rw [Bool.eq_false_iff]; intro h; exact h192 (Nat.blt_eq.mp h)
      rw [hb, if_neg Bool.false_ne_true] at hok
      exact checkEndLCellHi_eq c.i.val c.j.val h192 (checkEndLRowsHi_sound _ _ _ hok c.j.val c.j.isLt)
  obtain ⟨hbp, hlim, h00, h01, h10, h11⟩ := hcond
  refine ⟨by rw [closedIRAt_eq_raw]; unfold limitInt; omega, ⟨bestPAt c.i.val c.j.val, hbp⟩, rfl, fun x => ?_⟩
  rw [D_L_eq_leftShiftNat c hc]
  have hor := outRayInt_le c x
  have hcl : closedIRAt c.i.val c.j.val ≤
      ((leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) x.val : ℤ) - 4000000000000) +
        outRayInt c.i.val (cornerPos x) c.j.val (cornerH x) := by
    rw [closedIRAt_eq_raw]
    fin_cases x <;> dsimp only
    · have ho := outRayShiftFast_eq c.i.val 0 c.j.val 0 (by omega) c.j.isLt (by omega)
      have hz : (closedIRRaw c.i.val c.j.val : ℤ) + 5800976744448 ≤
          (leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 0 : ℤ) + (outRayShiftFast c.i.val 0 c.j.val 0 : ℤ) := by
        exact_mod_cast h00
      change _ ≤ ((leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 0 : ℤ) - 4000000000000) + outRayInt c.i.val 0 c.j.val 0
      omega
    · have ho := outRayShiftFast_eq c.i.val 0 c.j.val 1 (by omega) c.j.isLt (by omega)
      have hz : (closedIRRaw c.i.val c.j.val : ℤ) + 5800976744448 ≤
          (leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 1 : ℤ) + (outRayShiftFast c.i.val 0 c.j.val 1 : ℤ) := by
        exact_mod_cast h01
      change _ ≤ ((leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 1 : ℤ) - 4000000000000) + outRayInt c.i.val 0 c.j.val 1
      omega
    · have ho := outRayShiftFast_eq c.i.val 1 c.j.val 0 (by omega) c.j.isLt (by omega)
      have hz : (closedIRRaw c.i.val c.j.val : ℤ) + 5800976744448 ≤
          (leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 2 : ℤ) + (outRayShiftFast c.i.val 1 c.j.val 0 : ℤ) := by
        exact_mod_cast h10
      change _ ≤ ((leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 2 : ℤ) - 4000000000000) + outRayInt c.i.val 1 c.j.val 0
      omega
    · have ho := outRayShiftFast_eq c.i.val 1 c.j.val 1 (by omega) c.j.isLt (by omega)
      have hz : (closedIRRaw c.i.val c.j.val : ℤ) + 5800976744448 ≤
          (leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 3 : ℤ) + (outRayShiftFast c.i.val 1 c.j.val 1 : ℤ) := by
        exact_mod_cast h11
      change _ ≤ ((leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) 3 : ℤ) - 4000000000000) + outRayInt c.i.val 1 c.j.val 1
      omega
  have hz : (closedIRAt c.i.val c.j.val : ℝ) ≤
      ((leftShiftNat c.i.val c.j.val (bestPAt c.i.val c.j.val) x.val : ℤ) - 4000000000000 : ℝ) +
      (outRayInt c.i.val (cornerPos x) c.j.val (cornerH x) : ℝ) := by
    exact_mod_cast hcl
  linarith

theorem checkEndLRangeFast_sound (i0 cnt : ℕ) (hle : i0 + cnt ≤ 912)
    (hok : checkEndLRangeFast i0 cnt = true)
    (c : Cell) (h1 : i0 ≤ c.i.val) (h2 : c.i.val < i0 + cnt) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  have hrow : checkEndLRowFast c.i.val = true := by
    suffices ∀ m, checkEndLRangeFast i0 m = true → ∀ i, i0 ≤ i → i < i0 + m → checkEndLRowFast i = true from
      this cnt hok c.i.val h1 h2
    intro m
    induction m with
    | zero => intro _ i hi1 hi2; omega
    | succ k ih =>
      intro h i hi1 hi2
      unfold checkEndLRangeFast at h
      split_ifs at h with hr
      by_cases hik : i = i0 + k
      · subst hik; exact hr
      · exact ih h i hi1 (by omega)
  exact checkEndLRowFast_sound c (by omega) hrow

/-! ### Section 3: Word-shared O(1) `start` + `priorJR` range checker -/

def checkStartTagsFast (dpWord rateWord rm h0 h1 pr o10 o11 o00 o01 : ℕ) : ℕ → Bool
  | 0 => true
  | q + 1 =>
    let rt := Nat.mod (Nat.shiftRight rateWord (Nat.mul q 20)) 1048576
    let ph0 := Nat.div (Nat.add (Nat.mul (Nat.mul rt h0) 4194304) 124) 125
    let ph1 := Nat.div (Nat.add (Nat.mul (Nat.mul rt h1) 4194304) 124) 125
    let ok :=
      Nat.ble (Nat.add (Nat.add (dpShiftFromWord dpWord rm q 0) pr) ph0) o10 &&
      Nat.ble (Nat.add (Nat.add (dpShiftFromWord dpWord rm q 1) pr) ph1) o11 &&
      Nat.ble (Nat.add (Nat.add (dpShiftFromWord dpWord rm q 2) pr) ph0) o00 &&
      Nat.ble (Nat.add (Nat.add (dpShiftFromWord dpWord rm q 3) pr) ph1) o01
    if ok then checkStartTagsFast dpWord rateWord rm h0 h1 pr o10 o11 o00 o01 q else false

def checkStartCellFast (i' r rateWord prW dpWord rm : ℕ) : Bool :=
  let sp := rowSpecNat r
  let pr := Nat.mod (Nat.shiftRight prW (Nat.mul r 40)) 1099511627776
  checkStartTagsFast dpWord rateWord rm sp.loM sp.hiM pr
    (outRayWordFast i' 1 r 0) (outRayWordFast i' 1 r 1)
    (outRayWordFast i' 0 r 0) (outRayWordFast i' 0 r 1) 12

def checkStartBlock4 (i' base r0 rateWord prW : ℕ) : Bool :=
  let dpWord := dpTree.get 4096 (Nat.add base (Nat.div r0 4))
  checkStartCellFast i' r0 rateWord prW dpWord 0 &&
  checkStartCellFast i' (Nat.add r0 1) rateWord prW dpWord 1 &&
  checkStartCellFast i' (Nat.add r0 2) rateWord prW dpWord 2 &&
  checkStartCellFast i' (Nat.add r0 3) rateWord prW dpWord 3

def checkStartRowsFast (j : ℕ) : Bool :=
  let i' := Nat.sub 1663 j
  let halfIdx := if Nat.blt j 832 then Nat.sub 831 j else Nat.sub j 832
  let rateWord := rateTree.get 512 halfIdx
  let prW := priorRowWord j
  let base := Nat.mul (Nat.sub j 192) 8
  checkStartBlock4 i' base 0 rateWord prW &&
  checkStartBlock4 i' base 4 rateWord prW &&
  checkStartBlock4 i' base 8 rateWord prW &&
  checkStartBlock4 i' base 12 rateWord prW &&
  checkStartBlock4 i' base 16 rateWord prW &&
  checkStartBlock4 i' base 20 rateWord prW &&
  checkStartBlock4 i' base 24 rateWord prW &&
  checkStartCellFast i' 28 rateWord prW (dpTree.get 4096 (Nat.add base 7)) 0

def checkStartRangeFast (j0 : ℕ) : ℕ → Bool
  | 0 => true
  | cnt + 1 => if checkStartRowsFast (Nat.add j0 cnt) then checkStartRangeFast j0 cnt else false

private theorem rateAtNat_eq_word (j q : ℕ) (hlo : 192 ≤ j) (hhi : j < 912) :
    let halfIdx := if Nat.blt j 832 then Nat.sub 831 j else Nat.sub j 832
    Nat.mod (Nat.shiftRight (rateTree.get 512 halfIdx) (Nat.mul q 20)) 1048576 = rateAtNat j q := by
  dsimp only
  unfold rateAtNat rateHalf
  have hlt : (if Nat.blt j 832 then Nat.sub 831 j else Nat.sub j 832) < 640 := by
    by_cases h : j < 832
    · rw [if_pos (Nat.blt_eq.mpr h)]; change 831 - j < 640; omega
    · have hb : Nat.blt j 832 = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.blt_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]; change j - 832 < 640; omega
  rw [if_pos (Nat.blt_eq.mpr hlt)]

private theorem checkStartTagsFast_sound (j r : ℕ) (hlo : 192 ≤ j) (hhi : j < 912) (h0 h1 pr o10 o11 o00 o01 : ℕ) :
    let halfIdx := if Nat.blt j 832 then Nat.sub 831 j else Nat.sub j 832
    let dpWord := dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub j 192) 8) (Nat.div r 4))
    ∀ n, checkStartTagsFast dpWord (rateTree.get 512 halfIdx) (Nat.mod r 4) h0 h1 pr o10 o11 o00 o01 n = true →
      ∀ q < n,
        dpShiftNat (j - 192) r q 0 + pr + phUpInt j h0 q ≤ o10 ∧
        dpShiftNat (j - 192) r q 1 + pr + phUpInt j h1 q ≤ o11 ∧
        dpShiftNat (j - 192) r q 2 + pr + phUpInt j h0 q ≤ o00 ∧
        dpShiftNat (j - 192) r q 3 + pr + phUpInt j h1 q ≤ o01 := by
  intro halfIdx dpWord n
  induction n with
  | zero => intro _ q hq; omega
  | succ m ih =>
    intro hok q hq
    unfold checkStartTagsFast at hok
    dsimp only at hok
    split_ifs at hok with hc
    by_cases hqm : q = m
    · subst hqm
      simp only [Bool.and_eq_true, Nat.ble_eq] at hc
      have hrt := rateAtNat_eq_word j q hlo hhi
      dsimp only at hrt
      have hrt' : Nat.mod (Nat.shiftRight (rateTree.get 512 halfIdx) (Nat.mul q 20)) 1048576 = rateAtNat j q := hrt
      rw [hrt'] at hc
      exact ⟨hc.1.1.1, hc.1.1.2, hc.1.2, hc.2⟩
    · exact ih hok q (by omega)

private theorem checkStartBlock4_sound (j r0 rateWord prW : ℕ) (hdiv : r0 % 4 = 0)
    (hok : checkStartBlock4 (Nat.sub 1663 j) (Nat.mul (Nat.sub j 192) 8) r0 rateWord prW = true)
    (r : ℕ) (h1 : r0 ≤ r) (h2 : r < r0 + 4) :
    checkStartCellFast (Nat.sub 1663 j) r rateWord prW
      (dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub j 192) 8) (Nat.div r 4))) (Nat.mod r 4) = true := by
  unfold checkStartBlock4 at hok
  simp only [Bool.and_eq_true] at hok
  have hd : Nat.div r 4 = Nat.div r0 4 := by change r / 4 = r0 / 4; omega
  rw [hd]
  have hcases : r = r0 ∨ r = r0 + 1 ∨ r = r0 + 2 ∨ r = r0 + 3 := by omega
  rcases hcases with rfl | rfl | rfl | rfl
  · have hm : Nat.mod r 4 = 0 := hdiv
    rw [hm]; exact hok.1.1.1
  · have hm : Nat.mod (r0 + 1) 4 = 1 := by change (r0 + 1) % 4 = 1; omega
    rw [hm]; exact hok.1.1.2
  · have hm : Nat.mod (r0 + 2) 4 = 2 := by change (r0 + 2) % 4 = 2; omega
    rw [hm]; exact hok.1.2
  · have hm : Nat.mod (r0 + 3) 4 = 3 := by change (r0 + 3) % 4 = 3; omega
    rw [hm]; exact hok.2

private theorem checkStartRowsFast_sound (j : ℕ)
    (hok : checkStartRowsFast j = true) (r : ℕ) (hr : r < 29) :
    checkStartCellFast (Nat.sub 1663 j) r
      (rateTree.get 512 (if Nat.blt j 832 then Nat.sub 831 j else Nat.sub j 832))
      (priorRowWord j)
      (dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub j 192) 8) (Nat.div r 4)))
      (Nat.mod r 4) = true := by
  unfold checkStartRowsFast at hok
  dsimp only at hok
  simp only [Bool.and_eq_true] at hok
  by_cases h0 : r < 4
  · exact checkStartBlock4_sound j 0 _ _ rfl hok.1.1.1.1.1.1.1 r (by omega) h0
  · by_cases h1 : r < 8
    · exact checkStartBlock4_sound j 4 _ _ rfl hok.1.1.1.1.1.1.2 r (by omega) h1
    · by_cases h2 : r < 12
      · exact checkStartBlock4_sound j 8 _ _ rfl hok.1.1.1.1.1.2 r (by omega) h2
      · by_cases h3 : r < 16
        · exact checkStartBlock4_sound j 12 _ _ rfl hok.1.1.1.1.2 r (by omega) h3
        · by_cases h4 : r < 20
          · exact checkStartBlock4_sound j 16 _ _ rfl hok.1.1.1.2 r (by omega) h4
          · by_cases h5 : r < 24
            · exact checkStartBlock4_sound j 20 _ _ rfl hok.1.1.2 r (by omega) h5
            · by_cases h6 : r < 28
              · exact checkStartBlock4_sound j 24 _ _ rfl hok.1.2 r (by omega) h6
              · have h28 : r = 28 := by omega
                subst h28; exact hok.2

private theorem checkStartCellFast_sound (c : Cell) (hlo : 192 ≤ c.i.val) (hhi : c.i.val < 912)
    (hok : checkStartCellFast (Nat.sub 1663 c.i.val) c.j.val
      (rateTree.get 512 (if Nat.blt c.i.val 832 then Nat.sub 831 c.i.val else Nat.sub c.i.val 832))
      (priorRowWord c.i.val)
      (dpTree.get 4096 (Nat.add (Nat.mul (Nat.sub c.i.val 192) 8) (Nat.div c.j.val 4)))
      (Nat.mod c.j.val 4) = true)
    (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  unfold checkStartCellFast at hok
  dsimp only at hok
  have ht := checkStartTagsFast_sound c.i.val c.j.val hlo hhi (rowLoM c.j.val) (rowHiM c.j.val)
    (priorJRAt c.i.val c.j.val)
    (outRayWordFast (Nat.sub 1663 c.i.val) 1 c.j.val 0)
    (outRayWordFast (Nat.sub 1663 c.i.val) 1 c.j.val 1)
    (outRayWordFast (Nat.sub 1663 c.i.val) 0 c.j.val 0)
    (outRayWordFast (Nat.sub 1663 c.i.val) 0 c.j.val 1) 12 hok q.val q.isLt
  simp only [outRayWordFast_eq] at ht
  have hL : D.L c q x = (dpLookup (c.i.val - 192) c.j.val q.val x.val : ℝ) / 2 ^ 43 := by
    unfold Table.L D leftAt; dsimp only
    have hb : Nat.blt c.i.val 192 = false := by
      rw [Bool.eq_false_iff]; intro hlt; have := Nat.blt_eq.mp hlt; omega
    have hb2 : Nat.blt c.i.val 912 = true := Nat.blt_eq.mpr hhi
    rw [hb, hb2]; simp only [Bool.false_eq_true, ↓reduceIte]; rfl
  rw [hL]
  have hin := inRayInt_le c x
  have hph := D_ph_le_phUpInt c q x
  have hz_int : dpLookup (c.i.val - 192) c.j.val q.val x.val + (priorJRAt c.i.val c.j.val : ℤ) +
      (phUpInt c.i.val (rowH c.j.val (cornerH x)) q.val : ℤ) ≤
      inRayInt c.i.val (cornerPos x) c.j.val (cornerH x) := by
    unfold inRayInt
    fin_cases x <;> dsimp only
    · have ho := outRayShiftFast_eq (Nat.sub 1663 c.i.val) 1 c.j.val 0 (by omega) c.j.isLt (by omega)
      have h1 : (dpShiftNat (c.i.val - 192) c.j.val q.val 0 : ℤ) + (priorJRAt c.i.val c.j.val : ℤ) +
          (phUpInt c.i.val (rowLoM c.j.val) q.val : ℤ) ≤ (outRayShiftFast (Nat.sub 1663 c.i.val) 1 c.j.val 0 : ℤ) := by
        exact_mod_cast ht.1
      rw [dpShiftNat_eq, ho] at h1
      change dpLookup (c.i.val - 192) c.j.val q.val 0 + _ + (phUpInt c.i.val (rowLoM c.j.val) q.val : ℤ) ≤
        outRayInt (Nat.sub 1663 c.i.val) 1 c.j.val 0
      omega
    · have ho := outRayShiftFast_eq (Nat.sub 1663 c.i.val) 1 c.j.val 1 (by omega) c.j.isLt (by omega)
      have h1 : (dpShiftNat (c.i.val - 192) c.j.val q.val 1 : ℤ) + (priorJRAt c.i.val c.j.val : ℤ) +
          (phUpInt c.i.val (rowHiM c.j.val) q.val : ℤ) ≤ (outRayShiftFast (Nat.sub 1663 c.i.val) 1 c.j.val 1 : ℤ) := by
        exact_mod_cast ht.2.1
      rw [dpShiftNat_eq, ho] at h1
      change dpLookup (c.i.val - 192) c.j.val q.val 1 + _ + (phUpInt c.i.val (rowHiM c.j.val) q.val : ℤ) ≤
        outRayInt (Nat.sub 1663 c.i.val) 1 c.j.val 1
      omega
    · have ho := outRayShiftFast_eq (Nat.sub 1663 c.i.val) 0 c.j.val 0 (by omega) c.j.isLt (by omega)
      have h1 : (dpShiftNat (c.i.val - 192) c.j.val q.val 2 : ℤ) + (priorJRAt c.i.val c.j.val : ℤ) +
          (phUpInt c.i.val (rowLoM c.j.val) q.val : ℤ) ≤ (outRayShiftFast (Nat.sub 1663 c.i.val) 0 c.j.val 0 : ℤ) := by
        exact_mod_cast ht.2.2.1
      rw [dpShiftNat_eq, ho] at h1
      change dpLookup (c.i.val - 192) c.j.val q.val 2 + _ + (phUpInt c.i.val (rowLoM c.j.val) q.val : ℤ) ≤
        outRayInt (Nat.sub 1663 c.i.val) 0 c.j.val 0
      omega
    · have ho := outRayShiftFast_eq (Nat.sub 1663 c.i.val) 0 c.j.val 1 (by omega) c.j.isLt (by omega)
      have h1 : (dpShiftNat (c.i.val - 192) c.j.val q.val 3 : ℤ) + (priorJRAt c.i.val c.j.val : ℤ) +
          (phUpInt c.i.val (rowHiM c.j.val) q.val : ℤ) ≤ (outRayShiftFast (Nat.sub 1663 c.i.val) 0 c.j.val 1 : ℤ) := by
        exact_mod_cast ht.2.2.2
      rw [dpShiftNat_eq, ho] at h1
      change dpLookup (c.i.val - 192) c.j.val q.val 3 + _ + (phUpInt c.i.val (rowHiM c.j.val) q.val : ℤ) ≤
        outRayInt (Nat.sub 1663 c.i.val) 0 c.j.val 1
      omega
  have hz : (dpLookup (c.i.val - 192) c.j.val q.val x.val : ℝ) +
      (priorJRAt c.i.val c.j.val : ℝ) +
      (phUpInt c.i.val (rowH c.j.val (cornerH x)) q.val : ℝ) ≤
      (inRayInt c.i.val (cornerPos x) c.j.val (cornerH x) : ℝ) := by
    exact_mod_cast hz_int
  linarith

theorem checkStartRangeFast_sound (j0 cnt : ℕ) (hlo : 192 ≤ j0) (hhi : j0 + cnt ≤ 912)
    (hok : checkStartRangeFast j0 cnt = true)
    (c : Cell) (h1 : j0 ≤ c.i.val) (h2 : c.i.val < j0 + cnt) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  have hrow : checkStartRowsFast c.i.val = true := by
    suffices ∀ m, checkStartRangeFast j0 m = true → ∀ j, j0 ≤ j → j < j0 + m → checkStartRowsFast j = true from
      this cnt hok c.i.val h1 h2
    intro m
    induction m with
    | zero => intro _ j hj1 hj2; omega
    | succ k ih =>
      intro h j hj1 hj2
      unfold checkStartRangeFast at h
      split_ifs at h with hr
      by_cases hjk : j = j0 + k
      · subst hjk; exact hr
      · exact ih h j hj1 (by omega)
  exact checkStartCellFast_sound c (by omega) (by omega) (checkStartRowsFast_sound c.i.val hrow c.j.val c.j.isLt) q x

end Witsenhausen.Anchor.Discharge.CenterTable
