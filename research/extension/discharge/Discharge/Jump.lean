import Discharge.Normal

/-! Lower bounds for `∫ JumpTest.bill` over pieces `[p, q] ⊆ [1/6, 0.99]`. If
`w q ≤ W` then on the piece `bill h ≥ φ(W) (1 - e^{6(W-3)})² h`, whose integral is
exact. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory Real Set intervalIntegral

theorem phi_continuous : Continuous phi := by
    have e : phi = fun x => phi 0 * exp (-(x^2/2)) := funext phi_exp
    rw [e]
    fun_prop

theorem jump_w_continuousOn : ContinuousOn JumpTest.w (Icc (1/6) 0.99) := by
    have pos : ∀ x ∈ Icc (1/6:ℝ) 0.99, 0 < 1 - x := fun x hx =>
        sub_pos.2 (lt_of_le_of_lt hx.2 (by norm_num))
    have d : ContinuousOn (fun h : ℝ => h / (1 - h)) (Icc (1/6) 0.99) :=
        continuousOn_id.div (continuousOn_const.sub continuousOn_id) fun x hx => (pos x hx).ne'
    have l := d.log fun x hx => (div_pos (lt_of_lt_of_le (by norm_num) hx.1) (pos x hx)).ne'
    exact continuousOn_const.add ((ContinuousOn.sup continuousOn_const l).div_const 6)

theorem jump_bill_ii {a b : ℝ} (ha : 1/6 ≤ a) (hab : a ≤ b) (hb : b ≤ 0.99) :
        IntervalIntegrable JumpTest.bill volume a b := by
    have w := jump_w_continuousOn.mono (Icc_subset_Icc ha hb)
    have c : ContinuousOn JumpTest.bill (Icc a b) := by
        unfold JumpTest.bill JumpTest.ratio
        exact (continuousOn_id.mul (phi_continuous.comp_continuousOn w)).mul
            ((continuousOn_const.sub (continuous_exp.comp_continuousOn
                (continuousOn_const.mul (w.sub continuousOn_const)))).pow 2)
    exact c.intervalIntegrable_of_Icc hab

/-- One piece: `w q ≤ W` is certified by `q/(1-q) ≤ e^{6(W-1.8)}`. -/
theorem jump_piece {p q W E R : ℝ} (hp : 1/6 ≤ p) (hpq : p ≤ q) (hq : q ≤ 0.99)
        (hW : 1.8 ≤ W) (hL : q / (1 - q) ≤ exp (6 * (W - 1.8)))
        (hE : E ≤ exp (-(W^2/2))) (hR : exp (6 * (W - 3)) ≤ R) (hR1 : R ≤ 1) :
        0.39894228 * E * (1 - R)^2 * ((q^2 - p^2)/2) ≤ ∫ h in p..q, JumpTest.bill h := by
    have key : ∀ h ∈ Icc p q, 0.39894228 * E * (1 - R)^2 * h ≤ JumpTest.bill h := by
        intro h ⟨h1, h2⟩
        have h0 : 0 < h := by linarith
        have wle : JumpTest.w h ≤ W := by
            have m : h / (1 - h) ≤ q / (1 - q) := by
                rw [div_le_div_iff₀ (by linarith) (by linarith)]
                nlinarith
            have l : log (h / (1 - h)) ≤ 6 * (W - 1.8) := by
                rw [log_le_iff_le_exp (div_pos h0 (by linarith))]
                exact m.trans hL
            have := max_le (by linarith : (0:ℝ) ≤ 6 * (W - 1.8)) l
            unfold JumpTest.w
            linarith
        have wge : 1.8 ≤ JumpTest.w h := by
            unfold JumpTest.w
            have := le_max_left 0 (log (h / (1 - h)))
            linarith
        have ph : 0.39894228 * E ≤ phi (JumpTest.w h) := by
            have e1 : exp (-(W^2/2)) ≤ exp (-(JumpTest.w h ^ 2/2)) :=
                exp_le_exp.2 (by nlinarith [mul_le_mul wle wle (by linarith) (by linarith)])
            calc 0.39894228 * E ≤ 0.39894228 * exp (-(W^2/2)) := by linarith
                _ ≤ phi 0 * exp (-(W^2/2)) :=
                    mul_le_mul_of_nonneg_right phi_zero_gt.le (exp_pos _).le
                _ ≤ phi 0 * exp (-(JumpTest.w h ^ 2/2)) :=
                    mul_le_mul_of_nonneg_left e1 (phi_pos 0).le
                _ = phi (JumpTest.w h) := (phi_exp _).symm
        have rr : 1 - R ≤ 1 - JumpTest.ratio h := by
            unfold JumpTest.ratio
            have := exp_le_exp.2 (show 6 * (JumpTest.w h - 3) ≤ 6 * (W - 3) by linarith)
            linarith
        have sq := pow_le_pow_left₀ (by linarith : (0:ℝ) ≤ 1 - R) rr 2
        unfold JumpTest.bill
        calc 0.39894228 * E * (1 - R)^2 * h = h * (0.39894228 * E) * (1 - R)^2 := by ring
            _ ≤ h * phi (JumpTest.w h) * (1 - JumpTest.ratio h)^2 :=
                mul_le_mul (mul_le_mul_of_nonneg_left ph h0.le) sq (sq_nonneg _)
                    (mul_nonneg h0.le (phi_pos _).le)
    have i1 : IntervalIntegrable (fun h => 0.39894228 * E * (1 - R)^2 * h) volume p q :=
        (continuous_const.mul continuous_id).intervalIntegrable p q
    have m := integral_mono_on hpq i1 (jump_bill_ii hp hpq hq) key
    rw [intervalIntegral.integral_const_mul, integral_id] at m
    exact m

end Witsenhausen.Anchor.Discharge
