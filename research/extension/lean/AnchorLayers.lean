import AnchorSingleKernel

/-! Comparison by level sets for a signed integrand and a bounded real
weight. No smoothness is required of the weight in the general form. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {f g : ℝ → ℝ} {a b L : ℝ} {μ : Measure ℝ}

theorem layer_pay (h : Integrable f μ) (m : Measurable g) (u : a ≤ b)
        (e : ∀ᵐ x ∂μ, g x ∈ Icc a b)
        (p : ∀ t ∈ Ioc a b, L ≤ ∫ x in {x | t ≤ g x}, f x ∂μ)
        [IsFiniteMeasure μ] :
        Integrable (fun x => g x*f x) μ ∧
        (b-a)*L + a*(∫ x, f x ∂μ) ≤ ∫ x, g x*f x ∂μ := by
    let ν := (volume : Measure ℝ).restrict (Ioc a b)
    haveI : IsFiniteMeasure ν := isFiniteMeasure_restrict.mpr
        (by rw [Real.volume_Ioc]; exact ENNReal.ofReal_ne_top)
    let F (x t : ℝ) := if t ≤ g x then f x else 0
    have i : Integrable (uncurry F) (μ.prod ν) := by
        have j := (h.comp_fst ν).indicator (s := {w : ℝ × ℝ | w.2 ≤ g w.1})
            (measurableSet_le measurable_snd (m.comp measurable_fst))
        simpa only [indicator,mem_setOf_eq,uncurry,F] using j
    have left : (fun x => ∫ t, F x t ∂ν) =ᵐ[μ] fun x => (g x-a)*f x := by
        filter_upwards [e] with x hx
        have d : F x = (Iic (g x)).indicator (fun _ => f x) := by
            ext t
            simp [F,indicator]
        rw [d,integral_indicator measurableSet_Iic]
        unfold ν
        rw [Measure.restrict_restrict measurableSet_Iic,inter_comm,Ioc_inter_Iic,
            min_eq_right hx.2,setIntegral_const,Real.volume_real_Ioc,
            max_eq_left (sub_nonneg.mpr hx.1),smul_eq_mul]
    have y : Integrable (fun x => (g x-a)*f x) μ :=
        i.integral_prod_left.congr left
    have eq : (fun x => g x * f x) = fun x => (g x-a)*f x + a*f x := by
        ext x
        ring
    rw [eq,integral_add y (h.const_mul a),integral_const_mul]
    refine ⟨y.add (h.const_mul _),add_le_add ?_ le_rfl⟩
    rw [← integral_congr_ae left,integral_integral_swap i]
    have z : (∫ _ : ℝ, L ∂ν) = (b-a)*L := by
        unfold ν
        rw [setIntegral_const,Real.volume_real_Ioc,max_eq_left (sub_nonneg.mpr u),smul_eq_mul]
    rw [← z]
    apply integral_mono_ae (integrable_const _) i.integral_prod_right
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with t ht
    have o := p t ht
    rw [← integral_indicator (measurableSet_le measurable_const m)] at o
    exact o

theorem prefix_pay [IsFiniteMeasure μ] (h : IntegrableOn f (Icc a b) μ)
        (m : Continuous g) (l : L ≤ 0)
        (e : ∀ x ∈ Icc a b, g x ∈ Icc (0:ℝ) 1)
        (d : AntitoneOn g (Icc a b))
        (p : ∀ x ∈ Icc a b, L ≤ ∫ t in Icc a x, f t ∂μ) :
        L ≤ ∫ x in Icc a b, g x*f x ∂μ := by
    have s (t : ℝ) (_ : t ∈ Ioc (0:ℝ) 1) :
            L ≤ ∫ x in {x | t ≤ g x}, f x ∂μ.restrict (Icc a b) := by
        let S := {x | t ≤ g x} ∩ Icc a b
        rw [Measure.restrict_restrict (measurableSet_le measurable_const m.measurable)]
        change L ≤ ∫ x in S, f x ∂μ
        by_cases c : S.Nonempty
        · have k : IsCompact S :=
              IsCompact.inter_left isCompact_Icc (isClosed_le continuous_const m)
          obtain ⟨z,hz,mz⟩ := k.exists_isMaxOn c continuous_id.continuousOn
          have equal : S = Icc a z := by
              ext x
              constructor
              · intro j
                exact ⟨j.2.1,mz j⟩
              intro j
              have v : x ∈ Icc a b := ⟨j.1,j.2.trans hz.2.2⟩
              exact ⟨le_trans hz.1 (d v hz.2 j.2),v⟩
          rw [equal]
          exact p z hz.2
        · rw [not_nonempty_iff_eq_empty.mp c,setIntegral_empty]
          exact l
    have j := (layer_pay h m.measurable zero_le_one
        ((ae_restrict_mem measurableSet_Icc).mono e) s).2
    simpa using j

end

end Witsenhausen.Anchor
