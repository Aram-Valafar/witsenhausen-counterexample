import AnchorTriplePanel

/-! Stability of both tilted moments in first absolute mean. The factors
multiplying the displacement bound come from derivatives on the common
signal window, before taking the ratio defining the posterior. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Triple

open Cal

def likelihood (z w : ℝ) := Real.exp (z*w-w^2/2)

def moment (f : ℝ → ℝ) (z : ℝ) := avg (fun r => likelihood z (f r))
def tilted (f : ℝ → ℝ) (z : ℝ) := avg (fun r => f r * likelihood z (f r))

def mod₀ (z : ℝ) := Real.exp (0.13*|z|) * (|z|+0.13)
def mod₁ (z : ℝ) := Real.exp (0.13*|z|) * (1+0.13*(|z|+0.13))

@[fun_prop] theorem likelihood_cont (z : ℝ) : Continuous (likelihood z) := by
    unfold likelihood
    fun_prop

theorem likelihood_derivative (z w : ℝ) :
        HasDerivAt (likelihood z) (likelihood z w*(z-w)) w := by
    have a := hasDerivAt_id' w
    apply ((a.const_mul z).sub ((a.pow 2).div_const 2)).exp.congr_deriv
    simp only [likelihood,Pi.sub_apply,Pi.pow_apply]
    ring

theorem likelihood_upper {w : ℝ} (z : ℝ) (h : |w| ≤ 0.13) :
        |likelihood z w| ≤ Real.exp (0.13*|z|) := by
    unfold likelihood
    rw [abs_of_pos (Real.exp_pos _)]
    apply Real.exp_monotone
    have t := le_abs_self (z*w)
    rw [abs_mul] at t
    linarith only [mul_le_mul_of_nonneg_left h (abs_nonneg z),t,sq_nonneg w]

theorem derivative_mod {f d : ℝ → ℝ} {k a b : ℝ}
        (p : ∀ x, HasDerivAt f (d x) x) (q : ∀ x, |x| ≤ 0.13 → |d x| ≤ k)
        (u : |a| ≤ 0.13) (v : |b| ≤ 0.13) : |f a-f b| ≤ k*|a-b| := by
    rcases eq_or_ne a b with h|h
    · simp [h]
    obtain ⟨x,e,y⟩ := Cal.between p h
    have w := q x (abs_le.mpr (uIcc_subset_Icc (abs_le.mp v) (abs_le.mp u) e))
    rw [slope_def_field,eq_div_iff (sub_ne_zero.mpr h)] at y
    rw [← y,abs_mul]
    exact mul_le_mul_of_nonneg_right w (abs_nonneg _)

theorem stability {f g : ℝ → ℝ} {k b : ℝ} (u : Small f) (v : Small g)
        (a : ∀ t ∈ Ioo (0:ℝ) 1, |f t| ≤ 0.13 ∧ |g t| ≤ 0.13)
        (e : avg (fun t => |f t-g t|) ≤ b) (p : 0 ≤ k)
        {F d : ℝ → ℝ} (j : ∀ x, HasDerivAt F (d x) x)
        (l : ∀ x, |x| ≤ 0.13 → |d x| ≤ k) :
        |avg (fun t => F (f t))-avg (fun t => F (g t))| ≤ k*b := by
    have m : Continuous F := continuous_iff_continuousAt.mpr fun x => (j x).continuousAt
    have i := u.comp m
    have r := v.comp m
    rw [← avg_sub i r]
    refine abs_integral_le_integral_abs.trans (le_trans ?_ (mul_le_mul_of_nonneg_left e p))
    rw [← avg_scale]
    exact integral_mono_ae (i.sub r).abs.int (((u.sub v).abs.int).const_mul k)
        (Shape.uniform_ae.mono fun t ht => derivative_mod j l (a t ht).1 (a t ht).2)

theorem compare {f g : ℝ → ℝ} {b : ℝ} (u : Small f) (v : Small g)
        (a : ∀ t ∈ Ioo (0:ℝ) 1, |f t| ≤ 0.13 ∧ |g t| ≤ 0.13)
        (e : avg (fun t => |f t-g t|) ≤ b) (z : ℝ) :
        |moment f z - moment g z| ≤ mod₀ z*b ∧
        |tilted f z - tilted g z| ≤ mod₁ z*b := by
    have t (w : ℝ) (q : |w| ≤ 0.13) : |z-w| ≤ |z|+0.13 :=
        (abs_sub _ _).trans (add_le_add le_rfl q)
    have m (w : ℝ) : HasDerivAt (fun x => x*likelihood z x)
            (likelihood z w*(1+w*(z-w))) w := by
        apply ((hasDerivAt_id' w).mul (likelihood_derivative z w)).congr_deriv
        ring
    constructor
    · refine stability u v a e (by unfold mod₀; positivity) (likelihood_derivative z) ?_
      intro w q
      rw [abs_mul]
      exact mul_le_mul (likelihood_upper z q) (t w q) (abs_nonneg _) (Real.exp_pos _).le
    refine stability u v a e (by unfold mod₁; positivity) m ?_
    intro w q
    rw [abs_mul]
    refine mul_le_mul (likelihood_upper z q) ?_ (abs_nonneg _) (Real.exp_pos _).le
    refine le_trans (abs_add_le _ _) ?_
    rw [abs_one,abs_mul]
    exact add_le_add le_rfl (mul_le_mul q (t w q) (abs_nonneg _) (by norm_num))

def shift (f : ℝ → ℝ) (c t : ℝ) := f t-c

theorem factor (y a x : ℝ) :
        phi (y-x) = phi (y-a)*likelihood (y-a) (x-a) := by
    rw [phi_exp (y-x),phi_exp (y-a),likelihood,mul_assoc,← Real.exp_add]
    congr 2
    ring

theorem response {f : ℝ → ℝ} {l r m : ℝ} (v : Arc f l r) (p : 0 < m) (y a : ℝ) :
        let P := v.law p
        let g := shift f a
        let z := y-a
        0 < moment g z ∧ P.den y = m*phi z*moment g z ∧
            P.predict y = a+tilted g z/moment g z := by
    let P := v.law p
    let z := y-a
    let g := shift f a
    have e : P.den y = m*phi z*moment g z := by
        rw [Cloud.den,v.eval p (g := fun x => phi (y-x)) (by fun_prop)]
        simp_rw [show ∀ t, phi (y-f t) = phi z*likelihood z (g t) from
            fun t => factor y a (f t)]
        rw [avg_scale,← mul_assoc]
        rfl
    have q := P.den_pos y
    rw [e] at q
    have b : 0 < moment g z := pos_of_mul_pos_right q (mul_pos p (phi_pos _)).le
    have n : P.num y = m*phi z*(a*moment g z + tilted g z) := by
        rw [Cloud.num,v.eval p (g := fun x => x*phi (y-x)) (by fun_prop)]
        have t (r : ℝ) : f r * phi (y-f r) = phi z *
                (a*likelihood z (g r) + g r*likelihood z (g r)) := by
            rw [factor y a]
            unfold g z shift
            ring
        simp_rw [t]
        have i : Small g := v.small.sub (small_const _)
        have j := i.comp (likelihood_cont z)
        rw [avg_scale,avg_add ((small_const a).mul j) (i.mul j),avg_scale,← mul_assoc]
        rfl
    refine ⟨b,e,?_⟩
    change P.num y/P.den y = a+tilted g z/moment g z
    rw [e,n,mul_div_mul_left _ _ (mul_pos p (phi_pos z)).ne',add_div,
        mul_div_cancel_right₀ _ b.ne']

end Triple

end

end Witsenhausen.Anchor
