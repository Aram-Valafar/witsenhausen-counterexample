import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P3D
import Discharge.CalFixed.P3B
import Discharge.CalFixed.P3N0
import Discharge.CalFixed.P3P0
import Discharge.CalFixed.P3P1

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P3Ok

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

private def binsP : List UBinRes := [P3P0.res_P0, P3P0.res_P1, P3P0.res_P2, P3P0.res_P3, P3P1.res_P4, P3P1.res_P5, P3P1.res_P6, P3P1.res_P7]
private def binsN : List UBinRes := [P3N0.res_N0, P3N0.res_N1, P3N0.res_N2, P3N0.res_N3]
private theorem hSideP : checkSideOk false ⟨false, 8589934592⟩ ⟨false, 54425825574⟩ ⟨false, 126443837195⟩ ⟨false, 160528697655⟩ ⟨true, 40681930227⟩ ⟨true, 7696581395⟩ ⟨false, 556627761⟩ ⟨false, 3969236⟩ binsP = true := by decide +kernel
private theorem hSideN : checkSideOk true ⟨false, 17179869184⟩ ⟨false, 54425825574⟩ ⟨false, 126443837195⟩ ⟨false, 160528697655⟩ ⟨true, 40681930227⟩ ⟨true, 7696581395⟩ ⟨false, 556627761⟩ ⟨false, 3969236⟩ binsN = true := by decide +kernel

theorem block_ok {θ t : ℝ}
    (hlo : (⟨true, 889944711522⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 889944711522⟩ : SN).toReal)
    (ht : |t| ≤ (RateBox.fixed 3).cap) :
    let CA := (Eleven.atPhase θ).row false 3
    let CB := (Eleven.atPhase θ).row false 4
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Cal.debit (CA.m / CB.m) 0.2 CA.signal CB.signal t ≤ (RateBox.fixed 3).K ∧
    avg (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 3).lowA t) ∈
      Icc (RateBox.fixed 3).lowA (RateBox.fixed 3).highA ∧
    avg (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 3).lowB t) ∈
      Icc (RateBox.fixed 3).lowB (RateBox.fixed 3).highB ∧
    sd (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 3).lowA t) ≤ (RateBox.fixed 3).devA ∧
    sd (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 3).lowB t) ≤ (RateBox.fixed 3).devB := by
  intro CA CB
  have hrb : RateBox.fixed 3 = ⟨1 / 16, 495e-4, 0.115, 0.146, -37e-3, -7e-3, 225e-4, 19e-4⟩ := by
    unfold RateBox.fixed
    rw [show (3 : Fin 5) = (3 : Fin 4).castSucc from rfl, Fin.lastCases_castSucc]
    simp [RateBox.common]; norm_num
  rw [hrb] at ht ⊢
  set δ := P3D.d0.toReal + P3D.d1.toReal * (200 * θ)
  obtain ⟨hCA_lt, hCB_lt, hArcA, hArcB, hBA, hBB, hM_iv, hM_pos⟩ := P3B.bands_ok hlo hhi
  refine ⟨hCA_lt, hCB_lt, ?_⟩
  refine pair_bounds_of_sides (δ := δ) (rb_box := ⟨1 / 16, 495e-4, 0.115, 0.146, -37e-3, -7e-3, 225e-4, 19e-4⟩)
    (stepP := ⟨false, 8589934592⟩) (stepN := ⟨false, 17179869184⟩)
    (K := ⟨false, 54425825574⟩) (lowA := ⟨false, 126443837195⟩) (highA := ⟨false, 160528697655⟩)
    (lowB := ⟨true, 40681930227⟩) (highB := ⟨true, 7696581395⟩)
    (devA2 := ⟨false, 556627761⟩) (devB2 := ⟨false, 3969236⟩)
    (binsP := binsP) (binsN := binsN)
    hArcA hArcB hM_pos
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S])
    (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S])
    (by simp only [binsP, List.length_cons, List.length_nil]; norm_num [SN.toReal, S])
    (by simp only [binsN, List.length_cons, List.length_nil]; norm_num [SN.toReal, S])
    (fun j hj u hu => by
      simp only [binsP, List.length_cons, List.length_nil] at hj
      interval_cases j
      · exact P3P0.holds_P0 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3P0.holds_P1 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3P0.holds_P2 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3P0.holds_P3 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3P1.holds_P4 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3P1.holds_P5 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3P1.holds_P6 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3P1.holds_P7 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    (fun j hj u hu => by
      simp only [binsN, List.length_cons, List.length_nil] at hj
      interval_cases j
      · exact P3N0.holds_N0 hBA hBB hM_iv (by simp only [binsN, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3N0.holds_N1 hBA hBB hM_iv (by simp only [binsN, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3N0.holds_N2 hBA hBB hM_iv (by simp only [binsN, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P3N0.holds_N3 hBA hBB hM_iv (by simp only [binsN, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    hSideP hSideN ht

end Witsenhausen.Anchor.Discharge.CalFixed.P3Ok
