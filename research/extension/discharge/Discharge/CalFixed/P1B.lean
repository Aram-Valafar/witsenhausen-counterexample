import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P1D
import Discharge.CalFixed.P1B0
import Discharge.CalFixed.P1B1

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P1B

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

theorem bands_ok {θ : ℝ}
    (hlo : (⟨true, 889944711522⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 889944711522⟩ : SN).toReal) :
    let CA := (Eleven.atPhase θ).row false 1
    let CB := (Eleven.atPhase θ).row false 2
    let δ := P1D.d0.toReal + P1D.d1.toReal * (200 * θ)
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Arc CA.signal (P1D.BA.c0.toReal - (P1D.BA.R : ℝ) / S + δ) (P1D.BA.c0.toReal + (P1D.BA.R : ℝ) / S + δ) ∧
    Arc CB.signal (P1D.BB.c0.toReal - (P1D.BB.R : ℝ) / S + δ) (P1D.BB.c0.toReal + (P1D.BB.R : ℝ) / S + δ) ∧
    P1D.BA.Has (shift CA.signal (-δ)) ∧ P1D.BB.Has (shift CB.signal (-δ)) ∧
    P1D.M_iv.Has (CA.m / CB.m) ∧ 0 < CA.m / CB.m := by
  by_cases h0 : 200 * θ ≤ (⟨true, 593296474348⟩ : SN).toReal
  · exact P1B0.sub_0_ok hlo h0
  ·
    by_cases h1 : 200 * θ ≤ (⟨true, 296648237174⟩ : SN).toReal
    · exact P1B0.sub_1_ok (le_of_not_ge h0) h1
    ·
      by_cases h2 : 200 * θ ≤ (⟨false, 0⟩ : SN).toReal
      · exact P1B0.sub_2_ok (le_of_not_ge h1) h2
      ·
        by_cases h3 : 200 * θ ≤ (⟨false, 296648237174⟩ : SN).toReal
        · exact P1B1.sub_3_ok (le_of_not_ge h2) h3
        ·
          by_cases h4 : 200 * θ ≤ (⟨false, 593296474348⟩ : SN).toReal
          · exact P1B1.sub_4_ok (le_of_not_ge h3) h4
          ·
            exact P1B1.sub_5_ok (le_of_not_ge h4) hhi

end Witsenhausen.Anchor.Discharge.CalFixed.P1B
