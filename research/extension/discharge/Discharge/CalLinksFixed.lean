import Discharge.CalFixed.P0Ok
import Discharge.CalFixed.P1Ok
import Discharge.CalFixed.P2Z0Ok
import Discharge.CalFixed.P2Z1Ok
import Discharge.CalFixed.P3Ok
import Discharge.CalFixed.P4Z0Ok
import Discharge.CalFixed.P4Z1Ok
import Discharge.CalFixed.P4Z2Ok
import Discharge.CalFixed.P4Z3Ok
import Discharge.CalFixed.P4Z4Ok
import Discharge.CalFixed.P4Z5Ok
import Discharge.CalibrationLinks

/-! Discharges all 5 integral link leaves of `CalibrationCells.fixed.sheet`:
`debit`, `avgA`, `avgB`, `sdA`, `sdB` for all 10 pairs of `fixedBoard q`. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalLinksFixed

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

private theorem pair_all (p : Fin 5) {θ t : ℝ} (hθ : |200 * θ| ≤ 0.8094) (ht : |t| ≤ (RateBox.fixed p).cap) :
    let CA := (Eleven.atPhase θ).row false p.castSucc
    let CB := (Eleven.atPhase θ).row false p.succ
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Cal.debit (CA.m / CB.m) 0.2 CA.signal CB.signal t ≤ (RateBox.fixed p).K ∧
    avg (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed p).lowA t) ∈
      Icc (RateBox.fixed p).lowA (RateBox.fixed p).highA ∧
    avg (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed p).lowB t) ∈
      Icc (RateBox.fixed p).lowB (RateBox.fixed p).highB ∧
    sd (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed p).lowA t) ≤ (RateBox.fixed p).devA ∧
    sd (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed p).lowB t) ≤ (RateBox.fixed p).devB := by
  have h1 := abs_le.mp hθ
  fin_cases p
  · exact CalFixed.P0Ok.block_ok (by norm_num [SN.toReal, S]; linarith) (by norm_num [SN.toReal, S]; linarith) ht
  · exact CalFixed.P1Ok.block_ok (by norm_num [SN.toReal, S]; linarith) (by norm_num [SN.toReal, S]; linarith) ht
  ·
    by_cases hm0 : 200 * θ ≤ (⟨false, 0⟩ : SN).toReal
    · exact CalFixed.P2Z0Ok.block_ok (by norm_num [SN.toReal, S]; linarith) hm0 ht
    ·
      exact CalFixed.P2Z1Ok.block_ok (le_of_not_ge hm0) (by norm_num [SN.toReal, S]; linarith) ht
  · exact CalFixed.P3Ok.block_ok (by norm_num [SN.toReal, S]; linarith) (by norm_num [SN.toReal, S]; linarith) ht
  ·
    by_cases hm0 : 200 * θ ≤ (⟨true, 593296474348⟩ : SN).toReal
    · exact CalFixed.P4Z0Ok.block_ok (by norm_num [SN.toReal, S]; linarith) hm0 ht
    ·
      by_cases hm1 : 200 * θ ≤ (⟨true, 296648237174⟩ : SN).toReal
      · exact CalFixed.P4Z1Ok.block_ok (le_of_not_ge hm0) hm1 ht
      ·
        by_cases hm2 : 200 * θ ≤ (⟨false, 0⟩ : SN).toReal
        · exact CalFixed.P4Z2Ok.block_ok (le_of_not_ge hm1) hm2 ht
        ·
          by_cases hm3 : 200 * θ ≤ (⟨false, 296648237174⟩ : SN).toReal
          · exact CalFixed.P4Z3Ok.block_ok (le_of_not_ge hm2) hm3 ht
          ·
            by_cases hm4 : 200 * θ ≤ (⟨false, 593296474348⟩ : SN).toReal
            · exact CalFixed.P4Z4Ok.block_ok (le_of_not_ge hm3) hm4 ht
            ·
              exact CalFixed.P4Z5Ok.block_ok (le_of_not_ge hm4) (by norm_num [SN.toReal, S]; linarith) ht

private lemma eleven_lt_true (θ : ℝ) (i : Fin 6)
    (h : ((Eleven.atPhase (-θ)).row false i).a < ((Eleven.atPhase (-θ)).row false i).b) :
    (Eleven.atPhase θ).prev true i < (Eleven.atPhase θ).edge true i := by
  change ((Eleven.atPhase θ).row true i).a < ((Eleven.atPhase θ).row true i).b
  rw [eleven_row_true θ i]; exact h

