import Discharge.Normal
import Discharge.Fix
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Series

/-! The terminal exclusion. In the coordinate y = 32 + d(z-d/2) - a the
logistic denominator is independent of both d and the log-odds shift a.
One quadrature at (8.805, 0) supplies three moments. An exponential tangent
transports them to every shift and distance, with no sampling in distance. -/

open MeasureTheory ProbabilityTheory Set Real

namespace Witsenhausen.Anchor.Discharge.CoreExclusion

open Fix

private def node (i : ℕ) := 2*i+1

/- At the midpoint n/128 the reference Gaussian coordinate is
(541121 + 625*n)/704400. The reciprocal of the integrand is a sum
of two exponentials. Rounding both upwards gives a lower weight. -/
private def energy (n : ℕ) :=
    cdiv (N1*(541121 + 625*n)^2) (2*704400^2)

private def weight (n : ℕ) : ℤ :=
    let b : ℤ := energy n
    divDn one (expUpN b + expUpN (b + 21530636695110 - n*8589934592))

private structure Totals where
    mass : ℤ
    first : ℤ
    second : ℤ
    deriving DecidableEq

private def totals : ℕ → Totals
    | 0 => ⟨0, 0, 0⟩
    | i+1 =>
        let t := totals i
        let n : ℤ := node i
        let w := weight (node i)
        ⟨t.mass + w, t.first + w*n, t.second + w*n^2⟩

set_option maxRecDepth 12000 in
set_option maxHeartbeats 3000000 in
private theorem quadrature :
        totals 3072 = ⟨2638360930873, 7067874760727583, 19333253039030560609⟩ := by
    decide +kernel

noncomputable section

private def kernel (d a y : ℝ) : ℝ :=
    exp (-((d/2+(y-32-a)/d)^2/2)) / (1 + exp (19.582-y))

private theorem kernel_pos (d a y : ℝ) : 0 < kernel d a y := by
    unfold kernel
    positivity

private theorem kernel_cont (d a : ℝ) : Continuous (kernel d a) := by
    unfold kernel
    fun_prop (disch := intro; positivity)

private theorem weight_bound (n : ℕ) :
        0 ≤ val (weight n) ∧ val (weight n) ≤ kernel 8.805 0 (n/128) := by
    let z : ℝ := 8.805/2 + (n/128-32-0)/8.805
    let b : ℤ := energy n
    let u := b + 21530636695110 - (n : ℤ)*8589934592
    have hb : z^2/2 ≤ val b := by
        have h := le_ediv_up (↑(N1*(541121 + 625*n)^2 : ℕ) : ℤ)
            (show (0:ℤ) < ↑(2*704400^2:ℕ) by norm_num)
        rw [cdiv_cast _ (by norm_num)] at h
        unfold b energy val z
        push_cast at h ⊢
        norm_num [N1] at h ⊢
        linarith only [h]
    have hu : z^2/2 + (19.582-n/128) ≤ val u := by
        unfold u val
        unfold val at hb
        push_cast
        linarith only [hb]
    let D := expUpN b + expUpN u
    have hd : exp (z^2/2) * (1 + exp (19.582-n/128)) ≤ val D := by
        rw [mul_add, mul_one, ← exp_add, val_add]
        exact add_le_add ((exp_le_exp.mpr hb).trans (le_expUpN b))
            ((exp_le_exp.mpr hu).trans (le_expUpN u))
    have dp := pos_of_val (lt_of_lt_of_le (by positivity) hd)
    change 0 ≤ val (divDn one D) ∧ val (divDn one D) ≤ _
    refine ⟨val_nonneg (Int.ediv_nonneg (mul_nonneg one_pos.le one_pos.le) dp.le),
        (divDn_le one dp).trans ?_⟩
    rw [val_one, kernel, exp_neg, ← one_div]
    refine (div_le_div_of_nonneg_left zero_le_one (by positivity) hd).trans_eq ?_
    unfold z
    field_simp

/- Reflect a half-bin about its center. The denominator product grows by
at most cosh²(h/2), and the Gaussian product loses exactly exp(-h²/d²). -/
private theorem denom_pair (u h : ℝ) :
        (1 + exp (u+h))*(1 + exp (u-h)) ≤ (1 + exp u)^2 * exp (h^2/4) := by
    have e : cosh (h/2)^2 ≤ exp (h^2/4) := by
        have r := pow_le_pow_left₀ (cosh_pos _).le (cosh_le_exp_half_sq (h/2)) 2
        rw [sq (exp _), ← exp_add] at r
        exact r.trans_eq (congrArg exp (by ring))
    refine le_trans ?_ (mul_le_mul_of_nonneg_left e (sq_nonneg _))
    have c : exp h + exp (-h) = 4*cosh (h/2)^2 - 2 := by
        have t := cosh_two_mul (h/2)
        rw [show 2*(h/2) = h by ring, cosh_eq h] at t
        linarith only [t, cosh_sq (h/2)]
    rw [sub_eq_add_neg, exp_add, exp_add u (-h)]
    have r := mul_nonneg (sq_nonneg (exp u-1)) (sq_nonneg (sinh (h/2)))
    rw [← sub_eq_of_eq_add (cosh_sq (h/2))] at r
    have q := congrArg (exp u * ·) (exp_add h (-h))
    rw [add_neg_cancel, exp_zero] at q
    linarith only [r, congrArg (exp u * ·) c, congrArg (exp u * ·) q]

private theorem kernel_pair {d h : ℝ} (hd : 7.55 ≤ d) (hh : h ∈ Icc (0:ℝ) (1/128))
        (a y : ℝ) :
        2 * (0.9999917 * kernel d a y) ≤ kernel d a (y-h) + kernel d a (y+h) := by
    have dp : 0 < d := by linarith
    have q : (h/d)^2 ≤ ((1/128)/7.55)^2 :=
        pow_le_pow_left₀ (div_nonneg hh.1 dp.le)
            (div_le_div₀ (by norm_num) hh.2 (by norm_num) hd) _
    have t : (0.9999917:ℝ)^2 * exp (h^2/4) ≤ exp (-((h/d)^2)) := by
        have e : (0.9999917:ℝ) ≤ exp (-0.0000083) := by
            linarith only [add_one_le_exp (-0.0000083)]
        refine le_trans (mul_le_mul_of_nonneg_right
            (pow_le_pow_left₀ (by norm_num) e 2) (exp_pos _).le) ?_
        rw [sq (exp _), ← exp_add, ← exp_add, exp_le_exp]
        linarith only [q, pow_le_pow_left₀ hh.1 hh.2 2]
    have pair : (0.9999917 * kernel d a y)^2 ≤ kernel d a (y-h)*kernel d a (y+h) := by
        unfold kernel
        rw [mul_pow, div_pow, ← mul_div_assoc, div_mul_div_comm,
            div_le_div_iff₀ (by positivity) (by positivity),
            show 19.582-(y-h) = 19.582-y+h by ring,
            show 19.582-(y+h) = 19.582-y-h by ring]
        refine le_trans (mul_le_mul_of_nonneg_left (denom_pair _ h) (by positivity)) ?_
        have eq :
                exp (-((d/2+(y-32-a)/d)^2/2))^2 * exp (-((h/d)^2)) =
                exp (-((d/2+(y-h-32-a)/d)^2/2))*exp (-((d/2+(y+h-32-a)/d)^2/2)) := by
            rw [sq, ← exp_add, ← exp_add, ← exp_add]
            congr 1
            ring
        rw [← eq]
        convert mul_le_mul_of_nonneg_left t
            (show 0 ≤ exp (-((d/2+(y-32-a)/d)^2/2))^2 * (1+exp (19.582-y))^2 by
                positivity) using 1 <;> ring
    have p := kernel_pos d a y
    have r := kernel_pos d a (y-h)
    have s := kernel_pos d a (y+h)
    apply (sq_le_sq₀ (by positivity) (by positivity)).mp
    linarith only [pair, sq_nonneg (kernel d a (y-h)-kernel d a (y+h))]

private theorem midpoint {d : ℝ} (hd : 7.55 ≤ d) (a y : ℝ) :
        0.9999917 / 64 * kernel d a y ≤
            ∫ u in y-1/128..y+1/128, kernel d a u := by
    have f := kernel_cont d a
    have l : Continuous (fun h => kernel d a (y-h)) := f.comp (continuous_const.sub continuous_id')
    have r : Continuous (fun h => kernel d a (y+h)) := f.comp (continuous_const.add continuous_id')
    have z := intervalIntegral.integral_mono_on (μ := volume)
        (show (0:ℝ) ≤ 1/128 by norm_num)
        (continuous_const.intervalIntegrable _ _) ((l.add r).intervalIntegrable _ _)
        (fun h hh => kernel_pair hd hh a y)
    rw [intervalIntegral.integral_const, smul_eq_mul,
        intervalIntegral.integral_add (l.intervalIntegrable _ _) (r.intervalIntegrable _ _),
        intervalIntegral.integral_comp_sub_left, intervalIntegral.integral_comp_add_left,
        sub_zero, sub_zero, add_zero, intervalIntegral.integral_add_adjacent_intervals
            (f.intervalIntegrable _ _) (f.intervalIntegrable _ _)] at z
    linarith only [z]

private theorem restrict_kernel {M d a : ℝ} (hm : exp (12.418+a) ≤ M) (hd : 0 < d) :
        phi 0 * d * (∫ y in (0:ℝ)..48, kernel d a y) ≤ Binary.Q M d := by
    let m := exp (12.418+a)
    have mp : 0 < m := exp_pos _
    let f := fun z => phi z * (m*phi (d-z)/(m*phi (d-z)+phi z)*d^2)
    have mono := Binary.mono (Binary.point zero_lt_one 0) mp.le hm d
    rw [Binary.atomic, Binary.atomic, sub_zero] at mono
    refine le_trans ?_ mono
    rw [Binary.Q, noise, integral_gaussianReal_eq_integral_smul one_ne_zero]
    change _ ≤ ∫ z, f z
    have fn (z : ℝ) : 0 ≤ f z := by
        have := phi_pos z
        have := phi_pos (d-z)
        unfold f
        positivity
    have fi : Integrable f := by
        have cf : Continuous f := by
            unfold f
            fun_prop (disch := intro z; have := phi_pos (d-z); have := phi_pos z; positivity)
        apply (phi_integrable.mul_const (d^2)).mono' cf.aestronglyMeasurable
        refine Filter.Eventually.of_forall fun z => ?_
        rw [Real.norm_of_nonneg (fn z)]
        have := phi_pos z
        have := phi_pos (d-z)
        exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_left (sq_nonneg d)
            ((div_le_one (by positivity)).mpr (le_add_of_nonneg_right (phi_pos z).le)))
            (phi_pos z).le
    let c := d/2-(32+a)/d
    have e (y : ℝ) : f (c+y/d) = phi 0 * d^2 * kernel d a y := by
        let z := c+y/d
        have ratio : phi z = m*phi (d-z)*exp (19.582-y) := by
            rw [phi_exp z, phi_exp (d-z)]
            unfold m
            rw [mul_left_comm _ (phi 0), mul_assoc, ← exp_add, ← exp_add]
            congr 2
            unfold z c
            field_simp
            ring
        have v : 0 < m*phi (d-z) := mul_pos mp (phi_pos _)
        have den : m*phi (d-z)+phi z = (m*phi (d-z))*(1+exp (19.582-y)) := by
            rw [mul_add, mul_one, ← ratio]
        change phi z * (m*phi (d-z)/(m*phi (d-z)+phi z)*d^2) = _
        rw [den, show m*phi (d-z)/(m*phi (d-z)*(1+exp (19.582-y))) =
            1/(1+exp (19.582-y)) by rw [← mul_div_mul_left 1 _ v.ne', mul_one]]
        rw [phi_exp z, show z = d/2+(y-32-a)/d by unfold z c; ring, kernel]
        field_simp
    have t := intervalIntegral.integral_comp_add_div (a := 0) (b := 48) f hd.ne' c
    simp_rw [e] at t
    rw [intervalIntegral.integral_const_mul, smul_eq_mul] at t
    have u : c+0/d ≤ c+48/d := by gcongr; norm_num
    rw [intervalIntegral.integral_of_le u] at t
    refine le_trans ?_ (setIntegral_le_integral (s := Ioc (c+0/d) (c+48/d)) fi
        (Filter.Eventually.of_forall fn))
    apply (mul_le_mul_iff_right₀ hd).mp
    rw [← t]
    exact le_of_eq (by ring)

/- B and C are the first two normalized moments of 32-y, with weights
from quadrature. The constant and linear terms of the exponential
minorant therefore sum exactly to the value used in transported. -/
private def B : ℝ := 3738851612128225 / 337710199151744
private def C : ℝ := 5697574222367590241 / 43226905491423232

private def second (a : ℝ) := C + 2*a*B + a^2

private def exponent (a d : ℝ) :=
    (8.805^2-d^2)/8 + a/2 + C/(2*8.805^2) - second a/(2*d^2)

private def jet (a d s : ℝ) (t : Totals) :=
    let m := val t.mass
    let b := 32*m - val t.first/128
    let c := 1024*m - val t.first/2 + val t.second/16384
    m*(1-s+(8.805^2-d^2)/8+a/2) + c/(2*8.805^2) - (c+2*a*b+a^2*m)/(2*d^2)

private theorem jet_step {d : ℝ} (hd : 0 < d) (a s : ℝ) (i : ℕ) :
        (jet a d s (totals (i+1)) - jet a d s (totals i))*exp s ≤
            kernel d a (node i/128) := by
    let y : ℝ := node i/128
    let t := -((d/2+(y-32-a)/d)^2/2)
    let r := -((8.805/2+(y-32-0)/8.805)^2/2)
    have e : jet a d s (totals (i+1)) - jet a d s (totals i) =
            val (weight (node i)) * ((t-r-s)+1) := by
        simp only [jet, totals, val, t, r, y]
        push_cast
        field_simp
        ring
    have w := weight_bound (node i)
    rw [e]
    refine le_trans (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left (add_one_le_exp _) w.1) (exp_pos s).le) ?_
    rw [mul_assoc, ← exp_add, sub_add_cancel]
    refine (mul_le_mul_of_nonneg_right w.2 (exp_pos _).le).trans_eq ?_
    change exp r / (1+exp (19.582-y)) * exp (t-r) =
        exp t / (1+exp (19.582-y))
    rw [div_mul_eq_mul_div, ← exp_add, add_sub_cancel]

private theorem jet_integral {d : ℝ} (hd : 7.55 ≤ d) (a s : ℝ) (n : ℕ) :
        0.9999917/64 * (jet a d s (totals n)*exp s) ≤
            ∫ y in (0:ℝ)..n/64, kernel d a y := by
    have f := kernel_cont d a
    induction n with
    | zero => simp [jet, totals, val]
    | succ i ih =>
        have k := midpoint hd a (node i/128)
        rw [show (node i:ℝ)/128-1/128 = i/64 by unfold node; push_cast; ring,
            show (node i:ℝ)/128+1/128 = (↑(i+1:ℕ):ℝ)/64 by unfold node; push_cast; ring] at k
        have z := (mul_le_mul_of_nonneg_left (jet_step (by linarith : 0 < d) a s i)
            (show (0:ℝ) ≤ 0.9999917/64 by norm_num)).trans k
        have h := add_le_add ih z
        rw [intervalIntegral.integral_add_adjacent_intervals
            (f.intervalIntegrable _ _) (f.intervalIntegrable _ _)] at h
        exact le_trans (le_of_eq (by ring)) h

private theorem transported {M d a : ℝ} (hm : exp (12.418+a) ≤ M) (hd : 7.55 ≤ d) :
        0.01495756 * (d * exp (exponent a d)) ≤ Binary.Q M d := by
    have dp : 0 < d := by linarith
    have r := jet_integral hd a (exponent a d) 3072
    rw [quadrature, show (↑(3072:ℕ):ℝ)/64 = 48 by norm_num] at r
    have e : jet a d (exponent a d)
            ⟨2638360930873, 7067874760727583, 19333253039030560609⟩ =
            2638360930873 / 2^40 := by
        norm_num [jet, val, exponent, second, B, C]
        ring
    rw [e] at r
    refine le_trans ?_ ((mul_le_mul_of_nonneg_left r
        (mul_nonneg (phi_pos 0).le dp.le)).trans (restrict_kernel hm dp))
    have w := mul_le_mul_of_nonneg_right phi_zero_gt.le
        (mul_nonneg dp.le (exp_pos (exponent a d)).le)
    linarith only [w, mul_pos dp (exp_pos (exponent a d))]

/- The transported lower bound is convex in d. The scaled negative
logarithmic derivative r also determines the two chosen line slopes. -/
private def rate (a d : ℝ) := d^2/4 - 1 - second a/d^2
private def curve (a d : ℝ) := d * exp (exponent a d)
private def grad (a d : ℝ) := -(exp (exponent a d) * rate a d)

private theorem second_bounds {a : ℝ} (ha : a ∈ Icc (-0.15:ℝ) 0.07) :
        second a ∈ Icc (128:ℝ) 136 := by
    unfold second B C
    constructor <;> nlinarith only [ha.1, ha.2, sq_nonneg a,
        mul_nonneg (sub_nonneg.mpr ha.1) (sub_nonneg.mpr ha.2)]

private theorem exp_deriv (a : ℝ) {d : ℝ} (hd : 0 < d) :
        HasDerivAt (fun t => exp (exponent a t))
            (exp (exponent a d) * (-(rate a d+1)/d)) d := by
    apply HasDerivAt.exp
    have p := (hasDerivAt_id' d).fun_pow 2
    have u := (((p.const_sub (8.805^2)).div_const 8).add_const (a/2)).add_const
        (C/(2*8.805^2))
    refine (u.fun_sub ((hasDerivAt_const d (second a)).div (p.const_mul 2)
        (by dsimp; positivity))).congr_deriv ?_
    norm_num [rate]
    field_simp
    ring

private theorem curve_deriv (a : ℝ) {d : ℝ} (hd : 0 < d) :
        HasDerivAt (curve a) (grad a d) d := by
    refine ((hasDerivAt_id' d).fun_mul (exp_deriv a hd)).congr_deriv ?_
    unfold grad
    field_simp
    ring

private theorem grad_deriv (a : ℝ) {d : ℝ} (hd : 0 < d) :
        HasDerivAt (grad a) (exp (exponent a d) *
            (rate a d * (rate a d+1)/d - (d/2 + 2*second a/d^3))) d := by
    have p := (hasDerivAt_id' d).fun_pow 2
    have r : HasDerivAt (rate a) (d/2 + 2*second a/d^3) d := by
        refine ((((p.div_const 4).sub_const 1).fun_sub
            ((hasDerivAt_const d (second a)).div p (by dsimp; positivity)))).congr_deriv ?_
        norm_num
        field_simp
        ring
    refine ((exp_deriv a hd).fun_mul r).neg.congr_deriv ?_
    ring

private theorem convex_curve {a : ℝ} (ha : a ∈ Icc (-0.15:ℝ) 0.07) :
        ConvexOn ℝ (Icc 7.55 10) (curve a) := by
    have dp {d : ℝ} (h : d ∈ Icc (7.55:ℝ) 10) : 0 < d := by linarith only [h.1]
    have f := fun d (hd : d ∈ Icc (7.55:ℝ) 10) => curve_deriv a (dp hd)
    have g := fun d (hd : d ∈ Icc (7.55:ℝ) 10) => grad_deriv a (dp hd)
    have mono : MonotoneOn (grad a) (Icc 7.55 10) := by
        refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc _ _)
            (fun d hd => (g d hd).continuousAt.continuousWithinAt)
            (fun d hd => (g d (interior_subset hd)).hasDerivWithinAt) ?_
        intro d h
        have hd := interior_subset h
        have p := dp hd
        have s := second_bounds ha
        have w : 10 ≤ rate a d := by
            have b : second a/d^2 ≤ 136/7.55^2 := div_le_div₀ (by norm_num)
                s.2 (by norm_num) (pow_le_pow_left₀ (by norm_num) hd.1 _)
            unfold rate
            linarith only [b, pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 7.55) hd.1 2]
        refine mul_nonneg (exp_pos _).le (sub_nonneg.mpr ?_)
        have x : 2*second a/d^3 ≤ 272/7.55^3 := div_le_div₀ (by norm_num)
            (by linarith only [s.2]) (by norm_num) (pow_le_pow_left₀ (by norm_num) hd.1 _)
        have y : 110/10 ≤ rate a d * (rate a d+1)/d :=
            div_le_div₀ (by nlinarith only [w])
                (by nlinarith only [w]) p hd.2
        linarith only [x, y, hd.2]
    refine MonotoneOn.convexOn_of_deriv (convex_Icc _ _)
        (fun d hd => (f d hd).continuousAt.continuousWithinAt)
        (fun d hd => (f d (interior_subset hd)).differentiableAt.differentiableWithinAt) ?_
    intro x hx y hy h
    rw [(f x (interior_subset hx)).deriv, (f y (interior_subset hy)).deriv]
    exact mono (interior_subset hx) (interior_subset hy) h

private theorem support {M a x q : ℝ} (hm : exp (12.418+a) ≤ M)
        (ha : a ∈ Icc (-0.15:ℝ) 0.07) (hx : x ∈ Icc (7.55:ℝ) 10)
        (k : 0 ≤ q) (hq : q ≤ 0.01495756 * curve a x)
        (d : ℝ) (hd : d ∈ Icc (7.55:ℝ) 10) :
        q + q*rate a x/x*x - q*rate a x/x*d ≤ Binary.Q M d := by
    have px : 0 < x := by linarith only [hx.1]
    have c := convex_curve ha
    have h : curve a x + grad a x * (d-x) ≤ curve a d := by
        rcases lt_trichotomy x d with w|w|w
        · have u := c.le_slope_of_hasDerivAt hx hd w (curve_deriv a px)
          rw [slope_def_field] at u
          linarith only [(le_div_iff₀ (sub_pos.mpr w)).mp u]
        · rw [w, sub_self, mul_zero, add_zero]
        have u := c.slope_le_of_hasDerivAt hd hx w (curve_deriv a px)
        rw [slope_def_field] at u
        linarith only [(div_le_iff₀ (sub_pos.mpr w)).mp u]
    refine le_trans ?_ (transported hm hd.1)
    rw [show q + q*rate a x/x*x - q*rate a x/x*d = q*(1-rate a x/x*(d-x)) by ring]
    by_cases b : 0 ≤ 1-rate a x/x*(d-x)
    · refine le_trans (mul_le_mul_of_nonneg_right hq b) ?_
      rw [mul_assoc]
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      change _ ≤ curve a d
      refine le_trans (le_of_eq ?_) h
      unfold curve grad
      field_simp
      ring
    have p : 0 < d := by linarith only [hd.1]
    exact le_trans (mul_nonpos_of_nonneg_of_nonpos k (le_of_not_ge b)) (by positivity)

private def leftQ (a : ℝ) := 0.1927 + 0.0675*a - 0.002*a^2
private def rightQ (a : ℝ) := 0.1317013 + 0.0470434*a - 0.001*a^2

private theorem left_quote {a : ℝ} (ha : a ∈ Icc (-0.15:ℝ) 0.07) :
        0.18 ≤ leftQ a ∧ leftQ a ≤ 0.01495756 * curve a 8.6 := by
    have t := mul_nonneg (sub_nonneg.mpr ha.1) (sub_nonneg.mpr ha.2)
    have k : (1.49929:ℝ) ≤ exp 0.404994 := by exp_bound
    have z := mul_le_mul_of_nonneg_left (add_one_le_exp (exponent a 8.6 - 0.404994))
        (show (0:ℝ) ≤ 1.49929 by norm_num)
    have w := z.trans (mul_le_mul_of_nonneg_right k (exp_pos _).le)
    rw [← exp_add, add_sub_cancel] at w
    unfold curve leftQ
    unfold exponent second B C at w ⊢
    ring_nf at w ⊢
    constructor <;> linarith only [w, ha.1, ha.2, t, sq_nonneg a]

private theorem right_quote {a : ℝ} (ha : a ∈ Icc (-0.15:ℝ) 0.07) :
        rightQ a ∈ Icc (0:ℝ) 0.136 ∧ rightQ a ≤ 0.01495756 * curve a 8.805 := by
    have t := mul_nonneg (sub_nonneg.mpr ha.1) (sub_nonneg.mpr ha.2)
    have w := add_one_le_exp (exponent a 8.805)
    unfold curve rightQ
    unfold exponent second B C at w ⊢
    ring_nf at w ⊢
    exact ⟨⟨by linarith only [ha.1, ha.2, t], by linarith only [ha.2, sq_nonneg a]⟩,
        by linarith only [w, ha.1, ha.2, sq_nonneg a]⟩

private def num8 : List ℝ := [0,279,0,185,0,27,0,1]
private def den8 : List ℝ := [105,0,420,0,210,0,28,0,1]
private def num9 : List ℝ := [384,0,975,0,345,0,35,0,1]
private def den9 : List ℝ := [0,945,0,1260,0,378,0,36,0,1]

private theorem lower_tail {x : ℝ} (hx : 1.9 ≤ x) :
        phi x * pe num8 x / pe den8 x ≤ Q x := by
    have p : 0 < x := by linarith
    have z : 201 ≤ pe den8 x := by
        refine le_trans ?_ (pe_mono (by norm_num [den8]) (by norm_num) hx)
        norm_num [den8, pe]
    obtain ⟨d,n⟩ := cf_aux (N := num8) (D := den8) (R := [105,0,141,0,25,0,1]) p
        (by norm_num [num8]) (by norm_num [den8]) (by norm_num) (by linarith)
        (fun y => by simp only [num8, den8, pe]; ring)
    refine ratio_le_Q (c := -40320) p d n ?_ (by norm_num) ?_
    · intro y
      simp only [num8, den8, pe, pd, padd]
      ring
    intro y hy
    exact le_trans (by norm_num : -(-40320:ℝ) ≤ 201^2)
        (pow_le_pow_left₀ (by norm_num) (z.trans (pe_mono (by norm_num [den8]) p.le hy)) 2)

private theorem upper_tail {x : ℝ} (p : 0 < x) :
        Q x ≤ phi x * pe num9 x / pe den9 x := by
    obtain ⟨d,n⟩ := cf_aux (N := num9) (D := den9) (R := [0,561,0,285,0,33,0,1]) p
        (by norm_num [num9]) (by norm_num [den9]) (by norm_num)
        (by simp only [den9, pe]; positivity)
        (fun y => by simp only [num9, den9, pe]; ring)
    refine Q_le_ratio (c := 362880) p d n ?_ (by norm_num)
    intro y
    simp only [num9, den9, pe, pd, padd]
    ring

private theorem short_tails : 0.024 ≤ Q 1.973 ∧ 0.0156 ≤ Q 2.153 := by
    have h : (0.142:ℝ) ≤ exp (-(1.973^2/2)) := by exp_bound
    have k : (0.0983:ℝ) ≤ exp (-(2.153^2/2)) := by exp_bound
    constructor
    · refine le_trans ?_ (lower_tail (by norm_num : (1.9:ℝ) ≤ 1.973))
      rw [phi_exp]
      norm_num [num8, den8, pe]
      linarith only [mul_le_mul phi_zero_gt.le h (by norm_num) (phi_pos _).le]
    refine le_trans ?_ (lower_tail (by norm_num : (1.9:ℝ) ≤ 2.153))
    rw [phi_exp]
    norm_num [num8, den8, pe]
    linarith only [mul_le_mul phi_zero_gt.le k (by norm_num) (phi_pos _).le]

open StripPrice EndGap

private theorem short_price {L R a : ℝ} (hm : exp (12.418+a) ≤ ideal L)
        (ha : a ∈ Icc (-0.15:ℝ) 0.07) (i : Bin) : 0.73 ≤ lowBin L R i := by
    have p := (exp_pos _).trans_le hm
    have m : 12.268 ≤ log (ideal L) := by
        linarith only [(le_log_iff_exp_le p).mpr hm, ha.1]
    have b : 6 ≤ start i := le_add_of_nonneg_right (by positivity)
    have e : start i + 0.01 ≤ 7.55 := by
        have h : (i.val:ℝ) ≤ 154 := by exact_mod_cast Nat.le_of_lt_succ i.isLt
        unfold start
        linarith
    have den : 0 < start i + 0.01 := by linarith
    have aux {t w : ℝ} (h : start i + 0.01 ≤ t)
            (u : t/2-(12.268-0.412^2/8)/t ≤ w) :
            Q w ≤ noise.real (Ioi (Binary.threshold 0.412 (ideal L) (start i+0.01))) := by
        rw [← noise_Ioi]
        refine measureReal_mono (Ioi_subset_Ioi ?_)
        unfold Binary.threshold
        exact le_trans (sub_le_sub (div_le_div_of_nonneg_right h (by norm_num))
            (div_le_div₀ (by linarith) (sub_le_sub_right m _) den h)) u
    refine le_trans ?_ (le_add_of_nonneg_right
        (show 0 ≤ max (start i+reference-full R) 0 ^ 2 / 25 by positivity))
    rcases le_or_gt (start i + 0.01) 7.3 with l|l
    · refine le_trans (by norm_num : (0.73:ℝ) ≤ (6-0.412)^2*0.024) ?_
      exact mul_le_mul (pow_le_pow_left₀ (by norm_num) (sub_le_sub_right b _) _)
          (short_tails.1.trans (aux l (by norm_num))) (by norm_num) (sq_nonneg _)
    refine le_trans (by norm_num : (0.73:ℝ) ≤ (7.29-0.412)^2*0.0156) ?_
    exact mul_le_mul (pow_le_pow_left₀ (by norm_num) (by linarith only [l]) _)
        (short_tails.2.trans (aux e (by norm_num))) (by norm_num) (sq_nonneg _)

private def edge (L R x q : ℝ) :=
    fraction L*(q+(x-centerShift L R)^2/25+0.03845*lowerVar L R)

private theorem cell_of {L R a v : ℝ}
        (ha : a ∈ Icc (-0.15:ℝ) 0.07)
        (hm : exp (12.418+a) ≤ ideal L)
        (hc : centerShift L R ∈ Icc (5:ℝ) 5.2)
        (hf : 0.999 ≤ fraction L)
        (hv : v ∈ Ioc (0:ℝ) 0.72)
        (hl : v ≤ edge L R 8.6 (leftQ a))
        (hr : v ≤ edge L R 8.805 (rightQ a))
        (hp : hurdle ≤ loss L R + survival R*v) : Cell L R v := by
    refine ⟨⟨hv.1, hv.2.trans (by norm_num)⟩, by linarith only [hc.2], ?_, ?_, ?_, ?_, hp⟩
    · intro i
      exact hv.2.trans ((by norm_num : (0.72:ℝ) ≤ 0.999*0.73).trans
          (mul_le_mul hf (short_price (R := R) hm ha i) (by norm_num) (fraction_bounds L).1.le))
    · have h := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 10-5.2) (sub_le_sub_left hc.2 10) 2
      exact hv.2.trans ((by norm_num : (0.72:ℝ) ≤ 0.999*((10-5.2)^2/25)).trans
          (mul_le_mul hf (div_le_div_of_nonneg_right h (by norm_num)) (by norm_num)
              (fraction_bounds L).1.le))
    · obtain ⟨u,w⟩ := left_quote ha
      let p := leftQ a * rate a 8.6 / 8.6
      refine ⟨p, leftQ a + p*8.6,
          ⟨support hm ha (by norm_num) (by linarith only [u]) w, ?_⟩, ?_⟩
      · rwa [add_sub_cancel_right]
      have r : 15 ≤ rate a 8.6 := by
          unfold rate
          ring_nf
          linarith only [(second_bounds ha).2]
      unfold p
      rw [sub_neg, lt_div_iff₀ (by norm_num)]
      linarith only [mul_le_mul u r (by norm_num) (by linarith only [u]), hc.1]
    obtain ⟨u,w⟩ := right_quote ha
    let p := rightQ a * rate a 8.805 / 8.805
    refine ⟨p, rightQ a + p*8.805,
        ⟨support hm ha (by norm_num) u.1 w, ?_⟩, ?_⟩
    · rwa [add_sub_cancel_right]
    have r : rate a 8.805 ≤ 17 := by
        unfold rate
        ring_nf
        linarith only [(second_bounds ha).1]
    unfold p
    rw [sub_pos, div_lt_iff₀ (by norm_num)]
    linarith only [mul_le_mul_of_nonneg_left r u.1, u.2, hc.2]

/- The prices contain differences of tails of order 10⁻¹⁶. Use decimal
fixed point for them, and only round to the binary scale inside exp.
Exponentials in the denominator are evaluated before reciprocation. -/

private def scale : ℤ := 10^40
private def read (n : ℤ) : ℝ := n / 10^40

private structure Box where
    lo : ℤ
    hi : ℤ

private def Has (b : Box) (x : ℝ) := read b.lo ≤ x ∧ x ≤ read b.hi

private def pt (n : ℤ) : Box := ⟨n,n⟩
private def dec (n : ℤ) (digits : ℕ := 0) := pt (n*10^(40-digits))

private instance : Add Box := ⟨fun b c => ⟨b.lo + c.lo, b.hi + c.hi⟩⟩
private instance : Sub Box := ⟨fun b c => ⟨b.lo - c.hi, b.hi - c.lo⟩⟩

private instance : Mul Box := ⟨fun b c =>
    let ll := b.lo*c.lo
    let lh := b.lo*c.hi
    let hl := b.hi*c.lo
    let hh := b.hi*c.hi
    ⟨min (min ll lh) (min hl hh) / scale,
        -(-(max (max ll lh) (max hl hh)) / scale)⟩⟩

private def reciprocal (b : Box) : Box :=
    ⟨scale^2 / b.hi, -(-(scale^2) / b.lo)⟩

private instance : Div Box := ⟨fun b c => b * reciprocal c⟩

private def Box.sqr (b : Box) := b*b
private def Box.abs (b : Box) : Box := ⟨0, max (-b.lo) b.hi⟩
private def Box.larger (b c : Box) : Box := ⟨max b.lo c.lo, max b.hi c.hi⟩
private def Box.ex (b : Box) : Box :=
    ⟨expDnN (b.lo * one / scale) * 5^40,
        expUpN (-(-(b.hi * one) / scale)) * 5^40⟩

private theorem read_le {u v : ℤ} (h : u ≤ v) : read u ≤ read v := by
    unfold read
    gcongr

private theorem read_floor (u : ℤ) {v : ℤ} (hv : 0 < v) :
        read (u/v) ≤ (u:ℝ)/v/10^40 :=
    div_le_div_of_nonneg_right (ediv_le u hv) (by positivity)

private theorem read_ceil (u : ℤ) {v : ℤ} (hv : 0 < v) :
        (u:ℝ)/v/10^40 ≤ read (-(-u/v)) :=
    div_le_div_of_nonneg_right (le_ediv_up u hv) (by positivity)

private theorem point {n : ℤ} {x : ℝ} (h : read n = x) : Has (pt n) x := ⟨h.le,h.ge⟩

private theorem span {l h x z : ℝ} (t : l ≤ x ∧ x ≤ h) :
        min (z*l) (z*h) ≤ z*x ∧ z*x ≤ max (z*l) (z*h) := by
    rcases le_total 0 z with p|p
    · exact ⟨min_le_of_left_le (mul_le_mul_of_nonneg_left t.1 p),
          le_max_of_le_right (mul_le_mul_of_nonneg_left t.2 p)⟩
    exact ⟨min_le_of_right_le (mul_le_mul_of_nonpos_left t.2 p),
        le_max_of_le_left (mul_le_mul_of_nonpos_left t.1 p)⟩

variable {b c : Box} {x y : ℝ}

private theorem Has.add (h : Has b x) (k : Has c y) : Has (b+c) (x+y) := by
    change read (b.lo+c.lo) ≤ _ ∧ _ ≤ read (b.hi+c.hi)
    simpa only [read, Int.cast_add, add_div] using And.intro
        (add_le_add h.1 k.1) (add_le_add h.2 k.2)

private theorem Has.sub (h : Has b x) (k : Has c y) : Has (b-c) (x-y) := by
    change read (b.lo-c.hi) ≤ _ ∧ _ ≤ read (b.hi-c.lo)
    simpa only [read, Int.cast_sub, sub_div] using And.intro
        (sub_le_sub h.1 k.2) (sub_le_sub h.2 k.1)

private theorem Has.mul (h : Has b x) (k : Has c y) : Has (b*c) (x*y) := by
    have p := span (z := read b.lo) k
    have q := span (z := read b.hi) k
    have r := span (z := y) h
    rw [mul_comm y x, mul_comm y (read b.lo), mul_comm y (read b.hi)] at r
    have lo := (min_le_min p.1 q.1).trans r.1
    have hi := r.2.trans (max_le_max p.2 q.2)
    have a : 0 < scale := by norm_num [scale]
    constructor
    · refine le_trans (read_floor _ a) (le_trans (le_of_eq ?_) lo)
      simp only [read, scale, Int.cast_min, Int.cast_mul, Int.cast_pow, Int.cast_ofNat]
      simp only [← min_div_div_right (by positivity : (0:ℝ) ≤ 10^40)]
      ring_nf
    refine hi.trans (le_trans (le_of_eq ?_) (read_ceil _ a))
    simp only [read, scale, Int.cast_max, Int.cast_mul, Int.cast_pow, Int.cast_ofNat]
    simp only [← max_div_div_right (by positivity : (0:ℝ) ≤ 10^40)]
    ring_nf

private theorem Has.sqr (h : Has b x) : Has b.sqr (x^2) := by
    rw [sq]
    exact h.mul h

private theorem Has.div (h : Has b x) (k : Has c y) (p : 0 < c.lo) :
        Has (b/c) (x/y) := by
    rw [div_eq_mul_inv]
    refine h.mul (c := reciprocal c) ?_
    have l : 0 < read c.lo := by unfold read; positivity
    have m := l.trans_le k.1
    have n : 0 < c.hi := by
        have t := m.trans_le k.2
        unfold read at t
        exact_mod_cast (div_pos_iff_of_pos_right (by norm_num : (0:ℝ) < 10^40)).mp t
    constructor
    · refine le_trans (read_floor _ n) (le_trans (le_of_eq ?_) (one_div_le_one_div_of_le m k.2)
          |>.trans_eq (one_div y))
      norm_num [read, scale]
      field_simp
      norm_num
    rw [← one_div]
    refine (one_div_le_one_div_of_le l k.1).trans (le_trans (le_of_eq ?_) (read_ceil _ p))
    norm_num [read, scale]
    field_simp
    norm_num

private theorem Has.abs (h : Has b x) : Has b.abs |x| := by
    have r : read (max (-b.lo) b.hi) = max (-read b.lo) (read b.hi) := by
        simp only [read, Int.cast_max, Int.cast_neg, neg_div,
            ← max_div_div_right (by positivity : (0:ℝ) ≤ 10^40)]
    refine ⟨by norm_num [Box.abs, read], ?_⟩
    change _ ≤ read (max (-b.lo) b.hi)
    rw [r, abs_eq_max_neg, max_comm]
    exact max_le_max (neg_le_neg h.1) h.2

private theorem Has.max (h : Has b x) (k : Has c y) : Has (b.larger c) (max x y) := by
    simpa only [Has, Box.larger, read, Int.cast_max,
        ← max_div_div_right (by positivity : (0:ℝ) ≤ 10^40)] using
        And.intro (max_le_max h.1 k.1) (max_le_max h.2 k.2)

private theorem Has.ex (h : Has b x) : Has b.ex (exp x) := by
    have p : 0 < scale := by norm_num [scale]
    have e (n : ℤ) : read (n*5^40) = val n := by
        unfold read val
        push_cast
        ring
    unfold Has Box.ex
    dsimp only
    rw [e, e]
    refine ⟨(expDnN_le _).trans (exp_le_exp.mpr (le_trans ?_ h.1)),
        (exp_le_exp.mpr (h.2.trans ?_)).trans (le_expUpN _)⟩
    · have k := ediv_le (b.lo * one) p
      rw [Int.cast_mul, one_eq] at k
      norm_num [scale] at k
      norm_num [scale, val, read]
      linarith only [k]
    have k := le_ediv_up (b.hi * one) p
    rw [Int.cast_mul, one_eq] at k
    norm_num [scale] at k
    norm_num [scale, val, read]
    linarith only [k]

private def poly (b : Box) : List ℤ → Box
    | [] => pt 0
    | k :: p => dec k + b * poly b p

private theorem Has.poly_eval (h : Has b x) (p : List ℤ) :
        Has (poly b p) (pe (p.map (fun n : ℤ => (n:ℝ))) x) := by
    induction p with
    | nil => norm_num [poly, pe, Has, read, pt]
    | cons k p ih =>
        have g : Has (dec k) (k:ℝ) := by
            apply point
            norm_num [read]
        exact g.add (h.mul ih)

private def z8 (t : Box) := poly t [0,279,0,185,0,27,0,1]
private def w8 (t : Box) := poly t [105,0,420,0,210,0,28,0,1]
private def z9 (t : Box) := poly t [384,0,975,0,345,0,35,0,1]
private def w9 (t : Box) := poly t [0,945,0,1260,0,378,0,36,0,1]

private def normBox : Box := ⟨398942280*10^31,398942281*10^31⟩
private def normalizer (t : Box) := (t.sqr * dec 5 1).ex
private def density (t : Box) := normBox / normalizer t

private def ready (b : Box) : Bool :=
    let t := b * dec 2 1
    decide (0 < (normalizer t).lo ∧ 0 < (w8 t).lo ∧ 0 < (w9 t).lo)

private def tail (b : Box) : Box :=
    let t := b * dec 2 1
    let f := density t
    ⟨(f*z8 t/w8 t).lo, (f*z9 t/w9 t).hi⟩

private def pdf (b : Box) := density (b * dec 2 1) * dec 2 1

private theorem sample (h : Has b x) (u : 9.5 ≤ x) (r : ready b) :
        Has (tail b) (survival x) ∧ Has (pdf b) (sourcePDF x) := by
    let t := b * dec 2 1
    have k : Has (dec 2 1) (0.2:ℝ) := by norm_num [Has, dec, pt, read]
    have ht : Has t (x/5) := by
        rw [show x/5 = x*0.2 by ring]
        exact h.mul k
    have p : Has normBox (phi 0) := by
        constructor
        · exact le_trans (by norm_num [normBox, read] : read normBox.lo ≤ 0.39894228)
              phi_zero_gt.le
        exact phi_zero_lt.le.trans (by norm_num [normBox, read])
    unfold ready at r
    obtain ⟨r1,r2,r3⟩ := of_decide_eq_true r
    have f : Has (density t) (phi (x/5)) := by
        rw [phi_exp, exp_neg, ← div_eq_mul_inv]
        have e : Has (normalizer t) (exp ((x/5)^2/2)) := by
            rw [show (x/5)^2/2 = (x/5)^2*0.5 by ring]
            exact (ht.sqr.mul (by norm_num [Has, dec, pt, read] :
                Has (dec 5 1) (0.5:ℝ))).ex
        exact p.div e r1
    constructor
    · have l : Has (z8 t) (pe num8 (x/5)) := by
          simpa only [List.map_cons, List.map_nil, Int.cast_zero, Int.cast_one, Int.cast_ofNat,
              num8] using ht.poly_eval [0,279,0,185,0,27,0,1]
      have m : Has (w8 t) (pe den8 (x/5)) := by
          simpa only [List.map_cons, List.map_nil, Int.cast_zero, Int.cast_one, Int.cast_ofNat,
              den8] using ht.poly_eval [105,0,420,0,210,0,28,0,1]
      have n : Has (z9 t) (pe num9 (x/5)) := by
          simpa only [List.map_cons, List.map_nil, Int.cast_zero, Int.cast_one, Int.cast_ofNat,
              num9] using ht.poly_eval [384,0,975,0,345,0,35,0,1]
      have o : Has (w9 t) (pe den9 (x/5)) := by
          simpa only [List.map_cons, List.map_nil, Int.cast_zero, Int.cast_one, Int.cast_ofNat,
              den9] using ht.poly_eval [0,945,0,1260,0,378,0,36,0,1]
      rw [survival_eq]
      exact ⟨((f.mul l).div m r2).1.trans (lower_tail (by linarith)),
          (upper_tail (by linarith)).trans ((f.mul n).div o r3).2⟩
    rw [sourcePDF, source_pdf, ← div_eq_inv_mul, show phi (x/5)/5 = phi (x/5)*0.2 by ring]
    exact f.mul k

private def step : ℤ := scale / 4096
private def grid (j : ℤ) := pt (j*step)

private def baseCut := dec 40375 3
private def oddsCut := dec 31972098 6
private def width := dec 52 1
private def massBox (l : Box) := tail l - tail (l+width)
private def fracBox (l : Box) := massBox l / tail l
private def meanBox (l : Box) := dec 25 * (pdf l - pdf (l+width)) / massBox l
private def varBox (l : Box) :=
    dec 25 + dec 25 * (l * pdf l - (l+width) * pdf (l+width)) / massBox l -
        (meanBox l).sqr
private def shiftBox (l r : Box) := meanBox l + (r-l) - dec 3589975556 8
private def lowerBox (l r : Box) := varBox l * ((l-r) * width / dec 25).ex

private def edgeBox (l r x q : Box) :=
    fracBox l * (q + (x - shiftBox l r).sqr / dec 25 + dec 3845 5 * lowerBox l r)

private def lowBox (a : Box) := dec 1927 4 + dec 675 4 * a - dec 2 3 * a.sqr
private def highBox (a : Box) := dec 1317013 7 + dec 470434 7 * a - dec 1 3 * a.sqr

private def tollBox (l : Box) :=
    let z := dec 3613753387 8
    (dec 1 + z.sqr / dec 25 + dec 101118813 9) * tail l + (l - dec 2 * z) * pdf l

private def lossBox (l r : Box) :=
    let w := (tail baseCut - tail l).abs.larger (tail baseCut - tail r).abs
    let u := (l-baseCut).abs.larger (r-baseCut).abs
    tollBox baseCut - tollBox l - dec 500000000000 * w.sqr -
        w * (dec 45 4 * u + dec 148 8) - tail l * dec 536 8 -
        (dec 14 1 * tail l).sqr / dec 8 12 - (dec 4 1 * tail l).sqr / dec 3 12

/- The positivity tests justify every nonconstant divisor. The three
normal samples are at L, R and L+5.2. The two fixed cuts are verified
once in the soundness proof. -/
private def ok (j : ℤ) (row : ℤ × ℕ) : Bool :=
    let l := grid j
    let r := grid (j+1)
    let a := dec row.1 9
    let v := dec row.2 9
    ready l && ready r && ready (l + width) &&
    decide (0 < (tail l).lo ∧ 0 < (massBox l).lo ∧
        (dec (-15) 2).hi ≤ a.lo ∧ a.hi ≤ (dec 7 2).lo ∧
        ((dec 12418 3 + a).ex).hi ≤ (tail oddsCut / tail l - dec 1).lo ∧
        (dec 5).hi ≤ (shiftBox l r).lo ∧ (shiftBox l r).hi ≤ (dec 52 1).lo ∧
        (dec 999 3).hi ≤ (fracBox l).lo ∧
        0 < v.lo ∧ v.hi ≤ (dec 72 2).lo ∧
        v.hi ≤ (edgeBox l r (dec 86 1) (lowBox a)).lo ∧
        v.hi ≤ (edgeBox l r (dec 8805 3) (highBox a)).lo ∧
        (dec 2358029 22).hi ≤ (lossBox l r + tail r*v).lo)


private theorem Has.below (h : Has b x) (k : Has c y) (w : b.hi ≤ c.lo) : x ≤ y :=
    h.2.trans ((read_le w).trans k.1)

private theorem grid_spec (j : ℤ) : Has (grid j) (leftEnd j) := by
    apply point
    norm_num [read, step, scale, leftEnd]
    ring

private theorem base_spec : Has baseCut 40.375 := by norm_num [Has, baseCut, dec, pt, read]

private theorem width_spec : Has width 5.2 := by norm_num [Has, width, dec, pt, read]

private theorem twenty_five : Has (dec 25) 25 := by norm_num [Has, dec, pt, read]

private theorem toll_spec (hx : Has b x) (s : Has (tail b) (survival x))
        (f : Has (pdf b) (sourcePDF x)) :
        Has (tollBox b) (Cal.tailPrice 36.13753387 0.101118813 x) := by
    have u : Has (dec 3613753387 8) 36.13753387 := by norm_num [Has, dec, pt, read]
    have n : Has (dec 1) 1 := by norm_num [Has, dec, pt, read]
    have r : Has (dec 101118813 9) 0.101118813 := by norm_num [Has, dec, pt, read]
    have t : Has (dec 2) 2 := by norm_num [Has, dec, pt, read]
    exact (((n.add (u.sqr.div twenty_five (by decide))).add r).mul s).add
        ((hx.sub (t.mul u)).mul f)

private theorem loss_spec (hx : Has b x) (hy : Has c y)
        (s : Has (tail b) (survival x)) (f : Has (pdf b) (sourcePDF x))
        (t : Has (tail c) (survival y)) : Has (lossBox b c) (loss x y) := by
    obtain ⟨g,h⟩ := sample base_spec (by norm_num) (by decide +kernel)
    have a := (toll_spec base_spec g h).sub (toll_spec hx s f)
    rw [← Cal.toll_tail] at a
    have w := (g.sub s).abs.max (g.sub t).abs
    have e (z : ℝ) : Cal.dq 40.375 z = survival 40.375 - survival z := by
        rw [Cal.dq, Cal.F_tail, Cal.F_tail]
        ring
    have u := (hx.sub base_spec).abs.max (hy.sub base_spec).abs
    have k : Has (dec 500000000000) 5e11 := by norm_num [Has, dec, pt, read]
    have m : Has (dec 45 4) 0.0045 := by norm_num [Has, dec, pt, read]
    have j : Has (dec 148 8) 0.00000148 := by norm_num [Has, dec, pt, read]
    have i : Has (dec 536 8) 0.00000536 := by norm_num [Has, dec, pt, read]
    have r : Has (dec 14 1) 1.4 := by norm_num [Has, dec, pt, read]
    have o : Has (dec 4 1) 0.4 := by norm_num [Has, dec, pt, read]
    have v : Has (dec 8 12) (4*2e-12) := by norm_num [Has, dec, pt, read]
    have z : Has (dec 3 12) (4*7.5e-13) := by norm_num [Has, dec, pt, read]
    simp only [loss, e, Cal.squareDebit]
    have p := ((a.sub (k.mul w.sqr)).sub (w.mul ((m.mul u).add j))).sub (s.mul i)
    exact (p.sub ((r.mul s).sqr.div v (by decide))).sub ((o.mul s).sqr.div z (by decide))

private theorem strip_spec (hx : Has b x) (hy : Has c y) (u : 9.5 ≤ x)
        (s : Has (tail b) (survival x)) (f : Has (pdf b) (sourcePDF x))
        (r : ready (b+width)) (p : 0 < (tail b).lo) (q : 0 < (massBox b).lo) :
        Has (fracBox b) (fraction x) ∧ Has (shiftBox b c) (centerShift x y) ∧
            Has (lowerBox b c) (lowerVar x y) := by
    have z := hx.add width_spec
    obtain ⟨t,g⟩ := sample z (by linarith only [u]) r
    have m : Has (massBox b) (Shape.mass x (x+5.2)) := by
        rw [Cal.mass_tail (StripPrice.ordered x).le]
        exact s.sub t
    have avg : Has (meanBox b) (StripPrice.mean x) := by
        rw [mean_formula]
        exact (twenty_five.mul (f.sub g)).div m q
    have ref : Has (dec 3589975556 8) reference := by norm_num [Has, dec, pt, read, reference]
    refine ⟨m.div s p, (avg.add (hy.sub hx)).sub ref, ?_⟩
    have var : Has (varBox b) (StripPrice.variance x) := by
        rw [variance_formula]
        exact (twenty_five.add
            ((twenty_five.mul ((hx.mul f).sub (z.mul g))).div m q)).sub avg.sqr
    rw [lowerVar, show -5.2*(y-x)/25 = (x-y)*5.2/25 by ring]
    exact var.mul (((hx.sub hy).mul width_spec).div twenty_five (by decide)).ex

private theorem edge_spec {l r d q : Box} {L R D Q : ℝ}
        (f : Has (fracBox l) (fraction L)) (s : Has (shiftBox l r) (centerShift L R))
        (v : Has (lowerBox l r) (lowerVar L R)) (h : Has d D) (k : Has q Q) :
        Has (edgeBox l r d q) (edge L R D Q) := by
    have a : Has (dec 3845 5) 0.03845 := by norm_num [Has, dec, pt, read]
    exact f.mul ((k.add ((h.sub s).sqr.div twenty_five (by decide))).add (a.mul v))

private theorem row_sound {j : ℤ} (hj : 165119 ≤ j) (row : ℤ × ℕ) (h : ok j row) :
        ∃ v, Cell (leftEnd j) (rightEnd j) v := by
    let l := grid j
    let r := grid (j+1)
    let a := dec row.1 9
    let v := dec row.2 9
    have ha : Has a (read a.lo) := ⟨le_rfl,le_rfl⟩
    have hv : Has v (read v.lo) := ⟨le_rfl,le_rfl⟩
    simp only [ok, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨l0,r0⟩,z0⟩,p,q,a0,a1,od,c0,c1,b0,v0,v1,lo,hi,bill⟩ := h
    have hl : Has l (leftEnd j) := grid_spec j
    have hr : Has r (rightEnd j) := by
        have e : rightEnd j = leftEnd (j+1) := by simp [leftEnd, rightEnd]
        rw [e]
        exact grid_spec _
    have jl : (165119:ℝ) ≤ j := by exact_mod_cast hj
    have lower : 9.5 ≤ leftEnd j := by unfold leftEnd; linarith only [jl]
    have upper : 9.5 ≤ rightEnd j := by unfold rightEnd; linarith only [jl]
    obtain ⟨s,f⟩ := sample hl lower l0
    have t := (sample hr upper r0).1
    obtain ⟨frac,shift,var⟩ := strip_spec hl hr lower s f z0 p q
    have aw : read a.lo ∈ Icc (-0.15:ℝ) 0.07 := by
        have x0 : Has (dec (-15) 2) (-0.15) := by norm_num [Has, dec, pt, read]
        have x1 : Has (dec 7 2) 0.07 := by norm_num [Has, dec, pt, read]
        exact ⟨x0.below ha a0, ha.below x1 a1⟩
    refine ⟨read v.lo, cell_of aw ?_ ?_ ?_ ?_ ?_ ?_ ?_⟩
    · have w : Has oddsCut 31.972098 := by norm_num [Has, oddsCut, dec, pt, read]
      have m := (sample w (by norm_num) (by decide +kernel)).1
      have n : Has (dec 1) 1 := by norm_num [Has, dec, pt, read]
      have b : Has (dec 12418 3) 12.418 := by norm_num [Has, dec, pt, read]
      exact (b.add ha).ex.below ((m.div s p).sub n) od
    · have m : Has (dec 5) 5 := by norm_num [Has, dec, pt, read]
      exact ⟨m.below shift c0, shift.below width_spec c1⟩
    · have m : Has (dec 999 3) 0.999 := by norm_num [Has, dec, pt, read]
      exact m.below frac b0
    · have m : Has (dec 72 2) 0.72 := by norm_num [Has, dec, pt, read]
      have vp : 0 < v.lo := v0
      have vp' : (0:ℝ) < v.lo := by exact_mod_cast vp
      exact ⟨div_pos vp' (by norm_num), hv.below m v1⟩
    · have m : Has (dec 86 1) 8.6 := by norm_num [Has, dec, pt, read]
      have u : Has (dec 1927 4) 0.1927 := by norm_num [Has, dec, pt, read]
      have w : Has (dec 675 4) 0.0675 := by norm_num [Has, dec, pt, read]
      have z : Has (dec 2 3) 0.002 := by norm_num [Has, dec, pt, read]
      exact hv.below (edge_spec frac shift var m ((u.add (w.mul ha)).sub (z.mul ha.sqr))) lo
    · have m : Has (dec 8805 3) 8.805 := by norm_num [Has, dec, pt, read]
      have u : Has (dec 1317013 7) 0.1317013 := by norm_num [Has, dec, pt, read]
      have w : Has (dec 470434 7) 0.0470434 := by norm_num [Has, dec, pt, read]
      have z : Has (dec 1 3) 0.001 := by norm_num [Has, dec, pt, read]
      exact hv.below (edge_spec frac shift var m ((u.add (w.mul ha)).sub (z.mul ha.sqr))) hi
    have m : Has (dec 2358029 22) hurdle := by norm_num [Has, dec, pt, read, hurdle]
    exact m.below ((loss_spec hl hr s f t).add (t.mul hv)) bill
private def checkRows : ℤ → List (ℤ × ℕ) → Bool
    | _, [] => true
    | j, r :: rs => ok j r && checkRows (j+1) rs


private theorem covers {i : ℤ} (hs : 165119 ≤ i) (rs : List (ℤ × ℕ))
        (okRows : checkRows i rs) {j : ℤ} (lo : i ≤ j) (hi : j < i + rs.length) :
        ∃ v, Cell (leftEnd j) (rightEnd j) v := by
    induction rs generalizing i with
    | nil => simp at hi; omega
    | cons row rs ih =>
        rw [checkRows, Bool.and_eq_true] at okRows
        rcases lo.eq_or_lt with e|e
        · subst j
          exact row_sound hs row okRows.1
        rw [List.length_cons] at hi
        exact ih (by omega) okRows.2 (by omega) (by omega)

private def RangeChecked (a b : ℤ) : Prop := ∀ j : ℤ, a ≤ j → j < b →
    ∃ v, Cell (leftEnd j) (rightEnd j) v

private theorem block {a b : ℤ} (rs : List (ℤ × ℕ))
        (h : 165119 ≤ a ∧ a + rs.length = b ∧ checkRows a rs = true) :
        RangeChecked a b := by
    intro j lo hi
    exact covers h.1 rs h.2.2 lo (h.2.1.symm ▸ hi)

private theorem RangeChecked.join {a b c : ℤ} (l : RangeChecked a b)
        (r : RangeChecked b c) : RangeChecked a c := by
    intro j lo hi
    rcases lt_or_ge j b with h|h
    · exact l j lo h
    exact r j h hi
/- Each row gives the shift a and price v in billionths. Limit the kernel's
working set by checking successive blocks separately. -/
section
set_option Elab.async false
set_option maxHeartbeats 2000000

private theorem rows165119 : RangeChecked 165119 165155 := by
    apply block [
        (-137237332, 710989407), (-136837772, 710947415), (-136438209, 710905426),
        (-136038644, 710863441), (-135639077, 710821461), (-135239507, 710779484),
        (-134839935, 710737512), (-134440361, 710695544), (-134040784, 710653580),
        (-133641205, 710611621), (-133241624, 710569665), (-132842040, 710527714),
        (-132442454, 710485766), (-132042866, 710443823), (-131643275, 710401884),
        (-131243682, 710359949), (-130844086, 710318019), (-130444489, 710276092),
        (-130044889, 710234170), (-129645286, 710192251), (-129245681, 710150337),
        (-128846074, 710108428), (-128446464, 710066522), (-128046853, 710024620),
        (-127647238, 709982722), (-127247622, 709940829), (-126848003, 709898940),
        (-126448381, 709857055), (-126048758, 709815174), (-125649132, 709773297),
        (-125249503, 709731424), (-124849873, 709689556), (-124450240, 709647692),
        (-124050604, 709605831), (-123650966, 709563975), (-123251326, 709522124)]
    decide +kernel

private theorem rows165155 : RangeChecked 165155 165191 := by
    apply block [
        (-122851684, 709480276), (-122452039, 709438432), (-122052392, 709396593),
        (-121652742, 709354757), (-121253091, 709312926), (-120853436, 709271099),
        (-120453780, 709229276), (-120054121, 709187458), (-119654460, 709145643),
        (-119254796, 709103833), (-118855130, 709062026), (-118455462, 709020224),
        (-118055791, 708978426), (-117656118, 708936632), (-117256443, 708894843),
        (-116856765, 708853057), (-116457085, 708811276), (-116057403, 708769499),
        (-115657718, 708727725), (-115258031, 708685956), (-114858341, 708644192),
        (-114458650, 708602431), (-114058955, 708560674), (-113659259, 708518922),
        (-113259560, 708477174), (-112859859, 708435430), (-112460155, 708393690),
        (-112060449, 708351954), (-111660741, 708310222), (-111261031, 708268495),
        (-110861318, 708226772), (-110461602, 708185052), (-110061885, 708143337),
        (-109662165, 708101626), (-109262442, 708059920), (-108862718, 708018217)]
    decide +kernel

private theorem rows165191 : RangeChecked 165191 165227 := by
    apply block [
        (-108462991, 707976519), (-108063261, 707934824), (-107663530, 707893134),
        (-107263795, 707851448), (-106864059, 707809767), (-106464320, 707768089),
        (-106064579, 707726415), (-105664836, 707684746), (-105265090, 707643080),
        (-104865341, 707601420), (-104465591, 707559762), (-104065838, 707518109),
        (-103666083, 707476461), (-103266325, 707434816), (-102866565, 707393176),
        (-102466803, 707351540), (-102067038, 707309907), (-101667271, 707268280),
        (-101267502, 707226656), (-100867730, 707185036), (-100467956, 707143420),
        (-100068180, 707101809), (-99668401, 707060202), (-99268620, 707018599),
        (-98868837, 706977000), (-98469051, 706935405), (-98069263, 706893814),
        (-97669472, 706852228), (-97269679, 706810646), (-96869884, 706769068),
        (-96470087, 706727493), (-96070287, 706685923), (-95670484, 706644358),
        (-95270680, 706602796), (-94870873, 706561239), (-94471064, 706519685)]
    decide +kernel

private theorem rows165227 : RangeChecked 165227 165263 := by
    apply block [
        (-94071252, 706478136), (-93671438, 706436591), (-93271622, 706395050),
        (-92871803, 706353514), (-92471982, 706311981), (-92072159, 706270452),
        (-91672333, 706228928), (-91272505, 706187408), (-90872674, 706145892),
        (-90472841, 706104380), (-90073006, 706062872), (-89673169, 706021369),
        (-89273329, 705979869), (-88873487, 705938374), (-88473642, 705896883),
        (-88073795, 705855396), (-87673946, 705813913), (-87274095, 705772435),
        (-86874241, 705730960), (-86474384, 705689490), (-86074526, 705648023),
        (-85674665, 705606561), (-85274801, 705565103), (-84874936, 705523650),
        (-84475068, 705482200), (-84075197, 705440754), (-83675325, 705399313),
        (-83275449, 705357876), (-82875572, 705316443), (-82475692, 705275014),
        (-82075810, 705233589), (-81675926, 705192168), (-81276039, 705150752),
        (-80876150, 705109340), (-80476258, 705067931), (-80076364, 705026527)]
    decide +kernel

private theorem rows165263 : RangeChecked 165263 165299 := by
    apply block [
        (-79676468, 704985127), (-79276569, 704943732), (-78876668, 704902340),
        (-78476765, 704860953), (-78076859, 704819569), (-77676952, 704778190),
        (-77277041, 704736815), (-76877128, 704695444), (-76477213, 704654077),
        (-76077296, 704612715), (-75677376, 704571356), (-75277454, 704530002),
        (-74877530, 704488652), (-74477603, 704447306), (-74077674, 704405964),
        (-73677742, 704364626), (-73277809, 704323293), (-72877872, 704281964),
        (-72477934, 704240638), (-72077993, 704199317), (-71678050, 704158000),
        (-71278104, 704116687), (-70878156, 704075379), (-70478206, 704034074),
        (-70078253, 703992774), (-69678298, 703951477), (-69278341, 703910185),
        (-68878381, 703868897), (-68478419, 703827613), (-68078455, 703786334),
        (-67678488, 703745058), (-67278519, 703703787), (-66878548, 703662520),
        (-66478574, 703621257), (-66078598, 703579998), (-65678619, 703538743)]
    decide +kernel

private theorem rows165299 : RangeChecked 165299 165335 := by
    apply block [
        (-65278638, 703497492), (-64878655, 703456246), (-64478670, 703415003),
        (-64078682, 703373765), (-63678692, 703332531), (-63278699, 703291301),
        (-62878704, 703250076), (-62478707, 703208854), (-62078707, 703167636),
        (-61678705, 703126423), (-61278701, 703076301), (-60878694, 703022919),
        (-60478685, 702969540), (-60078674, 702916165), (-59678660, 702862795),
        (-59278644, 702809430), (-58878626, 702756069), (-58478605, 702702712),
        (-58078582, 702649359), (-57678556, 702596011), (-57278528, 702542668),
        (-56878498, 702489329), (-56478466, 702435994), (-56078431, 702382664),
        (-55678393, 702329338), (-55278354, 702276017), (-54878312, 702222700),
        (-54478268, 702169387), (-54078221, 702116079), (-53678172, 702062775),
        (-53278121, 702009476), (-52878067, 701956181), (-52478011, 701902891),
        (-52077953, 701849605), (-51677892, 701796323), (-51277829, 701743046)]
    decide +kernel

private theorem rows165335 : RangeChecked 165335 165371 := by
    apply block [
        (-50877763, 701689773), (-50477696, 701636505), (-50077626, 701583241),
        (-49677553, 701529981), (-49277478, 701476726), (-48877401, 701423475),
        (-48477322, 701370229), (-48077240, 701316987), (-47677155, 701263749),
        (-47277069, 701210516), (-46876980, 701157288), (-46476889, 701104063),
        (-46076795, 701050844), (-45676699, 700997628), (-45276601, 700944417),
        (-44876500, 700891211), (-44476397, 700838009), (-44076292, 700784811),
        (-43676184, 700731618), (-43276074, 700678428), (-42875961, 700625244),
        (-42475847, 700572064), (-42075729, 700518888), (-41675610, 700465717),
        (-41275488, 700412550), (-40875364, 700359388), (-40475237, 700306230),
        (-40075109, 700253076), (-39674977, 700199927), (-39274844, 700146782),
        (-38874708, 700093642), (-38474570, 700040506), (-38074429, 699987375),
        (-37674286, 699934248), (-37274141, 699881125), (-36873993, 699828007)]
    decide +kernel

private theorem rows165371 : RangeChecked 165371 165407 := by
    apply block [
        (-36473843, 699774893), (-36073691, 699721784), (-35673536, 699668678),
        (-35273379, 699615578), (-34873219, 699562482), (-34473058, 699509390),
        (-34072893, 699456303), (-33672727, 699403220), (-33272558, 699350141),
        (-32872387, 699297068), (-32472213, 699243998), (-32072038, 699190932),
        (-31671859, 699137872), (-31271679, 699084815), (-30871496, 699031763),
        (-30471311, 698978716), (-30071123, 698925673), (-29670933, 698872634),
        (-29270741, 698819599), (-28870546, 698766570), (-28470349, 698713544),
        (-28070150, 698660523), (-27669948, 698607506), (-27269744, 698554494),
        (-26869537, 698501486), (-26469329, 698448483), (-26069117, 698395484),
        (-25668904, 698342489), (-25268688, 698289499), (-24868470, 698236514),
        (-24468249, 698183532), (-24068027, 698130555), (-23667801, 698077583),
        (-23267574, 698024615), (-22867344, 697971651), (-22467112, 697918692)]
    decide +kernel

private theorem rows165407 : RangeChecked 165407 165443 := by
    apply block [
        (-22066877, 697865737), (-21666640, 697812786), (-21266401, 697759840),
        (-20866159, 697706899), (-20465915, 697653962), (-20065669, 697601029),
        (-19665420, 697548101), (-19265169, 697495177), (-18864915, 697442257),
        (-18464660, 697389342), (-18064401, 697336431), (-17664141, 697283525),
        (-17263878, 697230623), (-16863613, 697177726), (-16463345, 697124833),
        (-16063076, 697071944), (-15662803, 697019060), (-15262529, 696966180),
        (-14862252, 696913305), (-14461973, 696860434), (-14061691, 696807568),
        (-13661407, 696754706), (-13261121, 696701848), (-12860832, 696648995),
        (-12460541, 696596146), (-12060248, 696543301), (-11659952, 696490461),
        (-11259654, 696437626), (-10859353, 696384795), (-10459051, 696331968),
        (-10058745, 696279146), (-9658438, 696226328), (-9258128, 696173514),
        (-8857816, 696120705), (-8457501, 696067900), (-8057185, 696015100)]
    decide +kernel

private theorem rows165443 : RangeChecked 165443 165479 := by
    apply block [
        (-7656865, 695962304), (-7256544, 695909513), (-6856220, 695856726),
        (-6455894, 695803943), (-6055565, 695751165), (-5655234, 695698391),
        (-5254901, 695645622), (-4854565, 695592857), (-4454227, 695540097),
        (-4053887, 695487340), (-3653544, 695434589), (-3253199, 695381841),
        (-2852851, 695329099), (-2452502, 695276360), (-2052149, 695223626),
        (-1651795, 695170897), (-1251438, 695118171), (-851079, 695065451),
        (-450717, 695012734), (-50354, 694960022), (350013, 694907315),
        (750381, 694854612), (1150752, 694801913), (1551125, 694749219),
        (1951501, 694696529), (2351879, 694643844), (2752259, 694591163),
        (3152642, 694538486), (3553027, 694485814), (3953414, 694433146),
        (4353804, 694380483), (4754196, 694327824), (5154591, 694275169),
        (5554987, 694222519), (5955387, 694169873), (6355788, 694117232)]
    decide +kernel

private theorem rows165479 : RangeChecked 165479 165515 := by
    apply block [
        (6756192, 694064595), (7156598, 694011963), (7557007, 693959335),
        (7957417, 693906711), (8357831, 693854092), (8758246, 693801477),
        (9158664, 693748867), (9559084, 693696261), (9959507, 693643659),
        (10359932, 693591062), (10760359, 693538469), (11160789, 693485881),
        (11561221, 693433297), (11961655, 693380718), (12362092, 693328143),
        (12762531, 693275572), (13162973, 693223006), (13563416, 693170444),
        (13963863, 693117887), (14364311, 693065334), (14764762, 693012785),
        (15165215, 692960242), (15565671, 692907702), (15966128, 692855166),
        (16366589, 692802635), (16767051, 692750109), (17167516, 692697587),
        (17567983, 692645069), (17968453, 692592556), (18368925, 692540047),
        (18769399, 692487543), (19169876, 692435043), (19570355, 692382547),
        (19970836, 692330056), (20371320, 692277570), (20771806, 692225087)]
    decide +kernel

private theorem rows165515 : RangeChecked 165515 165551 := by
    apply block [
        (21172295, 692172610), (21572785, 692120136), (21973279, 692067667),
        (22373774, 692015202), (22774272, 691962742), (23174772, 691910286),
        (23575275, 691857835), (23975779, 691805388), (24376287, 691752945),
        (24776796, 691700507), (25177308, 691648074), (25577822, 691595644),
        (25978339, 691543219), (26378858, 691490799), (26779379, 691438383),
        (27179903, 691385971), (27580429, 691333564), (27980957, 691281161),
        (28381488, 691228763), (28782021, 691176369), (29182557, 691123980),
        (29583094, 691071594), (29983635, 691019213), (30384177, 690966837),
        (30784722, 690914465), (31185269, 690862098), (31585819, 690809735),
        (31986370, 690757376), (32386925, 690705022), (32787481, 690652672),
        (33188040, 690600327), (33588601, 690547986), (33989165, 690495649),
        (34389731, 690443317), (34790299, 690390989), (35190870, 690338666)]
    decide +kernel

private theorem rows165551 : RangeChecked 165551 165587 := by
    apply block [
        (35591443, 690286347), (35992018, 690234032), (36392596, 690181722),
        (36793176, 690129417), (37193759, 690077116), (37594343, 690024819),
        (37994931, 689972526), (38395520, 689920238), (38796112, 689867955),
        (39196706, 689815676), (39597303, 689763401), (39997902, 689711130),
        (40398503, 689658864), (40799106, 689606603), (41199712, 689554346),
        (41600321, 689502093), (42000931, 689449845), (42401544, 689397601),
        (42802159, 689345362), (43202777, 689293127), (43603397, 689240896),
        (44004020, 689188670), (44404644, 689136448), (44805271, 689084231),
        (45205901, 689032018), (45606533, 688979810), (46007167, 688927605),
        (46407803, 688875406), (46808442, 688823211), (47209083, 688771020),
        (47609727, 688718833), (48010373, 688666651), (48411021, 688614474),
        (48811671, 688562300), (49212324, 688510132), (49612980, 688457967)]
    decide +kernel

private theorem rows165587 : RangeChecked 165587 165608 := by
    apply block [
        (50013637, 688405807), (50414297, 688353652), (50814960, 688301501),
        (51215624, 688249354), (51616291, 688197212), (52016961, 688145074),
        (52417632, 688092940), (52818306, 688040811), (53218983, 687988687),
        (53619662, 687936567), (54020343, 687884451), (54421026, 687832340),
        (54821712, 687780233), (55222400, 687728130), (55623091, 687676032),
        (56023784, 687623938), (56424479, 687571849), (56825177, 687519764),
        (57225876, 687467684), (57626579, 687415608), (58027283, 687363536)]
    decide +kernel

end

end

end Witsenhausen.Anchor.Discharge.CoreExclusion

namespace Witsenhausen.Anchor.Discharge

open CoreExclusion

theorem core_exclusion : EndGap.Cells :=
    rows165119.join rows165155 |>.join rows165191 |>.join rows165227
        |>.join rows165263 |>.join rows165299 |>.join rows165335 |>.join rows165371
        |>.join rows165407 |>.join rows165443 |>.join rows165479 |>.join rows165515
        |>.join rows165551 |>.join rows165587

end Witsenhausen.Anchor.Discharge

