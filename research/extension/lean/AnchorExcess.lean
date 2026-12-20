import AnchorScalar
import AnchorSourceShift

/-! Excess law of the source. Two integrations by parts give the
first and second moment bounds needed uniformly over the tail. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {f g : ℝ → ℝ} {T : ℝ}

theorem pdf_integrable {v : ℝ≥0} {m : ℝ} (h : v ≠ 0) (p : Integrable f (gaussianReal m v)) :
        Integrable (fun x => gaussianPDFReal m v x*f x) volume := by
    rw [gaussianReal_of_var_ne_zero _ h,integrable_withDensity_iff_integrable_smul'
        (measurable_gaussianPDF _ _) (.of_forall fun _ => gaussianPDF_lt_top)] at p
    simpa only [toReal_gaussianPDF,smul_eq_mul] using p

theorem Moderate.source_limit (p : Moderate f) :
        Tendsto (fun x => sourcePDF x*f x) atTop (𝓝 0) := by
    obtain ⟨c,d,h,k⟩ := p.bound
    have a := ((tendsto_pow_atTop (by decide : 2 ≠ 0) :
        Tendsto (fun x : ℝ => x^2) atTop atTop).atTop_div_const (by norm_num : (0:ℝ) < 100))
    have y := (Real.tendsto_exp_atBot.comp (tendsto_neg_atTop_atBot.comp a)).const_mul
        (sourcePDF 0*c)
    rw [mul_zero] at y
    refine squeeze_zero_norm' ?_ y
    filter_upwards [eventually_ge_atTop (100*d),eventually_ge_atTop (0:ℝ)] with x e i
    rw [Real.norm_eq_abs,abs_mul,abs_of_pos (sourcePDF_pos _)]
    refine (mul_le_mul_of_nonneg_left (k _) (sourcePDF_pos _).le).trans ?_
    rw [abs_of_nonneg i,sourcePDF_exp x,mul_mul_mul_comm,← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg (sourcePDF_pos _).le h)
    apply Real.exp_le_exp.mpr
    simp only [comp_apply]
    linarith only [mul_le_mul_of_nonneg_left e i]

namespace Excess

def law (T : ℝ) := cond source (Ioi T)

theorem positive (T : ℝ) : source (Ioi T) ≠ 0 :=
    (ENNReal.toReal_pos_iff.mp (source_Ioi T)).1.ne'

instance (T : ℝ) : IsProbabilityMeasure (law T) := cond_isProbabilityMeasure (positive T)

theorem above (T : ℝ) : ∀ᵐ x ∂law T, T < x := ae_cond_mem measurableSet_Ioi

theorem integral (T : ℝ) (f : ℝ → ℝ) :
        (∫ x, f x ∂law T) = (∫ x in Ioi T, f x ∂source)/survival T := by
    rw [law,ProbabilityTheory.cond,integral_smul_measure,ENNReal.toReal_inv,smul_eq_mul,div_eq_inv_mul]
    rfl

theorem physical (T : ℝ) (f : ℝ → ℝ) :
        survival T * (∫ x, f x ∂law T) = ∫ x in Ioi T, f x ∂source := by
    rw [integral,survival,mul_div_cancel₀ _ (source_Ioi T).ne']

theorem integrable_iff : Integrable f (law T) ↔ IntegrableOn f (Ioi T) source :=
    integrable_smul_measure (ENNReal.inv_ne_zero.mpr (measure_ne_top _ _))
        (ENNReal.inv_ne_top.mpr (positive T))

theorem integrable (T : ℝ) (h : Integrable f source) : Integrable f (law T) :=
    integrable_iff.mpr h.integrableOn

theorem moderate (T : ℝ) (h : Moderate f) : Integrable f (law T) :=
    integrable T (h.integrable 0 25)

theorem ibp (m : Moderate f) (n : Moderate g) (w : ∀ x, HasDerivAt f (g x) x)
        (e : f T = 0) :
        (∫ x, x*f x ∂law T) = 25*(∫ x, g x ∂law T) := by
    let v (x : ℝ) := sourcePDF x * (x*f x - 25*g x)
    have d (x : ℝ) (_ : x ∈ Ici T) : HasDerivAt (fun y => -25*(sourcePDF y*f y)) (v x) x := by
        apply (((sourcePDF_deriv x).mul (w x)).const_mul (-25)).congr_deriv
        unfold v
        ring
    have t : Integrable v volume := pdf_integrable (v := 25) (m := 0) (by norm_num)
        (((moderate_id.mul m).sub ((moderate_const _).mul n)).integrable 0 25)
    have u : Tendsto (fun y => -25*(sourcePDF y*f y)) atTop (𝓝 0) := by
        simpa using m.source_limit.const_mul (-25)
    have k := integral_Ioi_of_hasDerivAt_of_tendsto' d t.integrableOn u
    rw [e,mul_zero,mul_zero,sub_zero] at k
    apply sub_eq_zero.mp
    rw [← integral_const_mul,← integral_sub (moderate T (moderate_id.mul m))
        (moderate T ((moderate_const _).mul n)),integral,source_integral measurableSet_Ioi]
    exact div_eq_zero_iff.mpr (.inl k)

def mean (T : ℝ) := ∫ x, x ∂law T

def raw (T : ℝ) := ∫ x, (x-T)^2 ∂law T

theorem mean_ge (T : ℝ) : T ≤ mean T := by
    simpa only [integral_const,measureReal_univ_eq_one,one_smul,mean] using
        integral_mono_ae (integrable_const T) (moderate T moderate_id)
            ((above T).mono fun _ h => h.le)

theorem average (T : ℝ) : (∫ x, x-T ∂law T) = mean T-T := by
    rw [integral_sub (moderate T moderate_id) (integrable_const T),integral_const,
        measureReal_univ_eq_one,one_smul,mean]

theorem moment (T : ℝ) : T*(mean T-T) + raw T = 25 := by
    have d (x : ℝ) := (hasDerivAt_id' x).sub_const T
    have h := ibp (moderate_id.sub (moderate_const T)) (moderate_const 1) d
        (T := T) (sub_self T)
    rw [integral_const,measureReal_univ_eq_one,one_smul,mul_one] at h
    rw [← average,raw,← integral_const_mul,
        ← integral_add (moderate T ((moderate_const _).mul (moderate_id.sub (moderate_const _))))
        (moderate T (moderate_id.sub (moderate_const _)).sq)]
    refine Eq.trans (integral_congr_ae (.of_forall fun _ => ?_)) h
    ring

theorem moment_bound (T : ℝ) :
        T * raw T ≤ 50*(mean T-T) := by
    let f (x : ℝ) := x-T
    have m : Moderate f := moderate_id.sub (moderate_const _)
    have d (x : ℝ) : HasDerivAt (fun v => f v^2) (2*f x) x := by
        apply (((hasDerivAt_id' x).sub_const T).pow 2).congr_deriv
        norm_num [f]
    have h := ibp m.sq ((moderate_const 2).mul m) d (T := T) (by simp [f])
    rw [integral_const_mul] at h
    rw [← average,raw,← integral_const_mul]
    have r := integral_mono_ae (moderate T ((moderate_const T).mul m.sq))
        (moderate T (moderate_id.mul m.sq))
        ((above T).mono fun x hx => mul_le_mul_of_nonneg_right hx.le (sq_nonneg _))
    apply r.trans_eq
    rw [h]
    unfold f
    ring

end Excess

namespace Moments

variable {Ω : Type} [MeasurableSpace Ω] {μ : Measure Ω} {X Y : Ω → ℝ}

theorem cauchy (h : MemLp X 2 μ) (k : MemLp Y 2 μ) :
        (∫ t, X t * Y t ∂μ) ≤ Real.sqrt (∫ t, X t^2 ∂μ)*Real.sqrt (∫ t, Y t^2 ∂μ) := by
    have a : MemLp (fun t => |X t|) (ENNReal.ofReal 2) μ := by simpa using h.norm
    have b : MemLp (fun t => |Y t|) (ENNReal.ofReal 2) μ := by simpa using k.norm
    have j := integral_mul_le_Lp_mul_Lq_of_nonneg Real.HolderConjugate.two_two
        (.of_forall fun _ => abs_nonneg _) (.of_forall fun _ => abs_nonneg _) a b
    simp only [Real.rpow_two,sq_abs,← Real.sqrt_eq_rpow] at j
    refine le_trans ?_ j
    exact integral_mono (h.integrable_mul k) (h.norm.integrable_mul k.norm)
        (fun x => by simpa using (le_abs_self (X x*Y x)))

variable [IsProbabilityMeasure μ]

theorem constant (c : ℝ) : (∫ _ : Ω, c ∂μ) = c := by simp

theorem centered (h : Integrable X μ) : (∫ x, X x-(∫ t, X t ∂μ) ∂μ) = 0 := by
    rw [integral_sub h (integrable_const _),constant,sub_self]

theorem square (h : MemLp X 2 μ) (c : ℝ) :
        (∫ x, (X x-c)^2 ∂μ) = variance X μ + ((∫ x, X x ∂μ)-c)^2 := by
    have i := h.integrable (by norm_num)
    have p : Integrable (fun x => X x^2) μ := h.integrable_sq
    rw [variance_eq_sub h]
    simp only [Pi.pow_apply]
    simp_rw [show ∀ t : ℝ, (t-c)^2 = t^2-2*c*t+c^2 from fun t => by ring]
    have b : Integrable (fun t => X t^2-2*c*X t) μ := p.sub (i.const_mul _)
    rw [integral_add b (integrable_const _),integral_sub p (i.const_mul _),
        integral_const_mul,constant]
    ring

theorem center_lp (h : MemLp X 2 μ) (c : ℝ) : MemLp (fun t => X t-c) 2 μ :=
    h.sub (memLp_const _)

theorem covariance_bound (h : MemLp X 2 μ) (k : MemLp Y 2 μ) :
        covariance X Y μ ≤ Real.sqrt (variance X μ)*Real.sqrt (variance Y μ) := by
    rw [variance_eq_integral h.aemeasurable,variance_eq_integral k.aemeasurable]
    exact cauchy (center_lp h _) (center_lp k _)

theorem copies (h : MemLp X 2 μ) (k : MemLp Y 2 μ) :
        (∫ z, (X z.1-X z.2)*(Y z.1-Y z.2) ∂μ.prod μ) = 2*covariance X Y μ := by
    have u := h.integrable (by norm_num)
    have v := k.integrable (by norm_num)
    have i : Integrable (fun t => X t*Y t) μ := h.integrable_mul k
    let F (z : Ω × Ω) := X z.1*Y z.1 + X z.2*Y z.2
    let G (z : Ω × Ω) := X z.1*Y z.2 + Y z.1*X z.2
    have f : Integrable F (μ.prod μ) := (i.comp_fst μ).add (i.comp_snd μ)
    have g : Integrable G (μ.prod μ) := (u.mul_prod v).add (v.mul_prod u)
    have e (z : Ω × Ω) : (X z.1-X z.2)*(Y z.1-Y z.2) = F z-G z := by unfold F G; ring
    simp_rw [e]
    rw [integral_sub f g,covariance_eq_sub h k]
    unfold F G
    rw [integral_add (i.comp_fst μ) (i.comp_snd μ),integral_add (u.mul_prod v) (v.mul_prod u),
        integral_fun_fst (fun t => X t*Y t),integral_fun_snd (fun t => X t*Y t),
        integral_prod_mul,integral_prod_mul,measureReal_univ_eq_one,one_smul]
    simp only [Pi.mul_apply]
    ring

theorem copies_sq (h : MemLp X 2 μ) :
        (∫ z, (X z.1-X z.2)^2 ∂μ.prod μ) = 2*variance X μ := by
    simpa only [covariance_self h.aemeasurable,pow_two] using copies h h

end Moments

namespace Excess

variable {s g : ℝ → ℝ}

theorem id_lp (T : ℝ) : MemLp id 2 (law T) :=
    (memLp_two_iff_integrable_sq measurable_id.aestronglyMeasurable).mpr
        (moderate T moderate_id.sq)

theorem signal_lp (h : Facing s g) (T : ℝ) : MemLp s 2 (law T) :=
    (memLp_two_iff_integrable_sq h.measurable.aestronglyMeasurable).mpr (integrable T h.square)

theorem mean_le (p : 0 < T) : mean T - T ≤ 25/T := by
    have n : 0 ≤ raw T := integral_nonneg fun _ => sq_nonneg _
    rw [le_div_iff₀ p]
    linarith only [moment T,n]

theorem var_le (p : 0 < T) : variance id (law T) ≤ (25/T)^2 := by
    have a : raw T ≤ 2*(25/T)*(mean T-T) := by
        apply le_of_mul_le_mul_left _ p
        exact (moment_bound T).trans_eq (by field_simp; ring)
    have u : raw T = variance id (law T) + (mean T-T)^2 := Moments.square (id_lp T) T
    linarith only [u,a,sq_nonneg (mean T-T-25/T)]

theorem deviates (p : 0 < T) : Real.sqrt (variance id (law T)) ≤ 25/T :=
    (Real.sqrt_le_iff.mpr ⟨by positivity,var_le p⟩)

theorem small (p : 39 < T) : 0.96 < T*(mean T-T)/25 := by
    have h : 0 < T := by linarith
    have j : 25/T ≤ 25/39 := by gcongr
    have k : raw T ≤ 50*(25/39)/39 := by
        rw [le_div_iff₀ (by norm_num : (0:ℝ) < 39),mul_comm (raw T)]
        have n : 0 ≤ raw T := integral_nonneg fun _ => sq_nonneg _
        exact (mul_le_mul_of_nonneg_right p.le n).trans ((moment_bound T).trans
            (mul_le_mul_of_nonneg_left ((mean_le h).trans j) (by norm_num)))
    linarith only [moment T,k]

theorem mills (p : 0 < T) : 25*sourcePDF T ≤ survival T*(T+25/T) := by
    rw [← tail_first p.le,← physical]
    exact mul_le_mul_of_nonneg_left (show mean T ≤ T+25/T by linarith only [mean_le p])
        (source_Ioi T).le

theorem tail {u : ℝ} (h : T ≤ u) : (law T).real (Ioi u) = survival u/survival T := by
    rw [measureReal_def,law,cond_apply measurableSet_Ioi,inter_eq_right.mpr (Ioi_subset_Ioi h),
        ENNReal.toReal_mul,ENNReal.toReal_inv,div_eq_inv_mul]
    rfl

theorem survival_le {t : ℝ} (p : 0 ≤ t) (T : ℝ) :
        (law T).real (Ioi (T+t)) ≤ Real.exp (-(T*t+t^2/2)/25) := by
    rw [tail (le_add_of_nonneg_right p),div_le_iff₀ (show 0 < survival T from source_Ioi T)]
    exact Shape.tail_less p T

end Excess

end

end Witsenhausen.Anchor
