import AnchorGapTest

/-! Gaussian mass ratios under translation. Separate the two intervals
at the shared cut, where the likelihood ratio is common to both estimates. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

def tail (x : ℝ) := source.real (Ioi x)

def shiftFactor (x t : ℝ) := Real.exp (-(x*t + t^2/2)/25)

variable {a b c t u v x y : ℝ}

theorem tail_pos (x : ℝ) : 0 < tail x := source_Ioi x

theorem tail_mono (h : x ≤ y) : tail y ≤ tail x := measureReal_mono (Ioi_subset_Ioi h)

theorem total (x : ℝ) : F x + tail x = 1 := by
    have e := congrArg (fun m : Measure ℝ => m.real univ) (source_split x)
    dsimp only at e
    rw [measureReal_add_apply] at e
    simpa only [F,tail,measureReal_restrict_apply MeasurableSet.univ,
        univ_inter,show source.real univ = 1 by simp [measureReal_def]] using e

theorem mass_tail (h : a ≤ b) : mass a b = tail a - tail b := by
    rw [mass_eq h]
    linarith only [total a,total b]

theorem shifted (t : ℝ) {T : Set ℝ} (m : MeasurableSet T) :
        source.real ((fun x => x-t) ⁻¹' T) = ∫ x in T, gaussianPDFReal (-t) 25 x := by
    have w : source.map (fun x => x-t) = gaussianReal (-t) 25 := by
        rw [source,gaussianReal_map_sub_const,zero_sub]
    rw [measureReal_def,← Measure.map_apply (by fun_prop : Measurable (fun x : ℝ => x-t)) m,w,
        gaussianReal_apply_eq_integral _ (by norm_num),
        ENNReal.toReal_ofReal (integral_nonneg (gaussianPDFReal_nonneg _ _))]

theorem mass_shift (a b t : ℝ) :
        mass (a+t) (b+t) = ∫ x in Ioo a b, gaussianPDFReal (-t) 25 x := by
    rw [← shifted t measurableSet_Ioo,mass]
    congr 1
    ext x
    simp only [mem_preimage,mem_Ioo,lt_sub_iff_add_lt,sub_lt_iff_lt_add]

theorem tail_shift (x t : ℝ) :
        tail (x+t) = ∫ y in Ioi x, gaussianPDFReal (-t) 25 y := by
    rw [← shifted t measurableSet_Ioi,tail]
    congr 1
    ext y
    simp only [mem_preimage,mem_Ioi,lt_sub_iff_add_lt]

theorem mass_integral (a b : ℝ) : mass a b = ∫ x in Ioo a b, gaussianPDFReal 0 25 x := by
    simpa using mass_shift a b 0

theorem tail_integral (a : ℝ) : tail a = ∫ x in Ioi a, gaussianPDFReal 0 25 x := by
    simpa using tail_shift a 0

theorem density_shift (x t : ℝ) : gaussianPDFReal (-t) 25 x =
        shiftFactor x t * gaussianPDFReal 0 25 x := by
    norm_num [gaussianPDFReal,shiftFactor]
    rw [show -(x+t)^2/50 = -(x*t+t^2/2)/25 + -x^2/50 by ring,Real.exp_add]
    rw [mul_left_comm,neg_add_rev]

theorem factor_mono (h : 0 ≤ t) (p : x ≤ y) : shiftFactor y t ≤ shiftFactor x t :=
    Real.exp_le_exp.mpr (by linarith only [mul_le_mul_of_nonneg_right p h])

theorem less_shift (h : 0 ≤ t) (a b : ℝ) :
        shiftFactor b t * mass a b ≤ mass (a+t) (b+t) := by
    rw [mass_shift,mass_integral,← integral_const_mul]
    refine setIntegral_mono_on ((integrable_gaussianPDFReal _ _).const_mul _).restrict
        (integrable_gaussianPDFReal _ _).restrict measurableSet_Ioo fun x hx => ?_
    rw [density_shift]
    exact mul_le_mul_of_nonneg_right (factor_mono h hx.2.le) (gaussianPDFReal_nonneg _ _ x)

theorem more_shift (h : 0 ≤ t) (a b : ℝ) :
        mass (a+t) (b+t) ≤ shiftFactor a t * mass a b := by
    rw [mass_shift,mass_integral,← integral_const_mul]
    refine setIntegral_mono_on (integrable_gaussianPDFReal _ _).restrict
        ((integrable_gaussianPDFReal _ _).const_mul _).restrict measurableSet_Ioo fun x hx => ?_
    rw [density_shift]
    exact mul_le_mul_of_nonneg_right (factor_mono h hx.1.le) (gaussianPDFReal_nonneg _ _ x)

theorem tail_less (h : 0 ≤ t) (x : ℝ) : tail (x+t) ≤ shiftFactor x t * tail x := by
    rw [tail_shift,tail_integral,← integral_const_mul]
    refine setIntegral_mono_on (integrable_gaussianPDFReal _ _).restrict
        ((integrable_gaussianPDFReal _ _).const_mul _).restrict measurableSet_Ioi fun y hy => ?_
    rw [density_shift]
    exact mul_le_mul_of_nonneg_right (factor_mono h (mem_Ioi.mp hy).le)
        (gaussianPDFReal_nonneg _ _ y)

theorem mass_mono (l : x ≤ a) (r : b ≤ y) : mass a b ≤ mass x y :=
    measureReal_mono (Ioo_subset_Ioo l r)

theorem mass_nonneg (a b : ℝ) : 0 ≤ mass a b := measureReal_nonneg

theorem mass_of_tail (a b : ℝ) : mass a b ≤ tail a :=
    measureReal_mono (fun _ h => h.1)

theorem mass_one (a b : ℝ) : mass a b ≤ 1 := by
    have h : mass a b ≤ source.real univ := measureReal_mono (subset_univ _)
    simpa [measureReal_def] using h

theorem ratio_endpoint {D X Y R : ℝ} (r : 0 ≤ R)
        (u : b ≤ D) (v : b-a ≤ X) (w : Y ≤ c-b)
        (z : tail (D-X) ≤ R*mass D (D+Y)) : mass a b ≤ R*mass b c := by
    let t := D-b
    have i : 0 ≤ t := sub_nonneg.mpr u
    have q : b+t = D := by unfold t;ring
    have p : D-X ≤ a+t := by unfold t; linarith only [v]
    have k : D+Y ≤ c+t := by unfold t; linarith only [w]
    have s := (mass_of_tail (a+t) (b+t)).trans (tail_mono p)
    have e : mass D (D+Y) ≤ mass (b+t) (c+t) := mass_mono q.le k
    apply le_of_mul_le_mul_left _ (show 0 < shiftFactor b t from Real.exp_pos _)
    exact (less_shift i a b).trans ((s.trans z).trans
        ((mul_le_mul_of_nonneg_left (e.trans (more_shift i b c)) r).trans_eq
            (mul_left_comm _ _ _)))

theorem decreasing_ratio {R : ℝ} (p : 0 ≤ R) (q : R ≤ 1) (i : x ≤ y)
        (h : tail y ≤ R*tail x) (e : x ≤ a) (v : y-x ≤ b-a) :
        tail b ≤ R*tail a := by
    let t := a-x
    have u : 0 ≤ t := sub_nonneg.mpr e
    have j : y+t ≤ b := by unfold t;linarith only [v]
    have k : x+t = a := by unfold t;ring
    have z : (1-R)*tail y ≤ R*mass x y := by
        rw [mass_tail i];linarith only [h]
    have f : (1-R)*tail (y+t) ≤ R*mass (x+t) (y+t) := by
        calc
            _ ≤ (1-R)*(shiftFactor y t * tail y) :=
                mul_le_mul_of_nonneg_left (tail_less u y) (sub_nonneg.mpr q)
            _ = shiftFactor y t * ((1-R)*tail y) := mul_left_comm _ _ _
            _ ≤ shiftFactor y t * (R*mass x y) :=
                mul_le_mul_of_nonneg_left z (Real.exp_pos _).le
            _ = R*(shiftFactor y t * mass x y) := mul_left_comm _ _ _
            _ ≤ _ := mul_le_mul_of_nonneg_left (less_shift u x y) p
    rw [mass_tail (add_le_add_right i t),k] at f
    exact (tail_mono j).trans (by linarith only [f])

theorem right_mass (p : 0 ≤ a) (q : a ≤ 5) (h : 5 ≤ b-a) :
        mass 5 10 ≤ mass a b := by
    let t := 5-a
    have i : 0 ≤ t := sub_nonneg.mpr q
    have k := more_shift i a b
    have r : shiftFactor a t ≤ 1 := Real.exp_le_one_iff.mpr
        (by linarith only [mul_nonneg p i,sq_nonneg t])
    exact (mass_mono (show a+t ≤ 5 by unfold t;linarith)
        (show 10 ≤ b+t by unfold t;linarith only [h])).trans
        (k.trans (mul_le_of_le_one_left (mass_nonneg _ _) r))

end Shape

end

end Witsenhausen.Anchor
