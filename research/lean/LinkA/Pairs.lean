import LinkA.Tilts
import LinkA.Binary
open MeasureTheory ProbabilityTheory Real
namespace Witsenhausen

private noncomputable abbrev normal := gaussianReal 0 1

def faceR (g : ℝ → ℝ) (c y : ℝ) := max (g y-c) 0
def faceL (g : ℝ → ℝ) (c y : ℝ) := max (c-g y) 0

/-- These definitions use physical observations; the Gaussian translation to
the left or right center is part of the proof. -/
noncomputable def faceEnergy (f : ℝ → ℝ) (c : ℝ) :=
  ∫ z, (f (c+z))^2 ∂gaussianReal 0 1

theorem binary_pair_price {g : ℝ → ℝ} (meas : Measurable g) {B d lam : ℝ}
    (bound : ∀ y, |g y| ≤ B) (c : ℝ) (hd : 0 < d) (hlam : 0 < lam) :
    let ρ := fun z ↦ lam*likelihood d z
    let q := fun z ↦ d*ρ z/(1+ρ z)
    let u := fun z ↦ faceR g c (c+z)
    let v := fun z ↦ faceL g (c+d) (c+z)
    (∫ z, d*q z ∂normal) +
      (∫ z, (u z-q z)^2+ρ z*(v z-(d-q z))^2 ∂normal) ≤
      faceEnergy (faceR g c) c+lam*faceEnergy (faceL g (c+d)) (c+d) := by
  let ρ := fun z ↦ lam*likelihood d z
  let q := fun z ↦ d*ρ z/(1+ρ z)
  let u := fun z ↦ faceR g c (c+z)
  let v := fun z ↦ faceL g (c+d) (c+z)
  have rp z : 0 < ρ z := mul_pos hlam (exp_pos _)
  have qp z : 0 ≤ q z := div_nonneg (mul_nonneg hd.le (rp z).le) (by linarith [rp z])
  have qd z : q z ≤ d := (div_le_iff₀ (by linarith [rp z])).mpr (by linarith)
  have rq z : q z = ρ z*(d-q z) := by
    dsimp only [q]
    field_simp [show 1+ρ z ≠ 0 by linarith [rp z]]
    ring
  have mq : Measurable q := by dsimp [q,ρ,likelihood]; fun_prop
  have mu : Measurable u := by dsimp [u,faceR]; fun_prop
  have mv : Measurable v := by dsimp [v,faceL]; fun_prop
  have rest (z) : 0 ≤ u z+v z-d := by
    dsimp [u,v,faceR,faceL]
    linarith [le_max_left (g (c+z)-c) 0,le_max_left (c+d-g (c+z)) 0]
  have pp z : d*q z+((u z-q z)^2+ρ z*(v z-(d-q z))^2) ≤ (u z)^2+ρ z*(v z)^2 := by
    linarith [binary_residual (u z) (v z) d (ρ z) (q z) (rq z),mul_nonneg (qp z) (rest z)]
  have uniform {f : ℝ → ℝ} (mf : Measurable f) {b : ℝ} (h : ∀ z, |f z| ≤ b) :
      Integrable f normal := (integrable_const b).mono' mf.aestronglyMeasurable (Filter.Eventually.of_forall h)
  have bU z : |u z| ≤ B+|c| := by
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((le_abs_self _).trans ((abs_sub _ _).trans (add_le_add_right (bound _) _)))
      (add_nonneg ((abs_nonneg _).trans (bound 0)) (abs_nonneg _))
  have bV z : |v z| ≤ |c+d|+B := by
    rw [abs_of_nonneg (le_max_right _ _)]
    exact max_le ((le_abs_self _).trans ((abs_sub _ _).trans (add_le_add_left (bound _) _)))
      (add_nonneg (abs_nonneg _) ((abs_nonneg _).trans (bound 0)))
  have sqbound {a b : ℝ} (h : |a| ≤ b) : |a^2| ≤ b^2 := by
    rw [abs_of_nonneg (sq_nonneg _)]
    exact sq_le_sq' (abs_le.mp h).1 (abs_le.mp h).2
  have Ir : Integrable ρ normal := by
    have h := (integrable_exp_mul_gaussianReal (μ := 0) (v := 1) d).const_mul (lam*exp (-d^2/2))
    convert h using 1
    ext z
    dsimp [ρ,likelihood]
    rw [show d*z-d^2/2 = -d^2/2+d*z by ring,exp_add]
    ring
  have weighted {f : ℝ → ℝ} (mf : Measurable f) {b : ℝ} (h : ∀ z, |f z| ≤ b) :
      Integrable (fun z ↦ ρ z*f z) normal := by
    simpa only [mul_comm] using Ir.bdd_mul mf.aestronglyMeasurable ⟨b,h⟩
  have qb z : |q z| ≤ d := by simpa [abs_of_nonneg (qp z)] using qd z
  have qdb z : |d-q z| ≤ d := by rw [abs_of_nonneg (sub_nonneg.mpr (qd z))]; linarith [qp z]
  have Iq := (uniform mq qb).const_mul d
  have Iu := uniform (mu.pow_const 2) (fun z ↦ sqbound (bU z))
  have Iv := weighted (mv.pow_const 2) (fun z ↦ sqbound (bV z))
  have a := uniform ((mu.sub mq).pow_const 2) (fun z ↦ sqbound ((abs_sub _ _).trans
    (add_le_add (bU z) (qb z))))
  have b := weighted ((mv.sub (measurable_const.sub mq)).pow_const 2) (fun z ↦ sqbound
    ((abs_sub _ _).trans (add_le_add (bV z) (qdb z))))
  have Iab : Integrable (fun z ↦ (u z-q z)^2+ρ z*(v z-(d-q z))^2) normal := a.add b
  have price := integral_mono (Iq.add Iab) (Iu.add Iv) pp
  simp only [Pi.add_apply, integral_add Iq Iab, integral_add Iu Iv] at price
  have shift := shifted_expectation d (f := fun z ↦ (v z)^2) (mv.pow_const 2)
  have vv : lam*faceEnergy (faceL g (c+d)) (c+d) = ∫ z, ρ z*(v z)^2 ∂normal := by
    change _ = ∫ z, lam*likelihood d z*(v z)^2 ∂normal
    simp_rw [mul_assoc,integral_const_mul,← shift]
    dsimp [faceEnergy,v]
    simp only [add_assoc,add_comm d]
  change _ ≤ faceEnergy (faceR g c) c+lam*faceEnergy (faceL g (c+d)) (c+d)
  rw [vv]
  exact price

/-- Exclusion of an integer gap from the two facing prices. Each hypothesis
is local to this gap. The curvature charge and summed face charges compete
for the same residual, so only their maximum can be taken. -/
theorem exclude_pair {baseline residual rightPart leftPart tag pR pL lam top : ℝ}
    (hlam : 0 ≤ lam) (hsplit : rightPart+lam*leftPart ≤ residual)
    (r : pR ≤ rightPart) (l : pL ≤ leftPart) (h : tag ≤ residual)
    (forbid : top < baseline+max tag (pR+lam*pL)) :
    ¬ baseline+residual ≤ top := by
  have charge := (add_le_add r (mul_le_mul_of_nonneg_left l hlam)).trans hsplit
  linarith [max_le h charge]

theorem failed_curvature_price {F ε I β residual : ℝ} (hb : 0 < β)
    (failed : F < -ε) (paid : I ≤ F+β*residual) : (I+ε)/β ≤ residual :=
  (div_le_iff₀ hb).mpr (by linarith)

end Witsenhausen
