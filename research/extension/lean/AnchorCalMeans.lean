import AnchorFixed

/-! Truncating an increasing signal at the far end only decreases
its conditional mean. This applies to the movement at W and the
strip starting at the sixth jump. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {s f : ℝ → ℝ} {a b k : ℝ} {p : Policy} {l : Bool}

theorem cut_ray (h : a ≤ b) :
        source.restrict (Ioo a b) + source.restrict (Ioi b) = source.restrict (Ioi a) := by
    rw [source_inside,← Measure.restrict_union (by
        exact disjoint_left.mpr fun x hx hy => (mem_Ioi.mp hy).not_ge hx.2) measurableSet_Ioi,
        Ioc_union_Ioi_eq_Ioi h]

def meanOn (f : ℝ → ℝ) (a b : ℝ) := (∫ x in Ioo a b, f x ∂source)/mass a b

theorem mean_cut (h : a < b) (i : Integrable f source) (m : MonotoneOn f (Ioi a)) :
        meanOn f a b ≤ ∫ x, f x ∂Excess.law a := by
    have g := integral_mono_ae (i.restrict (s := Ioo a b)) (integrable_const (f b))
        ((ae_restrict_mem measurableSet_Ioo).mono fun x hx => m hx.1 h hx.2.le)
    have j := integral_mono_ae (integrable_const (f b)) (i.restrict (s := Ioi b))
        ((ae_restrict_mem measurableSet_Ioi).mono fun x hx =>
            m h (h.trans (mem_Ioi.mp hx)) (mem_Ioi.mp hx).le)
    rw [setIntegral_const,smul_eq_mul] at g j
    have d : 0 < mass a b := source_Ioo h
    have e : 0 < survival b := source_Ioi b
    have t : survival a = mass a b + survival b := by rw [mass_tail h.le,sub_add_cancel]
    have u := (mul_le_mul_of_nonneg_right g e.le).trans_eq (mul_right_comm _ _ _)
    rw [meanOn,Excess.integral,← cut_ray h.le,integral_add_measure i.restrict i.restrict,
        div_le_div_iff₀ d (show 0 < survival a from source_Ioi a),t]
    change (∫ x in Ioo a b, f x ∂source)*survival b ≤ mass a b*survival b*f b at u
    change survival b*f b ≤ _ at j
    linarith only [u,mul_le_mul_of_nonneg_left j d.le]

theorem center_eq (m : Measurable s) (h : a < b) :
        (middlePop m h).center = meanOn s a b := by
    apply mul_left_cancel₀ (middlePop m h).mass_pos.ne'
    rw [Cloud.mass_mul_center,middlePop,population_integral m (source_Ioo h) (f := fun z => z) measurable_id,
        population_mass,meanOn]
    exact (mul_div_cancel₀ _ (source_Ioo h).ne').symm

theorem mean_eq (h : a < b) : bandMean p l a b = meanOn (enc p l) a b := by
    rw [bandMean,meanOn,mass_tail h.le]

theorem ramp_mean (v : Ramp s a b k) (h : 0 < a) :
        (middlePop v.mono.measurable v.order).center ∈
            Icc (rightLim s a) (rightLim s a + k*(25/a)) := by
    refine ⟨(pop_support v.mono v.order).center.1,?_⟩
    have i := (pop_support v.mono v.order).integrable continuous_id
    have y : IntegrableOn s (Ioo a b) source := i.comp_measurable v.mono.measurable
    have u : Integrable id source := moderate_id.integrable 0 25
    have t := integral_mono_ae (y.sub (integrable_const (rightLim s a)))
        ((u.restrict.sub (integrable_const a)).const_mul k)
        ((ae_restrict_mem measurableSet_Ioo).mono fun _ e => v.through e)
    simp only [Pi.sub_apply,integral_const_mul,integral_sub y (integrable_const _),
        integral_sub u.restrict (integrable_const _),setIntegral_const,smul_eq_mul] at t
    have q : meanOn id a b - a ≤ 25/a :=
        (sub_le_sub_right (mean_cut v.order u (monotone_id.monotoneOn _)) _).trans (Excess.mean_le h)
    have d : 0 < mass a b := source_Ioo v.order
    rw [center_eq,meanOn,div_le_iff₀ d]
    rw [meanOn,sub_le_iff_le_add,div_le_iff₀ d] at q
    change (∫ x in Ioo a b, x ∂source) ≤ _ at q
    simp only [id_eq] at t
    unfold mass at *
    linarith only [t,mul_le_mul_of_nonneg_left q v.positive.le]

theorem chain_mean {a : Chart} (v : Chain p a) (r : Regular p) (l : Bool) :
        stripMean p a l ∈ Icc (after p l (a.h l)) (after p l (a.h l)+0.055) := by
    have h : a.h l < a.h l+5.2 := by linarith
    have j := (v.step l 0).mean
    rw [a.start] at j
    have i := (r.facing l).square
    have u : Integrable (enc p l) source := (memLp_two_iff_integrable_sq
        (r.ordered_side l).measurable.aestronglyMeasurable).mpr i |>.integrable (by norm_num)
    rw [stripMean,mean_eq h]
    refine ⟨?_,(mean_cut h u ((r.ordered_side l).monotoneOn _)).trans ?_⟩
    · rw [← center_eq (r.ordered_side l).measurable h]
      exact (pop_support (r.ordered_side l) h).center.1
    rw [Excess.integral]
    exact j.2

end Cal

end

end Witsenhausen.Anchor
