import Discharge.ValueSecondMatrix.CutBounds
import Discharge.ValueSecondMatrix.Columns
import Discharge.ValueSecondMatrix.Bracket
import Discharge.ValueSecondMatrix.Safety

/-! Apply the common two-interval bound to every cut on the large grid. -/

open Set
open scoped Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Cuts

open Frozen ValueSecondWitness ValueFirstMatrix.NatKernel
open Bracket Columns Data SiteEval ValueSecondGrid
open private root_pos sqrt_price from Discharge.ValueSecondWitness

private def endpoints (c : CutBox) : ValueFirstMatrix.Data.CutBox :=
  ⟨c.al, c.ah, c.amD, c.amU, c.ar, c.bl, c.bh, c.bmD, c.bmU, c.br, c.rinvSc, c.sCut⟩

private def box (i : Fin 7) : CutBox :=
  cutBoxes.getD i.val ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩

private theorem range_valid (i : Fin 7) : CutBounds.Range (endpoints (box i)) := by
  fin_cases i <;> unfold CutBounds.Range <;> decide +kernel

theorem sweep (ok : ValueSecondGrid.Verified) {X : Layout 7} (hX : wider.accepts X)
    (i : Fin 7) (j : Fin (72 * 608)) (hsafe : safeSite (j.val + 1) = true) :
    let k := j.val + 1
    let yd := (k * SC64) / 608
    let yu := (k * SC64 + 607) / 608
    let g48 := (evalG192 k) >>> 144
    let gd := if k ≤ 38912 then (g48 - 1) <<< 16 else 0
    let gu := if k ≤ 38912 then (g48 + 2) <<< 16 else 60 * SC64
    let bk := computeBk yd yu
    ∀ {d : ℝ} {inv : ℕ}, unscale bk / d ≤ val64 inv ^ 2 →
      Sweep large t 608 X j i d (evalCut yd yu gd gu bk inv
        (cutBoxes.getD i.val ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩)) := by
  intro k yd yu g48 gd gu bk d inv hi
  let c := endpoints (box i)
  let v := CutBounds.value yd yu gd gu bk c
  have he : CutBounds.Safe bk c.sCut (CutBounds.distance yd yu c) :=
    Safety.exp_bound ((Safety.site hsafe).2.2.1 i) le_rfl
  have hs := Certificates.cutBoxes_spec hX i
  have hbr := site_y_g_bracket ok j
  have hr := root_pos i
  refine ⟨root i * (Real.exp (-((bk : ℝ) / 2000)) * val64 v),
    mul_nonneg hr.le (mul_nonneg (Real.exp_pos _).le (val64_nonneg _)), ?_, ?_⟩
  · intro x hx
    have h : |large.swap j i x| / root i ≤
        Real.exp (-((bk : ℝ) / 2000)) * val64 v :=
      CutBounds.bound hbr.2.1 hbr.2.2.1 hbr.2.2.2.1 hbr.2.2.2.2
        (large_g_bounds ok j).2 (range_valid i) hs.2 he (hs.1 x hx)
    rw [mul_comm (root i)]
    exact (div_le_iff₀ hr).mp h
  · rw [sqrt_price i]
    change Real.sqrt (1 / 608 / d) * _ ≤
      ((ValueFirstMatrix.SiteEval.evalCut yd yu gd gu bk inv c : ℕ) : ℝ) /
        (Real.sqrt 608 * (2 : ℝ)^48)
    rw [CutBounds.eval_eq]
    exact CutBounds.normalized (bk := bk) (by norm_num) hr hi

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Cuts
