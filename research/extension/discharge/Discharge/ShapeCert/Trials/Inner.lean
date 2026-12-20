import Discharge.ShapeCert.Trials.Packed
import Discharge.ShapeCert.Trials.RankBound
import Discharge.ShapeCert.Quotes

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Packed

/-- A single integer multiplication computes the inner product. The
second operand stores its components in reverse order. A bound on its
largest component times the first operand's sum suffices for all carries. -/

def digit (b y i : ℕ) := y / b ^ i % b

private theorem split_digit (b y i : ℕ) :
        y % b ^ (i + 1) = y % b ^ i + b ^ i * digit b y i := by
    have p := Nat.mod_add_div (y % b ^ (i + 1)) (b ^ i)
    rw [Nat.mod_mod_of_dvd _ (pow_dvd_pow b (Nat.le_succ i)), pow_succ,
        Nat.mod_mul_right_div_self] at p
    exact p.symm

theorem unpack (b y n : ℕ) :
        (∑ i : Fin n, digit b y i * b ^ (i : ℕ)) = y % b ^ n := by
    induction n with
    | zero => simp [Nat.mod_one]
    | succ n ih =>
        rw [Fin.sum_univ_castSucc, split_digit]
        exact congrArg₂ (· + ·) ih (mul_comm (digit b y n) (b ^ n))

private theorem tail_bound {b y r n : ℕ} (hb : 1 < b)
        (h : ∀ i ≤ n, digit b y i ≤ r) (i : ℕ) (hi : i ≤ n) :
        y % b ^ i * (b - 1) ≤ r * b ^ i - r := by
    have b1 : 1 ≤ b := hb.le
    have e (k : ℕ) : r ≤ r * b ^ k := Nat.le_mul_of_pos_right _ (pow_pos (by omega) _)
    induction i with
    | zero => simp [Nat.mod_one]
    | succ i ih =>
        have u := ih (by omega)
        have v := mul_le_mul_of_nonneg_left (h i (by omega))
            (Nat.zero_le (b ^ i * (b - 1)))
        rw [split_digit, pow_succ]
        apply Nat.le_sub_of_add_le
        have t := Nat.sub_add_cancel (e i)
        have a := Nat.sub_add_cancel b1
        calc
            _ = y % b ^ i * (b - 1) + r + b ^ i * (b - 1) * digit b y i := by ring
            _ ≤ r * b ^ i + b ^ i * (b - 1) * r := add_le_add (by omega) v
            _ = r * (b ^ i * b) := by
                conv => rhs; rhs; rhs; rw [← a]
                ring

def pack {n : ℕ} (b : ℕ) (x : Fin n → ℕ) := ∑ i, x i * b ^ (i : ℕ)

def dot (b n x y : ℕ) := digit b (x * y) n

private theorem recompose (b y i : ℕ) :
        y = y % b ^ i + b ^ i * (digit b y i + b * (y / b ^ i / b)) := by
    rw [digit, Nat.mod_add_div, Nat.mod_add_div]

theorem dot_eq {b y r n : ℕ} (hb : 1 < b)
        (x : Fin (n + 1) → ℕ) (h : ∀ i ≤ n, digit b y i ≤ r)
        (fit : (∑ i, x i) * r < b) :
        dot b n (pack b x) y = ∑ i, x i * digit b y (n - (i : ℕ)) := by
    let j (i : Fin (n + 1)) := n - i.val
    let lo (i : Fin (n + 1)) := x i * b ^ i.val * (y % b ^ j i)
    let hi (i : Fin (n + 1)) := x i * (y / b ^ j i / b)
    let mid (i : Fin (n + 1)) := x i * digit b y (j i)
    have eq (i : Fin (n + 1)) : b ^ i.val * b ^ j i = b ^ n := by
        rw [← pow_add, Nat.add_sub_of_le (Nat.le_of_lt_succ i.isLt)]
    have expand (i : Fin (n + 1)) :
            x i * b ^ i.val * y = lo i + b ^ n * (mid i + b * hi i) := by
        unfold lo mid hi
        conv => lhs; rhs; rw [recompose b y (j i)]
        rw [← eq i]
        ring
    have decomp : pack b x * y =
            (∑ i, lo i) + b ^ n * ((∑ i, mid i) + b * ∑ i, hi i) := by
        simp only [pack, Finset.sum_mul, expand, mul_add, Finset.mul_sum, Finset.sum_add_distrib]
    have low : ∑ i, lo i < b ^ n := by
        have bound (i : Fin (n + 1)) :
                lo i * (b - 1) + x i * b ^ i.val * r ≤ x i * r * b ^ n := by
            have u := tail_bound hb h (j i) (Nat.sub_le _ _)
            have v : r ≤ r * b ^ j i := Nat.le_mul_of_pos_right _ (pow_pos (by omega) _)
            have w : y % b ^ j i * (b - 1) + r ≤ r * b ^ j i := by omega
            have s := mul_le_mul_of_nonneg_left w (Nat.zero_le (x i * b ^ i.val))
            rw [← eq i]
            unfold lo
            linarith only [s]
        have e := Finset.sum_le_sum (s := Finset.univ) fun i _ => bound i
        rw [Finset.sum_add_distrib, ← Finset.sum_mul, ← Finset.sum_mul, ← Finset.sum_mul,
            ← Finset.sum_mul] at e
        have f := Nat.mul_le_mul_right (b ^ n) (show (∑ i, x i) * r ≤ b - 1 by omega)
        by_contra! bad
        have t := Nat.mul_le_mul_right (b - 1) bad
        rw [mul_comm (b ^ n)] at t
        have u : ∑ i, x i ≤ ∑ i, x i * b ^ i.val := Finset.sum_le_sum fun i _ =>
            Nat.le_mul_of_pos_right _ (pow_pos (by omega) _)
        have v := Nat.mul_le_mul_right r u
        have z : (∑ i, x i) * r = 0 := by omega
        rw [z, zero_mul] at e
        have bp : 0 < (b - 1) * b ^ n := mul_pos (by omega) (pow_pos (by omega) _)
        omega
    have m : ∑ i, mid i < b := by
        apply lt_of_le_of_lt _ fit
        rw [Finset.sum_mul]
        exact Finset.sum_le_sum fun i _ => Nat.mul_le_mul_left _ (h _ (Nat.sub_le _ _))
    rw [dot, digit, decomp, Nat.add_mul_div_left _ _ (pow_pos (by omega) _),
        Nat.div_eq_of_lt low, zero_add, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt m]

