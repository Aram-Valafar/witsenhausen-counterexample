import LinkA.Stein

open MeasureTheory ProbabilityTheory Real
open scoped ENNReal BigOperators NNReal
namespace Witsenhausen

private noncomputable abbrev normal := gaussianReal 0 1

/-- Change of measure for a bounded nonnegative test function. This turns the
differentiation into the derivative of a moment generating function. -/
theorem weighted_moment_deriv {b : ℝ → ℝ} (meas : Measurable b)
    (B : ℝ) (hb : ∀ x, 0 ≤ b x ∧ b x ≤ B) (n : ℕ) (t : ℝ) :
    HasDerivAt (fun u ↦ ∫ z, b z*(z^n*exp (u*z)) ∂normal)
      (∫ z, b z*(z^(n+1)*exp (t*z)) ∂normal) t := by
  let w := fun z ↦ ENNReal.ofReal (b z)
  let μ := normal.withDensity w
  have mw : Measurable w := ENNReal.measurable_ofReal.comp meas
  have fin : ∀ᵐ z ∂normal, w z < ⊤ := Filter.Eventually.of_forall fun _ ↦ ENNReal.ofReal_lt_top
  have changeOf (f : ℝ → ℝ) : ∫ z, f z ∂μ = ∫ z, b z*f z ∂normal := by
    rw [integral_withDensity_eq_integral_toReal_smul mw fin]
    simp only [w,ENNReal.toReal_ofReal (hb _).1,smul_eq_mul]
  have H : integrableExpSet (fun z : ℝ ↦ z) μ = Set.univ := by
    apply Set.eq_univ_of_forall
    intro u
    change Integrable _ (normal.withDensity w)
    rw [integrable_withDensity_iff_integrable_smul' mw fin]
    simp only [w,ENNReal.toReal_ofReal (hb _).1,smul_eq_mul]
    apply (integrable_exp_mul_gaussianReal u).bdd_mul meas.aestronglyMeasurable
    exact ⟨B,fun z ↦ by simpa [Real.norm_eq_abs, abs_of_nonneg (hb z).1] using (hb z).2⟩
  have h := hasDerivAt_integral_pow_mul_exp_real (X := fun z : ℝ ↦ z) (μ := μ)
    (t := t) (by simp [H]) n
  simpa only [changeOf] using h

/-- Likelihood moments for arbitrary bounded signed faces. -/
theorem signed_moment_deriv {b : ℝ → ℝ} (meas : Measurable b)
    (B : ℝ) (hb : ∀ x, |b x| ≤ B) (n : ℕ) (t : ℝ) :
    HasDerivAt (fun u ↦ ∫ z, b z*(z^n*exp (u*z)) ∂normal)
      (∫ z, b z*(z^(n+1)*exp (t*z)) ∂normal) t := by
  let bpos := fun z ↦ max (b z) 0
  let bneg := fun z ↦ max (-b z) 0
  have hp (z) : 0 ≤ bpos z ∧ bpos z ≤ B :=
    ⟨le_max_right _ _,max_le (le_trans (le_abs_self _) (hb z)) ((abs_nonneg _).trans (hb z))⟩
  have hn (z) : 0 ≤ bneg z ∧ bneg z ≤ B :=
    ⟨le_max_right _ _,max_le (le_trans (neg_le_abs _) (hb z)) ((abs_nonneg _).trans (hb z))⟩
  have mp : Measurable bpos := meas.max measurable_const
  have mn : Measurable bneg := meas.neg.max measurable_const
  have h := (weighted_moment_deriv mp B hp n t).sub (weighted_moment_deriv mn B hn n t)
  have eq (k : ℕ) (u : ℝ) : (∫ z, bpos z*(z^k*exp (u*z)) ∂normal)-
      (∫ z, bneg z*(z^k*exp (u*z)) ∂normal) = ∫ z, b z*(z^k*exp (u*z)) ∂normal := by
    have base : Integrable (fun z : ℝ ↦ z^k*exp (u*z)) normal :=
      integrable_pow_mul_exp_of_mem_interior_integrableExpSet (X := id) (v := u)
        (μ := gaussianReal 0 1) (by simp) k
    have bp := base.bdd_mul mp.aestronglyMeasurable ⟨B,fun z ↦ by simpa [Real.norm_eq_abs,abs_of_nonneg (hp z).1] using (hp z).2⟩
    have bn := base.bdd_mul mn.aestronglyMeasurable ⟨B,fun z ↦ by simpa [Real.norm_eq_abs,abs_of_nonneg (hn z).1] using (hn z).2⟩
    rw [← integral_sub bp bn]
    apply integral_congr_ae
    apply Filter.Eventually.of_forall
    intro z
    dsimp
    rw [← sub_mul]
    congr 1
    dsimp [bpos,bneg]
    grind
  change HasDerivAt (fun u ↦ (∫ z, bpos z*(z^n*exp (u*z)) ∂normal)-
    (∫ z, bneg z*(z^n*exp (u*z)) ∂normal)) _ t at h
  simpa only [eq] using h

theorem density_shift (t z : ℝ) :
    gaussianPDFReal t 1 z = gaussianPDFReal 0 1 z * likelihood t z := by
  simpa [atom,likelihood] using atom_density 1 t z

theorem shifted_expectation (t : ℝ) {f : ℝ → ℝ} (hf : Measurable f) :
    (∫ z, f (z+t) ∂normal) = ∫ z, likelihood t z*f z ∂normal := by
  rw [← integral_map (by fun_prop : AEMeasurable (fun z : ℝ ↦ z+t) normal)
    hf.aestronglyMeasurable, gaussianReal_map_add_const, zero_add]
  rw [integral_gaussianReal_eq_integral_smul (by norm_num : (1:ℝ≥0) ≠ 0),
    integral_gaussianReal_eq_integral_smul (by norm_num : (1:ℝ≥0) ≠ 0)]
  simp only [smul_eq_mul,density_shift t,mul_assoc]

noncomputable def moment (b : ℝ → ℝ) (n : ℕ) (t : ℝ) :=
  ∫ z, b z*(z^n*exp (t*z)) ∂gaussianReal 0 1

noncomputable def risk (g : ℝ → ℝ) (a : ℝ) :=
  ∫ z, (g (a+z)-a)^2 ∂gaussianReal 0 1

theorem moment_int {b : ℝ → ℝ} (hm : Measurable b) {B : ℝ} (hb : ∀ z, |b z| ≤ B)
    (n : ℕ) (t : ℝ) : Integrable (fun z ↦ b z*(z^n*exp (t*z))) normal := by
  have base : Integrable (fun z : ℝ ↦ z^n*exp (t*z)) normal :=
    integrable_pow_mul_exp_of_mem_interior_integrableExpSet (X := id) (v := t)
      (μ := gaussianReal 0 1) (by simp) n
  exact base.bdd_mul hm.aestronglyMeasurable ⟨B,hb⟩

theorem risk_shift {g : ℝ → ℝ} (hm : Measurable g) (c t B : ℝ)
    (hb : ∀ z, |g (c+z)-c| ≤ B) :
    let e := fun z ↦ g (c+z)-c
    risk g (c+t) = exp (-t^2/2)*
      (moment (fun z ↦ (e z)^2) 0 t - 2*t*moment e 0 t)+t^2 := by
  let e := fun z ↦ g (c+z)-c
  have me : Measurable e := (hm.comp (measurable_const.add measurable_id)).sub_const c
  have m2 : Measurable (fun z ↦ (e z)^2) := me.pow_const 2
  have b2 z : |(e z)^2| ≤ B^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp (hb z)).1 (abs_le.mp (hb z)).2
  have I1 : Integrable (fun z ↦ e z*exp (t*z)) normal := by
    simpa using moment_int me hb 0 t
  have I2 : Integrable (fun z ↦ (e z)^2*exp (t*z)) normal := by
    simpa using moment_int m2 b2 0 t
  have IE : Integrable (fun z ↦ exp (t*z)) normal := integrable_exp_mul_gaussianReal t
  have E : (∫ z, exp (t*z) ∂normal) = exp (t^2/2) := by
    simpa [mgf] using congrFun (mgf_fun_id_gaussianReal (μ := 0) (v := 1)) t
  have shifted := shifted_expectation t (f := fun z ↦ (e z-t)^2) (by fun_prop)
  change risk g (c+t) = exp (-t^2/2)*(moment (fun z ↦ (e z)^2) 0 t-2*t*moment e 0 t)+t^2
  have eq : risk g (c+t) = ∫ z, likelihood t z*(e z-t)^2 ∂normal := by
    rw [← shifted,risk]
    congr 1
    funext z
    dsimp [e]
    rw [show c+(z+t) = c+t+z by ring]
    ring
  rw [eq]
  have poly (z) : likelihood t z*(e z-t)^2 = exp (-t^2/2)*
      (((e z)^2*exp (t*z)-2*t*(e z*exp (t*z)))+t^2*exp (t*z)) := by
    rw [likelihood,show t*z-t^2/2 = -t^2/2+t*z by ring,Real.exp_add]
    ring
  simp_rw [poly]
  have IA : Integrable (fun z ↦ (e z)^2*exp (t*z)-2*t*(e z*exp (t*z))) normal :=
    I2.sub (I1.const_mul (2*t))
  rw [integral_const_mul,integral_add IA (IE.const_mul (t^2)),
    integral_sub I2 (I1.const_mul (2*t)), integral_const_mul, integral_const_mul,E]
  unfold moment
  simp only [pow_zero,one_mul]
  have inv : exp (-t^2/2)*exp (t^2/2) = 1 := by rw [← exp_add]; ring_nf; simp
  linear_combination t^2*inv

theorem risk_has_derivatives {g : ℝ → ℝ} (hm : Measurable g) (c B : ℝ)
    (hb : ∀ z, |g (c+z)-c| ≤ B) :
    let e := fun z ↦ g (c+z)-c
    let A := moment (fun z ↦ (e z)^2)
    let C := moment e
    HasDerivAt (risk g) (A 1 0 - 2*C 0 0) c ∧
      HasDerivAt (deriv (risk g)) (A 2 0-A 0 0-4*C 1 0+2) c := by
  let e := fun z ↦ g (c+z)-c
  let A := moment (fun z ↦ (e z)^2)
  let C := moment e
  have me : Measurable e := (hm.comp (measurable_const.add measurable_id)).sub_const c
  have b2 z : |(e z)^2| ≤ B^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp (hb z)).1 (abs_le.mp (hb z)).2
  have hA n t : HasDerivAt (A n) (A (n+1) t) t :=
    signed_moment_deriv (me.pow_const 2) _ b2 n t
  have hC n t : HasDerivAt (C n) (C (n+1) t) t := signed_moment_deriv me B hb n t
  let E := fun t : ℝ ↦ exp (-t^2/2)
  let P := fun t ↦ A 0 t-2*t*C 0 t
  let Q := fun t ↦ A 1 t-2*C 0 t-2*t*C 1 t
  have hE t : HasDerivAt E (-t*E t) t := by
    convert ((hasDerivAt_pow 2 t).neg.div_const 2).exp using 1
    dsimp [E]
    ring
  have hP t : HasDerivAt P (Q t) t := by
    convert (hA 0 t).sub ((((hasDerivAt_id t).const_mul 2).mul (hC 0 t))) using 1
    dsimp [Q]
    ring
  have hQ t : HasDerivAt Q (A 2 t-4*C 1 t-2*t*C 2 t) t := by
    convert ((hA 1 t).sub ((hC 0 t).const_mul 2)).sub
      (((hasDerivAt_id t).const_mul 2).mul (hC 1 t)) using 1
    dsimp
    ring
  let D := fun t ↦ -t*E t*P t+E t*Q t+2*t
  have eq : (fun t ↦ risk g (c+t)) = fun t ↦ E t*P t+t^2 :=
    funext fun t ↦ risk_shift hm c t B hb
  have rd (t : ℝ) : HasDerivAt (fun u ↦ risk g (c+u)) (D t) t := by
    rw [eq]
    convert ((hE t).mul (hP t)).add (hasDerivAt_pow 2 t) using 1
    dsimp [D]
    ring
  have rd' (a : ℝ) : HasDerivAt (risk g) (D (a-c)) a := by
    have h := (rd (a-c)).comp a ((hasDerivAt_id a).sub_const c)
    simpa [Function.comp_def,add_sub_cancel] using h
  have deq : deriv (risk g) = fun x ↦ D (x-c) := funext fun a ↦ (rd' a).deriv
  constructor
  · simpa [D,E,Q,C,A,e] using rd' c
  · rw [deq]
    have v := (((hasDerivAt_id (0:ℝ)).neg.mul (hE 0)).mul (hP 0)).add ((hE 0).mul (hQ 0))
    have h := v.add ((hasDerivAt_id (0:ℝ)).const_mul 2)
    have HD : HasDerivAt D (A 2 0-A 0 0-4*C 1 0+2) 0 := by
      convert h using 1
      dsimp [E,P,Q]
      simp
      ring
    have t := (hasDerivAt_id c).sub_const c
    have hdc : HasDerivAt D (A 2 0-A 0 0-4*C 1 0+2) (id c-c) := by simpa using HD
    simpa [Function.comp_def] using hdc.comp (h := fun x : ℝ ↦ x-c) c t

theorem risk_derivatives {g : ℝ → ℝ} (hm : Measurable g) (c B : ℝ)
    (hb : ∀ z, |g (c+z)-c| ≤ B) :
    let e := fun z ↦ g (c+z)-c
    let A := moment (fun z ↦ (e z)^2)
    let C := moment e
    deriv (risk g) c = A 1 0 - 2*C 0 0 ∧
      deriv (deriv (risk g)) c = A 2 0-A 0 0-4*C 1 0+2 := by
  have D := risk_has_derivatives hm c B hb
  exact ⟨D.1.deriv,D.2.deriv⟩

end Witsenhausen
