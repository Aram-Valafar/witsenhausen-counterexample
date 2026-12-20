import Discharge.ShapeCert.Trials.Fit

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

namespace Signed

/-- The two axes of a dot product are packed in opposite directions.
The center coefficient of the signed product is the required sum. -/
def encode (b : ℤ) (x : Degree → ℤ) := ∑ i, x i * b ^ i.val

def reverse (b : ℤ) (x : Degree → ℤ) := ∑ i, x i * b ^ (55 - i.val)

def take (b z : ℤ) := ((z + b ^ 55 / 2) / b ^ 55 + b / 2) % b - b / 2

private theorem read {b lo mid hi : ℤ} (hb : 1 < b) (hl : 2 * |lo| < b ^ 55)
        (hm : 2 * |mid| < b) :
        take b (lo + b ^ 55 * (mid + b * hi)) = mid := by
    rw [abs_eq_max_neg] at hl hm
    have s : 0 < b ^ 55 := pow_pos (by omega) _
    have u : (lo + b ^ 55 / 2) / b ^ 55 = 0 :=
        Int.ediv_eq_zero_of_lt (by omega) (by omega)
    have v : (mid + b / 2) % b = mid + b / 2 := Int.emod_eq_of_lt (by omega) (by omega)
    unfold take
    rw [add_right_comm lo, Int.add_mul_ediv_left _ _ s.ne', u, zero_add,
        add_right_comm mid, Int.add_mul_emod_self_left, v, add_sub_cancel_right]

private def low (b : ℤ) (x y : Degree → ℤ) (i j : Degree) :=
    if i < j then x i * y j * b ^ (i.val + (55 - j.val)) else 0

private def high (b : ℤ) (x y : Degree → ℤ) (i j : Degree) :=
    if j < i then x i * y j * b ^ (i.val - j.val - 1) else 0

private theorem expand (b : ℤ) (x y : Degree → ℤ) (i j : Degree) :
        x i * b ^ i.val * (y j * b ^ (55 - j.val)) =
        low b x y i j + b ^ 55 * ((if i = j then x i * y i else 0) + b * high b x y i j) := by
    rw [mul_mul_mul_comm, ← pow_add]
    unfold low high
    rcases lt_trichotomy i j with h | h | h
    · simp only [if_pos h, if_neg h.ne, if_neg h.not_gt, mul_zero, add_zero]
    · subst j
      rw [show i.val + (55 - i.val) = 55 by omega]
      simp [mul_comm]
    have hi : j.val < i.val := h
    rw [if_neg h.not_gt, if_neg h.ne', if_pos h,
        show i.val + (55 - j.val) = 55 + ((i.val - j.val - 1) + 1) by omega,
        pow_add, pow_succ]
    ring

private theorem size {M : ℤ} (f : Degree → ℤ) (h : ∀ i, |f i| ≤ M) :
        |∑ i, f i| ≤ 56 * M := by
    refine (Finset.abs_sum_le_sum_abs f _).trans ?_
    apply (Finset.sum_le_sum (s := Finset.univ) (fun i _ => h i)).trans_eq
    simp [Degree]

theorem dot {b M : ℤ} {x y : Degree → ℤ} (hb : 1 < b)
        (lim : 2 * 56 * 56 * M < b) (h : ∀ i j, |x i * y j| ≤ M) :
        take b (encode b x * reverse b y) = ∑ i, x i * y i := by
    have mm := (abs_nonneg _).trans (h 0 0)
    have eq : encode b x * reverse b y = (∑ i, ∑ j, low b x y i j) +
            b ^ 55 * ((∑ i, x i * y i) + b * ∑ i, ∑ j, high b x y i j) := by
        have t (i : Degree) : (∑ j : Degree, if i = j then x i * y i else 0) = x i * y i := by
            simp
        rw [encode, reverse, Finset.sum_mul]
        simp only [Finset.mul_sum, expand]
        simp only [Finset.sum_add_distrib, ← Finset.mul_sum, t]
    rw [eq]
    apply read hb
    · have t (i j : Degree) : |low b x y i j| ≤ M * b ^ 54 := by
          unfold low
          split
          · rename_i hlt
            have hij : i.val < j.val := hlt
            rw [abs_mul, abs_pow, abs_of_pos (by omega : 0 < b)]
            exact mul_le_mul (h i j) (pow_le_pow_right₀ hb.le (by omega))
                (pow_nonneg (by omega) _) mm
          rw [abs_zero]
          exact mul_nonneg mm (pow_nonneg (by omega) _)
      have u := size _ fun i => size _ (t i)
      apply (mul_le_mul_of_nonneg_left u (by norm_num : (0 : ℤ) ≤ 2)).trans_lt
      calc
          _ = (2 * 56 * 56 * M) * b ^ 54 := by ring
          _ < b * b ^ 54 := mul_lt_mul_of_pos_right lim (pow_pos (by omega) _)
          _ = b ^ 55 := by ring
    have u := size (fun i => x i * y i) fun i => h i i
    dsimp only at u
    omega

end Signed

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed