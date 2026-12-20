import Discharge.ValueSecondMatrix.SiteEval

/-! Extract the range and denominator conditions checked at every site. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Safety

open SiteEval Data ValueSecondGrid ValueFirstMatrix.NatKernel
open ValueFirstMatrix.Data (OuterPart)
open ValueFirstMatrix.SiteEval
    (P014_UP P015_UP P050_UP NINE64 DEN2000 zivAbsUp)

theorem exp_bound {bk shift z : ℕ} (h : safeExp bk shift z = true)
    {u : ℕ} (hu : z ≤ u) :
    bk * SC64 - (1000 * mul64Dn u u + shift * SC64) ≤ 20 * DEN2000 := by
  have hm : mul64Dn z z ≤ mul64Dn u u := by
    unfold mul64Dn
    simp only [Nat.shiftRight_eq_div_pow]
    exact Nat.div_le_div_right (Nat.mul_le_mul hu hu)
  simp only [safeExp, decide_eq_true_eq] at h
  omega

theorem phase_positive {yd yu bk pSum shift most keep floor ceil : ℕ}
    {parts : List OuterPart} (h : safeOuter yd yu bk pSum shift most keep floor ceil parts = true)
    {op : OuterPart} (hop : op ∈ parts) :
    0 < phaseMass yd yu bk pSum shift most keep (yu ≤ floor - NINE64) op := by
  simp only [safeOuter, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
  rcases h.2 with hpos | hpos
  · unfold phaseMass
    split
    · exact hpos
    · exact hpos.trans_le (Nat.le_add_right _ _)
  · exact of_decide_eq_true (List.all_eq_true.mp hpos op hop)

theorem outer_bound {yd yu bk pSum shift most keep floor ceil : ℕ}
    {parts : List OuterPart} (h : safeOuter yd yu bk pSum shift most keep floor ceil parts = true)
    {u : ℕ} (hlo : yd - ceil ≤ u) (hhi : floor - yu ≤ u) :
    bk * SC64 - (1000 * mul64Dn u u + shift * SC64) ≤ 20 * DEN2000 := by
  simp only [safeOuter, Bool.and_eq_true] at h
  exact exp_bound h.1 (max_le hlo hhi)

theorem site {k : ℕ} (h : safeSite k = true) :
  let yDn := (k * SC64) / 608
  let yUp := (k * SC64 + 607) / 608
  let g48 := (evalG192 k) >>> 144
  let gDn := if k ≤ 38912 then (g48 - 1) <<< 16 else 0
  let gUp := if k ≤ 38912 then (g48 + 2) <<< 16 else 60 * SC64
  let bk := computeBk yDn yUp
  let pSum := (evalBand0 yDn yUp gDn gUp bk).1 +
    (evalBandPos 1 yDn yUp gDn gUp bk).1 + (evalBandPos 2 yDn yUp gDn gUp bk).1 +
    (evalBandPos 3 yDn yUp gDn gUp bk).1 + (evalBandPos 4 yDn yUp gDn gUp bk).1 +
    (evalBandPos 5 yDn yUp gDn gUp bk).1
  let lower6 := lower yDn yUp bk Outer6.OUTER_ALL_LO_DN Outer6.OUTER_ALL_HI_UP
    Outer6.LEAST_KEEP_SC_DN 34500
  let lower7 := lower yDn yUp bk Outer7.OUTER_ALL_LO_DN Outer7.OUTER_ALL_HI_UP
    Outer7.LEAST_KEEP_SC_DN 51500
  safeExp bk 0 yDn = true ∧
  (∀ i : Fin 6, safeBand yDn yUp bk i.val = true) ∧
  (∀ i : Fin 7, safeCut yDn yUp bk
    (cutBoxes.getD i.val ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩) = true) ∧
  0 < pSum + lower6 + lower7 ∧
  safeOuter yDn yUp bk (pSum + lower7) 34500 Outer6.MOST_T_SC_UP Outer6.KEEP_DN
    (44 * SC64) (46 * SC64) Outer6.outerParts = true ∧
  safeOuter yDn yUp bk (pSum + lower6) 51500 Outer7.MOST_T_SC_UP Outer7.KEEP_DN
    (53 * SC64) (55 * SC64) Outer7.outerParts = true := by
  intro yd yu g48 gd gu bk pSum lower6 lower7
  simp only [safeSite, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨⟨he, hb⟩, hc⟩, hd⟩, h6⟩, h7⟩ := h
  refine ⟨he, fun i => List.all_eq_true.mp hb _ (List.mem_range.mpr i.isLt), ?_, hd, h6, h7⟩
  intro i
  apply List.all_eq_true.mp hc
  have hi : i.val < cutBoxes.length := i.isLt
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi]
  exact List.getElem_mem hi

theorem band {yd yu bk i : ℕ} (h : safeBand yd yu bk i = true) :
    let z := max (yd - c0Up i) (c0Dn i - yu)
    let t := zivAbsUp ((yd : ℤ) - (c0Up i : ℤ), (yu : ℤ) - (c0Dn i : ℤ))
    bk * SC64 - (1000 * mul64Dn (z - P050_UP) (z - P050_UP) + 0 * SC64) ≤
        20 * DEN2000 ∧
    bk * SC64 - (1000 * mul64Dn (yd + c0Dn i - P015_UP) (yd + c0Dn i - P015_UP) +
        sBand i * SC64) ≤ 20 * DEN2000 ∧
    bk * SC64 + 2000 * mul64Up (t + P014_UP) (radUp i) -
        (1000 * mul64Dn z z + sBand i * SC64) ≤ 20 * DEN2000 := by
  simp only [safeBand, safeExp, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Safety
