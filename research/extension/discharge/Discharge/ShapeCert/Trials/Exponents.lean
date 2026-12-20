import Discharge.ShapeCert.Trials.Stage

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed

open Gauss Set

def scale : ℕ := 2 ^ 240

noncomputable def val (n : ℕ) := (n : ℝ) / scale

theorem positive : 0 < (scale : ℝ) := by unfold scale; positivity

theorem nn (n : ℕ) : 0 ≤ val n := div_nonneg (Nat.cast_nonneg _) positive.le

structure Bounds (n : ℕ) (x e : ℝ) : Prop where
    floor : val n ≤ x
    error : x ≤ val n + e

variable {n m a d : ℕ} {x y u v : ℝ}

private theorem divide (n : ℕ) (hd : 0 < d) :
        Bounds (n / d) (val n / d) 1e-70 := by
    have eq : val n / d = ((n : ℝ) / d) / scale := by
        unfold val
        ring
    rw [eq]
    have le : (↑(n / d : ℕ) : ℝ) * d ≤ n := by exact_mod_cast Nat.div_mul_le_self n d
    have lt : (n : ℝ) < (↑(n / d : ℕ) + (1 : ℝ)) * d := by
        exact_mod_cast Nat.lt_mul_div_succ n hd |>.trans_eq (Nat.mul_comm _ _)
    constructor
    · exact div_le_div_of_nonneg_right ((le_div_iff₀ (by positivity : 0 < (d : ℝ))).mpr le)
          positive.le
    exact (div_le_div_of_nonneg_right
        ((div_le_iff₀ (by positivity : 0 < (d : ℝ))).mpr lt.le) positive.le).trans
        (by rw [add_div]; exact add_le_add le_rfl (by norm_num [scale]))

def mul (n m : ℕ) := n * m / scale

theorem mul_bound (p : Bounds n x u) (q : Bounds m y v) (hx : x ≤ 1) (hy : y ≤ 1) :
        Bounds (mul n m) (x * y) (u + v + 1e-70) := by
    have lo := mul_le_mul p.floor q.floor (nn _) ((nn _).trans p.floor)
    have fit : val (n * m) / scale = val n * val m := by
        unfold val
        rw [Nat.cast_mul]
        ring
    have t := divide (n * m) (show 0 < scale by decide)
    rw [fit] at t
    refine ⟨t.floor.trans lo, ?_⟩
    have a := mul_le_of_le_one_left (sub_nonneg.mpr q.floor) hx
    have b := mul_le_of_le_one_right (sub_nonneg.mpr p.floor) (q.floor.trans hy)
    unfold mul
    linarith only [t.error, a, b, p.error, q.error]

def power (x : ℕ) : ℕ → ℕ → ℕ
    | 0, _ => scale
    | k + 1, j =>
        let v := power x k (j / 2)
        let y := mul v v
        if j % 2 = 0 then y else mul y x

theorem power_bound (p : Bounds n x 1e-68) (hx : x ≤ 1)
        (k j : ℕ) (hj : j < 2 ^ k) :
        Bounds (power n k j) (x ^ j) ((2 ^ k - 1) * 2e-68) := by
    have xp : 0 ≤ x := (nn _).trans p.floor
    induction k generalizing j with
    | zero =>
        rw [pow_zero] at hj
        obtain rfl := Nat.eq_zero_of_le_zero (by omega : j ≤ 0)
        constructor <;> norm_num [power, val, scale]
    | succ k ih =>
        rw [pow_succ] at hj
        have q := ih (j / 2) (by omega)
        have b := pow_le_one₀ xp hx (n := j / 2)
        have w := mul_bound q q b b
        have e : x ^ j = x ^ (j / 2) * x ^ (j / 2) * x ^ (j % 2) := by
            rw [← pow_add, ← pow_add, show j / 2 + j / 2 + j % 2 = j by omega]
        rw [e, power, pow_succ]
        split
        · rename_i h
          rw [h, pow_zero, mul_one]
          exact ⟨w.floor, by linarith only [w.error]⟩
        rename_i h
        rw [show j % 2 = 1 by omega, pow_one]
        have z := mul_bound w p (mul_le_one₀ b (pow_nonneg xp _) b) hx
        exact ⟨z.floor, by linarith only [z.error]⟩

def denom (d : ℕ) := 2 * d ^ 2 * 2 ^ 24

