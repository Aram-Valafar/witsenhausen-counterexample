import Discharge.ShapeCert.Trials.Cash
import Discharge.ShapeCert.Trials.Fields

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

open Shape Packed Fields

set_option maxRecDepth 16384
set_option maxHeartbeats 4000000

open Lean Elab Term in
elab "binWeights%" : term => do
    let mut result := 0
    for i in [0:1024] do
        let j := Blocks.index i
        result := result + ((binSize j).toNat <<< (76 * i))
    return mkRawNatLit result

def packedWeights : ℕ := binWeights%

private theorem weights_equal :
        Blocks.verify (fun i => decide ((field packedWeights i.val : ℤ) = binSize i)) = true := by
    decide +kernel

theorem weight_at (i : Bin) : (field packedWeights i.val : ℤ) = binSize i :=
    of_decide_eq_true (Blocks.verify_ok weights_equal i)

theorem rank_total : (∑ i : Bin, binSize i) = 2 ^ 21 := by
    have h : (∑ i : Bin, rankMesh.m.w i) = 1 := rankMesh.unit
    have e (i : Bin) : rankMesh.m.w i = (binSize i : ℝ) / 2 ^ 21 := by
        change Shape.rank (i.val + 1) - Shape.rank i.val = _
        rw [Shape.rank, Shape.rank, binSize]
        push_cast
        ring
    simp only [e, ← Finset.sum_div, div_eq_iff (by positivity : (2 : ℝ) ^ 21 ≠ 0),
        one_mul] at h
    exact_mod_cast h

theorem totals {v : Bin → ℤ} {x r z : ℕ}
        (bound : ∀ j ≤ 1023, field x j ≤ r) (hr : r ≤ 2 ^ 36)
        (fields : ∀ i, (field x (1023 - i.val) : ℤ) = v i + z) :
        (inner packedWeights x : ℤ) - 2 ^ 21 * z = Summary.size v := by
    let f (i : Bin) := field packedWeights i.val
    have sum : ∑ i, f i = 2 ^ 21 := by
        apply Int.ofNat_inj.mp
        simp only [Nat.cast_sum, f, weight_at, rank_total, Nat.cast_pow, Nat.cast_ofNat]
    have eq : packedWeights % radix ^ 1024 = pack radix f := by
        simp only [pack, f, field_eq, unpack]
    have lim : (∑ i, f i) * r < radix := by
        rw [sum]
        exact (Nat.mul_le_mul_left _ hr).trans_lt (by decide)
    rw [inner_eq, eq, dot_eq (by decide) f (fun j hj => (field_eq _ _ ▸ bound j hj)) lim,
        Nat.cast_sum, Summary.size_eq, tally]
    simp only [f, Nat.cast_mul, ← field_eq, weight_at, fields, mul_add,
        Finset.sum_add_distrib, ← Finset.sum_mul]
    rw [rank_total, add_sub_cancel_right]

def readVector (x : ℕ) (i : Bin) := (field x (1023 - i.val) : ℤ) - 2 ^ 35

def vectorData (x : ℕ) : VectorData :=
    ⟨x, ↑(inner packedWeights x) - 2 ^ 21 * (↑((2 : ℕ) ^ 35) : ℤ)⟩

def vectorOK (x : ℕ) : Bool :=
    Nat.beq (x &&& fill 76 1024 (2 ^ 36 - 1)) x

theorem vector_valid {x : ℕ} (h : vectorOK x = true) : (vectorData x).Valid (readVector x) := by
    have e := Nat.eq_of_beq_eq_true h
    have b (j : ℕ) (hj : j ≤ 1023) : field x j ≤ 2 ^ 36 := by
        change slot 76 x j ≤ 2 ^ 36
        rw [← e, slot_and, slot_fill (by decide) (by decide) (by omega)]
        exact Nat.and_le_right.trans (by omega)
    constructor
    · apply Blocks.check_intro
      intro j _ _
      let i := Blocks.index j
      change matchVector (vectorData x) (readVector x) i = true
      simp only [matchVector, vectorData, readVector, sub_add_cancel, decide_eq_true_eq,
          true_and]
      exact_mod_cast b _ (Nat.sub_le _ _)
    apply totals b le_rfl
    intro i
    simp only [readVector, Nat.cast_pow, Nat.cast_ofNat, sub_add_cancel]
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit