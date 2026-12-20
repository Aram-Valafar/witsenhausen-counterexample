import Discharge.CenterTable.DpMin
import Discharge.CenterTable.StartEndFast

/-! Shared O(1) sound box & exact-corner lower bounds for BOTH `Pairs` and `StepL`:
1. `shortLinkValid` / `shortLinkShift`: unified O(1) `Moments`-based short-link lower bound
   proving both `boxShortLinkShift_le` (arbitrary boxes) and `cornerShortLinkShift_le` (`1×1` corners).
2. `boxQLb` / `exactQLb`: O(1) exact lower bounds on `D.charge` via piecewise-linear monotonicity
   of `knotRateFlat`, unimodal `rateFlat`, and `debitSufMaxFlat`.
3. `checkRetainedBox`: O(1) exact integer checker proving all 12 fields of `RetainedPair`. -/

open Set
open scoped Classical
open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid
open Witsenhausen.Anchor.Mesh
open Witsenhausen.Anchor.Tariff

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem nat_add_bb (a b : ℕ) : Nat.add a b = a + b := rfl
private theorem nat_mul_bb (a b : ℕ) : Nat.mul a b = a * b := rfl
private theorem nat_sub_bb (a b : ℕ) : Nat.sub a b = a - b := rfl
private theorem nat_div_bb (a b : ℕ) : Nat.div a b = a / b := rfl

/-! ### Section 1: Unified O(1) `Moments`-based short-link lower bound -/

/-- Absolute distance `|2 * (m + 321) - C|` in `ℕ`. -/
def absDist2 (m C : ℕ) : ℕ :=
  let u := Nat.mul 2 (Nat.add m 321)
  if Nat.ble C u then Nat.sub u C else Nat.sub C u

def quadValNat (h q C m : ℕ) : ℕ :=
  let dx := absDist2 m C
  Nat.add (Nat.mul h 16384000) (Nat.mul q (Nat.mul dx dx))

def nearValNat (h q C m : ℕ) : ℕ :=
  let v := quadValNat h q C m
  if Nat.ble v 7864320000 then v else 7864320000

/-- O(1) check that breakpoints `(m1, m2)` yield a sound lower bound for
`∑_{m ∈ [L_lo, R_hi)} min(near(h1, q1, C1, m), near(h2, q2, C2, m))`, including
the two margin checks on `[L_lo, L_hi)` and `[R_lo, R_hi)`. -/
def shortLinkValid (L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2 : ℕ) : Bool :=
  Nat.ble L_lo L_hi &&
  Nat.ble L_hi m1 &&
  Nat.ble m1 m2 &&
  Nat.ble m2 R_lo &&
  Nat.ble R_lo R_hi &&
  Nat.ble R_hi 2688 &&
  Nat.ble h1 305 &&
  Nat.ble h2 305 &&
  (if Nat.blt L_lo L_hi then
    Nat.ble (Nat.mul h1 16384000) (nearValNat h2 q2 C2 (Nat.sub L_hi 1))
  else true) &&
  (if Nat.blt R_lo R_hi then
    Nat.ble (Nat.mul h2 16384000) (nearValNat h1 q1 C1 R_lo)
  else true) &&
  (if Nat.blt L_hi m1 then
    let v1 := quadValNat h1 q1 C1 (Nat.sub m1 1)
    Nat.ble v1 7864320000 && Nat.ble v1 (nearValNat h2 q2 C2 (Nat.sub m1 1))
  else true) &&
  (if Nat.blt m1 m2 then
    Nat.ble 7864320000 (quadValNat h1 q1 C1 m1) &&
    Nat.ble 7864320000 (quadValNat h2 q2 C2 (Nat.sub m2 1))
  else true) &&
  (if Nat.blt m2 R_lo then
    let v2 := quadValNat h2 q2 C2 m2
    Nat.ble v2 7864320000 && Nat.ble v2 (nearValNat h1 q1 C1 m2)
  else true)

/-- O(1) `Moments`-based shifted lower bound (`+ 4 * 10^12`) on the short-link sum. -/
def shortLinkShift (L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2 : ℕ) : ℕ :=
  let wL0 := momWord L_lo
  let wL1 := momWord L_hi
  let wm1 := momWord m1
  let wm2 := momWord m2
  let wR0 := momWord R_lo
  let wR1 := momWord R_hi
  let uL0 := Nat.mod wL0 1073741824
  let um1 := Nat.mod wm1 1073741824
  let um2 := Nat.mod wm2 1073741824
  let uR1 := Nat.mod wR1 1073741824
  let dLeft := Nat.sub um1 uL0
  let dMid := Nat.sub um2 um1
  let dRight := Nat.sub uR1 um2
  let sq1 := if Nat.ble m1 L_hi then 0 else sumSqWords wL1 wm1 C1
  let sq2 := if Nat.ble R_lo m2 then 0 else sumSqWords wm2 wR0 C2
  let neg1 := Nat.mul (Nat.mul (Nat.sub 305 h1) 16384000) dLeft
  let neg2 := Nat.mul (Nat.mul (Nat.sub 305 h2) 16384000) dRight
  let pos := Nat.add 4000000000000000000
    (Nat.add (Nat.mul q1 sq1)
      (Nat.add (Nat.mul 2867200000 dMid)
               (Nat.mul q2 sq2)))
  Nat.div (Nat.sub pos (Nat.add neg1 neg2)) 1000000

private theorem absDist2_sq_cast (m C : ℕ) :
    ((absDist2 m C : ℤ) ^ 2) = (2 * ((m + 321 : ℕ) : ℤ) - (C : ℤ)) ^ 2 := by
  unfold absDist2; dsimp only
  simp only [nat_add_bb, nat_mul_bb, nat_sub_bb]
  by_cases h : C ≤ 2 * (m + 321)
  · rw [if_pos (Nat.ble_eq.mpr h), Int.ofNat_sub h]; push_cast; ring
  · have hb : Nat.ble C (2 * (m + 321)) = false := by
      rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
    rw [hb, if_neg Bool.false_ne_true, Int.ofNat_sub (by omega)]; push_cast; ring

private theorem absDist2_mono_right {C m1 m2 : ℕ} (h12 : m1 ≤ m2) (hlo : C ≤ 2 * (m1 + 321) + 1) :
    absDist2 m1 C ≤ absDist2 m2 C := by
  unfold absDist2; dsimp only
  simp only [nat_add_bb, nat_mul_bb, nat_sub_bb]
  by_cases h1 : C ≤ 2 * (m1 + 321)
  · rw [if_pos (Nat.ble_eq.mpr h1), if_pos (Nat.ble_eq.mpr (by omega))]; omega
  · have hb1 : Nat.ble C (2 * (m1 + 321)) = false := by
      rw [Bool.eq_false_iff]; intro h'; exact h1 (Nat.ble_eq.mp h')
    rw [hb1, if_neg Bool.false_ne_true]
    by_cases h2 : C ≤ 2 * (m2 + 321)
    · rw [if_pos (Nat.ble_eq.mpr h2)]; omega
    · have hb2 : Nat.ble C (2 * (m2 + 321)) = false := by
        rw [Bool.eq_false_iff]; intro h'; exact h2 (Nat.ble_eq.mp h')
      rw [hb2, if_neg Bool.false_ne_true]; omega

private theorem absDist2_anti_left {C m1 m2 : ℕ} (h12 : m1 ≤ m2) (hhi : 2 * (m2 + 321) ≤ C + 1) :
    absDist2 m2 C ≤ absDist2 m1 C := by
  unfold absDist2; dsimp only
  simp only [nat_add_bb, nat_mul_bb, nat_sub_bb]
  by_cases h2 : C ≤ 2 * (m2 + 321)
  · rw [if_pos (Nat.ble_eq.mpr h2)]
    by_cases h1 : C ≤ 2 * (m1 + 321)
    · rw [if_pos (Nat.ble_eq.mpr h1)]; omega
    · have hb1 : Nat.ble C (2 * (m1 + 321)) = false := by
        rw [Bool.eq_false_iff]; intro h'; exact h1 (Nat.ble_eq.mp h')
      rw [hb1, if_neg Bool.false_ne_true]; omega
  · have hb2 : Nat.ble C (2 * (m2 + 321)) = false := by
      rw [Bool.eq_false_iff]; intro h'; exact h2 (Nat.ble_eq.mp h')
    have hb1 : Nat.ble C (2 * (m1 + 321)) = false := by
      rw [Bool.eq_false_iff]; intro h'; have := Nat.ble_eq.mp h'; omega
    rw [hb2, hb1, if_neg Bool.false_ne_true, if_neg Bool.false_ne_true]; omega

private theorem absDist2_le_of_le_odd {m C Ca : ℕ} (hCa : Ca ≤ C) (hlo : C ≤ 2 * (m + 321) + 1)
    (hodd : Ca % 2 = 1) :
    absDist2 m C ≤ absDist2 m Ca := by
  unfold absDist2; dsimp only
  simp only [nat_add_bb, nat_mul_bb, nat_sub_bb]
  by_cases h1 : C ≤ 2 * (m + 321)
  · rw [if_pos (Nat.ble_eq.mpr h1), if_pos (Nat.ble_eq.mpr (by omega))]; omega
  · have hb1 : Nat.ble C (2 * (m + 321)) = false := by
      rw [Bool.eq_false_iff]; intro h'; exact h1 (Nat.ble_eq.mp h')
    rw [hb1, if_neg Bool.false_ne_true]
    by_cases h2 : Ca ≤ 2 * (m + 321)
    · rw [if_pos (Nat.ble_eq.mpr h2)]; omega
    · have hb2 : Nat.ble Ca (2 * (m + 321)) = false := by
        rw [Bool.eq_false_iff]; intro h'; exact h2 (Nat.ble_eq.mp h')
      rw [hb2, if_neg Bool.false_ne_true]; omega

private theorem absDist2_le_of_ge_odd {m C Ca : ℕ} (hCa : C ≤ Ca) (hhi : 2 * (m + 321) ≤ C + 1)
    (hodd : Ca % 2 = 1) :
    absDist2 m C ≤ absDist2 m Ca := by
  unfold absDist2; dsimp only
  simp only [nat_add_bb, nat_mul_bb, nat_sub_bb]
  by_cases h1 : C ≤ 2 * (m + 321)
  · rw [if_pos (Nat.ble_eq.mpr h1)]
    by_cases h2 : Ca ≤ 2 * (m + 321)
    · rw [if_pos (Nat.ble_eq.mpr h2)]; omega
    · have hb2 : Nat.ble Ca (2 * (m + 321)) = false := by
        rw [Bool.eq_false_iff]; intro h'; exact h2 (Nat.ble_eq.mp h')
      rw [hb2, if_neg Bool.false_ne_true]; omega
  · have hb1 : Nat.ble C (2 * (m + 321)) = false := by
      rw [Bool.eq_false_iff]; intro h'; exact h1 (Nat.ble_eq.mp h')
    have hb2 : Nat.ble Ca (2 * (m + 321)) = false := by
      rw [Bool.eq_false_iff]; intro h'; have := Nat.ble_eq.mp h'; omega
    rw [hb1, hb2, if_neg Bool.false_ne_true, if_neg Bool.false_ne_true]; omega

private theorem quadValNat_mono_right {h q C m1 m2 : ℕ} (h12 : m1 ≤ m2) (hlo : C ≤ 2 * (m1 + 321) + 1) :
    quadValNat h q C m1 ≤ quadValNat h q C m2 := by
  unfold quadValNat; dsimp only
  simp only [nat_add_bb, nat_mul_bb]
  have hd := absDist2_mono_right h12 hlo
  exact Nat.add_le_add_left (Nat.mul_le_mul_left q (Nat.mul_le_mul hd hd)) _

private theorem quadValNat_anti_left {h q C m1 m2 : ℕ} (h12 : m1 ≤ m2) (hhi : 2 * (m2 + 321) ≤ C + 1) :
    quadValNat h q C m2 ≤ quadValNat h q C m1 := by
  unfold quadValNat; dsimp only
  simp only [nat_add_bb, nat_mul_bb]
  have hd := absDist2_anti_left h12 hhi
  exact Nat.add_le_add_left (Nat.mul_le_mul_left q (Nat.mul_le_mul hd hd)) _

private theorem nearValNat_eq_min (h q C m : ℕ) :
    nearValNat h q C m = min (quadValNat h q C m) 7864320000 := by
  unfold nearValNat; dsimp only
  by_cases hle : quadValNat h q C m ≤ 7864320000
  · rw [if_pos (Nat.ble_eq.mpr hle), min_eq_left hle]
  · have hb : Nat.ble (quadValNat h q C m) 7864320000 = false := by
      rw [Bool.eq_false_iff]; intro h'; exact hle (Nat.ble_eq.mp h')
    rw [hb, if_neg Bool.false_ne_true, min_eq_right (le_of_not_ge hle)]

private theorem nearValNat_mono_params {h1 h2 q1 q2 C1 C2 m : ℕ}
    (hh : h1 ≤ h2) (hq : q1 ≤ q2) (hd : absDist2 m C1 ≤ absDist2 m C2) :
    nearValNat h1 q1 C1 m ≤ nearValNat h2 q2 C2 m := by
  rw [nearValNat_eq_min, nearValNat_eq_min]
  refine min_le_min_right _ ?_
  unfold quadValNat; simp only [nat_add_bb, nat_mul_bb]
  exact Nat.add_le_add (Nat.mul_le_mul_right _ hh) (Nat.mul_le_mul hq (Nat.mul_le_mul hd hd))

/-- Exact bridge: `shortLinkShift` is a sound lower bound on any site sum bounded below by
`h1` on `[L_lo, L_hi)`, `min(nearValNat 1, nearValNat 2)` on `[L_hi, R_lo)`, and `h2` on `[R_lo, R_hi)`. -/
theorem shortLinkShift_le_sum
    (L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2 : ℕ)
    (hval : shortLinkValid L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2 = true)
    (hC1 : L_hi < R_lo → C1 ≤ 2 * (L_hi + 321) + 1)
    (hC2 : L_hi < R_lo → 2 * (R_lo - 1 + 321) ≤ C2 + 1)
    (f : ℕ → ℕ)
    (hfL : ∀ m, L_lo ≤ m → m < L_hi → h1 * 16384000 ≤ f m)
    (hfM : ∀ m, L_hi ≤ m → m < R_lo → min (nearValNat h1 q1 C1 m) (nearValNat h2 q2 C2 m) ≤ f m)
    (hfR : ∀ m, R_lo ≤ m → m < R_hi → h2 * 16384000 ≤ f m) :
    ((shortLinkShift L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2 : ℤ) - 4000000000000) * 1000000 ≤
      ∑ m ∈ Finset.Ico L_lo R_hi, (massAtNat m : ℤ) * ((f m : ℤ) - 4997120000) := by
  unfold shortLinkValid at hval; dsimp only at hval
  simp only [Bool.and_eq_true, Nat.ble_eq] at hval
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1l, h2l⟩, h3l⟩, h4l⟩, h5l⟩, hRhi⟩, hh1⟩, hh2⟩, _⟩, _⟩, hseg1⟩, hseg2⟩, hseg3⟩ := hval
  let g : ℕ → ℤ := fun m =>
    if m < L_hi then ((h1 : ℤ) - 305) * 16384000
    else if m < m1 then ((h1 : ℤ) - 305) * 16384000 + (q1 : ℤ) * (2 * ((m + 321 : ℕ) : ℤ) - (C1 : ℤ)) ^ 2
    else if m < m2 then 2867200000
    else if m < R_lo then ((h2 : ℤ) - 305) * 16384000 + (q2 : ℤ) * (2 * ((m + 321 : ℕ) : ℤ) - (C2 : ℤ)) ^ 2
    else ((h2 : ℤ) - 305) * 16384000
  have hg_le : ∀ m ∈ Finset.Ico L_lo R_hi, g m ≤ (f m : ℤ) - 4997120000 := by
    intro m hm
    rw [Finset.mem_Ico] at hm
    unfold g
    by_cases ha : m < L_hi
    · rw [if_pos ha]
      have h := hfL m hm.1 ha
      have hz : (h1 : ℤ) * 16384000 ≤ (f m : ℤ) := by exact_mod_cast h
      linarith
    rw [if_neg ha]
    by_cases hb : m < m1
    · rw [if_pos hb]
      have hlt1 : L_hi < m1 := by omega
      have hLR : L_hi < R_lo := by omega
      rw [if_pos (Nat.blt_eq.mpr hlt1), Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq] at hseg1
      have hq_le : quadValNat h1 q1 C1 m ≤ quadValNat h1 q1 C1 (m1 - 1) :=
        quadValNat_mono_right (by omega) (by have := hC1 hLR; omega)
      have hn1 : nearValNat h1 q1 C1 m = quadValNat h1 q1 C1 m := by
        rw [nearValNat_eq_min, min_eq_left (hq_le.trans hseg1.1)]
      have hn2 : nearValNat h2 q2 C2 (m1 - 1) ≤ nearValNat h2 q2 C2 m := by
        rw [nearValNat_eq_min, nearValNat_eq_min]
        exact min_le_min_right _ (quadValNat_anti_left (by omega) (by have := hC2 hLR; omega))
      have hmin_eq : min (nearValNat h1 q1 C1 m) (nearValNat h2 q2 C2 m) = quadValNat h1 q1 C1 m := by
        rw [hn1, min_eq_left (hq_le.trans (hseg1.2.trans hn2))]
      have hfm : quadValNat h1 q1 C1 m ≤ f m := hmin_eq ▸ hfM m (by omega) (by omega)
      have hqz : (quadValNat h1 q1 C1 m : ℤ) =
          (h1 : ℤ) * 16384000 + (q1 : ℤ) * (2 * ((m + 321 : ℕ) : ℤ) - (C1 : ℤ)) ^ 2 := by
        unfold quadValNat; simp only [nat_add_bb, nat_mul_bb]
        rw [Nat.cast_add, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, ← sq, absDist2_sq_cast m C1]; norm_num
      have hfz : (quadValNat h1 q1 C1 m : ℤ) ≤ (f m : ℤ) := by exact_mod_cast hfm
      linarith
    rw [if_neg hb]
    by_cases hc : m < m2
    · rw [if_pos hc]
      have hlt2 : m1 < m2 := by omega
      have hLR : L_hi < R_lo := by omega
      rw [if_pos (Nat.blt_eq.mpr hlt2), Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq, nat_sub_bb] at hseg2
      have hq1 : 7864320000 ≤ quadValNat h1 q1 C1 m :=
        hseg2.1.trans (quadValNat_mono_right (by omega) (by have := hC1 hLR; omega))
      have hq2 : 7864320000 ≤ quadValNat h2 q2 C2 m :=
        hseg2.2.trans (quadValNat_anti_left (by omega) (by have := hC2 hLR; omega))
      have hn1 : nearValNat h1 q1 C1 m = 7864320000 := by rw [nearValNat_eq_min, min_eq_right hq1]
      have hn2 : nearValNat h2 q2 C2 m = 7864320000 := by rw [nearValNat_eq_min, min_eq_right hq2]
      have hfm : 7864320000 ≤ f m := by
        have h := hfM m (by omega) (by omega); rw [hn1, hn2, min_self] at h; exact h
      have hfz : (7864320000 : ℤ) ≤ (f m : ℤ) := by exact_mod_cast hfm
      linarith
    rw [if_neg hc]
    by_cases hd : m < R_lo
    · rw [if_pos hd]
      have hlt3 : m2 < R_lo := by omega
      have hLR : L_hi < R_lo := by omega
      rw [if_pos (Nat.blt_eq.mpr hlt3), Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq] at hseg3
      have hq_le : quadValNat h2 q2 C2 m ≤ quadValNat h2 q2 C2 m2 :=
        quadValNat_anti_left (by omega) (by have := hC2 hLR; omega)
      have hn2 : nearValNat h2 q2 C2 m = quadValNat h2 q2 C2 m := by
        rw [nearValNat_eq_min, min_eq_left (hq_le.trans hseg3.1)]
      have hn1 : nearValNat h1 q1 C1 m2 ≤ nearValNat h1 q1 C1 m := by
        rw [nearValNat_eq_min, nearValNat_eq_min]
        exact min_le_min_right _ (quadValNat_mono_right (by omega) (by have := hC1 hLR; omega))
      have hmin_eq : min (nearValNat h1 q1 C1 m) (nearValNat h2 q2 C2 m) = quadValNat h2 q2 C2 m := by
        rw [hn2, min_eq_right (hq_le.trans (hseg3.2.trans hn1))]
      have hfm : quadValNat h2 q2 C2 m ≤ f m := hmin_eq ▸ hfM m (by omega) hd
      have hqz : (quadValNat h2 q2 C2 m : ℤ) =
          (h2 : ℤ) * 16384000 + (q2 : ℤ) * (2 * ((m + 321 : ℕ) : ℤ) - (C2 : ℤ)) ^ 2 := by
        unfold quadValNat; simp only [nat_add_bb, nat_mul_bb]
        rw [Nat.cast_add, Nat.cast_mul, Nat.cast_mul, Nat.cast_mul, ← sq, absDist2_sq_cast m C2]; norm_num
      have hfz : (quadValNat h2 q2 C2 m : ℤ) ≤ (f m : ℤ) := by exact_mod_cast hfm
      linarith
    · rw [if_neg hd]
      have h := hfR m (by omega) hm.2
      have hz : (h2 : ℤ) * 16384000 ≤ (f m : ℤ) := by exact_mod_cast h
      linarith
  have hsum_ge : ∑ m ∈ Finset.Ico L_lo R_hi, (massAtNat m : ℤ) * g m ≤
      ∑ m ∈ Finset.Ico L_lo R_hi, (massAtNat m : ℤ) * ((f m : ℤ) - 4997120000) :=
    Finset.sum_le_sum fun m hm => mul_le_mul_of_nonneg_left (hg_le m hm) (Nat.cast_nonneg _)
  have hsplit : ∑ m ∈ Finset.Ico L_lo R_hi, (massAtNat m : ℤ) * g m =
      (∑ m ∈ Finset.Ico L_lo L_hi, (massAtNat m : ℤ) * g m) +
      (∑ m ∈ Finset.Ico L_hi m1, (massAtNat m : ℤ) * g m) +
      (∑ m ∈ Finset.Ico m1 m2, (massAtNat m : ℤ) * g m) +
      (∑ m ∈ Finset.Ico m2 R_lo, (massAtNat m : ℤ) * g m) +
      (∑ m ∈ Finset.Ico R_lo R_hi, (massAtNat m : ℤ) * g m) := by
    rw [Finset.sum_Ico_consecutive _ h1l h2l,
        Finset.sum_Ico_consecutive _ (h1l.trans h2l) h3l,
        Finset.sum_Ico_consecutive _ ((h1l.trans h2l).trans h3l) h4l,
        Finset.sum_Ico_consecutive _ (((h1l.trans h2l).trans h3l).trans h4l) h5l]
  have hs0 : ∑ m ∈ Finset.Ico L_lo L_hi, (massAtNat m : ℤ) * g m =
      (((h1 : ℤ) - 305) * 16384000) * ((Nat.sub (momU0 L_hi) (momU0 L_lo) : ℕ) : ℤ) := by
    rw [(mom_Ico_eq L_lo L_hi h1l (by omega)).1, Nat.cast_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m hm => ?_
    rw [Finset.mem_Ico] at hm; unfold g; rw [if_pos hm.2]; ring
  have hs1 : ∑ m ∈ Finset.Ico L_hi m1, (massAtNat m : ℤ) * g m =
      (((h1 : ℤ) - 305) * 16384000) * ((Nat.sub (momU0 m1) (momU0 L_hi) : ℕ) : ℤ) +
      (q1 : ℤ) * (sumSq L_hi m1 C1 : ℤ) := by
    rw [(mom_Ico_eq L_hi m1 h2l (by omega)).1, sumSq_eq L_hi m1 C1 h2l (by omega),
        Nat.cast_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun m hm => ?_
    rw [Finset.mem_Ico] at hm; unfold g
    rw [if_neg (by omega), if_pos hm.2]; ring
  have hs2 : ∑ m ∈ Finset.Ico m1 m2, (massAtNat m : ℤ) * g m =
      2867200000 * ((Nat.sub (momU0 m2) (momU0 m1) : ℕ) : ℤ) := by
    rw [(mom_Ico_eq m1 m2 h3l (by omega)).1, Nat.cast_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m hm => ?_
    rw [Finset.mem_Ico] at hm; unfold g
    rw [if_neg (by omega), if_neg (by omega), if_pos hm.2]; ring
  have hs3 : ∑ m ∈ Finset.Ico m2 R_lo, (massAtNat m : ℤ) * g m =
      (((h2 : ℤ) - 305) * 16384000) * ((Nat.sub (momU0 R_lo) (momU0 m2) : ℕ) : ℤ) +
      (q2 : ℤ) * (sumSq m2 R_lo C2 : ℤ) := by
    rw [(mom_Ico_eq m2 R_lo h4l (by omega)).1, sumSq_eq m2 R_lo C2 h4l (by omega),
        Nat.cast_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun m hm => ?_
    rw [Finset.mem_Ico] at hm; unfold g
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos hm.2]; ring
  have hs4 : ∑ m ∈ Finset.Ico R_lo R_hi, (massAtNat m : ℤ) * g m =
      (((h2 : ℤ) - 305) * 16384000) * ((Nat.sub (momU0 R_hi) (momU0 R_lo) : ℕ) : ℤ) := by
    rw [(mom_Ico_eq R_lo R_hi h5l hRhi).1, Nat.cast_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m hm => ?_
    rw [Finset.mem_Ico] at hm; unfold g
    rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_neg (by omega)]; ring
  have huL : momU0 L_lo ≤ momU0 L_hi ∧ momU0 L_hi ≤ momU0 m1 := by
    rw [(mom_eq_sums L_lo (by omega)).1, (mom_eq_sums L_hi (by omega)).1, (mom_eq_sums m1 (by omega)).1]
    exact ⟨Finset.sum_le_sum_of_subset (Finset.range_mono h1l),
           Finset.sum_le_sum_of_subset (Finset.range_mono h2l)⟩
  have huR : momU0 m2 ≤ momU0 R_lo ∧ momU0 R_lo ≤ momU0 R_hi := by
    rw [(mom_eq_sums m2 (by omega)).1, (mom_eq_sums R_lo (by omega)).1, (mom_eq_sums R_hi hRhi).1]
    exact ⟨Finset.sum_le_sum_of_subset (Finset.range_mono h4l),
           Finset.sum_le_sum_of_subset (Finset.range_mono h5l)⟩
  have hdL : Nat.sub (momU0 L_hi) (momU0 L_lo) + Nat.sub (momU0 m1) (momU0 L_hi) =
      Nat.sub (momU0 m1) (momU0 L_lo) := by simp only [nat_sub_bb]; omega
  have hdR : Nat.sub (momU0 R_lo) (momU0 m2) + Nat.sub (momU0 R_hi) (momU0 R_lo) =
      Nat.sub (momU0 R_hi) (momU0 m2) := by simp only [nat_sub_bb]; omega
  have hsum_exact : ∑ m ∈ Finset.Ico L_lo R_hi, (massAtNat m : ℤ) * g m =
      ((q1 : ℤ) * (sumSq L_hi m1 C1 : ℤ) + 2867200000 * ((Nat.sub (momU0 m2) (momU0 m1) : ℕ) : ℤ) +
        (q2 : ℤ) * (sumSq m2 R_lo C2 : ℤ)) -
      (((Nat.sub 305 h1 : ℕ) : ℤ) * 16384000 * ((Nat.sub (momU0 m1) (momU0 L_lo) : ℕ) : ℤ) +
       ((Nat.sub 305 h2 : ℕ) : ℤ) * 16384000 * ((Nat.sub (momU0 R_hi) (momU0 m2) : ℕ) : ℤ)) := by
    rw [hsplit, hs0, hs1, hs2, hs3, hs4]
    have h305_1 : ((Nat.sub 305 h1 : ℕ) : ℤ) = 305 - (h1 : ℤ) := by rw [nat_sub_bb, Int.ofNat_sub hh1]; norm_num
    have h305_2 : ((Nat.sub 305 h2 : ℕ) : ℤ) = 305 - (h2 : ℤ) := by rw [nat_sub_bb, Int.ofNat_sub hh2]; norm_num
    have hdLz : ((Nat.sub (momU0 L_hi) (momU0 L_lo) : ℕ) : ℤ) + ((Nat.sub (momU0 m1) (momU0 L_hi) : ℕ) : ℤ) =
        ((Nat.sub (momU0 m1) (momU0 L_lo) : ℕ) : ℤ) := by exact_mod_cast hdL
    have hdRz : ((Nat.sub (momU0 R_lo) (momU0 m2) : ℕ) : ℤ) + ((Nat.sub (momU0 R_hi) (momU0 R_lo) : ℕ) : ℤ) =
        ((Nat.sub (momU0 R_hi) (momU0 m2) : ℕ) : ℤ) := by exact_mod_cast hdR
    rw [h305_1, h305_2, ← hdLz, ← hdRz]; ring
  have htot_sum : Nat.sub (momU0 m1) (momU0 L_lo) + Nat.sub (momU0 R_hi) (momU0 m2) ≤ 536855238 := by
    have hm12 : momU0 m1 ≤ momU0 m2 := by
      rw [(mom_eq_sums m1 (by omega)).1, (mom_eq_sums m2 (by omega)).1]
      exact Finset.sum_le_sum_of_subset (Finset.range_mono h3l)
    have hR := momU0_le_total R_hi hRhi
    simp only [nat_sub_bb]; omega
  have hneg_le : Nat.sub 305 h1 * 16384000 * Nat.sub (momU0 m1) (momU0 L_lo) +
      Nat.sub 305 h2 * 16384000 * Nat.sub (momU0 R_hi) (momU0 m2) ≤ 4000000000000000000 := by
    have h1b : Nat.sub 305 h1 ≤ 305 := by simp only [nat_sub_bb]; omega
    have h2b : Nat.sub 305 h2 ≤ 305 := by simp only [nat_sub_bb]; omega
    have ha : Nat.sub 305 h1 * 16384000 * Nat.sub (momU0 m1) (momU0 L_lo) ≤
        305 * 16384000 * Nat.sub (momU0 m1) (momU0 L_lo) :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h1b)
    have hb : Nat.sub 305 h2 * 16384000 * Nat.sub (momU0 R_hi) (momU0 m2) ≤
        305 * 16384000 * Nat.sub (momU0 R_hi) (momU0 m2) :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h2b)
    have hc : 305 * 16384000 * (Nat.sub (momU0 m1) (momU0 L_lo) + Nat.sub (momU0 R_hi) (momU0 m2)) ≤
        305 * 16384000 * 536855238 := Nat.mul_le_mul_left _ htot_sum
    omega
  have hsh_eq : shortLinkShift L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2 =
      (4000000000000000000 + (q1 * sumSq L_hi m1 C1 + (2867200000 * Nat.sub (momU0 m2) (momU0 m1) + q2 * sumSq m2 R_lo C2)) -
        (Nat.sub 305 h1 * 16384000 * Nat.sub (momU0 m1) (momU0 L_lo) +
         Nat.sub 305 h2 * 16384000 * Nat.sub (momU0 R_hi) (momU0 m2))) / 1000000 := by
    unfold shortLinkShift; dsimp only
    rw [sumSqWords_eq, sumSqWords_eq]; rfl
  rw [hsh_eq]
  set P := q1 * sumSq L_hi m1 C1 + (2867200000 * Nat.sub (momU0 m2) (momU0 m1) + q2 * sumSq m2 R_lo C2)
  set N := Nat.sub 305 h1 * 16384000 * Nat.sub (momU0 m1) (momU0 L_lo) +
           Nat.sub 305 h2 * 16384000 * Nat.sub (momU0 R_hi) (momU0 m2)
  have hdiv_le : ((4000000000000000000 + P - N) / 1000000) * 1000000 ≤ 4000000000000000000 + P - N :=
    Nat.div_mul_le_self _ _
  have hdiv_z : ((((4000000000000000000 + P - N) / 1000000 : ℕ) : ℤ) - 4000000000000) * 1000000 ≤
      (P : ℤ) - (N : ℤ) := by
    have h1' : ((((4000000000000000000 + P - N) / 1000000 : ℕ) : ℤ)) * 1000000 ≤
        ((4000000000000000000 + P - N : ℕ) : ℤ) := by exact_mod_cast hdiv_le
    have h2' : ((4000000000000000000 + P - N : ℕ) : ℤ) = 4000000000000000000 + (P : ℤ) - (N : ℤ) := by
      rw [Int.ofNat_sub (by omega)]; push_cast; ring
    linarith
  have hPN : (P : ℤ) - (N : ℤ) = ∑ m ∈ Finset.Ico L_lo R_hi, (massAtNat m : ℤ) * g m := by
    rw [hsum_exact]; unfold P N; push_cast; ring
  linarith

/-- Direct exact identity expressing `D.link i j x y` (when `D.short i j = true`) as a site sum
over `Finset.Ico (clampM (2 * i.i.val) 0) (clampM (2 * j.i.val) 0)` using `nearValNat`. -/
theorem D_link_short_eq_Ico {i j : Cell} (_hfol : i.follows j) (hsh : D.short i j = true) (x y : Corner) :
    D.link i j x y =
      ((∑ m ∈ Finset.Ico (clampM (Nat.mul 2 i.i.val) 0) (clampM (Nat.mul 2 j.i.val) 0),
        (massAtNat m : ℤ) *
          ((min (nearValNat (rowH i.j.val (cornerH x)) (rowQU i.j.val) (4 * i.i.val + 4 * cornerPos x + 1) m)
                (nearValNat (rowH j.j.val (cornerH y)) (rowQU j.j.val) (4 * j.i.val + 4 * cornerPos y + 1) m) : ℤ)
            - 4997120000) : ℤ) : ℝ) / (1000000 * 2 ^ 43) := by
  have hpos_i : i.pos x = ((4 * (i.i.val : ℝ) + 4 * (cornerPos x : ℝ) - 3328)) / 128 := by
    fin_cases x <;> dsimp [Cell.pos, Cell.right, Cell.left, cornerPos] <;>
      simp only [nat_div_bb] <;> ring
  have hpos_j : j.pos y = ((4 * (j.i.val : ℝ) + 4 * (cornerPos y : ℝ) - 3328)) / 128 := by
    fin_cases y <;> dsimp [Cell.pos, Cell.right, Cell.left, cornerPos] <;>
      simp only [nat_div_bb] <;> ring
  have hnear_i : ∀ m : ℕ,
      (D.row i.j).near (D.h i x) (Mesh.x ((m : ℤ) - 1344) - i.pos x) =
        (nearValNat (rowH i.j.val (cornerH x)) (rowQU i.j.val) (4 * i.i.val + 4 * cornerPos x + 1) m : ℝ) /
          (1000000 * 16384) := by
    intro m
    rw [nearValNat_eq_min, D_h_eq_rowH, hpos_i]
    unfold Tariff.near Mesh.x D rowTariff quadValNat; dsimp only
    have hq : rowQU i.j.val = (rowSpecs i.j).qU := by unfold rowQU; rw [rowSpecNat_eq]
    rw [hq, Nat.cast_min, ← min_div_div_right (by norm_num : (0 : ℝ) ≤ 1000000 * 16384)]
    rw [min_comm (0.48 : ℝ)]
    congr 1
    · have hsq : ((absDist2 m (4 * i.i.val + 4 * cornerPos x + 1) : ℕ) : ℝ) ^ 2 =
          (2 * ((m : ℝ) + 321) - (4 * (i.i.val : ℝ) + 4 * (cornerPos x : ℝ) + 1)) ^ 2 := by
        have hz := absDist2_sq_cast m (4 * i.i.val + 4 * cornerPos x + 1)
        have hr : (((absDist2 m (4 * i.i.val + 4 * cornerPos x + 1) : ℤ) ^ 2 : ℤ) : ℝ) =
            (((2 * ((m + 321 : ℕ) : ℤ) - ((4 * i.i.val + 4 * cornerPos x + 1 : ℕ) : ℤ)) ^ 2 : ℤ) : ℝ) :=
          congrArg (fun z : ℤ => (z : ℝ)) hz
        push_cast at hr; exact hr
      simp only [nat_add_bb, nat_mul_bb, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat]
      have hmul : ((absDist2 m (4 * i.i.val + 4 * cornerPos x + 1) : ℕ) : ℝ) *
          ((absDist2 m (4 * i.i.val + 4 * cornerPos x + 1) : ℕ) : ℝ) =
          ((absDist2 m (4 * i.i.val + 4 * cornerPos x + 1) : ℕ) : ℝ) ^ 2 := (sq _).symm
      rw [hmul, hsq]; push_cast; ring
    · norm_num
  have hnear_j : ∀ m : ℕ,
      (D.row j.j).near (D.h j y) (j.pos y - Mesh.x ((m : ℤ) - 1344)) =
        (nearValNat (rowH j.j.val (cornerH y)) (rowQU j.j.val) (4 * j.i.val + 4 * cornerPos y + 1) m : ℝ) /
          (1000000 * 16384) := by
    intro m
    rw [nearValNat_eq_min, D_h_eq_rowH, hpos_j]
    unfold Tariff.near Mesh.x D rowTariff quadValNat; dsimp only
    have hq : rowQU j.j.val = (rowSpecs j.j).qU := by unfold rowQU; rw [rowSpecNat_eq]
    rw [hq, Nat.cast_min, ← min_div_div_right (by norm_num : (0 : ℝ) ≤ 1000000 * 16384)]
    rw [min_comm (0.48 : ℝ)]
    congr 1
    · have hsq : ((absDist2 m (4 * j.i.val + 4 * cornerPos y + 1) : ℕ) : ℝ) ^ 2 =
          (2 * ((m : ℝ) + 321) - (4 * (j.i.val : ℝ) + 4 * (cornerPos y : ℝ) + 1)) ^ 2 := by
        have hz := absDist2_sq_cast m (4 * j.i.val + 4 * cornerPos y + 1)
        have hr : (((absDist2 m (4 * j.i.val + 4 * cornerPos y + 1) : ℤ) ^ 2 : ℤ) : ℝ) =
            (((2 * ((m + 321 : ℕ) : ℤ) - ((4 * j.i.val + 4 * cornerPos y + 1 : ℕ) : ℤ)) ^ 2 : ℤ) : ℝ) :=
          congrArg (fun z : ℤ => (z : ℝ)) hz
        push_cast at hr; exact hr
      simp only [nat_add_bb, nat_mul_bb, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat]
      have hmul : ((absDist2 m (4 * j.i.val + 4 * cornerPos y + 1) : ℕ) : ℝ) *
          ((absDist2 m (4 * j.i.val + 4 * cornerPos y + 1) : ℕ) : ℝ) =
          ((absDist2 m (4 * j.i.val + 4 * cornerPos y + 1) : ℕ) : ℝ) ^ 2 := (sq _).symm
      rw [hmul, hsq]; push_cast; ring
    · norm_num
  have hwt : ∀ m : ℕ, m < 2688 → weight D.w ((m : ℤ) - 1344) = (massAtNat m : ℝ) / 2 ^ 29 := by
    intro m hm
    unfold weight Table.w D massAtNat massAt; dsimp only
    have hto : ((m : ℤ) - 1344 + 1344).toNat = m := by omega
    rw [dif_pos (by omega)]
    simp only [hto, Nat.blt_eq, nat_sub_bb]
    by_cases h1344 : m < 1344
    · rw [if_pos h1344, if_pos h1344]
    · rw [if_neg h1344, if_neg h1344, if_pos hm]
  have hgap_iff : ∀ m : ℕ, m < 2688 →
      (Mesh.x ((m : ℤ) - 1344) ∈ gapOf i j ↔
        clampM (Nat.mul 2 i.i.val) 0 ≤ m ∧ m < clampM (Nat.mul 2 j.i.val) 0) := by
    intro m hm
    unfold gapOf Cell.mid Cell.left Mesh.x clampM
    simp only [mem_Ioc, nat_add_bb, Nat.add_zero, nat_mul_bb, nat_sub_bb, Nat.blt_eq]
    have h1 : ((i.i.val : ℝ) - 832) / 32 + 1 / 64 < (2 * (((m : ℤ) - 1344 : ℤ) : ℝ) + 1) / 128 ↔
        2 * i.i.val ≤ m + 319 := by
      push_cast
      constructor
      · intro hlt
        have hz : 4 * (i.i.val : ℤ) - 639 < 2 * (m : ℤ) := by
          exact_mod_cast (show 4 * (i.i.val : ℝ) - 639 < 2 * (m : ℝ) by linarith)
        omega
      · intro hle
        have hr : 2 * (i.i.val : ℝ) ≤ (m : ℝ) + 319 := by exact_mod_cast hle
        linarith
    have h2 : (2 * (((m : ℤ) - 1344 : ℤ) : ℝ) + 1) / 128 ≤ ((j.i.val : ℝ) - 832) / 32 + 1 / 64 ↔
        m + 319 < 2 * j.i.val := by
      push_cast
      constructor
      · intro hle
        have hz : 2 * (m : ℤ) ≤ 4 * (j.i.val : ℤ) - 639 := by
          exact_mod_cast (show 2 * (m : ℝ) ≤ 4 * (j.i.val : ℝ) - 639 by linarith)
        omega
      · intro hlt
        have hr : (m : ℝ) + 320 ≤ 2 * (j.i.val : ℝ) := by exact_mod_cast (show m + 320 ≤ 2 * j.i.val by omega)
        linarith
    rw [h1, h2]
    split_ifs <;> omega
  unfold Table.link gapSum block price
  rw [← Finset.sum_filter_add_sum_filter_not sites (fun k => Mesh.x k ∈ gapOf i j)]
  have hzero : ∑ k ∈ sites.filter (fun k => ¬(Mesh.x k ∈ gapOf i j)),
      weight D.w k * (gapOf i j).indicator
        (fun u => (D.row i.j).between (D.row j.j) (D.short i j) (D.h i x) (D.h j y) (i.pos x) (j.pos y) u - 0.305)
        (Mesh.x k) = 0 :=
    Finset.sum_eq_zero fun k hk => by rw [indicator_of_notMem (Finset.mem_filter.mp hk).2, mul_zero]
  rw [hzero, add_zero, Int.cast_sum, Finset.sum_div]
  refine Finset.sum_bij (fun k _ => (k + 1344).toNat) ?_ ?_ ?_ ?_
  · intro k hk
    dsimp only
    obtain ⟨hks, hgap⟩ := Finset.mem_filter.mp hk
    obtain ⟨hlo, hhi⟩ := Finset.mem_Icc.mp hks
    have hm_lt : (k + 1344).toNat < 2688 := by omega
    have hk_eq : (((k + 1344).toNat : ℕ) : ℤ) - 1344 = k := by omega
    rw [← hk_eq] at hgap
    exact Finset.mem_Ico.mpr ((hgap_iff _ hm_lt).mp hgap)
  · intro k1 hk1 k2 hk2 heq
    dsimp only at heq
    have h1 := Finset.mem_Icc.mp (Finset.mem_filter.mp hk1).1
    have h2 := Finset.mem_Icc.mp (Finset.mem_filter.mp hk2).1
    omega
  · intro m hm
    obtain ⟨hm1, hm2⟩ := Finset.mem_Ico.mp hm
    have hm_lt : m < 2688 := lt_of_lt_of_le hm2 (clampM_le_2688 _ _)
    refine ⟨(m : ℤ) - 1344, Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩,
      (hgap_iff m hm_lt).mpr ⟨hm1, hm2⟩⟩, by dsimp only; omega⟩
  · intro k hk
    dsimp only
    obtain ⟨hks, hgap⟩ := Finset.mem_filter.mp hk
    obtain ⟨hlo, hhi⟩ := Finset.mem_Icc.mp hks
    set m := (k + 1344).toNat
    have hm_lt : m < 2688 := by omega
    have hk_eq : (m : ℤ) - 1344 = k := by omega
    rw [indicator_of_mem hgap, ← hk_eq, hwt m hm_lt]
    unfold Tariff.between
    rw [hsh]; simp only [↓reduceIte]
    rw [hnear_i m, hnear_j m, min_div_div_right (by norm_num : (0 : ℝ) ≤ 1000000 * 16384)]
    rw [Int.cast_mul, Int.cast_sub, Int.cast_natCast, Int.cast_min, Int.cast_natCast, Int.cast_natCast]
    have hconst : (0.305 : ℝ) = 4997120000 / (1000000 * 16384) := by norm_num
    rw [hconst, ← sub_div]; ring

private theorem clampM_bounds_C1 {i1 L_hi : ℕ} (hEq : L_hi = clampM (Nat.mul 2 i1) 0) (hlt : L_hi < 2688) :
    4 * i1 + 5 ≤ 2 * (L_hi + 321) + 1 := by
  unfold clampM at hEq; simp only [nat_add_bb, Nat.add_zero, nat_mul_bb, nat_sub_bb, Nat.blt_eq] at hEq
  split_ifs at hEq <;> omega

private theorem clampM_bounds_C2 {j0 R_lo : ℕ} (hEq : R_lo = clampM (Nat.mul 2 j0) 0) (hpos : 0 < R_lo) :
    2 * (R_lo - 1 + 321) ≤ 4 * j0 + 1 + 1 := by
  unfold clampM at hEq; simp only [nat_add_bb, Nat.add_zero, nat_mul_bb, nat_sub_bb, Nat.blt_eq] at hEq
  split_ifs at hEq <;> omega

private theorem clampM_mono_two {a b : ℕ} (h : a ≤ b) :
    clampM (Nat.mul 2 a) 0 ≤ clampM (Nat.mul 2 b) 0 := by
  unfold clampM; simp only [nat_add_bb, Nat.add_zero, nat_mul_bb, nat_sub_bb, Nat.blt_eq]
  split_ifs <;> omega

/-- Master unified soundness theorem for `shortLinkShift` on ANY box `[i0, i1] × [j0, j1] × [r1a, r1b] × [r2a, r2b]`
with general `(h1, q1, C1, h2, q2, C2)` bounds. Covers BOTH `boxShortLinkShift_le` AND `cornerShortLinkShift_le`! -/
theorem link_ge_shortLinkShift
    (i0 i1 j0 j1 m1 m2 h1 q1 C1 h2 q2 C2 : ℕ)
    (hval : shortLinkValid (clampM (Nat.mul 2 i0) 0) (clampM (Nat.mul 2 i1) 0) m1 m2
      (clampM (Nat.mul 2 j0) 0) (clampM (Nat.mul 2 j1) 0) h1 q1 C1 h2 q2 C2 = true)
    (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi_lo : i0 ≤ i.i.val) (hi_hi : i.i.val ≤ i1) (hj_lo : j0 ≤ j.i.val) (hj_hi : j.i.val ≤ j1)
    (x y : Corner)
    (hh1 : h1 ≤ rowH i.j.val (cornerH x)) (hq1 : q1 ≤ rowQU i.j.val)
    (hC1_le : 4 * i.i.val + 4 * cornerPos x + 1 ≤ C1) (hC1_hi : C1 ≤ 4 * i1 + 5)
    (hh2 : h2 ≤ rowH j.j.val (cornerH y)) (hq2 : q2 ≤ rowQU j.j.val)
    (hC2_ge : C2 ≤ 4 * j.i.val + 4 * cornerPos y + 1) (hC2_lo : 4 * j0 + 1 ≤ C2) :
    ((shortLinkShift (clampM (Nat.mul 2 i0) 0) (clampM (Nat.mul 2 i1) 0) m1 m2
        (clampM (Nat.mul 2 j0) 0) (clampM (Nat.mul 2 j1) 0) h1 q1 C1 h2 q2 C2 : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤
      D.link i j x y := by
  set L_lo := clampM (Nat.mul 2 i0) 0
  set L_hi := clampM (Nat.mul 2 i1) 0
  set R_lo := clampM (Nat.mul 2 j0) 0
  set R_hi := clampM (Nat.mul 2 j1) 0
  set Li := clampM (Nat.mul 2 i.i.val) 0
  set Rj := clampM (Nat.mul 2 j.i.val) 0
  have hval_c := hval
  unfold shortLinkValid at hval_c; dsimp only at hval_c
  simp only [Bool.and_eq_true, Nat.ble_eq] at hval_c
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h1l, h2l⟩, h3l⟩, h4l⟩, h5l⟩, hRhi⟩, hh1_305⟩, hh2_305⟩, hmargL⟩, hmargR⟩, _⟩, _⟩, _⟩ := hval_c
  have hLi_bounds : L_lo ≤ Li ∧ Li ≤ L_hi := ⟨clampM_mono_two hi_lo, clampM_mono_two hi_hi⟩
  have hRj_bounds : R_lo ≤ Rj ∧ Rj ≤ R_hi := ⟨clampM_mono_two hj_lo, clampM_mono_two hj_hi⟩
  set h1a := rowH i.j.val (cornerH x)
  set q1a := rowQU i.j.val
  set C1a := 4 * i.i.val + 4 * cornerPos x + 1
  set h2a := rowH j.j.val (cornerH y)
  set q2a := rowQU j.j.val
  set C2a := 4 * j.i.val + 4 * cornerPos y + 1
  let f : ℕ → ℕ := fun m =>
    if Li ≤ m ∧ m < Rj then min (nearValNat h1a q1a C1a m) (nearValNat h2a q2a C2a m) else 4997120000
  have hC1_bound : ∀ m, L_hi ≤ m → L_hi < 2688 → C1 ≤ 2 * (m + 321) + 1 := fun m hm hlt => by
    have := clampM_bounds_C1 (i1 := i1) (L_hi := L_hi) rfl hlt; omega
  have hC2_bound : ∀ m, m < R_lo → 0 < R_lo → 2 * (m + 321) ≤ C2 + 1 := fun m hm hpos => by
    have := clampM_bounds_C2 (j0 := j0) (R_lo := R_lo) rfl hpos; omega
  have hodd1 : C1a % 2 = 1 := by unfold C1a; omega
  have hodd2 : C2a % 2 = 1 := by unfold C2a; omega
  have hfL : ∀ m, L_lo ≤ m → m < L_hi → h1 * 16384000 ≤ f m := by
    intro m hm1 hm2
    unfold f
    split_ifs with hmem
    · rw [if_pos (Nat.blt_eq.mpr (by omega)), Nat.ble_eq, nat_mul_bb, nat_sub_bb] at hmargL
      have hn1 : h1 * 16384000 ≤ nearValNat h1a q1a C1a m := by
        rw [nearValNat_eq_min]
        refine le_min ?_ (by omega)
        unfold quadValNat; simp only [nat_add_bb, nat_mul_bb]
        exact (Nat.mul_le_mul_right _ hh1).trans (Nat.le_add_right _ _)
      have hn2 : nearValNat h2 q2 C2 (L_hi - 1) ≤ nearValNat h2a q2a C2a m := by
        have hposR : 0 < R_lo := by omega
        have h2le : 2 * (L_hi - 1 + 321) ≤ C2 + 1 := hC2_bound (L_hi - 1) (by omega) hposR
        have hstep1 : nearValNat h2 q2 C2 (L_hi - 1) ≤ nearValNat h2 q2 C2 m := by
          rw [nearValNat_eq_min, nearValNat_eq_min]
          exact min_le_min_right _ (quadValNat_anti_left (by omega) h2le)
        have hstep2 : nearValNat h2 q2 C2 m ≤ nearValNat h2a q2a C2a m :=
          nearValNat_mono_params hh2 hq2 (absDist2_le_of_ge_odd hC2_ge (by omega) hodd2)
        exact hstep1.trans hstep2
      exact le_min hn1 (hmargL.trans hn2)
    · omega
  have hfM : ∀ m, L_hi ≤ m → m < R_lo → min (nearValNat h1 q1 C1 m) (nearValNat h2 q2 C2 m) ≤ f m := by
    intro m hm1 hm2
    unfold f
    rw [if_pos ⟨by omega, by omega⟩]
    have hltL : L_hi < 2688 := by omega
    have hposR : 0 < R_lo := by omega
    have hn1 : nearValNat h1 q1 C1 m ≤ nearValNat h1a q1a C1a m :=
      nearValNat_mono_params hh1 hq1 (absDist2_le_of_le_odd hC1_le (hC1_bound m hm1 hltL) hodd1)
    have hn2 : nearValNat h2 q2 C2 m ≤ nearValNat h2a q2a C2a m :=
      nearValNat_mono_params hh2 hq2 (absDist2_le_of_ge_odd hC2_ge (hC2_bound m hm2 hposR) hodd2)
    exact min_le_min hn1 hn2
  have hfR : ∀ m, R_lo ≤ m → m < R_hi → h2 * 16384000 ≤ f m := by
    intro m hm1 hm2
    unfold f
    split_ifs with hmem
    · rw [if_pos (Nat.blt_eq.mpr (by omega)), Nat.ble_eq, nat_mul_bb] at hmargR
      have hn2 : h2 * 16384000 ≤ nearValNat h2a q2a C2a m := by
        rw [nearValNat_eq_min]
        refine le_min ?_ (by omega)
        unfold quadValNat; simp only [nat_add_bb, nat_mul_bb]
        exact (Nat.mul_le_mul_right _ hh2).trans (Nat.le_add_right _ _)
      have hn1 : nearValNat h1 q1 C1 R_lo ≤ nearValNat h1a q1a C1a m := by
        have hltL : L_hi < 2688 := by omega
        have h1le : C1 ≤ 2 * (R_lo + 321) + 1 := hC1_bound R_lo (by omega) hltL
        have hstep1 : nearValNat h1 q1 C1 R_lo ≤ nearValNat h1 q1 C1 m := by
          rw [nearValNat_eq_min, nearValNat_eq_min]
          exact min_le_min_right _ (quadValNat_mono_right hm1 h1le)
        have hstep2 : nearValNat h1 q1 C1 m ≤ nearValNat h1a q1a C1a m :=
          nearValNat_mono_params hh1 hq1 (absDist2_le_of_le_odd hC1_le (by omega) hodd1)
        exact hstep1.trans hstep2
      exact le_min (hmargR.trans hn1) hn2
    · omega
  have hsum := shortLinkShift_le_sum L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2 hval
    (fun hlt => hC1_bound L_hi le_rfl (by omega))
    (fun hlt => hC2_bound (R_lo - 1) (by omega) (by omega))
    f hfL hfM hfR
  have hsum_eq : ∑ m ∈ Finset.Ico L_lo R_hi, (massAtNat m : ℤ) * ((f m : ℤ) - 4997120000) =
      ∑ m ∈ Finset.Ico Li Rj, (massAtNat m : ℤ) *
        ((min (nearValNat h1a q1a C1a m) (nearValNat h2a q2a C2a m) : ℤ) - 4997120000) := by
    have hLiRj : Li ≤ Rj := by omega
    have hsp : ∑ m ∈ Finset.Ico L_lo R_hi, (massAtNat m : ℤ) * ((f m : ℤ) - 4997120000) =
        (∑ m ∈ Finset.Ico L_lo Li, (massAtNat m : ℤ) * ((f m : ℤ) - 4997120000)) +
        (∑ m ∈ Finset.Ico Li Rj, (massAtNat m : ℤ) * ((f m : ℤ) - 4997120000)) +
        (∑ m ∈ Finset.Ico Rj R_hi, (massAtNat m : ℤ) * ((f m : ℤ) - 4997120000)) := by
      rw [Finset.sum_Ico_consecutive _ hLi_bounds.1 hLiRj,
          Finset.sum_Ico_consecutive _ (hLi_bounds.1.trans hLiRj) hRj_bounds.2]
    rw [hsp]
    have hz1 : ∑ m ∈ Finset.Ico L_lo Li, (massAtNat m : ℤ) * ((f m : ℤ) - 4997120000) = 0 :=
      Finset.sum_eq_zero fun m hm => by
        rw [Finset.mem_Ico] at hm; unfold f; rw [if_neg (by omega)]; norm_num
    have hz2 : ∑ m ∈ Finset.Ico Rj R_hi, (massAtNat m : ℤ) * ((f m : ℤ) - 4997120000) = 0 :=
      Finset.sum_eq_zero fun m hm => by
        rw [Finset.mem_Ico] at hm; unfold f; rw [if_neg (by omega)]; norm_num
    rw [hz1, zero_add, hz2, add_zero]
    refine Finset.sum_congr rfl fun m hm => ?_
    rw [Finset.mem_Ico] at hm; unfold f; rw [if_pos hm, Nat.cast_min]
  rw [hsum_eq] at hsum
  rw [D_link_short_eq_Ico hfol hsh x y]
  set sh := shortLinkShift L_lo L_hi m1 m2 R_lo R_hi h1 q1 C1 h2 q2 C2
  set rhs : ℤ := ∑ m ∈ Finset.Ico Li Rj, (massAtNat m : ℤ) *
    ((min (nearValNat h1a q1a C1a m) (nearValNat h2a q2a C2a m) : ℤ) - 4997120000)
  have hsum_r : (((sh : ℤ) - 4000000000000 : ℝ)) * 1000000 ≤ (rhs : ℝ) := by
    exact_mod_cast hsum
  have hdiv : ((sh : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 =
      (((sh : ℤ) - 4000000000000 : ℝ) * 1000000) / (1000000 * 2 ^ 43) := by ring
  rw [hdiv]
  exact div_le_div_of_nonneg_right hsum_r (by positivity)

private theorem rowLoFlat_le_rowH {r hl : ℕ} (hr : r < 29) : rowLoFlat r ≤ rowH r hl := by
  have hspec := (rowSpecFlat_spec r hr).1
  have hv := (rows_valid ⟨r, hr⟩).lt
  unfold D rowTariff at hv; dsimp only at hv
  have h1 : (rowSpecs ⟨r, hr⟩).loM = rowLoM r := by unfold rowLoM rowSpecNat; rw [dif_pos hr]
  have h2 : (rowSpecs ⟨r, hr⟩).hiM = rowHiM r := by unfold rowHiM rowSpecNat; rw [dif_pos hr]
  rw [h1, h2] at hv
  have hnat : rowLoM r < rowHiM r := by exact_mod_cast (by linarith : (rowLoM r : ℝ) < rowHiM r)
  unfold rowH; split_ifs <;> omega

/-- Box short-link lower bound for arbitrary `(i0..i1, j0..j1, r1a..r1b, r2a..r2b)` and all corners `(x, y)`. -/
theorem boxShortLinkShift_le
    (i0 i1 j0 j1 r1a r1b r2a r2b m1 m2 : ℕ)
    (hr1b : r1b < 29) (hr2b : r2b < 29)
    (hval : shortLinkValid (clampM (Nat.mul 2 i0) 0) (clampM (Nat.mul 2 i1) 0) m1 m2
      (clampM (Nat.mul 2 j0) 0) (clampM (Nat.mul 2 j1) 0)
      (rowLoFlat r1a) (rowQUFlat r1b) (Nat.add (Nat.mul 4 i1) 5)
      (rowLoFlat r2a) (rowQUFlat r2b) (Nat.add (Nat.mul 4 j0) 1) = true)
    (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (hi_lo : i0 ≤ i.i.val) (hi_hi : i.i.val ≤ i1) (hj_lo : j0 ≤ j.i.val) (hj_hi : j.i.val ≤ j1)
    (hr1_lo : r1a ≤ i.j.val) (hr1_hi : i.j.val ≤ r1b)
    (hr2_lo : r2a ≤ j.j.val) (hr2_hi : j.j.val ≤ r2b)
    (x y : Corner) :
    ((shortLinkShift (clampM (Nat.mul 2 i0) 0) (clampM (Nat.mul 2 i1) 0) m1 m2
        (clampM (Nat.mul 2 j0) 0) (clampM (Nat.mul 2 j1) 0)
        (rowLoFlat r1a) (rowQUFlat r1b) (Nat.add (Nat.mul 4 i1) 5)
        (rowLoFlat r2a) (rowQUFlat r2b) (Nat.add (Nat.mul 4 j0) 1) : ℤ) - 4000000000000 : ℝ) / 2 ^ 43 ≤
      D.link i j x y := by
  have ha : cornerPos x ≤ 1 := by unfold cornerPos; fin_cases x <;> decide
  have hb : cornerPos y ≤ 1 := by unfold cornerPos; fin_cases y <;> decide
  have hm1a := rowSpecFlat_mono hr1_lo i.j.isLt
  have hm1b := rowSpecFlat_mono hr1_hi hr1b
  have hm2a := rowSpecFlat_mono hr2_lo j.j.isLt
  have hm2b := rowSpecFlat_mono hr2_hi hr2b
  have hs1 := (rowSpecFlat_spec i.j.val i.j.isLt).1
  have hs2 := (rowSpecFlat_spec j.j.val j.j.isLt).1
  exact link_ge_shortLinkShift i0 i1 j0 j1 m1 m2
    (rowLoFlat r1a) (rowQUFlat r1b) (Nat.add (Nat.mul 4 i1) 5)
    (rowLoFlat r2a) (rowQUFlat r2b) (Nat.add (Nat.mul 4 j0) 1)
    hval i j hfol hsh hi_lo hi_hi hj_lo hj_hi x y
    (hm1a.1.trans (rowLoFlat_le_rowH i.j.isLt)) (by omega)
    (by simp only [nat_add_bb, nat_mul_bb]; omega) (by simp only [nat_add_bb, nat_mul_bb]; omega)
    (hm2a.1.trans (rowLoFlat_le_rowH j.j.isLt)) (by omega)
    (by simp only [nat_add_bb, nat_mul_bb]; omega) (by simp only [nat_add_bb, nat_mul_bb]; omega)

/-- Exact `1×1` corner short-link lower bound (works for both `FINE_4AB` with `h = rowLoFlat`
and `FINE_16` with `h = rowHFlat`!). -/
theorem cornerShortLinkShift_le
    (i j : Cell) (hfol : i.follows j) (hsh : D.short i j = true)
    (x y : Corner) (h1 h2 m1 m2 : ℕ)
    (hh1 : h1 ≤ rowH i.j.val (cornerH x)) (hh2 : h2 ≤ rowH j.j.val (cornerH y))
    (hval : shortLinkValid (clampM (Nat.mul 2 i.i.val) 0) (clampM (Nat.mul 2 i.i.val) 0) m1 m2
      (clampM (Nat.mul 2 j.i.val) 0) (clampM (Nat.mul 2 j.i.val) 0)
      h1 (rowQUFlat i.j.val) (Nat.add (Nat.add (Nat.mul 4 i.i.val) (Nat.mul 4 (cornerPos x))) 1)
      h2 (rowQUFlat j.j.val) (Nat.add (Nat.add (Nat.mul 4 j.i.val) (Nat.mul 4 (cornerPos y))) 1) = true) :
    ((shortLinkShift (clampM (Nat.mul 2 i.i.val) 0) (clampM (Nat.mul 2 i.i.val) 0) m1 m2
        (clampM (Nat.mul 2 j.i.val) 0) (clampM (Nat.mul 2 j.i.val) 0)
        h1 (rowQUFlat i.j.val) (Nat.add (Nat.add (Nat.mul 4 i.i.val) (Nat.mul 4 (cornerPos x))) 1)
        h2 (rowQUFlat j.j.val) (Nat.add (Nat.add (Nat.mul 4 j.i.val) (Nat.mul 4 (cornerPos y))) 1) : ℤ)
      - 4000000000000 : ℝ) / 2 ^ 43 ≤
      D.link i j x y := by
  have ha : cornerPos x ≤ 1 := by unfold cornerPos; fin_cases x <;> decide
  have hb : cornerPos y ≤ 1 := by unfold cornerPos; fin_cases y <;> decide
  have hs1 := (rowSpecFlat_spec i.j.val i.j.isLt).1
  have hs2 := (rowSpecFlat_spec j.j.val j.j.isLt).1
  exact link_ge_shortLinkShift i.i.val i.i.val j.i.val j.i.val m1 m2
    h1 (rowQUFlat i.j.val) (Nat.add (Nat.add (Nat.mul 4 i.i.val) (Nat.mul 4 (cornerPos x))) 1)
    h2 (rowQUFlat j.j.val) (Nat.add (Nat.add (Nat.mul 4 j.i.val) (Nat.mul 4 (cornerPos y))) 1)
    hval i j hfol hsh le_rfl le_rfl le_rfl le_rfl x y
    hh1 (by omega)
    (by simp only [nat_add_bb, nat_mul_bb]; omega) (by simp only [nat_add_bb, nat_mul_bb]; omega)
    hh2 (by omega)
    (by simp only [nat_add_bb, nat_mul_bb]; omega) (by simp only [nat_add_bb, nat_mul_bb]; omega)

/-! ### Section 2: O(1) exact & box lower bounds on `D.charge` (`boxQLb` and `exactQLb`) -/

def rateBoxMin (i0 i1 p : ℕ) : ℕ :=
  let v0 := rateFlat i0 p
  let v1 := rateFlat i1 p
  if Nat.ble v0 v1 then v0 else v1

def rateBoxMax (i0 i1 p : ℕ) : ℕ :=
  if Nat.ble i0 831 && Nat.ble 831 i1 then rateFlat 831 p
  else
    let v0 := rateFlat i0 p
    let v1 := rateFlat i1 p
    if Nat.ble v1 v0 then v0 else v1

/-- Wide unimodal bounds for `rateFlat` on the ENTIRE non-zero range `192 ≤ i < 1472`
(covers both `Pairs` with `j < 1472` and `StepL` with `j < 912`). -/
theorem rateFlat_bounds_wide (i0 i1 i p : ℕ) (h192 : 192 ≤ i0) (hi1 : i0 ≤ i) (hi2 : i ≤ i1)
    (h1472 : i1 < 1472) (hp : p < 12) :
    rateBoxMin i0 i1 p ≤ rateFlat i p ∧ rateFlat i p ≤ rateBoxMax i0 i1 p := by
  have hinc : ∀ a b, 192 ≤ a → a ≤ b → b ≤ 831 → rateFlat a p ≤ rateFlat b p := by
    intro a b ha hab hb
    unfold rateFlat
    rw [if_pos (Nat.blt_eq.mpr (by omega)), if_pos (Nat.blt_eq.mpr (by omega))]
    exact rateHalfFlat_antitone (by change 831 - b ≤ 831 - a; omega) (by change 831 - a < 640; omega) hp
  have hdec : ∀ a b, 832 ≤ a → a ≤ b → b < 1472 → rateFlat b p ≤ rateFlat a p := by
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
      · exact (min_le_right _ _).trans (hdec i i1 (by omega) hi2 h1472)
  have hmax : rateFlat i p ≤
      (if i0 ≤ 831 ∧ 831 ≤ i1 then rateFlat 831 p else max (rateFlat i0 p) (rateFlat i1 p)) := by
    split_ifs with hpeak
    · by_cases hi_le : i ≤ 831
      · exact hinc i 831 (by omega) hi_le le_rfl
      · rw [← h832_eq]; exact hdec 832 i (by omega) (by omega) (by omega)
    · by_cases h1 : i1 < 831
      · exact (hinc i i1 (by omega) hi2 (by omega)).trans (le_max_right _ _)
      · have h0 : 832 ≤ i0 := by omega
        exact (hdec i0 i h0 hi1 (by omega)).trans (le_max_left _ _)
  constructor
  · unfold rateBoxMin; dsimp only
    by_cases h : rateFlat i0 p ≤ rateFlat i1 p
    · rw [if_pos (Nat.ble_eq.mpr h)]; exact (min_eq_left h ▸ hmin)
    · have hb : Nat.ble (rateFlat i0 p) (rateFlat i1 p) = false := by
        rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]; exact (min_eq_right (le_of_not_ge h) ▸ hmin)
  · unfold rateBoxMax; dsimp only
    by_cases hp1 : i0 ≤ 831 ∧ 831 ≤ i1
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

/-- Real piecewise-linear knot interpolation on interval `k < 44`:
`(K(d, k) * (r_{k+1} * b - 256 * a) + K(d, k+1) * (256 * a - r_k * b)) / (r_{k+1} - r_k)`. -/
private noncomputable def knotPhi (dOff k : ℕ) (a b : ℝ) : ℝ :=
  let r0 : ℝ := ratioKnotFlat k
  let r1 : ℝ := ratioKnotFlat (k + 1)
  let K0 : ℝ := knotRateFlat dOff k
  let K1 : ℝ := knotRateFlat dOff (k + 1)
  (K0 * (r1 * b - 256 * a) + K1 * (256 * a - r0 * b)) / (r1 - r0)

private theorem knotPhi_mono_a_same (dOff k : ℕ) (hd : dOff < 233) (hk : k < 44) {a1 a2 b : ℝ} (ha : a1 ≤ a2) :
    knotPhi dOff k a1 b ≤ knotPhi dOff k a2 b := by
  unfold knotPhi; dsimp only
  have hdr : (0 : ℝ) < (ratioKnotFlat (k + 1) : ℝ) - (ratioKnotFlat k : ℝ) := by
    have := (ratioKnotFlat_spec k (by omega)).2 hk
    have : (ratioKnotFlat k : ℝ) < ratioKnotFlat (k + 1) := by exact_mod_cast this
    linarith
  have hK : (knotRateFlat dOff k : ℝ) ≤ knotRateFlat dOff (k + 1) := by
    exact_mod_cast (knotRateFlat_mono_props dOff k hd (by omega)).2 hk |>.1
  rw [div_le_div_iff_of_pos_right hdr]
  nlinarith

private theorem knotPhi_mono_b_same (dOff k : ℕ) (hd : dOff < 233) (hk : k < 44) {a b1 b2 : ℝ} (hb : b1 ≤ b2) :
    knotPhi dOff k a b1 ≤ knotPhi dOff k a b2 := by
  unfold knotPhi; dsimp only
  have hdr : (0 : ℝ) < (ratioKnotFlat (k + 1) : ℝ) - (ratioKnotFlat k : ℝ) := by
    have := (ratioKnotFlat_spec k (by omega)).2 hk
    have : (ratioKnotFlat k : ℝ) < ratioKnotFlat (k + 1) := by exact_mod_cast this
    linarith
  have hKb : (knotRateFlat dOff (k + 1) : ℝ) * ratioKnotFlat k ≤
      (knotRateFlat dOff k : ℝ) * ratioKnotFlat (k + 1) := by
    exact_mod_cast (knotRateFlat_mono_props dOff k hd (by omega)).2 hk |>.2
  rw [div_le_div_iff_of_pos_right hdr]
  nlinarith

private theorem knotPhi_at_left (dOff k : ℕ) (hk : k < 44) (b : ℝ) :
    knotPhi dOff k ((ratioKnotFlat k : ℝ) * b / 256) b = (knotRateFlat dOff k : ℝ) * b := by
  unfold knotPhi; dsimp only
  have hdr : ((ratioKnotFlat (k + 1) : ℝ) - (ratioKnotFlat k : ℝ)) ≠ 0 := by
    have := (ratioKnotFlat_spec k (by omega)).2 hk
    have : (ratioKnotFlat k : ℝ) < ratioKnotFlat (k + 1) := by exact_mod_cast this
    linarith
  field_simp [hdr]; ring

private theorem knotPhi_at_right (dOff k : ℕ) (hk : k < 44) (b : ℝ) :
    knotPhi dOff k ((ratioKnotFlat (k + 1) : ℝ) * b / 256) b = (knotRateFlat dOff (k + 1) : ℝ) * b := by
  unfold knotPhi; dsimp only
  have hdr : ((ratioKnotFlat (k + 1) : ℝ) - (ratioKnotFlat k : ℝ)) ≠ 0 := by
    have := (ratioKnotFlat_spec k (by omega)).2 hk
    have : (ratioKnotFlat k : ℝ) < ratioKnotFlat (k + 1) := by exact_mod_cast this
    linarith
  field_simp [hdr]; ring

private theorem knotPhi_mono_a (dOff : ℕ) (hd : dOff < 233) :
    ∀ step k1 k2, k2 = k1 + step → k2 < 44 →
      ∀ a1 a2 b : ℝ, 0 ≤ b → a1 ≤ a2 →
        (ratioKnotFlat k1 : ℝ) * b ≤ 256 * a1 → 256 * a1 ≤ (ratioKnotFlat (k1 + 1) : ℝ) * b →
        (ratioKnotFlat k2 : ℝ) * b ≤ 256 * a2 → 256 * a2 ≤ (ratioKnotFlat (k2 + 1) : ℝ) * b →
        knotPhi dOff k1 a1 b ≤ knotPhi dOff k2 a2 b := by
  intro step
  induction step with
  | zero =>
    intro k1 k2 heq hk2 a1 a2 b _ ha _ _ _ _
    have hk : k2 = k1 := by omega
    subst hk; exact knotPhi_mono_a_same dOff k2 hd hk2 ha
  | succ s ih =>
    intro k1 k2 heq hk2 a1 a2 b hb ha h1l h1r h2l h2r
    have hk1 : k1 < 44 := by omega
    have hstep1 : knotPhi dOff k1 a1 b ≤ knotPhi dOff k1 ((ratioKnotFlat (k1 + 1) : ℝ) * b / 256) b :=
      knotPhi_mono_a_same dOff k1 hd hk1 (by linarith)
    rw [knotPhi_at_right dOff k1 hk1 b, ← knotPhi_at_left dOff (k1 + 1) (by omega) b] at hstep1
    have hr_le : (ratioKnotFlat (k1 + 1) : ℝ) ≤ ratioKnotFlat k2 := by
      exact_mod_cast ratioKnotFlat_mono (by omega) (by omega)
    have hr_lt : (ratioKnotFlat (k1 + 1) : ℝ) ≤ ratioKnotFlat (k1 + 2) := by
      exact_mod_cast ratioKnotFlat_mono (by omega) (by omega)
    have hmid_le : (ratioKnotFlat (k1 + 1) : ℝ) * b / 256 ≤ a2 := by
      have : (ratioKnotFlat (k1 + 1) : ℝ) * b ≤ (ratioKnotFlat k2 : ℝ) * b :=
        mul_le_mul_of_nonneg_right hr_le hb
      linarith
    have hstep2 := ih (k1 + 1) k2 (by omega) hk2 ((ratioKnotFlat (k1 + 1) : ℝ) * b / 256) a2 b hb hmid_le
      (by linarith) (by nlinarith) h2l h2r
    exact hstep1.trans hstep2

private theorem knotPhi_mono_b (dOff : ℕ) (hd : dOff < 233) :
    ∀ step k1 k2, k1 = k2 + step → k1 < 44 →
      ∀ a b1 b2 : ℝ, 0 < a → b1 ≤ b2 →
        (ratioKnotFlat k1 : ℝ) * b1 ≤ 256 * a → 256 * a ≤ (ratioKnotFlat (k1 + 1) : ℝ) * b1 →
        (ratioKnotFlat k2 : ℝ) * b2 ≤ 256 * a → 256 * a ≤ (ratioKnotFlat (k2 + 1) : ℝ) * b2 →
        knotPhi dOff k1 a b1 ≤ knotPhi dOff k2 a b2 := by
  intro step
  induction step with
  | zero =>
    intro k1 k2 heq hk1 a b1 b2 _ hb _ _ _ _
    have hk : k1 = k2 := by omega
    subst hk; exact knotPhi_mono_b_same dOff k1 hd hk1 hb
  | succ s ih =>
    intro k1 k2 heq hk1 a b1 b2 ha hb h1l h1r h2l h2r
    have hk1_pos : 0 < k1 := by omega
    have hrk1_pos : (0 : ℝ) < ratioKnotFlat k1 := by
      have h0 : ratioKnotFlat 0 = 0 := by decide +kernel
      have hlt : ratioKnotFlat 0 < ratioKnotFlat 1 := (ratioKnotFlat_spec 0 (by omega)).2 (by omega)
      have hle : ratioKnotFlat 1 ≤ ratioKnotFlat k1 := ratioKnotFlat_mono (by omega) (by omega)
      have : 0 < ratioKnotFlat k1 := by omega
      exact_mod_cast this
    set bmid : ℝ := 256 * a / ratioKnotFlat k1
    have hbmid_eq : (ratioKnotFlat k1 : ℝ) * bmid = 256 * a := by
      unfold bmid; field_simp [ne_of_gt hrk1_pos]
    have hb1_le : b1 ≤ bmid := by
      rw [le_div_iff₀ hrk1_pos]; linarith
    have hbmid_le : bmid ≤ b2 := by
      rw [div_le_iff₀ hrk1_pos]
      have hle : (ratioKnotFlat (k2 + 1) : ℝ) ≤ ratioKnotFlat k1 := by
        exact_mod_cast ratioKnotFlat_mono (by omega) (by omega)
      have hb2_nn : 0 ≤ b2 := by
        have hpos : (0 : ℝ) < ratioKnotFlat (k2 + 1) := by
          have h0 : ratioKnotFlat 0 = 0 := by decide +kernel
          have hlt : ratioKnotFlat 0 < ratioKnotFlat 1 := (ratioKnotFlat_spec 0 (by omega)).2 (by omega)
          have hle' : ratioKnotFlat 1 ≤ ratioKnotFlat (k2 + 1) := ratioKnotFlat_mono (by omega) (by omega)
          have : 0 < ratioKnotFlat (k2 + 1) := by omega
          exact_mod_cast this
        nlinarith
      nlinarith
    have hstep1 : knotPhi dOff k1 a b1 ≤ knotPhi dOff k1 a bmid :=
      knotPhi_mono_b_same dOff k1 hd hk1 hb1_le
    have ha_eq : a = (ratioKnotFlat k1 : ℝ) * bmid / 256 := by linarith [hbmid_eq]
    have hk1_eq : (k1 - 1) + 1 = k1 := by omega
    have hjoin : knotPhi dOff k1 a bmid = knotPhi dOff (k1 - 1) a bmid := by
      have ha_eq2 : a = (ratioKnotFlat ((k1 - 1) + 1) : ℝ) * bmid / 256 := by rw [hk1_eq]; exact ha_eq
      calc knotPhi dOff k1 a bmid
          = (knotRateFlat dOff k1 : ℝ) * bmid := by rw [ha_eq, knotPhi_at_left dOff k1 hk1 bmid]
        _ = (knotRateFlat dOff ((k1 - 1) + 1) : ℝ) * bmid := by rw [hk1_eq]
        _ = knotPhi dOff (k1 - 1) a bmid := by rw [ha_eq2, knotPhi_at_right dOff (k1 - 1) (by omega) bmid]
    rw [hjoin] at hstep1
    have hr_prev : (ratioKnotFlat (k1 - 1) : ℝ) ≤ ratioKnotFlat k1 := by
      exact_mod_cast ratioKnotFlat_mono (by omega) (by omega)
    have hbmid_nn : 0 ≤ bmid := by positivity
    have hstep2 := ih (k1 - 1) k2 (by omega) (by omega) a bmid b2 ha hbmid_le
      (by nlinarith) (by rw [hk1_eq]; linarith) h2l h2r
    exact hstep1.trans hstep2

private theorem findKnotAux_bounds (w b : ℕ) :
    ∀ n, n < 44 →
      findKnotAux w b n < 44 ∧
      ratioKnotNat (findKnotAux w b n) * b ≤ w ∧
      (findKnotAux w b n < n → w < ratioKnotNat (findKnotAux w b n + 1) * b) := by
  intro n
  induction n with
  | zero =>
    intro _
    unfold findKnotAux
    have h0 : ratioKnotNat 0 = 0 := rfl
    rw [h0]; simp
  | succ m ih =>
    intro hm
    unfold findKnotAux
    simp only [nat_add_bb, nat_mul_bb]
    by_cases hle : ratioKnotNat (m + 1) * b ≤ w
    · rw [if_pos (Nat.ble_eq.mpr hle)]
      exact ⟨hm, hle, fun hlt => by omega⟩
    · have hb : Nat.ble (ratioKnotNat (m + 1) * b) w = false := by
        rw [Bool.eq_false_iff]; intro h'; exact hle (Nat.ble_eq.mp h')
      rw [hb, if_neg Bool.false_ne_true]
      obtain ⟨h1, h2, h3⟩ := ih (by omega)
      refine ⟨h1, h2, fun hlt => ?_⟩
      by_cases hltm : findKnotAux w b m < m
      · exact h3 hltm
      · have heq : findKnotAux w b m = m := by
          have hle_m : ∀ k, findKnotAux w b k ≤ k := by
            intro k; induction k with
            | zero => exact le_rfl
            | succ r ihr => unfold findKnotAux; simp only [nat_add_bb]; split_ifs <;> omega
          have := hle_m m; omega
        rw [heq]; omega

private theorem findKnot_bounds {a b : ℕ} (hab : a ≤ b) :
    let k := findKnot (256 * a) b
    k < 44 ∧ ratioKnotFlat k * b ≤ 256 * a ∧ 256 * a ≤ ratioKnotFlat (k + 1) * b := by
  obtain ⟨h1, h2, h3⟩ := findKnotAux_bounds (256 * a) b 43 (by omega)
  change findKnot (256 * a) b < 44 at h1
  change ratioKnotNat (findKnot (256 * a) b) * b ≤ 256 * a at h2
  change findKnot (256 * a) b < 43 → 256 * a < ratioKnotNat (findKnot (256 * a) b + 1) * b at h3
  change findKnot (256 * a) b < 44 ∧ _ ∧ _
  have hr0 := (ratioKnotFlat_spec (findKnot (256 * a) b) (by omega)).1
  have hr1 := (ratioKnotFlat_spec (findKnot (256 * a) b + 1) (by omega)).1
  refine ⟨h1, by rw [hr0]; exact h2, ?_⟩
  by_cases h43 : findKnot (256 * a) b < 43
  · rw [hr1]; exact Nat.le_of_lt (h3 h43)
  · have heq : findKnot (256 * a) b = 43 := by omega
    rw [heq]
    have h44 : ratioKnotFlat 44 = 256 := by decide +kernel
    rw [h44]; nlinarith

/-- Core exact integer knot-interpolation monotonicity (zero floor slack!):
if `dOff2 ≤ dOff1 < 233`, `0 < a1 ≤ a2`, `b1 ≤ b2`, `a1 ≤ b1`, `a2 ≤ b2`,
and `k1, k2 < 44` bracket `(a1, b1)` and `(a2, b2)`, then the integer `Nat.div`
at `(dOff1, k1, a1, b1)` is `≤` the integer `Nat.div` at `(dOff2, k2, a2, b2)`. -/
private theorem knotAmt_mono
    {dOff1 dOff2 k1 k2 a1 b1 a2 b2 : ℕ}
    (hd12 : dOff2 ≤ dOff1) (hd1 : dOff1 < 233)
    (hk1 : k1 < 44) (hk2 : k2 < 44)
    (ha1_pos : 0 < a1) (ha12 : a1 ≤ a2) (hb12 : b1 ≤ b2) (hab1 : a1 ≤ b1) (hab2 : a2 ≤ b2)
    (h1l : ratioKnotFlat k1 * b1 ≤ 256 * a1) (h1r : 256 * a1 ≤ ratioKnotFlat (k1 + 1) * b1)
    (h2l : ratioKnotFlat k2 * b2 ≤ 256 * a2) (h2r : 256 * a2 ≤ ratioKnotFlat (k2 + 1) * b2) :
    (knotRateFlat dOff1 k1 * (ratioKnotFlat (k1 + 1) * b1 - 256 * a1) +
     knotRateFlat dOff1 (k1 + 1) * (256 * a1 - ratioKnotFlat k1 * b1)) /
      (ratioKnotFlat (k1 + 1) - ratioKnotFlat k1) ≤
    (knotRateFlat dOff2 k2 * (ratioKnotFlat (k2 + 1) * b2 - 256 * a2) +
     knotRateFlat dOff2 (k2 + 1) * (256 * a2 - ratioKnotFlat k2 * b2)) /
      (ratioKnotFlat (k2 + 1) - ratioKnotFlat k2) := by
  have hdr1 : 0 < ratioKnotFlat (k1 + 1) - ratioKnotFlat k1 := by
    have := (ratioKnotFlat_spec k1 (by omega)).2 hk1; omega
  have hdr2 : 0 < ratioKnotFlat (k2 + 1) - ratioKnotFlat k2 := by
    have := (ratioKnotFlat_spec k2 (by omega)).2 hk2; omega
  -- Step 1: intermediate knot `km` for `(a1, b2)`
  obtain ⟨hkm, hml, hmr⟩ := findKnot_bounds (hab1.trans hb12)
  set km := findKnot (256 * a1) b2
  have hphi_d : knotPhi dOff1 k2 a2 b2 ≤ knotPhi dOff2 k2 a2 b2 := by
    unfold knotPhi; dsimp only
    have hdr : (0 : ℝ) < (ratioKnotFlat (k2 + 1) : ℝ) - (ratioKnotFlat k2 : ℝ) := by
      have := (ratioKnotFlat_spec k2 (by omega)).2 hk2
      have : (ratioKnotFlat k2 : ℝ) < ratioKnotFlat (k2 + 1) := by exact_mod_cast this
      linarith
    rw [div_le_div_iff_of_pos_right hdr]
    have hK0 : (knotRateFlat dOff1 k2 : ℝ) ≤ knotRateFlat dOff2 k2 := by
      exact_mod_cast knotRateFlat_d_antitone hd12 hd1 (by omega)
    have hK1 : (knotRateFlat dOff1 (k2 + 1) : ℝ) ≤ knotRateFlat dOff2 (k2 + 1) := by
      exact_mod_cast knotRateFlat_d_antitone hd12 hd1 (by omega)
    have hc0 : (0 : ℝ) ≤ (ratioKnotFlat (k2 + 1) : ℝ) * b2 - 256 * a2 := by
      have : (256 * a2 : ℝ) ≤ (ratioKnotFlat (k2 + 1) : ℝ) * b2 := by exact_mod_cast h2r
      linarith
    have hc1 : (0 : ℝ) ≤ 256 * (a2 : ℝ) - (ratioKnotFlat k2 : ℝ) * b2 := by
      have : (ratioKnotFlat k2 : ℝ) * b2 ≤ 256 * (a2 : ℝ) := by exact_mod_cast h2l
      linarith
    exact add_le_add (mul_le_mul_of_nonneg_right hK0 hc0) (mul_le_mul_of_nonneg_right hK1 hc1)
  have hstepB : knotPhi dOff1 k1 a1 b1 ≤ knotPhi dOff1 km a1 b2 := by
    rcases le_or_gt km k1 with hle | hgt
    · exact knotPhi_mono_b dOff1 hd1 (k1 - km) k1 km (by omega) hk1 a1 b1 b2
        (by exact_mod_cast ha1_pos) (by exact_mod_cast hb12)
        (by exact_mod_cast h1l) (by exact_mod_cast h1r)
        (by exact_mod_cast hml) (by exact_mod_cast hmr)
    · have hrle : ratioKnotFlat (k1 + 1) ≤ ratioKnotFlat km := ratioKnotFlat_mono (by omega) (by omega)
      have hb1_pos : 0 < b1 := by omega
      have h1 : ratioKnotFlat (k1 + 1) * b1 ≤ ratioKnotFlat (k1 + 1) * b2 := Nat.mul_le_mul_left _ hb12
      have h2 : ratioKnotFlat (k1 + 1) * b2 ≤ ratioKnotFlat km * b2 := Nat.mul_le_mul_right _ hrle
      have heq_w : 256 * a1 = ratioKnotFlat (k1 + 1) * b1 := by omega
      have heq_r : ratioKnotFlat (k1 + 1) = ratioKnotFlat km := by
        have : ratioKnotFlat (k1 + 1) * b2 = ratioKnotFlat km * b2 := by omega
        exact Nat.eq_of_mul_eq_mul_right (by omega) this
      have heq_k : km = k1 + 1 := by
        by_contra hne
        have hlt : ratioKnotFlat (k1 + 1) < ratioKnotFlat (k1 + 2) := (ratioKnotFlat_spec (k1 + 1) (by omega)).2 (by omega)
        have hle2 : ratioKnotFlat (k1 + 2) ≤ ratioKnotFlat km := ratioKnotFlat_mono (by omega) (by omega)
        omega
      have heq_b : b1 = b2 := by
        have hpos_r : 0 < ratioKnotFlat (k1 + 1) := by
          have h0 : ratioKnotFlat 0 = 0 := by decide +kernel
          have hlt0 : ratioKnotFlat 0 < ratioKnotFlat 1 := (ratioKnotFlat_spec 0 (by omega)).2 (by omega)
          have hle1 : ratioKnotFlat 1 ≤ ratioKnotFlat (k1 + 1) := ratioKnotFlat_mono (by omega) (by omega)
          omega
        exact Nat.eq_of_mul_eq_mul_left hpos_r (by omega)
      rw [heq_k, ← heq_b]
      have ha1r : (a1 : ℝ) = (ratioKnotFlat (k1 + 1) : ℝ) * (b1 : ℝ) / 256 := by
        have : (256 * a1 : ℝ) = (ratioKnotFlat (k1 + 1) : ℝ) * (b1 : ℝ) := by exact_mod_cast heq_w
        linarith
      rw [ha1r, knotPhi_at_right dOff1 k1 hk1 b1, knotPhi_at_left dOff1 (k1 + 1) (by rw [← heq_k]; exact hkm) b1]
  have hstepA : knotPhi dOff1 km a1 b2 ≤ knotPhi dOff1 k2 a2 b2 := by
    rcases le_or_gt km k2 with hle | hgt
    · exact knotPhi_mono_a dOff1 hd1 (k2 - km) km k2 (by omega) hk2 a1 a2 b2
        (Nat.cast_nonneg _) (by exact_mod_cast ha12)
        (by exact_mod_cast hml) (by exact_mod_cast hmr)
        (by exact_mod_cast h2l) (by exact_mod_cast h2r)
    · have hrle : ratioKnotFlat (k2 + 1) ≤ ratioKnotFlat km := ratioKnotFlat_mono (by omega) (by omega)
      have h1 : ratioKnotFlat (k2 + 1) * b2 ≤ ratioKnotFlat km * b2 := Nat.mul_le_mul_right _ hrle
      have heq_w : 256 * a1 = ratioKnotFlat (k2 + 1) * b2 := by omega
      have heq_a : a1 = a2 := by omega
      have heq_r : ratioKnotFlat (k2 + 1) = ratioKnotFlat km := by
        have : ratioKnotFlat (k2 + 1) * b2 = ratioKnotFlat km * b2 := by omega
        exact Nat.eq_of_mul_eq_mul_right (by omega) this
      have heq_k : km = k2 + 1 := by
        by_contra hne
        have hlt : ratioKnotFlat (k2 + 1) < ratioKnotFlat (k2 + 2) := (ratioKnotFlat_spec (k2 + 1) (by omega)).2 (by omega)
        have hle2 : ratioKnotFlat (k2 + 2) ≤ ratioKnotFlat km := ratioKnotFlat_mono (by omega) (by omega)
        omega
      rw [heq_k, ← heq_a]
      have ha1r : (a1 : ℝ) = (ratioKnotFlat (k2 + 1) : ℝ) * (b2 : ℝ) / 256 := by
        have : (256 * a1 : ℝ) = (ratioKnotFlat (k2 + 1) : ℝ) * (b2 : ℝ) := by exact_mod_cast heq_w
        linarith
      rw [ha1r, knotPhi_at_left dOff1 (k2 + 1) (by rw [← heq_k]; exact hkm) b2, knotPhi_at_right dOff1 k2 hk2 b2]
  have hphi_all : knotPhi dOff1 k1 a1 b1 ≤ knotPhi dOff2 k2 a2 b2 := (hstepB.trans hstepA).trans hphi_d
  set num1 := knotRateFlat dOff1 k1 * (ratioKnotFlat (k1 + 1) * b1 - 256 * a1) +
              knotRateFlat dOff1 (k1 + 1) * (256 * a1 - ratioKnotFlat k1 * b1)
  set dr1 := ratioKnotFlat (k1 + 1) - ratioKnotFlat k1
  set num2 := knotRateFlat dOff2 k2 * (ratioKnotFlat (k2 + 1) * b2 - 256 * a2) +
              knotRateFlat dOff2 (k2 + 1) * (256 * a2 - ratioKnotFlat k2 * b2)
  set dr2 := ratioKnotFlat (k2 + 1) - ratioKnotFlat k2
  have hcast1 : (num1 : ℝ) / (dr1 : ℝ) = knotPhi dOff1 k1 a1 b1 := by
    unfold num1 dr1 knotPhi; dsimp only
    rw [Nat.cast_add, Nat.cast_mul, Nat.cast_mul, Nat.cast_sub h1r, Nat.cast_sub h1l,
        Nat.cast_sub (Nat.le_of_lt ((ratioKnotFlat_spec k1 (by omega)).2 hk1))]
    push_cast; ring
  have hcast2 : (num2 : ℝ) / (dr2 : ℝ) = knotPhi dOff2 k2 a2 b2 := by
    unfold num2 dr2 knotPhi; dsimp only
    rw [Nat.cast_add, Nat.cast_mul, Nat.cast_mul, Nat.cast_sub h2r, Nat.cast_sub h2l,
        Nat.cast_sub (Nat.le_of_lt ((ratioKnotFlat_spec k2 (by omega)).2 hk2))]
    push_cast; ring
  have hle_div1 : ((num1 / dr1 : ℕ) : ℝ) ≤ (num1 : ℝ) / (dr1 : ℝ) := by
    rw [le_div_iff₀ (by exact_mod_cast hdr1)]
    exact_mod_cast Nat.div_mul_le_self num1 dr1
  have hle_tot : ((num1 / dr1 : ℕ) : ℝ) ≤ (num2 : ℝ) / (dr2 : ℝ) :=
    hle_div1.trans (hcast1.trans_le (hphi_all.trans_eq hcast2.symm))
  rw [le_div_iff₀ (by exact_mod_cast hdr2)] at hle_tot
  have hmul_nat : (num1 / dr1) * dr2 ≤ num2 := by exact_mod_cast hle_tot
  exact (Nat.le_div_iff_mul_le hdr2).mpr hmul_nat

def boxQLb (i0 i1 j0 j1 p q k : ℕ) : ℕ :=
  if Nat.ble 192 i0 && Nat.blt i1 1472 && Nat.ble 192 j0 && Nat.blt j1 1472 &&
     Nat.blt p 12 && Nat.blt q 12 && Nat.blt k 44 &&
     Nat.ble (Nat.sub j1 i0) 352 then
    let pi_lo := rateBoxMin i0 i1 p
    let pj_lo := rateBoxMin j0 j1 q
    let a := if Nat.ble pi_lo pj_lo then pi_lo else pj_lo
    let b := if Nat.ble pi_lo pj_lo then pj_lo else pi_lo
    if Nat.beq a 0 then 0
    else
      let r0 := ratioKnotFlat k
      let r1 := ratioKnotFlat (Nat.add k 1)
      let w := Nat.mul 256 a
      if Nat.ble (Nat.mul r0 b) w && Nat.ble w (Nat.mul r1 b) then
        let d_max := Nat.sub j1 i0
        if Nat.ble 122 d_max then
          let dOff_hi := Nat.add (Nat.sub d_max 122) 2
          let c0 := Nat.sub (Nat.mul r1 b) w
          let c1 := Nat.sub w (Nat.mul r0 b)
          let dr := Nat.sub r1 r0
          let amt := Nat.div (Nat.add (Nat.mul (knotRateFlat dOff_hi k) c0)
                                      (Nat.mul (knotRateFlat dOff_hi (Nat.add k 1)) c1)) dr
          let pi_hi := rateBoxMax i0 i1 p
          let pj_hi := rateBoxMax j0 j1 q
          let d_min := if Nat.ble (Nat.add i1 122) j0 then Nat.sub j0 i1 else 122
          let deb := Nat.mul (Nat.add pi_hi pj_hi) (debitSufMaxFlat (Nat.sub d_min 122))
          if Nat.ble deb amt then Nat.sub amt deb else 0
        else 0
      else 0
  else 0

theorem boxQLb_le (i0 i1 j0 j1 k : ℕ) (i j : Cell) (hfol : i.follows j)
    (hi_lo : i0 ≤ i.i.val) (hi_hi : i.i.val ≤ i1) (hj_lo : j0 ≤ j.i.val) (hj_hi : j.i.val ≤ j1)
    (p q : Tag) (x y : Corner) :
    (boxQLb i0 i1 j0 j1 p.val q.val k : ℝ) / 2 ^ 43 ≤ D.Q i j p q x y := by
  unfold boxQLb; dsimp only
  set cond1 := Nat.ble 192 i0 && Nat.blt i1 1472 && Nat.ble 192 j0 && Nat.blt j1 1472 &&
    Nat.blt p.val 12 && Nat.blt q.val 12 && Nat.blt k 44 && Nat.ble (Nat.sub j1 i0) 352
  by_cases hc1 : cond1 = true
  · rw [if_pos hc1]
    unfold cond1 at hc1
    simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, nat_sub_bb] at hc1
    obtain ⟨⟨⟨⟨⟨⟨⟨h192i, h1472i⟩, h192j⟩, h1472j⟩, hp⟩, hq⟩, hk⟩, hd352⟩ := hc1
    set pi_lo := rateBoxMin i0 i1 p.val
    set pj_lo := rateBoxMin j0 j1 q.val
    set a1 := if Nat.ble pi_lo pj_lo then pi_lo else pj_lo
    set b1 := if Nat.ble pi_lo pj_lo then pj_lo else pi_lo
    by_cases ha0 : Nat.beq a1 0 = true
    · rw [if_pos ha0]; simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j p q x y
    rw [if_neg ha0]
    have ha1_pos : 0 < a1 := by
      have : a1 ≠ 0 := fun h => ha0 (Nat.beq_eq.mpr h)
      omega
    have hab1 : a1 ≤ b1 := by
      unfold a1 b1
      by_cases h : pi_lo ≤ pj_lo
      · rw [if_pos (Nat.ble_eq.mpr h), if_pos (Nat.ble_eq.mpr h)]; exact h
      · have hb : Nat.ble pi_lo pj_lo = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb, if_neg Bool.false_ne_true, if_neg Bool.false_ne_true]; omega
    set r0 := ratioKnotFlat k
    set r1 := ratioKnotFlat (Nat.add k 1)
    set w1 := Nat.mul 256 a1
    by_cases hbr : (Nat.ble (Nat.mul r0 b1) w1 && Nat.ble w1 (Nat.mul r1 b1)) = true
    · rw [if_pos hbr]
      simp only [Bool.and_eq_true, Nat.ble_eq, nat_mul_bb] at hbr
      set d_max := Nat.sub j1 i0
      by_cases hd122 : Nat.ble 122 d_max = true
      · rw [if_pos hd122]
        have hd122' : 122 ≤ d_max := Nat.ble_eq.mp hd122
        set dOff_hi := Nat.add (Nat.sub d_max 122) 2
        set amt1 := Nat.div (Nat.add (Nat.mul (knotRateFlat dOff_hi k) (Nat.sub (Nat.mul r1 b1) w1))
                                     (Nat.mul (knotRateFlat dOff_hi (Nat.add k 1)) (Nat.sub w1 (Nat.mul r0 b1))))
                            (Nat.sub r1 r0)
        set pi_hi := rateBoxMax i0 i1 p.val
        set pj_hi := rateBoxMax j0 j1 q.val
        set d_min := if Nat.ble (Nat.add i1 122) j0 then Nat.sub j0 i1 else 122
        set deb1 := Nat.mul (Nat.add pi_hi pj_hi) (debitSufMaxFlat (Nat.sub d_min 122))
        by_cases hda : Nat.ble deb1 amt1 = true
        · rw [if_pos hda]
          have hda' : deb1 ≤ amt1 := Nat.ble_eq.mp hda
          -- Now relate directly to `D.Q i j p q x y = chargeAt i.i j.i p q x y / 2^43`
          have hfol_val : i.i.val + 122 ≤ j.i.val := hfol
          have hdel_le : j.i.val - i.i.val ≤ 352 := by omega
          have hpi_eq : rateAt i.i p = rateFlat i.i.val p.val := (rateFlat_eq i.i.val p.val hp).symm
          have hpj_eq : rateAt j.i q = rateFlat j.i.val q.val := (rateFlat_eq j.i.val q.val hq).symm
          obtain ⟨hpi_lo, hpi_hi⟩ := rateFlat_bounds_wide i0 i1 i.i.val p.val h192i hi_lo hi_hi h1472i hp
          obtain ⟨hpj_lo, hpj_hi⟩ := rateFlat_bounds_wide j0 j1 j.i.val q.val h192j hj_lo hj_hi h1472j hq
          set pi := rateAt i.i p
          set pj := rateAt j.i q
          set a2 := min pi pj
          set b2 := max pi pj
          have ha12 : a1 ≤ a2 := by
            unfold a1 a2
            by_cases h : pi_lo ≤ pj_lo
            · rw [if_pos (Nat.ble_eq.mpr h)]; exact le_min (by omega) (by omega)
            · have hb : Nat.ble pi_lo pj_lo = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
              rw [hb, if_neg Bool.false_ne_true]; exact le_min (by omega) (by omega)
          have hb12 : b1 ≤ b2 := by
            unfold b1 b2
            by_cases h : pi_lo ≤ pj_lo
            · rw [if_pos (Nat.ble_eq.mpr h)]; exact le_trans (by omega) (le_max_right _ _)
            · have hb : Nat.ble pi_lo pj_lo = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
              rw [hb, if_neg Bool.false_ne_true]; exact le_trans (by omega) (le_max_left _ _)
          have hab2 : a2 ≤ b2 := min_le_max
          have ha2_ne : Nat.beq a2 0 = false := by
            rw [Bool.eq_false_iff]; intro h; have := Nat.beq_eq.mp h; omega
          set k2 := findKnot (Nat.mul 256 a2) b2
          obtain ⟨hk2, hk2l, hk2r⟩ := findKnot_bounds hab2
          change k2 < 44 at hk2
          change ratioKnotFlat k2 * b2 ≤ 256 * a2 at hk2l
          change 256 * a2 ≤ ratioKnotFlat (k2 + 1) * b2 at hk2r
          set baseOff := Nat.sub (Nat.sub j.i.val i.i.val) 122
          have hdOff_le : ∀ z ≤ 2, baseOff + z ≤ dOff_hi := fun z hz => by
            unfold baseOff dOff_hi d_max; simp only [nat_add_bb, nat_sub_bb]; omega
          have hdOff_lt : dOff_hi < 233 := by unfold dOff_hi d_max; simp only [nat_add_bb, nat_sub_bb]; omega
          have hkr_eq : ∀ d < 233, ∀ m, knotRateAt d m = knotRateFlat d m := fun d hd m => (knotRateFlat_eq d m hd).symm
          have hrk0 : ratioKnotNat k2 = ratioKnotFlat k2 := (ratioKnotFlat_spec k2 (by omega)).1.symm
          have hrk1 : ratioKnotNat (k2 + 1) = ratioKnotFlat (k2 + 1) := (ratioKnotFlat_spec (k2 + 1) (by omega)).1.symm
          have hamt_le : ∀ z ≤ 2, amt1 ≤
              Nat.div (Nat.add (Nat.mul (knotRateAt (baseOff + z) k2) (Nat.sub (Nat.mul (ratioKnotNat (Nat.add k2 1)) b2) (Nat.mul 256 a2)))
                               (Nat.mul (knotRateAt (baseOff + z) (Nat.add k2 1)) (Nat.sub (Nat.mul 256 a2) (Nat.mul (ratioKnotNat k2) b2))))
                      (Nat.sub (ratioKnotNat (Nat.add k2 1)) (ratioKnotNat k2)) := by
            intro z hz
            rw [hkr_eq (baseOff + z) (by have := hdOff_le z hz; omega),
                hkr_eq (baseOff + z) (by have := hdOff_le z hz; omega)]
            change amt1 ≤ (knotRateFlat (baseOff + z) k2 * (ratioKnotNat (k2 + 1) * b2 - 256 * a2) +
              knotRateFlat (baseOff + z) (k2 + 1) * (256 * a2 - ratioKnotNat k2 * b2)) /
              (ratioKnotNat (k2 + 1) - ratioKnotNat k2)
            rw [hrk0, hrk1]
            exact knotAmt_mono (hdOff_le z hz) hdOff_lt hk hk2 ha1_pos ha12 hb12 hab1 hab2 hbr.1 hbr.2 hk2l hk2r
          have hdmin_le : d_min - 122 ≤ baseOff := by
            unfold d_min baseOff
            by_cases h : i1 + 122 ≤ j0
            · rw [if_pos (Nat.ble_eq.mpr h)]; simp only [nat_sub_bb]; omega
            · have hb : Nat.ble (Nat.add i1 122) j0 = false := by
                rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
              rw [hb, if_neg Bool.false_ne_true]; simp only [nat_sub_bb]; omega
          have hdeb_le : (pi + pj) * debitAt baseOff ≤ deb1 := by
            have h1 : pi + pj ≤ pi_hi + pj_hi := by omega
            have h2 : debitAt baseOff ≤ debitSufMaxFlat (d_min - 122) :=
              debitAt_le_sufMax hdmin_le (by unfold baseOff; simp only [nat_sub_bb]; omega)
            exact Nat.mul_le_mul h1 h2
          unfold Table.Q D chargeAt; dsimp only
          have hcond_ch : (Nat.ble (Nat.add i.i.val 122) j.i.val && Nat.ble (Nat.sub j.i.val i.i.val) 352) = true := by
            rw [Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq]; exact ⟨hfol_val, hdel_le⟩
          rw [if_pos hcond_ch]
          rw [if_neg (show ¬ (Nat.beq (min (rateAt i.i p) (rateAt j.i q)) 0 = true) by
            change ¬ (Nat.beq a2 0 = true); rw [ha2_ne]; exact Bool.false_ne_true)]
          have h0 := hdeb_le.trans (hda'.trans (hamt_le 0 (by omega)))
          have h1 := hdeb_le.trans (hda'.trans (hamt_le 1 (by omega)))
          have h2 := hdeb_le.trans (hda'.trans (hamt_le 2 (by omega)))
          rw [if_pos (by
            rw [Bool.and_eq_true, Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq, Nat.ble_eq]
            exact ⟨⟨by simpa only [Nat.add_zero] using h0, h1⟩, h2⟩)]
          refine div_le_div_of_nonneg_right (Nat.cast_le.mpr ?_) (by positivity)
          have hz_le : Nat.sub (Nat.add 1 (cornerPos y)) (cornerPos x) ≤ 2 := by
            fin_cases x <;> fin_cases y <;> decide
          set z := Nat.sub (Nat.add 1 (cornerPos y)) (cornerPos x)
          have hcases : z = 0 ∨ z = 1 ∨ z = 2 := by omega
          rcases hcases with hz0 | hz1 | hz2
          · rw [hz0, if_pos (by decide)]
            exact (Nat.sub_le_sub_right (by simpa only [Nat.add_zero] using hamt_le 0 (by omega)) _).trans (Nat.sub_le_sub_left hdeb_le _)
          · rw [hz1, if_neg (by decide), if_pos (by decide)]
            exact (Nat.sub_le_sub_right (hamt_le 1 (by omega)) _).trans (Nat.sub_le_sub_left hdeb_le _)
          · rw [hz2, if_neg (by decide), if_neg (by decide)]
            exact (Nat.sub_le_sub_right (hamt_le 2 (by omega)) _).trans (Nat.sub_le_sub_left hdeb_le _)
        · rw [if_neg hda]; simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j p q x y
      · rw [if_neg hd122]; simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j p q x y
    · rw [if_neg hbr]; simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j p q x y
  · rw [if_neg hc1]; simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j p q x y

def exactQLb (i j p q z k : ℕ) : ℕ :=
  if Nat.ble 192 i && Nat.blt i 1472 && Nat.ble 192 j && Nat.blt j 1472 &&
     Nat.blt p 12 && Nat.blt q 12 && Nat.blt k 44 && Nat.ble z 2 &&
     Nat.ble (Nat.add i 122) j && Nat.ble (Nat.sub j i) 352 then
    let pi := rateFlat i p
    let pj := rateFlat j q
    let a := if Nat.ble pi pj then pi else pj
    let b := if Nat.ble pi pj then pj else pi
    if Nat.beq a 0 then 0
    else
      let r0 := ratioKnotFlat k
      let r1 := ratioKnotFlat (Nat.add k 1)
      let w := Nat.mul 256 a
      if Nat.ble (Nat.mul r0 b) w && Nat.ble w (Nat.mul r1 b) then
        let baseOff := Nat.sub (Nat.sub j i) 122
        let c0 := Nat.sub (Nat.mul r1 b) w
        let c1 := Nat.sub w (Nat.mul r0 b)
        let dr := Nat.sub r1 r0
        let deb := Nat.mul (Nat.add pi pj) (debitFlat baseOff)
        let amt2 := Nat.div (Nat.add (Nat.mul (knotRateFlat (Nat.add baseOff 2) k) c0)
                                     (Nat.mul (knotRateFlat (Nat.add baseOff 2) (Nat.add k 1)) c1)) dr
        if Nat.ble deb amt2 then
          let amtZ := Nat.div (Nat.add (Nat.mul (knotRateFlat (Nat.add baseOff z) k) c0)
                                       (Nat.mul (knotRateFlat (Nat.add baseOff z) (Nat.add k 1)) c1)) dr
          Nat.sub amtZ deb
        else 0
      else 0
  else 0

theorem exactQLb_le (i j : Cell) (p q : Tag) (x y : Corner) (k : ℕ) :
    (exactQLb i.i.val j.i.val p.val q.val (Nat.sub (Nat.add 1 (cornerPos y)) (cornerPos x)) k : ℝ) / 2 ^ 43 ≤
      D.Q i j p q x y := by
  unfold exactQLb; dsimp only
  set z := Nat.sub (Nat.add 1 (cornerPos y)) (cornerPos x)
  set cond1 := Nat.ble 192 i.i.val && Nat.blt i.i.val 1472 && Nat.ble 192 j.i.val && Nat.blt j.i.val 1472 &&
    Nat.blt p.val 12 && Nat.blt q.val 12 && Nat.blt k 44 && Nat.ble z 2 &&
    Nat.ble (Nat.add i.i.val 122) j.i.val && Nat.ble (Nat.sub j.i.val i.i.val) 352
  by_cases hc1 : cond1 = true
  · rw [if_pos hc1]
    unfold cond1 at hc1
    simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, nat_add_bb, nat_sub_bb] at hc1
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨_, _⟩, _⟩, _⟩, hp⟩, hq⟩, hk⟩, hz2⟩, hfol_val⟩, hdel_le⟩ := hc1
    have hpi_eq : rateAt i.i p = rateFlat i.i.val p.val := (rateFlat_eq i.i.val p.val hp).symm
    have hpj_eq : rateAt j.i q = rateFlat j.i.val q.val := (rateFlat_eq j.i.val q.val hq).symm
    set pi := rateFlat i.i.val p.val
    set pj := rateFlat j.i.val q.val
    set a := if Nat.ble pi pj then pi else pj
    set b := if Nat.ble pi pj then pj else pi
    have ha_eq : a = min (rateAt i.i p) (rateAt j.i q) := by
      rw [hpi_eq, hpj_eq]; unfold a
      by_cases h : pi ≤ pj
      · rw [if_pos (Nat.ble_eq.mpr h), min_eq_left h]
      · have hb : Nat.ble pi pj = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb, if_neg Bool.false_ne_true, min_eq_right (le_of_not_ge h)]
    have hb_eq : b = max (rateAt i.i p) (rateAt j.i q) := by
      rw [hpi_eq, hpj_eq]; unfold b
      by_cases h : pi ≤ pj
      · rw [if_pos (Nat.ble_eq.mpr h), max_eq_right h]
      · have hb : Nat.ble pi pj = false := by rw [Bool.eq_false_iff]; intro h'; exact h (Nat.ble_eq.mp h')
        rw [hb, if_neg Bool.false_ne_true, max_eq_left (le_of_not_ge h)]
    by_cases ha0 : Nat.beq a 0 = true
    · rw [if_pos ha0]; simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j p q x y
    rw [if_neg ha0]
    have ha_pos : 0 < a := by have : a ≠ 0 := fun h => ha0 (Nat.beq_eq.mpr h); omega
    have hab : a ≤ b := by rw [ha_eq, hb_eq]; exact min_le_max
    set r0 := ratioKnotFlat k
    set r1 := ratioKnotFlat (Nat.add k 1)
    set w := Nat.mul 256 a
    by_cases hbr : (Nat.ble (Nat.mul r0 b) w && Nat.ble w (Nat.mul r1 b)) = true
    · rw [if_pos hbr]
      simp only [Bool.and_eq_true, Nat.ble_eq, nat_mul_bb] at hbr
      set baseOff := Nat.sub (Nat.sub j.i.val i.i.val) 122
      have hbase_lt : baseOff + 2 < 233 := by unfold baseOff; simp only [nat_sub_bb]; omega
      set deb := Nat.mul (Nat.add pi pj) (debitFlat baseOff)
      set amt2 := Nat.div (Nat.add (Nat.mul (knotRateFlat (Nat.add baseOff 2) k) (Nat.sub (Nat.mul r1 b) w))
                                   (Nat.mul (knotRateFlat (Nat.add baseOff 2) (Nat.add k 1)) (Nat.sub w (Nat.mul r0 b))))
                          (Nat.sub r1 r0)
      by_cases hda : Nat.ble deb amt2 = true
      · rw [if_pos hda]
        have hda' : deb ≤ amt2 := Nat.ble_eq.mp hda
        have hdeb_eq : debitFlat baseOff = debitAt baseOff := by
          have hcheck : ∀ d < 233, debitFlat d = debitAt d := by
            intro d hd
            have h1 := debitAt_le_sufMax (d1 := d) (d2 := d) le_rfl hd
            -- Use `checkDebitAll` directly via `exact`:
            have hall : (List.range 233).all (fun m => Nat.beq (debitFlat m) (debitAt m)) = true := by decide +kernel
            exact Nat.beq_eq.mp (List.all_eq_true.mp hall d (List.mem_range.mpr hd))
          exact hcheck baseOff (by omega)
        set k2 := findKnot (Nat.mul 256 a) b
        obtain ⟨hk2, hk2l, hk2r⟩ := findKnot_bounds hab
        change k2 < 44 at hk2
        change ratioKnotFlat k2 * b ≤ 256 * a at hk2l
        change 256 * a ≤ ratioKnotFlat (k2 + 1) * b at hk2r
        have hkr_eq : ∀ d < 233, ∀ m, knotRateAt d m = knotRateFlat d m := fun d hd m => (knotRateFlat_eq d m hd).symm
        have hrk0 : ratioKnotNat k2 = ratioKnotFlat k2 := (ratioKnotFlat_spec k2 (by omega)).1.symm
        have hrk1 : ratioKnotNat (k2 + 1) = ratioKnotFlat (k2 + 1) := (ratioKnotFlat_spec (k2 + 1) (by omega)).1.symm
        have hamt_le : ∀ z1 z2, z2 ≤ z1 → z1 ≤ 2 →
            Nat.div (Nat.add (Nat.mul (knotRateFlat (Nat.add baseOff z1) k) (Nat.sub (Nat.mul r1 b) w))
                             (Nat.mul (knotRateFlat (Nat.add baseOff z1) (Nat.add k 1)) (Nat.sub w (Nat.mul r0 b))))
                    (Nat.sub r1 r0) ≤
            Nat.div (Nat.add (Nat.mul (knotRateAt (baseOff + z2) k2) (Nat.sub (Nat.mul (ratioKnotNat (Nat.add k2 1)) b) (Nat.mul 256 a)))
                             (Nat.mul (knotRateAt (baseOff + z2) (Nat.add k2 1)) (Nat.sub (Nat.mul 256 a) (Nat.mul (ratioKnotNat k2) b))))
                    (Nat.sub (ratioKnotNat (Nat.add k2 1)) (ratioKnotNat k2)) := by
          intro z1 z2 hz12 hz1
          rw [hkr_eq (baseOff + z2) (by omega), hkr_eq (baseOff + z2) (by omega)]
          change (knotRateFlat (baseOff + z1) k * (r1 * b - 256 * a) +
            knotRateFlat (baseOff + z1) (k + 1) * (256 * a - r0 * b)) / (r1 - r0) ≤
            (knotRateFlat (baseOff + z2) k2 * (ratioKnotNat (k2 + 1) * b - 256 * a) +
            knotRateFlat (baseOff + z2) (k2 + 1) * (256 * a - ratioKnotNat k2 * b)) /
            (ratioKnotNat (k2 + 1) - ratioKnotNat k2)
          rw [hrk0, hrk1]
          exact knotAmt_mono (by omega) (by omega) hk hk2 ha_pos le_rfl le_rfl hab hab hbr.1 hbr.2 hk2l hk2r
        unfold Table.Q D chargeAt; dsimp only
        have hcond_ch : (Nat.ble (Nat.add i.i.val 122) j.i.val && Nat.ble (Nat.sub j.i.val i.i.val) 352) = true := by
          rw [Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq]; exact ⟨hfol_val, hdel_le⟩
        rw [if_pos hcond_ch]
        rw [← ha_eq, ← hb_eq, if_neg ha0]
        have hdeb_same : Nat.mul (Nat.add (rateAt i.i p) (rateAt j.i q)) (debitAt baseOff) = deb := by
          rw [hpi_eq, hpj_eq, ← hdeb_eq]
        rw [hdeb_same]
        have h0 := hda'.trans (hamt_le 2 0 (by omega) le_rfl)
        have h1 := hda'.trans (hamt_le 2 1 (by omega) le_rfl)
        have h2 := hda'.trans (hamt_le 2 2 (by omega) le_rfl)
        rw [if_pos (by
          rw [Bool.and_eq_true, Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq, Nat.ble_eq]
          exact ⟨⟨by simpa only [Nat.add_zero] using h0, h1⟩, h2⟩)]
        refine div_le_div_of_nonneg_right (Nat.cast_le.mpr ?_) (by positivity)
        have hz_fold : Nat.sub (Nat.add 1 (cornerPos y)) (cornerPos x) = z := rfl
        rw [hz_fold]
        have hcases : z = 0 ∨ z = 1 ∨ z = 2 := by omega
        rcases hcases with hz0 | hz1 | hz2
        · rw [hz0, if_pos (by decide)]
          exact Nat.sub_le_sub_right (by simpa only [Nat.add_zero] using hamt_le 0 0 le_rfl (by omega)) deb
        · rw [hz1, if_neg (by decide), if_pos (by decide)]
          exact Nat.sub_le_sub_right (hamt_le 1 1 le_rfl (by omega)) deb
        · rw [hz2, if_neg (by decide), if_neg (by decide)]
          exact Nat.sub_le_sub_right (hamt_le 2 2 le_rfl (by omega)) deb
      · rw [if_neg hda]; simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j p q x y
    · rw [if_neg hbr]; simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j p q x y
  · rw [if_neg hc1]; simp only [Nat.cast_zero, zero_div]; exact D_Q_nonneg i j p q x y

/-! ### Section 3: O(1) exact integer checker for all 12 fields of `RetainedPair` -/

def checkEndTestsBox (l0 l1 d32_min D32_max ra rb va vb : ℕ) : Bool :=
  let okThin := if Nat.ble 672 l1 then Nat.ble (rowHiFlat rb) 80 else true
  let diffLo := Nat.sub (Nat.mul 10 d32_min) 864
  let okLower := Nat.blt
    (Nat.add (Nat.mul (rowHiFlat rb) 102400000) 29859840000)
    (Nat.add (Nat.mul (rowLoFlat va) 102400000) (Nat.mul (rowBrFlat vb) (Nat.mul diffLo diffLo)))
  let diffUp := Nat.sub (Nat.mul 5 D32_max) 616
  let okUpper := Nat.blt
    (Nat.add (Nat.mul (rowHiFlat vb) 25600000) (Nat.mul 40000 (Nat.mul diffUp diffUp)))
    (Nat.add (Nat.mul (rowLoFlat ra) 25600000) (Nat.mul (rowBrFlat rb) 379456))
  let okInner :=
    if Nat.ble 752 l1 && Nat.blt l0 872 then
      let diffIn := Nat.sub D32_max 120
      Nat.blt
        (Nat.add (Nat.mul (rowHiFlat vb) 1024000) (Nat.mul 40000 (Nat.mul diffIn diffIn)))
        (Nat.add (Nat.mul (rowLoFlat ra) 1024000) (Nat.mul (rowBrFlat rb) 14400))
    else true
  okThin && okLower && okUpper && okInner

private theorem checkEndTestsBox_sound
    {l0 l1 d32_min D32_max ra rb va vb : ℕ}
    (hok : checkEndTestsBox l0 l1 d32_min D32_max ra rb va vb = true)
    (hd_ge : 187 ≤ d32_min) (hD_ge : 189 ≤ D32_max) (hrb : rb < 29) (hvb : vb < 29)
    {r v : Fin 29} (hr_lo : ra ≤ r.val) (hr_hi : r.val ≤ rb) (hv_lo : va ≤ v.val) (hv_hi : v.val ≤ vb)
    {lIdx d32 D32 : ℕ} (hl_lo : l0 ≤ lIdx) (hl_hi : lIdx ≤ l1)
    (hd_le : d32_min ≤ d32) (hD_lo : 189 ≤ D32) (hD_le : D32 ≤ D32_max) :
    EndTests (D.row r) (D.row v) (((lIdx : ℝ) - 832) / 32) ((d32 : ℝ) / 32) ((D32 : ℝ) / 32) := by
  unfold checkEndTestsBox at hok; dsimp only at hok
  simp only [Bool.and_eq_true, Nat.blt_eq, nat_add_bb, nat_mul_bb, nat_sub_bb] at hok
  obtain ⟨⟨⟨hThin, hLower⟩, hUpper⟩, hInner⟩ := hok
  have hrm1 := rowSpecFlat_mono hr_lo r.isLt
  have hrm2 := rowSpecFlat_mono hr_hi hrb
  have hvm1 := rowSpecFlat_mono hv_lo v.isLt
  have hvm2 := rowSpecFlat_mono hv_hi hvb
  have hrs := (rowSpecFlat_spec r.val r.isLt).1
  have hvs := (rowSpecFlat_spec v.val v.isLt).1
  have hr_lo_eq : (D.row r).lo = (rowLoFlat r.val : ℝ) / 1000 := by
    unfold D rowTariff; dsimp only; rw [hrs.1]; unfold rowLoM rowSpecNat; rw [dif_pos r.isLt]
  have hr_hi_eq : (D.row r).hi = (rowHiFlat r.val : ℝ) / 1000 := by
    unfold D rowTariff; dsimp only; rw [hrs.2.1]; unfold rowHiM rowSpecNat; rw [dif_pos r.isLt]
  have hr_br_eq : (D.row r).branch = (rowBrFlat r.val : ℝ) / 1000000 := by
    unfold D rowTariff; dsimp only; rw [hrs.2.2.2.2]; unfold rowBrU rowSpecNat; rw [dif_pos r.isLt]
  have hv_lo_eq : (D.row v).lo = (rowLoFlat v.val : ℝ) / 1000 := by
    unfold D rowTariff; dsimp only; rw [hvs.1]; unfold rowLoM rowSpecNat; rw [dif_pos v.isLt]
  have hv_hi_eq : (D.row v).hi = (rowHiFlat v.val : ℝ) / 1000 := by
    unfold D rowTariff; dsimp only; rw [hvs.2.1]; unfold rowHiM rowSpecNat; rw [dif_pos v.isLt]
  have hv_br_eq : (D.row v).branch = (rowBrFlat v.val : ℝ) / 1000000 := by
    unfold D rowTariff; dsimp only; rw [hvs.2.2.2.2]; unfold rowBrU rowSpecNat; rw [dif_pos v.isLt]
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro hl
    have hl672 : 672 ≤ l1 := by
      have : (672 : ℝ) ≤ lIdx := by linarith
      have : 672 ≤ lIdx := by exact_mod_cast this
      omega
    rw [if_pos (Nat.ble_eq.mpr hl672), Nat.ble_eq] at hThin
    rw [hr_hi_eq]
    have : (rowHiFlat r.val : ℝ) ≤ 80 := by exact_mod_cast (hrm2.2.1.trans hThin)
    linarith
  · rw [hr_hi_eq, hv_lo_eq, hv_br_eq]
    have hdiff_le : (10 * d32_min - 864 : ℕ) ≤ 10 * d32 - 864 := by omega
    have hdiff_r : ((10 * d32_min - 864 : ℕ) : ℝ) ≤ 10 * (d32 : ℝ) - 864 := by
      have : (10 * d32_min - 864 : ℕ) + 864 = 10 * d32_min := by omega
      have h1 : ((10 * d32_min - 864 : ℕ) : ℝ) + 864 = 10 * (d32_min : ℝ) := by exact_mod_cast this
      have h2 : (d32_min : ℝ) ≤ d32 := by exact_mod_cast hd_le
      linarith
    have hlow_r : (rowHiFlat rb : ℝ) * 102400000 + 29859840000 <
        (rowLoFlat va : ℝ) * 102400000 + (rowBrFlat vb : ℝ) * ((10 * d32_min - 864 : ℕ) : ℝ) ^ 2 := by
      have hr : ((rowHiFlat rb * 102400000 + 29859840000 : ℕ) : ℝ) <
          ((rowLoFlat va * 102400000 + rowBrFlat vb * ((10 * d32_min - 864) * (10 * d32_min - 864)) : ℕ) : ℝ) := by
        exact_mod_cast hLower
      push_cast at hr; rw [sq]; exact hr
    have hrhi_le : (rowHiFlat r.val : ℝ) ≤ rowHiFlat rb := by exact_mod_cast hrm2.2.1
    have hvlo_ge : (rowLoFlat va : ℝ) ≤ rowLoFlat v.val := by exact_mod_cast hvm1.1
    have hvbr_ge : (rowBrFlat vb : ℝ) ≤ rowBrFlat v.val := by exact_mod_cast hvm2.2.2.2.2
    have hsq_le : ((10 * d32_min - 864 : ℕ) : ℝ) ^ 2 ≤ (10 * (d32 : ℝ) - 864) ^ 2 :=
      pow_le_pow_left₀ (Nat.cast_nonneg _) hdiff_r 2
    have hprod : (rowBrFlat vb : ℝ) * ((10 * d32_min - 864 : ℕ) : ℝ) ^ 2 ≤
        (rowBrFlat v.val : ℝ) * (10 * (d32 : ℝ) - 864) ^ 2 :=
      mul_le_mul hvbr_ge hsq_le (sq_nonneg _) (Nat.cast_nonneg _)
    have hscale : (rowHiFlat r.val : ℝ) * 102400000 + 29859840000 <
        (rowLoFlat v.val : ℝ) * 102400000 + (rowBrFlat v.val : ℝ) * (10 * (d32 : ℝ) - 864) ^ 2 := by
      linarith
    have hdiv : ((rowHiFlat r.val : ℝ) * 102400000 + 29859840000) / 102400000000 <
        ((rowLoFlat v.val : ℝ) * 102400000 + (rowBrFlat v.val : ℝ) * (10 * (d32 : ℝ) - 864) ^ 2) / 102400000000 :=
      div_lt_div_of_pos_right hscale (by norm_num)
    have hlhs : (rowHiFlat r.val : ℝ) / 1000 + 2.7 ^ 2 / 25 =
        ((rowHiFlat r.val : ℝ) * 102400000 + 29859840000) / 102400000000 := by ring
    have hrhs : (rowLoFlat v.val : ℝ) / 1000 + (rowBrFlat v.val : ℝ) / 1000000 * ((d32 : ℝ) / 32 - 2.7) ^ 2 =
        ((rowLoFlat v.val : ℝ) * 102400000 + (rowBrFlat v.val : ℝ) * (10 * (d32 : ℝ) - 864) ^ 2) / 102400000000 := by ring
    rw [hlhs, hrhs]; exact hdiv
  · rw [hv_hi_eq, hr_lo_eq, hr_br_eq]
    have hup_r : (rowHiFlat vb : ℝ) * 25600000 + 40000 * ((5 * D32_max - 616 : ℕ) : ℝ) ^ 2 <
        (rowLoFlat ra : ℝ) * 25600000 + (rowBrFlat rb : ℝ) * 379456 := by
      have hr : ((rowHiFlat vb * 25600000 + 40000 * ((5 * D32_max - 616) * (5 * D32_max - 616)) : ℕ) : ℝ) <
          ((rowLoFlat ra * 25600000 + rowBrFlat rb * 379456 : ℕ) : ℝ) := by
        exact_mod_cast hUpper
      push_cast at hr; rw [sq]; exact hr
    have hvhi_le : (rowHiFlat v.val : ℝ) ≤ rowHiFlat vb := by exact_mod_cast hvm2.2.1
    have hrlo_ge : (rowLoFlat ra : ℝ) ≤ rowLoFlat r.val := by exact_mod_cast hrm1.1
    have hrbr_ge : (rowBrFlat rb : ℝ) ≤ rowBrFlat r.val := by exact_mod_cast hrm2.2.2.2.2
    have hdiff_r : 0 ≤ 5 * (D32 : ℝ) - 616 ∧ 5 * (D32 : ℝ) - 616 ≤ ((5 * D32_max - 616 : ℕ) : ℝ) := by
      have h1 : (189 : ℝ) ≤ D32 := by exact_mod_cast hD_lo
      have h2 : (D32 : ℝ) ≤ D32_max := by exact_mod_cast hD_le
      have h3 : ((5 * D32_max - 616 : ℕ) : ℝ) + 616 = 5 * (D32_max : ℝ) := by
        have : (5 * D32_max - 616) + 616 = 5 * D32_max := by omega
        exact_mod_cast this
      constructor <;> linarith
    have hsq_le : (5 * (D32 : ℝ) - 616) ^ 2 ≤ ((5 * D32_max - 616 : ℕ) : ℝ) ^ 2 :=
      pow_le_pow_left₀ hdiff_r.1 hdiff_r.2 2
    have hscale : (rowHiFlat v.val : ℝ) * 25600000 + 40000 * (5 * (D32 : ℝ) - 616) ^ 2 <
        (rowLoFlat r.val : ℝ) * 25600000 + (rowBrFlat r.val : ℝ) * 379456 := by
      linarith
    have hdiv : ((rowHiFlat v.val : ℝ) * 25600000 + 40000 * (5 * (D32 : ℝ) - 616) ^ 2) / 25600000000 <
        ((rowLoFlat r.val : ℝ) * 25600000 + (rowBrFlat r.val : ℝ) * 379456) / 25600000000 :=
      div_lt_div_of_pos_right hscale (by norm_num)
    have hlhs : (rowHiFlat v.val : ℝ) / 1000 + ((D32 : ℝ) / 32 - 3.85) ^ 2 / 25 =
        ((rowHiFlat v.val : ℝ) * 25600000 + 40000 * (5 * (D32 : ℝ) - 616) ^ 2) / 25600000000 := by ring
    have hrhs : (rowLoFlat r.val : ℝ) / 1000 + (rowBrFlat r.val : ℝ) / 1000000 * 3.85 ^ 2 =
        ((rowLoFlat r.val : ℝ) * 25600000 + (rowBrFlat r.val : ℝ) * 379456) / 25600000000 := by ring
    rw [hlhs, hrhs]; exact hdiv
  · intro hl1 hl2
    have hl_in : 752 ≤ l1 ∧ l0 < 872 := by
      have h1 : (752 : ℝ) ≤ lIdx := by linarith
      have h2 : (lIdx : ℝ) < 872 := by linarith
      have h1n : 752 ≤ lIdx := by exact_mod_cast h1
      have h2n : lIdx < 872 := by exact_mod_cast h2
      omega
    rw [if_pos ⟨Nat.ble_eq.mpr hl_in.1, hl_in.2⟩, Nat.blt_eq] at hInner
    rw [hv_hi_eq, hr_lo_eq, hr_br_eq]
    have hin_r : (rowHiFlat vb : ℝ) * 1024000 + 40000 * ((D32_max - 120 : ℕ) : ℝ) ^ 2 <
        (rowLoFlat ra : ℝ) * 1024000 + (rowBrFlat rb : ℝ) * 14400 := by
      have hr : ((rowHiFlat vb * 1024000 + 40000 * ((D32_max - 120) * (D32_max - 120)) : ℕ) : ℝ) <
          ((rowLoFlat ra * 1024000 + rowBrFlat rb * 14400 : ℕ) : ℝ) := by
        exact_mod_cast hInner
      push_cast at hr; rw [sq]; exact hr
    have hvhi_le : (rowHiFlat v.val : ℝ) ≤ rowHiFlat vb := by exact_mod_cast hvm2.2.1
    have hrlo_ge : (rowLoFlat ra : ℝ) ≤ rowLoFlat r.val := by exact_mod_cast hrm1.1
    have hrbr_ge : (rowBrFlat rb : ℝ) ≤ rowBrFlat r.val := by exact_mod_cast hrm2.2.2.2.2
    have hdiff_r : 0 ≤ (D32 : ℝ) - 120 ∧ (D32 : ℝ) - 120 ≤ ((D32_max - 120 : ℕ) : ℝ) := by
      have h1 : (189 : ℝ) ≤ D32 := by exact_mod_cast hD_lo
      have h2 : (D32 : ℝ) ≤ D32_max := by exact_mod_cast hD_le
      have h3 : ((D32_max - 120 : ℕ) : ℝ) + 120 = (D32_max : ℝ) := by
        have : (D32_max - 120) + 120 = D32_max := by omega
        exact_mod_cast this
      constructor <;> linarith
    have hsq_le : ((D32 : ℝ) - 120) ^ 2 ≤ ((D32_max - 120 : ℕ) : ℝ) ^ 2 :=
      pow_le_pow_left₀ hdiff_r.1 hdiff_r.2 2
    have hscale : (rowHiFlat v.val : ℝ) * 1024000 + 40000 * ((D32 : ℝ) - 120) ^ 2 <
        (rowLoFlat r.val : ℝ) * 1024000 + (rowBrFlat r.val : ℝ) * 14400 := by
      linarith
    have hdiv : ((rowHiFlat v.val : ℝ) * 1024000 + 40000 * ((D32 : ℝ) - 120) ^ 2) / 1024000000 <
        ((rowLoFlat r.val : ℝ) * 1024000 + (rowBrFlat r.val : ℝ) * 14400) / 1024000000 :=
      div_lt_div_of_pos_right hscale (by norm_num)
    have hlhs : (rowHiFlat v.val : ℝ) / 1000 + ((D32 : ℝ) / 32 - 3.75) ^ 2 / 25 =
        ((rowHiFlat v.val : ℝ) * 1024000 + 40000 * ((D32 : ℝ) - 120) ^ 2) / 1024000000 := by ring
    have hrhs : (rowLoFlat r.val : ℝ) / 1000 + (rowBrFlat r.val : ℝ) / 1000000 * 3.75 ^ 2 =
        ((rowLoFlat r.val : ℝ) * 1024000 + (rowBrFlat r.val : ℝ) * 14400) / 1024000000 := by ring
    rw [hlhs, hrhs]; exact hdiv

def checkRetainedBox (i0 i1 mj0 mj1 r1a r1b r2a r2b : ℕ) : Bool :=
  let j0 := Nat.sub 1663 mj1
  let j1 := Nat.sub 1663 mj0
  if Nat.ble (Nat.add i1 188) j0 && Nat.ble (Nat.add (Nat.sub j1 i0) 1) 239 &&
     Nat.blt r1b 29 && Nat.blt r2b 29 then
    let d32_min := Nat.sub (Nat.sub j0 i1) 1
    let D32_max := Nat.add (Nat.sub j1 i0) 1
    let h1 := rowHiFlat r1b
    let h2 := rowHiFlat r2b
    let mh := if Nat.ble h1 h2 then h2 else h1
    Nat.ble mh 140 &&
    Nat.blt (Nat.add (Nat.mul mh 1024) (Nat.mul 10 (Nat.mul D32_max D32_max))) 604160 &&
    checkEndTestsBox i0 i1 d32_min D32_max r1a r1b r2a r2b &&
    checkEndTestsBox mj0 mj1 d32_min D32_max r2a r2b r1a r1b
  else false

theorem checkRetainedBox_sound
    {i0 i1 mj0 mj1 r1a r1b r2a r2b : ℕ}
    (hok : checkRetainedBox i0 i1 mj0 mj1 r1a r1b r2a r2b = true)
    (i j : Cell)
    (hi_lo : i0 ≤ i.i.val) (hi_hi : i.i.val ≤ i1)
    (hmj_lo : mj0 ≤ 1663 - j.i.val) (hmj_hi : 1663 - j.i.val ≤ mj1) (hmj1 : mj1 ≤ 1663)
    (hr1_lo : r1a ≤ i.j.val) (hr1_hi : i.j.val ≤ r1b)
    (hr2_lo : r2a ≤ j.j.val) (hr2_hi : j.j.val ≤ r2b) :
    RetainedPair D i j := by
  unfold checkRetainedBox at hok; dsimp only at hok
  set j0 := Nat.sub 1663 mj1
  set j1 := Nat.sub 1663 mj0
  set cond := Nat.ble (Nat.add i1 188) j0 && Nat.ble (Nat.add (Nat.sub j1 i0) 1) 239 &&
    Nat.blt r1b 29 && Nat.blt r2b 29
  by_cases hc : cond = true
  · rw [if_pos hc] at hok
    unfold cond at hc
    simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, nat_add_bb, nat_sub_bb] at hc
    obtain ⟨⟨⟨hgap_lo, hgap_hi⟩, hr1b⟩, hr2b⟩ := hc
    simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq, nat_add_bb, nat_mul_bb, nat_sub_bb] at hok
    obtain ⟨⟨⟨hmh_le, hnear⟩, hEndL⟩, hEndR⟩ := hok
    have hj_bounds : j0 ≤ j.i.val ∧ j.i.val ≤ j1 := by
      have hjlt := j.i.isLt; unfold j0 j1; simp only [nat_sub_bb]; omega
    set d32 := j.i.val - i.i.val - 1
    set D32 := j.i.val - i.i.val + 1
    set d32_min := j0 - i1 - 1
    set D32_max := j1 - i0 + 1
    have hd_eq : j.left - i.right = (d32 : ℝ) / 32 := by
      unfold Cell.right Cell.left d32
      have h1 : ((j.i.val - i.i.val - 1 : ℕ) : ℝ) = (j.i.val : ℝ) - i.i.val - 1 := by
        rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; norm_num
      rw [h1]; ring
    have hD_eq : j.right - i.left = (D32 : ℝ) / 32 := by
      unfold Cell.right Cell.left D32
      have h1 : ((j.i.val - i.i.val + 1 : ℕ) : ℝ) = (j.i.val : ℝ) - i.i.val + 1 := by
        rw [Nat.cast_add, Nat.cast_sub (by omega)]; norm_num
      rw [h1]; ring
    have hmj_eq : -j.right = (((1663 - j.i.val : ℕ) : ℝ) - 832) / 32 := by
      unfold Cell.right Cell.left
      have h1 : ((1663 - j.i.val : ℕ) : ℝ) = 1663 - (j.i.val : ℝ) := by
        rw [Nat.cast_sub (by have := j.i.isLt; omega)]; norm_num
      rw [h1]; ring
    have hhi1_eq : (D.row i.j).hi = (rowHiFlat i.j.val : ℝ) / 1000 := by
      unfold D rowTariff; dsimp only
      rw [(rowSpecFlat_spec i.j.val i.j.isLt).1.2.1]; unfold rowHiM rowSpecNat; rw [dif_pos i.j.isLt]
    have hhi2_eq : (D.row j.j).hi = (rowHiFlat j.j.val : ℝ) / 1000 := by
      unfold D rowTariff; dsimp only
      rw [(rowSpecFlat_spec j.j.val j.j.isLt).1.2.1]; unfold rowHiM rowSpecNat; rw [dif_pos j.j.isLt]
    set mh := if rowHiFlat r1b ≤ rowHiFlat r2b then rowHiFlat r2b else rowHiFlat r1b
    have hmh_ge : rowHiFlat i.j.val ≤ mh ∧ rowHiFlat j.j.val ≤ mh := by
      have hm1 := (rowSpecFlat_mono hr1_hi hr1b).2.1
      have hm2 := (rowSpecFlat_mono hr2_hi hr2b).2.1
      unfold mh
      split_ifs with h
      · exact ⟨hm1.trans h, hm2⟩
      · exact ⟨hm1, hm2.trans (le_of_not_ge h)⟩
    have hmax_le : max (D.row i.j).hi (D.row j.j).hi ≤ (mh : ℝ) / 1000 := by
      rw [hhi1_eq, hhi2_eq]
      exact max_le (div_le_div_of_nonneg_right (by exact_mod_cast hmh_ge.1) (by norm_num))
                   (div_le_div_of_nonneg_right (by exact_mod_cast hmh_ge.2) (by norm_num))
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [hd_eq]
      have : (187 : ℝ) ≤ d32 := by exact_mod_cast (show 187 ≤ d32 by omega)
      linarith
    · rw [hD_eq]
      have : (D32 : ℝ) ≤ 239 := by exact_mod_cast (show D32 ≤ 239 by omega)
      linarith
    · have : (mh : ℝ) ≤ 140 := by exact_mod_cast hmh_le
      linarith
    · rw [hD_eq]
      have hD_le_r : (D32 : ℝ) ≤ D32_max := by exact_mod_cast (show D32 ≤ D32_max by omega)
      have hnear_r : (mh : ℝ) * 1024 + 10 * (D32_max : ℝ) ^ 2 < 604160 := by
        have hr : ((mh * 1024 + 10 * (D32_max * D32_max) : ℕ) : ℝ) < 604160 := by exact_mod_cast hnear
        push_cast at hr; rw [sq]; exact hr
      have hsq : (D32 : ℝ) ^ 2 ≤ (D32_max : ℝ) ^ 2 := pow_le_pow_left₀ (Nat.cast_nonneg D32) hD_le_r 2
      have hscale : (mh : ℝ) * 1024 + 10 * (D32 : ℝ) ^ 2 < 604160 := by linarith
      have hdiv : ((mh : ℝ) * 1024 + 10 * (D32 : ℝ) ^ 2) / 1024000 < 604160 / 1024000 :=
        div_lt_div_of_pos_right hscale (by norm_num)
      have heq1 : (mh : ℝ) / 1000 + ((D32 : ℝ) / 32) ^ 2 / 100 =
          ((mh : ℝ) * 1024 + 10 * (D32 : ℝ) ^ 2) / 1024000 := by ring
      have heq2 : (604160 : ℝ) / 1024000 = 0.59 := by norm_num
      linarith
    · rw [hd_eq, hD_eq]
      exact checkEndTestsBox_sound hEndL (by omega) (by omega) hr1b hr2b hr1_lo hr1_hi hr2_lo hr2_hi
        hi_lo hi_hi (by omega) (by omega) (by omega)
    · rw [hd_eq, hD_eq, hmj_eq]
      exact checkEndTestsBox_sound hEndR (by omega) (by omega) hr2b hr1b hr2_lo hr2_hi hr1_lo hr1_hi
        hmj_lo hmj_hi (by omega) (by omega) (by omega)
  · rw [if_neg hc] at hok; simp at hok

end Witsenhausen.Anchor.Discharge.CenterTable
