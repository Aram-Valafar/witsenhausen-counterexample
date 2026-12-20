import AnchorStageD
import AnchorSixthPrice

/-! Stage E. Reuse the displacement part of the nine-band comparison
at the fixed outer cut and the fixed comparison at the moving cut. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cal

structure CalibrationCells : Prop where
    tail : TailCells
    fixed : FixedCells
    final : FinalCells
    ranks : Cal.RankCells
    triples : Triple.Tests
    strip : StripPrice.Inputs

variable {D : CGrid.Table} {S : TerminalGrid.Samples}

theorem stageE (a : CenterCells D) (b : ExteriorCells) (z : Shape.RatioCells)
        (d : LocationCells S) (v : CalibrationCells) : StageE := by
    have fixed {p : Policy} {q : Six} (r : Regular p) (j : Located p q)
            (cap : (cost p).toReal < provisional) : Fixed p q := by
        have n := (terminal_location a b z d r j.ranked j.ranked.moving cap).2
        exact fixed_calibration a b z d.kernel v.fixed r j n cap
    refine ⟨tail_chain a b v.tail,fun _ _ r j _ _ cap => (fixed r j cap).price,?_⟩
    intro p q r j h _ phase y time cap
    have f := fixed r j (cap.trans (by norm_num [trialCap,provisional]))
    have g : (movingBoard q.toSix).Geometry p.signal :=
        eleven_geometry r (sites a b z r j.ranked) j v.fixed.mass z.cuts
            (x := q.h) (fun l => (j.outer l).1.1.le) (fun _ => le_rfl) _ true
    exact StripPrice.sixth_price d.kernel v.final v.tail v.strip v.triples v.ranks g f
        r j h phase y time cap

end

end Witsenhausen.Anchor
