import AnchorResponseMatrix

/-! Strict positivity of the diagonal for the reference panels. -/

open Set

namespace Witsenhausen.Anchor.Discharge.CoreAndValueScalars

open Reference Panel

/-- Bounding the differentiated Chebyshev recurrence by a geometric sequence
suffices for the small higher modes of the six reference curves. -/
private theorem mode_deriv {x : ℝ} (hx : x ∈ Icc (-1 : ℝ) 1) (n : ℕ) :
        |deriv (fun y => mode y n) x| ≤ 3 ^ n := by
    induction n using Nat.twoStepInduction with
    | zero => norm_num [mode]
    | one => norm_num [mode]
    | more n h₀ h₁ =>
        have d₀ := ((Cal.mode_smooth n).differentiable le_rfl x).hasDerivAt
        have d₁ := ((Cal.mode_smooth (n + 1)).differentiable le_rfl x).hasDerivAt
        have d : HasDerivAt (fun y : ℝ => 2 * y) 2 x := by
            simpa using (hasDerivAt_id' x).const_mul (2 : ℝ)
        have d₂ : HasDerivAt (fun y => mode y (n + 2))
                (2 * mode x (n + 1) + 2 * x * deriv (fun y => mode y (n + 1)) x -
                    deriv (fun y => mode y n) x) x := (d.mul d₁).sub d₀
        rw [d₂.deriv]
        refine (abs_sub _ _).trans ((add_le_add (abs_add_le _ _) h₀).trans ?_)
        rw [abs_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
        have p := mul_le_mul (abs_le.mpr hx) h₁ (abs_nonneg _) zero_le_one
        have q : (1 : ℝ) ≤ 3 ^ n := one_le_pow₀ (by norm_num)
        rw [pow_succ, pow_succ]
        rw [pow_succ] at p
        linarith only [mode_bound hx (n + 1), p, q]

private theorem dominance :
        ∀ i : Index, (∑ j : Fin 14, |coefficient i j.succ.succ| * 3 ^ (j.val + 2)) <
            coefficient i 1 := by
    decide +kernel

private theorem slope_pos (i : Index) {x : ℝ} (hx : x ∈ Icc (prev i 0) (base i)) :
        0 < slope i x := by
    let w := fun y : ℝ => 2 * (y - prev i 0) / (cut i 0 - prev i 0) - 1
    have width : 0 < cut i 0 - prev i 0 := by
        rw [cut_zero]
        linarith [nominal_width i]
    have hw : w x ∈ Icc (-1 : ℝ) 1 := by
        have a := div_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2)
            (sub_nonneg.mpr hx.1)) width.le
        have b : 2 * (x - prev i 0) / (cut i 0 - prev i 0) ≤ 2 := by
            rw [div_le_iff₀ width, cut_zero]
            linarith [hx.2]
        unfold w
        constructor <;> linarith
    have dw : HasDerivAt w (2 / (cut i 0 - prev i 0)) x := by
        have dy := ((hasDerivAt_id' x).sub_const (prev i 0)).const_mul (2 : ℝ)
        simpa only [mul_one] using (dy.div_const (cut i 0 - prev i 0)).sub_const 1
    let c := fun j : Fin 16 => phasePoly (curves i j) 0
    let d := fun n : ℕ => deriv (fun y => mode y n) (w x)
    have ds : HasDerivAt (signal i 0)
            ((∑ j : Fin 16, c j * d j) * (2 / (cut i 0 - prev i 0))) x := by
        rw [Finset.sum_mul]
        apply HasDerivAt.fun_sum
        intro j _
        rw [mul_assoc]
        exact ((((Cal.mode_smooth j).differentiable le_rfl (w x)).hasDerivAt.comp x
            dw).const_mul (c j))
    rw [Panel.slope, ds.deriv]
    apply mul_pos _ (div_pos (by norm_num) width)
    have bound : |∑ j : Fin 14, c j.succ.succ * d (j.val + 2)| < c 1 := by
        calc
            _ ≤ ∑ j : Fin 14, |c j.succ.succ| * 3 ^ (j.val + 2) := by
                refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
                rw [abs_mul]
                exact mul_le_mul_of_nonneg_left (mode_deriv hw _) (abs_nonneg _)
            _ < c 1 := by
                simp only [c, scaled, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^15),
                    div_mul_eq_mul_div, ← Finset.sum_div]
                apply div_lt_div_of_pos_right _ (by norm_num)
                exact_mod_cast dominance i
    rw [Fin.sum_univ_succ, Fin.val_zero, show d 0 = 0 by simp [d, mode],
        mul_zero, zero_add, Fin.sum_univ_succ]
    change 0 < c 1 * d 1 + _
    rw [show d 1 = 1 by simp [d, mode], mul_one, add_comm]
    exact neg_lt_iff_pos_add.mp (abs_lt.mp bound).1

private theorem separated : ∀ j : Fin 5,
        coefficient j.castSucc 0 + size j.castSucc <
            coefficient j.succ 0 - size j.succ := by
    decide +kernel

/-- The linear mode dominates the derivative on each face, and the entire
ranges of adjacent curves are separated at each seam. -/
theorem axes_positive (s : Site) (hs : s.Valid) : 0 < diag s := by
    cases s with
    | face i r z =>
        exact div_pos (by norm_num : (0 : ℝ) < 0.04) (slope_pos i (coord_mem i r hs))
    | seam j =>
        have span (i : Index) : prev i 0 ≤ base i := by linarith [nominal_width i]
        have a := (abs_le.mp (range_signal j.castSucc (right_mem_Icc.mpr (span _)))).2
        have b := (abs_le.mp (range_signal j.succ (left_mem_Icc.mpr (span _)))).1
        have gap : center j.castSucc + amplitude j.castSucc <
                center j.succ - amplitude j.succ := by
            rw [Panel.center, Panel.center, scaled, scaled, amp_scaled, amp_scaled,
                ← add_div, ← sub_div]
            apply div_lt_div_of_pos_right _ (by norm_num)
            exact_mod_cast separated j
        rw [diag]
        exact mul_pos (by norm_num) (sub_pos.mpr (by linarith only [a, b, gap]))

end Witsenhausen.Anchor.Discharge.CoreAndValueScalars