open Shape

noncomputable section

structure Price (b x : ℕ) (e : Bin → ℝ) : Prop where
    digits : ∀ i : Bin, (digit b x i.val : ℝ) = rankMesh.m.w i * 2 ^ 39 * (e i + 0.25)
    cap : ∀ i, e i ≤ 0.25

structure Vector (b y r : ℕ) (scale bias : ℝ) (f : Bin → ℝ) : Prop where
    digits : ∀ i : Bin, (digit b y (1023 - i.val) : ℝ) = scale * (f i + bias)
    bound : ∀ i ≤ 1023, digit b y i ≤ r
    pos : 0 < scale

variable {b x y r : ℕ} {s t : ℝ} {e f : Bin → ℝ}

theorem Price.sum (h : Price b x e) :
        (∑ i : Bin, digit b x i.val) ≤ 2 ^ 38 := by
    have total : ∑ i, rankMesh.m.w i = 1 := rankMesh.unit
    have u : (∑ i : Bin, (digit b x i.val : ℝ)) ≤ ∑ i, rankMesh.m.w i * 2 ^ 38 := by
        apply Finset.sum_le_sum
        intro i _
        rw [h.digits]
        linarith only [mul_le_mul_of_nonneg_left (h.cap i) (rankMesh.m.pos i).le]
    rw [← Finset.sum_mul, total, one_mul] at u
    exact_mod_cast u

def cross (b x y : ℕ) (s t u v : ℝ) :=
    (dot b 1023 (x % b ^ 1024) y : ℝ) / (2 ^ 39 * s) - t * u - 0.25 * v - 0.25 * t

theorem cross_eq (hb : 1 < b) (p : Price b x e) (q : Vector b y r s t f)
        (fit : 2 ^ 38 * r < b) :
        cross b x y s t (priceMean e) (priceMean f) = ∑ i, rankMesh.m.w i * (e i * f i) := by
    have u : pack b (fun i : Bin => digit b x i.val) = x % b ^ 1024 :=
        unpack b x 1024
    have v := dot_eq hb (fun i : Bin => digit b x i.val) q.bound
        (lt_of_le_of_lt (Nat.mul_le_mul_right r p.sum) fit)
    rw [u] at v
    have total : ∑ i, rankMesh.m.w i = 1 := rankMesh.unit
    rw [cross, v, priceMean, priceMean]
    push_cast
    rw [sub_eq_iff_eq_add, sub_eq_iff_eq_add, sub_eq_iff_eq_add,
        div_eq_iff (mul_pos (by norm_num) q.pos).ne']
    conv => rhs; lhs; lhs; lhs; rhs; rw [← mul_one (0.25 * t), ← total]
    simp only [Finset.mul_sum, ← Finset.sum_add_distrib, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    rw [p.digits, q.digits]
    ring

theorem square_eq (p : Price (2 ^ 56) x e)
        (q : Vector (2 ^ 56) y (2 ^ 17) (2 ^ 18) 0.25 f) :
        priceSquare (fun i => e i + f i) = priceSquare e + priceSquare f +
            2 * cross (2 ^ 56) x y (2 ^ 18) 0.25 (priceMean e) (priceMean f) := by
    rw [cross_eq (by decide) p q (by decide)]
    simp only [priceSquare, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring

theorem debit_eq {u : ℝ} (hu : 0 < u) (hb : 1 < b)
        (p : Price b x e) (q : Vector b y r s t f) (fit : 2 ^ 38 * r < b) :
        debit (rankMesh.m.scaleBy hu) f e =
            u * (cross b x y s t (priceMean e) (priceMean f) + 2 * priceSquare e) := by
    rw [cross_eq hb p q fit]
    simp only [debit, Weights.scaleBy, priceSquare, Finset.mul_sum, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring

end

end Witsenhausen.Anchor.Discharge.ShapeCert.Packed