import AnchorBand
import AnchorTrial

/-! Stage A from the fixed feasible trial, signed scalar tests, center
prices and Gaussian moment inequalities. There are no policy hypotheses. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

structure CenterCells (D : CGrid.Table) : Prop where
    trial : Trial.Cells
    table : CGrid.Checks D
    floor : FloorCells
    pairs : PairCells
    incident : IncidentCells
    middle : MiddleCells
    gaussian : GaussianCells
    iteration : Rounds 1 7.5 0 0.181 0.03915

variable {D : CGrid.Table} {p : Policy} {d : First}

theorem Double.middle (u : Double p d) (r : Regular p) (z : CenterCells D) : Middle p d := by
    have h : Pressure p.signal p.receiver (-d.t true) (d.t false) 1 0 := by
        refine ⟨r.response,r.moderate,u.lt,u.width.le,fun v hv => ?_⟩
        rw [sub_zero]
        exact u.comparison r z.middle rfl rfl hv u.lt
    have j : d.t false - -d.t true ≤ 7.5 := u.ends.2.2.2.le
    have base := h.initial z.gaussian (show (0:ℝ) < 0.181 by norm_num)
        (by norm_num [coarse])
    obtain ⟨k,hk,t⟩ := h.iterate z.gaussian j base z.iteration
    refine ⟨u.sides,u.span,Ruling.band (p := p) (l := false) t hk ?_⟩
    exact lt_of_le_of_lt (mul_le_mul_of_nonneg_left j t.pos.le) (by linarith)

theorem stageA (z : CenterCells D) : StageA := by
    refine ⟨stageA_attained,Trial.feasible z.trial,stageA_representative,fun p r h => .inr ?_⟩
    have w : CGrid.Candidate D p := ⟨z.table,z.floor,r,h⟩
    rcases classify w z.pairs z.incident with ⟨d,f,i,m⟩|⟨d,u⟩
    · exact ⟨d,f,i,.inl m⟩
    · exact ⟨d,u.window,u.incident,.inr (u.middle r z)⟩

end

end Witsenhausen.Anchor
