import Discharge.TriplesCert.Core
import Discharge.Normal
import AnchorBinaryMass

/-! Shared `Binary.Q` convex-transport and `TM6` 3-moment certification engine for BOTH:
  - `LocationCells.prices` (`d ∈ [6, 9.5]`, `M ∈ [384, 24576]`, 4 leaves)
  - `CalibrationCells.strip.cells` (`d ∈ [7.55, 10]`, `M ∈ [30000, 7000000]`, 1 leaf)

Generalizes `Discharge.CoreExclusion`'s exponential-tangent transport to arbitrary `(m0, d0)`
and arbitrary `[d_lo, d_hi]`, replacing `O(1/h^2)` midpoint quadrature with `O(r^7)` `TM6`
quadrature (reusing `Discharge.TriplesCert.Core`) for `< 1e-10` accuracy in `< 1s` per ref. -/

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.BinaryQCore

open Witsenhausen.Anchor Witsenhausen.Anchor.Discharge.TriplesCert

/-! ### Part 1: Generalized Kernel Restriction and Jensen Exponential Transport -/

noncomputable def qKernel (m0 d a u : ℝ) : ℝ :=
  Real.exp (-((d / 2 + (u - m0 - a) / d) ^ 2 / 2)) / (1 + Real.exp (-u))

theorem qKernel_pos (m0 d a u : ℝ) : 0 < qKernel m0 d a u := by
  unfold qKernel; positivity

theorem qKernel_cont (m0 d a : ℝ) : Continuous (qKernel m0 d a) := by
  unfold qKernel
  fun_prop (disch := intro; positivity)

theorem restrict_qKernel {M m0 d a uL uR : ℝ}
    (hm : Real.exp (m0 + a) ≤ M) (hd : 0 < d) (hu : uL ≤ uR) :
    phi 0 * d * (∫ u in uL..uR, qKernel m0 d a u) ≤ Binary.Q M d := by
  set m := Real.exp (m0 + a)
  have mp : 0 < m := Real.exp_pos _
  set f := fun z => phi z * (m * phi (d - z) / (m * phi (d - z) + phi z) * d ^ 2)
  have hmono := Binary.mono (Binary.point zero_lt_one 0) mp.le hm d
  rw [Binary.atomic, Binary.atomic, sub_zero] at hmono
  refine le_trans ?_ hmono
  rw [Binary.Q, noise, integral_gaussianReal_eq_integral_smul one_ne_zero]
  change _ ≤ ∫ z, f z
  have fn : ∀ z, 0 ≤ f z := fun z => by
    have := phi_pos z; have := phi_pos (d - z); unfold f; positivity
  have fi : Integrable f := by
    have cf : Continuous f := by
      unfold f
      fun_prop (disch := intro z; have := phi_pos (d - z); have := phi_pos z; positivity)
    apply (phi_integrable.mul_const (d ^ 2)).mono' cf.aestronglyMeasurable
    refine Filter.Eventually.of_forall fun z => ?_
    rw [Real.norm_of_nonneg (fn z)]
    have := phi_pos z; have := phi_pos (d - z)
    exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_left (sq_nonneg d)
      ((div_le_one (by positivity)).mpr (le_add_of_nonneg_right (phi_pos z).le)))
      (phi_pos z).le
  set c := d / 2 - (m0 + a) / d
  have he : ∀ u, f (c + u / d) = phi 0 * d ^ 2 * qKernel m0 d a u := by
    intro u
    set z := c + u / d
    have hratio : phi z = m * phi (d - z) * Real.exp (-u) := by
      rw [phi_exp z, phi_exp (d - z)]
      unfold m
      rw [mul_left_comm _ (phi 0), mul_assoc, ← Real.exp_add, ← Real.exp_add]
      congr 2
      unfold z c; field_simp [hd.ne']; ring
    have hv : 0 < m * phi (d - z) := mul_pos mp (phi_pos _)
    have hden : m * phi (d - z) + phi z = (m * phi (d - z)) * (1 + Real.exp (-u)) := by
      rw [mul_add, mul_one, ← hratio]
    change phi z * (m * phi (d - z) / (m * phi (d - z) + phi z) * d ^ 2) = _
    rw [hden, show m * phi (d - z) / (m * phi (d - z) * (1 + Real.exp (-u))) =
        1 / (1 + Real.exp (-u)) by rw [← mul_div_mul_left 1 _ hv.ne', mul_one]]
    rw [phi_exp z, show z = d / 2 + (u - m0 - a) / d by unfold z c; field_simp [hd.ne']; ring,
      qKernel]
    field_simp
  have ht := intervalIntegral.integral_comp_add_div (a := uL) (b := uR) f hd.ne' c
  simp_rw [he] at ht
  rw [intervalIntegral.integral_const_mul, smul_eq_mul] at ht
  have hle : c + uL / d ≤ c + uR / d := by gcongr
  rw [intervalIntegral.integral_of_le hle] at ht
  refine le_trans ?_ (setIntegral_le_integral (s := Ioc (c + uL / d) (c + uR / d)) fi
    (Filter.Eventually.of_forall fn))
  apply (mul_le_mul_iff_right₀ hd).mp
  rw [← ht]
  exact le_of_eq (by ring)

/-! ### Part 2: 3-Moment Exponential Minorant and Closed-Form Convexity -/

noncomputable def qSecond (B C a : ℝ) : ℝ := C - 2 * a * B + a ^ 2
noncomputable def qExponent (d0 B C a d : ℝ) : ℝ :=
  (d0 ^ 2 - d ^ 2) / 8 + a / 2 + C / (2 * d0 ^ 2) - qSecond B C a / (2 * d ^ 2)
noncomputable def qCurve (d0 B C a d : ℝ) : ℝ := d * Real.exp (qExponent d0 B C a d)
noncomputable def qRate (B C a d : ℝ) : ℝ := d ^ 2 / 4 - 1 - qSecond B C a / d ^ 2
noncomputable def qGrad (d0 B C a d : ℝ) : ℝ := -(Real.exp (qExponent d0 B C a d) * qRate B C a d)

/-- Direct integral Jensen transport: NO midpoint error or `denom_pair` needed! -/
theorem jet_minorant {M m0 d0 d a uL uR mass B C : ℝ}
    (hm : Real.exp (m0 + a) ≤ M) (hd0 : 0 < d0) (hd : 0 < d) (hu : uL ≤ uR)
    (hmass : 0 < mass)
    (hI0 : mass = ∫ u in uL..uR, qKernel m0 d0 0 u)
    (hI1 : mass * B = ∫ u in uL..uR, (u - m0) * qKernel m0 d0 0 u)
    (hI2 : mass * C = ∫ u in uL..uR, (u - m0) ^ 2 * qKernel m0 d0 0 u) :
    phi 0 * mass * qCurve d0 B C a d ≤ Binary.Q M d := by
  set s := qExponent d0 B C a d
  -- Pointwise lower bound: qKernel(d0,0,u) * (1 + (t(u) - r(u) - s)) * exp(s) ≤ qKernel(d,a,u)
  have hpt : ∀ u : ℝ,
      qKernel m0 d0 0 u *
        ((1 - s + (d0 ^ 2 - d ^ 2) / 8 + a / 2 - a ^ 2 / (2 * d ^ 2)) +
          (a / d ^ 2) * (u - m0) +
          (1 / (2 * d0 ^ 2) - 1 / (2 * d ^ 2)) * (u - m0) ^ 2) * Real.exp s ≤
      qKernel m0 d a u := by
    intro u
    set r := -((d0 / 2 + (u - m0) / d0) ^ 2 / 2)
    set t := -((d / 2 + (u - m0 - a) / d) ^ 2 / 2)
    have htr : t - r = (d0 ^ 2 - d ^ 2) / 8 + a / 2 - a ^ 2 / (2 * d ^ 2) +
        (a / d ^ 2) * (u - m0) + (1 / (2 * d0 ^ 2) - 1 / (2 * d ^ 2)) * (u - m0) ^ 2 := by
      unfold t r; field_simp [hd0.ne', hd.ne']; ring
    have hexp := Real.add_one_le_exp (t - r - s)
    have hmul := mul_le_mul_of_nonneg_right hexp (Real.exp_pos s).le
    rw [← Real.exp_add, sub_add_cancel] at hmul
    have hkr : qKernel m0 d0 0 u * Real.exp (t - r) = qKernel m0 d a u := by
      unfold qKernel
      rw [div_mul_eq_mul_div, ← Real.exp_add]
      congr 2; unfold t r; simp only [sub_zero]; ring
    have hpos := (qKernel_pos m0 d0 0 u).le
    have hstep := mul_le_mul_of_nonneg_left hmul hpos
    rw [hkr] at hstep
    calc _ = qKernel m0 d0 0 u * ((t - r - s + 1) * Real.exp s) := by rw [htr]; ring
      _ ≤ qKernel m0 d a u := hstep
  -- Integrate hpt over [uL, uR]
  have hc0 : Continuous (qKernel m0 d0 0) := qKernel_cont m0 d0 0
  have hc1 : Continuous (fun u => (u - m0) * qKernel m0 d0 0 u) := by fun_prop
  have hc2 : Continuous (fun u => (u - m0) ^ 2 * qKernel m0 d0 0 u) := by fun_prop
  set c0 := 1 - s + (d0 ^ 2 - d ^ 2) / 8 + a / 2 - a ^ 2 / (2 * d ^ 2)
  set c1 := a / d ^ 2
  set c2 := 1 / (2 * d0 ^ 2) - 1 / (2 * d ^ 2)
  have hint_lhs : (∫ u in uL..uR,
      qKernel m0 d0 0 u * (c0 + c1 * (u - m0) + c2 * (u - m0) ^ 2) * Real.exp s) =
      mass * Real.exp s := by
    have hrew : (fun u => qKernel m0 d0 0 u * (c0 + c1 * (u - m0) + c2 * (u - m0) ^ 2) * Real.exp s) =
        (fun u => (c0 * Real.exp s) * qKernel m0 d0 0 u +
          (c1 * Real.exp s) * ((u - m0) * qKernel m0 d0 0 u) +
          (c2 * Real.exp s) * ((u - m0) ^ 2 * qKernel m0 d0 0 u)) := by ext u; ring
    rw [hrew,
      intervalIntegral.integral_add
        (((continuous_const.mul hc0).add (continuous_const.mul hc1)).intervalIntegrable uL uR)
        ((continuous_const.mul hc2).intervalIntegrable uL uR),
      intervalIntegral.integral_add
        ((continuous_const.mul hc0).intervalIntegrable uL uR)
        ((continuous_const.mul hc1).intervalIntegrable uL uR),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul, ← hI0, ← hI1, ← hI2]
    unfold c0 c1 c2 s qExponent qSecond
    field_simp [hd0.ne', hd.ne']; ring
  have hint_le : mass * Real.exp s ≤ ∫ u in uL..uR, qKernel m0 d a u := by
    rw [← hint_lhs]
    exact intervalIntegral.integral_mono_on hu
      ((by fun_prop : Continuous fun u =>
        qKernel m0 d0 0 u * (c0 + c1 * (u - m0) + c2 * (u - m0) ^ 2) * Real.exp s).intervalIntegrable uL uR)
      ((qKernel_cont m0 d a).intervalIntegrable uL uR)
      (fun u _ => hpt u)
  have hr := restrict_qKernel hm hd hu
  have hmul := mul_le_mul_of_nonneg_left hint_le (mul_pos (phi_pos 0) hd).le
  refine le_trans ?_ (hmul.trans hr)
  unfold qCurve s
  exact le_of_eq (by ring)

theorem qExp_deriv (d0 B C a : ℝ) {d : ℝ} (hd : 0 < d) :
    HasDerivAt (fun t => Real.exp (qExponent d0 B C a t))
      (Real.exp (qExponent d0 B C a d) * (-(qRate B C a d + 1) / d)) d := by
  apply HasDerivAt.exp
  have p := (hasDerivAt_id' d).fun_pow 2
  have u := (((p.const_sub (d0 ^ 2)).div_const 8).add_const (a / 2)).add_const (C / (2 * d0 ^ 2))
  refine (u.fun_sub ((hasDerivAt_const d (qSecond B C a)).div (p.const_mul 2)
    (by dsimp; positivity))).congr_deriv ?_
  unfold qRate; field_simp [hd.ne']; ring

theorem qCurve_deriv (d0 B C a : ℝ) {d : ℝ} (hd : 0 < d) :
    HasDerivAt (qCurve d0 B C a) (qGrad d0 B C a d) d := by
  refine ((hasDerivAt_id' d).fun_mul (qExp_deriv d0 B C a hd)).congr_deriv ?_
  unfold qGrad; field_simp [hd.ne']; ring

theorem qGrad_deriv (d0 B C a : ℝ) {d : ℝ} (hd : 0 < d) :
    HasDerivAt (qGrad d0 B C a)
      (Real.exp (qExponent d0 B C a d) *
        (qRate B C a d * (qRate B C a d + 1) / d - (d / 2 + 2 * qSecond B C a / d ^ 3))) d := by
  have p := (hasDerivAt_id' d).fun_pow 2
  have r : HasDerivAt (qRate B C a) (d / 2 + 2 * qSecond B C a / d ^ 3) d := by
    refine (((p.div_const 4).sub_const 1).fun_sub
      ((hasDerivAt_const d (qSecond B C a)).div p (by dsimp; positivity))).congr_deriv ?_
    field_simp [hd.ne']; ring
  refine ((qExp_deriv d0 B C a hd).fun_mul r).neg.congr_deriv ?_
  ring

/-- Universal convexity of `qCurve` on `[dLo, dHi]` from a single scalar rate check! -/
theorem convex_qCurve {d0 B C a dLo dHi secHi rMin : ℝ}
    (hdLo : 0 < dLo)
    (hsec_nn : 0 ≤ qSecond B C a) (hsec_hi : qSecond B C a ≤ secHi)
    (hr0 : 0 ≤ rMin)
    (hrMin : rMin ≤ dLo ^ 2 / 4 - 1 - secHi / dLo ^ 2)
    (hcurv : dHi / 2 + 2 * secHi / dLo ^ 3 ≤ rMin * (rMin + 1) / dHi) :
    ConvexOn ℝ (Icc dLo dHi) (qCurve d0 B C a) := by
  have dp : ∀ {d : ℝ}, d ∈ Icc dLo dHi → 0 < d := fun h => hdLo.trans_le h.1
  have f := fun d (hd' : d ∈ Icc dLo dHi) => qCurve_deriv d0 B C a (dp hd')
  have g := fun d (hd' : d ∈ Icc dLo dHi) => qGrad_deriv d0 B C a (dp hd')
  have hmono : MonotoneOn (qGrad d0 B C a) (Icc dLo dHi) := by
    refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc _ _)
      (fun d hd' => (g d hd').continuousAt.continuousWithinAt)
      (fun d hd' => (g d (interior_subset hd')).hasDerivWithinAt) ?_
    intro d h
    have hd' := interior_subset h
    have p := dp hd'
    have hsec_hi_nn : 0 ≤ secHi := hsec_nn.trans hsec_hi
    have hd2 : dLo ^ 2 ≤ d ^ 2 := pow_le_pow_left₀ hdLo.le hd'.1 2
    have hd3 : dLo ^ 3 ≤ d ^ 3 := pow_le_pow_left₀ hdLo.le hd'.1 3
    have hb : qSecond B C a / d ^ 2 ≤ secHi / dLo ^ 2 :=
      div_le_div₀ hsec_hi_nn hsec_hi (by positivity) hd2
    have hw : rMin ≤ qRate B C a d := by
      unfold qRate; linarith only [hrMin, hb, hd2]
    refine mul_nonneg (Real.exp_pos _).le (sub_nonneg.mpr ?_)
    have hx : 2 * qSecond B C a / d ^ 3 ≤ 2 * secHi / dLo ^ 3 :=
      div_le_div₀ (by linarith only [hsec_hi_nn]) (by linarith only [hsec_hi]) (by positivity) hd3
    have hnum : rMin * (rMin + 1) ≤ qRate B C a d * (qRate B C a d + 1) := by
      nlinarith only [hr0, hw]
    have hy : rMin * (rMin + 1) / dHi ≤ qRate B C a d * (qRate B C a d + 1) / d :=
      div_le_div₀ (by nlinarith only [hr0, hw]) hnum p hd'.2
    linarith only [hcurv, hx, hy, hd'.2]
  refine MonotoneOn.convexOn_of_deriv (convex_Icc _ _)
    (fun d hd' => (f d hd').continuousAt.continuousWithinAt)
    (fun d hd' => (f d (interior_subset hd')).differentiableAt.differentiableWithinAt) ?_
  intro x hx y hy hxy
  rw [(f x (interior_subset hx)).deriv, (f y (interior_subset hy)).deriv]
  exact hmono (interior_subset hx) (interior_subset hy) hxy

/-- Universal tangent-line support theorem for `Binary.Q M d` on `[dLo, dHi]`:
works directly for BOTH `TerminalGrid.Line.agrees` (`[6, 9.5]`) AND `StripPrice.Support.tangent` (`[7.55, 10]`)! -/
theorem qTangent_agrees {M m0 d0 a uL uR mass B C dLo dHi secHi rMin x q : ℝ}
    (hm : Real.exp (m0 + a) ≤ M) (hd0 : 0 < d0) (hu : uL ≤ uR) (hmass : 0 < mass)
    (hI0 : mass = ∫ u in uL..uR, qKernel m0 d0 0 u)
    (hI1 : mass * B = ∫ u in uL..uR, (u - m0) * qKernel m0 d0 0 u)
    (hI2 : mass * C = ∫ u in uL..uR, (u - m0) ^ 2 * qKernel m0 d0 0 u)
    (hdLo : 0 < dLo)
    (hsec_nn : 0 ≤ qSecond B C a) (hsec_hi : qSecond B C a ≤ secHi)
    (hr0 : 0 ≤ rMin) (hrMin : rMin ≤ dLo ^ 2 / 4 - 1 - secHi / dLo ^ 2)
    (hcurv : dHi / 2 + 2 * secHi / dLo ^ 3 ≤ rMin * (rMin + 1) / dHi)
    (hx : x ∈ Icc dLo dHi)
    (hq0 : 0 ≤ q) (hq : q ≤ phi 0 * mass * qCurve d0 B C a x) :
    ∀ d ∈ Icc dLo dHi,
      q + (q * qRate B C a x / x) * x - (q * qRate B C a x / x) * d ≤ Binary.Q M d := by
  intro d hd_mem
  have px : 0 < x := hdLo.trans_le hx.1
  have pd : 0 < d := hdLo.trans_le hd_mem.1
  have hcvx := convex_qCurve (d0 := d0) hdLo hsec_nn hsec_hi hr0 hrMin hcurv
  have htan : qCurve d0 B C a x + qGrad d0 B C a x * (d - x) ≤ qCurve d0 B C a d := by
    rcases lt_trichotomy x d with w | w | w
    · have u := hcvx.le_slope_of_hasDerivAt hx hd_mem w (qCurve_deriv d0 B C a px)
      rw [slope_def_field] at u
      linarith only [(le_div_iff₀ (sub_pos.mpr w)).mp u]
    · rw [w, sub_self, mul_zero, add_zero]
    · have u := hcvx.slope_le_of_hasDerivAt hd_mem hx w (qCurve_deriv d0 B C a px)
      rw [slope_def_field] at u
      linarith only [(div_le_iff₀ (sub_pos.mpr w)).mp u]
  refine le_trans ?_ (jet_minorant hm hd0 pd hu hmass hI0 hI1 hI2)
  rw [show q + (q * qRate B C a x / x) * x - (q * qRate B C a x / x) * d =
      q * (1 - qRate B C a x / x * (d - x)) by ring]
  by_cases hb : 0 ≤ 1 - qRate B C a x / x * (d - x)
  · refine le_trans (mul_le_mul_of_nonneg_right hq hb) ?_
    rw [mul_assoc]
    apply mul_le_mul_of_nonneg_left _ (mul_pos (phi_pos 0) hmass).le
    refine le_trans (le_of_eq ?_) htan
    unfold qCurve qGrad; field_simp [px.ne']; ring
  · have hpos_rhs : 0 ≤ phi 0 * mass * qCurve d0 B C a d := by
      unfold qCurve; exact mul_nonneg (mul_pos (phi_pos 0) hmass).le (mul_pos pd (Real.exp_pos _)).le
    exact le_trans (mul_nonpos_of_nonneg_of_nonpos hq0 (le_of_not_ge hb)) hpos_rhs

/-- Convenience corollary when `a = 0` (`qSecond = C ≥ 0`, `qExponent = 0` at `x = d0`!). -/
theorem qSecond_nonneg_of_int {m0 d0 uL uR mass B C : ℝ} (hu : uL ≤ uR) (hmass : 0 < mass)
    (hI0 : mass = ∫ u in uL..uR, qKernel m0 d0 0 u)
    (hI1 : mass * B = ∫ u in uL..uR, (u - m0) * qKernel m0 d0 0 u)
    (hI2 : mass * C = ∫ u in uL..uR, (u - m0) ^ 2 * qKernel m0 d0 0 u) (a : ℝ) :
    0 ≤ qSecond B C a := by
  have hc0 : Continuous (qKernel m0 d0 0) := qKernel_cont m0 d0 0
  have hc1 : Continuous (fun u => (u - m0) * qKernel m0 d0 0 u) := by fun_prop
  have hc2 : Continuous (fun u => (u - m0) ^ 2 * qKernel m0 d0 0 u) := by fun_prop
  have hnn : 0 ≤ ∫ u in uL..uR, (u - m0 - a) ^ 2 * qKernel m0 d0 0 u :=
    intervalIntegral.integral_nonneg hu fun u _ => mul_nonneg (sq_nonneg _) (qKernel_pos _ _ _ _).le
  have heq : (∫ u in uL..uR, (u - m0 - a) ^ 2 * qKernel m0 d0 0 u) = mass * qSecond B C a := by
    have hrew : (fun u => (u - m0 - a) ^ 2 * qKernel m0 d0 0 u) =
        (fun u => (u - m0) ^ 2 * qKernel m0 d0 0 u + (-2 * a) * ((u - m0) * qKernel m0 d0 0 u) +
          a ^ 2 * qKernel m0 d0 0 u) := by ext u; ring
    rw [hrew,
      intervalIntegral.integral_add
        ((hc2.add (continuous_const.mul hc1)).intervalIntegrable uL uR)
        ((continuous_const.mul hc0).intervalIntegrable uL uR),
      intervalIntegral.integral_add
        (hc2.intervalIntegrable uL uR)
        ((continuous_const.mul hc1).intervalIntegrable uL uR),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      ← hI0, ← hI1, ← hI2]
    unfold qSecond; ring
  rw [heq] at hnn
  exact nonneg_of_mul_nonneg_right hnn hmass

/-! ### Part 3: Pure-`Nat` `TM6` Reciprocal `1 / (c0 + g)` for `1 / (1 + exp(-u))` -/

/-- Exact degree-6 geometric series remainder for `1 / (1 + y)` on `|y| ≤ q < 1`. -/
theorem abs_inv_one_add_sub_geom_le {y q : ℝ} (hq : |y| ≤ q) (hq1 : q < 1) :
    |1 / (1 + y) - (1 - y + y ^ 2 - y ^ 3 + y ^ 4 - y ^ 5 + y ^ 6)| ≤ q ^ 7 / (1 - q) := by
  have h1y : 0 < 1 + y := by linarith [(abs_le.mp hq).1, hq1]
  have h1q : 0 < 1 - q := sub_pos.mpr hq1
  have hid : 1 / (1 + y) - (1 - y + y ^ 2 - y ^ 3 + y ^ 4 - y ^ 5 + y ^ 6) = -y ^ 7 / (1 + y) := by
    field_simp [h1y.ne']; ring
  rw [hid, abs_div, abs_neg, abs_pow, abs_of_pos h1y]
  have hden : 1 - q ≤ 1 + y := by linarith [(abs_le.mp hq).1]
  exact div_le_div₀ (pow_nonneg ((abs_nonneg y).trans hq) 7) (pow_le_pow_left₀ (abs_nonneg y) hq 7) h1q hden

def TM6.invStep (r : ℕ) (y acc : TM6) : TM6 :=
  TM6.sub (TM6.const SN.one) (TM6.mul r y acc)

theorem TM6.valid_invStep {r : ℕ} (hr : (r : ℝ) / S ≤ 1) {y acc : TM6} {x0 : ℝ} {fy facc : ℝ → ℝ}
    (hy : y.Valid x0 ((r : ℝ) / S) fy) (hacc : acc.Valid x0 ((r : ℝ) / S) facc) :
    (TM6.invStep r y acc).Valid x0 ((r : ℝ) / S) (fun x => 1 - fy x * facc x) := by
  have h := TM6.valid_sub (TM6.valid_const SN.one x0 _) (TM6.valid_mul hr hy hacc)
  simpa only [TM6.invStep, SN.toReal_one] using h

def TM6.addErr (m : TM6) (extra : ℕ) : TM6 :=
  ⟨m.c0, m.c1, m.c2, m.c3, m.c4, m.c5, m.c6, Nat.add m.err extra⟩

theorem TM6.valid_addErr {m : TM6} {extra : ℕ} {x0 r : ℝ} {f g : ℝ → ℝ}
    (hm : m.Valid x0 r g)
    (hfg : ∀ t, |t| ≤ r → |f (x0 + t) - g (x0 + t)| ≤ (extra : ℝ) / S) :
    (TM6.addErr m extra).Valid x0 r f := by
  intro t ht
  have h1 := hm t ht
  have h2 := hfg t ht
  have hp : (TM6.addErr m extra).poly t = m.poly t := rfl
  have he : ((TM6.addErr m extra).err : ℝ) / S = (m.err : ℝ) / S + (extra : ℝ) / S := by
    change ((Nat.add m.err extra : ℕ) : ℝ) / S = _
    rw [Nat.add_eq, Nat.cast_add, add_div]
  rw [hp, he]
  have htr : |f (x0 + t) - m.poly t| ≤ |f (x0 + t) - g (x0 + t)| + |g (x0 + t) - m.poly t| := by
    simpa [sub_add_sub_cancel] using abs_add_le (f (x0 + t) - g (x0 + t)) (g (x0 + t) - m.poly t)
  linarith only [htr, h1, h2]

/-- Pure-`Nat`/`SN` `TM6` reciprocal `1 / a` for `a = c0 + g` with `c0 > 0` and `|g|/c0 < 1`. -/
def TM6.invPos (r : ℕ) (a : TM6) : TM6 :=
  let c0 := a.c0.mag
  let g : TM6 := ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩
  let invC0 := nsdivDn S c0
  let invC0Up := nsdivUp S c0
  let invRad := Nat.sub invC0Up invC0
  let y := TM6.scaleErr (SN.pos invC0) invRad r g
  let q := TM6.bound y r
  let h1 := TM6.sub (TM6.const SN.one) y
  let h2 := TM6.invStep r y h1
  let h3 := TM6.invStep r y h2
  let h4 := TM6.invStep r y h3
  let h5 := TM6.invStep r y h4
  let h6 := TM6.invStep r y h5
  let q2 := nmulUp q q
  let q4 := nmulUp q2 q2
  let q7 := nmulUp (nmulUp q4 q2) q
  let rem := nsdivUp q7 (Nat.sub S q)
  TM6.scaleErr (SN.pos invC0) invRad r (TM6.addErr h6 rem)

theorem TM6.valid_invPos {r : ℕ} (hr : (r : ℝ) / S ≤ 1) {a : TM6} {x0 : ℝ} {f : ℝ → ℝ}
    (hc0_neg : a.c0.neg = false) (hc0_pos : 0 < a.c0.mag)
    (hq_lt : TM6.bound (TM6.scaleErr (SN.pos (nsdivDn S a.c0.mag))
      (Nat.sub (nsdivUp S a.c0.mag) (nsdivDn S a.c0.mag)) r
      ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩) r < S)
    (ha : a.Valid x0 ((r : ℝ) / S) f) :
    (TM6.invPos r a).Valid x0 ((r : ℝ) / S) (fun x => 1 / f x) := by
  set c0 := a.c0.mag
  have hc0R : a.c0.toReal = (c0 : ℝ) / S := by
    rw [SN.toReal, hc0_neg]; simp only [Bool.false_eq_true, if_false]; rfl
  have hc0_Rpos : (0 : ℝ) < (c0 : ℝ) / S := div_pos (Nat.cast_pos.mpr hc0_pos) S_pos
  set g : TM6 := ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩
  have hgV : g.Valid x0 ((r : ℝ) / S) (fun x => f x - (c0 : ℝ) / S) := by
    intro t ht
    have hv := ha t ht
    have hpoly : a.poly t = a.c0.toReal + g.poly t := by
      unfold TM6.poly g; simp only [SN.toReal_zero]; ring
    rw [hpoly, hc0R] at hv
    simpa only [sub_sub] using hv
  set invC0 := nsdivDn S c0
  set invC0Up := nsdivUp S c0
  set invRad := Nat.sub invC0Up invC0
  have hinv_lo : (invC0 : ℝ) / S ≤ 1 / ((c0 : ℝ) / S) := by
    have h1 := nsdivDn_le S hc0_pos
    rwa [div_self S_pos.ne'] at h1
  have hinv_hi : 1 / ((c0 : ℝ) / S) ≤ (invC0Up : ℝ) / S := by
    have h1 := le_nsdivUp S hc0_pos
    rwa [div_self S_pos.ne'] at h1
  have hinv_le : invC0 ≤ invC0Up := by
    have hR : (invC0 : ℝ) / S ≤ (invC0Up : ℝ) / S := hinv_lo.trans hinv_hi
    have hR2 : (invC0 : ℝ) ≤ (invC0Up : ℝ) := (div_le_div_iff_of_pos_right S_pos).mp hR
    exact_mod_cast hR2
  have hinv_err : |(1 / ((c0 : ℝ) / S)) - (SN.pos invC0).toReal| ≤ (invRad : ℝ) / S := by
    rw [SN.toReal_pos, abs_of_nonneg (sub_nonneg.mpr hinv_lo)]
    have hsub : (invRad : ℝ) / S = (invC0Up : ℝ) / S - (invC0 : ℝ) / S := by
      have : invRad = invC0Up - invC0 := rfl
      rw [this, Nat.cast_sub hinv_le, sub_div]
    rw [hsub]; linarith only [hinv_hi]
  set y := TM6.scaleErr (SN.pos invC0) invRad r g
  set yF := fun x => (1 / ((c0 : ℝ) / S)) * (f x - (c0 : ℝ) / S)
  have hyV : y.Valid x0 ((r : ℝ) / S) yF := TM6.valid_scaleErr hr hinv_err hgV
  set q := TM6.bound y r
  have hq_Rlt : (q : ℝ) / S < 1 := by
    rw [div_lt_one S_pos]; exact_mod_cast hq_lt
  have h1q_pos : 0 < Nat.sub S q := Nat.sub_pos_of_lt hq_lt
  have h1q_eq : ((Nat.sub S q : ℕ) : ℝ) / S = 1 - (q : ℝ) / S := by
    have : Nat.sub S q = S - q := rfl
    rw [this, Nat.cast_sub hq_lt.le, sub_div, div_self S_pos.ne']
  set h1 := TM6.sub (TM6.const SN.one) y
  set h2 := TM6.invStep r y h1
  set h3 := TM6.invStep r y h2
  set h4 := TM6.invStep r y h3
  set h5 := TM6.invStep r y h4
  set h6 := TM6.invStep r y h5
  have h1V : h1.Valid x0 ((r : ℝ) / S) (fun x => 1 - yF x) := by
    simpa only [h1, SN.toReal_one] using TM6.valid_sub (TM6.valid_const SN.one x0 _) hyV
  have h2V := TM6.valid_invStep hr hyV h1V
  have h3V := TM6.valid_invStep hr hyV h2V
  have h4V := TM6.valid_invStep hr hyV h3V
  have h5V := TM6.valid_invStep hr hyV h4V
  have h6V := TM6.valid_invStep hr hyV h5V
  set q2 := nmulUp q q
  set q4 := nmulUp q2 q2
  set q7 := nmulUp (nmulUp q4 q2) q
  set rem := nsdivUp q7 (Nat.sub S q)
  have hq7_le : ((q : ℝ) / S) ^ 7 ≤ (q7 : ℝ) / S := by
    have h2' : ((q : ℝ) / S) ^ 2 ≤ (q2 : ℝ) / S := by simpa [sq] using le_nmulUp q q
    have h4' : ((q : ℝ) / S) ^ 4 ≤ (q4 : ℝ) / S := by
      calc ((q : ℝ) / S) ^ 4 = ((q : ℝ) / S) ^ 2 * ((q : ℝ) / S) ^ 2 := by ring
        _ ≤ (q2 : ℝ) / S * ((q2 : ℝ) / S) := mul_le_mul h2' h2' (by positivity) (by positivity)
        _ ≤ (q4 : ℝ) / S := le_nmulUp q2 q2
    have h6' : ((q : ℝ) / S) ^ 6 ≤ ((nmulUp q4 q2 : ℕ) : ℝ) / S := by
      calc ((q : ℝ) / S) ^ 6 = ((q : ℝ) / S) ^ 4 * ((q : ℝ) / S) ^ 2 := by ring
        _ ≤ (q4 : ℝ) / S * ((q2 : ℝ) / S) := mul_le_mul h4' h2' (by positivity) (by positivity)
        _ ≤ _ := le_nmulUp q4 q2
    calc ((q : ℝ) / S) ^ 7 = ((q : ℝ) / S) ^ 6 * ((q : ℝ) / S) := by ring
      _ ≤ _ * ((q : ℝ) / S) := mul_le_mul_of_nonneg_right h6' (by positivity)
      _ ≤ (q7 : ℝ) / S := le_nmulUp (nmulUp q4 q2) q
  have hrem_ge : ((q : ℝ) / S) ^ 7 / (1 - (q : ℝ) / S) ≤ (rem : ℝ) / S := by
    have hdiv := le_nsdivUp q7 h1q_pos
    rw [h1q_eq] at hdiv
    exact (div_le_div_of_nonneg_right hq7_le (sub_pos.mpr hq_Rlt).le).trans hdiv
  have haccV : (TM6.addErr h6 rem).Valid x0 ((r : ℝ) / S) (fun x => 1 / (1 + yF x)) := by
    refine TM6.valid_addErr h6V fun t ht => ?_
    have hy_abs : |yF (x0 + t)| ≤ (q : ℝ) / S := TM6.abs_valid_le hyV ht
    have hgeom := abs_inv_one_add_sub_geom_le hy_abs hq_Rlt
    have hhorner : (1 : ℝ) - yF (x0 + t) * (1 - yF (x0 + t) * (1 - yF (x0 + t) *
        (1 - yF (x0 + t) * (1 - yF (x0 + t) * (1 - yF (x0 + t)))))) =
        1 - yF (x0 + t) + yF (x0 + t) ^ 2 - yF (x0 + t) ^ 3 + yF (x0 + t) ^ 4 -
          yF (x0 + t) ^ 5 + yF (x0 + t) ^ 6 := by generalize yF (x0 + t) = z; ring
    rw [hhorner]
    exact hgeom.trans hrem_ge
  have hfin := TM6.valid_scaleErr hr hinv_err haccV
  intro t ht
  have hv := hfin t ht
  have hy_abs : |yF (x0 + t)| ≤ (q : ℝ) / S := TM6.abs_valid_le hyV ht
  have h1y_pos : 0 < 1 + yF (x0 + t) := by linarith [(abs_le.mp hy_abs).1, hq_Rlt]
  have hf_eq : (1 / ((c0 : ℝ) / S)) * (1 / (1 + yF (x0 + t))) = 1 / f (x0 + t) := by
    have hfx : f (x0 + t) = ((c0 : ℝ) / S) * (1 + yF (x0 + t)) := by
      unfold yF; field_simp [hc0_Rpos.ne', S_pos.ne']; ring
    rw [hfx]; field_simp [hc0_Rpos.ne', h1y_pos.ne']
  simpa only [TM6.invPos, hf_eq] using hv

/-! ### Part 4: Scaled Kernel, Rational-Slope Tangent, and `TM6` 3-Moment Quadrature -/

noncomputable def qKernelS (sh m0 d0 u : ℝ) : ℝ :=
  Real.exp (sh - (d0 / 2 + (u - m0) / d0) ^ 2 / 2) / (1 + Real.exp (-u))

theorem qKernelS_eq (sh m0 d0 u : ℝ) :
    qKernelS sh m0 d0 u = Real.exp sh * qKernel m0 d0 0 u := by
  unfold qKernelS qKernel
  rw [sub_eq_add_neg, Real.exp_add, mul_div_assoc, sub_zero]

theorem qKernelS_neg_eq (sh m0 d0 u : ℝ) :
    qKernelS sh m0 d0 u =
      Real.exp (sh - (d0 / 2 + (u - m0) / d0) ^ 2 / 2 + u) / (1 + Real.exp u) := by
  unfold qKernelS
  have hp1 : 0 < 1 + Real.exp (-u) := by positivity
  have hp2 : 0 < 1 + Real.exp u := by positivity
  rw [div_eq_div_iff hp1.ne' hp2.ne', Real.exp_add]
  have h1 : Real.exp u * (1 + Real.exp (-u)) = 1 + Real.exp u := by
    rw [mul_add, mul_one, ← Real.exp_add, add_neg_cancel, Real.exp_zero]; ring
  calc _ = Real.exp (sh - (d0 / 2 + (u - m0) / d0) ^ 2 / 2) * (Real.exp u * (1 + Real.exp (-u))) := by rw [h1]
    _ = _ := by ring

theorem qKernelS_cont (sh m0 d0 : ℝ) : Continuous (qKernelS sh m0 d0) := by
  have : qKernelS sh m0 d0 = fun u => Real.exp sh * qKernel m0 d0 0 u := funext (qKernelS_eq sh m0 d0)
  rw [this]; exact continuous_const.mul (qKernel_cont m0 d0 0)

/-- Rational-slope scaled tangent minorant: converts interval-certified `(massS, B, C)` into an
exact rational line `q' + sRat * (x - d) ≤ Binary.Q M d` for ALL `d ∈ [dLo, dHi]`. -/
theorem qTangent_agrees_scaled {M sh m0 d0 a uL uR massS B C dLo dHi secHi rMin x q q' sRat sErr : ℝ}
    (hm : Real.exp (m0 + a) ≤ M) (hd0 : 0 < d0) (hu : uL ≤ uR) (hmass : 0 < massS)
    (hI0 : massS = ∫ u in uL..uR, qKernelS sh m0 d0 u)
    (hI1 : massS * B = ∫ u in uL..uR, (u - m0) * qKernelS sh m0 d0 u)
    (hI2 : massS * C = ∫ u in uL..uR, (u - m0) ^ 2 * qKernelS sh m0 d0 u)
    (hdLo : 0 < dLo)
    (hsec_hi : qSecond B C a ≤ secHi)
    (hr0 : 0 ≤ rMin) (hrMin : rMin ≤ dLo ^ 2 / 4 - 1 - secHi / dLo ^ 2)
    (hcurv : dHi / 2 + 2 * secHi / dLo ^ 3 ≤ rMin * (rMin + 1) / dHi)
    (hx : x ∈ Icc dLo dHi)
    (hq0 : 0 ≤ q) (hq : q ≤ phi 0 * massS * (x * Real.exp (qExponent d0 B C a x - sh)))
    (hs : |q * qRate B C a x / x - sRat| ≤ sErr)
    (hq' : q' ≤ q - sErr * max (dHi - x) (x - dLo)) :
    ∀ d ∈ Icc dLo dHi, q' + sRat * (x - d) ≤ Binary.Q M d := by
  set mass := Real.exp (-sh) * massS
  have hmass_pos : 0 < mass := mul_pos (Real.exp_pos _) hmass
  have hI0' : mass = ∫ u in uL..uR, qKernel m0 d0 0 u := by
    have hrew : (fun u => qKernelS sh m0 d0 u) = fun u => Real.exp sh * qKernel m0 d0 0 u :=
      funext (qKernelS_eq sh m0 d0)
    rw [hrew, intervalIntegral.integral_const_mul] at hI0
    unfold mass; rw [hI0, ← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul]
  have hI1' : mass * B = ∫ u in uL..uR, (u - m0) * qKernel m0 d0 0 u := by
    have hrew : (fun u => (u - m0) * qKernelS sh m0 d0 u) =
        fun u => Real.exp sh * ((u - m0) * qKernel m0 d0 0 u) := by
      ext u; rw [qKernelS_eq]; ring
    rw [hrew, intervalIntegral.integral_const_mul] at hI1
    unfold mass; rw [mul_assoc, hI1, ← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul]
  have hI2' : mass * C = ∫ u in uL..uR, (u - m0) ^ 2 * qKernel m0 d0 0 u := by
    have hrew : (fun u => (u - m0) ^ 2 * qKernelS sh m0 d0 u) =
        fun u => Real.exp sh * ((u - m0) ^ 2 * qKernel m0 d0 0 u) := by
      ext u; rw [qKernelS_eq]; ring
    rw [hrew, intervalIntegral.integral_const_mul] at hI2
    unfold mass; rw [mul_assoc, hI2, ← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, one_mul]
  have hsec_nn : 0 ≤ qSecond B C a := qSecond_nonneg_of_int hu hmass_pos hI0' hI1' hI2' a
  have hq_unscaled : q ≤ phi 0 * mass * qCurve d0 B C a x := by
    refine hq.trans_eq ?_
    unfold mass qCurve
    rw [sub_eq_add_neg, Real.exp_add]; ring
  have hbase := qTangent_agrees hm hd0 hu hmass_pos hI0' hI1' hI2' hdLo hsec_nn hsec_hi hr0 hrMin
    hcurv hx hq0 hq_unscaled
  intro d hd_mem
  have hbd : |x - d| ≤ max (dHi - x) (x - dLo) := by
    rw [abs_le]; constructor <;> [linarith [le_max_left (dHi - x) (x - dLo), hd_mem.2];
      linarith [le_max_right (dHi - x) (x - dLo), hd_mem.1]]
  have hdiff : |(q * qRate B C a x / x - sRat) * (x - d)| ≤ sErr * max (dHi - x) (x - dLo) := by
    rw [abs_mul]
    exact mul_le_mul hs hbd (abs_nonneg _) ((abs_nonneg _).trans hs)
  have hdiff_ge := (abs_le.mp hdiff).1
  have hstep := hbase d hd_mem
  have hstep' : q + (q * qRate B C a x / x) * (x - d) ≤ Binary.Q M d := by
    refine le_trans (le_of_eq ?_) hstep; ring
  have halg : q' + sRat * (x - d) =
      (q' - (q - sErr * max (dHi - x) (x - dLo))) +
      (-((q * qRate B C a x / x - sRat) * (x - d)) - sErr * max (dHi - x) (x - dLo)) +
      (q + (q * qRate B C a x / x) * (x - d)) := by ring
  linarith only [hq', hdiff_ge, hstep', halg]

def R16 : ℕ := 1099511627776

theorem R16_eq : 16 * R16 = S := by decide

theorem R16_div_S : (R16 : ℝ) / S = 1 / 16 := by
  have : (16 : ℝ) * (R16 : ℝ) = (S : ℝ) := by exact_mod_cast R16_eq
  field_simp [S_pos.ne']; linarith

theorem R16_le_one : (R16 : ℝ) / S ≤ 1 := by rw [R16_div_S]; norm_num

def TM6.int16 (m : TM6) : SN × ℕ :=
  let t0 := m.c0
  let t2 := SN.divNatTrunc m.c2 768
  let t4 := SN.divNatTrunc m.c4 327680
  let t6 := SN.divNatTrunc m.c6 117440512
  let s := SN.add (SN.add (SN.add t0 t2) t4) t6
  let v := SN.divNatTrunc s 8
  let e := Nat.add (ndivUp (Nat.add m.err 3) 8) 1
  (v, e)

theorem TM6.int16_sound {m : TM6} {s0 : ℝ} {f : ℝ → ℝ}
    (hf : Continuous f) (hm : m.Valid s0 (1 / 16) f) :
    |(∫ x in (s0 - 1 / 16)..(s0 + 1 / 16), f x) - (TM6.int16 m).1.toReal| ≤
      ((TM6.int16 m).2 : ℝ) / S := by
  have hpoly_cont : Continuous m.poly := by unfold TM6.poly; fun_prop
  have hf_shift_cont : Continuous (fun t => f (s0 + t)) := hf.comp (continuous_const.add continuous_id)
  have hpoly_int : (∫ t in (-(1 / 16) : ℝ)..(1 / 16), m.poly t) =
      (m.c0.toReal + m.c2.toReal / 768 + m.c4.toReal / 327680 + m.c6.toReal / 117440512) / 8 := by
    unfold TM6.poly
    have hderiv : ∀ t ∈ uIcc (-(1 / 16) : ℝ) (1 / 16),
        HasDerivAt (fun t => m.c0.toReal * t + m.c1.toReal * t ^ 2 / 2 + m.c2.toReal * t ^ 3 / 3 +
            m.c3.toReal * t ^ 4 / 4 + m.c4.toReal * t ^ 5 / 5 + m.c5.toReal * t ^ 6 / 6 +
            m.c6.toReal * t ^ 7 / 7)
          (m.c0.toReal + m.c1.toReal * t + m.c2.toReal * t ^ 2 + m.c3.toReal * t ^ 3 +
           m.c4.toReal * t ^ 4 + m.c5.toReal * t ^ 5 + m.c6.toReal * t ^ 6) t := by
      intro t _
      have d0 := (hasDerivAt_id t).const_mul m.c0.toReal
      have d1 := ((hasDerivAt_pow 2 t).const_mul m.c1.toReal).div_const 2
      have d2 := ((hasDerivAt_pow 3 t).const_mul m.c2.toReal).div_const 3
      have d3 := ((hasDerivAt_pow 4 t).const_mul m.c3.toReal).div_const 4
      have d4 := ((hasDerivAt_pow 5 t).const_mul m.c4.toReal).div_const 5
      have d5 := ((hasDerivAt_pow 6 t).const_mul m.c5.toReal).div_const 6
      have d6 := ((hasDerivAt_pow 7 t).const_mul m.c6.toReal).div_const 7
      convert (((((d0.add d1).add d2).add d3).add d4).add d5).add d6 using 1
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv (hpoly_cont.intervalIntegrable _ _)]
    ring
  have hshift : (∫ x in (s0 - 1 / 16)..(s0 + 1 / 16), f x) =
      ∫ t in (-(1 / 16) : ℝ)..(1 / 16), f (s0 + t) := by
    have := intervalIntegral.integral_comp_add_left f s0 (a := -(1 / 16)) (b := 1 / 16)
    simp only [sub_eq_add_neg] at this ⊢; exact this.symm
  rw [hshift]
  have herr : |(∫ t in (-(1 / 16) : ℝ)..(1 / 16), f (s0 + t)) -
      (∫ t in (-(1 / 16) : ℝ)..(1 / 16), m.poly t)| ≤ ((m.err : ℝ) / S) / 8 := by
    rw [← intervalIntegral.integral_sub (hf_shift_cont.intervalIntegrable _ _) (hpoly_cont.intervalIntegrable _ _)]
    have hle := intervalIntegral.abs_integral_le_integral_abs (μ := volume) (a := -(1 / 16 : ℝ)) (b := 1 / 16) (by norm_num)
      (f := fun t => f (s0 + t) - m.poly t)
    refine hle.trans ?_
    have hmono := intervalIntegral.integral_mono_on (μ := volume) (by norm_num : -(1 / 16 : ℝ) ≤ 1 / 16)
      ((hf_shift_cont.sub hpoly_cont).abs.intervalIntegrable _ _)
      (continuous_const.intervalIntegrable _ _)
      (fun t ht => hm t (abs_le.mpr ht))
    refine hmono.trans ?_
    rw [intervalIntegral.integral_const, smul_eq_mul]; linarith
  rw [hpoly_int] at herr
  set t2 := SN.divNatTrunc m.c2 768
  set t4 := SN.divNatTrunc m.c4 327680
  set t6 := SN.divNatTrunc m.c6 117440512
  set s := SN.add (SN.add (SN.add m.c0 t2) t4) t6
  have hs_diff : |(m.c0.toReal + m.c2.toReal / 768 + m.c4.toReal / 327680 + m.c6.toReal / 117440512) - s.toReal| ≤
      3 / (S : ℝ) := by
    simp only [s, SN.toReal_add]
    have e2 : |m.c2.toReal / 768 - t2.toReal| ≤ 1 / S := by
      simpa using SN.abs_divNatTrunc_sub m.c2 (by decide : 0 < 768)
    have e4 : |m.c4.toReal / 327680 - t4.toReal| ≤ 1 / S := by
      simpa using SN.abs_divNatTrunc_sub m.c4 (by decide : 0 < 327680)
    have e6 : |m.c6.toReal / 117440512 - t6.toReal| ≤ 1 / S := by
      simpa using SN.abs_divNatTrunc_sub m.c6 (by decide : 0 < 117440512)
    rw [show m.c0.toReal + m.c2.toReal / 768 + m.c4.toReal / 327680 + m.c6.toReal / 117440512 -
        (m.c0.toReal + t2.toReal + t4.toReal + t6.toReal) =
        (m.c2.toReal / 768 - t2.toReal) + (m.c4.toReal / 327680 - t4.toReal) +
        (m.c6.toReal / 117440512 - t6.toReal) by ring]
    have := abs_add_le ((m.c2.toReal / 768 - t2.toReal) + (m.c4.toReal / 327680 - t4.toReal))
      (m.c6.toReal / 117440512 - t6.toReal)
    have := abs_add_le (m.c2.toReal / 768 - t2.toReal) (m.c4.toReal / 327680 - t4.toReal)
    have h3s : (3 : ℝ) / S = 1 / S + 1 / S + 1 / S := by ring
    linarith
  have hv_diff : |s.toReal / 8 - (SN.divNatTrunc s 8).toReal| ≤ 1 / (S : ℝ) := by
    simpa using SN.abs_divNatTrunc_sub s (by decide : 0 < 8)
  have h8 : |((m.c0.toReal + m.c2.toReal / 768 + m.c4.toReal / 327680 + m.c6.toReal / 117440512) / 8) -
      (SN.divNatTrunc s 8).toReal| ≤ (3 / (S : ℝ)) / 8 + 1 / (S : ℝ) := by
    have hsplit : (m.c0.toReal + m.c2.toReal / 768 + m.c4.toReal / 327680 + m.c6.toReal / 117440512) / 8 -
        (SN.divNatTrunc s 8).toReal =
        ((m.c0.toReal + m.c2.toReal / 768 + m.c4.toReal / 327680 + m.c6.toReal / 117440512) - s.toReal) / 8 +
        (s.toReal / 8 - (SN.divNatTrunc s 8).toReal) := by ring
    rw [hsplit]
    have hdiv : |((m.c0.toReal + m.c2.toReal / 768 + m.c4.toReal / 327680 + m.c6.toReal / 117440512) - s.toReal) / 8| ≤
        (3 / (S : ℝ)) / 8 := by
      rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 8)]
      exact div_le_div_of_nonneg_right hs_diff (by norm_num)
    exact (abs_add_le _ _).trans (add_le_add hdiv hv_diff)
  have hcomb : ((m.err : ℝ) / S) / 8 + (3 / (S : ℝ)) / 8 + 1 / (S : ℝ) ≤
      ((TM6.int16 m).2 : ℝ) / S := by
    simp only [TM6.int16, Nat.add_eq, Nat.cast_add, add_div]
    have hnd := le_ndivUp (Nat.add m.err 3) (by decide : 0 < 8)
    simp only [Nat.add_eq, Nat.cast_add, add_div] at hnd
    norm_num at hnd ⊢; linarith
  have htr : |(∫ t in (-(1 / 16) : ℝ)..(1 / 16), f (s0 + t)) - (TM6.int16 m).1.toReal| ≤
      |(∫ t in (-(1 / 16) : ℝ)..(1 / 16), f (s0 + t)) - (∫ t in (-(1 / 16) : ℝ)..(1 / 16), m.poly t)| +
      |(∫ t in (-(1 / 16) : ℝ)..(1 / 16), m.poly t) - (TM6.int16 m).1.toReal| := by
    simpa [sub_add_sub_cancel] using abs_add_le
      ((∫ t in (-(1 / 16) : ℝ)..(1 / 16), f (s0 + t)) - (∫ t in (-(1 / 16) : ℝ)..(1 / 16), m.poly t))
      ((∫ t in (-(1 / 16) : ℝ)..(1 / 16), m.poly t) - (TM6.int16 m).1.toReal)
  rw [hpoly_int] at htr
  have heq_v : (TM6.int16 m).1 = SN.divNatTrunc s 8 := rfl
  rw [heq_v] at htr ⊢
  linarith

/-- Side-condition check for `TM6.exp` on radius `r`. -/
def tm6ExpOk (r : ℕ) (a : TM6) : Bool :=
  let g : TM6 := ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩
  Nat.blt 0 (expNegDn (TM6.bound g r)) && (a.c0.neg || Nat.blt 0 (expNegDn a.c0.mag))

/-- Side-condition check for `TM6.invPos` on radius `r`. -/
def tm6InvOk (r : ℕ) (a : TM6) : Bool :=
  let c0 := a.c0.mag
  let g : TM6 := ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩
  let invC0 := nsdivDn S c0
  let invRad := Nat.sub (nsdivUp S c0) invC0
  (!a.c0.neg) && Nat.blt 0 c0 && Nat.blt (TM6.bound (TM6.scaleErr (SN.pos invC0) invRad r g) r) S

structure QAcc where
  ok : Bool
  i0 : SN
  e0 : ℕ
  i1 : SN
  e1 : ℕ
  i2 : SN
  e2 : ℕ
  deriving DecidableEq

def QAcc.zero : QAcc := ⟨true, SN.zero, 0, SN.zero, 0, SN.zero, 0⟩

def QAcc.add (a b : QAcc) : QAcc :=
  ⟨a.ok && b.ok, SN.add a.i0 b.i0, Nat.add a.e0 b.e0,
   SN.add a.i1 b.i1, Nat.add a.e1 b.e1, SN.add a.i2 b.i2, Nat.add a.e2 b.e2⟩

def qSubEval (sh : ℕ) (m0 : SN) (d0 : ℕ) (negBranch : Bool) (u0 : SN) : QAcc :=
  let invD0 := nsdivDn S d0
  let invRad := Nat.sub (nsdivUp S d0) invD0
  let uTM : TM6 := ⟨u0, SN.one, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 0⟩
  let vTM : TM6 := ⟨SN.sub u0 m0, SN.one, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 0⟩
  let halfD0 : TM6 := ⟨SN.divNatTrunc (SN.pos d0) 2, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 1⟩
  let zTM := TM6.add halfD0 (TM6.scaleErr (SN.pos invD0) invRad R16 vTM)
  let z2TM := TM6.mul R16 zTM zTM
  let ePos := TM6.sub (TM6.const (SN.pos (Nat.mul sh S))) (TM6.divNat z2TM 2)
  let eTM := if negBranch then TM6.add ePos uTM else ePos
  let dArg : TM6 := if negBranch then uTM
    else ⟨SN.sub SN.zero u0, SN.sub SN.zero SN.one, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 0⟩
  let dTM := TM6.add (TM6.const SN.one) (TM6.exp R16 dArg)
  let ok := tm6ExpOk R16 eTM && tm6ExpOk R16 dArg && tm6InvOk R16 dTM
  let kTM := TM6.mul R16 (TM6.exp R16 eTM) (TM6.invPos R16 dTM)
  let k1TM := TM6.mul R16 kTM vTM
  let k2TM := TM6.mul R16 k1TM vTM
  let (v0, er0) := TM6.int16 kTM
  let (v1, er1) := TM6.int16 k1TM
  let (v2, er2) := TM6.int16 k2TM
  ⟨ok, v0, er0, v1, er1, v2, er2⟩

theorem qSubEval_sound {sh : ℕ} {m0 : SN} {d0 : ℕ} (hd0 : 0 < d0) (negBranch : Bool) (u0 : SN)
    (hok : (qSubEval sh m0 d0 negBranch u0).ok = true) :
    let d0R : ℝ := (d0 : ℝ) / S
    let a := qSubEval sh m0 d0 negBranch u0
    |(∫ u in (u0.toReal - 1 / 16)..(u0.toReal + 1 / 16), qKernelS sh m0.toReal d0R u) - a.i0.toReal| ≤
      (a.e0 : ℝ) / S ∧
    |(∫ u in (u0.toReal - 1 / 16)..(u0.toReal + 1 / 16), (u - m0.toReal) * qKernelS sh m0.toReal d0R u) - a.i1.toReal| ≤
      (a.e1 : ℝ) / S ∧
    |(∫ u in (u0.toReal - 1 / 16)..(u0.toReal + 1 / 16), (u - m0.toReal) ^ 2 * qKernelS sh m0.toReal d0R u) - a.i2.toReal| ≤
      (a.e2 : ℝ) / S := by
  dsimp only
  set d0R : ℝ := (d0 : ℝ) / S
  have hd0R : 0 < d0R := div_pos (Nat.cast_pos.mpr hd0) S_pos
  set invD0 := nsdivDn S d0
  set invD0Up := nsdivUp S d0
  set invRad := Nat.sub invD0Up invD0
  have hinv_lo : (invD0 : ℝ) / S ≤ 1 / d0R := by
    have h1 := nsdivDn_le S hd0; rwa [div_self S_pos.ne'] at h1
  have hinv_hi : 1 / d0R ≤ (invD0Up : ℝ) / S := by
    have h1 := le_nsdivUp S hd0; rwa [div_self S_pos.ne'] at h1
  have hinv_le : invD0 ≤ invD0Up := by
    have hR : (invD0 : ℝ) / S ≤ (invD0Up : ℝ) / S := hinv_lo.trans hinv_hi
    exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp hR
  have hinv_err : |(1 / d0R) - (SN.pos invD0).toReal| ≤ (invRad : ℝ) / S := by
    rw [SN.toReal_pos, abs_of_nonneg (sub_nonneg.mpr hinv_lo)]
    have hsub : (invRad : ℝ) / S = (invD0Up : ℝ) / S - (invD0 : ℝ) / S := by
      change ((invD0Up - invD0 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hinv_le, sub_div]
    rw [hsub]; linarith only [hinv_hi]
  set uTM : TM6 := ⟨u0, SN.one, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 0⟩
  set vTM : TM6 := ⟨SN.sub u0 m0, SN.one, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 0⟩
  set halfD0 : TM6 := ⟨SN.divNatTrunc (SN.pos d0) 2, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 1⟩
  have huV : uTM.Valid u0.toReal ((R16 : ℝ) / S) (fun u => u) := by
    intro t _
    have hp : uTM.poly t = u0.toReal + t := by
      unfold TM6.poly uTM; simp only [SN.toReal_one, SN.toReal_zero]; ring
    rw [hp, sub_self, abs_zero]; positivity
  have hvV : vTM.Valid u0.toReal ((R16 : ℝ) / S) (fun u => u - m0.toReal) := by
    intro t _
    have hp : vTM.poly t = (u0.toReal - m0.toReal) + t := by
      unfold TM6.poly vTM; simp only [SN.toReal_sub, SN.toReal_one, SN.toReal_zero]; ring
    rw [hp, show u0.toReal + t - m0.toReal - (u0.toReal - m0.toReal + t) = 0 by ring, abs_zero]; positivity
  have hhdV : halfD0.Valid u0.toReal ((R16 : ℝ) / S) (fun _ => d0R / 2) := by
    intro t _
    have hp : halfD0.poly t = (SN.divNatTrunc (SN.pos d0) 2).toReal := by
      unfold TM6.poly halfD0; simp only [SN.toReal_zero]; ring
    rw [hp]
    have h1 := SN.abs_divNatTrunc_sub (SN.pos d0) (by decide : 0 < 2)
    rw [SN.toReal_pos] at h1
    simpa only [halfD0, Nat.cast_one] using h1
  set zTM := TM6.add halfD0 (TM6.scaleErr (SN.pos invD0) invRad R16 vTM)
  have hzV : zTM.Valid u0.toReal ((R16 : ℝ) / S) (fun u => d0R / 2 + (u - m0.toReal) / d0R) := by
    have h1 := TM6.valid_add hhdV (TM6.valid_scaleErr R16_le_one hinv_err hvV)
    convert h1 using 1; ext u; ring
  set z2TM := TM6.mul R16 zTM zTM
  have hz2V : z2TM.Valid u0.toReal ((R16 : ℝ) / S) (fun u => (d0R / 2 + (u - m0.toReal) / d0R) ^ 2) := by
    have h1 := TM6.valid_mul R16_le_one hzV hzV
    convert h1 using 1; ext u; ring
  set ePos := TM6.sub (TM6.const (SN.pos (Nat.mul sh S))) (TM6.divNat z2TM 2)
  have hshR : (SN.pos (Nat.mul sh S)).toReal = (sh : ℝ) := by
    rw [SN.toReal_pos, Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']
  have hePosV : ePos.Valid u0.toReal ((R16 : ℝ) / S)
      (fun u => (sh : ℝ) - (d0R / 2 + (u - m0.toReal) / d0R) ^ 2 / 2) := by
    have h1 := TM6.valid_sub (TM6.valid_const (SN.pos (Nat.mul sh S)) u0.toReal _)
      (TM6.valid_divNat (by decide : 0 < 2) R16_le_one hz2V)
    convert h1 using 1; ext u; rw [hshR]; norm_num
  set eTM := if negBranch then TM6.add ePos uTM else ePos
  set dArg : TM6 := if negBranch then uTM
    else ⟨SN.sub SN.zero u0, SN.sub SN.zero SN.one, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 0⟩
  set dTM := TM6.add (TM6.const SN.one) (TM6.exp R16 dArg)
  have hok_all : tm6ExpOk R16 eTM = true ∧ tm6ExpOk R16 dArg = true ∧ tm6InvOk R16 dTM = true := by
    unfold qSubEval at hok; dsimp only at hok
    simp only [Bool.and_eq_true] at hok
    exact ⟨hok.1.1, hok.1.2, hok.2⟩
  have hExpHyp : ∀ a : TM6, tm6ExpOk R16 a = true →
      0 < expNegDn (TM6.bound ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩ R16) ∧
      (a.c0.neg = false → 0 < expNegDn a.c0.mag) := by
    intro a h
    unfold tm6ExpOk at h
    simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.blt_eq] at h
    refine ⟨h.1, fun hneg => ?_⟩
    rcases h.2 with ht | hp
    · exact absurd (hneg.symm.trans ht) (by decide)
    · exact hp
  have hInvHyp : ∀ a : TM6, tm6InvOk R16 a = true →
      a.c0.neg = false ∧ 0 < a.c0.mag ∧
      TM6.bound (TM6.scaleErr (SN.pos (nsdivDn S a.c0.mag))
        (Nat.sub (nsdivUp S a.c0.mag) (nsdivDn S a.c0.mag)) R16
        ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩) R16 < S := by
    intro a h
    unfold tm6InvOk at h
    simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq] at h
    exact ⟨h.1.1, h.1.2, h.2⟩
  have ⟨heB, heC0⟩ := hExpHyp eTM hok_all.1
  have ⟨hdB, hdC0⟩ := hExpHyp dArg hok_all.2.1
  have ⟨hiNeg, hiPos, hiQ⟩ := hInvHyp dTM hok_all.2.2
  have hkV : (TM6.mul R16 (TM6.exp R16 eTM) (TM6.invPos R16 dTM)).Valid u0.toReal (1 / 16)
      (qKernelS sh m0.toReal d0R) := by
    rw [← R16_div_S]
    cases negBranch
    · have heV : eTM.Valid u0.toReal ((R16 : ℝ) / S)
          (fun u => (sh : ℝ) - (d0R / 2 + (u - m0.toReal) / d0R) ^ 2 / 2) := hePosV
      have hdArgV : dArg.Valid u0.toReal ((R16 : ℝ) / S) (fun u => -u) := by
        intro t _
        have hp : dArg.poly t = -u0.toReal - t := by
          unfold TM6.poly dArg; simp only [Bool.false_eq_true, ↓reduceIte, SN.toReal_sub, SN.toReal_zero, SN.toReal_one]; ring
        rw [hp, show -(u0.toReal + t) - (-u0.toReal - t) = 0 by ring, abs_zero]; positivity
      have hdV := TM6.valid_add (TM6.valid_const SN.one u0.toReal _)
        (TM6.valid_exp R16_le_one hdB hdC0 hdArgV)
      have hnumV := TM6.valid_exp R16_le_one heB heC0 heV
      have hdenV := TM6.valid_invPos R16_le_one hiNeg hiPos hiQ hdV
      have hmul := TM6.valid_mul R16_le_one hnumV hdenV
      convert hmul using 1; ext u; simp only [qKernelS, SN.toReal_one]; ring
    · have heV : eTM.Valid u0.toReal ((R16 : ℝ) / S)
          (fun u => (sh : ℝ) - (d0R / 2 + (u - m0.toReal) / d0R) ^ 2 / 2 + u) :=
        TM6.valid_add hePosV huV
      have hdArgV : dArg.Valid u0.toReal ((R16 : ℝ) / S) (fun u => u) := huV
      have hdV := TM6.valid_add (TM6.valid_const SN.one u0.toReal _)
        (TM6.valid_exp R16_le_one hdB hdC0 hdArgV)
      have hnumV := TM6.valid_exp R16_le_one heB heC0 heV
      have hdenV := TM6.valid_invPos R16_le_one hiNeg hiPos hiQ hdV
      have hmul := TM6.valid_mul R16_le_one hnumV hdenV
      convert hmul using 1; ext u; rw [qKernelS_neg_eq]; simp only [SN.toReal_one]; ring
  have hk1V : (TM6.mul R16 (TM6.mul R16 (TM6.exp R16 eTM) (TM6.invPos R16 dTM)) vTM).Valid u0.toReal (1 / 16)
      (fun u => (u - m0.toReal) * qKernelS sh m0.toReal d0R u) := by
    rw [← R16_div_S] at hkV ⊢
    have h1 := TM6.valid_mul R16_le_one hkV hvV
    convert h1 using 1; ext u; ring
  have hk2V : (TM6.mul R16 (TM6.mul R16 (TM6.mul R16 (TM6.exp R16 eTM) (TM6.invPos R16 dTM)) vTM) vTM).Valid
      u0.toReal (1 / 16) (fun u => (u - m0.toReal) ^ 2 * qKernelS sh m0.toReal d0R u) := by
    rw [← R16_div_S] at hk1V ⊢
    have h1 := TM6.valid_mul R16_le_one hk1V hvV
    convert h1 using 1; ext u; ring
  have hc0 := qKernelS_cont sh m0.toReal d0R
  have hc1 : Continuous (fun u => (u - m0.toReal) * qKernelS sh m0.toReal d0R u) := by fun_prop
  have hc2 : Continuous (fun u => (u - m0.toReal) ^ 2 * qKernelS sh m0.toReal d0R u) := by fun_prop
  exact ⟨TM6.int16_sound hc0 hkV, TM6.int16_sound hc1 hk1V, TM6.int16_sound hc2 hk2V⟩

/-- Pattern-matched `O(N)` range accumulator on `[lo/8, (lo+n)/8]` (positive) or `[-(lo+n)/8, -lo/8]` (negative). -/
def qSumRangeAux (sh : ℕ) (m0 : SN) (d0 : ℕ) (negBranch : Bool) (lo : ℕ) : ℕ → QAcc → QAcc
  | 0, acc => acc
  | n + 1, acc =>
    let k := Nat.add lo n
    let mag := Nat.mul (Nat.add (Nat.mul 2 k) 1) R16
    let u0 := if negBranch then SN.negOf mag else SN.pos mag
    let sub := qSubEval sh m0 d0 negBranch u0
    qSumRangeAux sh m0 d0 negBranch lo n (QAcc.add acc sub)

def qSumRange (sh : ℕ) (m0 : SN) (d0 : ℕ) (negBranch : Bool) (lo n : ℕ) : QAcc :=
  qSumRangeAux sh m0 d0 negBranch lo n QAcc.zero

def QAcc.ValidOn (sh : ℕ) (m0 : SN) (d0 : ℕ) (uL uR : ℝ) (a : QAcc) : Prop :=
  let d0R : ℝ := (d0 : ℝ) / S
  |(∫ u in uL..uR, qKernelS sh m0.toReal d0R u) - a.i0.toReal| ≤ (a.e0 : ℝ) / S ∧
  |(∫ u in uL..uR, (u - m0.toReal) * qKernelS sh m0.toReal d0R u) - a.i1.toReal| ≤ (a.e1 : ℝ) / S ∧
  |(∫ u in uL..uR, (u - m0.toReal) ^ 2 * qKernelS sh m0.toReal d0R u) - a.i2.toReal| ≤ (a.e2 : ℝ) / S

theorem QAcc.valid_add {sh : ℕ} {m0 : SN} {d0 : ℕ} {uL uM uR : ℝ} {a b : QAcc}
    (ha : a.ValidOn sh m0 d0 uL uM) (hb : b.ValidOn sh m0 d0 uM uR) :
    (QAcc.add a b).ValidOn sh m0 d0 uL uR := by
  set d0R : ℝ := (d0 : ℝ) / S
  have hc0 := qKernelS_cont sh m0.toReal d0R
  have hc1 : Continuous (fun u => (u - m0.toReal) * qKernelS sh m0.toReal d0R u) := by fun_prop
  have hc2 : Continuous (fun u => (u - m0.toReal) ^ 2 * qKernelS sh m0.toReal d0R u) := by fun_prop
  have hstep : ∀ {f : ℝ → ℝ} (_ : Continuous f) {v1 v2 : SN} {e1 e2 : ℕ},
      |(∫ u in uL..uM, f u) - v1.toReal| ≤ (e1 : ℝ) / S →
      |(∫ u in uM..uR, f u) - v2.toReal| ≤ (e2 : ℝ) / S →
      |(∫ u in uL..uR, f u) - (SN.add v1 v2).toReal| ≤ ((Nat.add e1 e2 : ℕ) : ℝ) / S := by
    intro f hf v1 v2 e1 e2 h1 h2
    rw [← intervalIntegral.integral_add_adjacent_intervals (hf.intervalIntegrable uL uM)
      (hf.intervalIntegrable uM uR), SN.toReal_add, Nat.add_eq, Nat.cast_add, add_div]
    rw [show (∫ u in uL..uM, f u) + (∫ u in uM..uR, f u) - (v1.toReal + v2.toReal) =
        ((∫ u in uL..uM, f u) - v1.toReal) + ((∫ u in uM..uR, f u) - v2.toReal) by ring]
    exact (abs_add_le _ _).trans (add_le_add h1 h2)
  exact ⟨hstep hc0 ha.1 hb.1, hstep hc1 ha.2.1 hb.2.1, hstep hc2 ha.2.2 hb.2.2⟩

theorem QAcc.add_comm_valid {sh : ℕ} {m0 : SN} {d0 : ℕ} {uL uR : ℝ} {a b : QAcc} :
    (QAcc.add a b).ValidOn sh m0 d0 uL uR ↔ (QAcc.add b a).ValidOn sh m0 d0 uL uR := by
  unfold QAcc.ValidOn QAcc.add
  simp only [SN.toReal_add, Nat.add_eq, Nat.cast_add, add_comm]

theorem QAcc.add_zero_left (a : QAcc) :
    (QAcc.add QAcc.zero a).i0.toReal = a.i0.toReal ∧
    (QAcc.add QAcc.zero a).e0 = a.e0 ∧
    (QAcc.add QAcc.zero a).i1.toReal = a.i1.toReal ∧
    (QAcc.add QAcc.zero a).e1 = a.e1 ∧
    (QAcc.add QAcc.zero a).i2.toReal = a.i2.toReal ∧
    (QAcc.add QAcc.zero a).e2 = a.e2 := by
  simp [QAcc.add, QAcc.zero, SN.toReal_add, SN.toReal_zero]

private theorem qSumRangeAux_ok_inv (sh : ℕ) (m0 : SN) (d0 : ℕ) (negBranch : Bool) (lo : ℕ) :
    ∀ n acc, (qSumRangeAux sh m0 d0 negBranch lo n acc).ok = true → acc.ok = true := by
  intro n
  induction n with
  | zero => intro acc h; exact h
  | succ n ih =>
    intro acc h
    have h1 := ih _ h
    simp only [QAcc.add, Bool.and_eq_true] at h1
    exact h1.1

private theorem qSumRangeAux_pos_sound {sh : ℕ} {m0 : SN} {d0 : ℕ} (hd0 : 0 < d0) (lo : ℕ) :
    ∀ (m : ℕ) (acc : QAcc) (uR : ℝ),
      (qSumRangeAux sh m0 d0 false lo m acc).ok = true →
      acc.ValidOn sh m0 d0 (((lo + m : ℕ) : ℝ) / 8) uR →
      (qSumRangeAux sh m0 d0 false lo m acc).ValidOn sh m0 d0 ((lo : ℝ) / 8) uR
  | 0, acc, _, _, hacc => by simpa using hacc
  | m + 1, acc, uR, hok, hacc => by
    dsimp only [qSumRangeAux, Bool.false_eq_true, ↓reduceIte] at hok ⊢
    set mag := Nat.mul (Nat.add (Nat.mul 2 (Nat.add lo m)) 1) R16
    set sub := qSubEval sh m0 d0 false (SN.pos mag)
    have hacc_sub_ok : (QAcc.add acc sub).ok = true := qSumRangeAux_ok_inv sh m0 d0 false lo m _ hok
    have hsub_ok : sub.ok = true := by
      simp only [QAcc.add, Bool.and_eq_true] at hacc_sub_ok; exact hacc_sub_ok.2
    have hsub := qSubEval_sound hd0 false (SN.pos mag) hsub_ok
    have hu0 : (SN.pos mag).toReal = (2 * ((lo + m : ℕ) : ℝ) + 1) / 16 := by
      rw [SN.toReal_pos]
      have hmag : (mag : ℝ) = (2 * ((lo + m : ℕ) : ℝ) + 1) * (R16 : ℝ) := by
        unfold mag; simp only [Nat.mul_eq, Nat.add_eq, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one]
      rw [hmag, mul_div_assoc, R16_div_S]; ring
    have hlo_eq : (SN.pos mag).toReal - 1 / 16 = (((lo + m : ℕ) : ℝ) / 8) := by rw [hu0]; ring
    have hhi_eq : (SN.pos mag).toReal + 1 / 16 = (((lo + (m + 1) : ℕ) : ℝ) / 8) := by
      rw [hu0]; push_cast; ring
    have hsubV : sub.ValidOn sh m0 d0 (((lo + m : ℕ) : ℝ) / 8) (((lo + (m + 1) : ℕ) : ℝ) / 8) := by
      unfold QAcc.ValidOn; rw [← hlo_eq, ← hhi_eq]; exact hsub
    have hcomb : (QAcc.add acc sub).ValidOn sh m0 d0 (((lo + m : ℕ) : ℝ) / 8) uR :=
      QAcc.add_comm_valid.mpr (QAcc.valid_add hsubV hacc)
    exact qSumRangeAux_pos_sound hd0 lo m (QAcc.add acc sub) uR hok hcomb

theorem qSumRange_pos_sound {sh : ℕ} {m0 : SN} {d0 : ℕ} (hd0 : 0 < d0) (lo n : ℕ)
    (hok : (qSumRange sh m0 d0 false lo n).ok = true) :
    (qSumRange sh m0 d0 false lo n).ValidOn sh m0 d0 ((lo : ℝ) / 8) (((lo + n : ℕ) : ℝ) / 8) := by
  have hzero : QAcc.zero.ValidOn sh m0 d0 (((lo + n : ℕ) : ℝ) / 8) (((lo + n : ℕ) : ℝ) / 8) := by
    unfold QAcc.ValidOn QAcc.zero
    simp [SN.toReal_zero, intervalIntegral.integral_same]
  exact qSumRangeAux_pos_sound hd0 lo n QAcc.zero (((lo + n : ℕ) : ℝ) / 8) hok hzero

private theorem qSumRangeAux_neg_sound {sh : ℕ} {m0 : SN} {d0 : ℕ} (hd0 : 0 < d0) (lo : ℕ) :
    ∀ (m : ℕ) (acc : QAcc) (uL : ℝ),
      (qSumRangeAux sh m0 d0 true lo m acc).ok = true →
      acc.ValidOn sh m0 d0 uL (-(((lo + m : ℕ) : ℝ) / 8)) →
      (qSumRangeAux sh m0 d0 true lo m acc).ValidOn sh m0 d0 uL (-((lo : ℝ) / 8))
  | 0, acc, _, _, hacc => by simpa using hacc
  | m + 1, acc, uL, hok, hacc => by
    dsimp only [qSumRangeAux, ↓reduceIte] at hok ⊢
    set mag := Nat.mul (Nat.add (Nat.mul 2 (Nat.add lo m)) 1) R16
    set sub := qSubEval sh m0 d0 true (SN.negOf mag)
    have hacc_sub_ok : (QAcc.add acc sub).ok = true := qSumRangeAux_ok_inv sh m0 d0 true lo m _ hok
    have hsub_ok : sub.ok = true := by
      simp only [QAcc.add, Bool.and_eq_true] at hacc_sub_ok; exact hacc_sub_ok.2
    have hsub := qSubEval_sound hd0 true (SN.negOf mag) hsub_ok
    have hu0 : (SN.negOf mag).toReal = -((2 * ((lo + m : ℕ) : ℝ) + 1) / 16) := by
      rw [SN.toReal_negOf]
      have hmag : (mag : ℝ) = (2 * ((lo + m : ℕ) : ℝ) + 1) * (R16 : ℝ) := by
        unfold mag; simp only [Nat.mul_eq, Nat.add_eq, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one]
      rw [hmag, mul_div_assoc, R16_div_S]; ring
    have hlo_eq : (SN.negOf mag).toReal - 1 / 16 = -(((lo + (m + 1) : ℕ) : ℝ) / 8) := by
      rw [hu0]; push_cast; ring
    have hhi_eq : (SN.negOf mag).toReal + 1 / 16 = -(((lo + m : ℕ) : ℝ) / 8) := by rw [hu0]; ring
    have hsubV : sub.ValidOn sh m0 d0 (-(((lo + (m + 1) : ℕ) : ℝ) / 8)) (-(((lo + m : ℕ) : ℝ) / 8)) := by
      unfold QAcc.ValidOn; rw [← hlo_eq, ← hhi_eq]; exact hsub
    have hcomb : (QAcc.add acc sub).ValidOn sh m0 d0 uL (-(((lo + m : ℕ) : ℝ) / 8)) :=
      QAcc.valid_add hacc hsubV
    exact qSumRangeAux_neg_sound hd0 lo m (QAcc.add acc sub) uL hok hcomb

theorem qSumRange_neg_sound {sh : ℕ} {m0 : SN} {d0 : ℕ} (hd0 : 0 < d0) (lo n : ℕ)
    (hok : (qSumRange sh m0 d0 true lo n).ok = true) :
    (qSumRange sh m0 d0 true lo n).ValidOn sh m0 d0 (-(((lo + n : ℕ) : ℝ) / 8)) (-((lo : ℝ) / 8)) := by
  have hzero : QAcc.zero.ValidOn sh m0 d0 (-(((lo + n : ℕ) : ℝ) / 8)) (-(((lo + n : ℕ) : ℝ) / 8)) := by
    unfold QAcc.ValidOn QAcc.zero
    simp [SN.toReal_zero, intervalIntegral.integral_same]
  exact qSumRangeAux_neg_sound hd0 lo n QAcc.zero (-(((lo + n : ℕ) : ℝ) / 8)) hok hzero

/-- Combined 3-moment enclosure over `[-nNeg / 8, nPos / 8]`. -/
def qEvalBox (sh : ℕ) (m0 : SN) (d0 nNeg nPos : ℕ) : QAcc :=
  QAcc.add (qSumRange sh m0 d0 true 0 nNeg) (qSumRange sh m0 d0 false 0 nPos)

theorem qEvalBox_sound {sh : ℕ} {m0 : SN} {d0 nNeg nPos : ℕ} (hd0 : 0 < d0)
    (hok : (qEvalBox sh m0 d0 nNeg nPos).ok = true) :
    (qEvalBox sh m0 d0 nNeg nPos).ValidOn sh m0 d0 (-((nNeg : ℝ) / 8)) ((nPos : ℝ) / 8) := by
  unfold qEvalBox at hok ⊢
  have hboth : (qSumRange sh m0 d0 true 0 nNeg).ok = true ∧
      (qSumRange sh m0 d0 false 0 nPos).ok = true := by
    simp only [QAcc.add, Bool.and_eq_true] at hok; exact hok
  have hneg := qSumRange_neg_sound hd0 0 nNeg hboth.1
  have hpos := qSumRange_pos_sound hd0 0 nPos hboth.2
  simp only [Nat.zero_add, Nat.cast_zero, zero_div, neg_zero] at hneg hpos
  exact QAcc.valid_add hneg hpos

end Witsenhausen.Anchor.Discharge.BinaryQCore
