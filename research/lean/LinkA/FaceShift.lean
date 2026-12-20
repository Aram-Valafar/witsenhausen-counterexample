import LinkA.Panels
open MeasureTheory ProbabilityTheory Real
namespace Witsenhausen

private noncomputable abbrev N := gaussianReal 0 1

private theorem bounded_integral {e : ℝ → ℝ} (me : Measurable e) {B : ℝ} (be : ∀ z, |e z| ≤ B) :
    Integrable e N := by simpa using moment_int me be 0 0

private theorem b_sq {e : ℝ → ℝ} {B : ℝ} (be : ∀ z, |e z| ≤ B) (z : ℝ) : |(e z)^2| ≤ B^2 := by
  rw [abs_of_nonneg (sq_nonneg _)]
  exact sq_le_sq' (abs_le.mp (be z)).1 (abs_le.mp (be z)).2

private theorem face_rhs_int {e : ℝ → ℝ} (me : Measurable e) {B : ℝ} (be : ∀ z, |e z| ≤ B)
    (t : ℝ) : Integrable (fun z ↦ likelihood t z*((e z)^2-2*t*e z)) N := by
  have m : Measurable (fun z ↦ (e z)^2-2*t*e z) := (me.pow_const 2).sub (measurable_const.mul me)
  have b z : |(e z)^2-2*t*e z| ≤ B^2+|2*t| *B := (abs_sub _ _).trans (add_le_add (b_sq be z)
    (by rw [abs_mul]; exact mul_le_mul_of_nonneg_left (be z) (abs_nonneg _)))
  have h := (moment_int m b 0 t).const_mul (exp (-(t^2/2)))
  convert h using 1
  funext z
  simp [likelihood,exp_sub,exp_neg]
  ring

theorem face_expansion {e : ℝ → ℝ} (me : Measurable e) {B : ℝ} (be : ∀ z, |e z| ≤ B)
    (t : ℝ) :
    (∫ z, likelihood t z*((e z)^2-2*t*e z) ∂N) =
      (∫ z, (e z)^2 ∂N)+t*psi e+t^2*faceCurvature e t := by
  have a := bounded_integral (me.pow_const 2) (b_sq be)
  have b : Integrable (fun z ↦ z*(e z)^2) N := by simpa [mul_comm] using moment_int (me.pow_const 2) (b_sq be) 1 0
  have d : Integrable (fun z ↦ z*(e z)^2-2*e z) N := b.sub ((bounded_integral me be).const_mul 2)
  have p : Integrable (fun z ↦ (e z)^2+t*(z*(e z)^2-2*e z)) N := a.add (d.const_mul t)
  simp_rw [shift_face t]
  rw [integral_add p ((curvature_integrable me be t).const_mul (t^2)),
    integral_add a (d.const_mul t),integral_const_mul,integral_const_mul]
  rfl

