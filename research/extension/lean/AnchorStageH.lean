import AnchorSeventhExclusion
import AnchorFiniteSearch

/-! Final reduction of all eight stages to explicit numerical tests. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Frozen

/-- The two fee vectors, the two Gram bounds, and the scalar cells
for the seventh jump and the explicit feasible continuation. -/
structure ValueCells (r : Fees 6) (M : Gram 13) (t : Fees 7) (N : Gram 15) : Prop where
    first : MatrixCells small narrow 46 reference13 0.01 6.12e-27 r M
    coordinates : FirstTest r M
    excluded : SeventhTest.Cells
    second : MatrixCells large wider 55 (reference15 - 2e-52) 0.00874 1.80e-52 t N
    witness : UpperCells

variable {r : Fees 6} {M : Gram 13} {t : Fees 7} {N : Gram 15}

theorem stageH (h : ValueCells r M t N) : StageH where
    thirteen _ _ k u o e v := Frozen.thirteen h.first h.coordinates k u o (e false) v
    seventh _ _ k u i := SeventhTest.seventh h.excluded k u i
    fifteen _ _ k u o i s a := Frozen.fifteen h.second k u o i s a
    feasible := Frozen.feasible h.witness

/-- The unrestricted Gaussian problem at k = 1/5 and source deviation 5.
All supplied data are numerical. No analytic stage is a premise. -/
theorem global_certificate {D : CGrid.Table} {Q : Shape.Replay}
        {T : TerminalGrid.Samples} {s : Panel.Sweep} {R : Panel.Prices}
        (a : CenterCells D) (b : ExteriorCells) (c : ShapeCells Q.scores Q.ledger)
        (u : Q.ceilings)
        (d : LocationCells T) (e : CalibrationCells) (f : CoreCells s R)
        (g : LateralCells) (h : ValueCells r M t N) : GlobalSolution ∧ Enclosure :=
    master (stageA a) (stageB a b) (stageC a b c) (Q.six u)
        (stageD a b c.ratios d) (stageE a b c.ratios d e)
        (stageF ⟨a,b,c.ratios,d,e⟩ f) (stageG g) (stageH h)

end

end Witsenhausen.Anchor
