import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P0D
import Discharge.CalFixed.P0B
import Discharge.CalFixed.P0N0
import Discharge.CalFixed.P0P0

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P0Ok

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

private def binsP : List UBinRes := [P0P0.res_P0]
private def binsN : List UBinRes := [P0N0.res_N0]
private theorem hSideP : checkSideOk false ⟨false, 4294967296⟩ ⟨false, 16492674416⟩ ⟨false, 41231686042⟩ ⟨false, 43430709297⟩ ⟨true, 1099511627⟩ ⟨true, 549755814⟩ ⟨false, 39582418⟩ ⟨false, 98956⟩ binsP = true := by decide +kernel
private theorem hSideN : checkSideOk true ⟨false, 4294967296⟩ ⟨false, 16492674416⟩ ⟨false, 41231686042⟩ ⟨false, 43430709297⟩ ⟨true, 1099511627⟩ ⟨true, 549755814⟩ ⟨false, 39582418⟩ ⟨false, 98956⟩ binsN = true := by decide +kernel

theorem block_ok {θ t : ℝ}
    (hlo : (⟨true, 889944711522⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 889944711522⟩ : SN).toReal)
    (ht : |t| ≤ (RateBox.fixed 0).cap) :
    let CA := (Eleven.atPhase θ).row false 0
    let CB := (Eleven.atPhase θ).row false 1
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Cal.debit (CA.m / CB.m) 0.2 CA.signal CB.signal t ≤ (RateBox.fixed 0).K ∧
    avg (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 0).lowA t) ∈
      Icc (RateBox.fixed 0).lowA (RateBox.fixed 0).highA ∧
    avg (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 0).lowB t) ∈
      Icc (RateBox.fixed 0).lowB (RateBox.fixed 0).highB ∧
    sd (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 0).lowA t) ≤ (RateBox.fixed 0).devA ∧
    sd (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 0).lowB t) ≤ (RateBox.fixed 0).devB := by
  intro CA CB
  have hrb : RateBox.fixed 0 = ⟨1 / 256, 15e-3, 375e-4, 395e-4, -1e-3, -5e-4, 6e-3, 3e-4⟩ := by
    unfold RateBox.fixed
    rw [show (0 : Fin 5) = (0 : Fin 4).castSucc from rfl, Fin.lastCases_castSucc]
    simp [RateBox.common]; norm_num
  rw [hrb] at ht ⊢
  set δ := P0D.d0.toReal + P0D.d1.toReal * (200 * θ)
  obtain ⟨hCA_lt, hCB_lt, hArcA, hArcB, hBA, hBB, hM_iv, hM_pos⟩ := P0B.bands_ok hlo hhi
  refine ⟨hCA_lt, hCB_lt, ?_⟩
  refine pair_bounds_of_sides (δ := δ) (rb_box := ⟨1 / 256, 15e-3, 375e-4, 395e-4, -1e-3, -5e-4, 6e-3, 3e-4⟩)
    (stepP := ⟨false, 4294967296⟩) (stepN := ⟨false, 4294967296⟩)
    (K := ⟨false, 16492674416⟩) (lowA := ⟨false, 41231686042⟩) (highA := ⟨false, 43430709297⟩)
    (lowB := ⟨true, 1099511627⟩) (highB := ⟨true, 549755814⟩)
    (devA2 := ⟨false, 39582418⟩) (devB2 := ⟨false, 98956⟩)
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
      · exact P0P0.holds_P0 hBA hBB hM_iv (by simp only [binsP, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    (fun j hj u hu => by
      simp only [binsN, List.length_cons, List.length_nil] at hj
      interval_cases j
      · exact P0N0.holds_N0 hBA hBB hM_iv (by simp only [binsN, List.length_cons, List.length_nil] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    hSideP hSideN ht

end Witsenhausen.Anchor.Discharge.CalFixed.P0Ok
