import AnchorSixth

/-! A local perturbation at an arbitrary jump. Only the ordered traces
and the common minimum at the jump enter the movement estimate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {T R a : ℝ}

def sourcePDF := gaussianPDFReal 0 25

@[fun_prop] theorem sourcePDF_cont : Continuous sourcePDF := by
    unfold sourcePDF gaussianPDFReal
    fun_prop

theorem sourcePDF_pos (x : ℝ) : 0 < sourcePDF x :=
    gaussianPDFReal_pos _ _ _ (by norm_num)

theorem sourcePDF_mono {x y : ℝ} (h : 0 ≤ x) (j : x ≤ y) : sourcePDF y ≤ sourcePDF x := by
    unfold sourcePDF gaussianPDFReal
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    apply Real.exp_le_exp.mpr
    simp only [sub_zero]
    gcongr

theorem source_integral {S : Set ℝ} (h : MeasurableSet S) (f : ℝ → ℝ) :
        (∫ x in S, f x ∂source) = ∫ x in S, sourcePDF x*f x := by
    rw [← integral_indicator h,source,integral_gaussianReal_eq_integral_smul (by norm_num),
        ← integral_indicator h]
    apply integral_congr_ae
    exact .of_forall fun x => by by_cases u : x ∈ S <;> simp [u,sourcePDF]

