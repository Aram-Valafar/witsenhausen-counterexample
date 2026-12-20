import LinkA.GaussianNorms
import LinkA.Eligibility
import Mathlib.MeasureTheory.Function.L2Space
open MeasureTheory ProbabilityTheory Real
namespace Witsenhausen

private noncomputable abbrev N := gaussianReal 0 1

private theorem tilted_int {b : ℝ → ℝ} (hm : Measurable b) {B : ℝ} (hb : ∀ z, |b z| ≤ B)
    (n : ℕ) (t : ℝ) : Integrable (fun z ↦ b z*(z^n*likelihood t z)) N := by
  have eq z : b z*(z^n*likelihood t z) = exp (-t^2/2)*(b z*(z^n*exp (t*z))) := by
    rw [likelihood,sub_eq_add_neg,Real.exp_add,show -t^2/2 = -(t^2/2) by ring]
    ring
  simp_rw [eq]
  exact (moment_int hm hb n t).const_mul _

private theorem tilted_zero {b : ℝ → ℝ} (hm : Measurable b) {B : ℝ} (hb : ∀ z, |b z| ≤ B)
    (t : ℝ) : Integrable (fun z ↦ likelihood t z*b z) N := by
  simpa [mul_comm] using tilted_int hm hb 0 t

private theorem tilt_moment (b : ℝ → ℝ) (n : ℕ) (t : ℝ) :
    (∫ z, b z*(z^n*likelihood t z) ∂N) = exp (-t^2/2)*moment b n t := by
  unfold moment
  rw [←integral_const_mul]
  congr 1
  funext z
  rw [likelihood,sub_eq_add_neg,Real.exp_add,show -t^2/2 = -(t^2/2) by ring]
  ring

noncomputable def receiverMean (g : ℝ → ℝ) (c : ℝ) := ∫ z, g (c+z) ∂N

private theorem mean_diff {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ} (bg : ∀ y, |g y| ≤ B)
    (c t : ℝ) :
    receiverMean g (c+t)-receiverMean g c = ∫ z, (likelihood t z-1)*(g (c+z)-c) ∂N := by
  let e := fun z ↦ g (c+z)-c
  have me : Measurable e := (hg.comp (measurable_const.add measurable_id)).sub_const c
  have be z : |e z| ≤ B+|c| := (abs_sub _ _).trans (add_le_add_right (bg _) _)
  have ie : Integrable e N := by simpa using moment_int me be 0 0
  have fwd := shifted_expectation t me
  have ie' : Integrable (fun z ↦ g ((c+t)+z)-c) N := by
    have m : Measurable (fun z ↦ g ((c+t)+z)-c) := (hg.comp (measurable_const.add measurable_id)).sub_const c
    simpa using moment_int m (fun z ↦ (abs_sub _ _).trans (add_le_add_right (bg _) _)) 0 0
  have f (a) : Integrable (fun z ↦ g (a+z)) N := by
    have m : Measurable (fun z ↦ g (a+z)) := hg.comp (measurable_const.add measurable_id)
    simpa using moment_int m (fun z ↦ bg (a+z)) 0 0
  have eq (z : ℝ) : (likelihood t z-1)*(g (c+z)-c) = likelihood t z*e z-e z := by dsimp [e]; ring
  simp_rw [eq]
  rw [integral_sub (tilted_zero me be t) ie,←fwd]
  dsimp only [e]
  simp_rw [show ∀ z : ℝ, c+(z+t) = c+t+z by intro z; ring]
  rw [integral_sub (f _) (integrable_const c),integral_sub (f _) (integrable_const c)]
  unfold receiverMean
  ring

