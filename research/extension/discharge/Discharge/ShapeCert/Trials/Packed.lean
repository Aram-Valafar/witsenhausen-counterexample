import Discharge.ShapeCert.Prices

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Packed

open Shape

/-- A marker on the first bit of every field. -/
def marks (w n : ℕ) := (2 ^ (w * n) - 1) / (2 ^ w - 1)

theorem marks_bit {w n i : ℕ} (hw : 0 < w) (hi : i < n) :
        (marks w n).testBit (w * i) = true := by
    have b : 1 < (2 : ℕ) ^ w := Nat.one_lt_two_pow hw.ne'
    have eq (j : ℕ) : marks w j = ∑ k ∈ Finset.range j, (2 ^ w) ^ k := by
        unfold marks
        rw [pow_mul]
        apply Nat.div_eq_of_eq_mul_left (by omega)
        exact (geom_sum_mul_of_one_le b.le j).symm
    rw [eq]
    induction n generalizing i with
    | zero => omega
    | succ n ih =>
        rw [Finset.sum_range_succ', pow_zero]
        simp only [pow_succ', ← Finset.mul_sum]
        cases i with
        | zero =>
            simp only [Nat.mul_zero, Nat.testBit_zero, decide_eq_true_eq]
            have d : 2 ∣ (2 : ℕ) ^ w := dvd_pow_self _ hw.ne'
            rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_left d _)]
            rfl
        | succ i =>
            rw [Nat.mul_succ, Nat.testBit_add, Nat.mul_add_div (by omega),
                Nat.div_eq_of_lt b, add_zero]
            exact ih (by omega)

private theorem no_carry {a b i : ℕ}
        (h : (a ^^^ b ^^^ (a + b)).testBit i = false) :
        (a + b) / 2 ^ i = a / 2 ^ i + b / 2 ^ i := by
    rw [Nat.testBit_xor, Nat.testBit_xor] at h
    simp only [Nat.testBit_eq_decide_div_mod_eq] at h
    rw [Nat.add_div (Nat.two_pow_pos i)] at h ⊢
    split
    · rename_i he
      rw [if_pos he] at h
      by_cases x : a / 2 ^ i % 2 = 1 <;> by_cases y : b / 2 ^ i % 2 = 1 <;>
          simp [x, y] at h <;> omega
    omega

theorem field_add {a b w n i : ℕ} (hw : 0 < w) (hi : i < n)
        (h : (a ^^^ b ^^^ (a + b)) &&& marks w (n + 1) = 0) :
        ((a + b) >>> (w * i)) % (2 ^ w) =
            (a >>> (w * i)) % (2 ^ w) + (b >>> (w * i)) % (2 ^ w) := by
    have e (j : ℕ) (hj : j ≤ n) :
            (a + b) / 2 ^ (w * j) = a / 2 ^ (w * j) + b / 2 ^ (w * j) := by
        apply no_carry
        have p := congrArg (fun m : ℕ => m.testBit (w * j)) h
        simpa only [Nat.testBit_and, marks_bit hw (Nat.lt_succ_of_le hj),
            Bool.and_true, Nat.zero_testBit] using p
    have x := e (i + 1) hi
    rw [Nat.mul_succ, pow_add, ← Nat.div_div_eq_div_mul, ← Nat.div_div_eq_div_mul,
        ← Nat.div_div_eq_div_mul] at x
    simp only [Nat.shiftRight_eq_div_pow]
    have u := congrArg (fun m => 2 ^ w * m) x
    simp only [mul_add] at u
    have v := e i hi.le
    have p := Nat.div_add_mod (a / 2 ^ (w * i)) (2 ^ w)
    have q := Nat.div_add_mod (b / 2 ^ (w * i)) (2 ^ w)
    have r := Nat.div_add_mod ((a + b) / 2 ^ (w * i)) (2 ^ w)
    omega

def ordered (w n p : ℕ) : Bool :=
    let a := p % (2 ^ (w * n))
    let b := p >>> w
    decide (a ≤ b ∧ (a ^^^ (b - a) ^^^ b) &&& marks w (n + 1) = 0)

