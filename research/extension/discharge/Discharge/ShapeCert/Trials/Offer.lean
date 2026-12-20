import Discharge.ShapeCert.Trials.VectorFee
import Discharge.ShapeCert.Trials.Leading

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

open Shape Recurrence

/-- The transient arrays are checked only once. All future ticks reuse
the two packed vectors and the intercept and slope of their common line. -/
structure Offer where
    idx : TrialIndex
    data : ℕ → ℕ

namespace Offer

variable (o : Offer)

def bid : BidLine :=
    ⟨scalar o.data 0, scalar o.data 1, readVector (o.data 2), readVector (o.data 3)⟩

def l := Proposal.summary o.data 4
def r := Proposal.summary o.data 8

noncomputable def x := Fixed.left capture o.idx
noncomputable def y := Fixed.right capture o.idx
noncomputable def a := origin capture o.idx true
noncomputable def b := origin capture o.idx false

def reverseBase := scalar o.data 29
def reverseSlope := scalar o.data 30

def packet (n : ℕ) : Packet :=
    ⟨scalar o.data n, scalar o.data (n+1), shared,
        scalar o.data (n+2), scalar o.data (n+3)⟩

def check : Check :=
    ⟨Proposal.forward o.data 12, Proposal.forward o.data 14,
        Proposal.prediction o.data 16, Proposal.prediction o.data 17, Proposal.prediction o.data 18,
        o.packet 21, o.packet 25, Proposal.samples o.data 19, Proposal.samples o.data 20⟩

noncomputable def first := o.check.lData capture o.idx
noncomputable def second := o.check.rData capture o.idx

structure Passed : Prop where
    full : o.check.Valid factors o.x o.y o.a o.b
    left : o.l.Valid o.first o.bid.left
    right : o.r.Valid o.second o.bid.right
    fee : o.bid.priceOK o.first o.second o.l o.r = true
    one : vectorOK (o.data 2) = true
    two : vectorOK (o.data 3) = true

structure Reflected : Prop where
    large : 3770 < o.idx.1.val
    l : (5 * o.l.gain) % 2 ^ 21 ≠ 0
    r : (5 * o.r.gain) % 2 ^ 21 ≠ 0
    fee : (flipBid o.reverseBase o.reverseSlope o.bid).priceOK
        (o.check.mirror.lData capture (opposite o.idx))
        (o.check.mirror.rData capture (opposite o.idx))
        (flipSummary o.r) (flipSummary o.l) = true

def packed (n : ℤ) : Pair :=
    packedPair n o.bid (vectorData (o.data 2)) (vectorData (o.data 3))
        o.reverseBase o.reverseSlope

def compact (n base slope : ℤ) : Pair := ⟨n, base, slope, o.data 2, o.data 3⟩

theorem valid {n base slope : ℤ}
        (h : o.Passed) (t : o.Reflected) (e : capture.share o.idx.1 = n)
        (b : (o.packed n).base = base) (s : (o.packed n).slope = slope) :
        (o.compact n base slope).Valid o.idx := by
    have u : o.compact n base slope = o.packed n := by
        rw [← b, ← s]
        rfl
    rw [u]
    have w := Check.Valid.at_trial (d := capture) (j := o.idx) h.full
    apply packedPair_valid (w.bid o.bid o.l o.r h.left h.right h.fee)
        (w.flipped t.large h.left h.right t.l t.r t.fee) e
    · exact vector_valid h.one
    exact vector_valid h.two

end Offer

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit