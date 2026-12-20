import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P3D
import Discharge.CalFixed.P3B0
import Discharge.CalFixed.P3B1
import Discharge.CalFixed.P3B2
import Discharge.CalFixed.P3B3
import Discharge.CalFixed.P3B4
import Discharge.CalFixed.P3B5

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P3B

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

theorem bands_ok {θ : ℝ}
    (hlo : (⟨true, 889944711522⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 889944711522⟩ : SN).toReal) :
    let CA := (Eleven.atPhase θ).row false 3
    let CB := (Eleven.atPhase θ).row false 4
    let δ := P3D.d0.toReal + P3D.d1.toReal * (200 * θ)
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Arc CA.signal (P3D.BA.c0.toReal - (P3D.BA.R : ℝ) / S + δ) (P3D.BA.c0.toReal + (P3D.BA.R : ℝ) / S + δ) ∧
    Arc CB.signal (P3D.BB.c0.toReal - (P3D.BB.R : ℝ) / S + δ) (P3D.BB.c0.toReal + (P3D.BB.R : ℝ) / S + δ) ∧
    P3D.BA.Has (shift CA.signal (-δ)) ∧ P3D.BB.Has (shift CB.signal (-δ)) ∧
    P3D.M_iv.Has (CA.m / CB.m) ∧ 0 < CA.m / CB.m := by
  by_cases h0 : 200 * θ ≤ (⟨true, 741620592935⟩ : SN).toReal
  · exact P3B0.sub_0_ok hlo h0
  ·
    by_cases h1 : 200 * θ ≤ (⟨true, 593296474348⟩ : SN).toReal
    · exact P3B0.sub_1_ok (le_of_not_ge h0) h1
    ·
      by_cases h2 : 200 * θ ≤ (⟨true, 444972355761⟩ : SN).toReal
      · exact P3B1.sub_2_ok (le_of_not_ge h1) h2
      ·
        by_cases h3 : 200 * θ ≤ (⟨true, 296648237174⟩ : SN).toReal
        · exact P3B1.sub_3_ok (le_of_not_ge h2) h3
        ·
          by_cases h4 : 200 * θ ≤ (⟨true, 148324118587⟩ : SN).toReal
          · exact P3B2.sub_4_ok (le_of_not_ge h3) h4
          ·
            by_cases h5 : 200 * θ ≤ (⟨false, 0⟩ : SN).toReal
            · exact P3B2.sub_5_ok (le_of_not_ge h4) h5
            ·
              by_cases h6 : 200 * θ ≤ (⟨false, 148324118587⟩ : SN).toReal
              · exact P3B3.sub_6_ok (le_of_not_ge h5) h6
              ·
                by_cases h7 : 200 * θ ≤ (⟨false, 296648237174⟩ : SN).toReal
                · exact P3B3.sub_7_ok (le_of_not_ge h6) h7
                ·
                  by_cases h8 : 200 * θ ≤ (⟨false, 444972355761⟩ : SN).toReal
                  · exact P3B4.sub_8_ok (le_of_not_ge h7) h8
                  ·
                    by_cases h9 : 200 * θ ≤ (⟨false, 593296474348⟩ : SN).toReal
                    · exact P3B4.sub_9_ok (le_of_not_ge h8) h9
                    ·
                      by_cases h10 : 200 * θ ≤ (⟨false, 741620592935⟩ : SN).toReal
                      · exact P3B5.sub_10_ok (le_of_not_ge h9) h10
                      ·
                        exact P3B5.sub_11_ok (le_of_not_ge h10) hhi

end Witsenhausen.Anchor.Discharge.CalFixed.P3B
