import AnchorCalMovement

/-! The segment is straight in the two endpoint probabilities. A single
larger quantile interval supplies a continuous extension. The probabilities
used by the segment stay strictly inside that interval even at the endpoints. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

structure Path where
    a : ℝ
    b : ℝ
    c : ℝ
    e : ℝ
    before : a < b
    after : c < e

namespace Path

variable (P : Path)

def lo := min P.a P.c - 1
def hi := max P.b P.e + 1
def left (t : ℝ) := line (F P.a) (F P.c) t
def right (t : ℝ) := line (F P.b) (F P.e) t
def prob (t s : ℝ) := line (P.left t) (P.right t) s
def z (t s : ℝ) := (P.prob t s - F P.lo)/mass P.lo P.hi
def X (t s : ℝ) := Q P.lo P.hi (P.z t s)
def slope (s : ℝ) := line (dq P.a P.c) (dq P.b P.e) s
def rate (t s : ℝ) := P.slope s / sourcePDF (P.X t s)

theorem ordered : P.lo < P.hi := by
    unfold lo hi
    linarith [min_le_left P.a P.c,le_max_left P.b P.e,P.before]

theorem edges {t : ℝ} (p : t ∈ Icc (0:ℝ) 1) :
        F P.lo < P.left t ∧ P.left t < P.right t ∧ P.right t < F P.hi := by
    have g (x y z w : ℝ) (a : x < z) (b : y < w) : line x y t < line z w t := by
        unfold line
        rcases lt_or_eq_of_le p.1 with h|h
        · exact add_lt_add_of_le_of_lt (mul_le_mul_of_nonneg_left a.le (sub_nonneg.mpr p.2))
              (mul_lt_mul_of_pos_left b h)
        simp [← h,a]
    have const (x : ℝ) : line x x t = x := by unfold line; ring
    refine ⟨?_,g _ _ _ _ (F_strict P.before) (F_strict P.after),?_⟩
    · rw [← const (F P.lo)]
      apply g <;> apply F_strict <;> unfold lo <;>
          linarith [min_le_left P.a P.c,min_le_right P.a P.c]
    rw [← const (F P.hi)]
    apply g <;> apply F_strict <;> unfold hi <;>
        linarith [le_max_left P.b P.e,le_max_right P.b P.e]

theorem interior {t s : ℝ} (p : t ∈ Icc (0:ℝ) 1) (q : s ∈ Icc (0:ℝ) 1) :
        P.z t s ∈ Ioo (0:ℝ) 1 := by
    obtain ⟨h,k,j⟩ := P.edges p
    have m : 0 < mass P.lo P.hi := source_Ioo P.ordered
    have a := mul_nonneg q.1 (sub_nonneg.mpr k.le)
    have b := mul_nonneg (sub_nonneg.mpr q.2) (sub_nonneg.mpr k.le)
    rw [z,mem_Ioo,lt_div_iff₀ m,div_lt_iff₀ m,mass_eq P.ordered.le,prob,line]
    constructor <;> linarith

theorem cdf {t s : ℝ} (p : t ∈ Icc (0:ℝ) 1) (q : s ∈ Icc (0:ℝ) 1) :
        F (P.X t s) = P.prob t s := by
    rw [X,Q_prob P.ordered,clip_id (Ioo_subset_Icc_self (P.interior p q)),z,
        div_mul_cancel₀ _ (show 0 < mass P.lo P.hi from source_Ioo P.ordered).ne',add_sub_cancel]

theorem endpoints {t : ℝ} (p : t ∈ Icc (0:ℝ) 1) :
        F (P.X t 0) = P.left t ∧ F (P.X t 1) = P.right t := by
    rw [P.cdf p (left_mem_Icc.mpr zero_le_one),P.cdf p (right_mem_Icc.mpr zero_le_one)]
    simp [prob,line]

theorem increasing {t : ℝ} (p : t ∈ Icc (0:ℝ) 1) : P.X t 0 < P.X t 1 := by
    rw [← F_strict.lt_iff_lt,(P.endpoints p).1,(P.endpoints p).2]
    exact (P.edges p).2.1

theorem equal_rank {t s : ℝ} (p : t ∈ Icc (0:ℝ) 1) (q : s ∈ Icc (0:ℝ) 1) :
        P.X t s = Q (P.X t 0) (P.X t 1) s := by
    apply F_strict.injective
    rw [P.cdf p q,Q_prob (P.increasing p),clip_id q,mass_eq (P.increasing p).le,
        (P.endpoints p).1,(P.endpoints p).2,prob,line]
    ring

theorem ends : P.X 0 0 = P.a ∧ P.X 0 1 = P.b ∧ P.X 1 0 = P.c ∧ P.X 1 1 = P.e := by
    obtain ⟨i,j⟩ := P.endpoints (left_mem_Icc.mpr zero_le_one)
    obtain ⟨k,m⟩ := P.endpoints (right_mem_Icc.mpr zero_le_one)
    simp only [left,right,line,sub_zero,one_mul,zero_mul,add_zero,sub_self,zero_add] at i j k m
    exact ⟨F_strict.injective i,F_strict.injective j,F_strict.injective k,F_strict.injective m⟩

theorem cont : Continuous (uncurry P.X) := by
    unfold uncurry X z prob left right line
    apply (Q_cont P.ordered).comp
    fun_prop

theorem cont_rate : Continuous (uncurry P.rate) :=
    ((line_cont _ _).comp continuous_snd).div (sourcePDF_cont.comp P.cont)
        (fun _ => (sourcePDF_pos _).ne')

theorem deriv {t s : ℝ} (p : t ∈ Icc (0:ℝ) 1) (q : s ∈ Icc (0:ℝ) 1) :
        HasDerivAt (fun u => P.X u s) (P.rate t s) t := by
    have e (x y : ℝ) : HasDerivAt (line x y) (y-x) t := by
        apply ((((hasDerivAt_id' t).const_sub 1).mul_const x).add
            ((hasDerivAt_id' t).mul_const y)).congr_deriv
        ring
    have j : HasDerivAt (fun u => P.prob u s) (P.slope s) t :=
        ((e _ _).const_mul (1-s)).add ((e _ _).const_mul s)
    have k := (j.sub_const (F P.lo)).div_const (mass P.lo P.hi)
    have i := (Q_deriv P.ordered (P.interior p q)).comp t k
    apply i.congr_deriv
    have m : 0 < mass P.lo P.hi := source_Ioo P.ordered
    change speed P.lo P.hi (P.z t s)*(P.slope s/mass P.lo P.hi) = _
    unfold speed rate X
    field_simp

theorem slice {f : ℝ → ℝ → ℝ} (h : Continuous (uncurry f)) (t : ℝ) : Small (f t) :=
    small_cont (h.comp ((continuous_const (y := t)).prodMk continuous_id))

theorem small_X (t : ℝ) : Small (P.X t) := slice P.cont t

theorem small_rate (t : ℝ) : Small (P.rate t) := slice P.cont_rate t

theorem start {s : ℝ} (h : s ∈ Ioo (0:ℝ) 1) : P.X 0 s = Q P.a P.b s := by
    rw [P.equal_rank (left_mem_Icc.mpr zero_le_one) (Ioo_subset_Icc_self h),
        P.ends.1,P.ends.2.1]

theorem finish {s : ℝ} (h : s ∈ Ioo (0:ℝ) 1) : P.X 1 s = Q P.c P.e s := by
    rw [P.equal_rank (right_mem_Icc.mpr zero_le_one) (Ioo_subset_Icc_self h),
        P.ends.2.2.1,P.ends.2.2.2]

theorem uIcc_left {t : ℝ} (p : t ∈ Icc (0:ℝ) 1) : P.X t 0 ∈ uIcc P.a P.c := by
    rw [uIcc,mem_Icc,← F_strict.le_iff_le,← F_strict.le_iff_le (a := P.X t 0),
        (P.endpoints p).1,left]
    have h := Cloud.blendAt_le p (F_strict.monotone (min_le_left P.a P.c))
        (F_strict.monotone (min_le_right P.a P.c))
    have k := Cloud.blendAt_le p (F_strict.monotone (le_max_left P.a P.c))
        (F_strict.monotone (le_max_right P.a P.c))
    rw [Cloud.blendAt_const] at h k
    exact ⟨h,k⟩

theorem uIcc_right {t : ℝ} (p : t ∈ Icc (0:ℝ) 1) : P.X t 1 ∈ uIcc P.b P.e := by
    rw [uIcc,mem_Icc,← F_strict.le_iff_le,← F_strict.le_iff_le (a := P.X t 1),
        (P.endpoints p).2,right]
    have h := Cloud.blendAt_le p (F_strict.monotone (min_le_left P.b P.e))
        (F_strict.monotone (min_le_right P.b P.e))
    have k := Cloud.blendAt_le p (F_strict.monotone (le_max_left P.b P.e))
        (F_strict.monotone (le_max_right P.b P.e))
    rw [Cloud.blendAt_const] at h k
    exact ⟨h,k⟩

variable {w : ℝ → ℝ}

theorem cross_cont (h : Small w) : Continuous (fun t => cross w (P.X t)) := by
    obtain ⟨M,k⟩ := h.bound
    apply continuous_iff_continuousAt.mpr
    intro t
    apply tendsto_integral_filter_of_dominated_convergence (fun _ => M*(|P.lo|+|P.hi|))
        (.of_forall fun u => (h.mul (P.small_X u)).meas.aestronglyMeasurable)
        _ (integrable_const _)
    · filter_upwards with s
      exact ((P.cont.comp (continuous_id.prodMk (continuous_const (y := s)))).tendsto t).const_mul _
    filter_upwards with u
    filter_upwards [k] with s hs
    rw [Real.norm_eq_abs,abs_mul]
    apply mul_le_mul hs _ (abs_nonneg _) ((abs_nonneg _).trans hs)
    obtain ⟨i,j⟩ := Q_in P.ordered (P.z u s)
    unfold X
    rw [abs_le]
    constructor <;> linarith [neg_le_abs P.lo,abs_nonneg P.lo,le_abs_self P.hi,abs_nonneg P.hi]

theorem cross_rate (h : Small w) {t : ℝ} (p : t ∈ Ioo (0:ℝ) 1) :
        HasDerivAt (fun u => cross w (P.X u)) (cross w (P.rate t)) t := by
    obtain ⟨M,k⟩ := h.bound
    obtain ⟨C,j⟩ := (isCompact_Icc.prod isCompact_Icc).bddAbove_image
        (K := Icc (0:ℝ) 1 ×ˢ Icc (0:ℝ) 1) P.cont_rate.abs.continuousOn
    obtain ⟨ε,i,e⟩ := Metric.mem_nhds_iff.mp (Ioo_mem_nhds p.1 p.2)
    let f (u s : ℝ) := w s * P.X u s
    let g (u s : ℝ) := w s * P.rate u s
    have b : ∀ᵐ s ∂uniform, ∀ u ∈ Metric.ball t ε, ‖g u s‖ ≤ M*C := by
        filter_upwards [k,uniform_ae] with s hs q
        intro u hu
        unfold g
        rw [Real.norm_eq_abs,abs_mul]
        exact mul_le_mul hs (j (mem_image_of_mem _ (show (u,s) ∈
            Icc (0:ℝ) 1 ×ˢ Icc (0:ℝ) 1 from ⟨Ioo_subset_Icc_self (e hu),
                Ioo_subset_Icc_self q⟩))) (abs_nonneg _) ((abs_nonneg _).trans hs)
    have a : ∀ᵐ s ∂uniform, ∀ u ∈ Metric.ball t ε,
            HasDerivAt (fun y => f y s) (g u s) u := by
        filter_upwards [uniform_ae] with s hs
        exact fun _ hu => (P.deriv (Ioo_subset_Icc_self (e hu))
            (Ioo_subset_Icc_self hs)).const_mul _
    exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := uniform) (x₀ := t)
        (F := f) (F' := g) i (.of_forall fun u =>
            (h.mul (P.small_X u)).meas.aestronglyMeasurable) (h.mul (P.small_X t)).int
        (h.mul (P.small_rate t)).meas.aestronglyMeasurable b (integrable_const _) a).2

end Path

end Cal

end

end Witsenhausen.Anchor
