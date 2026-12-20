import Discharge.CalLinksFinalP0
import Discharge.CalLinksFinalP1
import Discharge.CalLinksFinalP2Z0
import Discharge.CalLinksFinalP2Z1
import Discharge.CalLinksFinalP3
import Discharge.CalLinksFinalP4Z0P2
import Discharge.CalLinksFinalP4Z1P2
import Discharge.CalLinksFinalP4Z2P2
import Discharge.CalibrationLinks

/-! Discharges all 5 integral link leaves of `CalibrationCells.final.sheet`:
`debit`, `avgA`, `avgB`, `sdA`, `sdB` for all 10 pairs of `movingBoard q`. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalLinksFinal

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands

private theorem pair_all (p : Fin 5) {θ t : ℝ} (hθ : |200 * θ| ≤ 0.033635) (ht : |t| ≤ (RateBox.moving p).cap) :
    let CA := (finalFrame θ).row false p.castSucc
    let CB := (finalFrame θ).row false p.succ
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Cal.debit (CA.m / CB.m) 0.2 CA.signal CB.signal t ≤ (RateBox.moving p).K ∧
    avg (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.moving p).lowA t) ∈
      Icc (RateBox.moving p).lowA (RateBox.moving p).highA ∧
    avg (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.moving p).lowB t) ∈
      Icc (RateBox.moving p).lowB (RateBox.moving p).highB ∧
    sd (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.moving p).lowA t) ≤ (RateBox.moving p).devA ∧
    sd (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.moving p).lowB t) ≤ (RateBox.moving p).devB := by
  have h1 := abs_le.mp hθ
  fin_cases p
  · exact CalLinksFinalP0.block_ok (CalLinksFinalP0.zIv_has_of (by norm_num [SN.toReal, S]; linarith) (by norm_num [SN.toReal, S]; linarith)) ht
  · exact CalLinksFinalP1.block_ok (CalLinksFinalP1.zIv_has_of (by norm_num [SN.toReal, S]; linarith) (by norm_num [SN.toReal, S]; linarith)) ht
  · by_cases hm : 200 * θ ≤ (⟨false,0⟩ : SN).toReal
    · exact CalLinksFinalP2Z0.block_ok (CalLinksFinalP2Z0.zIv_has_of (by norm_num [SN.toReal, S]; linarith) hm) ht
    · exact CalLinksFinalP2Z1.block_ok (CalLinksFinalP2Z1.zIv_has_of (by linarith) (by norm_num [SN.toReal, S]; linarith)) ht
  · exact CalLinksFinalP3.block_ok (CalLinksFinalP3.zIv_has_of (by norm_num [SN.toReal, S]; linarith) (by norm_num [SN.toReal, S]; linarith)) ht
  · by_cases hm1 : 200 * θ ≤ (⟨true,12327357867⟩ : SN).toReal
    · exact CalLinksFinalP4Z0P2.block_ok (CalLinksFinalP4Z0B.zIv_has_of (by norm_num [SN.toReal, S]; linarith) hm1) ht
    · by_cases hm2 : 200 * θ ≤ (⟨false,12327357867⟩ : SN).toReal
      · exact CalLinksFinalP4Z1P2.block_ok (CalLinksFinalP4Z1B.zIv_has_of (by linarith) hm2) ht
      · exact CalLinksFinalP4Z2P2.block_ok (CalLinksFinalP4Z2B.zIv_has_of (by linarith) (by norm_num [SN.toReal, S]; linarith)) ht

private lemma final_lt_true (θ : ℝ) (i : Fin 6)
    (h : ((finalFrame (-θ)).row false i).a < ((finalFrame (-θ)).row false i).b) :
    (finalFrame θ).prev true i < (finalFrame θ).edge true i := by
  change ((finalFrame θ).row true i).a < ((finalFrame θ).row true i).b
  rw [final_row_true θ i]; exact h

