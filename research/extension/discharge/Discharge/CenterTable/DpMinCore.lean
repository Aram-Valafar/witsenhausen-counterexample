import Discharge.CenterTable.StartEndCore
import Discharge.CenterTable.DpMinData

/-! Verification and soundness of flat GMP Nat tables in `DpMinData`:
- `leftBase192Flat`, `rateFlat` (plus unimodality with peak `831`), `knotRateFlat` (plus
  monotonicity in `dOff`, `k`, and `b`), `debitFlat`, `debitSufMaxFlat`, `ratioKnotFlat`,
  and `rowSpecFlat` (plus monotonicity of `lo`, `hi`, `qU`, `reach`, `brU`).
- Word-shared verifier `checkDpMin0Range` for `dpMin0` against `dpTree`, and `checkCoarsen2x2`
  for levels `L1..L5` bottom-up. -/

open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem nat_add_dm (a b : ℕ) : Nat.add a b = a + b := rfl
private theorem nat_mul_dm (a b : ℕ) : Nat.mul a b = a * b := rfl
private theorem nat_sub_dm (a b : ℕ) : Nat.sub a b = a - b := rfl
private theorem nat_div_dm (a b : ℕ) : Nat.div a b = a / b := rfl

/-! ### Section 1: Exact equalities & monotonicity of flat tables -/

def checkLeftBase192 : ℕ → Bool
  | 0 => true
  | i + 1 =>
    let cm := cumMass192Tree.get 128 i
    let orig := Nat.sub 4000000000000 (Nat.add (Nat.div (Nat.add (Nat.mul 124928 cm) 24) 25) i)
    if Nat.beq (leftBase192Flat i) orig then checkLeftBase192 i else false

private theorem checkLeftBase192_ok : checkLeftBase192 192 = true := by decide +kernel

theorem leftBase192Flat_eq (i : ℕ) (hi : i < 192) (r p x : ℕ) :
    leftBase192Flat i = leftShiftNat i r p x := by
  have h : ∀ n, checkLeftBase192 n = true → ∀ k < n,
      leftBase192Flat k = Nat.sub 4000000000000 (Nat.add (Nat.div (Nat.add (Nat.mul 124928 (cumMass192Tree.get 128 k)) 24) 25) k) := by
    intro n; induction n with
    | zero => intro _ k hk; omega
    | succ m ih =>
      intro hok k hk
      unfold checkLeftBase192 at hok; dsimp only at hok
      split_ifs at hok with heq
      by_cases hkm : k = m
      · subst hkm; exact Nat.beq_eq.mp heq
      · exact ih hok k (by omega)
  have heq := h 192 checkLeftBase192_ok i hi
  unfold leftShiftNat
  rw [if_pos (Nat.blt_eq.mpr hi)]
  exact heq

-- Compare tag-by-tag via `rateHalfFlat` vs `rateTree.get 512 h` so `rateF_chunk` stays private!
def checkRateTags (h wTree : ℕ) : ℕ → Bool
  | 0 => true
  | p + 1 =>
    if Nat.beq (rateHalfFlat h p) (Nat.mod (Nat.shiftRight wTree (Nat.mul p 20)) 1048576) then
      checkRateTags h wTree p
    else false

def checkRateAll : ℕ → Bool
  | 0 => true
  | h + 1 => if checkRateTags h (rateTree.get 512 h) 12 then checkRateAll h else false

private theorem checkRateAll_ok : checkRateAll 640 = true := by decide +kernel

private theorem checkRateTags_sound (h wTree : ℕ) :
    ∀ n, checkRateTags h wTree n = true →
      ∀ p < n, rateHalfFlat h p = Nat.mod (Nat.shiftRight wTree (Nat.mul p 20)) 1048576 := by
  intro n; induction n with
  | zero => intro _ p hp; omega
  | succ m ih =>
    intro hok p hp
    unfold checkRateTags at hok
    split_ifs at hok with hc
    by_cases hpm : p = m
    · subst hpm; exact Nat.beq_eq.mp hc
    · exact ih hok p (by omega)

theorem rateHalfFlat_eq (h p : ℕ) (hp : p < 12) : rateHalfFlat h p = rateHalf h p := by
  by_cases hh : h < 640
  · have hall : ∀ n, checkRateAll n = true → ∀ k < n, checkRateTags k (rateTree.get 512 k) 12 = true := by
      intro n; induction n with
      | zero => intro _ k hk; omega
      | succ m ih =>
        intro hok k hk; unfold checkRateAll at hok; split_ifs at hok with hc
        by_cases hkm : k = m; · subst hkm; exact hc
        · exact ih hok k (by omega)
    have ht := checkRateTags_sound h (rateTree.get 512 h) 12 (hall 640 checkRateAll_ok h hh) p hp
    unfold rateHalf
    rw [if_pos (Nat.blt_eq.mpr hh)]
    exact ht
  · have hb : Nat.blt h 640 = false := by rw [Bool.eq_false_iff]; intro h'; exact hh (Nat.blt_eq.mp h')
    unfold rateHalfFlat rateHalf
    rw [hb]; simp only [Bool.false_eq_true, ↓reduceIte]

theorem rateFlat_eq (i p : ℕ) (hp : p < 12) : rateFlat i p = rateAtNat i p := by
  unfold rateFlat rateAtNat
  exact rateHalfFlat_eq _ p hp

def checkRateHalfAnti (h : ℕ) : ℕ → Bool
  | 0 => true
  | p + 1 => if Nat.ble (rateHalfFlat (Nat.add h 1) p) (rateHalfFlat h p) then checkRateHalfAnti h p else false

def checkRateHalfAntiAll : ℕ → Bool
  | 0 => true
  | h + 1 => if checkRateHalfAnti h 12 then checkRateHalfAntiAll h else false

private theorem checkRateHalfAntiAll_ok : checkRateHalfAntiAll 639 = true := by decide +kernel

theorem rateHalfFlat_antitone {h1 h2 p : ℕ} (h12 : h1 ≤ h2) (h2lt : h2 < 640) (hp : p < 12) :
    rateHalfFlat h2 p ≤ rateHalfFlat h1 p := by
  have hstep : ∀ h < 639, rateHalfFlat (h + 1) p ≤ rateHalfFlat h p := by
    intro h hh
    have ha : ∀ n, checkRateHalfAntiAll n = true → ∀ k < n, checkRateHalfAnti k 12 = true := by
      intro n; induction n with
      | zero => intro _ k hk; omega
      | succ m ih =>
        intro hok k hk; unfold checkRateHalfAntiAll at hok; split_ifs at hok with hc
        by_cases hkm : k = m; · subst hkm; exact hc
        · exact ih hok k (by omega)
    have hb : ∀ n, checkRateHalfAnti h n = true → ∀ q < n, rateHalfFlat (h + 1) q ≤ rateHalfFlat h q := by
      intro n; induction n with
      | zero => intro _ q hq; omega
      | succ m ih =>
        intro hok q hq; unfold checkRateHalfAnti at hok; split_ifs at hok with hc
        by_cases hqm : q = m; · subst hqm; exact Nat.ble_eq.mp hc
        · exact ih hok q (by omega)
    exact hb 12 (ha 639 checkRateHalfAntiAll_ok h hh) p hp
  have hgen : ∀ d, h1 + d < 640 → rateHalfFlat (h1 + d) p ≤ rateHalfFlat h1 p := by
    intro d; induction d with
    | zero => intro _; exact le_rfl
    | succ m ih =>
      intro hlt
      exact (hstep (h1 + m) (by omega)).trans (ih (by omega))
  have heq : h1 + (h2 - h1) = h2 := by omega
  rw [← heq]
  exact hgen (h2 - h1) (by omega)

theorem rateFlat_bounds (i0 i1 i p : ℕ) (h192 : 192 ≤ i0) (hi1 : i0 ≤ i) (hi2 : i ≤ i1) (h912 : i1 < 912)
    (hp : p < 12) :
    (if Nat.ble (rateFlat i0 p) (rateFlat i1 p) then rateFlat i0 p else rateFlat i1 p) ≤ rateFlat i p ∧
    rateFlat i p ≤
      (if Nat.ble i0 831 && Nat.ble 831 i1 then rateFlat 831 p
       else if Nat.ble (rateFlat i1 p) (rateFlat i0 p) then rateFlat i0 p else rateFlat i1 p) := by
  have hlt_half : ∀ k, 192 ≤ k → k < 912 →
      (if Nat.blt k 832 then Nat.sub 831 k else Nat.sub k 832) < 640 := by
    intro k hk1 hk2
    by_cases h : k < 832
    · rw [if_pos (Nat.blt_eq.mpr h)]; change 831 - k < 640; omega
    · have hb : Nat.blt k 832 = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.blt_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]; change k - 832 < 640; omega
  have hinc : ∀ a b, 192 ≤ a → a ≤ b → b ≤ 831 → rateFlat a p ≤ rateFlat b p := by
    intro a b ha hab hb
    unfold rateFlat
    rw [if_pos (Nat.blt_eq.mpr (by omega)), if_pos (Nat.blt_eq.mpr (by omega))]
    exact rateHalfFlat_antitone (by change 831 - b ≤ 831 - a; omega) (by change 831 - a < 640; omega) hp
  have hdec : ∀ a b, 832 ≤ a → a ≤ b → b < 912 → rateFlat b p ≤ rateFlat a p := by
    intro a b ha hab hb
    have hba : Nat.blt a 832 = false := by rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; omega
    have hbb : Nat.blt b 832 = false := by rw [Bool.eq_false_iff]; intro h; have := Nat.blt_eq.mp h; omega
    unfold rateFlat
    rw [hba, hbb, if_neg Bool.false_ne_true, if_neg Bool.false_ne_true]
    exact rateHalfFlat_antitone (by change a - 832 ≤ b - 832; omega) (by change b - 832 < 640; omega) hp
  have h832_eq : rateFlat 832 p = rateFlat 831 p := by
    unfold rateFlat
    have h1 : Nat.blt 832 832 = false := by decide
    have h2 : Nat.blt 831 832 = true := by decide
    rw [h1, h2]; rfl
  have hmin : min (rateFlat i0 p) (rateFlat i1 p) ≤ rateFlat i p := by
    by_cases hle : i ≤ 831
    · exact (min_le_left _ _).trans (hinc i0 i h192 hi1 hle)
    · by_cases hi1_le : i1 ≤ 831
      · omega
      · exact (min_le_right _ _).trans (hdec i i1 (by omega) hi2 h912)
  have hmax : rateFlat i p ≤ (if i0 ≤ 831 ∧ 831 ≤ i1 then rateFlat 831 p else max (rateFlat i0 p) (rateFlat i1 p)) := by
    split_ifs with hpeak
    · by_cases hi_le : i ≤ 831
      · exact hinc i 831 (by omega) hi_le le_rfl
      · rw [← h832_eq]; exact hdec 832 i (by omega) (by omega) (by omega)
    · by_cases h1 : i1 < 831
      · exact (hinc i i1 (by omega) hi2 (by omega)).trans (le_max_right _ _)
      · have h0 : 832 ≤ i0 := by omega
        exact (hdec i0 i h0 hi1 (by omega)).trans (le_max_left _ _)
  constructor
  · by_cases h : rateFlat i0 p ≤ rateFlat i1 p
    · rw [if_pos (Nat.ble_eq.mpr h)]; exact (min_eq_left h ▸ hmin)
    · have hb : Nat.ble (rateFlat i0 p) (rateFlat i1 p) = false := by
        rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]; exact (min_eq_right (le_of_not_ge h) ▸ hmin)
  · by_cases hp1 : i0 ≤ 831 ∧ 831 ≤ i1
    · have hb : (Nat.ble i0 831 && Nat.ble 831 i1) = true := by
        rw [Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq]; exact hp1
      rw [if_pos hb]; simpa [hp1] using hmax
    · have hb : (Nat.ble i0 831 && Nat.ble 831 i1) = false := by
        rw [Bool.eq_false_iff]; intro h'; rw [Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq] at h'; exact hp1 h'
      rw [hb, if_neg Bool.false_ne_true]
      simp only [hp1, ↓reduceIte] at hmax
      by_cases h : rateFlat i1 p ≤ rateFlat i0 p
      · rw [if_pos (Nat.ble_eq.mpr h)]; exact hmax.trans_eq (max_eq_left h)
      · have hb2 : Nat.ble (rateFlat i1 p) (rateFlat i0 p) = false := by
          rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb2, if_neg Bool.false_ne_true]; exact hmax.trans_eq (max_eq_right (le_of_not_ge h))

