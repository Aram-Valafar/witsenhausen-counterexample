import LinkA.Tilts

open MeasureTheory ProbabilityTheory Real
namespace Witsenhausen

private noncomputable abbrev normal := gaussianReal 0 1

private theorem mgf1 (t : ℝ) :
    (∫ z, z*exp (t*z) ∂normal) = t*exp (t^2/2) := by
  have ht := hasDerivAt_mgf (X := fun z : ℝ ↦ z) (μ := gaussianReal 0 1) (t := t) (by simp)
  have exactMGF : mgf (fun z : ℝ ↦ z) normal = fun t ↦ exp (t^2/2) := by
    simpa using (mgf_fun_id_gaussianReal (μ := 0) (v := 1))
  rw [exactMGF] at ht
  have h := ((hasDerivAt_pow 2 t).div_const 2).exp
  have eq := ht.unique h
  dsimp at eq
  linarith

private theorem mgf2 (t : ℝ) :
    (∫ z, z^2*exp (t*z) ∂normal) = (1+t^2)*exp (t^2/2) := by
  have ht := hasDerivAt_integral_pow_mul_exp_real (X := fun z : ℝ ↦ z)
    (μ := gaussianReal 0 1) (t := t) (by simp) 1
  simp only [pow_one,one_add_one_eq_two,mgf1] at ht
  have h := (hasDerivAt_id t).mul (((hasDerivAt_pow 2 t).div_const 2).exp)
  have eq := ht.unique h
  dsimp at eq
  linarith

private theorem integrate_poly (t a b c : ℝ) :
    (∫ z, (a+b*z+c*z^2)*exp (t*z) ∂normal) = (a+b*t+c*(1+t^2))*exp (t^2/2) := by
  have H (n : ℕ) : Integrable (fun z : ℝ ↦ z^n*exp (t*z)) normal :=
    integrable_pow_mul_exp_of_mem_interior_integrableExpSet (X := id) (v := t)
      (μ := gaussianReal 0 1) (by simp) n
  have h1 : Integrable (fun z : ℝ ↦ z*exp (t*z)) normal := by simpa using H 1
  have h0 : Integrable (fun z : ℝ ↦ exp (t*z)) normal := integrable_exp_mul_gaussianReal t
  have I : Integrable (fun z ↦ a*exp (t*z)+b*(z*exp (t*z))) normal :=
    (h0.const_mul a).add (h1.const_mul b)
  have eq (z : ℝ) : (a+b*z+c*z^2)*exp (t*z) =
      (a*exp (t*z)+b*(z*exp (t*z)))+c*(z^2*exp (t*z)) := by ring
  have exact0 : (∫ z, exp (t*z) ∂normal) = exp (t^2/2) := by
    simpa [mgf] using congrFun (mgf_fun_id_gaussianReal (μ := 0) (v := 1)) t
  simp_rw [eq]
  rw [integral_add I ((H 2).const_mul c),integral_add (h0.const_mul a) (h1.const_mul b)]
  simp only [integral_const_mul, mgf1,mgf2, exact0]
  ring

private theorem poly_int (m t a b c : ℝ) :
    Integrable (fun z ↦ (a+b*z+c*z^2)*exp (m*t*z)) normal := by
  have H (n : ℕ) : Integrable (fun z : ℝ ↦ z^n*exp (m*t*z)) normal :=
    integrable_pow_mul_exp_of_mem_interior_integrableExpSet (X := id) (v := m*t)
      (μ := gaussianReal 0 1) (by simp) n
  have h1 : Integrable (fun z : ℝ ↦ z*exp (m*t*z)) normal := by simpa using H 1
  have h0 : Integrable (fun z : ℝ ↦ exp (m*t*z)) normal := integrable_exp_mul_gaussianReal (m*t)
  have I := ((h0.const_mul a).add (h1.const_mul b)).add ((H 2).const_mul c)
  convert I using 1
  ext z
  dsimp
  ring

theorem exp_poly_int (m : ℕ) (t a b c : ℝ) :
    Integrable (fun z ↦ (a+b*z+c*z^2)*(likelihood t z)^m) normal := by
  have I := (poly_int m t a b c).const_mul (exp (-(m:ℝ)*t^2/2))
  convert I using 1
  ext z
  dsimp
  rw [likelihood,← Real.exp_nat_mul, mul_left_comm, ← Real.exp_add]
  congr 2
  ring

private theorem exp_poly (m : ℕ) (t a b c : ℝ) :
    (∫ z, (a+b*z+c*z^2)*(likelihood t z)^m ∂normal) =
      (a+b*(m*t)+c*(1+(m*t)^2))*exp (((m:ℝ)^2-m)*t^2/2) := by
  have eq (z : ℝ) : (a+b*z+c*z^2)*(likelihood t z)^m =
      exp (-(m:ℝ)*t^2/2)*((a+b*z+c*z^2)*exp ((m:ℝ)*t*z)) := by
    rw [likelihood, ← Real.exp_nat_mul,mul_left_comm,← Real.exp_add]
    congr 2
    ring
  simp_rw [eq,integral_const_mul,integrate_poly]
  rw [mul_left_comm,← Real.exp_add]
  congr 2
  ring

theorem reverse_tilt_norm (t : ℝ) :
    (∫ z, (likelihood (-t) z-1+t*z)^2 ∂normal) = exp (t^2)-1-t^2 := by
  let A := fun (a b c : ℝ) (m : ℕ) (z : ℝ) ↦ (a+b*z+c*z^2)*(likelihood (-t) z)^m
  have eq (z) : (likelihood (-t) z-1+t*z)^2 =
      (A 1 0 0 2 z+A (-2) (2*t) 0 1 z)+A 1 (-2*t) (t^2) 0 z := by dsimp [A]; ring
  have ha := exp_poly_int 2 (-t) 1 0 0
  have hb := exp_poly_int 1 (-t) (-2) (2*t) 0
  have hc := exp_poly_int 0 (-t) 1 (-2*t) (t^2)
  have hab : Integrable (fun z ↦ A 1 0 0 2 z+A (-2) (2*t) 0 1 z) normal := ha.add hb
  simp_rw [eq]
  rw [integral_add hab hc,integral_add ha hb]
  simp_rw [exp_poly]
  norm_num
  ring

theorem forward_tilt_norm (t γ : ℝ) :
    (∫ z, (γ*(z-t)*likelihood t z-2*t*(likelihood t z-1))^2 ∂normal) =
    exp (t^2)*(1+t^2)*(γ-2*t^2/(1+t^2))^2+
      4*t^2*(exp (t^2)/(1+t^2)-1) := by
  let k := -t*(γ+2)
  let A := fun (a b c : ℝ) (m : ℕ) (z : ℝ) ↦ (a+b*z+c*z^2)*(likelihood t z)^m
  have eq z : (γ*(z-t)*likelihood t z-2*t*(likelihood t z-1))^2 =
      (A (k^2) (2*k*γ) (γ^2) 2 z+A (4*t*k) (4*t*γ) 0 1 z)+A (4*t^2) 0 0 0 z := by dsimp [A,k]; ring
  have ha := exp_poly_int 2 t (k^2) (2*k*γ) (γ^2)
  have hb := exp_poly_int 1 t (4*t*k) (4*t*γ) 0
  have hc := exp_poly_int 0 t (4*t^2) 0 0
  have hab : Integrable (fun z ↦ A (k^2) (2*k*γ) (γ^2) 2 z+A (4*t*k) (4*t*γ) 0 1 z) normal := ha.add hb
  simp_rw [eq]
  rw [integral_add hab hc,integral_add ha hb]
  simp_rw [exp_poly]
  norm_num
  dsimp [k]
  field_simp
  ring

/-- Second moment of the removable-difference Gaussian kernel used by
the ordinary and stationary weak-curvature tables. -/
theorem kernel_square (t : ℝ) :
    Integrable (fun z ↦ (K t z)^2) normal ∧
    (∫ z, (K t z)^2 ∂normal) = (if t=0 then 1 else (exp (t^2)-1)/t^2) := by
  by_cases h : t=0
  · subst t
    have i := exp_poly_int 0 0 0 0 1
    have v := exp_poly 0 0 0 0 1
    simpa [K] using And.intro i v
  · let f := fun n z ↦ (1+0*z+0*z^2)*(likelihood t z)^n
    have I (n : ℕ) : Integrable (f n) normal := exp_poly_int n t 1 0 0
    let p := fun z ↦ (f 2 z-2*f 1 z+f 0 z)/t^2
    have ip : Integrable p normal := (((I 2).sub ((I 1).const_mul 2)).add (I 0)).div_const _
    have eq z : (K t z)^2=p z := by simp [K,h,p,f]; ring
    simp_rw [eq]
    refine ⟨ip,?_⟩
    have diff : Integrable (fun z ↦ f 2 z-2*f 1 z) normal := (I 2).sub ((I 1).const_mul 2)
    dsimp only [p]
    rw [integral_div,integral_add diff (I 0),integral_sub (I 2) ((I 1).const_mul 2),integral_const_mul]
    dsimp only [f]
    simp_rw [exp_poly]
    rw [if_neg h]
    norm_num
    ring_nf

end Witsenhausen