private theorem final_link_fields (q : Six) (hq : finalZone q) (j : Fin 10) :
    let J := (movingBoard q).link j
    Cal.debit J.M J.c J.A.P.signal J.B.P.signal J.t ≤ J.rates.K ∧
    J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA ∧
    J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB ∧
    sd J.hA ≤ J.rates.devA ∧
    sd J.hB ≤ J.rates.devB := by
  set θ := midpoint q.toFirst
  have hθ_pos : |200 * θ| ≤ 0.033635 := by
    have h1 : |θ| < 0.000168175 := hq.1
    rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 200)]; linarith
  have hθ_neg : |200 * (-θ)| ≤ 0.033635 := by
    have : 200 * (-θ) = -(200 * θ) := by ring
    rw [this, abs_neg]; exact hθ_pos
  have htilt : |((movingBoard q).link j).t| ≤ ((movingBoard q).link j).rates.cap :=
    Calibration.moving_ratio q hq j
  fin_cases j
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 4 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (final_row_true θ 4 ▸ CalLinksBands.reflected_left (finalFrame θ) 4 (final_lt_true θ 4 hA_lt))
      (final_row_true θ 5 ▸ CalLinksBands.reflected_left (finalFrame θ) 5 (final_lt_true θ 5 hB_lt))
      hA_lt hB_lt h5
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 3 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (final_row_true θ 3 ▸ CalLinksBands.reflected_left (finalFrame θ) 3 (final_lt_true θ 3 hA_lt))
      (final_row_true θ 4 ▸ CalLinksBands.reflected_left (finalFrame θ) 4 (final_lt_true θ 4 hB_lt))
      hA_lt hB_lt h5
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 2 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (final_row_true θ 2 ▸ CalLinksBands.reflected_left (finalFrame θ) 2 (final_lt_true θ 2 hA_lt))
      (final_row_true θ 3 ▸ CalLinksBands.reflected_left (finalFrame θ) 3 (final_lt_true θ 3 hB_lt))
      hA_lt hB_lt h5
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 1 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (final_row_true θ 1 ▸ CalLinksBands.reflected_left (finalFrame θ) 1 (final_lt_true θ 1 hA_lt))
      (final_row_true θ 2 ▸ CalLinksBands.reflected_left (finalFrame θ) 2 (final_lt_true θ 2 hB_lt))
      hA_lt hB_lt h5
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 0 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (final_row_true θ 0 ▸ CalLinksBands.reflected_final_zero θ (final_lt_true θ 0 hA_lt))
      (final_row_true θ 1 ▸ CalLinksBands.reflected_left (finalFrame θ) 1 (final_lt_true θ 1 hB_lt))
      hA_lt hB_lt h5
  · exact link_fields_of_pos _ rfl (pair_all 0 hθ_pos htilt).2.2
  · exact link_fields_of_pos _ rfl (pair_all 1 hθ_pos htilt).2.2
  · exact link_fields_of_pos _ rfl (pair_all 2 hθ_pos htilt).2.2
  · exact link_fields_of_pos _ rfl (pair_all 3 hθ_pos htilt).2.2
  · exact link_fields_of_pos _ rfl (pair_all 4 hθ_pos htilt).2.2

theorem final_debit (q : Six) (hq : finalZone q) (j : Fin 10) :
    let J := (movingBoard q).link j
    Cal.debit J.M J.c J.A.P.signal J.B.P.signal J.t ≤ J.rates.K :=
  (final_link_fields q hq j).1

theorem final_avgA (q : Six) (hq : finalZone q) (j : Fin 10) :
    let J := (movingBoard q).link j
    J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA :=
  (final_link_fields q hq j).2.1

theorem final_avgB (q : Six) (hq : finalZone q) (j : Fin 10) :
    let J := (movingBoard q).link j
    J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB :=
  (final_link_fields q hq j).2.2.1

theorem final_sdA (q : Six) (hq : finalZone q) (j : Fin 10) :
    let J := (movingBoard q).link j
    sd J.hA ≤ J.rates.devA :=
  (final_link_fields q hq j).2.2.2.1

theorem final_sdB (q : Six) (hq : finalZone q) (j : Fin 10) :
    let J := (movingBoard q).link j
    sd J.hB ≤ J.rates.devB :=
  (final_link_fields q hq j).2.2.2.2

end Witsenhausen.Anchor.Discharge.CalLinksFinal
