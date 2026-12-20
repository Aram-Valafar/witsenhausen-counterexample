import AnchorCalChecks
import Discharge.SideSound

/-! Analytic core and kernel-checked verifier for the 15 `Cal.Link.Test`
integral premises (`debit`, `avgA`, `avgB`, `sdA`, `sdB`) across the early,
fixed, and final calibration sheets.

The key reductions are:
1. Translation invariance (`a ↦ a - δ`, `b ↦ b - δ`) cancels the common
   phase drift of a pair before interval arithmetic.
2. Reflection symmetry reduces every negative-side (`rev = true`) link at
   phase `θ` to the matching positive-side (`rev = false`) link at `-θ`.
3. Shifting the observation axis to the `a`-frame (`z = y - c*u`) or
   `b`-frame (`z = y + c*u`) and subtracting the solo receiver eliminates
   the `0/0` singularity at `t = 0` and expresses `debit`, `avg(HA)`,
   `avg(HB)`, `sd(HA)`, and `sd(HB)` via exact 1D integrals of first
   derivatives in `u` over `[0, t]`.
-/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalLinksCore

open Parameters Cal Shape

noncomputable section

/-! ### 1. Basic `phi`, `noise`, `volume`, and `Shape.uniform` helpers -/

lemma phi_eq (x : ℝ) : phi x = (√(2 * π))⁻¹ * exp (-(x ^ 2) / 2) := by
  simp only [phi, gaussianPDFReal, NNReal.coe_one, sub_zero, mul_one, neg_div]

lemma phi_zero_eq : phi 0 = (√(2 * π))⁻¹ := by
  rw [phi_eq]; norm_num

lemma phi_neg (x : ℝ) : phi (-x) = phi x := by
  rw [phi_eq, phi_eq, neg_sq]

lemma phi_le_phi_zero (x : ℝ) : phi x ≤ phi 0 := by
  rw [phi_eq, phi_zero_eq]
  have h1 : exp (-(x ^ 2) / 2) ≤ 1 := by
    rw [← exp_zero]; exact exp_le_exp.mpr (by nlinarith [sq_nonneg x])
  have h2 : (0 : ℝ) ≤ (√(2 * π))⁻¹ := by positivity
  nlinarith

lemma phi_deriv (x : ℝ) : HasDerivAt phi (-x * phi x) x := by
  have h : phi = fun t => (√(2 * π))⁻¹ * exp (-(t ^ 2) / 2) := funext phi_eq
  rw [h]
  have d1 : HasDerivAt (fun t : ℝ => -(t ^ 2) / 2) (-x) x := by
    have := (((hasDerivAt_pow 2 x).neg).div_const 2)
    apply this.congr_deriv; ring
  have d := (d1.exp).const_mul (√(2 * π))⁻¹
  apply d.congr_deriv; ring

lemma integral_noise_eq_phi {f : ℝ → ℝ} :
    (∫ z, f z ∂noise) = ∫ z, f z * phi z := by
  rw [noise, integral_gaussianReal_eq_integral_smul one_ne_zero]
  congr 1; ext z
  simp only [smul_eq_mul, phi, mul_comm]

