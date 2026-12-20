import Discharge.Rough

/-! `InnerMoments a b c k M N S` on `FirstRange a b c`.

In y = x − c the three integrands are fixed: k(−y)₊ − M, k·y₊ − N and (ky)² − S.
The window is [a − c, b − c] with a − c ∈ (−3.85, −2.7) and b − c ∈ (2.35, 4.625),
and c ∈ (1.15, 8.85].

* Each end of the window moves to its worst value, by the sign of the integrand
  on the piece added or removed (`ext_left`, `ext_right`, `cut_left`, `cut_right`).
* c moves to its worst end by `prop_up`/`prop_down`: one sign change.
* (ky)² − S changes sign twice. S is lowered to (2.7k)² and the integral is split
  at y = 0, which leaves one sign change on each side.

What is left is four closed forms at c = 8.85 or c = 1.15. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory Real Set Filter Topology ProbabilityTheory

local notation "pdf" => gaussianPDFReal 0 25

theorem ext_left {f : ℝ → ℝ} {p p' q : ℝ} (h : p' ≤ p) (hq : p ≤ q)
        (fi : IntervalIntegrable f volume p' q) (nn : ∀ y ∈ Icc p' p, 0 ≤ f y) :
        ∫ y in p..q, f y ≤ ∫ y in p'..q, f y := by
    rw [split_at h hq fi]
    linarith [intervalIntegral.integral_nonneg (μ := volume) h nn]

theorem ext_right {f : ℝ → ℝ} {p q q' : ℝ} (hq : p ≤ q) (h : q ≤ q')
        (fi : IntervalIntegrable f volume p q') (nn : ∀ y ∈ Icc q q', 0 ≤ f y) :
        ∫ y in p..q, f y ≤ ∫ y in p..q', f y := by
    rw [split_at hq h fi]
    linarith [intervalIntegral.integral_nonneg (μ := volume) h nn]

