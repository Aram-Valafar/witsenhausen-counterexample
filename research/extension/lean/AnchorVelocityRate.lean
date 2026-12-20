import AnchorDomination

/-! Variation of an atom's risk derivative. In the moving frame only the
pairwise differences of the atom velocities appear. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Weights

variable {ι : Type} [Fintype ι] [Nonempty ι] (m : Weights ι)

def field (x : ι → ℝ) (i : ι) (z : ℝ) :=
    let h := err (m.cloud x).predict (x i) z
    z*h^2-2*h

def fieldRate (x v : ι → ℝ) (i : ι) (z : ℝ) :=
    let h := err (m.cloud x).predict (x i) z
    let k := m.rate x (fun j => v j-v i) (x i+z)
    2*(z*h-1)*k

def row (x v : ι → ℝ) (i : ι) :=
    ∑ j, 2*m.w j*(v i-v j)*(m.cloud x).kernel (x i) (x j)

theorem field_deriv (a v : ι → ℝ) (i : ι) (t z : ℝ) :
        HasDerivAt (fun u => m.field (move a v u) i z)
            (m.fieldRate (move a v t) v i z) t := by
    have d := m.moving_error a v t z i
    apply (((d.pow 2).const_mul z).sub (d.const_mul 2)).congr_deriv
    norm_num [fieldRate]
    ring

theorem field_int (x : ι → ℝ) (i : ι) : Integrable (m.field x i) noise := by
    have h := (m.moderate x).err (x i)
    exact ((moderate_id.mul h.sq).sub ((moderate_const _).mul h)).integrable 0 1

theorem fieldRate_eq (x v : ι → ℝ) (i : ι) :
        (∫ z, m.fieldRate x v i z ∂noise) = m.row x v i := by
    let A := m.cloud x
    let f (y : ℝ) := ∑ j, 2*m.w j*(v i-v j)*A.product (x i) (x j) y
    let g (y : ℝ) := f y / tilt (x i) y
    have e : m.fieldRate x v i = fun z => g (x i+z) := by
        ext z
        have t : 0 < tilt (x i) (x i+z) := tilt_pos _ _
        rw [fieldRate]
        dsimp only [g]
        rw [eq_div_iff t.ne']
        unfold f rate
        rw [Finset.sum_mul,Finset.mul_sum,Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro j _
        unfold A Cloud.product
        unfold Cloud.score
        unfold err
        ring
    have mf : Measurable f := by unfold f; fun_prop
    have mg : Measurable g := mf.div (tilt_measurable _)
    rw [e,← smooth_eq mg,smooth]
    simp_rw [show ∀ y, g y * tilt (x i) y = f y from fun y => div_mul_cancel₀ _
        (tilt_pos _ _).ne']
    obtain ⟨l,r,h⟩ := m.contained x
    unfold f
    rw [integral_finset_sum]
    · simp_rw [integral_const_mul]
      rfl
    · exact fun j _ => ((h.product_mod (x i) (x j)).integrable 0 1).const_mul _

theorem fieldRate_cont (x v : ι → ℝ) (i : ι) : Continuous (m.fieldRate x v i) := by
    unfold fieldRate rate err Cloud.score tilt
    fun_prop

theorem fieldRate_bound {x v : ι → ℝ} {R : ℝ} (k : Box x v R) (i : ι) (z : ℝ) :
        ‖m.fieldRate x v i z‖ ≤ 2*(|z| *(2*R)+1)*speedCap R z := by
    have := k.pos
    unfold fieldRate
    dsimp only
    rw [Real.norm_eq_abs,abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
    refine mul_le_mul (mul_le_mul_of_nonneg_left ?_ (by norm_num)) (k.rate_cap m z i)
        (abs_nonneg _) (by positivity)
    apply (abs_sub _ _).trans
    rw [abs_mul,abs_one]
    exact add_le_add (mul_le_mul_of_nonneg_left (k.error m _ i) (abs_nonneg _)) le_rfl

theorem velocity_rate (a v : ι → ℝ) (i : ι) (t : ℝ) :
        HasDerivAt (fun u => velocity (m.cloud (move a v u)).predict (move a v u i))
            (m.row (move a v t) v i) t := by
    obtain ⟨R,hR⟩ := neighborhood a v t
    have k := ((moderate_const 2).mul ((moderate_id.abs.mul (moderate_const (2*R))).add
        (moderate_const 1))).mul (speed_mod R)
    have d := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := noise) (x₀ := t)
        (F := fun u => m.field (move a v u) i)
        (F' := fun u => m.fieldRate (move a v u) v i) (ε := 1) one_pos
        (.of_forall fun u => (m.field_int _ _).aestronglyMeasurable) (m.field_int _ _)
        (m.fieldRate_cont _ _ _).aestronglyMeasurable
        (.of_forall fun z u hu => m.fieldRate_bound (hR u hu) i z)
        (k.integrable 0 1) (.of_forall fun z u _ => m.field_deriv _ _ _ u z)).2
    simp_rw [m.fieldRate_eq] at d
    simp_rw [velocity_integral (m.moderate _)]
    exact d

end Weights

end

end Witsenhausen.Anchor
