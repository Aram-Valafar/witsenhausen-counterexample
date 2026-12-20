import Discharge.ShapeCert.Trials.Sheets

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

open Shape Fields

def zeroPrice : PriceData := ⟨65536 * packedWeights, fill 76 1024 65536, 0⟩

theorem weight_max (i : Bin) : field packedWeights i.val ≤ 2 ^ 21 := by
    have h : binSize i ≤ 2 ^ 21 := by
        rw [← rank_total]
        exact Finset.single_le_sum (f := binSize) (fun j _ => by
            rw [← weight_at]
            exact Int.natCast_nonneg _) (Finset.mem_univ i)
    rw [← weight_at] at h
    exact_mod_cast h

theorem zeroPrice_valid : zeroPrice.Valid (fun _ => 0) := by
    constructor
    · apply Blocks.check_intro
      intro j _ _
      let i := Blocks.index j
      have m (k : ℕ) (hk : k < 1024) : 65536 * slot 76 packedWeights k < 2 ^ 76 := by
          have b : slot 76 packedWeights k ≤ 2 ^ 21 := weight_max ⟨k,hk⟩
          omega
      have a : (field zeroPrice.weighted i.val : ℤ) = binSize i * 65536 := by
          change (slot 76 (65536 * packedWeights) i.val : ℤ) = _
          rw [slot_scale m i.isLt, Nat.cast_mul, Nat.cast_ofNat, mul_comm, ← weight_at]
          rfl
      have b : field zeroPrice.reverse (1023-i.val) = 65536 :=
          slot_fill (by decide) (by decide) (by omega)
      change matchPrice zeroPrice (fun _ => 0) i = true
      simp only [matchPrice, zero_add, a, b, Nat.cast_ofNat, decide_eq_true_eq]
      decide
    simp [zeroPrice, Summary.size_eq, tally]

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit