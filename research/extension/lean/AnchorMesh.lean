import AnchorQuantile
import Mathlib.Analysis.Convex.Integral

/-! The rank partition and its projection. All bin weights are probability
masses. The scalar interval conditions suffice for the partition and the
conditional Jensen inequality. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

structure Mesh (ι : Type) where
    l : ι → ℝ
    r : ι → ℝ
    inside : ∀ i, 0 ≤ l i ∧ l i < r i ∧ r i ≤ 1
    apart : ∀ i j, i ≠ j → r i ≤ l j ∨ r j ≤ l i
    cover : ∀ t ∈ Ioc (0:ℝ) 1, ∃ i, t ∈ Ioc (l i) (r i)

structure Profile (f : ℝ → ℝ) (l r : ℝ) : Prop where
    measurable : Measurable f
    range : ∀ᵐ t ∂uniform, f t ∈ Icc l r

variable {l r a b : ℝ} {f g : ℝ → ℝ}

theorem Profile.comp (p : Profile f l r) (h : Continuous g) :
        Integrable (fun t => g (f t)) uniform := by
    obtain ⟨C,k⟩ := isCompact_Icc.bddAbove_image (K := Icc l r) h.norm.continuousOn
    exact Integrable.of_bound (h.measurable.comp p.measurable).aestronglyMeasurable C
        (p.range.mono fun _ ht => k (mem_image_of_mem _ ht))

theorem Profile.int (p : Profile f l r) : Integrable f uniform :=
    p.comp (g := fun x => x) continuous_id

theorem Profile.square (p : Profile f l r) : Integrable (fun t => f t^2) uniform :=
    p.comp (g := fun x => x^2) (by fun_prop)

theorem Profile.sub (p : Profile f l r) (q : Profile g a b) :
        Profile (fun t => f t-g t) (l-b) (r-a) :=
    ⟨p.measurable.sub q.measurable,(p.range.and q.range).mono fun _ h =>
        ⟨sub_le_sub h.1.1 h.2.2,sub_le_sub h.1.2 h.2.1⟩⟩

theorem Q_profile (h : a < b) : Profile (Q a b) a b :=
    ⟨(Q_mono h).measurable,.of_forall (Q_in h)⟩

namespace Mesh

variable {ι : Type} (P : Mesh ι)

def bin (i : ι) := Ioc (P.l i) (P.r i)

def m : Weights ι := ⟨fun i => P.r i-P.l i,fun i => sub_pos.mpr (P.inside i).2.1⟩

def avg (f : ℝ → ℝ) (i : ι) := (∫ t in P.bin i, f t ∂uniform) / P.m.w i

theorem measure (i : ι) : uniform.real (P.bin i) = P.m.w i := by
    obtain ⟨p,q,h⟩ := P.inside i
    unfold bin uniform
    rw [measureReal_restrict_apply measurableSet_Ioc,
        inter_eq_left.mpr (Ioc_subset_Ioc p h),Real.volume_real_Ioc,
        max_eq_left (sub_nonneg.mpr q.le)]
    rfl

theorem mass_avg (f : ℝ → ℝ) (i : ι) :
        P.m.w i * P.avg f i = ∫ t in P.bin i, f t ∂uniform :=
    mul_div_cancel₀ _ (P.m.pos i).ne'

theorem avg_in (p : Profile f l r) (i : ι) : P.avg f i ∈ Icc l r := by
    have k : ∀ᵐ t ∂uniform.restrict (P.bin i), f t ∈ Icc l r := ae_restrict_of_ae p.range
    have s := integral_mono_ae (integrable_const _) p.int.restrict (k.mono fun _ h => h.1)
    have t := integral_mono_ae p.int.restrict (integrable_const _) (k.mono fun _ h => h.2)
    rw [setIntegral_const,P.measure,smul_eq_mul] at s t
    exact ⟨(le_div_iff₀ (P.m.pos i)).mpr ((mul_comm _ _).le.trans s),
        (div_le_iff₀ (P.m.pos i)).mpr (t.trans_eq (mul_comm _ _))⟩

theorem jensen (p : Profile f l r) (i : ι) (h : Continuous g)
        (v : ConvexOn ℝ (Icc l r) g) :
        P.m.w i * g (P.avg f i) ≤ ∫ t in P.bin i, g (f t) ∂uniform := by
    have a := P.m.pos i
    rw [← P.measure] at a
    obtain ⟨s,t⟩ := ENNReal.toReal_pos_iff.mp a
    have k := v.map_set_average_le h.continuousOn isClosed_Icc s.ne' t.ne
        (ae_restrict_of_ae p.range) p.int.restrict (p.comp h).restrict
    rw [setAverage_eq,setAverage_eq,smul_eq_mul,smul_eq_mul,P.measure,
        ← div_eq_inv_mul,← div_eq_inv_mul,le_div_iff₀ (P.m.pos i),mul_comm] at k
    exact k

variable [Fintype ι]

theorem partition (h : Integrable f uniform) :
        (∫ t, f t ∂uniform) = ∑ i, ∫ t in P.bin i, f t ∂uniform := by
    have j : (⋃ i, P.bin i) = Ioc 0 1 := by
        ext t
        rw [mem_iUnion]
        refine ⟨?_,fun ht => P.cover t ht⟩
        rintro ⟨i,hi⟩
        exact Ioc_subset_Ioc (P.inside i).1 (P.inside i).2.2 hi
    have k : Pairwise (onFun Disjoint P.bin) := by
        intro i j n
        apply disjoint_left.mpr
        intro x hx hy
        rcases P.apart i j n with g|g
        · exact hy.1.not_ge (hx.2.trans g)
        · exact hx.1.not_ge (hy.2.trans g)
    rw [← integral_iUnion_fintype (s := P.bin) (fun _ => measurableSet_Ioc) k (fun _ => h.restrict),
        j]
    unfold uniform
    rw [Measure.restrict_restrict_of_subset (Subset.refl _)]

theorem unit : P.m.total = 1 := by
    have h := P.partition (integrable_const (1:ℝ))
    rw [integral_const,uniform_mass,one_smul] at h
    simp only [setIntegral_const,smul_eq_mul,P.measure,mul_one] at h
    exact h.symm

theorem average (h : Integrable f uniform) :
        (∑ i, P.m.w i * P.avg f i) = ∫ t, f t ∂uniform := by
    simp_rw [mass_avg]
    exact (P.partition h).symm

theorem mean (h : Integrable f uniform) : P.m.mean (P.avg f) = ∫ t, f t ∂uniform := by
    rw [Weights.mean,P.unit,div_one,P.average h]

end Mesh

end Shape

end

end Witsenhausen.Anchor
