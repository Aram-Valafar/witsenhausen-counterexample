import Discharge.ShapeCert.Trials.Weights76

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields

open Shape

/-- Translate unsigned 53-bit capture coefficients into the 76-bit
lanes of the price/debit calculations. The distance between knots is 2^k. -/
def blend (x y a b k : ℕ) :=
    let u := widen 53 x false
    let v := widen 53 y false
    let z := a * u + b * v + fill 76 1024 (2 ^ (k+35) / 2)
    pick 76 1024 (k+35) 19 z

variable {i a b k : ℕ}

private theorem mixed (x y : ℕ) (h : a+b = 2 ^ k) (hk : k ≤ 8) (hi : i < 1024) :
        slot 76 (blend x y a b k) i =
        (a * slot 53 x i + b * slot 53 y i + 2 ^ (k+35) / 2) / 2 ^ (k+35) % 2 ^ 19 := by
    have m : 2 ^ k ≤ (2 : ℕ) ^ 8 := Nat.pow_le_pow_right (by decide) hk
    have z : 2 ^ (k+35) ≤ (2 : ℕ) ^ 43 := Nat.pow_le_pow_right (by decide) (by omega)
    have w (x j : ℕ) (hj : j < 1024) : slot 76 (widen 53 x false) j = slot 53 x j :=
        widen_at false (by decide) hj x
    have bound (x c j : ℕ) (hc : c ≤ 256) (_ : j < 1024) :
            c * slot 53 x j ≤ 256 * 2 ^ 53 := Nat.mul_le_mul hc (slot_lt _ _ _).le
    have product (x c j : ℕ) (hc : c ≤ 256) (hj : j < 1024) :
            c * slot 76 (widen 53 x false) j < 2 ^ 76 := by
        rw [w x j hj]
        exact (bound x c j hc hj).trans_lt (by decide)
    have A (j : ℕ) (hj : j < 1024) :
            slot 76 (a * widen 53 x false) j = a * slot 53 x j := by
        rw [slot_scale (fun r => product x a r (by omega)) hj, w x j hj]
    have B (j : ℕ) (hj : j < 1024) :
            slot 76 (b * widen 53 y false) j = b * slot 53 y j := by
        rw [slot_scale (fun r => product y b r (by omega)) hj, w y j hj]
    have u (j : ℕ) (hj : j < 1024) :
            slot 76 (a * widen 53 x false) j + slot 76 (b * widen 53 y false) j
            ≤ 2 * (256 * 2 ^ 53) := by
        rw [A j hj, B j hj, two_mul]
        exact Nat.add_le_add (bound x a j (by omega) hj) (bound y b j (by omega) hj)
    have v (j : ℕ) (hj : j < 1024) :
            slot 76 (a * widen 53 x false) j + slot 76 (b * widen 53 y false) j
            < 2 ^ 76 := (u j hj).trans_lt (by decide)
    have t (j : ℕ) (hj : j < 1024) :
            slot 76 (a * widen 53 x false + b * widen 53 y false) j +
                slot 76 (fill 76 1024 (2 ^ (k+35) / 2)) j < 2 ^ 76 := by
        rw [slot_add v hj, slot_fill (by decide) (by omega) hj]
        have p := u j hj
        omega
    rw [blend, slot_pick (by omega) (by decide) hi, slot_add t hi, slot_add v hi,
        A i hi, B i hi, slot_fill (by decide) (by omega) hi]

private theorem rounded_lt (x y : ℕ) (h : a+b = 2 ^ k) (i : ℕ) :
        (a * slot 53 x i + b * slot 53 y i + 2 ^ (k+35) / 2) / 2 ^ (k+35) < 2 ^ 19 := by
    have e : a * slot 53 x i + b * slot 53 y i ≤ 2 ^ k * 2 ^ 53 := by
        rw [← h, add_mul]
        exact Nat.add_le_add (Nat.mul_le_mul_left _ (slot_lt _ _ _).le)
            (Nat.mul_le_mul_left _ (slot_lt _ _ _).le)
    rw [Nat.div_lt_iff_lt_mul (Nat.two_pow_pos _), pow_add]
    have t := Nat.two_pow_pos k
    omega

private theorem signed_quotient {a b k x y : ℕ} (h : a+b = 2 ^ k) :
        (↑((a*x + b*y + 2 ^ (k+35) / 2) / 2 ^ (k+35) : ℕ) : ℤ) - 131072 =
        ((a : ℤ)*(x - (2:ℤ)^52) + (b : ℤ)*(y - (2:ℤ)^52) + (↑(2 ^ k : ℕ)*2^35:ℤ)/2) /
            (↑(2 ^ k : ℕ)*2^35:ℤ) := by
    rw [Int.natCast_ediv, ← Int.sub_mul_ediv_right _ _ (by positivity)]
    simp only [pow_add, Nat.cast_mul, Int.natCast_ediv, Nat.cast_add, Nat.cast_pow,
        Nat.cast_ofNat]
    have e : (a : ℤ) + b = 2 ^ k := by exact_mod_cast h
    apply congrArg (· / ((2:ℤ)^k*2^35))
    linear_combination 2^52 * e

theorem clipped (x y : ℕ) (h : a+b = 2 ^ k) (hk : k ≤ 8) (hi : i < 1024) :
        (slot 76 (clip (blend x y a b k)) i : ℤ) =
        max (-65536) (min 65536
            (((a : ℤ)*((slot 53 x i:ℤ) - 2^52) + (b : ℤ)*((slot 53 y i:ℤ) - 2^52) +
            (↑(2 ^ k : ℕ)*2^35:ℤ)/2) / (↑(2 ^ k : ℕ)*2^35:ℤ))) + 65536 := by
    have p (j : ℕ) (hj : j < 1024) : slot 76 (blend x y a b k) j < 2 ^ 19 := by
        rw [mixed x y h hk hj]
        exact Nat.mod_lt _ (by decide)
    rw [slot_clip p hi, mixed x y h hk hi, Nat.mod_eq_of_lt (rounded_lt x y h i),
        signed_quotient h]
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields