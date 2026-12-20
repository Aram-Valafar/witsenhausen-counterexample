import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P2Z1D
import Discharge.CalFixed.P2Z1B0
import Discharge.CalFixed.P2Z1B1
import Discharge.CalFixed.P2Z1B2
import Discharge.CalFixed.P2Z1B3
import Discharge.CalFixed.P2Z1B4
import Discharge.CalFixed.P2Z1B5
import Discharge.CalFixed.P2Z1B6
import Discharge.CalFixed.P2Z1B7

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P2Z1B

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

theorem bands_ok {θ : ℝ}
    (hlo : (⟨false, 0⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 889944711522⟩ : SN).toReal) :
    let CA := (Eleven.atPhase θ).row false 2
    let CB := (Eleven.atPhase θ).row false 3
    let δ := P2Z1D.d0.toReal + P2Z1D.d1.toReal * (200 * θ)
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Arc CA.signal (P2Z1D.BA.c0.toReal - (P2Z1D.BA.R : ℝ) / S + δ) (P2Z1D.BA.c0.toReal + (P2Z1D.BA.R : ℝ) / S + δ) ∧
    Arc CB.signal (P2Z1D.BB.c0.toReal - (P2Z1D.BB.R : ℝ) / S + δ) (P2Z1D.BB.c0.toReal + (P2Z1D.BB.R : ℝ) / S + δ) ∧
    P2Z1D.BA.Has (shift CA.signal (-δ)) ∧ P2Z1D.BB.Has (shift CB.signal (-δ)) ∧
    P2Z1D.M_iv.Has (CA.m / CB.m) ∧ 0 < CA.m / CB.m := by
  by_cases h0 : 200 * θ ≤ (⟨false, 55621544470⟩ : SN).toReal
  · exact P2Z1B0.sub_0_ok hlo h0
  ·
    by_cases h1 : 200 * θ ≤ (⟨false, 111243088940⟩ : SN).toReal
    · exact P2Z1B0.sub_1_ok (le_of_not_ge h0) h1
    ·
      by_cases h2 : 200 * θ ≤ (⟨false, 166864633410⟩ : SN).toReal
      · exact P2Z1B1.sub_2_ok (le_of_not_ge h1) h2
      ·
        by_cases h3 : 200 * θ ≤ (⟨false, 222486177880⟩ : SN).toReal
        · exact P2Z1B1.sub_3_ok (le_of_not_ge h2) h3
        ·
          by_cases h4 : 200 * θ ≤ (⟨false, 278107722351⟩ : SN).toReal
          · exact P2Z1B2.sub_4_ok (le_of_not_ge h3) h4
          ·
            by_cases h5 : 200 * θ ≤ (⟨false, 333729266821⟩ : SN).toReal
            · exact P2Z1B2.sub_5_ok (le_of_not_ge h4) h5
            ·
              by_cases h6 : 200 * θ ≤ (⟨false, 389350811291⟩ : SN).toReal
              · exact P2Z1B3.sub_6_ok (le_of_not_ge h5) h6
              ·
                by_cases h7 : 200 * θ ≤ (⟨false, 444972355761⟩ : SN).toReal
                · exact P2Z1B3.sub_7_ok (le_of_not_ge h6) h7
                ·
                  by_cases h8 : 200 * θ ≤ (⟨false, 500593900231⟩ : SN).toReal
                  · exact P2Z1B4.sub_8_ok (le_of_not_ge h7) h8
                  ·
                    by_cases h9 : 200 * θ ≤ (⟨false, 556215444701⟩ : SN).toReal
                    · exact P2Z1B4.sub_9_ok (le_of_not_ge h8) h9
                    ·
                      by_cases h10 : 200 * θ ≤ (⟨false, 611836989171⟩ : SN).toReal
                      · exact P2Z1B5.sub_10_ok (le_of_not_ge h9) h10
                      ·
                        by_cases h11 : 200 * θ ≤ (⟨false, 667458533642⟩ : SN).toReal
                        · exact P2Z1B5.sub_11_ok (le_of_not_ge h10) h11
                        ·
                          by_cases h12 : 200 * θ ≤ (⟨false, 723080078112⟩ : SN).toReal
                          · exact P2Z1B6.sub_12_ok (le_of_not_ge h11) h12
                          ·
                            by_cases h13 : 200 * θ ≤ (⟨false, 778701622582⟩ : SN).toReal
                            · exact P2Z1B6.sub_13_ok (le_of_not_ge h12) h13
                            ·
                              by_cases h14 : 200 * θ ≤ (⟨false, 834323167052⟩ : SN).toReal
                              · exact P2Z1B7.sub_14_ok (le_of_not_ge h13) h14
                              ·
                                exact P2Z1B7.sub_15_ok (le_of_not_ge h14) hhi

end Witsenhausen.Anchor.Discharge.CalFixed.P2Z1B
