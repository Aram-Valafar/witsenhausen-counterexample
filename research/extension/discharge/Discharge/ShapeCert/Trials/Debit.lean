import Discharge.ShapeCert.Trials.Invoice
import Discharge.ShapeCert.Trials.Inner

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Shape Packed

namespace Debit

/-- One weighted packed price vector serves both its square and all
the dot products with quoted sensitivities. -/
def radix : ℕ := 2 ^ 76

def field (x i : ℕ) := (x >>> (76 * i)) % radix

def inner (x y : ℕ) :=
    (((x % 2 ^ (76 * 1024)) * y) >>> (76 * 1023)) % radix

theorem field_eq (x i : ℕ) : field x i = digit radix x i := by
    rw [field, digit, Nat.shiftRight_eq_div_pow, radix, pow_mul]

theorem inner_eq (x y : ℕ) : inner x y = dot radix 1023 (x % radix ^ 1024) y := by
    simp only [inner, dot, digit, Nat.shiftRight_eq_div_pow, radix, pow_mul]

noncomputable def reals (k : ℕ) (v : Bin → ℤ) (i : Bin) := (v i : ℝ) / 2 ^ k

private theorem weights (i : Bin) : rankMesh.m.w i = (binSize i : ℝ) / 2 ^ 21 := by
    change Shape.rank (i.val + 1) - Shape.rank i.val = _
    rw [Shape.rank, Shape.rank, binSize]
    push_cast
    ring

