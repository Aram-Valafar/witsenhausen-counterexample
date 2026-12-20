import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P2Z1D
import Discharge.CalFixed.P2Z1B
import Discharge.CalFixed.P2Z1N0
import Discharge.CalFixed.P2Z1N1
import Discharge.CalFixed.P2Z1N2
import Discharge.CalFixed.P2Z1N3
import Discharge.CalFixed.P2Z1P0
import Discharge.CalFixed.P2Z1P1
import Discharge.CalFixed.P2Z1P2
import Discharge.CalFixed.P2Z1P3
import Discharge.CalFixed.P2Z1P4
import Discharge.CalFixed.P2Z1P5
import Discharge.CalFixed.P2Z1P6
import Discharge.CalFixed.P2Z1P7

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P2Z1Ok

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

private def binsP : List UBinRes := [P2Z1P0.res_P0, P2Z1P0.res_P1, P2Z1P0.res_P2, P2Z1P0.res_P3, P2Z1P1.res_P4, P2Z1P1.res_P5, P2Z1P1.res_P6, P2Z1P1.res_P7, P2Z1P2.res_P8, P2Z1P2.res_P9, P2Z1P2.res_P10, P2Z1P2.res_P11, P2Z1P3.res_P12, P2Z1P3.res_P13, P2Z1P3.res_P14, P2Z1P3.res_P15, P2Z1P4.res_P16, P2Z1P4.res_P17, P2Z1P4.res_P18, P2Z1P4.res_P19, P2Z1P5.res_P20, P2Z1P5.res_P21, P2Z1P5.res_P22, P2Z1P5.res_P23, P2Z1P6.res_P24, P2Z1P6.res_P25, P2Z1P6.res_P26, P2Z1P6.res_P27, P2Z1P7.res_P28, P2Z1P7.res_P29, P2Z1P7.res_P30, P2Z1P7.res_P31]
private def binsN : List UBinRes := [P2Z1N0.res_N0, P2Z1N0.res_N1, P2Z1N0.res_N2, P2Z1N0.res_N3, P2Z1N1.res_N4, P2Z1N1.res_N5, P2Z1N1.res_N6, P2Z1N1.res_N7, P2Z1N2.res_N8, P2Z1N2.res_N9, P2Z1N2.res_N10, P2Z1N2.res_N11, P2Z1N3.res_N12, P2Z1N3.res_N13, P2Z1N3.res_N14, P2Z1N3.res_N15]
private theorem hSideP : checkSideOk false ⟨false, 2147483648⟩ ⟨false, 38153053483⟩ ⟨false, 104453604639⟩ ⟨false, 111050674405⟩ ⟨true, 14953358137⟩ ⟨true, 9895604650⟩ ⟨false, 317758860⟩ ⟨false, 794397⟩ binsP = true := by decide +kernel
private theorem hSideN : checkSideOk true ⟨false, 4294967296⟩ ⟨false, 38153053483⟩ ⟨false, 104453604639⟩ ⟨false, 111050674405⟩ ⟨true, 14953358137⟩ ⟨true, 9895604650⟩ ⟨false, 317758860⟩ ⟨false, 794397⟩ binsN = true := by decide +kernel

set_option maxHeartbeats 1200000 in
theorem block_ok {θ t : ℝ}
    (hlo : (⟨false, 0⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 889944711522⟩ : SN).toReal)
    (ht : |t| ≤ (RateBox.fixed 2).cap) :
    let CA := (Eleven.atPhase θ).row false 2
    let CB := (Eleven.atPhase θ).row false 3
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Cal.debit (CA.m / CB.m) 0.2 CA.signal CB.signal t ≤ (RateBox.fixed 2).K ∧
    avg (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 2).lowA t) ∈
      Icc (RateBox.fixed 2).lowA (RateBox.fixed 2).highA ∧
    avg (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 2).lowB t) ∈
      Icc (RateBox.fixed 2).lowB (RateBox.fixed 2).highB ∧
    sd (HA (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 2).lowA t) ≤ (RateBox.fixed 2).devA ∧
    sd (HB (CA.m / CB.m) 0.2 CA.signal CB.signal (RateBox.fixed 2).lowB t) ≤ (RateBox.fixed 2).devB := by
  intro CA CB
  have hlenP : binsP.length = 32 := rfl
  have hlenN : binsN.length = 16 := rfl
  have hrb : RateBox.fixed 2 = ⟨1 / 16, 347e-4, 95e-3, 0.101, -136e-4, -9e-3, 17e-3, 85e-5⟩ := by
    unfold RateBox.fixed
    rw [show (2 : Fin 5) = (2 : Fin 4).castSucc from rfl, Fin.lastCases_castSucc]
    simp [RateBox.common]
  rw [hrb] at ht ⊢
  set δ := P2Z1D.d0.toReal + P2Z1D.d1.toReal * (200 * θ)
  obtain ⟨hCA_lt, hCB_lt, hArcA, hArcB, hBA, hBB, hM_iv, hM_pos⟩ := P2Z1B.bands_ok hlo hhi
  refine ⟨hCA_lt, hCB_lt, ?_⟩
  refine pair_bounds_of_sides (δ := δ) (rb_box := ⟨1 / 16, 347e-4, 95e-3, 0.101, -136e-4, -9e-3, 17e-3, 85e-5⟩)
    (stepP := ⟨false, 2147483648⟩) (stepN := ⟨false, 4294967296⟩)
    (K := ⟨false, 38153053483⟩) (lowA := ⟨false, 104453604639⟩) (highA := ⟨false, 111050674405⟩)
    (lowB := ⟨true, 14953358137⟩) (highB := ⟨true, 9895604650⟩)
    (devA2 := ⟨false, 317758860⟩) (devB2 := ⟨false, 794397⟩)
    (binsP := binsP) (binsN := binsN)
    hArcA hArcB hM_pos
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S])
    (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S]) (by norm_num [SN.toReal, S])
    (by rw [hlenP]; norm_num [SN.toReal, S])
    (by rw [hlenN]; norm_num [SN.toReal, S])
    (fun j hj u hu => by
      rw [hlenP] at hj
      interval_cases j
      · exact P2Z1P0.holds_P0 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P0.holds_P1 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P0.holds_P2 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P0.holds_P3 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P1.holds_P4 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P1.holds_P5 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P1.holds_P6 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P1.holds_P7 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P2.holds_P8 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P2.holds_P9 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P2.holds_P10 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P2.holds_P11 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P3.holds_P12 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P3.holds_P13 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P3.holds_P14 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P3.holds_P15 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P4.holds_P16 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P4.holds_P17 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P4.holds_P18 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P4.holds_P19 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P5.holds_P20 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P5.holds_P21 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P5.holds_P22 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P5.holds_P23 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P6.holds_P24 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P6.holds_P25 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P6.holds_P26 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P6.holds_P27 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P7.holds_P28 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P7.holds_P29 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P7.holds_P30 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1P7.holds_P31 hBA hBB hM_iv (by rw [hlenP] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    (fun j hj u hu => by
      rw [hlenN] at hj
      interval_cases j
      · exact P2Z1N0.holds_N0 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N0.holds_N1 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N0.holds_N2 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N0.holds_N3 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N1.holds_N4 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N1.holds_N5 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N1.holds_N6 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N1.holds_N7 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N2.holds_N8 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N2.holds_N9 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N2.holds_N10 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N2.holds_N11 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N3.holds_N12 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N3.holds_N13 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N3.holds_N14 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
      · exact P2Z1N3.holds_N15 hBA hBB hM_iv (by rw [hlenN] at hu; norm_num [SN.toReal, S] at hu ⊢; rw [abs_le]; constructor <;> linarith)
    )
    hSideP hSideN ht

end Witsenhausen.Anchor.Discharge.CalFixed.P2Z1Ok
