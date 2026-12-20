import AnchorVelocityRate

/-! First variation of the optimized loss. At each observation the term
multiplying the velocity of the posterior cancels before integration. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Weights

variable {ι : Type} [Fintype ι] [Nonempty ι] (m : Weights ι)

def errorTerm (x : ι → ℝ) (i : ι) (y : ℝ) :=
    let h := (m.cloud x).predict y-x i
    ((y-x i)*h^2-2*h)*tilt (x i) y

def gradient (x v : ι → ℝ) :=
    ∑ i, m.w i*v i*velocity (m.cloud x).predict (x i)

def direct (x : ι → ℝ) (y : ℝ) := (m.cloud x).charge y ((m.cloud x).predict y)

def directRate (x v : ι → ℝ) (y : ℝ) := ∑ i, m.w i * v i * m.errorTerm x i y

theorem cancel (x : ι → ℝ) (y : ℝ) :
        (∑ i, m.w i * (((m.cloud x).predict y - x i)*tilt (x i) y)) = 0 := by
    have e : (∑ i, m.w i*tilt (x i) y)*(m.cloud x).predict y -
            ∑ i, m.w i*(x i*tilt (x i) y) = 0 := by
        rw [← m.weight,m.first,sub_self]
    rw [Finset.sum_mul,← Finset.sum_sub_distrib] at e
    refine Eq.trans (Finset.sum_congr rfl ?_) e
    intro i _
    ring

theorem direct_deriv (a v : ι → ℝ) (t y : ℝ) :
        HasDerivAt (fun u => m.direct (move a v u) y) (m.directRate (move a v t) v y) t := by
    let x := move a v
    let g (u : ℝ) := (m.cloud (x u)).predict y
    let D := m.rate (x t) v y
    let f (i : ι) (u : ℝ) := m.w i*((g u-x u i)^2 * tilt (x u i) y)
    have q (i : ι) : HasDerivAt (f i) (m.w i * v i * m.errorTerm (x t) i y +
            2*D*(m.w i*((g t-x t i)*tilt (x t i) y))) t := by
        have r := move_deriv a v t i
        have d : HasDerivAt g D t := m.predict_rate (move_deriv a v t) y
        apply ((((d.sub r).pow 2).mul ((tilt_derivative _ y).comp t r)).const_mul
            (m.w i)).congr_deriv
        norm_num [errorTerm,Pi.sub_apply,g,x]
        ring
    have d := HasDerivAt.fun_sum (u := Finset.univ) (fun i _ => q i)
    rw [Finset.sum_add_distrib,← Finset.mul_sum] at d
    unfold g at d
    rw [cancel,mul_zero,add_zero] at d
    simp_rw [direct,Cloud.charge_eq,m.eval]
    exact d

theorem errorTerm_int (x : ι → ℝ) (i : ι) : Integrable (m.errorTerm x i) noise := by
    have r := (m.moderate x).sub (moderate_const (x i))
    exact ((((moderate_id.sub (moderate_const _)).mul r.sq).sub
        ((moderate_const _).mul r)).mul (moderate_tilt _)).integrable 0 1

theorem errorTerm_integral (x : ι → ℝ) (i : ι) :
        (∫ y, m.errorTerm x i y ∂noise) = velocity (m.cloud x).predict (x i) := by
    let f (y : ℝ) := (y-x i)*((m.cloud x).predict y-x i)^2-2*((m.cloud x).predict y-x i)
    change smooth f (x i) = _
    rw [smooth_eq (by unfold f; fun_prop : Measurable f),velocity_integral (m.moderate x)]
    simp only [f,err,add_sub_cancel_left]

theorem direct_int (x : ι → ℝ) :
        Integrable (m.direct x) noise ∧ (∫ y, m.direct x y ∂noise) = (m.cloud x).D := by
    obtain ⟨l,r,h⟩ := m.contained x
    obtain ⟨i,e⟩ := h.charge_integral h.bounded_predict
    exact ⟨i,e.symm⟩

theorem directRate_integral (x v : ι → ℝ) :
        (∫ y, m.directRate x v y ∂noise) = m.gradient x v := by
    unfold directRate
    rw [integral_finset_sum _ (fun i _ => (m.errorTerm_int x i).const_mul _)]
    simp_rw [integral_const_mul,m.errorTerm_integral]
    rfl

def rateMajor (R y : ℝ) :=
    ((|y| + R)*(2*R)^2+2*(2*R))*Real.exp (R * |y|)

theorem errorTerm_bound {x v : ι → ℝ} {R : ℝ} (h : Box x v R) (i : ι) (y : ℝ) :
        |m.errorTerm x i y| ≤ rateMajor R y := by
    have := h.pos
    unfold errorTerm rateMajor
    dsimp only
    rw [abs_mul,abs_of_pos (tilt_pos _ _)]
    refine mul_le_mul ((abs_sub _ _).trans ?_) (tilt_le (h.action i) y)
        (tilt_pos _ _).le (by positivity)
    rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2),abs_pow]
    exact add_le_add (mul_le_mul ((abs_sub _ _).trans (add_le_add le_rfl (h.action i)))
        (pow_le_pow_left₀ (abs_nonneg _) (h.error m _ _) 2) (by positivity) (by positivity))
        (mul_le_mul_of_nonneg_left (h.error m _ _) (by norm_num))

theorem directRate_bound {x v : ι → ℝ} {R : ℝ} (h : Box x v R) (y : ℝ) :
        ‖m.directRate x v y‖ ≤ m.total * (R * rateMajor R y) := by
    rw [Real.norm_eq_abs,directRate,total,Finset.sum_mul]
    apply (Finset.abs_sum_le_sum_abs _ _).trans
    apply Finset.sum_le_sum
    intro i _
    rw [abs_mul,abs_mul,abs_of_pos (m.pos i),mul_assoc]
    exact mul_le_mul_of_nonneg_left (mul_le_mul (h.speed i) (m.errorTerm_bound h i y)
        (abs_nonneg _) h.pos.le) (m.pos _).le

theorem D_deriv (a v : ι → ℝ) (t : ℝ) :
        HasDerivAt (fun u => (m.cloud (move a v u)).D) (m.gradient (move a v t) v) t := by
    obtain ⟨R,hR⟩ := neighborhood a v t
    have k : Moderate (fun y => m.total * (R * rateMajor R y)) :=
        (moderate_const _).mul ((moderate_const _).mul
            ((((moderate_id.abs.add (moderate_const _)).mul (moderate_const _)).add
              (moderate_const _)).mul (moderate_abs_exp _)))
    have m' (x : ι → ℝ) : Continuous (m.directRate x v) := by
        unfold directRate errorTerm tilt
        fun_prop
    have d := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := noise) (x₀ := t)
        (F := fun u => m.direct (move a v u)) (F' := fun u => m.directRate (move a v u) v)
        (ε := 1) one_pos (.of_forall fun u => (m.direct_int _).1.aestronglyMeasurable)
        (m.direct_int _).1 (m' _).aestronglyMeasurable
        (.of_forall fun y u hu => m.directRate_bound (hR u hu) y)
        (k.integrable 0 1) (.of_forall fun y u _ => m.direct_deriv _ _ u y)).2
    simp_rw [(m.direct_int _).2,m.directRate_integral] at d
    exact d

end Weights

end

end Witsenhausen.Anchor