theorem cut_left {f : ℝ → ℝ} {p p' q : ℝ} (h : p ≤ p') (hq : p' ≤ q)
        (fi : IntervalIntegrable f volume p q) (np : ∀ y ∈ Icc p p', f y ≤ 0) :
        ∫ y in p..q, f y ≤ ∫ y in p'..q, f y := by
    rw [split_at h hq fi]
    linarith [integral_nonpos_of h np]

theorem cut_right {f : ℝ → ℝ} {p q q' : ℝ} (hq : p ≤ q') (h : q' ≤ q)
        (fi : IntervalIntegrable f volume p q) (np : ∀ y ∈ Icc q' q, f y ≤ 0) :
        ∫ y in p..q, f y ≤ ∫ y in p..q', f y := by
    rw [split_at hq h fi]
    linarith [integral_nonpos_of h np]

theorem sq_out {k y : ℝ} (h : 2.7^2 ≤ y^2) : (2.7*k)^2 ≤ (k*y)^2 := by
    nlinarith [mul_le_mul_of_nonneg_left h (sq_nonneg k)]

theorem sq_in {k y : ℝ} (h : y^2 ≤ 2.7^2) : (k*y)^2 ≤ (2.7*k)^2 := by
    nlinarith [mul_le_mul_of_nonneg_left h (sq_nonneg k)]

theorem range_facts {a b c : ℝ} (r : FirstRange a b c) :
        a < b ∧ -3.85 < a-c ∧ a-c < -2.7 ∧ 2.35 < b-c ∧ b-c < 4.625 ∧ c ≤ 8.85 ∧ 1.15 ≤ c := by
    have := r.left
    have := r.right
    have := r.start
    have := r.center
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> simp only [mem_Ioo, mem_Icc] at * <;> linarith

theorem pdf_mul_ii (c : ℝ) {G : ℝ → ℝ} (h : Continuous G) (p q : ℝ) :
        IntervalIntegrable (fun y => pdf (c+y) * G y) volume p q :=
    ((pdf_shift_continuous c).mul h).intervalIntegrable p q

theorem cont_integrableOn {g : ℝ → ℝ} (h : Continuous g) (a b : ℝ) : IntegrableOn g (Ioo a b) source :=
    (h.continuousOn.integrableOn_compact isCompact_Icc).mono_set Ioo_subset_Icc_self

/-- E[k(c − x)₊] ≤ M: widen left to −3.85, shrink right to 2.35, move c up to 8.85. -/
theorem inner_neg {a b c k M : ℝ} (r : FirstRange a b c) (hk : 0 < k) (hM : 0 < M)
        (hMk : M < 2.7*k) (cneg : ∫ y in (-3.85:ℝ)..2.35, pdf (8.85+y) * (k*max (-y) 0 - M) ≤ 0) :
        moment a b (fun x => k*max (c-x) 0) ≤ ENNReal.ofReal (source.real (Ioo a b)*M) := by
    obtain ⟨hab, l1, l2, r1, r2, hc, -⟩ := range_facts r
    have p0 : ∀ y, 0 ≤ pdf (c+y) := fun y => gaussianPDFReal_nonneg 0 25 _
    have Gc : Continuous fun y : ℝ => k*max (-y) 0 - M := by fun_prop
    have mk : 0 < M/k := div_pos hM hk
    refine moment_le_center (c := c) (G := fun y => k*max (-y) 0 - M) hab
        (cont_integrableOn (by fun_prop) a b) (fun x _ => mul_nonneg hk.le (le_max_right _ _))
        (fun y => by simp only [sub_add_cancel_left]) ?_
    calc _ ≤ ∫ y in (-3.85:ℝ)..(b-c), pdf (c+y) * (k*max (-y) 0 - M) :=
          ext_left l1.le (by linarith) (pdf_mul_ii c Gc _ _) (fun y hy => mul_nonneg (p0 y) (by
              have := mul_le_mul_of_nonneg_left (show (2.7:ℝ) ≤ -y by linarith [hy.2]) hk.le
              rw [max_eq_left (by linarith [hy.2])]
              linarith))
      _ ≤ ∫ y in (-3.85:ℝ)..2.35, pdf (c+y) * (k*max (-y) 0 - M) :=
          cut_right (by norm_num) r1.le (pdf_mul_ii c Gc _ _) (fun y hy =>
              mul_nonpos_of_nonneg_of_nonpos (p0 y) (by
                  rw [max_eq_right (by linarith [hy.1])]
                  linarith))
      _ ≤ 0 := prop_down (y0 := -(M/k)) hc (by norm_num) (Gc.intervalIntegrable _ _)
          (fun y _ hy => by
              have h1 : M/k < -y := by linarith
              rw [div_lt_iff₀ hk] at h1
              rw [max_eq_left (by linarith)]
              linarith)
          (fun y hy _ => by
              rcases le_total y 0 with h | h
              · have h1 : -y < M/k := by linarith
                rw [lt_div_iff₀ hk] at h1
                rw [max_eq_left (by linarith)]
                linarith
              · rw [max_eq_right (by linarith)]
                linarith)
          cneg

/-- E[k(x − c)₊] ≤ N: shrink left to −2.7, widen right to 4.625, move c down to 1.15. -/
theorem inner_pos {a b c k N : ℝ} (r : FirstRange a b c) (hk : 0 < k) (hN : 0 < N)
        (hNk : N < 2.35*k) (cpos : ∫ y in (-2.7:ℝ)..4.625, pdf (1.15+y) * (k*max y 0 - N) ≤ 0) :
        moment a b (fun x => k*max (x-c) 0) ≤ ENNReal.ofReal (source.real (Ioo a b)*N) := by
    obtain ⟨hab, l1, l2, r1, r2, -, hc⟩ := range_facts r
    have p0 : ∀ y, 0 ≤ pdf (c+y) := fun y => gaussianPDFReal_nonneg 0 25 _
    have Gc : Continuous fun y : ℝ => k*max y 0 - N := by fun_prop
    have nk : 0 < N/k := div_pos hN hk
    refine moment_le_center (c := c) (G := fun y => k*max y 0 - N) hab
        (cont_integrableOn (by fun_prop) a b) (fun x _ => mul_nonneg hk.le (le_max_right _ _))
        (fun y => by simp only [add_sub_cancel_left]) ?_
    calc _ ≤ ∫ y in (-2.7:ℝ)..(b-c), pdf (c+y) * (k*max y 0 - N) :=
          cut_left l2.le (by linarith) (pdf_mul_ii c Gc _ _) (fun y hy =>
              mul_nonpos_of_nonneg_of_nonpos (p0 y) (by
                  rw [max_eq_right (by linarith [hy.2])]
                  linarith))
      _ ≤ ∫ y in (-2.7:ℝ)..4.625, pdf (c+y) * (k*max y 0 - N) :=
          ext_right (by linarith) r2.le (pdf_mul_ii c Gc _ _) (fun y hy => mul_nonneg (p0 y) (by
              have := mul_le_mul_of_nonneg_left (show (2.35:ℝ) ≤ y by linarith [hy.1]) hk.le
              rw [max_eq_left (by linarith [hy.1])]
              linarith))
      _ ≤ 0 := prop_up (y0 := N/k) hc (by norm_num) (Gc.intervalIntegrable _ _)
          (fun y _ hy => by
              rcases le_total y 0 with h | h
              · rw [max_eq_right h]
                linarith
              · rw [lt_div_iff₀ hk] at hy
                rw [max_eq_left h]
                linarith)
          (fun y hy _ => by
              have h1 := hy
              rw [div_lt_iff₀ hk] at h1
              rw [max_eq_left (by linarith)]
              linarith)
          cpos

/-- E[(k(x − c))²] ≤ S: lower S to (2.7k)², split at 0. -/
theorem inner_sq {a b c k S : ℝ} (r : FirstRange a b c) (hS : (2.7*k)^2 ≤ S)
        (csq1 : ∫ y in (-3.85:ℝ)..0, pdf (8.85+y) * ((k*y)^2 - (2.7*k)^2) ≤ 0)
        (csq2 : ∫ y in (0:ℝ)..4.625, pdf (1.15+y) * ((k*y)^2 - (2.7*k)^2) ≤ 0) :
        moment a b (fun x => (k*(x-c))^2) ≤ ENNReal.ofReal (source.real (Ioo a b)*S) := by
    obtain ⟨hab, l1, l2, r1, r2, hc, hc'⟩ := range_facts r
    have p0 : ∀ y, 0 ≤ pdf (c+y) := fun y => gaussianPDFReal_nonneg 0 25 _
    have Gc : Continuous fun y : ℝ => (k*y)^2 - (2.7*k)^2 := by fun_prop
    refine moment_le_center (c := c) (G := fun y => (k*y)^2 - S) hab
        (cont_integrableOn (by fun_prop) a b) (fun x _ => sq_nonneg _)
        (fun y => by simp only [add_sub_cancel_left]) ?_
    have mono : ∫ y in (a-c)..(b-c), pdf (c+y) * ((k*y)^2 - S) ≤
            ∫ y in (a-c)..(b-c), pdf (c+y) * ((k*y)^2 - (2.7*k)^2) :=
        intervalIntegral.integral_mono_on (by linarith) (pdf_mul_ii c (by fun_prop) _ _)
            (pdf_mul_ii c Gc _ _) (fun y _ => mul_le_mul_of_nonneg_left (by linarith) (p0 y))
    have left : ∫ y in (a-c)..0, pdf (c+y) * ((k*y)^2 - (2.7*k)^2) ≤ 0 := by
        calc _ ≤ ∫ y in (-3.85:ℝ)..0, pdf (c+y) * ((k*y)^2 - (2.7*k)^2) :=
              ext_left l1.le (by linarith) (pdf_mul_ii c Gc _ _) (fun y hy => mul_nonneg (p0 y)
                  (sub_nonneg.mpr (sq_out (by nlinarith [hy.2]))))
          _ ≤ 0 := prop_down (y0 := -2.7) hc (by norm_num) (Gc.intervalIntegrable _ _)
              (fun y _ hy => sub_nonneg.mpr (sq_out (by nlinarith)))
              (fun y hy h0 => sub_nonpos.mpr (sq_in (by nlinarith)))
              csq1
    have right : ∫ y in (0:ℝ)..(b-c), pdf (c+y) * ((k*y)^2 - (2.7*k)^2) ≤ 0 := by
        rcases le_total (b-c) 2.7 with h | h
        · exact integral_nonpos_of (by linarith) (fun y hy => mul_nonpos_of_nonneg_of_nonpos
              (p0 y) (sub_nonpos.mpr (sq_in (by nlinarith [hy.1, hy.2]))))
        calc _ ≤ ∫ y in (0:ℝ)..4.625, pdf (c+y) * ((k*y)^2 - (2.7*k)^2) :=
              ext_right (by linarith) r2.le (pdf_mul_ii c Gc _ _) (fun y hy => mul_nonneg (p0 y)
                  (sub_nonneg.mpr (sq_out (by nlinarith [hy.1]))))
          _ ≤ 0 := prop_up (y0 := 2.7) hc' (by norm_num) (Gc.intervalIntegrable _ _)
              (fun y h0 hy => sub_nonpos.mpr (sq_in (by nlinarith)))
              (fun y hy _ => sub_nonneg.mpr (sq_out (by nlinarith)))
              csq2
    rw [split_at (m := 0) (by linarith) (by linarith) (pdf_mul_ii c Gc _ _)] at mono
    linarith

theorem inner_moments {k M N S : ℝ} (hk : 0 < k) (hM : 0 < M) (hN : 0 < N)
        (hMk : M < 2.7*k) (hNk : N < 2.35*k) (hS : (2.7*k)^2 ≤ S)
        (cneg : ∫ y in (-3.85:ℝ)..2.35, pdf (8.85+y) * (k*max (-y) 0 - M) ≤ 0)
        (cpos : ∫ y in (-2.7:ℝ)..4.625, pdf (1.15+y) * (k*max y 0 - N) ≤ 0)
        (csq1 : ∫ y in (-3.85:ℝ)..0, pdf (8.85+y) * ((k*y)^2 - (2.7*k)^2) ≤ 0)
        (csq2 : ∫ y in (0:ℝ)..4.625, pdf (1.15+y) * ((k*y)^2 - (2.7*k)^2) ≤ 0) :
        ∀ a b c, FirstRange a b c → InnerMoments a b c k M N S := fun _ _ _ r =>
    ⟨inner_neg r hk hM hMk cneg, inner_pos r hk hN hNk cpos, inner_sq r hS csq1 csq2⟩

/-! ### The four integrals in closed form -/

theorem cneg_value (k M : ℝ) : ∫ y in (-3.85:ℝ)..2.35, pdf (8.85+y) * (k*max (-y) 0 - M) =
        (meanPrim 8.85 (-k) M (8.85+0) - meanPrim 8.85 (-k) M (8.85+(-3.85))) +
            (constPrim (-M) (8.85+2.35) - constPrim (-M) (8.85+0)) :=
    split_value (f1 := fun y => pdf (8.85+y) * ((-k)*(8.85+y-8.85) - M))
        (f2 := fun y => pdf (8.85+y) * (-M))
        (F1 := fun y => meanPrim 8.85 (-k) M (8.85+y)) (F2 := fun y => constPrim (-M) (8.85+y))
        (by norm_num) (by norm_num)
        (((pdf_shift_continuous _).mul (by fun_prop)).intervalIntegrable _ _)
        (fun y hy => by simp only [max_eq_left (neg_nonneg.mpr hy.2)]; ring)
        (fun y hy => by simp only [max_eq_right (neg_nonpos.mpr hy.le)]; ring)
        (fun y => (hasDerivAt_meanPrim _ _ _ _).comp_const_add _ y)
        (fun y => (hasDerivAt_constPrim _ _).comp_const_add _ y)
        ((pdf_shift_continuous _).mul (by fun_prop)) ((pdf_shift_continuous _).mul continuous_const)

theorem cpos_value (k N : ℝ) : ∫ y in (-2.7:ℝ)..4.625, pdf (1.15+y) * (k*max y 0 - N) =
        (constPrim (-N) (1.15+0) - constPrim (-N) (1.15+(-2.7))) +
            (meanPrim 1.15 k N (1.15+4.625) - meanPrim 1.15 k N (1.15+0)) :=
    split_value (f1 := fun y => pdf (1.15+y) * (-N))
        (f2 := fun y => pdf (1.15+y) * (k*(1.15+y-1.15) - N))
        (F1 := fun y => constPrim (-N) (1.15+y)) (F2 := fun y => meanPrim 1.15 k N (1.15+y))
        (by norm_num) (by norm_num)
        (((pdf_shift_continuous _).mul (by fun_prop)).intervalIntegrable _ _)
        (fun y hy => by simp only [max_eq_right hy.2]; ring)
        (fun y hy => by simp only [max_eq_left hy.le]; ring)
        (fun y => (hasDerivAt_constPrim _ _).comp_const_add _ y)
        (fun y => (hasDerivAt_meanPrim _ _ _ _).comp_const_add _ y)
        ((pdf_shift_continuous _).mul continuous_const) ((pdf_shift_continuous _).mul (by fun_prop))

theorem sq_value (c k S p q : ℝ) : ∫ y in p..q, pdf (c+y) * ((k*y)^2 - S) =
        sqPrim c k S (c+q) - sqPrim c k S (c+p) :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun y => sqPrim c k S (c+y))
        (fun y _ => by simpa only [add_sub_cancel_left] using
            (hasDerivAt_sqPrim c k S (c+y)).comp_const_add c y)
        (((pdf_shift_continuous _).mul (by fun_prop)).intervalIntegrable _ _)

theorem csq1_value (k : ℝ) : ∫ y in (-3.85:ℝ)..0, pdf (8.85+y) * ((k*y)^2 - (2.7*k)^2) =
        sqPrim 8.85 k ((2.7*k)^2) (8.85+0) - sqPrim 8.85 k ((2.7*k)^2) (8.85+(-3.85)) :=
    sq_value _ _ _ _ _

theorem csq2_value (k : ℝ) : ∫ y in (0:ℝ)..4.625, pdf (1.15+y) * ((k*y)^2 - (2.7*k)^2) =
        sqPrim 1.15 k ((2.7*k)^2) (1.15+4.625) - sqPrim 1.15 k ((2.7*k)^2) (1.15+0) :=
    sq_value _ _ _ _ _

end Witsenhausen.Anchor.Discharge