/-- The common first-order term vanishes exactly at a stationary center.
The remaining linear tilt is the change in the receiver mean. -/
theorem stationary_shift_lower {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ} (bg : ∀ y, |g y| ≤ B)
    (c t : ℝ) (stationary : deriv (risk g) c = 0) :
    risk g c+(1-risk g c/2)*t^2 ≤ risk g (c+t)+2*t*(receiverMean g (c+t)-receiverMean g c) := by
  let e := fun z ↦ g (c+z)-c
  let e₂ := fun z ↦ (e z)^2
  have me : Measurable e := (hg.comp (measurable_const.add measurable_id)).sub_const c
  have be z : |e z| ≤ B+|c| := (abs_sub _ _).trans (add_le_add_right (bg _) _)
  have be₂ z : |e₂ z| ≤ (B+|c|)^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp (be z)).1 (abs_le.mp (be z)).2
  have i₀ : Integrable e₂ N := by simpa using moment_int (me.pow_const 2) be₂ 0 0
  have i₁ : Integrable (fun z ↦ z*e₂ z) N := by simpa [mul_comm] using moment_int (me.pow_const 2) be₂ 1 0
  have ie : Integrable e N := by simpa using moment_int me be 0 0
  have point z : (1-t^2/2)*e₂ z+t*(z*e₂ z) ≤ likelihood t z*e₂ z := by
    have h := Real.add_one_le_exp (t*z-t^2/2)
    unfold likelihood
    dsimp only [e₂]
    linarith only [mul_le_mul_of_nonneg_right h (sq_nonneg (e z))]
  have I := integral_mono ((i₀.const_mul (1-t^2/2)).add (i₁.const_mul t))
    (tilted_zero (me.pow_const 2) be₂ t) point
  change (∫ z, (1-t^2/2)*e₂ z+t*(z*e₂ z) ∂N) ≤ ∫ z, likelihood t z*e₂ z ∂N at I
  rw [integral_add (i₀.const_mul _) (i₁.const_mul _),integral_const_mul,integral_const_mul] at I
  have tilted (b : ℝ → ℝ) : (∫ z, likelihood t z*b z ∂N) = exp (-t^2/2)*moment b 0 t := by
    simpa [mul_comm] using tilt_moment b 0 t
  rw [tilted] at I
  have d := (risk_derivatives hg c _ be).1
  rw [stationary] at d
  change 0 = moment e₂ 1 0-2*moment e 0 0 at d
  simp only [moment,zero_mul,Real.exp_zero,mul_one,pow_one,pow_zero] at d
  have mean := mean_diff hg bg c t
  have formula z : (likelihood t z-1)*(g (c+z)-c) = likelihood t z*e z-e z := by dsimp [e]; ring
  simp_rw [formula] at mean
  rw [integral_sub (tilted_zero me be _) ie,tilted] at mean
  have shift : risk g (c+t) = exp (-t^2/2)*(moment e₂ 0 t-2*t*moment e 0 t)+t^2 :=
    risk_shift hg c t _ be
  rw [shift,mean,show risk g c = ∫ z, e₂ z ∂N from rfl]
  have symm : (∫ z, z*e₂ z ∂N) = ∫ z, e₂ z*z ∂N := by simp_rw [mul_comm _ (e₂ _)]
  rw [symm] at I
  dsimp only [N] at I ⊢
  linarith only [I,congrArg (fun x : ℝ ↦ t*x) d]


/-- Cauchy--Schwarz in the exact real-integral convention used by both tilt
prices. Integrability of both squares is explicit. -/
theorem moment_cauchy {f g : ℝ → ℝ} (mf : Measurable f) (mg : Measurable g)
    (f₂ : Integrable (fun z ↦ (f z)^2) N) (g₂ : Integrable (fun z ↦ (g z)^2) N) :
    |∫ z, f z*g z ∂N| ≤ √(∫ z, (f z)^2 ∂N)*√(∫ z, (g z)^2 ∂N) := by
  have pf := (memLp_two_iff_integrable_sq mf.aestronglyMeasurable).2 f₂
  have pg := (memLp_two_iff_integrable_sq mg.aestronglyMeasurable).2 g₂
  have H := integral_mul_norm_le_Lp_mul_Lq (μ := N) (p := 2) (q := 2) (f := f) (g := g)
    Real.HolderConjugate.two_two (by simpa using pf) (by simpa using pg)
  have J := norm_integral_le_integral_norm (μ := N) (f := fun z ↦ f z*g z)
  simp only [Real.norm_eq_abs,abs_mul] at J
  simp only [Real.norm_eq_abs,Real.rpow_two,sq_abs,←Real.sqrt_eq_rpow] at H
  exact J.trans H

/-- With the derivative measured at the displaced point, shifting back changes
the receiver's mean by a first moment and one residual tilt. -/
theorem reverse_mean {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ} (bg : ∀ y, |g y| ≤ B)
    (s t : ℝ) :
    let e := fun z ↦ g (s+z)-s
    receiverMean g s-receiverMean g (s-t) =
      t*(∫ z, z*e z ∂N)-(∫ z, (likelihood (-t) z-1+t*z)*e z ∂N) := by
  let e := fun z ↦ g (s+z)-s
  have me : Measurable e := (hg.comp (measurable_const.add measurable_id)).sub_const s
  have be z : |e z| ≤ B+|s| := (abs_sub _ _).trans (add_le_add_right (bg _) _)
  have ie : Integrable e N := by simpa using moment_int me be 0 0
  have iz : Integrable (fun z ↦ z*e z) N := by simpa [mul_comm] using moment_int me be 1 0
  have il : Integrable (fun z ↦ (likelihood (-t) z-1)*e z) N := by
    simpa only [sub_mul,one_mul,Pi.sub_apply] using (tilted_zero me be (-t)).sub ie
  have h := mean_diff hg bg s (-t)
  have eq z : (likelihood (-t) z-1+t*z)*e z = (likelihood (-t) z-1)*e z+t*(z*e z) := by ring
  change _ = t*(∫ z, z*e z ∂N)-(∫ z, (likelihood (-t) z-1+t*z)*e z ∂N)
  simp_rw [eq]
  rw [integral_add il (iz.const_mul t),integral_const_mul]
  change receiverMean g (s+ -t)-receiverMean g s = ∫ z, (likelihood (-t) z-1)*e z ∂N at h
  rw [←sub_eq_add_neg] at h
  linarith


private theorem l2_tilt (t : ℝ) :
    MemLp (likelihood t) 2 N ∧ MemLp (fun z ↦ z*likelihood t z) 2 N ∧ MemLp id 2 N := by
  have m : Measurable (likelihood t) := by unfold likelihood; fun_prop
  refine ⟨(memLp_two_iff_integrable_sq m.aestronglyMeasurable).2 ?_,
    (memLp_two_iff_integrable_sq (measurable_id.mul m).aestronglyMeasurable).2 ?_,
    (memLp_two_iff_integrable_sq measurable_id.aestronglyMeasurable).2 ?_⟩
  · simpa using exp_poly_int 2 t 1 0 0
  · simpa [mul_pow] using exp_poly_int 2 t 0 0 1
  · simpa using exp_poly_int 0 t 0 0 1

private theorem e_sq {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ} (bg : ∀ y, |g y| ≤ B) (s : ℝ) :
    Integrable (fun z ↦ (g (s+z)-s)^2) N := by
  have m : Measurable (fun z ↦ (g (s+z)-s)^2) :=
    ((hg.comp (measurable_const.add measurable_id)).sub_const s).pow_const 2
  apply (integrable_const ((B+|s|)^2)).mono' m.aestronglyMeasurable
  apply Filter.Eventually.of_forall
  intro z
  rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _)]
  have b := (abs_sub _ _).trans (add_le_add_right (bg (s+z)) (|s|))
  exact sq_le_sq' (abs_le.mp b).1 (abs_le.mp b).2

theorem reverse_price {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ} (bg : ∀ y, |g y| ≤ B)
    (c t : ℝ) (st : deriv (risk g) c = 0) :
    let s := c+t
    let b := ∫ z, z*(g (s+z)-s) ∂N
    risk g c+(1-risk g c/2)*t^2 ≤ risk g s+2*t^2*b+
      2*|t| *√(risk g s*(exp (t^2)-1-t^2)) := by
  let s := c+t
  let e := fun z ↦ g (s+z)-s
  let q := fun z ↦ likelihood (-t) z-1+t*z
  have me : Measurable e := (hg.comp (measurable_const.add measurable_id)).sub_const s
  have mq : Measurable q := by dsimp [q,likelihood]; fun_prop
  obtain ⟨l,_,z⟩ := l2_tilt (-t)
  have lq : MemLp q 2 N := (l.sub (memLp_const (1:ℝ))).add (z.const_mul t)
  have cs := moment_cauchy mq me ((memLp_two_iff_integrable_sq mq.aestronglyMeasurable).mp lq)
    (e_sq hg bg s)
  change |∫ z, q z*e z ∂N| ≤ √(∫ z, (q z)^2 ∂N)*√(risk g s) at cs
  rw [show (∫ z, (q z)^2 ∂N) = _ from reverse_tilt_norm t] at cs
  have h := reverse_mean hg bg s t
  rw [show s-t=c by dsimp [s]; ring] at h
  have low := stationary_shift_lower hg bg c t st
  change _ ≤ risk g s+2*t*(receiverMean g s-receiverMean g c) at low
  rw [h] at low
  have prod := mul_le_mul_of_nonneg_left cs (abs_nonneg t)
  have neg := neg_le_abs (t*(∫ z, q z*e z ∂N))
  rw [abs_mul] at neg
  change _ ≤ risk g s+2*t^2*(∫ z, z*e z ∂N)+2*|t| *√(risk g s*(exp (t^2)-1-t^2))
  have positive : 0 ≤ risk g s := integral_nonneg fun _ ↦ sq_nonneg _
  rw [Real.sqrt_mul positive]
  change _ ≤ risk g s+2*t*(t*(∫ z, z*e z ∂N)-(∫ z, q z*e z ∂N)) at low
  linarith


private theorem mean_slope_tilt {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ}
    (bg : ∀ y, |g y| ≤ B) (c t : ℝ) :
    (∫ z, z*(g (c+t+z)-(c+t)) ∂N) =
      ∫ z, ((z-t)*likelihood t z)*(g (c+z)-c) ∂N := by
  let e := fun z ↦ g (c+z)-c
  let d := fun z ↦ g (c+t+z)-(c+t)
  have me : Measurable e := (hg.comp (measurable_const.add measurable_id)).sub_const c
  have md : Measurable d := (hg.comp (measurable_const.add measurable_id)).sub_const _
  have bd z : |d z| ≤ B+|c+t| := (abs_sub _ _).trans (add_le_add_right (bg _) _)
  have iz : Integrable (fun z ↦ z*d z) N := by simpa [mul_comm] using moment_int md bd 1 0
  have base : Integrable (fun z : ℝ ↦ z) N := by
    simpa using moment_int (measurable_const (a := (1:ℝ))) (fun _ ↦ (by norm_num : |(1:ℝ)| ≤ 1)) 1 0
  have shifted := shifted_expectation t ((measurable_id.sub_const t).mul me)
  have left (z : ℝ) : (z+t-t)*e (z+t) = z*d z+t*z := by
    dsimp [e,d]; rw [show c+(z+t)=c+t+z by ring]; ring
  have rhs (z : ℝ) : likelihood t z*((z-t)*e z) = ((z-t)*likelihood t z)*e z := by ring
  change (∫ z, (z+t-t)*e (z+t) ∂N) = ∫ z, likelihood t z*((z-t)*e z) ∂N at shifted
  simp_rw [left,rhs] at shifted
  rw [integral_add iz (base.const_mul t),integral_const_mul] at shifted
  simpa [N] using shifted

theorem forward_price {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ} (bg : ∀ y, |g y| ≤ B)
    (c t γ : ℝ) (st : deriv (risk g) c = 0) :
    let s := c+t
    let b := ∫ z, z*(g (s+z)-s) ∂N
    risk g c+(1-risk g c/2)*t^2-
      √(risk g c)*√(exp (t^2)*(1+t^2)*(γ-2*t^2/(1+t^2))^2+4*t^2*(exp (t^2)/(1+t^2)-1)) ≤
      risk g s+γ*b := by
  let e := fun z ↦ g (c+z)-c
  let L := likelihood t
  let q := fun z ↦ γ*((z-t)*L z)-2*t*(L z-1)
  have me : Measurable e := (hg.comp (measurable_const.add measurable_id)).sub_const c
  have mq : Measurable q := by dsimp [q,L,likelihood]; fun_prop
  have be z : |e z| ≤ B+|c| := (abs_sub _ _).trans (add_le_add_right (bg _) _)
  have ie : Integrable e N := by simpa using moment_int me be 0 0
  obtain ⟨l,zl,_⟩ := l2_tilt t
  have q₂ : MemLp q 2 N := by
    have h := ((zl.sub (l.const_mul t)).const_mul γ).sub ((l.sub (memLp_const (1:ℝ))).const_mul (2*t))
    convert h using 1
    funext z
    dsimp [q,L]; ring
  have C := moment_cauchy mq me ((memLp_two_iff_integrable_sq mq.aestronglyMeasurable).mp q₂)
    (e_sq hg bg c)
  have nq : (∫ z, (q z)^2 ∂N) = exp (t^2)*(1+t^2)*(γ-2*t^2/(1+t^2))^2+4*t^2*(exp (t^2)/(1+t^2)-1) := by
    simpa only [q,L,mul_assoc] using forward_tilt_norm t γ
  change |∫ z, q z*e z ∂N| ≤ √(∫ z, (q z)^2 ∂N)*√(risk g c) at C
  rw [nq] at C
  have low := stationary_shift_lower hg bg c t st
  have M := mean_diff hg bg c t
  have V := mean_slope_tilt hg bg c t
  let p := fun z ↦ ((z-t)*L z)*e z
  let h := fun z ↦ (L z-1)*e z
  have iL : Integrable (fun z ↦ L z*e z) N := tilted_zero me be t
  have izL : Integrable (fun z ↦ e z*(z*L z)) N := by simpa using tilted_int me be 1 t
  have ip : Integrable p N := by
    convert izL.sub (iL.const_mul t) using 1
    funext z
    dsimp [p]; ring
  have ih : Integrable h N := by simpa [h,sub_mul] using iL.sub ie
  have F z : q z*e z = γ*p z-2*t*h z := by dsimp [q,p,h]; ring
  have eq : (∫ z, q z*e z ∂N) = γ*(∫ z, p z ∂N)-2*t*∫ z, h z ∂N := by
    simp_rw [F,integral_sub (ip.const_mul γ) (ih.const_mul (2*t)),integral_const_mul]
  change receiverMean g (c+t)-receiverMean g c = ∫ z, h z ∂N at M
  rw [M] at low
  dsimp only
  rw [V]
  change _ ≤ risk g (c+t)+γ*∫ z, p z ∂N
  have neg := neg_le_abs (∫ z, q z*e z ∂N)
  linarith only [low,neg,C,eq]


/-- The forward bound for the actual finite posterior and its reweighted risk.
The allowed multiplier can be smaller because the posterior slope is
nonnegative at every observation. -/
theorem reweighted_forward_price {p s : SourceIndex → ℝ} (hp : ∀ i, 0 < p i)
    (i : SourceIndex) (c t γ : ℝ) (hs : s i = c+t)
    (st : deriv (risk (post p s)) c = 0) (hγ : γ ≤ 1/1999) :
    let a := risk (post p s) c
    a+(1-a/2)*t^2-√a*√(exp (t^2)*(1+t^2)*(γ-2*t^2/(1+t^2))^2+
      4*t^2*(exp (t^2)/(1+t^2)-1)) ≤ blended p s i/(1-1/2000) := by
  let B := ∑ j, |s j|
  have bb j : |s j| ≤ B := Finset.single_le_sum (fun k _ ↦ abs_nonneg (s k)) (Finset.mem_univ j)
  have hg : Measurable (post p s) := ((post_cont hp).comp
    (continuous_const.prodMk continuous_id : Continuous (fun y : ℝ ↦ (s,y)))).measurable
  have P := forward_price hg (post_hull hp B bb) c t γ st
  dsimp only at P ⊢
  rw [←hs,←stein_posterior hp (s i)] at P
  have pos : 0 ≤ ∫ z, deriv (post p s) (s i+z) ∂N := integral_nonneg fun _ ↦ posterior_slope_nonnegative hp _
  have hi := mul_le_mul_of_nonneg_right hγ pos
  unfold blended
  dsimp only [N] at P hi
  exact P.trans ((add_le_add_left hi _).trans_eq (by ring))

end Witsenhausen