theorem mean_eq (k : ℕ) (v : Bin → ℤ) :
        priceMean (reals k v) = (Summary.size v : ℝ) / (2 ^ 21 * 2 ^ k) := by
    rw [Summary.size_eq, tally, priceMean, Int.cast_sum, Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    rw [reals, weights, Int.cast_mul, div_mul_div_comm]

structure PriceData where
    weighted : ℕ
    reverse : ℕ
    total : ℤ

structure VectorData where
    reverse : ℕ
    total : ℤ

def matchPrice (p : PriceData) (v : Bin → ℤ) (i : Bin) : Bool :=
    let e := v i + 65536
    decide ((field p.weighted i.val : ℤ) = binSize i * e ∧
        (field p.reverse (1023 - i.val) : ℤ) = e ∧ e ≤ 2 ^ 17)

def matchVector (p : VectorData) (v : Bin → ℤ) (i : Bin) : Bool :=
    let e := v i + 2 ^ 35
    decide ((field p.reverse (1023 - i.val) : ℤ) = e ∧ e ≤ 2 ^ 36)

structure PriceData.Valid (p : PriceData) (v : Bin → ℤ) : Prop where
    packed : Blocks.verify (matchPrice p v) = true
    total : p.total = Summary.size v

structure VectorData.Valid (p : VectorData) (v : Bin → ℤ) : Prop where
    packed : Blocks.verify (matchVector p v) = true
    total : p.total = Summary.size v

private theorem allDigits {x r : ℕ} (ok : ∀ i : Bin, (field x (1023 - i.val) : ℤ) ≤ r) :
        ∀ j ≤ 1023, digit radix x j ≤ r := by
    intro j hj
    have e := ok ⟨1023 - j, by omega⟩
    change (field x (1023 - (1023 - j)) : ℤ) ≤ r at e
    rw [Nat.sub_sub_self hj, field_eq] at e
    exact_mod_cast e

variable {p : PriceData} {q : VectorData} {v w : Bin → ℤ}

theorem PriceData.Valid.facts (e : p.Valid v) :
        Price radix p.weighted (reals 18 v) ∧
        Vector radix p.reverse (2 ^ 17) (2 ^ 18) 0.25 (reals 18 v) := by
    have h (i : Bin) := Blocks.verify_ok e.packed i
    simp only [matchPrice, decide_eq_true_eq] at h
    refine ⟨⟨?_, ?_⟩, ⟨?_, allDigits ?_, by positivity⟩⟩
    · intro i
      have a := congrArg (Int.cast (R := ℝ)) (h i).1
      push_cast at a
      rw [← field_eq, a, weights, reals]
      ring
    · intro i
      have a : (v i : ℝ) + 65536 ≤ 2 ^ 17 := by exact_mod_cast (h i).2.2
      rw [reals]
      linarith only [a]
    · intro i
      have a := congrArg (Int.cast (R := ℝ)) (h i).2.1
      push_cast at a
      rw [← field_eq, a, reals]
      ring
    intro i
    rw [(h i).2.1]
    exact_mod_cast (h i).2.2

theorem VectorData.Valid.facts (e : q.Valid w) :
        Vector radix q.reverse (2 ^ 36) (2 ^ 30) 32 (reals 30 w) := by
    have h (i : Bin) := Blocks.verify_ok e.packed i
    simp only [matchVector, decide_eq_true_eq] at h
    refine ⟨?_, allDigits ?_, by positivity⟩
    · intro i
      have a := congrArg (Int.cast (R := ℝ)) (h i).1
      push_cast at a
      rw [← field_eq, a, reals]
      ring
    intro i
    rw [(h i).1]
    exact_mod_cast (h i).2

def square (p : PriceData) : ℤ :=
    ↑(inner p.weighted p.reverse) - 2 ^ 17 * p.total - 2 ^ 53

def dotCost (p : PriceData) (q : VectorData) : ℤ :=
    ↑(inner p.weighted q.reverse) - 2 ^ 35 * p.total - 2 ^ 16 * q.total - 2 ^ 72

def cost (p : PriceData) (q : VectorData) := dotCost p q + 2 ^ 13 * square p

theorem PriceData.Valid.square_eq (e : p.Valid v) :
        priceSquare (reals 18 v) = square p / (2 ^ 57 : ℝ) := by
    have h := Packed.cross_eq (by decide : 1 < radix) e.facts.1 e.facts.2 (by decide)
    unfold priceSquare
    simp only [sq]
    rw [← h, Packed.cross, mean_eq, ← e.total, square, inner_eq]
    push_cast
    ring

theorem cost_eq (e : p.Valid v) (g : q.Valid w) {s : ℝ} (hs : 0 < s) :
        debit (rankMesh.m.scaleBy hs) (reals 30 w) (reals 18 v) =
            s * (cost p q / (2 ^ 69 : ℝ)) := by
    rw [debit_eq hs (by decide : 1 < radix) e.facts.1 g.facts (by decide),
        Packed.cross, e.square_eq, mean_eq, mean_eq, ← e.total, ← g.total, cost, dotCost, inner_eq]
    push_cast
    ring

structure Rate where
    share : ℤ
    base : ℤ
    slope : ℤ

def billed (n : ℤ) (B : BidLine) (l r : PriceData) (x y : VectorData) : Rate :=
    ⟨n, 2 ^ 49 * B.base - n * cost l x - (2 ^ 24 - n) * cost r y, 2 ^ 49 * B.rate⟩

structure Rate.Valid (u : Rate) (b : Book Bin) (e : Prices) (j : TrialIndex) : Prop where
    share : b.knot j.1 = u.share
    lower : ∀ d ∈ Set.Icc (5 : ℝ) 10,
        (u.base : ℝ) / 2 ^ 93 - u.slope / (2 ^ 93 : ℝ) * d ≤
            b.value rankMesh.m j e.bid.left e.bid.right d

theorem billed_valid {n : ℤ} {B : BidLine} {l r : PriceData} {x y : VectorData}
        {b : Book Bin} {e : Prices} {j : TrialIndex}
        (line : B.asQuote.Below (recorded b j)) (c : e.bid.capped) (h : b.knot j.1 = n)
        (hl : l.Valid e.left) (hr : r.Valid e.right)
        (hx : x.Valid B.left) (hy : y.Valid B.right) :
        (billed n B l r x y).Valid b e j := by
    refine ⟨h, ?_⟩
    intro d hd
    apply le_trans _ (quoted_le (c := fun _ => B.asQuote) c line
        (by linarith only [hd.1] : 0 ≤ d))
    change _ ≤ (B.base : ℝ) / 2 ^ 44 - B.rate / (2 ^ 44 : ℝ) * d -
        debit (rankMesh.m.scaleBy (b.first_pos j)) (reals 30 B.left) (reals 18 e.left) -
        debit (rankMesh.m.scaleBy (b.second_pos j)) (reals 30 B.right) (reals 18 e.right)
    rw [cost_eq hl hx, cost_eq hr hy, Book.share, h]
    unfold billed
    dsimp only
    push_cast
    exact le_of_eq (by ring)

end Debit

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed