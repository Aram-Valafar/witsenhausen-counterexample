import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P4Z5D
import Discharge.CalFixed.P4Z5B
import Discharge.CalFixed.P4Z5N0
import Discharge.CalFixed.P4Z5N1
import Discharge.CalFixed.P4Z5P0
import Discharge.CalFixed.P4Z5P1
import Discharge.CalFixed.P4Z5P2
import Discharge.CalFixed.P4Z5P3
import Discharge.CalFixed.P4Z5P4
import Discharge.CalFixed.P4Z5P5
import Discharge.CalFixed.P4Z5P6
import Discharge.CalFixed.P4Z5P7
import Discharge.CalFixed.P4Z5P8
import Discharge.CalFixed.P4Z5P9
import Discharge.CalFixed.P4Z5P10
import Discharge.CalFixed.P4Z5P11
import Discharge.CalFixed.P4Z5P12
import Discharge.CalFixed.P4Z5P13
import Discharge.CalFixed.P4Z5P14
import Discharge.CalFixed.P4Z5P15

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P4Z5Ok

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

private def binsP : List UBinRes := [P4Z5P0.res_P0, P4Z5P0.res_P1, P4Z5P0.res_P2, P4Z5P0.res_P3, P4Z5P1.res_P4, P4Z5P1.res_P5, P4Z5P1.res_P6, P4Z5P1.res_P7, P4Z5P2.res_P8, P4Z5P2.res_P9, P4Z5P2.res_P10, P4Z5P2.res_P11, P4Z5P3.res_P12, P4Z5P3.res_P13, P4Z5P3.res_P14, P4Z5P3.res_P15, P4Z5P4.res_P16, P4Z5P4.res_P17, P4Z5P4.res_P18, P4Z5P4.res_P19, P4Z5P5.res_P20, P4Z5P5.res_P21, P4Z5P5.res_P22, P4Z5P5.res_P23, P4Z5P6.res_P24, P4Z5P6.res_P25, P4Z5P6.res_P26, P4Z5P6.res_P27, P4Z5P7.res_P28, P4Z5P7.res_P29, P4Z5P7.res_P30, P4Z5P7.res_P31, P4Z5P8.res_P32, P4Z5P8.res_P33, P4Z5P8.res_P34, P4Z5P8.res_P35, P4Z5P9.res_P36, P4Z5P9.res_P37, P4Z5P9.res_P38, P4Z5P9.res_P39, P4Z5P10.res_P40, P4Z5P10.res_P41, P4Z5P10.res_P42, P4Z5P10.res_P43, P4Z5P11.res_P44, P4Z5P11.res_P45, P4Z5P11.res_P46, P4Z5P11.res_P47, P4Z5P12.res_P48, P4Z5P12.res_P49, P4Z5P12.res_P50, P4Z5P12.res_P51, P4Z5P13.res_P52, P4Z5P13.res_P53, P4Z5P13.res_P54, P4Z5P13.res_P55, P4Z5P14.res_P56, P4Z5P14.res_P57, P4Z5P14.res_P58, P4Z5P14.res_P59, P4Z5P15.res_P60, P4Z5P15.res_P61, P4Z5P15.res_P62, P4Z5P15.res_P63]
private def binsN : List UBinRes := [P4Z5N0.res_N0, P4Z5N0.res_N1, P4Z5N0.res_N2, P4Z5N0.res_N3, P4Z5N1.res_N4, P4Z5N1.res_N5, P4Z5N1.res_N6, P4Z5N1.res_N7]
private theorem hSideP : checkSideOk false ⟨false, 6442450944⟩ ⟨false, 69269232549⟩ ⟨false, 142936511611⟩ ⟨false, 211106232532⟩ ⟨true, 69269232549⟩ ⟨true, 4398046512⟩ ⟨false, 743269860⟩ ⟨false, 8620171⟩ binsP = true := by decide +kernel
private theorem hSideN : checkSideOk true ⟨false, 51539607552⟩ ⟨false, 69269232549⟩ ⟨false, 142936511611⟩ ⟨false, 211106232532⟩ ⟨true, 69269232549⟩ ⟨true, 4398046512⟩ ⟨false, 743269860⟩ ⟨false, 8620171⟩ binsN = true := by decide +kernel

set_option maxHeartbeats 1200000 in
theorem block_ok {θ t : ℝ}
    (hlo : (⟨false, 593296474348⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 889944711522⟩ : SN).toReal)
    (ht : |t| ≤ (RateBox.fixed 4).cap) :
    let CA := (Eleven.atPhase θ).row false 4
    let CB := (Eleven.atPhase θ).row false 5
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Cal.debit (CA.m / CB.m) 0.2 CA.signal CB.signal t ≤ (RateBox.fixed 4).K ∧
    avg (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 4).lowA t) ∈
      Icc (RateBox.fixed 4).lowA (RateBox.fixed 4).highA ∧
    avg (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 4).lowB t) ∈
      Icc (RateBox.fixed 4).lowB (RateBox.fixed 4).highB ∧
    sd (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 4).lowA t) ≤ (RateBox.fixed 4).devA ∧
    sd (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 4).lowB t) ≤ (RateBox.fixed 4).devB := by
  intro CA CB
  have hrb : RateBox.fixed 4 = ⟨3 / 8, 63e-3, 0.13, 0.192, -63e-3, -4e-3, 26e-3, 28e-4⟩ := by
    unfold RateBox.fixed
    rw [show (4 : Fin 5) = Fin.last 4 from rfl, Fin.lastCases_last]
  rw [hrb] at ht ⊢
  set δ := P4Z5D.d0.toReal + P4Z5D.d1.toReal * (200 * θ)
  obtain ⟨hCA_lt, hCB_lt, hArcA, hArcB, hBA, hBB, hM_iv, hM_pos⟩ := P4Z5B.bands_ok hlo hhi
  have hlenP : binsP.length = 64 := rfl
  have hlenN : binsN.length = 8 := rfl
  refine ⟨hCA_lt, hCB_lt, ?_⟩
  refine pair_bounds_of_sides (δ := δ) (rb_box := ⟨3 / 8, 63e-3, 0.13, 0.192, -63e-3, -4e-3, 26e-3, 28e-4⟩)
    (stepP := ⟨false, 6442450944⟩) (stepN := ⟨false, 51539607552⟩)
    (K := ⟨false, 69269232549⟩) (lowA := ⟨false, 142936511611⟩) (highA := ⟨false, 211106232532⟩)
    (lowB := ⟨true, 69269232549⟩) (highB := ⟨true, 4398046512⟩)
    (devA2 := ⟨false, 743269860⟩) (devB2 := ⟨false, 8620171⟩)
    (binsP := binsP) (binsN := binsN)
    hArcA hArcB hM_pos
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S])
    (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S])
    (by rw [hlenP]; norm_num [SN.toReal, S])
    (by rw [hlenN]; norm_num [SN.toReal, S])
    (fun j hj u hu => by
      rw [hlenP] at hj hu
      interval_cases j
      · exact P4Z5P0.holds_P0 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P0.holds_P1 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P0.holds_P2 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P0.holds_P3 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P1.holds_P4 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P1.holds_P5 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P1.holds_P6 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P1.holds_P7 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P2.holds_P8 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P2.holds_P9 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P2.holds_P10 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P2.holds_P11 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P3.holds_P12 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P3.holds_P13 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P3.holds_P14 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P3.holds_P15 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P4.holds_P16 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P4.holds_P17 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P4.holds_P18 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P4.holds_P19 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P5.holds_P20 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P5.holds_P21 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P5.holds_P22 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P5.holds_P23 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P6.holds_P24 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P6.holds_P25 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P6.holds_P26 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P6.holds_P27 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P7.holds_P28 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P7.holds_P29 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P7.holds_P30 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P7.holds_P31 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P8.holds_P32 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P8.holds_P33 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P8.holds_P34 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P8.holds_P35 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P9.holds_P36 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P9.holds_P37 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P9.holds_P38 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P9.holds_P39 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P10.holds_P40 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P10.holds_P41 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P10.holds_P42 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P10.holds_P43 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P11.holds_P44 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P11.holds_P45 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P11.holds_P46 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P11.holds_P47 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P12.holds_P48 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P12.holds_P49 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P12.holds_P50 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P12.holds_P51 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P13.holds_P52 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P13.holds_P53 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P13.holds_P54 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P13.holds_P55 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P14.holds_P56 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P14.holds_P57 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P14.holds_P58 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P14.holds_P59 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P15.holds_P60 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P15.holds_P61 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P15.holds_P62 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5P15.holds_P63 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    (fun j hj u hu => by
      rw [hlenN] at hj hu
      interval_cases j
      · exact P4Z5N0.holds_N0 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5N0.holds_N1 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5N0.holds_N2 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5N0.holds_N3 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5N1.holds_N4 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5N1.holds_N5 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5N1.holds_N6 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P4Z5N1.holds_N7 hBA hBB hM_iv (by norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    hSideP hSideN ht

end Witsenhausen.Anchor.Discharge.CalFixed.P4Z5Ok
