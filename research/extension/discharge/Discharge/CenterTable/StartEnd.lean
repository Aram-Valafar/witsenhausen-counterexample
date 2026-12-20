import Discharge.CenterTable.StartEnd.E0
import Discharge.CenterTable.StartEnd.E1
import Discharge.CenterTable.StartEnd.E2
import Discharge.CenterTable.StartEnd.E3
import Discharge.CenterTable.StartEnd.E4
import Discharge.CenterTable.StartEnd.E5
import Discharge.CenterTable.StartEnd.E6
import Discharge.CenterTable.StartEnd.E7
import Discharge.CenterTable.StartEnd.E8
import Discharge.CenterTable.StartEnd.E9
import Discharge.CenterTable.StartEnd.E10
import Discharge.CenterTable.StartEnd.E11
import Discharge.CenterTable.StartEnd.E12
import Discharge.CenterTable.StartEnd.E13
import Discharge.CenterTable.StartEnd.E14
import Discharge.CenterTable.StartEnd.E15
import Discharge.CenterTable.StartEnd.S0
import Discharge.CenterTable.StartEnd.S1
import Discharge.CenterTable.StartEnd.S2
import Discharge.CenterTable.StartEnd.S3
import Discharge.CenterTable.StartEnd.S4
import Discharge.CenterTable.StartEnd.S5
import Discharge.CenterTable.StartEnd.S6
import Discharge.CenterTable.StartEnd.S7
import Discharge.CenterTable.StartEnd.S8
import Discharge.CenterTable.StartEnd.S9
import Discharge.CenterTable.StartEnd.S10
import Discharge.CenterTable.StartEnd.S11
import Discharge.CenterTable.StartEnd.S12
import Discharge.CenterTable.StartEnd.S13
import Discharge.CenterTable.StartEnd.S14
import Discharge.CenterTable.StartEnd.S15

/-! Complete unconditional proofs of `start`, `finish`, `endL`, `endR` (4 leaves -> 20/34),
plus `closedIR_valid`, `priorJR_valid`, `pair_long_valid` (100% of `D.short i j = false` in `pair`),
and `stepL_far_valid` (100% of `j - i > 368` in `stepL`). -/

open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

theorem closedIR_spec (c : Cell) (hc : c.i.val < 912) :
    limitInt ≤ closedIRAt c.i.val c.j.val ∧
    ∃ p : Tag, p.val = bestPAt c.i.val c.j.val ∧
      ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  by_cases h0 : c.i.val < 57
  · exact endL_shard_0 c (by omega) h0
  by_cases h1 : c.i.val < 114
  · exact endL_shard_1 c (by omega) h1
  by_cases h2 : c.i.val < 171
  · exact endL_shard_2 c (by omega) h2
  by_cases h3 : c.i.val < 228
  · exact endL_shard_3 c (by omega) h3
  by_cases h4 : c.i.val < 285
  · exact endL_shard_4 c (by omega) h4
  by_cases h5 : c.i.val < 342
  · exact endL_shard_5 c (by omega) h5
  by_cases h6 : c.i.val < 399
  · exact endL_shard_6 c (by omega) h6
  by_cases h7 : c.i.val < 456
  · exact endL_shard_7 c (by omega) h7
  by_cases h8 : c.i.val < 513
  · exact endL_shard_8 c (by omega) h8
  by_cases h9 : c.i.val < 570
  · exact endL_shard_9 c (by omega) h9
  by_cases h10 : c.i.val < 627
  · exact endL_shard_10 c (by omega) h10
  by_cases h11 : c.i.val < 684
  · exact endL_shard_11 c (by omega) h11
  by_cases h12 : c.i.val < 741
  · exact endL_shard_12 c (by omega) h12
  by_cases h13 : c.i.val < 798
  · exact endL_shard_13 c (by omega) h13
  by_cases h14 : c.i.val < 855
  · exact endL_shard_14 c (by omega) h14
  exact endL_shard_15 c (by omega) hc