/-- Full two-sided identity, including the reflected left curvature at -t.
This statement holds before imposing stationarity or looking up a table row. -/
theorem risk_face_expansion {g : ℝ → ℝ} (hg : Measurable g) {B : ℝ} (bg : ∀ y, |g y| ≤ B)
    (c t : ℝ) :
    risk g (c+t) = risk g c+t*(psi (rightError g c)-psi (leftError g c))+
      t^2*(1+faceCurvature (rightError g c) t+faceCurvature (leftError g c) (-t)) := by
  let r := rightError g c
  let l := leftError g c
  let e := fun z ↦ g (c+z)-c
  have mr : Measurable r := ((hg.comp (measurable_const.add measurable_id)).sub_const c).max measurable_const
  have ml : Measurable l := (measurable_const.sub (hg.comp (measurable_const.sub measurable_id))).max measurable_const
  have me : Measurable e := (hg.comp (measurable_const.add measurable_id)).sub_const c
  have bound s : |g s-c| ≤ B+|c| := (abs_sub _ _).trans (add_le_add_right (bg _) _)
  have br z : |r z| ≤ B+|c| := by
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((le_abs_self _).trans (bound _)) ((abs_nonneg _).trans (bound c))
  have bl z : |l z| ≤ B+|c| := by
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((neg_le_abs _).trans (bound (c-z)) |> (by simpa [l,leftError,neg_sub] using ·))
      ((abs_nonneg _).trans (bound c))
  let int := fun (u : ℝ) (f : ℝ → ℝ) z ↦ likelihood u z*((f z)^2-2*u*f z)
  have lref := normal_reflection (f := int (-t) l) (by dsimp [int,likelihood]; fun_prop)
  have eref := normal_reflection (f := fun z ↦ (l z)^2) (ml.pow_const 2)
  have likelihood_ref z : likelihood (-t) (-z) = likelihood t z := by dsimp [likelihood]; ring_nf
  have e_split z : int t e z = int t r z+int (-t) l (-z) := by
    dsimp only [int]
    rw [likelihood_ref]
    dsimp [e,r,l,rightError,leftError]
    rw [sub_neg_eq_add]
    rcases le_total (g (c+z)) c with h | h
    · rw [max_eq_right (sub_nonpos.mpr h),max_eq_left (sub_nonneg.mpr h)]; ring
    · rw [max_eq_left (sub_nonneg.mpr h),max_eq_right (sub_nonpos.mpr h)]; ring
  have li := face_rhs_int ml bl (-t)
  have negint : Integrable (fun z ↦ int (-t) l (-z)) N := by
    have mp : MeasurePreserving (fun z : ℝ ↦ -z) N N :=
      ⟨by fun_prop,by rw [gaussianReal_map_neg,neg_zero]⟩
    exact (mp.integrable_comp (by dsimp [int,likelihood]; fun_prop)).mpr li
  have integrate (u : ℝ) (f : ℝ → ℝ) (m : Measurable f) (b' : ∀ z, |f z| ≤ B+|c|) :=
    face_expansion m b' u
  have ss : (∫ z, int t e z ∂N) = (∫ z, int t r z ∂N)+(∫ z, int (-t) l z ∂N) := by
    simp_rw [e_split]
    rw [integral_add (face_rhs_int mr br t) negint,lref]
  have hbase := shifted_expectation t (f := fun z ↦ (e z-t)^2) (by fun_prop)
  have sqE : risk g (c+t) = ∫ z, likelihood t z*(e z-t)^2 ∂N := by
    rw [←hbase,risk]
    congr 1
    funext z
    dsimp [e]; rw [show c+(z+t)=c+t+z by ring]; ring
  have L : (∫ z, likelihood t z ∂N) = 1 := by simpa using (shifted_expectation t (f := fun _ ↦ (1:ℝ)) measurable_const).symm
  have LI : Integrable (likelihood t) N := by
    have a := (integrable_exp_mul_gaussianReal t (μ := 0) (v := 1)).const_mul (exp (-(t^2/2)))
    convert a using 1
    funext z; simp [likelihood,exp_sub,exp_neg]; ring
  have inv z : likelihood t z*(e z-t)^2 = int t e z+t^2*likelihood t z := by dsimp [int]; ring
  simp_rw [inv] at sqE
  rw [integral_add (face_rhs_int me (fun z ↦ bound (c+z)) t) (LI.const_mul _),
    integral_const_mul,L,mul_one,ss] at sqE
  have eSum := (physical_face_moments hg c _ (fun z ↦ bound (c+z))).1
  have enL : (∫ z, (l z)^2 ∂N) = faceEnergy (faceL g c) c := by
    rw [←eref]; simp [l,leftError,faceL,faceEnergy]
  have rE := integrate t r mr br
  have lE := integrate (-t) l ml bl
  change (∫ z, int t r z ∂N) = _ at rE
  change (∫ z, int (-t) l z ∂N) = _ at lE
  change _ = risk g c+t*(psi r-psi l)+t^2*(1+faceCurvature r t+faceCurvature l (-t))
  change (∫ z, (r z)^2 ∂N)+faceEnergy (faceL g c) c = _ at eSum
  rw [rE,lE,enL] at sqE
  linarith

end Witsenhausen
