import Discharge.ShapeCert.Trials.Recurrence

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

abbrev Row := Degree → ℤ

def previous (v : Row) (k : Degree) :=
    if k.val = 0 then 0 else v ⟨k.val - 1, by omega⟩

def nextTerm (v : Row) (k : Degree) :=
    if h : k.val < 55 then v ⟨k.val + 1, by omega⟩ else 0

def X (z : ℤ) (v : Row) (k : Degree) :=
    2048 * z * v k + 20480 * previous v k

def Y (z : ℤ) (v : Row) (k : Degree) :=
    2048 * z * v k + 327680 * (k.val + 1 : ℤ) * nextTerm v k

def eval (n : ℤ) (v : Row) := ∑ k, atomCode n k * v k

theorem eval_add (n : ℤ) (u v : Row) : eval n (u + v) = eval n u + eval n v := by
    simp only [eval, Pi.add_apply, mul_add, Finset.sum_add_distrib]

theorem eval_sub (n : ℤ) (u v : Row) : eval n (u - v) = eval n u - eval n v := by
    simp only [eval, Pi.sub_apply, mul_sub, Finset.sum_sub_distrib]

theorem eval_mul (n a : ℤ) (v : Row) :
        eval n (fun k => a * v k) = a * eval n v := by
    rw [eval, eval, Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => mul_left_comm _ _ _

structure Small (v : Row) (s : ℕ) (b : ℤ) : Prop where
    bound : ∀ k, |v k| ≤ b
    tail : ∀ k : Degree, s ≤ k.val → v k = 0

variable {u v : Row} {s t : ℕ} {b d : ℤ} {z n : ℤ}

theorem Small.nonneg (h : Small v s b) : 0 ≤ b := (abs_nonneg _).trans (h.bound 0)

theorem Small.relax (h : Small v s b) (hs : s ≤ t) (hb : b ≤ d) :
        Small v t d := ⟨fun k => (h.bound k).trans hb, fun k hk => h.tail k (hs.trans hk)⟩

theorem Small.add (h : Small u s b) (g : Small v t d) :
        Small (u + v) (max s t) (b + d) := by
    refine ⟨fun k => (abs_add_le _ _).trans (add_le_add (h.bound k) (g.bound k)), ?_⟩
    intro k hk
    rw [Pi.add_apply, h.tail k (by omega), g.tail k (by omega), zero_add]

theorem Small.sub (h : Small u s b) (g : Small v t d) :
        Small (u - v) (max s t) (b + d) := by
    refine ⟨fun k => (abs_sub _ _).trans (add_le_add (h.bound k) (g.bound k)), ?_⟩
    intro k hk
    rw [Pi.sub_apply, h.tail k (by omega), g.tail k (by omega), sub_zero]

theorem Small.mul (h : Small v s b) (r : ℤ) :
        Small (fun k => r * v k) s (|r| * b) := by
    refine ⟨?_, ?_⟩
    · intro k
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (h.bound k) (abs_nonneg r)
    intro k hk
    rw [h.tail k hk, mul_zero]

private theorem origin_bound (hz : |z| ≤ 200) : |2048 * z| ≤ 409600 := by
    rw [abs_mul, abs_of_pos (by decide : (0 : ℤ) < 2048)]
    omega

theorem Small.x (h : Small v s b) (hz : |z| ≤ 200) :
        Small (X z v) (s + 1) (2 ^ 19 * b) := by
    refine ⟨?_, ?_⟩
    · intro k
      have hp : |previous v k| ≤ b := by
          unfold previous
          split
          · rw [abs_zero]; exact h.nonneg
          exact h.bound _
      unfold X
      apply (abs_add_le _ _).trans
      rw [abs_mul, abs_mul 20480, abs_of_pos (by decide : (0 : ℤ) < 20480)]
      apply (add_le_add (mul_le_mul (origin_bound hz) (h.bound k) (abs_nonneg _)
          (by decide)) (mul_le_mul_of_nonneg_left hp (by decide : (0 : ℤ) ≤ 20480))).trans
      linarith only [h.nonneg]
    intro k hk
    unfold X previous
    rw [h.tail k (by omega), if_neg (by omega), h.tail _ (by dsimp; omega)]
    ring

theorem Small.y (h : Small v s b) (hz : |z| ≤ 200) :
        Small (Y z v) s (2 ^ 25 * b) := by
    refine ⟨?_, ?_⟩
    · intro k
      have hn : |nextTerm v k| ≤ b := by
          unfold nextTerm
          split
          · exact h.bound _
          rw [abs_zero]; exact h.nonneg
      have m : |327680 * (k.val + 1 : ℤ)| ≤ 18350080 := by rw [abs_le]; omega
      unfold Y
      apply (abs_add_le _ _).trans
      rw [abs_mul, abs_mul _ (nextTerm v k)]
      apply (add_le_add (mul_le_mul (origin_bound hz) (h.bound k) (abs_nonneg _)
          (by decide)) (mul_le_mul m hn (abs_nonneg _) (by decide))).trans
      linarith only [h.nonneg]
    intro k hk
    unfold Y nextTerm
    rw [h.tail k hk]
    split
    · rw [h.tail _ (by dsimp; omega)]
      ring
    ring

private theorem shift_sum (v : Row) (n : ℤ) :
        (∑ k : Degree, atomCode n k * previous v k) =
        ∑ k : Fin 55, atomCode n k.succ * v k.castSucc := by
    rw [Fin.sum_univ_succ]
    simp only [previous, Fin.val_zero, if_true, mul_zero, zero_add, Fin.val_succ,
        Nat.succ_ne_zero, if_false, Nat.add_sub_cancel]
    rfl

private theorem drop_top (h : Small v s b) (hs : s ≤ 55) (n : ℤ) :
        eval n v = ∑ k : Fin 55, atomCode n k.castSucc * v k.castSucc := by
    rw [eval, Fin.sum_univ_castSucc, h.tail (Fin.last 55) hs, mul_zero, add_zero]

theorem x_error (h : Small v s b) (hs : s ≤ 55) (hn : n.natAbs ≤ 15000) (z : ℤ) :
        |eval n (X z v) - (n + 2048 * z) * eval n v| ≤ 2 ^ 23 * b := by
    have u : eval n (X z v) = 2048 * z * eval n v + 20480 *
            ∑ k : Fin 55, atomCode n k.succ * v k.castSucc := by
        rw [← shift_sum]
        change eval n ((fun k => 2048 * z * v k) + (fun k => 20480 * previous v k)) = _
        rw [eval_add, eval_mul, eval_mul]
        rfl
    let e (k : Fin 55) :=
        (20480 * atomCode n k.succ - n * atomCode n k.castSucc) * v k.castSucc
    have eq : eval n (X z v) - (n + 2048 * z) * eval n v = ∑ k, e k := by
        rw [u, drop_top h hs]
        simp only [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun k _ => by unfold e; ring
    have le (k : Fin 55) : |e k| ≤ 81920 * b := by
        unfold e
        rw [abs_mul, abs_sub_comm]
        exact mul_le_mul (atom hn k) (h.bound _) (abs_nonneg _) (by decide)
    rw [eq]
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    apply (Finset.sum_le_sum (s := Finset.univ) fun k _ => le k).trans
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    norm_num
    linarith only [h.nonneg]


def M (z : ℤ) (g : ℤ → ℤ) (k : Degree) :=
    sumSites fun j => siteCode (j - z) k * g j

theorem sum_limit {g : ℤ → ℤ} (h : ∀ j, |j| ≤ 900 → |g j| ≤ b) :
        |sumSites g| ≤ 2 ^ 11 * b := by
    have pair (j : Fin 900) : |g (j.val + 1) + g (-(j.val + 1))| ≤ b + b := by
        have a : |(j.val : ℤ) + 1| ≤ 900 := by rw [abs_le]; omega
        exact (abs_add_le _ _).trans (add_le_add (h _ a) (h _ (by rw [abs_neg]; exact a)))
    have w := h 0 (by decide)
    have u := (abs_nonneg _).trans w
    apply (abs_add_le _ _).trans
    apply (add_le_add w ((Finset.abs_sum_le_sum_abs _ _).trans
        (Finset.sum_le_sum (s := Finset.univ) fun i _ => pair i))).trans
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    norm_num
    linarith only [u]

theorem m_small {g : ℤ → ℤ} (hz : |z| ≤ 200) (h : ∀ j, |j| ≤ 900 → |g j| ≤ b) :
        Small (M z g) 35 (2 ^ 148 * b) := by
    refine ⟨?_, ?_⟩
    · intro k
      rw [show (148 : ℕ) = 11 + 137 by decide, pow_add, mul_assoc]
      apply sum_limit
      intro j hj
      rw [abs_mul]
      exact mul_le_mul (site_limit _ (site_range hz hj) k) (h j hj) (abs_nonneg _)
          (by positivity)
    intro k hk
    have u (j : ℤ) (hj : |j| ≤ 900) : siteCode (j - z) k * g j = 0 := by
        rw [vanishes (site_range hz hj) hk, zero_mul]
    have p (i : Fin 900) : |(i.val : ℤ) + 1| ≤ 900 := by rw [abs_le]; omega
    simp only [M, sumSites, u 0 (by decide), fun i => u _ (p i),
        fun i : Fin 900 => u (-(↑i.val + 1)) (by rw [abs_neg]; exact p i),
        zero_add, Finset.sum_const_zero]

theorem eval_m (n z : ℤ) (g : ℤ → ℤ) :
        eval n (M z g) = sumSites fun j => densityCode n (j - z) * g j := by
    simp only [eval, M, sumSites, densityCode, Finset.sum_mul, mul_add,
        Finset.mul_sum, mul_assoc, Finset.sum_add_distrib]
    rw [Finset.sum_comm (s := Finset.univ (α := Degree)) (t := Finset.univ (α := Fin 900)),
        Finset.sum_comm (s := Finset.univ (α := Degree)) (t := Finset.univ (α := Fin 900))]

private theorem y_site (hz : |z| ≤ 200) (k : Fin 55) (j : ℤ) (hj : |j| ≤ 900) :
        |2048 * z * siteCode (j - z) k.castSucc +
            327680 * (k.val + 1 : ℤ) * siteCode (j - z) k.succ -
            siteCode (j - z) k.castSucc * (2048 * j)| ≤ 2 ^ 28 := by
    have e := site (site_range hz hj) k
    rw [abs_le] at e ⊢
    constructor <;> linarith only [e]

def weighted (g : ℤ → ℤ) (j : ℤ) := 2048 * j * g j

private theorem y_point {g : ℤ → ℤ} (hz : |z| ≤ 200)
        (h : ∀ j, |j| ≤ 900 → |g j| ≤ b) (k : Degree) :
        |Y z (M z g) k - M z (weighted g) k| ≤ 2 ^ 39 * b := by
    refine Fin.lastCases ?_ (fun r => ?_) k
    · have tail (v : ℤ → ℤ) : M z v (Fin.last 55) = 0 := by
          have u (j : ℤ) (hj : |j| ≤ 900) :
                  siteCode (j - z) (Fin.last 55) * v j = 0 := by
              rw [vanishes (site_range hz hj) (by decide), zero_mul]
          have p (i : Fin 900) : |(i.val : ℤ) + 1| ≤ 900 := by rw [abs_le]; omega
          simp only [M, sumSites, u 0 (by decide), fun i => u _ (p i),
              fun i : Fin 900 => u (-(↑i.val + 1)) (by rw [abs_neg]; exact p i),
              zero_add, Finset.sum_const_zero]
      have hb := (abs_nonneg _).trans (h 0 (by decide))
      simp only [Y, nextTerm, Fin.val_last, lt_self_iff_false, dite_false, tail, mul_zero,
          zero_add, sub_zero, abs_zero]
      exact mul_nonneg (by decide) hb
    let e (j : ℤ) := 2048 * z * (siteCode (j - z) r.castSucc * g j) +
        327680 * (r.val + 1 : ℤ) * (siteCode (j - z) r.succ * g j) -
        siteCode (j - z) r.castSucc * weighted g j
    have u (j : ℤ) (hj : |j| ≤ 900) : |e j| ≤ 2 ^ 28 * b := by
        unfold e weighted
        rw [← mul_assoc, ← mul_assoc, ← mul_assoc, ← add_mul, ← sub_mul, abs_mul]
        exact mul_le_mul (y_site hz r j hj) (h j hj) (abs_nonneg _) (by decide)
    have inner : nextTerm (M z g) r.castSucc = M z g r.succ := dif_pos r.isLt
    rw [Y, inner, Fin.coe_castSucc, show (39 : ℕ) = 11 + 28 by decide, pow_add,
        mul_assoc ((2 : ℤ) ^ 11)]
    have eq : 2048 * z * M z g r.castSucc +
            327680 * (r.val + 1 : ℤ) * M z g r.succ - M z (weighted g) r.castSucc =
            sumSites e := by
        simp only [M, sumSites, e, mul_add, Finset.mul_sum, Finset.sum_add_distrib,
            Finset.sum_sub_distrib]
        ring
    rw [eq]
    exact sum_limit u

theorem y_error {g : ℤ → ℤ} (hn : n.natAbs ≤ 15000) (hz : |z| ≤ 200)
        (h : ∀ j, |j| ≤ 900 → |g j| ≤ b) :
        |eval n (Y z (M z g)) - eval n (M z (weighted g))| ≤ 2 ^ 182 * b := by
    rw [← eval_sub, eval]
    have pt (k : Degree) :
            |atomCode n k * (Y z (M z g) - M z (weighted g)) k| ≤ 2 ^ 176 * b := by
        rw [abs_mul, show (176 : ℕ) = 137 + 39 by decide, pow_add, mul_assoc]
        exact mul_le_mul (atom_limit n hn k) (y_point hz h k) (abs_nonneg _) (by positivity)
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    apply (Finset.sum_le_sum (s := Finset.univ) fun i _ => pt i).trans
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
        show (182 : ℕ) = 6 + 176 by decide, pow_add _ 6, mul_assoc]
    have hb := (abs_nonneg _).trans (h 0 (by decide))
    exact mul_le_mul_of_nonneg_right (by norm_num) (mul_nonneg (by positivity) hb)

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence