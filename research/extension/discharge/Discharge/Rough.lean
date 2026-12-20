import Discharge.Linear

/-! `initialMoments j r M N`: for a ∈ [min, max] and a + offset + r < b < a + top + length,
the source law on (a, b) has E[g] ≤ M and E[g²] ≤ N, where g = `j.earlyBound a`.

Shift to y = x − a. With G(y) = g(a + y) − M, the claim is I(a, b − a) ≤ 0, where
I(a, L) = ∫₀ᴸ pdf(a + y)·G(y) dy. G is negative before some y₀ and nonnegative after it.

* `trunc_le`: when y₀ < L ≤ T, I(a, L) ≤ I(a, T), since the extra part has G ≥ 0.
* `shift_le`: pdf(a′ + y)/pdf(a + y) decreases in y when a ≤ a′. With the sign
  change at y₀, I(a′, T)·pdf(a + y₀) ≤ I(a, T)·pdf(a′ + y₀). So I(a_min, T) ≤ 0
  gives I(a, T) ≤ 0 for every a ≥ a_min; no upper limit on a is needed.
* `split_value`: I(a_min, T) in closed form, from primitives on [0, offset] and
  [offset, T]. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory Real Set Filter Topology ProbabilityTheory

local notation "pdf" => gaussianPDFReal 0 25