def seed (d : ℕ) :=
    let b := denom d
    (scale * (evenPart 1 b - Gauss.oddPart 1 b)) / (evenPart 1 b + Gauss.oddPart 1 b)

private theorem seed_bound (hd : 40 ≤ d) :
        Bounds (seed d) (Real.exp (-(1 / (denom d : ℝ)))) 1e-68 := by
    let b := denom d
    let q := 1 / (b : ℝ)
    let e := evenPart 1 b
    let o := Gauss.oddPart 1 b
    have floor : 2 ^ 35 ≤ b := by
        unfold b denom
        have t := Nat.pow_le_pow_left hd 2
        omega
    have hb : 0 < b := by omega
    have hq : q ∈ Icc (0 : ℝ) 1 := by
        refine ⟨by unfold q; positivity, (div_le_one (by positivity : 0 < (b : ℝ))).mpr ?_⟩
        exact_mod_cast (show 1 ≤ b by omega)
    have small : q ^ 7 ≤ 1e-70 := by
        have t : q ≤ 1 / (2 ^ 35) :=
            one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast floor)
        exact (pow_le_pow_left₀ hq.1 t 7).trans (by norm_num)
    have lo : (e : ℝ) - o = (b : ℝ) ^ 3 * poly (-q) := by
        unfold e o evenPart Gauss.oddPart q poly
        push_cast
        field_simp
        ring
    have hi : (e : ℝ) + o = (b : ℝ) ^ 3 * poly q := by
        unfold e o evenPart Gauss.oddPart q poly
        push_cast
        field_simp
        ring
    have g : 0 < poly (-q) := zero_lt_one.trans_le (denominator hq)
    have f : 0 < poly q := by
        have := hq.1
        unfold poly
        positivity
    have le : o ≤ e := by
        have : 0 ≤ (e : ℝ) - o := by rw [lo]; positivity
        exact_mod_cast sub_nonneg.mp this
    have v : 0 < e + o := by unfold e evenPart; positivity
    have w := divide (scale * (e - o)) v
    have eq : val (scale * (e - o)) / ↑(e + o : ℕ) = poly (-q) / poly q := by
        unfold val
        rw [Nat.cast_mul, Nat.cast_sub le, Nat.cast_add, lo, hi]
        have t := positive
        field_simp
    rw [eq] at w
    have u := relative_mem hq
    unfold relative at u
    have e1 := (le_div_iff₀ g).mp u.1
    have e2 := (div_le_iff₀ g).mp u.2
    have l : poly (-q) / poly q ≤ Real.exp (-q) :=
        (div_le_iff₀ f).mpr (by linarith only [e1])
    have r : Real.exp (-q) ≤ (1 + q ^ 7) * (poly (-q) / poly q) := by
        rw [← mul_div_assoc, le_div_iff₀ f]
        exact e2
    refine ⟨w.floor.trans l, ?_⟩
    have one := l.trans (Real.exp_le_one_iff.mpr (neg_nonpos.mpr hq.1))
    have t := mul_le_of_le_one_right (pow_nonneg hq.1 7) one
    change Real.exp (-q) ≤ val (scale * (e - o) / (e + o)) + 1e-68
    linarith only [w.error, r, t, small]

def gaussian (d i : ℕ) := power (seed d) 52 (i ^ 2 * 2 ^ 24)

theorem gaussian_ok (hd : 40 ≤ d) {i : ℕ} (hi : i ≤ 15000) :
        Bounds (gaussian d i) (Real.exp (-((i / (d : ℝ)) ^ 2 / 2))) 1e-51 := by
    have t : i ^ 2 * 2 ^ 24 < 2 ^ 52 :=
        lt_of_le_of_lt (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hi 2)) (by decide)
    have v := power_bound (seed_bound hd)
        (Real.exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity))) 52 _ t
    have h : 0 < d := by omega
    have eq : Real.exp (-(1 / (denom d : ℝ))) ^ (i ^ 2 * 2 ^ 24) =
            Real.exp (-((i / (d : ℝ)) ^ 2 / 2)) := by
        rw [← Real.exp_nat_mul]
        unfold denom
        push_cast
        congr 1
        field_simp
    rw [eq] at v
    exact ⟨v.floor, v.error.trans (add_le_add le_rfl (by norm_num))⟩

