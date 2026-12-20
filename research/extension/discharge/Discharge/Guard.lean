import Discharge.Tails

/-! Lower bounds for `Shape.Guard.sum`, the 1024-cell posterior sum. The
shortfall increases along the grid, so a block of cells is worth at least its
first shortfall times the block's Gaussian mass `Q a - Q b`. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set Shape.Guard

theorem noise_Ioc_neg {a b : ℝ} (h : a ≤ b) : noise.real (Ioc (-b) (-a)) = Q a - Q b := by
    rw [← Iic_diff_Iic, measureReal_diff (Iic_subset_Iic.2 (neg_le_neg h)) measurableSet_Iic,
        noise_Iic_neg, noise_Iic_neg]

theorem node_mono {i j : ℕ} (h : i ≤ j) : node i ≤ node j := by
    unfold node; gcongr

theorem node_pos (i : ℕ) : 0 < node i := by unfold node; positivity

/-- The shortfall formula increases in the factor and decreases in the subtracted term. -/
theorem sf_le {F G a b : ℝ} (hF : 0 ≤ F) (hFG : F ≤ G) (hb : 0 ≤ b) (hba : b ≤ a) :
        (5.125 * F - a) / (1 + F) ≤ (5.125 * G - b) / (1 + G) := by
    rw [div_le_div_iff₀ (by linarith) (by linarith)]
    nlinarith [mul_nonneg (sub_nonneg.2 hFG) (hb.trans hba), mul_nonneg hF (sub_nonneg.2 hba)]

theorem one_sub_eta : 0.9 ≤ 1 - eta := by linarith [guard_omitted]

theorem factor_nonneg {M d u : ℝ} (hM : 0 ≤ M) : 0 ≤ factor M d u :=
    mul_nonneg (mul_nonneg hM (by linarith [one_sub_eta])) (exp_pos _).le

theorem shortfall_mono {M d u v : ℝ} (hM : 0 ≤ M) (hd : 0 ≤ d + 0.362) (hu : 0 < u)
        (huv : u ≤ v) : shortfall M d u ≤ shortfall M d v := by
    unfold shortfall
    refine sf_le (factor_nonneg hM) ?_ (div_nonneg (exp_pos _).le (hu.le.trans huv))
        (div_le_div_of_nonneg_left (exp_pos _).le hu huv)
    exact mul_le_mul_of_nonneg_left (exp_le_exp.2 (sub_le_sub_right
        (mul_le_mul_of_nonneg_left huv hd) _)) (mul_nonneg hM (by linarith [one_sub_eta]))

theorem cell_nonneg (M d : ℝ) (i : ℕ) : 0 ≤ cell M d i := by
    unfold cell; exact mul_nonneg measureReal_nonneg (sq_nonneg _)

/-- A block of cells is worth its first shortfall times its Gaussian mass. -/
theorem block_le {M d : ℝ} (hM : 0 ≤ M) (hd : 0 ≤ d + 0.362) (a K : ℕ) :
        max 0 (shortfall M d (node a)) ^ 2 * (Q (node a) - Q (node (a + K))) ≤
            ∑ i ∈ Finset.Ico a (a + K), cell M d i := by
    induction K with
    | zero => simp
    | succ K ih =>
        rw [← add_assoc, Finset.sum_Ico_succ_top (by omega)]
        have c : max 0 (shortfall M d (node a)) ^ 2 * (Q (node (a + K)) - Q (node (a + K + 1)))
                ≤ cell M d (a + K) := by
            rw [cell, ← noise_Ioc_neg (node_mono (i := a + K) (j := a + K + 1) (by omega))]
            exact (mul_comm _ _).trans_le (mul_le_mul_of_nonneg_left (pow_le_pow_left₀
                (le_max_left _ _) (max_le_max_left 0 (shortfall_mono hM hd (node_pos a)
                    (node_mono (by omega)))) 2) measureReal_nonneg)
        linarith

