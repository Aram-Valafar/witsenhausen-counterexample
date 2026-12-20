import AnchorLedger

/-! Pay a single band from the source integral. The two remaining amounts
are assigned to the adjacent junctions. Neither is assumed nonnegative. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

open Draw

def earlierCost (p : Policy) (a : ℝ) :=
    ∫ x in Iio a, envelope p.signal p.receiver x ∂source

def laterCost (p : Policy) (a : ℝ) :=
    ∫ x in Ioi a, envelope p.signal p.receiver x ∂source

def insideCost (p : Policy) (a b : ℝ) :=
    ∫ x in Ioo a b, envelope p.signal p.receiver x ∂source

variable {p : Policy} {g : Pass} {t : Tag} {a b : ℝ} {S : Scores} {L : Ledger}

theorem splitCost (r : Regular p) (a : ℝ) :
        earlierCost p a + laterCost p a = (cost p).toReal := by
    have i := (cost_real p.measurable_signal r.moderate r.finite_cost).1
    rw [earlierCost,laterCost,← integral_add_measure i.restrict i.restrict,
        source_split,r.cost_integral]

theorem earlierCost_add (r : Regular p) (h : a < b) :
        earlierCost p a + insideCost p a b = earlierCost p b := by
    have i := (cost_real p.measurable_signal r.moderate r.finite_cost).1
    rw [earlierCost,insideCost,← integral_add_measure i.restrict i.restrict,
        source_cut h.le,earlierCost]

theorem laterCost_add (r : Regular p) (h : a < b) :
        insideCost p a b + laterCost p b = laterCost p a := by
    linarith only [earlierCost_add r h,splitCost r a,splitCost r b]

structure Slot (p : Policy) (g : Pass) (t : Tag) (a b : ℝ) : Prop extends Piece p.signal a b where
    cell : t.admits g a b
    limits : Supports t a b (rightLim p.signal a) (leftLim p.signal b)
    leftBound : leftBonus g t a ≤ earlierCost p a
    rightBound : rightBonus g t b ≤ laterCost p b

def Tag.expect (t : Tag) (g : Pass) (a b : ℝ) := (t.X g a).two (t.Y g b)

def Ledger.leftPay (L : Ledger) (g : Pass) (t : Tag) (s : ℝ → ℝ) (a b : ℝ) (i j : ℤ) :=
    (L.lhs g t i).pay L.mesh.m (L.mesh.avg (signal s a b)) (weight i j)

def Ledger.rightPay (L : Ledger) (g : Pass) (t : Tag) (s : ℝ → ℝ) (a b : ℝ) (i j : ℤ) :=
    (L.rhs g t j).pay L.mesh.m (L.mesh.avg (signal s a b)) (weight i j)

namespace Slot

variable (h : Slot p g t a b)

abbrev pop := middlePop p.measurable_signal h.order

def left (L : Ledger) :=
    h.pop.leftBill p.receiver - t.expect g a b (L.leftPay g t p.signal a b) -
        mass a b*reserve L.mesh p.signal a b - leftBonus g t a

def right (L : Ledger) :=
    h.pop.rightBill p.receiver - t.expect g a b (L.rightPay g t p.signal a b) -
        mass a b*reserve L.mesh p.signal a b - rightBonus g t b

def inbound (L : Ledger) :=
    t.expect g a b (L.front g t) ≤ earlierCost p a + h.left L

def outbound (L : Ledger) :=
    t.expect g a b (L.back g t) ≤ laterCost p b + h.right L

include h

theorem average : t.expect g a b weight = mass a b :=
    barycenter _ _ (centered (t.regular g).1 a) (centered (t.regular g).2.2.1 b)
        h.order (Tag.sorted h.cell)

theorem cost_eq (r : Regular p) :
        insideCost p a b = travel (signal p.signal a b) a b + h.pop.area p.receiver := by
    let f (x : ℝ) := (p.signal x - x)^2 / 25
    have i := (pop_support h.mono h.order).area_int r.moderate
    have j : IntegrableOn (fun x => risk p.receiver (p.signal x)) (Ioo a b) source :=
        i.comp_measurable p.measurable_signal
    have k : IntegrableOn f (Ioo a b) source := by
        have u := (cost_real p.measurable_signal r.moderate r.finite_cost).1
        have v := (u.restrict (s := Ioo a b)).sub' j
        simpa only [envelope,conditional,add_sub_cancel_right] using v
    have m : Measurable f := by
        have := p.measurable_signal
        unfold f
        fun_prop
    change (∫ x in Ioo a b, f x + risk p.receiver (p.signal x) ∂source) = _
    rw [integral_add k j,Cloud.area,
        population_integral _ _ (risk_differentiable r.moderate).continuous.measurable,
        Q_push h.order m]
    unfold travel f signal
    rw [integral_div]
    ring

theorem fee (c : LedgerChecks S L) (i j : Bool) :
        let x := (t.X g a).tick i
        let y := (t.Y g b).tick j
        L.band g t x y + t.due g x y ≤ travel (signal p.signal a b) (coord x) (coord y) +
            weight x y * (2*reserve L.mesh p.signal a b) +
            L.leftPay g t p.signal a b x y + L.rightPay g t p.signal a b x y +
            leftBonus g t a + rightBonus g t b := by
    intro x y
    apply (c.edge g t a b h.cell i j).localCost.trans
    refine add_le_add (add_le_add ?_ le_rfl) le_rfl
    have e : 2*reserve L.mesh p.signal a b = 0.97*L.mesh.residual (signal p.signal a b) := by
        unfold reserve
        ring
    rw [e]
    exact unary_bound L.mesh _ _ (segment_profile h.mono h.order)
        (Tag.sorted h.cell i j) (L.curvature g t x y)

theorem paid (r : Regular p) (c : LedgerChecks S L) :
        t.expect g a b (L.band g t) + h.left L + h.right L ≤ insideCost p a b := by
    let s := signal p.signal a b
    let x := t.X g a
    let y := t.Y g b
    have m : Monotone s := h.mono.comp (Q_mono h.order)
    have v := (c.motion g t a b _ _ h.cell h.limits).sound h.order (Tag.sorted h.cell)
        (centered (t.regular g).1 a) (centered (t.regular g).2.2.1 b)
        (segment_profile h.mono h.order) m h.limits.order
    have k := x.mono₂ y (f := fun i j => L.band g t i j + t.due g i j)
        (g := fun i j => travel s (coord i) (coord j) +
            weight i j * (2*reserve L.mesh p.signal a b) +
            L.leftPay g t p.signal a b i j + L.rightPay g t p.signal a b i j +
            leftBonus g t a + rightBonus g t b) (h.fee c)
    have q : x.two y weight = mass a b := h.average
    have eq : ∀ u : ℝ, x.two y (fun _ _ => u) = u := by
        intro u
        simp only [two,Draw.const]
    rw [add₂,add₂,add₂,add₂,add₂,add₂,mul₂,q,eq,eq] at k
    have z : h.pop.leftBill p.receiver + h.pop.rightBill p.receiver = h.pop.area p.receiver :=
        (pop_support h.mono h.order).bills r.moderate
    rw [h.cost_eq r]
    unfold left right Tag.expect
    unfold s x y at k
    unfold signal at *
    linarith only [v,k,z]

end Slot
end Shape

end

end Witsenhausen.Anchor