theorem trace_average {f : ℝ → ℝ} (m : Measurable f) (e : Tendsto f (𝓝[>] T) (𝓝 a)) :
        Tendsto (fun R => (∫ x in Ioo T R, f x ∂source)/(R-T)) (𝓝[>] T)
            (𝓝 (sourcePDF T*a)) := by
    have h := intervalIntegral.integral_hasDerivWithinAt_of_tendsto_ae_right
        (s := Ici T) (t := Ioi T) (f := fun x => sourcePDF x*f x) (a := T) (b := T)
        (by simp [IntervalIntegrable]) (by
            exact (sourcePDF_cont.measurable.mul m).stronglyMeasurable.stronglyMeasurableAtFilter)
        ((((sourcePDF_cont.tendsto T).mono_left nhdsWithin_le_nhds).mul e).mono_left inf_le_left)
    have k := (hasDerivWithinAt_iff_tendsto_slope' (show T ∉ Ioi T by simp)).mp
        (h.mono Ioi_subset_Ici_self)
    refine k.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with R hR
    simp only [slope_def_field, intervalIntegral.integral_same,sub_zero,
        intervalIntegral.integral_of_le (mem_Ioi.mp hR).le,integral_Ioc_eq_integral_Ioo,
        source_integral measurableSet_Ioo f]

namespace Variation

def change (s : ℝ → ℝ) (T R a : ℝ) := (Ioo T R).piecewise (fun _ => a) s

theorem measurable (m : Measurable s) (T R a : ℝ) : Measurable (change s T R a) :=
    measurable_const.piecewise measurableSet_Ioo m

theorem diff {f : ℝ → ℝ} (i : Integrable (fun x => f (s x)) source)
        (T R a : ℝ) :
        (∫ x, f (change s T R a x) ∂source) = (∫ x, f (s x) ∂source) +
            ∫ x in Ioo T R, f a - f (s x) ∂source := by
    have eq : (fun x => f (change s T R a x)) =
            (Ioo T R).piecewise (fun _ => f a) (fun x => f (s x)) := by
        funext x
        by_cases h : x ∈ Ioo T R <;> simp [change,h]
    rw [eq,integral_piecewise measurableSet_Ioo (integrable_const _).integrableOn
        i.integrableOn,integral_sub (integrable_const _) i.restrict,
        ← integral_add_compl measurableSet_Ioo i]
    ring

theorem charge (h : T < R) (p : 0 ≤ T) :
        (∫ x in Ioo T R, 2*(x-T) ∂source) ≤ (R-T)^2*sourcePDF T := by
    let f (x : ℝ) := (x-T)^2*sourcePDF T
    have d (x : ℝ) : HasDerivAt f (sourcePDF T*(2*(x-T))) x := by
        apply ((((hasDerivAt_id' x).sub_const T).pow 2).mul_const (sourcePDF T)).congr_deriv
        norm_num
        ring
    have i : Continuous (fun x => sourcePDF T*(2*(x-T))) := by fun_prop
    have k : Continuous (fun x => sourcePDF x*(2*(x-T))) := by fun_prop
    rw [source_integral measurableSet_Ioo]
    refine (setIntegral_mono_on (k.integrableOn_Icc.mono_set Ioo_subset_Icc_self)
        (i.integrableOn_Icc.mono_set Ioo_subset_Icc_self) measurableSet_Ioo fun x hx =>
            mul_le_mul_of_nonneg_right (sourcePDF_mono p hx.1.le)
                (mul_nonneg (by norm_num) (sub_nonneg.mpr hx.1.le))).trans_eq ?_
    rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le h.le,
        intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => d x)
            (i.intervalIntegrable T R)]
    simp [f]

def surcharge (T R a : ℝ) (s : ℝ → ℝ) (x : ℝ) :=
    (Ioo T R).indicator (fun x => 2*(x-T)*((s R-a)/25)) x

theorem extra (w : Facing s g) (ha : a = leftLim s T) (x R : ℝ) :
        lossAt (change s T R a) g x ≤
            lossAt s g x + ENNReal.ofReal (surcharge T R a s x) := by
    by_cases h : x ∈ Ioo T R
    · have j : Best g T a := ha.symm ▸ w.response.left w.moderate T
      have k := j (s x)
      have m := w.response.monotone h.2.le
      rw [loss_eq w.moderate,loss_eq w.moderate]
      simp only [surcharge,change,indicator_of_mem h,piecewise_eq_of_mem _ _ _ h]
      refine (ENNReal.ofReal_le_ofReal ?_).trans (ENNReal.ofReal_add_le)
      unfold conditional at k ⊢
      linarith only [k,mul_le_mul_of_nonneg_left m (sub_nonneg.mpr h.1.le)]
    rw [loss_eq w.moderate,loss_eq w.moderate]
    simp only [surcharge,change,indicator_of_notMem h,
        show (Ioo T R).piecewise (fun _ => a) s x = s x from piecewise_eq_of_notMem _ _ _ h,
        ENNReal.ofReal_zero,add_zero,le_refl]

theorem total (w : Facing s g) (ha : a = leftLim s T) (p : 0 ≤ T) (h : T < R) :
        gaussianCost (change s T R a) g ≤ gaussianCost s g +
            ENNReal.ofReal ((R-T)^2*sourcePDF T*((s R-a)/25)) := by
    have c : 0 ≤ (s R-a)/25 :=
        div_nonneg (sub_nonneg.mpr (ha.le.trans (w.response.monotone.leftLim_le h.le)))
            (by norm_num)
    refine (lintegral_mono (μ := source) (fun x => extra w ha x R)).trans ?_
    rw [lintegral_add_left (measurable_lossAt w.measurable w.moderate.measurable)]
    refine add_le_add le_rfl ?_
    have i : Integrable (fun x => 2*(x-T)) source :=
        ((moderate_id.integrable 0 25).sub (integrable_const T)).const_mul 2
    have u : Integrable (surcharge T R a s) source :=
        (i.mul_const _).indicator measurableSet_Ioo
    have n (x : ℝ) : 0 ≤ surcharge T R a s x :=
        indicator_nonneg (fun _ hx => mul_nonneg
            (mul_nonneg (by norm_num) (sub_nonneg.mpr hx.1.le)) c) x
    rw [← ofReal_integral_eq_lintegral_ofReal u (.of_forall n)]
    apply ENNReal.ofReal_le_ofReal
    unfold surcharge
    rw [integral_indicator measurableSet_Ioo, integral_mul_const]
    exact mul_le_mul_of_nonneg_right (charge h p) c

def saved (t g : ℝ → ℝ) (y : ℝ) :=
    density t y * (g y - posterior t y)^2

theorem saved_measurable {t : ℝ → ℝ} (m : Measurable t) (n : Measurable g) :
        Measurable (saved t g) := by
    have v : Measurable (density t) :=
        (show StronglyMeasurable (fun p : ℝ × ℝ => phi (p.1 - t p.2)) from
            (by fun_prop : Measurable _).stronglyMeasurable).integral_prod_right.measurable
    exact v.mul ((n.sub (posterior_continuous m).measurable).pow_const _)

theorem saved_cost (q : Policy) (f : cost q ≠ ⊤) :
        cost q = cost (bayes q) + ∫⁻ y, ENNReal.ofReal (saved q.signal q.receiver y) := by
    rw [observed_cost,observed_cost (bayes q)]
    have eq := observed_identity q.measurable_signal (signal_sq f) q.receiver
    simp_rw [eq]
    rw [lintegral_add_left (measurable_observed q.measurable_signal
        (posterior_continuous q.measurable_signal).measurable),← add_assoc]
    rfl

theorem saving (w : Facing s g) (ha : a = leftLim s T) (p : 0 ≤ T) (h : T < R) :
        (∫⁻ y, ENNReal.ofReal (saved (change s T R a) g y)) ≤
            ENNReal.ofReal ((R-T)^2*sourcePDF T*((s R-a)/25)) := by
    let q : Policy := ⟨change s T R a,g,measurable w.measurable _ _ _,w.moderate.measurable⟩
    have u := total w ha p h
    have k : cost q ≠ ⊤ := ne_top_of_le_ne_top
        (ENNReal.add_ne_top.mpr ⟨w.finite,ENNReal.ofReal_ne_top⟩) u
    apply (ENNReal.add_le_add_iff_left w.finite).mp
    exact ((add_le_add (w.minimum (bayes q)) le_rfl).trans_eq (saved_cost q k).symm).trans u

theorem derivative (m : Monotone s) {f : ℝ → ℝ} (k : Continuous f)
        (i : Integrable (fun x => f (s x)) source) (T a : ℝ) :
        Tendsto (fun R => ((∫ x, f (change s T R a x) ∂source) -
            ∫ x, f (s x) ∂source)/(R-T)) (𝓝[>] T)
            (𝓝 (sourcePDF T*(f a-f (rightLim s T)))) := by
    have j : Measurable (fun x => f a - f (s x)) :=
        measurable_const.sub (k.measurable.comp m.measurable)
    refine (trace_average j ((k.tendsto _).comp (m.tendsto_rightLim T) |>.const_sub _)).congr' ?_
    exact .of_forall fun R => by simp only [diff i,add_sub_cancel_left]

theorem converges (m : Monotone s) (T a y : ℝ) :
        Tendsto (fun R => density (change s T R a) y) (𝓝[>] T) (𝓝 (density s y)) := by
    have e := derivative m (f := fun x => phi (y-x)) (by fun_prop) (kernel_integrable m.measurable y)
        T a
    have j : Tendsto (fun R => R-T) (𝓝[>] T) (𝓝 0) := by
        simpa using ((tendsto_id.mono_left nhdsWithin_le_nhds :
            Tendsto id (𝓝[>] T) (𝓝 T)).sub_const T)
    have d := (e.mul j).add_const (density s y)
    rw [mul_zero,zero_add] at d
    refine d.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with R h
    rw [div_mul_cancel₀ _ (sub_pos.mpr (mem_Ioi.mp h)).ne']
    exact sub_add_cancel _ _

def scale (T R : ℝ) := survival T/(sourcePDF T^2*(R-T)^2)

def energy (s g : ℝ → ℝ) (T a b y : ℝ) :=
    survival T*((a-g y)*phi (y-a)-(b-g y)*phi (y-b))^2/density s y

theorem limit (w : Facing s g) (T a y : ℝ) :
        Tendsto (fun R => scale T R * saved (change s T R a) g y)
            (𝓝[>] T) (𝓝 (energy s g T a (rightLim s T) y)) := by
    let f (x : ℝ) := (x-g y)*phi (y-x)
    have d := derivative w.response.monotone (f := f) (by unfold f; fun_prop)
        (influence_int w.measurable y (g y)) T a
    have c := converges w.response.monotone T a y
    have e := ((d.pow 2).const_mul (survival T/sourcePDF T^2)).div c
        (density_pos w.measurable y).ne'
    have eq : survival T/sourcePDF T^2 * (sourcePDF T*(f a-f (rightLim s T)))^2 /
            density s y = energy s g T a (rightLim s T) y := by
        unfold energy f
        rw [mul_pow,← mul_assoc,div_mul_cancel₀ _ (sq_pos_of_pos (sourcePDF_pos T)).ne']
    rw [eq] at e
    refine e.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with R h
    let t := change s T R a
    have i (v : ℝ → ℝ) (m : Measurable v) :
            (∫ x, f (v x) ∂source) = density v y * (posterior v y-g y) := by
        simp only [f,sub_mul]
        rw [integral_sub (numerator_integrable m _)
            ((kernel_integrable m _).const_mul _),integral_const_mul]
        change numerator v y-g y*density v y = _
        rw [← density_mul_posterior m]
        ring
    have mt := measurable w.measurable T R a
    simp only [Pi.div_apply]
    rw [i _ mt,i s w.measurable,← w.bayes,sub_self,mul_zero,sub_zero]
    change _ = survival T/(sourcePDF T^2*(R-T)^2)*(density t y*(g y-posterior t y)^2)
    rw [sub_sq_comm (g y)]
    have u := (density_pos mt y).ne'
    have l := (sourcePDF_pos T).ne'
    have v := (sub_pos.mpr (mem_Ioi.mp h)).ne'
    unfold t
    field_simp

theorem scaled (w : Facing s g) (ha : a = leftLim s T) (p : 0 ≤ T) (h : T < R) :
        (∫⁻ y, ENNReal.ofReal (scale T R * saved (change s T R a) g y)) ≤
            ENNReal.ofReal (survival T/sourcePDF T*((s R-a)/25)) := by
    have l : 0 < survival T := source_Ioi _
    have k := sourcePDF_pos T
    have d := sub_pos.mpr h
    have n : 0 ≤ scale T R := by unfold scale; positivity
    simp_rw [ENNReal.ofReal_mul n]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    refine (mul_le_mul' le_rfl (saving w ha p h)).trans_eq ?_
    rw [← ENNReal.ofReal_mul n]
    unfold scale
    congr 1
    field_simp

/-- The jump inequality uses the full density. Nothing here assumes a
differentiable parametrization of either side of the cut. -/
theorem jump (w : Facing s g) (p : 0 ≤ T) :
        (∫⁻ y, ENNReal.ofReal (energy s g T (leftLim s T) (rightLim s T) y)) ≤
            ENNReal.ofReal (survival T/sourcePDF T*((rightLim s T-leftLim s T)/25)) := by
    obtain ⟨r,_,hr,u⟩ := exists_seq_strictAnti_tendsto_nhdsWithin T
    let a := leftLim s T
    let v (n : ℕ) (y : ℝ) := ENNReal.ofReal
        (scale T (r n) * saved (change s T (r n) a) g y)
    have m (n : ℕ) : Measurable (v n) := ENNReal.continuous_ofReal.measurable.comp
        (measurable_const.mul (saved_measurable (measurable w.measurable _ _ _)
            w.moderate.measurable))
    have k := ((w.response.monotone.tendsto_rightLim T).comp u).sub_const a
    have t := ENNReal.continuous_ofReal.continuousAt.tendsto.comp
        ((k.div_const 25).const_mul (survival T/sourcePDF T))
    refine le_trans ?_ ((lintegral_liminf_le m).trans ((liminf_le_liminf
        (.of_forall fun n => scaled w rfl p (hr n))).trans_eq t.liminf_eq))
    apply lintegral_mono
    intro y
    exact (ENNReal.continuous_ofReal.continuousAt.tendsto.comp
        ((limit w T a y).comp u)).liminf_eq.ge

end Variation

end

end Witsenhausen.Anchor
