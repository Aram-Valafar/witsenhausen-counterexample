import AnchorDisplacements

/-! Gaussian pairing for an insertion. The logistic transition is centered
at k, so the lower-noise half receives the larger density. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

def switch (x : ℝ) := Real.exp x/(1+Real.exp x)
def wave (L k z : ℝ) := switch (L*(z-k))
def balanceWave (L k z : ℝ) :=
    (wave L k z-(Ioi k).indicator (fun _ => 1) z)

theorem switch_nn (x : ℝ) : 0 ≤ switch x := by unfold switch; positivity

theorem switch_le (x : ℝ) : switch x ≤ 1 :=
    (div_le_one (by positivity)).mpr (le_add_of_nonneg_left zero_le_one)

theorem switch_sum (x : ℝ) : switch x+switch (-x) = 1 := by
    unfold switch
    rw [Real.exp_neg]
    field_simp
    ring

theorem moderate_wave (L k : ℝ) : Moderate (wave L k) := by
    apply (moderate_const 1).majorant (by unfold wave switch;fun_prop)
    intro z
    rw [abs_of_nonneg (show 0 ≤ wave L k z from switch_nn _)]
    exact switch_le _

theorem paired (L : ℝ) {k : ℝ} (p : 0 ≤ k) (z : ℝ) :
        0 ≤ balanceWave L k (k+z)*tilt (-k) z +
            balanceWave L k (k+ -z)*tilt (-k) (-z) := by
    have w (z : ℝ) (u : 0 ≤ z) :
            0 ≤ balanceWave L k (k+z)*tilt (-k) z +
                balanceWave L k (k+ -z)*tilt (-k) (-z) := by
        rcases u.eq_or_lt with h|h
        · subst z
          simp [balanceWave,wave,switch,tilt]
          positivity
        have e : tilt (-k) z ≤ tilt (-k) (-z) :=
            Real.exp_le_exp.mpr (by nlinarith)
        unfold balanceWave wave
        rw [indicator_of_mem (mem_Ioi.mpr (show k < k+z by linarith)),
            indicator_of_notMem (show k + -z ∉ Ioi k from mt mem_Ioi.mp (by linarith)),
            add_sub_cancel_left,add_sub_cancel_left,mul_neg]
        have j := mul_le_mul_of_nonneg_left e (switch_nn (-(L*z)))
        linarith only [j,congrArg (· * tilt (-k) z) (switch_sum (L*z))]
    rcases le_total 0 z with h|h
    · exact w z h
    simpa only [neg_neg,add_comm] using w (-z) (neg_nonneg.mpr h)

theorem switch_bound (L : ℝ) {k : ℝ} (p : 0 ≤ k) :
        noise.real (Ioi k) ≤ ∫ z, wave L k z ∂noise := by
    have a : Moderate ((Ioi k).indicator (fun _ => (1:ℝ))) := by
        apply (moderate_const 1).majorant (measurable_const.indicator measurableSet_Ioi)
        intro x
        simp [indicator]; split <;> norm_num
    have b := (moderate_wave L k).sub a
    let f (z : ℝ) := balanceWave L k (k+z)*tilt (-k) z
    have m : Moderate f := (b.translate k).mul (moderate_tilt _)
    have n : Moderate (fun z => f (-z)) := by simpa using m.reverse 0
    have w : 0 ≤ ∫ z, f z + f (-z) ∂noise := integral_nonneg (fun z => paired L p z)
    rw [integral_add (m.integrable 0 1) (n.integrable 0 1),symmetric_integral m.measurable] at w
    have l : 0 ≤ ∫ z, balanceWave L k z ∂noise := by
        rw [change_noise (f := balanceWave L k) b.measurable k]
        change 0 ≤ ∫ z, f z ∂gaussianReal 0 1
        linarith only [w]
    unfold balanceWave at l
    rw [integral_sub ((moderate_wave L k).integrable 0 1) (a.integrable 0 1),
        integral_indicator measurableSet_Ioi,setIntegral_const,smul_eq_mul,mul_one] at l
    exact sub_nonneg.mp l

theorem wave_price {P : Past} {u L k r : ℝ} (p : 0 ≤ k) (q : 0 ≤ r)
        (e : ∀ z, r ≤ P.d u z) (m : ∀ z ≤ 5, P.mass*phi z*Real.exp (L*(z-k)) ≤
            P.old.den (u-z)) :
        r^2*(noise.real (Ioi k)-noise.real (Ioi 5)) ≤ P.A u := by
    have i := ((moderate_wave L k).integrable 0 1).sub
        ((integrable_const (1:ℝ)).indicator (measurableSet_Ioi (a := (5:ℝ))))
    have f := integral_mono (i.const_mul (r^2))
        (((P.mod_h u).mul (P.mod_d u).sq).integrable 0 1) (by
            intro z
            change r^2*(wave L k z-(Ioi 5).indicator (fun _ => 1) z) ≤ P.h u z*P.d u z^2
            rcases le_or_gt z 5 with t|t
            · rw [indicator_of_notMem (mt mem_Ioi.mp (not_lt.mpr t)),sub_zero,mul_comm]
              refine mul_le_mul ?_ (pow_le_pow_left₀ q (e z) 2) (sq_nonneg r) (P.bounds u z).1.le
              unfold wave switch
              rw [div_le_iff₀ (by positivity)]
              apply le_of_mul_le_mul_left _ (mul_pos P.pos (phi_pos z))
              linarith only [mul_le_mul_of_nonneg_right (m z t)
                  (sub_nonneg.mpr (P.bounds u z).2.le),P.h_balance u z]
            · rw [indicator_of_mem (mem_Ioi.mpr t)]
              exact le_trans (mul_nonpos_of_nonneg_of_nonpos (sq_nonneg _)
                  (sub_nonpos.mpr (switch_le _))) (mul_nonneg (P.bounds u z).1.le (sq_nonneg _)))
    simp only [Pi.sub_apply] at f
    rw [integral_const_mul,integral_sub ((moderate_wave L k).integrable 0 1)
        ((integrable_const _).indicator measurableSet_Ioi),integral_indicator measurableSet_Ioi,
        setIntegral_const,smul_eq_mul,mul_one] at f
    rw [P.formula]
    exact le_trans (mul_le_mul_of_nonneg_left (sub_le_sub (switch_bound L p) le_rfl)
        (sq_nonneg _)) f

end Excess

end

end Witsenhausen.Anchor
