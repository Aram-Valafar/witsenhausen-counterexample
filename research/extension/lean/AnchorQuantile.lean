import AnchorOffer

/-! Conditional probability coordinates on one source interval. The
quantile is extended monotonically at the endpoints. Endpoint choices of
the encoder never contribute to an integral. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

def F (x : ℝ) := source.real (Iio x)
def mass (a b : ℝ) := source.real (Ioo a b)

variable {a b t x y : ℝ}

theorem mass_eq (h : a ≤ b) : mass a b = F b-F a := by
    have e := congrArg (fun m : Measure ℝ => m.real univ) (source_cut h)
    dsimp only at e
    rw [measureReal_add_apply] at e
    simp only [measureReal_restrict_apply MeasurableSet.univ,
        univ_inter] at e
    unfold mass F
    linarith only [e]

theorem F_strict : StrictMono F := by
    intro x y h
    rw [← sub_pos,← mass_eq h.le]
    exact source_Ioo h

theorem F_cont : Continuous F := by
    haveI := no_atoms
    let f (t : ℝ) := (Iio t).indicator (1 : ℝ → ℝ)
    have e : F = fun t => ∫ x, f t x ∂source :=
        funext fun _ => (integral_indicator_one measurableSet_Iio).symm
    rw [e,continuous_iff_continuousAt]
    intro t
    have k : ∀ᵐ x ∂source, x ≠ t := by
        rw [ae_iff]
        simp
    have p (u x : ℝ) : ‖f u x‖ ≤ (1:ℝ) := by
        by_cases q : x ∈ Iio u <;> simp [f,q]
    apply tendsto_integral_filter_of_dominated_convergence (fun _ => 1)
        (.of_forall fun u => (measurable_one.indicator measurableSet_Iio).aestronglyMeasurable)
        (.of_forall fun u => .of_forall (p u)) (integrable_const _)
    filter_upwards [k] with x hx
    apply tendsto_const_nhds.congr'
    rcases lt_or_gt_of_ne hx with i|i
    · filter_upwards [Ioi_mem_nhds i] with y hy
      simp [f,i,mem_Ioi.mp hy]
    filter_upwards [Iio_mem_nhds i] with y hy
    simp [f,i.not_gt,(mem_Iio.mp hy).not_gt]

theorem invertible (h : a < b) (v : t ∈ Icc (0:ℝ) 1) :
        ∃ x ∈ Icc a b, F x = F a + t*mass a b := by
    apply intermediate_value_Icc h.le F_cont.continuousOn
    have m : 0 < mass a b := source_Ioo h
    exact ⟨le_add_of_nonneg_right (mul_nonneg v.1 m.le),
        by linarith only [mass_eq h.le,mul_le_mul_of_nonneg_right v.2 m.le]⟩

def clip (t : ℝ) := min 1 (max t 0)
theorem clipped (t : ℝ) : clip t ∈ Icc (0:ℝ) 1 :=
    ⟨le_min zero_le_one (le_max_right _ _),min_le_left _ _⟩

def Q (a b t : ℝ) := if h : a < b then (invertible h (clipped t)).choose else a

theorem Q_in (h : a < b) (t : ℝ) : Q a b t ∈ Icc a b := by
    rw [Q,dif_pos h]
    exact (invertible h (clipped t)).choose_spec.1

theorem Q_prob (h : a < b) (t : ℝ) : F (Q a b t) = F a + clip t * mass a b := by
    rw [Q,dif_pos h]
    exact (invertible h (clipped t)).choose_spec.2

theorem Q_mono (h : a < b) : Monotone (Q a b) := by
    intro t s o
    rw [← F_strict.le_iff_le,Q_prob h,Q_prob h]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_right
        (min_le_min le_rfl (max_le_max o le_rfl)) (source_Ioo h).le)

theorem clip_id (k : t ∈ Icc (0:ℝ) 1) : clip t = t := by
    rw [clip,max_eq_left k.1,min_eq_right k.2]

theorem Q_interior (h : a < b) (k : t ∈ Ioo (0:ℝ) 1) : Q a b t ∈ Ioo a b := by
    have p : 0 < mass a b := source_Ioo h
    rw [mem_Ioo,← F_strict.lt_iff_lt,← F_strict.lt_iff_lt (a := Q a b t),
        Q_prob h,clip_id (Ioo_subset_Icc_self k)]
    exact ⟨lt_add_of_pos_right _ (mul_pos k.1 p),
        by linarith only [mass_eq h.le,mul_lt_mul_of_pos_right k.2 p]⟩

abbrev uniform := (volume : Measure ℝ).restrict (Ioc 0 1)

theorem uniform_ae : ∀ᵐ t ∂uniform, t ∈ Ioo (0:ℝ) 1 := by
    unfold uniform
    rw [← Measure.restrict_congr_set Ioo_ae_eq_Ioc]
    exact ae_restrict_mem measurableSet_Ioo

theorem uniform_mass : uniform.real univ = 1 := by
    rw [measureReal_restrict_apply MeasurableSet.univ,univ_inter,Real.volume_real_Ioc]
    norm_num

theorem source_rank (h : a < b) :
        source.restrict (Ioo a b) = ENNReal.ofReal (mass a b) • uniform.map (Q a b) := by
    apply Measure.ext_of_Iic
    intro x
    rw [source_inside,Measure.restrict_apply measurableSet_Iic,inter_comm,Ioc_inter_Iic,
        Measure.smul_apply,smul_eq_mul,Measure.map_apply (Q_mono h).measurable measurableSet_Iic,
        Measure.restrict_apply (measurableSet_Iic.preimage (Q_mono h).measurable)]
    have o : 0 < mass a b := source_Ioo h
    by_cases u : x ≤ a
    · have k : Q a b ⁻¹' Iic x ∩ Ioc (0:ℝ) 1 = ∅ := by
          apply eq_empty_iff_forall_notMem.mpr
          intro t ht
          have j : Q a b t ≤ x := ht.1
          have p := F_strict.monotone (j.trans u)
          rw [Q_prob h,clip_id (Ioc_subset_Icc_self ht.2)] at p
          linarith only [p,mul_pos ht.2.1 o]
      rw [Ioc_eq_empty_of_le ((min_le_right _ _).trans u),k,measure_empty,measure_empty,mul_zero]
    have xx := lt_of_not_ge u
    have q : a ≤ min b x := le_min h.le xx.le
    let t := (F (min b x)-F a)/mass a b
    have d : t ≤ 1 := by
        apply (div_le_one o).mpr
        rw [mass_eq h.le]
        exact sub_le_sub_right (F_strict.monotone (min_le_left _ _)) _
    have r : Q a b ⁻¹' Iic x ∩ Ioc (0:ℝ) 1 = Ioc (0:ℝ) t := by
        ext v
        have l (j : v ∈ Ioc (0:ℝ) 1) : Q a b v ≤ x ↔ v ≤ t := by
            have e := (Q_in h v).2
            unfold t
            rw [← show Q a b v ≤ min b x ↔ Q a b v ≤ x from
                ⟨fun w => w.trans (min_le_right _ _),fun w => le_min e w⟩,
                ← F_strict.le_iff_le,Q_prob h,clip_id (Ioc_subset_Icc_self j),
                le_div_iff₀ o,le_sub_iff_add_le']
        exact ⟨fun g => ⟨g.2.1,(l g.2).mp g.1⟩,fun g =>
            let j : v ∈ Ioc (0:ℝ) 1 := ⟨g.1,g.2.trans d⟩
            ⟨(l j).mpr g.2,j⟩⟩
    rw [r,Real.volume_Ioc,sub_zero,← ENNReal.ofReal_mul o.le]
    rw [show mass a b*t = mass a (min b x) by
        unfold t
        rw [mul_div_cancel₀ _ o.ne',mass_eq q]]
    haveI := no_atoms
    rw [mass,measureReal_def,ENNReal.ofReal_toReal (measure_ne_top _ _)]
    exact measure_congr Ioo_ae_eq_Ioc.symm

theorem Q_push (h : a < b) {f : ℝ → ℝ} (p : Measurable f) :
        (∫ x in Ioo a b, f x ∂source) = mass a b * ∫ t, f (Q a b t) ∂uniform := by
    rw [source_rank h,integral_smul_measure,
        ENNReal.toReal_ofReal (show 0 ≤ mass a b from (source_Ioo h).le),
        integral_map (Q_mono h).measurable.aemeasurable p.aestronglyMeasurable,smul_eq_mul]

end Shape

end

end Witsenhausen.Anchor
