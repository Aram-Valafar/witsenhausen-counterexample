import AnchorTerminalCells

/-! Comparison on the last retained interval, including both definitions
of its right endpoint. The value at the jump itself has zero ray mass. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace TerminalGrid

open Cal

variable {p : Policy} {e : Extended} {S : Samples}

theorem ray_ne (R y : ℝ) : ∀ᵐ x ∂Excess.law R, x ≠ y := by
    haveI : NoAtoms source := noAtoms_gaussianReal (by norm_num)
    rw [ae_iff]
    simp [Excess.law,ProbabilityTheory.cond,Measure.smul_apply]

def prior (j : Ranked p e) (l : Bool) (r : Regular p) :=
    middlePop (r.ordered_side l).measurable
        (show e.w l < e.moving l by linarith only [(j.moving.span l).1])

theorem prior_mass (j : Ranked p e) (l : Bool) (r : Regular p) :
        (prior j l r).mass = Shape.mass (e.w l) (e.moving l) :=
    population_mass (r.ordered_side l).measurable (source_Ioo
        (show e.w l < e.moving l by linarith only [(j.moving.span l).1]))

theorem prior_eq (j : Ranked p e) (l : Bool) (r : Regular p)
        (g : (early e).Geometry p.signal) : g.tailPop l = prior j l r := by
    apply Board.Live.tail_eq g l (show e.w l < e.moving l by
        linarith only [(j.moving.span l).1]) (r.ordered_side l).measurable
    cases l
    · rfl
    change (- -e.w true,- -e.moving true) = _
    rw [neg_neg,neg_neg]

theorem alternatives (j : Ranked p e) (l : Bool) (r : Regular p) :
        ∀ᵐ x ∂Excess.law (e.moving l),
            (e.moving l = 32.5 ∧ enc p l x ≤ (prior j l r).center+0.406) ∨
            43/8 ≤ enc p l x-(prior j l r).center := by
    have m := r.ordered_side l
    have o : e.w l < e.moving l := by linarith only [(j.moving.span l).1]
    have h := (j.fourth l).band
    have a : after p l (e.w l) ≤ (prior j l r).center := (pop_support m o).center.1
    have b : (prior j l r).center ≤ before p l (e.moving l) := (pop_support m o).center.2
    filter_upwards [Excess.above (e.moving l),ray_ne (e.moving l) (e.y l)] with x v u
    rcases lt_or_gt_of_ne u with d|d
    · left
      have t : enc p l x ≤ before p l (e.y l) := m.le_leftLim d
      refine ⟨?_,by linarith only [t,h.width_lt,a]⟩
      unfold Extended.moving at *
      exact min_eq_right (by by_contra! k; rw [min_eq_left k.le] at v; exact (not_lt.mpr d.le) v)
    right
    have t : after p l (e.y l) ≤ enc p l x := m.rightLim_le d
    have k : before p l (e.moving l) - after p l (e.w l) ≤ 0.362 :=
        (Shape.crop h m o (min_le_left _ _)).width.trans (j.moving.width l).le
    linarith only [b,k,t,(j.fourth l).spacing]

def side (g : (early e).Geometry p.signal) :=
    g.side Endpoint.early Terms.early (midpoint e.toFirst) e.moving
        (fun l => earlyDelta e l (Fin.last 3))

theorem charge (z : Inputs S) (n : ShortCells) (j : Ranked p e) (r : Regular p)
        (g : (early e).Geometry p.signal) (l : Bool) :
        Receipt Terms.early earlyFloor provisional 0.004047 (midpoint e.toFirst) (side g l) ∧
        (earlyFloor + side g l + earlySide < provisional →
            e.y l ∈ Ioo (31.7788:ℝ) 32.221) := by
    have m := r.ordered_side l
    have o : e.w l < e.moving l := by linarith only [(j.moving.span l).1]
    have k := j.moving.position l
    have p₀ := (j.box l).w.2
    obtain ⟨i,d⟩ := cover k
    obtain ⟨C,b⟩ := z.cells i
    have t := b.future d
    have y : (prior j l r).mass = survival (e.w l) - survival (e.moving l) := by
        rw [prior_mass,mass_tail o.le]
    have h := Shape.crop (j.fourth l).band m o (min_le_left _ _)
    have f := t.integrate z.table (pop_support m o) (h.width.trans (j.moving.width l).le)
        p₀ (r.facing l) y (alternatives j l r)
    have u : 4e-7 ≤ (prior j l r).mass := by
        rw [prior_mass]
        exact z.minimum.trans (Shape.mass_mono p₀ k.1.le)
    have q : (C.bill (e.moving l)).amount Terms.early (midpoint e.toFirst) ≤ side g l := by
        rw [side,Board.Geometry.side,prior_eq j l r g]
        exact t.debit f (n.w _ j.moving.shift l) (n.mean _ j.moving.shift l) u
    have a := b.price _ d
    have v : 0 < Terms.early.stiffness := by norm_num [Terms.early]
    refine ⟨a.receive v q,fun cap => ?_⟩
    obtain ⟨lo,hi⟩ := b.outside _ d (by
        linarith only [cap,(Price.least v _ _).trans q])
    have e₀ : e.moving l < 32.221 := d.2.1.trans hi
    have e₁ : e.y l < 32.221 := (min_lt_iff.mp e₀).resolve_right (by norm_num)
    exact ⟨lt_of_lt_of_le (lo.trans_le d.1) (min_le_left _ _),e₁⟩

end TerminalGrid

end

end Witsenhausen.Anchor
