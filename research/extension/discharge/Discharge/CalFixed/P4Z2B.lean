import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P4Z2D
import Discharge.CalFixed.P4Z2B0
import Discharge.CalFixed.P4Z2B1
import Discharge.CalFixed.P4Z2B2
import Discharge.CalFixed.P4Z2B3
import Discharge.CalFixed.P4Z2B4
import Discharge.CalFixed.P4Z2B5
import Discharge.CalFixed.P4Z2B6
import Discharge.CalFixed.P4Z2B7

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P4Z2B

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

theorem bands_ok {θ : ℝ}
    (hlo : (⟨true, 296648237174⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 0⟩ : SN).toReal) :
    let CA := (Eleven.atPhase θ).row false 4
    let CB := (Eleven.atPhase θ).row false 5
    let δ := P4Z2D.d0.toReal + P4Z2D.d1.toReal * (200 * θ)
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Arc CA.signal (P4Z2D.BA.c0.toReal - (P4Z2D.BA.R : ℝ) / S + δ) (P4Z2D.BA.c0.toReal + (P4Z2D.BA.R : ℝ) / S + δ) ∧
    Arc CB.signal (P4Z2D.BB.c0.toReal - (P4Z2D.BB.R : ℝ) / S + δ) (P4Z2D.BB.c0.toReal + (P4Z2D.BB.R : ℝ) / S + δ) ∧
    P4Z2D.BA.Has (shift CA.signal (-δ)) ∧ P4Z2D.BB.Has (shift CB.signal (-δ)) ∧
    P4Z2D.M_iv.Has (CA.m / CB.m) ∧ 0 < CA.m / CB.m := by
  by_cases h0 : 200 * θ ≤ (⟨true, 259567207527⟩ : SN).toReal
  · exact P4Z2B0.sub_0_ok hlo h0
  ·
    by_cases h1 : 200 * θ ≤ (⟨true, 222486177880⟩ : SN).toReal
    · exact P4Z2B1.sub_1_ok (le_of_not_ge h0) h1
    ·
      by_cases h2 : 200 * θ ≤ (⟨true, 185405148234⟩ : SN).toReal
      · exact P4Z2B2.sub_2_ok (le_of_not_ge h1) h2
      ·
        by_cases h3 : 200 * θ ≤ (⟨true, 148324118587⟩ : SN).toReal
        · exact P4Z2B3.sub_3_ok (le_of_not_ge h2) h3
        ·
          by_cases h4 : 200 * θ ≤ (⟨true, 111243088940⟩ : SN).toReal
          · exact P4Z2B4.sub_4_ok (le_of_not_ge h3) h4
          ·
            by_cases h5 : 200 * θ ≤ (⟨true, 74162059294⟩ : SN).toReal
            · exact P4Z2B5.sub_5_ok (le_of_not_ge h4) h5
            ·
              by_cases h6 : 200 * θ ≤ (⟨true, 37081029647⟩ : SN).toReal
              · exact P4Z2B6.sub_6_ok (le_of_not_ge h5) h6
              ·
                exact P4Z2B7.sub_7_ok (le_of_not_ge h6) hhi

end Witsenhausen.Anchor.Discharge.CalFixed.P4Z2B