theorem pdf_shift {a a' y y0 : ℝ} (ha : a ≤ a') (hy : y0 ≤ y) :
        pdf (a'+y) * pdf (a+y0) ≤ pdf (a+y) * pdf (a'+y0) := by
    simp only [source_pdf_exp]
    have e : exp (-((a'+y)^2/50)) * exp (-((a+y0)^2/50)) ≤
            exp (-((a+y)^2/50)) * exp (-((a'+y0)^2/50)) := by
        rw [← exp_add, ← exp_add]
        exact exp_le_exp.mpr (by nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hy)])
    have c : 0 ≤ (phi 0 / 5)^2 := sq_nonneg _
    calc phi 0 / 5 * exp (-((a'+y)^2/50)) * (phi 0 / 5 * exp (-((a+y0)^2/50)))
        = (phi 0 / 5)^2 * (exp (-((a'+y)^2/50)) * exp (-((a+y0)^2/50))) := by ring
      _ ≤ (phi 0 / 5)^2 * (exp (-((a+y)^2/50)) * exp (-((a'+y0)^2/50))) := by gcongr
      _ = _ := by ring

theorem shift_point {a a' y y0 v : ℝ} (ha : a ≤ a') (neg : y < y0 → v ≤ 0)
        (pos : y0 < y → 0 ≤ v) :
        pdf (a'+y) * v * pdf (a+y0) ≤ pdf (a+y) * v * pdf (a'+y0) := by
    rcases lt_trichotomy y y0 with h | rfl | h
    · have := mul_le_mul_of_nonpos_left (pdf_shift ha h.le) (neg h)
      linarith
    · exact le_of_eq (by ring)
    · have := mul_le_mul_of_nonneg_left (pdf_shift ha h.le) (pos h)
      linarith

theorem pdf_shift_continuous (a : ℝ) : Continuous fun y => pdf (a+y) :=
    pdf_continuous.comp (continuous_add_left a)

theorem shift_le {G : ℝ → ℝ} {a a' p q y0 : ℝ} (ha : a ≤ a') (hpq : p ≤ q)
        (Gi : IntervalIntegrable G volume p q)
        (neg : ∀ y, p ≤ y → y < y0 → G y ≤ 0) (pos : ∀ y, y0 < y → y ≤ q → 0 ≤ G y) :
        (∫ y in p..q, pdf (a'+y) * G y) * pdf (a+y0) ≤
            (∫ y in p..q, pdf (a+y) * G y) * pdf (a'+y0) := by
    rw [← intervalIntegral.integral_mul_const, ← intervalIntegral.integral_mul_const]
    apply intervalIntegral.integral_mono_on hpq
    · exact (Gi.continuousOn_mul (pdf_shift_continuous a').continuousOn).mul_const _
    · exact (Gi.continuousOn_mul (pdf_shift_continuous a).continuousOn).mul_const _
    · intro y hy
      exact shift_point ha (fun h => neg y hy.1 h) (fun h => pos y h hy.2)

/-- One sign change, − to +: I(c) ≤ 0 carries over to every c' ≥ c. -/
theorem prop_up {G : ℝ → ℝ} {c c' p q y0 : ℝ} (hc : c ≤ c') (hpq : p ≤ q)
        (Gi : IntervalIntegrable G volume p q)
        (neg : ∀ y, p ≤ y → y < y0 → G y ≤ 0) (pos : ∀ y, y0 < y → y ≤ q → 0 ≤ G y)
        (h : ∫ y in p..q, pdf (c+y) * G y ≤ 0) : ∫ y in p..q, pdf (c'+y) * G y ≤ 0 := by
    have s := shift_le hc hpq Gi neg pos
    have p0 := gaussianPDFReal_pos 0 25 (c+y0) (by norm_num)
    have p1 := gaussianPDFReal_pos 0 25 (c'+y0) (by norm_num)
    nlinarith

/-- One sign change, + to −: I(c) ≤ 0 carries over to every c' ≤ c. -/
theorem prop_down {G : ℝ → ℝ} {c c' p q y0 : ℝ} (hc : c' ≤ c) (hpq : p ≤ q)
        (Gi : IntervalIntegrable G volume p q)
        (pos : ∀ y, p ≤ y → y < y0 → 0 ≤ G y) (neg : ∀ y, y0 < y → y ≤ q → G y ≤ 0)
        (h : ∫ y in p..q, pdf (c+y) * G y ≤ 0) : ∫ y in p..q, pdf (c'+y) * G y ≤ 0 := by
    have s := shift_le (G := fun y => -G y) hc hpq Gi.neg
        (fun y h1 h2 => neg_nonpos.mpr (pos y h1 h2)) (fun y h1 h2 => neg_nonneg.mpr (neg y h1 h2))
    simp only [mul_neg, intervalIntegral.integral_neg] at s
    have p0 := gaussianPDFReal_pos 0 25 (c+y0) (by norm_num)
    have p1 := gaussianPDFReal_pos 0 25 (c'+y0) (by norm_num)
    nlinarith

theorem integral_nonpos_of {f : ℝ → ℝ} {p q : ℝ} (h : p ≤ q) (np : ∀ y ∈ Icc p q, f y ≤ 0) :
        ∫ y in p..q, f y ≤ 0 := by
    have := intervalIntegral.integral_nonneg (μ := volume) (f := fun y => -f y) h
        (fun y hy => neg_nonneg.mpr (np y hy))
    rw [intervalIntegral.integral_neg] at this
    linarith

theorem split_at {f : ℝ → ℝ} {p m q : ℝ} (hm : p ≤ m) (hq : m ≤ q)
        (fi : IntervalIntegrable f volume p q) :
        ∫ y in p..q, f y = (∫ y in p..m, f y) + ∫ y in m..q, f y :=
    (intervalIntegral.integral_add_adjacent_intervals
        (fi.mono_set (by rw [uIcc_of_le hm, uIcc_of_le (hm.trans hq)]; exact Icc_subset_Icc le_rfl hq))
        (fi.mono_set (by rw [uIcc_of_le hq, uIcc_of_le (hm.trans hq)]; exact Icc_subset_Icc hm le_rfl))).symm

theorem trunc_le {G : ℝ → ℝ} {a L T y0 : ℝ} (hL : y0 < L) (hLT : L ≤ T) (h0 : 0 ≤ L)
        (Gi : IntervalIntegrable G volume 0 T) (pos : ∀ y, y0 < y → y ≤ T → 0 ≤ G y) :
        ∫ y in (0:ℝ)..L, pdf (a+y) * G y ≤ ∫ y in (0:ℝ)..T, pdf (a+y) * G y := by
    rw [split_at h0 hLT (Gi.continuousOn_mul (pdf_shift_continuous a).continuousOn)]
    have := intervalIntegral.integral_nonneg (μ := volume) hLT (fun y hy =>
        mul_nonneg (gaussianPDFReal_nonneg 0 25 (a+y)) (pos y (hL.trans_le hy.1) hy.2))
    linarith

/-- E[g] ≤ M on (a, b), as an integral in y = x − c. -/
theorem moment_le_center {a b c M : ℝ} {g G : ℝ → ℝ} (hab : a < b)
        (int : IntegrableOn g (Ioo a b) source) (g0 : ∀ x ∈ Ioo a b, 0 ≤ g x)
        (hG : ∀ y, g (c+y) - M = G y)
        (h : ∫ y in (a-c)..(b-c), pdf (c+y) * G y ≤ 0) :
        moment a b g ≤ ENNReal.ofReal (source.real (Ioo a b) * M) := by
    have e1 : moment a b g = ENNReal.ofReal (∫ x in Ioo a b, g x ∂source) := by
        unfold moment
        rw [ofReal_integral_eq_lintegral_ofReal int]
        exact (ae_restrict_iff' measurableSet_Ioo).2 (Eventually.of_forall fun x hx => g0 x hx)
    rw [e1]
    apply ENNReal.ofReal_le_ofReal
    have e2 : (∫ x in Ioo a b, g x ∂source) - source.real (Ioo a b) * M =
            ∫ y in (a-c)..(b-c), pdf (c+y) * G y := by
        have m : (∫ _ in Ioo a b, M ∂source) = source.real (Ioo a b) * M := by
            rw [setIntegral_const, smul_eq_mul]
        have s := intervalIntegral.integral_comp_add_left
            (fun x => pdf x * (g x - M)) c (a := a-c) (b := b-c)
        simp only [add_sub_cancel, hG] at s
        rw [← m, ← integral_sub int (integrable_const M).integrableOn,
            setIntegral_source _ measurableSet_Ioo, ← integral_Ioc_eq_integral_Ioo,
            ← intervalIntegral.integral_of_le hab.le, s]
    linarith

theorem moment_of_shift {a0 a b T y0 M : ℝ} {g G : ℝ → ℝ} (hab : a < b) (ha : a0 ≤ a)
        (hy : y0 < b - a) (hbT : b - a ≤ T)
        (gm : MonotoneOn g (Icc a b)) (g0 : ∀ x ∈ Ioo a b, 0 ≤ g x)
        (hG : ∀ y, g (a+y) - M = G y) (Gi : IntervalIntegrable G volume 0 T)
        (neg : ∀ y, 0 ≤ y → y < y0 → G y ≤ 0) (pos : ∀ y, y0 < y → y ≤ T → 0 ≤ G y)
        (h0 : ∫ y in (0:ℝ)..T, pdf (a0+y) * G y ≤ 0) :
        moment a b g ≤ ENNReal.ofReal (source.real (Ioo a b) * M) := by
    apply moment_le_center hab ((gm.integrableOn_isCompact isCompact_Icc).mono_set
        Ioo_subset_Icc_self) g0 hG
    rw [sub_self]
    have t := trunc_le (a := a) hy hbT (by linarith) Gi pos
    have u := prop_up ha (by linarith) Gi neg pos h0
    linarith

/-! ### Closed forms -/

theorem split_value {f f1 f2 F1 F2 : ℝ → ℝ} {p m q : ℝ} (hm : p ≤ m) (hq : m ≤ q)
        (fi : IntervalIntegrable f volume p q)
        (e1 : ∀ y ∈ Icc p m, f y = f1 y) (e2 : ∀ y, m < y → f y = f2 y)
        (d1 : ∀ y, HasDerivAt F1 (f1 y) y) (d2 : ∀ y, HasDerivAt F2 (f2 y) y)
        (c1 : Continuous f1) (c2 : Continuous f2) :
        ∫ y in p..q, f y = (F1 m - F1 p) + (F2 q - F2 m) := by
    rw [split_at hm hq fi]
    have j1 : ∫ y in p..m, f y = ∫ y in p..m, f1 y :=
        intervalIntegral.integral_congr (fun y hy => e1 y (by rwa [uIcc_of_le hm] at hy))
    have j2 : ∫ y in m..q, f y = ∫ y in m..q, f2 y :=
        intervalIntegral.integral_congr_ae (Eventually.of_forall fun y hy => by
            rw [uIoc_of_le hq] at hy
            exact e2 y hy.1)
    rw [j1, j2, intervalIntegral.integral_eq_sub_of_hasDerivAt (fun y _ => d1 y)
            (c1.intervalIntegrable _ _),
        intervalIntegral.integral_eq_sub_of_hasDerivAt (fun y _ => d2 y)
            (c2.intervalIntegrable _ _)]

/-- Primitive of pdf(x)·(s(x − a) − M). -/
noncomputable def meanPrim (a s M x : ℝ) := -5*s*phi (x/5) + (s*a + M)*Q (x/5)

/-- Primitive of pdf(x)·((s(x − a))² − N). -/
noncomputable def sqPrim (a s N x : ℝ) := s^2*((10*a - 5*x)*phi (x/5) - (25 + a^2)*Q (x/5)) + N*Q (x/5)

/-- Primitive of pdf(x)·K. -/
noncomputable def constPrim (K x : ℝ) := -K*Q (x/5)

theorem hasDerivAt_meanPrim (a s M x : ℝ) :
        HasDerivAt (meanPrim a s M) (pdf x * (s*(x-a) - M)) x := by
    have := ((hasDerivAt_phi5 x).const_mul (-5*s)).add ((hasDerivAt_Q5 x).const_mul (s*a + M))
    convert this using 1
    rw [pdf_eq]
    ring

theorem hasDerivAt_sqPrim (a s N x : ℝ) :
        HasDerivAt (sqPrim a s N) (pdf x * ((s*(x-a))^2 - N)) x := by
    have := (((((hasDerivAt_id' x).const_mul (-5)).const_add (10*a)).mul (hasDerivAt_phi5 x)).sub
        ((hasDerivAt_Q5 x).const_mul (25 + a^2))).const_mul (s^2) |>.add
        ((hasDerivAt_Q5 x).const_mul N)
    convert this using 1
    · funext y
      simp only [sqPrim, Pi.add_apply, Pi.sub_apply, Pi.mul_apply]
      ring
    rw [pdf_eq]
    ring

theorem hasDerivAt_constPrim (K x : ℝ) : HasDerivAt (constPrim K) (pdf x * K) x := by
    have := (hasDerivAt_Q5 x).const_mul (-K)
    convert this using 1
    rw [pdf_eq]
    ring

/-! ### `initialMoments` from two closed forms at a_min -/

theorem early_at {j : Level} {a y : ℝ} : j.earlyBound a (a+y) = j.earlyBound 0 y := by
    simp only [Level.earlyBound, add_le_add_iff_left, zero_add, sub_zero, add_sub_cancel_left]

theorem early_mono {j : Level} (hs : 0 ≤ j.slope) (hh : j.slope*j.offset ≤ j.height) (a : ℝ) :
        Monotone (j.earlyBound a) := by
    intro x y hxy
    unfold Level.earlyBound
    split_ifs with h1 h2 h2 <;> nlinarith

theorem early_nn {j : Level} (hs : 0 ≤ j.slope) (hoff : 0 ≤ j.offset)
        (hh : j.slope*j.offset ≤ j.height) {a x : ℝ} (hx : a ≤ x) : 0 ≤ j.earlyBound a x := by
    unfold Level.earlyBound
    split_ifs <;> nlinarith

theorem initial_moments {j : Level} {r M N ym yq : ℝ} (hs : 0 ≤ j.slope) (hoff : 0 ≤ j.offset)
        (hh : j.slope*j.offset ≤ j.height) (hT : j.offset ≤ j.top + j.length) (hr : 0 ≤ r)
        (hym : ym ≤ j.offset + r) (hyq : yq ≤ j.offset + r)
        (mneg : ∀ y, 0 ≤ y → y < ym → j.earlyBound 0 y ≤ M)
        (mpos : ∀ y, ym < y → M ≤ j.earlyBound 0 y)
        (qneg : ∀ y, 0 ≤ y → y < yq → j.earlyBound 0 y ^ 2 ≤ N)
        (qpos : ∀ y, yq < y → N ≤ j.earlyBound 0 y ^ 2)
        (vm : (meanPrim j.minimum j.slope M (j.minimum + j.offset) -
                meanPrim j.minimum j.slope M (j.minimum + 0)) +
            (constPrim (j.height - M) (j.minimum + (j.top + j.length)) -
                constPrim (j.height - M) (j.minimum + j.offset)) ≤ 0)
        (vq : (sqPrim j.minimum j.slope N (j.minimum + j.offset) -
                sqPrim j.minimum j.slope N (j.minimum + 0)) +
            (constPrim (j.height^2 - N) (j.minimum + (j.top + j.length)) -
                constPrim (j.height^2 - N) (j.minimum + j.offset)) ≤ 0) :
        initialMoments j r M N := by
    intro a b ha hb1 hb2
    set T := j.top + j.length
    set a0 := j.minimum
    have hab : a < b := by linarith
    have mono := early_mono hs hh 0
    have nn : ∀ y, 0 ≤ y → 0 ≤ j.earlyBound 0 y := fun y h => early_nn hs hoff hh h
    have pc := pdf_shift_continuous a0
    have e1 : ∀ y ∈ Icc 0 j.offset, j.earlyBound 0 y = j.slope*(a0+y-a0) := fun y hy => by
        simp only [Level.earlyBound, zero_add, sub_zero, add_sub_cancel_left, if_pos hy.2]
    have e2 : ∀ y, j.offset < y → j.earlyBound 0 y = j.height := fun y hy => by
        simp only [Level.earlyBound, zero_add, if_neg (not_le.mpr hy)]
    constructor
    · have Gm : Monotone fun y => j.earlyBound 0 y - M := fun x y h => sub_le_sub_right (mono h) M
      have Gi : IntervalIntegrable (fun y => j.earlyBound 0 y - M) volume 0 T :=
          (Gm.monotoneOn _).intervalIntegrable
      refine moment_of_shift (a0 := a0) (T := T) (y0 := ym) (G := fun y => j.earlyBound 0 y - M)
          hab ha.1 (by linarith) (by linarith) ((early_mono hs hh a).monotoneOn _)
          (fun x hx => early_nn hs hoff hh hx.1.le) (fun y => by rw [early_at]) Gi
          (fun y h0 h1 => by linarith [mneg y h0 h1]) (fun y h _ => by linarith [mpos y h]) ?_
      rw [split_value (f1 := fun y => pdf (a0+y) * (j.slope*(a0+y-a0) - M))
          (f2 := fun y => pdf (a0+y) * (j.height - M))
          (F1 := fun y => meanPrim a0 j.slope M (a0+y)) (F2 := fun y => constPrim (j.height - M) (a0+y))
          hoff hT (Gi.continuousOn_mul pc.continuousOn)
          (fun y hy => by simp only [e1 y hy]) (fun y hy => by simp only [e2 y hy])
          (fun y => (hasDerivAt_meanPrim a0 j.slope M (a0+y)).comp_const_add a0 y)
          (fun y => (hasDerivAt_constPrim _ (a0+y)).comp_const_add a0 y)
          (pc.mul (by fun_prop)) (pc.mul continuous_const)]
      exact vm
    · have Gi : IntervalIntegrable (fun y => j.earlyBound 0 y ^ 2 - N) volume 0 T := by
          refine MonotoneOn.intervalIntegrable fun x hx y hy h => ?_
          rw [uIcc_of_le (hoff.trans hT)] at hx
          exact sub_le_sub_right (pow_le_pow_left₀ (nn x hx.1) (mono h) 2) N
      refine moment_of_shift (a0 := a0) (T := T) (y0 := yq)
          (G := fun y => j.earlyBound 0 y ^ 2 - N) (g := fun x => j.earlyBound a x ^ 2)
          hab ha.1 (by linarith) (by linarith)
          (fun x hx y _ h => pow_le_pow_left₀ (early_nn hs hoff hh hx.1) (early_mono hs hh a h) 2)
          (fun x _ => sq_nonneg _) (fun y => by simp only [early_at]) Gi
          (fun y h0 h1 => by linarith [qneg y h0 h1]) (fun y h _ => by linarith [qpos y h]) ?_
      rw [split_value (f1 := fun y => pdf (a0+y) * ((j.slope*(a0+y-a0))^2 - N))
          (f2 := fun y => pdf (a0+y) * (j.height^2 - N))
          (F1 := fun y => sqPrim a0 j.slope N (a0+y)) (F2 := fun y => constPrim (j.height^2 - N) (a0+y))
          hoff hT (Gi.continuousOn_mul pc.continuousOn)
          (fun y hy => by simp only [e1 y hy]) (fun y hy => by simp only [e2 y hy])
          (fun y => (hasDerivAt_sqPrim a0 j.slope N (a0+y)).comp_const_add a0 y)
          (fun y => (hasDerivAt_constPrim _ (a0+y)).comp_const_add a0 y)
          (pc.mul (by fun_prop)) (pc.mul continuous_const)]
      exact vq

end Witsenhausen.Anchor.Discharge
