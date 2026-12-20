import Discharge.CalLinksBandsMid
import Discharge.CalFixed.P0D
import Discharge.CalFixed.P0B0

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalFixed.P0B

open Parameters Cal Shape CalLinksCore CalLinksKernel CalLinksEval CalLinksCheck CalLinksDriver CalLinksBands CalLinksBandsMid

theorem bands_ok {θ : ℝ}
    (hlo : (⟨true, 889944711522⟩ : SN).toReal ≤ 200 * θ)
    (hhi : 200 * θ ≤ (⟨false, 889944711522⟩ : SN).toReal) :
    let CA := (Eleven.atPhase θ).row false 0
    let CB := (Eleven.atPhase θ).row false 1
    let δ := P0D.d0.toReal + P0D.d1.toReal * (200 * θ)
    CA.a < CA.b ∧ CB.a < CB.b ∧
    Arc CA.signal (P0D.BA.c0.toReal - (P0D.BA.R : ℝ) / S + δ) (P0D.BA.c0.toReal + (P0D.BA.R : ℝ) / S + δ) ∧
    Arc CB.signal (P0D.BB.c0.toReal - (P0D.BB.R : ℝ) / S + δ) (P0D.BB.c0.toReal + (P0D.BB.R : ℝ) / S + δ) ∧
    P0D.BA.Has (shift CA.signal (-δ)) ∧ P0D.BB.Has (shift CB.signal (-δ)) ∧
    P0D.M_iv.Has (CA.m / CB.m) ∧ 0 < CA.m / CB.m := by
  exact P0B0.sub_0_ok hlo hhi

end Witsenhausen.Anchor.Discharge.CalFixed.P0B
