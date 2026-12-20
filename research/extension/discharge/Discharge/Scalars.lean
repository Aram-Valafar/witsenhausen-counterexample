import AnchorStageH
import Discharge.Phi

/-! Premises that compare `phi`, `exp` and `log` at fixed rational points.

Each statement is copied from the premise field it discharges; `Check.lean`
confirms that the types agree. Every proof reduces to `exp_bound`, the
certified exponential bound of `Discharge.Exp`, plus rational arithmetic. -/

namespace Witsenhausen.Anchor.Discharge

open Real

/-! `ExteriorCells.first.{right,left,sharp}.starts` -/

theorem first_right_starts :
        0.51 * phi (4.225 - 1.9) ≤ phi (1.9 + 0.67) * Real.exp (-(0.105 / 2)) :=
    phi_le_phi_exp (by exp_bound)

theorem first_left_starts :
        6.4 * phi (5.125 - 1.9) ≤ phi (1.9 + 0.57) * Real.exp (-(0.105 / 2)) :=
    phi_le_phi_exp (by exp_bound)

theorem first_sharp_starts :
        6.4 * phi (5.1 - 1.9) ≤ phi (1.9 + 0.406) * Real.exp (-(0.105 / 2)) :=
    phi_le_phi_exp (by exp_bound)

/-! Kernel separations: `ShapeCells.convexity.kernel.same.cross`,
`LocationCells.kernel.wide.{cross,near}` -/

theorem kernel_same_cross : 8000 * phi (6.125 - 0.362) ≤ phi (10 - 6.125) :=
    phi_le_phi (by exp_bound)

theorem kernel_wide_cross : 15000 * phi (6.125 - 0.412) ≤ phi (9.75 - 6.125) :=
    phi_le_phi (by exp_bound)

theorem kernel_wide_near : 15000 * phi (7 - 1.98) ≤ phi (1.98 + 0.412) :=
    phi_le_phi (by exp_bound)

/-! Binary windows: `LocationCells.prices.table.check`,
`CalibrationCells.strip.binary.{left,right}` -/

theorem terminal_left : phi Binary.terminal.gap ≤ Binary.terminal.lower * phi Binary.terminal.width :=
    phi_le_mul_phi (by simp only [Binary.terminal]; exp_bound)

theorem terminal_right : Binary.terminal.upper * phi Binary.terminal.gap ≤ phi Binary.terminal.width :=
    phi_le_phi (by simp only [Binary.terminal]; exp_bound)

theorem earlier_left : phi Binary.earlier.gap ≤ Binary.earlier.lower * phi Binary.earlier.width :=
    phi_le_mul_phi (by simp only [Binary.earlier]; exp_bound)

theorem earlier_right : Binary.earlier.upper * phi Binary.earlier.gap ≤ phi Binary.earlier.width :=
    phi_le_phi (by simp only [Binary.earlier]; exp_bound)

theorem reflected_left :
        phi Binary.reflected.gap ≤ Binary.reflected.lower * phi Binary.reflected.width :=
    phi_le_mul_phi (by simp only [Binary.reflected]; exp_bound)

theorem reflected_right :
        Binary.reflected.upper * phi Binary.reflected.gap ≤ phi Binary.reflected.width :=
    phi_le_phi (by simp only [Binary.reflected]; exp_bound)

/-! `CalibrationCells.tail.induction` -/

theorem jump_early : 0.8 / (1 - 0.8) ≤ Real.exp (6 * (1.5 - 1)) * (1 / 6 / (1 - 1 / 6)) := by
    have h : (20.05:ℝ) ≤ Real.exp (6 * (1.5 - 1)) := by exp_bound
    norm_num at h ⊢
    linarith

theorem jump_fifth : 0.85 / (1 - 0.85) ≤ Real.exp (6 * (2.1 - 1.8)) * (1 / 2 / (1 - 1 / 2)) := by
    have h : (6:ℝ) ≤ Real.exp (6 * (2.1 - 1.8)) := by exp_bound
    norm_num at h ⊢
    linarith

theorem jump_end_lt : Real.log (0.99 / (1 - 0.99)) < 6 * (3 - 1.8) := by
    rw [Real.log_lt_iff_lt_exp (by norm_num)]
    exp_bound

theorem slope_far : 0.37 * Real.exp (-8) * 64 * 1.25 < 0.23 := by
    have h : Real.exp (-8) ≤ 0.00034 := by exp_bound
    linarith

theorem concentration_low : Excess.chance 3.96 < 7e-4 := by
    rw [Excess.chance, if_pos (by norm_num)]
    exp_bound

theorem alert_small : phi 3.3 / 3.3 * (Excess.earlyFactor + 1 / 0.6) ≤ 89e-5 := by
    have p := phi_zero_lt
    have q := phi_pos 0
    have e1 : Real.exp (-(3.3^2/2)) ≤ 0.00432 := by exp_bound
    have e2 : Real.exp (-6*(3.3+1.8)) ≤ 1e-13 := by exp_bound
    calc phi 3.3 / 3.3 * (Excess.earlyFactor + 1 / 0.6)
            = phi 0 * Real.exp (-(3.3^2/2)) / 3.3 * (4 * Real.exp (-6*(3.3+1.8)) + 1 / 0.6) := by
                rw [phi_exp]; rfl
        _ ≤ 0.398942281 * 0.00432 / 3.3 * (4 * 1e-13 + 1 / 0.6) := by
                gcongr
        _ ≤ 89e-5 := by norm_num

theorem probe_mass : Real.exp (-3e-3) + Real.exp (-3.96 * 39 / 25) ≤ 1 := by
    have a : Real.exp (-3e-3) ≤ 0.997005 := by exp_bound
    have b : Real.exp (-3.96 * 39 / 25) ≤ 0.0021 := by exp_bound
    linarith

/-! `ValueCells.excluded.loss` -/

theorem negative_next :
        Real.exp (-(8.4 * 2.6) + SeventhTest.Window.bias 27e-3 23e-3 (12.125 + 7)) ≤ 1e-9 := by
    have l : -0.75 ≤ Real.log (1 - 27e-3 * (12.125 + 7)) := by
        rw [Real.le_log_iff_exp_le (by norm_num)]
        exp_bound
    calc _ ≤ Real.exp (-(8.4 * 2.6) + (0.75 + 23e-3 ^ 2 + 0.000002)) := by
                gcongr
                unfold SeventhTest.Window.bias SeventhTest.Window.gapLog
                linarith
        _ ≤ 1e-9 := by exp_bound

theorem corners_excess : 1.22 * SeventhTest.Window.roof * Real.exp (-13.9) ≤ 2e-2 := by
    have a : Real.exp (13.5*7.66-13.5^2/2-1) ≤ 79700 := by exp_bound
    have b : Real.exp (-13.9) ≤ 9.2e-7 := by exp_bound
    unfold SeventhTest.Window.roof
    calc 1.22 * (Real.exp (13.5*7.66-13.5^2/2-1) / (13.5-7.66)) * Real.exp (-13.9)
            ≤ 1.22 * (79700 / (13.5-7.66)) * 9.2e-7 := by gcongr
        _ ≤ 2e-2 := by norm_num

end Witsenhausen.Anchor.Discharge
