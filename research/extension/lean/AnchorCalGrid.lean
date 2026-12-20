import AnchorCalAtoms
import AnchorMesh

/-! Equal probability sampling on open bands. Endpoint values of the
encoder do not enter this approximation. All limits use the same samples for
the displacement and both observation models. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

abbrev Tab := (n : ℕ) → Fin (n+1) → ℝ

def grid (n : ℕ) : Mesh (Fin (n+1)) where
    l i := i.val / ((n:ℝ)+1)
    r i := ((i.val:ℝ)+1) / ((n:ℝ)+1)
    inside i := by
        have d : 0 < (n:ℝ)+1 := by positivity
        refine ⟨by positivity,(div_lt_div_iff_of_pos_right d).mpr (by linarith),?_⟩
        rw [div_le_one d]
        exact_mod_cast i.isLt
    apart i j h := by
        have d : 0 < (n:ℝ)+1 := by positivity
        rcases lt_or_gt_of_ne h with a|a
        · left
          rw [div_le_div_iff_of_pos_right d]
          exact_mod_cast a
        right
        rw [div_le_div_iff_of_pos_right d]
        exact_mod_cast a
    cover t h := by
        have d : 0 < (n:ℝ)+1 := by positivity
        let k := ⌈t*(n+1:ℝ)⌉₊
        have p : 0 < k := Nat.ceil_pos.mpr (mul_pos h.1 d)
        have q : k ≤ n+1 := Nat.ceil_le.mpr (by
            push_cast
            exact mul_le_of_le_one_left d.le h.2)
        refine ⟨⟨k-1,by omega⟩,(div_lt_iff₀ d).mpr ?_,(le_div_iff₀ d).mpr ?_⟩
        · exact Nat.lt_ceil.mp (show k-1 < k by omega)
        change t * _ ≤ ((k-1:ℕ):ℝ)+1
        rw [Nat.cast_sub (by omega),Nat.cast_one,sub_add_cancel]
        exact Nat.le_ceil _

def node : Tab := fun n i => ((grid n).l i + (grid n).r i)/2

theorem interior (n : ℕ) (i : Fin (n+1)) : node n i ∈ Ioo (0:ℝ) 1 := by
    obtain ⟨p,q,r⟩ := (grid n).inside i
    unfold node
    constructor <;> linarith

def index (n : ℕ) (t : ℝ) :=
    if h : t ∈ Ioc (0:ℝ) 1 then ((grid n).cover t h).choose else 0

theorem covers {t : ℝ} (p : t ∈ Ioo (0:ℝ) 1) (n : ℕ) :
        t ∈ (grid n).bin (index n t) := by
    have h := Ioo_subset_Ioc_self p
    rw [index,dif_pos h]
    exact ((grid n).cover t h).choose_spec

theorem refine_limit {t : ℝ} (p : t ∈ Ioo (0:ℝ) 1) :
        Tendsto (fun n => node n (index n t)) atTop (𝓝 t) := by
    rw [tendsto_iff_dist_tendsto_zero]
    apply squeeze_zero (fun _ => dist_nonneg) _ tendsto_one_div_add_atTop_nhds_zero_nat
    intro n
    obtain ⟨h,k⟩ := covers p n
    have e (i : Fin (n+1)) : (grid n).r i - (grid n).l i = 1/((n:ℝ)+1) := by
        unfold grid
        simp only [← sub_div,add_sub_cancel_left]
    rw [Real.dist_eq,abs_le,← e (index n t)]
    unfold node
    constructor <;> linarith only [h,k]

def step (x : Tab) (n : ℕ) (t : ℝ) :=
    ∑ i, ((grid n).bin i).indicator (fun _ => x n i) t

theorem step_mem {t : ℝ} {n : ℕ} {i : Fin (n+1)} (p : t ∈ (grid n).bin i) (x : Tab) :
        step x n t = x n i := by
    rw [step,Finset.sum_eq_single i,indicator_of_mem p]
    · intro j _ h
      apply indicator_of_notMem
      intro q
      rcases (grid n).apart j i h with g|g
      · exact p.1.not_ge (q.2.trans g)
      · exact q.1.not_ge (p.2.trans g)
    simp

theorem step_measurable (x : Tab) (n : ℕ) : Measurable (step x n) :=
    Finset.measurable_fun_sum _ fun _ _ => measurable_const.indicator measurableSet_Ioc

theorem step_integral (x : Tab) (n : ℕ) :
        (∫ t, step x n t ∂uniform) = ∑ i, (grid n).m.w i * x n i := by
    unfold step
    rw [integral_finset_sum _ (fun i _ =>
        (integrable_const _).indicator measurableSet_Ioc)]
    apply Finset.sum_congr rfl
    intro i _
    rw [integral_indicator (show MeasurableSet ((grid n).bin i) from measurableSet_Ioc),setIntegral_const,smul_eq_mul,(grid n).measure]

structure Limit (x : Tab) (f : ℝ → ℝ) : Prop where
    bounded : ∃ d, ∀ n i, |x n i| ≤ d
    point : ∀ t ∈ Ioo (0:ℝ) 1, Tendsto (fun n => x n (index n t)) atTop (𝓝 (f t))

def avg (f : ℝ → ℝ) := ∫ t, f t ∂uniform
def tabAvg (x : Tab) (n : ℕ) := ∑ i, (grid n).m.w i * x n i

variable {f g : ℝ → ℝ} {x y : Tab}

theorem Limit.avg (p : Limit x f) : Tendsto (tabAvg x) atTop (𝓝 (Cal.avg f)) := by
    obtain ⟨d,h⟩ := p.bounded
    unfold tabAvg Cal.avg
    simp_rw [← step_integral]
    apply tendsto_integral_of_dominated_convergence (fun _ => d)
        (fun n => (step_measurable x n).aestronglyMeasurable) (integrable_const _)
    · intro n
      filter_upwards [uniform_ae] with t ht
      rw [step_mem (covers ht n),Real.norm_eq_abs]
      exact h n _
    filter_upwards [uniform_ae] with t ht
    exact (p.point t ht).congr fun n => (step_mem (covers ht n) x).symm

theorem Limit.sub (a : Limit x f) (b : Limit y g) :
        Limit (x-y) (fun t => f t - g t) := by
    obtain ⟨d,h⟩ := a.bounded
    obtain ⟨e,k⟩ := b.bounded
    refine ⟨⟨d+e,fun n i => (abs_sub _ _).trans (add_le_add (h n i) (k n i))⟩,?_⟩
    exact fun t p => (a.point t p).sub (b.point t p)

theorem Limit.mul (a : Limit x f) (b : Limit y g) :
        Limit (x*y) (fun t => f t * g t) := by
    obtain ⟨d,h⟩ := a.bounded
    obtain ⟨e,k⟩ := b.bounded
    refine ⟨⟨d*e,fun n i => ?_⟩,fun t p => (a.point t p).mul (b.point t p)⟩
    simp only [Pi.mul_apply,abs_mul]
    exact mul_le_mul (h n i) (k n i) (abs_nonneg _) ((abs_nonneg _).trans (h n i))

theorem Limit.comp {h : ℝ → ℝ} (a : Limit x f) (j : Continuous h) :
        Limit (fun n i => h (x n i)) (fun t => h (f t)) := by
    obtain ⟨d,e⟩ := a.bounded
    obtain ⟨M,k⟩ := isCompact_Icc.bddAbove_image (K := Icc (-d) d) j.abs.continuousOn
    exact ⟨⟨M,fun n i => k (mem_image_of_mem _ (abs_le.mp (e n i)))⟩,
        fun t p => (j.tendsto _).comp (a.point t p)⟩

structure Arc (f : ℝ → ℝ) (l r : ℝ) : Prop where
    meas : Measurable f
    band : ∀ t ∈ Ioo (0:ℝ) 1, f t ∈ Icc l r
    cont : ∀ t ∈ Ioo (0:ℝ) 1, ContinuousAt f t

def sample (f : ℝ → ℝ) : Tab := fun n i => f (node n i)

variable {l r m : ℝ}

theorem Arc.profile (h : Arc f l r) : Profile f l r :=
    ⟨h.meas,uniform_ae.mono h.band⟩

theorem Arc.range (h : Arc f l r) (n : ℕ) (i : Fin (n+1)) :
        sample f n i ∈ Icc l r := h.band _ (interior n i)

theorem Arc.limit (h : Arc f l r) : Limit (sample f) f := by
    refine ⟨⟨max |l| |r|,fun n i => ?_⟩,fun t p => (h.cont t p).tendsto.comp (refine_limit p)⟩
    exact abs_le.mpr ⟨(neg_le.mpr ((neg_le_abs l).trans (le_max_left _ _))).trans
        (h.range n i).1,(h.range n i).2.trans ((le_abs_self _).trans (le_max_right _ _))⟩

def Arc.law (h : Arc f l r) (p : 0 < m) : Cloud where
    μ := ENNReal.ofReal m • uniform.map f
    finite := ⟨by simp [Measure.map_apply h.meas,uniform]⟩
    live := by
        simp [measureReal_def,Measure.map_apply h.meas,uniform,ENNReal.toReal_ofReal p.le,p]

theorem Arc.mass (h : Arc f l r) (p : 0 < m) : (h.law p).mass = m := by
    simp [Cloud.mass,law,measureReal_def,Measure.map_apply h.meas,uniform,
        ENNReal.toReal_ofReal p.le]

theorem Arc.eval (h : Arc f l r) (p : 0 < m) (mg : Measurable g) :
        (∫ a, g a ∂(h.law p).μ) = m * avg (fun t => g (f t)) := by
    unfold law avg
    dsimp only
    rw [integral_smul_measure,ENNReal.toReal_ofReal p.le,smul_eq_mul,
        integral_map h.meas.aemeasurable mg.aestronglyMeasurable]

theorem Arc.within (h : Arc f l r) (p : 0 < m) : (h.law p).Within l r := by
    have t := h.range 0 0
    refine ⟨t.1.trans t.2,?_⟩
    have e : ∀ᵐ y ∂uniform.map f, y ∈ Icc l r :=
        (ae_map_iff h.meas.aemeasurable measurableSet_Icc).mpr h.profile.range
    rw [ae_iff] at e ⊢
    simp only [law,Measure.smul_apply,smul_eq_mul,e,mul_zero]

end Cal

end

end Witsenhausen.Anchor
