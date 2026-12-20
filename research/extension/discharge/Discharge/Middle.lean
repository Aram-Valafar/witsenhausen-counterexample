import Discharge.Alerts
import Discharge.Incident
import Discharge.Screen

/-! `CenterCells.middle.mass`. All four masses are values of Q at a/5, b/5 with
a/5 ∈ [−1, −0.08] or b/5 ∈ [0.08, 1]. Point values of Q come from alternating
Taylor bounds for e^{−y}, and the reductions use only that Q is antitone and
that 10Q(w) − 9Q(w + 0.425) is antitone on [0, ∞). -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set

theorem Q_add_Q_neg (x : ℝ) : Q x + Q (-x) = 1 := by
    have h := measureReal_compl (μ := noise) (measurableSet_Ioi (a := -x))
    rw [compl_Ioi, noise_Iic_neg, noise_Ioi, measureReal_univ_eq_one] at h
    linarith

theorem exp_neg_le2 {y : ℝ} (hy : 0 ≤ y) : exp (-y) ≤ 1 - y + y^2/2 := by
    have := nonneg_of_deriv (f := fun y => 1 - y + y^2/2 - exp (-y)) (f' := fun y => -1 + y + exp (-y))
        (fun y => by
            have := ((((hasDerivAt_id y).const_sub 1).add ((hasDerivAt_pow 2 y).div_const 2)).sub
                (hasDerivAt_neg y).exp)
            convert this using 1; simp)
        (by simp) (fun y _ => by linarith [add_one_le_exp (-y)]) hy
    simp only at this
    linarith

theorem exp_neg_ge3 {y : ℝ} (hy : 0 ≤ y) : 1 - y + y^2/2 - y^3/6 ≤ exp (-y) := by
    have := nonneg_of_deriv (f := fun y => exp (-y) - (1 - y + y^2/2 - y^3/6))
        (f' := fun y => -exp (-y) + 1 - y + y^2/2)
        (fun y => by
            have := (hasDerivAt_neg y).exp.sub (((((hasDerivAt_id y).const_sub 1).add
                ((hasDerivAt_pow 2 y).div_const 2)).sub ((hasDerivAt_pow 3 y).div_const 6)))
            convert this using 1
            · simp; ring)
        (by simp) (fun y hy => by linarith [exp_neg_le2 hy]) hy
    simp only at this
    linarith

theorem phi_eq (x : ℝ) : phi x = phi 0 * exp (-(x^2/2)) := phi_exp x

/-- Q(x) ≥ 1/2 − φ(0)(x − x³/6 + x⁵/40) for x ≥ 0. -/
theorem Q_lo5 {x : ℝ} (hx : 0 ≤ x) : 1/2 - phi 0 * (x - x^3/6 + x^5/40) ≤ Q x := by
    have := nonneg_of_deriv (f := fun x => Q x - 1/2 + phi 0 * (x - x^3/6 + x^5/40))
        (f' := fun x => -phi x + phi 0 * (1 - x^2/2 + x^4/8))
        (fun x => by
            have := ((hasDerivAt_Q x).sub_const (1/2)).add ((((hasDerivAt_id x).sub
                ((hasDerivAt_pow 3 x).div_const 6)).add ((hasDerivAt_pow 5 x).div_const 40)).const_mul (phi 0))
            exact this.congr_deriv (by
                rw [show (3:ℕ) - 1 = 2 from rfl, show (5:ℕ) - 1 = 4 from rfl]; push_cast; ring))
        (by simp [Q_zero]) (fun x _ => by
            dsimp only
            rw [phi_eq x]
            have e := exp_neg_le2 (by positivity : 0 ≤ x^2/2)
            have p := (phi_pos 0).le
            nlinarith [mul_le_mul_of_nonneg_left e p]) hx
    simp only at this
    linarith

/-- Q(x) ≤ 1/2 − φ(0)(x − x³/6 + x⁵/40 − x⁷/336) for x ≥ 0. -/
theorem Q_up7 {x : ℝ} (hx : 0 ≤ x) : Q x ≤ 1/2 - phi 0 * (x - x^3/6 + x^5/40 - x^7/336) := by
    have := nonneg_of_deriv (f := fun x => 1/2 - phi 0 * (x - x^3/6 + x^5/40 - x^7/336) - Q x)
        (f' := fun x => -(phi 0 * (1 - x^2/2 + x^4/8 - x^6/48)) + phi x)
        (fun x => by
            have := ((((((hasDerivAt_id x).sub ((hasDerivAt_pow 3 x).div_const 6)).add
                ((hasDerivAt_pow 5 x).div_const 40)).sub ((hasDerivAt_pow 7 x).div_const 336)).const_mul
                (phi 0)).const_sub (1/2)).sub (hasDerivAt_Q x)
            exact this.congr_deriv (by
                rw [show (3:ℕ) - 1 = 2 from rfl, show (5:ℕ) - 1 = 4 from rfl,
                    show (7:ℕ) - 1 = 6 from rfl]; push_cast; ring))
        (by simp [Q_zero]) (fun x _ => by
            dsimp only
            rw [phi_eq x]
            have e := exp_neg_ge3 (by positivity : 0 ≤ x^2/2)
            have p := (phi_pos 0).le
            nlinarith [mul_le_mul_of_nonneg_left e p]) hx
    simp only at this
    linarith

theorem middle_core (v : ℝ) (h1 : 0.08 ≤ v) (h2 : v ≤ 1) : 3 * Q v + 2 * Q (1.08 - v) ≤ 2 := by
    have p0 := phi_zero_gt
    have q08 := Q_up7 (x := 0.08) (by norm_num)
    rcases le_total v (1/2) with h | h
    · have a := Q_anti h1
      have b := Q_anti (show (0.58:ℝ) ≤ 1.08 - v by linarith)
      have q58 := Q_up7 (x := 0.58) (by norm_num)
      norm_num at q08 q58 a b ⊢
      nlinarith
    · have a := Q_anti h
      have b := Q_anti (show (0.08:ℝ) ≤ 1.08 - v by linarith)
      have q5 := Q_up7 (x := 1/2) (by norm_num)
      norm_num at q08 q5 a b ⊢
      nlinarith

theorem middle_core2 (w : ℝ) (h0 : 0 ≤ w) (h1 : w ≤ 1) : 1 - Q 1 ≤ 10 * Q w - 9 * Q (w + 0.425) := by
    have anti : AntitoneOn (fun w => 10 * Q w - 9 * Q (w + 0.425)) (Ici 0) := by
        refine antitoneOn_of_hasDerivWithinAt_nonpos (f' := fun w => -(10 * phi w) + 9 * phi (w + 0.425))
            (convex_Ici 0) (fun y _ => ?_) (fun y _ => ?_) ?_
        · exact (((hasDerivAt_Q y).const_mul 10).sub
            (((hasDerivAt_Q (y + 0.425)).comp y ((hasDerivAt_id y).add_const 0.425)).const_mul 9)).continuousAt.continuousWithinAt
        · have := ((hasDerivAt_Q y).const_mul 10).sub
            (((hasDerivAt_Q (y + 0.425)).comp y ((hasDerivAt_id y).add_const 0.425)).const_mul 9)
          convert this.hasDerivWithinAt using 1; simp
        · intro y hy
          rw [interior_Ici] at hy
          have := phi_le_phi (α := 1) (a := y + 0.425) (b := y) (by
            rw [← exp_zero]; exact exp_le_exp.2 (by nlinarith [hy.out.le]))
          linarith [phi_pos y]
    have m := anti h0 (show (0:ℝ) ≤ 1 by norm_num) h1
    simp only at m
    have p0 := phi_zero_gt
    have p1 := phi_zero_lt
    have lo := Q_lo5 (x := 1) (by norm_num)
    have up := Q_up7 (x := 1 + 0.425) (by norm_num)
    norm_num at lo up m ⊢
    nlinarith

theorem source_Iio_eq (a : ℝ) : source.real (Iio a) = 1 - Q (a/5) := by
    haveI := noAtoms_gaussianReal (μ := 0) (v := 25) (by norm_num)
    have h := measureReal_compl (μ := source) (measurableSet_Ici (a := a))
    rw [compl_Ici, measureReal_univ_eq_one, ← measureReal_congr (Ioi_ae_eq_Ici (a := a)),
        source_Ioi] at h
    exact h

theorem middle_mass : ∀ a b : ℝ, -5 ≤ a → b ≤ 5 → 5.4 < b-a →
        let m := source.real (Ioo a b)
        source.real (Iio a) ≤ 2*m ∧ source.real (Ioi b) ≤ 2*m ∧
        m/9 ≤ source.real (Ioo (a-2.125) a) ∧ m/9 ≤ source.real (Ioo b (b+2.125)) := by
    intro a b ha hb hab
    simp only
    rw [source_Ioo (by linarith), source_Iio_eq, source_Ioi, source_Ioo (by linarith),
        source_Ioo (by linarith)]
    -- a/5 = -v with v ∈ [0.08, 1], b/5 ∈ [0.08, 1]
    have sa := Q_add_Q_neg (-(a/5))
    rw [neg_neg] at sa
    have qb : Q (b/5) ≤ Q ((a+5.4)/5) := Q_anti (by linarith)
    have qa : Q ((b-5.4)/5) ≤ Q (a/5) := Q_anti (by linarith)
    have qb1 : Q 1 ≤ Q (b/5) := Q_anti (by linarith)
    have qa1 : Q (a/5) ≤ Q (-1) := Q_anti (by linarith)
    have s1 := Q_add_Q_neg 1
    have c1 := middle_core (-(a/5)) (by linarith) (by linarith)
    have c2 := middle_core (b/5) (by linarith) (by linarith)
    have e1 : (a+5.4)/5 = 1.08 - -(a/5) := by ring
    have sb := Q_add_Q_neg (1.08 - b/5)
    have e2 : -(1.08 - b/5) = (b-5.4)/5 := by ring
    rw [e2] at sb
    rw [← e1] at c1
    have d1 := middle_core2 (-(a/5)) (by linarith) (by linarith)
    have d2 := middle_core2 (b/5) (by linarith) (by linarith)
    have sd := Q_add_Q_neg (-(a/5) + 0.425)
    have e3 : -(-(a/5) + 0.425) = (a-2.125)/5 := by ring
    rw [e3] at sd
    have e4 : b/5 + 0.425 = (b+2.125)/5 := by ring
    rw [e4] at d2
    refine ⟨by linarith, by linarith, by linarith, by linarith⟩

end Witsenhausen.Anchor.Discharge