lemma integral_noise_neg {f : ℝ → ℝ} :
    (∫ z, f (-z) ∂noise) = ∫ z, f z ∂noise := by
  have hsym : noise.map (fun z : ℝ => -z) = noise := by
    unfold noise; rw [gaussianReal_map_neg, neg_zero]
  by_cases hf : AEStronglyMeasurable f noise
  · rw [← integral_map (by fun_prop) (hsym.symm ▸ hf), hsym]
  · have hf' : ¬ AEStronglyMeasurable (fun z => f (-z)) noise := by
      intro h1
      have hqmp : Measure.QuasiMeasurePreserving (fun z : ℝ => -z) noise noise :=
        ⟨by fun_prop, by rw [hsym]⟩
      exact hf ((h1.comp_quasiMeasurePreserving hqmp).congr
        (Filter.EventuallyEq.of_eq (by ext z; simp)))
    rw [integral_non_aestronglyMeasurable hf', integral_non_aestronglyMeasurable hf]

lemma integral_noise_translate (c : ℝ) (f : ℝ → ℝ) :
    (∫ z, f (c + z) * phi z) = ∫ y, f y * phi (y - c) := by
  have h := integral_add_right_eq_self (μ := volume) (fun y => f y * phi (y - c)) c
  simpa only [add_comm _ c, add_sub_cancel_left] using h

lemma avg_eq_intervalIntegral (f : ℝ → ℝ) :
    avg f = ∫ t in (0 : ℝ)..1, f t := by
  unfold avg Shape.uniform
  rw [intervalIntegral.integral_of_le zero_le_one]

lemma uniform_symm (f : ℝ → ℝ) :
    avg (fun t => f (1 - t)) = avg f := by
  rw [avg_eq_intervalIntegral, avg_eq_intervalIntegral]
  have h := intervalIntegral.integral_comp_sub_left (a := (0 : ℝ)) (b := 1) f 1
  simpa only [sub_self, sub_zero] using h

/-! ### 2. Translation invariance of `Cal.debit`, `Cal.HA`, `Cal.HB` -/

section Symmetry

variable {a b : ℝ → ℝ} {l r L R M c α β t δ : ℝ}

lemma fit_shift_both (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + t) (δ y : ℝ) :
    fit M (1 + t) (shift a δ) (shift b δ) y = fit M (1 + t) a b (y - δ) + δ := by
  have hd : 0 < M * den a (y - δ) + (1 + t) * den b (y - δ) :=
    add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))
  unfold fit
  rw [den_shift, den_shift, num_shift h, num_shift k]
  have ha : den a (y - δ) * solo a (y - δ) = num a (y - δ) :=
    mul_div_cancel₀ _ (den_pos h _).ne'
  have hb : den b (y - δ) * solo b (y - δ) = num b (y - δ) :=
    mul_div_cancel₀ _ (den_pos k _).ne'
  field_simp [hd.ne']
  linear_combination M * ha + (1 + t) * hb

lemma refit_shift_both (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + t) (δ y : ℝ) :
    refit M c (shift a δ) (shift b δ) t y = refit M c a b t (y - δ) + δ := by
  have e1 : shift (shift a δ) (c * t) = shift (shift a (c * t)) δ := by
    ext s; simp only [shift]; ring
  have e2 : shift (shift b δ) (-c * t) = shift (shift b (-c * t)) δ := by
    ext s; simp only [shift]; ring
  unfold refit
  rw [e1, e2]
  exact fit_shift_both (h.shifted (c * t)) (k.shifted (-c * t)) p q δ y

lemma risk_shift_both (g : ℝ → ℝ) (x δ : ℝ) :
    risk (fun y => g (y - δ) + δ) (x + δ) = risk g x := by
  unfold risk
  congr 1; ext z
  simp only [add_sub_add_right_eq_sub, show x + δ + z - δ = x + z by ring]

lemma moment_shift_both (first : Bool) (g : ℝ → ℝ) (x δ : ℝ) :
    Cal.moment first (fun y => g (y - δ) + δ) (x + δ) = Cal.moment first g x := by
  unfold Cal.moment err
  congr 1; ext z
  simp only [show x + δ + z - δ = x + z by ring, add_sub_add_right_eq_sub]

lemma Rbar_shift_both (a g : ℝ → ℝ) (δ : ℝ) :
    Rbar (shift a δ) (fun y => g (y - δ) + δ) = Rbar a g := by
  unfold Rbar shift
  apply avg_congr; intro s
  exact risk_shift_both g (a s) δ

lemma G_shift_both (a g : ℝ → ℝ) (δ : ℝ) :
    G (shift a δ) (fun y => g (y - δ) + δ) = G a g := by
  ext s; unfold G shift
  rw [moment_shift_both]

lemma GA_shift_both (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + t) (δ : ℝ) :
    GA M c (shift a δ) (shift b δ) t = GA M c a b t := by
  have e1 : shift (shift a δ) (c * t) = shift (shift a (c * t)) δ := by
    ext s; simp only [shift]; ring
  have er : refit M c (shift a δ) (shift b δ) t = fun y => refit M c a b t (y - δ) + δ := by
    ext y; exact refit_shift_both h k p q δ y
  unfold GA
  rw [e1, er, G_shift_both]

lemma GB_shift_both (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + t) (δ : ℝ) :
    GB M c (shift a δ) (shift b δ) t = GB M c a b t := by
  have e2 : shift (shift b δ) (-c * t) = shift (shift b (-c * t)) δ := by
    ext s; simp only [shift]; ring
  have er : refit M c (shift a δ) (shift b δ) t = fun y => refit M c a b t (y - δ) + δ := by
    ext y; exact refit_shift_both h k p q δ y
  unfold GB
  rw [e2, er, G_shift_both]

lemma D_shift_both (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + t) (δ : ℝ) :
    D M c (shift a δ) (shift b δ) t = D M c a b t := by
  have e1 : shift (shift a δ) (c * t) = shift (shift a (c * t)) δ := by
    ext s; simp only [shift]; ring
  have e2 : shift (shift b δ) (-c * t) = shift (shift b (-c * t)) δ := by
    ext s; simp only [shift]; ring
  have er : fit M (1 + t) (shift (shift a (c * t)) δ) (shift (shift b (-c * t)) δ) =
      fun y => fit M (1 + t) (shift a (c * t)) (shift b (-c * t)) (y - δ) + δ := by
    ext y; exact fit_shift_both (h.shifted (c * t)) (k.shifted (-c * t)) p q δ y
  unfold D joint
  rw [e1, e2, er, Rbar_shift_both, Rbar_shift_both]

lemma debit_shift_both (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + t) (δ : ℝ) :
    debit M c (shift a δ) (shift b δ) t = debit M c a b t := by
  have ef0 : fit M 1 (shift a δ) (shift b δ) = fun y => fit M 1 a b (y - δ) + δ := by
    ext y; simpa using fit_shift_both (t := 0) h k p (by norm_num) δ y
  unfold debit
  rw [D_shift_both (t := 0) h k p (by norm_num) δ, D_shift_both h k p q δ,
    ef0, Rbar_shift_both, GA_shift_both h k p q δ, GB_shift_both h k p q δ]

lemma HA_shift_both (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + t) (δ : ℝ) :
    HA M c (shift a δ) (shift b δ) α t = HA M c a b α t := by
  unfold HA
  rw [GA_shift_both h k p q δ, GA_shift_both (t := 0) h k p (by norm_num) δ]

lemma HB_shift_both (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + t) (δ : ℝ) :
    HB M c (shift a δ) (shift b δ) β t = HB M c a b β t := by
  unfold HB
  rw [GB_shift_both h k p q δ, GB_shift_both (t := 0) h k p (by norm_num) δ]

/-! ### 3. Reflection symmetry (`a ↦ fun s => -a (1 - s)`, `c ↦ -c`) -/

def flipFn (f : ℝ → ℝ) (s : ℝ) : ℝ := -f (1 - s)

lemma shift_flipFn (f : ℝ → ℝ) (d : ℝ) :
    shift (flipFn f) (-d) = flipFn (shift f d) := by
  ext s; simp only [shift, flipFn]; ring

lemma den_flipFn (f : ℝ → ℝ) (y : ℝ) :
    den (flipFn f) (-y) = den f y := by
  unfold den flipFn
  rw [← uniform_symm (fun t => phi (y - f t))]
  apply avg_congr; intro s
  rw [show -y - -f (1 - s) = -(y - f (1 - s)) by ring, phi_neg]

lemma num_flipFn (f : ℝ → ℝ) (y : ℝ) :
    num (flipFn f) (-y) = -num f y := by
  unfold num flipFn
  have h1 : (fun s => -f (1 - s) * phi (-y - -f (1 - s))) =
      fun s => (-1 : ℝ) * (f (1 - s) * phi (y - f (1 - s))) := by
    ext s; rw [show -y - -f (1 - s) = -(y - f (1 - s)) by ring, phi_neg]; ring
  rw [h1, avg_scale (-1), uniform_symm (fun t => f t * phi (y - f t))]
  ring

lemma fit_flipFn (M n : ℝ) (a b : ℝ → ℝ) (y : ℝ) :
    fit M n (flipFn a) (flipFn b) (-y) = -fit M n a b y := by
  unfold fit
  rw [num_flipFn, num_flipFn, den_flipFn, den_flipFn]
  ring

lemma refit_flipFn (M c : ℝ) (a b : ℝ → ℝ) (t y : ℝ) :
    refit M (-c) (flipFn a) (flipFn b) t (-y) = -refit M c a b t y := by
  unfold refit
  have e1 : shift (flipFn a) (-c * t) = flipFn (shift a (c * t)) := by
    rw [neg_mul, shift_flipFn]
  have e2 : shift (flipFn b) (- -c * t) = flipFn (shift b (-c * t)) := by
    have : - -c * t = -(-c * t) := by ring
    rw [this, shift_flipFn]
  rw [e1, e2]
  exact fit_flipFn M (1 + t) _ _ y

lemma risk_neg_both (g : ℝ → ℝ) (x : ℝ) :
    risk (fun y => -g (-y)) (-x) = risk g x := by
  unfold risk
  rw [← integral_noise_neg]
  congr 1; ext z
  simp only [show -x + -z = -(x + z) by ring, neg_neg]
  ring

lemma moment_true_neg_both (g : ℝ → ℝ) (x : ℝ) :
    Cal.moment true (fun y => -g (-y)) (-x) = -Cal.moment true g x := by
  unfold Cal.moment err test
  simp only [if_true]
  rw [← integral_noise_neg, ← integral_neg]
  congr 1; ext z
  simp only [show -x + -z = -(x + z) by ring, neg_neg]
  ring

lemma Rbar_flipFn (a g : ℝ → ℝ) :
    Rbar (flipFn a) (fun y => -g (-y)) = Rbar a g := by
  unfold Rbar flipFn
  rw [← uniform_symm (fun t => risk g (a t))]
  apply avg_congr; intro s
  exact risk_neg_both g (a (1 - s))

lemma G_flipFn (a g : ℝ → ℝ) :
    G (flipFn a) (fun y => -g (-y)) = flipFn (G a g) := by
  ext s; unfold G flipFn
  rw [moment_true_neg_both, neg_div]

lemma GA_flipFn (M c : ℝ) (a b : ℝ → ℝ) (t : ℝ) :
    GA M (-c) (flipFn a) (flipFn b) t = flipFn (GA M c a b t) := by
  have er : refit M (-c) (flipFn a) (flipFn b) t = fun y => -refit M c a b t (-y) := by
    ext y; simpa only [neg_neg] using refit_flipFn M c a b t (-y)
  have e1 : shift (flipFn a) (-c * t) = flipFn (shift a (c * t)) := by
    rw [neg_mul, shift_flipFn]
  unfold GA
  rw [e1, er, G_flipFn]

lemma GB_flipFn (M c : ℝ) (a b : ℝ → ℝ) (t : ℝ) :
    GB M (-c) (flipFn a) (flipFn b) t = flipFn (GB M c a b t) := by
  have er : refit M (-c) (flipFn a) (flipFn b) t = fun y => -refit M c a b t (-y) := by
    ext y; simpa only [neg_neg] using refit_flipFn M c a b t (-y)
  have e2 : shift (flipFn b) (- -c * t) = flipFn (shift b (-c * t)) := by
    have : - -c * t = -(-c * t) := by ring
    rw [this, shift_flipFn]
  unfold GB
  rw [e2, er, G_flipFn]

lemma D_flipFn (M c : ℝ) (a b : ℝ → ℝ) (t : ℝ) :
    D M (-c) (flipFn a) (flipFn b) t = D M c a b t := by
  have er : fit M (1 + t) (shift (flipFn a) (-c * t)) (shift (flipFn b) (- -c * t)) =
      fun y => -fit M (1 + t) (shift a (c * t)) (shift b (-c * t)) (-y) := by
    ext y
    have := refit_flipFn M c a b t (-y)
    unfold refit at this
    simpa only [neg_neg] using this
  have e1 : shift (flipFn a) (-c * t) = flipFn (shift a (c * t)) := by
    rw [neg_mul, shift_flipFn]
  have e2 : shift (flipFn b) (- -c * t) = flipFn (shift b (-c * t)) := by
    have : - -c * t = -(-c * t) := by ring
    rw [this, shift_flipFn]
  unfold D joint
  rw [er, e1, e2, Rbar_flipFn, Rbar_flipFn]

lemma avg_flipFn (f : ℝ → ℝ) : avg (flipFn f) = -avg f := by
  have h1 : flipFn f = fun s => (-1 : ℝ) * f (1 - s) := by ext s; unfold flipFn; ring
  rw [h1, avg_scale (-1), uniform_symm]
  ring

lemma variance_flipFn (f : ℝ → ℝ) : Cal.variance (flipFn f) = Cal.variance f := by
  unfold Cal.variance
  rw [avg_flipFn, neg_sq]
  congr 1
  unfold flipFn
  rw [← uniform_symm (fun t => f t ^ 2)]
  apply avg_congr; intro s; ring

lemma sd_flipFn (f : ℝ → ℝ) : sd (flipFn f) = sd f := by
  unfold sd; rw [variance_flipFn]

lemma debit_flipFn (M c : ℝ) (a b : ℝ → ℝ) (t : ℝ) :
    debit M (-c) (flipFn a) (flipFn b) t = debit M c a b t := by
  have ef0 : fit M 1 (flipFn a) (flipFn b) = fun y => -fit M 1 a b (-y) := by
    ext y; simpa only [neg_neg] using fit_flipFn M 1 a b (-y)
  unfold debit
  rw [D_flipFn, D_flipFn, ef0, Rbar_flipFn, GA_flipFn, GB_flipFn, avg_flipFn, avg_flipFn]
  ring

lemma HA_flipFn (M c : ℝ) (a b : ℝ → ℝ) (α t : ℝ) :
    HA M (-c) (flipFn a) (flipFn b) (-α) t = flipFn (HA M c a b α t) := by
  ext s
  unfold HA change
  rw [GA_flipFn, GA_flipFn]
  by_cases ht : t = 0
  · simp [ht, flipFn]
  · simp only [ht, if_false, flipFn]; ring

lemma HB_flipFn (M c : ℝ) (a b : ℝ → ℝ) (β t : ℝ) :
    HB M (-c) (flipFn a) (flipFn b) (-β) t = flipFn (HB M c a b β t) := by
  ext s
  unfold HB change
  rw [GB_flipFn, GB_flipFn]
  by_cases ht : t = 0
  · simp [ht, flipFn]
  · simp only [ht, if_false, flipFn]; ring

lemma F_neg (x : ℝ) : F (-x) = 1 - F x := by
  have h1 : F (-x) = F 0 - ∫ t in (0:ℝ)..x, sourcePDF t := by
    have hp := prob_integral 0 (-x)
    have hc := intervalIntegral.integral_comp_neg (a := (0:ℝ)) (b := x) sourcePDF
    simp only [neg_zero] at hc
    have hsp : (fun t => sourcePDF (-t)) = sourcePDF := by
      ext t; simp only [sourcePDF, gaussianPDFReal, sub_zero, neg_sq]
    rw [hsp, intervalIntegral.integral_symm 0 (-x)] at hc
    linarith
  have h2 : F x = F 0 + ∫ t in (0:ℝ)..x, sourcePDF t := by
    have := prob_integral 0 x
    linarith
  have h0 : F 0 = 1 / 2 := by
    have hs : survival 0 = 1 / 2 := by
      have hsym : source.map (fun t : ℝ => -t) = source := by
        unfold source
        rw [gaussianReal_map_neg, neg_zero]
      have h1' : source (Ioi 0) = source (Iio 0) := by
        have hm := congrArg (fun μ : Measure ℝ => μ (Ioi 0)) hsym
        dsimp only at hm
        rw [Measure.map_apply (by fun_prop) measurableSet_Ioi] at hm
        have hpre : (fun t : ℝ => -t) ⁻¹' Ioi (0 : ℝ) = Iio 0 := by
          ext t; simp
        rw [hpre] at hm
        exact hm.symm
      haveI := no_atoms
      have hsum : source (Iio 0) + source (Ioi 0) = 1 := by
        have hc : (Iio (0:ℝ))ᶜ = Ici 0 := compl_Iio
        have hadd := measure_add_measure_compl (μ := source) (s := Iio (0:ℝ)) measurableSet_Iio
        rw [measure_univ, hc, measure_congr Ioi_ae_eq_Ici.symm] at hadd
        exact hadd
      rw [h1'] at hsum
      have hfin : source (Iio 0) ≠ ⊤ := measure_ne_top _ _
      have hr : source.real (Iio 0) + source.real (Iio 0) = 1 := by
        have := congrArg ENNReal.toReal hsum
        rw [ENNReal.toReal_add hfin hfin, ENNReal.toReal_one] at this
        exact this
      unfold survival
      rw [measureReal_def, h1', ← measureReal_def]
      linarith
    rw [F_tail, hs]; norm_num
  linarith

lemma mass_neg_ends (a b : ℝ) (h : a ≤ b) : mass (-b) (-a) = mass a b := by
  rw [Shape.mass_eq (neg_le_neg h), Shape.mass_eq h, F_neg, F_neg]; ring

lemma Q_neg_ends {a b : ℝ} (h : a < b) {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) :
    Shape.Q (-b) (-a) t = -Shape.Q a b (1 - t) := by
  apply F_strict.injective
  have h1t : 1 - t ∈ Icc (0:ℝ) 1 := ⟨by linarith [ht.2], by linarith [ht.1]⟩
  rw [F_neg (Shape.Q a b (1 - t)), Q_prob (neg_lt_neg h), Q_prob h, clip_id ht, clip_id h1t,
    F_neg, mass_neg_ends a b h.le, Shape.mass_eq h.le]
  ring

structure Reflected (C D : Curve) : Prop where
  a_eq : C.a = -D.b
  b_eq : C.b = -D.a
  phys : ∀ x, C.physical (-x) = -D.physical x

lemma Reflected.mass_eq {C D : Curve} (h : Reflected C D) (hD : D.a < D.b) :
    C.m = D.m := by
  unfold Curve.m
  rw [h.a_eq, h.b_eq]
  exact mass_neg_ends D.a D.b hD.le

lemma Reflected.signal_ae {C D : Curve} (h : Reflected C D) (hD : D.a < D.b) :
    ∀ᵐ t ∂Shape.uniform, C.signal t = flipFn D.signal t := by
  filter_upwards [uniform_ae] with t ht
  have ht' := Ioo_subset_Icc_self ht
  unfold Curve.signal flipFn
  rw [h.a_eq, h.b_eq, Q_neg_ends hD ht', h.phys]

lemma avg_congr_ae {f g : ℝ → ℝ} (h : f =ᵐ[Shape.uniform] g) : avg f = avg g :=
  integral_congr_ae h

lemma den_congr_ae {f g : ℝ → ℝ} (h : f =ᵐ[Shape.uniform] g) (y : ℝ) : den f y = den g y :=
  avg_congr_ae (h.mono fun _ e => by dsimp only; rw [e])

lemma num_congr_ae {f g : ℝ → ℝ} (h : f =ᵐ[Shape.uniform] g) (y : ℝ) : num f y = num g y :=
  avg_congr_ae (h.mono fun _ e => by dsimp only; rw [e])

lemma fit_congr_ae {a₁ a₂ b₁ b₂ : ℝ → ℝ} (ha : a₁ =ᵐ[Shape.uniform] a₂)
    (hb : b₁ =ᵐ[Shape.uniform] b₂) (M n : ℝ) : fit M n a₁ b₁ = fit M n a₂ b₂ := by
  ext y; unfold fit; rw [num_congr_ae ha, num_congr_ae hb, den_congr_ae ha, den_congr_ae hb]

lemma refit_congr_ae {a₁ a₂ b₁ b₂ : ℝ → ℝ} (ha : a₁ =ᵐ[Shape.uniform] a₂)
    (hb : b₁ =ᵐ[Shape.uniform] b₂) (M c t : ℝ) : refit M c a₁ b₁ t = refit M c a₂ b₂ t :=
  fit_congr_ae (ha.mono fun _ e => by simp [shift, e]) (hb.mono fun _ e => by simp [shift, e]) _ _

lemma Rbar_congr_ae {a₁ a₂ : ℝ → ℝ} (ha : a₁ =ᵐ[Shape.uniform] a₂) (d : ℝ → ℝ) :
    Rbar a₁ d = Rbar a₂ d :=
  avg_congr_ae (ha.mono fun _ e => by dsimp only; rw [e])

lemma G_congr_ae {a₁ a₂ : ℝ → ℝ} (ha : a₁ =ᵐ[Shape.uniform] a₂) (d : ℝ → ℝ) :
    G a₁ d =ᵐ[Shape.uniform] G a₂ d :=
  ha.mono fun _ e => by simp [G, e]

lemma D_congr_ae {a₁ a₂ b₁ b₂ : ℝ → ℝ} (ha : a₁ =ᵐ[Shape.uniform] a₂)
    (hb : b₁ =ᵐ[Shape.uniform] b₂) (M c t : ℝ) : D M c a₁ b₁ t = D M c a₂ b₂ t := by
  have ha' : shift a₁ (c * t) =ᵐ[Shape.uniform] shift a₂ (c * t) :=
    ha.mono fun _ e => by simp [shift, e]
  have hb' : shift b₁ (-c * t) =ᵐ[Shape.uniform] shift b₂ (-c * t) :=
    hb.mono fun _ e => by simp [shift, e]
  unfold D joint
  rw [fit_congr_ae ha' hb', Rbar_congr_ae ha', Rbar_congr_ae hb']

lemma debit_congr_ae {a₁ a₂ b₁ b₂ : ℝ → ℝ} (ha : a₁ =ᵐ[Shape.uniform] a₂)
    (hb : b₁ =ᵐ[Shape.uniform] b₂) (M c t : ℝ) : debit M c a₁ b₁ t = debit M c a₂ b₂ t := by
  unfold debit
  rw [D_congr_ae ha hb, D_congr_ae ha hb, fit_congr_ae ha hb, Rbar_congr_ae hb]
  have hga : GA M c a₁ b₁ t =ᵐ[Shape.uniform] GA M c a₂ b₂ t := by
    unfold GA; rw [refit_congr_ae ha hb]
    exact G_congr_ae (ha.mono fun _ e => by simp [shift, e]) _
  have hgb : GB M c a₁ b₁ t =ᵐ[Shape.uniform] GB M c a₂ b₂ t := by
    unfold GB; rw [refit_congr_ae ha hb]
    exact G_congr_ae (hb.mono fun _ e => by simp [shift, e]) _
  rw [avg_congr_ae hga, avg_congr_ae hgb]

lemma variance_congr_ae {f g : ℝ → ℝ} (h : f =ᵐ[Shape.uniform] g) :
    Cal.variance f = Cal.variance g := by
  unfold Cal.variance
  congr 1
  · exact avg_congr_ae (h.mono fun _ e => by dsimp only; rw [e])
  · rw [avg_congr_ae h]

lemma sd_congr_ae {f g : ℝ → ℝ} (h : f =ᵐ[Shape.uniform] g) : sd f = sd g := by
  unfold sd; rw [variance_congr_ae h]

/-- Reduce all 5 integral fields of a `rev = true` link to the positive-side pair `(CA, CB)`. -/
theorem link_of_reflected (J : Link) (hrev : J.rev = true) {CA CB : Curve}
    (hA : Reflected J.A.P CA) (hB : Reflected J.B.P CB)
    (hCA : CA.a < CA.b) (hCB : CB.a < CB.b) :
    let M := CA.m / CB.m
    let t := J.t
    Cal.debit J.M J.c J.A.P.signal J.B.P.signal t = Cal.debit M 0.2 CA.signal CB.signal t ∧
    J.sign * avg J.hA = avg (HA M 0.2 CA.signal CB.signal J.rates.lowA t) ∧
    J.sign * avg J.hB = avg (HB M 0.2 CA.signal CB.signal J.rates.lowB t) ∧
    sd J.hA = sd (HA M 0.2 CA.signal CB.signal J.rates.lowA t) ∧
    sd J.hB = sd (HB M 0.2 CA.signal CB.signal J.rates.lowB t) := by
  have hM : J.M = CA.m / CB.m := by
    unfold Link.M; rw [hA.mass_eq hCA, hB.mass_eq hCB]
  have hs : J.sign = -1 := by simp [Link.sign, hrev]
  have hc : J.c = -0.2 := by simp [Link.c, hs]
  have sA := hA.signal_ae hCA
  have sB := hB.signal_ae hCB
  have hHA : J.hA =ᵐ[Shape.uniform] flipFn (HA (CA.m / CB.m) 0.2 CA.signal CB.signal J.rates.lowA J.t) := by
    unfold Link.hA
    rw [hM, hc, hs, neg_one_mul, ← HA_flipFn]
    unfold HA change
    by_cases ht : J.t = 0
    · filter_upwards with x; simp [ht]
    · have h1 : GA (CA.m / CB.m) (-0.2) J.A.P.signal J.B.P.signal J.t =ᵐ[Shape.uniform]
          GA (CA.m / CB.m) (-0.2) (flipFn CA.signal) (flipFn CB.signal) J.t := by
        unfold GA; rw [refit_congr_ae sA sB]; exact G_congr_ae (sA.mono fun _ e => by simp [shift, e]) _
      have h0 : GA (CA.m / CB.m) (-0.2) J.A.P.signal J.B.P.signal 0 =ᵐ[Shape.uniform]
          GA (CA.m / CB.m) (-0.2) (flipFn CA.signal) (flipFn CB.signal) 0 := by
        unfold GA; rw [refit_congr_ae sA sB]; exact G_congr_ae (sA.mono fun _ e => by simp [shift, e]) _
      filter_upwards [h1, h0] with x e1 e0
      simp only [ht, if_false, e1, e0]
  have hHB : J.hB =ᵐ[Shape.uniform] flipFn (HB (CA.m / CB.m) 0.2 CA.signal CB.signal J.rates.lowB J.t) := by
    unfold Link.hB
    rw [hM, hc, hs, neg_one_mul, ← HB_flipFn]
    unfold HB change
    by_cases ht : J.t = 0
    · filter_upwards with x; simp [ht]
    · have h1 : GB (CA.m / CB.m) (-0.2) J.A.P.signal J.B.P.signal J.t =ᵐ[Shape.uniform]
          GB (CA.m / CB.m) (-0.2) (flipFn CA.signal) (flipFn CB.signal) J.t := by
        unfold GB; rw [refit_congr_ae sA sB]; exact G_congr_ae (sB.mono fun _ e => by simp [shift, e]) _
      have h0 : GB (CA.m / CB.m) (-0.2) J.A.P.signal J.B.P.signal 0 =ᵐ[Shape.uniform]
          GB (CA.m / CB.m) (-0.2) (flipFn CA.signal) (flipFn CB.signal) 0 := by
        unfold GB; rw [refit_congr_ae sA sB]; exact G_congr_ae (sB.mono fun _ e => by simp [shift, e]) _
      filter_upwards [h1, h0] with x e1 e0
      simp only [ht, if_false, e1, e0]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [hM, hc, debit_congr_ae sA sB, debit_flipFn]
  · rw [hs, avg_congr_ae hHA, avg_flipFn]; ring
  · rw [hs, avg_congr_ae hHB, avg_flipFn]; ring
  · rw [sd_congr_ae hHA, sd_flipFn]
  · rw [sd_congr_ae hHB, sd_flipFn]

end Symmetry

/-! ### 4. Exact 1D overlap identities and `u`-derivatives -/

section OverlapDerivs

variable {a b : ℝ → ℝ} {l r L R M c : ℝ}

def varSolo (f : ℝ → ℝ) (y : ℝ) : ℝ :=
  avg (fun s => (f s - solo f y) ^ 2 * phi (y - f s)) / den f y

lemma varSolo_nonneg (h : Arc a l r) (y : ℝ) : 0 ≤ varSolo a y :=
  div_nonneg (integral_nonneg fun _ => mul_nonneg (sq_nonneg _) (phi_pos _).le) (den_pos h y).le

lemma varSolo_le (h : Arc a l r) (y : ℝ) : varSolo a y ≤ (r - l) ^ 2 := by
  have hd := den_pos h y
  rw [varSolo, div_le_iff₀ hd, den, ← avg_scale]
  refine integral_mono_ae ?_ ?_ ?_
  · exact (((h.small.sub (small_const _)).pow 2).mul
      (h.small.comp (continuous_phi.comp (continuous_const.sub continuous_id)))).int
  · exact ((small_const _).mul
      (h.small.comp (continuous_phi.comp (continuous_const.sub continuous_id)))).int
  · filter_upwards [h.profile.range] with s hs
    have hsol : solo a y ∈ Icc l r := by
      rw [← h.solo_eq zero_lt_one]
      exact (h.within zero_lt_one).predict y
    have hdiff : |a s - solo a y| ≤ r - l := by
      rw [abs_le]; constructor <;> linarith [hs.1, hs.2, hsol.1, hsol.2]
    have hsq : (a s - solo a y) ^ 2 ≤ (r - l) ^ 2 := by
      have := sq_le_sq.mpr (hdiff.trans (le_abs_self _))
      simpa only [sq_abs] using this
    exact mul_le_mul_of_nonneg_right hsq (phi_pos _).le

lemma hasDerivAt_den (h : Arc a l r) (y : ℝ) :
    HasDerivAt (den a) (-(y - solo a y) * den a y) y := by
  let F (u s : ℝ) := phi (u - a s)
  let F' (u s : ℝ) := -(u - a s) * phi (u - a s)
  have hd : ∀ s u, HasDerivAt (fun x => F x s) (F' u s) u := fun s u => by
    have := (phi_deriv (u - a s)).comp u ((hasDerivAt_id' u).sub_const (a s))
    simpa [F, F'] using this
  have hC : ∀ᵐ s ∂Shape.uniform, |a s| ≤ |l| + |r| := by
    filter_upwards [h.profile.range] with s hs
    rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs l, le_abs_self r,
      abs_nonneg l, abs_nonneg r]
  have hdom : ∀ᵐ s ∂Shape.uniform, ∀ u ∈ Metric.ball y 1,
      ‖F' u s‖ ≤ (|y| + 1 + (|l| + |r|)) * phi 0 := by
    filter_upwards [hC] with s hs u hu
    rw [Metric.mem_ball, Real.dist_eq] at hu
    have hu' : |u| ≤ |y| + 1 := by have := abs_sub_abs_le_abs_sub u y; linarith
    rw [Real.norm_eq_abs]; simp only [F', abs_mul, abs_neg, abs_of_pos (phi_pos _)]
    have h1 : |u - a s| ≤ |y| + 1 + (|l| + |r|) :=
      (abs_sub _ _).trans (add_le_add hu' hs)
    exact mul_le_mul h1 (phi_le_phi_zero _) (phi_pos _).le (by positivity)
  have hphi_s (u : ℝ) : Small (fun s => phi (u - a s)) :=
    h.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
  have hintF (u : ℝ) : Integrable (F u) Shape.uniform := (hphi_s u).int
  have hintF' : Integrable (F' y) Shape.uniform :=
    (((small_const y).sub h.small).neg.mul (hphi_s y)).int
  have hres := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := Shape.uniform)
    (x₀ := y) (F := F) (F' := F') (ε := 1) one_pos
    (.of_forall fun u => (hintF u).aestronglyMeasurable) (hintF y)
    hintF'.aestronglyMeasurable hdom (integrable_const _)
    (.of_forall fun s u _ => hd s u)).2
  apply hres.congr_deriv
  have heq : (fun s => F' y s) = fun s => (-y) * phi (y - a s) + a s * phi (y - a s) := by
    ext s; simp only [F']; ring
  have hi1 : Integrable (fun s => (-y) * phi (y - a s)) Shape.uniform :=
    ((small_const (-y)).mul (hphi_s y)).int
  have hi2 : Integrable (fun s => a s * phi (y - a s)) Shape.uniform :=
    (h.small.mul (hphi_s y)).int
  rw [heq, integral_add hi1 hi2, integral_const_mul]
  change (-y) * den a y + num a y = -(y - solo a y) * den a y
  have hs : solo a y * den a y = num a y := div_mul_cancel₀ _ (den_pos h y).ne'
  linarith

lemma hasDerivAt_num (h : Arc a l r) (y : ℝ) :
    HasDerivAt (num a) (avg (fun s => a s * (-(y - a s)) * phi (y - a s))) y := by
  let F (u s : ℝ) := a s * phi (u - a s)
  let F' (u s : ℝ) := a s * (-(u - a s)) * phi (u - a s)
  have hC : ∀ᵐ s ∂Shape.uniform, |a s| ≤ |l| + |r| := by
    filter_upwards [h.profile.range] with s hs
    rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs l, le_abs_self r,
      abs_nonneg l, abs_nonneg r]
  have hdom : ∀ᵐ s ∂Shape.uniform, ∀ u ∈ Metric.ball y 1,
      ‖F' u s‖ ≤ (|l| + |r|) * (|y| + 1 + (|l| + |r|)) * phi 0 := by
    filter_upwards [hC] with s hs u hu
    rw [Metric.mem_ball, Real.dist_eq] at hu
    have hu' : |u| ≤ |y| + 1 := by have := abs_sub_abs_le_abs_sub u y; linarith
    rw [Real.norm_eq_abs]; simp only [F', abs_mul, abs_neg, abs_of_pos (phi_pos _)]
    have h1 : |u - a s| ≤ |y| + 1 + (|l| + |r|) :=
      (abs_sub _ _).trans (add_le_add hu' hs)
    have h3 : |a s| * |u - a s| ≤ (|l| + |r|) * (|y| + 1 + (|l| + |r|)) :=
      mul_le_mul hs h1 (abs_nonneg _) (by positivity)
    exact mul_le_mul h3 (phi_le_phi_zero _) (phi_pos _).le (by positivity)
  have hphi_s (u : ℝ) : Small (fun s => phi (u - a s)) :=
    h.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
  have hintF (u : ℝ) : Integrable (F u) Shape.uniform := (h.small.mul (hphi_s u)).int
  have hintF' : Integrable (F' y) Shape.uniform :=
    ((h.small.mul ((small_const y).sub h.small).neg).mul (hphi_s y)).int
  have hd : ∀ s u, HasDerivAt (fun x => F x s) (F' u s) u := fun s u => by
    have := ((phi_deriv (u - a s)).comp u ((hasDerivAt_id' u).sub_const (a s))).const_mul (a s)
    apply this.congr_deriv; simp only [F', mul_one]; ring
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := Shape.uniform)
    (x₀ := y) (F := F) (F' := F') (ε := 1) one_pos
    (.of_forall fun u => (hintF u).aestronglyMeasurable) (hintF y)
    hintF'.aestronglyMeasurable hdom (integrable_const _)
    (.of_forall fun s u _ => hd s u)).2

lemma hasDerivAt_solo (h : Arc a l r) (y : ℝ) :
    HasDerivAt (solo a) (varSolo a y) y := by
  have hd := den_pos h y
  have hq := (hasDerivAt_num h y).div (hasDerivAt_den h y) hd.ne'
  apply hq.congr_deriv
  have h1 : avg (fun s => a s * (-(y - a s)) * phi (y - a s)) =
      avg (fun s => (a s - solo a y) ^ 2 * phi (y - a s)) +
      (solo a y - y) * num a y := by
    have hphi : Small (fun s => phi (y - a s)) :=
      h.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
    have h0 : avg (fun s => (a s - solo a y) * phi (y - a s)) = 0 := by
      have heq : (fun s => (a s - solo a y) * phi (y - a s)) =
          fun s => a s * phi (y - a s) - solo a y * phi (y - a s) := by ext s; ring
      rw [heq, avg_sub (h.small.mul hphi) ((small_const _).mul hphi), avg_scale]
      change num a y - solo a y * den a y = 0
      rw [solo, div_mul_cancel₀ _ hd.ne', sub_self]
    have hdecomp : (fun s => a s * (-(y - a s)) * phi (y - a s)) =
        fun s => (a s - solo a y) ^ 2 * phi (y - a s) +
          (2 * solo a y - y) * ((a s - solo a y) * phi (y - a s)) +
          (solo a y - y) * (solo a y * phi (y - a s)) := by
      ext s; ring
    rw [hdecomp, avg_add
      ((((h.small.sub (small_const _)).pow 2).mul hphi).add
        ((small_const _).mul ((h.small.sub (small_const _)).mul hphi)))
      ((small_const _).mul ((small_const _).mul hphi)),
      avg_add (((h.small.sub (small_const _)).pow 2).mul hphi)
        ((small_const _).mul ((h.small.sub (small_const _)).mul hphi)),
      avg_scale, avg_scale, avg_scale, h0, mul_zero, add_zero]
    change avg (fun s => (a s - solo a y) ^ 2 * phi (y - a s)) +
        (solo a y - y) * (solo a y * den a y) = _
    rw [solo, div_mul_cancel₀ _ hd.ne']
  rw [h1, varSolo]
  have hs : num a y = solo a y * den a y := (div_mul_cancel₀ _ hd.ne').symm
  field_simp [hd.ne']
  rw [hs]; ring

/-- Weights and shifted residuals in the A-frame (`z = y - c*u`) and B-frame (`z = y + c*u`). -/
def wAA (M c : ℝ) (a b : ℝ → ℝ) (u z : ℝ) : ℝ :=
  (M * den a z) / (M * den a z + (1 + u) * den b (z + 2 * c * u))

def wBA (M c : ℝ) (a b : ℝ → ℝ) (u z : ℝ) : ℝ :=
  ((1 + u) * den b (z + 2 * c * u)) / (M * den a z + (1 + u) * den b (z + 2 * c * u))

def hAFn (M c : ℝ) (a b : ℝ → ℝ) (u z : ℝ) : ℝ :=
  wBA M c a b u z * ((solo b (z + 2 * c * u) - 2 * c * u) - solo a z)

def dhAFn (M c : ℝ) (a b : ℝ → ℝ) (u z : ℝ) : ℝ :=
  wBA M c a b u z * (-2 * c * (1 - varSolo b (z + 2 * c * u)) +
    wAA M c a b u z * ((solo b (z + 2 * c * u) - 2 * c * u) - solo a z) *
      ((1 + u)⁻¹ - 2 * c * (z + 2 * c * u - solo b (z + 2 * c * u))))

def wAB (M c : ℝ) (a b : ℝ → ℝ) (u z : ℝ) : ℝ :=
  (M * den a (z - 2 * c * u)) / (M * den a (z - 2 * c * u) + (1 + u) * den b z)

def wBB (M c : ℝ) (a b : ℝ → ℝ) (u z : ℝ) : ℝ :=
  ((1 + u) * den b z) / (M * den a (z - 2 * c * u) + (1 + u) * den b z)

def hBFn (M c : ℝ) (a b : ℝ → ℝ) (u z : ℝ) : ℝ :=
  -wAB M c a b u z * (solo b z - (solo a (z - 2 * c * u) + 2 * c * u))

def dhBFn (M c : ℝ) (a b : ℝ → ℝ) (u z : ℝ) : ℝ :=
  wAB M c a b u z * (2 * c * (1 - varSolo a (z - 2 * c * u)) +
    wBB M c a b u z * (solo b z - (solo a (z - 2 * c * u) + 2 * c * u)) *
      ((1 + u)⁻¹ - 2 * c * (z - 2 * c * u - solo a (z - 2 * c * u))))

lemma refit_eq_soloA_add_hA (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    refit M c a b u (z + c * u) = solo a z + c * u + hAFn M c a b u z := by
  have hd : 0 < M * den a z + (1 + u) * den b (z + 2 * c * u) :=
    add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))
  unfold refit fit hAFn wBA
  rw [den_shift, den_shift, num_shift h, num_shift k]
  have e1 : z + c * u - c * u = z := by ring
  have e2 : z + c * u - -c * u = z + 2 * c * u := by ring
  rw [e1, e2]
  set d := M * den a z + (1 + u) * den b (z + 2 * c * u)
  have hd' : d ≠ 0 := hd.ne'
  rw [div_eq_iff hd']
  have hrhs : (solo a z + c * u + (1 + u) * den b (z + 2 * c * u) / d *
      (solo b (z + 2 * c * u) - 2 * c * u - solo a z)) * d =
      (solo a z + c * u) * d + (1 + u) * den b (z + 2 * c * u) *
      (solo b (z + 2 * c * u) - 2 * c * u - solo a z) := by
    rw [add_mul, mul_right_comm ((1 + u) * den b (z + 2 * c * u) / d), div_mul_cancel₀ _ hd']
  rw [hrhs]; dsimp only [d]; ring

lemma refit_eq_soloB_add_hB (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    refit M c a b u (z - c * u) = solo b z - c * u + hBFn M c a b u z := by
  have hd : 0 < M * den a (z - 2 * c * u) + (1 + u) * den b z :=
    add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))
  unfold refit fit hBFn wAB
  rw [den_shift, den_shift, num_shift h, num_shift k]
  have e1 : z - c * u - c * u = z - 2 * c * u := by ring
  have e2 : z - c * u - -c * u = z := by ring
  rw [e1, e2]
  set d := M * den a (z - 2 * c * u) + (1 + u) * den b z
  have hd' : d ≠ 0 := hd.ne'
  rw [div_eq_iff hd']
  have hrhs : (solo b z - c * u + -(M * den a (z - 2 * c * u) / d) *
      (solo b z - (solo a (z - 2 * c * u) + 2 * c * u))) * d =
      (solo b z - c * u) * d - M * den a (z - 2 * c * u) *
      (solo b z - (solo a (z - 2 * c * u) + 2 * c * u)) := by
    rw [add_mul, neg_mul, neg_mul, mul_right_comm (M * den a (z - 2 * c * u) / d),
      div_mul_cancel₀ _ hd']
    ring
  rw [hrhs]; dsimp only [d]; ring

lemma hasDerivAt_hAFn (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    HasDerivAt (fun v => hAFn M c a b v z) (dhAFn M c a b u z) u := by
  have hda := den_pos h z
  have hdb := den_pos k (z + 2 * c * u)
  have hden : 0 < M * den a z + (1 + u) * den b (z + 2 * c * u) :=
    add_pos (mul_pos p hda) (mul_pos q hdb)
  have harg : HasDerivAt (fun v => z + 2 * c * v) (2 * c) u := by
    simpa only [mul_one] using (((hasDerivAt_id' u).const_mul (2 * c)).const_add z)
  have hd_denB : HasDerivAt (fun v => den b (z + 2 * c * v))
      (-2 * c * (z + 2 * c * u - solo b (z + 2 * c * u)) * den b (z + 2 * c * u)) u := by
    have := (hasDerivAt_den k (z + 2 * c * u)).comp u harg
    apply this.congr_deriv; ring
  have hd_soloB : HasDerivAt (fun v => solo b (z + 2 * c * v))
      (2 * c * varSolo b (z + 2 * c * u)) u := by
    have := (hasDerivAt_solo k (z + 2 * c * u)).comp u harg
    apply this.congr_deriv; ring
  have hd_numW : HasDerivAt (fun v => (1 + v) * den b (z + 2 * c * v))
      (den b (z + 2 * c * u) + (1 + u) * (-2 * c * (z + 2 * c * u - solo b (z + 2 * c * u)) *
        den b (z + 2 * c * u))) u := by
    have := ((hasDerivAt_id' u).const_add 1).mul hd_denB
    apply this.congr_deriv; ring
  have hd_wB : HasDerivAt (fun v => wBA M c a b v z)
      (wAA M c a b u z * wBA M c a b u z *
        ((1 + u)⁻¹ - 2 * c * (z + 2 * c * u - solo b (z + 2 * c * u)))) u := by
    have := hd_numW.div (hd_numW.const_add (M * den a z)) hden.ne'
    apply this.congr_deriv
    unfold wAA wBA
    field_simp [hden.ne', q.ne']
    ring
  have hd_gap : HasDerivAt (fun v => (solo b (z + 2 * c * v) - 2 * c * v) - solo a z)
      (-2 * c * (1 - varSolo b (z + 2 * c * u))) u := by
    have := (hd_soloB.sub ((hasDerivAt_id' u).const_mul (2 * c))).sub_const (solo a z)
    apply this.congr_deriv; ring
  have := hd_wB.mul hd_gap
  apply this.congr_deriv
  unfold dhAFn; ring

lemma hasDerivAt_hBFn (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    HasDerivAt (fun v => hBFn M c a b v z) (dhBFn M c a b u z) u := by
  have hda := den_pos h (z - 2 * c * u)
  have hdb := den_pos k z
  have hden : 0 < M * den a (z - 2 * c * u) + (1 + u) * den b z :=
    add_pos (mul_pos p hda) (mul_pos q hdb)
  have harg : HasDerivAt (fun v => z - 2 * c * v) (-2 * c) u := by
    have := ((hasDerivAt_id' u).const_mul (2 * c)).const_sub z
    apply this.congr_deriv; ring
  have hd_denA : HasDerivAt (fun v => den a (z - 2 * c * v))
      (2 * c * (z - 2 * c * u - solo a (z - 2 * c * u)) * den a (z - 2 * c * u)) u := by
    have := (hasDerivAt_den h (z - 2 * c * u)).comp u harg
    apply this.congr_deriv; ring
  have hd_soloA : HasDerivAt (fun v => solo a (z - 2 * c * v))
      (-2 * c * varSolo a (z - 2 * c * u)) u := by
    have := (hasDerivAt_solo h (z - 2 * c * u)).comp u harg
    apply this.congr_deriv; ring
  have hd_numA : HasDerivAt (fun v => M * den a (z - 2 * c * v))
      (M * (2 * c * (z - 2 * c * u - solo a (z - 2 * c * u)) * den a (z - 2 * c * u))) u :=
    hd_denA.const_mul M
  have hd_denB : HasDerivAt (fun v => (1 + v) * den b z) (den b z) u := by
    simpa only [one_mul] using ((hasDerivAt_id' u).const_add 1).mul_const (den b z)
  have hd_wA : HasDerivAt (fun v => wAB M c a b v z)
      (-wAB M c a b u z * wBB M c a b u z *
        ((1 + u)⁻¹ - 2 * c * (z - 2 * c * u - solo a (z - 2 * c * u)))) u := by
    have := hd_numA.div (hd_numA.add hd_denB) hden.ne'
    apply this.congr_deriv
    simp only [Pi.add_apply]
    unfold wAB wBB
    field_simp [hden.ne', q.ne']
    ring
  have hd_gap : HasDerivAt (fun v => solo b z - (solo a (z - 2 * c * v) + 2 * c * v))
      (-2 * c * (1 - varSolo a (z - 2 * c * u))) u := by
    have := (hd_soloA.add ((hasDerivAt_id' u).const_mul (2 * c))).const_sub (solo b z)
    apply this.congr_deriv; ring
  have := hd_wA.neg.mul hd_gap
  apply this.congr_deriv
  simp only [Pi.neg_apply]
  unfold dhBFn; ring

lemma wAA_nonneg (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    0 ≤ wAA M c a b u z :=
  div_nonneg (mul_nonneg p.le (den_pos h _).le)
    (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).le

lemma wBA_nonneg (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    0 ≤ wBA M c a b u z :=
  div_nonneg (mul_nonneg q.le (den_pos k _).le)
    (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).le

lemma wAA_add_wBA (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    wAA M c a b u z + wBA M c a b u z = 1 := by
  have hd := (add_pos (mul_pos p (den_pos h z)) (mul_pos q (den_pos k (z + 2 * c * u)))).ne'
  unfold wAA wBA; rw [← add_div, div_self hd]

lemma wAB_nonneg (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    0 ≤ wAB M c a b u z :=
  div_nonneg (mul_nonneg p.le (den_pos h _).le)
    (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).le

lemma wBB_nonneg (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    0 ≤ wBB M c a b u z :=
  div_nonneg (mul_nonneg q.le (den_pos k _).le)
    (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).le

lemma wAB_add_wBB (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    wAB M c a b u z + wBB M c a b u z = 1 := by
  have hd := (add_pos (mul_pos p (den_pos h (z - 2 * c * u))) (mul_pos q (den_pos k z))).ne'
  unfold wAB wBB; rw [← add_div, div_self hd]

lemma solo_mem_Icc (h : Arc a l r) (z : ℝ) : solo a z ∈ Icc l r := by
  rw [← h.solo_eq zero_lt_one]; exact (h.within zero_lt_one).predict z

lemma abs_hAFn_le (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    |hAFn M c a b u z| ≤ |l| + |r| + |L| + |R| + 2 * |c| * |u| := by
  have hw0 := wBA_nonneg (c := c) h k p q z
  have hw1 : wBA M c a b u z ≤ 1 := by
    linarith [wAA_nonneg (c := c) h k p q z, wAA_add_wBA (c := c) h k p q z]
  have ha := solo_mem_Icc h z
  have hb := solo_mem_Icc k (z + 2 * c * u)
  unfold hAFn
  rw [abs_mul, abs_of_nonneg hw0]
  refine (mul_le_of_le_one_left (abs_nonneg _) hw1).trans ?_
  rw [abs_le]
  have hc : |2 * c * u| = 2 * |c| * |u| := by
    rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
  constructor <;> linarith [ha.1, ha.2, hb.1, hb.2, neg_le_abs l, le_abs_self r,
    neg_le_abs L, le_abs_self R, abs_nonneg l, abs_nonneg r, abs_nonneg L, abs_nonneg R,
    neg_le_abs (2 * c * u), le_abs_self (2 * c * u)]

lemma abs_hBFn_le (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (z : ℝ) :
    |hBFn M c a b u z| ≤ |l| + |r| + |L| + |R| + 2 * |c| * |u| := by
  have hw0 := wAB_nonneg (c := c) h k p q z
  have hw1 : wAB M c a b u z ≤ 1 := by
    linarith [wBB_nonneg (c := c) h k p q z, wAB_add_wBB (c := c) h k p q z]
  have ha := solo_mem_Icc h (z - 2 * c * u)
  have hb := solo_mem_Icc k z
  unfold hBFn
  rw [abs_mul, abs_neg, abs_of_nonneg hw0]
  refine (mul_le_of_le_one_left (abs_nonneg _) hw1).trans ?_
  rw [abs_le]
  have hc : |2 * c * u| = 2 * |c| * |u| := by
    rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
  constructor <;> linarith [ha.1, ha.2, hb.1, hb.2, neg_le_abs l, le_abs_self r,
    neg_le_abs L, le_abs_self R, abs_nonneg l, abs_nonneg r, abs_nonneg L, abs_nonneg R,
    neg_le_abs (2 * c * u), le_abs_self (2 * c * u)]

lemma phi_sub_le_exp {x C : ℝ} (hx : |x| ≤ C) (z : ℝ) :
    phi (z - x) ≤ phi 0 * exp (-(z ^ 2 / 2) + C * |z|) := by
  rw [phi_eq, phi_zero_eq]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply exp_le_exp.mpr
  have hm : x * z ≤ C * |z| :=
    (le_abs_self _).trans ((abs_mul _ _).le.trans (mul_le_mul_of_nonneg_right hx (abs_nonneg _)))
  nlinarith [sq_nonneg x]

lemma den_le_exp_bound (h : Arc a l r) (z : ℝ) :
    den a z ≤ phi 0 * exp (-(z ^ 2 / 2) + (|l| + |r|) * |z|) := by
  unfold den
  have hconst : avg (fun _ => phi 0 * exp (-(z ^ 2 / 2) + (|l| + |r|) * |z|)) =
      phi 0 * exp (-(z ^ 2 / 2) + (|l| + |r|) * |z|) := avg_const _
  rw [← hconst]
  refine integral_mono_ae ?_ (integrable_const _) ?_
  · exact (h.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))).int
  · filter_upwards [h.profile.range] with s hs
    have has : |a s| ≤ |l| + |r| := by
      rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs l, le_abs_self r,
        abs_nonneg l, abs_nonneg r]
    exact phi_sub_le_exp has z

lemma integrable_poly_phi_shift {x : ℝ} (k : ℕ) :
    Integrable (fun z : ℝ => |z| ^ k * phi (z - x)) volume := by
  have hm : Moderate (fun z : ℝ => |z| ^ k) := by
    refine ⟨by fun_prop, (k.factorial : ℝ), 1, by positivity, fun z => ?_⟩
    rw [abs_of_nonneg (pow_nonneg (abs_nonneg z) k), one_mul]
    have h1 := Real.pow_div_factorial_le_exp |z| (abs_nonneg z) k
    rw [div_le_iff₀ (by positivity)] at h1
    linarith
  have hi := (hm.mul (moderate_tilt x)).integrable 0 1
  have hp := pdf_integrable (v := 1) (m := 0) one_ne_zero hi
  refine hp.congr (Filter.Eventually.of_forall fun z => ?_)
  change phi z * (|z| ^ k * tilt x z) = |z| ^ k * phi (z - x)
  rw [phi_eq, phi_eq, tilt]
  rw [show -((z - x) ^ 2) / 2 = -(z ^ 2) / 2 + (x * z - x ^ 2 / 2) by ring, exp_add]
  ring

lemma integrable_poly_exp_gauss (C : ℝ) (k : ℕ) :
    Integrable (fun z : ℝ => |z| ^ k * (phi 0 * exp (-(z ^ 2 / 2) + C * |z|))) volume := by
  have hm : Moderate (fun z : ℝ => |z| ^ k * exp (C * |z|)) := by
    refine ⟨by fun_prop, (k.factorial : ℝ), max C 0 + 1, by positivity, fun z => ?_⟩
    rw [abs_of_nonneg (mul_nonneg (pow_nonneg (abs_nonneg z) k) (exp_pos _).le)]
    have h1 := Real.pow_div_factorial_le_exp |z| (abs_nonneg z) k
    rw [div_le_iff₀ (by positivity)] at h1
    have h2 : exp (C * |z|) ≤ exp (max C 0 * |z|) :=
      exp_le_exp.mpr (mul_le_mul_of_nonneg_right (le_max_left _ _) (abs_nonneg _))
    calc |z| ^ k * exp (C * |z|)
        ≤ (exp |z| * (k.factorial : ℝ)) * exp (max C 0 * |z|) :=
          mul_le_mul (by linarith) h2 (exp_pos _).le (by positivity)
      _ = (k.factorial : ℝ) * exp ((max C 0 + 1) * |z|) := by
          rw [add_mul, one_mul, exp_add]; ring
  have hp := pdf_integrable (v := 1) (m := 0) one_ne_zero (hm.integrable 0 1)
  refine hp.congr (Filter.Eventually.of_forall fun z => ?_)
  change phi z * (|z| ^ k * exp (C * |z|)) = |z| ^ k * (phi 0 * exp (-(z ^ 2 / 2) + C * |z|))
  rw [phi_eq, phi_zero_eq, exp_add, neg_div]
  ring

lemma integrable_poly_den (h : Arc a l r) (k : ℕ) :
    Integrable (fun z : ℝ => |z| ^ k * den a z) volume := by
  refine (integrable_poly_exp_gauss (|l| + |r|) k).mono'
    ((by fun_prop : Measurable (fun z : ℝ => |z| ^ k)).mul
      (den_cont h).measurable).aestronglyMeasurable (Filter.Eventually.of_forall fun z => ?_)
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (pow_nonneg (abs_nonneg z) k) (den_pos h z).le)]
  exact mul_le_mul_of_nonneg_left (den_le_exp_bound h z) (pow_nonneg (abs_nonneg z) k)

/-- Exact Pythagorean identity for `Rbar(shift b (-cu), refit u)`. -/
theorem Rbar_B_eq_overlap (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) :
    Rbar (shift b (-c * u)) (refit M c a b u) - Rbar b (solo b) =
      ∫ z, hBFn M c a b u z ^ 2 * den b z := by
  have hr : Moderate (refit M c a b u) := (h.shifted _).fit_mod (k.shifted _) p q
  have hsb : Moderate (solo b) := k.solo_mod
  have hH_le := abs_hBFn_le (c := c) h k p q
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * |u|
  have hH_meas : Measurable (hBFn M c a b u) := by
    have c1 : Continuous (fun z => den a (z - 2 * c * u)) :=
      (den_cont h).comp (continuous_id.sub continuous_const)
    have c2 : Continuous (den b) := den_cont k
    have c3 : Continuous (solo b) := solo_cont k
    have c4 : Continuous (fun z => solo a (z - 2 * c * u)) :=
      (solo_cont h).comp (continuous_id.sub continuous_const)
    unfold hBFn wAB
    fun_prop
  have hpoint (s : ℝ) :
      risk (refit M c a b u) (b s - c * u) - risk (solo b) (b s) =
        ∫ z, (hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)) * phi (z - b s) := by
    have h1 : risk (refit M c a b u) (b s - c * u) =
        ∫ z, (solo b z - b s + hBFn M c a b u z) ^ 2 * phi (z - b s) := by
      unfold risk
      rw [integral_noise_eq_phi]
      have htr := integral_noise_translate (b s)
        (fun y => (refit M c a b u (y - c * u) - (b s - c * u)) ^ 2)
      have hrew : (fun z => (refit M c a b u (b s - c * u + z) - (b s - c * u)) ^ 2 * phi z) =
          fun z => (refit M c a b u (b s + z - c * u) - (b s - c * u)) ^ 2 * phi z := by
        ext z; rw [show b s - c * u + z = b s + z - c * u by ring]
      rw [hrew, htr]
      congr 1; ext z
      rw [refit_eq_soloB_add_hB (c := c) h k p q z]
      ring
    have h2 : risk (solo b) (b s) = ∫ z, (solo b z - b s) ^ 2 * phi (z - b s) := by
      unfold risk
      rw [integral_noise_eq_phi]
      exact integral_noise_translate (b s) (fun y => (solo b y - b s) ^ 2)
    rw [h1, h2]
    have hi1 : Integrable (fun z => (solo b z - b s + hBFn M c a b u z) ^ 2 * phi (z - b s)) volume := by
      have hi := risk_integrable hr (b s - c * u)
      have hp := pdf_integrable (v := 1) (m := 0) one_ne_zero hi
      have htr := hp.comp_sub_right (b s)
      refine htr.congr (Filter.Eventually.of_forall fun z => ?_)
      change phi (z - b s) * (refit M c a b u (b s - c * u + (z - b s)) - (b s - c * u)) ^ 2 = _
      rw [show b s - c * u + (z - b s) = z - c * u by ring, refit_eq_soloB_add_hB (c := c) h k p q z]
      ring
    have hi2 : Integrable (fun z => (solo b z - b s) ^ 2 * phi (z - b s)) volume := by
      have hi := risk_integrable hsb (b s)
      have hp := pdf_integrable (v := 1) (m := 0) one_ne_zero hi
      have htr := hp.comp_sub_right (b s)
      refine htr.congr (Filter.Eventually.of_forall fun z => ?_)
      change phi (z - b s) * (solo b (b s + (z - b s)) - b s) ^ 2 = _
      rw [add_sub_cancel]; ring
    rw [← integral_sub hi1 hi2]
    congr 1; ext z; ring
  have hsub : Rbar (shift b (-c * u)) (refit M c a b u) - Rbar b (solo b) =
      avg (fun s => ∫ z, (hBFn M c a b u z ^ 2 +
        2 * hBFn M c a b u z * (solo b z - b s)) * phi (z - b s)) := by
    unfold Rbar
    rw [← avg_sub ((k.shifted (-c * u)).small.comp (risk_differentiable hr).continuous)
        (k.small.comp (risk_differentiable hsb).continuous)]
    apply avg_congr; intro s
    simp only [shift, show b s + -c * u = b s - c * u by ring]
    exact hpoint s
  rw [hsub]
  let F (p : ℝ × ℝ) : ℝ :=
    (hBFn M c a b u p.2 ^ 2 + 2 * hBFn M c a b u p.2 * (solo b p.2 - b p.1)) * phi (p.2 - b p.1)
  have hF_int : Integrable F (Shape.uniform.prod volume) := by
    have hmeas : Measurable F := by
      have mb : Measurable b := k.meas
      have ms : Measurable (solo b) := (solo_cont k).measurable
      unfold F; fun_prop
    let C0 := B0 ^ 2 + 2 * B0 * ((|L| + |R|) + (|L| + |R|))
    have hdom_z : Integrable (fun z : ℝ => C0 * (phi 0 * exp (-(z ^ 2 / 2) + (|L| + |R|) * |z|))) volume := by
      have h0 := (integrable_poly_exp_gauss (|L| + |R|) 0).const_mul C0
      simpa only [pow_zero, one_mul] using h0
    have hdom : Integrable (fun p : ℝ × ℝ =>
        C0 * (phi 0 * exp (-(p.2 ^ 2 / 2) + (|L| + |R|) * |p.2|))) (Shape.uniform.prod volume) :=
      hdom_z.comp_snd Shape.uniform
    refine hdom.mono' hmeas.aestronglyMeasurable ?_
    have hae : ∀ᵐ p : ℝ × ℝ ∂(Shape.uniform.prod volume), b p.1 ∈ Icc L R :=
      Measure.quasiMeasurePreserving_fst.ae k.profile.range
    filter_upwards [hae] with ⟨s, z⟩ hs
    have hsol := solo_mem_Icc k z
    have hbs : |b s| ≤ |L| + |R| := by
      rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs L, le_abs_self R, abs_nonneg L, abs_nonneg R]
    have hss : |solo b z| ≤ |L| + |R| := by
      rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs L, le_abs_self R, abs_nonneg L, abs_nonneg R]
    have h1 : |hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)| ≤ C0 := by
      have hh := hH_le z
      have hsq : |hBFn M c a b u z ^ 2| ≤ B0 ^ 2 := by
        rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hh 2
      have hcr : |2 * hBFn M c a b u z * (solo b z - b s)| ≤ 2 * B0 * ((|L| + |R|) + (|L| + |R|)) := by
        rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
        have hsd : |solo b z - b s| ≤ (|L| + |R|) + (|L| + |R|) :=
          (abs_sub _ _).trans (add_le_add hss hbs)
        exact mul_le_mul (mul_le_mul_of_nonneg_left hh (by norm_num)) hsd (abs_nonneg _) (by positivity)
      exact (abs_add_le _ _).trans (add_le_add hsq hcr)
    rw [Real.norm_eq_abs]; simp only [F, abs_mul, abs_of_pos (phi_pos _)]
    exact mul_le_mul h1 (phi_sub_le_exp hbs z) (phi_pos _).le (by positivity)
  change (∫ s, ∫ z, F (s, z) ∂volume ∂Shape.uniform) = _
  rw [integral_integral_swap hF_int]
  congr 1; ext z
  have hphi : Small (fun s => phi (z - b s)) :=
    k.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
  have h0 : avg (fun s => (solo b z - b s) * phi (z - b s)) = 0 := by
    have heq : (fun s => (solo b z - b s) * phi (z - b s)) =
        fun s => solo b z * phi (z - b s) - b s * phi (z - b s) := by ext s; ring
    rw [heq, avg_sub ((small_const _).mul hphi) (k.small.mul hphi), avg_scale]
    change solo b z * den b z - num b z = 0
    rw [solo, div_mul_cancel₀ _ (den_pos k z).ne', sub_self]
  have heq : (fun s => F (s, z)) = fun s =>
      hBFn M c a b u z ^ 2 * phi (z - b s) +
      (2 * hBFn M c a b u z) * ((solo b z - b s) * phi (z - b s)) := by
    ext s; simp only [F]; ring
  change avg (fun s => F (s, z)) = _
  rw [heq, avg_add ((small_const _).mul hphi) ((small_const _).mul (((small_const _).sub k.small).mul hphi)),
    avg_scale, avg_scale, h0, mul_zero, add_zero]
  rfl

/-- Exact 1D overlap representation for `GA u s - G a (solo a) s`. -/
theorem GA_sub_solo_eq (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (s : ℝ) :
    GA M c a b u s - G a (solo a) s =
      (1 / 2 : ℝ) * ∫ z, ((hAFn M c a b u z ^ 2 +
        2 * hAFn M c a b u z * (solo a z - a s)) * (z - a s) - 2 * hAFn M c a b u z) *
        phi (z - a s) := by
  have hr : Moderate (refit M c a b u) := (h.shifted _).fit_mod (k.shifted _) p q
  have hsa : Moderate (solo a) := h.solo_mod
  unfold GA G
  rw [← sub_div, show ∀ x : ℝ, x / 2 = (1 / 2) * x by intro x; ring]
  congr 1
  have h1 : Cal.moment true (refit M c a b u) (shift a (c * u) s) =
      ∫ z, ((z - a s) * (solo a z - a s + hAFn M c a b u z) ^ 2 -
        2 * (solo a z - a s + hAFn M c a b u z)) * phi (z - a s) := by
    unfold Cal.moment err test shift
    simp only [if_true]
    rw [integral_noise_eq_phi]
    have htr := integral_noise_translate (a s)
      (fun y => ((y - a s) * (refit M c a b u (y + c * u) - (a s + c * u)) ^ 2 -
        2 * (refit M c a b u (y + c * u) - (a s + c * u))))
    have hrew : (fun z => (z * (refit M c a b u (a s + c * u + z) - (a s + c * u)) ^ 2 -
        2 * (refit M c a b u (a s + c * u + z) - (a s + c * u))) * phi z) =
        fun z => ((a s + z - a s) * (refit M c a b u (a s + z + c * u) - (a s + c * u)) ^ 2 -
          2 * (refit M c a b u (a s + z + c * u) - (a s + c * u))) * phi z := by
      ext z; rw [add_sub_cancel_left, show a s + c * u + z = a s + z + c * u by ring]
    rw [hrew, htr]
    congr 1; ext z
    rw [refit_eq_soloA_add_hA (c := c) h k p q z]
    ring
  have h2 : Cal.moment true (solo a) (a s) =
      ∫ z, ((z - a s) * (solo a z - a s) ^ 2 - 2 * (solo a z - a s)) * phi (z - a s) := by
    unfold Cal.moment err test
    simp only [if_true]
    rw [integral_noise_eq_phi]
    have htr := integral_noise_translate (a s)
      (fun y => (y - a s) * (solo a y - a s) ^ 2 - 2 * (solo a y - a s))
    simpa only [add_sub_cancel_left] using htr
  rw [h1, h2]
  have hi1 : Integrable (fun z => ((z - a s) * (solo a z - a s + hAFn M c a b u z) ^ 2 -
      2 * (solo a z - a s + hAFn M c a b u z)) * phi (z - a s)) volume := by
    have hm : Moderate (fun y => (y - (a s + c * u)) * (refit M c a b u y - (a s + c * u)) ^ 2 -
        2 * (refit M c a b u y - (a s + c * u))) :=
      ((moderate_id.sub (moderate_const _)).mul (hr.sub (moderate_const _)).sq).sub
        ((moderate_const 2).mul (hr.sub (moderate_const _)))
    have hp := pdf_integrable (v := 1) (m := 0) one_ne_zero (hm.shift (a s + c * u))
    have htr := hp.comp_sub_right (a s)
    refine htr.congr (Filter.Eventually.of_forall fun z => ?_)
    change phi (z - a s) * ((a s + c * u + (z - a s) - (a s + c * u)) *
        (refit M c a b u (a s + c * u + (z - a s)) - (a s + c * u)) ^ 2 -
        2 * (refit M c a b u (a s + c * u + (z - a s)) - (a s + c * u))) = _
    rw [show a s + c * u + (z - a s) = z + c * u by ring, refit_eq_soloA_add_hA (c := c) h k p q z]
    ring
  have hi2 : Integrable (fun z => ((z - a s) * (solo a z - a s) ^ 2 -
      2 * (solo a z - a s)) * phi (z - a s)) volume := by
    have hm : Moderate (fun y => (y - a s) * (solo a y - a s) ^ 2 - 2 * (solo a y - a s)) :=
      ((moderate_id.sub (moderate_const _)).mul (hsa.sub (moderate_const _)).sq).sub
        ((moderate_const 2).mul (hsa.sub (moderate_const _)))
    have hp := pdf_integrable (v := 1) (m := 0) one_ne_zero (hm.shift (a s))
    have htr := hp.comp_sub_right (a s)
    refine htr.congr (Filter.Eventually.of_forall fun z => ?_)
    change phi (z - a s) * ((a s + (z - a s) - a s) * (solo a (a s + (z - a s)) - a s) ^ 2 -
        2 * (solo a (a s + (z - a s)) - a s)) = _
    rw [add_sub_cancel]; ring
  rw [← integral_sub hi1 hi2]
  congr 1; ext z; ring

/-- Exact 1D overlap representation for `GB u s - G b (solo b) s`. -/
theorem GB_sub_solo_eq (h : Arc a l r) (k : Arc b L R) (p : 0 < M) (q : 0 < 1 + u) (s : ℝ) :
    GB M c a b u s - G b (solo b) s =
      (1 / 2 : ℝ) * ∫ z, ((hBFn M c a b u z ^ 2 +
        2 * hBFn M c a b u z * (solo b z - b s)) * (z - b s) - 2 * hBFn M c a b u z) *
        phi (z - b s) := by
  have hr : Moderate (refit M c a b u) := (h.shifted _).fit_mod (k.shifted _) p q
  have hsb : Moderate (solo b) := k.solo_mod
  unfold GB G
  rw [← sub_div, show ∀ x : ℝ, x / 2 = (1 / 2) * x by intro x; ring]
  congr 1
  have h1 : Cal.moment true (refit M c a b u) (shift b (-c * u) s) =
      ∫ z, ((z - b s) * (solo b z - b s + hBFn M c a b u z) ^ 2 -
        2 * (solo b z - b s + hBFn M c a b u z)) * phi (z - b s) := by
    unfold Cal.moment err test shift
    simp only [if_true]
    rw [integral_noise_eq_phi]
    have htr := integral_noise_translate (b s)
      (fun y => ((y - b s) * (refit M c a b u (y - c * u) - (b s - c * u)) ^ 2 -
        2 * (refit M c a b u (y - c * u) - (b s - c * u))))
    have hrew : (fun z => (z * (refit M c a b u (b s + -c * u + z) - (b s + -c * u)) ^ 2 -
        2 * (refit M c a b u (b s + -c * u + z) - (b s + -c * u))) * phi z) =
        fun z => ((b s + z - b s) * (refit M c a b u (b s + z - c * u) - (b s - c * u)) ^ 2 -
          2 * (refit M c a b u (b s + z - c * u) - (b s - c * u))) * phi z := by
      ext z; rw [add_sub_cancel_left, show b s + -c * u + z = b s + z - c * u by ring,
        show b s + -c * u = b s - c * u by ring]
    rw [hrew, htr]
    congr 1; ext z
    rw [refit_eq_soloB_add_hB (c := c) h k p q z]
    ring
  have h2 : Cal.moment true (solo b) (b s) =
      ∫ z, ((z - b s) * (solo b z - b s) ^ 2 - 2 * (solo b z - b s)) * phi (z - b s) := by
    unfold Cal.moment err test
    simp only [if_true]
    rw [integral_noise_eq_phi]
    have htr := integral_noise_translate (b s)
      (fun y => (y - b s) * (solo b y - b s) ^ 2 - 2 * (solo b y - b s))
    simpa only [add_sub_cancel_left] using htr
  rw [h1, h2]
  have hi1 : Integrable (fun z => ((z - b s) * (solo b z - b s + hBFn M c a b u z) ^ 2 -
      2 * (solo b z - b s + hBFn M c a b u z)) * phi (z - b s)) volume := by
    have hm : Moderate (fun y => (y - (b s - c * u)) * (refit M c a b u y - (b s - c * u)) ^ 2 -
        2 * (refit M c a b u y - (b s - c * u))) :=
      ((moderate_id.sub (moderate_const _)).mul (hr.sub (moderate_const _)).sq).sub
        ((moderate_const 2).mul (hr.sub (moderate_const _)))
    have hp := pdf_integrable (v := 1) (m := 0) one_ne_zero (hm.shift (b s - c * u))
    have htr := hp.comp_sub_right (b s)
    refine htr.congr (Filter.Eventually.of_forall fun z => ?_)
    change phi (z - b s) * ((b s - c * u + (z - b s) - (b s - c * u)) *
        (refit M c a b u (b s - c * u + (z - b s)) - (b s - c * u)) ^ 2 -
        2 * (refit M c a b u (b s - c * u + (z - b s)) - (b s - c * u))) = _
    rw [show b s - c * u + (z - b s) = z - c * u by ring, refit_eq_soloB_add_hB (c := c) h k p q z]
    ring
  have hi2 : Integrable (fun z => ((z - b s) * (solo b z - b s) ^ 2 -
      2 * (solo b z - b s)) * phi (z - b s)) volume := by
    have hm : Moderate (fun y => (y - b s) * (solo b y - b s) ^ 2 - 2 * (solo b y - b s)) :=
      ((moderate_id.sub (moderate_const _)).mul (hsb.sub (moderate_const _)).sq).sub
        ((moderate_const 2).mul (hsb.sub (moderate_const _)))
    have hp := pdf_integrable (v := 1) (m := 0) one_ne_zero (hm.shift (b s))
    have htr := hp.comp_sub_right (b s)
    refine htr.congr (Filter.Eventually.of_forall fun z => ?_)
    change phi (z - b s) * ((b s + (z - b s) - b s) * (solo b (b s + (z - b s)) - b s) ^ 2 -
        2 * (solo b (b s + (z - b s)) - b s)) = _
    rw [add_sub_cancel]; ring
  rw [← integral_sub hi1 hi2]
  congr 1; ext z; ring

/-! ### 5. Differentiating under the integral and exact 1D averages -/

def dGA (M c : ℝ) (a b : ℝ → ℝ) (u s : ℝ) : ℝ :=
  ∫ z, dhAFn M c a b u z * ((hAFn M c a b u z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)

def dGB (M c : ℝ) (a b : ℝ → ℝ) (u s : ℝ) : ℝ :=
  ∫ z, dhBFn M c a b u z * ((hBFn M c a b u z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)

def drBFn (M c : ℝ) (a b : ℝ → ℝ) (u : ℝ) : ℝ :=
  2 * ∫ z, hBFn M c a b u z * dhBFn M c a b u z * den b z

lemma varSolo_cont (h : Arc a l r) : Continuous (varSolo a) := by
  unfold varSolo
  refine Continuous.div ?_ (den_cont h) (fun y => (den_pos h y).ne')
  rw [continuous_iff_continuousAt]
  intro y
  let F (u s : ℝ) := (a s - solo a u) ^ 2 * phi (u - a s)
  have hphi_s (u : ℝ) : Small (fun s => phi (u - a s)) :=
    h.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
  have hC : ∀ᵐ s ∂Shape.uniform, |a s| ≤ |l| + |r| := by
    filter_upwards [h.profile.range] with s hs
    rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs l, le_abs_self r,
      abs_nonneg l, abs_nonneg r]
  have hbound : ∀ᶠ u in 𝓝 y, ∀ᵐ s ∂Shape.uniform, ‖F u s‖ ≤ (r - l) ^ 2 * phi 0 := by
    refine Filter.Eventually.of_forall fun u => ?_
    filter_upwards [h.profile.range] with s hs
    have hsol := solo_mem_Icc h u
    have hdiff : |a s - solo a u| ≤ r - l := by
      rw [abs_le]; constructor <;> linarith [hs.1, hs.2, hsol.1, hsol.2]
    have hsq : (a s - solo a u) ^ 2 ≤ (r - l) ^ 2 := by
      simpa only [sq_abs] using sq_le_sq.mpr (hdiff.trans (le_abs_self _))
    rw [Real.norm_eq_abs]; simp only [F, abs_mul, abs_of_nonneg (sq_nonneg (a s - solo a u)), abs_of_pos (phi_pos _)]
    exact mul_le_mul hsq (phi_le_phi_zero _) (phi_pos _).le (sq_nonneg _)
  have hmeas : ∀ᶠ u in 𝓝 y, AEStronglyMeasurable (F u) Shape.uniform :=
    Filter.Eventually.of_forall fun u =>
      (((h.small.sub (small_const _)).pow 2).mul (hphi_s u)).meas.aestronglyMeasurable
  exact continuousAt_of_dominated hmeas hbound (integrable_const _)
    (Filter.Eventually.of_forall fun s => by
      have c1 : Continuous (solo a) := solo_cont h
      have c2 : Continuous phi := continuous_phi
      fun_prop)

lemma mem_ball_half_pos {u v : ℝ} (q : 0 < 1 + u) (hv : v ∈ Metric.ball u ((1 + u) / 2)) :
    0 < 1 + v ∧ (1 + u) / 2 ≤ 1 + v ∧ |v| ≤ |u| + (1 + u) / 2 := by
  rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hv
  have h1 : 0 < 1 + v := by linarith [hv.1]
  have h2 : (1 + u) / 2 ≤ 1 + v := by linarith [hv.1]
  have h3 : |v| ≤ |u| + (1 + u) / 2 := by
    have := abs_sub_abs_le_abs_sub v u
    have hvu : |v - u| < (1 + u) / 2 := abs_lt.mpr hv
    linarith
  exact ⟨h1, h2, h3⟩

lemma abs_dhAFn_le (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) (z : ℝ) :
    |dhAFn M c a b u z| ≤
      2 * |c| * (1 + (R - L) ^ 2) +
      (|l| + |r| + |L| + |R| + 2 * |c| * |u|) *
        ((1 + u)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |u| + |L| + |R|)) := by
  have hwB0 := wBA_nonneg (c := c) h k p q z
  have hwA0 := wAA_nonneg (c := c) h k p q z
  have hwsum := wAA_add_wBA (c := c) h k p q z
  have hwB1 : wBA M c a b u z ≤ 1 := by linarith
  have hwA1 : wAA M c a b u z ≤ 1 := by linarith
  have hv0 := varSolo_nonneg k (z + 2 * c * u)
  have hv1 := varSolo_le k (z + 2 * c * u)
  have ha := solo_mem_Icc h z
  have hb := solo_mem_Icc k (z + 2 * c * u)
  have hc2 : |2 * c * u| = 2 * |c| * |u| := by
    rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
  have hgap : |(solo b (z + 2 * c * u) - 2 * c * u) - solo a z| ≤
      |l| + |r| + |L| + |R| + 2 * |c| * |u| := by
    rw [abs_le]; constructor <;> linarith [ha.1, ha.2, hb.1, hb.2, neg_le_abs l, le_abs_self r,
      neg_le_abs L, le_abs_self R, abs_nonneg l, abs_nonneg r, abs_nonneg L, abs_nonneg R,
      neg_le_abs (2 * c * u), le_abs_self (2 * c * u)]
  have hz1 : |z + 2 * c * u - solo b (z + 2 * c * u)| ≤ |z| + 2 * |c| * |u| + |L| + |R| := by
    rw [abs_le]; constructor <;> linarith [hb.1, hb.2, neg_le_abs z, le_abs_self z,
      neg_le_abs (2 * c * u), le_abs_self (2 * c * u), neg_le_abs L, le_abs_self R,
      abs_nonneg L, abs_nonneg R]
  have h1v : |1 - varSolo b (z + 2 * c * u)| ≤ 1 + (R - L) ^ 2 := by
    rw [abs_le]; constructor <;> linarith [sq_nonneg (R - L)]
  have hfac : |(1 + u)⁻¹ - 2 * c * (z + 2 * c * u - solo b (z + 2 * c * u))| ≤
      (1 + u)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |u| + |L| + |R|) := by
    calc |(1 + u)⁻¹ - 2 * c * (z + 2 * c * u - solo b (z + 2 * c * u))|
        ≤ |(1 + u)⁻¹| + |2 * c * (z + 2 * c * u - solo b (z + 2 * c * u))| := abs_sub _ _
      _ = (1 + u)⁻¹ + 2 * |c| * |z + 2 * c * u - solo b (z + 2 * c * u)| := by
          rw [abs_of_pos (inv_pos.mpr q), abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
      _ ≤ (1 + u)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |u| + |L| + |R|) :=
          add_le_add_left (mul_le_mul_of_nonneg_left hz1 (by positivity)) _
  unfold dhAFn
  rw [abs_mul, abs_of_nonneg hwB0]
  refine (mul_le_of_le_one_left (abs_nonneg _) hwB1).trans ?_
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · rw [abs_mul, abs_mul, abs_neg, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    exact mul_le_mul_of_nonneg_left h1v (by positivity)
  · rw [abs_mul, abs_mul, abs_of_nonneg hwA0]
    have hwg : wAA M c a b u z * |(solo b (z + 2 * c * u) - 2 * c * u) - solo a z| ≤
        |l| + |r| + |L| + |R| + 2 * |c| * |u| :=
      (mul_le_of_le_one_left (abs_nonneg _) hwA1).trans hgap
    exact mul_le_mul hwg hfac (abs_nonneg _) (by positivity)

lemma abs_dhBFn_le (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) (z : ℝ) :
    |dhBFn M c a b u z| ≤
      2 * |c| * (1 + (r - l) ^ 2) +
      (|l| + |r| + |L| + |R| + 2 * |c| * |u|) *
        ((1 + u)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |u| + |l| + |r|)) := by
  have hwA0 := wAB_nonneg (c := c) h k p q z
  have hwB0 := wBB_nonneg (c := c) h k p q z
  have hwsum := wAB_add_wBB (c := c) h k p q z
  have hwA1 : wAB M c a b u z ≤ 1 := by linarith
  have hwB1 : wBB M c a b u z ≤ 1 := by linarith
  have hv0 := varSolo_nonneg h (z - 2 * c * u)
  have hv1 := varSolo_le h (z - 2 * c * u)
  have ha := solo_mem_Icc h (z - 2 * c * u)
  have hb := solo_mem_Icc k z
  have hc2 : |2 * c * u| = 2 * |c| * |u| := by
    rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
  have hgap : |solo b z - (solo a (z - 2 * c * u) + 2 * c * u)| ≤
      |l| + |r| + |L| + |R| + 2 * |c| * |u| := by
    rw [abs_le]; constructor <;> linarith [ha.1, ha.2, hb.1, hb.2, neg_le_abs l, le_abs_self r,
      neg_le_abs L, le_abs_self R, abs_nonneg l, abs_nonneg r, abs_nonneg L, abs_nonneg R,
      neg_le_abs (2 * c * u), le_abs_self (2 * c * u)]
  have hz1 : |z - 2 * c * u - solo a (z - 2 * c * u)| ≤ |z| + 2 * |c| * |u| + |l| + |r| := by
    rw [abs_le]; constructor <;> linarith [ha.1, ha.2, neg_le_abs z, le_abs_self z,
      neg_le_abs (2 * c * u), le_abs_self (2 * c * u), neg_le_abs l, le_abs_self r,
      abs_nonneg l, abs_nonneg r]
  have h1v : |1 - varSolo a (z - 2 * c * u)| ≤ 1 + (r - l) ^ 2 := by
    rw [abs_le]; constructor <;> linarith [sq_nonneg (r - l)]
  have hfac : |(1 + u)⁻¹ - 2 * c * (z - 2 * c * u - solo a (z - 2 * c * u))| ≤
      (1 + u)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |u| + |l| + |r|) := by
    calc |(1 + u)⁻¹ - 2 * c * (z - 2 * c * u - solo a (z - 2 * c * u))|
        ≤ |(1 + u)⁻¹| + |2 * c * (z - 2 * c * u - solo a (z - 2 * c * u))| := abs_sub _ _
      _ = (1 + u)⁻¹ + 2 * |c| * |z - 2 * c * u - solo a (z - 2 * c * u)| := by
          rw [abs_of_pos (inv_pos.mpr q), abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
      _ ≤ (1 + u)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |u| + |l| + |r|) :=
          add_le_add_left (mul_le_mul_of_nonneg_left hz1 (by positivity)) _
  unfold dhBFn
  rw [abs_mul, abs_of_nonneg hwA0]
  refine (mul_le_of_le_one_left (abs_nonneg _) hwA1).trans ?_
  refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
  · rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
    exact mul_le_mul_of_nonneg_left h1v (by positivity)
  · rw [abs_mul, abs_mul, abs_of_nonneg hwB0]
    have hwg : wBB M c a b u z * |solo b z - (solo a (z - 2 * c * u) + 2 * c * u)| ≤
        |l| + |r| + |L| + |R| + 2 * |c| * |u| :=
      (mul_le_of_le_one_left (abs_nonneg _) hwB1).trans hgap
    exact mul_le_mul hwg hfac (abs_nonneg _) (by positivity)

/-- Derivative of `u ↦ Rbar (shift b (-c*u)) (refit M c a b u)`. -/
theorem hasDerivAt_Rbar_B (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) :
    HasDerivAt (fun v => Rbar (shift b (-c * v)) (refit M c a b v)) (drBFn M c a b u) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  let F (v z : ℝ) := hBFn M c a b v z ^ 2 * den b z
  let F' (v z : ℝ) := 2 * hBFn M c a b v z * dhBFn M c a b v z * den b z
  have hqv : ∀ v ∈ Metric.ball u ε, 0 < 1 + v ∧ ε ≤ 1 + v ∧ |v| ≤ |u| + ε :=
    fun v hv => mem_ball_half_pos q hv
  have heq : (fun v => Rbar (shift b (-c * v)) (refit M c a b v)) =ᶠ[𝓝 u]
      (fun v => Rbar b (solo b) + ∫ z, F v z) := by
    filter_upwards [Metric.ball_mem_nhds u hε] with v hv
    have := Rbar_B_eq_overlap (c := c) h k p (hqv v hv).1
    dsimp only [F]; linarith
  rw [heq.hasDerivAt_iff]
  suffices hd : HasDerivAt (fun v => ∫ z, F v z) (drBFn M c a b u) u by
    simpa only [zero_add] using hd.const_add (Rbar b (solo b))
  have hmeasF : ∀ v, 0 < 1 + v → Measurable (F v) := fun v _ => by
    have c1 : Continuous (fun z => den a (z - 2 * c * v)) :=
      (den_cont h).comp (continuous_id.sub continuous_const)
    have c2 : Continuous (den b) := den_cont k
    have c3 : Continuous (solo b) := solo_cont k
    have c4 : Continuous (fun z => solo a (z - 2 * c * v)) :=
      (solo_cont h).comp (continuous_id.sub continuous_const)
    unfold F hBFn wAB; fun_prop
  have hmeasF' : Measurable (F' u) := by
    have c1 : Continuous (fun z => den a (z - 2 * c * u)) :=
      (den_cont h).comp (continuous_id.sub continuous_const)
    have c2 : Continuous (den b) := den_cont k
    have c3 : Continuous (solo b) := solo_cont k
    have c4 : Continuous (fun z => solo a (z - 2 * c * u)) :=
      (solo_cont h).comp (continuous_id.sub continuous_const)
    have c5 : Continuous (fun z => varSolo a (z - 2 * c * u)) :=
      (varSolo_cont h).comp (continuous_id.sub continuous_const)
    have hc : Continuous (F' u) := by
      unfold F' hBFn dhBFn wAB wBB
      have hd : ∀ z : ℝ, M * den a (z - 2 * c * u) + (1 + u) * den b z ≠ 0 := fun z =>
        (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).ne'
      fun_prop (disch := first | exact hd | exact q.ne')
    exact hc.measurable
  let U := |u| + ε
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (r - l) ^ 2) + B0 * (ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|))
  let K1 := B0 * (2 * |c|)
  have hdom : ∀ᵐ z ∂volume, ∀ v ∈ Metric.ball u ε,
      ‖F' v z‖ ≤ (2 * B0 * K0) * den b z + (2 * B0 * K1) * (|z| * den b z) := by
    refine Filter.Eventually.of_forall fun z v hv => ?_
    obtain ⟨qv, hεv, hvu⟩ := hqv v hv
    have hH := (abs_hBFn_le (c := c) h k p qv z).trans
      (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
    have hinv : (1 + v)⁻¹ ≤ ε⁻¹ := inv_anti₀ hε hεv
    have hdH : |dhBFn M c a b v z| ≤ K0 + K1 * |z| := by
      have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |v| ≤ B0 :=
        add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
      have h2 : (1 + v)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
          ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|) + 2 * |c| * |z| := by
        have h3 : 2 * |c| * |v| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
        have h4 : 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
            2 * |c| * (|z| + 2 * |c| * U + |l| + |r|) :=
          mul_le_mul_of_nonneg_left (by linarith) (by positivity)
        linarith
      have hmul : (|l| + |r| + |L| + |R| + 2 * |c| * |v|) *
          ((1 + v)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|)) ≤
          B0 * (ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|) + 2 * |c| * |z|) :=
        mul_le_mul h1 h2 (by positivity) (by positivity)
      have := abs_dhBFn_le (c := c) h k p qv z
      dsimp only [K0, K1]; linarith
    rw [Real.norm_eq_abs]
    simp only [F', abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2), abs_of_pos (den_pos k z)]
    have hbd : 2 * |hBFn M c a b v z| * |dhBFn M c a b v z| ≤ 2 * B0 * (K0 + K1 * |z|) := by
      have hK : |dhBFn M c a b v z| ≤ K0 + K1 * |z| := by dsimp only [K0, K1]; linarith
      exact mul_le_mul (mul_le_mul_of_nonneg_left hH (by norm_num)) hK (abs_nonneg _) (by positivity)
    have hmul := mul_le_mul_of_nonneg_right hbd (den_pos k z).le
    linarith
  have hbound_int : Integrable (fun z : ℝ =>
      (2 * B0 * K0) * den b z + (2 * B0 * K1) * (|z| * den b z)) volume := by
    have i0 : Integrable (fun z : ℝ => den b z) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_den k 0
    have i1 : Integrable (fun z : ℝ => |z| * den b z) volume := by
      simpa only [pow_one] using integrable_poly_den k 1
    exact (i0.const_mul _).add (i1.const_mul _)
  have hintFu : Integrable (F u) volume := by
    have i0 : Integrable (fun z : ℝ => B0 ^ 2 * den b z) volume := by
      simpa only [pow_zero, one_mul] using (integrable_poly_den k 0).const_mul (B0 ^ 2)
    refine i0.mono' (hmeasF u q).aestronglyMeasurable (Filter.Eventually.of_forall fun z => ?_)
    rw [Real.norm_eq_abs]
    simp only [F, abs_mul, abs_of_nonneg (sq_nonneg (hBFn M c a b u z)), abs_of_pos (den_pos k z)]
    have hH := (abs_hBFn_le (c := c) h k p q z).trans
      (add_le_add_left (mul_le_mul_of_nonneg_left (by show |u| ≤ U; dsimp only [U]; linarith) (by positivity)) _)
    have hsq : hBFn M c a b u z ^ 2 ≤ B0 ^ 2 := by
      simpa only [sq_abs] using sq_le_sq.mpr (hH.trans (le_abs_self _))
    exact mul_le_mul_of_nonneg_right hsq (den_pos k z).le
  have hres := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume)
    (x₀ := u) (F := F) (F' := F') (ε := ε) hε
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv; exact (hmeasF v (hqv v hv).1).aestronglyMeasurable)
    hintFu hmeasF'.aestronglyMeasurable hdom hbound_int
    (Filter.Eventually.of_forall fun z v hv => by
      have hd1 := ((hasDerivAt_hBFn (c := c) h k p (hqv v hv).1 z).pow 2).mul_const (den b z)
      apply hd1.congr_deriv; simp only [F', Nat.cast_ofNat, Nat.add_one_sub_one, pow_one])).2
  apply hres.congr_deriv
  unfold drBFn F'
  rw [← integral_const_mul]
  congr 1; ext z; ring

/-- Pointwise `u`-derivative of `GA M c a b u s` for fixed `s`. -/
theorem hasDerivAt_GA (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) (s : ℝ) :
    HasDerivAt (fun v => GA M c a b v s) (dGA M c a b u s) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  let F (v z : ℝ) := ((hAFn M c a b v z ^ 2 +
      2 * hAFn M c a b v z * (solo a z - a s)) * (z - a s) - 2 * hAFn M c a b v z) * phi (z - a s)
  let F' (v z : ℝ) := 2 * (dhAFn M c a b v z *
      ((hAFn M c a b v z + solo a z - a s) * (z - a s) - 1) * phi (z - a s))
  have hqv : ∀ v ∈ Metric.ball u ε, 0 < 1 + v ∧ ε ≤ 1 + v ∧ |v| ≤ |u| + ε :=
    fun v hv => mem_ball_half_pos q hv
  have heq : (fun v => GA M c a b v s) =ᶠ[𝓝 u]
      (fun v => G a (solo a) s + (1 / 2 : ℝ) * ∫ z, F v z) := by
    filter_upwards [Metric.ball_mem_nhds u hε] with v hv
    have := GA_sub_solo_eq (c := c) h k p (hqv v hv).1 s
    dsimp only [F]; linarith
  rw [heq.hasDerivAt_iff]
  suffices hd : HasDerivAt (fun v => ∫ z, F v z) (2 * dGA M c a b u s) u by
    have := (hd.const_mul (1 / 2 : ℝ)).const_add (G a (solo a) s)
    apply this.congr_deriv; ring
  have hmeasF : ∀ v, 0 < 1 + v → Measurable (F v) := fun v _ => by
    have c1 : Continuous (fun z => den b (z + 2 * c * v)) :=
      (den_cont k).comp (continuous_id.add continuous_const)
    have c2 : Continuous (den a) := den_cont h
    have c3 : Continuous (solo a) := solo_cont h
    have c4 : Continuous (fun z => solo b (z + 2 * c * v)) :=
      (solo_cont k).comp (continuous_id.add continuous_const)
    have c5 : Continuous phi := continuous_phi
    unfold F hAFn wBA; fun_prop
  have hmeasF' : Measurable (F' u) := by
    have c1 : Continuous (fun z => den b (z + 2 * c * u)) :=
      (den_cont k).comp (continuous_id.add continuous_const)
    have c2 : Continuous (den a) := den_cont h
    have c3 : Continuous (solo a) := solo_cont h
    have c4 : Continuous (fun z => solo b (z + 2 * c * u)) :=
      (solo_cont k).comp (continuous_id.add continuous_const)
    have c5 : Continuous (fun z => varSolo b (z + 2 * c * u)) :=
      (varSolo_cont k).comp (continuous_id.add continuous_const)
    have c6 : Continuous phi := continuous_phi
    have hc : Continuous (F' u) := by
      unfold F' hAFn dhAFn wAA wBA
      have hd : ∀ z : ℝ, M * den a z + (1 + u) * den b (z + 2 * c * u) ≠ 0 := fun z =>
        (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).ne'
      fun_prop (disch := first | exact hd | exact q.ne')
    exact hc.measurable
  let U := |u| + ε
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (R - L) ^ 2) + B0 * (ε⁻¹ + 2 * |c| * (2 * |c| * U + |L| + |R|))
  let K1 := B0 * (2 * |c|)
  let A1 := B0 + |l| + |r| + |a s|
  let P0 := A1 * |a s| + 1
  have hdom : ∀ᵐ z ∂volume, ∀ v ∈ Metric.ball u ε,
      ‖F' v z‖ ≤ 2 * ((K0 * P0) * phi (z - a s) +
        (K0 * A1 + K1 * P0) * (|z| * phi (z - a s)) +
        (K1 * A1) * (|z| ^ 2 * phi (z - a s))) := by
    refine Filter.Eventually.of_forall fun z v hv => ?_
    obtain ⟨qv, hεv, hvu⟩ := hqv v hv
    have hH := (abs_hAFn_le (c := c) h k p qv z).trans
      (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
    have hdH : |dhAFn M c a b v z| ≤ K0 + K1 * |z| := by
      have hinv : (1 + v)⁻¹ ≤ ε⁻¹ := inv_anti₀ hε hεv
      have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |v| ≤ B0 :=
        add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
      have h2 : (1 + v)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |v| + |L| + |R|) ≤
          ε⁻¹ + 2 * |c| * (2 * |c| * U + |L| + |R|) + 2 * |c| * |z| := by
        have h3 : 2 * |c| * |v| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
        have h4 : 2 * |c| * (|z| + 2 * |c| * |v| + |L| + |R|) ≤
            2 * |c| * (|z| + 2 * |c| * U + |L| + |R|) :=
          mul_le_mul_of_nonneg_left (by linarith) (by positivity)
        linarith
      have hmul := mul_le_mul h1 h2 (by positivity) (by positivity)
      have := abs_dhAFn_le (c := c) h k p qv z
      dsimp only [K0, K1]; linarith
    have hsol := solo_mem_Icc h z
    have hsol_abs : |solo a z| ≤ |l| + |r| := by
      rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs l, le_abs_self r,
        abs_nonneg l, abs_nonneg r]
    have hbr : |(hAFn M c a b v z + solo a z - a s) * (z - a s) - 1| ≤ P0 + A1 * |z| := by
      have h1 : |hAFn M c a b v z + solo a z - a s| ≤ A1 := by
        calc |hAFn M c a b v z + solo a z - a s|
            ≤ |hAFn M c a b v z + solo a z| + |a s| := abs_sub _ _
          _ ≤ |hAFn M c a b v z| + |solo a z| + |a s| := add_le_add_right (abs_add_le _ _) _
          _ ≤ A1 := by dsimp only [A1]; linarith
      have h2 : |z - a s| ≤ |z| + |a s| := abs_sub _ _
      calc |(hAFn M c a b v z + solo a z - a s) * (z - a s) - 1|
          ≤ |(hAFn M c a b v z + solo a z - a s) * (z - a s)| + 1 := by
              simpa only [abs_one] using abs_sub _ (1 : ℝ)
        _ = |hAFn M c a b v z + solo a z - a s| * |z - a s| + 1 := by rw [abs_mul]
        _ ≤ A1 * (|z| + |a s|) + 1 :=
              add_le_add_right (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) 1
        _ = P0 + A1 * |z| := by dsimp only [P0]; ring
    rw [Real.norm_eq_abs]
    simp only [F', abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2), abs_of_pos (phi_pos _)]
    have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
    have hmul := mul_le_mul_of_nonneg_right hprod (phi_pos (z - a s)).le
    have h2 := mul_le_mul_of_nonneg_left hmul (by norm_num : (0:ℝ) ≤ 2)
    linarith
  have hbound_int : Integrable (fun z : ℝ => 2 * ((K0 * P0) * phi (z - a s) +
      (K0 * A1 + K1 * P0) * (|z| * phi (z - a s)) +
      (K1 * A1) * (|z| ^ 2 * phi (z - a s)))) volume := by
    have i0 : Integrable (fun z : ℝ => phi (z - a s)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_phi_shift (x := a s) 0
    have i1 : Integrable (fun z : ℝ => |z| * phi (z - a s)) volume := by
      simpa only [pow_one] using integrable_poly_phi_shift (x := a s) 1
    have i2 : Integrable (fun z : ℝ => |z| ^ 2 * phi (z - a s)) volume :=
      integrable_poly_phi_shift (x := a s) 2
    exact (((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)).const_mul 2
  have hintFu : Integrable (F u) volume := by
    let Q0 := (B0 ^ 2 + 2 * B0 * (|l| + |r| + |a s|)) * |a s| + 2 * B0
    let Q1 := B0 ^ 2 + 2 * B0 * (|l| + |r| + |a s|)
    have i0 : Integrable (fun z : ℝ => phi (z - a s)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_phi_shift (x := a s) 0
    have i1 : Integrable (fun z : ℝ => |z| * phi (z - a s)) volume := by
      simpa only [pow_one] using integrable_poly_phi_shift (x := a s) 1
    refine ((i0.const_mul Q0).add (i1.const_mul Q1)).mono'
      (hmeasF u q).aestronglyMeasurable (Filter.Eventually.of_forall fun z => ?_)
    have hH := (abs_hAFn_le (c := c) h k p q z).trans
      (add_le_add_left (mul_le_mul_of_nonneg_left (by show |u| ≤ U; dsimp only [U]; linarith) (by positivity)) _)
    have hsol := solo_mem_Icc h z
    have hsol_abs : |solo a z - a s| ≤ |l| + |r| + |a s| := by
      have : |solo a z| ≤ |l| + |r| := by
        rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs l, le_abs_self r,
          abs_nonneg l, abs_nonneg r]
      exact (abs_sub _ _).trans (add_le_add_right this _)
    have hsq : |hAFn M c a b u z ^ 2| ≤ B0 ^ 2 := by
      rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hH 2
    have hcoef : |hAFn M c a b u z ^ 2 + 2 * hAFn M c a b u z * (solo a z - a s)| ≤ Q1 := by
      refine (abs_add_le _ _).trans (add_le_add hsq ?_)
      rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
      exact mul_le_mul (mul_le_mul_of_nonneg_left hH (by norm_num)) hsol_abs (abs_nonneg _) (by positivity)
    have hmain : |(hAFn M c a b u z ^ 2 + 2 * hAFn M c a b u z * (solo a z - a s)) * (z - a s) -
        2 * hAFn M c a b u z| ≤ Q0 + Q1 * |z| := by
      calc _ ≤ |(hAFn M c a b u z ^ 2 + 2 * hAFn M c a b u z * (solo a z - a s)) * (z - a s)| +
              |2 * hAFn M c a b u z| := abs_sub _ _
        _ = |hAFn M c a b u z ^ 2 + 2 * hAFn M c a b u z * (solo a z - a s)| * |z - a s| +
              2 * |hAFn M c a b u z| := by rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
        _ ≤ Q1 * (|z| + |a s|) + 2 * B0 :=
              add_le_add (mul_le_mul hcoef (abs_sub _ _) (abs_nonneg _) (by positivity))
                (mul_le_mul_of_nonneg_left hH (by norm_num))
        _ = Q0 + Q1 * |z| := by dsimp only [Q0, Q1]; ring
    rw [Real.norm_eq_abs]; simp only [F, abs_mul, abs_of_pos (phi_pos _)]
    have hmul := mul_le_mul_of_nonneg_right hmain (phi_pos (z - a s)).le
    simp only [Pi.add_apply]; linarith
  have hres := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume)
    (x₀ := u) (F := F) (F' := F') (ε := ε) hε
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv; exact (hmeasF v (hqv v hv).1).aestronglyMeasurable)
    hintFu hmeasF'.aestronglyMeasurable hdom hbound_int
    (Filter.Eventually.of_forall fun z v hv => by
      have hdH := hasDerivAt_hAFn (c := c) h k p (hqv v hv).1 z
      have hd1 := ((hdH.pow 2).add ((hdH.const_mul 2).mul_const (solo a z - a s))).mul_const (z - a s)
      have hd2 := (hd1.sub (hdH.const_mul 2)).mul_const (phi (z - a s))
      apply hd2.congr_deriv; simp only [F', Nat.cast_ofNat, Nat.add_one_sub_one, pow_one]; ring)).2
  apply hres.congr_deriv
  unfold dGA F'
  rw [integral_const_mul]

/-- Pointwise `u`-derivative of `GB M c a b u s` for fixed `s`. -/
theorem hasDerivAt_GB (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) (s : ℝ) :
    HasDerivAt (fun v => GB M c a b v s) (dGB M c a b u s) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  let F (v z : ℝ) := ((hBFn M c a b v z ^ 2 +
      2 * hBFn M c a b v z * (solo b z - b s)) * (z - b s) - 2 * hBFn M c a b v z) * phi (z - b s)
  let F' (v z : ℝ) := 2 * (dhBFn M c a b v z *
      ((hBFn M c a b v z + solo b z - b s) * (z - b s) - 1) * phi (z - b s))
  have hqv : ∀ v ∈ Metric.ball u ε, 0 < 1 + v ∧ ε ≤ 1 + v ∧ |v| ≤ |u| + ε :=
    fun v hv => mem_ball_half_pos q hv
  have heq : (fun v => GB M c a b v s) =ᶠ[𝓝 u]
      (fun v => G b (solo b) s + (1 / 2 : ℝ) * ∫ z, F v z) := by
    filter_upwards [Metric.ball_mem_nhds u hε] with v hv
    have := GB_sub_solo_eq (c := c) h k p (hqv v hv).1 s
    dsimp only [F]; linarith
  rw [heq.hasDerivAt_iff]
  suffices hd : HasDerivAt (fun v => ∫ z, F v z) (2 * dGB M c a b u s) u by
    have := (hd.const_mul (1 / 2 : ℝ)).const_add (G b (solo b) s)
    apply this.congr_deriv; ring
  have hmeasF : ∀ v, 0 < 1 + v → Measurable (F v) := fun v _ => by
    have c1 : Continuous (fun z => den a (z - 2 * c * v)) :=
      (den_cont h).comp (continuous_id.sub continuous_const)
    have c2 : Continuous (den b) := den_cont k
    have c3 : Continuous (solo b) := solo_cont k
    have c4 : Continuous (fun z => solo a (z - 2 * c * v)) :=
      (solo_cont h).comp (continuous_id.sub continuous_const)
    have c5 : Continuous phi := continuous_phi
    unfold F hBFn wAB; fun_prop
  have hmeasF' : Measurable (F' u) := by
    have c1 : Continuous (fun z => den a (z - 2 * c * u)) :=
      (den_cont h).comp (continuous_id.sub continuous_const)
    have c2 : Continuous (den b) := den_cont k
    have c3 : Continuous (solo b) := solo_cont k
    have c4 : Continuous (fun z => solo a (z - 2 * c * u)) :=
      (solo_cont h).comp (continuous_id.sub continuous_const)
    have c5 : Continuous (fun z => varSolo a (z - 2 * c * u)) :=
      (varSolo_cont h).comp (continuous_id.sub continuous_const)
    have c6 : Continuous phi := continuous_phi
    have hc : Continuous (F' u) := by
      unfold F' hBFn dhBFn wAB wBB
      have hd : ∀ z : ℝ, M * den a (z - 2 * c * u) + (1 + u) * den b z ≠ 0 := fun z =>
        (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).ne'
      fun_prop (disch := first | exact hd | exact q.ne')
    exact hc.measurable
  let U := |u| + ε
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (r - l) ^ 2) + B0 * (ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|))
  let K1 := B0 * (2 * |c|)
  let A1 := B0 + |L| + |R| + |b s|
  let P0 := A1 * |b s| + 1
  have hdom : ∀ᵐ z ∂volume, ∀ v ∈ Metric.ball u ε,
      ‖F' v z‖ ≤ 2 * ((K0 * P0) * phi (z - b s) +
        (K0 * A1 + K1 * P0) * (|z| * phi (z - b s)) +
        (K1 * A1) * (|z| ^ 2 * phi (z - b s))) := by
    refine Filter.Eventually.of_forall fun z v hv => ?_
    obtain ⟨qv, hεv, hvu⟩ := hqv v hv
    have hH := (abs_hBFn_le (c := c) h k p qv z).trans
      (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
    have hdH : |dhBFn M c a b v z| ≤ K0 + K1 * |z| := by
      have hinv : (1 + v)⁻¹ ≤ ε⁻¹ := inv_anti₀ hε hεv
      have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |v| ≤ B0 :=
        add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
      have h2 : (1 + v)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
          ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|) + 2 * |c| * |z| := by
        have h3 : 2 * |c| * |v| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
        have h4 : 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
            2 * |c| * (|z| + 2 * |c| * U + |l| + |r|) :=
          mul_le_mul_of_nonneg_left (by linarith) (by positivity)
        linarith
      have hmul := mul_le_mul h1 h2 (by positivity) (by positivity)
      have := abs_dhBFn_le (c := c) h k p qv z
      dsimp only [K0, K1]; linarith
    have hsol := solo_mem_Icc k z
    have hsol_abs : |solo b z| ≤ |L| + |R| := by
      rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs L, le_abs_self R,
        abs_nonneg L, abs_nonneg R]
    have hbr : |(hBFn M c a b v z + solo b z - b s) * (z - b s) - 1| ≤ P0 + A1 * |z| := by
      have h1 : |hBFn M c a b v z + solo b z - b s| ≤ A1 := by
        calc |hBFn M c a b v z + solo b z - b s|
            ≤ |hBFn M c a b v z + solo b z| + |b s| := abs_sub _ _
          _ ≤ |hBFn M c a b v z| + |solo b z| + |b s| := add_le_add_right (abs_add_le _ _) _
          _ ≤ A1 := by dsimp only [A1]; linarith
      have h2 : |z - b s| ≤ |z| + |b s| := abs_sub _ _
      calc |(hBFn M c a b v z + solo b z - b s) * (z - b s) - 1|
          ≤ |(hBFn M c a b v z + solo b z - b s) * (z - b s)| + 1 := by
              simpa only [abs_one] using abs_sub _ (1 : ℝ)
        _ = |hBFn M c a b v z + solo b z - b s| * |z - b s| + 1 := by rw [abs_mul]
        _ ≤ A1 * (|z| + |b s|) + 1 :=
              add_le_add_right (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) 1
        _ = P0 + A1 * |z| := by dsimp only [P0]; ring
    rw [Real.norm_eq_abs]
    simp only [F', abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2), abs_of_pos (phi_pos _)]
    have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
    have hmul := mul_le_mul_of_nonneg_right hprod (phi_pos (z - b s)).le
    have h2 := mul_le_mul_of_nonneg_left hmul (by norm_num : (0:ℝ) ≤ 2)
    linarith
  have hbound_int : Integrable (fun z : ℝ => 2 * ((K0 * P0) * phi (z - b s) +
      (K0 * A1 + K1 * P0) * (|z| * phi (z - b s)) +
      (K1 * A1) * (|z| ^ 2 * phi (z - b s)))) volume := by
    have i0 : Integrable (fun z : ℝ => phi (z - b s)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_phi_shift (x := b s) 0
    have i1 : Integrable (fun z : ℝ => |z| * phi (z - b s)) volume := by
      simpa only [pow_one] using integrable_poly_phi_shift (x := b s) 1
    have i2 : Integrable (fun z : ℝ => |z| ^ 2 * phi (z - b s)) volume :=
      integrable_poly_phi_shift (x := b s) 2
    exact (((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)).const_mul 2
  have hintFu : Integrable (F u) volume := by
    let Q0 := (B0 ^ 2 + 2 * B0 * (|L| + |R| + |b s|)) * |b s| + 2 * B0
    let Q1 := B0 ^ 2 + 2 * B0 * (|L| + |R| + |b s|)
    have i0 : Integrable (fun z : ℝ => phi (z - b s)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_phi_shift (x := b s) 0
    have i1 : Integrable (fun z : ℝ => |z| * phi (z - b s)) volume := by
      simpa only [pow_one] using integrable_poly_phi_shift (x := b s) 1
    refine ((i0.const_mul Q0).add (i1.const_mul Q1)).mono'
      (hmeasF u q).aestronglyMeasurable (Filter.Eventually.of_forall fun z => ?_)
    have hH := (abs_hBFn_le (c := c) h k p q z).trans
      (add_le_add_left (mul_le_mul_of_nonneg_left (by show |u| ≤ U; dsimp only [U]; linarith) (by positivity)) _)
    have hsol := solo_mem_Icc k z
    have hsol_abs : |solo b z - b s| ≤ |L| + |R| + |b s| := by
      have : |solo b z| ≤ |L| + |R| := by
        rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs L, le_abs_self R,
          abs_nonneg L, abs_nonneg R]
      exact (abs_sub _ _).trans (add_le_add_right this _)
    have hsq : |hBFn M c a b u z ^ 2| ≤ B0 ^ 2 := by
      rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hH 2
    have hcoef : |hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)| ≤ Q1 := by
      refine (abs_add_le _ _).trans (add_le_add hsq ?_)
      rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
      exact mul_le_mul (mul_le_mul_of_nonneg_left hH (by norm_num)) hsol_abs (abs_nonneg _) (by positivity)
    have hmain : |(hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)) * (z - b s) -
        2 * hBFn M c a b u z| ≤ Q0 + Q1 * |z| := by
      calc _ ≤ |(hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)) * (z - b s)| +
              |2 * hBFn M c a b u z| := abs_sub _ _
        _ = |hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)| * |z - b s| +
              2 * |hBFn M c a b u z| := by rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
        _ ≤ Q1 * (|z| + |b s|) + 2 * B0 :=
              add_le_add (mul_le_mul hcoef (abs_sub _ _) (abs_nonneg _) (by positivity))
                (mul_le_mul_of_nonneg_left hH (by norm_num))
        _ = Q0 + Q1 * |z| := by dsimp only [Q0, Q1]; ring
    rw [Real.norm_eq_abs]; simp only [F, abs_mul, abs_of_pos (phi_pos _)]
    have hmul := mul_le_mul_of_nonneg_right hmain (phi_pos (z - b s)).le
    simp only [Pi.add_apply]; linarith
  have hres := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume)
    (x₀ := u) (F := F) (F' := F') (ε := ε) hε
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv; exact (hmeasF v (hqv v hv).1).aestronglyMeasurable)
    hintFu hmeasF'.aestronglyMeasurable hdom hbound_int
    (Filter.Eventually.of_forall fun z v hv => by
      have hdH := hasDerivAt_hBFn (c := c) h k p (hqv v hv).1 z
      have hd1 := ((hdH.pow 2).add ((hdH.const_mul 2).mul_const (solo b z - b s))).mul_const (z - b s)
      have hd2 := (hd1.sub (hdH.const_mul 2)).mul_const (phi (z - b s))
      apply hd2.congr_deriv; simp only [F', Nat.cast_ofNat, Nat.add_one_sub_one, pow_one]; ring)).2
  apply hres.congr_deriv
  unfold dGB F'
  rw [integral_const_mul]

/-- The solo gradient average vanishes identically by optimality of `solo`. -/
lemma avg_G_solo_eq_zero (k : Arc b L R) : avg (G b (solo b)) = 0 := by
  have hd : HasDerivAt (fun t => Rbar (shift b (1 * t)) (solo b))
      (2 * 1 * avg (G (shift b (1 * 0)) (solo b))) 0 :=
    shifted_deriv k k.solo_mod 1 0
  have hmin : IsLocalMin (fun t => Rbar (shift b (1 * t)) (solo b)) 0 := by
    refine Filter.Eventually.of_forall fun t => ?_
    dsimp only
    have h0 : Rbar (shift b (1 * 0)) (solo b) = Rbar b (solo b) := by
      simp only [mul_zero, no_shift]
    rw [h0]
    have hsh : Rbar (shift b (1 * t)) (solo b) =
        Rbar b (fun y => solo b (y + t) - t) := by
      have hr := Rbar_shift_both (a := b) (g := fun y => solo b (y + t) - t) t
      have heq : (fun y => solo b (y - t + t) - t + t) = solo b := by
        ext y; simp only [sub_add_cancel]
      simpa only [one_mul, heq] using hr
    rw [hsh]
    have hm : Moderate (fun y => solo b (y + t) - t) := by
      have h1 : Moderate (fun y => solo b (y + t)) :=
        ⟨(solo_cont k).measurable.comp (measurable_id.add measurable_const),
         ⟨|L| + |R|, 0, by positivity, fun y => by
           have hs := solo_mem_Icc k (y + t)
           have hbd : |solo b (y + t)| ≤ |L| + |R| := by
             rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs L, le_abs_self R, abs_nonneg L, abs_nonneg R]
           simpa using hbd⟩⟩
      exact h1.sub (moderate_const t)
    have hopt := (k.within zero_lt_one).optimal hm
    rw [k.area zero_lt_one hm] at hopt
    have hD : (k.law zero_lt_one).D = 1 * Rbar b (solo b) := by
      change (k.law zero_lt_one).area (k.law zero_lt_one).predict = 1 * Rbar b (solo b)
      rw [k.solo_eq zero_lt_one, k.area zero_lt_one k.solo_mod]
    rw [hD] at hopt
    linarith
  have hz := hmin.hasDerivAt_eq_zero hd
  simp only [mul_zero, no_shift, mul_one] at hz
  linarith

/-- Uniform bound on `|dGA M c a b v s|` for a.e. `s` and all `v` near `u`. -/
lemma dGA_ae_bound (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) :
    ∃ C : ℝ, ∀ᵐ s ∂Shape.uniform, ∀ v ∈ Metric.ball u ((1 + u) / 2),
      |dGA M c a b v s| ≤ C := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  let U := |u| + ε
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (R - L) ^ 2) + B0 * (ε⁻¹ + 2 * |c| * (2 * |c| * U + |L| + |R|))
  let K1 := B0 * (2 * |c|)
  let Ca := |l| + |r|
  let A1 := B0 + Ca + Ca
  let P0 := A1 * Ca + 1
  let W (z : ℝ) := ((K0 * P0) + (K0 * A1 + K1 * P0) * |z| + (K1 * A1) * |z| ^ 2) *
      (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))
  have hW_int : Integrable W volume := by
    have i0 : Integrable (fun z => phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_exp_gauss Ca 0
    have i1 : Integrable (fun z => |z| * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) volume := by
      simpa only [pow_one] using integrable_poly_exp_gauss Ca 1
    have i2 : Integrable (fun z => |z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) volume :=
      integrable_poly_exp_gauss Ca 2
    have heq : W = fun z => (K0 * P0) * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|)) +
        (K0 * A1 + K1 * P0) * (|z| * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) +
        (K1 * A1) * (|z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) := by
      ext z; dsimp only [W]; ring
    rw [heq]
    exact ((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)
  refine ⟨∫ z, W z, ?_⟩
  filter_upwards [h.profile.range] with s hs v hv
  obtain ⟨qv, hεv, hvu⟩ := mem_ball_half_pos q hv
  have has : |a s| ≤ Ca := by
    rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs l, le_abs_self r,
      abs_nonneg l, abs_nonneg r]
  unfold dGA
  calc |∫ z, dhAFn M c a b v z * ((hAFn M c a b v z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)|
      ≤ ∫ z, |dhAFn M c a b v z * ((hAFn M c a b v z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)| :=
        abs_integral_le_integral_abs
    _ ≤ ∫ z, W z := by
        refine integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ => abs_nonneg _) hW_int
          (Filter.Eventually.of_forall fun z => ?_)
        have hH := (abs_hAFn_le (c := c) h k p qv z).trans
          (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
        have hdH : |dhAFn M c a b v z| ≤ K0 + K1 * |z| := by
          have hinv : (1 + v)⁻¹ ≤ ε⁻¹ := inv_anti₀ hε hεv
          have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |v| ≤ B0 :=
            add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
          have h2 : (1 + v)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |v| + |L| + |R|) ≤
              ε⁻¹ + 2 * |c| * (2 * |c| * U + |L| + |R|) + 2 * |c| * |z| := by
            have h3 : 2 * |c| * |v| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
            have h4 : 2 * |c| * (|z| + 2 * |c| * |v| + |L| + |R|) ≤
                2 * |c| * (|z| + 2 * |c| * U + |L| + |R|) :=
              mul_le_mul_of_nonneg_left (by linarith) (by positivity)
            linarith
          have hmul := mul_le_mul h1 h2 (by positivity) (by positivity)
          have := abs_dhAFn_le (c := c) h k p qv z
          dsimp only [K0, K1]; linarith
        have hsol := solo_mem_Icc h z
        have hsol_abs : |solo a z| ≤ Ca := by
          rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs l, le_abs_self r,
            abs_nonneg l, abs_nonneg r]
        have hbr : |(hAFn M c a b v z + solo a z - a s) * (z - a s) - 1| ≤ P0 + A1 * |z| := by
          have h1 : |hAFn M c a b v z + solo a z - a s| ≤ A1 :=
            ((abs_sub _ _).trans (add_le_add (abs_add_le _ _) has)).trans
              (by dsimp only [A1, B0, U, ε]; linarith)
          have h2 : |z - a s| ≤ |z| + Ca := (abs_sub _ _).trans (add_le_add_left has _)
          calc |(hAFn M c a b v z + solo a z - a s) * (z - a s) - 1|
              ≤ |(hAFn M c a b v z + solo a z - a s) * (z - a s)| + 1 := by
                  simpa only [abs_one] using abs_sub _ (1 : ℝ)
            _ = |hAFn M c a b v z + solo a z - a s| * |z - a s| + 1 := by rw [abs_mul]
            _ ≤ A1 * (|z| + Ca) + 1 :=
                  add_le_add_right (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) 1
            _ = P0 + A1 * |z| := by dsimp only [P0]; ring
        simp only [abs_mul, abs_of_pos (phi_pos _)]
        have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
        have hphi := phi_sub_le_exp has z
        calc |dhAFn M c a b v z| * |(hAFn M c a b v z + solo a z - a s) * (z - a s) - 1| * phi (z - a s)
            ≤ ((K0 + K1 * |z|) * (P0 + A1 * |z|)) * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|)) :=
              mul_le_mul hprod hphi (phi_pos _).le (by positivity)
          _ = W z := by dsimp only [W]; ring

/-- Uniform bound on `|dGB M c a b v s|` for a.e. `s` and all `v` near `u`. -/
lemma dGB_ae_bound (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) :
    ∃ C : ℝ, ∀ᵐ s ∂Shape.uniform, ∀ v ∈ Metric.ball u ((1 + u) / 2),
      |dGB M c a b v s| ≤ C := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  let U := |u| + ε
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (r - l) ^ 2) + B0 * (ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|))
  let K1 := B0 * (2 * |c|)
  let Cb := |L| + |R|
  let A1 := B0 + Cb + Cb
  let P0 := A1 * Cb + 1
  let W (z : ℝ) := ((K0 * P0) + (K0 * A1 + K1 * P0) * |z| + (K1 * A1) * |z| ^ 2) *
      (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))
  have hW_int : Integrable W volume := by
    have i0 : Integrable (fun z => phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_exp_gauss Cb 0
    have i1 : Integrable (fun z => |z| * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) volume := by
      simpa only [pow_one] using integrable_poly_exp_gauss Cb 1
    have i2 : Integrable (fun z => |z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) volume :=
      integrable_poly_exp_gauss Cb 2
    have heq : W = fun z => (K0 * P0) * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) +
        (K0 * A1 + K1 * P0) * (|z| * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) +
        (K1 * A1) * (|z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) := by
      ext z; dsimp only [W]; ring
    rw [heq]
    exact ((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)
  refine ⟨∫ z, W z, ?_⟩
  filter_upwards [k.profile.range] with s hs v hv
  obtain ⟨qv, hεv, hvu⟩ := mem_ball_half_pos q hv
  have hbs : |b s| ≤ Cb := by
    rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs L, le_abs_self R,
      abs_nonneg L, abs_nonneg R]
  unfold dGB
  calc |∫ z, dhBFn M c a b v z * ((hBFn M c a b v z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)|
      ≤ ∫ z, |dhBFn M c a b v z * ((hBFn M c a b v z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)| :=
        abs_integral_le_integral_abs
    _ ≤ ∫ z, W z := by
        refine integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ => abs_nonneg _) hW_int
          (Filter.Eventually.of_forall fun z => ?_)
        have hH := (abs_hBFn_le (c := c) h k p qv z).trans
          (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
        have hdH : |dhBFn M c a b v z| ≤ K0 + K1 * |z| := by
          have hinv : (1 + v)⁻¹ ≤ ε⁻¹ := inv_anti₀ hε hεv
          have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |v| ≤ B0 :=
            add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
          have h2 : (1 + v)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
              ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|) + 2 * |c| * |z| := by
            have h3 : 2 * |c| * |v| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
            have h4 : 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
                2 * |c| * (|z| + 2 * |c| * U + |l| + |r|) :=
              mul_le_mul_of_nonneg_left (by linarith) (by positivity)
            linarith
          have hmul := mul_le_mul h1 h2 (by positivity) (by positivity)
          have := abs_dhBFn_le (c := c) h k p qv z
          dsimp only [K0, K1]; linarith
        have hsol := solo_mem_Icc k z
        have hsol_abs : |solo b z| ≤ Cb := by
          rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs L, le_abs_self R,
            abs_nonneg L, abs_nonneg R]
        have hbr : |(hBFn M c a b v z + solo b z - b s) * (z - b s) - 1| ≤ P0 + A1 * |z| := by
          have h1 : |hBFn M c a b v z + solo b z - b s| ≤ A1 :=
            ((abs_sub _ _).trans (add_le_add (abs_add_le _ _) hbs)).trans
              (by dsimp only [A1, B0, U, ε]; linarith)
          have h2 : |z - b s| ≤ |z| + Cb := (abs_sub _ _).trans (add_le_add_left hbs _)
          calc |(hBFn M c a b v z + solo b z - b s) * (z - b s) - 1|
              ≤ |(hBFn M c a b v z + solo b z - b s) * (z - b s)| + 1 := by
                  simpa only [abs_one] using abs_sub _ (1 : ℝ)
            _ = |hBFn M c a b v z + solo b z - b s| * |z - b s| + 1 := by rw [abs_mul]
            _ ≤ A1 * (|z| + Cb) + 1 :=
                  add_le_add_right (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) 1
            _ = P0 + A1 * |z| := by dsimp only [P0]; ring
        simp only [abs_mul, abs_of_pos (phi_pos _)]
        have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
        have hphi := phi_sub_le_exp hbs z
        calc |dhBFn M c a b v z| * |(hBFn M c a b v z + solo b z - b s) * (z - b s) - 1| * phi (z - b s)
            ≤ ((K0 + K1 * |z|) * (P0 + A1 * |z|)) * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) :=
              mul_le_mul hprod hphi (phi_pos _).le (by positivity)
          _ = W z := by dsimp only [W]; ring

lemma measurable_dGA (h : Arc a l r) (k : Arc b L R) (_p : 0 < M) {u : ℝ} (_q : 0 < 1 + u) :
    Measurable (dGA M c a b u) := by
  have c1 : Measurable (den b) := (den_cont k).measurable
  have c2 : Measurable (den a) := (den_cont h).measurable
  have c3 : Measurable (solo a) := (solo_cont h).measurable
  have c4 : Measurable (solo b) := (solo_cont k).measurable
  have c5 : Measurable (varSolo b) := (varSolo_cont k).measurable
  have c6 : Measurable phi := continuous_phi.measurable
  have ma : Measurable a := h.meas
  unfold dGA
  have hm : Measurable (fun pr : ℝ × ℝ =>
      dhAFn M c a b u pr.2 * ((hAFn M c a b u pr.2 + solo a pr.2 - a pr.1) * (pr.2 - a pr.1) - 1) *
        phi (pr.2 - a pr.1)) := by
    unfold dhAFn hAFn wAA wBA; fun_prop
  exact hm.stronglyMeasurable.integral_prod_right.measurable

lemma measurable_dGB (h : Arc a l r) (k : Arc b L R) (_p : 0 < M) {u : ℝ} (_q : 0 < 1 + u) :
    Measurable (dGB M c a b u) := by
  have c1 : Measurable (den a) := (den_cont h).measurable
  have c2 : Measurable (den b) := (den_cont k).measurable
  have c3 : Measurable (solo b) := (solo_cont k).measurable
  have c4 : Measurable (solo a) := (solo_cont h).measurable
  have c5 : Measurable (varSolo a) := (varSolo_cont h).measurable
  have c6 : Measurable phi := continuous_phi.measurable
  have mb : Measurable b := k.meas
  unfold dGB
  have hm : Measurable (fun pr : ℝ × ℝ =>
      dhBFn M c a b u pr.2 * ((hBFn M c a b u pr.2 + solo b pr.2 - b pr.1) * (pr.2 - b pr.1) - 1) *
        phi (pr.2 - b pr.1)) := by
    unfold dhBFn hBFn wAB wBB; fun_prop
  exact hm.stronglyMeasurable.integral_prod_right.measurable

lemma small_dGA (h : Arc a l r) (k : Arc b L R) (p : 0 < M) {u : ℝ} (q : 0 < 1 + u) :
    Small (dGA M c a b u) := by
  obtain ⟨C, hC⟩ := dGA_ae_bound (c := c) h k p q
  exact ⟨measurable_dGA h k p q, ⟨C, hC.mono fun _ hs => hs u (Metric.mem_ball_self (by positivity))⟩⟩

lemma small_dGB (h : Arc a l r) (k : Arc b L R) (p : 0 < M) {u : ℝ} (q : 0 < 1 + u) :
    Small (dGB M c a b u) := by
  obtain ⟨C, hC⟩ := dGB_ae_bound (c := c) h k p q
  exact ⟨measurable_dGB h k p q, ⟨C, hC.mono fun _ hs => hs u (Metric.mem_ball_self (by positivity))⟩⟩

theorem hasDerivAt_avg_GA (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) :
    HasDerivAt (fun v => avg (GA M c a b v)) (avg (dGA M c a b u)) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  obtain ⟨C, hC⟩ := dGA_ae_bound (c := c) h k p q
  have hqv : ∀ v ∈ Metric.ball u ε, 0 < 1 + v := fun v hv => (mem_ball_half_pos q hv).1
  have hsmall_GA (v : ℝ) (qv : 0 < 1 + v) : Small (GA M c a b v) :=
    small_G (h.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p qv)
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := Shape.uniform)
    (x₀ := u) (F := GA M c a b) (F' := dGA M c a b) (ε := ε) hε
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        exact (hsmall_GA v (hqv v hv)).meas.aestronglyMeasurable)
    (hsmall_GA u q).int
    (small_dGA h k p q).meas.aestronglyMeasurable
    (hC.mono fun s hs v hv => by rw [Real.norm_eq_abs]; exact hs v hv)
    (integrable_const C)
    (Filter.Eventually.of_forall fun s v hv => hasDerivAt_GA h k p (hqv v hv) s)).2

theorem hasDerivAt_avg_GB (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) :
    HasDerivAt (fun v => avg (GB M c a b v)) (avg (dGB M c a b u)) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  obtain ⟨C, hC⟩ := dGB_ae_bound (c := c) h k p q
  have hqv : ∀ v ∈ Metric.ball u ε, 0 < 1 + v := fun v hv => (mem_ball_half_pos q hv).1
  have hsmall_GB (v : ℝ) (qv : 0 < 1 + v) : Small (GB M c a b v) :=
    small_G (k.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p qv)
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := Shape.uniform)
    (x₀ := u) (F := GB M c a b) (F' := dGB M c a b) (ε := ε) hε
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        exact (hsmall_GB v (hqv v hv)).meas.aestronglyMeasurable)
    (hsmall_GB u q).int
    (small_dGB h k p q).meas.aestronglyMeasurable
    (hC.mono fun s hs v hv => by rw [Real.norm_eq_abs]; exact hs v hv)
    (integrable_const C)
    (Filter.Eventually.of_forall fun s v hv => hasDerivAt_GB h k p (hqv v hv) s)).2

/-- Exact 1D integral for `avg (GB M c a b u)`. -/
theorem avg_GB_eq_1d (h : Arc a l r) (k : Arc b L R) (p : 0 < M) {u : ℝ} (q : 0 < 1 + u) :
    avg (GB M c a b u) =
      (1 / 2 : ℝ) * ∫ z, (hBFn M c a b u z ^ 2 * (z - solo b z) -
        2 * hBFn M c a b u z * (1 - varSolo b z)) * den b z := by
  have h0 : avg (GB M c a b u) = avg (fun s => GB M c a b u s - G b (solo b) s) := by
    have hsm1 : Small (GB M c a b u) :=
      small_G (k.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p q)
    have hsm2 : Small (G b (solo b)) := small_G k.small k.solo_mod
    rw [avg_sub hsm1 hsm2, avg_G_solo_eq_zero k, sub_zero]
  rw [h0]
  have hrew : (fun s => GB M c a b u s - G b (solo b) s) =
      fun s => (1 / 2 : ℝ) * ∫ z, ((hBFn M c a b u z ^ 2 +
        2 * hBFn M c a b u z * (solo b z - b s)) * (z - b s) - 2 * hBFn M c a b u z) *
        phi (z - b s) := funext (GB_sub_solo_eq h k p q)
  rw [hrew, avg_scale]
  congr 1
  let F (pr : ℝ × ℝ) : ℝ :=
    ((hBFn M c a b u pr.2 ^ 2 + 2 * hBFn M c a b u pr.2 * (solo b pr.2 - b pr.1)) *
      (pr.2 - b pr.1) - 2 * hBFn M c a b u pr.2) * phi (pr.2 - b pr.1)
  have hF_int : Integrable F (Shape.uniform.prod volume) := by
    have hmeas : Measurable F := by
      have c1 : Measurable (den a) := (den_cont h).measurable
      have c2 : Measurable (den b) := (den_cont k).measurable
      have c3 : Measurable (solo b) := (solo_cont k).measurable
      have c4 : Measurable (solo a) := (solo_cont h).measurable
      have c5 : Measurable phi := continuous_phi.measurable
      have mb : Measurable b := k.meas
      dsimp only [F]; unfold hBFn wAB; fun_prop
    let Cb := |L| + |R|
    let B0 := |l| + |r| + |L| + |R| + 2 * |c| * |u|
    let Q1 := B0 ^ 2 + 2 * B0 * (Cb + Cb)
    let Q0 := Q1 * Cb + 2 * B0
    have hdom_z : Integrable (fun z : ℝ =>
        (Q0 + Q1 * |z|) * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) volume := by
      have i0 : Integrable (fun z => phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) volume := by
        simpa only [pow_zero, one_mul] using integrable_poly_exp_gauss Cb 0
      have i1 : Integrable (fun z => |z| * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) volume := by
        simpa only [pow_one] using integrable_poly_exp_gauss Cb 1
      have heq : (fun z : ℝ => (Q0 + Q1 * |z|) * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) =
          fun z => Q0 * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) +
            Q1 * (|z| * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) := by ext z; ring
      rw [heq]; exact (i0.const_mul Q0).add (i1.const_mul Q1)
    refine (hdom_z.comp_snd Shape.uniform).mono' hmeas.aestronglyMeasurable ?_
    have hae : ∀ᵐ pr : ℝ × ℝ ∂(Shape.uniform.prod volume), b pr.1 ∈ Icc L R :=
      Measure.quasiMeasurePreserving_fst.ae k.profile.range
    filter_upwards [hae] with ⟨s, z⟩ hs
    have hbs : |b s| ≤ Cb := by
      rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs L, le_abs_self R,
        abs_nonneg L, abs_nonneg R]
    have hsol := solo_mem_Icc k z
    have hss : |solo b z| ≤ Cb := by
      rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs L, le_abs_self R,
        abs_nonneg L, abs_nonneg R]
    have hH := abs_hBFn_le (c := c) h k p q z
    have hsq : |hBFn M c a b u z ^ 2| ≤ B0 ^ 2 := by
      rw [abs_pow]; exact pow_le_pow_left₀ (abs_nonneg _) hH 2
    have hcoef : |hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)| ≤ Q1 := by
      refine (abs_add_le _ _).trans (add_le_add hsq ?_)
      rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
      exact mul_le_mul (mul_le_mul_of_nonneg_left hH (by norm_num))
        ((abs_sub _ _).trans (add_le_add hss hbs)) (abs_nonneg _) (by positivity)
    have hmain : |(hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)) * (z - b s) -
        2 * hBFn M c a b u z| ≤ Q0 + Q1 * |z| := by
      calc _ ≤ |(hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)) * (z - b s)| +
              |2 * hBFn M c a b u z| := abs_sub _ _
        _ = |hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (solo b z - b s)| * |z - b s| +
              2 * |hBFn M c a b u z| := by rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
        _ ≤ Q1 * (|z| + Cb) + 2 * B0 :=
              add_le_add (mul_le_mul hcoef ((abs_sub _ _).trans (add_le_add_left hbs _))
                (abs_nonneg _) (by positivity))
                (mul_le_mul_of_nonneg_left hH (by norm_num))
        _ = Q0 + Q1 * |z| := by dsimp only [Q0, Q1]; ring
    rw [Real.norm_eq_abs]; simp only [F, abs_mul, abs_of_pos (phi_pos _)]
    exact mul_le_mul hmain (phi_sub_le_exp hbs z) (phi_pos _).le (by positivity)
  change (∫ s, ∫ z, F (s, z) ∂volume ∂Shape.uniform) = _
  rw [integral_integral_swap hF_int]
  congr 1; ext z
  have hphi : Small (fun s => phi (z - b s)) :=
    k.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
  have h1 : avg (fun s => (solo b z - b s) * phi (z - b s)) = 0 := by
    have heq : (fun s => (solo b z - b s) * phi (z - b s)) =
        fun s => solo b z * phi (z - b s) - b s * phi (z - b s) := by ext s; ring
    rw [heq, avg_sub ((small_const _).mul hphi) (k.small.mul hphi), avg_scale]
    change solo b z * den b z - num b z = 0
    rw [solo, div_mul_cancel₀ _ (den_pos k z).ne', sub_self]
  have h2 : avg (fun s => (solo b z - b s) ^ 2 * phi (z - b s)) = varSolo b z * den b z := by
    have heq : (fun s => (solo b z - b s) ^ 2 * phi (z - b s)) =
        fun s => (b s - solo b z) ^ 2 * phi (z - b s) := by ext s; ring
    rw [heq, varSolo, div_mul_cancel₀ _ (den_pos k z).ne']
  have hdecomp : (fun s => F (s, z)) = fun s =>
      (hBFn M c a b u z ^ 2 * (z - solo b z) - 2 * hBFn M c a b u z) * phi (z - b s) +
      (hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (z - solo b z)) *
        ((solo b z - b s) * phi (z - b s)) +
      (2 * hBFn M c a b u z) * ((solo b z - b s) ^ 2 * phi (z - b s)) := by
    ext s; simp only [F]; ring
  change avg (fun s => F (s, z)) = _
  have sm1 : Small (fun s => (hBFn M c a b u z ^ 2 * (z - solo b z) - 2 * hBFn M c a b u z) *
      phi (z - b s)) := (small_const _).mul hphi
  have sm2 : Small (fun s => (hBFn M c a b u z ^ 2 + 2 * hBFn M c a b u z * (z - solo b z)) *
      ((solo b z - b s) * phi (z - b s))) :=
    (small_const _).mul (((small_const _).sub k.small).mul hphi)
  have sm3 : Small (fun s => (2 * hBFn M c a b u z) * ((solo b z - b s) ^ 2 * phi (z - b s))) :=
    (small_const _).mul ((((small_const _).sub k.small).pow 2).mul hphi)
  rw [hdecomp, avg_add (sm1.add sm2) sm3, avg_add sm1 sm2,
    avg_scale, avg_scale, avg_scale, h1, h2, mul_zero, add_zero]
  change (hBFn M c a b u z ^ 2 * (z - solo b z) - 2 * hBFn M c a b u z) * den b z +
      2 * hBFn M c a b u z * (varSolo b z * den b z) = _
  ring

/-- Exact 1D integral for `avg (dGA M c a b u)`. -/
theorem avg_dGA_eq_1d (h : Arc a l r) (k : Arc b L R) (p : 0 < M) {u : ℝ} (q : 0 < 1 + u) :
    avg (dGA M c a b u) =
      ∫ z, dhAFn M c a b u z * (hAFn M c a b u z * (z - solo a z) - (1 - varSolo a z)) *
        den a z := by
  let F (pr : ℝ × ℝ) : ℝ :=
    dhAFn M c a b u pr.2 * ((hAFn M c a b u pr.2 + solo a pr.2 - a pr.1) *
      (pr.2 - a pr.1) - 1) * phi (pr.2 - a pr.1)
  have hF_int : Integrable F (Shape.uniform.prod volume) := by
    have hmeas : Measurable F := by
      have c1 : Measurable (den b) := (den_cont k).measurable
      have c2 : Measurable (den a) := (den_cont h).measurable
      have c3 : Measurable (solo a) := (solo_cont h).measurable
      have c4 : Measurable (solo b) := (solo_cont k).measurable
      have c5 : Measurable (varSolo b) := (varSolo_cont k).measurable
      have c6 : Measurable phi := continuous_phi.measurable
      have ma : Measurable a := h.meas
      dsimp only [F]; unfold dhAFn hAFn wAA wBA; fun_prop
    let B0 := |l| + |r| + |L| + |R| + 2 * |c| * |u|
    let K0 := 2 * |c| * (1 + (R - L) ^ 2) + B0 * ((1 + u)⁻¹ + 2 * |c| * (2 * |c| * |u| + |L| + |R|))
    let K1 := B0 * (2 * |c|)
    let Ca := |l| + |r|
    let A1 := B0 + Ca + Ca
    let P0 := A1 * Ca + 1
    let W (z : ℝ) := ((K0 * P0) + (K0 * A1 + K1 * P0) * |z| + (K1 * A1) * |z| ^ 2) *
        (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))
    have hW_int : Integrable W volume := by
      have i0 : Integrable (fun z => phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|)) volume := by
        simpa only [pow_zero, one_mul] using integrable_poly_exp_gauss Ca 0
      have i1 : Integrable (fun z => |z| * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) volume := by
        simpa only [pow_one] using integrable_poly_exp_gauss Ca 1
      have i2 : Integrable (fun z => |z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) volume :=
        integrable_poly_exp_gauss Ca 2
      have heq : W = fun z => (K0 * P0) * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|)) +
          (K0 * A1 + K1 * P0) * (|z| * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) +
          (K1 * A1) * (|z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) := by
        ext z; dsimp only [W]; ring
      rw [heq]; exact ((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)
    refine (hW_int.comp_snd Shape.uniform).mono' hmeas.aestronglyMeasurable ?_
    have hae : ∀ᵐ pr : ℝ × ℝ ∂(Shape.uniform.prod volume), a pr.1 ∈ Icc l r :=
      Measure.quasiMeasurePreserving_fst.ae h.profile.range
    filter_upwards [hae] with ⟨s, z⟩ hs
    have has : |a s| ≤ Ca := by
      rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs l, le_abs_self r,
        abs_nonneg l, abs_nonneg r]
    have hsol := solo_mem_Icc h z
    have hss : |solo a z| ≤ Ca := by
      rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs l, le_abs_self r,
        abs_nonneg l, abs_nonneg r]
    have hH := abs_hAFn_le (c := c) h k p q z
    have hdH : |dhAFn M c a b u z| ≤ K0 + K1 * |z| := by
      have := abs_dhAFn_le (c := c) h k p q z
      dsimp only [K0, K1, B0]; linarith
    have hbr : |(hAFn M c a b u z + solo a z - a s) * (z - a s) - 1| ≤ P0 + A1 * |z| := by
      have h1 : |hAFn M c a b u z + solo a z - a s| ≤ A1 :=
        ((abs_sub _ _).trans (add_le_add (abs_add_le _ _) has)).trans
          (by dsimp only [A1, B0]; linarith)
      have h2 : |z - a s| ≤ |z| + Ca := (abs_sub _ _).trans (add_le_add_left has _)
      calc _ ≤ |(hAFn M c a b u z + solo a z - a s) * (z - a s)| + 1 := by
              simpa only [abs_one] using abs_sub _ (1 : ℝ)
        _ = |hAFn M c a b u z + solo a z - a s| * |z - a s| + 1 := by rw [abs_mul]
        _ ≤ A1 * (|z| + Ca) + 1 :=
              add_le_add_right (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) 1
        _ = P0 + A1 * |z| := by dsimp only [P0]; ring
    rw [Real.norm_eq_abs]; simp only [F, abs_mul, abs_of_pos (phi_pos _)]
    have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
    calc |dhAFn M c a b u z| * |(hAFn M c a b u z + solo a z - a s) * (z - a s) - 1| * phi (z - a s)
        ≤ ((K0 + K1 * |z|) * (P0 + A1 * |z|)) * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|)) :=
          mul_le_mul hprod (phi_sub_le_exp has z) (phi_pos _).le (by positivity)
      _ = W z := by dsimp only [W]; ring
  change (∫ s, ∫ z, F (s, z) ∂volume ∂Shape.uniform) = _
  rw [integral_integral_swap hF_int]
  congr 1; ext z
  have hphi : Small (fun s => phi (z - a s)) :=
    h.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
  have h1 : avg (fun s => (solo a z - a s) * phi (z - a s)) = 0 := by
    have heq : (fun s => (solo a z - a s) * phi (z - a s)) =
        fun s => solo a z * phi (z - a s) - a s * phi (z - a s) := by ext s; ring
    rw [heq, avg_sub ((small_const _).mul hphi) (h.small.mul hphi), avg_scale]
    change solo a z * den a z - num a z = 0
    rw [solo, div_mul_cancel₀ _ (den_pos h z).ne', sub_self]
  have h2 : avg (fun s => (solo a z - a s) ^ 2 * phi (z - a s)) = varSolo a z * den a z := by
    have heq : (fun s => (solo a z - a s) ^ 2 * phi (z - a s)) =
        fun s => (a s - solo a z) ^ 2 * phi (z - a s) := by ext s; ring
    rw [heq, varSolo, div_mul_cancel₀ _ (den_pos h z).ne']
  have hdecomp : (fun s => F (s, z)) = fun s =>
      (dhAFn M c a b u z * (hAFn M c a b u z * (z - solo a z) - 1)) * phi (z - a s) +
      (dhAFn M c a b u z * (hAFn M c a b u z + (z - solo a z))) *
        ((solo a z - a s) * phi (z - a s)) +
      (dhAFn M c a b u z) * ((solo a z - a s) ^ 2 * phi (z - a s)) := by
    ext s; simp only [F]; ring
  change avg (fun s => F (s, z)) = _
  have sm1 : Small (fun s => (dhAFn M c a b u z * (hAFn M c a b u z * (z - solo a z) - 1)) *
      phi (z - a s)) := (small_const _).mul hphi
  have sm2 : Small (fun s => (dhAFn M c a b u z * (hAFn M c a b u z + (z - solo a z))) *
      ((solo a z - a s) * phi (z - a s))) :=
    (small_const _).mul (((small_const _).sub h.small).mul hphi)
  have sm3 : Small (fun s => dhAFn M c a b u z * ((solo a z - a s) ^ 2 * phi (z - a s))) :=
    (small_const _).mul ((((small_const _).sub h.small).pow 2).mul hphi)
  rw [hdecomp, avg_add (sm1.add sm2) sm3, avg_add sm1 sm2,
    avg_scale, avg_scale, avg_scale, h1, h2, mul_zero, add_zero]
  change dhAFn M c a b u z * (hAFn M c a b u z * (z - solo a z) - 1) * den a z +
      dhAFn M c a b u z * (varSolo a z * den a z) = _
  ring

/-- Exact 1D integral for `avg (dGB M c a b u)`. -/
theorem avg_dGB_eq_1d (h : Arc a l r) (k : Arc b L R) (p : 0 < M) {u : ℝ} (q : 0 < 1 + u) :
    avg (dGB M c a b u) =
      ∫ z, dhBFn M c a b u z * (hBFn M c a b u z * (z - solo b z) - (1 - varSolo b z)) *
        den b z := by
  let F (pr : ℝ × ℝ) : ℝ :=
    dhBFn M c a b u pr.2 * ((hBFn M c a b u pr.2 + solo b pr.2 - b pr.1) *
      (pr.2 - b pr.1) - 1) * phi (pr.2 - b pr.1)
  have hF_int : Integrable F (Shape.uniform.prod volume) := by
    have hmeas : Measurable F := by
      have c1 : Measurable (den a) := (den_cont h).measurable
      have c2 : Measurable (den b) := (den_cont k).measurable
      have c3 : Measurable (solo b) := (solo_cont k).measurable
      have c4 : Measurable (solo a) := (solo_cont h).measurable
      have c5 : Measurable (varSolo a) := (varSolo_cont h).measurable
      have c6 : Measurable phi := continuous_phi.measurable
      have mb : Measurable b := k.meas
      dsimp only [F]; unfold dhBFn hBFn wAB wBB; fun_prop
    let B0 := |l| + |r| + |L| + |R| + 2 * |c| * |u|
    let K0 := 2 * |c| * (1 + (r - l) ^ 2) + B0 * ((1 + u)⁻¹ + 2 * |c| * (2 * |c| * |u| + |l| + |r|))
    let K1 := B0 * (2 * |c|)
    let Cb := |L| + |R|
    let A1 := B0 + Cb + Cb
    let P0 := A1 * Cb + 1
    let W (z : ℝ) := ((K0 * P0) + (K0 * A1 + K1 * P0) * |z| + (K1 * A1) * |z| ^ 2) *
        (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))
    have hW_int : Integrable W volume := by
      have i0 : Integrable (fun z => phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) volume := by
        simpa only [pow_zero, one_mul] using integrable_poly_exp_gauss Cb 0
      have i1 : Integrable (fun z => |z| * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) volume := by
        simpa only [pow_one] using integrable_poly_exp_gauss Cb 1
      have i2 : Integrable (fun z => |z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) volume :=
        integrable_poly_exp_gauss Cb 2
      have heq : W = fun z => (K0 * P0) * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) +
          (K0 * A1 + K1 * P0) * (|z| * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) +
          (K1 * A1) * (|z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) := by
        ext z; dsimp only [W]; ring
      rw [heq]; exact ((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)
    refine (hW_int.comp_snd Shape.uniform).mono' hmeas.aestronglyMeasurable ?_
    have hae : ∀ᵐ pr : ℝ × ℝ ∂(Shape.uniform.prod volume), b pr.1 ∈ Icc L R :=
      Measure.quasiMeasurePreserving_fst.ae k.profile.range
    filter_upwards [hae] with ⟨s, z⟩ hs
    have hbs : |b s| ≤ Cb := by
      rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs L, le_abs_self R,
        abs_nonneg L, abs_nonneg R]
    have hsol := solo_mem_Icc k z
    have hss : |solo b z| ≤ Cb := by
      rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs L, le_abs_self R,
        abs_nonneg L, abs_nonneg R]
    have hH := abs_hBFn_le (c := c) h k p q z
    have hdH : |dhBFn M c a b u z| ≤ K0 + K1 * |z| := by
      have := abs_dhBFn_le (c := c) h k p q z
      dsimp only [K0, K1, B0]; linarith
    have hbr : |(hBFn M c a b u z + solo b z - b s) * (z - b s) - 1| ≤ P0 + A1 * |z| := by
      have h1 : |hBFn M c a b u z + solo b z - b s| ≤ A1 :=
        ((abs_sub _ _).trans (add_le_add (abs_add_le _ _) hbs)).trans
          (by dsimp only [A1, B0]; linarith)
      have h2 : |z - b s| ≤ |z| + Cb := (abs_sub _ _).trans (add_le_add_left hbs _)
      calc _ ≤ |(hBFn M c a b u z + solo b z - b s) * (z - b s)| + 1 := by
              simpa only [abs_one] using abs_sub _ (1 : ℝ)
        _ = |hBFn M c a b u z + solo b z - b s| * |z - b s| + 1 := by rw [abs_mul]
        _ ≤ A1 * (|z| + Cb) + 1 :=
              add_le_add_right (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) 1
        _ = P0 + A1 * |z| := by dsimp only [P0]; ring
    rw [Real.norm_eq_abs]; simp only [F, abs_mul, abs_of_pos (phi_pos _)]
    have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
    calc |dhBFn M c a b u z| * |(hBFn M c a b u z + solo b z - b s) * (z - b s) - 1| * phi (z - b s)
        ≤ ((K0 + K1 * |z|) * (P0 + A1 * |z|)) * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) :=
          mul_le_mul hprod (phi_sub_le_exp hbs z) (phi_pos _).le (by positivity)
      _ = W z := by dsimp only [W]; ring
  change (∫ s, ∫ z, F (s, z) ∂volume ∂Shape.uniform) = _
  rw [integral_integral_swap hF_int]
  congr 1; ext z
  have hphi : Small (fun s => phi (z - b s)) :=
    k.small.comp (continuous_phi.comp (continuous_const.sub continuous_id))
  have h1 : avg (fun s => (solo b z - b s) * phi (z - b s)) = 0 := by
    have heq : (fun s => (solo b z - b s) * phi (z - b s)) =
        fun s => solo b z * phi (z - b s) - b s * phi (z - b s) := by ext s; ring
    rw [heq, avg_sub ((small_const _).mul hphi) (k.small.mul hphi), avg_scale]
    change solo b z * den b z - num b z = 0
    rw [solo, div_mul_cancel₀ _ (den_pos k z).ne', sub_self]
  have h2 : avg (fun s => (solo b z - b s) ^ 2 * phi (z - b s)) = varSolo b z * den b z := by
    have heq : (fun s => (solo b z - b s) ^ 2 * phi (z - b s)) =
        fun s => (b s - solo b z) ^ 2 * phi (z - b s) := by ext s; ring
    rw [heq, varSolo, div_mul_cancel₀ _ (den_pos k z).ne']
  have hdecomp : (fun s => F (s, z)) = fun s =>
      (dhBFn M c a b u z * (hBFn M c a b u z * (z - solo b z) - 1)) * phi (z - b s) +
      (dhBFn M c a b u z * (hBFn M c a b u z + (z - solo b z))) *
        ((solo b z - b s) * phi (z - b s)) +
      (dhBFn M c a b u z) * ((solo b z - b s) ^ 2 * phi (z - b s)) := by
    ext s; simp only [F]; ring
  change avg (fun s => F (s, z)) = _
  have sm1 : Small (fun s => (dhBFn M c a b u z * (hBFn M c a b u z * (z - solo b z) - 1)) *
      phi (z - b s)) := (small_const _).mul hphi
  have sm2 : Small (fun s => (dhBFn M c a b u z * (hBFn M c a b u z + (z - solo b z))) *
      ((solo b z - b s) * phi (z - b s))) :=
    (small_const _).mul (((small_const _).sub k.small).mul hphi)
  have sm3 : Small (fun s => dhBFn M c a b u z * ((solo b z - b s) ^ 2 * phi (z - b s))) :=
    (small_const _).mul ((((small_const _).sub k.small).pow 2).mul hphi)
  rw [hdecomp, avg_add (sm1.add sm2) sm3, avg_add sm1 sm2,
    avg_scale, avg_scale, avg_scale, h1, h2, mul_zero, add_zero]
  change dhBFn M c a b u z * (hBFn M c a b u z * (z - solo b z) - 1) * den b z +
      dhBFn M c a b u z * (varSolo b z * den b z) = _
  ring

/-! ### 6. Continuity in `u` and exact FTC / Cauchy-Schwarz integral identities -/

lemma continuousAt_drBFn (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) :
    ContinuousAt (drBFn M c a b) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  let F (v z : ℝ) := hBFn M c a b v z * dhBFn M c a b v z * den b z
  have hqv : ∀ v ∈ Metric.ball u ε, 0 < 1 + v ∧ ε ≤ 1 + v ∧ |v| ≤ |u| + ε :=
    fun v hv => mem_ball_half_pos q hv
  let U := |u| + ε
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (r - l) ^ 2) + B0 * (ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|))
  let K1 := B0 * (2 * |c|)
  have hbound_int : Integrable (fun z : ℝ => (B0 * K0) * den b z + (B0 * K1) * (|z| * den b z)) volume := by
    have i0 : Integrable (fun z => den b z) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_den k 0
    have i1 : Integrable (fun z => |z| * den b z) volume := by
      simpa only [pow_one] using integrable_poly_den k 1
    exact (i0.const_mul _).add (i1.const_mul _)
  have hc : ContinuousAt (fun v => ∫ z, F v z) u := by
    refine continuousAt_of_dominated
      (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
          have c1 : Measurable (den a) := (den_cont h).measurable
          have c2 : Measurable (den b) := (den_cont k).measurable
          have c3 : Measurable (solo b) := (solo_cont k).measurable
          have c4 : Measurable (solo a) := (solo_cont h).measurable
          have c5 : Measurable (varSolo a) := (varSolo_cont h).measurable
          exact (by dsimp only [F]; unfold hBFn dhBFn wAB wBB; fun_prop : Measurable (F v)).aestronglyMeasurable)
      (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
          refine Filter.Eventually.of_forall fun z => ?_
          obtain ⟨qv, hεv, hvu⟩ := hqv v hv
          have hH := (abs_hBFn_le (c := c) h k p qv z).trans
            (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
          have hdH : |dhBFn M c a b v z| ≤ K0 + K1 * |z| := by
            have hinv : (1 + v)⁻¹ ≤ ε⁻¹ := inv_anti₀ hε hεv
            have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |v| ≤ B0 :=
              add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
            have h2 : (1 + v)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
                ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|) + 2 * |c| * |z| := by
              have h3 : 2 * |c| * |v| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
              have h4 : 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
                  2 * |c| * (|z| + 2 * |c| * U + |l| + |r|) :=
                mul_le_mul_of_nonneg_left (by linarith) (by positivity)
              linarith
            have hmul := mul_le_mul h1 h2 (by positivity) (by positivity)
            have := abs_dhBFn_le (c := c) h k p qv z
            dsimp only [K0, K1]; linarith
          rw [Real.norm_eq_abs]; simp only [F, abs_mul, abs_of_pos (den_pos k z)]
          have hprod := mul_le_mul hH hdH (abs_nonneg _) (by positivity)
          have hmul := mul_le_mul_of_nonneg_right hprod (den_pos k z).le
          linarith)
      hbound_int
      (Filter.Eventually.of_forall fun z => by
        have hd_pos : M * den a (z - 2 * c * u) + (1 + u) * den b z ≠ 0 :=
          (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).ne'
        have c1 : Continuous (den a) := den_cont h
        have c2 : Continuous (solo a) := solo_cont h
        have c3 : Continuous (varSolo a) := varSolo_cont h
        dsimp only [F]; unfold hBFn dhBFn wAB wBB
        fun_prop (disch := first | exact hd_pos | exact q.ne'))
  exact hc.const_mul 2

lemma continuousAt_dGA_pt (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) (s : ℝ) :
    ContinuousAt (fun v => dGA M c a b v s) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  let F (v z : ℝ) := dhAFn M c a b v z *
      ((hAFn M c a b v z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)
  have hqv : ∀ v ∈ Metric.ball u ε, 0 < 1 + v ∧ ε ≤ 1 + v ∧ |v| ≤ |u| + ε :=
    fun v hv => mem_ball_half_pos q hv
  let U := |u| + ε
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (R - L) ^ 2) + B0 * (ε⁻¹ + 2 * |c| * (2 * |c| * U + |L| + |R|))
  let K1 := B0 * (2 * |c|)
  let A1 := B0 + |l| + |r| + |a s|
  let P0 := A1 * |a s| + 1
  have hbound_int : Integrable (fun z : ℝ => (K0 * P0) * phi (z - a s) +
      (K0 * A1 + K1 * P0) * (|z| * phi (z - a s)) +
      (K1 * A1) * (|z| ^ 2 * phi (z - a s))) volume := by
    have i0 : Integrable (fun z => phi (z - a s)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_phi_shift (x := a s) 0
    have i1 : Integrable (fun z => |z| * phi (z - a s)) volume := by
      simpa only [pow_one] using integrable_poly_phi_shift (x := a s) 1
    have i2 : Integrable (fun z => |z| ^ 2 * phi (z - a s)) volume :=
      integrable_poly_phi_shift (x := a s) 2
    exact ((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)
  refine continuousAt_of_dominated
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        have c1 : Measurable (den b) := (den_cont k).measurable
        have c2 : Measurable (den a) := (den_cont h).measurable
        have c3 : Measurable (solo a) := (solo_cont h).measurable
        have c4 : Measurable (solo b) := (solo_cont k).measurable
        have c5 : Measurable (varSolo b) := (varSolo_cont k).measurable
        have c6 : Measurable phi := continuous_phi.measurable
        exact (by dsimp only [F]; unfold hAFn dhAFn wAA wBA; fun_prop : Measurable (F v)).aestronglyMeasurable)
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        refine Filter.Eventually.of_forall fun z => ?_
        obtain ⟨qv, hεv, hvu⟩ := hqv v hv
        have hH := (abs_hAFn_le (c := c) h k p qv z).trans
          (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
        have hdH : |dhAFn M c a b v z| ≤ K0 + K1 * |z| := by
          have hinv : (1 + v)⁻¹ ≤ ε⁻¹ := inv_anti₀ hε hεv
          have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |v| ≤ B0 :=
            add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
          have h2 : (1 + v)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |v| + |L| + |R|) ≤
              ε⁻¹ + 2 * |c| * (2 * |c| * U + |L| + |R|) + 2 * |c| * |z| := by
            have h3 : 2 * |c| * |v| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
            have h4 : 2 * |c| * (|z| + 2 * |c| * |v| + |L| + |R|) ≤
                2 * |c| * (|z| + 2 * |c| * U + |L| + |R|) :=
              mul_le_mul_of_nonneg_left (by linarith) (by positivity)
            linarith
          have hmul := mul_le_mul h1 h2 (by positivity) (by positivity)
          have := abs_dhAFn_le (c := c) h k p qv z
          dsimp only [K0, K1]; linarith
        have hsol := solo_mem_Icc h z
        have hss : |solo a z| ≤ |l| + |r| := by
          rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs l, le_abs_self r,
            abs_nonneg l, abs_nonneg r]
        have hbr : |(hAFn M c a b v z + solo a z - a s) * (z - a s) - 1| ≤ P0 + A1 * |z| := by
          have h1 : |hAFn M c a b v z + solo a z - a s| ≤ A1 :=
            ((abs_sub _ _).trans (add_le_add_right (abs_add_le _ _) _)).trans
              (by dsimp only [A1]; linarith)
          calc _ ≤ |(hAFn M c a b v z + solo a z - a s) * (z - a s)| + 1 := by
                  simpa only [abs_one] using abs_sub _ (1 : ℝ)
            _ = |hAFn M c a b v z + solo a z - a s| * |z - a s| + 1 := by rw [abs_mul]
            _ ≤ A1 * (|z| + |a s|) + 1 :=
                  add_le_add_right (mul_le_mul h1 (abs_sub _ _) (abs_nonneg _) (by positivity)) 1
            _ = P0 + A1 * |z| := by dsimp only [P0]; ring
        rw [Real.norm_eq_abs]; simp only [abs_mul, abs_of_pos (phi_pos _)]
        have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
        have hmul := mul_le_mul_of_nonneg_right hprod (phi_pos (z - a s)).le
        linarith)
    hbound_int
    (Filter.Eventually.of_forall fun z => by
      have hd_pos : M * den a z + (1 + u) * den b (z + 2 * c * u) ≠ 0 :=
        (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).ne'
      have c1 : Continuous (den b) := den_cont k
      have c2 : Continuous (solo b) := solo_cont k
      have c3 : Continuous (varSolo b) := varSolo_cont k
      unfold hAFn dhAFn wAA wBA
      fun_prop (disch := first | exact hd_pos | exact q.ne'))

lemma continuousAt_dGB_pt (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) (s : ℝ) :
    ContinuousAt (fun v => dGB M c a b v s) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  let F (v z : ℝ) := dhBFn M c a b v z *
      ((hBFn M c a b v z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)
  have hqv : ∀ v ∈ Metric.ball u ε, 0 < 1 + v ∧ ε ≤ 1 + v ∧ |v| ≤ |u| + ε :=
    fun v hv => mem_ball_half_pos q hv
  let U := |u| + ε
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (r - l) ^ 2) + B0 * (ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|))
  let K1 := B0 * (2 * |c|)
  let A1 := B0 + |L| + |R| + |b s|
  let P0 := A1 * |b s| + 1
  have hbound_int : Integrable (fun z : ℝ => (K0 * P0) * phi (z - b s) +
      (K0 * A1 + K1 * P0) * (|z| * phi (z - b s)) +
      (K1 * A1) * (|z| ^ 2 * phi (z - b s))) volume := by
    have i0 : Integrable (fun z => phi (z - b s)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_phi_shift (x := b s) 0
    have i1 : Integrable (fun z => |z| * phi (z - b s)) volume := by
      simpa only [pow_one] using integrable_poly_phi_shift (x := b s) 1
    have i2 : Integrable (fun z => |z| ^ 2 * phi (z - b s)) volume :=
      integrable_poly_phi_shift (x := b s) 2
    exact ((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)
  refine continuousAt_of_dominated
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        have c1 : Measurable (den a) := (den_cont h).measurable
        have c2 : Measurable (den b) := (den_cont k).measurable
        have c3 : Measurable (solo b) := (solo_cont k).measurable
        have c4 : Measurable (solo a) := (solo_cont h).measurable
        have c5 : Measurable (varSolo a) := (varSolo_cont h).measurable
        have c6 : Measurable phi := continuous_phi.measurable
        exact (by dsimp only [F]; unfold hBFn dhBFn wAB wBB; fun_prop : Measurable (F v)).aestronglyMeasurable)
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        refine Filter.Eventually.of_forall fun z => ?_
        obtain ⟨qv, hεv, hvu⟩ := hqv v hv
        have hH := (abs_hBFn_le (c := c) h k p qv z).trans
          (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
        have hdH : |dhBFn M c a b v z| ≤ K0 + K1 * |z| := by
          have hinv : (1 + v)⁻¹ ≤ ε⁻¹ := inv_anti₀ hε hεv
          have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |v| ≤ B0 :=
            add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
          have h2 : (1 + v)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
              ε⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|) + 2 * |c| * |z| := by
            have h3 : 2 * |c| * |v| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
            have h4 : 2 * |c| * (|z| + 2 * |c| * |v| + |l| + |r|) ≤
                2 * |c| * (|z| + 2 * |c| * U + |l| + |r|) :=
              mul_le_mul_of_nonneg_left (by linarith) (by positivity)
            linarith
          have hmul := mul_le_mul h1 h2 (by positivity) (by positivity)
          have := abs_dhBFn_le (c := c) h k p qv z
          dsimp only [K0, K1]; linarith
        have hsol := solo_mem_Icc k z
        have hss : |solo b z| ≤ |L| + |R| := by
          rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs L, le_abs_self R,
            abs_nonneg L, abs_nonneg R]
        have hbr : |(hBFn M c a b v z + solo b z - b s) * (z - b s) - 1| ≤ P0 + A1 * |z| := by
          have h1 : |hBFn M c a b v z + solo b z - b s| ≤ A1 :=
            ((abs_sub _ _).trans (add_le_add_right (abs_add_le _ _) _)).trans
              (by dsimp only [A1]; linarith)
          calc _ ≤ |(hBFn M c a b v z + solo b z - b s) * (z - b s)| + 1 := by
                  simpa only [abs_one] using abs_sub _ (1 : ℝ)
            _ = |hBFn M c a b v z + solo b z - b s| * |z - b s| + 1 := by rw [abs_mul]
            _ ≤ A1 * (|z| + |b s|) + 1 :=
                  add_le_add_right (mul_le_mul h1 (abs_sub _ _) (abs_nonneg _) (by positivity)) 1
            _ = P0 + A1 * |z| := by dsimp only [P0]; ring
        rw [Real.norm_eq_abs]; simp only [abs_mul, abs_of_pos (phi_pos _)]
        have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
        have hmul := mul_le_mul_of_nonneg_right hprod (phi_pos (z - b s)).le
        linarith)
    hbound_int
    (Filter.Eventually.of_forall fun z => by
      have hd_pos : M * den a (z - 2 * c * u) + (1 + u) * den b z ≠ 0 :=
        (add_pos (mul_pos p (den_pos h _)) (mul_pos q (den_pos k _))).ne'
      have c1 : Continuous (den a) := den_cont h
      have c2 : Continuous (solo a) := solo_cont h
      have c3 : Continuous (varSolo a) := varSolo_cont h
      unfold hBFn dhBFn wAB wBB
      fun_prop (disch := first | exact hd_pos | exact q.ne'))

lemma continuousAt_avg_dGA (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) :
    ContinuousAt (fun v => avg (dGA M c a b v)) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  obtain ⟨C, hC⟩ := dGA_ae_bound (c := c) h k p q
  refine continuousAt_of_dominated
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        exact (measurable_dGA h k p (mem_ball_half_pos q hv).1).aestronglyMeasurable)
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        exact hC.mono fun s hs => by rw [Real.norm_eq_abs]; exact hs v hv)
    (integrable_const C)
    (Filter.Eventually.of_forall fun s => continuousAt_dGA_pt h k p q s)

lemma continuousAt_avg_dGB (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u : ℝ} (q : 0 < 1 + u) :
    ContinuousAt (fun v => avg (dGB M c a b v)) u := by
  let ε := (1 + u) / 2
  have hε : 0 < ε := by positivity
  obtain ⟨C, hC⟩ := dGB_ae_bound (c := c) h k p q
  refine continuousAt_of_dominated
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        exact (measurable_dGB h k p (mem_ball_half_pos q hv).1).aestronglyMeasurable)
    (by filter_upwards [Metric.ball_mem_nhds u hε] with v hv
        exact hC.mono fun s hs => by rw [Real.norm_eq_abs]; exact hs v hv)
    (integrable_const C)
    (Filter.Eventually.of_forall fun s => continuousAt_dGB_pt h k p q s)

/-- Exact weighted FTC representation for `debit M c a b t` (valid for ALL `t ≠ 0` with `0 < 1 + t`). -/
theorem debit_eq_weighted_integral (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {t : ℝ} (qt : 0 < 1 + t) (ht : t ≠ 0) :
    debit M c a b t * t ^ 2 =
      ∫ u in (0 : ℝ)..t,
        ((t - u) * (-drBFn M c a b u) +
          u * (2 * c * (M * avg (dGA M c a b u) - avg (GB M c a b u) -
            (1 + u) * avg (dGB M c a b u)))) := by
  have hq : ∀ u ∈ uIcc (0 : ℝ) t, 0 < 1 + u := fun u hu => by
    rw [mem_uIcc] at hu
    rcases hu with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith
  let rB (u : ℝ) := Rbar (shift b (-c * u)) (refit M c a b u)
  let N (u : ℝ) := D M c a b 0 - D M c a b u + u * rB 0 +
      2 * c * u * (M * avg (GA M c a b u) - (1 + u) * avg (GB M c a b u))
  let W (u : ℝ) := (t - u) * (rB 0 - rB u) + N u
  have hW0 : W 0 = 0 := by
    simp only [W, N, sub_self, mul_zero, zero_mul, add_zero]
  have hWt : W t = debit M c a b t * t ^ 2 := by
    have hr0 : rB 0 = Rbar b (fit M 1 a b) := by
      simp only [rB, mul_zero, no_shift, refit_zero]
    simp only [W, N, sub_self, zero_mul, zero_add, hr0]
    unfold debit
    rw [div_mul_cancel₀ _ (pow_ne_zero 2 ht)]
  have hW_deriv : ∀ u ∈ uIcc (0 : ℝ) t,
      HasDerivAt W ((t - u) * (-drBFn M c a b u) +
        u * (2 * c * (M * avg (dGA M c a b u) - avg (GB M c a b u) -
          (1 + u) * avg (dGB M c a b u)))) u := by
    intro u hu
    have qu := hq u hu
    have hdD : HasDerivAt (D M c a b)
        (rB u + 2 * c * (M * avg (GA M c a b u) - (1 + u) * avg (GB M c a b u))) u :=
      joint_deriv h k p c qu
    have hdR : HasDerivAt rB (drBFn M c a b u) u := hasDerivAt_Rbar_B h k p qu
    have hdA : HasDerivAt (fun v => avg (GA M c a b v)) (avg (dGA M c a b u)) u :=
      hasDerivAt_avg_GA h k p qu
    have hdB : HasDerivAt (fun v => avg (GB M c a b v)) (avg (dGB M c a b u)) u :=
      hasDerivAt_avg_GB h k p qu
    have hd1 : HasDerivAt (fun v => (t - v) * (rB 0 - rB v))
        ((-1) * (rB 0 - rB u) + (t - u) * (-drBFn M c a b u)) u := by
      have d1 := (hasDerivAt_id' u).const_sub t
      have d2 := hdR.const_sub (rB 0)
      exact (d1.mul d2).congr_deriv (by ring)
    have hd2 : HasDerivAt N
        (- (rB u + 2 * c * (M * avg (GA M c a b u) - (1 + u) * avg (GB M c a b u))) + rB 0 +
          2 * c * (M * avg (GA M c a b u) - (1 + u) * avg (GB M c a b u)) +
          2 * c * u * (M * avg (dGA M c a b u) - avg (GB M c a b u) -
            (1 + u) * avg (dGB M c a b u))) u := by
      have d_sub := hdD.const_sub (D M c a b 0)
      have d_lin := (hasDerivAt_id' u).mul_const (rB 0)
      have d_uB := ((hasDerivAt_id' u).const_add 1).mul hdB
      have d_inner := (hdA.const_mul M).sub d_uB
      have d_term := ((hasDerivAt_id' u).const_mul (2 * c)).mul d_inner
      exact ((d_sub.add d_lin).add d_term).congr_deriv (by simp only [Pi.sub_apply, Pi.mul_apply]; ring)
    exact (hd1.add hd2).congr_deriv (by ring)
  have hcont : ContinuousOn (fun u => (t - u) * (-drBFn M c a b u) +
      u * (2 * c * (M * avg (dGA M c a b u) - avg (GB M c a b u) -
        (1 + u) * avg (dGB M c a b u)))) (uIcc 0 t) := by
    intro u hu
    have qu := hq u hu
    have c1 := (continuousAt_drBFn (c := c) h k p qu).neg
    have c2 := continuousAt_avg_dGA (c := c) h k p qu
    have c3 := (hasDerivAt_avg_GB (c := c) h k p qu).continuousAt
    have c4 := continuousAt_avg_dGB (c := c) h k p qu
    exact (((continuousAt_const.sub continuousAt_id).mul c1).add
      (continuousAt_id.mul (continuousAt_const.mul
        (((continuousAt_const.mul c2).sub c3).sub
          ((continuousAt_const.add continuousAt_id).mul c4))))).continuousWithinAt
  have hint : IntervalIntegrable _ volume 0 t := hcont.intervalIntegrable
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hW_deriv hint, hWt, hW0, sub_zero]

/-- Exact 1D integral for `avg (HA M c a b α t)` when `t ≠ 0`. -/
theorem avg_HA_eq_integral (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {α t : ℝ} (qt : 0 < 1 + t) (ht : t ≠ 0) :
    avg (HA M c a b α t) = (1 / t) * ∫ u in (0 : ℝ)..t, M * avg (dGA M c a b u) := by
  have hq : ∀ u ∈ uIcc (0 : ℝ) t, 0 < 1 + u := fun u hu => by
    rw [mem_uIcc] at hu; rcases hu with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith
  have hsm_t : Small (GA M c a b t) :=
    small_G (h.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p qt)
  have hsm_0 : Small (GA M c a b 0) :=
    small_G (h.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p (by norm_num))
  have heq : HA M c a b α t = fun s => (M / t) * (GA M c a b t s - GA M c a b 0 s) := by
    ext s; unfold HA change; simp only [ht, if_false]; ring
  rw [heq, avg_scale, avg_sub hsm_t hsm_0]
  have hftc : avg (GA M c a b t) - avg (GA M c a b 0) =
      ∫ u in (0 : ℝ)..t, avg (dGA M c a b u) := by
    have hc : ContinuousOn (fun u => avg (dGA M c a b u)) (uIcc 0 t) :=
      fun u hu => (continuousAt_avg_dGA (c := c) h k p (hq u hu)).continuousWithinAt
    exact (intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun u hu => hasDerivAt_avg_GA h k p (hq u hu)) hc.intervalIntegrable).symm
  rw [hftc, intervalIntegral.integral_const_mul]; ring

/-- Exact 1D integral for `avg (HB M c a b β t)` when `t ≠ 0`. -/
theorem avg_HB_eq_integral (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {β t : ℝ} (qt : 0 < 1 + t) (ht : t ≠ 0) :
    avg (HB M c a b β t) = ((1 + t) / t) * ∫ u in (0 : ℝ)..t, avg (dGB M c a b u) := by
  have hq : ∀ u ∈ uIcc (0 : ℝ) t, 0 < 1 + u := fun u hu => by
    rw [mem_uIcc] at hu; rcases hu with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith
  have hsm_t : Small (GB M c a b t) :=
    small_G (k.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p qt)
  have hsm_0 : Small (GB M c a b 0) :=
    small_G (k.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p (by norm_num))
  have heq : HB M c a b β t = fun s => ((1 + t) / t) * (GB M c a b t s - GB M c a b 0 s) := by
    ext s; unfold HB change; simp only [ht, if_false]; ring
  rw [heq, avg_scale, avg_sub hsm_t hsm_0]
  have hftc : avg (GB M c a b t) - avg (GB M c a b 0) =
      ∫ u in (0 : ℝ)..t, avg (dGB M c a b u) := by
    have hc : ContinuousOn (fun u => avg (dGB M c a b u)) (uIcc 0 t) :=
      fun u hu => (continuousAt_avg_dGB (c := c) h k p (hq u hu)).continuousWithinAt
    exact (intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun u hu => hasDerivAt_avg_GB h k p (hq u hu)) hc.intervalIntegrable).symm
  rw [hftc]

/-- Elementary Cauchy-Schwarz on an interval `[a, b]` with `a < b`. -/
lemma sq_intervalIntegral_le {g : ℝ → ℝ} {a b : ℝ} (hab : a < b)
    (hc : ContinuousOn g (Icc a b)) :
    (∫ u in a..b, g u) ^ 2 ≤ (b - a) * ∫ u in a..b, g u ^ 2 := by
  have h1 : IntervalIntegrable g volume a b := hc.intervalIntegrable_of_Icc hab.le
  have h2 : IntervalIntegrable (fun u => g u ^ 2) volume a b :=
    (hc.pow 2).intervalIntegrable_of_Icc hab.le
  let c0 := (∫ u in a..b, g u) / (b - a)
  have hnn : 0 ≤ ∫ u in a..b, (g u - c0) ^ 2 :=
    intervalIntegral.integral_nonneg hab.le fun u _ => sq_nonneg _
  have hexp : (fun u => (g u - c0) ^ 2) = fun u => g u ^ 2 - (2 * c0) * g u + c0 ^ 2 := by
    ext u; ring
  rw [hexp,
    intervalIntegral.integral_add (h2.sub (h1.const_mul _)) intervalIntegrable_const,
    intervalIntegral.integral_sub h2 (h1.const_mul _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const, smul_eq_mul] at hnn
  have hba : 0 < b - a := sub_pos.mpr hab
  have hmul : 0 ≤ (b - a) * ((∫ u in a..b, g u ^ 2) - 2 * c0 * (∫ u in a..b, g u) + (b - a) * c0 ^ 2) :=
    mul_nonneg hba.le hnn
  have hc0 : (b - a) * c0 = ∫ u in a..b, g u := mul_div_cancel₀ _ hba.ne'
  nlinarith [sq_nonneg ((b - a) * c0 - ∫ u in a..b, g u)]

lemma variance_eq_avg_sq_sub (f : ℝ → ℝ) (hf : Small f) :
    Cal.variance f = avg (fun s => (f s - avg f) ^ 2) := by
  have hexp : (fun s => (f s - avg f) ^ 2) =
      fun s => f s ^ 2 - (2 * avg f) * f s + avg f ^ 2 := by ext s; ring
  rw [hexp, avg_add ((hf.pow 2).sub ((small_const _).mul hf)) (small_const _),
    avg_sub (hf.pow 2) ((small_const _).mul hf), avg_scale, avg_const]
  unfold Cal.variance; ring

/-- Uniform bound on `|dGA M c a b u s|` over a compact `u`-interval `Icc u0 u1`. -/
lemma dGA_compact_bound (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u0 u1 : ℝ} (hq0 : 0 < 1 + u0) :
    ∃ C : ℝ, ∀ᵐ s ∂Shape.uniform, ∀ u ∈ Icc u0 u1, |dGA M c a b u s| ≤ C := by
  let U := max |u0| |u1|
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (R - L) ^ 2) + B0 * ((1 + u0)⁻¹ + 2 * |c| * (2 * |c| * U + |L| + |R|))
  let K1 := B0 * (2 * |c|)
  let Ca := |l| + |r|
  let A1 := B0 + Ca + Ca
  let P0 := A1 * Ca + 1
  let W (z : ℝ) := ((K0 * P0) + (K0 * A1 + K1 * P0) * |z| + (K1 * A1) * |z| ^ 2) *
      (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))
  have hW_int : Integrable W volume := by
    have i0 : Integrable (fun z => phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_exp_gauss Ca 0
    have i1 : Integrable (fun z => |z| * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) volume := by
      simpa only [pow_one] using integrable_poly_exp_gauss Ca 1
    have i2 : Integrable (fun z => |z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) volume :=
      integrable_poly_exp_gauss Ca 2
    have heq : W = fun z => (K0 * P0) * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|)) +
        (K0 * A1 + K1 * P0) * (|z| * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) +
        (K1 * A1) * (|z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|))) := by
      ext z; dsimp only [W]; ring
    rw [heq]; exact ((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)
  refine ⟨∫ z, W z, ?_⟩
  filter_upwards [h.profile.range] with s hs u hu_mem
  have qu : 0 < 1 + u := by linarith [hu_mem.1]
  have hvu : |u| ≤ U := by
    rw [abs_le]
    constructor
    · linarith [neg_le_abs u0, le_max_left |u0| |u1|, hu_mem.1]
    · linarith [le_abs_self u1, le_max_right |u0| |u1|, hu_mem.2]
  have has : |a s| ≤ Ca := by
    rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs l, le_abs_self r,
      abs_nonneg l, abs_nonneg r]
  unfold dGA
  calc |∫ z, dhAFn M c a b u z * ((hAFn M c a b u z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)|
      ≤ ∫ z, |dhAFn M c a b u z * ((hAFn M c a b u z + solo a z - a s) * (z - a s) - 1) * phi (z - a s)| :=
        abs_integral_le_integral_abs
    _ ≤ ∫ z, W z := by
        refine integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ => abs_nonneg _) hW_int
          (Filter.Eventually.of_forall fun z => ?_)
        have hH := (abs_hAFn_le (c := c) h k p qu z).trans
          (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
        have hdH : |dhAFn M c a b u z| ≤ K0 + K1 * |z| := by
          have hinv : (1 + u)⁻¹ ≤ (1 + u0)⁻¹ := inv_anti₀ hq0 (by linarith [hu_mem.1])
          have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |u| ≤ B0 :=
            add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
          have h2 : (1 + u)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |u| + |L| + |R|) ≤
              (1 + u0)⁻¹ + 2 * |c| * (2 * |c| * U + |L| + |R|) + 2 * |c| * |z| := by
            have h3 : 2 * |c| * |u| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
            have h4 : 2 * |c| * (|z| + 2 * |c| * |u| + |L| + |R|) ≤
                2 * |c| * (|z| + 2 * |c| * U + |L| + |R|) :=
              mul_le_mul_of_nonneg_left (by linarith) (by positivity)
            linarith
          have hmul := mul_le_mul h1 h2 (by positivity) (by positivity)
          have := abs_dhAFn_le (c := c) h k p qu z
          dsimp only [K0, K1]; linarith
        have hsol := solo_mem_Icc h z
        have hss : |solo a z| ≤ Ca := by
          rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs l, le_abs_self r,
            abs_nonneg l, abs_nonneg r]
        have hbr : |(hAFn M c a b u z + solo a z - a s) * (z - a s) - 1| ≤ P0 + A1 * |z| := by
          have h1 : |hAFn M c a b u z + solo a z - a s| ≤ A1 :=
            ((abs_sub _ _).trans (add_le_add (abs_add_le _ _) has)).trans
              (by dsimp only [A1]; linarith)
          have h2 : |z - a s| ≤ |z| + Ca := (abs_sub _ _).trans (add_le_add_left has _)
          calc _ ≤ |(hAFn M c a b u z + solo a z - a s) * (z - a s)| + 1 := by
                  simpa only [abs_one] using abs_sub _ (1 : ℝ)
            _ = |hAFn M c a b u z + solo a z - a s| * |z - a s| + 1 := by rw [abs_mul]
            _ ≤ A1 * (|z| + Ca) + 1 :=
                  add_le_add_right (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) 1
            _ = P0 + A1 * |z| := by dsimp only [P0]; ring
        simp only [abs_mul, abs_of_pos (phi_pos _)]
        have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
        calc _ ≤ ((K0 + K1 * |z|) * (P0 + A1 * |z|)) * (phi 0 * exp (-(z ^ 2 / 2) + Ca * |z|)) :=
              mul_le_mul hprod (phi_sub_le_exp has z) (phi_pos _).le (by positivity)
          _ = W z := by dsimp only [W]; ring

/-- Uniform bound on `|dGB M c a b u s|` over a compact `u`-interval `Icc u0 u1`. -/
lemma dGB_compact_bound (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {u0 u1 : ℝ} (hq0 : 0 < 1 + u0) :
    ∃ C : ℝ, ∀ᵐ s ∂Shape.uniform, ∀ u ∈ Icc u0 u1, |dGB M c a b u s| ≤ C := by
  let U := max |u0| |u1|
  let B0 := |l| + |r| + |L| + |R| + 2 * |c| * U
  let K0 := 2 * |c| * (1 + (r - l) ^ 2) + B0 * ((1 + u0)⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|))
  let K1 := B0 * (2 * |c|)
  let Cb := |L| + |R|
  let A1 := B0 + Cb + Cb
  let P0 := A1 * Cb + 1
  let W (z : ℝ) := ((K0 * P0) + (K0 * A1 + K1 * P0) * |z| + (K1 * A1) * |z| ^ 2) *
      (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))
  have hW_int : Integrable W volume := by
    have i0 : Integrable (fun z => phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) volume := by
      simpa only [pow_zero, one_mul] using integrable_poly_exp_gauss Cb 0
    have i1 : Integrable (fun z => |z| * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) volume := by
      simpa only [pow_one] using integrable_poly_exp_gauss Cb 1
    have i2 : Integrable (fun z => |z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) volume :=
      integrable_poly_exp_gauss Cb 2
    have heq : W = fun z => (K0 * P0) * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) +
        (K0 * A1 + K1 * P0) * (|z| * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) +
        (K1 * A1) * (|z| ^ 2 * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|))) := by
      ext z; dsimp only [W]; ring
    rw [heq]; exact ((i0.const_mul _).add (i1.const_mul _)).add (i2.const_mul _)
  refine ⟨∫ z, W z, ?_⟩
  filter_upwards [k.profile.range] with s hs u hu_mem
  have qu : 0 < 1 + u := by linarith [hu_mem.1]
  have hvu : |u| ≤ U := by
    rw [abs_le]
    constructor
    · linarith [neg_le_abs u0, le_max_left |u0| |u1|, hu_mem.1]
    · linarith [le_abs_self u1, le_max_right |u0| |u1|, hu_mem.2]
  have hbs : |b s| ≤ Cb := by
    rw [abs_le]; constructor <;> linarith [hs.1, hs.2, neg_le_abs L, le_abs_self R,
      abs_nonneg L, abs_nonneg R]
  unfold dGB
  calc |∫ z, dhBFn M c a b u z * ((hBFn M c a b u z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)|
      ≤ ∫ z, |dhBFn M c a b u z * ((hBFn M c a b u z + solo b z - b s) * (z - b s) - 1) * phi (z - b s)| :=
        abs_integral_le_integral_abs
    _ ≤ ∫ z, W z := by
        refine integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ => abs_nonneg _) hW_int
          (Filter.Eventually.of_forall fun z => ?_)
        have hH := (abs_hBFn_le (c := c) h k p qu z).trans
          (add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _)
        have hdH : |dhBFn M c a b u z| ≤ K0 + K1 * |z| := by
          have hinv : (1 + u)⁻¹ ≤ (1 + u0)⁻¹ := inv_anti₀ hq0 (by linarith [hu_mem.1])
          have h1 : |l| + |r| + |L| + |R| + 2 * |c| * |u| ≤ B0 :=
            add_le_add_left (mul_le_mul_of_nonneg_left hvu (by positivity)) _
          have h2 : (1 + u)⁻¹ + 2 * |c| * (|z| + 2 * |c| * |u| + |l| + |r|) ≤
              (1 + u0)⁻¹ + 2 * |c| * (2 * |c| * U + |l| + |r|) + 2 * |c| * |z| := by
            have h3 : 2 * |c| * |u| ≤ 2 * |c| * U := mul_le_mul_of_nonneg_left hvu (by positivity)
            have h4 : 2 * |c| * (|z| + 2 * |c| * |u| + |l| + |r|) ≤
                2 * |c| * (|z| + 2 * |c| * U + |l| + |r|) :=
              mul_le_mul_of_nonneg_left (by linarith) (by positivity)
            linarith
          have hmul := mul_le_mul h1 h2 (by positivity) (by positivity)
          have := abs_dhBFn_le (c := c) h k p qu z
          dsimp only [K0, K1]; linarith
        have hsol := solo_mem_Icc k z
        have hss : |solo b z| ≤ Cb := by
          rw [abs_le]; constructor <;> linarith [hsol.1, hsol.2, neg_le_abs L, le_abs_self R,
            abs_nonneg L, abs_nonneg R]
        have hbr : |(hBFn M c a b u z + solo b z - b s) * (z - b s) - 1| ≤ P0 + A1 * |z| := by
          have h1 : |hBFn M c a b u z + solo b z - b s| ≤ A1 :=
            ((abs_sub _ _).trans (add_le_add (abs_add_le _ _) hbs)).trans
              (by dsimp only [A1]; linarith)
          have h2 : |z - b s| ≤ |z| + Cb := (abs_sub _ _).trans (add_le_add_left hbs _)
          calc _ ≤ |(hBFn M c a b u z + solo b z - b s) * (z - b s)| + 1 := by
                  simpa only [abs_one] using abs_sub _ (1 : ℝ)
            _ = |hBFn M c a b u z + solo b z - b s| * |z - b s| + 1 := by rw [abs_mul]
            _ ≤ A1 * (|z| + Cb) + 1 :=
                  add_le_add_right (mul_le_mul h1 h2 (abs_nonneg _) (by positivity)) 1
            _ = P0 + A1 * |z| := by dsimp only [P0]; ring
        simp only [abs_mul, abs_of_pos (phi_pos _)]
        have hprod := mul_le_mul hdH hbr (abs_nonneg _) (by positivity)
        calc _ ≤ ((K0 + K1 * |z|) * (P0 + A1 * |z|)) * (phi 0 * exp (-(z ^ 2 / 2) + Cb * |z|)) :=
              mul_le_mul hprod (phi_sub_le_exp hbs z) (phi_pos _).le (by positivity)
          _ = W z := by dsimp only [W]; ring

/-- Cauchy-Schwarz + Fubini variance bound for `HA` (valid for ALL `t ≠ 0` with `0 < 1 + t`). -/
theorem variance_HA_le_integral (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {α t : ℝ} (qt : 0 < 1 + t) (ht : t ≠ 0) :
    Cal.variance (HA M c a b α t) ≤
      (1 / |t|) * ∫ u in (min 0 t)..(max 0 t), Cal.variance (fun s => M * dGA M c a b u s) := by
  have hlo_lt : min 0 t < max 0 t := by
    rcases lt_or_gt_of_ne ht with h1 | h1
    · rw [min_eq_right h1.le, max_eq_left h1.le]; exact h1
    · rw [min_eq_left h1.le, max_eq_right h1.le]; exact h1
  have hlen : max 0 t - min 0 t = |t| := by
    rcases lt_or_gt_of_ne ht with h1 | h1
    · rw [min_eq_right h1.le, max_eq_left h1.le, abs_of_neg h1]; ring
    · rw [min_eq_left h1.le, max_eq_right h1.le, abs_of_pos h1]; ring
  have hq : ∀ u ∈ Icc (min 0 t) (max 0 t), 0 < 1 + u := fun u hu => by
    rcases lt_or_gt_of_ne ht with h1 | h1
    · rw [min_eq_right h1.le, max_eq_left h1.le] at hu; linarith [hu.1]
    · rw [min_eq_left h1.le, max_eq_right h1.le] at hu; linarith [hu.1]
  have hsm_HA : Small (HA M c a b α t) :=
    small_change (small_G (h.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p qt))
      (small_G (h.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p (by norm_num))) t M α
  rw [variance_eq_avg_sq_sub _ hsm_HA]
  let g (u s : ℝ) := M * dGA M c a b u s - M * avg (dGA M c a b u)
  have hdiff : ∀ s, HA M c a b α t s - avg (HA M c a b α t) =
      (1 / t) * ∫ u in (0 : ℝ)..t, g u s := by
    intro s
    have h1 : HA M c a b α t s = (1 / t) * ∫ u in (0 : ℝ)..t, M * dGA M c a b u s := by
      unfold HA change; simp only [ht, if_false]
      have hftc : GA M c a b t s - GA M c a b 0 s = ∫ u in (0 : ℝ)..t, dGA M c a b u s := by
        have hc : ContinuousOn (fun u => dGA M c a b u s) (uIcc 0 t) := fun u hu =>
          (continuousAt_dGA_pt (c := c) h k p (hq u hu) s).continuousWithinAt
        exact (intervalIntegral.integral_eq_sub_of_hasDerivAt
          (fun u hu => hasDerivAt_GA h k p (hq u hu) s) hc.intervalIntegrable).symm
      rw [hftc, intervalIntegral.integral_const_mul]; ring
    rw [h1, avg_HA_eq_integral h k p qt ht, ← mul_sub]
    congr 1
    have hi1 : IntervalIntegrable (fun u => M * dGA M c a b u s) volume 0 t :=
      (continuousOn_const.mul (show ContinuousOn (fun u => dGA M c a b u s) (uIcc 0 t) from fun u hu =>
        (continuousAt_dGA_pt (c := c) h k p (hq u hu) s).continuousWithinAt)).intervalIntegrable
    have hi2 : IntervalIntegrable (fun u => M * avg (dGA M c a b u)) volume 0 t :=
      (continuousOn_const.mul (show ContinuousOn (fun u => avg (dGA M c a b u)) (uIcc 0 t) from fun u hu =>
        (continuousAt_avg_dGA (c := c) h k p (hq u hu)).continuousWithinAt)).intervalIntegrable
    rw [← intervalIntegral.integral_sub hi1 hi2]
  have hpt_le : ∀ s, (HA M c a b α t s - avg (HA M c a b α t)) ^ 2 ≤
      (1 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2 := by
    intro s
    rw [hdiff s, mul_pow]
    have hsq_eq : (∫ u in (0 : ℝ)..t, g u s) ^ 2 = (∫ u in (min 0 t)..(max 0 t), g u s) ^ 2 := by
      rcases lt_or_gt_of_ne ht with h1 | h1
      · rw [min_eq_right h1.le, max_eq_left h1.le, intervalIntegral.integral_symm, neg_sq]
      · rw [min_eq_left h1.le, max_eq_right h1.le]
    rw [hsq_eq]
    have hc : ContinuousOn (fun u => g u s) (Icc (min 0 t) (max 0 t)) := fun u hu => by
      have c1 : ContinuousAt (fun v => M * dGA M c a b v s) u :=
        (continuousAt_dGA_pt (c := c) h k p (hq u hu) s).const_mul M
      have c2 : ContinuousAt (fun v => M * avg (dGA M c a b v)) u :=
        (continuousAt_avg_dGA (c := c) h k p (hq u hu)).const_mul M
      exact (c1.sub c2).continuousWithinAt
    have hcs := sq_intervalIntegral_le hlo_lt hc
    rw [hlen] at hcs
    have htsq : (1 / t) ^ 2 * |t| = 1 / |t| := by
      have habs : |t| ≠ 0 := abs_ne_zero.mpr ht
      have ht2 : t ^ 2 = |t| ^ 2 := (sq_abs t).symm
      rw [one_div, one_div, inv_pow, ht2]; field_simp [habs]
    calc (1 / t) ^ 2 * (∫ u in (min 0 t)..(max 0 t), g u s) ^ 2
        ≤ (1 / t) ^ 2 * (|t| * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2) :=
          mul_le_mul_of_nonneg_left hcs (sq_nonneg _)
      _ = (1 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2 := by rw [← mul_assoc, htsq]
  -- Fubini on `Shape.uniform.prod (volume.restrict (Ioc (min 0 t) (max 0 t)))`
  let μI := volume.restrict (Ioc (min 0 t) (max 0 t))
  haveI : IsFiniteMeasure μI := ⟨by rw [Measure.restrict_apply_univ, Real.volume_Ioc]; exact ENNReal.ofReal_lt_top⟩
  obtain ⟨C, hC⟩ := dGA_compact_bound (c := c) h k p (u1 := max 0 t) (hq (min 0 t) ⟨le_rfl, hlo_lt.le⟩)
  have havg_C : ∀ u ∈ Icc (min 0 t) (max 0 t), |avg (dGA M c a b u)| ≤ C := fun u hu => by
    calc |avg (dGA M c a b u)| ≤ avg (fun s => |dGA M c a b u s|) := abs_integral_le_integral_abs
      _ ≤ avg (fun _ => C) :=
          integral_mono_ae ((small_dGA h k p (hq u hu)).int.abs) (integrable_const C)
            (hC.mono fun s hs => hs u hu)
      _ = C := avg_const C
  have hg_meas : Measurable (fun pr : ℝ × ℝ => g pr.2 pr.1 ^ 2) := by
    have m1 : Measurable (fun pr : ℝ × ℝ => dGA M c a b pr.2 pr.1) := by
      have c1 : Measurable (den b) := (den_cont k).measurable
      have c2 : Measurable (den a) := (den_cont h).measurable
      have c3 : Measurable (solo a) := (solo_cont h).measurable
      have c4 : Measurable (solo b) := (solo_cont k).measurable
      have c5 : Measurable (varSolo b) := (varSolo_cont k).measurable
      have c6 : Measurable phi := continuous_phi.measurable
      have ma : Measurable a := h.meas
      unfold dGA
      have hm : Measurable (fun pr : (ℝ × ℝ) × ℝ =>
          dhAFn M c a b pr.1.2 pr.2 * ((hAFn M c a b pr.1.2 pr.2 + solo a pr.2 - a pr.1.1) *
            (pr.2 - a pr.1.1) - 1) * phi (pr.2 - a pr.1.1)) := by
        unfold dhAFn hAFn wAA wBA; fun_prop
      exact hm.stronglyMeasurable.integral_prod_right.measurable
    have m2 : Measurable (fun u : ℝ => avg (dGA M c a b u)) :=
      (m1.comp measurable_swap).stronglyMeasurable.integral_prod_right.measurable
    have m2' : Measurable (fun pr : ℝ × ℝ => avg (dGA M c a b pr.2)) := m2.comp measurable_snd
    dsimp only [g]; fun_prop
  have hF_int : Integrable (fun pr : ℝ × ℝ => g pr.2 pr.1 ^ 2) (Shape.uniform.prod μI) := by
    refine (integrable_const ((2 * M * C) ^ 2)).mono' hg_meas.aestronglyMeasurable ?_
    have hae1 : ∀ᵐ pr : ℝ × ℝ ∂(Shape.uniform.prod μI),
        ∀ u ∈ Icc (min 0 t) (max 0 t), |dGA M c a b u pr.1| ≤ C :=
      Measure.quasiMeasurePreserving_fst.ae hC
    have hae2 : ∀ᵐ pr : ℝ × ℝ ∂(Shape.uniform.prod μI), pr.2 ∈ Ioc (min 0 t) (max 0 t) :=
      Measure.quasiMeasurePreserving_snd.ae (ae_restrict_mem measurableSet_Ioc)
    filter_upwards [hae1, hae2] with ⟨s, u⟩ hs hu
    have hu' : u ∈ Icc (min 0 t) (max 0 t) := Ioc_subset_Icc_self hu
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    have hgu : |g u s| ≤ 2 * M * C := by
      unfold g
      calc |M * dGA M c a b u s - M * avg (dGA M c a b u)|
          ≤ |M * dGA M c a b u s| + |M * avg (dGA M c a b u)| := abs_sub _ _
        _ = M * |dGA M c a b u s| + M * |avg (dGA M c a b u)| := by
            rw [abs_mul, abs_mul, abs_of_pos p]
        _ ≤ M * C + M * C := add_le_add (mul_le_mul_of_nonneg_left (hs u hu') p.le)
            (mul_le_mul_of_nonneg_left (havg_C u hu') p.le)
        _ = 2 * M * C := by ring
    simpa only [sq_abs] using sq_le_sq.mpr (hgu.trans (le_abs_self _))
  have hswap := integral_integral_swap (f := fun s u => g u s ^ 2) hF_int
  have hstep1 : avg (fun s => (HA M c a b α t s - avg (HA M c a b α t)) ^ 2) ≤
      avg (fun s => (1 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2) := by
    refine integral_mono_ae ((hsm_HA.sub (small_const _)).pow 2).int ?_
      (Filter.Eventually.of_forall hpt_le)
    have hint2 : Integrable (fun s => ∫ u, g u s ^ 2 ∂μI) Shape.uniform :=
      hF_int.integral_prod_left
    have heq : (fun s => (1 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2) =
        fun s => (1 / |t|) * ∫ u, g u s ^ 2 ∂μI := by
      ext s; rw [intervalIntegral.integral_of_le hlo_lt.le]
    rw [heq]; exact hint2.const_mul _
  calc avg (fun s => (HA M c a b α t s - avg (HA M c a b α t)) ^ 2)
      ≤ avg (fun s => (1 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2) := hstep1
    _ = (1 / |t|) * ∫ s, (∫ u, g u s ^ 2 ∂μI) ∂Shape.uniform := by
        rw [avg_scale]; congr 1; apply avg_congr; intro s
        rw [intervalIntegral.integral_of_le hlo_lt.le]
    _ = (1 / |t|) * ∫ u, (∫ s, g u s ^ 2 ∂Shape.uniform) ∂μI := by rw [hswap]
    _ = (1 / |t|) * ∫ u in (min 0 t)..(max 0 t), Cal.variance (fun s => M * dGA M c a b u s) := by
        rw [intervalIntegral.integral_of_le hlo_lt.le]
        congr 1
        refine setIntegral_congr_fun measurableSet_Ioc fun u hu => ?_
        have qu := hq u (Ioc_subset_Icc_self hu)
        have hsm_u : Small (fun s => M * dGA M c a b u s) := (small_const M).mul (small_dGA h k p qu)
        rw [variance_eq_avg_sq_sub _ hsm_u, avg_scale]
        rfl

/-- Cauchy-Schwarz + Fubini variance bound for `HB` (valid for ALL `t ≠ 0` with `0 < 1 + t`). -/
theorem variance_HB_le_integral (h : Arc a l r) (k : Arc b L R) (p : 0 < M)
    {β t : ℝ} (qt : 0 < 1 + t) (ht : t ≠ 0) :
    Cal.variance (HB M c a b β t) ≤
      ((1 + t) ^ 2 / |t|) * ∫ u in (min 0 t)..(max 0 t), Cal.variance (dGB M c a b u) := by
  have hlo_lt : min 0 t < max 0 t := by
    rcases lt_or_gt_of_ne ht with h1 | h1
    · rw [min_eq_right h1.le, max_eq_left h1.le]; exact h1
    · rw [min_eq_left h1.le, max_eq_right h1.le]; exact h1
  have hlen : max 0 t - min 0 t = |t| := by
    rcases lt_or_gt_of_ne ht with h1 | h1
    · rw [min_eq_right h1.le, max_eq_left h1.le, abs_of_neg h1]; ring
    · rw [min_eq_left h1.le, max_eq_right h1.le, abs_of_pos h1]; ring
  have hq : ∀ u ∈ Icc (min 0 t) (max 0 t), 0 < 1 + u := fun u hu => by
    rcases lt_or_gt_of_ne ht with h1 | h1
    · rw [min_eq_right h1.le, max_eq_left h1.le] at hu; linarith [hu.1]
    · rw [min_eq_left h1.le, max_eq_right h1.le] at hu; linarith [hu.1]
  have hsm_HB : Small (HB M c a b β t) :=
    small_change (small_G (k.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p qt))
      (small_G (k.shifted _).small ((h.shifted _).fit_mod (k.shifted _) p (by norm_num))) t (1 + t) β
  rw [variance_eq_avg_sq_sub _ hsm_HB]
  let g (u s : ℝ) := dGB M c a b u s - avg (dGB M c a b u)
  have hdiff : ∀ s, HB M c a b β t s - avg (HB M c a b β t) =
      ((1 + t) / t) * ∫ u in (0 : ℝ)..t, g u s := by
    intro s
    have h1 : HB M c a b β t s = ((1 + t) / t) * ∫ u in (0 : ℝ)..t, dGB M c a b u s := by
      unfold HB change; simp only [ht, if_false]
      have hftc : GB M c a b t s - GB M c a b 0 s = ∫ u in (0 : ℝ)..t, dGB M c a b u s := by
        have hc : ContinuousOn (fun u => dGB M c a b u s) (uIcc 0 t) := fun u hu =>
          (continuousAt_dGB_pt (c := c) h k p (hq u hu) s).continuousWithinAt
        exact (intervalIntegral.integral_eq_sub_of_hasDerivAt
          (fun u hu => hasDerivAt_GB h k p (hq u hu) s) hc.intervalIntegrable).symm
      rw [hftc]; ring
    rw [h1, avg_HB_eq_integral h k p qt ht, ← mul_sub]
    congr 1
    have hi1 : IntervalIntegrable (fun u => dGB M c a b u s) volume 0 t :=
      (show ContinuousOn (fun u => dGB M c a b u s) (uIcc 0 t) from fun u hu =>
        (continuousAt_dGB_pt (c := c) h k p (hq u hu) s).continuousWithinAt).intervalIntegrable
    have hi2 : IntervalIntegrable (fun u => avg (dGB M c a b u)) volume 0 t :=
      (show ContinuousOn (fun u => avg (dGB M c a b u)) (uIcc 0 t) from fun u hu =>
        (continuousAt_avg_dGB (c := c) h k p (hq u hu)).continuousWithinAt).intervalIntegrable
    rw [← intervalIntegral.integral_sub hi1 hi2]
  have hpt_le : ∀ s, (HB M c a b β t s - avg (HB M c a b β t)) ^ 2 ≤
      ((1 + t) ^ 2 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2 := by
    intro s
    rw [hdiff s, mul_pow]
    have hsq_eq : (∫ u in (0 : ℝ)..t, g u s) ^ 2 = (∫ u in (min 0 t)..(max 0 t), g u s) ^ 2 := by
      rcases lt_or_gt_of_ne ht with h1 | h1
      · rw [min_eq_right h1.le, max_eq_left h1.le, intervalIntegral.integral_symm, neg_sq]
      · rw [min_eq_left h1.le, max_eq_right h1.le]
    rw [hsq_eq]
    have hc : ContinuousOn (fun u => g u s) (Icc (min 0 t) (max 0 t)) := fun u hu =>
      ((continuousAt_dGB_pt (c := c) h k p (hq u hu) s).sub
        (continuousAt_avg_dGB (c := c) h k p (hq u hu))).continuousWithinAt
    have hcs := sq_intervalIntegral_le hlo_lt hc
    rw [hlen] at hcs
    have htsq : ((1 + t) / t) ^ 2 * |t| = (1 + t) ^ 2 / |t| := by
      have habs : |t| ≠ 0 := abs_ne_zero.mpr ht
      have ht2 : t ^ 2 = |t| ^ 2 := (sq_abs t).symm
      rw [div_pow, ht2]; field_simp [habs]
    calc ((1 + t) / t) ^ 2 * (∫ u in (min 0 t)..(max 0 t), g u s) ^ 2
        ≤ ((1 + t) / t) ^ 2 * (|t| * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2) :=
          mul_le_mul_of_nonneg_left hcs (sq_nonneg _)
      _ = ((1 + t) ^ 2 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2 := by rw [← mul_assoc, htsq]
  let μI := volume.restrict (Ioc (min 0 t) (max 0 t))
  haveI : IsFiniteMeasure μI := ⟨by rw [Measure.restrict_apply_univ, Real.volume_Ioc]; exact ENNReal.ofReal_lt_top⟩
  obtain ⟨C, hC⟩ := dGB_compact_bound (c := c) h k p (u1 := max 0 t) (hq (min 0 t) ⟨le_rfl, hlo_lt.le⟩)
  have havg_C : ∀ u ∈ Icc (min 0 t) (max 0 t), |avg (dGB M c a b u)| ≤ C := fun u hu => by
    calc |avg (dGB M c a b u)| ≤ avg (fun s => |dGB M c a b u s|) := abs_integral_le_integral_abs
      _ ≤ avg (fun _ => C) :=
          integral_mono_ae ((small_dGB h k p (hq u hu)).int.abs) (integrable_const C)
            (hC.mono fun s hs => hs u hu)
      _ = C := avg_const C
  have hg_meas : Measurable (fun pr : ℝ × ℝ => g pr.2 pr.1 ^ 2) := by
    have m1 : Measurable (fun pr : ℝ × ℝ => dGB M c a b pr.2 pr.1) := by
      have c1 : Measurable (den a) := (den_cont h).measurable
      have c2 : Measurable (den b) := (den_cont k).measurable
      have c3 : Measurable (solo b) := (solo_cont k).measurable
      have c4 : Measurable (solo a) := (solo_cont h).measurable
      have c5 : Measurable (varSolo a) := (varSolo_cont h).measurable
      have c6 : Measurable phi := continuous_phi.measurable
      have mb : Measurable b := k.meas
      unfold dGB
      have hm : Measurable (fun pr : (ℝ × ℝ) × ℝ =>
          dhBFn M c a b pr.1.2 pr.2 * ((hBFn M c a b pr.1.2 pr.2 + solo b pr.2 - b pr.1.1) *
            (pr.2 - b pr.1.1) - 1) * phi (pr.2 - b pr.1.1)) := by
        unfold dhBFn hBFn wAB wBB; fun_prop
      exact hm.stronglyMeasurable.integral_prod_right.measurable
    have m2 : Measurable (fun u : ℝ => avg (dGB M c a b u)) :=
      (m1.comp measurable_swap).stronglyMeasurable.integral_prod_right.measurable
    have m2' : Measurable (fun pr : ℝ × ℝ => avg (dGB M c a b pr.2)) := m2.comp measurable_snd
    dsimp only [g]; fun_prop
  have hF_int : Integrable (fun pr : ℝ × ℝ => g pr.2 pr.1 ^ 2) (Shape.uniform.prod μI) := by
    refine (integrable_const ((2 * C) ^ 2)).mono' hg_meas.aestronglyMeasurable ?_
    have hae1 : ∀ᵐ pr : ℝ × ℝ ∂(Shape.uniform.prod μI),
        ∀ u ∈ Icc (min 0 t) (max 0 t), |dGB M c a b u pr.1| ≤ C :=
      Measure.quasiMeasurePreserving_fst.ae hC
    have hae2 : ∀ᵐ pr : ℝ × ℝ ∂(Shape.uniform.prod μI), pr.2 ∈ Ioc (min 0 t) (max 0 t) :=
      Measure.quasiMeasurePreserving_snd.ae (ae_restrict_mem measurableSet_Ioc)
    filter_upwards [hae1, hae2] with ⟨s, u⟩ hs hu
    have hu' : u ∈ Icc (min 0 t) (max 0 t) := Ioc_subset_Icc_self hu
    rw [Real.norm_eq_abs, abs_of_nonneg (sq_nonneg _)]
    have hgu : |g u s| ≤ 2 * C := by
      unfold g
      calc |dGB M c a b u s - avg (dGB M c a b u)|
          ≤ |dGB M c a b u s| + |avg (dGB M c a b u)| := abs_sub _ _
        _ ≤ C + C := add_le_add (hs u hu') (havg_C u hu')
        _ = 2 * C := by ring
    simpa only [sq_abs] using sq_le_sq.mpr (hgu.trans (le_abs_self _))
  have hswap := integral_integral_swap (f := fun s u => g u s ^ 2) hF_int
  have hstep1 : avg (fun s => (HB M c a b β t s - avg (HB M c a b β t)) ^ 2) ≤
      avg (fun s => ((1 + t) ^ 2 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2) := by
    refine integral_mono_ae ((hsm_HB.sub (small_const _)).pow 2).int ?_
      (Filter.Eventually.of_forall hpt_le)
    have hint2 : Integrable (fun s => ∫ u, g u s ^ 2 ∂μI) Shape.uniform :=
      hF_int.integral_prod_left
    have heq : (fun s => ((1 + t) ^ 2 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2) =
        fun s => ((1 + t) ^ 2 / |t|) * ∫ u, g u s ^ 2 ∂μI := by
      ext s; rw [intervalIntegral.integral_of_le hlo_lt.le]
    rw [heq]; exact hint2.const_mul _
  calc avg (fun s => (HB M c a b β t s - avg (HB M c a b β t)) ^ 2)
      ≤ avg (fun s => ((1 + t) ^ 2 / |t|) * ∫ u in (min 0 t)..(max 0 t), g u s ^ 2) := hstep1
    _ = ((1 + t) ^ 2 / |t|) * ∫ s, (∫ u, g u s ^ 2 ∂μI) ∂Shape.uniform := by
        rw [avg_scale]; congr 1; apply avg_congr; intro s
        rw [intervalIntegral.integral_of_le hlo_lt.le]
    _ = ((1 + t) ^ 2 / |t|) * ∫ u, (∫ s, g u s ^ 2 ∂Shape.uniform) ∂μI := by rw [hswap]
    _ = ((1 + t) ^ 2 / |t|) * ∫ u in (min 0 t)..(max 0 t), Cal.variance (dGB M c a b u) := by
        rw [intervalIntegral.integral_of_le hlo_lt.le]
        congr 1
        refine setIntegral_congr_fun measurableSet_Ioc fun u hu => ?_
        have qu := hq u (Ioc_subset_Icc_self hu)
        rw [variance_eq_avg_sq_sub _ (small_dGB h k p qu)]
        rfl

/-! ### 7. Continuous-`t` reduction to uniform `u`-bins -/

/-- Exact certificate for `A + B * r + C * r^2 ≤ 0` on ALL `r ∈ [0, h]`. -/
lemma quad_le_zero_on_Icc {A B C h : ℝ} (hh : 0 ≤ h)
    (h0 : A ≤ 0) (hh1 : A + B * h + C * h ^ 2 ≤ 0)
    (hmid : C < 0 → 0 < B → B + 2 * C * h < 0 → B ^ 2 ≤ 4 * A * C)
    {r : ℝ} (hr0 : 0 ≤ r) (hrh : r ≤ h) :
    A + B * r + C * r ^ 2 ≤ 0 := by
  by_cases hC : 0 ≤ C
  · -- Convex quadratic: bounded by linear interpolation of endpoints
    by_cases hh0 : h = 0
    · subst hh0; have : r = 0 := le_antisymm hrh hr0; subst this; linarith
    have hhpos : 0 < h := lt_of_le_of_ne hh (Ne.symm hh0)
    have hmul : h * (A + B * r + C * r ^ 2) =
        (h - r) * A + r * (A + B * h + C * h ^ 2) - C * r * (h - r) * h := by ring
    have h1 : (h - r) * A ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) h0
    have h2 : r * (A + B * h + C * h ^ 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hr0 hh1
    have hhr : 0 ≤ h - r := by linarith
    have h3 : 0 ≤ C * r * (h - r) * h := by positivity
    nlinarith
  · push_neg at hC
    by_cases hB : B ≤ 0
    · nlinarith [sq_nonneg r, mul_nonpos_of_nonpos_of_nonneg hB hr0]
    · push_neg at hB
      by_cases hBh : 0 ≤ B + 2 * C * h
      · have hdiff : (A + B * h + C * h ^ 2) - (A + B * r + C * r ^ 2) =
            (h - r) * (B + C * (h + r)) := by ring
        have hpos2 : 0 ≤ B + C * (h + r) := by nlinarith
        nlinarith [mul_nonneg (show 0 ≤ h - r by linarith) hpos2]
      · push_neg at hBh
        have hdisc := hmid hC hB hBh
        have h4 : (-4 * C) * (A + B * r + C * r ^ 2) =
            -(2 * C * r + B) ^ 2 + (B ^ 2 - 4 * A * C) := by ring
        nlinarith [sq_nonneg (2 * C * r + B)]

/-- Piecewise-constant integral upper bound on uniform bins of width `step` (for `t = m * step + r`). -/
lemma debit_bin_bound {f g : ℝ → ℝ} {cap K : ℝ} {Nu : ℕ} (hNu : 0 < Nu) (hcap : 0 < cap)
    (D H : ℕ → ℝ)
    (hf_cont : ContinuousOn f (Icc 0 cap)) (hg_cont : ContinuousOn g (Icc 0 cap))
    (hf_le : ∀ j < Nu, ∀ u ∈ Icc ((j : ℝ) * (cap / Nu)) (((j : ℝ) + 1) * (cap / Nu)), f u ≤ D j)
    (hg_le : ∀ j < Nu, ∀ u ∈ Icc ((j : ℝ) * (cap / Nu)) (((j : ℝ) + 1) * (cap / Nu)), g u ≤ H j)
    (hquad : ∀ m < Nu,
      let step := cap / Nu
      let sumD := ∑ k ∈ Finset.range m, D k
      let Am := step ^ 2 * ((∑ k ∈ Finset.range m,
          (((m : ℝ) - k - 1 / 2) * D k + ((k : ℝ) + 1 / 2) * H k)) - K * (m : ℝ) ^ 2)
      let Bm := step * (sumD + (m : ℝ) * H m - 2 * K * (m : ℝ))
      let Cm := (D m + H m) / 2 - K
      Am ≤ 0 ∧ Am + Bm * step + Cm * step ^ 2 ≤ 0 ∧
        (Cm < 0 → 0 < Bm → Bm + 2 * Cm * step < 0 → Bm ^ 2 ≤ 4 * Am * Cm))
    {t : ℝ} (ht0 : 0 < t) (htc : t ≤ cap) :
    ∫ u in (0 : ℝ)..t, ((t - u) * f u + u * g u) ≤ K * t ^ 2 := by
  let step : ℝ := cap / Nu
  have hNuR : (0 : ℝ) < Nu := Nat.cast_pos.mpr hNu
  have hstep : 0 < step := div_pos hcap hNuR
  have hNustep : (Nu : ℝ) * step = cap := mul_div_cancel₀ cap hNuR.ne'
  obtain ⟨m, hm_lt, hm1, hm2⟩ : ∃ m < Nu, (m : ℝ) * step ≤ t ∧ t ≤ ((m : ℝ) + 1) * step := by
    by_cases htop : t = cap
    · refine ⟨Nu - 1, Nat.sub_lt hNu zero_lt_one, ?_, ?_⟩
      · have h1 : ((Nu - 1 : ℕ) : ℝ) + 1 = (Nu : ℝ) := by rw [Nat.cast_sub hNu, Nat.cast_one]; ring
        nlinarith
      · have h1 : ((Nu - 1 : ℕ) : ℝ) + 1 = (Nu : ℝ) := by rw [Nat.cast_sub hNu, Nat.cast_one]; ring
        rw [h1, hNustep, htop]
    · have ht_lt : t < cap := lt_of_le_of_ne htc htop
      let n := Nat.floor (t / step)
      have hn_lt : n < Nu := Nat.floor_lt (div_nonneg ht0.le hstep.le) |>.mpr
        (by rw [div_lt_iff₀ hstep, hNustep]; exact ht_lt)
      exact ⟨n, hn_lt, (le_div_iff₀ hstep).mp (Nat.floor_le (div_nonneg ht0.le hstep.le)),
        (div_le_iff₀ hstep).mp (Nat.lt_floor_add_one (t / step)).le⟩
  let r := t - (m : ℝ) * step
  have hr0 : 0 ≤ r := sub_nonneg.mpr hm1
  have hrh : r ≤ step := by linarith
  have ht_eq : t = (m : ℝ) * step + r := by dsimp only [r]; ring
  let φ (u : ℝ) := (t - u) * f u + u * g u
  have hφ_int : ∀ a b, 0 ≤ a → a ≤ b → b ≤ t → IntervalIntegrable φ volume a b := fun a b ha hab hbt => by
    have hsub : Icc a b ⊆ Icc 0 cap := fun u hu => ⟨ha.trans hu.1, (hu.2.trans hbt).trans htc⟩
    exact (((continuousOn_const.sub continuousOn_id).mul (hf_cont.mono hsub)).add
      (continuousOn_id.mul (hg_cont.mono hsub))).intervalIntegrable_of_Icc hab
  have hsplit_aux : ∀ n : ℕ, n ≤ m →
      ∫ u in (0 : ℝ)..((n : ℝ) * step), φ u =
        ∑ k ∈ Finset.range n, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), φ u := by
    intro n; induction n with
    | zero => intro _; simp
    | succ n ih =>
      intro hn
      rw [Finset.sum_range_succ, ← ih (Nat.le_of_succ_le hn)]
      have h1 : (0 : ℝ) ≤ (n : ℝ) * step := by positivity
      have h2 : (n : ℝ) * step ≤ (((n + 1 : ℕ) : ℝ) * step) := by push_cast; linarith
      have h3 : ((n + 1 : ℕ) : ℝ) * step ≤ t :=
        (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hn) hstep.le).trans hm1
      have := intervalIntegral.integral_add_adjacent_intervals
        (hφ_int 0 ((n : ℝ) * step) le_rfl h1 (h2.trans h3))
        (hφ_int ((n : ℝ) * step) (((n + 1 : ℕ) : ℝ) * step) h1 h2 h3)
      push_cast at this ⊢; exact this.symm
  have htotal : ∫ u in (0 : ℝ)..t, φ u =
      (∑ k ∈ Finset.range m, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), φ u) +
      ∫ u in ((m : ℝ) * step)..t, φ u := by
    rw [← hsplit_aux m le_rfl]
    exact (intervalIntegral.integral_add_adjacent_intervals
      (hφ_int 0 ((m : ℝ) * step) le_rfl (by positivity) hm1)
      (hφ_int ((m : ℝ) * step) t (by positivity) hm1 le_rfl)).symm
  have hbin_k : ∀ k ∈ Finset.range m,
      ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), φ u ≤
        step ^ 2 * (((m : ℝ) - k - 1 / 2) * D k + ((k : ℝ) + 1 / 2) * H k) + r * step * D k := by
    intro k hk
    have hkm : k < m := Finset.mem_range.mp hk
    have hkNu : k < Nu := lt_trans hkm hm_lt
    have ha : (k : ℝ) * step ≤ ((k : ℝ) + 1) * step := by linarith
    have hb_le : ((k : ℝ) + 1) * step ≤ t := by
      have : ((k + 1 : ℕ) : ℝ) ≤ (m : ℝ) := Nat.cast_le.mpr hkm
      push_cast at this; exact (mul_le_mul_of_nonneg_right this hstep.le).trans hm1
    have hmono : ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), φ u ≤
        ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), ((t - u) * D k + u * H k) := by
      refine intervalIntegral.integral_mono_on ha
        (hφ_int _ _ (by positivity) ha hb_le)
        (((continuousOn_const.sub continuousOn_id).mul continuousOn_const).add
          (continuousOn_id.mul continuousOn_const)).intervalIntegrable ?_
      intro u hu
      exact add_le_add
        (mul_le_mul_of_nonneg_left (hf_le k hkNu u hu) (sub_nonneg.mpr (hu.2.trans hb_le)))
        (mul_le_mul_of_nonneg_left (hg_le k hkNu u hu) (le_trans (by positivity) hu.1))
    refine hmono.trans_eq ?_
    let P (u : ℝ) := (t * u - u ^ 2 / 2) * D k + (u ^ 2 / 2) * H k
    have hd : ∀ u ∈ uIcc ((k : ℝ) * step) (((k : ℝ) + 1) * step),
        HasDerivAt P ((t - u) * D k + u * H k) u := fun u _ => by
      have d1 := ((hasDerivAt_id' u).const_mul t).sub ((hasDerivAt_pow 2 u).div_const 2)
      have d2 := (hasDerivAt_pow 2 u).div_const 2
      exact ((d1.mul_const (D k)).add (d2.mul_const (H k))).congr_deriv (by ring)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      ((((continuousOn_const.sub continuousOn_id).mul continuousOn_const).add
        (continuousOn_id.mul continuousOn_const)).intervalIntegrable)]
    dsimp only [P]; rw [ht_eq]; ring
  have hbin_m : ∫ u in ((m : ℝ) * step)..t, φ u ≤
      r * (m : ℝ) * step * H m + r ^ 2 * ((D m + H m) / 2) := by
    have hmono : ∫ u in ((m : ℝ) * step)..t, φ u ≤
        ∫ u in ((m : ℝ) * step)..t, ((t - u) * D m + u * H m) := by
      refine intervalIntegral.integral_mono_on hm1
        (hφ_int _ _ (by positivity) hm1 le_rfl)
        (((continuousOn_const.sub continuousOn_id).mul continuousOn_const).add
          (continuousOn_id.mul continuousOn_const)).intervalIntegrable ?_
      intro u hu
      have hu_bin : u ∈ Icc ((m : ℝ) * step) (((m : ℝ) + 1) * step) := ⟨hu.1, hu.2.trans hm2⟩
      exact add_le_add (mul_le_mul_of_nonneg_left (hf_le m hm_lt u hu_bin) (sub_nonneg.mpr hu.2))
        (mul_le_mul_of_nonneg_left (hg_le m hm_lt u hu_bin) (le_trans (by positivity) hu.1))
    refine hmono.trans_eq ?_
    let P (u : ℝ) := (t * u - u ^ 2 / 2) * D m + (u ^ 2 / 2) * H m
    have hd : ∀ u ∈ uIcc ((m : ℝ) * step) t, HasDerivAt P ((t - u) * D m + u * H m) u := fun u _ => by
      have d1 := ((hasDerivAt_id' u).const_mul t).sub ((hasDerivAt_pow 2 u).div_const 2)
      have d2 := (hasDerivAt_pow 2 u).div_const 2
      exact ((d1.mul_const (D m)).add (d2.mul_const (H m))).congr_deriv (by ring)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd
      ((((continuousOn_const.sub continuousOn_id).mul continuousOn_const).add
        (continuousOn_id.mul continuousOn_const)).intervalIntegrable)]
    dsimp only [P]; rw [ht_eq]; ring
  have hsum_le : ∑ k ∈ Finset.range m, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), φ u ≤
      step ^ 2 * (∑ k ∈ Finset.range m, (((m : ℝ) - k - 1 / 2) * D k + ((k : ℝ) + 1 / 2) * H k)) +
      r * step * (∑ k ∈ Finset.range m, D k) := by
    refine (Finset.sum_le_sum hbin_k).trans_eq ?_
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  obtain ⟨h0, hh1, hmid⟩ := hquad m hm_lt
  have hq_res := quad_le_zero_on_Icc hstep.le h0 hh1 hmid hr0 hrh
  have ht2 : K * t ^ 2 = K * (m : ℝ) ^ 2 * step ^ 2 + 2 * K * (m : ℝ) * step * r + K * r ^ 2 := by
    rw [ht_eq]; ring
  linarith [htotal, hsum_le, hbin_m, ht2, hq_res]

/-- Piecewise-constant prefix-average upper bound on uniform bins of width `step` (for ALL `0 < t ≤ cap`). -/
lemma avg_bin_upper {f : ℝ → ℝ} {cap hi : ℝ} {Nu : ℕ} (hNu : 0 < Nu) (hcap : 0 < cap)
    (U : ℕ → ℝ) (hf_cont : ContinuousOn f (Icc 0 cap))
    (hf_le : ∀ j < Nu, ∀ u ∈ Icc ((j : ℝ) * (cap / Nu)) (((j : ℝ) + 1) * (cap / Nu)), f u ≤ U j)
    (hpref : ∀ m, 1 ≤ m → m ≤ Nu → (∑ k ∈ Finset.range m, U k) ≤ (m : ℝ) * hi)
    {t : ℝ} (ht0 : 0 < t) (htc : t ≤ cap) :
    (1 / t) * ∫ u in (0 : ℝ)..t, f u ≤ hi := by
  let step : ℝ := cap / Nu
  have hNuR : (0 : ℝ) < Nu := Nat.cast_pos.mpr hNu
  have hstep : 0 < step := div_pos hcap hNuR
  have hNustep : (Nu : ℝ) * step = cap := mul_div_cancel₀ cap hNuR.ne'
  obtain ⟨m, hm_lt, hm1, hm2⟩ : ∃ m < Nu, (m : ℝ) * step ≤ t ∧ t ≤ ((m : ℝ) + 1) * step := by
    by_cases htop : t = cap
    · refine ⟨Nu - 1, Nat.sub_lt hNu zero_lt_one, ?_, ?_⟩
      · have h1 : ((Nu - 1 : ℕ) : ℝ) + 1 = (Nu : ℝ) := by rw [Nat.cast_sub hNu, Nat.cast_one]; ring
        nlinarith
      · have h1 : ((Nu - 1 : ℕ) : ℝ) + 1 = (Nu : ℝ) := by rw [Nat.cast_sub hNu, Nat.cast_one]; ring
        rw [h1, hNustep, htop]
    · have ht_lt : t < cap := lt_of_le_of_ne htc htop
      let n := Nat.floor (t / step)
      have hn_lt : n < Nu := Nat.floor_lt (div_nonneg ht0.le hstep.le) |>.mpr
        (by rw [div_lt_iff₀ hstep, hNustep]; exact ht_lt)
      exact ⟨n, hn_lt, (le_div_iff₀ hstep).mp (Nat.floor_le (div_nonneg ht0.le hstep.le)),
        (div_le_iff₀ hstep).mp (Nat.lt_floor_add_one (t / step)).le⟩
  let r := t - (m : ℝ) * step
  have hr0 : 0 ≤ r := sub_nonneg.mpr hm1
  have hrh : r ≤ step := by linarith
  have ht_eq : t = (m : ℝ) * step + r := by dsimp only [r]; ring
  rw [one_div, inv_mul_le_iff₀ ht0]
  have hf_int : ∀ a b, 0 ≤ a → a ≤ b → b ≤ t → IntervalIntegrable f volume a b := fun a b ha hab hbt =>
    (hf_cont.mono (fun u hu => ⟨ha.trans hu.1, (hu.2.trans hbt).trans htc⟩)).intervalIntegrable_of_Icc hab
  have hsplit : ∀ n : ℕ, n ≤ m →
      ∫ u in (0 : ℝ)..((n : ℝ) * step), f u =
        ∑ k ∈ Finset.range n, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), f u := by
    intro n; induction n with
    | zero => intro _; simp
    | succ n ih =>
      intro hn
      rw [Finset.sum_range_succ, ← ih (Nat.le_of_succ_le hn)]
      have h1 : (0 : ℝ) ≤ (n : ℝ) * step := by positivity
      have h2 : (n : ℝ) * step ≤ ((n + 1 : ℕ) : ℝ) * step := by push_cast; linarith
      have h3 : ((n + 1 : ℕ) : ℝ) * step ≤ t :=
        (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hn) hstep.le).trans hm1
      have := intervalIntegral.integral_add_adjacent_intervals
        (hf_int 0 ((n : ℝ) * step) le_rfl h1 (h2.trans h3))
        (hf_int ((n : ℝ) * step) (((n + 1 : ℕ) : ℝ) * step) h1 h2 h3)
      push_cast at this ⊢; exact this.symm
  have htot : ∫ u in (0 : ℝ)..t, f u =
      (∑ k ∈ Finset.range m, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), f u) +
      ∫ u in ((m : ℝ) * step)..t, f u := by
    rw [← hsplit m le_rfl]
    exact (intervalIntegral.integral_add_adjacent_intervals
      (hf_int 0 ((m : ℝ) * step) le_rfl (by positivity) hm1)
      (hf_int ((m : ℝ) * step) t (by positivity) hm1 le_rfl)).symm
  have hsum_le : ∑ k ∈ Finset.range m, ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), f u ≤
      step * (∑ k ∈ Finset.range m, U k) := by
    have h1 : ∀ k ∈ Finset.range m,
        ∫ u in ((k : ℝ) * step)..(((k : ℝ) + 1) * step), f u ≤ step * U k := by
      intro k hk
      have hkm := Finset.mem_range.mp hk
      have ha : (k : ℝ) * step ≤ ((k : ℝ) + 1) * step := by linarith
      have hb_le : ((k : ℝ) + 1) * step ≤ t := by
        have : ((k + 1 : ℕ) : ℝ) ≤ (m : ℝ) := Nat.cast_le.mpr hkm
        push_cast at this; exact (mul_le_mul_of_nonneg_right this hstep.le).trans hm1
      refine (intervalIntegral.integral_mono_on ha (hf_int _ _ (by positivity) ha hb_le)
        intervalIntegrable_const (fun u hu => hf_le k (lt_trans hkm hm_lt) u hu)).trans_eq ?_
      rw [intervalIntegral.integral_const, smul_eq_mul]; ring
    exact (Finset.sum_le_sum h1).trans_eq (Finset.mul_sum ..).symm
  have hpart_le : ∫ u in ((m : ℝ) * step)..t, f u ≤ r * U m := by
    refine (intervalIntegral.integral_mono_on hm1 (hf_int _ _ (by positivity) hm1 le_rfl)
      intervalIntegrable_const (fun u hu => hf_le m hm_lt u ⟨hu.1, hu.2.trans hm2⟩)).trans_eq ?_
    rw [intervalIntegral.integral_const, smul_eq_mul]
  let Pm := ∑ k ∈ Finset.range m, U k
  have hB1 : Pm + U m ≤ ((m : ℝ) + 1) * hi := by
    have h1 : Pm + U m = ∑ k ∈ Finset.range (m + 1), U k := (Finset.sum_range_succ U m).symm
    rw [h1]
    have := hpref (m + 1) (Nat.succ_le_succ (Nat.zero_le _)) hm_lt
    push_cast at this; exact this
  have hB0 : Pm ≤ (m : ℝ) * hi := by
    by_cases hm0 : m = 0
    · subst hm0; simp [Pm]
    · exact hpref m (Nat.one_le_iff_ne_zero.mpr hm0) hm_lt.le
  have hlin : step * Pm + r * U m ≤ t * hi := by
    have hmul : step * (step * Pm + r * U m - t * hi) =
        (step - r) * (step * (Pm - (m : ℝ) * hi)) +
        r * (step * (Pm + U m - ((m : ℝ) + 1) * hi)) := by rw [ht_eq]; ring
    have h1 : (step - r) * (step * (Pm - (m : ℝ) * hi)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by linarith) (mul_nonpos_of_nonneg_of_nonpos hstep.le (by linarith))
    have h2 : r * (step * (Pm + U m - ((m : ℝ) + 1) * hi)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hr0 (mul_nonpos_of_nonneg_of_nonpos hstep.le (by linarith))
    nlinarith
  linarith [htot, hsum_le, hpart_le, hlin]

/-- Symmetric lower-bound version of `avg_bin_upper` (obtained by negating `f`). -/
theorem avg_bin_lower {f : ℝ → ℝ} {cap lo : ℝ} {Nu : ℕ} (hNu : 0 < Nu) (hcap : 0 < cap)
    (L : ℕ → ℝ) (hf_cont : ContinuousOn f (Icc 0 cap))
    (hf_ge : ∀ j < Nu, ∀ u ∈ Icc ((j : ℝ) * (cap / Nu)) (((j : ℝ) + 1) * (cap / Nu)), L j ≤ f u)
    (hpref : ∀ m, 1 ≤ m → m ≤ Nu → (m : ℝ) * lo ≤ ∑ k ∈ Finset.range m, L k)
    {t : ℝ} (ht0 : 0 < t) (htc : t ≤ cap) :
    lo ≤ (1 / t) * ∫ u in (0 : ℝ)..t, f u := by
  have h := avg_bin_upper (f := fun u => -f u) (hi := -lo) hNu hcap (fun k => -L k) hf_cont.neg
    (fun k hk u hu => neg_le_neg (hf_ge k hk u hu))
    (fun m hm1 hm2 => by
      rw [Finset.sum_neg_distrib]
      linarith [hpref m hm1 hm2])
    ht0 htc
  rw [intervalIntegral.integral_neg, mul_neg] at h
  linarith

/-- For `-1 < r_lo ≤ 0 ≤ r_hi` and `r ∈ [r_lo, r_hi]`, `(1 + r) * exp (-r)` lies in
`[min ((1 + r_lo) * exp (-r_lo)) ((1 + r_hi) * exp (-r_hi)), 1]`. -/
theorem one_add_mul_exp_neg_bounds {r_lo r_hi r : ℝ}
    (hlo : r_lo ≤ 0) (hhi : 0 ≤ r_hi) (hr : r ∈ Icc r_lo r_hi) :
    min ((1 + r_lo) * Real.exp (-r_lo)) ((1 + r_hi) * Real.exp (-r_hi)) ≤
      (1 + r) * Real.exp (-r) ∧
    (1 + r) * Real.exp (-r) ≤ 1 := by
  let g : ℝ → ℝ := fun x => (1 + x) * Real.exp (-x)
  have hg_deriv : ∀ x, HasDerivAt g (-x * Real.exp (-x)) x := fun x => by
    have h1 : HasDerivAt (fun t : ℝ => 1 + t) 1 x := (hasDerivAt_id x).const_add 1
    have h2 : HasDerivAt (fun t : ℝ => Real.exp (-t)) (Real.exp (-x) * (-1)) x :=
      (hasDerivAt_neg x).exp
    convert h1.mul h2 using 1; ring
  have hupper : g r ≤ 1 := by
    have h1 : 1 + r ≤ Real.exp r := by linarith [Real.add_one_le_exp r]
    calc g r = (1 + r) * Real.exp (-r) := rfl
      _ ≤ Real.exp r * Real.exp (-r) := mul_le_mul_of_nonneg_right h1 (Real.exp_pos _).le
      _ = 1 := by rw [← Real.exp_add, add_neg_cancel, Real.exp_zero]
  refine ⟨?_, hupper⟩
  rcases le_total r 0 with hr0 | hr0
  · refine (min_le_left _ _).trans ?_
    have hmono : MonotoneOn g (Icc r_lo 0) := monotoneOn_of_deriv_nonneg (convex_Icc r_lo 0)
      (fun x _ => (hg_deriv x).continuousAt.continuousWithinAt)
      (fun x _ => (hg_deriv x).differentiableAt.differentiableWithinAt)
      (fun x hx => by
        rw [interior_Icc] at hx
        rw [(hg_deriv x).deriv]
        exact mul_nonneg (by linarith [hx.2]) (Real.exp_pos _).le)
    exact hmono ⟨le_rfl, hlo⟩ ⟨hr.1, hr0⟩ hr.1
  · refine (min_le_right _ _).trans ?_
    have hanti : AntitoneOn g (Icc 0 r_hi) := antitoneOn_of_deriv_nonpos (convex_Icc 0 r_hi)
      (fun x _ => (hg_deriv x).continuousAt.continuousWithinAt)
      (fun x _ => (hg_deriv x).differentiableAt.differentiableWithinAt)
      (fun x hx => by
        rw [interior_Icc] at hx
        rw [(hg_deriv x).deriv]
        exact mul_nonpos_of_nonpos_of_nonneg (by linarith [hx.1]) (Real.exp_pos _).le)
    exact hanti ⟨hr0, hr.2⟩ ⟨hhi, le_rfl⟩ hr.2

/-- Integrability of `t^m * phi t` on `ℝ`. -/
lemma integrable_pow_phi (m : ℕ) : Integrable (fun t : ℝ => t ^ m * phi t) volume := by
  have h0 : Integrable (fun t : ℝ => |t| ^ m * (phi 0 * Real.exp (-(t ^ 2 / 2) + 0 * |t|))) volume :=
    integrable_poly_exp_gauss 0 m
  refine h0.mono' (by have := continuous_phi; fun_prop : Continuous _).aestronglyMeasurable
    (Filter.Eventually.of_forall fun t => ?_)
  rw [Real.norm_eq_abs, abs_mul, abs_pow, abs_of_pos (phi_pos t), phi_exp t]
  simp only [zero_mul, add_zero, le_rfl]

/-- Exact tail moment `∫_{L}^∞ t * phi t dt = phi L`. -/
theorem gauss_tail_I1 (L : ℝ) :
    ∫ t in Ioi L, t * phi t = phi L := by
  have hderiv : ∀ t ∈ Ici L, HasDerivAt (fun x => -phi x) (t * phi t) t := fun t _ => by
    simpa [neg_neg] using (phi_deriv t).neg
  have htend : Tendsto (fun x => -phi x) atTop (𝓝 0) := by
    have h1 : Tendsto (fun x : ℝ => Real.exp (-(x ^ 2 / 2))) atTop (𝓝 0) :=
      Real.tendsto_exp_atBot.comp <| tendsto_neg_atTop_atBot.comp <|
        (tendsto_pow_atTop (by norm_num : 2 ≠ 0)).atTop_div_const (by norm_num : (0 : ℝ) < 2)
    have heq : (fun x : ℝ => -phi x) = fun x => -(phi 0 * Real.exp (-(x ^ 2 / 2))) :=
      funext fun x => congrArg Neg.neg (phi_exp x)
    rw [heq]
    simpa using (h1.const_mul (phi 0)).neg
  have hint : IntegrableOn (fun t => t * phi t) (Ioi L) volume := by
    simpa only [pow_one] using (integrable_pow_phi 1).integrableOn
  simpa using integral_Ioi_of_hasDerivAt_of_tendsto' hderiv hint htend

/-- Exact tail moment `∫_{L}^∞ t^3 * phi t dt = (L^2 + 2) * phi L`. -/
theorem gauss_tail_I3 (L : ℝ) :
    ∫ t in Ioi L, t ^ 3 * phi t = (L ^ 2 + 2) * phi L := by
  let F : ℝ → ℝ := fun x => -((x ^ 2 + 2) * phi x)
  have hderiv : ∀ t ∈ Ici L, HasDerivAt F (t ^ 3 * phi t) t := fun t _ => by
    have h1 : HasDerivAt (fun x : ℝ => x ^ 2 + 2) (2 * t) t := by
      simpa using ((hasDerivAt_pow 2 t).add_const (2 : ℝ))
    have h2 := (h1.mul (phi_deriv t)).neg
    convert h2 using 1; ring
  have htend : Tendsto F atTop (𝓝 0) := by
    have hpoly : Tendsto (fun x : ℝ => (x ^ 2 + 2) * Real.exp (-(x ^ 2 / 2))) atTop (𝓝 0) := by
      have hsub : Tendsto (fun u : ℝ => (2 * u + 2) * Real.exp (-u)) atTop (𝓝 0) := by
        have h1 : Tendsto (fun u : ℝ => u * Real.exp (-u)) atTop (𝓝 0) := by
          simpa [Real.exp_neg, div_eq_mul_inv] using Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1
        have h2 : Tendsto (fun u : ℝ => Real.exp (-u)) atTop (𝓝 0) :=
          Real.tendsto_exp_atBot.comp tendsto_neg_atTop_atBot
        simpa [add_mul, mul_assoc] using (h1.const_mul 2).add (h2.const_mul 2)
      have hsq : Tendsto (fun x : ℝ => x ^ 2 / 2) atTop atTop :=
        (tendsto_pow_atTop (by norm_num : 2 ≠ 0)).atTop_div_const (by norm_num : (0 : ℝ) < 2)
      have hc := hsub.comp hsq
      refine hc.congr fun x => ?_
      dsimp only [Function.comp_apply]; ring_nf
    have hF : F = fun x => -(phi 0) * ((x ^ 2 + 2) * Real.exp (-(x ^ 2 / 2))) := by
      ext x; simp only [F, phi_exp x]; ring
    rw [hF]
    simpa using hpoly.const_mul (-(phi 0))
  have hint : IntegrableOn (fun t => t ^ 3 * phi t) (Ioi L) volume :=
    (integrable_pow_phi 3).integrableOn
  simpa [F] using integral_Ioi_of_hasDerivAt_of_tendsto' hderiv hint htend

/-- Rigorous Mills upper bound `∫_{L}^∞ phi t dt ≤ phi L / L` for `L > 0`. -/
theorem gauss_tail_I0 {L : ℝ} (hL : 0 < L) :
    ∫ t in Ioi L, phi t ≤ phi L / L := by
  rw [le_div_iff₀ hL, ← gauss_tail_I1 L, mul_comm, ← integral_const_mul]
  have h0 : IntegrableOn phi (Ioi L) volume := by
    simpa only [pow_zero, one_mul] using (integrable_pow_phi 0).integrableOn
  have h1 : IntegrableOn (fun t => t * phi t) (Ioi L) volume := by
    simpa only [pow_one] using (integrable_pow_phi 1).integrableOn
  refine setIntegral_mono_on (h0.const_mul L) h1 measurableSet_Ioi fun t ht => ?_
  exact mul_le_mul_of_nonneg_right (le_of_lt ht) (phi_pos t).le

/-- Rigorous second tail moment bound `∫_{L}^∞ t^2 * phi t dt ≤ (L + 2 / L) * phi L` for `L > 0`. -/
theorem gauss_tail_I2 {L : ℝ} (hL : 0 < L) :
    ∫ t in Ioi L, t ^ 2 * phi t ≤ (L + 2 / L) * phi L := by
  have h1 : (L + 2 / L) * phi L = ((L ^ 2 + 2) * phi L) / L := by field_simp
  rw [h1, le_div_iff₀ hL, ← gauss_tail_I3 L, mul_comm, ← integral_const_mul]
  refine setIntegral_mono_on ((integrable_pow_phi 2).integrableOn.const_mul L)
    (integrable_pow_phi 3).integrableOn measurableSet_Ioi fun t ht => ?_
  have hLt : L < t := ht
  have hmul : L * t ^ 2 ≤ t ^ 3 := by nlinarith [hLt, sq_nonneg t]
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right hmul (phi_pos t).le

/-- Midpoint quadrature error bound: if `f` has derivatives `f'`, `f''` on `[a, b]` with `|f'' x| ≤ M2`,
then `|(∫ x in a..b, f x) - (b - a) * f ((a + b) / 2)| ≤ M2 * (b - a)^3 / 24`. -/
theorem midpoint_rule_bound {f f' f'' : ℝ → ℝ} {a b M2 : ℝ} (hab : a ≤ b)
    (hf : ContinuousOn f (Icc a b))
    (hd1 : ∀ x ∈ Icc a b, HasDerivAt f (f' x) x)
    (hd2 : ∀ x ∈ Icc a b, HasDerivAt f' (f'' x) x)
    (hM2 : ∀ x ∈ Icc a b, |f'' x| ≤ M2) :
    |(∫ x in a..b, f x) - (b - a) * f ((a + b) / 2)| ≤ M2 * (b - a) ^ 3 / 24 := by
  let m := (a + b) / 2
  have hm_mem : m ∈ Icc a b := ⟨by dsimp only [m]; linarith, by dsimp only [m]; linarith⟩
  have hM2_nn : 0 ≤ M2 := (abs_nonneg _).trans (hM2 m hm_mem)
  have hsq_deriv : ∀ (c t : ℝ), HasDerivAt (fun u : ℝ => c * (u - m) ^ 2 / 2) (c * (t - m)) t := fun c t => by
    have h := (((hasDerivAt_id t).sub_const m).pow 2).const_mul (c / 2)
    convert h using 1
    · ext u; simp only [Pi.pow_apply, id_eq]; ring
    · simp only [id_eq]; ring
  have hpt : ∀ x ∈ Icc a b, |f x - f m - f' m * (x - m)| ≤ M2 * (x - m) ^ 2 / 2 := by
    intro x hx
    let g_pos : ℝ → ℝ := fun t => M2 * (t - m) ^ 2 / 2 - (f t - f m - f' m * (t - m))
    let g_neg : ℝ → ℝ := fun t => M2 * (t - m) ^ 2 / 2 + (f t - f m - f' m * (t - m))
    have hlin_d : ∀ t ∈ Icc a b, HasDerivAt (fun u : ℝ => f u - f m - f' m * (u - m)) (f' t - f' m) t := fun t ht => by
      have h := ((hd1 t ht).sub_const (f m)).sub (((hasDerivAt_id t).sub_const m).const_mul (f' m))
      convert h using 1; ring
    have hg_pos' : ∀ t ∈ Icc a b, HasDerivAt g_pos (M2 * (t - m) - (f' t - f' m)) t := fun t ht =>
      (hsq_deriv M2 t).sub (hlin_d t ht)
    have hg_neg' : ∀ t ∈ Icc a b, HasDerivAt g_neg (M2 * (t - m) + (f' t - f' m)) t := fun t ht =>
      (hsq_deriv M2 t).add (hlin_d t ht)
    have hf'_lip : ∀ t ∈ Icc a b, |f' t - f' m| ≤ M2 * |t - m| := by
      intro t ht
      have hc : Convex ℝ (Icc a b) := convex_Icc a b
      have hmv := hc.norm_image_sub_le_of_norm_hasDerivWithin_le
        (fun u hu => (hd2 u hu).hasDerivWithinAt) (fun u hu => by simpa [Real.norm_eq_abs] using hM2 u hu)
        hm_mem ht
      simpa [Real.norm_eq_abs] using hmv
    have hpos_ge : 0 ≤ g_pos x := by
      have h0 : g_pos m = 0 := by simp [g_pos]
      rcases le_total m x with hmx | hxm
      · have hmono : MonotoneOn g_pos (Icc m x) := monotoneOn_of_deriv_nonneg (convex_Icc m x)
          (fun t ht => (hg_pos' t ⟨hm_mem.1.trans ht.1, ht.2.trans hx.2⟩).continuousAt.continuousWithinAt)
          (fun t ht => (hg_pos' t ⟨hm_mem.1.trans (interior_subset ht).1, (interior_subset ht).2.trans hx.2⟩).differentiableAt.differentiableWithinAt)
          (fun t ht => by
            have hti := interior_subset ht
            have ht' : t ∈ Icc a b := ⟨hm_mem.1.trans hti.1, hti.2.trans hx.2⟩
            rw [(hg_pos' t ht').deriv]
            have hb := (abs_le.mp (hf'_lip t ht')).2
            rw [abs_of_nonneg (sub_nonneg.mpr hti.1)] at hb; linarith)
        rw [← h0]; exact hmono ⟨le_rfl, hmx⟩ ⟨hmx, le_rfl⟩ hmx
      · have hanti : AntitoneOn g_pos (Icc x m) := antitoneOn_of_deriv_nonpos (convex_Icc x m)
          (fun t ht => (hg_pos' t ⟨hx.1.trans ht.1, ht.2.trans hm_mem.2⟩).continuousAt.continuousWithinAt)
          (fun t ht => (hg_pos' t ⟨hx.1.trans (interior_subset ht).1, (interior_subset ht).2.trans hm_mem.2⟩).differentiableAt.differentiableWithinAt)
          (fun t ht => by
            have hti := interior_subset ht
            have ht' : t ∈ Icc a b := ⟨hx.1.trans hti.1, hti.2.trans hm_mem.2⟩
            rw [(hg_pos' t ht').deriv]
            have hb := (abs_le.mp (hf'_lip t ht')).1
            rw [abs_of_nonpos (sub_nonpos.mpr hti.2)] at hb; linarith)
        rw [← h0]; exact hanti ⟨le_rfl, hxm⟩ ⟨hxm, le_rfl⟩ hxm
    have hneg_ge : 0 ≤ g_neg x := by
      have h0 : g_neg m = 0 := by simp [g_neg]
      rcases le_total m x with hmx | hxm
      · have hmono : MonotoneOn g_neg (Icc m x) := monotoneOn_of_deriv_nonneg (convex_Icc m x)
          (fun t ht => (hg_neg' t ⟨hm_mem.1.trans ht.1, ht.2.trans hx.2⟩).continuousAt.continuousWithinAt)
          (fun t ht => (hg_neg' t ⟨hm_mem.1.trans (interior_subset ht).1, (interior_subset ht).2.trans hx.2⟩).differentiableAt.differentiableWithinAt)
          (fun t ht => by
            have hti := interior_subset ht
            have ht' : t ∈ Icc a b := ⟨hm_mem.1.trans hti.1, hti.2.trans hx.2⟩
            rw [(hg_neg' t ht').deriv]
            have hb := (abs_le.mp (hf'_lip t ht')).1
            rw [abs_of_nonneg (sub_nonneg.mpr hti.1)] at hb; linarith)
        rw [← h0]; exact hmono ⟨le_rfl, hmx⟩ ⟨hmx, le_rfl⟩ hmx
      · have hanti : AntitoneOn g_neg (Icc x m) := antitoneOn_of_deriv_nonpos (convex_Icc x m)
          (fun t ht => (hg_neg' t ⟨hx.1.trans ht.1, ht.2.trans hm_mem.2⟩).continuousAt.continuousWithinAt)
          (fun t ht => (hg_neg' t ⟨hx.1.trans (interior_subset ht).1, (interior_subset ht).2.trans hm_mem.2⟩).differentiableAt.differentiableWithinAt)
          (fun t ht => by
            have hti := interior_subset ht
            have ht' : t ∈ Icc a b := ⟨hx.1.trans hti.1, hti.2.trans hm_mem.2⟩
            rw [(hg_neg' t ht').deriv]
            have hb := (abs_le.mp (hf'_lip t ht')).2
            rw [abs_of_nonpos (sub_nonpos.mpr hti.2)] at hb; linarith)
        rw [← h0]; exact hanti ⟨le_rfl, hxm⟩ ⟨hxm, le_rfl⟩ hxm
    exact abs_le.mpr ⟨by dsimp [g_neg] at hneg_ge; linarith, by dsimp [g_pos] at hpos_ge; linarith⟩
  have hlin_zero : ∫ x in a..b, (f m + f' m * (x - m)) = (b - a) * f m := by
    have hF : ∀ x ∈ uIcc a b, HasDerivAt (fun t : ℝ => f m * t + f' m * (t - m) ^ 2 / 2)
        (f m + f' m * (x - m)) x := fun x _ => by
      have h1 : HasDerivAt (fun t : ℝ => f m * t) (f m) x := by simpa using (hasDerivAt_id x).const_mul (f m)
      exact h1.add (hsq_deriv (f' m) x)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
      ((by fun_prop : Continuous (fun x : ℝ => f m + f' m * (x - m))).intervalIntegrable a b)]
    dsimp only [m]; ring
  have hquad_int : ∫ x in a..b, (M2 * (x - m) ^ 2 / 2) = M2 * (b - a) ^ 3 / 24 := by
    have hF : ∀ x ∈ uIcc a b, HasDerivAt (fun t : ℝ => M2 * (t - m) ^ 3 / 6)
        (M2 * (x - m) ^ 2 / 2) x := fun x _ => by
      have h := (((hasDerivAt_id x).sub_const m).pow 3).const_mul (M2 / 6)
      convert h using 1
      · ext u; simp only [Pi.pow_apply, id_eq]; ring
      · simp only [id_eq]; ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
      ((by fun_prop : Continuous (fun x : ℝ => M2 * (x - m) ^ 2 / 2)).intervalIntegrable a b)]
    dsimp only [m]; ring
  have hsub_eq : (∫ x in a..b, f x) - (b - a) * f m =
      ∫ x in a..b, (f x - f m - f' m * (x - m)) := by
    rw [← hlin_zero, ← intervalIntegral.integral_sub (hf.intervalIntegrable_of_Icc hab)
      ((by fun_prop : Continuous (fun x : ℝ => f m + f' m * (x - m))).intervalIntegrable a b)]
    congr 1; ext x; ring
  change |(∫ x in a..b, f x) - (b - a) * f m| ≤ _
  rw [hsub_eq, ← hquad_int]
  calc |∫ x in a..b, (f x - f m - f' m * (x - m))|
      ≤ ∫ x in a..b, |f x - f m - f' m * (x - m)| :=
        intervalIntegral.abs_integral_le_integral_abs hab
    _ ≤ ∫ x in a..b, (M2 * (x - m) ^ 2 / 2) :=
        intervalIntegral.integral_mono_on hab
          ((hf.sub continuousOn_const |>.sub (continuousOn_const.mul (continuousOn_id.sub continuousOn_const))).abs.intervalIntegrable_of_Icc hab)
          ((by fun_prop : Continuous (fun x : ℝ => M2 * (x - m) ^ 2 / 2)).intervalIntegrable a b)
          hpt

/-- Covariance + Minkowski variance bound: if `|h s - ∑_{p=0}^{P} C_p * (x s)^p| ≤ rem` on `(0,1)`
with `|x s| ≤ R`, `C_p ∈ [m_p - w_p, m_p + w_p]`, and `avg[x^p] ∈ [r_lo p, r_hi p]`, then
`Cal.variance h ≤ (√V_cap + err)^2` where `V_main = ∑_{p,q=1}^P m_p * m_q * (avg[x^{p+q}] - avg[x^p] * avg[x^q])`
and `err = ∑_{p=1}^P w_p * R^p + rem`. Note the `p = 0` constant term cancels identically! -/
theorem variance_poly_cov_bound {h x : ℝ → ℝ} {P : ℕ} {C m w : ℕ → ℝ} {R rem V_cap : ℝ}
    (hh : Small h) (hx : Small x) (hR : 0 ≤ R) (hrem : 0 ≤ rem)
    (hxR : ∀ s ∈ Ioo (0 : ℝ) 1, |x s| ≤ R)
    (hCw : ∀ p ∈ Finset.Icc 1 P, |C p - m p| ≤ w p)
    (happrox : ∀ s ∈ Ioo (0 : ℝ) 1, |h s - ∑ p ∈ Finset.range (P + 1), C p * (x s) ^ p| ≤ rem)
    (hV_nn : 0 ≤ V_cap)
    (hV_bound : ∑ p ∈ Finset.Icc 1 P, ∑ q ∈ Finset.Icc 1 P,
      m p * m q * (avg (fun s => (x s) ^ (p + q)) - avg (fun s => (x s) ^ p) * avg (fun s => (x s) ^ q)) ≤ V_cap) :
    Cal.variance h ≤ (Real.sqrt V_cap + (∑ p ∈ Finset.Icc 1 P, w p * R ^ p) + rem) ^ 2 := by
  let g_main : ℝ → ℝ := fun s => ∑ p ∈ Finset.Icc 1 P, m p * (x s) ^ p
  let g_err  : ℝ → ℝ := fun s => (h s - C 0) - g_main s
  have hxp_small : ∀ p : ℕ, Small (fun s => (x s) ^ p) := fun p => hx.pow p
  have hsmall_finset : ∀ S : Finset ℕ, Small (fun s => ∑ p ∈ S, m p * (x s) ^ p) := fun S => by
    induction S using Finset.induction_on with
    | empty => simpa using small_const 0
    | insert a s ha ih =>
      have h1 : (fun t => ∑ p ∈ insert a s, m p * (x t) ^ p) =
          (fun t => m a * (x t) ^ a + ∑ p ∈ s, m p * (x t) ^ p) := by
        ext t; exact Finset.sum_insert ha
      rw [h1]; exact ((small_const (m a)).mul (hxp_small a)).add ih
  have hg_main_small : Small g_main := hsmall_finset (Finset.Icc 1 P)
  have hg_err_small : Small g_err := (hh.sub (small_const (C 0))).sub hg_main_small
  have hvar_eq : Cal.variance h = Cal.variance (fun s => g_main s + g_err s) := by
    have heq : (fun s => g_main s + g_err s) = fun s => h s - C 0 := by ext s; simp [g_err]
    rw [heq]
    have hshift : Cal.variance (fun s => h s - C 0) = Cal.variance h := by
      have ha : avg (fun s => h s - C 0) = avg h - C 0 := by
        rw [avg_sub hh (small_const (C 0)), avg_const]
      have hsq : avg (fun s => (h s - C 0) ^ 2) = avg (fun s => (h s) ^ 2) - 2 * C 0 * avg h + (C 0) ^ 2 := by
        have h1 : (fun s => (h s - C 0) ^ 2) = fun s => (h s) ^ 2 - 2 * C 0 * h s + (C 0) ^ 2 := by ext s; ring
        rw [h1, avg_add ((hh.pow 2).sub ((small_const _).mul hh)) (small_const _),
            avg_sub (hh.pow 2) ((small_const _).mul hh), avg_scale (2 * C 0) h, avg_const]
      unfold Cal.variance; rw [hsq, ha]; ring
    exact hshift.symm
  let E := (∑ p ∈ Finset.Icc 1 P, w p * R ^ p) + rem
  have hE_nn : 0 ≤ E := add_nonneg (Finset.sum_nonneg fun p hp =>
    mul_nonneg ((abs_nonneg _).trans (hCw p hp)) (pow_nonneg hR p)) hrem
  have hg_err_le : ∀ s ∈ Ioo (0 : ℝ) 1, |g_err s| ≤ E := fun s hs => by
    have hsplit : ∑ p ∈ Finset.range (P + 1), C p * (x s) ^ p =
        C 0 + ∑ p ∈ Finset.Icc 1 P, C p * (x s) ^ p := by
      rw [Finset.sum_range_succ', pow_zero, mul_one, add_comm]
      congr 1
      refine Finset.sum_bij (fun k _ => k + 1) ?_ ?_ ?_ ?_
      · intro k hk; dsimp only; rw [Finset.mem_Icc]; rw [Finset.mem_range] at hk; omega
      · intro _ _ _ _ h; dsimp only at h; omega
      · intro k hk; rw [Finset.mem_Icc] at hk; exact ⟨k - 1, Finset.mem_range.mpr (by omega), by dsimp only; omega⟩
      · intro _ _; rfl
    have hdiff : g_err s = (h s - ∑ p ∈ Finset.range (P + 1), C p * (x s) ^ p) +
        ∑ p ∈ Finset.Icc 1 P, (C p - m p) * (x s) ^ p := by
      simp only [g_err, g_main, hsplit, sub_mul, Finset.sum_sub_distrib]; ring
    rw [hdiff]
    calc |(h s - ∑ p ∈ Finset.range (P + 1), C p * (x s) ^ p) +
            ∑ p ∈ Finset.Icc 1 P, (C p - m p) * (x s) ^ p|
        ≤ |h s - ∑ p ∈ Finset.range (P + 1), C p * (x s) ^ p| +
            |∑ p ∈ Finset.Icc 1 P, (C p - m p) * (x s) ^ p| := abs_add_le _ _
      _ ≤ rem + ∑ p ∈ Finset.Icc 1 P, |(C p - m p) * (x s) ^ p| :=
          add_le_add (happrox s hs) (Finset.abs_sum_le_sum_abs _ _)
      _ ≤ rem + ∑ p ∈ Finset.Icc 1 P, w p * R ^ p := by
          gcongr with p hp
          rw [abs_mul, abs_pow]
          exact mul_le_mul (hCw p hp) (pow_le_pow_left₀ (abs_nonneg _) (hxR s hs) p)
            (pow_nonneg (abs_nonneg _) p) ((abs_nonneg _).trans (hCw p hp))
      _ = E := add_comm _ _
  have hvar_err : Cal.variance g_err ≤ E ^ 2 := by
    have h1 : avg (fun s => (g_err s) ^ 2) ≤ E ^ 2 := by
      rw [← avg_const (E ^ 2)]
      apply integral_mono_ae (hg_err_small.pow 2).int (small_const (E ^ 2)).int
      filter_upwards [uniform_ae] with s hs
      have := hg_err_le s hs
      rw [← sq_abs]
      exact pow_le_pow_left₀ (abs_nonneg _) this 2
    unfold Cal.variance; linarith [sq_nonneg (avg g_err)]
  have hvar_main : Cal.variance g_main ≤ V_cap := by
    have havg_main : avg g_main = ∑ p ∈ Finset.Icc 1 P, m p * avg (fun s => (x s) ^ p) := by
      have : ∀ S : Finset ℕ, avg (fun s => ∑ p ∈ S, m p * (x s) ^ p) =
          ∑ p ∈ S, m p * avg (fun s => (x s) ^ p) := fun S => by
        induction S using Finset.induction_on with
        | empty => simp [avg]
        | insert a s ha ih =>
          have h1 : (fun t => ∑ p ∈ insert a s, m p * (x t) ^ p) =
              (fun t => m a * (x t) ^ a + ∑ p ∈ s, m p * (x t) ^ p) := by
            ext t; exact Finset.sum_insert ha
          rw [h1, avg_add ((small_const _).mul (hxp_small a)) (hsmall_finset s),
              avg_scale (m a) (fun s => (x s) ^ a), ih, Finset.sum_insert ha]
      exact this (Finset.Icc 1 P)
    have havg_sq : avg (fun s => (g_main s) ^ 2) =
        ∑ p ∈ Finset.Icc 1 P, ∑ q ∈ Finset.Icc 1 P, m p * m q * avg (fun s => (x s) ^ (p + q)) := by
      have hexp : ∀ s, (g_main s) ^ 2 =
          ∑ p ∈ Finset.Icc 1 P, ∑ q ∈ Finset.Icc 1 P, m p * m q * (x s) ^ (p + q) := fun s => by
        rw [sq, Finset.sum_mul_sum]
        refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
        rw [pow_add]; ring
      simp_rw [hexp]
      unfold avg
      rw [integral_finset_sum]
      · refine Finset.sum_congr rfl fun p _ => ?_
        rw [integral_finset_sum]
        · refine Finset.sum_congr rfl fun q _ => ?_
          rw [integral_const_mul]
        · intro q _; exact ((small_const (m p * m q)).mul (hxp_small (p + q))).int
      · intro p _
        exact integrable_finset_sum _ fun q _ => ((small_const (m p * m q)).mul (hxp_small (p + q))).int
    have hsq_avg : (avg g_main) ^ 2 =
        ∑ p ∈ Finset.Icc 1 P, ∑ q ∈ Finset.Icc 1 P,
          m p * m q * (avg (fun s => (x s) ^ p) * avg (fun s => (x s) ^ q)) := by
      rw [havg_main, sq, Finset.sum_mul_sum]
      refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_; ring
    unfold Cal.variance
    rw [havg_sq, hsq_avg, ← Finset.sum_sub_distrib]
    have hterm : ∑ p ∈ Finset.Icc 1 P,
        ((∑ q ∈ Finset.Icc 1 P, m p * m q * avg (fun s => (x s) ^ (p + q))) -
         (∑ q ∈ Finset.Icc 1 P, m p * m q * (avg (fun s => (x s) ^ p) * avg (fun s => (x s) ^ q)))) =
        ∑ p ∈ Finset.Icc 1 P, ∑ q ∈ Finset.Icc 1 P,
          m p * m q * (avg (fun s => (x s) ^ (p + q)) - avg (fun s => (x s) ^ p) * avg (fun s => (x s) ^ q)) := by
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun q _ => by ring
    rw [hterm]; exact hV_bound
  rw [hvar_eq]
  have hcov : Cal.variance (fun s => g_main s + g_err s) =
      Cal.variance g_main + 2 * (Cal.cross g_main g_err - avg g_main * avg g_err) + Cal.variance g_err := by
    have h1 : avg (fun s => g_main s + g_err s) = avg g_main + avg g_err :=
      avg_add hg_main_small hg_err_small
    have h2 : avg (fun s => (g_main s + g_err s) ^ 2) =
        avg (fun s => (g_main s) ^ 2) + 2 * Cal.cross g_main g_err + avg (fun s => (g_err s) ^ 2) := by
      have hex : (fun s => (g_main s + g_err s) ^ 2) =
          fun s => (g_main s) ^ 2 + 2 * (g_main s * g_err s) + (g_err s) ^ 2 := by ext s; ring
      rw [hex, avg_add ((hg_main_small.pow 2).add ((small_const 2).mul (hg_main_small.mul hg_err_small)))
          (hg_err_small.pow 2),
          avg_add (hg_main_small.pow 2) ((small_const 2).mul (hg_main_small.mul hg_err_small)),
          avg_scale 2 (fun t => g_main t * g_err t)]
      rfl
    unfold Cal.variance; rw [h1, h2]; ring
  have hcs := (abs_le.mp (Cal.cross_error hg_main_small hg_err_small)).2
  have hsd_main : sd g_main ≤ Real.sqrt V_cap := Real.sqrt_le_sqrt hvar_main
  have hsd_err : sd g_err ≤ E := by
    rw [sd, ← Real.sqrt_sq hE_nn]; exact Real.sqrt_le_sqrt hvar_err
  have hsd_main_nn : 0 ≤ sd g_main := Real.sqrt_nonneg _
  have hsd_err_nn : 0 ≤ sd g_err := Real.sqrt_nonneg _
  have hprod : sd g_main * sd g_err ≤ Real.sqrt V_cap * E :=
    mul_le_mul hsd_main hsd_err hsd_err_nn (Real.sqrt_nonneg _)
  have hadd_eq : Real.sqrt V_cap + ∑ p ∈ Finset.Icc 1 P, w p * R ^ p + rem = Real.sqrt V_cap + E := by
    dsimp only [E]; ring
  rw [hadd_eq, hcov]
  nlinarith [Real.sq_sqrt hV_nn, hvar_main, hvar_err, hcs, hprod]

end OverlapDerivs

end

end Witsenhausen.Anchor.Discharge.CalLinksCore
