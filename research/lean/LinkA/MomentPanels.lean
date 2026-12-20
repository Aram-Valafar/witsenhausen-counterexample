import LinkA.FaceShift

open MeasureTheory ProbabilityTheory Real
namespace Witsenhausen

private noncomputable abbrev N := gaussianReal 0 1

/-- Integrate a policy-independent one-face price. Its scalar inequality
tests every admissible receiver output at each z. The sign of ν is unrestricted. -/
theorem integrated_side_price {e env : ℝ → ℝ} (hm : Measurable e) (B : ℝ)
    (range : ∀ z, 0 ≤ e z ∧ e z ≤ B)
    (t β ν lower : ℝ) (ie : Integrable env N) (numeric : lower ≤ ∫ z, env z ∂N)
    (panel : ∀ z a : ℝ, 0 ≤ a → a ≤ B →
      env z ≤ (H t z+β+ν*z)*a^2-2*(K t z+ν)*a) :
    lower ≤ faceCurvature e t+β*(∫ z, (e z)^2 ∂N)+ν*psi e := by
  have be z : |e z| ≤ B := by simpa [abs_of_nonneg (range z).1] using (range z).2
  have bs z : |(e z)^2| ≤ B^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp (be z)).1 (abs_le.mp (be z)).2
  have ei : Integrable e N := by simpa using moment_int hm be 0 0
  have sqi : Integrable (fun z ↦ (e z)^2) N := by simpa using moment_int (hm.pow_const 2) bs 0 0
  have zi : Integrable (fun z ↦ z*(e z)^2) N := by
    simpa [mul_comm] using moment_int (hm.pow_const 2) bs 1 0
  have mi : Integrable (fun z ↦ z*(e z)^2-2*e z) N := zi.sub (ei.const_mul 2)
  have f := curvature_integrable hm be t
  have pt z : env z ≤ (H t z*(e z)^2-2*K t z*e z)+β*(e z)^2+ν*(z*(e z)^2-2*e z) := by
    linarith only [panel z (e z) (range z).1 (range z).2]
  have h := numeric.trans (integral_mono ie ((f.add (sqi.const_mul β)).add (mi.const_mul ν)) pt)
  change lower ≤ ∫ z, (H t z*(e z)^2-2*K t z*e z)+β*(e z)^2+ν*(z*(e z)^2-2*e z) ∂N at h
  have fi : Integrable (fun z ↦ H t z*(e z)^2-2*K t z*e z+β*(e z)^2) N :=
    f.add (sqi.const_mul β)
  rw [integral_add fi (mi.const_mul ν),
    integral_add f (sqi.const_mul β),integral_const_mul,integral_const_mul] at h
  exact h

/-- Matching signed moment prices on the two faces cancel at stationarity. -/
theorem stationary_sum_price {g : ℝ → ℝ} (hg : Measurable g) {B c t : ℝ}
    (bounds : ∀ z, |g (c+z)-c| ≤ B) (st : deriv (risk g) c = 0)
    (a b ν : ℝ)
    (right : a ≤ faceCurvature (rightError g c) t+ν*psi (rightError g c))
    (left : b ≤ faceCurvature (leftError g c) (-t)-ν*psi (leftError g c)) :
    a+b ≤ faceCurvature (rightError g c) t+faceCurvature (leftError g c) (-t) := by
  have moments := (physical_face_moments hg c B bounds).2
  rw [st,sub_eq_zero] at moments
  rw [moments] at right
  linarith

noncomputable def binaryMean (d lam z : ℝ) :=
  d*(lam*likelihood d z)/(1+lam*likelihood d z)

theorem binaryMean_range {d lam : ℝ} (hd : 0 ≤ d) (hl : 0 < lam) (z : ℝ) :
    0 ≤ binaryMean d lam z ∧ binaryMean d lam z ≤ d := by
  have prod : 0 < lam*likelihood d z := mul_pos hl (exp_pos _)
  have den : 0 < 1+lam*likelihood d z := by linarith
  exact ⟨div_nonneg (mul_nonneg hd prod.le) den.le,
    (div_le_iff₀ den).mpr (by nlinarith)⟩

theorem binaryMean_reflect (d z : ℝ) {lam : ℝ} (hl : 0 < lam) :
    binaryMean d (1/lam) (d-z) = d-binaryMean d lam z := by
  have hh : likelihood d (d-z) = (likelihood d z)⁻¹ := by
    unfold likelihood
    rw [show d*(d-z)-d^2/2= -(d*z-d^2/2) by ring, exp_neg]
  have pos : 0 < likelihood d z := exp_pos _
  have den : 1+lam*likelihood d z ≠ 0 := by positivity
  unfold binaryMean
  rw [hh]
  field_simp [hl.ne',pos.ne']
  ring

/-- Each face's dual is paid by its *own* square residual, so two prices
may be added with the binary prior. Its numeric envelope is independent
of the decoder and is tested against all nonnegative scalar outputs. -/
theorem integrated_moment_premium {e env : ℝ → ℝ} (hm : Measurable e) (B : ℝ)
    (range : ∀ z, 0 ≤ e z ∧ e z ≤ B) {d lam : ℝ} (hd : 0 ≤ d) (hl : 0 < lam)
    (ν fee lower : ℝ) (fee_ok : ν*psi e ≤ fee) (ie : Integrable env N)
    (numeric : lower+fee ≤ ∫ z, env z ∂N)
    (panel : ∀ z a : ℝ, 0 ≤ a → a ≤ B →
      env z ≤ (a-binaryMean d lam z)^2+ν*(z*a^2-2*a)) :
    lower ≤ ∫ z, (e z-binaryMean d lam z)^2 ∂N := by
  have b z : |e z| ≤ B := by simpa [abs_of_nonneg (range z).1] using (range z).2
  have sq {x y : ℝ} (h : |x| ≤ y) : |x^2| ≤ y^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp h).1 (abs_le.mp h).2
  have mq : Measurable (binaryMean d lam) := by unfold binaryMean likelihood; fun_prop
  have bi z : |binaryMean d lam z| ≤ d := by
    rw [abs_of_nonneg (binaryMean_range hd hl _).1]
    exact (binaryMean_range hd hl _).2
  have ri : Integrable (fun z ↦ (e z-binaryMean d lam z)^2) N := by
    simpa using moment_int ((hm.sub mq).pow_const 2)
      (fun z ↦ sq ((abs_sub _ _).trans (add_le_add (b z) (bi z)))) 0 0
  have ei : Integrable e N := by simpa using moment_int hm b 0 0
  have zi : Integrable (fun z ↦ z*(e z)^2) N := by
    simpa [mul_comm] using moment_int (hm.pow_const 2) (fun z ↦ sq (b z)) 1 0
  have mi : Integrable (fun z ↦ z*(e z)^2-2*e z) N := zi.sub (ei.const_mul 2)
  have H := numeric.trans (integral_mono ie (ri.add (mi.const_mul ν))
    (fun z ↦ panel z (e z) (range z).1 (range z).2))
  change lower+fee ≤ ∫ z, (e z-binaryMean d lam z)^2+ν*(z*(e z)^2-2*e z) ∂N at H
  rw [integral_add ri (mi.const_mul ν),integral_const_mul] at H
  change ν*(∫ z, z*(e z)^2-2*e z ∂N) ≤ fee at fee_ok
  linarith only [H,fee_ok]

/-- Exchange the prior and reflect the observation about the midpoint.
This gives the *same* left square that the independent one-face price treats. -/
theorem paired_moment_charges {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ}
    (bg : ∀ y, |g y| ≤ B) (c : ℝ) {d lam : ℝ} (hd : 0 < d) (hl : 0 < lam)
    {right left : ℝ}
    (pr : right ≤ ∫ z, (rightError g c z-binaryMean d lam z)^2 ∂N)
    (pl : left ≤ ∫ z, (leftError g (c+d) z-binaryMean d (1/lam) z)^2 ∂N) :
    right+lam*left ≤ pairSideSquares g c d lam := by
  let R := fun z ↦ (rightError g c z-binaryMean d lam z)^2
  let L := fun z ↦ (faceL g (c+d) (c+z)-(d-binaryMean d lam z))^2
  have mq : Measurable (binaryMean d lam) := by unfold binaryMean likelihood; fun_prop
  have mr : Measurable R := by dsimp [R,rightError]; fun_prop
  have ml : Measurable L := by dsimp [L,faceL]; fun_prop
  have lowerB : 0 ≤ B := (abs_nonneg _).trans (bg 0)
  have upper (z) : |binaryMean d lam z| ≤ d := by
    rw [abs_of_nonneg (binaryMean_range hd.le hl z).1]
    exact (binaryMean_range hd.le hl z).2
  have comp (z) : |d-binaryMean d lam z| ≤ d := by
    rw [abs_of_nonneg (sub_nonneg.mpr (binaryMean_range hd.le hl z).2)]
    linarith [(binaryMean_range hd.le hl z).1]
  have boundmax (x m : ℝ) (h : |x| ≤ m) : |max x 0| ≤ m := by
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((le_abs_self _).trans h) ((abs_nonneg _).trans h)
  have sq {x b : ℝ} (h : |x| ≤ b) : |x^2| ≤ b^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp h).1 (abs_le.mp h).2
  have br z : |R z| ≤ (B+|c|+d)^2 := sq ((abs_sub _ _).trans
    (add_le_add (boundmax _ _ ((abs_sub _ _).trans (add_le_add_right (bg _) _))) (upper z)))
  have bl z : |L z| ≤ (|c+d|+B+d)^2 := sq ((abs_sub _ _).trans
    (add_le_add (boundmax _ _ ((abs_sub _ _).trans (add_le_add_left (bg _) _))) (comp z)))
  have ir : Integrable R N := by simpa using moment_int mr br 0 0
  have il : Integrable (fun z ↦ (lam*likelihood d z)*L z) N := by
    have h := (moment_int ml bl 0 d).const_mul (lam*exp (-(d^2/2)))
    convert h using 1
    funext z
    simp only [pow_zero,one_mul,likelihood,sub_eq_add_neg,exp_add]
    ring
  have ref := normal_reflection (f := fun z ↦ L (z+d)) (ml.comp (measurable_id.add_const _))
  have ident (z) : L (-z+d) = (leftError g (c+d) z-binaryMean d (1/lam) z)^2 := by
    have q := binaryMean_reflect d (d-z) hl
    rw [show d-(d-z)=z by ring] at q
    dsimp only [L,faceL,leftError]
    rw [show -z+d=d-z by ring,show c+(d-z)=c+d-z by ring,←q]
  simp_rw [ident] at ref
  have changeMeasure := shifted_expectation d (f := L) ml
  change (∫ z, L (z+d) ∂N) = ∫ z, likelihood d z*L z ∂N at changeMeasure
  have leftPrice : left ≤ ∫ z, likelihood d z*L z ∂N := pl.trans_eq (ref.trans changeMeasure)
  have H := add_le_add pr (mul_le_mul_of_nonneg_left leftPrice hl.le)
  change right+lam*left ≤ ∫ z, R z+(lam*likelihood d z)*L z ∂N
  rw [integral_add ir il]
  simp_rw [mul_assoc,integral_const_mul]
  exact H

end Witsenhausen
