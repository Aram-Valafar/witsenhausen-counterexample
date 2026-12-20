import LinkA.PairCuts
open MeasureTheory ProbabilityTheory Real
namespace Witsenhausen

private noncomputable abbrev N := gaussianReal 0 1

noncomputable def faceCurvature (e : ℝ → ℝ) (t : ℝ) :=
  ∫ z, H t z*(e z)^2-2*K t z*e z ∂N


theorem curvature_integrable {e : ℝ → ℝ} (hm : Measurable e) {B : ℝ} (hb : ∀ z, |e z| ≤ B)
    (t : ℝ) : Integrable (fun z ↦ H t z*(e z)^2-2*K t z*e z) N := by
  let a := fun z ↦ (e z)^2
  have ma : Measurable a := hm.pow_const 2
  have ba z : |a z| ≤ B^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp (hb z)).1 (abs_le.mp (hb z)).2
  have m {f : ℝ → ℝ} {C : ℝ} (mf : Measurable f) (bf : ∀ z, |f z| ≤ C) (n : ℕ) :
      Integrable (fun z ↦ z^n*f z) N := by simpa [mul_comm] using moment_int mf bf n 0
  have l {f : ℝ → ℝ} {C : ℝ} (mf : Measurable f) (bf : ∀ z, |f z| ≤ C) :
      Integrable (fun z ↦ likelihood t z*f z) N := by
    have h := (moment_int mf bf 0 t).const_mul (exp (-(t^2/2)))
    convert h using 1
    funext z
    dsimp [likelihood]
    rw [sub_eq_add_neg,exp_add]
    ring
  have a₀ : Integrable a N := by simpa using m ma ba 0
  have e₀ : Integrable e N := by simpa using m hm hb 0
  have a₁ : Integrable (fun z ↦ z*a z) N := by simpa using m ma ba 1
  have e₁ : Integrable (fun z ↦ z*e z) N := by simpa using m hm hb 1
  by_cases h : t = 0
  · subst t
    convert (((m ma ba 2).sub a₀).div_const 2).sub (e₁.const_mul 2) using 1
    funext z
    simp [H,K,a]
    ring
  · convert ((((l ma ba).sub a₀).sub (a₁.const_mul t)).div_const (t^2)).sub
      ((((l hm hb).sub e₀).div_const t).const_mul 2) using 1
    funext z
    simp [H,K,h,a]
    ring

