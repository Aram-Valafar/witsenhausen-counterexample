import Discharge.ShapeCert.Trials.Offer

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

open Shape Recurrence

namespace Offer

variable (o : Offer)

structure Centered : Prop where
    index : o.idx.1.val = 3770
    base : o.reverseBase = o.bid.base
    slope : o.reverseSlope = o.bid.rate
    vectors : Blocks.verify (fun i => decide (o.bid.left i = -o.bid.right i.rev)) = true

private theorem symmetry (t : o.Centered) :
        flipBid o.reverseBase o.reverseSlope o.bid = o.bid := by
    have l (i : Bin) : o.bid.left i = -o.bid.right i.rev :=
        of_decide_eq_true (Blocks.verify_ok t.vectors i)
    have r (i : Bin) : o.bid.right i = -o.bid.left i.rev := by
        rw [l, Fin.rev_rev, neg_neg]
    rw [flipBid, t.base, t.slope, ← funext l, ← funext r]

theorem centered_valid {n base slope : ℤ}
        (h : o.Passed) (t : o.Centered) (e : capture.share o.idx.1 = n)
        (b : (o.packed n).base = base) (s : (o.packed n).slope = slope) :
        (o.compact n base slope).Valid o.idx := by
    have u : o.compact n base slope = o.packed n := by
        rw [← b, ← s]
        rfl
    have eq : opposite o.idx = o.idx := by
        refine Prod.ext ?_ rfl
        apply Fin.ext
        simp only [opposite, Fin.val_rev, t.index]
    have w := Check.Valid.at_trial (d := capture) (j := o.idx) h.full
    have line := w.bid o.bid o.l o.r h.left h.right h.fee
    rw [u]
    apply packedPair_valid line _ e (vector_valid h.one) (vector_valid h.two)
    rw [o.symmetry t, eq]
    exact line

end Offer
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit