import Discharge.CenterTable.Symmetry
import Discharge.CenterTable.StartEndData

/-! Pure-`Nat` kernel-verifiable checkers and soundness theorems for:
- `start` and `priorJR_valid` (`192 ≤ j < 912`, plus analytic `j < 192` and `j ≥ 912`)
- `endL` and `closedIR_valid` (`0 ≤ i < 912`)
- `finish` and `endR` via reflection symmetry
- 100% of `D.short i j = false` cases of `pair` (via 2-group 1D prefix-min, 3648 ops)
- 100% of `j - i > 368` cases of `stepL` (via 1-group 1D prefix-min, 543 ops). -/

open Set
open scoped Classical
open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid
open Witsenhausen.Anchor.Mesh
open Witsenhausen.Anchor.Tariff

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem nat_add_eq' (a b : ℕ) : Nat.add a b = a + b := rfl
private theorem nat_mul_eq' (a b : ℕ) : Nat.mul a b = a * b := rfl
private theorem nat_sub_eq' (a b : ℕ) : Nat.sub a b = a - b := rfl
private theorem nat_div_eq' (a b : ℕ) : Nat.div a b = a / b := rfl

/-! ### Section 1: Pure-`Nat` shifted encodings (offset `4 * 10^12`) -/

def limitInt : ℤ := -1214352437184

theorem limitInt_ge : 0.166923 - baseline ≤ (limitInt : ℝ) / 2 ^ 43 := by
  unfold baseline limitInt
  norm_num

def closedIRRaw (i r : ℕ) : ℕ :=
  Nat.mod (Nat.shiftRight (closedRowWord i) (Nat.mul r 42)) 4398046511104

theorem closedIRAt_eq_raw (i r : ℕ) :
    closedIRAt i r = (closedIRRaw i r : ℤ) - 2199023255552 := rfl

def dpShiftNat (idx r p x : ℕ) : ℕ :=
  let word := dpTree.get 4096 (Nat.add (Nat.mul idx 8) (Nat.div r 4))
  let v := Nat.mod (Nat.shiftRight word
    (Nat.mul (Nat.add (Nat.mul (Nat.add (Nat.mul (Nat.mod r 4) 12) p) 4) x) 27)) 134217728
  Nat.add (Nat.mul v 32768) 723200000000

theorem dpShiftNat_eq (idx r p x : ℕ) :
    (dpShiftNat idx r p x : ℤ) = dpLookup idx r p x + 4000000000000 := by
  unfold dpShiftNat dpLookup
  dsimp only
  set v := Nat.mod (Nat.shiftRight (dpTree.get 4096 (Nat.add (Nat.mul idx 8) (Nat.div r 4)))
    (Nat.mul (Nat.add (Nat.mul (Nat.add (Nat.mul (Nat.mod r 4) 12) p) 4) x) 27)) 134217728
  change ((v * 32768 + 723200000000 : ℕ) : ℤ) = (Int.ofNat v - 100000000) * 32768 + 4000000000000
  have hv : Int.ofNat v = (v : ℤ) := rfl
  rw [hv]; push_cast; ring

def leftShiftNat (i r p x : ℕ) : ℕ :=
  if Nat.blt i 192 then
    let cm := cumMass192Tree.get 128 i
    Nat.sub 4000000000000 (Nat.add (Nat.div (Nat.add (Nat.mul 124928 cm) 24) 25) i)
  else
    dpShiftNat (Nat.sub i 192) r p x

private theorem leftBaseInt_bound (i : ℕ) (hi : i < 192) :
    Nat.add (Nat.div (Nat.add (Nat.mul 124928 (cumMass192Tree.get 128 i)) 24) 25) i ≤ 4000000000000 := by
  have hcheck : (List.range 192).all (fun k =>
      Nat.ble (Nat.add (Nat.div (Nat.add (Nat.mul 124928 (cumMass192Tree.get 128 k)) 24) 25) k) 4000000000000) = true := by
    decide +kernel
  exact Nat.ble_eq.mp (List.all_eq_true.mp hcheck i (List.mem_range.mpr hi))

theorem D_L_eq_leftShiftNat (c : Cell) (hc : c.i.val < 912) (p : Tag) (x : Corner) :
    D.L c p x = ((leftShiftNat c.i.val c.j.val p.val x.val : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 := by
  unfold Table.L D leftAt leftShiftNat
  dsimp only
  by_cases h192 : c.i.val < 192
  · have hb : Nat.blt c.i.val 192 = true := Nat.blt_eq.mpr h192
    rw [hb]; simp only [↓reduceIte]
    unfold leftBaseInt; dsimp only
    have hbd := leftBaseInt_bound c.i.val h192
    set a := Nat.add (Nat.div (Nat.add (Nat.mul 124928 (cumMass192Tree.get 128 c.i.val)) 24) 25) c.i.val
    have hsub : ((Nat.sub 4000000000000 a : ℕ) : ℝ) = (4000000000000 : ℝ) - (a : ℝ) := by
      rw [nat_sub_eq', Nat.cast_sub hbd]; norm_num
    have hneg : ((Int.ofNat a).neg : ℝ) = -(a : ℝ) := by
      change ((-(a : ℤ) : ℤ) : ℝ) = -(a : ℝ); simp
    rw [Int.cast_natCast, hneg, hsub]; ring
  · have hb : Nat.blt c.i.val 192 = false := by
      rw [Bool.eq_false_iff]; intro h; exact h192 (Nat.blt_eq.mp h)
    have hb2 : Nat.blt c.i.val 912 = true := Nat.blt_eq.mpr hc
    rw [hb, hb2]; simp only [Bool.false_eq_true, ↓reduceIte]
    have hdp : ((dpShiftNat (Nat.sub c.i.val 192) c.j.val p.val x.val : ℤ) : ℝ) =
        (dpLookup (Nat.sub c.i.val 192) c.j.val p.val x.val : ℝ) + 4000000000000 := by
      exact_mod_cast dpShiftNat_eq (Nat.sub c.i.val 192) c.j.val p.val x.val
    rw [hdp]; ring

def rateAtNat (i p : ℕ) : ℕ :=
  let halfIdx := if Nat.blt i 832 then Nat.sub 831 i else Nat.sub i 832
  rateHalf halfIdx p

theorem rateAt_eq_rateAtNat (i : Fin 1664) (p : Tag) :
    rateAt i p = rateAtNat i.val p.val := rfl

def phUpInt (i hM p : ℕ) : ℕ :=
  Nat.div (Nat.add (Nat.mul (Nat.mul (rateAtNat i p) hM) 4194304) 124) 125

theorem D_ph_le_phUpInt (c : Cell) (p : Tag) (x : Corner) :
    D.p c p * D.h c x ≤ (phUpInt c.i.val (rowH c.j.val (cornerH x)) p.val : ℝ) / 2 ^ 43 := by
  rw [D_h_eq_rowH]
  unfold Table.p D phUpInt
  dsimp only
  rw [rateAt_eq_rateAtNat]
  set r := rateAtNat c.i.val p.val
  set h := rowH c.j.val (cornerH x)
  have hdiv : r * h * 4194304 ≤ 125 * ((r * h * 4194304 + 124) / 125) := by omega
  have hdivr : (r : ℝ) * h * 4194304 ≤ 125 * (((r * h * 4194304 + 124) / 125 : ℕ) : ℝ) := by
    exact_mod_cast hdiv
  have heq : Nat.div (Nat.add (Nat.mul (Nat.mul r h) 4194304) 124) 125 =
      (r * h * 4194304 + 124) / 125 := rfl
  rw [heq]
  linarith

/-! ### Section 2: Tiny 1D/2-Group Pure-`Nat` Separation for ALL `pair` Long & `stepL` Far (`j - i > 368`) -/

def closedGroupMinLoop (word : ℕ) : ℕ → ℕ → ℕ → ℕ
  | _, 0, cur => cur
  | r, cnt + 1, cur =>
    let v := Nat.mod (Nat.shiftRight word (Nat.mul r 42)) 4398046511104
    let cur' := if Nat.ble cur v then cur else v
    closedGroupMinLoop word (Nat.add r 1) cnt cur'

def closedGroupMin (i r0 cnt : ℕ) : ℕ :=
  closedGroupMinLoop (closedRowWord i) r0 cnt 4398046511104

private theorem closedGroupMinLoop_le (word : ℕ) :
    ∀ cnt r0 cur,
      (∀ r, r0 ≤ r → r < r0 + cnt →
        closedGroupMinLoop word r0 cnt cur ≤ Nat.mod (Nat.shiftRight word (Nat.mul r 42)) 4398046511104) ∧
      closedGroupMinLoop word r0 cnt cur ≤ cur := by
  intro cnt
  induction cnt with
  | zero => intro r0 cur; exact ⟨fun _ h1 h2 => by omega, le_rfl⟩
  | succ m ih =>
    intro r0 cur
    unfold closedGroupMinLoop
    dsimp only
    set v := Nat.mod (Nat.shiftRight word (Nat.mul r0 42)) 4398046511104
    set cur' := if Nat.ble cur v then cur else v
    have hcur'_le_cur : cur' ≤ cur := by
      unfold cur'
      by_cases h : cur ≤ v
      · rw [if_pos (Nat.ble_eq.mpr h)]
      · have hb : Nat.ble cur v = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb, if_neg Bool.false_ne_true]; omega
    have hcur'_le_v : cur' ≤ v := by
      unfold cur'
      by_cases h : cur ≤ v
      · rw [if_pos (Nat.ble_eq.mpr h)]; exact h
      · have hb : Nat.ble cur v = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb, if_neg Bool.false_ne_true]
    have hrec := ih (r0 + 1) cur'
    refine ⟨fun r hr1 hr2 => ?_, hrec.2.trans hcur'_le_cur⟩
    by_cases heq : r = r0
    · subst heq; exact hrec.2.trans hcur'_le_v
    · exact hrec.1 r (by omega) (by omega)

theorem closedGroupMin_le (i r0 cnt r : ℕ) (h1 : r0 ≤ r) (h2 : r < r0 + cnt) :
    closedGroupMin i r0 cnt ≤ closedIRRaw i r :=
  (closedGroupMinLoop_le (closedRowWord i) cnt r0 4398046511104).1 r h1 h2

def priorAllMinLoop (word : ℕ) : ℕ → ℕ → ℕ → ℕ
  | _, 0, cur => cur
  | r, cnt + 1, cur =>
    let v := Nat.mod (Nat.shiftRight word (Nat.mul r 40)) 1099511627776
    let cur' := if Nat.ble cur v then cur else v
    priorAllMinLoop word (Nat.add r 1) cnt cur'

def priorAllMin (j : ℕ) : ℕ :=
  priorAllMinLoop (priorRowWord j) 0 29 1099511627776

private theorem priorAllMinLoop_le (word : ℕ) :
    ∀ cnt r0 cur,
      (∀ r, r0 ≤ r → r < r0 + cnt →
        priorAllMinLoop word r0 cnt cur ≤ Nat.mod (Nat.shiftRight word (Nat.mul r 40)) 1099511627776) ∧
      priorAllMinLoop word r0 cnt cur ≤ cur := by
  intro cnt
  induction cnt with
  | zero => intro r0 cur; exact ⟨fun _ h1 h2 => by omega, le_rfl⟩
  | succ m ih =>
    intro r0 cur
    unfold priorAllMinLoop
    dsimp only
    set v := Nat.mod (Nat.shiftRight word (Nat.mul r0 40)) 1099511627776
    set cur' := if Nat.ble cur v then cur else v
    have hcur'_le_cur : cur' ≤ cur := by
      unfold cur'
      by_cases h : cur ≤ v
      · rw [if_pos (Nat.ble_eq.mpr h)]
      · have hb : Nat.ble cur v = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb, if_neg Bool.false_ne_true]; omega
    have hcur'_le_v : cur' ≤ v := by
      unfold cur'
      by_cases h : cur ≤ v
      · rw [if_pos (Nat.ble_eq.mpr h)]; exact h
      · have hb : Nat.ble cur v = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb, if_neg Bool.false_ne_true]
    have hrec := ih (r0 + 1) cur'
    refine ⟨fun r hr1 hr2 => ?_, hrec.2.trans hcur'_le_cur⟩
    by_cases heq : r = r0
    · subst heq; exact hrec.2.trans hcur'_le_v
    · exact hrec.1 r (by omega) (by omega)

theorem priorAllMin_le (j r : ℕ) (hr : r < 29) :
    priorAllMin j ≤ priorJRAt j r :=
  (priorAllMinLoop_le (priorRowWord j) 29 0 1099511627776).1 r (Nat.zero_le _) (by omega)

/-- 1-group check for ALL `j - i ≥ 369` in `stepL` (only 543 iterations!). -/
def checkFarStepLLoopAux (f g : ℕ → ℕ) : ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | rem + 1, k, pref =>
    let v := f k
    let pref' := if Nat.ble pref v then pref else v
    if Nat.ble 2199023255552 (Nat.add pref' (g (Nat.add k 369))) then
      checkFarStepLLoopAux f g rem (Nat.add k 1) pref'
    else false

def checkFarStepL : Bool :=
  checkFarStepLLoopAux (fun k => closedGroupMin k 0 29) priorAllMin 543 0 4398046511104

theorem checkFarStepL_ok : checkFarStepL = true := by decide +kernel

private theorem checkFarStepLLoopAux_sound (f g : ℕ → ℕ) :
    ∀ rem k pref,
      (∀ i < k, pref ≤ f i) →
      checkFarStepLLoopAux f g rem k pref = true →
      ∀ t, k ≤ t → t < k + rem → ∀ i ≤ t,
        2199023255552 ≤ f i + g (t + 369) := by
  intro rem
  induction rem with
  | zero => intro k pref _ _ t h1 h2; omega
  | succ m ih =>
    intro k pref hpref hok t ht1 ht2 i hit
    unfold checkFarStepLLoopAux at hok
    dsimp only at hok
    set v := f k
    set pref' := if Nat.ble pref v then pref else v
    have hpref' : ∀ i' ≤ k, pref' ≤ f i' := by
      intro i' hi'
      by_cases hle : pref ≤ v
      · have hpeq : pref' = pref := by unfold pref'; rw [if_pos (Nat.ble_eq.mpr hle)]
        rw [hpeq]; by_cases h : i' = k; · subst h; exact hle
        · exact hpref i' (by omega)
      · have hpeq : pref' = v := by
          unfold pref'
          have hb : Nat.ble pref v = false := by rw [Bool.eq_false_iff]; intro h'; exact hle (Nat.ble_eq.mp h')
          rw [hb, if_neg Bool.false_ne_true]
        rw [hpeq]; by_cases h : i' = k; · subst h; exact le_rfl
        · exact (le_of_not_ge hle).trans (hpref i' (by omega))
    by_cases hble : Nat.ble 2199023255552 (Nat.add pref' (g (Nat.add k 369))) = true
    · rw [if_pos hble] at hok
      by_cases htk : t = k
      · subst htk
        have h1 : 2199023255552 ≤ pref' + g (t + 369) := Nat.ble_eq.mp hble
        exact h1.trans (Nat.add_le_add_right (hpref' i hit) _)
      · exact ih (k + 1) pref' (fun i' hi' => hpref' i' (by omega)) hok t (by omega) (by omega) i hit
    · rw [if_neg hble] at hok; simp at hok

theorem stepL_of_gt_368
    (hclosed : ∀ c : Cell, c.i.val < 912 → ∃ p : Tag, ∀ x : Corner,
      (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x)
    (hprior : ∀ c : Cell, 192 ≤ c.i.val → c.i.val < 912 → ∀ q x,
      D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x)
    (i j : Cell) (hfol : i.follows j) (hj192 : 192 ≤ j.i.val) (hj912 : j.i.val < 912)
    (hgt : 368 < j.i.val - i.i.val) (q : Tag) :
    ∃ p, ∀ x y, D.L j q y ≤ D.L i p x + D.link i j x y + D.Q i j p q x y - D.p j q * D.h j y := by
  have hi912 : i.i.val < 912 := by omega
  have hsh : D.short i j = false := D_short_of_gt_368 hgt
  obtain ⟨p, hp⟩ := hclosed i hi912
  refine ⟨p, fun x y => ?_⟩
  rw [D_link_long_eq hfol hsh x y]
  have hQ := D_Q_nonneg i j p q x y
  have hpi := hp x
  have hpr := hprior j hj192 hj912 q y
  have hfar := checkFarStepLLoopAux_sound (fun k => closedGroupMin k 0 29) priorAllMin
    543 0 4398046511104 (fun _ h => by omega)
    checkFarStepL_ok (j.i.val - 369) (by omega) (by omega) i.i.val (by omega)
  have hjeq : j.i.val - 369 + 369 = j.i.val := by omega
  rw [hjeq] at hfar
  have h1 := closedGroupMin_le i.i.val 0 29 i.j.val (Nat.zero_le _) (by omega)
  have h2 := priorAllMin_le j.i.val j.j.val j.j.isLt
  have hsum_nat : 2199023255552 ≤ closedIRRaw i.i.val i.j.val + priorJRAt j.i.val j.j.val :=
    hfar.trans (Nat.add_le_add h1 h2)
  have hsum : (0 : ℝ) ≤ (closedIRAt i.i.val i.j.val : ℝ) + (priorJRAt j.i.val j.j.val : ℝ) := by
    rw [closedIRAt_eq_raw]
    have hz : (2199023255552 : ℝ) ≤ (closedIRRaw i.i.val i.j.val : ℝ) + (priorJRAt j.i.val j.j.val : ℝ) := by
      exact_mod_cast hsum_nat
    push_cast; linarith
  linarith

/-- 2-group check for ALL `D.short i j = false` pairs in `pair` (only 4 × ~700 = ~2800 iterations!). -/
def checkLongPairG2Loop (r1a r1cnt r2a r2cnt S : ℕ) : ℕ → ℕ → ℕ → Bool
  | 0, _, _ => true
  | rem + 1, k, pref =>
    let v := closedGroupMin k r1a r1cnt
    let pref' := if Nat.ble pref v then pref else v
    let ok1 := Nat.ble 3183694073920 (Nat.add pref' (closedGroupMin k r2a r2cnt))
    let m2 := Nat.sub S k
    let ok2 := if Nat.blt m2 912 then
      Nat.ble 3183694073920 (Nat.add pref' (closedGroupMin m2 r2a r2cnt))
    else true
    if ok1 && ok2 then checkLongPairG2Loop r1a r1cnt r2a r2cnt S rem (Nat.add k 1) pref' else false

def checkLongPairG2Pair (r1a r1cnt r2a r2cnt d0 : ℕ) : Bool :=
  let S := Nat.sub 1663 d0
  let cnt := if Nat.ble 912 (Nat.add (Nat.div S 2) 1) then 912 else Nat.add (Nat.div S 2) 1
  checkLongPairG2Loop r1a r1cnt r2a r2cnt S cnt 0 4398046511104

-- G = 2 groups: [0, 22) (min reach = rowReach128 21 = 513) and [22, 29) (min reach = rowReach128 28 = 434)
-- d0(0,0) = (513+513)/4 = 256, d0(0,1) = d0(1,0) = (513+434)/4 = 236, d0(1,1) = (434+434)/4 = 217
private theorem lp00_ok : checkLongPairG2Pair 0 22 0 22 256 = true := by decide +kernel
private theorem lp01_ok : checkLongPairG2Pair 0 22 22 7 236 = true := by decide +kernel
private theorem lp10_ok : checkLongPairG2Pair 22 7 0 22 236 = true := by decide +kernel
private theorem lp11_ok : checkLongPairG2Pair 22 7 22 7 217 = true := by decide +kernel

private theorem checkLongPairG2Loop_sound (r1a r1cnt r2a r2cnt S : ℕ) :
    ∀ rem k pref,
      (∀ i < k, pref ≤ closedGroupMin i r1a r1cnt) →
      checkLongPairG2Loop r1a r1cnt r2a r2cnt S rem k pref = true →
      ∀ t, k ≤ t → t < k + rem → ∀ i ≤ t,
        3183694073920 ≤ closedGroupMin i r1a r1cnt + closedGroupMin t r2a r2cnt ∧
        (S - t < 912 → 3183694073920 ≤ closedGroupMin i r1a r1cnt + closedGroupMin (S - t) r2a r2cnt) := by
  intro rem
  induction rem with
  | zero => intro k pref _ _ t h1 h2; omega
  | succ m ih =>
    intro k pref hpref hok t ht1 ht2 i hit
    unfold checkLongPairG2Loop at hok
    dsimp only at hok
    set v := closedGroupMin k r1a r1cnt
    set pref' := if Nat.ble pref v then pref else v
    have hpref' : ∀ i' ≤ k, pref' ≤ closedGroupMin i' r1a r1cnt := by
      intro i' hi'
      by_cases hle : pref ≤ v
      · have hpeq : pref' = pref := by unfold pref'; rw [if_pos (Nat.ble_eq.mpr hle)]
        rw [hpeq]; by_cases h : i' = k; · subst h; exact hle
        · exact hpref i' (by omega)
      · have hpeq : pref' = v := by
          unfold pref'
          have hb : Nat.ble pref v = false := by rw [Bool.eq_false_iff]; intro h'; exact hle (Nat.ble_eq.mp h')
          rw [hb, if_neg Bool.false_ne_true]
        rw [hpeq]; by_cases h : i' = k; · subst h; exact le_rfl
        · exact (le_of_not_ge hle).trans (hpref i' (by omega))
    by_cases hc : (Nat.ble 3183694073920 (Nat.add pref' (closedGroupMin k r2a r2cnt)) &&
        (if Nat.blt (Nat.sub S k) 912 then
          Nat.ble 3183694073920 (Nat.add pref' (closedGroupMin (Nat.sub S k) r2a r2cnt))
        else true)) = true
    · rw [if_pos hc] at hok
      by_cases htk : t = k
      · subst htk
        simp only [Bool.and_eq_true, Nat.ble_eq, nat_add_eq', nat_sub_eq'] at hc
        have h1 : 3183694073920 ≤ pref' + closedGroupMin t r2a r2cnt := hc.1
        refine ⟨h1.trans (Nat.add_le_add_right (hpref' i hit) _), fun hlt => ?_⟩
        have h2 := hc.2
        rw [if_pos (Nat.blt_eq.mpr hlt), Nat.ble_eq] at h2
        exact h2.trans (Nat.add_le_add_right (hpref' i hit) _)
      · exact ih (k + 1) pref' (fun i' hi' => hpref' i' (by omega)) hok t (by omega) (by omega) i hit
    · rw [if_neg hc] at hok; simp at hok

private theorem long_pair_g2_group (r1a r1cnt r2a r2cnt d0 : ℕ)
    (hok : checkLongPairG2Pair r1a r1cnt r2a r2cnt d0 = true)
    (r1 r2 : Fin 29) (hr1a : r1a ≤ r1.val) (hr1b : r1.val < r1a + r1cnt)
    (hr2a : r2a ≤ r2.val) (hr2b : r2.val < r2a + r2cnt)
    (i m : ℕ) (hm912 : m < 912) (him : i ≤ m) (hlong : i + m + d0 ≤ 1663) :
    limitInt ≤ closedIRAt i r1.val + closedIRAt m r2.val := by
  unfold checkLongPairG2Pair at hok
  dsimp only at hok
  set S := 1663 - d0
  set cnt := if Nat.ble 912 (Nat.add (Nat.div S 2) 1) then 912 else Nat.add (Nat.div S 2) 1
  have hcnt_ge1 : min 912 (S / 2 + 1) ≤ cnt := by
    unfold cnt
    simp only [nat_add_eq', nat_div_eq']
    by_cases h : 912 ≤ S / 2 + 1
    · rw [if_pos (Nat.ble_eq.mpr h)]; omega
    · have hb : Nat.ble 912 (S / 2 + 1) = false := by
        rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]; omega
  have hloop := checkLongPairG2Loop_sound r1a r1cnt r2a r2cnt S cnt 0 4398046511104
    (fun _ h => by omega) hok
  have hsum_g : 3183694073920 ≤ closedGroupMin i r1a r1cnt + closedGroupMin m r2a r2cnt := by
    by_cases hhalf : m ≤ S / 2
    · exact (hloop m (by omega) (by omega) i him).1
    · set t := S - m
      have hsm : S - t = m := by omega
      have h2 := (hloop t (by omega) (by omega) i (by omega)).2 (by omega)
      rwa [hsm] at h2
  have hsum_nat : 3183694073920 ≤ closedIRRaw i r1.val + closedIRRaw m r2.val :=
    hsum_g.trans (Nat.add_le_add (closedGroupMin_le i r1a r1cnt r1.val hr1a hr1b)
      (closedGroupMin_le m r2a r2cnt r2.val hr2a hr2b))
  rw [closedIRAt_eq_raw, closedIRAt_eq_raw]
  unfold limitInt
  have hsum_z : (3183694073920 : ℤ) ≤ (closedIRRaw i r1.val : ℤ) + (closedIRRaw m r2.val : ℤ) := by
    exact_mod_cast hsum_nat
  omega

theorem pair_of_short_false
    (hclosed : ∀ c : Cell, c.i.val < 912 → ∃ p : Tag, ∀ x : Corner,
      (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x)
    (i j : Cell) (hfol : i.follows j) (hi : i.i.val < 912) (hj : 752 ≤ j.i.val)
    (hsym : i.i.val + j.i.val ≤ 1663) (hsh : D.short i j = false) :
    ¬ Passes D i j := by
  have hlong_raw : (rowReach128 i.j.val + rowReach128 j.j.val) / 4 ≤ j.i.val - i.i.val := by
    have hnot : ¬ (4 * (j.i.val - i.i.val + 1) ≤ rowReach128 i.j.val + rowReach128 j.j.val) := by
      intro h; have := (D_short_iff i j).mpr h; rw [hsh] at this; exact Bool.false_ne_true this
    omega
  have h00 := lp00_ok
  have h01 := lp01_ok
  have h10 := lp10_ok
  have h11 := lp11_ok
  have hreach_ge : ∀ r : Fin 29, (r.val < 22 → 513 ≤ rowReach128 r.val) ∧ 434 ≤ rowReach128 r.val := by
    intro r
    refine ⟨fun hr => ?_, ?_⟩
    · have h := rowReach128_antitone (r1 := r.val) (r2 := 21) (by omega) (by omega)
      have h21 : rowReach128 21 = 513 := by decide
      omega
    · have h := rowReach128_antitone (r1 := r.val) (r2 := 28) (by omega) (by omega)
      have h28 : rowReach128 28 = 434 := by decide
      omega
  have hint : limitInt ≤ closedIRAt i.i.val i.j.val + closedIRAt (1663 - j.i.val) j.j.val := by
    by_cases h1 : i.j.val < 22
    · by_cases h2 : j.j.val < 22
      · have hr1 := (hreach_ge i.j).1 h1; have hr2 := (hreach_ge j.j).1 h2
        exact long_pair_g2_group 0 22 0 22 256 h00 i.j j.j (Nat.zero_le _) h1 (Nat.zero_le _) h2
          i.i.val (1663 - j.i.val) (by omega) (by omega) (by omega)
      · have hr1 := (hreach_ge i.j).1 h1; have hr2 := (hreach_ge j.j).2
        exact long_pair_g2_group 0 22 22 7 236 h01 i.j j.j (Nat.zero_le _) h1 (by omega) (by omega)
          i.i.val (1663 - j.i.val) (by omega) (by omega) (by omega)
    · by_cases h2 : j.j.val < 22
      · have hr1 := (hreach_ge i.j).2; have hr2 := (hreach_ge j.j).1 h2
        exact long_pair_g2_group 22 7 0 22 236 h10 i.j j.j (by omega) (by omega) (Nat.zero_le _) h2
          i.i.val (1663 - j.i.val) (by omega) (by omega) (by omega)
      · have hr1 := (hreach_ge i.j).2; have hr2 := (hreach_ge j.j).2
        exact long_pair_g2_group 22 7 22 7 217 h11 i.j j.j (by omega) (by omega) (by omega) (by omega)
          i.i.val (1663 - j.i.val) (by omega) (by omega) (by omega)
  obtain ⟨p, hp⟩ := hclosed i hi
  obtain ⟨q, hq⟩ := hclosed (mirrorCell j) (by simp only [mirrorCell, mirrorIdx]; omega)
  intro hpass
  obtain ⟨x, y, hxy⟩ := hpass p q
  rw [D_link_long_eq hfol hsh x y] at hxy
  have hQ := D_Q_nonneg i j p q x y
  have hpi := hp x
  have hqj := hq (flipCorner y)
  rw [← D_R_eq, ← D_inRay_mirror] at hqj
  change (closedIRAt (1663 - j.i.val) j.j.val : ℝ) / 2 ^ 43 ≤ D.R j q y + D.inRay j y at hqj
  have hsum : (limitInt : ℝ) ≤
      (closedIRAt i.i.val i.j.val : ℝ) + (closedIRAt (1663 - j.i.val) j.j.val : ℝ) := by
    exact_mod_cast hint
  have hlim := limitInt_ge
  linarith

end Witsenhausen.Anchor.Discharge.CenterTable
