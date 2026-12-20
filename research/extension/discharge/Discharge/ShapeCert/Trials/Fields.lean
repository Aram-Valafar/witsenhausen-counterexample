import Discharge.ShapeCert.Trials.Debit

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields

open Shape Packed

def slot (width x i : ℕ) := (x >>> (width * i)) % 2 ^ width

theorem slot_eq (w x i : ℕ) : slot w x i = digit (2 ^ w) x i := by
    simp only [slot, digit, Nat.shiftRight_eq_div_pow, pow_mul]

theorem slot_lt (w x i : ℕ) : slot w x i < 2 ^ w :=
    Nat.mod_lt _ (Nat.two_pow_pos _)

theorem slot_and (w x y i : ℕ) :
        slot w (x &&& y) i = slot w x i &&& slot w y i := by
    simp only [slot, Nat.shiftRight_eq_div_pow, Nat.and_div_two_pow, Nat.and_mod_two_pow]

theorem slot_or (w x y i : ℕ) :
        slot w (x ||| y) i = slot w x i ||| slot w y i := by
    simp only [slot, Nat.shiftRight_eq_div_pow, Nat.or_div_two_pow, Nat.or_mod_two_pow]

def put (w n : ℕ) (f : ℕ → ℕ) :=
    ∑ i ∈ Finset.range n, f i * (2 ^ w) ^ i

variable {w n x y i c : ℕ} {f g : ℕ → ℕ}

theorem slot_put (h : ∀ j < n, f j < 2 ^ w) (hi : i < n) :
        slot w (put w n f) i = f i := by
    induction n generalizing f i with
    | zero => omega
    | succ n ih =>
        have e : put w (n+1) f = f 0 + 2 ^ w * put w n (fun j => f (j+1)) := by
            rw [put, Finset.sum_range_succ', put, pow_zero, mul_one]
            simp only [pow_succ, ← mul_assoc, ← Finset.sum_mul]
            ring
        rw [e, slot_eq, digit]
        cases i with
        | zero =>
            rw [pow_zero, Nat.div_one, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (h _ hi)]
        | succ i =>
            rw [pow_succ', ← Nat.div_div_eq_div_mul, Nat.add_mul_div_left _ _
                (Nat.two_pow_pos _), Nat.div_eq_of_lt (h 0 (by omega)), zero_add]
            rw [← digit, ← slot_eq]
            exact ih (fun j hj => h (j+1) (by omega)) (by omega)

theorem put_slot (w n x : ℕ) :
        put w n (slot w x) = x % (2 ^ w) ^ n := by
    rw [put, ← Fin.sum_univ_eq_sum_range]
    simp only [slot_eq]
    exact unpack _ _ _

theorem slot_mod (w x : ℕ) (hi : i < n) :
        slot w (x % (2 ^ w) ^ n) i = slot w x i := by
    rw [← put_slot, slot_put (fun _ _ => slot_lt _ _ _) hi]

theorem slot_scale (h : ∀ j < n, c * slot w x j < 2 ^ w) (hi : i < n) :
        slot w (c * x) i = c * slot w x i := by
    rw [← slot_mod _ _ hi, ← Nat.mul_mod_mod]
    have e : c * put w n (slot w x) = put w n (fun j => c * slot w x j) := by
        simp only [put, Finset.mul_sum, mul_assoc]
    rw [← put_slot w n x, e, slot_mod _ _ hi, slot_put h hi]

theorem slot_add (h : ∀ j < n, slot w x j + slot w y j < 2 ^ w) (hi : i < n) :
        slot w (x + y) i = slot w x i + slot w y i := by
    rw [← slot_mod _ _ hi, Nat.add_mod]
    have e : put w n (slot w x) + put w n (slot w y) =
            put w n (fun j => slot w x j + slot w y j) := by
        simp only [put, add_mul, Finset.sum_add_distrib]
    rw [← put_slot w n x, ← put_slot w n y, e, slot_mod _ _ hi, slot_put h hi]

def fill (w n c : ℕ) := c * marks w n

theorem fill_eq (hw : 0 < w) (n c : ℕ) :
        fill w n c = put w n (fun _ => c) := by
    have b : 1 < (2 : ℕ) ^ w := Nat.one_lt_two_pow hw.ne'
    have eq : marks w n = ∑ k ∈ Finset.range n, (2 ^ w) ^ k := by
        rw [marks, pow_mul]
        apply Nat.div_eq_of_eq_mul_left (by omega)
        exact (geom_sum_mul_of_one_le b.le n).symm
    rw [fill, eq, Finset.mul_sum]
    rfl

theorem slot_fill (hw : 0 < w) (hc : c < 2 ^ w) (hi : i < n) :
        slot w (fill w n c) i = c := by
    rw [fill_eq hw, slot_put (fun _ _ => hc) hi]
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields