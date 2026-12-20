import Discharge.SideCell
import Discharge.Crest
import Discharge.Normal

/-! From pointwise cell bounds to `paid`.

`Net f A r` says the region `A` contributes at least `r` to `E[f]`, with the
positive and negative parts kept apart so no integrability of `f` is needed.
Nets add over disjoint regions; a cell with `f ≥ v` nets `v` times a bound on
its mass; the whole line netting `-loss` is `paid loss f`.

Cell masses are `φ(t)` times an integral in `s = |z - t|` of
`exp(±ts - s²/2)`. Squeezing `-s²/2` between a chord and a tangent leaves an
exponential in `s` to integrate exactly (gain side), or to bound by its chord
(debit side, where the slope may vanish). -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set Cloud intervalIntegral
open scoped ENNReal

/-! ### Nets -/

/-- On `A`, `f` nets at least `r`: its positive part is worth at least `P`, its
negative part at most `N`, and `r ≤ P - N`. -/
def Net (f : ℝ → ℝ) (A : Set ℝ) (r : ℝ) : Prop :=
    ∃ P N : ℝ, 0 ≤ P ∧ 0 ≤ N ∧ r ≤ P - N ∧
        ENNReal.ofReal P ≤ ∫⁻ z in A, ENNReal.ofReal (f z) ∂noise ∧
        ∫⁻ z in A, ENNReal.ofReal (-f z) ∂noise ≤ ENNReal.ofReal N

theorem Net.mono {f : ℝ → ℝ} {A : Set ℝ} {r r' : ℝ} (h : Net f A r) (hr : r' ≤ r) :
        Net f A r' := by
    obtain ⟨P, N, p, n, e, hp, hn⟩ := h
    exact ⟨P, N, p, n, hr.trans e, hp, hn⟩