theorem ordered_le {w n p i : ℕ} (hw : 0 < w) (hi : i < n)
        (h : ordered w n p = true) :
        (p >>> (w * i)) % (2 ^ w) ≤ (p >>> (w * (i + 1))) % (2 ^ w) := by
    let a := p % (2 ^ (w * n))
    let b := p >>> w
    have u : a ≤ b ∧ (a ^^^ (b - a) ^^^ b) &&& marks w (n + 1) = 0 :=
        of_decide_eq_true h
    have eq := field_add (a := a) (b := b - a) hw hi
        (by rw [Nat.add_sub_of_le u.1]; exact u.2)
    rw [Nat.add_sub_of_le u.1] at eq
    have t : (a >>> (w * i)) % (2 ^ w) = (p >>> (w * i)) % (2 ^ w) := by
        simp only [a, Nat.shiftRight_eq_div_pow, ← Nat.mod_mul_right_div_self]
        rw [Nat.mod_mod_of_dvd]
        rw [← pow_add, ← Nat.mul_succ]
        exact pow_dvd_pow _ (Nat.mul_le_mul_left w hi)
    have r : (p >>> (w * (i + 1))) = (b >>> (w * i)) := by
        simp only [b, Nat.shiftRight_eq_div_pow, Nat.div_div_eq_div_mul, Nat.mul_succ,
            pow_add, mul_comm]
    rw [r, eq, t]
    exact Nat.le_add_right _ _

def rowOrdered (k : Knot) : Bool := ordered 53 1023 k.bidA && ordered 53 1023 k.bidB

theorem coefficient_mono {k : Knot} (h : rowOrdered k = true) (side : Bool) :
        Monotone (k.coefficient side) := by
    apply Fin.monotone_iff_le_succ.mpr
    intro i
    have p : ordered 53 1023 (if side then k.bidA else k.bidB) = true := by
        simp only [rowOrdered, Bool.and_eq_true] at h
        cases side
        · exact h.2
        exact h.1
    exact sub_le_sub (Int.ofNat_le.mpr (ordered_le (by decide) i.isLt p)) le_rfl

variable {d : Capture}

private theorem bracket_ordered (h : d.rows.all rowOrdered = true)
        (t n : ℕ) (l r : Fin 3771) :
        rowOrdered (d.bracket t n l r).1 = true ∧ rowOrdered (d.bracket t n l r).2 = true := by
    induction n generalizing l r with
    | zero =>
        simp only [Capture.bracket, Capture.knot]
        exact ⟨List.all_eq_true.mp h _ (List.getElem_mem _),
            List.all_eq_true.mp h _ (List.getElem_mem _)⟩
    | succ n ih =>
        simp only [Capture.bracket]
        split <;> exact ih _ _

theorem interpolate_mono (h : d.rows.all rowOrdered = true) (t : ℕ) (side : Bool) :
        Monotone (d.interpolate t side) := by
    let a := (d.bracket t 12 0 3770).1
    let b := (d.bracket t 12 0 3770).2
    let den := ((b.tick - a.tick : ℕ) : ℤ) * 2 ^ 35
    obtain ⟨x, y⟩ := bracket_ordered h t 12 0 3770
    intro i j hij
    simp only [Capture.interpolate]
    apply max_le_max le_rfl
    apply min_le_min le_rfl
    rcases (show 0 ≤ den by unfold den; positivity).eq_or_lt with hz | hp
    · unfold den a b at hz
      rw [← hz, Int.ediv_zero, Int.ediv_zero]
    apply Int.ediv_le_ediv hp
    apply add_le_add _ le_rfl
    exact add_le_add
        (mul_le_mul_of_nonneg_left (coefficient_mono x side hij) (by positivity))
        (mul_le_mul_of_nonneg_left (coefficient_mono y side hij) (by positivity))

theorem prices_mono (h : d.rows.all rowOrdered = true) (j : ℤ) :
        Monotone (d.price j).bid.left ∧ Monotone (d.price j).bid.right := by
    have neg (side : Bool) : Monotone fun i : Bin => -d.interpolate j.natAbs side i.rev := by
        intro i k hik
        apply neg_le_neg
        apply interpolate_mono h
        simp only [Fin.le_def, Fin.val_rev] at hik ⊢
        omega
    constructor <;> intro i k hik <;> apply div_le_div_of_nonneg_right _ (by positivity) <;>
        apply Int.cast_le.mpr <;> simp only [Capture.price] <;>
        split <;> first | exact neg _ hik | exact interpolate_mono h _ _ hik

end Witsenhausen.Anchor.Discharge.ShapeCert.Packed