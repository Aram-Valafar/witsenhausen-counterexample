import Discharge.CenterStepsCert.Kernel

/-! A lane is a base-2⁸⁰ digit with a bound on the fractional part below it.
The bound is linear, so the proof of each integer comparison can use arbitrary
nonnegative linear combinations of the input columns. -/

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

def radix : ℕ := 1208925819614629174706176
def half : ℕ := 604462909807314587353088

def shift (A i : ℕ) := Nat.shiftRight A (Nat.mul 80 i)
def slot (A i : ℕ) := Nat.mod (shift A i) radix

theorem slot_eq (A i : ℕ) : slot A i = A / radix ^ i % radix := by
    change (A >>> (80 * i)) % radix = _
    rw [Nat.shiftRight_eq_div_pow, pow_mul]
    rfl

theorem slot_shift (A i j : ℕ) : slot (shift A j) i = slot A (i + j) := by
    change ((A >>> (80 * j)) >>> (80 * i)) % radix = (A >>> (80 * (i + j))) % radix
    rw [← Nat.shiftRight_add, mul_add, add_comm (80 * i)]

def Lane (i A a u : ℕ) : Prop :=
    a ≤ u ∧ ∃ hi lo, A = radix ^ i * (radix * hi + a) + lo ∧ lo * radix ≤ radix ^ i * u

variable {i A C a c u v : ℕ}

theorem lane_of_slot (e : slot A i = a) (ha : a ≤ u)
        (h : ∀ j < i, slot A j < u) : Lane i A a u := by
    rw [slot_eq] at e
    refine ⟨ha, A / radix ^ i / radix, A % radix ^ i, ?_, ?_⟩
    · rw [← e, Nat.div_add_mod, Nat.div_add_mod]
    cases i with
    | zero => simp [Nat.mod_one]
    | succ j =>
        have hs := h j (by omega)
        rw [slot_eq, ← Nat.mod_mul_right_div_self, ← pow_succ] at hs
        have hp : 0 < radix ^ j := by unfold radix; positivity
        have ht := (Nat.div_lt_iff_lt_mul hp).mp hs
        rw [pow_succ]
        calc
            _ ≤ u * radix ^ j * radix := Nat.mul_le_mul_right _ ht.le
            _ = _ := by ring

theorem Lane.add (h : Lane i A a u) (k : Lane i C c v) :
        Lane i (Nat.add A C) (a + c) (u + v) := by
    obtain ⟨ha, b, l, rfl, hl⟩ := h
    obtain ⟨hc, d, m, rfl, hm⟩ := k
    refine ⟨Nat.add_le_add ha hc, b + d, l + m, ?_, ?_⟩
    · rw [show ∀ x y : ℕ, Nat.add x y = x + y from fun _ _ => rfl]
      ring
    rw [add_mul, mul_add]
    exact Nat.add_le_add hl hm

theorem Lane.scale (h : Lane i A a u) (k : ℕ) :
        Lane i (Nat.mul k A) (k * a) (k * u) := by
    obtain ⟨ha, b, l, rfl, hl⟩ := h
    refine ⟨Nat.mul_le_mul_left k ha, k * b, k * l, ?_, ?_⟩
    · rw [show ∀ x y : ℕ, Nat.mul x y = x * y from fun _ _ => rfl]
      ring
    rw [mul_assoc, mul_left_comm (radix ^ i)]
    exact Nat.mul_le_mul_left k hl

theorem Lane.read (h : Lane i A a u) (hu : u < radix) : slot A i = a := by
    obtain ⟨ha, b, l, rfl, hl⟩ := h
    have hp : 0 < radix ^ i := by unfold radix; positivity
    have hb : l < radix ^ i := by
        apply lt_of_mul_lt_mul_right _ (Nat.zero_le radix)
        exact lt_of_le_of_lt hl (Nat.mul_lt_mul_of_pos_left hu hp)
    rw [slot_eq, add_comm, Nat.add_mul_div_left _ _ hp, Nat.div_eq_of_lt hb, zero_add,
        add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (by omega)]

def signal (i : ℕ) := 79 + 80 * i

theorem bit_iff (A i : ℕ) : A.testBit (signal i) = true ↔ half ≤ slot A i := by
    rw [signal, Nat.testBit_add, Nat.testBit_eq_decide_div_mod_eq, decide_eq_true_eq,
        slot_eq, pow_mul]
    change (A / radix ^ i) / half % 2 = 1 ↔ _
    unfold radix half
    omega

theorem lane_compare {M : ℕ} (hm : Lane i M half (half + 1))
        (ha : Lane i A a u) (hc : Lane i C c v) (hu : u + 1 < half) (hv : v + 1 < half)
        (h : (Nat.sub (Nat.add M A) C).testBit (signal i) = true) : c ≤ a := by
    change ((M + A) - C).testBit (signal i) = true at h
    rw [bit_iff, slot_eq] at h
    have he : C ≤ M + A := by
        by_contra! hn
        rw [Nat.sub_eq_zero_of_le hn.le, Nat.zero_div, Nat.zero_mod] at h
        exact absurd h (by decide)
    have hl := (hm.add ha).read (by unfold half radix at *; omega)
    have hr := hc.read (by unfold half radix at *; omega)
    rw [slot_eq] at hl hr
    change (M + A) / radix ^ i % radix = half + a at hl
    let P := radix ^ i
    have hp : 0 < P := by unfold P radix; positivity
    have eq : (M + A) / P = ((M + A) - C) / P + C / P ∨
            (M + A) / P = ((M + A) - C) / P + C / P + 1 := by
        have hdiv := Nat.add_div (a := M + A - C) (b := C) hp
        rw [Nat.sub_add_cancel he] at hdiv
        split at hdiv <;> omega
    have hcBound : c ≤ v := hc.1
    unfold P radix at eq
    unfold radix half at hl
    unfold radix at hr
    unfold half radix at h
    unfold half at hu hv
    omega

end Witsenhausen.Anchor.Discharge.CenterStepsCert
