import AnchorDensity

/-! Growth of posterior mean and variance for a finite source of arbitrary
support. The comparison keeps a bounded portion of positive mass. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {f g : ℝ → ℝ}

theorem Moderate.majorant (u : Moderate g) (m : Measurable f) (h : ∀ x, |f x| ≤ g x) :
        Moderate f := by
    obtain ⟨c,d,p,k⟩ := u.bound
    exact ⟨m,c,d,p,fun x => (h x).trans ((le_abs_self _).trans (k x))⟩

theorem Moderate.pow (h : Moderate f) (n : ℕ) : Moderate (fun x => f x^n) := by
    induction n with
    | zero => simpa using moderate_const 1
    | succ n u => simpa only [pow_succ] using u.mul h

theorem Moderate.reverse (h : Moderate f) (u : ℝ) : Moderate (fun x => f (u-x)) := by
    obtain ⟨c,d,p,k⟩ := (h.translate u).bound
    refine ⟨h.measurable.comp (by fun_prop : Measurable (fun x : ℝ => u-x)),c,d,p,fun x => ?_⟩
    simpa only [abs_neg,sub_eq_add_neg] using k (-x)

theorem phi_quadratic (x y : ℝ) : x^2 * phi x ≤ y^2 * phi x + 2*phi y := by
    have v : 2 * phi x * ((x^2-y^2)/2 + 1) ≤ 2*phi y := by
        have h := mul_le_mul_of_nonneg_left (Real.add_one_le_exp ((x^2-y^2)/2))
            (show 0 ≤ 2 * phi x by exact mul_nonneg (by norm_num) (phi_pos _).le)
        refine h.trans_eq ?_
        rw [phi_exp x,phi_exp y,mul_assoc,mul_assoc,← Real.exp_add]
        ring_nf
    linarith only [v,phi_pos x]

namespace Cloud

variable (A : Cloud)

theorem compact_piece : ∃ r : ℝ, 0 < A.μ.real (Icc (-r) r) := by
    by_contra! h
    have u (n : ℕ) : ∀ᵐ x ∂A.μ, x ∉ Icc (-(n:ℝ)) n := by
        have e := le_antisymm (h n) measureReal_nonneg
        rw [ae_iff]
        simpa only [not_not, setOf_mem_eq] using
            (ENNReal.toReal_eq_zero_iff _ |>.mp e).resolve_right (measure_ne_top _ _)
    haveI : NeZero A.μ := ⟨fun e => by simpa [e] using A.live⟩
    obtain ⟨x,k⟩ := (ae_all_iff.mpr u).exists
    obtain ⟨n,t⟩ := exists_nat_gt |x|
    exact k n (abs_le.mp t.le)

theorem mass_lower {r : ℝ} (y : ℝ) :
        A.μ.real (Icc (-r) r) * phi (|y|+r) ≤ A.den y := by
    rw [← smul_eq_mul,← setIntegral_const]
    refine (setIntegral_mono_on (integrable_const _).integrableOn (A.den_int y).integrableOn
        measurableSet_Icc ?_).trans (setIntegral_le_integral (A.den_int y)
            (.of_forall fun _ => (phi_pos _).le))
    intro x hx
    apply phi_mono
    exact (abs_sub y x).trans
        ((add_le_add_left (abs_le.mpr hx) _).trans (le_abs_self _))

theorem tails {r : ℝ} (p : 0 < A.μ.real (Icc (-r) r)) (y : ℝ) :
        A.spread y + (A.predict y-y)^2 ≤ (|y|+r)^2 + A.mass*2/A.μ.real (Icc (-r) r) := by
    let v := |y|+r
    have i := A.raw_int (moderate_id.sub (moderate_const y)).sq y
    have t := (A.den_int y).const_mul (v^2)
    have c := integrable_const (μ := A.μ) (2*phi v)
    have h := integral_mono i (t.add c) (fun x => by
        dsimp only [Pi.add_apply]
        rw [sub_sq_comm x y]
        exact phi_quadratic _ _)
    simp only [Pi.add_apply] at h
    rw [integral_add t c,integral_const_mul,A.integral_const_mass] at h
    apply le_of_mul_le_mul_left _ (A.den_pos y)
    rw [← A.raw_square,mul_add,mul_comm (A.den y)]
    refine h.trans (add_le_add le_rfl ?_)
    rw [← mul_div_assoc,le_div_iff₀ p]
    have z := mul_le_mul_of_nonneg_left (A.mass_lower (r := r) y) (mul_nonneg
        A.mass_pos.le (by norm_num : (0:ℝ) ≤ 2))
    unfold v
    linarith only [z]

theorem tame : Moderate A.predict ∧ Moderate A.spread := by
    obtain ⟨r,p⟩ := A.compact_piece
    have m := ((moderate_id.abs.add (moderate_const r)).sq.add
        (moderate_const (A.mass*2/A.μ.real (Icc (-r) r))))
    constructor
    · apply ((m.add (moderate_const 1)).add moderate_id.abs).majorant
          A.predict_continuous.measurable
      intro y
      have h : |A.predict y-y| ≤ (A.predict y-y)^2+1 := by
          linarith only [sq_nonneg (|A.predict y-y|-1),sq_abs (A.predict y-y),
              sq_nonneg (A.predict y-y)]
      linarith only [h,A.tails p y,A.spread_nn y,abs_sub_abs_le_abs_sub (A.predict y) y]
    · apply m.majorant A.spread_continuous.measurable
      intro y
      rw [abs_of_nonneg (A.spread_nn y)]
      exact (le_add_of_nonneg_right (sq_nonneg _)).trans (A.tails p y)

end Cloud

attribute [fun_prop] Moderate
attribute [fun_prop] moderate_id moderate_const Moderate.mul Moderate.add Moderate.sub
    Moderate.pow Moderate.abs Moderate.neg

@[fun_prop] theorem Moderate.div_const (u : Moderate f) (c : ℝ) :
        Moderate (fun x => f x / c) := by
    simpa only [div_eq_mul_inv] using u.mul (moderate_const c⁻¹)

/-- On bounded parameter sets a single exponentially bounded integrand
dominates the family. The integrating variable has the standard noise law. -/
structure Controlled (F : ℝ → ℝ → ℝ) : Prop where
    fixed : ∀ u, Measurable (F u)
    bound : ∀ r : ℝ, 0 ≤ r → ∃ f : ℝ → ℝ, Moderate f ∧
        ∀ u, |u| ≤ r → ∀ y, |F u y| ≤ f y

namespace Controlled

variable {F G : ℝ → ℝ → ℝ}

theorem const (a : ℝ) : Controlled (fun _ _ => a) :=
    ⟨fun _ => measurable_const,fun _ _ => ⟨_,moderate_const |a|,fun _ _ _ => le_rfl⟩⟩

theorem input : Controlled (fun u _ => u) :=
    ⟨fun _ => measurable_const,fun r _ => ⟨_,moderate_const r,fun _ h _ => h⟩⟩

theorem fixed_of (h : Moderate f) : Controlled (fun _ => f) :=
    ⟨fun _ => h.measurable,fun _ _ => ⟨_,h.abs,fun _ _ _ => le_rfl⟩⟩

theorem sub (h : Controlled F) (k : Controlled G) :
        Controlled (fun u y => F u y - G u y) := by
    refine ⟨fun u => (h.fixed u).sub (k.fixed u),fun r p => ?_⟩
    obtain ⟨_,a,t⟩ := h.bound r p
    obtain ⟨_,b,v⟩ := k.bound r p
    exact ⟨_,a.add b,fun u e y => (abs_sub _ _).trans (add_le_add (t u e y) (v u e y))⟩

theorem add (h : Controlled F) (k : Controlled G) :
        Controlled (fun u y => F u y + G u y) := by
    simpa using h.sub ((const 0).sub k)

theorem mul (h : Controlled F) (k : Controlled G) :
        Controlled (fun u y => F u y * G u y) := by
    refine ⟨fun u => (h.fixed u).mul (k.fixed u),fun r p => ?_⟩
    obtain ⟨_,a,t⟩ := h.bound r p
    obtain ⟨_,b,v⟩ := k.bound r p
    exact ⟨_,a.mul b,fun u e y => by
        rw [abs_mul]
        exact mul_le_mul (t u e y) (v u e y) (abs_nonneg _) ((abs_nonneg _).trans (t u e y))⟩

theorem sq (h : Controlled F) : Controlled (fun u y => F u y^2) := by
    simpa only [pow_two] using h.mul h

theorem gaussian : Controlled tilt := by
    refine ⟨tilt_measurable,fun r _ => ⟨_,moderate_abs_exp r,fun u e y => ?_⟩⟩
    rw [abs_of_pos (show 0 < tilt u y from Real.exp_pos _)]
    exact tilt_le e _

theorem share (P : Past) : Controlled P.share := by
    refine ⟨fun u => ?_,fun _ _ => ⟨_,moderate_const 1,fun u _ y => ?_⟩⟩
    · unfold Past.share Past.combined
      fun_prop
    · rw [abs_of_pos (P.share_bounds _ _).1]
      exact (P.share_bounds _ _).2.le

theorem integrable (h : Controlled F) (u : ℝ) : Integrable (F u) noise := by
    obtain ⟨f,m,q⟩ := h.bound _ (abs_nonneg u)
    exact (m.majorant (h.fixed u) (q u le_rfl)).integrable 0 1

theorem differentiate (h : Controlled F) (k : Controlled G)
        (e : ∀ u y, HasDerivAt (fun v => F v y) (G u y) u) (u : ℝ) :
        HasDerivAt (fun v => ∫ y, F v y ∂noise) (∫ y, G u y ∂noise) u := by
    obtain ⟨f,m,q⟩ := k.bound (|u|+1) (by positivity)
    have b (y v : ℝ) (j : v ∈ Metric.ball u 1) : ‖G v y‖ ≤ f y := by
        rw [Real.norm_eq_abs]
        rw [Metric.mem_ball,Real.dist_eq] at j
        exact q v (by linarith only [abs_sub_abs_le_abs_sub v u,j]) y
    exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := noise) (x₀ := u)
        (F := F) (F' := G) (ε := 1) one_pos
        (.of_forall fun x => (h.fixed x).aestronglyMeasurable) (h.integrable u)
        (k.fixed u).aestronglyMeasurable (.of_forall b) (m.integrable 0 1)
        (.of_forall fun y v _ => e v y)).2

end Controlled

end

end Witsenhausen.Anchor
