import LinkA.Transfer
import Mathlib.Analysis.SpecialFunctions.Gaussian.PoissonSummation

open Real MeasureTheory ProbabilityTheory Finset
open scoped NNReal ENNReal BigOperators

namespace Witsenhausen

private theorem tail_series {q : ℝ} (hq : 0 < q) (hlt : q < 1) :
    let f := fun n : ℤ ↦ q^(n.natAbs^2)
    Summable f ∧ ∑' n, f n ≤ 1+2*q/(1-q^3) := by
  let t := fun n : ℕ ↦ q^((n+1)^2)
  have less : q^3 < 1 := pow_lt_one₀ hq.le hlt (by decide)
  have dom (n : ℕ) : t n ≤ q*(q^3)^n := by
    simp only [t, ← pow_mul, ← pow_succ']
    apply pow_le_pow_of_le_one hq.le hlt.le
    have h : n ≤ n^2 := Nat.le_self_pow (by decide : 2 ≠ 0) n
    nlinarith
  have S := (summable_geometric_of_lt_one (pow_nonneg hq.le 3) less).mul_left q
  have s : Summable t := Summable.of_nonneg_of_le (fun _ ↦ pow_nonneg hq.le _) dom S
  have bound := s.tsum_le_tsum dom S
  rw [tsum_mul_left,tsum_geometric_of_lt_one (pow_nonneg hq.le 3) less,← div_eq_mul_inv] at bound
  let f := fun n : ℤ ↦ q^(n.natAbs^2)
  have pos (n : ℕ) : f ((n:ℤ)+1) = t n := rfl
  have neg (n : ℕ) : f (-((n:ℤ)+1)) = t n := by
    change q^((-((n:ℤ)+1)).natAbs^2) = _
    rw [Int.natAbs_neg]
    rfl
  have sp : Summable (fun n : ℕ ↦ f ((n:ℤ)+1)) := by simpa only [pos] using s
  have sn : Summable (fun n : ℕ ↦ f (-((n:ℤ)+1))) := by simpa only [neg] using s
  refine ⟨Summable.of_add_one_of_neg_add_one sp sn,?_⟩
  change (∑' n, f n) ≤ _
  rw [tsum_of_add_one_of_neg_add_one sp sn]
  simp only [pos, neg, show f 0 = 1 by simp [f]]
  rw [mul_div_assoc]
  linarith

/-- Uniform in the offset. The oscillatory Fourier coefficients have absolute
value q^(n²), and pairing positive and negative integers gives the tail. -/
theorem wrapped_bound {a : ℝ} (ha : 0 < a) (y : ℝ) :
    (1/Real.sqrt a)*(∑' n : ℤ, Real.exp (-π/a*((n:ℝ)-y)^2)) ≤
      1+2*Real.exp (-π*a)/(1-(Real.exp (-π*a))^3) := by
  let q := Real.exp (-π*a)
  have hq : 0 < q := Real.exp_pos _
  have hlt : q < 1 := Real.exp_lt_one_iff.mpr (by nlinarith [mul_pos Real.pi_pos ha])
  obtain ⟨summ,bound⟩ := tail_series hq hlt
  let v := fun n : ℤ ↦ Complex.exp (-(π:ℂ)*a*n^2+2*(π:ℂ)*(Complex.I*y)*n)
  have vnorm (n : ℤ) : ‖v n‖ = q^(n.natAbs^2) := by
    rw [← Real.exp_nat_mul]
    dsimp [v]
    rw [Complex.norm_exp]
    congr 1
    push_cast
    simp [Complex.add_re,Complex.mul_re,Complex.mul_im,sq]
    ring
  have ns : Summable (fun n ↦ ‖v n‖) := by simpa only [vnorm] using summ
  have nb := norm_tsum_le_tsum_norm ns
  simp_rw [vnorm] at nb
  have jac := Complex.tsum_exp_neg_quadratic (a := (a:ℂ)) (by simpa) (Complex.I*y)
  change (∑' n, v n) = _ at jac
  have arg (n : ℤ) : -(π:ℂ)/a*((n:ℂ)+Complex.I*(Complex.I*y))^2 =
      ((-π/a*((n:ℝ)-y)^2 : ℝ) : ℂ) := by
    push_cast
    rw [← mul_assoc, Complex.I_mul_I]
    ring
  simp_rw [arg,← Complex.ofReal_exp,← Complex.ofReal_tsum] at jac
  have H : (∑' n, v n) = ((1/Real.sqrt a * (∑' n : ℤ, Real.exp (-π/a*((n:ℝ)-y)^2)) : ℝ) : ℂ) := by
    rw [Real.sqrt_eq_rpow]
    simpa only [Complex.ofReal_mul,Complex.ofReal_div,Complex.ofReal_one,
      Complex.ofReal_cpow ha.le,Complex.ofReal_ofNat] using jac
  rw [H,Complex.norm_real,Real.norm_eq_abs] at nb
  exact (le_abs_self _).trans (nb.trans bound)

private theorem lattice_summable {a : ℝ} (ha : 0 < a) (y : ℝ) :
    Summable fun n : ℤ ↦ Real.exp (-π/a*((n:ℝ)-y)^2) := by
  let q := Real.exp (-π/(2*a))
  have hpos : 0 < π/a := div_pos pi_pos ha
  have hq : q < 1 := Real.exp_lt_one_iff.mpr (div_neg_of_neg_of_pos (neg_lt_zero.mpr pi_pos) (by positivity))
  have S := (tail_series (Real.exp_pos _) hq).1.mul_left (Real.exp (π/a*y^2))
  apply Summable.of_nonneg_of_le (fun _ ↦ (Real.exp_pos _).le) _ S
  intro n
  dsimp only [q]
  rw [← Real.exp_nat_mul,← Real.exp_add,Real.exp_le_exp]
  push_cast
  rw [Int.cast_natAbs, Int.cast_abs, sq_abs]
  have := mul_nonneg hpos.le (sq_nonneg ((n:ℝ)-2*y))
  field_simp at this ⊢
  nlinarith [mul_nonneg pi_pos.le (sq_nonneg ((n:ℝ)-2*y))]

private theorem pdf_product (z x : ℝ) :
    gaussianPDFReal 0 (2499/100) z * gaussianPDFReal z (1/100) x =
    gaussianPDFReal 0 25 x * gaussianPDFReal (2499*x/2500) (2499/250000) z := by
  have combine (a b u v : ℝ) (ha : 0 ≤ a) :
      (√a)⁻¹*Real.exp u*((√b)⁻¹*Real.exp v) = (√(a*b))⁻¹*Real.exp (u+v) := by
    rw [Real.sqrt_mul ha, Real.exp_add,mul_inv_rev]
    ring
  unfold gaussianPDFReal
  push_cast
  simp only [sub_zero]
  rw [combine _ _ _ _ (by positivity), combine _ _ _ _ (by positivity)]
  have hnorm : 2*π*(2499/100)*(2*π*(1/100)) = 2*π*25*(2*π*(2499/250000)) := by ring
  rw [hnorm]
  congr 2
  ring

/-- The source replay only has to supply upper bounds for the finite atom
weights and one scalar normalization. The offsets range over the full real line. -/
theorem density_bound_from_words (I : Finset ℤ) (w : ℤ → ℝ) (D : ℝ)
    (hD : 0 ≤ D)
    (cell : ∀ j ∈ I, w j ≤ D*(1/8)*gaussianPDFReal 0 (2499/100) (j/8))
    (cap : let q := Real.exp (-π*(2*π*(2499/250000)/(1/8)^2))
           D*(1+2*q/(1-q^3)) ≤ 1) (x : ℝ) :
    ∑ j ∈ I, w j*gaussianPDFReal ((j:ℝ)/8) (1/100) x ≤ gaussianPDFReal 0 25 x := by
  let a := 2*π*(2499/250000)/(1/8)^2
  let y := 8*2499*x/2500
  have ha : 0 < a := by dsimp [a]; positivity
  have norm : (1/8 : ℝ)*(Real.sqrt (2*π*(2499/250000)))⁻¹ = 1/Real.sqrt a := by
    dsimp [a]
    rw [Real.sqrt_div (by positivity),Real.sqrt_sq (by positivity)]
    field_simp
  have atNode (j : ℤ) : (1/8:ℝ)*gaussianPDFReal (2499*x/2500) (2499/250000) (j/8) =
      (1/Real.sqrt a)*Real.exp (-π/a*((j:ℝ)-y)^2) := by
    unfold gaussianPDFReal
    push_cast
    rw [← mul_assoc,norm]
    congr 2
    dsimp [a,y]
    field_simp
  have one (j : ℤ) (hj : j ∈ I) :
      w j*gaussianPDFReal ((j:ℝ)/8) (1/100) x ≤
      (D*gaussianPDFReal 0 25 x)*(1/Real.sqrt a)*Real.exp (-π/a*((j:ℝ)-y)^2) := by
    apply (mul_le_mul_of_nonneg_right (cell _ hj) (gaussianPDFReal_nonneg _ _ _)).trans_eq
    rw [mul_assoc, pdf_product, ← mul_assoc, mul_right_comm D (1/8) (gaussianPDFReal 0 25 x),
      mul_assoc, atNode,← mul_assoc]
  calc
    _ ≤ _ := Finset.sum_le_sum one
    _ = (D*gaussianPDFReal 0 25 x) * ((1/Real.sqrt a)*
        ∑ j ∈ I, Real.exp (-π/a*((j:ℝ)-y)^2)) := by rw [← mul_sum,mul_assoc]
    _ ≤ (D*gaussianPDFReal 0 25 x) * (1+2*Real.exp (-π*a)/(1-(Real.exp (-π*a))^3)) := by
      apply mul_le_mul_of_nonneg_left _ (mul_nonneg hD (gaussianPDFReal_nonneg _ _ _))
      apply le_trans _ (wrapped_bound ha y)
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      exact (lattice_summable ha y).sum_le_tsum I (fun _ _ ↦ (Real.exp_pos _).le)
    _ ≤ _ := by
      rw [mul_right_comm]
      exact le_trans (mul_le_mul_of_nonneg_right cap (gaussianPDFReal_nonneg _ _ _)) (by simp)

end Witsenhausen