-- `knotRateWordFlat = knotRateTree.get 128` for all `dOff < 233`
def checkKnotRateEq : ℕ → Bool
  | 0 => true
  | d + 1 => if Nat.beq (knotRateWordFlat d) (knotRateTree.get 128 d) then checkKnotRateEq d else false

private theorem checkKnotRateEq_ok : checkKnotRateEq 233 = true := by decide +kernel

theorem knotRateFlat_eq (dOff k : ℕ) (hd : dOff < 233) :
    knotRateFlat dOff k = knotRateAt dOff k := by
  have h : ∀ n, checkKnotRateEq n = true → ∀ d < n, knotRateWordFlat d = knotRateTree.get 128 d := by
    intro n; induction n with
    | zero => intro _ d hd'; omega
    | succ m ih =>
      intro hok d hd'; unfold checkKnotRateEq at hok; split_ifs at hok with hc
      by_cases hdm : d = m; · subst hdm; exact Nat.beq_eq.mp hc
      · exact ih hok d (by omega)
  unfold knotRateFlat knotRateAt
  rw [h 233 checkKnotRateEq_ok dOff hd]

-- `debitFlat = debitAt`, `debitFlat ≤ debitSufMaxFlat`, `debitSufMaxFlat` antitone
def checkDebitAll : ℕ → Bool
  | 0 => true
  | d + 1 =>
    let ok :=
      Nat.beq (debitFlat d) (debitAt d) &&
      Nat.ble (debitFlat d) (debitSufMaxFlat d) &&
      (if Nat.blt d 232 then Nat.ble (debitSufMaxFlat (Nat.add d 1)) (debitSufMaxFlat d) else true)
    if ok then checkDebitAll d else false

private theorem checkDebitAll_ok : checkDebitAll 233 = true := by decide +kernel

private theorem checkDebitAll_sound :
    ∀ d < 233, debitFlat d = debitAt d ∧ debitFlat d ≤ debitSufMaxFlat d ∧
      (d < 232 → debitSufMaxFlat (d + 1) ≤ debitSufMaxFlat d) := by
  have h : ∀ n, checkDebitAll n = true → ∀ d < n,
      debitFlat d = debitAt d ∧ debitFlat d ≤ debitSufMaxFlat d ∧
      (d < 232 → debitSufMaxFlat (d + 1) ≤ debitSufMaxFlat d) := by
    intro n; induction n with
    | zero => intro _ d hd; omega
    | succ m ih =>
      intro hok d hd; unfold checkDebitAll at hok; dsimp only at hok
      set ok := (Nat.beq (debitFlat m) (debitAt m) && Nat.ble (debitFlat m) (debitSufMaxFlat m) &&
        (if Nat.blt m 232 then Nat.ble (debitSufMaxFlat (Nat.add m 1)) (debitSufMaxFlat m) else true))
      by_cases hc : ok = true
      · rw [if_pos hc] at hok
        by_cases hdm : d = m
        · subst hdm
          unfold ok at hc
          simp only [Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq] at hc
          refine ⟨hc.1.1, hc.1.2, fun hlt => ?_⟩
          have h2 := hc.2; rw [if_pos (Nat.blt_eq.mpr hlt), Nat.ble_eq] at h2; exact h2
        · exact ih hok d (by omega)
      · rw [if_neg hc] at hok; simp at hok
  exact h 233 checkDebitAll_ok

theorem debitAt_le_sufMax {d1 d2 : ℕ} (h12 : d1 ≤ d2) (h2 : d2 < 233) :
    debitAt d2 ≤ debitSufMaxFlat d1 := by
  have hanti : ∀ step, d1 + step < 233 → debitSufMaxFlat (d1 + step) ≤ debitSufMaxFlat d1 := by
    intro step; induction step with
    | zero => intro _; exact le_rfl
    | succ m ih =>
      intro hlt
      exact ((checkDebitAll_sound (d1 + m) (by omega)).2.2 (by omega)).trans (ih (by omega))
  have h1 := (checkDebitAll_sound d2 h2).1
  have h2le := (checkDebitAll_sound d2 h2).2.1
  have heq : d1 + (d2 - d1) = d2 := by omega
  have h3 := hanti (d2 - d1) (by omega)
  rw [heq] at h3
  omega

-- `ratioKnotFlat` = `ratioKnotNat`, strictly increasing, `ratioKnotFlat 0 = 0`, `ratioKnotFlat 44 = 256`
def checkRatioKnotAll : ℕ → Bool
  | 0 => true
  | k + 1 =>
    let ok := Nat.beq (ratioKnotFlat k) (ratioKnotNat k) &&
      (if Nat.blt k 44 then Nat.blt (ratioKnotFlat k) (ratioKnotFlat (Nat.add k 1)) else true)
    if ok then checkRatioKnotAll k else false

private theorem checkRatioKnotAll_ok : checkRatioKnotAll 45 = true := by decide +kernel

theorem ratioKnotFlat_spec (k : ℕ) (hk : k < 45) :
    ratioKnotFlat k = ratioKnotNat k ∧ (k < 44 → ratioKnotFlat k < ratioKnotFlat (k + 1)) := by
  have h : ∀ n, checkRatioKnotAll n = true → ∀ j < n,
      ratioKnotFlat j = ratioKnotNat j ∧ (j < 44 → ratioKnotFlat j < ratioKnotFlat (j + 1)) := by
    intro n; induction n with
    | zero => intro _ j hj; omega
    | succ m ih =>
      intro hok j hj; unfold checkRatioKnotAll at hok; dsimp only at hok
      set ok := (Nat.beq (ratioKnotFlat m) (ratioKnotNat m) &&
        (if Nat.blt m 44 then Nat.blt (ratioKnotFlat m) (ratioKnotFlat (Nat.add m 1)) else true))
      by_cases hc : ok = true
      · rw [if_pos hc] at hok
        by_cases hjm : j = m
        · subst hjm
          unfold ok at hc
          simp only [Bool.and_eq_true, Nat.beq_eq] at hc
          refine ⟨hc.1, fun hlt => ?_⟩
          have h2 := hc.2; rw [if_pos (Nat.blt_eq.mpr hlt), Nat.blt_eq] at h2; exact h2
        · exact ih hok j (by omega)
      · rw [if_neg hc] at hok; simp at hok
  exact h 45 checkRatioKnotAll_ok k hk

theorem ratioKnotFlat_mono {k1 k2 : ℕ} (h12 : k1 ≤ k2) (h2 : k2 < 45) :
    ratioKnotFlat k1 ≤ ratioKnotFlat k2 := by
  have hgen : ∀ step, k1 + step < 45 → ratioKnotFlat k1 ≤ ratioKnotFlat (k1 + step) := by
    intro step; induction step with
    | zero => intro _; exact le_rfl
    | succ m ih =>
      intro hlt
      exact (ih (by omega)).trans (Nat.le_of_lt ((ratioKnotFlat_spec (k1 + m) (by omega)).2 (by omega)))
  have heq : k1 + (k2 - k1) = k2 := by omega
  rw [← heq]; exact hgen (k2 - k1) (by omega)

-- `knotRateFlat` monotonicity: antitone in `dOff`, monotone in `k`, and `K(d, k)*r_{k+1} ≥ K(d, k+1)*r_k`
def checkKnotMonoRow (wCur wNext : ℕ) : ℕ → Bool
  | 0 => true
  | k + 1 =>
    let c0 := Nat.mod (Nat.shiftRight wCur (Nat.mul k 26)) 67108864
    let n0 := Nat.mod (Nat.shiftRight wNext (Nat.mul k 26)) 67108864
    let okD := Nat.ble n0 c0
    let okK := if Nat.blt k 44 then
      let c1 := Nat.mod (Nat.shiftRight wCur (Nat.mul (Nat.add k 1) 26)) 67108864
      let r0 := ratioKnotFlat k
      let r1 := ratioKnotFlat (Nat.add k 1)
      Nat.ble c0 c1 && Nat.ble (Nat.mul c1 r0) (Nat.mul c0 r1)
    else true
    if okD && okK then checkKnotMonoRow wCur wNext k else false

def checkKnotMonoAll : ℕ → Bool
  | 0 => true
  | d + 1 =>
    let wCur := knotRateWordFlat d
    let wNext := if Nat.blt d 232 then knotRateWordFlat (Nat.add d 1) else wCur
    if checkKnotMonoRow wCur wNext 45 then checkKnotMonoAll d else false

private theorem checkKnotMonoAll_ok : checkKnotMonoAll 233 = true := by decide +kernel

private theorem checkKnotMonoRow_sound (wCur wNext : ℕ) :
    ∀ n, checkKnotMonoRow wCur wNext n = true →
      ∀ k < n,
        Nat.mod (Nat.shiftRight wNext (Nat.mul k 26)) 67108864 ≤
          Nat.mod (Nat.shiftRight wCur (Nat.mul k 26)) 67108864 ∧
        (k < 44 →
          Nat.mod (Nat.shiftRight wCur (Nat.mul k 26)) 67108864 ≤
            Nat.mod (Nat.shiftRight wCur (Nat.mul (k + 1) 26)) 67108864 ∧
          Nat.mod (Nat.shiftRight wCur (Nat.mul (k + 1) 26)) 67108864 * ratioKnotFlat k ≤
            Nat.mod (Nat.shiftRight wCur (Nat.mul k 26)) 67108864 * ratioKnotFlat (k + 1)) := by
  intro n; induction n with
  | zero => intro _ k hk; omega
  | succ m ih =>
    intro hok k hk; unfold checkKnotMonoRow at hok; dsimp only at hok
    set c0 := Nat.mod (Nat.shiftRight wCur (Nat.mul m 26)) 67108864
    set n0 := Nat.mod (Nat.shiftRight wNext (Nat.mul m 26)) 67108864
    set okK := if Nat.blt m 44 then
      let c1 := Nat.mod (Nat.shiftRight wCur (Nat.mul (Nat.add m 1) 26)) 67108864
      let r0 := ratioKnotFlat m
      let r1 := ratioKnotFlat (Nat.add m 1)
      Nat.ble c0 c1 && Nat.ble (Nat.mul c1 r0) (Nat.mul c0 r1)
    else true
    by_cases hc : (Nat.ble n0 c0 && okK) = true
    · rw [if_pos hc] at hok
      by_cases hkm : k = m
      · subst hkm
        simp only [Bool.and_eq_true, Nat.ble_eq] at hc
        refine ⟨hc.1, fun hlt => ?_⟩
        have h2 := hc.2
        unfold okK at h2
        rw [if_pos (Nat.blt_eq.mpr hlt), Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq] at h2
        exact h2
      · exact ih hok k (by omega)
    · rw [if_neg hc] at hok; simp at hok