theorem Net.union {f : ℝ → ℝ} {A B : Set ℝ} {r r' : ℝ} (hA : Net f A r) (hB : Net f B r')
        (hd : Disjoint A B) (hm : MeasurableSet B) : Net f (A ∪ B) (r + r') := by
    obtain ⟨P, N, p, n, e, hp, hn⟩ := hA
    obtain ⟨P', N', p', n', e', hp', hn'⟩ := hB
    refine ⟨P + P', N + N', add_nonneg p p', add_nonneg n n', by linarith, ?_, ?_⟩
    · rw [lintegral_union hm hd, ENNReal.ofReal_add p p']
      exact add_le_add hp hp'
    · rw [lintegral_union hm hd, ENNReal.ofReal_add n n']
      exact add_le_add hn hn'

theorem ofReal_mass {v : ℝ} {A : Set ℝ} (hv : 0 ≤ v) :
        ∫⁻ _ in A, ENNReal.ofReal v ∂noise = ENNReal.ofReal (v * noise.real A) := by
    rw [setLIntegral_const, ENNReal.ofReal_mul hv, measureReal_def,
        ENNReal.ofReal_toReal (measure_ne_top _ _)]

/-- A cell where `f ≥ v ≥ 0`, with mass at least `m`. -/
theorem Net.pos {f : ℝ → ℝ} {A : Set ℝ} {v m : ℝ} (hA : MeasurableSet A) (hv : 0 ≤ v)
        (h : ∀ z ∈ A, v ≤ f z) (hm : m ≤ noise.real A) : Net f A (v * m) := by
    refine ⟨v * noise.real A, 0, mul_nonneg hv measureReal_nonneg, le_rfl,
        by nlinarith [mul_le_mul_of_nonneg_left hm hv], ?_, ?_⟩
    · rw [← ofReal_mass hv]
      exact setLIntegral_mono' hA fun z hz => ENNReal.ofReal_le_ofReal (h z hz)
    · calc _ ≤ ∫⁻ _ in A, (0 : ℝ≥0∞) ∂noise := setLIntegral_mono' hA fun z hz => by
              rw [ENNReal.ofReal_eq_zero.2 (by linarith [h z hz])]
          _ = _ := by simp

/-- A cell where `f ≥ v`, `v ≤ 0`, with mass at most `M`. -/
theorem Net.neg {f : ℝ → ℝ} {A : Set ℝ} {v M : ℝ} (hA : MeasurableSet A) (hv : v ≤ 0)
        (h : ∀ z ∈ A, v ≤ f z) (hM : noise.real A ≤ M) : Net f A (v * M) := by
    refine ⟨0, -v * noise.real A, le_rfl, mul_nonneg (by linarith) measureReal_nonneg,
        by nlinarith [mul_le_mul_of_nonpos_left hM hv], by simp, ?_⟩
    rw [← ofReal_mass (by linarith : 0 ≤ -v)]
    exact setLIntegral_mono' hA fun z hz => ENNReal.ofReal_le_ofReal (by linarith [h z hz])

/-- A region where `-f` is below a nonnegative even quartic. -/
theorem Net.quartic {f : ℝ → ℝ} {A : Set ℝ} {a b c : ℝ} (hA : MeasurableSet A)
        (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
        (h : ∀ z ∈ A, -f z ≤ a + b*z^2 + c*z^4) : Net f A (-(a + b + 3*c)) := by
    have i2 := (noise_integrable_pow 2).const_mul b
    have i4 := (noise_integrable_pow 4).const_mul c
    have iab : Integrable (fun z : ℝ => a + b*z^2) noise := (integrable_const a).add i2
    have i : Integrable (fun z : ℝ => a + b*z^2 + c*z^4) noise := iab.add i4
    have e : ∫ z, (a + b*z^2 + c*z^4) ∂noise = a + b + 3*c := by
        rw [integral_add iab i4, integral_add (integrable_const a) i2,
            MeasureTheory.integral_const_mul, MeasureTheory.integral_const_mul, noise_moment,
            noise_moment]
        simp [gm]
        ring
    refine ⟨0, a + b + 3*c, le_rfl, by positivity, by linarith, by simp, ?_⟩
    calc _ ≤ ∫⁻ z in A, ENNReal.ofReal (a + b*z^2 + c*z^4) ∂noise :=
            setLIntegral_mono' hA fun z hz => ENNReal.ofReal_le_ofReal (h z hz)
        _ ≤ ∫⁻ z, ENNReal.ofReal (a + b*z^2 + c*z^4) ∂noise := setLIntegral_le_lintegral _ _
        _ = _ := by
            rw [← e, ofReal_integral_eq_lintegral_ofReal i (ae_of_all _ fun z => by positivity)]

theorem Net.paid {f : ℝ → ℝ} {loss : ℝ} (h : Net f univ (-loss)) (hl : 0 ≤ loss) :
        paid loss f := by
    obtain ⟨P, N, p, n, e, hp, hn⟩ := h
    rw [Measure.restrict_univ] at hp hn
    refine ⟨hl, hn.trans ?_⟩
    calc ENNReal.ofReal N ≤ ENNReal.ofReal (loss + P) := ENNReal.ofReal_le_ofReal (by linarith)
        _ = ENNReal.ofReal loss + ENNReal.ofReal P := ENNReal.ofReal_add hl p
        _ ≤ _ := add_le_add le_rfl hp

/-! ### Masses -/

theorem noise_Ico {p q : ℝ} (h : p ≤ q) : noise.real (Ico p q) = ∫ z in p..q, phi z := by
    rw [noise_real_eq, integral_Ico_eq_integral_Ioo, ← integral_Ioc_eq_integral_Ioo,
        integral_of_le h]

/-- Gain side: `z = t + s`. -/
theorem gain_mass (t : ℝ) {a b : ℝ} (hab : a ≤ b) :
        noise.real (Ico (t + a) (t + b)) = phi t * ∫ s in a..b, exp (-(t*s) - s^2/2) := by
    rw [noise_Ico (by linarith), ← integral_comp_add_left, ← intervalIntegral.integral_const_mul]
    congr 1
    funext s
    rw [phi_shift (t + s) t]
    ring_nf

/-- Debit side: `z = t - s`. -/
theorem debit_mass (t : ℝ) {a b : ℝ} (hab : a ≤ b) :
        noise.real (Ico (t - b) (t - a)) = phi t * ∫ s in a..b, exp (t*s - s^2/2) := by
    rw [noise_Ico (by linarith), ← integral_comp_sub_left, ← intervalIntegral.integral_const_mul]
    congr 1
    funext s
    rw [phi_shift (t - s) t]
    ring_nf

theorem integral_exp_affine (c : ℝ) {k : ℝ} (hk : k ≠ 0) (a b : ℝ) :
        ∫ s in a..b, exp (c - k*s) = (exp (c - k*a) - exp (c - k*b))/k := by
    have d : ∀ s ∈ uIcc a b, HasDerivAt (fun s => -exp (c - k*s)/k) (exp (c - k*s)) s := by
        intro s _
        have := ((((hasDerivAt_id s).const_mul k).const_sub c).exp).neg.div_const k
        convert this using 1
        field_simp
        simp
    rw [integral_eq_sub_of_hasDerivAt d ((by fun_prop : Continuous fun s => exp (c - k*s)).intervalIntegrable _ _)]
    ring

/-- Lower bound on the gain integral for `t ≤ t1`, from the chord of `-s²/2`. -/
theorem gain_int_ge {t t1 a b : ℝ} (ht : t ≤ t1) (ha : 0 ≤ a) (hab : a ≤ b)
        (hk : 0 < t1 + (a + b)/2) :
        (exp (-(t1*a) - a^2/2) - exp (-(t1*b) - b^2/2))/(t1 + (a + b)/2) ≤
            ∫ s in a..b, exp (-(t*s) - s^2/2) := by
    have e := integral_exp_affine (a*b/2) hk.ne' a b
    rw [show a*b/2 - (t1 + (a + b)/2)*a = -(t1*a) - a^2/2 by ring,
        show a*b/2 - (t1 + (a + b)/2)*b = -(t1*b) - b^2/2 by ring] at e
    rw [← e]
    refine integral_mono_on hab
        ((by fun_prop : Continuous fun s => exp (a*b/2 - (t1 + (a + b)/2)*s)).intervalIntegrable _ _)
        ((by fun_prop : Continuous fun s => exp (-(t*s) - s^2/2)).intervalIntegrable _ _) fun s hs => ?_
    refine exp_le_exp.2 ?_
    have := mul_le_mul_of_nonneg_right ht (ha.trans hs.1)
    nlinarith [mul_nonneg (sub_nonneg.2 hs.1) (sub_nonneg.2 hs.2)]

/-- Upper bound on the gain integral for `t ≥ t0`, from the tangent of `-s²/2` at `p`. -/
theorem gain_int_le {t t0 a b p : ℝ} (ht : t0 ≤ t) (ha : 0 ≤ a) (hab : a ≤ b) (hk : 0 < t0 + p) :
        ∫ s in a..b, exp (-(t*s) - s^2/2) ≤
            (exp (p^2/2 - (t0 + p)*a) - exp (p^2/2 - (t0 + p)*b))/(t0 + p) := by
    rw [← integral_exp_affine (p^2/2) hk.ne' a b]
    refine integral_mono_on hab ((by fun_prop : Continuous fun s => exp (-(t*s) - s^2/2)).intervalIntegrable _ _)
        ((by fun_prop : Continuous fun s => exp (p^2/2 - (t0 + p)*s)).intervalIntegrable _ _) fun s hs => ?_
    refine exp_le_exp.2 ?_
    have := mul_le_mul_of_nonneg_right ht (ha.trans hs.1)
    nlinarith [sq_nonneg (s - p)]

/-- `∫ₐᵇ exp(c + κs) ≤ (b - a)(exp(c + κa) + exp(c + κb))/2`: the exponential is below its chord. -/
theorem integral_exp_chord (c κ : ℝ) {a b : ℝ} (hab : a < b) :
        ∫ s in a..b, exp (c + κ*s) ≤ (b - a)*(exp (c + κ*a) + exp (c + κ*b))/2 := by
    set A := exp (c + κ*a)
    set B := exp (c + κ*b)
    have w : 0 < b - a := by linarith
    have lin : ∫ s in a..b, (A + (B - A)/(b - a)*(s - a)) = (b - a)*(A + B)/2 := by
        have d : ∀ s ∈ uIcc a b, HasDerivAt (fun s => A*s + (B - A)/(b - a)*((s - a)^2/2))
                (A + (B - A)/(b - a)*(s - a)) s := fun s _ => by
            have h := ((hasDerivAt_id s).const_mul A).add
                ((((hasDerivAt_id s).sub_const a).pow 2).div_const 2 |>.const_mul ((B - A)/(b - a)))
            exact h.congr_deriv (by simp)
        rw [integral_eq_sub_of_hasDerivAt d ((by fun_prop :
            Continuous fun s => A + (B - A)/(b - a)*(s - a)).intervalIntegrable _ _)]
        field_simp
        ring
    rw [← lin]
    refine integral_mono_on hab.le ((by fun_prop : Continuous fun s => exp (c + κ*s)).intervalIntegrable _ _)
        ((by fun_prop : Continuous fun s => A + (B - A)/(b - a)*(s - a)).intervalIntegrable _ _)
        fun s hs => ?_
    set θ := (b - s)/(b - a)
    have θ0 : 0 ≤ θ := div_nonneg (by linarith [hs.2]) w.le
    have θ1 : 0 ≤ 1 - θ := by
        rw [show 1 - θ = (s - a)/(b - a) by simp only [θ]; field_simp; ring]
        exact div_nonneg (by linarith [hs.1]) w.le
    have key := convexOn_exp.2 (mem_univ (c + κ*a)) (mem_univ (c + κ*b)) θ0 θ1 (by ring)
    simp only [smul_eq_mul] at key
    have e1 : θ * (c + κ*a) + (1 - θ) * (c + κ*b) = c + κ*s := by
        simp only [θ]; field_simp; ring
    have e2 : θ * A + (1 - θ) * B = A + (B - A)/(b - a)*(s - a) := by
        simp only [θ]; field_simp; ring
    rw [e1, e2] at key
    exact key

/-- Upper bound on the debit integral for `t ≤ t1`: tangent of `-s²/2` at `p`, then the chord. -/
theorem debit_int_le {t t1 a b p : ℝ} (ht : t ≤ t1) (ha : 0 ≤ a) (hab : a < b) :
        ∫ s in a..b, exp (t*s - s^2/2) ≤
            (b - a)*(exp (p^2/2 + (t1 - p)*a) + exp (p^2/2 + (t1 - p)*b))/2 := by
    refine le_trans ?_ (integral_exp_chord (p^2/2) (t1 - p) hab)
    refine integral_mono_on hab.le ((by fun_prop : Continuous fun s => exp (t*s - s^2/2)).intervalIntegrable _ _)
        ((by fun_prop : Continuous fun s => exp (p^2/2 + (t1 - p)*s)).intervalIntegrable _ _) fun s hs => ?_
    refine exp_le_exp.2 ?_
    have := mul_le_mul_of_nonneg_right ht (ha.trans hs.1)
    nlinarith [sq_nonneg (s - p)]

end Witsenhausen.Anchor.Discharge
