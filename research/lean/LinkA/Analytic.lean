import LinkA.Binary
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

open Finset Set
open scoped BigOperators

namespace Witsenhausen

theorem likelihood_expansion (t z : ℝ) :
    likelihood t z = 1+t*K t z ∧ likelihood t z = 1+t*z+t^2*H t z := by
  by_cases h : t = 0
  · subst t
    simp [likelihood]
  · simp only [K,H,if_neg h]
    constructor <;> field_simp <;> ring

/-- The right-face part of the expansion before reflection and integration. -/
theorem shift_face (t z e : ℝ) :
    likelihood t z*(e^2-2*t*e) =
      e^2+t*(z*e^2-2*e)+t^2*(H t z*e^2-2*K t z*e) := by
  obtain ⟨hk, hh⟩ := likelihood_expansion t z
  linear_combination e^2*hh - 2*t*e*hk

theorem side_price {H K β ν z D N e : ℝ} (he : 0 ≤ e) (hd : 0 < D)
    (hD : D ≤ H+β+ν*z) (hN : K+ν ≤ N) :
    -N^2/D ≤ (H+β+ν*z)*e^2-2*(K+ν)*e := by
  apply (div_le_iff₀ hd).2
  nlinarith [sq_nonneg (D*e-N),
    mul_nonneg (mul_nonneg (sub_nonneg.mpr hD) (sq_nonneg e)) hd.le,
    mul_nonneg (mul_nonneg (sub_nonneg.mpr hN) he) hd.le]

theorem side_capped {a k D N e E : ℝ} (h : 0 ≤ e) (he : e ≤ E)
    (hD : D ≤ a) (hN : max k 0 ≤ N) :
    -2*N*E - max (-D) 0 * E^2 ≤ a*e^2-2*k*e := by
  have hN' := le_trans (le_max_right _ _) hN
  have hk := le_trans (le_max_left _ _) hN
  have h₁ : 0 ≤ max (-D) 0 := le_max_right _ _
  have h₂ : -D ≤ max (-D) 0 := le_max_left _ _
  have hsq := mul_nonneg (sub_nonneg.mpr he) (show 0 ≤ E+e by linarith)
  nlinarith [mul_nonneg (sub_nonneg.mpr hD) (sq_nonneg e),
    mul_nonneg (show 0 ≤ D+max (-D) 0 by linarith) (sq_nonneg e),
    mul_nonneg h₁ (show 0 ≤ E^2-e^2 by nlinarith only [hsq]),
    mul_nonneg hN' (sub_nonneg.mpr he), mul_nonneg (sub_nonneg.mpr hk) h]

theorem displacement_price (d t b : ℝ) (hb : 0 ≤ b) :
    b*d^2/(1+25*b) ≤ (d-t)^2/25+b*t^2 := by
  apply (div_le_iff₀ (by linarith : 0 < 1+25*b)).2
  nlinarith [sq_nonneg ((1+25*b)*t-d)]

/-- Common Gaussian density factors cancel in posterior weights. -/
noncomputable def atom (p s y : ℝ) := p*Real.exp (s*y-s^2/2)

theorem atom_deriv (p s y : ℝ) : HasDerivAt (atom p s) (s * atom p s y) y := by
  have h := ((((hasDerivAt_id y).const_mul s).sub_const (s^2/2)).exp).const_mul p
  convert h using 1
  simp [atom]
  ring

/-- Differentiation of the finite posterior itself, for any positive normalizer.
The right-hand side is the posterior second moment minus its squared mean. -/
theorem posterior_deriv {ι : Type*} (I : Finset ι) (p s : ι → ℝ) (y : ℝ)
    (h : (∑ i ∈ I, atom (p i) (s i) y) ≠ 0) :
    let D := fun x ↦ ∑ i ∈ I, atom (p i) (s i) x
    let M := fun x ↦ ∑ i ∈ I, s i * atom (p i) (s i) x
    HasDerivAt (fun x ↦ M x/D x)
      ((∑ i ∈ I, (s i)^2*atom (p i) (s i) y)/D y-(M y/D y)^2) y := by
  dsimp only
  have hd := HasDerivAt.fun_sum (u := I) (fun i _ ↦ atom_deriv (p i) (s i) y)
  have hn := HasDerivAt.fun_sum (u := I) (fun i _ ↦ (atom_deriv (p i) (s i) y).const_mul (s i))
  convert hn.div hd h using 1
  simp_rw [← mul_assoc, ← sq]
  field_simp

theorem reweight_total {ι : Type*} (I : Finset ι) (p r b : ι → ℝ) (η : ℝ)
    (balance : ∑ i ∈ I, p i*b i = ∑ i ∈ I, p i*r i) :
    ∑ i ∈ I, p i*((1-η)*r i+η*b i) = ∑ i ∈ I, p i*r i := by
  simp_rw [show ∀ i, p i*((1-η)*r i+η*b i) =
    (1-η)*(p i*r i)+η*(p i*b i) by intro i; ring]
  rw [sum_add_distrib, ← mul_sum, ← mul_sum, balance]
  ring

theorem ode_square {z ν δ e : ℝ} (h : 0 < δ) :
    -1+2*δ/((z+ν)^2+δ) ≤ 1+(((z+ν)^2+δ)/2)*e^2-2*(z+ν)*e := by
  have hd : 0 < (z+ν)^2+δ := by positivity
  suffices hh : 2*δ/((z+ν)^2+δ) ≤ 2+(((z+ν)^2+δ)/2)*e^2-2*(z+ν)*e by linarith
  apply (div_le_iff₀ hd).2
  nlinarith [sq_nonneg (((z+ν)^2+δ)*e-2*(z+ν))]

/-- Green-function comparison proved by differentiating a scalar concomitant.
The initial derivative is zero at the stationary center. -/
theorem ode_displacement {t ν β C : ℝ} (ht : 0 ≤ t)
    (r v acc G g : ℝ → ℝ) (hr : ∀ x, HasDerivAt r (v x) x)
    (hv : ∀ x, HasDerivAt v (acc x) x) (hG : ∀ x, HasDerivAt G (g x) x)
    (hg : ∀ x, HasDerivAt g (-2*ν*g x-2*β*G x) x)
    (G₀ : G 0 = 0) (g₀ : g 0 = 1) (v₀ : v 0 = 0)
    (pos : ∀ x ∈ Set.Icc 0 t, 0 ≤ g x)
    (forcing : ∀ x ∈ Set.Icc 0 t, 2*C ≤ acc x+2*ν*v x+2*β*r x) :
    2*(C-β*r 0)*G t ≤ v t := by
  let f := fun x ↦ g (t-x)*v x-2*β*G (t-x)*r x+2*C*G (t-x)
  have df (x : ℝ) : HasDerivAt f
      (g (t-x)*(acc x+2*ν*v x+2*β*r x-2*C)) x := by
    have h := (hasDerivAt_id x).const_sub t
    have a := (hg (t-x)).comp x h
    have b := (hG (t-x)).comp x h
    convert (((a.mul (hv x)).sub ((b.const_mul (2*β)).mul (hr x))).add (b.const_mul (2*C))) using 1
    dsimp [f]
    ring
  have m : MonotoneOn f (Set.Icc 0 t) := monotoneOn_of_deriv_nonneg (convex_Icc 0 t)
    (fun x _ ↦ (df x).continuousAt.continuousWithinAt)
    (fun x _ ↦ (df x).differentiableAt.differentiableWithinAt) (by
      intro x hx
      have h := interior_subset hx
      rw [(df x).deriv]
      exact mul_nonneg (pos _ ⟨by linarith [h.2], by linarith [h.1]⟩) (sub_nonneg.mpr (forcing _ h)))
  have := m (left_mem_Icc.mpr ht) (right_mem_Icc.mpr ht) ht
  simp [f,G₀,g₀,v₀] at this
  linarith

/-- Explicit impulse response for the underdamped gate. -/
theorem sine_displacement {t ν β C : ℝ} (ht : 0 ≤ t) (under : 0 < 2*β-ν^2)
    (r v acc : ℝ → ℝ) (hr : ∀ x, HasDerivAt r (v x) x)
    (hv : ∀ x, HasDerivAt v (acc x) x) (v₀ : v 0 = 0)
    (forcing : ∀ x ∈ Set.Icc 0 t, 2*C ≤ acc x+2*ν*v x+2*β*r x)
    (pos : ∀ x ∈ Set.Icc 0 t, 0 ≤ Real.cos (Real.sqrt (2*β-ν^2)*x)-
      ν*Real.sin (Real.sqrt (2*β-ν^2)*x)/Real.sqrt (2*β-ν^2)) :
    2*(C-β*r 0)*(Real.exp (-ν*t)*Real.sin (Real.sqrt (2*β-ν^2)*t)/
      Real.sqrt (2*β-ν^2)) ≤ v t := by
  let ω := Real.sqrt (2*β-ν^2)
  let E := fun x : ℝ ↦ Real.exp (-ν*x)
  let S := fun x : ℝ ↦ Real.sin (ω*x)
  let K := fun x : ℝ ↦ Real.cos (ω*x)
  let G := fun x ↦ E x*S x/ω
  let g := fun x ↦ E x*(K x-ν*S x/ω)
  have hω : ω ≠ 0 := (Real.sqrt_pos.mpr under).ne'
  have hω₂ : ω^2 = 2*β-ν^2 := Real.sq_sqrt under.le
  have e x : HasDerivAt E (E x*(-ν)) x := by
    simpa [E] using ((hasDerivAt_id x).const_mul (-ν)).exp
  have s x : HasDerivAt S (K x*ω) x := by
    simpa [S,K] using ((hasDerivAt_id x).const_mul ω).sin
  have k x : HasDerivAt K (-S x*ω) x := by
    simpa [S,K] using ((hasDerivAt_id x).const_mul ω).cos
  have hG x : HasDerivAt G (g x) x := by
    convert ((e x).mul (s x)).div_const ω using 1
    change E x*(K x-ν*S x/ω) = _
    field_simp
    ring
  have hg x : HasDerivAt g (-2*ν*g x-2*β*G x) x := by
    convert (e x).mul ((k x).sub (((s x).const_mul ν).div_const ω)) using 1
    change -2*ν*(E x*(K x-ν*S x/ω))-2*β*(E x*S x/ω) = _
    simp only [Pi.sub_apply]
    field_simp
    linear_combination E x*S x*hω₂
  exact ode_displacement ht r v acc G g hr hv hG hg (by simp [G,E,S])
    (by simp [g,E,S,K]) v₀ (fun x hx ↦ mul_nonneg (Real.exp_pos _).le (pos _ hx)) forcing

theorem best_response_chord {r : ℝ → ℝ} {x c t : ℝ}
    (best : (c+t-x)^2/25+r (c+t) ≤ (c-x)^2/25+r c) :
    t^2+25*(r (c+t)-r c) ≤ 2*(x-c)*t := by linarith

theorem best_response_slope {r : ℝ → ℝ} {x s d : ℝ} (hd : HasDerivAt r d s)
    (best : ∀ a, (s-x)^2/25+r s ≤ (a-x)^2/25+r a) :
    d = 2*(x-s)/25 := by
  have hm : IsLocalMin (fun a ↦ (a-x)^2/25+r a) s := Filter.Eventually.of_forall best
  have h := (((((hasDerivAt_id s).sub_const x).pow 2).div_const 25).add hd)
  have heq : deriv (fun a ↦ (a-x)^2/25+r a) s = _ := h.deriv
  have eq := heq.symm.trans hm.deriv_eq_zero
  dsimp at eq
  linarith

end Witsenhausen
