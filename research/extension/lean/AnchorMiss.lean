import AnchorWalk

/-! Capped receiver for the terminal replacement. On misses below the old
signal the likelihood is tilted back to that signal before integrating. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {b C D u v : ℝ}

def capped (g : ℝ → ℝ) (b C D y : ℝ) :=
    if b+C < y then b+D else min (b+D) (g y)

def lowMiss (g : ℝ → ℝ) (b D : ℝ) :=
    (Iic 0).indicator (fun z => 2*(D^2+(g (b+z)-b)^2))

def missFactor := Real.exp (-(6.6:ℝ)^2/2)

structure MissCells : Prop where
    half : 1/2 ≤ noise.real (Iic 0)
    tail : noise.real (Iic (-3.3)) + 2*missFactor ≤ 0.00049

theorem moderate_cap (m : Moderate g) (b C D : ℝ) : Moderate (capped g b C D) := by
    have t := m.measurable
    have n : Measurable (capped g b C D) :=
        measurable_const.piecewise measurableSet_Ioi (measurable_const.min t)
    apply ((moderate_const |b+D|).add m.abs).majorant n
    intro x
    simp only [capped,min_def]
    split_ifs <;> simp [abs_nonneg]

theorem lowMiss_nn (g : ℝ → ℝ) (b D z : ℝ) : 0 ≤ lowMiss g b D z :=
    indicator_nonneg (fun _ _ => by positivity) _

theorem moderate_low (m : Moderate g) (b D : ℝ) : Moderate (lowMiss g b D) := by
    have a := m.err b
    have h := (moderate_const 2).mul ((moderate_const (D^2)).add a.sq)
    apply h.majorant (f := lowMiss g b D) (h.measurable.indicator measurableSet_Iic)
    intro z
    rw [abs_of_nonneg (lowMiss_nn _ _ _ _)]
    unfold lowMiss err indicator
    split <;> [exact le_rfl; positivity]

theorem missed_low (m : Moderate g) (d : 6.6 ≤ D) (b : ℝ) :
        (∫ z, lowMiss g b D (D+z) ∂noise) ≤ 2*missFactor*(D^2+risk g b) := by
    have h := moderate_low m b D
    have j := risk_integrable m b
    rw [← smooth_eq h.measurable D,smooth,risk]
    have i : Integrable (fun z => 2*missFactor*(D^2+(g (b+z)-b)^2)) noise :=
        ((integrable_const _).add j).const_mul _
    refine (integral_mono ((h.mul (moderate_tilt D)).integrable 0 1) i ?_).trans_eq ?_
    · intro z
      simp only [lowMiss,missFactor,indicator,tilt]
      split
      next u =>
          have k := mul_nonpos_of_nonneg_of_nonpos (by linarith : 0 ≤ D) (mem_Iic.mp u)
          have l := Real.exp_le_exp.mpr (show D*z-D^2/2 ≤ -6.6^2/2 by nlinarith)
          linarith only [mul_le_mul_of_nonneg_left l
              (by positivity : 0 ≤ 2*(D^2+(g (b+z)-b)^2))]
      rw [zero_mul]
      positivity
    · rw [integral_const_mul,integral_add (integrable_const _) j,Moments.constant]

theorem response_floor (w : Facing s g) (f : MissCells) (b : ℝ) :
        b-Real.sqrt (2*risk g b) ≤ g b := by
    rcases le_total b (g b) with v|v
    · linarith [Real.sqrt_nonneg (2*risk g b)]
    have l := integral_mono ((integrable_const ((b-g b)^2)).indicator measurableSet_Iic)
        (risk_integrable w.moderate b) (by
            intro z
            by_cases h : z ∈ Iic (0:ℝ)
            · rw [indicator_of_mem h]
              have y := w.increasing (show b+z ≤ b by linarith [mem_Iic.mp h])
              nlinarith
            rw [indicator_of_notMem h]
            exact sq_nonneg _)
    rw [integral_indicator measurableSet_Iic,setIntegral_const,smul_eq_mul] at l
    have k : (b-g b)^2 ≤ 2*risk g b := by
        unfold risk
        linarith only [l,mul_le_mul_of_nonneg_right f.half (sq_nonneg (b-g b))]
    linarith only [Real.le_sqrt_of_sq_le k]

theorem cap_miss (w : Facing s g) (f : MissCells) (d : 6.6 ≤ D) (k : C+3.3 ≤ D)
        (p : 0 ≤ risk g b) :
        risk (capped g b C D) (b+D) ≤ 0.00049*(D+Real.sqrt (2*risk g b))^2 := by
    let y := Real.sqrt (2*risk g b)
    have n : 0 ≤ y := Real.sqrt_nonneg _
    have h := (moderate_low w.moderate b D).shift D
    have i := (integrable_const (μ := noise) ((D+y)^2)).indicator
        (measurableSet_Iic (a := (-3.3:ℝ)))
    have e := integral_mono (risk_integrable (moderate_cap w.moderate b C D) (b+D))
        (i.add h) (by
            intro z
            rw [Pi.add_apply]
            have nn : 0 ≤ (Iic (-3.3:ℝ)).indicator (fun _ => (D+y)^2) z :=
                indicator_nonneg (fun _ _ => sq_nonneg _) _
            simp only [capped]
            split
            next hz =>
                rw [sub_self,zero_pow (by decide : 2 ≠ 0)]
                exact add_nonneg nn (lowMiss_nn _ _ _ _)
            next hz =>
                rw [indicator_of_mem (show z ∈ Iic (-3.3:ℝ) by exact mem_Iic.mpr (by linarith))]
                rcases le_total b (b+D+z) with a|a
                · have r : b-y ≤ g (b+D+z) := (response_floor w f b).trans (w.increasing a)
                  refine le_add_of_le_of_nonneg ?_ (lowMiss_nn _ _ _ _)
                  rw [← neg_sq,neg_sub]
                  exact pow_le_pow_left₀ (sub_nonneg.mpr (min_le_left _ _))
                      (by rw [sub_le_iff_le_add]; cases le_total (b+D) (g (b+D+z)) with
                          | inl t => rw [min_eq_left t]; linarith
                          | inr t => rw [min_eq_right t]; linarith) 2
                · apply le_add_of_nonneg_of_le (sq_nonneg _)
                  unfold lowMiss
                  rw [indicator_of_mem (show D+z ∈ Iic (0:ℝ) by exact mem_Iic.mpr (by linarith)),
                      ← add_assoc]
                  rcases le_total (b+D) (g (b+D+z)) with v|v
                  · rw [min_eq_left v,sub_self]
                    norm_num
                    positivity
                  rw [min_eq_right v]
                  linarith only [sq_nonneg (D+g (b+D+z)-b)])
    simp only [Pi.add_apply] at e
    rw [integral_add i h,integral_indicator measurableSet_Iic,setIntegral_const,smul_eq_mul] at e
    have t : D^2+risk g b ≤ (D+y)^2 := by
        have l : y^2 = 2*risk g b := Real.sq_sqrt (by positivity)
        nlinarith
    have m : 0 ≤ missFactor := (Real.exp_pos _).le
    refine e.trans ?_
    linarith only [missed_low w.moderate d b,
        mul_le_mul_of_nonneg_left t (show 0 ≤ 2*missFactor by positivity),
        mul_le_mul_of_nonneg_right f.tail (sq_nonneg (D+y))]

end Excess

end

end Witsenhausen.Anchor
