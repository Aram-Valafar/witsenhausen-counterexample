import Discharge.CenterTable.Data
import Discharge.CrossBounds
import Discharge.Normal
import Discharge.Incident

/-! Proof of `Mesh.Verified D.w` (3 leaves: `mesh.hats`, `mesh.mass`, `mesh.base`).
Uses a zero-`erfc` elementary lower bound on the Gaussian hat integral:
`phi((m+t)/5) + phi((m-t)/5) ≥ 2 * phi(m/5) * (1 - t^2/50) * (1 + m^2*t^2/1250)`,
integrated in closed form on `[0, 1/64]`, then checked on all 1344 half-sites by `decide +kernel`. -/

open MeasureTheory ProbabilityTheory Real Set intervalIntegral
open Witsenhausen.Anchor
open Witsenhausen.Anchor.Mesh
open Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.Fix
open Witsenhausen.Anchor.Discharge.CrossBounds

namespace Witsenhausen.Anchor.Discharge.CenterTable

/-! ### Elementary `cosh` quadratic lower bound -/

private theorem two_add_sq_le_exp_add_exp_neg (z : ℝ) : 2 + z ^ 2 ≤ exp z + exp (-z) := by
  suffices ∀ x : ℝ, 0 ≤ x → 2 + x ^ 2 ≤ exp x + exp (-x) by
    rcases le_total 0 z with h | h
    · exact this z h
    · have := this (-z) (by linarith)
      rw [neg_sq, neg_neg, add_comm (exp (-z))] at this
      exact this
  intro x hx
  have h1 : ∀ y : ℝ, 0 ≤ y → 0 ≤ exp y - exp (-y) - 2 * y := fun y hy => by
    have := nonneg_of_deriv (f := fun t => exp t - exp (-t) - 2 * t)
      (fun t => by
        have d1 := Real.hasDerivAt_exp t
        have d2 := (Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)
        have d3 := (hasDerivAt_id' t).const_mul (2 : ℝ)
        simpa [mul_comm] using (d1.sub d2).sub d3)
      (by norm_num)
      (fun t _ => by
        have hp := exp_pos t
        have he : exp (-t) = (exp t)⁻¹ := exp_neg t
        rw [he]
        have hsq := sq_nonneg (exp t - 1)
        have hmul : 0 ≤ (exp t - 1) ^ 2 / exp t := div_nonneg hsq hp.le
        have hid : (exp t - 1) ^ 2 / exp t = exp t + (exp t)⁻¹ - 2 := by field_simp; ring
        linarith) hy
    exact this
  have h2 := nonneg_of_deriv (f := fun t => exp t + exp (-t) - (2 + t ^ 2))
    (f' := fun t => exp t - exp (-t) - 2 * t)
    (fun t => by
      have d1 := Real.hasDerivAt_exp t
      have d2 := (Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)
      have d3 := (hasDerivAt_const t (2 : ℝ)).add (hasDerivAt_pow 2 t)
      convert (d1.add d2).sub d3 using 1; norm_num; ring)
    (by norm_num)
    (fun t ht => h1 t ht) hx
  linarith

/-! ### Exact hat integral lower bound -/

private theorem continuous_source_pdf : Continuous (gaussianPDFReal 0 25) := by
  have heq : gaussianPDFReal 0 25 = fun u => phi 0 * exp (-((5⁻¹ * u) ^ 2 / 2)) / 5 := by
    funext u; rw [source_pdf, phi_exp]
  rw [heq]; fun_prop

private theorem hat_integral_ge (m : ℝ) :
    phi (m / 5) / 320 *
      (1228799 / 1228800 + (511999 / 257698037760000000 : ℝ) * (128 * m) ^ 2) ≤
    ∫ u, max (1 - 64 * |u - m|) 0 ∂source := by
  let f : ℝ → ℝ := fun u => gaussianPDFReal 0 25 u * max (1 - 64 * |u - m|) 0
  have hf_cont : Continuous f :=
    continuous_source_pdf.mul ((continuous_const.sub (continuous_const.mul (continuous_abs.comp (continuous_id.sub continuous_const)))).max continuous_const)
  have hf_int : Integrable f := by
    refine (integrable_gaussianPDFReal 0 25).mono'
      hf_cont.aestronglyMeasurable (.of_forall fun u => ?_)
    have hp := gaussianPDFReal_nonneg 0 25 u
    have hm0 : 0 ≤ max (1 - 64 * |u - m|) 0 := le_max_right _ _
    have hm1 : max (1 - 64 * |u - m|) 0 ≤ 1 := max_le (by linarith [abs_nonneg (u - m)]) zero_le_one
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg hp hm0)]
    exact mul_le_of_le_one_right hp hm1
  have heq : ∫ u, max (1 - 64 * |u - m|) 0 ∂source = ∫ u, f u := by
    rw [source, integral_gaussianReal_eq_integral_smul (by norm_num)]
    rfl
  rw [heq]
  have hf_nn : ∀ u, 0 ≤ f u := fun u =>
    mul_nonneg (gaussianPDFReal_nonneg 0 25 u) (le_max_right _ _)
  have hsub : ∫ u in Ioc (m - 1 / 64) (m + 1 / 64), f u ≤ ∫ u, f u :=
    setIntegral_le_integral hf_int (.of_forall hf_nn)
  refine le_trans ?_ hsub
  rw [← intervalIntegral.integral_of_le (by linarith : m - 1 / 64 ≤ m + 1 / 64)]
  have hshift : ∫ u in (m - 1 / 64)..(m + 1 / 64), f u =
      ∫ t in (-(1 / 64) : ℝ)..(1 / 64), f (t + m) := by
    have := intervalIntegral.integral_comp_add_right f m (a := -(1 / 64)) (b := 1 / 64)
    convert this.symm using 2 <;> ring
  rw [hshift]
  have hcont : Continuous (fun t => f (t + m)) := hf_cont.comp (continuous_id.add continuous_const)
  have hsplit := intervalIntegral.integral_add_adjacent_intervals
    (μ := volume) (a := -(1 / 64)) (b := 0) (c := 1 / 64)
    (hcont.intervalIntegrable _ _) (hcont.intervalIntegrable _ _)
  rw [← hsplit]
  have hneg : ∫ t in (-(1 / 64) : ℝ)..0, f (t + m) = ∫ t in (0 : ℝ)..(1 / 64), f (-t + m) := by
    have := intervalIntegral.integral_comp_neg (fun t => f (t + m)) (a := 0) (b := 1 / 64)
    simpa only [neg_zero] using this.symm
  have hcont_neg : Continuous (fun t => f (-t + m)) :=
    hf_cont.comp (continuous_neg.add continuous_const)
  rw [hneg, ← intervalIntegral.integral_add (hcont_neg.intervalIntegrable _ _)
    (hcont.intervalIntegrable _ _)]
  let g : ℝ → ℝ := fun t =>
    (2 * phi (m / 5) / 5) * (1 - 64 * t) *
      (1 + (m ^ 2 / 1250 - 1 / 50) * t ^ 2 - (m ^ 2 / 62500) * t ^ 4)
  have hle : ∫ t in (0 : ℝ)..(1 / 64), g t ≤ ∫ t in (0 : ℝ)..(1 / 64), (f (-t + m) + f (t + m)) := by
    apply intervalIntegral.integral_mono_on (by norm_num)
      ((by unfold g; fun_prop : Continuous g).intervalIntegrable _ _)
      ((hcont_neg.add hcont).intervalIntegrable _ _)
    intro t ht
    obtain ⟨ht0, ht1⟩ := ht
    have habs1 : |-t + m - m| = t := by
      rw [show -t + m - m = -t by ring, abs_neg, abs_of_nonneg ht0]
    have habs2 : |t + m - m| = t := by
      rw [add_sub_cancel_right, abs_of_nonneg ht0]
    have hhat : max (1 - 64 * t) 0 = 1 - 64 * t := max_eq_left (by linarith)
    have hpdf : ∀ x : ℝ, gaussianPDFReal 0 25 x = phi (x / 5) / 5 := fun x => by
      rw [source_pdf]; ring_nf
    simp only [f, hpdf, habs1, habs2, hhat]
    have hsum : phi ((-t + m) / 5) + phi ((t + m) / 5) =
        phi (m / 5) * exp (-(t ^ 2 / 50)) * (exp (m * t / 25) + exp (-(m * t / 25))) := by
      rw [phi_exp ((-t + m) / 5), phi_exp ((t + m) / 5), phi_exp (m / 5)]
      rw [mul_add, mul_assoc, mul_assoc, ← exp_add, ← exp_add,
          mul_assoc (phi 0), mul_assoc (phi 0), ← exp_add, ← exp_add]
      congr 1 <;> (congr 2; ring)
    have hexp1 : 1 - t ^ 2 / 50 ≤ exp (-(t ^ 2 / 50)) := by
      linarith [Real.add_one_le_exp (-(t ^ 2 / 50))]
    have hexp2 : 2 + (m * t / 25) ^ 2 ≤ exp (m * t / 25) + exp (-(m * t / 25)) :=
      two_add_sq_le_exp_add_exp_neg (m * t / 25)
    have hprod : 2 * (1 - t ^ 2 / 50) * (1 + m ^ 2 * t ^ 2 / 1250) ≤
        exp (-(t ^ 2 / 50)) * (exp (m * t / 25) + exp (-(m * t / 25))) := by
      have h1nn : 0 ≤ 1 - t ^ 2 / 50 := by nlinarith
      have h2nn : 0 ≤ 2 + (m * t / 25) ^ 2 := by positivity
      have hm := mul_le_mul hexp1 hexp2 h2nn (exp_pos _).le
      linarith [show (1 - t ^ 2 / 50) * (2 + (m * t / 25) ^ 2) =
          2 * (1 - t ^ 2 / 50) * (1 + m ^ 2 * t ^ 2 / 1250) by ring]
    have hphi := (phi_pos (m / 5)).le
    have h164 : 0 ≤ 1 - 64 * t := by linarith
    have hstep := mul_le_mul_of_nonneg_left hprod hphi
    have hrhs : phi ((-t + m) / 5) / 5 * (1 - 64 * t) + phi ((t + m) / 5) / 5 * (1 - 64 * t) =
        (phi ((-t + m) / 5) + phi ((t + m) / 5)) / 5 * (1 - 64 * t) := by ring
    rw [hrhs, hsum]
    have hg_eq : g t = (phi (m / 5) * (2 * (1 - t ^ 2 / 50) * (1 + m ^ 2 * t ^ 2 / 1250))) / 5 *
        (1 - 64 * t) := by unfold g; ring
    rw [hg_eq, mul_assoc (phi (m / 5))]
    exact mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right hstep (by norm_num)) h164
  refine le_trans ?_ hle
  have hpoly : ∫ t in (0 : ℝ)..(1 / 64), g t =
      phi (m / 5) / 320 *
        (1228799 / 1228800 + (511999 / 257698037760000000 : ℝ) * (128 * m) ^ 2) := by
    let G : ℝ → ℝ := fun t =>
      (2 * phi (m / 5) / 5) *
        (t - 32 * t ^ 2 + (m ^ 2 / 1250 - 1 / 50) * (t ^ 3 / 3 - 16 * t ^ 4) -
          (m ^ 2 / 62500) * (t ^ 5 / 5 - 32 * t ^ 6 / 3))
    have hderiv : ∀ t ∈ uIcc (0 : ℝ) (1 / 64), HasDerivAt G (g t) t := fun t _ => by
      have hd : HasDerivAt G
          ((2 * phi (m / 5) / 5) *
            ((1 - 32 * (2 * t ^ 1)) +
              (m ^ 2 / 1250 - 1 / 50) * (3 * t ^ 2 / 3 - 16 * (4 * t ^ 3)) -
              (m ^ 2 / 62500) * (5 * t ^ 4 / 5 - 32 * (6 * t ^ 5) / 3))) t := by
        unfold G
        refine HasDerivAt.const_mul _ ?_
        refine HasDerivAt.sub (HasDerivAt.add ?_ ?_) ?_
        · exact (hasDerivAt_id' t).sub ((hasDerivAt_pow 2 t).const_mul 32)
        · exact HasDerivAt.const_mul _ (((hasDerivAt_pow 3 t).div_const 3).sub
            ((hasDerivAt_pow 4 t).const_mul 16))
        · exact HasDerivAt.const_mul _ (((hasDerivAt_pow 5 t).div_const 5).sub
            (((hasDerivAt_pow 6 t).const_mul 32).div_const 3))
      convert hd using 1
      unfold g; ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv
      ((by unfold g; fun_prop : Continuous g).intervalIntegrable _ _)]
    unfold G; ring
  exact hpoly.ge

/-! ### Pure `ℕ` kernel checker for all 1344 half-sites -/

def hatLbHalf (k : ℕ) : ℕ :=
  let s := Nat.mul (Nat.add (Nat.mul 2 k) 1) (Nat.add (Nat.mul 2 k) 1)
  let yUp := cdiv (Nat.mul s N1) 819200
  let eDn := nexpNegDn yUp
  let facDn := Nat.add (Nat.div (Nat.mul 1228799 N1) 1228800)
    (Nat.div (Nat.mul (Nat.mul 511999 s) N1) 257698037760000000)
  Nat.shiftRight (Nat.div (nmulDn (nmulDn PL0 eDn) facDn) 320) 11

private def checkHatsAux : ℕ → Bool
  | 0 => true
  | k + 1 => Nat.ble (massHalf k) (hatLbHalf k) && checkHatsAux k

private theorem checkHats_ok : checkHatsAux 1344 = true := by decide +kernel

private theorem checkHats_sound {n k : ℕ} (h : checkHatsAux n = true) (hk : k < n) :
    massHalf k ≤ hatLbHalf k := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [checkHatsAux, Bool.and_eq_true, Nat.ble_eq] at h
    rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
    · exact ih h.2 hlt
    · exact h.1

private theorem hatLbHalf_sound (k : ℕ) :
    (hatLbHalf k : ℝ) / 2 ^ 29 ≤
    phi (((2 * (k : ℝ) + 1) / 128) / 5) / 320 *
      (1228799 / 1228800 +
        (511999 / 257698037760000000 : ℝ) * (128 * ((2 * (k : ℝ) + 1) / 128)) ^ 2) := by
  set s : ℕ := (2 * k + 1) * (2 * k + 1)
  set yUp : ℕ := cdiv (s * N1) 819200
  set eDn : ℕ := nexpNegDn yUp
  set facDn : ℕ := (1228799 * N1) / 1228800 + (511999 * s * N1) / 257698037760000000
  have hs_real : (s : ℝ) = (128 * ((2 * (k : ℝ) + 1) / 128)) ^ 2 := by
    simp only [s]; push_cast; ring
  have hy : (((2 * (k : ℝ) + 1) / 128) / 5) ^ 2 / 2 ≤ val (yUp : ℤ) := by
    have hc := val_cdiv_ge (s * N1) (d := 819200) (by norm_num)
    have hdiv := div_le_div_of_nonneg_right hc (by positivity : (0 : ℝ) ≤ 2 ^ 40)
    have hval : ((s * N1 : ℕ) : ℝ) / (819200 : ℕ) / 2 ^ 40 = (((2 * (k : ℝ) + 1) / 128) / 5) ^ 2 / 2 := by
      simp only [N1, s]; push_cast; ring
    rw [hval] at hdiv
    simpa only [val, yUp, Int.cast_natCast] using hdiv
  have he : val (eDn : ℤ) ≤ exp (-((((2 * (k : ℝ) + 1) / 128) / 5) ^ 2 / 2)) :=
    (nexpNegDn_le yUp).trans (exp_le_exp.mpr (neg_le_neg hy))
  have hphi_le : val (nmulDn PL0 eDn : ℤ) ≤ phi (((2 * (k : ℝ) + 1) / 128) / 5) := by
    rw [phi_exp]
    exact (nmulDn_le PL0 eDn).trans
      (mul_le_mul PL0_le he (val_nat_nonneg eDn) (phi_pos 0).le)
  have hfac : val (facDn : ℤ) ≤
      1228799 / 1228800 + (511999 / 257698037760000000 : ℝ) * (s : ℝ) := by
    have h1 := div_le_div_of_nonneg_right
      (val_ndiv_le (1228799 * N1) (d := 1228800) (by norm_num)) (by positivity : (0 : ℝ) ≤ 2 ^ 40)
    have h2 := div_le_div_of_nonneg_right
      (val_ndiv_le (511999 * s * N1) (d := 257698037760000000) (by norm_num)) (by positivity : (0 : ℝ) ≤ 2 ^ 40)
    have hv1 : ((1228799 * N1 : ℕ) : ℝ) / (1228800 : ℕ) / 2 ^ 40 = 1228799 / 1228800 := by
      simp only [N1]; push_cast; norm_num
    have hv2 : ((511999 * s * N1 : ℕ) : ℝ) / (257698037760000000 : ℕ) / 2 ^ 40 =
        (511999 / 257698037760000000 : ℝ) * (s : ℝ) := by
      simp only [N1]; push_cast; ring
    rw [hv1] at h1; rw [hv2] at h2
    have hadd : val (facDn : ℤ) =
        (((1228799 * N1) / 1228800 : ℕ) : ℝ) / 2 ^ 40 +
        (((511999 * s * N1) / 257698037760000000 : ℕ) : ℝ) / 2 ^ 40 := by
      rw [val, Int.cast_natCast]; simp only [facDn, Nat.cast_add]; ring
    linarith
  have hmul : val (nmulDn (nmulDn PL0 eDn) facDn : ℤ) ≤
      phi (((2 * (k : ℝ) + 1) / 128) / 5) *
        (1228799 / 1228800 + (511999 / 257698037760000000 : ℝ) * (s : ℝ)) :=
    (nmulDn_le _ _).trans (mul_le_mul hphi_le hfac (val_nat_nonneg facDn) (phi_pos _).le)
  have hdiv : val (((nmulDn (nmulDn PL0 eDn) facDn) / 320 : ℕ) : ℤ) ≤
      val (nmulDn (nmulDn PL0 eDn) facDn : ℤ) / 320 := by
    have := div_le_div_of_nonneg_right
      (val_ndiv_le (nmulDn (nmulDn PL0 eDn) facDn) (d := 320) (by norm_num))
      (by positivity : (0 : ℝ) ≤ 2 ^ 40)
    rw [val, val, Int.cast_natCast, Int.cast_natCast]
    push_cast at this; linarith
  have hsr : ((hatLbHalf k : ℕ) : ℝ) / 2 ^ 29 ≤
      val (((nmulDn (nmulDn PL0 eDn) facDn) / 320 : ℕ) : ℤ) := by
    have hq : hatLbHalf k = ((nmulDn (nmulDn PL0 eDn) facDn) / 320) / 2048 := by
      change ((nmulDn (nmulDn PL0 eDn) facDn) / 320) >>> 11 = _
      rw [Nat.shiftRight_eq_div_pow]
    rw [hq, val, Int.cast_natCast]
    have hle : ((nmulDn (nmulDn PL0 eDn) facDn / 320 / 2048 : ℕ) : ℝ) * 2048 ≤
        ((nmulDn (nmulDn PL0 eDn) facDn / 320 : ℕ) : ℝ) := by
      exact_mod_cast Nat.div_mul_le_self _ 2048
    linarith
  rw [← hs_real]
  linarith [div_le_div_of_nonneg_right hmul (by norm_num : (0 : ℝ) ≤ 320)]

private theorem hat_integral_symm (j : ℤ) :
    ∫ u, hat (-1 - j) u ∂source = ∫ u, hat j u ∂source := by
  have hx : x (-1 - j) = -x j := by unfold x; push_cast; ring
  have h1 : (fun u => hat (-1 - j) u) = fun u => hat j (-u) := by
    funext u; unfold hat; rw [hx]
    have : |u - -x j| = |-u - x j| := by rw [← abs_neg]; congr 1; ring
    rw [this]
  rw [h1, source, integral_gaussianReal_eq_integral_smul (by norm_num),
      integral_gaussianReal_eq_integral_smul (by norm_num)]
  have h2 := (Measure.measurePreserving_neg (volume : Measure ℝ)).integral_comp
    (MeasurableEquiv.neg ℝ).measurableEmbedding (fun u => gaussianPDFReal 0 25 u • hat j u)
  rw [← h2]
  congr 1; funext u
  rw [smul_eq_mul, smul_eq_mul, source_pdf, source_pdf]
  have : 5⁻¹ * -u = -(5⁻¹ * u) := by ring
  rw [this, phi_neg]

/-! ### Sum of weights via `decide +kernel` -/

private def sumMassHalf : ℕ → ℕ → ℕ
  | 0, acc => acc
  | k + 1, acc => sumMassHalf k (acc + massHalf k)

private theorem sumMassHalf_eq : sumMassHalf 1344 0 = 268427619 := by decide +kernel

private theorem sumMassHalf_spec (n acc : ℕ) :
    sumMassHalf n acc = acc + ∑ k ∈ Finset.range n, massHalf k := by
  induction n generalizing acc with
  | zero => simp [sumMassHalf]
  | succ n ih =>
    rw [sumMassHalf, ih, Finset.sum_range_succ]
    omega

private theorem sum_sites_w : (∑ j ∈ sites, (D.w j : ℝ)) = 536855238 := by
  have hsplit : sites = Finset.Icc (-1344 : ℤ) (-1) ∪ Finset.Icc (0 : ℤ) 1343 := by
    ext j; simp only [sites, Finset.mem_Icc, Finset.mem_union]; omega
  have hdisj : Disjoint (Finset.Icc (-1344 : ℤ) (-1)) (Finset.Icc (0 : ℤ) 1343) := by
    rw [Finset.disjoint_left]; intro j h1 h2
    simp only [Finset.mem_Icc] at h1 h2; omega
  rw [hsplit, Finset.sum_union hdisj]
  have hpos : ∑ j ∈ Finset.Icc (0 : ℤ) 1343, (D.w j : ℝ) =
      ∑ k ∈ Finset.range 1344, (massHalf k : ℝ) := by
    refine Finset.sum_bij (fun (j : ℤ) _ => j.toNat) ?_ ?_ ?_ ?_
    · intro j hj; simp only [Finset.mem_Icc] at hj; simp only [Finset.mem_range]; omega
    · intro a ha b hb hab; simp only [Finset.mem_Icc] at ha hb; dsimp only at hab; omega
    · intro k hk; simp only [Finset.mem_range] at hk
      exact ⟨(k : ℤ), by simp only [Finset.mem_Icc]; omega, by simp⟩
    · intro j hj
      simp only [Finset.mem_Icc] at hj
      have hlt : (j + 1344).toNat < 2688 := by omega
      have hge : ¬((j + 1344).toNat < 1344) := by omega
      have hsub : (j + 1344).toNat - 1344 = j.toNat := by omega
      show ((if h : (j + 1344).toNat < 2688 then massAt ⟨(j + 1344).toNat, h⟩ else 0 : ℕ) : ℝ) = _
      rw [dif_pos hlt]
      simp only [massAt, Nat.blt_eq, Nat.sub_eq, if_neg hge, hsub]
  have hneg : ∑ j ∈ Finset.Icc (-1344 : ℤ) (-1), (D.w j : ℝ) =
      ∑ k ∈ Finset.range 1344, (massHalf k : ℝ) := by
    refine Finset.sum_bij (fun (j : ℤ) _ => (-1 - j).toNat) ?_ ?_ ?_ ?_
    · intro j hj; simp only [Finset.mem_Icc] at hj; simp only [Finset.mem_range]; omega
    · intro a ha b hb hab; simp only [Finset.mem_Icc] at ha hb; dsimp only at hab; omega
    · intro k hk; simp only [Finset.mem_range] at hk
      exact ⟨-1 - (k : ℤ), by simp only [Finset.mem_Icc]; omega, by dsimp only; omega⟩
    · intro j hj
      simp only [Finset.mem_Icc] at hj
      have hlt : (j + 1344).toNat < 2688 := by omega
      have hlt2 : (j + 1344).toNat < 1344 := by omega
      have hsub : 1343 - (j + 1344).toNat = (-1 - j).toNat := by omega
      show ((if h : (j + 1344).toNat < 2688 then massAt ⟨(j + 1344).toNat, h⟩ else 0 : ℕ) : ℝ) = _
      rw [dif_pos hlt]
      simp only [massAt, Nat.blt_eq, Nat.sub_eq, if_pos hlt2, hsub]
  rw [hpos, hneg]
  have hsum' : (∑ k ∈ Finset.range 1344, massHalf k) = 268427619 := by
    have h1 := (sumMassHalf_spec 1344 0).symm.trans sumMassHalf_eq
    omega
  have hcast : (∑ k ∈ Finset.range 1344, (massHalf k : ℝ)) = 268427619 := by
    have hns : (∑ k ∈ Finset.range 1344, (massHalf k : ℝ)) =
        ((∑ k ∈ Finset.range 1344, massHalf k : ℕ) : ℝ) := (Nat.cast_sum _ _).symm
    rw [hns, hsum']; norm_num
  linarith

/-! ### Exported theorem: `Mesh.Verified D.w` (3 leaves!) -/

theorem mesh_verified : Mesh.Verified D.w where
  hats := by
    intro j hj
    simp only [sites, Finset.mem_Icc] at hj
    have hlt : (j + 1344).toNat < 2688 := by omega
    rcases le_or_gt (0 : ℤ) j with h0 | h0
    · set k : ℕ := j.toNat
      have hk : k < 1344 := by omega
      have hjk : (j : ℝ) = (k : ℝ) := by exact_mod_cast (Int.toNat_of_nonneg h0).symm
      have hw : D.w j = massHalf k := by
        show (if h : (j + 1344).toNat < 2688 then massAt ⟨(j + 1344).toNat, h⟩ else 0) = _
        rw [dif_pos hlt]
        have hge : ¬((j + 1344).toNat < 1344) := by omega
        have hsub : (j + 1344).toNat - 1344 = k := by omega
        simp only [massAt, Nat.blt_eq, Nat.sub_eq, if_neg hge, hsub]
      rw [weight, hw]
      have h1 : (massHalf k : ℝ) / 2 ^ 29 ≤ (hatLbHalf k : ℝ) / 2 ^ 29 :=
        div_le_div_of_nonneg_right (by exact_mod_cast checkHats_sound checkHats_ok hk) (by positivity)
      refine h1.trans ((hatLbHalf_sound k).trans ?_)
      have hxm : x j = (2 * (k : ℝ) + 1) / 128 := by unfold x; rw [hjk]
      simpa only [hat, hxm] using hat_integral_ge ((2 * (k : ℝ) + 1) / 128)
    · set k : ℕ := (-1 - j).toNat
      have hk : k < 1344 := by omega
      have hjk : ((-1 - j : ℤ) : ℝ) = (k : ℝ) := by
        exact_mod_cast (Int.toNat_of_nonneg (by omega : 0 ≤ -1 - j)).symm
      have hw : D.w j = massHalf k := by
        show (if h : (j + 1344).toNat < 2688 then massAt ⟨(j + 1344).toNat, h⟩ else 0) = _
        rw [dif_pos hlt]
        have hlt2 : (j + 1344).toNat < 1344 := by omega
        have hsub : 1343 - (j + 1344).toNat = k := by omega
        simp only [massAt, Nat.blt_eq, Nat.sub_eq, if_pos hlt2, hsub]
      rw [weight, hw, ← hat_integral_symm j]
      have h1 : (massHalf k : ℝ) / 2 ^ 29 ≤ (hatLbHalf k : ℝ) / 2 ^ 29 :=
        div_le_div_of_nonneg_right (by exact_mod_cast checkHats_sound checkHats_ok hk) (by positivity)
      refine h1.trans ((hatLbHalf_sound k).trans ?_)
      have hxm : x (-1 - j) = (2 * (k : ℝ) + 1) / 128 := by unfold x; rw [hjk]
      simpa only [hat, hxm] using hat_integral_ge ((2 * (k : ℝ) + 1) / 128)
  mass := by
    have hsum : ∑ j ∈ sites, weight D.w j = 536855238 / 2 ^ 29 := by
      simp only [weight, ← Finset.sum_div, sum_sites_w]
    rw [hsum]; norm_num
  base := by
    have hsum : ∑ j ∈ sites, weight D.w j = 536855238 / 2 ^ 29 := by
      simp only [weight, ← Finset.sum_div, sum_sites_w]
    rw [hsum]; norm_num [baseline, centerDebit, sourceDebit]

end Witsenhausen.Anchor.Discharge.CenterTable