/-- Contributions of consecutive blocks with the given breakpoints. -/
noncomputable def blocks (M d : ℝ) : List ℕ → ℝ
    | a :: b :: l => max 0 (shortfall M d (node a)) ^ 2 * (Q (node a) - Q (node b)) +
        blocks M d (b :: l)
    | _ => 0

theorem blocks_le_Ico {M d : ℝ} (hM : 0 ≤ M) (hd : 0 ≤ d + 0.362) :
        ∀ (l : List ℕ) (a : ℕ), List.IsChain (· ≤ ·) (a :: l) → (∀ x ∈ a :: l, x ≤ 1024) →
            blocks M d (a :: l) ≤ ∑ i ∈ Finset.Ico a 1024, cell M d i
    | [], a, _, _ => by
        show (0:ℝ) ≤ _
        exact Finset.sum_nonneg fun i _ => cell_nonneg M d i
    | b :: l, a, hc, hl => by
        rw [List.isChain_cons_cons] at hc
        have ih := blocks_le_Ico hM hd l b hc.2 fun x hx => hl x (List.mem_cons_of_mem a hx)
        have t := block_le (M := M) (d := d) hM hd a (b - a)
        rw [Nat.add_sub_cancel' hc.1] at t
        rw [blocks, ← Finset.sum_Ico_consecutive _ hc.1 (hl b (by simp))]
        linarith

theorem blocks_le_sum {M d : ℝ} (hM : 0 ≤ M) (hd : 0 ≤ d + 0.362) {a : ℕ} {l : List ℕ}
        (hc : List.IsChain (· ≤ ·) (a :: l)) (hl : ∀ x ∈ a :: l, x ≤ 1024) :
        blocks M d (a :: l) ≤ Shape.Guard.sum M d := by
    refine (blocks_le_Ico hM hd l a hc hl).trans ?_
    rw [Shape.Guard.sum, Finset.range_eq_Ico]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.Ico_subset_Ico_left (Nat.zero_le a))
        fun i _ _ => cell_nonneg M d i

/-- One block's certified contribution: `S` bounds the shortfall below through a
lower bound `E` on the tilt, and `lo`, `hi` bound the tail values. -/
theorem block_ge {M d T E e S lo hi : ℝ} {a b : ℕ} (hM : 0 ≤ M)
        (hT : (d + 0.362) * node a - (d + 0.362) ^ 2 / 2 = T) (hE : E ≤ Real.exp T) (hE0 : 0 ≤ E)
        (he : Real.exp (-1) ≤ e)
        (hS : S ≤ (5.125 * (M * 0.9 * E) - e / node a) / (1 + M * 0.9 * E)) (hS0 : 0 ≤ S)
        (hlo : lo ≤ Q (node a)) (hhi : Q (node b) ≤ hi) (hD : 0 ≤ lo - hi) :
        S ^ 2 * (lo - hi) ≤ max 0 (shortfall M d (node a)) ^ 2 * (Q (node a) - Q (node b)) := by
    have u := node_pos a
    have f : M * 0.9 * E ≤ factor M d (node a) := by
        unfold factor tilt
        rw [hT]
        exact mul_le_mul (mul_le_mul_of_nonneg_left one_sub_eta hM) hE hE0
            (mul_nonneg hM (by linarith [one_sub_eta]))
    have s0 : S ≤ shortfall M d (node a) := hS.trans (sf_le (G := factor M d (node a))
        (b := Real.exp (-1) / node a) (mul_nonneg (mul_nonneg hM (by norm_num)) hE0) f
        (div_nonneg (exp_pos _).le u.le) (div_le_div_of_nonneg_right he u.le))
    have s := s0.trans (le_max_right 0 _)
    exact mul_le_mul (pow_le_pow_left₀ hS0 s 2) (by linarith) hD (by positivity)

end Witsenhausen.Anchor.Discharge
