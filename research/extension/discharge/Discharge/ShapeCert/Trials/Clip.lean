import Discharge.ShapeCert.Trials.Weave

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields

open Packed

def minus (x y : ℕ) := x % (2 ^ 76)^1024 - y % (2 ^ 76)^1024

variable {x y i r : ℕ}

theorem slot_minus (h : ∀ j < 1024, slot 76 y j ≤ slot 76 x j) (hi : i < 1024) :
        slot 76 (minus x y) i = slot 76 x i - slot 76 y i := by
    let f := fun j => slot 76 x j - slot 76 y j
    have e : put 76 1024 f + put 76 1024 (slot 76 y) = put 76 1024 (slot 76 x) := by
        rw [put, put, put, ← Finset.sum_add_distrib]
        apply Finset.sum_congr rfl
        intro j hj
        rw [← add_mul, show f j + slot 76 y j = slot 76 x j from
            Nat.sub_add_cancel (h j (Finset.mem_range.mp hj))]
    rw [minus, ← put_slot, ← put_slot, ← e, Nat.add_sub_cancel,
        slot_put (fun j _ => lt_of_le_of_lt (Nat.sub_le _ _) (slot_lt _ _ _)) hi]

def cut (x r : ℕ) :=
    let z := x + fill 76 1024 (2 ^ 19 - r)
    z &&& ((2 ^ 19 - 1) * pick 76 1024 19 1 z)

theorem slot_cut (bound : ∀ j < 1024, slot 76 x j < 2 ^ 19)
        (hr : r ≤ 2 ^ 19) (hi : i < 1024) :
        slot 76 (cut x r) i = slot 76 x i - r := by
    let z := x + fill 76 1024 (2 ^ 19 - r)
    have u (j : ℕ) (hj : j < 1024) : slot 76 (fill 76 1024 (2 ^ 19 - r)) j = 2 ^ 19 - r :=
        slot_fill (by decide) (by omega) hj
    have d (j : ℕ) (hj : j < 1024) :
            slot 76 x j + slot 76 (fill 76 1024 (2 ^ 19 - r)) j < 2 ^ 76 := by
        rw [u j hj]
        have w := bound j hj
        omega
    have m (j : ℕ) (hj : j < 1024) :
            (2 ^ 19 - 1) * slot 76 (pick 76 1024 19 1 z) j < 2 ^ 76 := by
        rw [slot_pick (by decide) (by decide) hj]
        omega
    change slot 76 (z &&& _) i = _
    rw [slot_and, slot_scale m hi, slot_pick (by decide) (by decide) hi]
    unfold z
    rw [slot_add d hi, u i hi]
    have a := bound i hi
    by_cases e : r ≤ slot 76 x i
    · rw [show (slot 76 x i + (2 ^ 19 - r)) / 2 ^ 19 % 2 ^ 1 = 1 by omega,
          mul_one, Nat.and_two_pow_sub_one_eq_mod]
      omega
    rw [show (slot 76 x i + (2 ^ 19 - r)) / 2 ^ 19 % 2 ^ 1 = 0 by omega,
        mul_zero, Nat.and_zero]
    omega

def clip (x : ℕ) := minus (cut x 65536) (cut x 196608)

theorem slot_clip (bound : ∀ j < 1024, slot 76 x j < 2 ^ 19) (hi : i < 1024) :
        (slot 76 (clip x) i : ℤ) =
        max (-65536) (min 65536 ((slot 76 x i : ℤ) - 131072)) + 65536 := by
    have h (j : ℕ) (hj : j < 1024) : slot 76 (cut x 196608) j ≤ slot 76 (cut x 65536) j := by
        rw [slot_cut bound (by decide) hj, slot_cut bound (by decide) hj]
        omega
    rw [clip, slot_minus h hi, slot_cut bound (by decide) hi, slot_cut bound (by decide) hi]
    omega
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields