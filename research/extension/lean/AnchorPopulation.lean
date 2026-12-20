import AnchorSideScore

/-! Signal laws on open source intervals. Endpoint changes are justified by
the nonatomic Gaussian source, including in the decomposition of the posterior. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {p : Policy} {a b c d v : ℝ} {S : Set ℝ}

theorem source_Iio (a : ℝ) : 0 < source.real (Iio a) :=
    (source_Ioo (show a-1 < a by linarith)).trans_le
        (measureReal_mono (fun _ h => h.2))

theorem source_Ioi (a : ℝ) : 0 < source.real (Ioi a) :=
    (source_Ioo (show a < a+1 by linarith)).trans_le
        (measureReal_mono (fun _ h => h.1))

theorem no_atoms : NoAtoms source := noAtoms_gaussianReal (by norm_num)

theorem source_lower (a : ℝ) : source.restrict (Iio a) = source.restrict (Iic a) := by
    haveI := no_atoms
    exact Measure.restrict_congr_set Iio_ae_eq_Iic

theorem source_inside (a b : ℝ) : source.restrict (Ioo a b) = source.restrict (Ioc a b) := by
    haveI := no_atoms
    exact Measure.restrict_congr_set Ioo_ae_eq_Ioc

theorem source_split (a : ℝ) : source.restrict (Iio a) + source.restrict (Ioi a) = source := by
    rw [source_lower,← Measure.restrict_union (by
        exact disjoint_left.mpr fun x hx hy => (mem_Ioi.mp hy).not_ge (mem_Iic.mp hx))
        measurableSet_Ioi,Iic_union_Ioi,Measure.restrict_univ]

theorem source_cut (hab : a ≤ b) :
        source.restrict (Iio a) + source.restrict (Ioo a b) = source.restrict (Iio b) := by
    rw [source_lower,source_lower b,source_inside,← Measure.restrict_union (by
        exact disjoint_left.mpr fun x hx hy => hy.1.not_ge (mem_Iic.mp hx))
        measurableSet_Ioc,Iic_union_Ioc_eq_Iic hab]

theorem source_parts (hab : a ≤ b) :
        source.restrict (Ioo a b) + source.restrict (Ioi b) + source.restrict (Iio a) = source := by
    rw [add_comm _ (source.restrict (Iio a)),← add_assoc,source_cut hab,source_split]

def population (hs : Measurable s) (h : 0 < source.real S) : Cloud where
    μ := (source.restrict S).map s
    finite := by infer_instance
    live := by
        rw [Measure.real_def,Measure.map_apply hs MeasurableSet.univ,preimage_univ,
            Measure.restrict_apply_univ]
        exact h

theorem population_mass (hs : Measurable s) (h : 0 < source.real S) :
        (population hs h).mass = source.real S := by
    rw [Cloud.mass,Measure.real_def,population,Measure.map_apply hs MeasurableSet.univ,
        preimage_univ,Measure.restrict_apply_univ]
    rfl

theorem population_ae (hs : Measurable s) (h : 0 < source.real S) (k : MeasurableSet S)
        {T : Set ℝ} (m : MeasurableSet T) (u : ∀ x ∈ S, s x ∈ T) :
        ∀ᵐ x ∂(population hs h).μ, x ∈ T :=
    (ae_map_iff hs.aemeasurable m).mpr ((ae_restrict_mem k).mono u)

theorem population_integral (hs : Measurable s) (h : 0 < source.real S)
        {f : ℝ → ℝ} (hf : Measurable f) :
        (∫ z, f z ∂(population hs h).μ) = ∫ x in S, f (s x) ∂source :=
    integral_map hs.aemeasurable hf.aestronglyMeasurable

theorem population_den (hs : Measurable s) (h : 0 < source.real S) (y : ℝ) :
        (population hs h).den y = ∫ x in S, phi (y-s x) ∂source :=
    population_integral hs h (f := fun u => phi (y-u)) (by fun_prop)

theorem population_num (hs : Measurable s) (h : 0 < source.real S) (y : ℝ) :
        (population hs h).num y = ∫ x in S, s x * phi (y-s x) ∂source :=
    population_integral hs h (f := fun u => u * phi (y-u)) (by fun_prop)

abbrev middlePop (hs : Measurable s) (e : a < b) := population hs (source_Ioo e)
abbrev rightPop (hs : Measurable s) (b : ℝ) := population hs (source_Ioi b)
abbrev leftPop (hs : Measurable s) (a : ℝ) := population hs (source_Iio a)

theorem population_sum (h : a ≤ b) {f : ℝ → ℝ} (i : Integrable f source) :
        (∫ x in Ioo a b, f x ∂source) + (∫ x in Ioi b, f x ∂source) +
        (∫ x in Iio a, f x ∂source) = ∫ x, f x ∂source := by
    have j : Integrable f (source.restrict (Ioo a b) + source.restrict (Ioi b)) :=
        Integrable.add_measure i.integrableOn i.integrableOn
    rw [← integral_add_measure i.integrableOn i.integrableOn,
        ← integral_add_measure j i.integrableOn,source_parts h]

theorem population_balance (hs : Measurable s) (h : a < b) :
        Cloud.Balances (middlePop hs h) (rightPop hs b) (leftPop hs a) (posterior s) := by
    intro y
    rw [Cloud.den_mul,Cloud.den_mul,Cloud.den_mul]
    simp only [middlePop,rightPop,leftPop,population_den,population_num]
    rw [population_sum h.le (kernel_integrable hs y),
        population_sum h.le (numerator_integrable hs y)]
    exact density_mul_posterior hs y

theorem pop_support (m : Monotone s) (h : a < b) :
        (middlePop m.measurable h).Within (rightLim s a) (leftLim s b) :=
    ⟨m.rightLim_le_leftLim h, population_ae _ _ measurableSet_Ioo measurableSet_Icc
        (fun _ hx => ⟨m.rightLim_le hx.1,m.le_leftLim hx.2⟩)⟩

theorem pop_ahead (m : Monotone s) (b : ℝ) :
        ∀ᵐ x ∂(rightPop m.measurable b).μ, rightLim s b ≤ x :=
    population_ae _ _ measurableSet_Ioi measurableSet_Ici
        (fun _ hx => m.rightLim_le hx)

theorem pop_behind (m : Monotone s) (a : ℝ) :
        ∀ᵐ x ∂(leftPop m.measurable a).μ, x ≤ leftLim s a :=
    population_ae _ _ measurableSet_Iio measurableSet_Iic
        (fun _ hx => m.le_leftLim hx)

theorem reflect_posterior (hs : Measurable s) : posterior (reflect s) = reflect (posterior s) := by
    ext y
    have hm := measurable_reflect hs
    have e : density (reflect s) y = density s (-y) := by
        unfold density
        rw [← symmetric_integral (f := fun x => phi (y-reflect s x)) (by fun_prop)]
        apply integral_congr_ae
        filter_upwards with x
        simp only [reflect,neg_neg]
        rw [show -y-s x = -(y- -s x) by ring,phi_even]
    have v : numerator (reflect s) y = -numerator s (-y) := by
        unfold numerator
        rw [← symmetric_integral (f := fun x => reflect s x * phi (y-reflect s x))
            (by fun_prop),← integral_neg]
        apply integral_congr_ae
        filter_upwards with x
        simp only [reflect,neg_neg]
        rw [show -y-s x = -(y- -s x) by ring,phi_even,neg_mul]
    change numerator (reflect s) y / density (reflect s) y =
        -(numerator s (-y) / density s (-y))
    rw [e,v,neg_div]

namespace Cloud

structure Strip (A B C : Cloud) (g : ℝ → ℝ) (l r d e : ℝ) : Prop where
    within : Within A l r
    right : ∀ᵐ t ∂B.μ, d ≤ t
    left : ∀ᵐ t ∂C.μ, t ≤ e
    gapR : r < d
    gapL : e < l
    full : Balances A B C g

variable {A B C : Cloud} {l r e : ℝ}

theorem Strip.mirror (w : Strip A B C g l r d e) :
        Strip A.mirror C.mirror B.mirror (reflect g) (-r) (-l) (-e) (-d) := by
    refine ⟨w.within.mirror,?_,?_,neg_lt_neg w.gapL,neg_lt_neg w.gapR,w.full.mirror⟩
    · apply (ae_map_iff measurable_neg.aemeasurable measurableSet_Ici).mpr
      exact w.left.mono fun t ht => neg_le_neg ht
    · apply (ae_map_iff measurable_neg.aemeasurable measurableSet_Iic).mpr
      exact w.right.mono fun t ht => neg_le_neg ht

theorem Strip.side (w : Strip A B C g l r d e) (v : ℝ) :
        Side A B C g v (l-v) (r-v) (d-v) (v-e) := by
    constructor
    · rw [add_sub_cancel,add_sub_cancel]
      exact w.within
    · rw [add_sub_cancel]
      exact w.right
    · rw [sub_sub_cancel]
      exact w.left
    · linarith [w.gapR]
    · linarith [w.gapL]
    · exact w.full

def Rich (A B : Cloud) (d : ℝ) := A.mass/9 ≤ B.μ.real (Icc d (d+0.5))

theorem Rich.lower (y : Rich A B d) (h : v ≤ d) :
        A.mass/9 * phi (v-d-0.5) ≤ B.den v := by
    have l : B.μ.real (Icc d (d+0.5)) * phi (v-d-0.5) =
            ∫ _ in Icc d (d+0.5), phi (v-d-0.5) ∂B.μ := by
        rw [setIntegral_const,smul_eq_mul]
    apply le_trans (mul_le_mul_of_nonneg_right y (phi_pos _).le)
    rw [l]
    exact (setIntegral_mono_on (integrable_const _).integrableOn (B.den_int v).integrableOn
        measurableSet_Icc (fun t ht => phi_mono (by
            rw [abs_of_nonpos (by linarith [ht.1] : v-t ≤ 0),
                abs_of_nonpos (by linarith : v-d-0.5 ≤ 0)]
            linarith [ht.2]))).trans
        (setIntegral_le_integral (B.den_int v) (.of_forall fun _ => (phi_pos _).le))

theorem mass_mirror_interval (A : Cloud) (l r : ℝ) :
        A.mirror.μ.real (Icc l r) = A.μ.real (Icc (-r) (-l)) := by
    unfold mirror
    rw [Measure.real_def,Measure.map_apply measurable_neg measurableSet_Icc,
        show (fun t : ℝ => -t) ⁻¹' Icc l r = Icc (-r) (-l) by
            ext t; simp only [mem_preimage,mem_Icc]; constructor <;>
                rintro ⟨a,b⟩ <;> constructor <;> linarith]
    rfl

end Cloud

theorem pop_strip (m : Monotone s) (h : a < b)
        (l : Jump s a) (r : Jump s b) :
        Cloud.Strip (middlePop m.measurable h) (rightPop m.measurable b)
            (leftPop m.measurable a) (posterior s)
            (rightLim s a) (leftLim s b) (rightLim s b) (leftLim s a) :=
    ⟨pop_support m h,pop_ahead m b,pop_behind m a,r,l,population_balance _ _⟩

theorem population_mass_le (hs : Measurable s) (h : 0 < source.real S)
        {T J : Set ℝ} (k : MeasurableSet J) (u : T ⊆ S) (e : ∀ x ∈ T, s x ∈ J) :
        source.real T ≤ (population hs h).μ.real J := by
    unfold population
    rw [Measure.real_def (μ := (source.restrict S).map s),Measure.map_apply hs k,
        Measure.restrict_apply (hs k)]
    exact measureReal_mono (show T ⊆ s ⁻¹' J ∩ S from fun x hx => ⟨e x hx,u hx⟩)

end

end Witsenhausen.Anchor