private theorem fixed_link_fields (q : Six) (hq : fixedZone q) (j : Fin 10) :
    let J := (fixedBoard q).link j
    Cal.debit J.M J.c J.A.P.signal J.B.P.signal J.t ≤ J.rates.K ∧
    J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA ∧
    J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB ∧
    sd J.hA ≤ J.rates.devA ∧
    sd J.hB ≤ J.rates.devB := by
  set θ := midpoint q.toFirst
  have hθ_pos : |200 * θ| ≤ 0.8094 := by
    have h1 : |θ| < 4047e-6 := hq.1
    rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 200)]; linarith
  have hθ_neg : |200 * (-θ)| ≤ 0.8094 := by
    have : 200 * (-θ) = -(200 * θ) := by ring
    rw [this, abs_neg]; exact hθ_pos
  have htilt : |((fixedBoard q).link j).t| ≤ ((fixedBoard q).link j).rates.cap :=
    Calibration.fixed_ratio q hq j
  fin_cases j
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 4 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (eleven_row_true θ 4 ▸ CalLinksBands.reflected_left (Eleven.atPhase θ) 4 (eleven_lt_true θ 4 hA_lt))
      (eleven_row_true θ 5 ▸ CalLinksBands.reflected_left (Eleven.atPhase θ) 5 (eleven_lt_true θ 5 hB_lt))
      hA_lt hB_lt h5
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 3 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (eleven_row_true θ 3 ▸ CalLinksBands.reflected_left (Eleven.atPhase θ) 3 (eleven_lt_true θ 3 hA_lt))
      (eleven_row_true θ 4 ▸ CalLinksBands.reflected_left (Eleven.atPhase θ) 4 (eleven_lt_true θ 4 hB_lt))
      hA_lt hB_lt h5
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 2 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (eleven_row_true θ 2 ▸ CalLinksBands.reflected_left (Eleven.atPhase θ) 2 (eleven_lt_true θ 2 hA_lt))
      (eleven_row_true θ 3 ▸ CalLinksBands.reflected_left (Eleven.atPhase θ) 3 (eleven_lt_true θ 3 hB_lt))
      hA_lt hB_lt h5
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 1 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (eleven_row_true θ 1 ▸ CalLinksBands.reflected_left (Eleven.atPhase θ) 1 (eleven_lt_true θ 1 hA_lt))
      (eleven_row_true θ 2 ▸ CalLinksBands.reflected_left (Eleven.atPhase θ) 2 (eleven_lt_true θ 2 hB_lt))
      hA_lt hB_lt h5
  · obtain ⟨hA_lt, hB_lt, h5⟩ := pair_all 0 hθ_neg htilt
    exact link_fields_of_rev _ rfl
      (eleven_row_true θ 0 ▸ CalLinksBands.reflected_eleven_zero θ (eleven_lt_true θ 0 hA_lt))
      (eleven_row_true θ 1 ▸ CalLinksBands.reflected_left (Eleven.atPhase θ) 1 (eleven_lt_true θ 1 hB_lt))
      hA_lt hB_lt h5
  · exact link_fields_of_pos _ rfl (pair_all 0 hθ_pos htilt).2.2
  · exact link_fields_of_pos _ rfl (pair_all 1 hθ_pos htilt).2.2
  · exact link_fields_of_pos _ rfl (pair_all 2 hθ_pos htilt).2.2
  · exact link_fields_of_pos _ rfl (pair_all 3 hθ_pos htilt).2.2
  · exact link_fields_of_pos _ rfl (pair_all 4 hθ_pos htilt).2.2

theorem fixed_debit (q : Six) (hq : fixedZone q) (j : Fin 10) :
    let J := (fixedBoard q).link j
    Cal.debit J.M J.c J.A.P.signal J.B.P.signal J.t ≤ J.rates.K :=
  (fixed_link_fields q hq j).1

theorem fixed_avgA (q : Six) (hq : fixedZone q) (j : Fin 10) :
    let J := (fixedBoard q).link j
    J.sign * avg J.hA ∈ Icc J.rates.lowA J.rates.highA :=
  (fixed_link_fields q hq j).2.1

theorem fixed_avgB (q : Six) (hq : fixedZone q) (j : Fin 10) :
    let J := (fixedBoard q).link j
    J.sign * avg J.hB ∈ Icc J.rates.lowB J.rates.highB :=
  (fixed_link_fields q hq j).2.2.1

theorem fixed_sdA (q : Six) (hq : fixedZone q) (j : Fin 10) :
    let J := (fixedBoard q).link j
    sd J.hA ≤ J.rates.devA :=
  (fixed_link_fields q hq j).2.2.2.1

theorem fixed_sdB (q : Six) (hq : fixedZone q) (j : Fin 10) :
    let J := (fixedBoard q).link j
    sd J.hB ≤ J.rates.devB :=
  (fixed_link_fields q hq j).2.2.2.2

end Witsenhausen.Anchor.Discharge.CalLinksFixed
