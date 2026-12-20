import Discharge.ShapeCert.Trials.Packets

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape Detail

/-- A compact quote is all that needs to leave the checker. -/
structure BidLine where
    base : ℤ
    rate : ℤ
    left : Bin → ℤ
    right : Bin → ℤ

noncomputable def BidLine.asQuote (B : BidLine) : Quote :=
    ⟨B.base / (2 ^ 44 : ℝ), B.rate / (2 ^ 44 : ℝ),
        fun i => B.left i / (2 ^ 30 : ℝ), fun i => B.right i / (2 ^ 30 : ℝ)⟩

structure Summary where
    atom : ℤ
    gain : ℤ
    loss : ℤ
    cost : ℤ

namespace Summary

variable (s : Summary) (x : Detail)

def offset (i : Bin) := 2 ^ 56 * (2 ^ 21 * x.atom i - s.atom)

def adjustment (i : Bin) := 2 * 81920 * (2 ^ 21 * x.gain i - s.gain) - s.offset x i

def size (v : Bin → ℤ) := Blocks.bins (fun i => binSize i * v i)

def costOf := size fun i => s.offset x i ^ 2 + s.adjustment x i ^ 2

def checks (p : Bin → ℤ) (i : Bin) : Bool :=
    let z := s.adjustment x i
    decide (|z| ≤ 16 * unit ∧ p i = ((s.offset x i - z) * 2 ^ 30 + unit / 2) / unit)

structure Valid (p : Bin → ℤ) : Prop where
    avg : s.atom = size x.atom
    grad : s.gain = size x.gain
    val : s.loss = size x.loss
    charge : s.cost = s.costOf x
    projection : Blocks.verify (s.checks x p) = true

theorem size_eq (g : Bin → ℤ) : size g = tally g := Blocks.bins_eq _

variable {s x} {p : Bin → ℤ}

theorem Valid.totals (v : s.Valid x p) :
        s.atom = tally x.atom ∧ s.gain = tally x.gain ∧ s.loss = tally x.loss ∧
        s.cost = x.cost := by
    have a := v.avg.trans (size_eq _)
    have g := v.grad.trans (size_eq _)
    refine ⟨a, g, v.val.trans (size_eq _), ?_⟩
    rw [v.charge, costOf, size_eq]
    simp only [offset, adjustment, a, g]
    rfl

theorem Valid.vector (v : s.Valid x p) : x.Small ∧ p = x.component := by
    have h (i : Bin) : |x.residual i| ≤ 16 * unit ∧ p i = x.component i := by
        have e := Blocks.verify_ok v.projection i
        simp only [checks, decide_eq_true_eq, adjustment, offset, v.totals.1,
            v.totals.2.1] at e
        exact e
    exact ⟨fun i => (h i).1, funext fun i => (h i).2⟩

end Summary

namespace BidLine

variable (B : BidLine) (x y : Detail) (l r : Summary)

def priceOK : Bool :=
    let q := x.share * l.gain
    let d := r.atom - l.atom
    let n := (x.share * l.loss + y.share * r.loss) * 4 * 81920 ^ 2 * 2 ^ 98 -
        x.share * l.cost - y.share * r.cost + q * d * 4 * unit
    decide (B.base = tick ((10 ^ 15 * n - 121000 * priceDen) * lengthDen -
        2 * |d| * priceDen) (10 ^ 15 * priceDen * lengthDen) ∧
        B.rate = -tick (-(10 ^ 15 * q + 2 * rateDen)) (10 ^ 15 * rateDen))

theorem decode (hl : l.Valid x B.left) (hr : r.Valid y B.right)
        (prices : B.priceOK x y l r = true) :
        B.asQuote = rounded x y := by
    obtain ⟨a, b, c, d⟩ := hl.totals
    obtain ⟨s, _, u, t⟩ := hr.totals
    simp only [priceOK, decide_eq_true_eq, a, b, c, d, s, u, t] at prices
    unfold asQuote
    rw [prices.1, prices.2, hl.vector.2, hr.vector.2]
    rfl

theorem below {T : Columns} {P : Trial} {d : Capture} {j : TrialIndex}
        (ok : P.Valid T (Fixed.left d j) (Fixed.right d j) (origin d j true) (origin d j false))
        (hl : l.Valid (first d j P.l P.w) B.left)
        (hr : r.Valid (second d j P.r P.w) B.right)
        (prices : B.priceOK (first d j P.l P.w) (second d j P.r P.w) l r = true) :
        B.asQuote.Below (recorded d.book j) := by
    rw [B.decode _ _ _ _ hl hr prices]
    exact ok.below hl.vector.1 hr.vector.1

end BidLine

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed