import AnchorSameKernel

/-! Hyperbolic-secant comparison for the opposite-population kernel.
The derivative of the tilted first moment gives the sign on both sides of
the test location without solving a differential equation for the posterior. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

open Real

def mark (A : Cloud) (T s y : ℝ) :=
    A.predict y * cosh (s*(y-T)) - s * sinh (s*(y-T))

def compareWeight (A : Cloud) (T s y : ℝ) := A.invW y * cosh (s*(y-T))

def shoulder (T L H y : ℝ) :=
    if y ≤ T then cosh (H*(y-T)) else cosh (L*(y-T))

def sideRatio (A : Cloud) (T L H y : ℝ) := A.invW y * shoulder T L H y

def envelope (T L H c d y : ℝ) := (c - d*y^2) / shoulder T L H y

theorem shoulder_pos (T L H y : ℝ) : 0 < shoulder T L H y := by
    unfold shoulder
    split <;> exact cosh_pos _

variable (A : Cloud) (T s y : ℝ)

theorem mark_deriv :
        HasDerivAt (fun x => A.weight x * A.mark T s x)
            (A.weight y * (A.second y-s^2) * cosh (s*(y-T))) y := by
    have d := ((hasDerivAt_id' y).sub_const T).const_mul s
    apply ((A.weight_deriv y).mul
        (((A.predict_deriv y).mul d.cosh).sub (d.sinh.const_mul s))).congr_deriv
    dsimp only [Pi.mul_apply,Pi.sub_apply,spread]
    ring

theorem compareWeight_deriv :
        HasDerivAt (A.compareWeight T s) (-(A.invW y * A.mark T s y)) y := by
    have d := ((hasDerivAt_id' y).sub_const T).const_mul s
    apply ((A.invW_deriv y).mul d.cosh).congr_deriv
    dsimp only [mark]
    ring

variable {A T y} {L H c d : ℝ}

theorem mark_nonneg (p : 0 ≤ A.predict T) (s y : ℝ)
        (q : (y ≤ T ∧ ∀ x, A.second x ≤ s^2) ∨ (T ≤ y ∧ ∀ x, s^2 ≤ A.second x)) :
        0 ≤ A.mark T s y := by
    let f (x : ℝ) := A.weight x * A.mark T s x
    have h : Continuous f := continuous_iff_continuousAt.mpr fun x =>
        (A.mark_deriv T s x).continuousAt
    have j : Differentiable ℝ f := fun x => (A.mark_deriv T s x).differentiableAt
    have k : 0 ≤ f T := by
        simp only [f,mark,sub_self,mul_zero,cosh_zero,sinh_zero,mul_one,sub_zero]
        exact mul_nonneg (A.weight_pos _).le p
    apply nonneg_of_mul_nonneg_right _ (A.weight_pos y)
    apply k.trans
    rcases q with ⟨a,b⟩|⟨a,b⟩
    · apply antitoneOn_of_deriv_nonpos (convex_univ (𝕜 := ℝ)) h.continuousOn
          j.differentiableOn _ (mem_univ y) (mem_univ T) a
      intro x _
      rw [(A.mark_deriv T s x).deriv]
      exact mul_nonpos_of_nonpos_of_nonneg
          (mul_nonpos_of_nonneg_of_nonpos (A.weight_pos x).le (sub_nonpos.mpr (b x)))
          (cosh_pos _).le
    apply monotoneOn_of_deriv_nonneg (convex_univ (𝕜 := ℝ)) h.continuousOn
        j.differentiableOn _ (mem_univ T) (mem_univ y) a
    intro x _
    rw [(A.mark_deriv T s x).deriv]
    exact mul_nonneg
        (mul_nonneg (A.weight_pos x).le (sub_nonneg.mpr (b x))) (cosh_pos _).le

theorem compareWeight_anti (S : Set ℝ) (e : Convex ℝ S) (p : 0 ≤ A.predict T)
        (q : ∀ y ∈ S, (y ≤ T ∧ ∀ x, A.second x ≤ s^2) ∨
            (T ≤ y ∧ ∀ x, s^2 ≤ A.second x)) :
        AntitoneOn (A.compareWeight T s) S := by
    apply antitoneOn_of_deriv_nonpos e
        (fun x _ => (A.compareWeight_deriv T s x).continuousAt.continuousWithinAt)
        (fun x _ => (A.compareWeight_deriv T s x).differentiableAt.differentiableWithinAt)
    intro x hx
    rw [(A.compareWeight_deriv T s x).deriv]
    exact neg_nonpos.mpr (mul_nonneg (A.invW_pos x).le
        (mark_nonneg p s x (q x (interior_subset hx))))

theorem ratio_anti (p : 0 ≤ A.predict T) (h : ∀ y, A.second y ∈ Icc (L^2) (H^2)) :
        Antitone (A.sideRatio T L H) := by
    have i := compareWeight_anti H (Iic T) (convex_Iic _) p
        (fun _ b => .inl ⟨b,fun x => (h x).2⟩)
    have j := compareWeight_anti L (Ici T) (convex_Ici _) p
        (fun _ b => .inr ⟨b,fun x => (h x).1⟩)
    have k : A.compareWeight T H T = A.compareWeight T L T := by simp [compareWeight]
    intro x y xy
    unfold sideRatio shoulder
    by_cases a : y ≤ T
    · rw [if_pos a,if_pos (xy.trans a)]
      exact i (xy.trans a) a xy
    rw [if_neg a]
    have b := le_of_not_ge a
    by_cases c : x ≤ T
    · rw [if_pos c]
      exact (j (le_refl T) b b).trans (k.ge.trans (i c (le_refl T) c))
    rw [if_neg c]
    exact j (le_of_not_ge c) b xy

theorem side_nonneg (p : 0 ≤ A.predict T) (h : ∀ y, A.second y ∈ Icc (L^2) (H^2))
        {b : ℝ} (i : Integrable (fun y => moment b y (A.second y)*A.invW y) noise)
        (u : 0 < c) (v : 0 < d)
        (e : ∀ y U, U ∈ Icc (L^2) (H^2) → c-d*y^2 ≤ moment b y U)
        (k : 0 < ∫ y in Ici (0:ℝ), envelope T L H c d y ∂noise) :
        0 ≤ ∫ y in Ici (0:ℝ), moment b y (A.second y)*A.invW y ∂noise := by
    let z := Real.sqrt (c/d)
    have q : z^2 = c/d := Real.sq_sqrt (by positivity)
    have m : IntegrableOn (envelope T L H c d) (Ici 0) noise := by
        by_contra bad
        exact k.ne' (integral_undef bad)
    have g : 0 < A.sideRatio T L H z := mul_pos (A.invW_pos _) (shoulder_pos _ _ _ _)
    apply (mul_pos g k).le.trans
    rw [← integral_const_mul]
    apply integral_mono_ae (m.const_mul _) i.restrict
    filter_upwards [ae_restrict_mem measurableSet_Ici] with y hy
    have w : 0 ≤ y := hy
    have j : 0 ≤ z := Real.sqrt_nonneg _
    have eq : A.sideRatio T L H y * envelope T L H c d y =
            (c-d*y^2)*A.invW y := by
        unfold sideRatio envelope
        have := (shoulder_pos T L H y).ne'
        field_simp
    apply le_trans _ (mul_le_mul_of_nonneg_right (e y _ (h y)) (A.invW_pos y).le)
    rw [← eq]
    rcases le_total y z with t|t
    · have o : d*y^2 ≤ c := by
          rw [mul_comm,← le_div_iff₀ v,← q]
          exact pow_le_pow_left₀ w t 2
      exact mul_le_mul_of_nonneg_right (ratio_anti p h t)
          (div_nonneg (sub_nonneg.mpr o) (shoulder_pos _ _ _ _).le)
    have o : c ≤ d*y^2 := by
        rw [mul_comm,← div_le_iff₀ v,← q]
        exact pow_le_pow_left₀ j t 2
    exact mul_le_mul_of_nonpos_right (ratio_anti p h t)
        (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr o) (shoulder_pos _ _ _ _).le)

end Cloud

end

end Witsenhausen.Anchor
