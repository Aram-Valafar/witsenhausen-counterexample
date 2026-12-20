import AnchorCertificate
import AnchorStageE

/-! All-Borel conclusion from the numerical premises of Stages A–E.
Only the representative needs traces. The original Borel pair need not have them. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

def CalibratedConclusion : Prop :=
    (∀ s g : ℝ → ℝ, Optimal s g →
        ∃ p : Policy, Regular p ∧ s =ᵐ[source] p.signal ∧ g =ᵐ[volume] p.receiver ∧
        ∃ a : Chart, ∃ side : Bool → ℝ, Calibrated p a side ∧
            |midpoint a.toFirst| < 0.000002326 ∧
            ∀ l, a.h l ∈ Ioo (40.3123:ℝ) 40.4314) ∧
    (∀ u v : ℝ → ℝ, Measurable u → Measurable v →
        ENNReal.ofReal 0.166922310095540647145 < gaussianCost u v) ∧
    value < ENNReal.ofReal trialCap ∧
    100 * (trialCap - 0.166922310095540647145) < 3.3e-16 * (0.166922310095540647145:ℝ)

variable {D : CGrid.Table} {S : Scores} {L : Shape.Ledger} {T : TerminalGrid.Samples}

/-- Every minimizer admits the same geometric conclusions. Applying
the strict price to an attained minimum includes competitors of infinite cost. -/
theorem calibrated_certificate (a : CenterCells D) (b : ExteriorCells) (c : ShapeCells S L)
        (t : SixChecks S) (d : LocationCells T) (e : CalibrationCells) : CalibratedConclusion := by
    have A := stageA a
    have D₀ := stageD a b c.ratios d
    have E := stageE a b c.ratios d e
    have reach {q : Policy} (u : Minimizes q) :
            ∃ p, Regular p ∧ Agrees q p ∧ ∃ x side, Calibrated p x side := by
        obtain ⟨p,h,w,x,j⟩ := through_C A (stageB a b) (stageC a b c) t u
        have cap := A.trial.real_bound h.minimum
        obtain ⟨m,i⟩ := D₀.locate h j cap
        exact ⟨p,h,w,E.apply h i cap⟩
    obtain ⟨q,hq⟩ := A.attained
    refine ⟨?_,?_,hq.eq_value ▸ A.trial.bound hq,by norm_num [trialCap]⟩
    · intro s g u
      let m : Policy := ⟨s,g,u.1,u.2.1⟩
      obtain ⟨p,h,w,x,v,k⟩ := reach ((minimizes_iff m).mpr u)
      exact ⟨p,h,w.1,w.2,x,v,k,(k.sharp.available k.cap).2.2.2,fun l => (k.sharp.outer l).1⟩
    intro u v hu hv
    obtain ⟨p,h,_,x,w,k⟩ := reach hq
    have low := (k.sharp.available k.cap).1
    have positive : 0 < (cost p).toReal := lt_trans (by norm_num) low
    exact ((ENNReal.ofReal_lt_ofReal_iff positive).mpr low).trans_le
        (ENNReal.ofReal_toReal_le.trans (h.minimum ⟨u,v,hu,hv⟩))

end

end Witsenhausen.Anchor