/-- A factor column starts at the unnormalized Gaussian. Successive
terms multiply by an integer ratio, with one floor per step. -/
def column (seed num : ℕ) (den : ℕ → ℕ) : ℕ → ℕ
    | 0 => seed
    | k + 1 => column seed num den k * num / den k

private theorem ratio_step {k : ℕ} (hd : 0 < d)
        (b : Bounds n x u) (h : x * k / (d : ℝ) = y) :
        Bounds (n * k / d) y (u * k / (d : ℝ) + 1e-70) := by
    have e := divide (n * k) hd
    have eq : val (n * k) = val n * k := by
        unfold val
        rw [Nat.cast_mul]
        ring
    rw [eq] at e
    rw [← h]
    refine ⟨e.floor.trans (div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_right b.floor (Nat.cast_nonneg _)) (Nat.cast_nonneg _)), ?_⟩
    have t := div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_right b.error (Nat.cast_nonneg (α := ℝ) k))
        (Nat.cast_nonneg (α := ℝ) d)
    rw [add_mul, add_div] at t
    linarith only [t, e.error]

private theorem column_ok {seed num : ℕ} {den : ℕ → ℕ} {f : ℕ → ℝ}
        (base : Bounds seed (f 0) 1e-51)
        (step : ∀ k, f k * num / (den k : ℝ) = f (k + 1))
        (pos : ∀ k, 0 < den k)
        (cap : ∀ k, num ≤ (if k < 7 then 7 else 1) * den k) (k : ℕ) :
        Bounds (column seed num den k) (f k) (7 ^ min k 7 * ((k : ℝ) + 1) * 1e-51) := by
    induction k with
    | zero => simpa [column] using base
    | succ k ih =>
        have u := ratio_step (pos k) ih (step k)
        rw [column]
        refine ⟨u.floor, u.error.trans ?_⟩
        have v : (num : ℝ) ≤ (if k < 7 then (7 : ℝ) else 1) * den k := by
            have t := cap k
            split at t <;> first | (rw [if_pos (by omega)]; exact_mod_cast t)
                                 | (rw [if_neg (by omega)]; exact_mod_cast t)
        have x := mul_le_mul_of_nonneg_left v (by positivity :
            (0 : ℝ) ≤ 7 ^ min k 7 * ((k : ℝ) + 1) * 1e-51)
        have e := (div_le_iff₀ (by exact_mod_cast pos k : 0 < (den k : ℝ))).mpr
            (by rw [mul_assoc _ (if k < 7 then (7 : ℝ) else 1)]; exact x :
                7 ^ min k 7 * ((k : ℝ) + 1) * 1e-51 * num ≤
                  7 ^ min k 7 * ((k : ℝ) + 1) * 1e-51 *
                    (if k < 7 then (7 : ℝ) else 1) * den k)
        rw [Nat.cast_succ]
        by_cases h : k < 7
        · rw [if_pos h, min_eq_left h.le] at e
          rw [min_eq_left h.le, min_eq_left h, pow_succ]
          linarith only [e, (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 7) (n := k))]
        rw [if_neg h, min_eq_right (by omega : 7 ≤ k)] at e
        rw [min_eq_right (by omega : 7 ≤ k), min_eq_right (by omega : 7 ≤ k + 1)]
        linarith only [e]

def atomColumn (i k : ℕ) := column (gaussian 81920 i) (4 * i) (fun _ => 81920) k
def siteColumn (i k : ℕ) := column (gaussian 40 i) i (fun j => 160 * (j + 1)) k

def shorten (n : ℕ) := n / 2 ^ 104

noncomputable def decoded (n : ℕ) := (shorten n : ℝ) / 2 ^ 136

