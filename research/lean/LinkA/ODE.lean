import LinkA.Tilts

open MeasureTheory ProbabilityTheory
namespace Witsenhausen

private noncomputable abbrev normal := gaussianReal 0 1

/-- The forcing inequality is for the actual decoder risk, at every location. -/
theorem risk_ode {g : ℝ → ℝ} (hm : Measurable g) (c B ν β : ℝ)
    (hb : ∀ z, |g (c+z)-c| ≤ B) (hδ : 0 < 2*β-1-ν^2) :
    let δ := 2*β-1-ν^2;
    -1+2*δ*(∫ z, 1/((z+ν)^2+δ) ∂normal) ≤
      deriv (deriv (risk g)) c/2+ν*deriv (risk g) c+β*risk g c := by
  let δ := 2*β-1-ν^2
  let e := fun z ↦ g (c+z)-c
  let m := fun n z ↦ (e z)^2*z^n
  let n := fun k z ↦ e z*z^k
  let f := fun z ↦ 1/((z+ν)^2+δ)
  have pos z : 0 < (z+ν)^2+δ := by linarith [sq_nonneg (z+ν)]
  have me : Measurable e := (hm.comp (measurable_const.add measurable_id)).sub_const c
  have b2 z : |(e z)^2| ≤ B^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp (hb z)).1 (abs_le.mp (hb z)).2
  have M (k : ℕ) : Integrable (m k) normal := by
    simpa [m] using moment_int (me.pow_const 2) b2 k 0
  have N (k : ℕ) : Integrable (n k) normal := by
    simpa [n] using moment_int me hb k 0
  have F : Integrable f normal := by
    have mf : Measurable f :=
      measurable_const.div (((measurable_id.add_const ν).pow_const 2).add_const δ)
    apply (integrable_const (1/δ)).mono' mf.aestronglyMeasurable
    apply Filter.Eventually.of_forall
    intro z
    rw [Real.norm_eq_abs,abs_of_nonneg (le_of_lt (one_div_pos.mpr (pos z)))]
    exact one_div_le_one_div_of_le hδ (by linarith [sq_nonneg (z+ν)])
  let v₁ := fun z ↦ (1:ℝ)/2*m 2 z + ν*m 1 z
  let v₂ := fun z ↦ v₁ z + (β-1/2)*m 0 z
  let v₃ := fun z ↦ v₂ z - 2*n 1 z
  let v₄ := fun z ↦ v₃ z - 2*ν*n 0 z
  have I₁ : Integrable v₁ normal := ((M 2).const_mul _).add ((M 1).const_mul _)
  have I₂ : Integrable v₂ normal := I₁.add ((M 0).const_mul _)
  have I₃ : Integrable v₃ normal := I₂.sub ((N 1).const_mul _)
  have I₄ : Integrable v₄ normal := I₃.sub ((N 0).const_mul _)
  have step z : -1+(2*δ)*f z ≤ 1+v₄ z := by
    have h := ode_square (z := z) (ν := ν) (e := e z) hδ
    calc
      _ = -1+2*δ/((z+ν)^2+δ) := by dsimp [f]; ring
      _ ≤ 1+((z+ν)^2+δ)/2*(e z)^2-2*(z+ν)*e z := h
      _ = _ := by dsimp [v₄,v₃,v₂,v₁,m,n,δ]; ring
  have L : Integrable (fun z ↦ -1+(2*δ)*f z) normal := (integrable_const _).add (F.const_mul _)
  have R : Integrable (fun z ↦ 1+v₄ z) normal := (integrable_const _).add I₄
  have I := integral_mono L R step
  rw [integral_add (integrable_const _) (F.const_mul _),integral_add (integrable_const _) I₄] at I
  dsimp only [v₄] at I
  rw [integral_sub I₃ ((N 0).const_mul _)] at I
  dsimp only [v₃] at I
  rw [integral_sub I₂ ((N 1).const_mul _)] at I
  dsimp only [v₂] at I
  rw [integral_add I₁ ((M 0).const_mul _)] at I
  dsimp only [v₁] at I
  rw [integral_add ((M 2).const_mul _) ((M 1).const_mul _)] at I
  simp [normal, integral_const_mul] at I
  obtain ⟨d₁,d₂⟩ := risk_derivatives hm c B hb
  rw [d₁,d₂]
  simp only [moment,zero_mul,Real.exp_zero,mul_one]
  dsimp only [f,v₄,v₃,v₂,v₁,m,n,e,δ] at I
  unfold risk
  simp only [normal,pow_zero,pow_one,mul_one] at I ⊢
  linarith

/-- The complete positive-direction gate for an actual bounded receiver.
The table provides only the Gaussian forcing integral and the sign of the
explicit sine-kernel derivative on the stated interval. -/
theorem physical_sine_gate {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ} (bg : ∀ y, |g y| ≤ B)
    (c t ν β C : ℝ) (ht : 0 ≤ t) (st : deriv (risk g) c = 0) (hδ : 0 < 2*β-1-ν^2)
    (force_price : C ≤ -1+2*(2*β-1-ν^2)*
      (∫ z, 1/((z+ν)^2+(2*β-1-ν^2)) ∂normal))
    (positiveKernel : ∀ x ∈ Set.Icc 0 t, 0 ≤ Real.cos (Real.sqrt (2*β-ν^2)*x)-
      ν*Real.sin (Real.sqrt (2*β-ν^2)*x)/Real.sqrt (2*β-ν^2)) :
    2*(C-β*risk g c)*(Real.exp (-ν*t)*Real.sin (Real.sqrt (2*β-ν^2)*t)/
      Real.sqrt (2*β-ν^2)) ≤ deriv (risk g) (c+t) := by
  have bounded (x z) : |g (x+z)-x| ≤ B+|x| :=
    (abs_sub _ _).trans (add_le_add_right (bg _) _)
  let r := fun x ↦ risk g (c+x)
  let v := fun x ↦ deriv (risk g) (c+x)
  let a := fun x ↦ deriv (deriv (risk g)) (c+x)
  have dr x : HasDerivAt r (v x) x := by
    have d := (risk_has_derivatives hg (c+x) _ (bounded _)).1.differentiableAt.hasDerivAt
    simpa [r,v,Function.comp_def] using d.comp x ((hasDerivAt_id x).const_add c)
  have dv x : HasDerivAt v (a x) x := by
    have d := (risk_has_derivatives hg (c+x) _ (bounded _)).2.differentiableAt.hasDerivAt
    simpa [v,a,Function.comp_def] using d.comp x ((hasDerivAt_id x).const_add c)
  have rhs x (_ : x ∈ Set.Icc 0 t) : 2*C ≤ a x+2*ν*v x+2*β*r x := by
    have h := force_price.trans (risk_ode hg (c+x) _ ν β (bounded _) hδ)
    dsimp only [a,r,v]
    linarith only [h]
  simpa [r,v] using sine_displacement (ν := ν) (β := β) ht (by linarith) r v a dr dv
    (by simpa [v] using st) rhs positiveKernel

end Witsenhausen
