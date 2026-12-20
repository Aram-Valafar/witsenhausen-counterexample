import Discharge.ShapeCert.Trials.ReadFee
import Discharge.ShapeCert.Trials.Reflection

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

open Shape Recurrence

def PriceData.charge (p : PriceData) : Charge :=
    ⟨p.weighted, 2 ^ 13 * square p - 2 ^ 35 * p.total - 2 ^ 72⟩

def Charge.Valid (q : Charge) (e : Bin → ℤ) : Prop :=
    ∃ p : PriceData, p.Valid e ∧ p.charge = q

def Pair.Valid (q : Pair) (k : TrialIndex) : Prop :=
    ∀ j a b, Charge.Valid a (capture.price j).left → Charge.Valid b (capture.price j).right →
        Paired (q.bill a b) j k

def chargeSum (n : ℤ) (a b : PriceData) (x y : VectorData) :=
    n * cost a x + (2 ^ 24 - n) * cost b y

def rawRate (s u v : ℤ) : Rate := ⟨s, 2 ^ 49 * u, 2 ^ 49 * v⟩

def Rate.discount (u : Rate) (z : ℤ) : Rate := ⟨u.share, u.base - z, u.slope⟩

theorem Rate.Refines.discount {u v : Rate} (h : u.Refines v) (z : ℤ) :
        (u.discount z).Refines (v.discount z) := by
    simp only [Refines, Rate.discount, atDistance] at h ⊢
    omega

def packedPair (n : ℤ) (B : BidLine) (x y : VectorData) (u v : ℤ) : Pair :=
    let q := secant (rawRate n B.base B.rate) (rawRate (2 ^ 24 - n) u v)
    ⟨n, q.base + 2 ^ 16 * (n * x.total + (2 ^ 24 - n) * y.total),
        q.slope, x.reverse, y.reverse⟩

theorem packedPair_bill (n : ℤ) (B : BidLine) (x y : VectorData) (u v : ℤ)
        (a b : PriceData) :
        (packedPair n B x y u v).bill a.charge b.charge =
        (secant (rawRate n B.base B.rate) (rawRate (2 ^ 24 - n) u v)).discount
            (chargeSum n a b x y) := by
    unfold Pair.bill packedPair Pair.price Rate.discount chargeSum PriceData.charge cost dotCost
    dsimp only
    congr 1
    ring

def turn (e : Bin → ℤ) (i : Bin) := -e i.rev

theorem bid_turn (j : ℤ) :
        (capture.price (-j)).left = turn (capture.price j).right ∧
        (capture.price (-j)).right = turn (capture.price j).left := by
    constructor <;> funext i <;> simp only [turn, Capture.price, Int.natAbs_neg, Fin.rev_rev]
    all_goals split_ifs <;> omega

private theorem debit_turn {s : ℝ} (hs : 0 < s) (x e : Bin → ℤ) :
        debit (rankMesh.m.scaleBy hs) (reals 30 (turn x)) (reals 18 (turn e)) =
        debit (rankMesh.m.scaleBy hs) (reals 30 x) (reals 18 e) := by
    have mass (i : Bin) : rankMesh.m.w i = (binSize i : ℝ) / 2 ^ 21 := by
        change Shape.rank (i.val + 1) - Shape.rank i.val = _
        rw [Shape.rank, Shape.rank, binSize]
        push_cast
        ring
    rw [debit, debit]
    conv => rhs; rw [← Equiv.sum_comp Fin.revPerm]
    apply Finset.sum_congr rfl
    intro i _
    simp only [Weights.scaleBy, reals, turn, Fin.revPerm_apply, mass, size_reversed i,
        Int.cast_neg]
    ring

private theorem dual_quote {n u v : ℤ} {B : BidLine} {x y : VectorData}
        {a b : PriceData} {j : ℤ} {k : TrialIndex}
        (line : (flipBid u v B).asQuote.Below (recorded capture.book (opposite k)))
        (share : capture.book.knot k.1 = n)
        (hl : a.Valid (capture.price j).left) (hr : b.Valid (capture.price j).right)
        (hx : x.Valid B.left) (hy : y.Valid B.right) :
        ((rawRate (2 ^ 24 - n) u v).discount (chargeSum n a b x y)).Valid
            capture.book (capture.price (-j)) (opposite k) := by
    have e := (share_opposite k).trans (congrArg (2 ^ 24 - ·) share)
    refine ⟨e, ?_⟩
    intro d hd
    apply le_trans _ (quoted_le (c := fun _ => (flipBid u v B).asQuote)
        (capture.price_capped (-j)) line (by linarith only [hd.1] : 0 ≤ d))
    change _ ≤ (u : ℝ) / 2 ^ 44 - v / (2 ^ 44 : ℝ) * d -
        debit (rankMesh.m.scaleBy (capture.book.first_pos (opposite k)))
            (reals 30 (turn B.right)) (reals 18 (capture.price (-j)).left) -
        debit (rankMesh.m.scaleBy (capture.book.second_pos (opposite k)))
            (reals 30 (turn B.left)) (reals 18 (capture.price (-j)).right)
    rw [(bid_turn j).1, (bid_turn j).2, debit_turn, debit_turn, cost_eq hr hy,
        cost_eq hl hx, Book.share, e]
    simp only [Rate.discount, rawRate, chargeSum]
    push_cast
    exact le_of_eq (by ring)

theorem packedPair_valid {n u v : ℤ} {B : BidLine} {x y : VectorData} {k : TrialIndex}
        (line : B.asQuote.Below (recorded capture.book k))
        (mirror : (flipBid u v B).asQuote.Below (recorded capture.book (opposite k)))
        (share : capture.book.knot k.1 = n) (hx : x.Valid B.left) (hy : y.Valid B.right) :
        (packedPair n B x y u v).Valid k := by
    rintro j _ _ ⟨a, hl, rfl⟩ ⟨b, hr, rfl⟩
    rw [packedPair_bill]
    obtain ⟨one, two⟩ := secant_le (rawRate n B.base B.rate) (rawRate (2 ^ 24 - n) u v)
    have eq : billed n B a b x y = (rawRate n B.base B.rate).discount
            (chargeSum n a b x y) := by
        simp only [billed, Rate.discount, rawRate, chargeSum, sub_add_eq_sub_sub]
    have A := billed_valid line (capture.price_capped j) share hl hr hx hy
    rw [eq] at A
    have C := dual_quote mirror share hl hr hx hy
    exact ⟨A.weaken share (one.discount _),
        C.weaken ((share_opposite k).trans (congrArg (2 ^ 24 - ·) share)) (two.discount _)⟩

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit