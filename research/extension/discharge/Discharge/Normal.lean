import AnchorStageH
import Discharge.Tail

/-! Gaussian probabilities of the problem as values of the standard normal tail `Q`,
and certified rational bounds for `Q` from continued-fraction convergents. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set Filter Topology

theorem phi_neg (x : ℝ) : phi (-x) = phi x := by
    rw [phi_exp, phi_exp x, neg_sq]

theorem noise_real_eq (s : Set ℝ) : noise.real s = ∫ x in s, phi x := by
    rw [measureReal_def, gaussianReal_apply_eq_integral 0 one_ne_zero s, ENNReal.toReal_ofReal]
    · rfl
    · exact integral_nonneg fun x => (phi_pos x).le

theorem noise_Ioi (t : ℝ) : noise.real (Ioi t) = Q t := noise_real_eq _

theorem noise_Iic_neg (t : ℝ) : noise.real (Iic (-t)) = Q t := by
    rw [noise_real_eq, Q, ← integral_comp_neg_Ioi]
    simp only [phi_neg]

theorem noise_Iio_neg (t : ℝ) : noise.real (Iio (-t)) = Q t := by
    haveI := noAtoms_gaussianReal (μ := 0) (v := 1) one_ne_zero
    rw [measureReal_congr Iio_ae_eq_Iic, noise_Iic_neg]

theorem Q_zero : Q 0 = 1/2 := by
    have h := integral_comp_abs (f := phi)
    simp only [phi_abs] at h
    have one : ∫ x, phi x = 1 := integral_gaussianPDFReal_eq_one 0 one_ne_zero
    rw [Q]
    linarith

/-- The source density is the standard one rescaled by five. -/
theorem source_pdf (x : ℝ) : gaussianPDFReal 0 25 x = phi (5⁻¹ * x) / 5 := by
    have h := gaussianPDFReal_inv_mul (μ := 0) (v := 1) (c := 5) (by norm_num) x
    have e : (⟨(5:ℝ)^2, sq_nonneg _⟩ * 1 : NNReal) = 25 := by
        ext
        norm_num
    rw [mul_zero, e] at h
    rw [phi, h]
    norm_num

theorem source_real_eq (s : Set ℝ) : source.real s = ∫ x in s, gaussianPDFReal 0 25 x := by
    rw [measureReal_def, gaussianReal_apply_eq_integral 0 (by norm_num) s, ENNReal.toReal_ofReal]
    exact integral_nonneg fun x => gaussianPDFReal_nonneg 0 25 x

theorem source_Ioi (t : ℝ) : source.real (Ioi t) = Q (t/5) := by
    rw [source_real_eq]
    simp only [source_pdf]
    rw [integral_div, integral_comp_mul_left_Ioi phi t (by norm_num : (0:ℝ) < 5⁻¹), Q]
    rw [smul_eq_mul, inv_inv, div_eq_inv_mul t]
    ring

theorem survival_eq (t : ℝ) : survival t = Q (t/5) := source_Ioi t

theorem source_Ioo {a b : ℝ} (h : a < b) : source.real (Ioo a b) = Q (a/5) - Q (b/5) := by
    haveI := noAtoms_gaussianReal (μ := 0) (v := 25) (by norm_num)
    have u := measureReal_union (μ := source)
        (disjoint_left.mpr fun _ hx hx' => absurd hx.2 (not_lt.mpr hx')) measurableSet_Ici
        (s₁ := Ioo a b) (s₂ := Ici b)
    rw [Ioo_union_Ici_eq_Ioi h, ← measureReal_congr (Ioi_ae_eq_Ici (a := b)), source_Ioi,
        source_Ioi] at u
    linarith

theorem mass_eq {a b : ℝ} (h : a < b) : Shape.mass a b = Q (a/5) - Q (b/5) := source_Ioo h

/-! Numeric bounds from one convergent. `R` lists the coefficients of
`D - x N`, which must be nonnegative so that `N/D ≤ 1/x`. -/

theorem cf_aux {N D R : List ℝ} {t : ℝ} (ht : 0 < t)
        (hN : ∀ a ∈ N, 0 ≤ a) (hDc : ∀ a ∈ D, 0 ≤ a) (hR : ∀ a ∈ R, 0 ≤ a)
        (hDt : 0 < pe D t) (hDR : ∀ x, pe D x - x * pe N x = pe R x) :
        (∀ x, t ≤ x → 0 < pe D x) ∧ (∀ x, t ≤ x → 0 ≤ pe N x ∧ x * pe N x ≤ pe D x) := by
    refine ⟨fun x hx => hDt.trans_le (pe_mono hDc ht.le hx), fun x hx => ⟨?_, ?_⟩⟩
    · exact pe_nonneg hN (ht.le.trans hx)
    · have := pe_nonneg hR (ht.le.trans hx)
      linarith [hDR x]

theorem Q_le_of {N D R : List ℝ} {t c E U : ℝ} (ht : 0 < t)
        (hN : ∀ a ∈ N, 0 ≤ a) (hDc : ∀ a ∈ D, 0 ≤ a) (hR : ∀ a ∈ R, 0 ≤ a)
        (hDt : 0 < pe D t) (hDR : ∀ x, pe D x - x * pe N x = pe R x)
        (hid : ∀ x, x * pe N x * pe D x - (pe (pd N) x * pe D x - pe N x * pe (pd D) x) -
            pe D x ^ 2 = c) (hc : 0 ≤ c)
        (hE : Real.exp (-(t^2/2)) ≤ E) (hU : 0.398942281 * E * pe N t / pe D t ≤ U) :
        Q t ≤ U := by
    obtain ⟨d, n⟩ := cf_aux ht hN hDc hR hDt hDR
    refine (Q_le_ratio ht d n hid hc).trans (le_trans ?_ hU)
    rw [phi_exp]
    have := (n t le_rfl).1
    gcongr
    exact phi_zero_lt.le

theorem le_Q_of {N D R : List ℝ} {t c E L : ℝ} (ht : 0 < t)
        (hN : ∀ a ∈ N, 0 ≤ a) (hDc : ∀ a ∈ D, 0 ≤ a) (hR : ∀ a ∈ R, 0 ≤ a)
        (hDt : 0 < pe D t) (hDR : ∀ x, pe D x - x * pe N x = pe R x)
        (hid : ∀ x, x * pe N x * pe D x - (pe (pd N) x * pe D x - pe N x * pe (pd D) x) -
            pe D x ^ 2 = c) (hc : c ≤ 0) (hbig : -c ≤ pe D t ^ 2)
        (hE : E ≤ Real.exp (-(t^2/2))) (hE0 : 0 ≤ E) (hL : L ≤ 0.39894228 * E * pe N t / pe D t) :
        L ≤ Q t := by
    obtain ⟨d, n⟩ := cf_aux ht hN hDc hR hDt hDR
    have big : ∀ x, t ≤ x → -c ≤ pe D x ^ 2 := fun x hx =>
        hbig.trans (pow_le_pow_left₀ hDt.le (pe_mono hDc ht.le hx) 2)
    refine le_trans hL (le_trans ?_ (ratio_le_Q ht d n hid hc big))
    rw [phi_exp]
    have := (n t le_rfl).1
    gcongr
    all_goals first | exact phi_zero_gt.le | exact (phi_pos 0).le

end Witsenhausen.Anchor.Discharge
