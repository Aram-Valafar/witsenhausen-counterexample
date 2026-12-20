import AnchorStripRegimes

/-! Moving a 5.2-wide strip to the right increases the retained
fraction and decreases its conditional mean excess. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Shape Cal

variable {H L t : ℝ}

theorem fraction_mono (h : L ≤ H) : fraction L ≤ fraction H := by
    let r := tail (L+5.2)/tail L
    have u := ordered L
    have a : 0 ≤ r := div_nonneg (tail_pos _).le (tail_pos _).le
    have b : r ≤ 1 := (div_le_one (tail_pos _)).mpr (tail_mono u.le)
    have p : tail (L+5.2) ≤ r*tail L := (div_mul_cancel₀ _ (tail_pos _).ne').ge
    have q : tail (H+5.2)/tail H ≤ r := (div_le_iff₀ (tail_pos H)).mpr
        (decreasing_ratio a b u.le p h (by linarith))
    change Shape.mass L _ / tail L ≤ Shape.mass H _ / tail H
    rw [Shape.mass_tail u.le,Shape.mass_tail (ordered H).le,sub_div,sub_div,
        div_self (tail_pos L).ne',div_self (tail_pos H).ne']
    exact sub_le_sub_left q _

theorem transport (L t : ℝ) (f : ℝ → ℝ) :
        (∫ x in Ioo (L+t) (L+t+5.2), f x ∂source) =
        ∫ x in Ioo L (L+5.2), shiftFactor x t*f (x+t) ∂source := by
    rw [source_integral measurableSet_Ioo,source_integral measurableSet_Ioo]
    have e := setIntegral_map_equiv (μ := volume) (MeasurableEquiv.addRight t)
        (fun x => sourcePDF x*f x) (Ioo (L+t) (L+t+5.2))
    have u : (fun x => x+t) ⁻¹' Ioo (L+t) (L+t+5.2) = Ioo L (L+5.2) := by
        ext x
        simp only [mem_preimage,mem_Ioo,add_lt_add_iff_right,add_right_comm L t 5.2]
    rw [MeasurableEquiv.coe_addRight,map_add_right_eq_self,u] at e
    refine e.trans (integral_congr_ae (.of_forall fun x => ?_))
    dsimp only
    rw [sourcePDF_exp (x+t),sourcePDF_exp x,shiftFactor]
    rw [show -((x+t)^2 / 50) = -(x^2/50) + (-(x*t+t^2/2)/25) by ring,Real.exp_add]
    ring

theorem bounded {f : ℝ → ℝ} (h : Continuous f) (L : ℝ) :
        IntegrableOn f (Ioo L (L+5.2)) source :=
    h.integrableOn_Icc.mono_set Ioo_subset_Icc_self

theorem deviation (L x : ℝ) :
        (∫ y in Ioo L (L+5.2), y-x ∂source) = Shape.mass L (L+5.2)*(mean L-x) := by
    have i : Integrable (fun t => t) source := moderate_id.integrable _ _
    rw [integral_sub i.restrict (integrable_const _),setIntegral_const,smul_eq_mul,
        mean,meanOn,mul_sub,mul_div_cancel₀ _ (show 0 < Shape.mass L (L+5.2)
            from source_Ioo (ordered L)).ne']
    rfl

theorem mean_shift (p : 0 ≤ t) (L : ℝ) : mean (L+t) ≤ mean L+t := by
    have a : (∫ x in Ioo (L+t) (L+t+5.2), x-(mean L+t) ∂source) ≤
            shiftFactor (mean L) t * (∫ x in Ioo L (L+5.2), x-mean L ∂source) := by
        rw [transport L t,← integral_const_mul]
        refine setIntegral_mono_on (bounded (by unfold shiftFactor; fun_prop) _)
            (bounded (by fun_prop) _) measurableSet_Ioo (fun x _ => ?_)
        dsimp only
        rw [add_sub_add_right_eq_sub]
        rcases le_total (mean L) x with h|h
        · exact mul_le_mul_of_nonneg_right (factor_mono p h) (sub_nonneg.mpr h)
        exact mul_le_mul_of_nonpos_right (factor_mono p h) (sub_nonpos.mpr h)
    rw [deviation,deviation,sub_self,mul_zero,mul_zero] at a
    exact sub_nonpos.mp (nonpos_of_mul_nonpos_right a (source_Ioo (ordered _)))

theorem centered_min (L x : ℝ) :
        Shape.mass L (L+5.2)*variance L ≤ ∫ y in Ioo L (L+5.2), (y-x)^2 ∂source := by
    have i := bounded (f := fun y => (y-mean L)^2) (by fun_prop) L
    have k := (bounded (f := fun y => y-mean L) (by fun_prop) L).const_mul (2*(mean L-x))
    have e (y : ℝ) : (y-x)^2 =
            (y-mean L)^2+2*(mean L-x)*(y-mean L)+(mean L-x)^2 := by ring
    conv => rhs; enter [2,y]; rw [e]
    rw [integral_add (show IntegrableOn (fun y =>
        (y-mean L)^2+2*(mean L-x)*(y-mean L)) _ source from i.add k)
        (integrable_const _),integral_add i k,integral_const_mul,deviation,sub_self,
        mul_zero,mul_zero,add_zero,setIntegral_const,smul_eq_mul,variance,meanOn,
        mul_div_cancel₀ _ (show 0 < Shape.mass L (L+5.2) from source_Ioo (ordered L)).ne']
    exact le_add_of_nonneg_right (mul_nonneg (source_Ioo (ordered L)).le (sq_nonneg _))

theorem variance_shift (p : 0 ≤ t) (L : ℝ) :
        variance L*Real.exp (-5.2*t/25) ≤ variance (L+t) := by
    have b := mul_le_mul_of_nonneg_left (centered_min L (mean (L+t)-t))
        (show 0 ≤ shiftFactor (L+5.2) t from (Real.exp_pos _).le)
    have k : shiftFactor (L+5.2) t * (Shape.mass L (L+5.2)*variance L) ≤
            Shape.mass (L+t) (L+t+5.2)*variance (L+t) := by
        apply b.trans
        rw [variance,meanOn,mul_div_cancel₀ _ (show 0 < Shape.mass (L+t) (L+t+5.2)
            from source_Ioo (ordered _)).ne',transport L t,← integral_const_mul]
        refine setIntegral_mono_on (bounded (by fun_prop) _)
            (bounded (by unfold shiftFactor; fun_prop) _) measurableSet_Ioo (fun x hx => ?_)
        dsimp only
        rw [show x-(mean (L+t)-t) = x+t-mean (L+t) by ring]
        exact mul_le_mul_of_nonneg_right (factor_mono p hx.2.le) (sq_nonneg _)
    have m := more_shift p L (L+5.2)
    rw [add_right_comm L 5.2 t] at m
    have e : shiftFactor (L+5.2) t = shiftFactor L t * Real.exp (-5.2*t/25) := by
        rw [shiftFactor,shiftFactor,← Real.exp_add]
        congr 1
        ring
    rw [e] at k
    apply le_of_mul_le_mul_left _
        (show 0 < shiftFactor L t * Shape.mass L (L+5.2)
            from mul_pos (Real.exp_pos _) (source_Ioo (ordered L)))
    linarith only [k,mul_le_mul_of_nonneg_right m (variance_nn (L+t))]

end StripPrice

end

end Witsenhausen.Anchor