/-- The numerical integrator may submit a piecewise scalar envelope in z.
Its comparison is simultaneous for every scalar relative decoder output in
[-B,B]. In particular it has no policy-valued hypothesis. -/
theorem integrated_curvature_panel {g : ℝ → ℝ} (meas : Measurable g) (c d t β weight B : ℝ)
    (positive : 0 < weight) (hd : 0 < d)
    (bounded : ∀ z, |g (c+z)-c| ≤ B) (env : ℝ → ℝ) (I : ℝ)
    (ie : Integrable env N) (numeric : I ≤ ∫ z, env z ∂N)
    (pointwise : ∀ z a, |a| ≤ B → env z ≤ penalized t z d (weight*likelihood d z) β a)
    :
    I ≤ faceCurvature (rightError g c) t+β*pairExcess g c d weight := by
  let a := fun z ↦ g (c+z)-c
  let u := fun z ↦ max (a z) 0
  let v := fun z ↦ max (d-a z) 0
  let ρ := fun z ↦ weight*likelihood d z
  let q := fun z ↦ d*ρ z/(1+ρ z)
  let floor := fun z ↦ d*q z
  let C := fun z ↦ H t z*(u z)^2-2*K t z*u z
  have ma : Measurable a := (meas.comp (measurable_const.add measurable_id)).sub_const c
  have mu : Measurable u := ma.max measurable_const
  have mv : Measurable v := (measurable_const.sub ma).max measurable_const
  have mr : Measurable ρ := by dsimp [ρ,likelihood]; fun_prop
  have mq : Measurable q := (measurable_const.mul mr).div (measurable_const.add mr)
  have rp z : 0 < ρ z := mul_pos positive (exp_pos _)
  have qq z : 0 ≤ q z ∧ q z ≤ d := by
    have den : 0 < 1+ρ z := by linarith [rp z]
    refine ⟨div_nonneg (mul_nonneg hd.le (rp z).le) den.le, (div_le_iff₀ den).mpr ?_⟩
    nlinarith
  have vu z : |u z| ≤ B := by
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((le_abs_self _).trans (bounded z)) ((abs_nonneg _).trans (bounded z))
  have vv z : |v z| ≤ |d|+B := by
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((le_abs_self _).trans ((abs_sub _ _).trans
      (add_le_add_left (bounded z) _))) (add_nonneg (abs_nonneg d) ((abs_nonneg _).trans (bounded z)))
  have sqb {x k : ℝ} (h : |x| ≤ k) : |x^2| ≤ k^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp h).1 (abs_le.mp h).2
  have iu : Integrable (fun z ↦ (u z)^2) N := by simpa using moment_int (mu.pow_const 2) (fun z ↦ sqb (vu z)) 0 0
  have iv : Integrable (fun z ↦ ρ z*(v z)^2) N := by
    have B' := moment_int (mv.pow_const 2) (fun z ↦ sqb (vv z)) 0 d
    have eq z : ρ z*(v z)^2 = (weight*exp (-(d^2/2)))*((v z)^2*exp (d*z)) := by
      dsimp [ρ,likelihood]; rw [sub_eq_add_neg,exp_add]; ring
    simp_rw [eq]
    apply Integrable.const_mul
    simpa using B'
  have ib : Integrable floor N := (integrable_const (d^2)).mono' ((measurable_const.mul mq).aestronglyMeasurable)
    (Filter.Eventually.of_forall (fun z ↦ by
      rw [Real.norm_eq_abs,abs_of_nonneg (mul_nonneg hd.le (qq z).1)]
      nlinarith [mul_le_mul_of_nonneg_left (qq z).2 hd.le]))
  let res := fun z ↦ (u z)^2+ρ z*(v z)^2-floor z
  have ir : Integrable res N := (iu.add iv).sub ib
  have use (z) : env z ≤ C z+β*res z := by
    have F := pointwise z (a z) (bounded z)
    unfold penalized at F
    have eq : d^2*ρ z/(1+ρ z) = floor z := by dsimp [floor,q]; ring
    change env z ≤ C z+β*((u z)^2+ρ z*(v z)^2-d^2*ρ z/(1+ρ z)) at F
    rw [eq] at F
    exact F
  have ic : Integrable C N := curvature_integrable mu vu t
  have mono : (∫ z, env z ∂N) ≤ ∫ z, C z+β*res z ∂N := integral_mono ie (ic.add (ir.const_mul β)) use
  rw [integral_add ic (ir.const_mul β),integral_const_mul] at mono
  have eqr : (∫ z, res z ∂N) = pairExcess g c d weight := by
    have h := shifted_expectation d (f := fun z ↦ (v z)^2) (mv.pow_const 2)
    have eq (z : ℝ) : v (z+d) = faceL g (c+d) (c+d+z) := by
      dsimp [v,a,faceL]
      rw [show c+(z+d)=c+d+z by ring]
      congr 1
      ring
    simp_rw [eq] at h
    dsimp only [res]
    have sumI : Integrable (fun z ↦ (u z)^2+ρ z*(v z)^2) N := iu.add iv
    rw [integral_sub sumI ib,integral_add iu iv]
    unfold pairExcess pairFloor
    have iv' : (∫ z, ρ z*(v z)^2 ∂N) = weight*faceEnergy (faceL g (c+d)) (c+d) := by
      dsimp only [ρ]; simp_rw [mul_assoc,integral_const_mul,←h]; rfl
    rw [iv']
    rfl
  rw [eqr] at mono
  exact numeric.trans mono

end Witsenhausen
