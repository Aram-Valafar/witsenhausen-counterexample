import AnchorTerminalMean
import AnchorSixth

/-! Stage D. The two side receipts bound the phase and localize the
terminal jump. The unspent energy controls the four displacements and
the right trace needed for the conditional sixth crossing. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cal

structure LocationCells (S : TerminalGrid.Samples) : Prop where
    kernel : Cal.Cells
    family : ShortCells
    prices : TerminalGrid.Inputs S
    crossing : SixthCells

variable {D : CGrid.Table} {S : TerminalGrid.Samples}

theorem terminal_location (a : CenterCells D) (b : ExteriorCells) (z : Shape.RatioCells)
        (d : LocationCells S) {p : Policy} {e : Extended} (r : Regular p) (j : Ranked p e)
        (m : Moving e) (cap : (cost p).toReal < provisional) :
        Terminal p e ∧ narrowed e := by
    have g : (early e).Geometry p.signal := nine_geometry r (sites a b z r j) _
    have v := d.family.sheet e j.box m
    obtain ⟨R,u,t⟩ := Sheet.moving v (d.family.ends e j.box m) g r d.kernel early_limits
        Terms.early rfl (by norm_num [Terms.early])
    have nn := Board.Live.profile_total g (Sheet.plan v)
    have k : 0 ≤ ∑ i, Board.Live.award g i :=
        Finset.sum_nonneg fun i _ => Board.Live.award_nn g i
    let s := TerminalGrid.side g
    change earlyFloor + _ + R + (early e).profileCost p.signal + s false + s true ≤ _ at t
    have q : earlyFloor + R + (early e).profileCost p.signal + s false + s true <
            provisional := by linarith only [t,k,cap]
    have f := TerminalGrid.charge d.prices d.family j r g
    have h : Cal.Split Terms.early earlyFloor provisional 0.004047 (midpoint e.toFirst) s :=
        ⟨fun l => (f l).1,by linarith only [q,nn,u.nonneg]⟩
    have y := fun l => (f l).2 (h.one l)
    have a₀ : earlySide ≤ s false := (h.receipt false).floor
    have a₁ : earlySide ≤ s true := (h.receipt true).floor
    have left : R + (early e).profileCost p.signal < earlyGap := by
        unfold earlyGap
        linarith only [q,a₀,a₁]
    have o : narrowed e := u.bounds (lt_of_le_of_lt (le_add_of_nonneg_right nn) left)
    have w := TerminalGrid.locateW d.family o h.phase
    have c := lt_of_le_of_lt (le_add_of_nonneg_left u.nonneg) left
    exact ⟨⟨h.phase,y,w,fun l =>
        TerminalGrid.action d.prices d.family r j g h.phase c l (w l) (y l)⟩,o⟩

theorem stageD (a : CenterCells D) (b : ExteriorCells) (z : Shape.RatioCells)
        (d : LocationCells S) : StageD where
    terminal _ _ r j m cap := (terminal_location a b z d r j m cap).1
    sixth := sixth a b d.crossing

end

end Witsenhausen.Anchor
