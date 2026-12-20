import AnchorScores

/-! At a physical switch, a common estimation rule prices every corner
of the two incident bands. The two conditional masses are recovered by
averaging over three independent threshold draws. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

open Draw

structure Convexity : Prop where
    individual : IndividualCells
    mixture : MixtureCells
    kernel : KernelCells

def matched (s : ℝ → ℝ) (a b c : ℝ) : Prop :=
    ∃ h : Grade, h.Fits (mass a b) (mass b c) (rightLim s b-leftLim s b)

variable {p : Policy} {g : Pass} {t u : Tag} {a b c : ℝ} {S : Scores} {L : Ledger}

theorem Neighbors.same (n : Neighbors g t u) (b : ℝ) : u.X g b = t.Y g b := by
    rw [Tag.X,Tag.Y,n.shared.2.2]

theorem Neighbors.span (n : Neighbors g t u) (h : Slot p g t a b) (k : Slot p g u b c) :
        leftLim p.signal c - rightLim p.signal a ≤ 10 := by
    have d := h.limits.right
    have e := k.limits.left
    rw [n.shared.1] at d
    rw [n.shared.2.1] at e
    simp only [Bool.false_eq_true,if_false] at d e
    linarith only [d,e]

theorem Neighbors.coupon (n : Neighbors g t u) (b : ℝ) :
        rightBonus g t b = 0 ∧ leftBonus g u b = 0 := by
    simp [rightBonus,leftBonus,n.shared.1,n.shared.2.1]

theorem AtCut.compare {i j k : ℤ} {d : Grade} (w : AtCut L g t u d i j k)
        (n : Neighbors g t u) (h : Slot p g t a b) (e : Slot p g u b c)
        (grade : d.Fits (mass a b) (mass b c) (rightLim p.signal b-leftLim p.signal b))
        (check : LedgerChecks S L) (v : KernelCells) {f : ℝ → ℝ} (m : Moderate f) :
        L.bond g t u i j k + L.rightPay g t p.signal a b i j +
            L.leftPay g u p.signal b c j k ≤
        weight i j * L.mesh.m.gross (L.mesh.avg (signal p.signal a b)) f +
            weight j k * L.mesh.m.gross (L.mesh.avg (signal p.signal b c)) f := by
    have q := n.span h e
    have z := w.support.offer h.width e.width grade.1 q
    rw [Ledger.leftPay,Ledger.rightPay,Ledger.lhs,Ledger.rhs,n.shared.1,n.shared.2.1]
    exact bid_pay z v check.trials L.mesh.unit w.capped
        (L.mesh.avg_in (segment_profile h.mono h.order))
        (L.mesh.avg_in (segment_profile e.mono e.order)) (d.valid.1.trans grade.1) q m

def jointCost (L : Ledger) (g : Pass) (t u : Tag) (a b c : ℝ) :=
    (t.X g a).three (t.Y g b) (u.Y g c) (L.bond g t u)

theorem Neighbors.paid (n : Neighbors g t u) (h : Slot p g t a b) (k : Slot p g u b c)
        (r : Regular p) (check : LedgerChecks S L) (v : Convexity) (w : matched p.signal a b c) :
        jointCost L g t u a b c ≤ h.right L + k.left L := by
    obtain ⟨d,grade⟩ := w
    have zone := grade.zone (source_Ioo h.order) (source_Ioo k.order) h.width k.width (n.span h k)
    obtain ⟨f,m,pay⟩ := h.pair L.mesh k.toPiece v.individual v.mixture zone
    let x := t.X g a
    let y := t.Y g b
    let z := u.Y g c
    let A := L.mesh.m.gross (L.mesh.avg (signal p.signal a b)) f
    let B := L.mesh.m.gross (L.mesh.avg (signal p.signal b c)) f
    have j := x.mono₃ y z
        (f := fun i j k => L.bond g t u i j k +
            L.rightPay g t p.signal a b i j + L.leftPay g u p.signal b c j k)
        (g := fun i j k => weight i j * A + weight j k * B)
        (fun i j l => (check.cut g t u a b c d n h.cell k.cell grade.2 i j l).compare
            n h k grade check v.kernel m)
    have x₀ : x.two y weight = mass a b := h.average
    have y₀ : y.two z weight = mass b c := by
        have q := k.average
        rwa [Tag.expect,n.same b] at q
    rw [add₃,add₃,front,back,add₃,front,back,mul₂,mul₂,x₀,y₀] at j
    have o := (pop_support h.mono h.order).ordered (pop_support k.mono k.order)
        (r.ordered.leftLim_le_rightLim le_rfl) r.moderate
    have bound := pay.trans o
    rw [Slot.right,Slot.left,(n.coupon b).1,(n.coupon b).2,Tag.expect,Tag.expect,n.same b]
    unfold jointCost Slot.pop
    unfold x y z A B at j
    linarith only [bound,j]

structure Bridge (L : Ledger) (h : Slot p g t a b) (k : Slot p g u b c) : Prop where
    forward : h.inbound L → k.inbound L
    backward : k.outbound L → h.outbound L

theorem Neighbors.bridge (n : Neighbors g t u) (h : Slot p g t a b) (k : Slot p g u b c)
        (r : Regular p) (check : LedgerChecks S L) (v : Convexity) (w : matched p.signal a b c) :
        Bridge L h k := by
    have paid := n.paid h k r check v w
    obtain ⟨d,grade⟩ := w
    have j := check.cut g t u a b c d n h.cell k.cell grade.2
    let x := t.X g a
    let y := t.Y g b
    let z := u.Y g c
    constructor
    · have q := x.mono₃ y z (f := fun _ j k => L.front g u j k)
          (g := fun i j k => L.front g t i j + L.band g t i j + L.bond g t u i j k)
          (fun i j' k => by
              have q := units_mono (j i j' k).forward
              rw [units_add,units_add] at q
              exact q)
      rw [back,add₃,add₃,front,front] at q
      have m : u.expect g b c (L.front g u) ≤
              t.expect g a b (L.front g t) + t.expect g a b (L.band g t) +
                  jointCost L g t u a b c := by
          rw [Tag.expect,n.same b]
          exact q
      intro f
      unfold Slot.inbound at *
      linarith only [m,f,h.paid r check,paid,earlierCost_add r h.order]
    have q := x.mono₃ y z (f := fun i j _ => L.back g t i j)
        (g := fun i j k => L.bond g t u i j k + L.band g u j k + L.back g u j k)
        (fun i j' k => by
            have q := units_mono (j i j' k).backward
            rw [units_add,units_add] at q
            exact q)
    rw [front,add₃,add₃,back,back] at q
    have m : t.expect g a b (L.back g t) ≤
            jointCost L g t u a b c + u.expect g b c (L.band g u) +
                u.expect g b c (L.back g u) := by
        simp only [Tag.expect,n.same b]
        exact q
    intro f
    unfold Slot.outbound at *
    linarith only [m,f,k.paid r check,paid,laterCost_add r k.order]

end Shape

end

end Witsenhausen.Anchor
