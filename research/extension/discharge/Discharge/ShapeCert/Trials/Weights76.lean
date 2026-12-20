import Discharge.ShapeCert.Trials.Clip
import Discharge.ShapeCert.Trials.ZeroPrice

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields

open Shape

def plane (k : ℕ) :=
    (2 ^ 18 - 1) * pick 76 1024 k 1 packedWeights

def weight (x : ℕ) : ℕ → ℕ
    | 0 => 0
    | k+1 => weight x k + 2 ^ k * (x &&& plane k)

variable {x i k : ℕ}

private theorem select_eq (h : slot 76 x i < 2 ^ 18) (hi : i < 1024) (hk : k < 22) :
        slot 76 (x &&& plane k) i =
        slot 76 packedWeights i / 2 ^ k % 2 * slot 76 x i := by
    have m (j : ℕ) (hj : j < 1024) :
            (2 ^ 18 - 1) * slot 76 (pick 76 1024 k 1 packedWeights) j < 2 ^ 76 := by
        rw [slot_pick (by omega) (by decide) hj]
        omega
    rw [plane, slot_and, slot_scale m hi, slot_pick (by omega) (by decide) hi, pow_one]
    rcases Nat.mod_two_eq_zero_or_one (slot 76 packedWeights i / 2 ^ k) with a | a
    · rw [a, mul_zero, Nat.and_zero, zero_mul]
    rw [a, mul_one, one_mul, Nat.and_two_pow_sub_one_eq_mod, Nat.mod_eq_of_lt h]

private theorem succ_digit (w k : ℕ) :
        w % 2 ^ k + 2 ^ k * (w / 2 ^ k % 2) = w % 2 ^ (k+1) := by
    rw [pow_succ]
    have e := Nat.mod_add_div (w % (2 ^ k * 2)) (2 ^ k)
    rw [Nat.mod_mod_of_dvd _ (dvd_mul_right _ _), Nat.mod_mul_right_div_self] at e
    exact e

theorem weight_at_stage (h : ∀ j < 1024, slot 76 x j < 2 ^ 18) (hi : i < 1024)
        (hk : k ≤ 22) :
        slot 76 (weight x k) i = slot 76 packedWeights i % 2 ^ k * slot 76 x i := by
    induction k generalizing i with
    | zero => rw [pow_zero, Nat.mod_one, zero_mul, weight]; simp [slot]
    | succ k ih =>
        have m (j : ℕ) (hj : j < 1024) :
                2 ^ k * slot 76 (x &&& plane k) j < 2 ^ 76 := by
            rw [select_eq (h j hj) hj (by omega)]
            have a : slot 76 packedWeights j / 2 ^ k % 2 * slot 76 x j ≤ 2 ^ 18 :=
                (Nat.mul_le_mul (Nat.le_of_lt_succ (Nat.mod_lt _ (by decide))) (h j hj).le)
                    |>.trans (by norm_num)
            exact (Nat.mul_le_mul (Nat.pow_le_pow_right (by decide) (by omega : k ≤ 22))
                a).trans_lt (by decide)
        have w (j : ℕ) (hj : j < 1024) :
                slot 76 (weight x k) j + slot 76 (2 ^ k * (x &&& plane k)) j < 2 ^ 76 := by
            rw [ih hj (by omega), slot_scale m hj, select_eq (h j hj) hj (by omega),
                ← mul_assoc, ← add_mul, succ_digit]
            apply (Nat.mul_le_mul (Nat.le_of_lt (Nat.mod_lt _ (Nat.two_pow_pos _)))
                (h j hj).le).trans_lt
            exact (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hk)).trans_lt
                (by decide)
        rw [weight, slot_add w hi, ih hi (by omega), slot_scale m hi,
            select_eq (h i hi) hi (by omega), ← mul_assoc, ← add_mul, succ_digit]

private theorem bound :
        Blocks.verify (fun i => decide (field packedWeights i.val < 2 ^ 12)) = true := by
    decide +kernel

theorem field_weight {v : Bin → ℕ} (hv : ∀ i, field x i.val = v i)
        (h : ∀ i, v i < 2 ^ 18) (i : Bin) :
        (field (weight x 12) i.val : ℤ) = binSize i * (v i : ℤ) := by
    have e (j : ℕ) (hj : j < 1024) : slot 76 x j < 2 ^ 18 :=
        (hv ⟨j, hj⟩).trans_lt (h _)
    have b : field packedWeights i.val < 2 ^ 12 :=
        of_decide_eq_true (Blocks.verify_ok bound i)
    have u : field (weight x 12) i.val = field packedWeights i.val % 2 ^ 12 *
            field x i.val := weight_at_stage e i.isLt (by decide)
    rw [u, Nat.mod_eq_of_lt b, hv, Nat.cast_mul, weight_at]

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields