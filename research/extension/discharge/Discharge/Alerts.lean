import Discharge.Normal
import Discharge.Phi
import Discharge.Gaussian

/-! `AlertCells.early`. With Q(x) ≤ φ(x)/x and both φ's shifted to φ(C),
the claim is (D+j)²/(C+j) ≤ (4/3.3)·D²·e^((C+1.8)j − 30.6), and the
exponential is at least 1 + 5.1(j − 6). -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory Set

/-- Mills' ratio: Q(x) ≤ φ(x)/x for x > 0. -/
theorem Q_le_phi_div {x : ℝ} (hx : 0 < x) : Q x ≤ phi x / x := by
    have h := Q_le_ratio (N := [1]) (D := [0, 1]) (c := 1) hx
        (fun y hy => by simp only [pe]; linarith)
        (fun y hy => by simp only [pe]; constructor <;> nlinarith)
        (fun y => by simp only [pe, pd, padd]; ring) (by norm_num)
    simpa [pe] using h

theorem alert_early : ∀ C D j : ℝ, 3.3 ≤ C → 6.6 ≤ D → 6 ≤ j →
        (D+j)^2*noise.real (Set.Ioi (C+j)) ≤
            Excess.baseRate C D*Excess.earlyFactor/phi 1.8*phi (j-1.8) := by
    intro C D j hC hD hj
    rw [noise_Ioi]
    have hx : 0 < C + j := by linarith
    have q := Q_le_phi_div hx
    rw [phi_shift (C+j) C] at q
    unfold Excess.baseRate Excess.earlyFactor
    rw [phi_shift (j-1.8) 1.8]
    have split : Real.exp ((C^2-(C+j)^2)/2) * Real.exp ((C+1.8)*j - 30.6) =
            Real.exp ((1.8^2-(j-1.8)^2)/2) * Real.exp (-6*(3.3+1.8)) := by
        rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
    have ey : 1 + 5.1*(j-6) ≤ Real.exp ((C+1.8)*j - 30.6) := by
        nlinarith [Real.add_one_le_exp ((C+1.8)*j - 30.6)]
    have pC := phi_pos C
    have p18 := phi_pos 1.8
    set A := Real.exp ((C^2-(C+j)^2)/2)
    set Y := Real.exp ((C+1.8)*j - 30.6)
    have hA : 0 < A := Real.exp_pos _
    have g : D^2*phi C/3.3*(4*Real.exp (-6*(3.3+1.8)))/phi 1.8*
            (phi 1.8*Real.exp ((1.8^2-(j-1.8)^2)/2)) =
            4/3.3*D^2*phi C*(Real.exp ((1.8^2-(j-1.8)^2)/2)*Real.exp (-6*(3.3+1.8))) := by
        field_simp
    rw [g, ← split]
    have r : (D+j)^2 ≤ D^2*(1+5*j/33)^2 := by
        have : D + j ≤ D*(1+5*j/33) := by
            nlinarith [mul_nonneg (sub_nonneg.2 hD) (by linarith : (0:ℝ) ≤ j)]
        nlinarith
    have p1 : 3.3*(1+5*j/33)^2 ≤ 4*(3.3+j)*(1+5.1*(j-6)) := by
        nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ j-6) (by linarith : (0:ℝ) ≤ j-6)]
    have poly : (D+j)^2*3.3 ≤ 4*D^2*(C+j)*Y := by
        have s0 : 0 ≤ 1+5.1*(j-6) := by linarith
        have D2 : 0 ≤ D^2 := sq_nonneg D
        nlinarith [mul_le_mul_of_nonneg_left p1 D2, mul_le_mul_of_nonneg_left ey
            (by positivity : 0 ≤ 4*D^2*(C+j)), mul_le_mul_of_nonneg_left
            (by linarith : 3.3+j ≤ C+j) (by positivity : 0 ≤ 4*D^2*(1+5.1*(j-6)))]
    calc (D+j)^2 * Q (C+j) ≤ (D+j)^2 * (phi C * A / (C+j)) :=
            mul_le_mul_of_nonneg_left q (sq_nonneg _)
      _ ≤ 4/3.3*D^2*phi C*(A*Y) := by
            rw [show (D+j)^2 * (phi C * A / (C+j)) = (D+j)^2*3.3 * (phi C * A) / (3.3*(C+j)) by
                field_simp]
            rw [div_le_iff₀ (by positivity)]
            have := mul_le_mul_of_nonneg_right poly (by positivity : 0 ≤ phi C * A)
            nlinarith

theorem hasDerivAt_Q (x : ℝ) : HasDerivAt Q (-phi x) x := by
    have e : Q = fun y => ((∫ t, phi t) - ∫ t in Iic 0, phi t) - ∫ t in (0:ℝ)..y, phi t := by
        funext y
        have a := intervalIntegral.integral_Iic_add_Ioi (μ := volume) (f := phi) (b := y)
            phi_integrable.integrableOn phi_integrable.integrableOn
        have b := intervalIntegral.integral_Iic_sub_Iic (μ := volume) (f := phi) (a := 0) (b := y)
            phi_integrable.integrableOn phi_integrable.integrableOn
        unfold Q; linarith
    rw [e]
    have c : Continuous phi := continuous_iff_continuousAt.2 fun x => (hasDerivAt_phi x).continuousAt
    exact (c.integral_hasStrictDerivAt 0 x).hasDerivAt.const_sub _

/-- Mills' lower bound: Q(x) ≥ φ(x)·x/(1+x²). -/
theorem Q_ge_mills {C : ℝ} (hC : 1 ≤ C) : phi C * C / (1 + C^2) ≤ Q C := by
    have h := ratio_le_Q (N := [0, 1]) (D := [1, 0, 1]) (c := -2) (t := C) (by linarith)
        (fun x hx => by simp only [pe]; nlinarith)
        (fun x hx => by simp only [pe]; constructor <;> nlinarith)
        (fun x => by simp only [pe, pd, padd]; ring)
        (by norm_num)
        (fun x hx => by
            have : pe [1, 0, 1] x = 1 + x^2 := by simp only [pe]; ring
            rw [this]; nlinarith [sq_nonneg x, sq_nonneg (x^2)])
    have n : pe [0, 1] C = C := by simp only [pe]; ring
    have d : pe [1, 0, 1] C = 1 + C^2 := by simp only [pe]; ring
    rwa [n, d] at h

/-- The hazard φ/Q stays below C + 1/C left of C: k·Q − φ decreases up to k. -/
theorem phi_le_hazard {C x : ℝ} (hC : 1 ≤ C) (hx : x ≤ C) : phi x ≤ (C + 1/C) * Q x := by
    set k := C + 1/C with hk
    have kC : C < k := by have : 0 < 1/C := by positivity
                          linarith
    have hG : ∀ y, HasDerivAt (fun y => k * Q y - phi y) (phi y * (y - k)) y := fun y => by
        convert ((hasDerivAt_Q y).const_mul k).sub (hasDerivAt_phi y) using 1; ring
    have anti : AntitoneOn (fun y => k * Q y - phi y) (Iic C) := by
        refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Iic C)
            (fun y _ => (hG y).continuousAt.continuousWithinAt)
            (fun y _ => (hG y).hasDerivWithinAt) ?_
        intro y hy
        rw [interior_Iic] at hy
        exact mul_nonpos_of_nonneg_of_nonpos (phi_pos y).le (by linarith [hy.out])
    have g := anti hx right_mem_Iic hx
    have m := Q_ge_mills hC
    have kq : k * (phi C * C / (1 + C^2)) = phi C := by
        rw [hk]; field_simp; ring
    have kpos : 0 ≤ k := by linarith
    nlinarith [mul_le_mul_of_nonneg_left m kpos]

theorem alert_middle : ∀ C w : ℝ, 3.3 ≤ C → 0 ≤ w →
        noise.real (Set.Ioi (C-w)) ≤ phi C/3.3*Real.exp ((C+1/C)*w) := by
    intro C w hC hw
    rw [noise_Ioi]
    set k := C + 1/C with hk
    have hF : ∀ v, HasDerivAt (fun v => Q (C - v) * Real.exp (-(k*v)))
            (-(Real.exp (-(k*v)) * (k * Q (C-v) - phi (C-v)))) v := fun v => by
        have q := (hasDerivAt_Q (C - v)).comp v ((hasDerivAt_id' v).const_sub C)
        have e := ((hasDerivAt_id' v).const_mul k).neg.exp
        convert q.mul e using 1
        simp only [Function.comp, mul_one, Pi.neg_apply]
        ring
    have anti : AntitoneOn (fun v => Q (C - v) * Real.exp (-(k*v))) (Ici 0) := by
        refine antitoneOn_of_hasDerivWithinAt_nonpos (convex_Ici 0)
            (fun v _ => (hF v).continuousAt.continuousWithinAt)
            (fun v _ => (hF v).hasDerivWithinAt) ?_
        intro v hv
        rw [interior_Ici] at hv
        have h := phi_le_hazard (C := C) (x := C - v) (by linarith) (by linarith [hv.out])
        have := Real.exp_pos (-(k*v))
        nlinarith
    have f := anti left_mem_Ici hw hw
    simp only [sub_zero, mul_zero, neg_zero, Real.exp_zero, mul_one] at f
    have up := Q_le_phi_div (by linarith : 0 < C)
    have c33 : phi C / C ≤ phi C / 3.3 := div_le_div_of_nonneg_left (phi_pos C).le (by norm_num) hC
    have ek : Real.exp (-(k*w)) * Real.exp (k*w) = 1 := by rw [← Real.exp_add]; simp
    have epos := Real.exp_pos (k*w)
    calc Q (C-w) = Q (C-w) * Real.exp (-(k*w)) * Real.exp (k*w) := by rw [mul_assoc, ek, mul_one]
      _ ≤ Q C * Real.exp (k*w) := mul_le_mul_of_nonneg_right f epos.le
      _ ≤ phi C / 3.3 * Real.exp (k*w) := mul_le_mul_of_nonneg_right (up.trans c33) epos.le

end Witsenhausen.Anchor.Discharge