theorem knotRateFlat_mono_props (dOff k : ℕ) (hd : dOff < 233) (hk : k < 45) :
    (dOff < 232 → knotRateFlat (dOff + 1) k ≤ knotRateFlat dOff k) ∧
    (k < 44 → knotRateFlat dOff k ≤ knotRateFlat dOff (k + 1) ∧
      knotRateFlat dOff (k + 1) * ratioKnotFlat k ≤ knotRateFlat dOff k * ratioKnotFlat (k + 1)) := by
  have hall : ∀ n, checkKnotMonoAll n = true → ∀ d < n,
      checkKnotMonoRow (knotRateWordFlat d) (if Nat.blt d 232 then knotRateWordFlat (Nat.add d 1) else knotRateWordFlat d) 45 = true := by
    intro n; induction n with
    | zero => intro _ d hd'; omega
    | succ m ih =>
      intro hok d hd'; unfold checkKnotMonoAll at hok; dsimp only at hok
      set wNext := if Nat.blt m 232 then knotRateWordFlat (Nat.add m 1) else knotRateWordFlat m
      by_cases hc : checkKnotMonoRow (knotRateWordFlat m) wNext 45 = true
      · rw [if_pos hc] at hok
        by_cases hdm : d = m; · subst hdm; exact hc
        · exact ih hok d (by omega)
      · rw [if_neg hc] at hok; simp at hok
  have hrow := checkKnotMonoRow_sound _ _ 45 (hall 233 checkKnotMonoAll_ok dOff hd) k hk
  refine ⟨fun hlt => ?_, hrow.2⟩
  have h1 := hrow.1
  rw [if_pos (Nat.blt_eq.mpr hlt)] at h1
  exact h1

theorem knotRateFlat_d_antitone {d1 d2 k : ℕ} (h12 : d1 ≤ d2) (h2 : d2 < 233) (hk : k < 45) :
    knotRateFlat d2 k ≤ knotRateFlat d1 k := by
  have hgen : ∀ step, d1 + step < 233 → knotRateFlat (d1 + step) k ≤ knotRateFlat d1 k := by
    intro step; induction step with
    | zero => intro _; exact le_rfl
    | succ m ih =>
      intro hlt
      exact ((knotRateFlat_mono_props (d1 + m) k (by omega) hk).1 (by omega)).trans (ih (by omega))
  have heq : d1 + (d2 - d1) = d2 := by omega
  rw [← heq]; exact hgen (d2 - d1) (by omega)

-- `rowSpecFlat` = `rowSpecNat` and monotonicity across `r = 0..28`
def checkRowSpecFlat : ℕ → Bool
  | 0 => true
  | r + 1 =>
    let okEq :=
      Nat.beq (rowLoFlat r) (rowLoM r) &&
      Nat.beq (rowHiFlat r) (rowHiM r) &&
      Nat.beq (rowQUFlat r) (rowQU r) &&
      Nat.beq (rowReachFlat r) (rowReach128 r) &&
      Nat.beq (rowBrFlat r) (rowBrU r)
    let okMono := if Nat.blt r 28 then
      Nat.ble (rowLoFlat r) (rowLoFlat (Nat.add r 1)) &&
      Nat.ble (rowHiFlat r) (rowHiFlat (Nat.add r 1)) &&
      Nat.ble (rowQUFlat (Nat.add r 1)) (rowQUFlat r) &&
      Nat.ble (rowReachFlat (Nat.add r 1)) (rowReachFlat r) &&
      Nat.ble (rowBrFlat (Nat.add r 1)) (rowBrFlat r)
    else true
    if okEq && okMono then checkRowSpecFlat r else false

private theorem checkRowSpecFlat_ok : checkRowSpecFlat 29 = true := by decide +kernel

theorem rowSpecFlat_spec (r : ℕ) (hr : r < 29) :
    (rowLoFlat r = rowLoM r ∧ rowHiFlat r = rowHiM r ∧ rowQUFlat r = rowQU r ∧
      rowReachFlat r = rowReach128 r ∧ rowBrFlat r = rowBrU r) ∧
    (r < 28 → rowLoFlat r ≤ rowLoFlat (r + 1) ∧ rowHiFlat r ≤ rowHiFlat (r + 1) ∧
      rowQUFlat (r + 1) ≤ rowQUFlat r ∧ rowReachFlat (r + 1) ≤ rowReachFlat r ∧
      rowBrFlat (r + 1) ≤ rowBrFlat r) := by
  have h : ∀ n, checkRowSpecFlat n = true → ∀ k < n,
      (rowLoFlat k = rowLoM k ∧ rowHiFlat k = rowHiM k ∧ rowQUFlat k = rowQU k ∧
        rowReachFlat k = rowReach128 k ∧ rowBrFlat k = rowBrU k) ∧
      (k < 28 → rowLoFlat k ≤ rowLoFlat (k + 1) ∧ rowHiFlat k ≤ rowHiFlat (k + 1) ∧
        rowQUFlat (k + 1) ≤ rowQUFlat k ∧ rowReachFlat (k + 1) ≤ rowReachFlat k ∧
        rowBrFlat (k + 1) ≤ rowBrFlat k) := by
    intro n; induction n with
    | zero => intro _ k hk; omega
    | succ m ih =>
      intro hok k hk; unfold checkRowSpecFlat at hok; dsimp only at hok
      set okEq := Nat.beq (rowLoFlat m) (rowLoM m) && Nat.beq (rowHiFlat m) (rowHiM m) &&
        Nat.beq (rowQUFlat m) (rowQU m) && Nat.beq (rowReachFlat m) (rowReach128 m) && Nat.beq (rowBrFlat m) (rowBrU m)
      set okMono := if Nat.blt m 28 then
        Nat.ble (rowLoFlat m) (rowLoFlat (Nat.add m 1)) && Nat.ble (rowHiFlat m) (rowHiFlat (Nat.add m 1)) &&
        Nat.ble (rowQUFlat (Nat.add m 1)) (rowQUFlat m) && Nat.ble (rowReachFlat (Nat.add m 1)) (rowReachFlat m) &&
        Nat.ble (rowBrFlat (Nat.add m 1)) (rowBrFlat m)
      else true
      by_cases hc : (okEq && okMono) = true
      · rw [if_pos hc] at hok
        by_cases hkm : k = m
        · subst hkm
          rw [Bool.and_eq_true] at hc
          have h1 := hc.1; unfold okEq at h1; simp only [Bool.and_eq_true, Nat.beq_eq] at h1
          refine ⟨⟨h1.1.1.1.1, h1.1.1.1.2, h1.1.1.2, h1.1.2, h1.2⟩, fun hlt => ?_⟩
          have h2 := hc.2; unfold okMono at h2
          rw [if_pos (Nat.blt_eq.mpr hlt)] at h2
          simp only [Bool.and_eq_true, Nat.ble_eq] at h2
          exact ⟨h2.1.1.1.1, h2.1.1.1.2, h2.1.1.2, h2.1.2, h2.2⟩
        · exact ih hok k (by omega)
      · rw [if_neg hc] at hok; simp at hok
  exact h 29 checkRowSpecFlat_ok r hr

theorem rowSpecFlat_mono {r1 r2 : ℕ} (h12 : r1 ≤ r2) (h2 : r2 < 29) :
    rowLoFlat r1 ≤ rowLoFlat r2 ∧ rowHiFlat r1 ≤ rowHiFlat r2 ∧
    rowQUFlat r2 ≤ rowQUFlat r1 ∧ rowReachFlat r2 ≤ rowReachFlat r1 ∧
    rowBrFlat r2 ≤ rowBrFlat r1 := by
  have hgen : ∀ step, r1 + step < 29 →
      rowLoFlat r1 ≤ rowLoFlat (r1 + step) ∧ rowHiFlat r1 ≤ rowHiFlat (r1 + step) ∧
      rowQUFlat (r1 + step) ≤ rowQUFlat r1 ∧ rowReachFlat (r1 + step) ≤ rowReachFlat r1 ∧
      rowBrFlat (r1 + step) ≤ rowBrFlat r1 := by
    intro step; induction step with
    | zero => intro _; exact ⟨le_rfl, le_rfl, le_rfl, le_rfl, le_rfl⟩
    | succ m ih =>
      intro hlt
      have h1 := ih (by omega)
      have h2' := (rowSpecFlat_spec (r1 + m) (by omega)).2 (by omega)
      exact ⟨h1.1.trans h2'.1, h1.2.1.trans h2'.2.1, h2'.2.2.1.trans h1.2.2.1,
             h2'.2.2.2.1.trans h1.2.2.2.1, h2'.2.2.2.2.trans h1.2.2.2.2⟩
  have heq : r1 + (r2 - r1) = r2 := by omega
  rw [← heq]; exact hgen (r2 - r1) (by omega)

/-! ### Section 2: Word-shared verifier for `dpMin0` against `dpTree` & `L1..L5` bottom-up -/

def dpRaw (idx r p x : ℕ) : ℕ :=
  let word := dpTree.get 4096 (Nat.add (Nat.mul idx 8) (Nat.div r 4))
  Nat.mod (Nat.shiftRight word
    (Nat.mul (Nat.add (Nat.mul (Nat.add (Nat.mul (Nat.mod r 4) 12) p) 4) x) 27)) 134217728

def dpMinShift (v : ℕ) : ℕ := Nat.add (Nat.mul v 32768) 723200000000

theorem dpShiftNat_eq_dpMinShift (idx r p x : ℕ) :
    dpShiftNat idx r p x = dpMinShift (dpRaw idx r p x) := rfl

theorem dpMinShift_mono {a b : ℕ} (h : a ≤ b) : dpMinShift a ≤ dpMinShift b := by
  unfold dpMinShift; simp only [nat_add_dm, nat_mul_dm]; omega

def checkDpMin0Tags (cellW dpWord rm : ℕ) : ℕ → Bool
  | 0 => true
  | p + 1 =>
    let mv := Nat.mod (Nat.shiftRight cellW (Nat.mul p 27)) 134217728
    let base := Nat.mul (Nat.add (Nat.mul rm 12) p) 4
    let v0 := Nat.mod (Nat.shiftRight dpWord (Nat.mul base 27)) 134217728
    let v1 := Nat.mod (Nat.shiftRight dpWord (Nat.mul (Nat.add base 1) 27)) 134217728
    let v2 := Nat.mod (Nat.shiftRight dpWord (Nat.mul (Nat.add base 2) 27)) 134217728
    let v3 := Nat.mod (Nat.shiftRight dpWord (Nat.mul (Nat.add base 3) 27)) 134217728
    if Nat.ble mv v0 && Nat.ble mv v1 && Nat.ble mv v2 && Nat.ble mv v3 then
      checkDpMin0Tags cellW dpWord rm p
    else false

def checkDpMin0Block4 (idx base r0 : ℕ) : Bool :=
  let dpWord := dpTree.get 4096 (Nat.add base (Nat.div r0 4))
  checkDpMin0Tags (dpMin0CellWord idx r0) dpWord 0 12 &&
  checkDpMin0Tags (dpMin0CellWord idx (Nat.add r0 1)) dpWord 1 12 &&
  checkDpMin0Tags (dpMin0CellWord idx (Nat.add r0 2)) dpWord 2 12 &&
  checkDpMin0Tags (dpMin0CellWord idx (Nat.add r0 3)) dpWord 3 12

def checkDpMin0Row (idx : ℕ) : Bool :=
  let base := Nat.mul idx 8
  checkDpMin0Block4 idx base 0 &&
  checkDpMin0Block4 idx base 4 &&
  checkDpMin0Block4 idx base 8 &&
  checkDpMin0Block4 idx base 12 &&
  checkDpMin0Block4 idx base 16 &&
  checkDpMin0Block4 idx base 20 &&
  checkDpMin0Block4 idx base 24 &&
  checkDpMin0Tags (dpMin0CellWord idx 28) (dpTree.get 4096 (Nat.add base 7)) 0 12

def checkDpMin0Range (idx0 : ℕ) : ℕ → Bool
  | 0 => true
  | cnt + 1 => if checkDpMin0Row (Nat.add idx0 cnt) then checkDpMin0Range idx0 cnt else false

private theorem checkDpMin0Tags_sound (idx r cellW dpWord rm : ℕ)
    (hcell : cellW = dpMin0CellWord idx r)
    (hdp : dpWord = dpTree.get 4096 (Nat.add (Nat.mul idx 8) (Nat.div r 4)))
    (hrm : rm = Nat.mod r 4) :
    ∀ n, checkDpMin0Tags cellW dpWord rm n = true →
      ∀ p < n, ∀ x < 4, dpMin0At idx r p ≤ dpRaw idx r p x := by
  subst hcell; subst hdp; subst hrm
  intro n
  induction n with
  | zero => intro _ p hp; omega
  | succ m ih =>
    intro hok p hp x hx
    unfold checkDpMin0Tags at hok; dsimp only at hok
    split_ifs at hok with hc
    by_cases hpm : p = m
    · subst hpm
      simp only [Bool.and_eq_true, Nat.ble_eq] at hc
      have hcases : x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 := by omega
      rcases hcases with rfl | rfl | rfl | rfl
      · exact hc.1.1.1
      · exact hc.1.1.2
      · exact hc.1.2
      · exact hc.2
    · exact ih hok p (by omega) x hx

private theorem checkDpMin0Block4_sound (idx r0 : ℕ) (hdiv : r0 % 4 = 0)
    (hok : checkDpMin0Block4 idx (Nat.mul idx 8) r0 = true) (r : ℕ) (h1 : r0 ≤ r) (h2 : r < r0 + 4) :
    ∀ p < 12, ∀ x < 4, dpMin0At idx r p ≤ dpRaw idx r p x := by
  unfold checkDpMin0Block4 at hok; simp only [Bool.and_eq_true] at hok
  have hd : Nat.div r0 4 = Nat.div r 4 := by change r0 / 4 = r / 4; omega
  have hcases : r = r0 ∨ r = r0 + 1 ∨ r = r0 + 2 ∨ r = r0 + 3 := by omega
  rcases hcases with rfl | rfl | rfl | rfl
  · exact checkDpMin0Tags_sound idx r _ _ 0 rfl (by rw [hd]) (by change 0 = r % 4; omega) 12 hok.1.1.1
  · exact checkDpMin0Tags_sound idx (r0 + 1) _ _ 1 rfl (by rw [hd]) (by change 1 = (r0 + 1) % 4; omega) 12 hok.1.1.2
  · exact checkDpMin0Tags_sound idx (r0 + 2) _ _ 2 rfl (by rw [hd]) (by change 2 = (r0 + 2) % 4; omega) 12 hok.1.2
  · exact checkDpMin0Tags_sound idx (r0 + 3) _ _ 3 rfl (by rw [hd]) (by change 3 = (r0 + 3) % 4; omega) 12 hok.2

theorem checkDpMin0Range_sound (idx0 cnt : ℕ) (hok : checkDpMin0Range idx0 cnt = true)
    (idx : ℕ) (h1 : idx0 ≤ idx) (h2 : idx < idx0 + cnt) (r : ℕ) (hr : r < 29) (p : ℕ) (hp : p < 12) (x : ℕ) (hx : x < 4) :
    dpMin0At idx r p ≤ dpRaw idx r p x := by
  have hrow : checkDpMin0Row idx = true := by
    suffices ∀ m, checkDpMin0Range idx0 m = true → ∀ k, idx0 ≤ k → k < idx0 + m → checkDpMin0Row k = true from
      this cnt hok idx h1 h2
    intro m; induction m with
    | zero => intro _ k hk1 hk2; omega
    | succ s ih =>
      intro h k hk1 hk2; unfold checkDpMin0Range at h; split_ifs at h with hc
      by_cases hks : k = idx0 + s; · subst hks; exact hc
      · exact ih h k hk1 (by omega)
  unfold checkDpMin0Row at hrow; dsimp only at hrow; simp only [Bool.and_eq_true] at hrow
  by_cases h0 : r < 4; · exact checkDpMin0Block4_sound idx 0 rfl hrow.1.1.1.1.1.1.1 r (by omega) h0 p hp x hx
  by_cases h1' : r < 8; · exact checkDpMin0Block4_sound idx 4 rfl hrow.1.1.1.1.1.1.2 r (by omega) h1' p hp x hx
  by_cases h2' : r < 12; · exact checkDpMin0Block4_sound idx 8 rfl hrow.1.1.1.1.1.2 r (by omega) h2' p hp x hx
  by_cases h3 : r < 16; · exact checkDpMin0Block4_sound idx 12 rfl hrow.1.1.1.1.2 r (by omega) h3 p hp x hx
  by_cases h4 : r < 20; · exact checkDpMin0Block4_sound idx 16 rfl hrow.1.1.1.2 r (by omega) h4 p hp x hx
  by_cases h5 : r < 24; · exact checkDpMin0Block4_sound idx 20 rfl hrow.1.1.2 r (by omega) h5 p hp x hx
  by_cases h6 : r < 28; · exact checkDpMin0Block4_sound idx 24 rfl hrow.1.2 r (by omega) h6 p hp x hx
  have h28 : r = 28 := by omega
  subst h28
  exact checkDpMin0Tags_sound idx 28 _ _ 0 rfl rfl rfl 12 hrow.2 p hp x hx

/-! ### Section 3: Bottom-up 2×2 coarsening verifier for `L1..L5` -/

def checkTagsLe2 (wCur wChild : ℕ) : ℕ → Bool
  | 0 => true
  | p + 1 =>
    if Nat.ble (Nat.mod (Nat.shiftRight wCur (Nat.mul p 27)) 134217728)
               (Nat.mod (Nat.shiftRight wChild (Nat.mul p 27)) 134217728) then
      checkTagsLe2 wCur wChild p
    else false

private theorem checkTagsLe2_sound (wCur wChild : ℕ) :
    ∀ n, checkTagsLe2 wCur wChild n = true →
      ∀ p < n, Nat.mod (Nat.shiftRight wCur (Nat.mul p 27)) 134217728 ≤
               Nat.mod (Nat.shiftRight wChild (Nat.mul p 27)) 134217728 := by
  intro n; induction n with
  | zero => intro _ p hp; omega
  | succ m ih =>
    intro hok p hp; unfold checkTagsLe2 at hok; split_ifs at hok with hc
    by_cases hpm : p = m; · subst hpm; exact Nat.ble_eq.mp hc
    · exact ih hok p (by omega)

def checkCoarsenCell (fPrev fCur : ℕ → ℕ → ℕ) (niPrev nrPrev bi br : ℕ) : Bool :=
  let wC := fCur bi br
  let i0 := Nat.mul 2 bi
  let i1 := Nat.add i0 1
  let r0 := Nat.mul 2 br
  let r1 := Nat.add r0 1
  checkTagsLe2 wC (fPrev i0 r0) 12 &&
  (if Nat.blt r1 nrPrev then checkTagsLe2 wC (fPrev i0 r1) 12 else true) &&
  (if Nat.blt i1 niPrev then
    checkTagsLe2 wC (fPrev i1 r0) 12 &&
    (if Nat.blt r1 nrPrev then checkTagsLe2 wC (fPrev i1 r1) 12 else true)
  else true)

def checkCoarsenRow (fPrev fCur : ℕ → ℕ → ℕ) (niPrev nrPrev bi : ℕ) : ℕ → Bool
  | 0 => true
  | br + 1 => if checkCoarsenCell fPrev fCur niPrev nrPrev bi br then checkCoarsenRow fPrev fCur niPrev nrPrev bi br else false

def checkCoarsenAll (fPrev fCur : ℕ → ℕ → ℕ) (niPrev nrPrev nrCur : ℕ) : ℕ → Bool
  | 0 => true
  | bi + 1 => if checkCoarsenRow fPrev fCur niPrev nrPrev bi nrCur then checkCoarsenAll fPrev fCur niPrev nrPrev nrCur bi else false

theorem checkCoarsenAll_sound (fPrev fCur : ℕ → ℕ → ℕ) (niPrev nrPrev niCur nrCur : ℕ)
    (hok : checkCoarsenAll fPrev fCur niPrev nrPrev nrCur niCur = true)
    (bi br i r p : ℕ) (hbi : bi < niCur) (hbr : br < nrCur)
    (hi0 : 2 * bi ≤ i) (hi1 : i < 2 * (bi + 1)) (hini : i < niPrev)
    (hr0 : 2 * br ≤ r) (hr1 : r < 2 * (br + 1)) (hrnr : r < nrPrev) (hp : p < 12) :
    Nat.mod (Nat.shiftRight (fCur bi br) (Nat.mul p 27)) 134217728 ≤
      Nat.mod (Nat.shiftRight (fPrev i r) (Nat.mul p 27)) 134217728 := by
  have hcell : checkCoarsenCell fPrev fCur niPrev nrPrev bi br = true := by
    have hrow : checkCoarsenRow fPrev fCur niPrev nrPrev bi nrCur = true := by
      suffices ∀ n, checkCoarsenAll fPrev fCur niPrev nrPrev nrCur n = true →
          ∀ k < n, checkCoarsenRow fPrev fCur niPrev nrPrev k nrCur = true from
        this niCur hok bi hbi
      intro n; induction n with
      | zero => intro _ k hk; omega
      | succ m ih =>
        intro h k hk; unfold checkCoarsenAll at h; split_ifs at h with hc
        by_cases hkm : k = m; · subst hkm; exact hc
        · exact ih h k (by omega)
    suffices ∀ n, checkCoarsenRow fPrev fCur niPrev nrPrev bi n = true →
        ∀ k < n, checkCoarsenCell fPrev fCur niPrev nrPrev bi k = true from
      this nrCur hrow br hbr
    intro n; induction n with
    | zero => intro _ k hk; omega
    | succ m ih =>
      intro h k hk; unfold checkCoarsenRow at h; split_ifs at h with hc
      by_cases hkm : k = m; · subst hkm; exact hc
      · exact ih h k (by omega)
  unfold checkCoarsenCell at hcell; dsimp only at hcell
  simp only [Bool.and_eq_true, nat_add_dm, nat_mul_dm] at hcell
  have hic : i = 2 * bi ∨ i = 2 * bi + 1 := by omega
  have hrc : r = 2 * br ∨ r = 2 * br + 1 := by omega
  rcases hic with rfl | rfl <;> rcases hrc with rfl | rfl
  · exact checkTagsLe2_sound _ _ 12 hcell.1.1 p hp
  · have h := hcell.1.2; rw [if_pos (Nat.blt_eq.mpr hrnr)] at h
    exact checkTagsLe2_sound _ _ 12 h p hp
  · have h := hcell.2; rw [if_pos (Nat.blt_eq.mpr hini), Bool.and_eq_true] at h
    exact checkTagsLe2_sound _ _ 12 h.1 p hp
  · have h := hcell.2; rw [if_pos (Nat.blt_eq.mpr hini), Bool.and_eq_true] at h
    have h2 := h.2; rw [if_pos (Nat.blt_eq.mpr hrnr)] at h2
    exact checkTagsLe2_sound _ _ 12 h2 p hp

end Witsenhausen.Anchor.Discharge.CenterTable
