import LinkA.Stationary
open MeasureTheory ProbabilityTheory
namespace Witsenhausen

private noncomputable abbrev N := gaussianReal 0 1

noncomputable def rightError (g : ℝ → ℝ) (c z : ℝ) := max (g (c+z)-c) 0
noncomputable def leftError (g : ℝ → ℝ) (c z : ℝ) := max (c-g (c-z)) 0
noncomputable def psi (e : ℝ → ℝ) := ∫ z, z*(e z)^2-2*e z ∂N

theorem normal_reflection {f : ℝ → ℝ} (meas : Measurable f) :
    (∫ z, f (-z) ∂N) = ∫ z, f z ∂N := by
  rw [← integral_map (μ := N) (by fun_prop : AEMeasurable (fun z : ℝ ↦ -z) N)
    meas.aestronglyMeasurable, gaussianReal_map_neg,neg_zero]

/-- Face energies sum to the real risk. The signed difference of their scores
is the physical derivative. A stationary center has a single shared score. -/
theorem physical_face_moments {g : ℝ → ℝ} (hg : Measurable g) (c B : ℝ)
    (bounded : ∀ z, |g (c+z)-c| ≤ B) :
    faceEnergy (faceR g c) c+faceEnergy (faceL g c) c = risk g c ∧
    psi (rightError g c)-psi (leftError g c) = deriv (risk g) c := by
  let e := fun z ↦ g (c+z)-c
  let a := fun z ↦ max (e z) 0
  let b := fun z ↦ max (-(e z)) 0
  have me : Measurable e := (hg.comp (measurable_const.add measurable_id)).sub_const c
  have ma : Measurable a := me.max measurable_const
  have mb : Measurable b := me.neg.max measurable_const
  have ba z : |a z| ≤ B := by
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((le_abs_self _).trans (bounded z)) ((abs_nonneg _).trans (bounded z))
  have bb z : |b z| ≤ B := by
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((neg_le_abs _).trans (bounded z)) ((abs_nonneg _).trans (bounded z))
  have mom {f : ℝ → ℝ} (mf : Measurable f) (bf : ∀ z, |f z| ≤ B) (k : ℕ) :
      Integrable (fun z ↦ z^k*(f z)^2) N := by
    have h z : |(f z)^2| ≤ B^2 := by
      rw [abs_of_nonneg (sq_nonneg _)]
      exact sq_le_sq' (abs_le.mp (bf z)).1 (abs_le.mp (bf z)).2
    simpa [mul_comm] using moment_int (mf.pow_const 2) h k 0
  have lin {f : ℝ → ℝ} (mf : Measurable f) (bf : ∀ z, |f z| ≤ B) :
      Integrable f N := by simpa using moment_int mf bf 0 0
  have a₀ : Integrable (fun z ↦ (a z)^2) N := by simpa using mom ma ba 0
  have b₀ : Integrable (fun z ↦ (b z)^2) N := by simpa using mom mb bb 0
  have a₁ : Integrable (fun z ↦ z*(a z)^2) N := by simpa using mom ma ba 1
  have b₁ : Integrable (fun z ↦ z*(b z)^2) N := by simpa using mom mb bb 1
  have squares z : (a z)^2+(b z)^2 = (e z)^2 := by
    dsimp [a,b]
    rcases le_total (e z) 0 with h | h
    · rw [max_eq_right h,max_eq_left (neg_nonneg.mpr h)]; ring
    · rw [max_eq_left h,max_eq_right (neg_nonpos.mpr h)]; ring
  have diff z : a z-b z = e z := by dsimp [a,b]; simp [max_def]; split_ifs <;> linarith
  have bl z : faceL g c (c+z) = b z := by dsimp [faceL,b,e]; ring_nf
  constructor
  · unfold faceEnergy risk
    change (∫ z, (a z)^2 ∂N)+(∫ z, (faceL g c (c+z))^2 ∂N) = _
    simp_rw [bl,←integral_add a₀ b₀,squares]
    rfl
  · have lp : psi (leftError g c) = ∫ z, -(z*(b z)^2)-2*b z ∂N := by
      have ref := normal_reflection (f := fun z ↦ -(z*(b z)^2)-2*b z) (by fun_prop)
      convert ref using 1
      unfold psi
      congr 1
      funext z
      have bl' : leftError g c z = b (-z) := by dsimp [leftError,b,e]; ring_nf
      rw [bl']
      ring
    have ap : psi (rightError g c) = ∫ z, z*(a z)^2-2*a z ∂N := rfl
    have d := (risk_derivatives hg c B bounded).1
    have nb : Integrable (fun z ↦ -(z*(b z)^2)) N := b₁.neg
    rw [d,ap,lp,integral_sub a₁ ((lin ma ba).const_mul 2),
      integral_sub nb ((lin mb bb).const_mul 2)]
    simp only [integral_neg,integral_const_mul,moment,zero_mul,Real.exp_zero,mul_one,pow_zero,pow_one]
    have dm : (∫ z, a z ∂N)-(∫ z, b z ∂N) = ∫ z, e z ∂N := by
      rw [←integral_sub (lin ma ba) (lin mb bb)]
      simp_rw [diff]
    have sm : (∫ z, z*(a z)^2 ∂N)+(∫ z, z*(b z)^2 ∂N) = ∫ z, (e z)^2*z ∂N := by
      rw [←integral_add a₁ b₁]
      simp_rw [←mul_add,squares,mul_comm _ ((e _)^2)]
    change _ = (∫ z, (e z)^2*z ∂N)-2*∫ z, e z ∂N
    linarith

end Witsenhausen
