import Discharge.ShapeCert.Trials.Fields

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields

open Packed

variable {w n x y i d s t : ℕ}

theorem slot_low (x w i : ℕ) :
        slot w x (2*i) = slot (2*w) x i % 2 ^ w := by
    simp only [slot, Nat.shiftRight_eq_div_pow, show w * (2*i) = 2*w*i by ring]
    rw [Nat.mod_mod_of_dvd _ (pow_dvd_pow _ (by omega : w ≤ 2*w))]

theorem slot_high (x w i : ℕ) :
        slot w x (2*i+1) = slot (2*w) x i / 2 ^ w := by
    simp only [slot, Nat.shiftRight_eq_div_pow, show w * (2*i+1) = 2*w*i+w by ring]
    rw [pow_add, ← Nat.div_div_eq_div_mul, show (2:ℕ)^(2*w) = 2^w*2^w by rw [two_mul, pow_add],
        Nat.mod_mul_right_div_self]

def pick (w n s d x : ℕ) :=
    (x >>> s) &&& fill w n (2 ^ d - 1)

theorem slot_pick (h : s + d ≤ w) (hw : 0 < w) (hi : i < n) (x : ℕ) :
        slot w (pick w n s d x) i = slot w x i / 2 ^ s % 2 ^ d := by
    have low : d ≤ w := by omega
    have h0 := Nat.two_pow_pos d
    have bound := Nat.pow_le_pow_right (n := 2) (by decide) low
    rw [pick, slot_and, slot_fill hw (by omega) hi, Nat.and_two_pow_sub_one_eq_mod]
    simp only [slot, Nat.shiftRight_eq_div_pow]
    rw [Nat.mod_mod_of_dvd _ (pow_dvd_pow _ low), Nat.div_div_eq_div_mul,
        mul_comm ((2 : ℕ) ^ s), ← Nat.div_div_eq_div_mul,
        ← Nat.mod_mul_right_div_self]
    conv => rhs; rw [← Nat.mod_mul_right_div_self]
    rw [← pow_add, Nat.mod_mod_of_dvd _ (pow_dvd_pow _ h)]

private theorem join_lt {a b : ℕ} (h : a < 2 ^ t) (k : b < 2 ^ t) :
        a + 2 ^ t * b < 2 ^ (2*t) := by
    rw [two_mul, pow_add]
    have p := Nat.mul_le_mul_left (2 ^ t) (Nat.succ_le_of_lt k)
    rw [Nat.mul_succ] at p
    omega

def weave (t x y : ℕ) := x + 2 ^ t * y

private theorem slot_weave (hx : ∀ i < n, slot (2*t) x i < 2 ^ t)
        (hy : ∀ i < n, slot (2*t) y i < 2 ^ t) (hi : i < n) :
        slot (2*t) (weave t x y) i = slot (2*t) x i + 2 ^ t * slot (2*t) y i := by
    have c (j : ℕ) (hj : j < n) : 2 ^ t * slot (2*t) y j < 2 ^ (2*t) := by
        rw [show (2:ℕ)^(2*t) = 2^t*2^t by rw [two_mul, pow_add]]
        exact Nat.mul_lt_mul_of_pos_left (hy j hj) (Nat.two_pow_pos _)
    have k (j : ℕ) (hj : j < n) :
            slot (2*t) x j + slot (2*t) (2 ^ t * y) j < 2 ^ (2*t) := by
        rw [slot_scale c hj]
        exact join_lt (hx _ hj) (hy _ hj)
    rw [weave, slot_add k hi, slot_scale c hi]

theorem weave_low (hx : ∀ i < n, slot (2*t) x i < 2 ^ t)
        (hy : ∀ i < n, slot (2*t) y i < 2 ^ t) (hi : i < n) :
        slot t (weave t x y) (2*i) = slot (2*t) x i := by
    rw [slot_low, slot_weave hx hy hi, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (hx i hi)]

theorem weave_high (hx : ∀ i < n, slot (2*t) x i < 2 ^ t)
        (hy : ∀ i < n, slot (2*t) y i < 2 ^ t) (hi : i < n) :
        slot t (weave t x y) (2*i+1) = slot (2*t) y i := by
    rw [slot_high, slot_weave hx hy hi, Nat.add_mul_div_left _ _ (Nat.two_pow_pos _),
        Nat.div_eq_of_lt (hx i hi), zero_add]

def split (s t n x : ℕ) (rev : Bool) :=
    let a := pick (2*t) n 0 s x
    let b := pick (2*t) n s s x
    if rev then weave t b a else weave t a b

def dest (rev : Bool) (n i : ℕ) := if rev then n-1-i else i

theorem split_eq (rev : Bool) (h : s ≤ t) (ht : 0 < t)
        (src : ∀ i < n, slot (2*t) x i = slot (2*s) y (dest rev n i))
        (hi : i < 2*n) :
        slot t (split s t n x rev) i = slot s y (dest rev (2*n) i) := by
    have a (k : ℕ) (hk : k < n) : slot (2*t) (pick (2*t) n 0 s x) k =
            slot s y (2*dest rev n k) := by
        rw [slot_pick (by omega) (by omega) hk, src k hk, pow_zero, Nat.div_one, slot_low]
    have b (k : ℕ) (hk : k < n) : slot (2*t) (pick (2*t) n s s x) k =
            slot s y (2*dest rev n k+1) := by
        rw [slot_pick (by omega) (by omega) hk, src k hk, slot_high, Nat.mod_eq_of_lt]
        rw [← slot_high]
        exact slot_lt _ _ _
    have A (k : ℕ) (hk : k < n) : slot (2*t) (pick (2*t) n 0 s x) k < 2 ^ t := by
        rw [a k hk]
        exact (slot_lt _ _ _).trans_le (Nat.pow_le_pow_right (by decide) h)
    have B (k : ℕ) (hk : k < n) : slot (2*t) (pick (2*t) n s s x) k < 2 ^ t := by
        rw [b k hk]
        exact (slot_lt _ _ _).trans_le (Nat.pow_le_pow_right (by decide) h)
    let k := i/2
    have hk : k < n := by unfold k; omega
    have u : i = 2*k ∨ i = 2*k+1 := by unfold k; omega
    cases rev <;> rcases u with r | r <;> rw [r]
    · rw [split, if_neg (by decide), weave_low A B hk, a k hk]
      rfl
    · rw [split, if_neg (by decide), weave_high A B hk, b k hk]
      rfl
    · rw [split, if_pos rfl, weave_low B A hk, b k hk]
      exact congrArg (slot s y) (by simp only [dest, if_true]; omega)
    rw [split, if_pos rfl, weave_high B A hk, a k hk]
    exact congrArg (slot s y) (by simp only [dest, if_true]; omega)

/-- At each level split groups of consecutive fields into their lower and
upper half, inserting padding between fields and optionally swapping halves. -/
def scatter (s t x : ℕ) (rev : Bool) : ℕ → ℕ
    | 0 => x % 2 ^ (s * 1024)
    | k + 1 =>
        let block := 2 ^ (9 - k)
        split (block * s) (block * t) (2 ^ k) (scatter s t x rev k) rev

private theorem scatter_stage (rev : Bool) (h : s ≤ t) (ht : 0 < t)
        {k : ℕ} (hk : k ≤ 10) (hi : i < 2 ^ k) (x : ℕ) :
        slot (2 ^ (10-k) * t) (scatter s t x rev k) i =
            slot (2 ^ (10-k) * s) x (dest rev (2 ^ k) i) := by
    induction k generalizing i with
    | zero =>
        have e : i = 0 := by rw [pow_zero] at hi; omega
        have a : s * 1024 ≤ 1024 * t := by rw [mul_comm]; omega
        have p : x % 2 ^ (s * 1024) < 2 ^ (1024 * t) :=
            (Nat.mod_lt _ (Nat.two_pow_pos _)).trans_le (Nat.pow_le_pow_right (by decide) a)
        rw [scatter, e, show dest rev (2 ^ 0) 0 = 0 by cases rev <;> rfl]
        simp only [slot, mul_zero, Nat.shiftRight_zero, Nat.sub_zero,
            show (2 : ℕ) ^ 10 = 1024 by decide]
        rw [Nat.mod_eq_of_lt p, mul_comm s]
    | succ k ih =>
        have a : 10-(k+1) = 9-k := by omega
        have b : 10-k = 9-k+1 := by omega
        rw [a, scatter, pow_succ' 2 k]
        apply split_eq rev (Nat.mul_le_mul_left _ h) (by positivity) _ (by rwa [← pow_succ'])
        intro j hj
        have r := ih (by omega) hj
        rwa [b, pow_succ', mul_assoc, mul_assoc] at r

def widen (s x : ℕ) (rev : Bool) := scatter s 76 x rev 10

theorem widen_at (rev : Bool) (h : s ≤ 76) (hi : i < 1024) (x : ℕ) :
        slot 76 (widen s x rev) i = slot s x (dest rev 1024 i) := by
    simpa only [Nat.sub_self, pow_zero, one_mul] using
        scatter_stage rev h (by decide) (k := 10) le_rfl hi x

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit.Fields