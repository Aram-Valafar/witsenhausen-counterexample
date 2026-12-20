import Discharge.CenterTable.Symmetry
import Discharge.CenterTable.MomentsData

/-! Exact O(1) prefix-moment evaluators `outRayShiftFast` and `shortCumShiftFast`,
proved bit-for-bit equal to `outRayInt + 4 * 10^12` and `shortCumInt + 4 * 10^12`.
Replaces 346-step site loops with O(1) prefix-moment lookups (`~300×` kernel speedup
for `StartEnd`, `Pairs`, and `StepL`). -/

open Set
open scoped Classical
open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid
open Witsenhausen.Anchor.Mesh
open Witsenhausen.Anchor.Tariff

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem nat_add_eq'' (a b : ℕ) : Nat.add a b = a + b := rfl
private theorem nat_mul_eq'' (a b : ℕ) : Nat.mul a b = a * b := rfl
private theorem nat_sub_eq'' (a b : ℕ) : Nat.sub a b = a - b := rfl
private theorem nat_div_eq'' (a b : ℕ) : Nat.div a b = a / b := rfl

/-! ### Section 1: Exact prefix-moment recurrence verification (`2688` steps) -/

def checkMomentsLoop : ℕ → ℕ → ℕ → ℕ → ℕ → Bool
  | 0, _, _, _, _ => true
  | rem + 1, m, u0, u1, u2 =>
    let w := massAtNat m
    let u := Nat.add m 321
    let u0' := Nat.add u0 w
    let u1' := Nat.add u1 (Nat.mul w u)
    let u2' := Nat.add u2 (Nat.mul w (Nat.mul u u))
    let m' := Nat.add m 1
    if Nat.beq (momU0 m') u0' && Nat.beq (momU1 m') u1' && Nat.beq (momU2 m') u2' then
      checkMomentsLoop rem m' u0' u1' u2'
    else false

def checkMomentsAll : Bool :=
  Nat.beq (momU0 0) 0 && Nat.beq (momU1 0) 0 && Nat.beq (momU2 0) 0 &&
  checkMomentsLoop 2688 0 0 0 0

theorem checkMomentsAll_ok : checkMomentsAll = true := by decide +kernel

private theorem checkMomentsLoop_sound :
    ∀ rem m u0 u1 u2,
      u0 = ∑ k ∈ Finset.range m, massAtNat k →
      u1 = ∑ k ∈ Finset.range m, massAtNat k * (k + 321) →
      u2 = ∑ k ∈ Finset.range m, massAtNat k * ((k + 321) * (k + 321)) →
      checkMomentsLoop rem m u0 u1 u2 = true →
      ∀ n, m < n → n ≤ m + rem →
        momU0 n = ∑ k ∈ Finset.range n, massAtNat k ∧
        momU1 n = ∑ k ∈ Finset.range n, massAtNat k * (k + 321) ∧
        momU2 n = ∑ k ∈ Finset.range n, massAtNat k * ((k + 321) * (k + 321)) := by
  intro rem
  induction rem with
  | zero => intro m u0 u1 u2 _ _ _ _ n h1 h2; omega
  | succ r ih =>
    intro m u0 u1 u2 h0 h1 h2 hok n hn1 hn2
    unfold checkMomentsLoop at hok
    dsimp only at hok
    simp only [nat_add_eq'', nat_mul_eq''] at hok
    set w := massAtNat m
    set u := m + 321
    set u0' := u0 + w
    set u1' := u1 + w * u
    set u2' := u2 + w * (u * u)
    have h0' : u0' = ∑ k ∈ Finset.range (m + 1), massAtNat k := by
      rw [Finset.sum_range_succ, ← h0]
    have h1' : u1' = ∑ k ∈ Finset.range (m + 1), massAtNat k * (k + 321) := by
      rw [Finset.sum_range_succ, ← h1]
    have h2' : u2' = ∑ k ∈ Finset.range (m + 1), massAtNat k * ((k + 321) * (k + 321)) := by
      rw [Finset.sum_range_succ, ← h2]
    by_cases hc : (Nat.beq (momU0 (m + 1)) u0' && Nat.beq (momU1 (m + 1)) u1' &&
        Nat.beq (momU2 (m + 1)) u2') = true
    · rw [if_pos hc] at hok
      by_cases hnm : n = m + 1
      · subst hnm
        simp only [Bool.and_eq_true, Nat.beq_eq] at hc
        exact ⟨hc.1.1.trans h0', hc.1.2.trans h1', hc.2.trans h2'⟩
      · exact ih (m + 1) u0' u1' u2' h0' h1' h2' hok n (by omega) (by omega)
    · rw [if_neg hc] at hok; simp at hok

theorem mom_eq_sums (n : ℕ) (hn : n ≤ 2688) :
    momU0 n = ∑ k ∈ Finset.range n, massAtNat k ∧
    momU1 n = ∑ k ∈ Finset.range n, massAtNat k * (k + 321) ∧
    momU2 n = ∑ k ∈ Finset.range n, massAtNat k * ((k + 321) * (k + 321)) := by
  have hall := checkMomentsAll_ok
  unfold checkMomentsAll at hall
  simp only [Bool.and_eq_true, Nat.beq_eq] at hall
  obtain ⟨⟨⟨hz0, hz1⟩, hz2⟩, hloop⟩ := hall
  cases n with
  | zero => simp [hz0, hz1, hz2]
  | succ m =>
    exact checkMomentsLoop_sound 2688 0 0 0 0 (by simp) (by simp) (by simp) hloop (m + 1) (by omega) hn

theorem momU0_le_total (n : ℕ) (hn : n ≤ 2688) : momU0 n ≤ 536855238 := by
  have h1 := (mom_eq_sums n hn).1
  have h2 := (mom_eq_sums 2688 le_rfl).1
  have htot : momU0 2688 = 536855238 := by decide +kernel
  rw [h1, ← htot, h2]
  exact Finset.sum_le_sum_of_subset (Finset.range_mono hn)

theorem mom_Ico_eq (L R : ℕ) (hLR : L ≤ R) (hR : R ≤ 2688) :
    Nat.sub (momU0 R) (momU0 L) = ∑ m ∈ Finset.Ico L R, massAtNat m ∧
    Nat.sub (momU1 R) (momU1 L) = ∑ m ∈ Finset.Ico L R, massAtNat m * (m + 321) ∧
    Nat.sub (momU2 R) (momU2 L) = ∑ m ∈ Finset.Ico L R, massAtNat m * ((m + 321) * (m + 321)) := by
  obtain ⟨hR0, hR1, hR2⟩ := mom_eq_sums R hR
  obtain ⟨hL0, hL1, hL2⟩ := mom_eq_sums L (hLR.trans hR)
  have hsplit : ∀ f : ℕ → ℕ, (∑ m ∈ Finset.range R, f m) - (∑ m ∈ Finset.range L, f m) =
      ∑ m ∈ Finset.Ico L R, f m := fun f => by
    have h := Finset.sum_range_add_sum_Ico f hLR
    omega
  exact ⟨by change momU0 R - momU0 L = _; rw [hR0, hL0]; exact hsplit _,
         by change momU1 R - momU1 L = _; rw [hR1, hL1]; exact hsplit _,
         by change momU2 R - momU2 L = _; rw [hR2, hL2]; exact hsplit _⟩

def sumSq (L R C : ℕ) : ℕ :=
  if Nat.ble R L then 0
  else
    let d0 := Nat.sub (momU0 R) (momU0 L)
    let d1 := Nat.sub (momU1 R) (momU1 L)
    let d2 := Nat.sub (momU2 R) (momU2 L)
    Nat.sub (Nat.add (Nat.mul 4 d2) (Nat.mul (Nat.mul C C) d0)) (Nat.mul (Nat.mul 4 C) d1)

theorem sumSq_eq (L R C : ℕ) (hLR : L ≤ R) (hR : R ≤ 2688) :
    (sumSq L R C : ℤ) =
      ∑ m ∈ Finset.Ico L R, (massAtNat m : ℤ) * ((2 * ((m + 321 : ℕ) : ℤ) - (C : ℤ)) ^ 2) := by
  unfold sumSq
  by_cases hRL : R ≤ L
  · have hEq : R = L := by omega
    subst hEq
    rw [if_pos (Nat.ble_eq.mpr le_rfl)]
    simp
  · have hb : Nat.ble R L = false := by
      rw [Bool.eq_false_iff]; intro h; exact hRL (Nat.ble_eq.mp h)
    rw [hb, if_neg Bool.false_ne_true]
    dsimp only
    obtain ⟨hd0, hd1, hd2⟩ := mom_Ico_eq L R hLR hR
    have hident :
        ∑ m ∈ Finset.Ico L R, (massAtNat m : ℤ) * ((2 * ((m + 321 : ℕ) : ℤ) - (C : ℤ)) ^ 2) =
        (4 * (Nat.sub (momU2 R) (momU2 L) : ℤ) + (C : ℤ) * (C : ℤ) * (Nat.sub (momU0 R) (momU0 L) : ℤ)) -
        4 * (C : ℤ) * (Nat.sub (momU1 R) (momU1 L) : ℤ) := by
      rw [hd0, hd1, hd2]
      simp only [Nat.cast_sum, Nat.cast_mul, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun m _ => ?_
      ring
    have hnn : (0 : ℤ) ≤
        (4 * (Nat.sub (momU2 R) (momU2 L) : ℤ) + (C : ℤ) * (C : ℤ) * (Nat.sub (momU0 R) (momU0 L) : ℤ)) -
        4 * (C : ℤ) * (Nat.sub (momU1 R) (momU1 L) : ℤ) := by
      rw [← hident]
      exact Finset.sum_nonneg fun m _ => mul_nonneg (Nat.cast_nonneg _) (sq_nonneg _)
    have hle_nat : 4 * C * Nat.sub (momU1 R) (momU1 L) ≤
        4 * Nat.sub (momU2 R) (momU2 L) + C * C * Nat.sub (momU0 R) (momU0 L) := by
      have : (4 * C * Nat.sub (momU1 R) (momU1 L) : ℤ) ≤
          4 * Nat.sub (momU2 R) (momU2 L) + C * C * Nat.sub (momU0 R) (momU0 L) := by linarith
      exact_mod_cast this
    rw [hident]
    change ((4 * Nat.sub (momU2 R) (momU2 L) + C * C * Nat.sub (momU0 R) (momU0 L) -
      4 * C * Nat.sub (momU1 R) (momU1 L) : ℕ) : ℤ) = _
    rw [Int.ofNat_sub hle_nat]
    push_cast; ring

/-! ### Section 2: `clampM` bridge between `siteMassShift (2*i + s)` and `massAtNat m` -/

def clampM (twoI s : ℕ) : ℕ :=
  let n := Nat.add twoI s
  if Nat.blt n 319 then 0
  else
    let m := Nat.sub n 319
    if Nat.blt m 2688 then m else 2688

theorem clampM_le_2688 (twoI s : ℕ) : clampM twoI s ≤ 2688 := by
  unfold clampM; dsimp only
  split_ifs with h1 h2
  · omega
  · have := Nat.blt_eq.mp h2; omega
  · exact le_rfl

theorem clampM_mono {twoI sa sb : ℕ} (h : sa ≤ sb) : clampM twoI sa ≤ clampM twoI sb := by
  unfold clampM; dsimp only
  simp only [Nat.blt_eq, nat_add_eq'', nat_sub_eq'']
  split_ifs <;> omega

theorem siteMassShift_sum_Ico (twoI sa sb : ℕ) (f : ℕ → ℤ) :
    ∑ s ∈ Finset.Ico sa sb, (siteMassShift (twoI + s) : ℤ) * f (twoI + s) =
      ∑ m ∈ Finset.Ico (clampM twoI sa) (clampM twoI sb), (massAtNat m : ℤ) * f (m + 319) := by
  have hzero : ∀ s ∈ Finset.Ico sa sb,
      ¬(319 ≤ twoI + s ∧ twoI + s - 319 < 2688) →
      (siteMassShift (twoI + s) : ℤ) * f (twoI + s) = 0 := by
    intro s _ hnot
    unfold siteMassShift massAtNat
    simp only [Nat.ble_eq, Nat.blt_eq, nat_sub_eq'']
    split_ifs with h1 h2 h3
    · exfalso; omega
    · exfalso; omega
    · simp
    · simp
  rw [← Finset.sum_filter_of_ne (p := fun s => 319 ≤ twoI + s ∧ twoI + s - 319 < 2688)
      (fun s hs hne => by by_contra hnot; exact hne (hzero s hs hnot))]
  refine Finset.sum_bij (fun s _ => twoI + s - 319) ?_ ?_ ?_ ?_
  · intro s hs
    dsimp only
    obtain ⟨hico, hlo, hhi⟩ := Finset.mem_filter.mp hs
    obtain ⟨hsa, hsb⟩ := Finset.mem_Ico.mp hico
    refine Finset.mem_Ico.mpr ⟨?_, ?_⟩
    · unfold clampM; dsimp only; simp only [Nat.blt_eq, nat_add_eq'', nat_sub_eq'']
      split_ifs <;> omega
    · unfold clampM; dsimp only; simp only [Nat.blt_eq, nat_add_eq'', nat_sub_eq'']
      split_ifs <;> omega
  · intro s1 hs1 s2 hs2 heq
    dsimp only at heq
    obtain ⟨_, h1, _⟩ := Finset.mem_filter.mp hs1
    obtain ⟨_, h2, _⟩ := Finset.mem_filter.mp hs2
    omega
  · intro m hm
    obtain ⟨hm1, hm2⟩ := Finset.mem_Ico.mp hm
    have hm_lt : m < 2688 := lt_of_lt_of_le hm2 (clampM_le_2688 _ _)
    have hclamp_lo : twoI + sa ≤ m + 319 := by
      unfold clampM at hm1; dsimp only at hm1; simp only [Nat.blt_eq, nat_add_eq'', nat_sub_eq''] at hm1
      split_ifs at hm1 <;> omega
    have hclamp_hi : m + 319 < twoI + sb ∧ m < 2688 := by
      unfold clampM at hm2; dsimp only at hm2; simp only [Nat.blt_eq, nat_add_eq'', nat_sub_eq''] at hm2
      split_ifs at hm2 <;> omega
    refine ⟨m + 319 - twoI, Finset.mem_filter.mpr ⟨Finset.mem_Ico.mpr ⟨by omega, by omega⟩, by omega, by omega⟩, ?_⟩
    dsimp only; omega
  · intro s hs
    dsimp only
    obtain ⟨_, hlo, _⟩ := Finset.mem_filter.mp hs
    unfold siteMassShift
    rw [if_pos (Nat.ble_eq.mpr hlo)]
    have heq : twoI + s - 319 + 319 = twoI + s := by omega
    rw [nat_sub_eq'', heq]

/-! ### Section 3: Exact breakpoint verification for all 116 `(r, a, hl)` (928 `Nat.ble` ops!) -/

private def x128Int (a s : ℕ) : ℤ :=
  if a = 0 then 3 + 2 * (s : ℤ) else -1 + 2 * (s : ℤ)

private def f1Nat (a r hl s : ℕ) : ℕ :=
  Nat.add (Nat.mul (rowH r hl) 16384000) (Nat.mul (rowQU r) (xSqNat a s))

private def f3Nat (a r s : ℕ) : ℕ :=
  let rad := Nat.sub (rowReach128 r) 4
  let rm := if Nat.beq a 0 then Nat.sub rad (Nat.add 3 (Nat.mul 2 s))
            else if Nat.beq s 0 then Nat.add rad 1
            else Nat.sub rad (Nat.sub (Nat.mul 2 s) 1)
  Nat.add 4997120000 (Nat.mul 40000 (Nat.mul rm rm))

def checkBpOne (r a hl : ℕ) : Bool :=
  let s1 := rayS1 r a hl
  let s2 := rayS2 r a hl
  let s3 := rayS3 r a hl
  let sCap := nearSCap r a hl
  let nSteps := Nat.div (Nat.add (rowReach128 r) 2) 2
  let rad := Nat.sub (rowReach128 r) 4
  let ord := Nat.ble s1 s2 && Nat.ble s2 s3 && Nat.ble s3 nSteps
  -- Segment 1: s < s1 -> f1(s) ≤ 7864320000 and f1(s) ≤ f3(s)
  let ok1 := if Nat.beq s1 0 then true else
    Nat.ble (f1Nat a r hl (Nat.sub s1 1)) 7864320000 &&
    Nat.ble (f1Nat a r hl (Nat.sub s1 1)) (f3Nat a r (Nat.sub s1 1))
  -- Segment 2: s1 ≤ s < s2 -> 7864320000 ≤ f1(s) and 7864320000 ≤ f3(s)
  let ok2 := if Nat.ble s2 s1 then true else
    Nat.ble 7864320000 (f1Nat a r hl s1) &&
    Nat.ble 7864320000 (f3Nat a r (Nat.sub s2 1))
  -- Segment 3: s2 ≤ s < s3 -> f3(s) ≤ f1(s), f3(s) ≤ 7864320000, and x(s) ≤ rad
  let ok3 := if Nat.ble s3 s2 then true else
    Nat.ble (f3Nat a r s2) (f1Nat a r hl s2) &&
    Nat.ble (f3Nat a r s2) 7864320000 &&
    (if Nat.beq a 0 then Nat.ble (Nat.add 3 (Nat.mul 2 (Nat.sub s3 1))) rad
     else if Nat.beq (Nat.sub s3 1) 0 then true
     else Nat.ble (Nat.sub (Nat.mul 2 (Nat.sub s3 1)) 1) rad)
  -- Segment 4: s3 ≤ s -> rad ≤ x(s) and 4997120000 ≤ f1(s)
  let ok4 :=
    (if Nat.beq a 0 then Nat.ble rad (Nat.add 3 (Nat.mul 2 s3))
     else if Nat.beq s3 0 then false
     else Nat.ble rad (Nat.sub (Nat.mul 2 s3) 1)) &&
    Nat.ble 4997120000 (f1Nat a r hl s3)
  -- nearSCap: s < sCap -> f1(s) ≤ 7864320000, s ≥ sCap -> 7864320000 ≤ f1(s)
  let okCap :=
    (if Nat.beq sCap 0 then true else Nat.ble (f1Nat a r hl (Nat.sub sCap 1)) 7864320000) &&
    Nat.ble 7864320000 (f1Nat a r hl sCap)
  ord && ok1 && ok2 && ok3 && ok4 && okCap

def checkBpAll : Bool :=
  (List.range 29).all fun r =>
    checkBpOne r 0 0 && checkBpOne r 0 1 && checkBpOne r 1 0 && checkBpOne r 1 1

theorem checkBpAll_ok : checkBpAll = true := by decide +kernel

private theorem xSqNat_mono {a s1 s2 : ℕ} (h : s1 ≤ s2) : xSqNat a s1 ≤ xSqNat a s2 := by
  unfold xSqNat
  simp only [Nat.beq_eq, nat_add_eq'', nat_mul_eq'', nat_sub_eq'']
  by_cases ha : a = 0
  · rw [if_pos ha, if_pos ha]; nlinarith
  · rw [if_neg ha, if_neg ha]
    cases s1 with
    | zero =>
      cases s2 with
      | zero => simp
      | succ m =>
        simp only [↓reduceIte, Nat.succ_ne_zero]
        have h1 : 1 ≤ 2 * (m + 1) - 1 := by omega
        nlinarith
    | succ m1 =>
      cases s2 with
      | zero => omega
      | succ m2 =>
        simp only [Nat.succ_ne_zero, ↓reduceIte]
        have h1 : 2 * (m1 + 1) - 1 ≤ 2 * (m2 + 1) - 1 := by omega
        nlinarith

private theorem f1Nat_mono {a r hl s1 s2 : ℕ} (h : s1 ≤ s2) : f1Nat a r hl s1 ≤ f1Nat a r hl s2 := by
  unfold f1Nat
  exact Nat.add_le_add_left (Nat.mul_le_mul_left _ (xSqNat_mono h)) _

private theorem f3Nat_anti {a r s1 s2 : ℕ} (h : s1 ≤ s2) : f3Nat a r s2 ≤ f3Nat a r s1 := by
  unfold f3Nat
  set rad := Nat.sub (rowReach128 r) 4
  have hrm : (if Nat.beq a 0 then Nat.sub rad (Nat.add 3 (Nat.mul 2 s2))
              else if Nat.beq s2 0 then Nat.add rad 1
              else Nat.sub rad (Nat.sub (Nat.mul 2 s2) 1)) ≤
             (if Nat.beq a 0 then Nat.sub rad (Nat.add 3 (Nat.mul 2 s1))
              else if Nat.beq s1 0 then Nat.add rad 1
              else Nat.sub rad (Nat.sub (Nat.mul 2 s1) 1)) := by
    simp only [Nat.beq_eq, nat_add_eq'', nat_mul_eq'', nat_sub_eq'']
    split_ifs <;> omega
  exact Nat.add_le_add_left (Nat.mul_le_mul_left _ (Nat.mul_le_mul hrm hrm)) _

private theorem checkBpOne_of_lt {r a hl : ℕ} (hr : r < 29) (ha : a < 2) (hhl : hl < 2) :
    checkBpOne r a hl = true := by
  have hall := List.all_eq_true.mp checkBpAll_ok r (List.mem_range.mpr hr)
  simp only [Bool.and_eq_true] at hall
  have hcases : (a = 0 ∧ hl = 0) ∨ (a = 0 ∧ hl = 1) ∨ (a = 1 ∧ hl = 0) ∨ (a = 1 ∧ hl = 1) := by omega
  rcases hcases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact hall.1.1.1
  · exact hall.1.1.2
  · exact hall.1.2
  · exact hall.2

private theorem rowH_le_305 (r hl : ℕ) : rowH r hl ≤ 305 := by
  have hcheck : (List.range 29).all (fun k => Nat.ble (rowH k 0) 305 && Nat.ble (rowH k 1) 305) = true := by
    decide +kernel
  by_cases hr : r < 29
  · have h := List.all_eq_true.mp hcheck r (List.mem_range.mpr hr)
    simp only [Bool.and_eq_true, Nat.ble_eq] at h
    unfold rowH
    by_cases h0 : hl = 0
    · rw [if_pos (Nat.beq_eq.mpr h0)]; exact h.1
    · have hb : Nat.beq hl 0 = false := by rw [Bool.eq_false_iff]; intro h'; exact h0 (Nat.beq_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]; exact h.2
  · unfold rowH rowLoM rowHiM rowSpecNat
    rw [dif_neg hr]
    split_ifs <;> decide

private theorem rayZPos_segments {r a hl : ℕ} (hr : r < 29) (ha : a < 2) (hhl : hl < 2) :
    let s1 := rayS1 r a hl
    let s2 := rayS2 r a hl
    let s3 := rayS3 r a hl
    let nSteps := Nat.div (Nat.add (rowReach128 r) 2) 2
    let rad := Nat.sub (rowReach128 r) 4
    s1 ≤ s2 ∧ s2 ≤ s3 ∧ s3 ≤ nSteps ∧
    (∀ s < s1, rayZPos a r hl s = f1Nat a r hl s) ∧
    (∀ s, s1 ≤ s → s < s2 → rayZPos a r hl s = 7864320000) ∧
    (∀ s, s2 ≤ s → s < s3 →
      (rayZPos a r hl s : ℤ) = 4997120000 + 40000 * ((rad : ℤ) - x128Int a s) ^ 2) ∧
    (∀ s, s3 ≤ s → rayZPos a r hl s = 4997120000) := by
  have hbp := checkBpOne_of_lt hr ha hhl
  unfold checkBpOne at hbp
  dsimp only at hbp
  simp only [Bool.and_eq_true, Nat.ble_eq] at hbp
  obtain ⟨⟨⟨⟨⟨⟨⟨h12, h23⟩, h3n⟩, hok1⟩, hok2⟩, hok3⟩, hok4⟩, _⟩ := hbp
  refine ⟨h12, h23, h3n, ?_, ?_, ?_, ?_⟩
  · intro s hs
    have hs1_ne : Nat.beq (rayS1 r a hl) 0 = false := by
      rw [Bool.eq_false_iff]; intro h; have := Nat.beq_eq.mp h; omega
    rw [hs1_ne, if_neg Bool.false_ne_true] at hok1
    simp only [Bool.and_eq_true, Nat.ble_eq, nat_sub_eq''] at hok1
    have hf1_le : f1Nat a r hl s ≤ f1Nat a r hl (rayS1 r a hl - 1) := f1Nat_mono (by omega)
    have hf3_ge : f3Nat a r (rayS1 r a hl - 1) ≤ f3Nat a r s := f3Nat_anti (by omega)
    have h1 : f1Nat a r hl s ≤ 7864320000 := hf1_le.trans hok1.1
    have h2 : f1Nat a r hl s ≤ f3Nat a r s := hf1_le.trans (hok1.2.trans hf3_ge)
    have hrz_eq : rayZPos a r hl s = min (min 7864320000 (f1Nat a r hl s)) (f3Nat a r s) := rfl
    rw [hrz_eq, min_eq_right h1, min_eq_left h2]
  · intro s hs1 hs2
    rw [if_neg (by omega : ¬ rayS2 r a hl ≤ rayS1 r a hl)] at hok2
    simp only [Bool.and_eq_true, Nat.ble_eq, nat_sub_eq''] at hok2
    have h1 : 7864320000 ≤ f1Nat a r hl s := hok2.1.trans (f1Nat_mono hs1)
    have h2 : 7864320000 ≤ f3Nat a r s := hok2.2.trans (f3Nat_anti (by omega))
    have hrz_eq : rayZPos a r hl s = min (min 7864320000 (f1Nat a r hl s)) (f3Nat a r s) := rfl
    rw [hrz_eq, min_eq_left h1, min_eq_left h2]
  · intro s hs2 hs3
    rw [if_neg (by omega : ¬ rayS3 r a hl ≤ rayS2 r a hl)] at hok3
    simp only [Bool.and_eq_true, Nat.ble_eq, nat_sub_eq''] at hok3
    have h1 : f3Nat a r s ≤ f1Nat a r hl s := (f3Nat_anti hs2).trans (hok3.1.1.trans (f1Nat_mono hs2))
    have h2 : f3Nat a r s ≤ 7864320000 := (f3Nat_anti hs2).trans hok3.1.2
    have hrz : rayZPos a r hl s = f3Nat a r s := by
      have hrz_eq : rayZPos a r hl s = min (min 7864320000 (f1Nat a r hl s)) (f3Nat a r s) := rfl
      rw [hrz_eq, min_eq_right (le_min h2 h1)]
    rw [hrz]
    unfold f3Nat x128Int
    dsimp only
    set rad := Nat.sub (rowReach128 r) 4
    have hxr := hok3.2
    by_cases ha0 : a = 0
    · have hb : Nat.beq a 0 = true := Nat.beq_eq.mpr ha0
      rw [if_pos hb, Nat.ble_eq] at hxr
      rw [if_pos ha0, if_pos hb]
      have hle : 3 + 2 * s ≤ rad := by
        have : 3 + 2 * (rayS3 r a hl - 1) ≤ rad := hxr; omega
      simp only [nat_add_eq'', nat_mul_eq'', nat_sub_eq'', Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat]
      rw [Int.ofNat_sub hle]; push_cast; ring
    · have hb : Nat.beq a 0 = false := by rw [Bool.eq_false_iff]; intro h; exact ha0 (Nat.beq_eq.mp h)
      rw [hb, if_neg Bool.false_ne_true] at hxr
      rw [if_neg ha0, hb, if_neg Bool.false_ne_true]
      cases s with
      | zero =>
        have h00 : Nat.beq 0 0 = true := rfl
        rw [if_pos h00]
        simp only [nat_add_eq'', nat_mul_eq'', Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_zero]
        ring
      | succ m =>
        have hne : Nat.beq (m + 1) 0 = false := rfl
        rw [hne, if_neg Bool.false_ne_true]
        have hle : 2 * (m + 1) - 1 ≤ rad := by
          have hs3_ge2 : 1 ≤ rayS3 r a hl - 1 := by omega
          have hne2 : Nat.beq (rayS3 r a hl - 1) 0 = false := by
            rw [Bool.eq_false_iff]; intro h; have := Nat.beq_eq.mp h; omega
          rw [hne2, if_neg Bool.false_ne_true, Nat.ble_eq] at hxr
          change 2 * (rayS3 r a hl - 1) - 1 ≤ rad at hxr; omega
        have hm1 : 1 ≤ 2 * (m + 1) := by omega
        simp only [nat_add_eq'', nat_mul_eq'', nat_sub_eq'', Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat]
        rw [Int.ofNat_sub hle, Int.ofNat_sub hm1]; push_cast; ring
  · intro s hs3
    have hf3_zero : f3Nat a r s = 4997120000 := by
      unfold f3Nat
      dsimp only
      set rad := Nat.sub (rowReach128 r) 4
      have hxr := hok4.1
      have hrm0 : (if Nat.beq a 0 then Nat.sub rad (Nat.add 3 (Nat.mul 2 s))
                   else if Nat.beq s 0 then Nat.add rad 1
                   else Nat.sub rad (Nat.sub (Nat.mul 2 s) 1)) = 0 := by
        simp only [Nat.beq_eq, nat_add_eq'', nat_mul_eq'', nat_sub_eq''] at hxr ⊢
        split_ifs at hxr ⊢ <;> simp_all <;> omega
      rw [hrm0]
    have hf1_ge : 4997120000 ≤ f1Nat a r hl s := hok4.2.trans (f1Nat_mono hs3)
    have hrz_eq : rayZPos a r hl s = min (min 7864320000 (f1Nat a r hl s)) (f3Nat a r s) := rfl
    rw [hrz_eq, hf3_zero, min_eq_right (le_min (by omega) hf1_ge)]

private theorem curveZPos_segments {r a hl : ℕ} (hr : r < 29) (ha : a < 2) (hhl : hl < 2) :
    (∀ s < nearSCap r a hl, curveZPos a r hl s = f1Nat a r hl s) ∧
    (∀ s, nearSCap r a hl ≤ s → curveZPos a r hl s = 7864320000) := by
  have hbp := checkBpOne_of_lt hr ha hhl
  unfold checkBpOne at hbp
  dsimp only at hbp
  simp only [Bool.and_eq_true, Nat.ble_eq] at hbp
  obtain ⟨_, hcap1, hcap2⟩ := hbp
  constructor
  · intro s hs
    have hne : Nat.beq (nearSCap r a hl) 0 = false := by
      rw [Bool.eq_false_iff]; intro h; have := Nat.beq_eq.mp h; omega
    rw [hne, if_neg Bool.false_ne_true, Nat.ble_eq, nat_sub_eq''] at hcap1
    have h1 : f1Nat a r hl s ≤ 7864320000 := (f1Nat_mono (by omega)).trans hcap1
    have hcz_eq : curveZPos a r hl s = min 7864320000 (f1Nat a r hl s) := rfl
    rw [hcz_eq, min_eq_right h1]
  · intro s hs
    have h1 : 7864320000 ≤ f1Nat a r hl s := hcap2.trans (f1Nat_mono hs)
    have hcz_eq : curveZPos a r hl s = min 7864320000 (f1Nat a r hl s) := rfl
    rw [hcz_eq, min_eq_left h1]

/-! ### Section 4: O(1) `outRayShiftFast` and `shortCumShiftFast` + exact equality proofs -/

def outRayShiftFast (i a r hl : ℕ) : ℕ :=
  let twoI := Nat.mul 2 i
  let h := rowH r hl
  let qU := rowQU r
  let rad := Nat.sub (rowReach128 r) 4
  let s1 := rayS1 r a hl
  let s2 := rayS2 r a hl
  let s3 := rayS3 r a hl
  let L0 := clampM twoI 0
  let L1 := clampM twoI s1
  let L2 := clampM twoI s2
  let L3 := clampM twoI s3
  let P := Nat.add (Nat.add (Nat.mul 4 i) (Nat.mul 4 a)) 1
  let Q := Nat.add P rad
  let d0_1 := Nat.sub (momU0 L1) (momU0 L0)
  let d0_2 := Nat.sub (momU0 L2) (momU0 L1)
  let neg := Nat.mul (Nat.mul (Nat.sub 305 h) 16384000) d0_1
  let pos := Nat.add 4000000000000000000
    (Nat.add (Nat.mul qU (sumSq L0 L1 P))
      (Nat.add (Nat.mul 2867200000 d0_2)
               (Nat.mul 40000 (sumSq L2 L3 Q))))
  Nat.div (Nat.sub pos neg) 1000000

private theorem outRayLoop_spec' (twoI a r hl : ℕ) :
    ∀ n accP accM,
      outRayLoop twoI a r hl n accP accM =
        (accP + ∑ s ∈ Finset.range n, siteMassShift (twoI + s) * rayZPos a r hl s,
         accM + ∑ s ∈ Finset.range n, siteMassShift (twoI + s)) := by
  intro n
  induction n with
  | zero => intro accP accM; simp [outRayLoop]
  | succ m ih =>
    intro accP accM
    unfold outRayLoop; dsimp only
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    by_cases hw : siteMassShift (twoI + m) = 0
    · have hb : Nat.beq (siteMassShift (Nat.add twoI m)) 0 = true := Nat.beq_eq.mpr hw
      rw [if_pos hb, ih, hw]; simp
    · have hb : Nat.beq (siteMassShift (Nat.add twoI m)) 0 = false := by
        rw [Bool.eq_false_iff]; intro h; exact hw (Nat.beq_eq.mp h)
      rw [hb, if_neg Bool.false_ne_true, ih]
      simp only [nat_add_eq'', nat_mul_eq'']
      exact Prod.ext (by ring) (by ring)

private theorem shortCumLoop_spec' (twoI a r hl : ℕ) :
    ∀ n accP accM,
      shortCumLoop twoI a r hl n accP accM =
        (accP + ∑ s ∈ Finset.range n, siteMassShift (twoI + s) * curveZPos a r hl s,
         accM + ∑ s ∈ Finset.range n, siteMassShift (twoI + s)) := by
  intro n
  induction n with
  | zero => intro accP accM; simp [shortCumLoop]
  | succ m ih =>
    intro accP accM
    unfold shortCumLoop; dsimp only
    rw [Finset.sum_range_succ, Finset.sum_range_succ]
    by_cases hw : siteMassShift (twoI + m) = 0
    · have hb : Nat.beq (siteMassShift (Nat.add twoI m)) 0 = true := Nat.beq_eq.mpr hw
      rw [if_pos hb, ih, hw]; simp
    · have hb : Nat.beq (siteMassShift (Nat.add twoI m)) 0 = false := by
        rw [Bool.eq_false_iff]; intro h; exact hw (Nat.beq_eq.mp h)
      rw [hb, if_neg Bool.false_ne_true, ih]
      simp only [nat_add_eq'', nat_mul_eq'']
      exact Prod.ext (by ring) (by ring)

private theorem x128_bridge (i a s : ℕ) (ha : a < 2) :
    2 * ((2 * i + s - 319 + 321 : ℕ) : ℤ) - ((4 * i + 4 * a + 1 : ℕ) : ℤ) = x128Int a s ∨
    2 * i + s < 319 := by
  by_cases h : 319 ≤ 2 * i + s
  · left
    unfold x128Int
    have hsub : ((2 * i + s - 319 + 321 : ℕ) : ℤ) = 2 * (i : ℤ) + (s : ℤ) + 2 := by
      have : 2 * i + s - 319 + 321 = 2 * i + s + 2 := by omega
      rw [this]; push_cast; ring
    rw [hsub]
    by_cases ha0 : a = 0
    · subst ha0; simp; ring
    · have ha1 : a = 1 := by omega
      subst ha1; simp; ring
  · right; omega

private theorem xSqNat_eq_sq (a s : ℕ) (ha : a < 2) :
    (xSqNat a s : ℤ) = (x128Int a s) ^ 2 := by
  unfold xSqNat x128Int
  simp only [Nat.beq_eq, nat_add_eq'', nat_mul_eq'', nat_sub_eq'']
  by_cases ha0 : a = 0
  · subst ha0; simp; ring
  · have ha1 : a = 1 := by omega
    subst ha1; simp only [one_ne_zero, ↓reduceIte]
    cases s with
    | zero => simp
    | succ m =>
      simp only [Nat.succ_ne_zero, ↓reduceIte]
      have h1 : 1 ≤ 2 * (m + 1) := by omega
      rw [Nat.cast_mul, Int.ofNat_sub h1]; push_cast; ring

theorem outRayShiftFast_eq (i a r hl : ℕ) (ha : a < 2) (hr : r < 29) (hhl : hl < 2) :
    (outRayShiftFast i a r hl : ℤ) = outRayInt i a r hl + 4000000000000 := by
  obtain ⟨h12, h23, h3n, hseg1, hseg2, hseg3, hseg4⟩ := rayZPos_segments hr ha hhl
  set s1 := rayS1 r a hl
  set s2 := rayS2 r a hl
  set s3 := rayS3 r a hl
  set nSteps := Nat.div (Nat.add (rowReach128 r) 2) 2
  set rad := Nat.sub (rowReach128 r) 4
  set h := rowH r hl
  set qU := rowQU r
  set L0 := clampM (2 * i) 0
  set L1 := clampM (2 * i) s1
  set L2 := clampM (2 * i) s2
  set L3 := clampM (2 * i) s3
  set P := 4 * i + 4 * a + 1
  set Q := P + rad
  have hL01 : L0 ≤ L1 := clampM_mono (Nat.zero_le _)
  have hL12 : L1 ≤ L2 := clampM_mono h12
  have hL23 : L2 ≤ L3 := clampM_mono h23
  have hL3_le : L3 ≤ 2688 := clampM_le_2688 _ _
  have hL2_le : L2 ≤ 2688 := hL23.trans hL3_le
  have hL1_le : L1 ≤ 2688 := hL12.trans hL2_le
  -- Express outRayInt numerator as sum over range nSteps
  have hnum :
      ((outRayLoop (Nat.mul 2 i) a r hl nSteps 0 0).1 : ℤ) -
        4997120000 * ((outRayLoop (Nat.mul 2 i) a r hl nSteps 0 0).2 : ℤ) =
      ∑ s ∈ Finset.range nSteps, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000) := by
    have h2i : Nat.mul 2 i = 2 * i := rfl
    rw [h2i, outRayLoop_spec']
    simp only [Nat.zero_add, Nat.cast_sum, Nat.cast_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun s _ => by ring
  -- Split range nSteps into [0,s1) + [s1,s2) + [s2,s3) + [s3,nSteps)
  have hsplit_sum :
      ∑ s ∈ Finset.range nSteps, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000) =
      (∑ s ∈ Finset.Ico 0 s1, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000)) +
      (∑ s ∈ Finset.Ico s1 s2, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000)) +
      (∑ s ∈ Finset.Ico s2 s3, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000)) +
      (∑ s ∈ Finset.Ico s3 nSteps, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000)) := by
    have g1 := Finset.sum_Ico_consecutive (f := fun s => (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000)) (Nat.zero_le s1) h12
    have g2 := Finset.sum_Ico_consecutive (f := fun s => (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000)) (Nat.zero_le s2) h23
    have g3 := Finset.sum_Ico_consecutive (f := fun s => (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000)) (Nat.zero_le s3) h3n
    rw [← Nat.Ico_zero_eq_range, ← g3, ← g2, ← g1]
  -- Evaluate each of the 4 segments in terms of momU0 and sumSq
  have hS4 : ∑ s ∈ Finset.Ico s3 nSteps, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000) = 0 :=
    Finset.sum_eq_zero fun s hs => by rw [hseg4 s (Finset.mem_Ico.mp hs).1]; norm_num
  have hS2 : ∑ s ∈ Finset.Ico s1 s2, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000) =
      2867200000 * (Nat.sub (momU0 L2) (momU0 L1) : ℤ) := by
    have hc : ∑ s ∈ Finset.Ico s1 s2, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000) =
        ∑ s ∈ Finset.Ico s1 s2, (siteMassShift (2 * i + s) : ℤ) * (2867200000 : ℤ) :=
      Finset.sum_congr rfl fun s hs => by
        obtain ⟨hlo, hhi⟩ := Finset.mem_Ico.mp hs
        rw [hseg2 s hlo hhi]; norm_num
    rw [hc, siteMassShift_sum_Ico (2 * i) s1 s2 (fun _ => 2867200000)]
    rw [(mom_Ico_eq L1 L2 hL12 hL2_le).1, Nat.cast_sum, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
  have hS1 : ∑ s ∈ Finset.Ico 0 s1, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000) =
      (qU : ℤ) * (sumSq L0 L1 P : ℤ) - ((305 - h : ℕ) : ℤ) * 16384000 * (Nat.sub (momU0 L1) (momU0 L0) : ℤ) := by
    have hc : ∑ s ∈ Finset.Ico 0 s1, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000) =
        ∑ s ∈ Finset.Ico 0 s1, (siteMassShift (2 * i + s) : ℤ) *
          (((h : ℤ) * 16384000 - 4997120000) + (qU : ℤ) * ((2 * ((2 * i + s - 319 + 321 : ℕ) : ℤ) - (P : ℤ)) ^ 2)) := by
      refine Finset.sum_congr rfl fun s hs => ?_
      have hs1' := (Finset.mem_Ico.mp hs).2
      rw [hseg1 s hs1']
      unfold f1Nat
      rcases x128_bridge i a s ha with hx | hlt
      · rw [hx, ← xSqNat_eq_sq a s ha]; simp only [nat_add_eq'', nat_mul_eq'']; push_cast; ring
      · have h0 : siteMassShift (2 * i + s) = 0 := by
          unfold siteMassShift
          have hb : Nat.ble 319 (2 * i + s) = false := by
            rw [Bool.eq_false_iff]; intro h'; have := Nat.ble_eq.mp h'; omega
          rw [hb]; rfl
        rw [h0, Nat.cast_zero, zero_mul, zero_mul]
    rw [hc, siteMassShift_sum_Ico (2 * i) 0 s1
        (fun n => ((h : ℤ) * 16384000 - 4997120000) + (qU : ℤ) * ((2 * ((n - 319 + 321 : ℕ) : ℤ) - (P : ℤ)) ^ 2))]
    have hsub319 : ∀ m : ℕ, m + 319 - 319 + 321 = m + 321 := fun m => by omega
    simp only [hsub319]
    rw [sumSq_eq L0 L1 P hL01 hL1_le, (mom_Ico_eq L0 L1 hL01 hL1_le).1]
    have hh305 : h ≤ 305 := rowH_le_305 r hl
    have hh_sub : ((305 - h : ℕ) : ℤ) = 305 - (h : ℤ) := Int.ofNat_sub hh305
    rw [hh_sub, Nat.cast_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun m _ => by ring
  have hS3 : ∑ s ∈ Finset.Ico s2 s3, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000) =
      40000 * (sumSq L2 L3 Q : ℤ) := by
    have hc : ∑ s ∈ Finset.Ico s2 s3, (siteMassShift (2 * i + s) : ℤ) * ((rayZPos a r hl s : ℤ) - 4997120000) =
        ∑ s ∈ Finset.Ico s2 s3, (siteMassShift (2 * i + s) : ℤ) *
          (40000 * ((2 * ((2 * i + s - 319 + 321 : ℕ) : ℤ) - (Q : ℤ)) ^ 2)) := by
      refine Finset.sum_congr rfl fun s hs => ?_
      obtain ⟨hlo, hhi⟩ := Finset.mem_Ico.mp hs
      rw [hseg3 s hlo hhi]
      rcases x128_bridge i a s ha with hx | hlt
      · have hq : (2 * ((2 * i + s - 319 + 321 : ℕ) : ℤ) - (Q : ℤ)) = -((rad : ℤ) - x128Int a s) := by
          rw [← hx]
          have hQcast : (Q : ℤ) = (P : ℤ) + (rad : ℤ) := by unfold Q; exact Nat.cast_add P rad
          rw [hQcast]; ring
        rw [hq, neg_sq]; ring
      · have h0 : siteMassShift (2 * i + s) = 0 := by
          unfold siteMassShift
          have hb : Nat.ble 319 (2 * i + s) = false := by
            rw [Bool.eq_false_iff]; intro h'; have := Nat.ble_eq.mp h'; omega
          rw [hb]; rfl
        rw [h0, Nat.cast_zero, zero_mul, zero_mul]
    rw [hc, siteMassShift_sum_Ico (2 * i) s2 s3
        (fun n => 40000 * ((2 * ((n - 319 + 321 : ℕ) : ℤ) - (Q : ℤ)) ^ 2))]
    have hsub319 : ∀ m : ℕ, m + 319 - 319 + 321 = m + 321 := fun m => by omega
    simp only [hsub319]
    rw [sumSq_eq L2 L3 Q hL23 hL3_le, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m _ => by ring
  -- Combine into pos - neg = num + 4 * 10^18
  have hneg_le : Nat.mul (Nat.mul (Nat.sub 305 h) 16384000) (Nat.sub (momU0 L1) (momU0 L0)) ≤
      4000000000000000000 := by
    have h1 : momU0 L1 ≤ 536855238 := momU0_le_total L1 hL1_le
    have h2 : Nat.sub (momU0 L1) (momU0 L0) ≤ 536855238 := by change momU0 L1 - momU0 L0 ≤ _; omega
    have h3 : Nat.sub 305 h ≤ 305 := by change 305 - h ≤ 305; omega
    simp only [nat_mul_eq'']
    nlinarith
  unfold outRayShiftFast outRayInt
  dsimp only
  set neg := Nat.mul (Nat.mul (Nat.sub 305 h) 16384000) (Nat.sub (momU0 L1) (momU0 L0))
  set pos := Nat.add 4000000000000000000
    (Nat.add (Nat.mul qU (sumSq L0 L1 P))
      (Nat.add (Nat.mul 2867200000 (Nat.sub (momU0 L2) (momU0 L1)))
               (Nat.mul 40000 (sumSq L2 L3 Q))))
  have hle_pn : neg ≤ pos := by
    have : 4000000000000000000 ≤ pos := by unfold pos; simp only [nat_add_eq'']; omega
    exact hneg_le.trans this
  have hdiv : ((Nat.div (Nat.sub pos neg) 1000000 : ℕ) : ℤ) = ((pos : ℤ) - (neg : ℤ)) / 1000000 := by
    rw [nat_div_eq'', Int.natCast_ediv, nat_sub_eq'', Int.ofNat_sub hle_pn]; norm_num
  change ((Nat.div (Nat.sub pos neg) 1000000 : ℕ) : ℤ) = _
  rw [hdiv]
  have heq_num : (pos : ℤ) - (neg : ℤ) =
      (((outRayLoop (Nat.mul 2 i) a r hl nSteps 0 0).1 : ℤ) -
        4997120000 * ((outRayLoop (Nat.mul 2 i) a r hl nSteps 0 0).2 : ℤ)) +
      4000000000000 * 1000000 := by
    rw [hnum, hsplit_sum, hS1, hS2, hS3, hS4]
    unfold pos neg
    have h305 : Nat.sub 305 h = 305 - h := rfl
    rw [h305]
    simp only [nat_add_eq'', nat_mul_eq'', Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat]
    ring
  rw [heq_num, Int.add_mul_ediv_right _ _ (by norm_num)]

def shortCumShiftFast (i a r hl len : ℕ) : ℕ :=
  let twoI := Nat.mul 2 i
  let h := rowH r hl
  let qU := rowQU r
  let sCap := nearSCap r a hl
  let s1 := if Nat.ble len sCap then len else sCap
  let L0 := clampM twoI 0
  let L1 := clampM twoI s1
  let L2 := clampM twoI len
  let P := Nat.add (Nat.add (Nat.mul 4 i) (Nat.mul 4 a)) 1
  let d0_1 := Nat.sub (momU0 L1) (momU0 L0)
  let d0_2 := Nat.sub (momU0 L2) (momU0 L1)
  let neg := Nat.mul (Nat.mul (Nat.sub 305 h) 16384000) d0_1
  let pos := Nat.add 4000000000000000000
    (Nat.add (Nat.mul qU (sumSq L0 L1 P))
             (Nat.mul 2867200000 d0_2))
  Nat.div (Nat.sub pos neg) 1000000

theorem shortCumShiftFast_eq (i a r hl len : ℕ) (ha : a < 2) (hr : r < 29) (hhl : hl < 2) :
    (shortCumShiftFast i a r hl len : ℤ) = shortCumInt i a r hl len + 4000000000000 := by
  obtain ⟨hseg1, hseg2⟩ := curveZPos_segments hr ha hhl
  set sCap := nearSCap r a hl
  set s1 := if Nat.ble len sCap then len else sCap
  have hs1_le_len : s1 ≤ len := by
    unfold s1; by_cases h : len ≤ sCap
    · rw [if_pos (Nat.ble_eq.mpr h)]
    · have hb : Nat.ble len sCap = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]; omega
  have hs1_le_cap : s1 ≤ sCap := by
    unfold s1; by_cases h : len ≤ sCap
    · rw [if_pos (Nat.ble_eq.mpr h)]; exact h
    · have hb : Nat.ble len sCap = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]
  have hge_cap : ∀ s, s1 ≤ s → s < len → sCap ≤ s := by
    intro s hs1 hslen
    unfold s1 at hs1
    by_cases h : len ≤ sCap
    · rw [if_pos (Nat.ble_eq.mpr h)] at hs1; omega
    · have hb : Nat.ble len sCap = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true] at hs1; exact hs1
  set h := rowH r hl
  set qU := rowQU r
  set L0 := clampM (2 * i) 0
  set L1 := clampM (2 * i) s1
  set L2 := clampM (2 * i) len
  set P := 4 * i + 4 * a + 1
  have hL01 : L0 ≤ L1 := clampM_mono (Nat.zero_le _)
  have hL12 : L1 ≤ L2 := clampM_mono hs1_le_len
  have hL2_le : L2 ≤ 2688 := clampM_le_2688 _ _
  have hL1_le : L1 ≤ 2688 := hL12.trans hL2_le
  have hnum :
      ((shortCumLoop (Nat.mul 2 i) a r hl len 0 0).1 : ℤ) -
        4997120000 * ((shortCumLoop (Nat.mul 2 i) a r hl len 0 0).2 : ℤ) =
      ∑ s ∈ Finset.range len, (siteMassShift (2 * i + s) : ℤ) * ((curveZPos a r hl s : ℤ) - 4997120000) := by
    have h2i : Nat.mul 2 i = 2 * i := rfl
    rw [h2i, shortCumLoop_spec']
    simp only [Nat.zero_add, Nat.cast_sum, Nat.cast_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun s _ => by ring
  have hsplit_sum :
      ∑ s ∈ Finset.range len, (siteMassShift (2 * i + s) : ℤ) * ((curveZPos a r hl s : ℤ) - 4997120000) =
      (∑ s ∈ Finset.Ico 0 s1, (siteMassShift (2 * i + s) : ℤ) * ((curveZPos a r hl s : ℤ) - 4997120000)) +
      (∑ s ∈ Finset.Ico s1 len, (siteMassShift (2 * i + s) : ℤ) * ((curveZPos a r hl s : ℤ) - 4997120000)) := by
    have g := Finset.sum_Ico_consecutive
      (f := fun s => (siteMassShift (2 * i + s) : ℤ) * ((curveZPos a r hl s : ℤ) - 4997120000))
      (Nat.zero_le s1) hs1_le_len
    rw [← Nat.Ico_zero_eq_range, ← g]
  have hS1 : ∑ s ∈ Finset.Ico 0 s1, (siteMassShift (2 * i + s) : ℤ) * ((curveZPos a r hl s : ℤ) - 4997120000) =
      (qU : ℤ) * (sumSq L0 L1 P : ℤ) - ((305 - h : ℕ) : ℤ) * 16384000 * (Nat.sub (momU0 L1) (momU0 L0) : ℤ) := by
    have hc : ∑ s ∈ Finset.Ico 0 s1, (siteMassShift (2 * i + s) : ℤ) * ((curveZPos a r hl s : ℤ) - 4997120000) =
        ∑ s ∈ Finset.Ico 0 s1, (siteMassShift (2 * i + s) : ℤ) *
          (((h : ℤ) * 16384000 - 4997120000) + (qU : ℤ) * ((2 * ((2 * i + s - 319 + 321 : ℕ) : ℤ) - (P : ℤ)) ^ 2)) := by
      refine Finset.sum_congr rfl fun s hs => ?_
      rw [hseg1 s (lt_of_lt_of_le (Finset.mem_Ico.mp hs).2 hs1_le_cap)]
      unfold f1Nat
      rcases x128_bridge i a s ha with hx | hlt
      · rw [hx, ← xSqNat_eq_sq a s ha]; simp only [nat_add_eq'', nat_mul_eq'']; push_cast; ring
      · have h0 : siteMassShift (2 * i + s) = 0 := by
          unfold siteMassShift
          have hb : Nat.ble 319 (2 * i + s) = false := by
            rw [Bool.eq_false_iff]; intro h'; have := Nat.ble_eq.mp h'; omega
          rw [hb]; rfl
        rw [h0, Nat.cast_zero, zero_mul, zero_mul]
    rw [hc, siteMassShift_sum_Ico (2 * i) 0 s1
        (fun n => ((h : ℤ) * 16384000 - 4997120000) + (qU : ℤ) * ((2 * ((n - 319 + 321 : ℕ) : ℤ) - (P : ℤ)) ^ 2))]
    have hsub319 : ∀ m : ℕ, m + 319 - 319 + 321 = m + 321 := fun m => by omega
    simp only [hsub319]
    rw [sumSq_eq L0 L1 P hL01 hL1_le, (mom_Ico_eq L0 L1 hL01 hL1_le).1]
    have hh_sub : ((305 - h : ℕ) : ℤ) = 305 - (h : ℤ) := Int.ofNat_sub (rowH_le_305 r hl)
    rw [hh_sub, Nat.cast_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun m _ => by ring
  have hS2 : ∑ s ∈ Finset.Ico s1 len, (siteMassShift (2 * i + s) : ℤ) * ((curveZPos a r hl s : ℤ) - 4997120000) =
      2867200000 * (Nat.sub (momU0 L2) (momU0 L1) : ℤ) := by
    have hc : ∑ s ∈ Finset.Ico s1 len, (siteMassShift (2 * i + s) : ℤ) * ((curveZPos a r hl s : ℤ) - 4997120000) =
        ∑ s ∈ Finset.Ico s1 len, (siteMassShift (2 * i + s) : ℤ) * (2867200000 : ℤ) :=
      Finset.sum_congr rfl fun s hs => by
        obtain ⟨hlo, hhi⟩ := Finset.mem_Ico.mp hs
        rw [hseg2 s (hge_cap s hlo hhi)]; norm_num
    rw [hc, siteMassShift_sum_Ico (2 * i) s1 len (fun _ => 2867200000)]
    rw [(mom_Ico_eq L1 L2 hL12 hL2_le).1, Nat.cast_sum, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
  have hneg_le : Nat.mul (Nat.mul (Nat.sub 305 h) 16384000) (Nat.sub (momU0 L1) (momU0 L0)) ≤
      4000000000000000000 := by
    have h1 : momU0 L1 ≤ 536855238 := momU0_le_total L1 hL1_le
    have h2 : Nat.sub (momU0 L1) (momU0 L0) ≤ 536855238 := by change momU0 L1 - momU0 L0 ≤ _; omega
    have h3 : Nat.sub 305 h ≤ 305 := by change 305 - h ≤ 305; omega
    simp only [nat_mul_eq'']; nlinarith
  unfold shortCumShiftFast shortCumInt
  dsimp only
  set neg := Nat.mul (Nat.mul (Nat.sub 305 h) 16384000) (Nat.sub (momU0 L1) (momU0 L0))
  set pos := Nat.add 4000000000000000000
    (Nat.add (Nat.mul qU (sumSq L0 L1 P))
             (Nat.mul 2867200000 (Nat.sub (momU0 L2) (momU0 L1))))
  have hle_pn : neg ≤ pos := by
    have : 4000000000000000000 ≤ pos := by unfold pos; simp only [nat_add_eq'']; omega
    exact hneg_le.trans this
  have hdiv : ((Nat.div (Nat.sub pos neg) 1000000 : ℕ) : ℤ) = ((pos : ℤ) - (neg : ℤ)) / 1000000 := by
    rw [nat_div_eq'', Int.natCast_ediv, nat_sub_eq'', Int.ofNat_sub hle_pn]; norm_num
  change ((Nat.div (Nat.sub pos neg) 1000000 : ℕ) : ℤ) = _
  rw [hdiv]
  have heq_num : (pos : ℤ) - (neg : ℤ) =
      (((shortCumLoop (Nat.mul 2 i) a r hl len 0 0).1 : ℤ) -
        4997120000 * ((shortCumLoop (Nat.mul 2 i) a r hl len 0 0).2 : ℤ)) +
      4000000000000 * 1000000 := by
    rw [hnum, hsplit_sum, hS1, hS2]
    unfold pos neg
    have h305 : Nat.sub 305 h = 305 - h := rfl
    rw [h305]
    simp only [nat_add_eq'', nat_mul_eq'', Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat]
    ring
  rw [heq_num, Int.add_mul_ediv_right _ _ (by norm_num)]

end Witsenhausen.Anchor.Discharge.CenterTable