theorem closedIR_valid (c : Cell) (hc : c.i.val < 912) :
    ∃ p : Tag, ∀ x : Corner, (closedIRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.L c p x + D.outRay c x := by
  obtain ⟨_, p, _, hp⟩ := closedIR_spec c hc
  exact ⟨p, hp⟩

theorem priorJR_valid (c : Cell) (hlo : 192 ≤ c.i.val) (hhi : c.i.val < 912) (q : Tag) (x : Corner) :
    D.L c q x + (priorJRAt c.i.val c.j.val : ℝ) / 2 ^ 43 ≤ D.inRay c x - D.p c q * D.h c x := by
  by_cases h0 : c.i.val < 237
  · exact start_shard_0 c (by omega) h0 q x
  by_cases h1 : c.i.val < 282
  · exact start_shard_1 c (by omega) h1 q x
  by_cases h2 : c.i.val < 327
  · exact start_shard_2 c (by omega) h2 q x
  by_cases h3 : c.i.val < 372
  · exact start_shard_3 c (by omega) h3 q x
  by_cases h4 : c.i.val < 417
  · exact start_shard_4 c (by omega) h4 q x
  by_cases h5 : c.i.val < 462
  · exact start_shard_5 c (by omega) h5 q x
  by_cases h6 : c.i.val < 507
  · exact start_shard_6 c (by omega) h6 q x
  by_cases h7 : c.i.val < 552
  · exact start_shard_7 c (by omega) h7 q x
  by_cases h8 : c.i.val < 597
  · exact start_shard_8 c (by omega) h8 q x
  by_cases h9 : c.i.val < 642
  · exact start_shard_9 c (by omega) h9 q x
  by_cases h10 : c.i.val < 687
  · exact start_shard_10 c (by omega) h10 q x
  by_cases h11 : c.i.val < 732
  · exact start_shard_11 c (by omega) h11 q x
  by_cases h12 : c.i.val < 777
  · exact start_shard_12 c (by omega) h12 q x
  by_cases h13 : c.i.val < 822
  · exact start_shard_13 c (by omega) h13 q x
  by_cases h14 : c.i.val < 867
  · exact start_shard_14 c (by omega) h14 q x
  exact start_shard_15 c (by omega) hhi q x

theorem start_valid : ∀ i p x, D.L i p x ≤ D.inRay i x - D.p i p * D.h i x := by
  intro i p x
  by_cases h192 : i.i.val < 192
  · exact start_lt_192 i h192 p x
  by_cases h912 : i.i.val < 912
  · have h := priorJR_valid i (by omega) h912 p x
    have hnn : (0 : ℝ) ≤ (priorJRAt i.i.val i.j.val : ℝ) / 2 ^ 43 :=
      div_nonneg (Nat.cast_nonneg _) (by norm_num)
    linarith
  exact start_ge_912 i (by omega) p x

theorem finish_valid : ∀ i p x, D.R i p x ≤ D.outRay i x - D.p i p * D.h i x :=
  finish_of_start start_valid

theorem endL_valid : ∀ i : Cell, i.left < 2.5 → ∃ p, ∀ x, 0.166923 - baseline ≤ D.L i p x + D.outRay i x := by
  intro i hi
  have hi912 : i.i.val < 912 := by
    unfold Cell.left at hi
    have : (i.i.val : ℝ) < 912 := by linarith
    exact_mod_cast this
  obtain ⟨hlim, p, _, hp⟩ := closedIR_spec i hi912
  refine ⟨p, fun x => ?_⟩
  have h1 := limitInt_ge
  have h2 : (limitInt : ℝ) / 2 ^ 43 ≤ (closedIRAt i.i.val i.j.val : ℝ) / 2 ^ 43 :=
    div_le_div_of_nonneg_right (by exact_mod_cast hlim) (by norm_num)
  exact h1.trans (h2.trans (hp x))

theorem endR_valid : ∀ i : Cell, -2.5 < i.right → ∃ p, ∀ x, 0.166923 - baseline ≤ D.R i p x + D.inRay i x :=
  endR_of_endL endL_valid

theorem pair_long_valid (i j : Cell) (hfol : i.follows j) (hi : i.i.val < 912) (hj : 752 ≤ j.i.val)
    (hsym : i.i.val + j.i.val ≤ 1663) (hsh : D.short i j = false) :
    ¬ Passes D i j :=
  pair_of_short_false closedIR_valid i j hfol hi hj hsym hsh

theorem stepL_far_valid (i j : Cell) (hfol : i.follows j) (hj192 : 192 ≤ j.i.val) (hj912 : j.i.val < 912)
    (hgt : 368 < j.i.val - i.i.val) (q : Tag) :
    ∃ p, ∀ x y, D.L j q y ≤ D.L i p x + D.link i j x y + D.Q i j p q x y - D.p j q * D.h j y :=
  stepL_of_gt_368 closedIR_valid priorJR_valid i j hfol hj192 hj912 hgt q

end Witsenhausen.Anchor.Discharge.CenterTable
