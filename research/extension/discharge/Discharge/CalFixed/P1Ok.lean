import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P1D
import Discharge.CalFixed.P1B
import Discharge.CalFixed.P1N0
import Discharge.CalFixed.P1P0
import Discharge.CalFixed.P1P1

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P1Ok

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

private def binsP : List UBinRes := [P1P0.res_P0, P1P0.res_P1, P1P0.res_P2, P1P0.res_P3, P1P1.res_P4, P1P1.res_P5, P1P1.res_P6, P1P1.res_P7]
private def binsN : List UBinRes := [P1N0.res_N0, P1N0.res_N1, P1N0.res_N2, P1N0.res_N3]
private theorem hSideP : checkSideOk false ⟨false, 2147483648⟩ ⟨false, 27047986043⟩ ⟨false, 71468255806⟩ ⟨false, 74766790688⟩ ⟨true, 5497558138⟩ ⟨true, 3848290698⟩ ⟨false, 145410412⟩ ⟨false, 98956⟩ binsP = true := by decide +kernel
private theorem hSideN : checkSideOk true ⟨false, 4294967296⟩ ⟨false, 27047986043⟩ ⟨false, 71468255806⟩ ⟨false, 74766790688⟩ ⟨true, 5497558138⟩ ⟨true, 3848290698⟩ ⟨false, 145410412⟩ ⟨false, 98956⟩ binsN = true := by decide +kernel

theorem block_ok {θ t : ℝ}
    (hlo : (⟨true, 889944711522⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 889944711522⟩ : SN).toReal)
    (ht : |t| ≤ (RateBox.fixed 1).cap) :
    let CA := (Eleven.atPhase θ).row false 1
    let CB := (Eleven.atPhase θ).row false 2
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Cal.debit (CA.m / CB.m) 0.2 CA.signal CB.signal t ≤ (RateBox.fixed 1).K ∧
    avg (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 1).lowA t) ∈
      Icc (RateBox.fixed 1).lowA (RateBox.fixed 1).highA ∧
    avg (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 1).lowB t) ∈
      Icc (RateBox.fixed 1).lowB (RateBox.fixed 1).highB ∧
    sd (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 1).lowA t) ≤ (RateBox.fixed 1).devA ∧
    sd (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 1).lowB t) ≤ (RateBox.fixed 1).devB := by
  intro CA CB
  have hrb : RateBox.fixed 1 = ⟨1 / 64, 246e-4, 65e-3, 68e-3, -5e-3, -35e-4, 115e-4, 3e-4⟩ := by
    unfold RateBox.fixed
    rw [show (1 : Fin 5) = (1 : Fin 4).castSucc from rfl, Fin.lastCases_castSucc]
    simp [RateBox.common]; norm_num
  rw [hrb] at ht ⊢
  set δ := P1D.d0.toReal + P1D.d1.toReal * (200 * θ)
  obtain ⟨hCA_lt, hCB_lt, hArcA, hArcB, hBA, hBB, hM_iv, hM_pos⟩ := P1B.bands_ok hlo hhi
  refine ⟨hCA_lt, hCB_lt, ?_⟩
  refine pair_bounds_of_sides (δ := δ) (rb_box := ⟨1 / 64, 246e-4, 65e-3, 68e-3, -5e-3, -35e-4, 115e-4, 3e-4⟩)
    (stepP := ⟨false, 2147483648⟩) (stepN := ⟨false, 4294967296⟩)
    (K := ⟨false, 27047986043⟩) (lowA := ⟨false, 71468255806⟩) (highA := ⟨false, 74766790688⟩)
    (lowB := ⟨true, 5497558138⟩) (highB := ⟨true, 3848290698⟩)
    (devA2 := ⟨false, 145410412⟩) (devB2 := ⟨false, 98956⟩)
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
      · exact P1P0.holds_P0 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1P0.holds_P1 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1P0.holds_P2 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1P0.holds_P3 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1P1.holds_P4 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1P1.holds_P5 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1P1.holds_P6 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1P1.holds_P7 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    (fun j hj u hu => by
      simp only [binsN, List.length_cons, List.length_nil] at hj
      interval_cases j
      · exact P1N0.holds_N0 hBA hBB hM_iv (by simp only [binsN, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1N0.holds_N1 hBA hBB hM_iv (by simp only [binsN, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1N0.holds_N2 hBA hBB hM_iv (by simp only [binsN, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P1N0.holds_N3 hBA hBB hM_iv (by simp only [binsN, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    hSideP hSideN ht

end Witsenhausen.Anchor.Discharge.CalFixed.P1Ok