private theorem narrow {f : ℕ → ℝ} {n : ℕ → ℕ}
        (h : ∀ k, Bounds (n k) (f k) (7 ^ min k 7 * ((k : ℝ) + 1) * 1e-51)) (k : Degree) :
        Bounds (shorten (n k) * 2 ^ 104) (f k) 1e-38 := by
    have p := divide (n k) (by decide : 0 < 2 ^ 104)
    have c : (↑(2 ^ 104 : ℕ) : ℝ) = 2 ^ 104 := by norm_num
    rw [c] at p
    have t : val (shorten (n k) * 2 ^ 104) = val (n k / 2 ^ 104) * 2 ^ 104 := by
        unfold val shorten
        push_cast
        ring
    have b : 7 ^ min k.val 7 * ((k.val : ℝ) + 1) * 1e-51 ≤ 1e-42 := by
        have a : (k.val : ℝ) + 1 ≤ 56 := by exact_mod_cast k.isLt
        have u : (7 : ℝ) ^ min k.val 7 ≤ 7 ^ 7 :=
            pow_le_pow_right₀ (by norm_num) (min_le_right _ _)
        linarith only [mul_le_mul u a (by positivity) (by norm_num)]
    refine ⟨?_, ?_⟩
    · rw [t]
      exact ((le_div_iff₀ (by norm_num : (0 : ℝ) < 2 ^ 104)).mp p.floor).trans
          (h k).floor
    rw [t]
    have q := (div_le_iff₀ (by norm_num : (0 : ℝ) < 2 ^ 104)).mp p.error
    linarith only [q, b, (h k).error]

private theorem narrow_bound {f : ℕ → ℝ} {n : ℕ → ℕ}
        (h : ∀ k, Bounds (n k) (f k) (7 ^ min k 7 * ((k : ℝ) + 1) * 1e-51))
        (b : ∀ k, f k ≤ 2) :
        Approximation (fun k : Degree => f k.val) (fun k => decoded (n k)) := by
    have e (k : Degree) : decoded (n k) ≤ f k ∧ f k ≤ decoded (n k) + 1e-38 := by
        have u : decoded (n k) = val (shorten (n k) * 2 ^ 104) := by
            unfold decoded val scale
            push_cast
            ring
        rw [u]
        exact ⟨(narrow h k).floor, (narrow h k).error⟩
    constructor
    · intro k
      rw [abs_of_nonneg (by unfold decoded; positivity : 0 ≤ decoded (n k))]
      exact (e k).1.trans (b k)
    intro k
    rw [abs_of_nonneg (sub_nonneg.mpr (e k).1)]
    linarith only [(e k).2]

theorem atom_ok {i : ℕ} (h : i ≤ 15000) :
        Approximation (atomFactor (i / 81920 : ℝ)) (fun k => decoded (atomColumn i k)) := by
    let x := (i / 81920 : ℝ)
    let f (k : ℕ) := Real.exp (-(x ^ 2 / 2)) * (4 * x) ^ k
    have b : 4 * x ≤ 1 := by
        unfold x
        linarith only [show (i : ℝ) ≤ 15000 by exact_mod_cast h]
    apply narrow_bound (f := f) (n := atomColumn i)
    · apply column_ok
      · simpa [f, x] using gaussian_ok (by decide : 40 ≤ 81920) h
      · intro k
        unfold f x
        push_cast
        ring
      · intro k
        decide
      intro k
      split <;> omega
    intro k
    have t := Real.exp_le_one_iff.mpr (show -(x ^ 2 / 2) ≤ 0 by
        exact neg_nonpos.mpr (by positivity))
    have hp : 0 ≤ 4 * x := by unfold x; positivity
    exact (mul_le_one₀ t (pow_nonneg hp _) (pow_le_one₀ hp b)).trans (by norm_num)

theorem site_ok {i : ℕ} (h : i ≤ 1100) :
        Approximation (siteFactor (i / 40 : ℝ)) (fun k => decoded (siteColumn i k)) := by
    let x := (i / 40 : ℝ)
    let f (k : ℕ) := Real.exp (-(x ^ 2 / 2)) * (x / 4) ^ k / k.factorial
    apply narrow_bound (f := f) (n := siteColumn i)
    · apply column_ok
      · simpa [f, x] using gaussian_ok (by decide : 40 ≤ 40) (show i ≤ 15000 by omega)
      · intro k
        unfold f x
        rw [Nat.factorial_succ]
        push_cast
        rw [pow_succ]
        field_simp
        ring
      · intro k
        positivity
      intro k
      split <;> omega
    intro k
    unfold f
    rw [mul_div_assoc]
    refine (mul_le_mul_of_nonneg_left
        (Real.pow_div_factorial_le_exp (x / 4) (by unfold x; positivity : 0 ≤ x / 4) k)
        (Real.exp_pos _).le).trans ?_
    rw [← Real.exp_add]
    apply (Real.exp_le_exp.mpr (show -(x ^ 2 / 2) + x / 4 ≤ 1 / 32 by
        linarith only [sq_nonneg (x - 1 / 4)])).trans
    exp_bound

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed