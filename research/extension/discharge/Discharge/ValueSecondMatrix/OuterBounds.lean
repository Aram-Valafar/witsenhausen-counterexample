import Discharge.ValueSecondMatrix.SiteEval

/-! Bound both polynomial arguments by testing the endpoints of the active
window. The distance to any fixed point is bounded by the larger endpoint
distance, so the tests need only one pass through each block table. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.OuterBounds

open ValueFirstMatrix.NatKernel ValueFirstMatrix.SiteEval
open ValueFirstMatrix.Data (OuterPart OuterBlock)
open ValueSecondMatrix.SiteEval (offset7)

def radius (lo hi m : ℕ) := max (natAbsDiff lo m) (natAbsDiff hi m)

def check (lo hi mr : ℕ) (blk : OuterBlock) : Bool :=
  let y := radius lo hi mr
  let m := radius blk.mLo blk.mHi mr
  let z := max (radius lo hi blk.mLo) (radius lo hi blk.mHi)
  decide ((y : ℤ) * m + SC64Z_M1 ≤ 2 * SC64Z * SC64Z ∧ mul64Up z blk.rMax ≤ 2 * SC64)

private theorem radius_le {lo hi n : ℕ} (h : lo ≤ n) (h' : n ≤ hi) (m : ℕ) :
    natAbsDiff n m ≤ radius lo hi m := by
  unfold radius natAbsDiff
  split_ifs <;> omega

private theorem radius_abs (a b : ℕ) : |(a : ℤ) - (b : ℤ)| = (natAbsDiff a b : ℤ) := by
  unfold natAbsDiff
  split_ifs with h
  · rw [abs_of_nonneg (by omega)]
    omega
  · rw [abs_of_nonpos (by omega)]
    omega

theorem check_sound {lo hi yDn yUp mr : ℕ} {blk : OuterBlock}
    (hlo : lo ≤ yDn) (hy : yDn ≤ yUp) (hhi : yUp ≤ hi)
    (h : check lo hi mr blk = true) :
    let uUp := (zivMul ((yDn : ℤ) - (mr : ℤ), (yUp : ℤ) - (mr : ℤ))
                       ((blk.mLo : ℤ) - (mr : ℤ), (blk.mHi : ℤ) - (mr : ℤ))).2
    let zMax := max (max (natAbsDiff yUp blk.mLo) (natAbsDiff yDn blk.mLo))
                    (max (natAbsDiff yUp blk.mHi) (natAbsDiff yDn blk.mHi))
    uUp ≤ 2 * SC64Z ∧ mul64Up zMax blk.rMax ≤ 2 * SC64 := by
  intro uUp zMax
  simp only [check, decide_eq_true_eq] at h
  have hprod (a b : ℕ) (ha : natAbsDiff a mr ≤ radius lo hi mr)
      (hb : natAbsDiff b mr ≤ radius blk.mLo blk.mHi mr) :
      ((a : ℤ) - mr) * ((b : ℤ) - mr) ≤
        (radius lo hi mr : ℤ) * radius blk.mLo blk.mHi mr := by
    apply le_trans (le_abs_self _)
    rw [abs_mul, radius_abs, radius_abs]
    exact mul_le_mul (Int.ofNat_le.mpr ha) (Int.ofNat_le.mpr hb)
      (Int.natCast_nonneg _) (Int.natCast_nonneg _)
  have hd := radius_le hlo (hy.trans hhi) mr
  have hu := radius_le (hlo.trans hy) hhi mr
  have hl : natAbsDiff blk.mLo mr ≤ radius blk.mLo blk.mHi mr := le_max_left _ _
  have hr : natAbsDiff blk.mHi mr ≤ radius blk.mLo blk.mHi mr := le_max_right _ _
  have hdl := hprod _ _ hd hl
  have hdr := hprod _ _ hd hr
  have hul := hprod _ _ hu hl
  have hur := hprod _ _ hu hr
  constructor
  · have hs : (0 : ℤ) < SC64Z := by decide
    unfold uUp zivMul
    dsimp only
    split_ifs <;> apply Int.ediv_le_of_le_mul hs <;> apply le_trans _ h.1 <;>
      apply add_le_add_right <;>
      first | exact hdl | exact hdr | exact hul | exact hur |
        exact max_le (max_le hdl hdr) (max_le hul hur)
  · have hz (m : ℕ) :
        max (natAbsDiff yUp m) (natAbsDiff yDn m) ≤ radius lo hi m :=
      max_le (radius_le (hlo.trans hy) hhi m) (radius_le hlo (hy.trans hhi) m)
    refine le_trans ?_ h.2
    unfold mul64Up
    simp only [Nat.shiftRight_eq_div_pow]
    exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul_right _
      (max_le_max (hz blk.mLo) (hz blk.mHi))) _)

def checkPhase (lo hi offset : ℕ) (parts : List OuterPart) (p : ℕ) : Bool :=
  (List.finRange 32).all fun i =>
    let blk := (parts.getD p ⟨0, 0, []⟩).blocks.getD i.val ⟨0, 0, 0, 0⟩
    check lo hi (mrefOfMid (((blk.mLo + blk.mHi) >>> 1) - offset) + offset) blk

set_option maxHeartbeats 5000000 in
theorem phase6 (p : Fin 4) :
    checkPhase (35 * SC64) (55 * SC64) 0 Outer6.outerParts p.val = true := by
  fin_cases p <;> decide +kernel

set_option maxHeartbeats 5000000 in
theorem phase7 (p : Fin 24) :
    checkPhase (44 * SC64) (64 * SC64) offset7 Outer7.outerParts p.val = true := by
  fin_cases p <;> decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.OuterBounds
