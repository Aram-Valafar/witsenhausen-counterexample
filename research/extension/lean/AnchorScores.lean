import AnchorSlots

/-! Terminal inequalities and extraction of a signed witness from the
expected score through one band. An edge is charged exactly once. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

open Draw

def Hit (S : Scores) (g : Pass) (p : Policy) (k : Layer) (a b : ℝ) : Prop :=
    ∃ i j z, S g k i j = some z ∧ NearTick a i (g.steps k).1 ∧ NearTick b j (g.steps k).2 ∧
        (z:ℝ) ≤ (cost p).toReal * scale

variable {p : Policy} {g : Pass} {t : Tag} {a b : ℝ} {S : Scores} {L : Ledger}

theorem neg_near {i n : ℤ} (h : NearTick a i n) : NearTick (-a) (-i) n := by
    rw [NearTick,Int.cast_neg,neg_mul,neg_sub_neg,abs_sub_comm]
    exact h

theorem Tag.expose {l : Bool} {i j : ℤ} (d : l = t.neg ∨ t.layer = Layer.central)
        (u : g.uses t.layer) (x : NearTick a i (t.dx g)) (y : NearTick b j (t.dy g)) :
        NearTick (if l then -b else a) (outX l i j) (g.steps t.layer).1 ∧
        NearTick (if l then -a else b) (outY l i j) (g.steps t.layer).2 := by
    rw [dx,t.exposed g u] at x
    rw [dy,t.exposed g u] at y
    rcases d with d|d
    · subst l
      cases e : t.neg <;> simp only [e,if_true,Bool.false_eq_true,if_false] at x y
      · exact ⟨x,y⟩
      exact ⟨neg_near y,neg_near x⟩
    rw [d] at x y ⊢
    have k : (g.steps Layer.central).1 = (g.steps Layer.central).2 := by cases g <;> rfl
    simp only [k,ite_self] at x y ⊢
    cases l
    · exact ⟨x,y⟩
    exact ⟨neg_near y,neg_near x⟩

theorem twice_units {z : ℤ} {x : ℝ} (h : units (2*z) ≤ x) : (z : ℝ) ≤ x*scale := by
    have t := (div_le_iff₀ (by norm_num [scale] : (0:ℝ) < 2*scale)).mp h
    push_cast at t
    linarith only [t]

theorem units_zero : units 0 = 0 := by simp [units]

namespace Slot

variable (h : Slot p g t a b)

include h

theorem start (r : Regular p) (c : LedgerChecks S L) (d : IndividualCells)
        (u : t.atLeft = true) : h.inbound L := by
    have e : L.leftPay g t p.signal a b = fun i j => weight i j *
            (0.494046*L.mesh.m.scatter (L.mesh.avg (signal p.signal a b))) := by
        ext i j
        rw [Ledger.leftPay,Ledger.lhs,if_pos u,terminal_pay]
    have f : t.expect g a b (L.front g t) ≤ 0 := by
        have k := (t.X g a).mono₂ (t.Y g b) (f := L.front g t) (g := fun _ _ => 0)
            (fun i j => units_mono ((c.edge g t a b h.cell i j).origin u) |>.trans_eq units_zero)
        simpa only [Tag.expect,two,Draw.const] using k
    have w := (h.outer L.mesh d).trans ((pop_support h.mono h.order).pay_left r.moderate)
    refine f.trans ?_
    unfold left
    rw [e,Tag.expect,mul₂]
    have o := h.average
    unfold Tag.expect at o
    rw [o]
    unfold pop
    linarith only [w,h.leftBound]

theorem finish (r : Regular p) (c : LedgerChecks S L) (d : IndividualCells)
        (u : t.atRight = true) : h.outbound L := by
    have e : L.rightPay g t p.signal a b = fun i j => weight i j *
            (0.494046*L.mesh.m.scatter (L.mesh.avg (signal p.signal a b))) := by
        ext i j
        rw [Ledger.rightPay,Ledger.rhs,if_pos u,terminal_pay]
    have f : t.expect g a b (L.back g t) ≤ 0 := by
        have k := (t.X g a).mono₂ (t.Y g b) (f := L.back g t) (g := fun _ _ => 0)
            (fun i j => units_mono ((c.edge g t a b h.cell i j).finish u) |>.trans_eq units_zero)
        simpa only [Tag.expect,two,Draw.const] using k
    have w := (h.outer L.mesh d).trans ((pop_support h.mono h.order).pay_right r.moderate)
    refine f.trans ?_
    unfold right
    rw [e,Tag.expect,mul₂]
    have o := h.average
    unfold Tag.expect at o
    rw [o]
    unfold pop
    linarith only [w,h.rightBound]

theorem hit (r : Regular p) (c : LedgerChecks S L) (f : h.inbound L) (z : h.outbound L)
        (l : Bool) (d : l = t.neg ∨ t.layer = Layer.central) (u : g.uses t.layer) :
        Hit S g p t.layer (if l then -b else a) (if l then -a else b) := by
    let A := t.X g a
    let B := t.Y g b
    let total (i j : ℤ) := L.front g t i j + L.band g t i j + L.back g t i j
    have k : A.two B total ≤ (cost p).toReal := by
        unfold total
        rw [add₂,add₂]
        change t.expect g a b (L.front g t) + t.expect g a b (L.band g t) +
            t.expect g a b (L.back g t) ≤ _
        unfold inbound at f
        unfold outbound at z
        linarith only [f,z,h.paid r c,earlierCost_add r h.order,splitCost r b]
    obtain ⟨i,j,w⟩ := A.corner B total
    obtain ⟨n,hn,m⟩ := (c.edge g t a b h.cell i j).score l d u
    obtain ⟨x,y⟩ := Tag.expose d u (near (t.regular g).1 a i) (near (t.regular g).2.2.1 b j)
    refine ⟨_,_,n,hn,x,y,twice_units ?_⟩
    have v := units_mono m
    rw [units_add,units_add] at v
    exact v.trans (w.trans k)

end Slot
end Shape

end

end Witsenhausen.Anchor
