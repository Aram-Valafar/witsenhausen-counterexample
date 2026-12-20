import Discharge.CenterTable.DpMinCore

namespace Witsenhausen.Anchor.Discharge.CenterTable

private theorem nat_add_c0 (a b : ℕ) : Nat.add a b = a + b := rfl
private theorem nat_mul_c0 (a b : ℕ) : Nat.mul a b = a * b := rfl

private theorem checkTagsLe2_ok (wCur wChild : ℕ) :
    ∀ n, checkTagsLe2 wCur wChild n = true →
      ∀ p < n, Nat.mod (Nat.shiftRight wCur (Nat.mul p 27)) 134217728 ≤
               Nat.mod (Nat.shiftRight wChild (Nat.mul p 27)) 134217728 := by
  intro n; induction n with
  | zero => intro _ p hp; omega
  | succ m ih =>
    intro hok p hp; unfold checkTagsLe2 at hok; split_ifs at hok with hc
    by_cases hpm : p = m; · subst hpm; exact Nat.ble_eq.mp hc
    · exact ih hok p (by omega)

def checkCoarsenRange (fPrev fCur : ℕ → ℕ → ℕ) (niPrev nrPrev nrCur bi0 : ℕ) : ℕ → Bool
  | 0 => true
  | cnt + 1 =>
    if checkCoarsenRow fPrev fCur niPrev nrPrev (Nat.add bi0 cnt) nrCur then
      checkCoarsenRange fPrev fCur niPrev nrPrev nrCur bi0 cnt
    else false

theorem checkCoarsenRange_sound (fPrev fCur : ℕ → ℕ → ℕ) (niPrev nrPrev nrCur bi0 cnt : ℕ)
    (hok : checkCoarsenRange fPrev fCur niPrev nrPrev nrCur bi0 cnt = true)
    (bi br i r p : ℕ) (hb1 : bi0 ≤ bi) (hb2 : bi < bi0 + cnt) (hbr : br < nrCur)
    (hi0 : 2 * bi ≤ i) (hi1 : i < 2 * (bi + 1)) (hini : i < niPrev)
    (hr0 : 2 * br ≤ r) (hr1 : r < 2 * (br + 1)) (hrnr : r < nrPrev) (hp : p < 12) :
    Nat.mod (Nat.shiftRight (fCur bi br) (Nat.mul p 27)) 134217728 ≤
      Nat.mod (Nat.shiftRight (fPrev i r) (Nat.mul p 27)) 134217728 := by
  have hrow : checkCoarsenRow fPrev fCur niPrev nrPrev bi nrCur = true := by
    suffices ∀ n, checkCoarsenRange fPrev fCur niPrev nrPrev nrCur bi0 n = true →
        ∀ k, bi0 ≤ k → k < bi0 + n → checkCoarsenRow fPrev fCur niPrev nrPrev k nrCur = true from
      this cnt hok bi hb1 hb2
    intro n; induction n with
    | zero => intro _ k hk1 hk2; omega
    | succ m ih =>
      intro h k hk1 hk2; unfold checkCoarsenRange at h; split_ifs at h with hc
      by_cases hkm : k = bi0 + m; · subst hkm; exact hc
      · exact ih h k hk1 (by omega)
  have hcell : checkCoarsenCell fPrev fCur niPrev nrPrev bi br = true := by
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
  simp only [Bool.and_eq_true, nat_add_c0, nat_mul_c0] at hcell
  have hic : i = 2 * bi ∨ i = 2 * bi + 1 := by omega
  have hrc : r = 2 * br ∨ r = 2 * br + 1 := by omega
  rcases hic with rfl | rfl <;> rcases hrc with rfl | rfl
  · exact checkTagsLe2_ok _ _ 12 hcell.1.1 p hp
  · have h := hcell.1.2; rw [if_pos (Nat.blt_eq.mpr hrnr)] at h
    exact checkTagsLe2_ok _ _ 12 h p hp
  · have h := hcell.2; rw [if_pos (Nat.blt_eq.mpr hini), Bool.and_eq_true] at h
    exact checkTagsLe2_ok _ _ 12 h.1 p hp
  · have h := hcell.2; rw [if_pos (Nat.blt_eq.mpr hini), Bool.and_eq_true] at h
    have h2 := h.2; rw [if_pos (Nat.blt_eq.mpr hrnr)] at h2
    exact checkTagsLe2_ok _ _ 12 h2 p hp

private theorem c1_0_0 : checkCoarsenRange dpMin0CellWord dpMin1CellWord 720 29 15 0 60 = true := by decide +kernel
private theorem c1_0_1 : checkCoarsenRange dpMin0CellWord dpMin1CellWord 720 29 15 60 60 = true := by decide +kernel

theorem coarsen1_s0 (bi br i r p : ℕ) (h1 : 0 ≤ bi) (h2 : bi < 120) (hbr : br < 15)
    (hi0 : 2 * bi ≤ i) (hi1 : i < 2 * (bi + 1)) (hini : i < 720)
    (hr0 : 2 * br ≤ r) (hr1 : r < 2 * (br + 1)) (hrnr : r < 29) (hp : p < 12) :
    dpMin1At bi br p ≤ dpMin0At i r p := by
  by_cases hc : bi < 60
  · exact checkCoarsenRange_sound dpMin0CellWord dpMin1CellWord 720 29 15 0 60 c1_0_0 bi br i r p (by omega) hc hbr hi0 hi1 hini hr0 hr1 hrnr hp
  · exact checkCoarsenRange_sound dpMin0CellWord dpMin1CellWord 720 29 15 60 60 c1_0_1 bi br i r p (by omega) h2 hbr hi0 hi1 hini hr0 hr1 hrnr hp

end Witsenhausen.Anchor.Discharge.CenterTable
