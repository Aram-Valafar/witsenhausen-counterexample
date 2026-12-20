import Discharge.ProjectionOuter
import Discharge.Linear
import Discharge.Incident
import Discharge.Screen
import Discharge.Middle
import Discharge.Exp
import Discharge.CrossBounds

/-! Exterior projection certificates. The source grid uses second differences of
the Gaussian call. Summing them against a truncated parabola leaves a trapezoid
rule with a one-sided error, so only two tail evaluations are needed.

The comparison uses one proposed action for both parts of the upper tail.
The old observation credit has a Gaussian dual witness. A finite sequence
of decision thresholds bounds the new observation cost. All comparisons
below use the same normalization by survival at the source cut. -/

namespace Witsenhausen.Anchor.Discharge.SecondProjection

open MeasureTheory ProbabilityTheory Set Real ProjectionOuter
open scoped ENNReal

noncomputable section

set_option maxHeartbeats 1200000
set_option maxRecDepth 4096

def excessCall (x : ℝ) := 25 * sourcePDF x - x * survival x

theorem call_deriv (x : ℝ) : HasDerivAt excessCall (-survival x) x := by
    apply (((sourcePDF_deriv x).const_mul 25).sub
        ((hasDerivAt_id' x).mul (SeventhTest.survival_deriv x))).congr_deriv
    ring

theorem trapezoid {t r : ℝ} (h : t ≤ r) :
        25 * (move t t - move r r) ≤ (r-t) * (excessCall t + excessCall r) := by
    have first (y : ℝ) (hy : t ≤ y) :
            0 ≤ excessCall t - excessCall y - (y-t) * survival y := by
        let f (x : ℝ) := excessCall t - excessCall x - (x-t) * survival x
        have der (x : ℝ) : HasDerivAt f ((x-t)*sourcePDF x) x := by
            apply (((call_deriv x).const_sub _).sub
                (((hasDerivAt_id' x).sub_const t).mul (SeventhTest.survival_deriv x))).congr_deriv
            ring
        simpa [f] using le_of_deriv_Icc hy (fun x _ _ => der x)
            (fun x hx _ => mul_nonneg (sub_nonneg.mpr hx) (sourcePDF_pos x).le)
    have dm (x : ℝ) : HasDerivAt (fun z => 25 * move z z) (-2 * excessCall x) x := by
        unfold move
        apply ((((((hasDerivAt_id' x).pow 2).add_const 25).mul
            (SeventhTest.survival_deriv x)).add ((((hasDerivAt_id' x).sub
            ((hasDerivAt_id' x).const_mul 2)).mul_const 25).mul
            (sourcePDF_deriv x))).div_const 25).const_mul 25 |>.congr_deriv
        norm_num [excessCall]
        ring
    let f (x : ℝ) := 25 * move x x + (x-t) * (excessCall t + excessCall x)
    have der (x : ℝ) : HasDerivAt f (excessCall t - excessCall x - (x-t) * survival x) x := by
        apply ((dm x).add (((hasDerivAt_id' x).sub_const t).mul
            ((call_deriv x).const_add (excessCall t)))).congr_deriv
        ring
    have v := le_of_deriv_Icc h (fun x _ _ => der x) (fun x hx _ => first x hx)
    unfold f at v
    linarith

def knot (i : ℕ) : ℝ := i / 64

theorem knot_succ (i : ℕ) : knot (i+1) = knot i + 1/64 := by
    unfold knot
    push_cast
    ring

theorem weights (b : ℝ) (n : ℕ) :
        (∑ i ∈ Finset.range n, weight b i) = survival b +
            64 * (excessCall (b+knot n) - call b (b+knot n-1/64)) := by
    have e (k : ℕ) : call b (b+knot k) = excessCall (b+knot k) := by
        rw [call, max_eq_right (by unfold knot; exact le_add_of_nonneg_right (by positivity))]
        rfl
    induction n with
    | zero =>
        simp only [Finset.range_zero, Finset.sum_empty, knot, Nat.cast_zero, zero_div, add_zero]
        rw [call, max_eq_left (by linarith)]
        unfold excessCall
        ring
    | succ n ih =>
        rw [Finset.sum_range_succ, ih, weight, knot_succ]
        change _ + 64 * (call b (b+knot n-1/64) - 2*call b (b+knot n) +
            call b (b+knot n+1/64)) = _
        have u := e (n+1)
        rw [knot_succ, ← add_assoc] at u
        rw [← add_assoc b (knot n) (1/64), add_sub_cancel_right, e, u]
        ring

theorem linear_sum (b : ℝ) (n : ℕ) :
        (∑ i ∈ Finset.range n, (knot n - knot i) * weight b i) =
            knot n * survival b - excessCall b + excessCall (b+knot n) := by
    induction n with
    | zero => simp [knot]
    | succ n ih =>
        have h := weights b (n+1)
        rw [knot_succ, ← add_assoc, add_sub_cancel_right, call,
            max_eq_right (by unfold knot; exact le_add_of_nonneg_right (by positivity))] at h
        change _ = survival b + 64 * (excessCall (b+knot n+1/64) - excessCall (b+knot n)) at h
        simp_rw [knot_succ n, show ∀ i, knot n + 1/64 - knot i = knot n - knot i + 1/64
            from fun i => by ring, add_mul _ _ (weight b _), Finset.sum_add_distrib]
        rw [← Finset.mul_sum, h, Finset.sum_range_succ, ih]
        ring

def parabola (n i : ℕ) := (knot n-knot i)^2/25

theorem quadratic_sum (b : ℝ) (n : ℕ) :
        move b (b+knot n) - move (b+knot n) (b+knot n) ≤
            ∑ i ∈ Finset.range n, parabola n i * weight b i := by
    induction n with
    | zero => simp [knot]
    | succ n ih =>
        have h := weights b (n+1)
        rw [knot_succ, ← add_assoc, add_sub_cancel_right, call,
            max_eq_right (by unfold knot; exact le_add_of_nonneg_right (by positivity))] at h
        change _ = survival b + 64 * (excessCall (b+knot n+1/64) - excessCall (b+knot n)) at h
        have a := trapezoid (t := b+knot n) (r := b+knot n+1/64) (by linarith)
        have e (i : ℕ) : parabola (n+1) i * weight b i =
                parabola n i * weight b i + 1/800*((knot n-knot i)*weight b i) +
                    1/102400*weight b i := by
            rw [parabola, parabola, knot_succ]
            ring
        simp_rw [e, Finset.sum_add_distrib, ← Finset.mul_sum]
        rw [h, Finset.sum_range_succ, Finset.sum_range_succ (n := n)
            (f := fun i => (knot n-knot i)*weight b i), linear_sum, knot_succ]
        rw [show parabola n n = 0 by simp [parabola], ← add_assoc b (knot n)]
        unfold move excessCall at *
        linarith only [ih, a]

theorem cone_grid {q : Slice} {n : ℕ} (p : knot n ^ 2 ≤ 25*q.price) :
        gridCheck (q.u-q.b) q.h n (parabola n) := by
    intro i hi
    left
    have a : knot i ≤ knot n := by unfold knot; gcongr
    have k := Real.le_sqrt_of_sq_le p
    change _ ≤ cone 0 q.price (knot i)
    rw [cone, sub_zero, abs_of_nonneg (by unfold knot; positivity : 0 ≤ knot i)]
    exact div_le_div_of_nonneg_right (pow_le_pow_left₀ (sub_nonneg.mpr a)
        (le_max_of_le_right (sub_le_sub k le_rfl)) 2) (by norm_num)

/- A Gaussian test function for the dual of the harmonic mean. Its mass
and the two squared likelihood ratios have closed forms. -/

def bell (a s x : ℝ) := phi (a * (x-s))

def energy (a s d : ℝ) :=
    exp (a^2 / (2*a^2-1) * (s-d)^2) / √(2*a^2-1)

theorem bell_int {a : ℝ} (ha : 0 < a) (s : ℝ) :
        Integrable (bell a s) ∧ ∫ x, bell a s x = 1/a := by
    refine ⟨(phi_integrable.comp_mul_left' ha.ne').comp_sub_right s, ?_⟩
    unfold bell
    rw [integral_sub_right_eq_self (fun t => phi (a*t)),
        Measure.integral_comp_mul_left, abs_of_pos (inv_pos.mpr ha), smul_eq_mul,
        show (∫ x, phi x) = 1 from integral_gaussianPDFReal_eq_one 0 one_ne_zero]
    ring

theorem bell_half {a : ℝ} (ha : 0 < a) (s : ℝ) :
        ∫ x in Ioi (0:ℝ), bell a s x = (1-Q (a*s))/a := by
    have h (x : ℝ) : (Ioi (0:ℝ)).indicator (bell a s) x =
            (Ioi (-s)).indicator (fun y => phi (a*y)) (x-s) := by
        simp only [indicator, mem_Ioi, bell]
        split_ifs <;> first | rfl | linarith
    rw [← integral_indicator measurableSet_Ioi, funext h, integral_sub_right_eq_self,
        integral_indicator measurableSet_Ioi, integral_comp_mul_left_Ioi phi (-s) ha,
        smul_eq_mul, ← Q, mul_neg, ← sub_eq_of_eq_add' (Q_add_Q_neg _).symm]
    ring

theorem energy_int {a : ℝ} (ha : 1 ≤ a) (s d : ℝ) :
        Integrable (fun x => bell a s x ^ 2 / phi (x-d)) ∧
        ∫ x, bell a s x ^ 2 / phi (x-d) = energy a s d := by
    let t := 2*a^2-1
    have ht : 0 < t := by unfold t; nlinarith
    let c := (2*a^2*s-d)/t
    let e := a^2/t*(s-d)^2
    have eq (x : ℝ) : bell a s x ^ 2 / phi (x-d) = exp e * bell (√t) c x := by
        rw [bell, bell, phi_exp (a*(x-s)), phi_exp (x-d), phi_exp (√t*(x-c)),
            mul_pow (√t), sq_sqrt ht.le]
        have h : -((a*(x-s))^2/2) + -((a*(x-s))^2/2) - -((x-d)^2/2) =
                e + -(t*(x-c)^2/2) := by
            unfold c e
            field_simp
            unfold t
            ring
        have hp := phi_pos 0
        rw [mul_left_comm (exp e), ← exp_add, ← h, exp_sub, exp_add]
        field_simp
    simp_rw [eq]
    have u := bell_int (sqrt_pos.mpr ht) c
    refine ⟨u.1.const_mul _, ?_⟩
    rw [integral_const_mul, u.2, ← mul_div_assoc, mul_one]
    rfl

def tiltMass (a s w : ℝ) := exp (s*w+(w/a)^2/2)

theorem tilt_int {a : ℝ} (ha : 0 < a) (s w : ℝ) :
        Integrable (fun x => exp (x*w)*bell a s x) ∧
        ∫ x, exp (x*w)*bell a s x = tiltMass a s w / a := by
    have e : (fun x => exp (x*w)*bell a s x) =
            fun x => tiltMass a s w * bell a (s+w/a^2) x := by
        funext x
        unfold bell tiltMass
        rw [phi_exp (a*(x-s)),phi_exp (a*(x-(s+w/a^2))),mul_left_comm (exp _) (phi 0), ← exp_add,
            mul_left_comm (exp _) (phi 0), ← exp_add]
        congr 2
        field_simp
        ring
    rw [e,integral_const_mul,(bell_int ha _).2,mul_one_div]
    exact ⟨(bell_int ha _).1.const_mul _,rfl⟩

def dual (a s d k c e w t : ℝ) :=
    2*t*(c*(1-Q (a*s))-e*tiltMass a s w)/a -
        t^2 * (energy a s 0 + energy a s d / k)

theorem dual_point {P R g c y : ℝ} (hp : 0 < P) (hr : 0 < R) (hg : 0 ≤ g)
        (hc : c ≤ y) : 2*g*c - (g^2/P + g^2/R) ≤ inward P R y := by
    apply le_trans (sub_le_sub
        (mul_le_mul_of_nonneg_left hc (show 0 ≤ 2*g by positivity)) le_rfl)
    rw [inward]
    field_simp
    nlinarith only [sq_nonneg (g*(P+R)-y*P*R)]

def localMass (q : Slice) := source.real (Ioo q.a q.b)

theorem gain_bound {q : Slice} {w W L V a k c e : ℝ} (hm : 0 < localMass q)
        (ha : 1 ≤ a) (hk : 0 < k) (he : 0 ≤ e)
        (hc : ∀ x, 0 < x → c-e*exp (x*W) ≤ q.u-q.mean-drift x w L V) (s : ℝ)
        {t : ℝ} (ht : 0 ≤ t) :
        let m := localMass q * exp (-(V/2))
        ENNReal.ofReal (m * dual a s (q.u-q.mean) k c e W t) ≤
            ∫⁻ y, ENNReal.ofReal (gain q w L V (m*k) y) := by
    intro m
    have mp : 0 < m := mul_pos hm (exp_pos _)
    let d := q.u-q.mean
    let f := (Ioi (0:ℝ)).indicator (bell a s)
    let F (x : ℝ) := m * (2*t*(c*f x - e*(exp (x*W)*bell a s x)) - t^2 *
        (bell a s x ^ 2 / phi (x-0) + (bell a s x ^ 2 / phi (x-d))/k))
    have ap : 0 < a := by linarith
    have i := (bell_int ap s).1.indicator (measurableSet_Ioi (a := (0:ℝ)))
    have j := energy_int ha s 0
    have l := energy_int ha s d
    have combined : Integrable (fun x => bell a s x ^ 2 / phi (x-0) +
            (bell a s x ^ 2 / phi (x-d))/k) := j.1.add (l.1.div_const k)
    have v := tilt_int ap s W
    have K : Integrable (fun x => c*f x - e*(exp (x*W)*bell a s x)) :=
        (i.const_mul c).sub (v.1.const_mul e)
    have p : Integrable F := ((K.const_mul (2*t)).sub
        (combined.const_mul (t^2))).const_mul m
    have eq : ∫ x, F x = m * dual a s d k c e W t := by
        unfold F f
        rw [integral_const_mul, integral_sub (K.const_mul _) (combined.const_mul _),
            integral_const_mul,
            integral_sub (i.const_mul _) (v.1.const_mul _), integral_const_mul,
            integral_const_mul, v.2,
            integral_indicator measurableSet_Ioi, bell_half ap, integral_const_mul,
            integral_add j.1 (l.1.div_const k), integral_div, j.2, l.2, dual]
        ring
    rw [← lintegral_add_right_eq_self _ q.mean, ← eq]
    have r := p.sup (integrable_zero _ _ _)
    refine le_trans (ENNReal.ofReal_le_ofReal (integral_mono p r le_sup_left)) ?_
    rw [ofReal_integral_eq_lintegral_ofReal r (.of_forall fun _ => le_max_right _ _)]
    apply lintegral_mono
    intro x
    change ENNReal.ofReal (max (F x) 0) ≤ _
    rw [ENNReal.ofReal_max, ENNReal.ofReal_zero,
        max_eq_left (show (0:ℝ≥0∞) ≤ ENNReal.ofReal (F x) from bot_le)]
    have h := phi_pos x
    have u := phi_pos (x-d)
    by_cases hx : 0 < x
    · have v : c-e*exp (x*W) ≤ max 0 (q.u-q.mean-drift x w L V) :=
          le_max_of_le_right (hc x hx)
      have g := dual_point (mul_pos mp h) (mul_pos (mul_pos mp hk) u)
          (mul_nonneg (mul_nonneg mp.le ht) (phi_pos (a*(x-s))).le) v
      apply ENNReal.ofReal_le_ofReal
      rw [gain, if_pos (by linarith : q.mean ≤ x+q.mean), add_sub_cancel_right,
          show x+q.mean-q.u = x-d by unfold d; ring,
          show source.real (Ioo q.a q.b) * (phi x * exp (-(V/2))) = m*phi x by
              unfold m localMass; ring]
      refine le_trans (le_of_eq ?_) g
      unfold F f
      rw [indicator_of_mem (mem_Ioi.mpr hx), sub_zero]
      unfold bell
      field_simp
    · have e : F x ≤ 0 := by
          unfold F f
          rw [indicator_of_notMem (mt mem_Ioi.mp hx), mul_zero, sub_zero]
          have pos := phi_pos (a*(x-s))
          unfold bell
          exact mul_nonpos_of_nonneg_of_nonpos mp.le (sub_nonpos.mpr
              ((mul_nonpos_of_nonneg_of_nonpos (by positivity)
                  (sub_nonpos.mpr (by positivity))).trans (by positivity)))
      rw [ENNReal.ofReal_of_nonpos e]
      exact bot_le

/- Remote observations are priced against the whole tail. A unit shift
absorbs the quadratic on the left of -5. -/

theorem gauss_left (d t : ℝ) :
        (∫ x in Iic t, phi (x-d)) = Q (d-t) := by
    have e (x : ℝ) : (Iic t).indicator (fun y => phi (y-d)) x =
            (Iic (-(d-t))).indicator phi (x-d) := by
        simp only [indicator,mem_Iic]
        split_ifs <;> first | rfl | linarith
    rw [← integral_indicator measurableSet_Iic, funext e, integral_sub_right_eq_self,
        integral_indicator measurableSet_Iic, ← noise_real_eq, noise_Iic_neg]

theorem gauss_right (d t : ℝ) :
        (∫ x in Ioi t, phi (x-d)) = Q (t-d) := by
    have e (x : ℝ) : (Ioi t).indicator (fun y => phi (y-d)) x =
            (Ioi (t-d)).indicator phi (x-d) := by
        simp only [indicator,mem_Ioi]
        split_ifs <;> first | rfl | linarith
    rw [← integral_indicator measurableSet_Ioi, funext e, integral_sub_right_eq_self,
        integral_indicator measurableSet_Ioi, ← noise_real_eq, noise_Ioi]

theorem far_left {x : ℝ} (hx : x ≤ -5) : 9*x^2*phi x ≤ 2.51*phi (x-(-1)) := by
    have p : 90 ≤ exp (4.5) := by exp_bound
    have e : x^2 ≤ 25 * exp (-x-5) := by
        have j := Real.quadratic_le_exp_of_nonneg (show 0 ≤ -x-5 by linarith)
        nlinarith [sq_nonneg (x+5)]
    have h : 9*x^2 ≤ 2.51*exp ((x^2-(x-(-1))^2)/2) := by
        rw [show (x^2-(x-(-1))^2)/2 = 4.5 + (-x-5) by ring, exp_add]
        linarith only [mul_le_mul_of_nonneg_right p (exp_pos (-x-5)).le,
            e, exp_pos (-x-5)]
    rw [phi_shift (x-(-1)) x, mul_comm (phi x), ← mul_assoc]
    exact mul_le_mul_of_nonneg_right h (phi_pos x).le

def distant (B M D x : ℝ) :=
    2.51 * B * (Iic (-5:ℝ)).indicator (fun y => phi (y-(-1))) x +
        D^2 * M * (Ici (-5:ℝ)).indicator (fun y => phi (y-(-D))) x

theorem distant_int {B M D : ℝ} (hb : 0 ≤ B) (hm : 0 ≤ M) :
        Integrable (distant B M D) ∧
        (∫ x, distant B M D x) = 2.51*B*Q 4 + D^2*M*Q (D-5) ∧
        ∀ x, 0 ≤ distant B M D x := by
    have i := ((phi_integrable.comp_sub_right (-1)).indicator
        (measurableSet_Iic (a := (-5:ℝ)))).const_mul (2.51*B)
    have j := ((phi_integrable.comp_sub_right (-D)).indicator
        (measurableSet_Ici (a := (-5:ℝ)))).const_mul (D^2*M)
    refine ⟨i.add j, ?_, fun x => ?_⟩
    · unfold distant
      rw [integral_add i j, integral_const_mul, integral_const_mul,
          integral_indicator measurableSet_Iic, integral_indicator measurableSet_Ici,
          integral_Ici_eq_integral_Ioi,
          gauss_left, gauss_right, show (-1:ℝ)-(-5) = 4 by norm_num,
          show (-5:ℝ)-(-D) = D-5 by ring]
    · exact add_nonneg
          (mul_nonneg (by positivity) (indicator_nonneg (fun _ _ => (phi_pos _).le) _))
          (mul_nonneg (by positivity) (indicator_nonneg (fun _ _ => (phi_pos _).le) _))

theorem remote_bound {n B m M D : ℝ} (hn : n ≤ B) (hb : 0 ≤ B)
        (hm : m ≤ M) (hM : M ≤ 10^12*B) (x : ℝ) :
        remote m n D x ≤ distant B M D x := by
    unfold remote distant
    split
    next hx =>
        rw [indicator_of_mem (mem_Iic.mpr hx.le), indicator_of_notMem
            (mt mem_Ici.mp (not_le.mpr hx)), mul_zero, add_zero]
        have a : M*phi (-2*x) ≤ B*phi x := by
            have r : (10:ℝ)^12 * phi (-2*x) ≤ phi x :=
                phi_le_phi (le_trans (show (10:ℝ)^12 ≤ exp 37.5 by exp_bound)
                    (exp_le_exp.mpr (by nlinarith)))
            linarith only [mul_le_mul_of_nonneg_left r hb,
                mul_le_mul_of_nonneg_right hM (phi_pos (-2*x)).le]
        have u := max_le (mul_le_mul_of_nonneg_right hn (phi_pos x).le)
            ((mul_le_mul_of_nonneg_right hm (phi_pos (-2*x)).le).trans a)
        linarith only [mul_le_mul_of_nonneg_left u (show 0 ≤ 9*x^2 by positivity),
            mul_le_mul_of_nonneg_left (far_left hx.le) hb]
    next hx =>
        have left := mul_nonneg (show 0 ≤ 2.51 * B by positivity)
            (show 0 ≤ (Iic (-5:ℝ)).indicator (fun y => phi (y-(-1))) x from
                indicator_nonneg (fun _ _ => (phi_pos _).le) _)
        rw [indicator_of_mem (mem_Ici.mpr (le_of_not_gt hx)), sub_neg_eq_add]
        linarith only [left, mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_right hm (phi_pos (x+D)).le) (sq_nonneg D)]

/- A quantized estimator gives separate charges for the local and the
outgoing populations. The thresholds may be chosen independently. -/

def shadow (w V t : ℝ) :=
    Q t + (exp (w^2/2)*Q (t-w) - Q t - w*phi t) / w^2 * V

theorem density_pos {V : ℝ} (hv : 0 ≤ V) (w x : ℝ) :
        0 < ProjectionOuter.density x w V := by
    have h : 0 ≤ exp (x*w)-1-x*w := by linarith [add_one_le_exp (x*w)]
    exact mul_pos (phi_pos _) (add_pos_of_pos_of_nonneg one_pos
        (mul_nonneg (div_nonneg h (sq_nonneg _)) hv))

theorem shadow_int {t : ℝ} (ht : 0 ≤ t) (w V : ℝ) :
        IntegrableOn (fun x => ProjectionOuter.density x w V) (Ioi t) ∧
        ∫ x in Ioi t, ProjectionOuter.density x w V = shadow w V t := by
    have d (x : ℝ) (_ : x ∈ Ici t) : HasDerivAt (fun y => -phi y) (x*phi x) x := by
        simpa using (hasDerivAt_phi x).neg
    have pos (x : ℝ) (h : x ∈ Ioi t) : 0 ≤ x*phi x :=
        mul_nonneg (ht.trans (mem_Ioi.mp h).le) (phi_pos _).le
    have lim : Filter.Tendsto (fun y => -phi y) Filter.atTop (nhds 0) := by
        simpa using tendsto_phi.neg
    have i := integrableOn_Ioi_deriv_of_nonneg' d pos lim
    have j := integral_Ioi_of_hasDerivAt_of_nonneg' d pos lim
    have e (x : ℝ) : ProjectionOuter.density x w V =
            phi x + (exp (w^2/2)*phi (x-w) - phi x - w*(x*phi x)) / w^2 * V := by
        have a : exp (w^2/2)*phi (x-w) = phi x * exp (x*w) := by
            rw [phi_shift (x-w) x, mul_left_comm, ← exp_add]
            ring_nf
        rw [a, ProjectionOuter.density]
        ring
    have f := ((phi_integrable.comp_sub_right w).integrableOn (s := Ioi t)).const_mul
        (exp (w^2/2))
    have p := phi_integrable.integrableOn (s := Ioi t)
    have fp : IntegrableOn (fun x => exp (w^2/2)*phi (x-w)-phi x) (Ioi t) := f.sub p
    have g : IntegrableOn (fun x => exp (w^2/2)*phi (x-w)-phi x-w*(x*phi x))
            (Ioi t) := fp.sub (i.const_mul w)
    simp_rw [e]
    refine ⟨p.add ((g.div_const _).mul_const _), ?_⟩
    rw [integral_add p ((g.div_const _).mul_const _), integral_mul_const, integral_div,
        integral_sub fp (i.const_mul w), integral_sub f p, integral_const_mul,
        integral_const_mul, gauss_right, j, zero_sub, neg_neg]
    rfl

def toll (P B δ x : ℝ) (n i : ℕ) (t : ℝ) :=
    if t < x then (2*(i:ℝ)+1)*P else (2*((n:ℝ)-i)-1)*B*phi (x-δ)

theorem estimator {P B δ x : ℝ} (hp : 0 < P) (hb : 0 < B) (n : ℕ)
        (T : ℕ → ℝ) (j : ℕ) (hj : j ≤ n) :
        ∃ y : ℝ, 0 ≤ y ∧ y ≤ j ∧
            y^2*P + ((n-y)^2-((n:ℝ)-j)^2)*B*phi (x-δ) ≤
                ∑ i ∈ Finset.range j, toll P B δ x n i (T i) := by
    have u := mul_pos hb (phi_pos (x-δ))
    induction j with
    | zero => exact ⟨0, le_rfl, by simp, by simp⟩
    | succ j ih =>
        obtain ⟨y, hy, h, w⟩ := ih (by omega)
        rw [Finset.sum_range_succ, toll]
        push_cast
        split
        · exact ⟨y+1, by linarith, by linarith, by
              linarith only [w, mul_le_mul_of_nonneg_right h hp.le,
                  mul_le_mul_of_nonneg_right h u.le]⟩
        · exact ⟨y, hy, by linarith, by linarith only [w]⟩
theorem priced {P B δ x : ℝ} (hp : 0 < P) (hb : 0 < B) {n : ℕ} (hn : 0 < n)
        (T : ℕ → ℝ) :
        inward P (B*phi (x-δ)) δ ≤ (δ/n)^2 *
            ∑ i ∈ Finset.range n, toll P B δ x n i (T i) := by
    obtain ⟨y, _, _, h⟩ := estimator (δ := δ) (x := x) hp hb n T n le_rfl
    rw [sub_self, zero_pow (by decide : 2 ≠ 0), sub_zero] at h
    have r := mul_pos hb (phi_pos (x-δ))
    rw [inward, div_le_iff₀ (add_pos hp r)]
    refine le_trans ?_ (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left h (sq_nonneg _)) (add_pos hp r).le)
    field_simp
    linarith only [mul_nonneg (sq_nonneg δ)
        (sq_nonneg (y*P-((n:ℝ)-y)*B*phi (x-δ)))]

def invoice (M B w V δ : ℝ) (n i : ℕ) (t : ℝ) :=
    (2*(i:ℝ)+1)*M*shadow w V t + (2*((n:ℝ)-i)-1)*B*Q (δ-t)

theorem toll_int {t : ℝ} (ht : 0 ≤ t) (M B w V δ : ℝ) (n i : ℕ) :
        let f (x : ℝ) := toll (M*ProjectionOuter.density x w V) B δ x n i t
        Integrable f ∧ ∫ x, f x = invoice M B w V δ n i t := by
    intro f
    let g := (Ioi t).indicator (fun x => ProjectionOuter.density x w V)
    let h := (Iic t).indicator (fun x => phi (x-δ))
    have a := shadow_int ht w V
    have gi : Integrable g := (integrable_indicator_iff measurableSet_Ioi).mpr a.1
    have hi : Integrable h := (phi_integrable.comp_sub_right δ).indicator measurableSet_Iic
    have e (x : ℝ) : f x = (2*i+1:ℝ)*M*g x + (2*((n:ℝ)-i)-1)*B*h x := by
        simp only [f, toll, g, h, indicator, mem_Ioi, mem_Iic]
        split_ifs <;> first | ring1 | linarith
    have p := gi.const_mul ((2*i+1:ℝ)*M)
    have q := hi.const_mul ((2*((n:ℝ)-i)-1)*B)
    rw [funext e]
    refine ⟨p.add q, ?_⟩
    rw [integral_add p q, integral_const_mul, integral_const_mul]
    unfold g h
    rw [integral_indicator measurableSet_Ioi, integral_indicator measurableSet_Iic,
        gauss_left, a.2]
    rfl

def bill (M B w V δ : ℝ) (n : ℕ) (T : ℕ → ℝ) :=
    (δ/n)^2 * ∑ i ∈ Finset.range n, invoice M B w V δ n i (T i)

def tariff (M B w V δ : ℝ) (n : ℕ) (T : ℕ → ℝ) (x : ℝ) :=
    (δ/n)^2 * ∑ i ∈ Finset.range n, toll (M*ProjectionOuter.density x w V) B δ x n i (T i)

theorem tariff_spec {M B V : ℝ} (hm : 0 < M) (hb : 0 < B) (hv : 0 ≤ V)
        (w δ : ℝ) {n : ℕ} (hn : 0 < n) {T : ℕ → ℝ} (hT : ∀ i < n, 0 ≤ T i) :
        let f := tariff M B w V δ n T
        Integrable f ∧ (∫ x, f x) = bill M B w V δ n T ∧
        ∀ x, inward (M*ProjectionOuter.density x w V) (B*phi (x-δ)) δ ≤ f x := by
    intro f
    let g (i : ℕ) (x : ℝ) := toll (M*ProjectionOuter.density x w V) B δ x n i (T i)
    have i (j : ℕ) (hj : j ∈ Finset.range n) : Integrable (g j) :=
        (toll_int (hT j (Finset.mem_range.mp hj)) M B w V δ n j).1
    refine ⟨(integrable_finset_sum _ i).const_mul _, ?_, fun x =>
        priced (mul_pos hm (density_pos hv w x)) hb hn T⟩
    unfold f tariff bill
    rw [integral_const_mul, integral_finset_sum _ i]
    congr 1
    exact Finset.sum_congr rfl fun j hj =>
        (toll_int (hT j (Finset.mem_range.mp hj)) M B w V δ n j).2

def overhead (δ D w H : ℝ) := 2.51*Q 4 + D^2*H*Q (D-5) + (δ+1)^2*Q (δ-w)

theorem trial_bound {q : Slice} {w V δ D H : ℝ}
        (hm : 0 < localMass q) (hv : 0 ≤ V) (hd : 0 ≤ δ)
        (hl : q.mean-q.l ∈ Icc (0:ℝ) 1) (hH : H ≤ 10^12)
        (hs : 1 ≤ H * survival q.b)
        {n : ℕ} (hn : 0 < n) {T : ℕ → ℝ} (hT : ∀ i < n, 0 ≤ T i) (E F : ℝ) :
        let z := q.mean + δ
        0 ≤ bill (localMass q) (survival q.b) w V δ n T + survival q.b * overhead δ D w H ∧
        (∫⁻ y, ENNReal.ofReal (trialCost q none w V z z D E F y)) ≤
            ENNReal.ofReal (bill (localMass q) (survival q.b) w V δ n T +
                survival q.b * overhead δ D w H) := by
    intro z
    let B := survival q.b
    let M := localMass q
    have bp : 0 < B := Anchor.source_Ioi _
    have mH : 0 ≤ H*B := zero_le_one.trans hs
    have u := distant_int (D := D) bp.le mH
    have f := tariff_spec hm bp hv w δ hn hT
    let g := (Iic w).indicator (fun x => phi (x-δ))
    have i : Integrable g := (phi_integrable.comp_sub_right δ).indicator measurableSet_Iic
    let major (x : ℝ) := tariff M B w V δ n T x + distant B (H*B) D (x-δ) +
        ((δ+1)^2*B)*g x
    have j := u.1.comp_sub_right δ
    have r : Integrable major := (f.1.add j).add (i.const_mul _)
    have nn (x : ℝ) : 0 ≤ tariff M B w V δ n T x := by
        have p := mul_pos hm (density_pos hv w x)
        have l := mul_pos bp (phi_pos (x-δ))
        refine le_trans ?_ (f.2.2 x)
        exact div_nonneg (mul_nonneg (mul_nonneg (sq_nonneg _) p.le) l.le)
            (add_pos p l).le
    have gg (x : ℝ) : 0 ≤ (δ+1)^2*B*g x := mul_nonneg (by positivity)
        (indicator_nonneg (fun _ _ => (phi_pos _).le) _)
    have pos (x : ℝ) : 0 ≤ major x :=
        add_nonneg (add_nonneg (nn x) (u.2.2 _)) (gg x)
    have a : ∫ x, major x = bill M B w V δ n T + B * overhead δ D w H := by
        unfold major
        have part : Integrable (fun x => tariff M B w V δ n T x +
                distant B (H*B) D (x-δ)) := f.1.add j
        rw [integral_add part (i.const_mul _), integral_add f.1 j,
            integral_sub_right_eq_self, integral_const_mul, u.2.1, f.2.1]
        unfold g overhead
        rw [integral_indicator measurableSet_Iic, gauss_left]
        ring
    have e : firstMass q.b z z = B := by
        simp only [firstMass, if_true, nearMass, farMass, B,
            source_Ioo (show q.b < q.b+7 by linarith),
            source_Ioi, survival_eq, sub_add_cancel]
    refine ⟨a ▸ integral_nonneg pos, ?_⟩
    rw [← lintegral_add_right_eq_self _ q.mean, ← a,
        ofReal_integral_eq_lintegral_ofReal r (.of_forall pos)]
    apply lintegral_mono
    intro x
    apply ENNReal.ofReal_le_ofReal
    simp only [trialCost, e, backCost, lastCost, if_true, add_zero, nearCost,
        add_sub_cancel_right, show x+q.mean-z = x-δ by unfold z; ring,
        show z-q.mean = δ by unfold z; ring]
    have rem := remote_bound (D := D) le_rfl bp.le
        (measureReal_le_one.trans hs : source.real (Iio q.a) ≤ H*B)
        (mul_le_mul_of_nonneg_right hH bp.le) (x-δ)
    unfold major
    split
    · have k : inward (M*ProjectionOuter.density x w V) (B*phi (x-δ)) δ ≤
            tariff M B w V δ n T x := f.2.2 x
      change _ + inward (M*ProjectionOuter.density x w V) (B*phi (x-δ)) δ ≤ _
      linarith only [k, gg x, rem]
    next hx =>
        unfold g
        rw [indicator_of_mem (mem_Iic.mpr (by linarith : x ≤ w))]
        have p : (z-q.l)^2 ≤ (δ+1)^2 := by
            unfold z
            exact pow_le_pow_left₀ (by linarith [hl.1]) (by linarith [hl.2]) 2
        linarith only [rem, nn x, mul_le_mul_of_nonneg_right p (mul_pos bp (phi_pos (x-δ))).le]

theorem first_moment {b : ℝ} (hb : 0 ≤ b) :
        survival b * Excess.mean b = 25*sourcePDF b := by
    rw [Excess.mean, Excess.physical, tail_first hb]

theorem move_nonnegative {b : ℝ} (hb : 0 ≤ b) (u : ℝ) : 0 ≤ move b u := by
    have w := first_moment hb
    have f := Excess.moment b
    have a := Excess.moderate b (moderate_id.sub (moderate_const b))
    have p : 0 ≤ ∫ x, (x-b)^2 - 2*(u-b)*(x-b) + (u-b)^2 ∂Excess.law b := by
        exact integral_nonneg fun x => by
            change (0:ℝ) ≤ _
            linarith only [sq_nonneg (x-u)]
    have i := Excess.moderate b (moderate_id.sub (moderate_const b)).sq
    have k : Integrable (fun x => (x-b)^2 - 2*(u-b)*(x-b)) (Excess.law b) :=
        i.sub (a.const_mul _)
    rw [integral_add k (integrable_const _),
        integral_sub i (a.const_mul _), integral_const_mul,
        Excess.average, Moments.constant] at p
    change 0 ≤ Excess.raw b - _ + _ at p
    have h : 0 ≤ survival b := (Anchor.source_Ioi _).le
    unfold move
    linarith only [mul_le_mul_of_nonneg_left p h, congrArg (fun t => survival b*t) f,
        congrArg (fun t => (b-2*u)*t) w]

def ratio (q : Slice) := localMass q / survival q.b

/-- A reusable real inequality for a coincident trial. The credit G and grid
correction J are in units of the source mass above the cut. -/
theorem score {q : Slice} {j : Level} {r u W M N lam v lo hi δ H G β J : ℝ}
        {n g : ℕ} {T A : ℕ → ℝ}
        (p : Projection j q none r u W M N lam v) (hb : 0 ≤ q.b)
        (bin : q.mean-q.c ∈ Icc lo hi) (hlo : 0 ≤ lo) (hhi : hi ≤ 1) (hw : lo < W)
        (hd : W-lo ≤ δ) (hg : 10 ≤ δ+j.gap)
        (hH : H ≤ 10^12) (hs : 1 ≤ H * survival q.b)
        (hn : 0 < n) (hT : ∀ i < n, 0 ≤ T i)
        (hβ : 0 ≤ β)
        (credit : ENNReal.ofReal (survival q.b*G + β*q.h) ≤
            ∫⁻ y, ENNReal.ofReal (gain q (W-lo) hi (varianceCap W N lo hi) β y))
        (check : gridCheck (q.u-q.b) q.h g A)
        (lower : move q.b (q.b+knot g) - move (q.b+knot g) (q.b+knot g) +
            survival q.b*J ≤ ∑ i ∈ Finset.range g, A i * weight q.b i) :
        let V := varianceCap W N lo hi
        let y := q.mean + δ - q.b
        let z := knot g
        let m := Excess.mean q.b - q.b
        survival q.b * ((z-y)*(z+y-2*m)/25 + G + J -
            overhead δ (δ+j.gap) (W-lo) H - 256/104857600) ≤
            move (q.b+z) (q.b+z) + bill (localMass q) (survival q.b) (W-lo) V δ n T := by
    intro V y z m
    have h := p.eligible
    have bp : 0 < survival q.b := Anchor.source_Ioi _
    have hm : 0 < localMass q := Anchor.source_Ioo h.ordered
    have hv : 0 ≤ V := by
        refine le_min ?_ (mul_nonneg (sub_nonneg.mpr hw.le) (hlo.trans
            (bin.1.trans bin.2)))
        linarith only [h.var_nn, p.moments.sq, pow_le_pow_left₀ hlo bin.1 2]
    have hl : q.mean-q.l ∈ Icc (0:ℝ) 1 := by
        rw [← p.start]
        exact ⟨hlo.trans bin.1, bin.2.trans hhi⟩
    have b := comparison p hb (by simp) bin hlo hw hd hg (e := 0) (by simp) hβ check
    simp only [ProjectionOuter.movement, add_zero, sub_self] at b
    have f := trial_bound (D := δ+j.gap) (w := W-lo) hm hv
        (show 0 ≤ δ by linarith) hl hH hs hn hT (δ+10) (δ-(W-lo))
    obtain ⟨hnn,hcost⟩ := f
    have e := (add_le_add (le_refl _) credit).trans (b.trans (add_le_add (le_refl _) hcost))
    rw [← ENNReal.ofReal_mul hβ, ← ENNReal.ofReal_add (move_nonnegative hb _)
        (mul_nonneg hβ h.risk_nn), ← ENNReal.ofReal_add
        (add_nonneg (move_nonnegative hb _) (mul_nonneg hβ h.risk_nn)) hnn] at e
    have l := (ENNReal.ofReal_le_ofReal_iff (add_nonneg (add_nonneg (move_nonnegative hb _)
        (mul_nonneg hβ h.risk_nn)) hnn)).mp (ENNReal.ofReal_add_le.trans e)
    unfold sourceFloor at l
    change _ - survival q.b * _ + _ ≤ _ at l
    unfold m y z
    unfold move at l lower ⊢
    linarith only [l, lower,
        congrArg (fun x => 2*(knot g-(q.mean+δ-q.b))*x) (first_moment hb)]

/- Arguments are in units of 1/20000. Evaluate the continued fractions
homogeneously, keeping eighteen decimal places even for small tails. -/

open CrossBounds

def pos (i : ℕ) : ℝ := i / 20000
def unit (i : ℕ) : ℝ := i / 10^18
def eLo (i : ℕ) := max Fix.N1 (Fix.nexpPosDn (i*i*Fix.N1 / 800000000))
def eHi (i : ℕ) := Fix.nexpPosUp (Fix.cdiv (i*i*Fix.N1) 800000000)

theorem exp_lo (i : ℕ) :
        (eLo i : ℝ) / 2^40 ≤ exp ((pos i)^2/2) := by
    have h := val_ndiv_le (i*i*Fix.N1) (d := 800000000) (by decide)
    have a := nexpPosDn_le (i*i*Fix.N1 / 800000000)
    unfold Fix.val at a
    simp only [Int.cast_natCast] at a
    unfold eLo
    rw [Nat.cast_max, ← max_div_div_right (by positivity)]
    refine max_le ?_ (a.trans (exp_le_exp.mpr ?_))
    · exact le_trans (b := 1) (by norm_num [Fix.N1])
          (one_le_exp (show 0 ≤ (pos i)^2/2 by positivity))
    · unfold pos
      norm_num [Fix.N1] at h ⊢
      linarith

theorem exp_hi (i : ℕ) :
        exp ((pos i)^2/2) ≤ (eHi i : ℝ) / 2^40 := by
    have h := val_cdiv_ge (i*i*Fix.N1) (d := 800000000) (by decide)
    have a := le_nexpPosUp (Fix.cdiv (i*i*Fix.N1) 800000000)
    unfold Fix.val at a
    rw [Int.cast_natCast] at a
    refine (exp_le_exp.mpr ?_).trans a
    unfold pos
    norm_num [Fix.N1] at h ⊢
    linarith

def φLo (i : ℕ) := 398942280 * 10^9 * 2^40 / eHi i
def φHi (i : ℕ) := Fix.cdiv (398942281 * 10^9 * 2^40) (eLo i)

theorem phi_lo (i : ℕ) : unit (φLo i) ≤ phi (pos i) := by
    have e := exp_hi i
    have h : 0 < (eHi i : ℝ) / 2^40 := (exp_pos _).trans_le e
    have p : 0 < (eHi i : ℝ) := by linarith
    have t := val_ndiv_le (398942280 * 10^9 * 2^40) (d := eHi i) (by exact_mod_cast p)
    rw [phi_exp, exp_neg, ← div_eq_mul_inv]
    refine le_trans ?_ (div_le_div₀ (phi_pos _).le phi_zero_gt.le (exp_pos _ ) e)
    unfold unit φLo
    norm_num at t ⊢
    field_simp at t ⊢
    linarith

theorem phi_hi (i : ℕ) : phi (pos i) ≤ unit (φHi i) := by
    have p : 0 < eLo i := lt_of_lt_of_le (by decide : 0 < Fix.N1) (le_max_left _ _)
    have t := val_cdiv_ge (398942281 * 10^9 * 2^40) p
    rw [phi_exp, exp_neg, ← div_eq_mul_inv]
    refine le_trans (div_le_div₀ (by norm_num : (0:ℝ) ≤ 0.398942281)
        phi_zero_lt.le (by positivity) (exp_lo i)) ?_
    unfold unit φHi
    norm_num at t ⊢
    field_simp at t ⊢
    linarith

def numHi (i : ℕ) :=
    3840*i^0*20000^11 + 12645*i^2*20000^9 + 6090*i^4*20000^7 +
    938*i^6*20000^5 + 54*i^8*20000^3 + 1*i^10*20000^1
def denHi (i : ℕ) :=
    10395*i^1*20000^10 + 17325*i^3*20000^8 + 6930*i^5*20000^6 +
    990*i^7*20000^4 + 55*i^9*20000^2 + 1*i^11*20000^0

def qHi (i : ℕ) := Fix.cdiv (φHi i * numHi i) (denHi i)

theorem tail_hi {i : ℕ} (hi : 20000 ≤ i) :
        Q (pos i) ≤ unit (qHi i) := by
    have x : 1 ≤ pos i := by
        unfold pos
        have t : (20000:ℝ) ≤ i := by exact_mod_cast hi
        linarith
    have a : 0 < pos i := by linarith
    let N : List ℝ := [3840,0,12645,0,6090,0,938,0,54,0,1]
    let D : List ℝ := [0,10395,0,17325,0,6930,0,990,0,55,0,1]
    let R : List ℝ := [0,6555,0,4680,0,840,0,52,0,1]
    have np : 0 ≤ pe N (pos i) := by simp only [N, pe]; positivity
    have dp : 0 < pe D (pos i) := by simp only [D, pe]; positivity
    obtain ⟨d, g⟩ := cf_aux (N := N) (D := D) (R := R) a (by norm_num [N])
        (by norm_num [D]) (by norm_num [R]) dp (fun y => by simp only [N,D,R,pe]; ring)
    have u := Q_le_ratio (c := 39916800) a d g
        (fun y => by simp only [N, D, pe, pd, padd]; ring) (by norm_num)
    have m : (numHi i : ℝ) = pe N (pos i) * 20000^11 := by
        unfold pos numHi
        push_cast
        simp only [N, pe]
        ring
    have b : (denHi i : ℝ) = pe D (pos i) * 20000^11 := by
        unfold pos denHi
        push_cast
        simp only [D, pe]
        ring
    have p : 0 < denHi i := by
        have w : 0 < (denHi i : ℝ) := by rw [b]; positivity
        exact_mod_cast w
    have w := val_cdiv_ge (φHi i * numHi i) p
    rw [Nat.cast_mul, m, b, ← mul_assoc, mul_div_mul_right _ _ (by positivity)] at w
    have k := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (phi_hi i) np) dp.le
    refine (u.trans k).trans ?_
    unfold unit qHi
    rw [div_mul_eq_mul_div, div_right_comm]
    exact div_le_div_of_nonneg_right w (by positivity)

def numLo (i : ℕ) :=
    35685*i^1*20000^11 + 41685*i^3*20000^9 + 12558*i^5*20000^7 +
    1422*i^7*20000^5 + 65*i^9*20000^3 + 1*i^11*20000^1
def denLo (i : ℕ) :=
    10395*i^0*20000^12 + 62370*i^2*20000^10 + 51975*i^4*20000^8 +
    13860*i^6*20000^6 + 1485*i^8*20000^4 + 66*i^10*20000^2 +
    1*i^12*20000^0

def qLo (i : ℕ) := φLo i * numLo i / denLo i

theorem tail_lo {i : ℕ} (hi : 20000 ≤ i) :
        unit (qLo i) ≤ Q (pos i) := by
    have x : 1 ≤ pos i := by
        unfold pos
        have t : (20000:ℝ) ≤ i := by exact_mod_cast hi
        linarith
    have a : 0 < pos i := by linarith
    let N : List ℝ := [0,35685,0,41685,0,12558,0,1422,0,65,0,1]
    let D : List ℝ := [10395,0,62370,0,51975,0,13860,0,1485,0,66,0,1]
    let R : List ℝ := [10395,0,26685,0,10290,0,1302,0,63,0,1]
    have np : 0 ≤ pe N (pos i) := by simp only [N, pe]; positivity
    have dp : 0 < pe D (pos i) := by simp only [D, pe]; positivity
    obtain ⟨d, g⟩ := cf_aux (N := N) (D := D) (R := R) a (by norm_num [N])
        (by norm_num [D]) (by norm_num [R]) dp (fun y => by simp only [N,D,R,pe]; ring)
    have u := ratio_le_Q (c := -479001600) a d g
        (fun y => by simp only [N, D, pe, pd, padd]; ring) (by norm_num)
        (fun y hy => by
            have w := pe_mono (p := D) (by norm_num [D]) zero_le_one (x.trans hy)
            have v : 30000 ≤ pe D 1 := by norm_num [D, pe]
            nlinarith)
    have m : (numLo i : ℝ) = pe N (pos i) * 20000^12 := by
        unfold pos numLo
        push_cast
        simp only [N, pe]
        ring
    have b : (denLo i : ℝ) = pe D (pos i) * 20000^12 := by
        unfold pos denLo
        push_cast
        simp only [D, pe]
        ring
    have p : 0 < denLo i := by
        have w : 0 < (denLo i : ℝ) := by rw [b]; positivity
        exact_mod_cast w
    have w := val_ndiv_le (φLo i * numLo i) p
    rw [Nat.cast_mul, m, b, ← mul_assoc, mul_div_mul_right _ _ (by positivity)] at w
    have k := div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right (phi_lo i) np) dp.le
    refine le_trans ?_ (k.trans u)
    unfold unit qLo
    rw [div_mul_eq_mul_div, div_right_comm _ (10^18) (pe D _)]
    exact div_le_div_of_nonneg_right w (by positivity)


def slope (w t : ℝ) :=
    (exp (w^2/2)*Q (t-w) - Q t - w*phi t) / w^2

theorem slope_chord {u v w a b t : ℝ} (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
        (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a+b = 1) (e : w = a*u+b*v) (ht : 0 ≤ t) :
        slope w t ≤ a*slope u t + b*slope v t := by
    let F (r x : ℝ) := ProjectionOuter.density x r 1
    have bound (x : ℝ) (hx : 0 ≤ x) : F w x ≤ a * F u x + b * F v x := by
        let G (r y : ℝ) := (x-y)*exp (y*r)
        have eq (r : ℝ) (hr : 0 < r) : F r x = phi x * (1 + ∫ y in (0:ℝ)..x, G r y) := by
            have d : exp (x*r)-1-x*r = r^2 * ∫ y in (0:ℝ)..x, G r y := by
                rw [← intervalIntegral.integral_const_mul,
                    intervalIntegral.integral_eq_sub_of_hasDerivAt
                        (f := fun y => ((x-y)*r+1)*exp (y*r))]
                · simp
                  ring
                · intro y _
                  unfold G
                  convert ((((hasDerivAt_id' y).const_sub x).mul_const r).add_const 1).mul
                      ((hasDerivAt_id' y).mul_const r).exp using 1
                  ring
                · unfold G
                  exact Continuous.intervalIntegrable (by fun_prop) _ _
            unfold F ProjectionOuter.density
            rw [d, mul_div_cancel_left₀ _ (by positivity), mul_one]
        have i (r : ℝ) : IntervalIntegrable (G r) volume 0 x := by
            unfold G
            exact Continuous.intervalIntegrable (by fun_prop) _ _
        have m : (∫ y in (0:ℝ)..x, G w y) ≤
                ∫ y in (0:ℝ)..x, a*G u y + b*G v y := by
            apply intervalIntegral.integral_mono_on hx (i w)
                (((i u).const_mul _).add ((i v).const_mul _))
            intro y hy
            have p := convexOn_exp.2 (mem_univ (y*u)) (mem_univ (y*v)) ha hb hab
            simp only [smul_eq_mul, ← show y*w = a*(y*u)+b*(y*v) by rw [e]; ring] at p
            unfold G
            linarith only [mul_le_mul_of_nonneg_left p (sub_nonneg.mpr hy.2)]
        rw [intervalIntegral.integral_add ((i u).const_mul _) ((i v).const_mul _),
            intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at m
        rw [eq u hu, eq v hv, eq w hw]
        linarith only [mul_le_mul_of_nonneg_left m (phi_pos x).le,
            congrArg (fun z => phi x*z) hab]
    have i (r : ℝ) : IntegrableOn (F r) (Ioi t) := (shadow_int ht r 1).1
    have l := setIntegral_mono_on (i w) (((i u).const_mul a).add ((i v).const_mul b))
        measurableSet_Ioi (fun x h => bound x (ht.trans (mem_Ioi.mp h).le))
    change (∫ x in Ioi t, F w x) ≤ ∫ x in Ioi t, a*F u x + b*F v x at l
    rw [integral_add ((i u).const_mul _) ((i v).const_mul _), integral_const_mul,
        integral_const_mul] at l
    unfold F at l
    rw [(shadow_int ht w 1).2, (shadow_int ht u 1).2, (shadow_int ht v 1).2] at l
    unfold shadow at l
    unfold slope
    linarith only [l, congrArg (fun z => Q t*z) hab]

def expense (w t : ℕ) :=
    eHi w * qHi (t-w) * 20000 - (qLo t * 20000 + w * φLo t) * 2^40

theorem slope_upper {w t : ℕ} (hw : 0 < w) (ht : 20000+w ≤ t) :
        slope (pos w) (pos t) ≤
            (expense w t : ℝ) * 20000 / (10^18 * 2^40 * (w:ℝ)^2) := by
    have hw' : 0 < (w:ℝ) := by positivity
    have u := tail_hi (i := t-w) (by omega)
    rw [show pos (t-w) = pos t - pos w by
        unfold pos; rw [Nat.cast_sub (by omega)]; ring] at u
    have l := tail_lo (i := t) (by omega)
    have g := mul_le_mul (exp_hi w) u (Q_nn _) ((exp_pos _).le.trans (exp_hi w))
    have r := mul_le_mul_of_nonneg_left (phi_lo t) (show 0 ≤ pos w by unfold pos; positivity)
    have p : (eHi w * qHi (t-w) * 20000 : ℝ) ≤
            (expense w t : ℝ) + (qLo t*20000 + (w:ℝ)*φLo t)*2^40 := by
        unfold expense
        have a (x y : ℕ) : x ≤ x-y+y := by omega
        exact_mod_cast a (eHi w*qHi (t-w)*20000)
            ((qLo t*20000+w*φLo t)*2^40)
    unfold slope
    rw [div_le_iff₀ (by unfold pos; positivity)]
    simp only [unit,pos] at g r l ⊢
    rw [show (expense w t : ℝ)*20000/(10^18*2^40*(w:ℝ)^2)*((w:ℝ)/20000)^2 =
        expense w t / (10^18*2^40*20000 : ℝ) by field_simp]
    linarith only [g, r, l, p]

def accum (f : ℕ → ℕ) : ℕ → ℕ
    | 0 => 0
    | n+1 => accum f n + f n

theorem accum_real (f : ℕ → ℕ) (n : ℕ) :
        (accum f n : ℝ) = ∑ i ∈ Finset.range n, (f i : ℝ) := by
    induction n with
    | zero => simp [accum]
    | succ n h => simp [accum, Finset.sum_range_succ, h]

def charge (T : ℕ → ℕ) (n : ℕ) := accum (fun i => (2*i+1)*qHi (T i)) n
def excess (T : ℕ → ℕ) (n w : ℕ) := accum (fun i => (2*i+1)*expense w (T i)) n
def refund (T : ℕ → ℕ) (n d : ℕ) :=
    accum (fun i => (2*(n-i)-1)*qHi (d-T i)) n

def scale (d n : ℕ) := (pos d / n)^2
def baseCost (T : ℕ → ℕ) (n d : ℕ) := scale d n * unit (charge T n)
def endCost (T : ℕ → ℕ) (n d : ℕ) := scale d n * unit (refund T n d)
def slopeCost (T : ℕ → ℕ) (n d w : ℕ) :=
    scale d n * (excess T n w * 20000 / (10^18 * 2^40 * (w:ℝ)^2))


/-- Enclose the local and outgoing charges for a whole interval of widths.
The excess local charge per unit variance lies below the chord through its
endpoint bounds. Each endpoint requires only one integer sum. -/
theorem bill_bound {u v n d : ℕ} {T : ℕ → ℕ} {a b M B V w : ℝ}
        (hu : 0 < u) (hv : u ≤ v)
        (ht : ∀ i < n, 20000+v ≤ T i ∧ T i + 20000 ≤ d)
        (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a+b = 1)
        (hw : 0 < w) (e : w = a*pos u+b*pos v) (hm : 0 ≤ M) (hp : 0 ≤ B) (hV : 0 ≤ V) :
        bill M B w V (pos d) n (pos ∘ T) ≤
            M * (baseCost T n d + V * (a*slopeCost T n d u + b*slopeCost T n d v)) +
            B * endCost T n d := by
    let L (j i : ℕ) := (expense j (T i) : ℝ)*20000 / (10^18 * 2^40 * (j:ℝ)^2)
    let A (i : ℕ) := (2*(i:ℝ)+1)*M*
        (unit (qHi (T i)) + (a*L u i+b*L v i)*V) +
        (2*((n:ℝ)-i)-1)*B*unit (qHi (d-T i))
    have h : bill M B w V (pos d) n (pos ∘ T) ≤ scale d n * ∑ i ∈ Finset.range n, A i := by
        apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
        refine Finset.sum_le_sum fun i hi => ?_
        have p := Finset.mem_range.mp hi
        obtain ⟨j,k⟩ := ht i p
        have y : (i:ℝ)+1 ≤ n := by exact_mod_cast p
        have r := slope_chord (u := pos u) (v := pos v) (t := pos (T i))
            (by unfold pos; positivity) (by have : 0 < v := hu.trans_le hv; unfold pos; positivity)
            hw ha hb hab e (by unfold pos; positivity)
        have z : slope w (pos (T i)) ≤ a*L u i + b*L v i :=
            r.trans (add_le_add
                (mul_le_mul_of_nonneg_left (slope_upper hu (by omega)) ha)
                (mul_le_mul_of_nonneg_left (slope_upper (hu.trans_le hv) j) hb))
        have c := tail_hi (i := d-T i) (by omega)
        rw [show pos (d-T i) = pos d - pos (T i) by
            unfold pos; rw [Nat.cast_sub (by omega)]; ring] at c
        exact add_le_add (mul_le_mul_of_nonneg_left
            (add_le_add (tail_hi (i := T i) (by omega)) (mul_le_mul_of_nonneg_right z hV))
            (by positivity : 0 ≤ (2*(i:ℝ)+1)*M))
            (mul_le_mul_of_nonneg_left c (mul_nonneg (by linarith) hp))
    refine h.trans_eq ?_
    unfold baseCost endCost slopeCost charge refund excess unit
    rw [accum_real, accum_real, accum_real, accum_real]
    simp only [Finset.sum_div, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i hi => ?_
    have p := Finset.mem_range.mp hi
    unfold A L unit
    simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_one, Nat.cast_ofNat,
        Nat.cast_sub (show 1 ≤ 2*(n-i) by omega), Nat.cast_sub p.le]
    ring

def within (T : ℕ → ℕ) (n d v : ℕ) :=
    (List.range n).all fun i => 20000+v ≤ T i && T i+20000 ≤ d

theorem within_spec {T : ℕ → ℕ} {n d v : ℕ} (h : within T n d v = true) :
        ∀ i < n, 20000+v ≤ T i ∧ T i+20000 ≤ d := by
    simpa [within, List.all_eq_true] using h

def valid (T : ℕ → ℕ) (n d a c : ℕ) : Bool :=
    charge T n * d^2 * 10^9 ≤ a * 10^18 * (20000*n)^2 &&
    refund T n d * d^2 * 10^9 ≤ c * 10^18 * (20000*n)^2

theorem valid_spec {T : ℕ → ℕ} {n d a c : ℕ} (hn : 0 < n) (h : valid T n d a c = true) :
        baseCost T n d ≤ a / (10^9:ℝ) ∧ endCost T n d ≤ c / (10^9:ℝ) := by
    simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at h
    have bound (x y : ℕ) (p : x*d^2*10^9 ≤ y*10^18*(20000*n)^2) :
            scale d n * unit x ≤ y / (10^9:ℝ) := by
        have r : (x:ℝ)*d^2*10^9 ≤ (y:ℝ)*10^18*(20000*n)^2 := by exact_mod_cast p
        unfold scale pos unit
        field_simp
        linarith only [r]
    exact ⟨bound _ _ h.1, bound _ _ h.2⟩

def validSlope (T : ℕ → ℕ) (n d w s : ℕ) : Bool :=
    decide (excess T n w * d^2 * 10^9 ≤ s * 10^18 * 2^40 * w^2 * 20000 * n^2)

theorem slope_spec {T : ℕ → ℕ} {n d w s : ℕ} (hn : 0 < n) (hw : 0 < w)
        (h : validSlope T n d w s = true) : slopeCost T n d w ≤ s / (10^9:ℝ) := by
    simp only [validSlope, decide_eq_true_eq] at h
    have r : (excess T n w:ℝ)*d^2*10^9 ≤ (s:ℝ)*10^18*2^40*w^2*20000*n^2 := by
        exact_mod_cast h
    unfold slopeCost scale pos
    field_simp
    linarith only [r]


def thresholds (xs : List ℕ) (i : ℕ) : ℕ := xs[i]?.getD 0

/- The upper length certificate uses a single trial at distance 7.5625 from
the mean. Its 32 thresholds are expressed in the same units as pos. -/

def longTrial := thresholds [
    81020, 84040, 85480, 86480, 87240, 87880, 88420, 88920,
    89360, 89760, 90160, 90520, 90880, 91220, 91560, 91900,
    92240, 92580, 92920, 93260, 93620, 93980, 94380, 94780,
    95240, 95720, 96280, 96900, 97680, 98660, 100120, 103140]

theorem long_base : valid longTrial 32 151250 93650 68695000 = true := by decide +kernel
theorem long_lo : validSlope longTrial 32 151250 5220 1701000 = true := by decide +kernel
theorem long_hi : validSlope longTrial 32 151250 7720 2200000 = true := by decide +kernel

theorem long_bill {M B θ V : ℝ} (hm : 0 ≤ M) (hb : 0 ≤ B) (hθ : θ ∈ Icc (0:ℝ) 0.125)
        (hv : 0 ≤ V) (hu : V ≤ 0.021-θ^2) :
        bill M B (0.386-θ) V 7.5625 32 (pos ∘ longTrial) ≤
        M*(0.00009365 + (0.021-θ^2)*(0.0022-0.003992*θ)) + B*0.068695 := by
    have e := bill_bound (u := 5220) (v := 7720) (n := 32) (d := 151250) (T := longTrial)
        (by decide) (by decide) (within_spec (by decide +kernel))
        (a := 8*θ) (b := 1-8*θ) (w := 0.386-θ)
        (by linarith [hθ.1]) (by linarith [hθ.2]) (by ring) (by linarith [hθ.2])
        (by norm_num [pos]; ring) hm hb hv
    rw [show pos 151250 = 7.5625 by norm_num [pos]] at e
    obtain ⟨g,h⟩ := valid_spec (by decide) long_base
    have u := slope_spec (by decide) (by decide) long_lo
    have v := slope_spec (by decide) (by decide) long_hi
    apply e.trans
    refine add_le_add (mul_le_mul_of_nonneg_left (add_le_add (by norm_num at g; linarith only [g])
        (mul_le_mul_of_nonneg_left ?_ hv |>.trans
            (mul_le_mul_of_nonneg_right hu (by linarith [hθ.2])))) hm)
        (mul_le_mul_of_nonneg_left (by norm_num at h; linarith only [h]) hb)
    linarith only [mul_le_mul_of_nonneg_left u (by linarith [hθ.1] : 0 ≤ 8*θ),
        mul_le_mul_of_nonneg_left v (by linarith [hθ.2] : 0 ≤ 1-8*θ)]


theorem surv_pos (x : ℝ) : 0 < survival x := Anchor.source_Ioi x

theorem surv_anti : Antitone survival := by
    intro x y h
    rw [survival_eq, survival_eq]
    apply Q_anti
    gcongr

theorem hazard {x y : ℝ} (hx : 0 < x) (h : x ≤ y) :
        sourcePDF x * survival y ≤ sourcePDF y * survival x := by
    simp only [survival_eq, sourcePDF, pdf_eq]
    linarith only [ratio_anti (show 0 < x/5 by positivity) (show x/5 ≤ y/5 by gcongr)]

theorem ratio_shift {x y s : ℝ} (hx : 0 < x) (h : x ≤ y) (hs : 0 ≤ s) :
        survival (y+s)*survival x ≤ survival (x+s)*survival y := by
    have der (t : ℝ) : HasDerivAt (fun r => survival (r+s)) (-sourcePDF (t+s)) t := by
        have a : HasDerivAt survival (-sourcePDF (t+s)) ((fun r => r+s) t) :=
            SeventhTest.survival_deriv (t+s)
        simpa only [mul_one, Function.comp_def] using a.comp t ((hasDerivAt_id' t).add_const s)
    have p := le_of_deriv_Icc (F := fun t => -(survival (t+s)/survival t)) h
        (fun t _ _ => ((der t).div (SeventhTest.survival_deriv t)
            (surv_pos t).ne').neg) (fun t ht _ => by
                rw [neg_nonneg]
                exact div_nonpos_of_nonpos_of_nonneg
                    (by linarith only [hazard (hx.trans_le ht) (le_add_of_nonneg_right hs)])
                    (sq_nonneg _))
    simpa only [neg_le_neg_iff, div_le_div_iff₀ (surv_pos y) (surv_pos x)] using p

theorem surv_exp {x y : ℝ} (hx : 10 ≤ x) (hy : y ≤ 22.25) (h : x ≤ y) :
        survival x ≤ survival y * exp (y-x) := by
    have p := le_of_deriv_Icc (F := fun t => survival t * exp (t-x)) h
        (fun t _ _ => (SeventhTest.survival_deriv t).mul
            ((hasDerivAt_id' t).sub_const x).exp) (fun t ht ty => by
                have hp : 0 < t := by linarith
                have e := Excess.mean_le hp
                rw [le_div_iff₀ hp] at e
                have m : Excess.mean t ≤ 25 := by
                    by_contra! a
                    nlinarith only [e, mul_le_mul (show 10 ≤ t by linarith)
                        (show 2.75 ≤ Excess.mean t-t by linarith) (by linarith) hp.le]
                have d := mul_le_mul_of_nonneg_left m (surv_pos t).le
                rw [first_moment hp.le] at d
                linarith only [mul_le_mul_of_nonneg_right d (exp_pos (t-x)).le])
    simp only [sub_self, exp_zero, mul_one] at p
    exact p

theorem surv_growth {x y : ℝ} (hx : 10 ≤ x) (hy : y ≤ 22.25) (h : x ≤ y)
        (hd : y-x ≤ 1) : survival x ≤ survival y * (1+1.72*(y-x)) := by
    refine (surv_exp hx hy h).trans (mul_le_mul_of_nonneg_left ?_ (surv_pos _).le)
    have e := convexOn_exp.2 (mem_univ (0:ℝ)) (mem_univ 1)
        (sub_nonneg.mpr hd) (sub_nonneg.mpr h) (by ring)
    simp only [smul_eq_mul, mul_zero, zero_add, mul_one, exp_zero] at e
    linarith only [e, mul_le_mul_of_nonneg_left
        (show exp 1 ≤ 2.72 by exp_bound) (sub_nonneg.mpr h)]

theorem moment_upper {x y M : ℝ} (hx : 0 < x) (h : x ≤ y)
        (hm : 5*phi (x/5) ≤ (x+M)*survival x) : Excess.mean y-y ≤ M := by
    apply le_of_mul_le_mul_left _ (surv_pos y)
    have f := first_moment (hx.le.trans h)
    rw [sourcePDF, pdf_eq, survival_eq] at f
    rw [survival_eq] at hm ⊢
    have p := mean_tail (k := 1) (M := M) (by norm_num)
        (show 0 < x/5 by positivity) (by linarith only [hm]) (show x/5 ≤ y/5 by gcongr)
    linarith only [p,f]

theorem tail_move {x y d z E : ℝ} (hx : 5 ≤ x) (h : x ≤ y)
        (hd : 0 ≤ d) (hz : d ≤ z)
        (he : move (x+d) (x+d) ≤ survival x * E) :
        move (y+z) (y+z) ≤ survival y * E := by
    let N := move (x+d) (x+d) / survival (x+d)
    have nn : 0 ≤ N := div_nonneg (move_nonnegative (by linarith) _) (surv_pos _).le
    have en : N*survival (x+d) = move (x+d) (x+d) :=
        div_mul_cancel₀ _ (surv_pos _).ne'
    have p := sq_tail (n := N) (show 1 ≤ (x+d)/5 by linarith)
        (by
            unfold move at en
            rw [survival_eq, sourcePDF, pdf_eq] at en
            linarith only [en]) (show (x+d)/5 ≤ (y+z)/5 by linarith)
    have u : move (y+z) (y+z) ≤ N*survival (y+z) := by
        unfold move
        rw [survival_eq, sourcePDF, pdf_eq]
        linarith only [p]
    refine u.trans ((mul_le_mul_of_nonneg_left (surv_anti (by linarith : y+d ≤ y+z)) nn).trans ?_)
    apply le_of_mul_le_mul_right _ (surv_pos x)
    linarith only [mul_le_mul_of_nonneg_left (ratio_shift (by linarith : 0 < x) h hd) nn,
        mul_le_mul_of_nonneg_right (en.le.trans he) (surv_pos y).le]


def localCharge (θ : ℝ) := 0.00009365 + (0.021-θ^2)*(0.0022-0.003992*θ)

/-- Write the length as 4.25 + v. The survival ratio grows at most linearly
in v on this interval. The remaining quadratic in the mean displacement
is bounded by completing the square. -/
theorem strict_long {m e R θ v : ℝ} (hθ : θ ∈ Icc (0:ℝ) 0.125) (hv : v ∈ Icc (0:ℝ) 1)
        (hR : 0 ≤ R)
        (base : e + 0.06880 + R*(0.00009365+0.005375*0.001701) + 0.0002 ≤
            (3.984375-3.4375)*(3.984375+3.4375-2*m)/25)
        (lo : -0.006 ≤ 2*(3.4375-m)/25 - R*(0.25*0.001701+0.005375*0.003992))
        (hi : 0.1-0.00025*R ≤ 2*(3.4375-m)/25 - R*(0.25*0.001701+0.005375*0.003992))
        (grad : 1.72*(R+1)*0.00014 ≤ (2*(3.4375-m)-1.25)/25) :
        let y := 3.3125+θ-v
        e + 0.06880 + (R + 1.72*(R+1)*v)*localCharge θ <
            (3.984375-y)*(3.984375+y-2*m)/25 := by
    intro y
    let r := 0.125-θ
    have hr : 0 ≤ r := sub_nonneg.mpr hθ.2
    have hs : r ≤ 0.125 := sub_le_self _ hθ.1
    have top : localCharge θ ≤ 0.00014 := by
        unfold localCharge
        linarith only [mul_le_mul (show 0.021-θ^2 ≤ 0.021 by nlinarith)
            (show 0.0022-0.003992*θ ≤ 0.0022 by linarith [hθ.1])
            (by linarith [hθ.2]) (by norm_num)]
    have bound : localCharge θ ≤ 0.00009365 + 0.005375*0.001701 +
            (0.25*0.001701+0.005375*0.003992)*r - 0.000703*r^2 := by
        unfold localCharge r
        unfold r at hr
        linarith only [pow_nonneg hr 3]
    let p := 2*(3.4375-m)/25 - R*(0.25*0.001701+0.005375*0.003992)
    have minval : -0.0002 < p*r + (0.000703*R-0.04)*r^2 := by
        rcases le_total R 150 with t|t
        · have q : 0.01 ≤ p := by unfold p; linarith
          linarith only [mul_le_mul_of_nonneg_right q hr,
              mul_le_mul_of_nonneg_right hs hr, mul_nonneg hR (sq_nonneg r), hr]
        · have q : -0.006 ≤ p := lo
          linarith only [mul_le_mul_of_nonneg_right q hr,
              mul_le_mul_of_nonneg_right t (sq_nonneg r), sq_nonneg (r-0.046),sq_nonneg r,hr]
    have loss := mul_le_mul_of_nonneg_left top
        (show 0 ≤ 1.72*(R+1)*v from mul_nonneg (by positivity) hv.1)
    have step := mul_le_mul_of_nonneg_right grad hv.1
    have q := mul_le_mul_of_nonneg_right (show v+2*r ≤ 1.25 by linarith [hv.2]) hv.1
    unfold y
    unfold p r at minval
    unfold r at bound q
    linarith only [minval, base, mul_le_mul_of_nonneg_left bound hR, loss, step, q]

def Row (i j m e r shift gap : ℕ) : Prop :=
    5000000 * φHi i ≤ (250*i+m)*qLo i ∧
    (400000000 + (i+shift)^2)*qHi (i+shift) ≤
        20000*(i+shift)*φLo (i+shift) + 400*e*qLo i ∧
    10*qHi (j-gap) ≤ (r+10)*qLo j

instance (i j m e r shift gap : ℕ) : Decidable (Row i j m e r shift gap) := by
    unfold Row
    infer_instance

abbrev upperRow (i j m e r : ℕ) := Row i j m e r 15937 33000

def cut (i : ℕ) : ℝ := i / 4000

theorem cut_eq (i : ℕ) : cut i / 5 = pos i := by
    unfold cut pos
    ring

theorem row_spec {i j m e r shift gap : ℕ} (hi : 20000 ≤ i) (hj : 20000+gap ≤ j)
        (u : Row i j m e r shift gap) :
        5*phi (cut i / 5) ≤ (cut i + (m:ℝ)/10^6)*survival (cut i) ∧
        move (cut i + cut shift) (cut i + cut shift) ≤ survival (cut i)*((e:ℝ)/10^6) ∧
        survival (cut j-cut gap) ≤ ((r:ℝ)/10+1)*survival (cut j) := by
    obtain ⟨p,q,s⟩ := u
    have a : 5000000 * (φHi i:ℝ) ≤ (250*(i:ℝ)+m)*qLo i := by exact_mod_cast p
    have b : (400000000 + ((i:ℝ)+shift)^2)*(qHi (i+shift):ℝ) ≤
            20000*((i:ℝ)+shift)*φLo (i+shift) + 400*(e:ℝ)*qLo i := by exact_mod_cast q
    have c : 10*(qHi (j-gap):ℝ) ≤ ((r:ℝ)+10)*qLo j := by exact_mod_cast s
    rw [survival_eq, cut_eq, survival_eq, survival_eq, cut_eq,
        show (cut j - cut gap)/5 = pos (j-gap) by
            unfold cut pos; rw [Nat.cast_sub (by omega)]; ring]
    refine ⟨?_,?_,?_⟩
    · refine (mul_le_mul_of_nonneg_left (phi_hi i) (by norm_num : (0:ℝ) ≤ 5)).trans
          (le_trans ?_ (mul_le_mul_of_nonneg_left (tail_lo hi) (by unfold cut; positivity)))
      unfold unit cut
      linarith only [a]
    · rw [move, sourcePDF, pdf_eq, survival_eq,
          show (cut i+cut shift)/5 = pos (i+shift) by unfold cut pos; rw [Nat.cast_add]; ring]
      have l := mul_le_mul_of_nonneg_right (tail_lo hi) (show 0 ≤ (e:ℝ)/10^6 by positivity)
      have k := mul_le_mul_of_nonneg_left (tail_hi (i := i+shift) (by omega))
          (show 0 ≤ (cut i+cut shift)^2+25 by positivity)
      have v := mul_le_mul_of_nonneg_left (phi_lo (i+shift))
          (show 0 ≤ cut i+cut shift by unfold cut; positivity)
      simp only [unit,cut] at l k v ⊢
      linarith only [b, l, k, v]
    · refine (tail_hi (i := j-gap) (by omega)).trans
          (le_trans ?_ (mul_le_mul_of_nonneg_left (tail_lo (i := j) (by omega)) (by positivity)))
      unfold unit
      linarith only [c]


abbrev Fine (q : Slice) :=
    Projection Level.second q none 2.16 (79/16) 0.386 (1/8) 0.021 0.0417 (90/512)

theorem fine_region {q : Slice} (p : Fine q) :
        q.a ∈ Icc (5:ℝ) 12.995 ∧ q.c-q.a ∈ Ioo (19/8:ℝ) 4 ∧
        q.b-q.c ∈ Ioo (2.16:ℝ) 5.25 ∧ q.mean-q.c ∈ Icc (0:ℝ) 0.125 := by
    refine ⟨p.region, p.offset, p.length, ?_, ?_⟩
    · rw [p.start]
      exact sub_nonneg.mpr p.eligible.average.1
    · linarith only [p.moments.mean]

theorem long_region {q : Slice} (p : Fine q) (hl : 4.25 ≤ q.b-q.c)
        {i j m e r : ℕ} (hi : 20000 ≤ i) (hj : 53000 ≤ j)
        (u : upperRow i j m e r) (cell : q.c+4.25 ∈ Icc (cut i) (cut j)) :
        Excess.mean q.b - q.b ≤ (m:ℝ)/10^6 ∧
        move (q.b+3.984375) (q.b+3.984375) ≤ survival q.b*((e:ℝ)/10^6) ∧
        localMass q ≤ survival q.b*((r:ℝ)/10 + 1.72*((r:ℝ)/10+1)*(q.b-q.c-4.25)) := by
    obtain ⟨a,c,b,_⟩ := fine_region p
    obtain ⟨g,h,k⟩ := row_spec (gap := 33000) (shift := 15937) hi hj u
    rw [show cut 15937 = 3.98425 by norm_num [cut]] at h
    rw [show cut 33000 = 8.25 by norm_num [cut]] at k
    have x : 5 ≤ cut i := by
        have y : (20000:ℝ) ≤ i := by exact_mod_cast hi
        unfold cut
        linarith
    have y : cut i ≤ q.b := by linarith [cell.1]
    refine ⟨moment_upper (by linarith) y g, tail_move x y (by norm_num) (by norm_num) h, ?_⟩
    let R : ℝ := r/10
    have d := ratio_shift (show 0 < q.c-4 by linarith [a.1,c.1])
        (show q.c-4 ≤ cut j-8.25 by linarith [cell.2]) (show (0:ℝ) ≤ 8.25 by norm_num)
    rw [sub_add_cancel, show q.c-4+8.25 = q.c+4.25 by ring] at d
    have t : survival q.a ≤ (R+1)*survival (q.c+4.25) := by
        apply (surv_anti (show q.c-4 ≤ q.a by linarith [c.2])).trans
        apply le_of_mul_le_mul_left _ (surv_pos (cut j))
        unfold R
        linarith only [d, mul_le_mul_of_nonneg_right k (surv_pos (q.c+4.25)).le]
    have s := surv_growth (show 10 ≤ q.c+4.25 by linarith [a.1,c.1])
        (show q.b ≤ 22.25 by linarith [a.2,c.2,b.2]) (by linarith) (by linarith [b.2])
    have w : localMass q = survival q.a - survival q.b := by
        rw [localMass,source_Ioo p.eligible.ordered,survival_eq,survival_eq]
    rw [w]
    unfold R at t
    linarith only [t, mul_le_mul_of_nonneg_left s (by positivity : 0 ≤ (r:ℝ)/10+1)]

theorem mass_second {b : ℝ} (hb : b ≤ 22.25) : 1 ≤ 240000 * survival b := by
    apply le_trans _ (mul_le_mul_of_nonneg_left (surv_anti hb) (by norm_num))
    rw [survival_eq, show (22.25:ℝ)/5 = pos 89000 by norm_num [pos]]
    have p : 4200000000000 ≤ qLo 89000 := by decide +kernel
    have r : (4200000000000:ℝ) ≤ qLo 89000 := by exact_mod_cast p
    have a := tail_lo (i := 89000) (by decide)
    unfold unit at a
    linarith only [r,a]
theorem tiny_tail {t : ℝ} {j a : ℕ} (h : pos j ≤ t) (hj : 20000 ≤ j) (p : qHi j ≤ a) :
        Q t ≤ unit a := by
    apply (Q_anti h).trans ((tail_hi hj).trans _)
    unfold unit
    gcongr

theorem long_overhead {w : ℝ} (hw : w ≤ 0.386) :
        overhead 7.5625 (7.5625+5.157) w 240000 ≤ 0.0001 := by
    have a := tiny_tail (t := 4) (j := 80000) (a := 32000000000000)
        (by norm_num [pos]) (by decide) (by decide +kernel)
    have b := tiny_tail (t := 7.5625+5.157-5) (j := 154000) (a := 10000)
        (by norm_num [pos]) (by decide) (by decide +kernel)
    have c := tiny_tail (t := 7.5625-w) (j := 142000) (a := 1000000)
        (by norm_num [pos]; linarith) (by decide) (by decide +kernel)
    unfold overhead
    unfold unit at a b c
    linarith only [a,b,c]


theorem long_obstruction {q : Slice} (p : Fine q) (hl : 4.25 ≤ q.b-q.c) :
        let θ := q.mean-q.c
        let y := 3.3125+θ-(q.b-q.c-4.25)
        survival q.b * ((3.984375-y)*(3.984375+y-2*(Excess.mean q.b-q.b))/25-0.0688) ≤
            move (q.b+3.984375) (q.b+3.984375) + localMass q*localCharge θ := by
    intro θ y
    obtain ⟨a,c,b,t⟩ := fine_region p
    have bp := surv_pos q.b
    have mp : 0 < localMass q := Anchor.source_Ioo p.eligible.ordered
    have z : knot 255 ^ 2 ≤ 25*q.price := by
        norm_num [knot]
        linarith only [p.floor, pow_le_pow_left₀ (show (0:ℝ) ≤ 4.25-90/512 by norm_num)
            (sub_le_sub hl (le_refl _)) 2]
    have h := score (g := 255) (G := 0) (J := 0) (β := 0) (δ := 7.5625)
        (lo := θ) (hi := θ) (n := 32) (T := pos ∘ longTrial) p
        (by linarith [a.1,c.1]) ⟨le_rfl,le_rfl⟩ t.1 (by unfold θ; linarith [t.2])
        (by unfold θ; linarith [t.2]) (by unfold θ; linarith [t.1])
        (by norm_num [Level.second]) (H := 240000) (by norm_num)
        (mass_second (by linarith [a.2,c.2,b.2])) (by decide)
        (by intro i _; unfold Function.comp pos; positivity) le_rfl (by simp)
        (cone_grid z) (by simpa using quadratic_sum q.b 255)
    let V := varianceCap 0.386 0.021 θ θ
    have hv : 0 ≤ V := by
        unfold V varianceCap θ
        exact le_min (by nlinarith [t.1,t.2]) (mul_nonneg (by linarith [t.2]) t.1)
    have w := long_bill mp.le bp.le t hv (min_le_left _ _)
    have d := long_overhead (show 0.386-θ ≤ 0.386 by unfold θ; linarith [t.1])
    have eq : knot 255 = 3.984375 := by norm_num [knot]
    dsimp only at h
    rw [eq, show q.mean + 7.5625 - q.b = y by unfold y θ; ring] at h
    change survival q.b * (_ + 0 + 0 - overhead 7.5625 (7.5625+5.157)
        (0.386-θ) 240000 - _) ≤ _ at h
    unfold localCharge
    unfold V at w
    unfold θ at h d ⊢
    linarith only [h, w, mul_le_mul_of_nonneg_left d bp.le, bp]

theorem long_exclude {q : Slice} (p : Fine q) (hl : 4.25 ≤ q.b-q.c)
        {i j m e r : ℕ} (hi : 20000 ≤ i) (hj : 53000 ≤ j)
        (u : upperRow i j m e r) (cell : q.c+4.25 ∈ Icc (cut i) (cut j))
        (bounds :
            let M := (m:ℝ)/10^6
            let E := (e:ℝ)/10^6
            let R := (r:ℝ)/10
            E + 0.0688 + R*(0.00009365+0.005375*0.001701) + 0.0002 ≤
                (3.984375-3.4375)*(3.984375+3.4375-2*M)/25 ∧
            -0.006 ≤ 2*(3.4375-M)/25 - R*(0.25*0.001701+0.005375*0.003992) ∧
            0.1-0.00025*R ≤ 2*(3.4375-M)/25 - R*(0.25*0.001701+0.005375*0.003992) ∧
            1.72*(R+1)*0.00014 ≤ (2*(3.4375-M)-1.25)/25) : False := by
    obtain ⟨_,_,b,t⟩ := fine_region p
    obtain ⟨a,f,g⟩ := long_region p hl hi hj u cell
    obtain ⟨v,x,y,z⟩ := bounds
    have l := strict_long (m := Excess.mean q.b-q.b) (e := (e:ℝ)/10^6) (R := (r:ℝ)/10)
        t (show q.b-q.c-4.25 ∈ Icc (0:ℝ) 1 from
            ⟨by linarith,by linarith [b.2]⟩) (by positivity)
        (by linarith only [v,a]) (by linarith only [x,a])
        (by linarith only [y,a]) (by linarith only [z,a])
    have h : 0 ≤ localCharge (q.mean-q.c) := by
        unfold localCharge
        exact add_nonneg (by norm_num)
            (mul_nonneg (by nlinarith [t.1,t.2]) (by linarith [t.2]))
    linarith only [long_obstruction p hl, mul_lt_mul_of_pos_left l (surv_pos q.b),
        f, mul_le_mul_of_nonneg_right g h]


theorem length_upper (q : Slice) (p : Fine q) : q.b-q.c < 4.25 := by
    by_contra! hl
    obtain ⟨a,c,_,_⟩ := fine_region p
    have l : cut 46500 ≤ q.c+4.25 := by norm_num [cut]; linarith [a.1,c.1]
    have u : q.c+4.25 ≤ cut 85000 := by norm_num [cut]; linarith [a.2,c.2]
    rcases le_total (q.c+4.25) (cut 55000) with u55000|l55000
    · exact long_exclude p hl (by decide) (by decide)
          (show upperRow 46500 55000 1695062 12750 448 by decide +kernel)
          ⟨l,u55000⟩ (by norm_num)
    rcases le_total (q.c+4.25) (cut 67000) with u67000|l67000
    · exact long_exclude p hl (by decide) (by decide)
          (show upperRow 55000 67000 1508884 7707 1094 by decide +kernel)
          ⟨l55000,u67000⟩ (by norm_num)
    rcases le_total (q.c+4.25) (cut 76000) with u76000|l76000
    · exact long_exclude p hl (by decide) (by decide)
          (show upperRow 67000 76000 1301023 3847 2171 by decide +kernel)
          ⟨l67000,u76000⟩ (by norm_num)
    rcases le_total (q.c+4.25) (cut 81000) with u81000|l81000
    · exact long_exclude p hl (by decide) (by decide)
          (show upperRow 76000 81000 1176565 2311 3192 by decide +kernel)
          ⟨l76000,u81000⟩ (by norm_num)
    rcases le_total (q.c+4.25) (cut 83600) with u83600|l83600
    · exact long_exclude p hl (by decide) (by decide)
          (show upperRow 81000 83600 1116484 1748 3903 by decide +kernel)
          ⟨l81000,u83600⟩ (by norm_num)
    rcases le_total (q.c+4.25) (cut 84640) with u84640|l84640
    · exact long_exclude p hl (by decide) (by decide)
          (show upperRow 83600 84640 1087437 1513 4232 by decide +kernel)
          ⟨l83600,u84640⟩ (by norm_num)
    exact long_exclude p hl (by decide) (by decide)
          (show upperRow 84640 85000 1076208 1429 4352 by decide +kernel)
          ⟨l84640,u⟩ (by norm_num)


/-- Lower the entire truncated parabola by the price deficit. Every action
to its left pays at least this much by the test at the cut. -/
theorem shifted_grid {q : Slice} {n : ℕ} {J : ℝ} (h : J ≤ 0)
        (p : knot n ^ 2 / 25 + J ≤ q.price) :
        gridCheck (q.u-q.b) q.h n (fun i => parabola n i + J) := by
    intro i hi
    right
    intro d r hr
    have x : knot i ≤ knot n := by unfold knot; gcongr
    change (knot n - knot i)^2/25 + J ≤ (q.u-q.b+d-knot i)^2/25+r
    rcases le_total (q.u-q.b+d) (knot n) with t|t
    · have b := hr.tested
      unfold Slice.price at p
      linarith only [p,b,mul_le_mul_of_nonneg_right t
          (show 0 ≤ knot i by unfold knot; positivity)]
    · have g := pow_le_pow_left₀ (sub_nonneg.mpr x) (sub_le_sub t (le_refl (knot i))) 2
      linarith only [g,h,hr.risk_nn]

theorem shifted_sum {n : ℕ} (hn : 1 ≤ n) (b : ℝ) {J : ℝ} (h : J ≤ 0) :
        move b (b+knot n) - move (b+knot n) (b+knot n) + survival b*J ≤
        ∑ i ∈ Finset.range n, (parabola n i + J) * weight b i := by
    simp_rw [add_mul, Finset.sum_add_distrib, ← Finset.mul_sum]
    refine add_le_add (quadratic_sum b n) ?_
    rw [mul_comm (survival b)]
    apply mul_le_mul_of_nonpos_left _ h
    have k : 1/64 ≤ knot n := by
        unfold knot
        gcongr
        exact_mod_cast hn
    have a : excessCall (b+knot n) ≤ excessCall (b+knot n-1/64) := by
        have v := le_of_deriv_Icc (F := fun t => -excessCall t)
            (show b+knot n-1/64 ≤ b+knot n by linarith)
            (fun t _ _ => (call_deriv t).neg) (fun t _ _ => by simpa using (surv_pos t).le)
        simpa using v
    rw [weights, call, max_eq_right (by linarith : b ≤ b+knot n-1/64)]
    unfold excessCall at a ⊢
    linarith only [a]

def reward (D s k t : ℝ) :=
    2*t*(0.9999*D-0.126) -
    t^2 * 1.676 * (exp (0.555*s^2) + exp (0.555*(D-s)^2)/k)

def creditAt (D s k t : ℝ) :=
    0.989*(reward D s k t - k*(3.328125^2 - (D-2.5625)^2)/25)

theorem tilt_upper {s D : ℝ} (hs : s ∈ Icc (2.4:ℝ) 2.9) (hd : 0 ≤ D) :
        0.9999*D-0.126 ≤
            (D+0.053)*(1-Q (2.25*s))-0.0551*tiltMass 2.25 s 0.386 := by
    have p := tiny_tail (t := 2.25*s) (j := 100000) (a := 100000000000000)
        (by norm_num [pos]; linarith [hs.1]) (by decide) (by decide +kernel)
    have q : tiltMass 2.25 s 0.386 ≤ 3.15 := by
        refine (exp_le_exp.mpr (show s*0.386+(0.386/2.25)^2/2 ≤ 1.14 by
            linarith [hs.2])).trans ?_
        exp_bound
    unfold unit at p
    linarith only [q, mul_le_mul_of_nonneg_left p (show 0 ≤ D+0.053 by positivity)]

theorem energy_upper (s d : ℝ) :
        2.25^2 * energy 2.25 s d ≤ 1.676 * exp (0.555*(d-s)^2) := by
    have p : 0 < (2:ℝ)*2.25^2-1 := by norm_num
    have q : (2.25:ℝ)^2 ≤ 1.676*√(2*2.25^2-1) := by
        apply le_of_sq_le_sq _ (by positivity)
        rw [mul_pow, sq_sqrt p.le]
        norm_num
    have r : 2.25^2 / ((2:ℝ)*2.25^2-1) * (s-d)^2 ≤ 0.555*(d-s)^2 := by
        rw [sub_sq_comm d s]
        exact mul_le_mul_of_nonneg_right (by norm_num) (sq_nonneg _)
    rw [energy, ← mul_div_assoc, div_le_iff₀ (sqrt_pos.mpr p)]
    linarith only [mul_le_mul q (exp_le_exp.mpr r) (exp_pos _).le (by positivity)]

theorem reward_bound {s D k t : ℝ} (hs : s ∈ Icc (2.4:ℝ) 2.9) (hd : 0 ≤ D)
        (hk : 0 < k) (ht : 0 ≤ t) :
        reward D s k t ≤ dual 2.25 s D k (D+0.053) 0.0551 0.386 (2.25*t) := by
    have g := energy_upper s 0
    rw [zero_sub, neg_sq] at g
    have h := div_le_div_of_nonneg_right (energy_upper s D) hk.le
    rw [mul_div_assoc, mul_div_assoc] at h
    unfold dual reward
    rw [show ∀ x : ℝ, 2*(2.25*t)*x/2.25 = 2*t*x from fun x => by ring]
    linarith only [mul_le_mul_of_nonneg_left (tilt_upper hs hd) ht,
        mul_le_mul_of_nonneg_left g (sq_nonneg t), mul_le_mul_of_nonneg_left h (sq_nonneg t)]

theorem mean_drift (x : ℝ) (hx : 0 < x) :
        drift x 0.386 0.125 0.021 ≤ 0.0551*exp (x*0.386)-0.053 := by
    refine (min_le_right _ _).trans ?_
    rw [div_le_iff₀ (exp_pos _)]
    have p : 0.989 ≤ exp (-(0.021/2)) := by exp_bound
    have h := one_le_exp (mul_nonneg hx.le (show (0:ℝ) ≤ 0.386 by norm_num))
    rw [show ∀ x : ℝ, x/0.386 = x*500/193 from fun x => by ring]
    linarith only [h,mul_le_mul_of_nonneg_left p
        (show 0 ≤ 0.0551*exp (x*0.386)-0.053 by linarith)]


def sample (D k t A B : ℝ) :=
    0.989 * (2*t*(0.9999*D-0.126) - t^2*1.676*(A+B/k) -
        k*(3.328125^2-(D-2.5625)^2)/25)

/-- Bound the Gaussian energy between samples by convexity. The quadratic
price term contributes at most one quarter of the squared interval width. -/
theorem credit_chord {D l r s k t A B C : ℝ} (hd : D ∈ Icc l r) (hlt : l < r)
        (hk : 0 < k) (a : exp (0.555*s^2) ≤ A)
        (b : exp (0.555*(l-s)^2) ≤ B) (c : exp (0.555*(r-s)^2) ≤ C)
        (u : 0.0404 + 0.989*k*(r-l)^2/100 ≤ sample l k t A B)
        (v : 0.0404 + 0.989*k*(r-l)^2/100 ≤ sample r k t A C) :
        0.0404 ≤ creditAt D s k t := by
    let x := (r-D)/(r-l)
    let y := (D-l)/(r-l)
    have p : 0 < r-l := by linarith
    have hx : 0 ≤ x := div_nonneg (sub_nonneg.mpr hd.2) p.le
    have hy : 0 ≤ y := div_nonneg (sub_nonneg.mpr hd.1) p.le
    have xy : x+y = 1 := by unfold x y; field_simp; ring
    have e : D = x*l+y*r := by unfold x y; field_simp; ring
    have f : (D-s)^2 ≤ x*(l-s)^2 + y*(r-s)^2 := by
        linarith only [mul_nonneg (mul_nonneg hx hy) (sq_nonneg (l-r)),
            congrArg (fun z => (z-s)^2) e,
            congrArg (fun z => (x*l^2+y*r^2-s^2)*z) xy]
    have z : exp (0.555*(D-s)^2) ≤ x*B+y*C := by
        have h := convexOn_exp.2 (mem_univ (0.555*(l-s)^2)) (mem_univ (0.555*(r-s)^2))
            hx hy xy
        simp only [smul_eq_mul] at h
        exact (exp_le_exp.mpr (by linarith only [f])).trans
            (h.trans (add_le_add (mul_le_mul_of_nonneg_left b hx)
                (mul_le_mul_of_nonneg_left c hy)))
    have m : x*(l-2.5625)^2 + y*(r-2.5625)^2 ≤ (D-2.5625)^2+(r-l)^2/4 := by
        linarith only [sq_nonneg (D-(l+r)/2),
            congrArg (fun z => (l+r-2*2.5625)*z) e,
            congrArg (fun z => (2.5625^2-l*r)*z) xy]
    have h := add_le_add (mul_le_mul_of_nonneg_left u hx) (mul_le_mul_of_nonneg_left v hy)
    unfold sample at h
    rw [← add_mul,xy,one_mul] at h
    unfold creditAt reward
    have q := div_le_div_of_nonneg_right z hk.le
    rw [add_div,mul_div_assoc,mul_div_assoc] at q
    linarith only [h,mul_le_mul_of_nonneg_left m hk.le,
        mul_le_mul_of_nonneg_left (add_le_add a q) (sq_nonneg t),
        congrArg (fun z => t*z) e, congrArg (fun z => (2*t*0.126 +
            t^2*1.676*A + k*3.328125^2/25)*z) xy]

theorem short_dual {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.8925) :
        ∃ s k t : ℝ, s ∈ Icc (2.4:ℝ) 2.9 ∧ 0.41 ≤ k ∧ 0 ≤ t ∧
            0.0404 ≤ creditAt D s k t := by
    obtain ⟨l,r⟩ := hd
    rcases le_total D 5.1225 with r0|l1
    · refine ⟨2.682, 0.41, 0.0258, by norm_num [mem_Icc], by norm_num, by norm_num,
          credit_chord (A := 54.18) (B := 12.42) (C := 27.27)
              ⟨l,r0⟩ (by norm_num) (by norm_num) ?_ ?_ ?_ ?_ ?_⟩
      all_goals first | exp_bound | norm_num [sample]
    rcases le_total D 5.2825 with r1|l2
    · refine ⟨2.768, 0.41, 0.02067, by norm_num [mem_Icc], by norm_num, by norm_num,
          credit_chord (A := 70.27) (B := 21.69) (C := 33.42)
              ⟨l1,r1⟩ (by norm_num) (by norm_num) ?_ ?_ ?_ ?_ ?_⟩
      all_goals first | exp_bound | norm_num [sample]
    rcases le_total D 5.4225 with r2|l3
    · refine ⟨2.825, 0.41, 0.01779, by norm_num [mem_Icc], by norm_num, by norm_num,
          credit_chord (A := 83.87) (B := 28.56) (C := 42.3)
              ⟨l2,r2⟩ (by norm_num) (by norm_num) ?_ ?_ ?_ ?_ ?_⟩
      all_goals first | exp_bound | norm_num [sample]
    rcases le_total D 5.5625 with r3|l4
    · refine ⟨2.866, 0.434, 0.01599, by norm_num [mem_Icc], by norm_num, by norm_num,
          credit_chord (A := 95.47) (B := 37.62) (C := 56.57)
              ⟨l3,r3⟩ (by norm_num) (by norm_num) ?_ ?_ ?_ ?_ ?_⟩
      all_goals first | exp_bound | norm_num [sample]
    rcases le_total D 5.7025 with r4|l5
    · refine ⟨2.87, 0.561, 0.01631, by norm_num [mem_Icc], by norm_num, by norm_num,
          credit_chord (A := 96.69) (B := 55.9) (C := 85.87)
              ⟨l4,r4⟩ (by norm_num) (by norm_num) ?_ ?_ ?_ ?_ ?_⟩
      all_goals first | exp_bound | norm_num [sample]
    refine ⟨2.842, 1.07, 0.01889, by norm_num [mem_Icc], by norm_num, by norm_num,
          credit_chord (A := 88.48) (B := 93.81) (C := 174.97)
              ⟨l5,r⟩ (by norm_num) (by norm_num) ?_ ?_ ?_ ?_ ?_⟩
    all_goals first | exp_bound | norm_num [sample]


theorem mean_lower {x y M : ℝ} (hx : 0 < x) (h : x ≤ y)
        (hm : (y+M)*survival y ≤ 5*phi (y/5)) : M ≤ Excess.mean x-x := by
    have l := first_moment hx.le
    rw [sourcePDF, pdf_eq] at l
    have f := moment_upper hx h (M := Excess.mean x-x) (by linarith only [l])
    have u := first_moment (hx.le.trans h)
    rw [sourcePDF, pdf_eq] at u
    refine le_trans ?_ f
    apply le_of_mul_le_mul_left _ (surv_pos y)
    linarith only [hm,u]

theorem short_ratio {a b x d R : ℝ} (hx : 0 < x) (h : x ≤ a) (hd : 0 ≤ d)
        (ha : a+d ≤ b) (hr : (R+1)*survival (x+d) ≤ survival x) :
        (R+1)*survival b ≤ survival a := by
    have p := ratio_shift hx h hd
    apply le_of_mul_le_mul_right _ (surv_pos (x+d))
    linarith only [p,mul_le_mul_of_nonneg_right hr (surv_pos b).le,
        mul_le_mul_of_nonneg_right (surv_anti ha) (surv_pos x).le]

def lowerRow (i j k r m : ℕ) : Prop :=
    (r+100)*qHi j ≤ 100*qLo i ∧ (k+40*m)*qHi k ≤ 20000*φLo k

instance (i j k r m : ℕ) : Decidable (lowerRow i j k r m) := by
    unfold lowerRow
    infer_instance

def shortGap (q : Slice) := 2.5625 - (q.b-q.c)

def shortData (q : Slice) :=
    4.56 ≤ ratio q ∧ 1.12 ≤ Excess.mean q.b-q.b ∧
    0.546875*7.203125/25 + 0.092 <
        0.0315*ratio q + 0.235*shortGap q + 2*0.546875*(Excess.mean q.b-q.b)/25

theorem region_short {q : Slice} (p : Fine q) {i j k r m : ℕ}
        (hi : 20000 ≤ i) (hj : i ≤ j) (hk : 20000 ≤ k) (row : lowerRow i j k r m)
        (left : cut i ≤ q.c-2.375) (right : q.b ≤ cut k) (step : cut j-cut i ≤ 4.9375-shortGap q)
        {l : ℝ} (low : l ≤ shortGap q) (test :
            4.56 ≤ (r:ℝ)/100 ∧ 1.12 ≤ (m:ℝ)/100 ∧
            0.546875*7.203125/25 + 0.092 <
                0.0315*((r:ℝ)/100) + 0.235*l + 2*0.546875*((m:ℝ)/100)/25) :
        shortData q := by
    obtain ⟨a,c,b,_⟩ := fine_region p
    obtain ⟨g,h⟩ := row
    have u : ((r:ℝ)+100)*qHi j ≤ 100*(qLo i:ℝ) := by exact_mod_cast g
    have v : ((k:ℝ)+40*m)*qHi k ≤ 20000*(φLo k:ℝ) := by exact_mod_cast h
    have z : (cut k+(m:ℝ)/100)*survival (cut k) ≤ 5*phi (cut k/5) := by
        rw [survival_eq,cut_eq]
        have e := mul_le_mul_of_nonneg_left (tail_hi hk)
            (show 0 ≤ cut k+(m:ℝ)/100 by unfold cut; positivity)
        have l := phi_lo k
        simp only [unit,cut] at l e ⊢
        linarith only [e,l,v]
    have f := mean_lower (by linarith [a.1,c.1,b.1] : 0 < q.b) right z
    have z : ((r:ℝ)/100+1)*survival (cut i+(cut j-cut i)) ≤ survival (cut i) := by
        rw [show cut i+(cut j-cut i) = cut j by ring, survival_eq,survival_eq,cut_eq,cut_eq]
        have e := mul_le_mul_of_nonneg_left (tail_hi (hi.trans hj))
            (show 0 ≤ (r:ℝ)/100+1 by positivity)
        have l := tail_lo hi
        unfold unit at l e
        linarith only [e,l,u]
    have d : 0 < cut i := by
        have hi' : 0 < i := by omega
        unfold cut
        positivity
    have h : (r:ℝ)/100 ≤ ratio q := by
        have y := short_ratio (a := q.c-2.375) (b := q.b) d left
            (show 0 ≤ cut j-cut i by apply sub_nonneg.mpr; unfold cut; gcongr)
            (by unfold shortGap at step; linarith) z
        rw [ratio, le_div_iff₀ (surv_pos _)]
        have k := surv_anti (show q.a ≤ q.c-2.375 by linarith [c.1])
        rw [show localMass q = survival q.a-survival q.b by
            rw [localMass, source_Ioo p.eligible.ordered, survival_eq,survival_eq]]
        linarith only [y,k]
    exact ⟨test.1.trans h, test.2.1.trans f, by linarith only [test.2.2,h,f,low]⟩

theorem short_data {q : Slice} (p : Fine q) (hl : q.b-q.c ≤ 2.5625) : shortData q := by
    obtain ⟨a,c,b,_⟩ := fine_region p
    have w : shortGap q ≤ 0.4025 := by unfold shortGap; linarith [b.1]
    have o : 0 ≤ shortGap q := by unfold shortGap; linarith
    rcases le_total (q.c+2.5625) 10.6 with u|u
    · have left : cut 20000 ≤ q.c-2.375 := by norm_num [cut]; linarith [a.1,c.1]
      have right : q.b ≤ cut 42400 := by norm_num [cut]; linarith
      rcases le_total (shortGap q) 0.05 with v|v
      · exact region_short p (by decide) (by decide) (by decide)
            (show lowerRow 20000 39550 42400 556 179 by decide +kernel)
            left right (by norm_num [cut]; linarith) o (by norm_num)
      rcases le_total (shortGap q) 0.15 with t|t
      · exact region_short p (by decide) (by decide) (by decide)
            (show lowerRow 20000 39150 42400 526 179 by decide +kernel)
            left right (by norm_num [cut]; linarith) v (by norm_num)
      exact region_short p (by decide) (by decide) (by decide)
          (show lowerRow 20000 38140 42400 457 179 by decide +kernel)
          left right (by norm_num [cut]; linarith) t (by norm_num)
    rcases le_total (q.c+2.5625) 12.5 with v|v
    · have left : cut 22650 ≤ q.c-2.375 := by norm_num [cut]; linarith
      have right : q.b ≤ cut 50000 := by norm_num [cut]; linarith
      rcases le_total (shortGap q) 0.15 with t|t
      · exact region_short p (by decide) (by decide) (by decide)
            (show lowerRow 22650 41800 50000 600 161 by decide +kernel)
            left right (by norm_num [cut]; linarith) o (by norm_num)
      exact region_short p (by decide) (by decide) (by decide)
          (show lowerRow 22650 40790 50000 519 161 by decide +kernel)
          left right (by norm_num [cut]; linarith) t (by norm_num)
    exact region_short p (by decide) (by decide) (by decide)
        (show lowerRow 30250 48390 78400 737 114 by decide +kernel)
        (by norm_num [cut]; linarith) (by norm_num [cut]; linarith [a.2,c.2])
        (by norm_num [cut]; linarith) o (by norm_num)


/- Below 41/16 the credit matters. We evaluate a 24-threshold trial at
6.4375 and pay for the grid's price deficit out of the risk term. -/

def shortTrial := thresholds [
    58260, 61860, 63600, 64820, 65760, 66560, 67260, 67900,
    68500, 69060, 69600, 70120, 70640, 71180, 71720, 72280,
    72880, 73520, 74220, 75020, 75960, 77180, 78940, 82540]

theorem short_base : valid shortTrial 24 128750 6970000 56300000 = true := by decide +kernel
theorem short_slope : validSlope shortTrial 24 128750 7720 86000000 = true := by decide +kernel

theorem short_bill {M B : ℝ} (hm : 0 ≤ M) (hb : 0 ≤ B) :
        bill M B 0.386 0.021 6.4375 24 (pos ∘ shortTrial) ≤ M*0.0089+B*0.0563 := by
    have e := bill_bound (u := 7720) (v := 7720) (n := 24) (d := 128750) (T := shortTrial)
        (by decide) (by decide) (within_spec (by decide +kernel))
        (a := 1) (b := 0) (w := 0.386) (V := 0.021)
        (by norm_num) le_rfl (by norm_num) (by norm_num) (by norm_num [pos]) hm hb (by norm_num)
    rw [show pos 128750 = 6.4375 by norm_num [pos]] at e
    obtain ⟨g,h⟩ := valid_spec (by decide) short_base
    have u := slope_spec (by decide) (by decide) short_slope
    apply e.trans
    exact add_le_add (mul_le_mul_of_nonneg_left (by linarith only [g,u]) hm)
        (mul_le_mul_of_nonneg_left (by linarith only [h]) hb)

theorem short_overhead : overhead 6.4375 (6.4375+5.157) 0.386 240000 ≤ 0.001 := by
    have a := tiny_tail (t := 4) (j := 80000) (a := 32000000000000)
        (by norm_num [pos]) (by decide) (by decide +kernel)
    have b := tiny_tail (t := 6.4375+5.157-5) (j := 131800) (a := 24000000)
        (by norm_num [pos]) (by decide) (by decide +kernel)
    have c := tiny_tail (t := 6.4375-0.386) (j := 120000) (a := 1100000000)
        (by norm_num [pos]) (by decide) (by decide +kernel)
    unfold overhead
    unfold unit at a b c
    linarith only [a,b,c]
theorem short_move {b : ℝ} (h : 9.535 ≤ b) :
        move (b+3.328125) (b+3.328125) ≤ survival b*0.0345 := by
    have g : move (9.535+3.328) (9.535+3.328) ≤ survival 9.535*0.0345 := by
        have p : (400000000 + 51452^2)*qHi 51452 ≤
                20000*51452*φLo 51452+400*34500*qLo 38140 := by decide +kernel
        have t : (400000000 + (51452:ℝ)^2)*qHi 51452 ≤
                20000*51452*(φLo 51452:ℝ)+400*34500*(qLo 38140:ℝ) := by exact_mod_cast p
        rw [move, sourcePDF, pdf_eq, survival_eq, survival_eq,
            show ((9.535:ℝ)+3.328)/5 = pos 51452 by norm_num [pos],
            show (9.535:ℝ)/5 = pos 38140 by norm_num [pos]]
        have e := tail_hi (i := 51452) (by decide)
        have f := phi_lo 51452
        have q := tail_lo (i := 38140) (by decide)
        unfold unit at e f q
        linarith only [t,e,f,q]
    exact tail_move (by norm_num) h (by norm_num) (by norm_num) g

def bonus (q : Slice) :=
    0.0404 + 0.053*(q.mean-q.c) + 0.106*shortGap q

theorem short_price {q : Slice} (p : Fine q) (hl : q.b-q.c ≤ 2.5625) :
        q.price ≤ 3.328125^2/25 - 0.18*shortGap q := by
    have k : q.base < 0.18 := p.risk
    have j := p.eligible.price_upper
    have l := (fine_region p).2.2.1.1
    unfold shortGap
    linarith only [k,j,mul_nonneg (sub_nonneg.mpr hl)
        (show 0 ≤ q.b-q.c+2.5625-4.5 by linarith)]

theorem short_gain {q : Slice} (p : Fine q) (hl : q.b-q.c ≤ 2.5625)
        (h : shortData q) :
        let J := q.price - 3.328125^2/25
        ∃ β : ℝ, 0 ≤ β ∧
            ENNReal.ofReal (survival q.b*(ratio q*bonus q-J) + β*q.h) ≤
                ∫⁻ y, ENNReal.ofReal (gain q 0.386 0.125 0.021 β y) := by
    intro J
    let D := q.u-q.mean
    let θ := q.mean-q.c
    let v := shortGap q
    let Z := q.u-q.b
    let E := exp (-(0.021/2))
    have hv : 0 ≤ v := by unfold v shortGap; linarith
    have a : J ≤ -0.18*v := by unfold J v; linarith only [short_price p hl]
    have je : J = Z^2/25+q.h-3.328125^2/25 := rfl
    have t : θ ∈ Icc (0:ℝ) 0.125 := (fine_region p).2.2.2
    have f : Z = (D-2.5625)+(θ+v) := by unfold Z D θ v shortGap; ring
    have hd : 4.8125 ≤ D := by
        unfold D
        have u := t.2
        unfold θ at u
        linarith only [u,p.displacement]
    have hz : Z ≤ 3.328125 := by
        by_contra! k
        linarith only [je,a,hv,p.eligible.risk_nn,
            mul_pos (sub_pos.mpr k) (show 0 < Z+3.328125 by linarith)]
    obtain ⟨s,k,t₀,hs,hk,ht,cred⟩ :=
        short_dual (D := D) ⟨hd, by linarith [t.1]⟩
    have kp : 0 < k := by linarith
    have ep : 0.989 ≤ E := by unfold E; exp_bound
    have mp : 0 < localMass q := Anchor.source_Ioo p.eligible.ordered
    have bp := surv_pos q.b
    have r : survival q.b * ratio q = localMass q := mul_div_cancel₀ _ bp.ne'
    have b : 4.56 * survival q.b ≤ localMass q := by
        linarith only [r,mul_le_mul_of_nonneg_left h.1 bp.le]
    have cost : q.h - 0.542*J ≤
            (3.328125^2-(D-2.5625)^2)/25-0.18*θ-0.262*v := by
        have d : 0 ≤ θ+v := add_nonneg t.1 hv
        linarith only [hv,je,a,congrArg (fun z => z^2) f, sq_nonneg (θ+v),
            mul_le_mul_of_nonneg_right hd d]
    have pk : 0.053*θ+0.106*v ≤ 0.989*k*(0.18*θ+0.262*v) := by
        linarith only [mul_le_mul_of_nonneg_right hk t.1,
            mul_le_mul_of_nonneg_right hk hv,t.1,hv]
    have l : bonus q ≤ 0.989*(reward D s k t₀-k*(q.h-0.542*J)) := by
        unfold creditAt at cred
        change 0.0404 + 0.053*θ + 0.106*v ≤ _
        linarith only [cred,pk,mul_le_mul_of_nonneg_left cost kp.le]
    have y : 0 ≤ reward D s k t₀-k*(q.h-0.542*J) := by
        change 0.0404 + 0.053*θ + 0.106*v ≤ _ at l
        linarith only [l,t.1,hv]
    have err : survival q.b ≤ localMass q * E * k * 0.542 := by
        linarith only [b,mp,mul_le_mul_of_nonneg_left
            (mul_le_mul ep hk (by norm_num) (by linarith)) mp.le]
    have g := reward_bound hs (show 0 ≤ D by linarith) kp ht
    have z := l.trans ((mul_le_mul_of_nonneg_right ep y).trans
        (mul_le_mul_of_nonneg_left (sub_le_sub g (le_refl _)) (by linarith : 0 ≤ E)))
    refine ⟨localMass q*E*k, by have : 0 < E := exp_pos _; positivity, ?_⟩
    have x := gain_bound (W := 0.386) (w := 0.386) (L := 0.125) (V := 0.021) (a := 2.25)
        (c := D+0.053) (e := 0.0551) (t := 2.25*t₀) mp (by norm_num) kp (by norm_num)
        (fun x hx => by unfold D; linarith only [mean_drift x hx]) s (by positivity)
    refine le_trans (ENNReal.ofReal_le_ofReal ?_) x
    have w := mul_le_mul_of_nonpos_right err (by linarith : J ≤ 0)
    unfold E at z w ⊢
    unfold D at z ⊢
    linarith only [mul_le_mul_of_nonneg_left z mp.le, w,
        congrArg (fun t => t*bonus q) r]


theorem short_obstruction {q : Slice} (p : Fine q) (hl : q.b-q.c ≤ 2.5625)
        (h : shortData q) :
        let y := 3.875+(q.mean-q.c)+shortGap q
        (3.328125-y)*(3.328125+y-2*(Excess.mean q.b-q.b))/25 +
            ratio q*(bonus q-0.0089) ≤ 0.092 := by
    intro y
    obtain ⟨a,c,b,t⟩ := fine_region p
    have bp := surv_pos q.b
    have mp : 0 < localMass q := Anchor.source_Ioo p.eligible.ordered
    have hb : 9.535 ≤ q.b := by linarith [a.1,c.1,b.1]
    have ht : q.b ≤ 22.25 := by linarith [a.2,c.2,b.2]
    let J := q.price-3.328125^2/25
    have hj : J ≤ 0 := by
        have j := short_price p hl
        unfold shortGap at j
        unfold J
        linarith
    have z : knot 213 = 3.328125 := by norm_num [knot]
    have v : varianceCap 0.386 0.021 0 0.125 = 0.021 := by norm_num [varianceCap]
    obtain ⟨β,hβ,w⟩ := short_gain p hl h
    have g := score (g := 213) (G := ratio q*bonus q-J) (J := J) (β := β) (δ := 6.4375)
        (lo := 0) (hi := 0.125) (n := 24) (T := pos ∘ shortTrial) p
        (by linarith) t le_rfl (by norm_num) (by norm_num) (by norm_num)
        (by norm_num [Level.second]) (H := 240000) (by norm_num)
        (mass_second ht) (by decide)
        (by intro i _; unfold Function.comp pos; positivity) hβ
        (by rw [sub_zero,v]; exact w)
        (shifted_grid hj (by rw [z]; unfold J; linarith))
        (shifted_sum (by decide) q.b hj)
    dsimp only at g
    rw [sub_zero,v,z, show q.mean+6.4375-q.b = y by unfold y shortGap; ring] at g
    have e : Level.second.gap = 5.157 := rfl
    rw [e] at g
    have r : survival q.b * ratio q = localMass q := mul_div_cancel₀ _ bp.ne'
    apply le_of_mul_le_mul_left _ bp
    linarith only [bp, g, r, short_bill mp.le bp.le, short_move hb,
        mul_le_mul_of_nonneg_left short_overhead bp.le]

theorem length_lower (q : Slice) (p : Fine q) : 41/16 < q.b-q.c := by
    by_contra! l
    have hl : q.b-q.c ≤ 2.5625 := by linarith
    have h := short_data p hl
    have w := short_obstruction p hl h
    obtain ⟨_,_,b,t⟩ := fine_region p
    obtain ⟨r,m,g⟩ := h
    have d : 0 ≤ shortGap q := by unfold shortGap; linarith
    have k : q.mean-q.c+shortGap q ≤ 0.5275 := by
        unfold shortGap
        linarith [t.2,b.1]
    have u := add_nonneg t.1 d
    unfold bonus at w
    linarith only [w,g,mul_le_mul_of_nonneg_right r d,
        mul_le_mul_of_nonneg_right r t.1,mul_le_mul_of_nonneg_right k u,
        mul_le_mul_of_nonneg_right m u,t.1,d]

theorem length (q : Slice) (p : Fine q) : q.b-q.c ∈ Ioo (41/16:ℝ) 4.25 :=
    ⟨length_lower q p, length_upper q p⟩


/- A stronger grid for the price test. In units of 25 times the loss, a
quadratic lower bound on the cost of moving by d gives a quadratic debit
in the source displacement x by completing a square. -/

namespace Price

def Z : ℝ := 4.265625
theorem knot_Z : knot 273 = Z := by norm_num [knot,Z]

def entry (P K S : ℝ) (i : ℕ) :=
    P + (K-0.08*Z)*knot i + (0.04-S)*knot i^2

def offset (P K S : ℝ) := P - Z^2/25 + K*Z - S*Z^2

theorem weight_range {b : ℝ} (hb : 18.2 ≤ b) :
        (∑ i ∈ Finset.range 273, weight b i) ∈ Icc (0.97*survival b) (survival b) := by
    have h := weights b 273
    rw [knot_Z, call, max_eq_right (by unfold Z; linarith)] at h
    change _ = survival b + 64*(excessCall (b+Z) - excessCall (b+Z-1/64)) at h
    have e : survival (18.2+4.25) ≤ 0.03*survival 18.2 := by
        rw [survival_eq,survival_eq,
            show (18.2+4.25:ℝ)/5 = pos 89800 by norm_num [pos],
            show (18.2:ℝ)/5 = pos 72800 by norm_num [pos]]
        have p := tail_hi (i := 89800) (by decide)
        have q := tail_lo (i := 72800) (by decide)
        have u : 100*qHi 89800 ≤ 3*qLo 72800 := by decide +kernel
        have w : 100*(qHi 89800:ℝ) ≤ 3*(qLo 72800:ℝ) := by exact_mod_cast u
        unfold unit at p q
        linarith only [p,q,w]
    have r : survival (b+4.25) ≤ 0.03*survival b := by
        apply le_of_mul_le_mul_right _ (surv_pos 18.2)
        linarith only [ratio_shift (by norm_num : (0:ℝ) < 18.2) hb (show (0:ℝ) ≤ 4.25 by norm_num),
            mul_le_mul_of_nonneg_right e (surv_pos b).le]
    let a := b+Z-1/64
    have u : a ≤ b+Z := by unfold a; linarith
    have t := le_of_deriv_Icc (F := fun x => excessCall x + x * survival (b+4.25)) u
        (fun x _ _ => (call_deriv x).add ((hasDerivAt_id' x).mul_const _))
        (fun x hx _ => by
            have ha : b+4.25 ≤ x := by unfold a Z at hx; linarith
            linarith only [surv_anti ha])
    have f := le_of_deriv_Icc (F := fun x => -excessCall x) u
        (fun x _ _ => (call_deriv x).neg) (fun x _ _ => by simpa using (surv_pos x).le)
    unfold a at t f
    constructor <;> linarith only [t,f,r,h]

theorem grid_sum {b P K S L : ℝ} (hb : 18.2 ≤ b) (hs : S ∈ Icc (0:ℝ) 0.04)
        (hk : K ≤ 2*S*Z) (hl : 0 ≤ L) (hu : offset P K S ≤ L) :
        move b (b+knot 273) - move (b+knot 273) (b+knot 273) +
            survival b*(P-Z^2/25+K*(Excess.mean b-b)-S*Excess.raw b-0.03*L) ≤
            ∑ i ∈ Finset.range 273, entry P K S i * weight b i := by
    have e (i : ℕ) : entry P K S i * weight b i =
            (1-25*S)*(parabola 273 i * weight b i) +
            (2*S*Z-K)*((knot 273-knot i)*weight b i) + offset P K S * weight b i := by
        unfold entry parabola offset
        rw [knot_Z]
        ring
    have r := weight_range hb
    have p : (offset P K S)*survival b - survival b*(0.03*L) ≤
            offset P K S * ∑ i ∈ Finset.range 273, weight b i := by
        linarith only [mul_le_mul_of_nonneg_left r.1 hl,
            mul_le_mul_of_nonneg_right hu (sub_nonneg.mpr r.2)]
    have z : 0 < b+Z := by unfold Z; linarith
    have g : 0 ≤ excessCall (b+Z) := by
        rw [excessCall, sourcePDF, pdf_eq, survival_eq]
        linarith only [mul_Q_le (show 0 < (b+Z)/5 by positivity)]
    have a := mul_le_mul_of_nonneg_left (quadratic_sum b 273)
        (show 0 ≤ 1-25*S by linarith [hs.2])
    have j := mul_nonneg (sub_nonneg.mpr hk) g
    have k := mul_nonneg hs.1 (move_nonnegative z.le (b+Z))
    simp_rw [e, Finset.sum_add_distrib, ← Finset.mul_sum]
    rw [linear_sum, knot_Z]
    rw [knot_Z] at a
    have i := first_moment (show 0 ≤ b by linarith)
    simp only [move,excessCall] at a k j ⊢
    unfold offset at p ⊢
    linarith only [a,p,j,k,congrArg (fun t => (K+S*b)*t) i,
        congrArg (fun t => S*survival b*t) (Excess.moment b)]

theorem oscillator {z h d r H : ℝ} (t : Target 0 z h d r) (hz : 0 ≤ z)
        (hd : d ≤ 11/8) (hh : h ≤ H) (hc : H ≤ 0.33) :
        (1+(0.33-H)*(42.78-12.21*d^2)+z*d*(1.14-0.196*d^2))*d^2 ≤
            d^2+2*z*d+25*(r-h) := by
    have p := t.nonneg
    have a : 0 ≤ 37/20*d := by positivity
    have o := t.oscillator (37/20) (by norm_num) (by linarith [pi_gt_d2])
    have c := cos_le_quartic a
    have s := sin_le_quintic a
    simp only [pe] at c s
    have k : (0.33-H)*(42.78-12.21*d^2)*d^2 ≤
            25*(crest (37/20)-h)*(1-cos (37/20*d)) := by
        have v := mul_le_mul_of_nonneg_right
            (show 0.33-H ≤ crest (37/20)-h by linarith [crest_backward])
            (sub_nonneg.mpr (cos_le_one (37/20*d)))
        linarith only [v,mul_le_mul_of_nonneg_left c (sub_nonneg.mpr hc),
            mul_nonneg (sub_nonneg.mpr hc) (sq_nonneg d),
            mul_nonneg (sub_nonneg.mpr hc) (pow_nonneg p 4)]
    rw [zero_sub, show ∀ x : ℝ, x/(37/20) = 20*x/37 from fun x => by ring] at o
    linarith only [o,k,mul_le_mul_of_nonneg_left s hz,
        mul_nonneg hz (pow_nonneg p 3),mul_nonneg hz (pow_nonneg p 5)]


theorem distant {z h d r : ℝ} (t : Target 0 z h d r)
        (hz : 3.175 ≤ z) (hh : h ≤ 0.38) (hd : 11/8 ≤ d)
        {x : ℝ} (hx : x ∈ Icc (0:ℝ) Z) :
        (Z-x)^2/25 + 0.08 ≤ (z+d-x)^2/25+r := by
    rcases le_total d (61/16) with a|a
    · have p := (floor_apart d hd a).trans_le (t.binary 1 (by norm_num))
      have u : Z-x ≤ z+d-x := by unfold Z; linarith
      linarith only [p, hh, pow_le_pow_left₀ (sub_nonneg.mpr hx.2) u 2]
    · have u : Z-x+2 ≤ z+d-x := by unfold Z; linarith
      linarith only [t.risk_nn, hx.2, pow_le_pow_left₀
          (add_nonneg (sub_nonneg.mpr hx.2) (by norm_num)) u 2]

theorem high_grid {z h l H S : ℝ} (hz : l ≤ z) (hl : 3.82 ≤ l)
        (hh : h ≤ H) (hc : H ≤ 0.2) (hs : 0 < S)
        (a : 0.04 ≤ S*(1+(0.33-H)*42.78))
        (b : 0.04 ≤ S*(1+(0.33-H)*(42.78-12.21*(11/8)^2)+
            l*(11/8)*(1.14-0.196*(11/8)^2)))
        (p : z^2/25+h ≤ 0.776) :
        gridCheck z h 273 (entry (z^2/25+h) (0.08*(Z-z)) S) := by
    intro i hi
    right
    intro d r t
    have x : knot i ∈ Icc (0:ℝ) Z := by
        rw [← knot_Z]
        unfold knot
        exact ⟨by positivity, by gcongr⟩
    change entry _ _ _ i ≤ (z+d-knot i)^2/25+r
    unfold entry
    rcases le_total d (11/8) with h₁|h₁
    · have q := oscillator t (by linarith) h₁ hh (by linarith)
      have w := t.nonneg
      have v : 0 ≤ 1.14-0.196*d^2 := by nlinarith
      have f : 0.04 ≤ S*(1+(0.33-H)*(42.78-12.21*d^2)+z*d*(1.14-0.196*d^2)) := by
          have m := mul_le_mul_of_nonneg_right h₁ w
          have n := pow_le_pow_left₀ w h₁ 2
          linarith only [mul_le_mul_of_nonneg_right a (sub_nonneg.mpr h₁),
              mul_le_mul_of_nonneg_right b w, mul_le_mul_of_nonneg_left m
                  (show 0 ≤ S*(0.33-H) by exact mul_nonneg hs.le (by linarith)),
              mul_le_mul_of_nonneg_left n
                  (show 0 ≤ S*l*d by exact mul_nonneg (by nlinarith) w),
              mul_le_mul_of_nonneg_right hz (show 0 ≤ S*d*(1.14-0.196*d^2) by positivity)]
      apply le_of_mul_le_mul_left _ hs
      linarith only [mul_le_mul_of_nonneg_left q hs.le,
          mul_le_mul_of_nonneg_right f (sq_nonneg d), sq_nonneg (d-25*S*knot i)]
    · have v : 0.08*(Z-z) ≤ 0.036 := by unfold Z; linarith
      have m := mul_le_mul_of_nonneg_right v x.1
      have o := (floor_apart d h₁)
      rcases le_total d (61/16) with hd|hd
      · have g := (o hd).trans_le (t.binary 1 (by norm_num))
        have e := pow_le_pow_left₀ (sub_nonneg.mpr x.2)
            (show Z-knot i ≤ z+d-knot i by unfold Z; linarith) 2
        unfold Z at m x e ⊢
        linarith only [g,hh,hc,m,p,e,x.2,mul_nonneg hs.le (sq_nonneg (knot i))]
      · have e := pow_le_pow_left₀
            (show 0 ≤ Z-knot i+3 by linarith [x.2])
            (show Z-knot i+3 ≤ z+d-knot i by unfold Z; linarith) 2
        unfold Z at m x e ⊢
        linarith only [t.risk_nn,m,p,e,x.2,mul_nonneg hs.le (sq_nonneg (knot i))]


theorem middle_quad {z h d r : ℝ} (t : Target 0 z h d r)
        (hz : z ∈ Icc (3.175:ℝ) 3.82) (p : z^2/25+h ≤ 0.776)
        (hd : d ≤ 11/8) (hw : 3.82-z ≤ d) :
        4.88*(d-(3.82-z))^2 ≤ d^2+2*z*d+25*(r-h) := by
    let q := z-3.175
    let w := 3.82-z
    have pp : 0 ≤ q := sub_nonneg.mpr hz.1
    have nn : 0 ≤ w := sub_nonneg.mpr hz.2
    have e : w+q = 0.645 := by unfold q w; ring
    have dp := t.nonneg
    have a : 0 ≤ 37/20*d := by positivity
    have o := t.oscillator (37/20) (by norm_num) (by linarith [pi_gt_d2])
    have c := cos_le_quartic a
    have s := sin_le_quintic a
    simp only [pe] at c s
    have k := mul_le_mul_of_nonneg_right
        (show -0.043+0.254*q ≤ crest (37/20)-h by
            unfold q
            linarith only [p,crest_backward,sq_nonneg (z-3.175)])
        (sub_nonneg.mpr (cos_le_one (37/20*d)))
    have l := one_sub_sq_div_two_le_cos (x := 37/20*d)
    have v : 2.43*d^3 ≤ z*d^3*(1.14-0.196*d^2) := by
        have y : 0.766 ≤ 1.14-0.196*d^2 := by nlinarith
        linarith only [mul_le_mul_of_nonneg_right
            (mul_le_mul hz.1 y (by norm_num) (by linarith [hz.1])) (pow_nonneg dp 3),
            pow_nonneg dp 3]
    let A := -0.84 + 2.43*d + 0.254*q*(42.78-12.21*d^2)
    have hA : A*d^2 ≤ d^2+2*z*d+25*(r-h) := by
        rw [zero_sub, show ∀ x : ℝ, x/(37/20) = 20*x/37 from fun x => by ring] at o
        unfold A
        have zp : 0 ≤ z := by linarith [hz.1]
        linarith only [o,k,l,v,mul_le_mul_of_nonneg_left c pp,
            mul_le_mul_of_nonneg_left s zp, mul_nonneg zp (pow_nonneg dp 3),
            mul_nonneg zp (pow_nonneg dp 5), mul_nonneg pp (sq_nonneg d),
            mul_nonneg pp (pow_nonneg dp 4), sq_nonneg d]
    refine le_trans ?_ hA
    change 4.88*(d-w)^2 ≤ A*d^2
    change w ≤ d at hw
    rcases le_total d 0.645 with j|j
    · have m : 4.88*q ≤ 0.645*A := by
          unfold A
          linarith only [e,hw,dp,pp,mul_le_mul_of_nonneg_left
              (pow_le_pow_left₀ dp j 2) pp]
      have f : 0.645*(d-w) ≤ d*q := by
          linarith only [congrArg (fun a => d*a) e, mul_le_mul_of_nonneg_right j nn]
      linarith only [mul_le_mul_of_nonneg_right f dp,
          mul_le_mul_of_nonneg_right m (sq_nonneg d),mul_nonneg nn (sub_nonneg.mpr hw)]
    have m : 4.88*q+1.9*w*(d-0.645) ≤ 0.645*A := by
        unfold A
        have y : 4.88 ≤ -0.84+2.43*d+0.254*0.645*(42.78-12.21*d^2) := by
            linarith only [j,hd,mul_le_mul_of_nonneg_right hd dp]
        have x : 1.9*(d-0.645) ≤ -0.84+2.43*d := by linarith
        linarith only [mul_le_mul_of_nonneg_right y pp,mul_le_mul_of_nonneg_right x nn,
            congrArg (fun a => (-0.84+2.43*d)*a) e]
    have y : 4.88*(d-0.645)^2 ≤ 1.9*(d-0.645)*d^2 := by
        linarith only [mul_nonneg (sub_nonneg.mpr j) (sq_nonneg (d-1.29)),
            mul_nonneg (sub_nonneg.mpr j) (sq_nonneg d)]
    linarith only [mul_le_mul_of_nonneg_right m (sq_nonneg d),mul_le_mul_of_nonneg_right y nn,
        mul_nonneg nn pp,congrArg (fun a => d^2*a) e,congrArg (fun a => w*a) e]
theorem middle_grid {z h : ℝ} (hz : z ∈ Icc (3.175:ℝ) 3.82)
        (p : z^2/25+h ≤ 0.776) (u : 0.73 ≤ z^2/25+h) :
        gridCheck z h 273 (entry 0.73 (0.0082*Z) 0.0082) := by
    intro i hi
    right
    intro d r t
    have x : knot i ∈ Icc (0:ℝ) Z := by
        rw [← knot_Z]
        unfold knot
        exact ⟨by positivity, by gcongr⟩
    change entry _ _ _ i ≤ (z+d-knot i)^2/25+r
    unfold entry
    rcases le_total d (11/8) with hd|hd
    · rcases le_total d (3.82-z) with k|k
      · unfold Z
        linarith only [t.tested,u,mul_le_mul_of_nonneg_right k x.1,x.1,sq_nonneg (knot i)]
      have e := middle_quad t hz p hd k
      unfold Z
      linarith only [u,e,x.1,sq_nonneg (4.88*(d-(3.82-z))-knot i),sq_nonneg (knot i)]
    have hl : h ≤ 0.38 := by linarith only [p,pow_le_pow_left₀ (by norm_num) hz.1 2]
    have e := distant t hz.1 hl hd x
    unfold Z at e ⊢
    linarith only [e,sq_nonneg (knot i-4.265625/2)]

/-- A lower bound for the observation credit before charging the old risk. -/
def Pay (D k P : ℝ) :=
    ∃ s t : ℝ, 0 ≤ t ∧ P ≤ 270*0.989*
        dual 2.9 s D k (D+0.053) 0.0551 0.386 t + 0.06*D

def sampleAt (D t k A B : ℝ) :=
    270*0.989*(2*t*(0.99999*D-0.30)-t^2*2.115*(A+B/k))+0.06*D

theorem energy_price (s d : ℝ) :
        2.9^2 * energy 2.9 s d ≤ 2.115 * exp (0.53161*(d-s)^2) := by
    have p : 0 < (2:ℝ)*2.9^2-1 := by norm_num
    have q : (2.9:ℝ)^2 ≤ 2.115*√(2*2.9^2-1) := by
        apply le_of_sq_le_sq _ (by positivity)
        rw [mul_pow, sq_sqrt p.le]
        norm_num
    have r : 2.9^2 / ((2:ℝ)*2.9^2-1) * (s-d)^2 ≤ 0.53161*(d-s)^2 := by
        rw [sub_sq_comm d s]
        exact mul_le_mul_of_nonneg_right (by norm_num) (sq_nonneg _)
    rw [energy, ← mul_div_assoc, div_le_iff₀ (sqrt_pos.mpr p)]
    linarith only [mul_le_mul q (exp_le_exp.mpr r) (exp_pos _).le (by positivity)]

theorem pay_of {D l r s t k A B C P : ℝ} (hd : D ∈ Icc l r) (hl : 0 ≤ l) (hr : l < r)
        (hs : s ∈ Icc (4:ℝ) 4.77) (ht : 0 ≤ t) (hk : 0 < k)
        (a : exp (0.53161*s^2) ≤ A)
        (b : exp (0.53161*(l-s)^2) ≤ B) (c : exp (0.53161*(r-s)^2) ≤ C)
        (u : P ≤ sampleAt l t k A B) (v : P ≤ sampleAt r t k A C) : Pay D k P := by
    let x := (r-D)/(r-l)
    let y := (D-l)/(r-l)
    have p : 0 < r-l := by linarith
    have hx : 0 ≤ x := div_nonneg (sub_nonneg.mpr hd.2) p.le
    have hy : 0 ≤ y := div_nonneg (sub_nonneg.mpr hd.1) p.le
    have xy : x+y = 1 := by unfold x y; field_simp; ring
    have e : D = x*l+y*r := by unfold x y; field_simp; ring
    have f : (D-s)^2 ≤ x*(l-s)^2 + y*(r-s)^2 := by
        linarith only [mul_nonneg (mul_nonneg hx hy) (sq_nonneg (l-r)),
            congrArg (fun z => (z-s)^2) e,
            congrArg (fun z => (x*l^2+y*r^2-s^2)*z) xy]
    have z : exp (0.53161*(D-s)^2) ≤ x*B+y*C := by
        have h := convexOn_exp.2 (mem_univ (0.53161*(l-s)^2)) (mem_univ (0.53161*(r-s)^2))
            hx hy xy
        simp only [smul_eq_mul] at h
        exact (exp_le_exp.mpr (by linarith only [f])).trans
            (h.trans (add_le_add (mul_le_mul_of_nonneg_left b hx)
                (mul_le_mul_of_nonneg_left c hy)))
    have h := add_le_add (mul_le_mul_of_nonneg_left u hx) (mul_le_mul_of_nonneg_left v hy)
    unfold sampleAt at h
    rw [← add_mul,xy,one_mul] at h
    have w : 0.99999*D-0.30 ≤ (D+0.053)*(1-Q (2.9*s))-0.0551*tiltMass 2.9 s 0.386 := by
        have j := tiny_tail (t := 2.9*s) (j := 100000) (a := 10000000000000)
            (by norm_num [pos]; linarith [hs.1]) (by decide) (by decide +kernel)
        have q : tiltMass 2.9 s 0.386 ≤ 6.4 := by
            refine (exp_le_exp.mpr (show s*0.386+(0.386/2.9)^2/2 ≤ 1.851 by
                linarith [hs.2])).trans ?_
            exp_bound
        unfold unit at j
        linarith only [q,mul_le_mul_of_nonneg_left j
            (show 0 ≤ D+0.053 by linarith [hd.1])]
    have i := energy_price s 0
    rw [zero_sub,neg_sq] at i
    have g := div_le_div_of_nonneg_right
        ((energy_price s D).trans (mul_le_mul_of_nonneg_left z (by norm_num))) hk.le
    rw [mul_div_assoc,mul_div_assoc,add_div,mul_div_assoc,mul_div_assoc y] at g
    refine ⟨s, 2.9*t, by positivity, ?_⟩
    unfold dual
    rw [show ∀ x : ℝ, 2*(2.9*t)*x/2.9 = 2*t*x from fun x => by ring]
    linarith only [h,mul_le_mul_of_nonneg_left w ht,
        mul_le_mul_of_nonneg_left g (sq_nonneg t),
        mul_le_mul_of_nonneg_left (i.trans (mul_le_mul_of_nonneg_left a (by norm_num)))
            (sq_nonneg t), e, congrArg (fun z => t*z) e,
        congrArg (fun z => (2*t*0.30+t^2*2.115*A)*z) xy]

theorem pay0 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 7.033) :
        Pay D 0.00045 0.4704 := by
    obtain ⟨l,r⟩ := hd
    rcases le_total D 6.3676 with u0|l1
    · exact pay_of (s := 4.112) (t := 0.000101917) (A := 8012.45) (B := 1.3) (C := 14.95)
          ⟨l,u0⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
          (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
          (by norm_num [sampleAt]) (by norm_num [sampleAt])
    rcases le_total D 6.9237 with u1|l2
    · exact pay_of (s := 4.383) (t := 0.000039721) (A := 27244.16) (B := 8.12) (C := 30.93)
          ⟨l1,u1⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
          (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
          (by norm_num [sampleAt]) (by norm_num [sampleAt])
    exact pay_of (s := 4.47) (t := 0.000029244) (A := 41029.49) (B := 24.55) (C := 32.86)
        ⟨l2,r⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
        (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
        (by norm_num [sampleAt]) (by norm_num [sampleAt])

theorem pay1 {D : ℝ} (hd : D ∈ Icc (7.403:ℝ) 7.833) :
        Pay D 0.00085 0.4841 := by
    obtain ⟨l,r⟩ := hd
    rcases le_total D 7.6987 with u0|l1
    · exact pay_of (s := 4.597) (t := 0.000017509) (A := 75674.76) (B := 65.74) (C := 166.4)
          ⟨l,u0⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
          (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
          (by norm_num [sampleAt]) (by norm_num [sampleAt])
    exact pay_of (s := 4.67) (t := 0.000011989) (A := 108426.67) (B := 131.17) (C := 204.09)
        ⟨l1,r⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
        (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
        (by norm_num [sampleAt]) (by norm_num [sampleAt])

theorem pay2 {D : ℝ} (hd : D ∈ Icc (7.558:ℝ) 7.918) :
        Pay D 0.00115 0.4918 := by
    obtain ⟨l,r⟩ := hd
    rcases le_total D 7.7827 with u0|l1
    · exact pay_of (s := 4.612) (t := 0.000017063) (A := 81440.99) (B := 100.87) (C := 209.45)
          ⟨l,u0⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
          (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
          (by norm_num [sampleAt]) (by norm_num [sampleAt])
    exact pay_of (s := 4.672) (t := 0.000012401) (A := 109509) (B := 171.42) (C := 270.79)
        ⟨l1,r⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
        (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
        (by norm_num [sampleAt]) (by norm_num [sampleAt])

theorem pay3 {D : ℝ} (hd : D ∈ Icc (7.643:ℝ) 8.038) :
        Pay D 0.00165 0.4995 := by
    obtain ⟨l,r⟩ := hd
    rcases le_total D 7.8532 with u0|l1
    · exact pay_of (s := 4.61) (t := 0.000017766) (A := 80646.36) (B := 133) (C := 268.18)
          ⟨l,u0⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
          (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
          (by norm_num [sampleAt]) (by norm_num [sampleAt])
    exact pay_of (s := 4.669) (t := 0.000012906) (A := 107889.7) (B := 219.22) (C := 417.33)
        ⟨l1,r⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
        (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
        (by norm_num [sampleAt]) (by norm_num [sampleAt])

theorem pay4 {D : ℝ} (hd : D ∈ Icc (7.763:ℝ) 8.278) :
        Pay D 0.00235 0.5044 := by
    obtain ⟨l,r⟩ := hd
    rcases le_total D 8.1049 with u0|l1
    · exact pay_of (s := 4.646) (t := 0.000015519) (A := 96275.57) (B := 175.04) (C := 578.35)
          ⟨l,u0⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
          (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
          (by norm_num [sampleAt]) (by norm_num [sampleAt])
    exact pay_of (s := 4.733) (t := 0.000009627) (A := 148560.76) (B := 421.69) (C := 796.93)
        ⟨l1,r⟩ (by norm_num) (by norm_num) (by norm_num [mem_Icc])
        (by norm_num) (by norm_num) (by exp_bound) (by exp_bound) (by exp_bound)
        (by norm_num [sampleAt]) (by norm_num [sampleAt])



def displacement (q : Slice) := q.u-q.mean
def width (q : Slice) := 0.386-(q.mean-q.c)
def cap (q : Slice) := varianceCap 0.386 0.021 (q.mean-q.c) (q.mean-q.c)
def extra (q : Slice) := q.b-q.c-3.708
def target (q : Slice) := 0.012-0.06*(extra q-(q.mean-q.c))

def required (q : Slice) :=
    ratio q / 270 * target q -
    max (0.009*(1-ratio q/270)) (0.036*(ratio q/270-1)) -
    0.0082*max 0 (Excess.raw q.b-2.34)

def Credit (q : Slice) (G : ℝ) :=
    ∃ β, 0 ≤ β ∧ ENNReal.ofReal (survival q.b*G + β*q.h) ≤
        ∫⁻ y, ENNReal.ofReal (gain q (width q) (q.mean-q.c) (cap q) β y)

def Source (q : Slice) (J : ℝ) :=
    ∃ A, gridCheck (q.u-q.b) q.h 273 A ∧
        move q.b (q.b+knot 273) - move (q.b+knot 273) (q.b+knot 273) +
        survival q.b*J ≤ ∑ i ∈ Finset.range 273, A i * weight q.b i

def Covers (q : Slice) := ∃ G J, Credit q G ∧ Source q J ∧ required q ≤ G+J

theorem no_credit {q : Slice} {g : ℝ} (h : g ≤ 0) : Credit q g := by
    refine ⟨0,le_rfl,?_⟩
    rw [zero_mul,add_zero,ENNReal.ofReal_of_nonpos (mul_nonpos_of_nonneg_of_nonpos
        (surv_pos q.b).le h)]
    exact bot_le

theorem from_cone {q : Slice} (p : 0.73 ≤ q.price) : Source q 0 := by
    refine ⟨parabola 273, cone_grid ?_, by simpa using quadratic_sum q.b 273⟩
    rw [knot_Z,Z]
    linarith

theorem moments {q : Slice} (p : Fine q) : 0 ≤ cap q ∧ cap q ≤ 0.021 := by
    have t := (fine_region p).2.2.2
    unfold cap varianceCap
    exact ⟨le_min (by nlinarith [t.1,t.2]) (mul_nonneg (by linarith [t.2]) t.1),
        (min_le_left _ _).trans (sub_le_self _ (sq_nonneg _))⟩

theorem drift_le {q : Slice} (p : Fine q) {x : ℝ} (hx : 0 < x) :
        drift x (width q) (q.mean-q.c) (cap q) ≤ 0.0551*exp (x*0.386)-0.053 := by
    have t := (fine_region p).2.2.2
    have hw : 0 < width q := by unfold width; linarith [t.2]
    have w : width q ≤ 0.386 := by unfold width; linarith [t.1]
    have r := convexOn_exp.2 (mem_univ (0:ℝ)) (mem_univ (x*0.386))
        (show 0 ≤ 1-width q*500/193 by linarith)
        (show 0 ≤ width q*500/193 by positivity) (by ring)
    simp only [smul_eq_mul,mul_zero,zero_add,exp_zero,mul_one,
        show width q*500/193*(x*0.386) = x*width q by ring] at r
    have g : (exp (x*width q)-1)/width q ≤ (exp (x*0.386)-1)/0.386 := by
        rw [div_le_div_iff₀ hw (by norm_num)]
        linarith only [r]
    have a := moments p
    apply min_le_of_right_le
    rw [div_le_iff₀ (exp_pos _)]
    have j : 0.989 ≤ exp (-(cap q/2)) :=
        (show 0.989 ≤ exp (-(0.021/2)) by exp_bound).trans (exp_le_exp.mpr (by linarith [a.2]))
    have h := one_le_exp (mul_nonneg hx.le (show (0:ℝ) ≤ 0.386 by norm_num))
    have y := mul_le_mul (add_le_add g (div_le_div_of_nonneg_right t.2 (by norm_num : (0:ℝ) ≤ 2)))
        a.2 a.1 (by exact add_nonneg (div_nonneg (sub_nonneg.mpr h) (by norm_num)) (by norm_num))
    rw [show ∀ x : ℝ, x/0.386 = x*500/193 from fun x => by ring] at y
    linarith only [h,y,mul_le_mul_of_nonneg_left j
        (show 0 ≤ 0.0551*exp (x*0.386)-0.053 by linarith)]

def rebate (q : Slice) (k P : ℝ) :=
    P-0.06*displacement q-270*0.989*k*q.h

theorem credit_of {q : Slice} (p : Fine q) {k P : ℝ} (hk : 0 < k)
        (u : Pay (displacement q) k P) :
        Credit q (ratio q / 270 * rebate q k P) := by
    have bp := surv_pos q.b
    have mp : 0 < localMass q := Anchor.source_Ioo p.eligible.ordered
    by_cases h : rebate q k P ≤ 0
    · exact no_credit (mul_nonpos_of_nonneg_of_nonpos (by unfold ratio; positivity) h)
    obtain ⟨s,t,ht,w⟩ := u
    let E := exp (-(cap q/2))
    have e : 0.989 ≤ E :=
        (show 0.989 ≤ exp (-(0.021/2)) by exp_bound).trans
            (exp_le_exp.mpr (by linarith [(moments p).2]))
    have ep : 0 < E := exp_pos _
    refine ⟨localMass q*E*k, by positivity, ?_⟩
    have d := gain_bound (w := width q) (W := 0.386) (V := cap q) (L := q.mean-q.c)
        (a := 2.9) (e := 0.0551) (c := displacement q+0.053) (t := t)
        mp (by norm_num) hk (by norm_num)
        (fun x hx => by unfold displacement; linarith only [drift_le p hx]) s ht
    refine le_trans (ENNReal.ofReal_le_ofReal ?_) d
    let D := displacement q
    have g : rebate q k P / 270 ≤
            E*(dual 2.9 s D k (D+0.053) 0.0551 0.386 t-k*q.h) := by
        unfold rebate at h ⊢
        unfold D
        have z : 0 ≤ dual 2.9 s (displacement q) k
                (displacement q+0.053) 0.0551 0.386 t-k*q.h := by linarith only [h,w]
        linarith only [w,mul_le_mul_of_nonneg_right e z]
    have r : survival q.b * ratio q = localMass q := mul_div_cancel₀ _ bp.ne'
    unfold D E at g
    unfold E
    change _ ≤ localMass q*exp (-(cap q/2))*
        dual 2.9 s (displacement q) k (displacement q+0.053) 0.0551 0.386 t
    linarith only [mul_le_mul_of_nonneg_left g mp.le,congrArg (fun v => v*rebate q k P) r]

theorem from_entry {q : Slice} {P K S L J : ℝ}
        (hb : 18.2 ≤ q.b) (hs : S ∈ Icc (0:ℝ) 0.04)
        (hk : K ≤ 2*S*Z) (hl : 0 ≤ L) (hu : offset P K S ≤ L)
        (grid : gridCheck (q.u-q.b) q.h 273 (entry P K S))
        (m : J ≤ P-Z^2/25+K*(Excess.mean q.b-q.b)-S*Excess.raw q.b-0.03*L) :
        Source q J :=
    ⟨_,grid,(add_le_add (le_refl _) (mul_le_mul_of_nonneg_left m (surv_pos q.b).le)).trans
        (grid_sum hb hs hk hl hu)⟩

theorem combine {q : Slice} (p : Fine q) {k P J B : ℝ} (hk : 0 < k)
        (u : Pay (displacement q) k P) (v : Source q J)
        (h : target q ≤ rebate q k P + B)
        (l : -0.009 ≤ B) (r : B ≤ 0.036)
        (bound : B - 0.0082*max 0 (Excess.raw q.b-2.34) ≤ J) :
        Covers q := by
    have mp : 0 < localMass q := Anchor.source_Ioo p.eligible.ordered
    have rp : 0 ≤ ratio q / 270 := div_nonneg (div_nonneg mp.le (surv_pos _).le) (by norm_num)
    refine ⟨_,_,credit_of p hk u,v,?_⟩
    have w := mul_le_mul_of_nonneg_left h rp
    unfold required
    rcases le_total (ratio q / 270) 1 with a|a
    · rw [max_eq_left (by linarith)]
      linarith only [w,bound,mul_le_mul_of_nonneg_right l (sub_nonneg.mpr a)]
    · rw [max_eq_right (by linarith)]
      linarith only [w,bound,mul_le_mul_of_nonneg_right r (sub_nonneg.mpr a)]


theorem price_mean {b : ℝ} (l : 18.2 ≤ b) (u : b ≤ 21.25) :
        Excess.mean b-b ∈ Icc (1.065:ℝ) 1.23 := by
    constructor
    · refine mean_lower (by linarith) u ?_
      rw [survival_eq,show (21.25:ℝ)/5 = pos 85000 by norm_num [pos]]
      have p := tail_hi (i := 85000) (by decide)
      have q := phi_lo 85000
      have h : 22315*qHi 85000 ≤ 5000*φLo 85000 := by decide +kernel
      have t : 22315*(qHi 85000:ℝ) ≤ 5000*(φLo 85000:ℝ) := by exact_mod_cast h
      unfold unit at p q
      linarith only [p,q,t]
    · refine moment_upper (by norm_num) l ?_
      rw [survival_eq,show (18.2:ℝ)/5 = pos 72800 by norm_num [pos]]
      have p := tail_lo (i := 72800) (by decide)
      have q := phi_hi 72800
      have h : 500*φHi 72800 ≤ 1943*qLo 72800 := by decide +kernel
      have t : 500*(φHi 72800:ℝ) ≤ 1943*(qLo 72800:ℝ) := by exact_mod_cast h
      unfold unit at p q
      linarith only [p,q,t]

theorem covers {q : Slice} (p : Fine q) (a : 18.2 ≤ q.b) (b : q.b ≤ 21.25)
        (v : extra q ∈ Icc (0:ℝ) 0.15) (pr : q.price ∈ Icc (0.73:ℝ) 0.776) :
        Covers q := by
    let z := q.u-q.b
    have t := (fine_region p).2.2.2
    have e : displacement q = z+3.708+extra q-(q.mean-q.c) := by
        unfold displacement z extra
        ring
    have price : q.price = z^2/25+q.h := rfl
    have lo : 1.07 ≤ z := by unfold z; unfold extra at v; linarith [p.displacement,v.2]
    have hi : z ≤ 4.42 := by nlinarith [pr.2,p.eligible.risk_nn]
    have m := price_mean a b
    have f : 0 ≤ max 0 (Excess.raw q.b-2.34) := le_max_left _ _
    have g : Excess.raw q.b-2.34 ≤ max 0 (Excess.raw q.b-2.34) := le_max_right _ _
    have j : target q = 0.012-0.06*(displacement q-z-3.708) := by
        rw [target,e]; ring
    rcases le_total z 3.175 with u|l
    · refine combine p (by norm_num : (0:ℝ) < 0.00045)
          (pay0 ⟨by unfold displacement; linarith [p.displacement,t.2],
              by linarith [v.2,t.1]⟩) (from_cone pr.1) (B := 0) ?_
          (by norm_num) (by norm_num) (by linarith)
      rw [j,rebate]
      linarith only [u, price, pr.2, sq_nonneg (z-3.175)]
    rcases le_total z 3.82 with u|l₁
    · have h : Source q (0.0195-0.0082*max 0 (Excess.raw q.b-2.34)) := by
          refine from_entry a (by norm_num) (by norm_num [Z]) (L := 0.0022)
              (by norm_num) (by norm_num [offset,Z])
              (middle_grid ⟨l,u⟩ (price ▸ pr.2) (price ▸ pr.1)) ?_
          unfold Z
          linarith only [g,m.1]
      have r : 0 ≤ ratio q := div_nonneg (Anchor.source_Ioo p.eligible.ordered).le (surv_pos _).le
      refine ⟨0,_,no_credit le_rfl,h,?_⟩
      have k := mul_le_mul_of_nonneg_left (show target q ≤ 0.0195 by
          unfold target; linarith [v.1,t.2]) r
      have n : 0.0195*(ratio q/270-1) ≤
              max (0.009*(1-ratio q/270)) (0.036*(ratio q/270-1)) := by
          rcases le_total (ratio q/270) 1 with w|w
          · exact le_max_of_le_left (by linarith)
          · exact le_max_of_le_right (by linarith)
      unfold required
      linarith only [k,n]
    rcases le_total z 3.975 with u|l₂
    · have hz : z ∈ Icc (3.82:ℝ) 3.975 := ⟨l₁,u⟩
      have y : q.h ≤ 0.1924 := by
          linarith only [price,pr.2,pow_le_pow_left₀ (by norm_num) hz.1 2]
      let B := 0.34985-0.0852*z+270*0.989*0.00085*(q.price-0.73)
      have h : Source q (B-0.0082*max 0 (Excess.raw q.b-2.34)) := by
          have grid := high_grid hz.1 (by norm_num) y (by norm_num) (S := 0.0062)
              (by norm_num) (by norm_num) (by norm_num) (by linarith only [price,pr.2])
          refine from_entry a (by norm_num [mem_Icc]) (by unfold Z; linarith [hz.1])
              (L := q.price-0.73+0.0415) (by linarith [pr.1])
              (by unfold offset Z; linarith only [price,hz.1]) grid ?_
          unfold B Z
          have z₁ := mul_nonneg (sub_nonneg.mpr hz.2) (sub_nonneg.mpr m.1)
          linarith only [price,pr.1,f,g,z₁,m.1,m.2]
      refine combine p (by norm_num : (0:ℝ) < 0.00085)
          (pay1 ⟨by linarith [v.1,t.2,hz.1],by linarith [v.2,t.1,hz.2]⟩) h
          (B := B) ?_ ?_ ?_ le_rfl
      · rw [j,rebate]
        unfold B
        linarith only [price,hz.1,hz.2,sq_nonneg (z-3.975)]
      · unfold B
        linarith only [price,hz.2,pr.1,p.eligible.risk_nn,sq_nonneg (z-4.272)]
      · unfold B
        linarith only [hz.1,pr.2]
    rcases le_total z 4.06 with u|l₃
    · have hz : z ∈ Icc (3.975:ℝ) 4.06 := ⟨l₂,u⟩
      have y : q.h ≤ 0.144 := by
          linarith only [price,pr.2,pow_le_pow_left₀ (by norm_num) hz.1 2]
      let B := 0.35395-0.0852*z+270*0.989*0.00115*(q.price-0.73)
      have h : Source q (B-0.0082*max 0 (Excess.raw q.b-2.34)) := by
          have grid := high_grid hz.1 (by norm_num) y (by norm_num) (S := 0.0048)
              (by norm_num) (by norm_num) (by norm_num) (by linarith only [price,pr.2])
          refine from_entry a (by norm_num [mem_Icc]) (by unfold Z; linarith [hz.1])
              (L := q.price-0.73+0.0141) (by linarith [pr.1])
              (by unfold offset Z; linarith only [price,hz.1]) grid ?_
          unfold B Z
          have z₁ := mul_nonneg (sub_nonneg.mpr hz.2) (sub_nonneg.mpr m.1)
          linarith only [price,pr.1,f,g,z₁,m.1,m.2]
      refine combine p (by norm_num : (0:ℝ) < 0.00115)
          (pay2 ⟨by linarith [v.1,t.2,hz.1],by linarith [v.2,t.1,hz.2]⟩) h
          (B := B) ?_ ?_ ?_ le_rfl
      · rw [j,rebate]
        unfold B
        linarith only [price,hz.1,hz.2,sq_nonneg (z-4.06)]
      · unfold B
        linarith only [price,hz.2,pr.1,p.eligible.risk_nn,sq_nonneg (z-4.272)]
      · unfold B
        linarith only [hz.1,pr.2]
    rcases le_total z 4.18 with u|l₄
    · have hz : z ∈ Icc (4.06:ℝ) 4.18 := ⟨l₃,u⟩
      have y : q.h ≤ 0.1167 := by
          linarith only [price,pr.2,pow_le_pow_left₀ (by norm_num) hz.1 2]
      let B := 0.3557-0.0852*z+270*0.989*0.00165*(q.price-0.73)
      have h : Source q (B-0.0082*max 0 (Excess.raw q.b-2.34)) := by
          have grid := high_grid hz.1 (by norm_num) y (by norm_num) (S := 0.00423)
              (by norm_num) (by norm_num) (by norm_num) (by linarith only [price,pr.2])
          refine from_entry a (by norm_num [mem_Icc]) (by unfold Z; linarith [hz.1])
              (L := q.price-0.73+0) (by linarith [pr.1])
              (by unfold offset Z; linarith only [price,hz.1]) grid ?_
          unfold B Z
          have z₁ := mul_nonneg (sub_nonneg.mpr hz.2) (sub_nonneg.mpr m.1)
          linarith only [price,pr.1,f,g,z₁,m.1,m.2]
      refine combine p (by norm_num : (0:ℝ) < 0.00165)
          (pay3 ⟨by linarith [v.1,t.2,hz.1],by linarith [v.2,t.1,hz.2]⟩) h
          (B := B) ?_ ?_ ?_ le_rfl
      · rw [j,rebate]
        unfold B
        linarith only [price,hz.1,hz.2,sq_nonneg (z-4.1194)]
      · unfold B
        linarith only [price,hz.2,pr.1,p.eligible.risk_nn,sq_nonneg (z-4.272)]
      · unfold B
        linarith only [hz.1,pr.2]
    have hz : z ∈ Icc (4.18:ℝ) 4.42 := ⟨l₄,hi⟩
    have y : q.h ≤ 0.0772 := by
        linarith only [price,pr.2,pow_le_pow_left₀ (by norm_num) hz.1 2]
    let B := 0.41174-0.0984*z+270*0.989*0.00235*(q.price-0.73)
    have h : Source q (B-0.0082*max 0 (Excess.raw q.b-2.34)) := by
        have grid := high_grid hz.1 (by norm_num) y (by norm_num) (S := 0.00386)
            (by norm_num) (by norm_num) (by norm_num) (by linarith only [price,pr.2])
        refine from_entry a (by norm_num [mem_Icc]) (by unfold Z; linarith [hz.1])
            (L := q.price-0.73+0) (by linarith [pr.1])
            (by unfold offset Z; linarith only [price,hz.1]) grid ?_
        unfold B Z
        have z₁ := mul_nonneg (sub_nonneg.mpr hz.1) (sub_nonneg.mpr m.2)
        linarith only [price,pr.1,f,g,z₁,m.1,m.2]
    refine combine p (by norm_num : (0:ℝ) < 0.00235)
        (pay4 ⟨by linarith [v.1,t.2,hz.1],by linarith [v.2,t.1,hz.2]⟩) h
        (B := B) ?_ ?_ ?_ le_rfl
    · rw [j,rebate]
      unfold B
      linarith only [price,hz.1,hz.2,sq_nonneg (z-4.18)]
    · unfold B
      linarith only [price,hz.2,pr.1,p.eligible.risk_nn,sq_nonneg (z-4.272)]
    · unfold B
      linarith only [hz.1,pr.2]


def outlay (A B C θ : ℝ) := A + (0.021-θ^2)*(B-C*θ)

structure Trial (δ A B C F : ℝ) where
    n : ℕ
    T : ℕ → ℕ
    size : 0 < n
    range : 7.25 ≤ δ ∧ δ ≤ 7.4
    cost : ∀ M B₀ θ V, 0 ≤ M → 0 ≤ B₀ → θ ∈ Icc (0:ℝ) 0.125 → 0 ≤ V →
        V ≤ 0.021-θ^2 → bill M B₀ (0.386-θ) V δ n (pos ∘ T) ≤
            M*outlay A B C θ+B₀*(F-0.000103)

def trialOf {n d a b c f : ℕ} {δ A B C F : ℝ} (T : ℕ → ℕ) (hn : 0 < n)
        (ok : within T n d 7720 = true) (h : valid T n d a f = true)
        (l : validSlope T n d 5220 b = true) (r : validSlope T n d 7720 c = true)
        (he : pos d = δ) (hd : 7.25 ≤ δ ∧ δ ≤ 7.4)
        (ha : a/(10^9:ℝ) ≤ A) (hb : b/(10^9:ℝ) ≤ B-0.125*C)
        (hc : c/(10^9:ℝ) ≤ B) (hf : f/(10^9:ℝ) ≤ F-0.000103) : Trial δ A B C F where
    n := n
    T := T
    size := hn
    range := hd
    cost := by
        intro M B₀ θ V hm hp ht hv hu
        have x : 0 ≤ 8*θ := by linarith [ht.1]
        have y : 0 ≤ 1-8*θ := by linarith [ht.2]
        have e := bill_bound (u := 5220) (v := 7720) (by decide) (by decide)
            (within_spec ok) x y (by ring) (w := 0.386-θ) (by linarith [ht.2])
            (by norm_num [pos];ring) hm hp hv
        rw [he] at e
        obtain ⟨g,h'⟩ := valid_spec hn h
        have u := (slope_spec hn (by decide) l).trans hb
        have v := (slope_spec hn (by decide) r).trans hc
        have z : 0 ≤ B-C*θ := by
            linarith only [mul_le_mul_of_nonneg_left hb x,mul_le_mul_of_nonneg_left hc y,
                mul_nonneg x (show 0 ≤ (b:ℝ)/10^9 by positivity),
                mul_nonneg y (show 0 ≤ (c:ℝ)/10^9 by positivity)]
        refine e.trans (add_le_add (mul_le_mul_of_nonneg_left
            (add_le_add (g.trans ha) ((mul_le_mul_of_nonneg_left ?_ hv).trans
                (mul_le_mul_of_nonneg_right hu z))) hm) (mul_le_mul_of_nonneg_left
                    (h'.trans hf) hp))
        linarith only [mul_le_mul_of_nonneg_left u x, mul_le_mul_of_nonneg_left v y]

def lowerTrial := thresholds [
    74780, 77920, 79440, 80460, 81260, 81920, 82500, 83000,
    83480, 83900, 84320, 84700, 85060, 85440, 85780, 86140,
    86480, 86840, 87180, 87540, 87920, 88300, 88720, 89140,
    89600, 90120, 90700, 91360, 92160, 93200, 94720, 97860]

def upperTrial := thresholds [
    77220, 80280, 81740, 82720, 83480, 84100, 84620, 85080,
    85480, 85860, 86200, 86540, 86840, 87120, 87400, 87660,
    87920, 88180, 88420, 88660, 88900, 89120, 89360, 89580,
    89820, 90040, 90280, 90500, 90740, 90980, 91220, 91480,
    91740, 92000, 92280, 92560, 92880, 93200, 93540, 93920,
    94340, 94800, 95320, 95940, 96680, 97660, 99140, 102220]

def lower : Trial 7.25 0.0003288 0.00655 0.01116 0.06822 :=
    trialOf (n := 32) (d := 145000) (a := 328800) (b := 5155000) (c := 6550000)
        (f := 68100000) lowerTrial (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

def upper : Trial 7.4 0.00015718 0.00345 0.0061 0.07572 :=
    trialOf (n := 48) (d := 148000) (a := 157180) (b := 2687500) (c := 3450000)
        (f := 75615000) upperTrial (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by norm_num [pos])
        (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)

theorem charge_over {δ w : ℝ} (h : 7.25 ≤ δ ∧ δ ≤ 7.4) (hw : w ≤ 0.386) :
        overhead δ (δ+5.157) w 240000 ≤ 0.0001 := by
    have a := tiny_tail (t := 4) (j := 80000) (a := 32000000000000)
        (by norm_num [pos]) (by decide) (by decide +kernel)
    have b := tiny_tail (t := δ+5.157-5) (j := 148000) (a := 100000)
        (by norm_num [pos]; linarith) (by decide) (by decide +kernel)
    have c := tiny_tail (t := δ-w) (j := 136000) (a := 10000000)
        (by norm_num [pos]; linarith) (by decide) (by decide +kernel)
    have k := mul_le_mul (pow_le_pow_left₀ (show 0 ≤ δ+5.157 by linarith)
        (show δ+5.157 ≤ 13 by linarith) 2) b (Q_nn _) (by norm_num)
    have j := mul_le_mul (pow_le_pow_left₀ (show 0 ≤ δ+1 by linarith)
        (show δ+1 ≤ 9 by linarith) 2) c (Q_nn _) (by norm_num)
    unfold overhead
    unfold unit at a k j
    linarith only [a,k,j]

def benefit (y m : ℝ) := (Z-y)*(Z+y-2*m)/25

theorem necessary {q : Slice} {δ A B C F X G J : ℝ} (p : Fine q)
        (test : Trial δ A B C F) (h : Credit q G) (u : Source q J)
        (x : move (q.b+Z) (q.b+Z) ≤ survival q.b*X) :
        benefit (q.mean+δ-q.b) (Excess.mean q.b-q.b) + G + J ≤
            X + ratio q*outlay A B C (q.mean-q.c) + F := by
    obtain ⟨a,c,b,t⟩ := fine_region p
    obtain ⟨β,hβ,w⟩ := h
    obtain ⟨T,grid,f⟩ := u
    have mp : 0 < localMass q := Anchor.source_Ioo p.eligible.ordered
    have bp := surv_pos q.b
    have d := test.range
    have g := score (g := 273) (G := G) (J := J) (β := β) (δ := δ)
        (lo := q.mean-q.c) (hi := q.mean-q.c) (n := test.n) (T := pos ∘ test.T) p
        (by linarith [a.1,c.1,b.1]) ⟨le_rfl,le_rfl⟩ t.1 (by linarith [t.2])
        (by linarith [t.2]) (by linarith [t.1])
        (by norm_num [Level.second];linarith) (H := 240000) (by norm_num)
        (mass_second (by linarith [a.2,c.2,b.2])) test.size
        (by intro i _; unfold Function.comp pos; positivity) hβ w grid f
    dsimp only at g
    rw [knot_Z,show Level.second.gap = 5.157 by rfl] at g
    have r : survival q.b * ratio q = localMass q := mul_div_cancel₀ _ bp.ne'
    have l := test.cost _ _ _ (cap q) mp.le bp.le t (moments p).1 (min_le_left _ _)
    have o := charge_over d (show 0.386-(q.mean-q.c) ≤ 0.386 by linarith [t.1])
    apply le_of_mul_le_mul_left _ bp
    unfold cap at l
    unfold benefit
    linarith only [bp,g,x,l,mul_le_mul_of_nonneg_left o bp.le,
        congrArg (fun t => t*outlay A B C (q.mean-q.c)) r]


theorem raw_bound {i t : ℕ} {b : ℝ} (h : cut i ≤ b) (hi : 20000 ≤ i)
        (u : (400000000+i^2)*qHi i ≤ 20000*i*φLo i + 16*t*qLo i) :
        Excess.raw b ≤ (t:ℝ)/10^6 := by
    have x : 5 ≤ cut i := by
        have r : (20000:ℝ) ≤ i := by exact_mod_cast hi
        unfold cut
        linarith
    have k : move (cut i) (cut i) ≤ survival (cut i)*((t:ℝ)/25000000) := by
        have a : (400000000+(i:ℝ)^2)*qHi i ≤ 20000*(i:ℝ)*φLo i + 16*(t:ℝ)*qLo i := by
            exact_mod_cast u
        have g := mul_le_mul_of_nonneg_left (tail_hi hi)
            (show 0 ≤ (cut i)^2+25 by positivity)
        have l := mul_le_mul_of_nonneg_left (phi_lo i) (by linarith : 0 ≤ cut i)
        have j := mul_le_mul_of_nonneg_right (tail_lo hi) (show 0 ≤ (t:ℝ) by positivity)
        rw [move,sourcePDF,pdf_eq,survival_eq,cut_eq]
        simp only [unit,cut] at g l j ⊢
        linarith only [a,g,l,j]
    have e := tail_move (z := 0) (d := 0) x h le_rfl le_rfl
        (by simpa using k : move (cut i+0) (cut i+0) ≤ survival (cut i)*((t:ℝ)/25000000))
    rw [add_zero,move] at e
    apply le_of_mul_le_mul_left _ (surv_pos b)
    linarith only [e,congrArg (fun v => b*v) (first_moment (show 0 ≤ b by linarith)),
        congrArg (fun v => survival b*v) (Excess.moment b)]

theorem exp_slope {x g y : ℝ} (hx : 0 ≤ x) (hy : 0 < y) (h : x ≤ y)
        (p : exp y ≤ 1+g*y) : exp x ≤ 1+g*x := by
    have a : 0 ≤ x/y := div_nonneg hx hy.le
    have u := convexOn_exp.2 (mem_univ (0:ℝ)) (mem_univ y)
        (sub_nonneg.mpr ((div_le_one hy).mpr h)) a (by ring)
    simp only [smul_eq_mul,mul_zero,zero_add,div_mul_cancel₀ _ hy.ne',exp_zero] at u
    have r := mul_le_mul_of_nonneg_left p a
    rw [mul_add, mul_left_comm (x/y) g,div_mul_cancel₀ _ hy.ne'] at r
    linarith only [r,u]

theorem price_row {q : Slice} (p : Fine q) {i j m e r gap : ℕ} {l g : ℝ}
        (hl : 3.708 ≤ l) (hg : cut gap = l+4) (v : l ≤ q.b-q.c)
        (f : exp (q.b-(q.c+l)) ≤ 1+g*(q.b-(q.c+l)))
        (hi : 20000 ≤ i) (hj : 20000+gap ≤ j) (u : Row i j m e r 17062 gap)
        (cell : q.c+l ∈ Icc (cut i) (cut j)) :
        Excess.mean q.b-q.b ≤ (m:ℝ)/10^6 ∧
        move (q.b+Z) (q.b+Z) ≤ survival q.b*((e:ℝ)/10^6) ∧
        ratio q ≤ (r:ℝ)/10+g*((r:ℝ)/10+1)*(q.b-q.c-l) := by
    obtain ⟨a,c,b,_⟩ := fine_region p
    obtain ⟨j₁,j₂,j₃⟩ := row_spec hi hj u
    rw [show cut 17062 = 4.2655 by norm_num [cut]] at j₂
    rw [hg] at j₃
    have x : 5 ≤ cut i := by
        have y : (20000:ℝ) ≤ i := by exact_mod_cast hi
        unfold cut
        linarith
    have y : cut i ≤ q.b := by linarith [cell.1]
    refine ⟨moment_upper (by linarith) y j₁,tail_move x y (by norm_num)
        (by norm_num [Z]) j₂,?_⟩
    have d := ratio_shift (show 0 < q.c-4 by linarith [a.1,c.1])
        (show q.c-4 ≤ cut j-(l+4) by linarith [cell.2]) (show 0 ≤ l+4 by linarith)
    rw [sub_add_cancel, show q.c-4+(l+4) = q.c+l by ring] at d
    have t : survival q.a ≤ ((r:ℝ)/10+1)*survival (q.c+l) := by
        apply (surv_anti (show q.c-4 ≤ q.a by linarith [c.2])).trans
        apply le_of_mul_le_mul_left _ (surv_pos (cut j))
        linarith only [d, mul_le_mul_of_nonneg_right j₃ (surv_pos (q.c+l)).le]
    have s := (surv_exp (show 10 ≤ q.c+l by linarith [a.1,c.1])
        (show q.b ≤ 22.25 by linarith [a.2,c.2,b.2]) (by linarith)).trans
        (mul_le_mul_of_nonneg_left f (surv_pos q.b).le)
    have w : localMass q = survival q.a - survival q.b := by
        rw [localMass,source_Ioo p.eligible.ordered,survival_eq,survival_eq]
    rw [ratio,div_le_iff₀ (surv_pos _),w]
    linarith only [t,mul_le_mul_of_nonneg_left s (by positivity : 0 ≤ (r:ℝ)/10+1)]


theorem outlay_bounds {θ A B C : ℝ} (ht : θ ∈ Icc (0:ℝ) 0.125)
        (ha : 0 ≤ A) (hb : 0.375*C ≤ B) (hc : 0 ≤ C) :
        let r := 0.125-θ
        0 ≤ outlay A B C θ ∧ outlay A B C θ ≤ A+0.021*B ∧
        outlay A B C θ ≤ A+0.005375*(B-0.125*C) +
            (0.25*(B-0.125*C)+0.005375*C)*r - (B-0.375*C)*r^2 := by
    intro r
    have h : 0 ≤ B-C*θ := by
        linarith only [hb,hc,mul_le_mul_of_nonneg_left ht.2 hc]
    have v : 0 ≤ 0.021-θ^2 := by nlinarith [ht.1,ht.2]
    unfold outlay r
    exact ⟨add_nonneg ha (mul_nonneg v h),add_le_add le_rfl
        (mul_le_mul (sub_le_self _ (sq_nonneg _)) (sub_le_self _ (mul_nonneg hc ht.1))
            h (by norm_num)),by linarith only [mul_nonneg hc (pow_nonneg (sub_nonneg.mpr ht.2) 3)]⟩

def Plain (A B C F M E R : ℝ) :=
    E + F + R*(A+0.005375*(B-0.125*C)) < benefit 3.667 M ∧
    E + F + R*(A+0.005375*(B-0.125*C)) <
        benefit 3.667 M + 0.125*((2*(3.667-M)-0.125)/25 -
            R*(0.25*(B-0.125*C)+0.005375*C)) ∧
    1.4*(R+1)*(A+0.021*B) ≤ (2*(3.667-M)-0.8)/25

theorem plain_bound {A B C F θ v M E R : ℝ} (ht : θ ∈ Icc (0:ℝ) 0.125)
        (hv : v ∈ Icc (0:ℝ) 0.55) (ha : 0 ≤ A) (hb : 0.375*C ≤ B) (hc : 0 ≤ C)
        (hr : 0 ≤ R) (h : Plain A B C F M E R) :
        E + (R+1.4*(R+1)*v)*outlay A B C θ + F < benefit (3.542+θ-v) M := by
    obtain ⟨_,x,y⟩ := outlay_bounds ht ha hb hc
    obtain ⟨a,b,c⟩ := h
    have r := sub_nonneg.mpr ht.2
    have k := mul_le_mul_of_nonneg_right r ht.1
    have t := mul_le_mul_of_nonneg_right
        (show v+2*(0.125-θ) ≤ 0.8 by linarith [hv.2,ht.1]) hv.1
    have q : 0.125*(E+F+R*(A+0.005375*(B-0.125*C))) <
            0.125*benefit 3.667 M +
            (0.125-θ)*0.125*((2*(3.667-M)-0.125)/25 -
                R*(0.25*(B-0.125*C)+0.005375*C)) := by
        rcases eq_or_lt_of_le ht.1 with e|e
        · rw [← e]
          linarith only [b]
        linarith only [mul_lt_mul_of_pos_left a e,mul_le_mul_of_nonneg_left b.le r]
    have u := mul_le_mul_of_nonneg_left x
        (show 0 ≤ 1.4*(R+1)*v from mul_nonneg (by positivity) hv.1)
    have g := mul_nonneg hr (mul_nonneg (sub_nonneg.mpr hb) (sq_nonneg (0.125-θ)))
    unfold benefit Z at q ⊢
    linarith only [q,u,g,k,t,mul_le_mul_of_nonneg_left y hr,
        mul_le_mul_of_nonneg_right c hv.1]

theorem plain {q : Slice} (p : Fine q) (pr : 0.73 ≤ q.price)
        {δ A B C F l : ℝ} (test : Trial δ A B C F)
        (ha : 0 ≤ A) (hb : 0.375*C ≤ B) (hc : 0 ≤ C)
        (hl : 3.708 ≤ l) (hd : δ-l = 3.542) (v : q.b-q.c-l ∈ Icc (0:ℝ) 0.55)
        {i j m e r gap : ℕ} (hg : cut gap = l+4)
        (hi : 20000 ≤ i) (hj : 20000+gap ≤ j) (u : Row i j m e r 17062 gap)
        (cell : q.c+l ∈ Icc (cut i) (cut j))
        (h : Plain A B C F ((m:ℝ)/10^6) ((e:ℝ)/10^6) ((r:ℝ)/10)) : False := by
    have t := (fine_region p).2.2.2
    have g := exp_slope (x := q.b-(q.c+l)) (y := 0.55) (g := 1.4)
        (by linarith [v.1]) (by norm_num) (by linarith [v.2]) (by exp_bound)
    obtain ⟨a,b,c⟩ := price_row p hl hg (by linarith [v.1]) g hi hj u cell
    have f := necessary p test (no_credit le_rfl) (from_cone pr) b
    have k := plain_bound t v ha hb hc (by positivity) h
    have z : (0:ℝ) ≤ Z-(q.mean+δ-q.b) := by unfold Z; linarith [t.2,v.1]
    rw [show 3.542 + (q.mean-q.c) - (q.b-q.c-l) = q.mean+δ-q.b by linarith] at k
    unfold benefit at k f
    linarith only [f,k,mul_le_mul_of_nonneg_right c (outlay_bounds t ha hb hc).1,
        mul_le_mul_of_nonneg_left a z]

def Tight (M E R T t : ℝ) :=
    let A := E+0.07572+0.009+0.0082*max 0 (T-2.34) +
        R*(0.00015718+0.005375*0.0026875-0.0285/270) - benefit 3.817 M
    let B := 2*(3.817-M)/25-R*(0.25*0.0026875+0.005375*0.0061+0.06/270)
    let C := R*(0.0026875-0.25*0.0061)-0.04
    0 ≤ C ∧ A+C*t^2 < 0 ∧ A+C*t^2 < 0.125*(B+2*C*t)


theorem tight_bound {θ v M E R T t r : ℝ} (ht : θ ∈ Icc (0:ℝ) 0.125)
        (hv : v ∈ Icc (0:ℝ) 0.15) (hm : M ≤ 1.23) (hr : R ∈ Icc (0:ℝ) 270)
        (row : r ≤ R+1.1*(R+1)*v) (h : Tight M E R T t) :
        let G := 0.012-0.06*(v-θ)
        let A := outlay 0.00015718 0.00345 0.0061 θ
        E + r*A + 0.07572 + max (0.009*(1-r/270)) (0.036*(r/270-1)) +
            0.0082*max 0 (T-2.34) <
        benefit (3.692+θ-v) M + r/270*G := by
    intro G A
    obtain ⟨_,x,y⟩ := outlay_bounds ht (by norm_num : (0:ℝ) ≤ 0.00015718)
        (by norm_num : (0.375:ℝ)*0.0061 ≤ 0.00345) (by norm_num)
    have w : 0.00015718 ≤ A := by
        unfold A outlay
        exact le_add_of_nonneg_right (mul_nonneg (by nlinarith [ht.1,ht.2])
            (by linarith [ht.2]))
    have s : 0 ≤ G := by unfold G; linarith [hv.2,ht.1]
    have q : G ≤ 0.0195 := by unfold G; linarith [hv.1,ht.2]
    have a : r ≤ R+1.1*271*v := by
        linarith only [row,mul_le_mul_of_nonneg_right hr.2 hv.1]
    have cost : r*A + max (0.009*(1-r/270)) (0.036*(r/270-1)) - r/270*G ≤
            R*A + 0.009*(1-R/270) - R/270*G + 1.1*271*v*0.000364 := by
        have f {k : ℝ} (l : -0.009 ≤ k) (u : k ≤ 0.036) :
                r*(A-G/270+k/270) ≤ R*(A-G/270+k/270)+1.1*271*v*0.000364 := by
            have g : A-G/270+k/270 ≤ 0.000364 := by unfold A; linarith only [x,s,u]
            linarith only [mul_le_mul_of_nonneg_right a
                (by linarith only [w,q,l] : 0 ≤ A-G/270+k/270),
                mul_le_mul_of_nonneg_left g hv.1]
        rcases le_total (0.009*(1-r/270)) (0.036*(r/270-1)) with b|b
        · rw [max_eq_right b]
          linarith only [f (k := 0.036) (by norm_num) le_rfl,hr.2]
        rw [max_eq_left b]
        linarith only [f (k := -0.009) le_rfl (by norm_num)]
    let U := E+0.07572+0.009+0.0082*max 0 (T-2.34) +
        R*(0.00015718+0.005375*0.0026875-0.0285/270) - benefit 3.817 M
    let B := 2*(3.817-M)/25-R*(0.25*0.0026875+0.005375*0.0061+0.06/270)
    let C := R*(0.0026875-0.25*0.0061)-0.04
    have u : U < B*(0.125-θ)+C*(0.125-θ)^2 := by
        change 0 ≤ C ∧ U+C*t^2 < 0 ∧ U+C*t^2 < 0.125*(B+2*C*t) at h
        obtain ⟨a₁,b₁,c₁⟩ := h
        have p : U+C*t^2 < (0.125-θ)*(B+2*C*t) := by
            rcases eq_or_lt_of_le ht.1 with l|l
            · rw [← l,sub_zero]; exact c₁
            linarith only [mul_lt_mul_of_pos_left b₁ l,
                mul_le_mul_of_nonneg_left c₁.le (sub_nonneg.mpr ht.2)]
        linarith only [p,mul_nonneg a₁ (sq_nonneg (0.125-θ-t))]
    have f := mul_le_mul_of_nonneg_right
        (show v+2*(0.125-θ) ≤ 0.4 by linarith [hv.2,ht.1]) hv.1
    unfold U B C at u
    unfold A G at cost ⊢
    unfold benefit Z at u ⊢
    linarith only [cost,u,f,mul_le_mul_of_nonneg_left y hr.1,
        mul_le_mul_of_nonneg_right hr.2 hv.1,mul_le_mul_of_nonneg_right hm hv.1,hv.1]

theorem tight {q : Slice} (p : Fine q) (v : extra q ∈ Icc (0:ℝ) 0.15)
        (cover : Covers q) {i j m e r t : ℕ} {x : ℝ}
        (hi : 20000 ≤ i) (hj : 20000+30832 ≤ j) (u : Row i j m e r 17062 30832)
        (cell : q.c+3.708 ∈ Icc (cut i) (cut j))
        (w : (400000000+i^2)*qHi i ≤ 20000*i*φLo i + 16*t*qLo i)
        (h : (m:ℝ)/10^6 ≤ 1.23 ∧ (r:ℝ)/10 ≤ 270 ∧
            Tight ((m:ℝ)/10^6) ((e:ℝ)/10^6) ((r:ℝ)/10) ((t:ℝ)/10^6) x) : False := by
    have d := (fine_region p).2.2.2
    have g := exp_slope (x := q.b-(q.c+3.708)) (y := 0.15) (g := 1.1)
        (by unfold extra at v; linarith [v.1]) (by norm_num)
        (by unfold extra at v; linarith [v.2]) (by exp_bound)
    obtain ⟨a,b,c⟩ := price_row p le_rfl (by norm_num [cut])
        (by unfold extra at v; linarith [v.1]) g hi hj u cell
    have o := raw_bound (b := q.b) (by unfold extra at v; linarith [v.1,cell.1]) hi w
    have l := max_le_max (le_refl (0:ℝ)) (sub_le_sub o (le_refl 2.34))
    obtain ⟨G,J,hg,hj',k⟩ := cover
    have f := necessary p upper hg hj' b
    have y := tight_bound d v h.1 ⟨by positivity,h.2.1⟩ c h.2.2
    have z : 0 ≤ Z-(q.mean+7.4-q.b) := by unfold Z; unfold extra at v; linarith [d.2,v.1]
    dsimp only at y
    rw [show 3.692+(q.mean-q.c)-extra q = q.mean+7.4-q.b by unfold extra;ring] at y
    unfold required target at k
    unfold benefit at y f
    linarith only [y,f,k, l,mul_le_mul_of_nonneg_left a z]

theorem easy_low {q : Slice} (p : Fine q) (pr : 0.73 ≤ q.price)
        (cl : 7.375 ≤ q.c) (cr : q.c ≤ 14.5)
        (v : q.b-q.c-3.708 ∈ Icc (0:ℝ) 0.55) : False := by
    have l : cut 44332 ≤ q.c+3.708 := by norm_num [cut]; linarith
    have u : q.c+3.708 ≤ cut 72832 := by norm_num [cut]; linarith
    rcases le_total (q.c+3.708) (cut 54832) with u54832|l54832
    · exact plain (l := 3.708) p pr lower (by norm_num) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) v (by norm_num [cut]) (by decide) (by decide)
          (show Row 44332 54832 1749071 11727 368 17062 30832 by decide +kernel)
          ⟨l,u54832⟩ (by norm_num [Plain,benefit,Z])
    rcases le_total (q.c+3.708) (cut 62832) with u62832|l62832
    · exact plain (l := 3.708) p pr lower (by norm_num) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) v (by norm_num [cut]) (by decide) (by decide)
          (show Row 54832 62832 1512207 6127 643 17062 30832 by decide +kernel)
          ⟨l54832,u62832⟩ (by norm_num [Plain,benefit,Z])
    rcases le_total (q.c+3.708) (cut 68832) with u68832|l68832
    · exact plain (l := 3.708) p pr lower (by norm_num) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) v (by norm_num [cut]) (by decide) (by decide)
          (show Row 62832 68832 1367074 3770 984 17062 30832 by decide +kernel)
          ⟨l62832,u68832⟩ (by norm_num [Plain,benefit,Z])
    exact plain (l := 3.708) p pr lower (by norm_num) (by norm_num) (by norm_num)
        (by norm_num) (by norm_num) v (by norm_num [cut]) (by decide) (by decide)
        (show Row 68832 72832 1273785 2632 1309 17062 30832 by decide +kernel)
        ⟨l68832,u⟩ (by norm_num [Plain,benefit,Z])

theorem easy_high {q : Slice} (p : Fine q) (pr : 0.73 ≤ q.price)
        (cl : 14.5 ≤ q.c) (cr : q.c ≤ 17)
        (v : q.b-q.c-3.858 ∈ Icc (0:ℝ) 0.55) : False := by
    have l : cut 73432 ≤ q.c+3.858 := by norm_num [cut]; linarith
    have u : q.c+3.858 ≤ cut 83432 := by norm_num [cut]; linarith
    rcases le_total (q.c+3.858) (cut 81432) with u81432|l81432
    · exact plain (l := 3.858) p pr upper (by norm_num) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) v (by norm_num [cut]) (by decide) (by decide)
          (show Row 73432 81432 1209784 2004 2650 17062 31432 by decide +kernel)
          ⟨l,u81432⟩ (by norm_num [Plain,benefit,Z])
    exact plain (l := 3.858) p pr upper (by norm_num) (by norm_num) (by norm_num)
        (by norm_num) (by norm_num) v (by norm_num [cut]) (by decide) (by decide)
        (show Row 81432 83432 1111553 1254 3073 17062 31432 by decide +kernel)
        ⟨l81432,u⟩ (by norm_num [Plain,benefit,Z])

theorem hard {q : Slice} (p : Fine q) (cover : Covers q)
        (cl : 14.5 ≤ q.c) (cr : q.c ≤ 17)
        (v : extra q ∈ Icc (0:ℝ) 0.15) : False := by
    have l : cut 72832 ≤ q.c+3.708 := by norm_num [cut]; linarith
    have u : q.c+3.708 ≤ cut 82832 := by norm_num [cut]; linarith
    rcases le_total (q.c+3.708) (cut 74832) with u74832|l74832
    · exact tight (t := 2826406) (x := 0) p v cover (by decide) (by decide)
          (show Row 72832 74832 1217796 2076 1511 17062 30832 by decide +kernel)
          ⟨l,u74832⟩ (by decide +kernel) (by norm_num [Tight,benefit,Z,max_def])
    rcases le_total (q.c+3.708) (cut 76432) with u76432|l76432
    · exact tight (t := 2710171) (x := 0) p v cover (by decide) (by decide)
          (show Row 74832 76432 1191461 1845 1696 17062 30832 by decide +kernel)
          ⟨l74832,u76432⟩ (by decide +kernel) (by norm_num [Tight,benefit,Z,max_def])
    rcases le_total (q.c+3.708) (cut 78032) with u78032|l78032
    · exact tight (t := 2621963) (x := 0) p v cover (by decide) (by decide)
          (show Row 76432 78032 1171136 1679 1903 17062 30832 by decide +kernel)
          ⟨l76432,u78032⟩ (by decide +kernel) (by norm_num [Tight,benefit,Z,max_def])
    rcases le_total (q.c+3.708) (cut 79232) with u79232|l79232
    · exact tight (t := 2537743) (x := 0) p v cover (by decide) (by decide)
          (show Row 78032 79232 1151439 1529 2075 17062 30832 by decide +kernel)
          ⟨l78032,u79232⟩ (by decide +kernel) (by norm_num [Tight,benefit,Z,max_def])
    rcases le_total (q.c+3.708) (cut 80432) with u80432|l80432
    · exact tight (t := 2477060) (x := 0) p v cover (by decide) (by decide)
          (show Row 79232 80432 1137064 1425 2263 17062 30832 by decide +kernel)
          ⟨l79232,u80432⟩ (by decide +kernel) (by norm_num [Tight,benefit,Z,max_def])
    rcases le_total (q.c+3.708) (cut 81432) with u81432|l81432
    · exact tight (t := 2418405) (x := 0.0206) p v cover (by decide) (by decide)
          (show Row 80432 81432 1123016 1329 2433 17062 30832 by decide +kernel)
          ⟨l80432,u81432⟩ (by decide +kernel) (by norm_num [Tight,benefit,Z,max_def])
    rcases le_total (q.c+3.708) (cut 82232) with u82232|l82232
    · exact tight (t := 2371013) (x := 0.0435) p v cover (by decide) (by decide)
          (show Row 81432 82232 1111553 1254 2579 17062 30832 by decide +kernel)
          ⟨l81432,u82232⟩ (by decide +kernel) (by norm_num [Tight,benefit,Z,max_def])
    exact tight (t := 2334041) (x := 0.0594) p v cover (by decide) (by decide)
        (show Row 82232 82832 1102538 1197 2693 17062 30832 by decide +kernel)
        ⟨l82232,u⟩ (by decide +kernel) (by norm_num [Tight,benefit,Z,max_def])

end Price

theorem price (q : Slice) (p : Fine q) : q.price < 0.73 := by
    by_contra! pr
    obtain ⟨a,c,b,_⟩ := fine_region p
    have L := length q p
    have B : q.base < 0.18 := p.risk
    have U := p.eligible.price_upper
    have l : 3.708 ≤ q.b-q.c := by
        by_contra! k
        linarith only [pr,B,U,mul_pos (sub_pos.mpr k)
            (show 0 < 3.708+(q.b-q.c) by linarith [b.1])]
    have cl : 7.375 ≤ q.c := by linarith [a.1,c.1]
    have cr : q.c ≤ 17 := by linarith [a.2,c.2]
    rcases le_total q.c 14.5 with u|u
    · exact Price.easy_low p pr cl u ⟨by linarith,by linarith [L.2]⟩
    rcases le_total 3.858 (q.b-q.c) with g|g
    · exact Price.easy_high p pr u cr ⟨by linarith,by linarith [L.2]⟩
    have v : Price.extra q ∈ Icc (0:ℝ) 0.15 := by
        unfold Price.extra
        constructor <;> linarith
    have e : q.price ≤ 0.776 := by
        linarith only [U,B,pow_le_pow_left₀ (by linarith [b.1] : 0 ≤ q.b-q.c) g 2]
    have w := Price.covers p (by linarith) (by linarith [L.2]) v ⟨pr,e⟩
    exact Price.hard p w u cr v


namespace Spacing

/- For a displacement gap s = 5.5 - (u - mean), a trial moves the old
action by d+s. All charges here have been multiplied by 25. -/

structure Profile where
    n : ℕ
    rate : ℕ
    bend : ℕ
    cone : ℕ

structure Box where
    L : ℕ
    U : ℕ
    H : ℕ
    K : ℕ
    gap : ℕ
    curve : Profile

structure Offer where
    base : ℕ
    slope : ℕ
    risk : ℕ

structure Trial where
    step : ℕ
    localFee : ℕ
    fixedFee : ℕ

structure Bounds where
    lo : ℕ
    hi : ℕ
    raw : ℕ
    mass : ℕ
    call : ℕ
    rem : ℕ
    ratio : ℕ

def μ (x : ℕ) : ℝ := x/10^6

theorem μ_nn (x : ℕ) : 0 ≤ μ x := by unfold μ; positivity

def rate (p : Profile) (z : ℝ) :=
    25*μ p.rate + 2*p.cone*(knot p.n-z)

def fee (p : Profile) (b : Bounds) (z h : ℝ) :=
    let x := knot p.n
    let k := μ p.bend
    let a := rate p z
    a*μ b.hi + 25*k*μ b.raw + 25*(1-25*k)*μ b.rem +
    μ b.mass * max 0 (25*h + (x-z)^2 - a*x - 25*k*x^2) +
    μ b.call * max 0 (2*(x-z) - a - 50*k*x)

def net (g : Offer) (t : Trial) (h s : ℝ) :=
    μ g.base + μ g.slope*s - μ g.risk*h - μ t.localFee

def surplus (p : Profile) (b : Bounds) (g : Offer) (t : Trial) (z h s : ℝ) :=
    let a := μ t.step+s
    25*h + 25*μ b.ratio * net g t h s -
        (a*(2*z+a-2*μ b.lo) + 25*μ t.fixedFee + fee p b z h)

theorem inside {f : ℝ → ℝ} {l r x : ℝ} (hx : x ∈ Icc l r)
        (hl : 0 < f l) (hr : 0 < f r)
        (h : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a+b = 1 → x = a*l+b*r →
            a*f l + b*f r ≤ f x) : 0 < f x := by
    rcases (hx.1.trans hx.2).eq_or_lt with e|e
    · simpa [le_antisymm (hx.2.trans e.ge) hx.1] using hl
    let a := (r-x)/(r-l)
    let b := (x-l)/(r-l)
    have w := sub_pos.mpr e
    have u := div_nonneg (sub_nonneg.mpr hx.2) w.le
    have v := div_nonneg (sub_nonneg.mpr hx.1) w.le
    have eq : a+b = 1 := by unfold a b; field_simp; ring
    have eq' : x = a*l+b*r := by unfold a b; field_simp; ring
    apply lt_of_lt_of_le _ (h a b u v eq eq')
    rcases (show 0 ≤ a from u).eq_or_lt with y|y
    · rw [← y,zero_add] at eq
      rw [← y,eq]
      simpa using hr
    exact add_pos_of_pos_of_nonneg (mul_pos y hl) (mul_nonneg v hr.le)

theorem blend {u v w a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : w ≤ a*u+b*v) :
        max 0 w ≤ a*max 0 u+b*max 0 v :=
    max_le (add_nonneg (mul_nonneg ha (le_max_left _ _))
        (mul_nonneg hb (le_max_left _ _)))
        (h.trans (add_le_add (mul_le_mul_of_nonneg_left (le_max_right _ _) ha)
            (mul_le_mul_of_nonneg_left (le_max_right _ _) hb)))

theorem between {l r x : ℝ} (p : Profile) (v : Bounds) (g : Offer) (t : Trial)
        {s h : ℝ} (hx : x ∈ Icc l r) (hl : 0 < surplus p v g t l h s)
        (hr : 0 < surplus p v g t r h s) : 0 < surplus p v g t x h s := by
    refine inside (f := fun z => surplus p v g t z h s) hx hl hr ?_
    intro a b ha hb e f
    let X := knot p.n
    let k := μ p.bend
    let Q := fun z => 25*h+(X-z)^2-rate p z*X-25*k*X^2
    let P := fun z => 2*(X-z)-rate p z-50*k*X
    have w : x^2 ≤ a*l^2+b*r^2 := by
        linarith only [mul_nonneg (mul_nonneg ha hb) (sq_nonneg (l-r)),
            congrArg (fun z => z^2) f,congrArg (fun z => (a*l^2+b*r^2)*z) e]
    have u : Q x ≤ a*Q l+b*Q r := by
        have h₀ := congrArg (fun z => Q 0*z) e
        unfold Q rate X at h₀ ⊢
        linarith only [w,h₀,congrArg (fun z => (2*(p.cone:ℝ)-2)*knot p.n*z) f]
    have y : P x ≤ a*P l+b*P r := by
        have h₀ := congrArg (fun z => P 0*z) e
        unfold P rate X at h₀ ⊢
        linarith only [h₀,congrArg (fun z => (2*(p.cone:ℝ)-2)*z) f]
    have z := mul_le_mul_of_nonneg_left (blend ha hb u) (μ_nn v.mass)
    have d := mul_le_mul_of_nonneg_left (blend ha hb y) (μ_nn v.call)
    have c := congrArg (fun z => (25*h+25*μ v.ratio*net g t h s-
        ((μ t.step+s)*(μ t.step+s-2*μ v.lo)+25*μ t.fixedFee+rate p 0*μ v.hi+
        25*k*μ v.raw+25*(1-25*k)*μ v.rem))*z) e
    dsimp only [surplus,fee,Q,P,rate,X,k] at z d c ⊢
    linarith only [z,d,c,congrArg (fun z => (2*(p.cone:ℝ)*μ v.hi-2*(μ t.step+s))*z) f]

theorem across {l r x : ℝ} (p : Profile) (v : Bounds) (g : Offer) (t : Trial)
        {s z : ℝ} (hx : x ∈ Icc l r) (hl : 0 < surplus p v g t z l s)
        (hr : 0 < surplus p v g t z r s) : 0 < surplus p v g t z x s := by
    refine inside (f := fun h => surplus p v g t z h s) hx hl hr ?_
    intro a b ha hb e f
    let X := knot p.n
    let k := μ p.bend
    let Q := fun h => 25*h+(X-z)^2-rate p z*X-25*k*X^2
    have u : Q x ≤ a*Q l+b*Q r := by
        have i := congrArg (fun y => Q 0*y) e
        unfold Q at i ⊢
        linarith only [i,f]
    have i := mul_le_mul_of_nonneg_left (blend ha hb u) (μ_nn v.mass)
    have c := congrArg (fun y => (25*μ v.ratio*net g t 0 s-
        ((μ t.step+s)*(2*z+(μ t.step+s)-2*μ v.lo)+25*μ t.fixedFee+rate p z*μ v.hi+
        25*k*μ v.raw+25*(1-25*k)*μ v.rem+
        μ v.call*max 0 (2*(X-z)-rate p z-50*k*X)))*y) e
    dsimp only [surplus,fee,net,Q,X,k] at i c ⊢
    linarith only [i,c,f,congrArg (fun y => μ v.ratio*μ g.risk*y) f]

theorem along {l r x : ℝ} (p : Profile) (v : Bounds) (g : Offer) (t : Trial)
        {h z : ℝ} (hx : x ∈ Icc l r) (hl : 0 < surplus p v g t z h l)
        (hr : 0 < surplus p v g t z h r) : 0 < surplus p v g t z h x := by
    refine inside (f := fun s => surplus p v g t z h s) hx hl hr ?_
    intro a b ha hb e f
    have w : x^2 ≤ a*l^2+b*r^2 := by
        linarith only [mul_nonneg (mul_nonneg ha hb) (sq_nonneg (l-r)),
            congrArg (fun z => z^2) f,congrArg (fun z => (a*l^2+b*r^2)*z) e]
    have c := congrArg (fun y => surplus p v g t z h 0*y) e
    dsimp only [surplus,net] at c ⊢
    linarith only [w,c,congrArg (fun y =>
        (25*μ v.ratio*μ g.slope-2*z-2*μ t.step+2*μ v.lo)*y) f]


/- These expressions clear one common denominator. Each subtraction of
natural numbers on the right represents the positive part of a tail term. -/
def corner (p : Profile) (b : Bounds) (g : Offer) (t : Trial) (z h s : ℕ) :=
    let m := 1000000
    let x := 15625*p.n
    let a := 25*p.rate+2*p.cone*(x-z)
    let d := t.step+s
    let k := p.bend
    let u := 25*h*m^2+(x-z)^2*m-(a*x*m+25*k*x^2)
    let v := 2*(x-z)*m-(a*m+50*k*x)
    d*(2*z+d)*m^2 + 25*t.fixedFee*m^3 +
        25*b.ratio*(g.risk*h+t.localFee*m)*m + a*b.hi*m^2 +
        25*k*b.raw*m^2 + 25*b.rem*m^3 + b.mass*u + b.call*v*m <
    25*h*m^3 + 2*d*b.lo*m^2 + 25*b.ratio*(g.base*m+g.slope*s)*m +
        625*k*b.rem*m^2

theorem diff (l r : ℕ) (d : ℝ) (hd : 0 < d) :
        ((l-r:ℕ):ℝ) = d*max 0 (((l:ℝ)-r)/d) := by
    rcases le_total l r with e|e
    · have w : (l:ℝ) ≤ r := by exact_mod_cast e
      rw [Nat.sub_eq_zero_of_le e,Nat.cast_zero,max_eq_left
          (div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr w) hd.le),mul_zero]
    have w : (r:ℝ) ≤ l := by exact_mod_cast e
    rw [Nat.cast_sub e,max_eq_right (div_nonneg (sub_nonneg.mpr w) hd.le)]
    field_simp

theorem at_corner {p : Profile} {b : Bounds} {g : Offer} {t : Trial} {z h s : ℕ}
        (hz : z ≤ 15625*p.n) (c : corner p b g t z h s) :
        0 < surplus p b g t (μ z) (μ h) (μ s) := by
    unfold corner at c
    let x := 15625*p.n
    let a := 25*p.rate+2*p.cone*(x-z)
    let k := p.bend
    let u := 25*h*1000000^2+(x-z)^2*1000000-(a*x*1000000+25*k*x^2)
    let v := 2*(x-z)*1000000-(a*1000000+50*k*x)
    have hu : (u:ℝ) = 10^18*max 0 (25*μ h + (knot p.n-μ z)^2 -
            rate p (μ z)*knot p.n - 25*μ k*knot p.n^2) := by
        unfold u
        rw [diff _ _ (10^18) (by norm_num)]
        unfold a x rate μ knot
        push_cast [hz]
        ring_nf
    have hv : (v:ℝ) = 10^12*max 0 (2*(knot p.n-μ z)-rate p (μ z)-
            50*μ k*knot p.n) := by
        unfold v
        rw [diff _ _ (10^12) (by norm_num)]
        unfold a x rate μ knot
        push_cast [hz]
        ring_nf
    have f : (↑((t.step+s)*(2*z+(t.step+s))*1000000^2+25*t.fixedFee*1000000^3+
            25*b.ratio*(g.risk*h+t.localFee*1000000)*1000000+a*b.hi*1000000^2+
            25*k*b.raw*1000000^2+25*b.rem*1000000^3+b.mass*u+b.call*v*1000000 : ℕ) : ℝ) <
            ↑(25*h*1000000^3+2*(t.step+s)*b.lo*1000000^2+
            25*b.ratio*(g.base*1000000+g.slope*s)*1000000+625*k*b.rem*1000000^2 : ℕ) :=
        Nat.cast_lt.mpr c
    push_cast at f
    rw [hu,hv] at f
    unfold a x at f
    push_cast [hz] at f
    dsimp only [surplus,fee,k,net,rate,μ,knot] at f ⊢
    linarith only [f]

def ok (w : Box) (b : Bounds) (g : Offer) (t : Trial) : Prop :=
    g.risk*w.K + t.localFee*1000000 ≤ g.base*1000000 ∧
    w.U ≤ 15625*w.curve.n ∧
    ((corner w.curve b g t w.L w.H 0 ∧ corner w.curve b g t w.L w.H 687500) ∧
     (corner w.curve b g t w.L w.K 0 ∧ corner w.curve b g t w.L w.K 687500)) ∧
    ((corner w.curve b g t w.U w.H 0 ∧ corner w.curve b g t w.U w.H 687500) ∧
     (corner w.curve b g t w.U w.K 0 ∧ corner w.curve b g t w.U w.K 687500))

theorem corners {w : Box} {b : Bounds} {g : Offer} {t : Trial} {z h s : ℝ}
        (hz : z ∈ Icc (μ w.L) (μ w.U)) (hh : h ∈ Icc (μ w.H) (μ w.K))
        (hs : s ∈ Icc (0:ℝ) 0.6875) (c : ok w b g t) :
        0 ≤ net g t h s ∧ 0 < surplus w.curve b g t z h s := by
    obtain ⟨f,y,u,v⟩ := c
    constructor
    · have m : (g.risk:ℝ)*w.K + t.localFee*1000000 ≤ g.base*1000000 := by
          exact_mod_cast f
      have a := mul_le_mul_of_nonneg_left hh.2 (μ_nn g.risk)
      have b := mul_nonneg (μ_nn g.slope) hs.1
      unfold net μ
      unfold μ at a b
      linarith only [a,b,m]
    have e : s ∈ Icc (μ 0) (μ 687500) := by norm_num [μ] at hs ⊢; exact hs
    have l : w.L ≤ 15625*w.curve.n := by
        have a := hz.1.trans hz.2
        unfold μ at a
        exact le_trans (by exact_mod_cast (show (w.L:ℝ) ≤ w.U by linarith)) y
    exact between _ _ _ _ hz
        (across _ _ _ _ hh
            (along _ _ _ _ e (at_corner l u.1.1) (at_corner l u.1.2))
            (along _ _ _ _ e (at_corner l u.2.1) (at_corner l u.2.2)))
        (across _ _ _ _ hh
            (along _ _ _ _ e (at_corner y v.1.1) (at_corner y v.1.2))
            (along _ _ _ _ e (at_corner y v.2.1) (at_corner y v.2.2)))


/- A supporting quadratic for the change in the old loss. Near the
origin use the oscillator, then the two binary overlap bounds. -/

def curveValue (p : Profile) (z h : ℝ) (i : ℕ) :=
    (z-knot i)^2/25+h-rate p z*knot i/25-μ p.bend*knot i^2

def Works (w : Box) :=
    ∀ z h, z ∈ Icc (μ w.L) (μ w.U) → h ∈ Icc (μ w.H) (μ w.K) → z^2/25+h ≤ 0.73 →
        gridCheck z h w.curve.n (curveValue w.curve z h)

theorem via_cone {w : Box} (e : w.curve.cone = 1) (a : w.curve.rate = 0)
        (k : w.curve.bend = 0)
        (r : μ w.U ^ 2+25*μ w.K ≤ knot w.curve.n ^ 2 ∨
            25*0.73 ≤ knot w.curve.n ^ 2) : Works w := by
    intro z h v t u
    have l := (μ_nn w.L).trans v.1
    have j := pow_le_pow_left₀ l v.2 2
    have y : z^2/25+h-knot w.curve.n^2/25 ≤ 0 := by
        rcases r with r|r <;> linarith only [u,r,j,t.2]
    intro i hi
    right
    intro d r t'
    have x : knot i ≤ knot w.curve.n := by unfold knot; gcongr
    change curveValue w.curve z h i ≤ (z+d-knot i)^2/25+r
    unfold curveValue rate
    rw [e,a,k,show μ 0 = 0 by norm_num [μ],Nat.cast_one]
    rcases le_total (z+d) (knot w.curve.n) with g|g
    · linarith only [t'.tested,mul_le_mul_of_nonneg_right g
          (show 0 ≤ knot i by unfold knot; positivity)]
    have f := pow_le_pow_left₀ (sub_nonneg.mpr x) (sub_le_sub g (le_refl (knot i))) 2
    linarith only [f,y,t'.risk_nn]

def small (l H X a k : ℝ) :=
    ∀ z h, l ≤ z → h ≤ H → ∀ d r, Target 0 z h d r → d ≤ 1.375 →
    ∀ x : ℝ, 0 ≤ x → x ≤ X → h+0.08*(x-z)*d ≤ r+d^2/25+a*x+k*x^2

theorem distant_case {l H X a k C B E R Y : ℝ} (hl : 0 ≤ l) (hk : 0 ≤ k)
        (hr : 0 ≤ R) (hb : 0 ≤ B)
        (u : 2*H+k*Y^2 ≤ C+0.08*l*R+B*R^2)
        (v : 2*H+E*(X-l)^2+k*(X-Y)^2 ≤ C+a*X+k*X^2)
        {z h d r x : ℝ} (hz : l ≤ z) (hh : h ≤ H) (hd : R ≤ d)
        (h₁ : 0 ≤ x) (h₂ : x ≤ X)
        (c : C ≤ h+r+(0.04-B)*d^2)
        (f : 0.08*(X-l)*d ≤ E*(X-l)^2+B*d^2) :
        h+0.08*(x-z)*d ≤ r+d^2/25+a*x+k*x^2 := by
    have p := mul_le_mul_of_nonneg_left hd hl
    have q := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hr hd 2) hb
    have d₀ := hr.trans hd
    have z₀ := mul_le_mul_of_nonneg_right hz d₀
    have g := mul_nonneg hk (sq_nonneg (x-Y))
    rcases le_total (0.08*d) (a+2*k*Y) with y|y
    · linarith only [c,u,p,q,hh,z₀,g,mul_le_mul_of_nonneg_right y h₁]
    linarith only [c,v,f,hh,z₀,g,mul_le_mul_of_nonneg_right y (sub_nonneg.mpr h₂)]

theorem by_shape {w : Box} {R Y : ℝ}
        (en : w.curve.cone = 0)
        (hr : R ∈ Icc (1.375:ℝ) 1.98)
        (inner : (R = 1.375 ∧ small (μ w.L) (μ w.K) (knot w.curve.n)
            (μ w.curve.rate) (μ w.curve.bend)) ∨ 0.08*R ≤ μ w.curve.rate)
        (far : let l := μ w.L
               let H := μ w.K
               let X := knot w.curve.n
               let a := μ w.curve.rate
               let k := μ w.curve.bend
               2*H+k*Y^2 ≤ 0.61+0.08*l*R+0.04*R^2 ∧
               2*H+0.04*(X-l)^2+k*(X-Y)^2 ≤ 0.61+a*X+k*X^2 ∧
               2*H+k*X^2 ≤ 0.73345+0.08*l*1.98+0.02*1.98^2 ∧
               2*H+0.08*(X-l)^2+k*(X-X)^2 ≤ 0.73345+a*X+k*X^2) : Works w := by
    intro z h v b _ i hi
    right
    intro d r t
    have x : knot i ∈ Icc (0:ℝ) (knot w.curve.n) := by
        unfold knot
        exact ⟨by positivity,by gcongr⟩
    suffices h+0.08*(knot i-z)*d ≤
            r+d^2/25+μ w.curve.rate*knot i+μ w.curve.bend*knot i^2 by
        change curveValue w.curve z h i ≤ (z+d-knot i)^2/25+r
        unfold curveValue rate
        rw [en,Nat.cast_zero]
        linarith only [this]
    rcases le_total d R with e|e
    · rcases inner with ⟨a,g⟩|a
      · exact g z h v.1 b.2 d r t (e.trans_eq a) _ x.1 x.2
      linarith only [t.tested,mul_le_mul_of_nonneg_right
          (by linarith only [e,a] : 0.08*d ≤ μ w.curve.rate) x.1,
          mul_nonneg (μ_nn w.curve.bend) (sq_nonneg (knot i))]
    have u := t.binary 1 zero_le_one
    obtain ⟨p,q,f,g⟩ := far
    rcases le_total d 1.98 with m|m
    · apply distant_case (μ_nn _) (μ_nn _) (by linarith [hr.1]) (by norm_num)
          p q v.1 b.2 e x.1 x.2
      · linarith only [u,floor_apart d (by linarith [hr.1]) (by linarith)]
      linarith only [sq_nonneg (d-(knot w.curve.n-μ w.L))]
    apply distant_case (μ_nn _) (μ_nn _) (by norm_num) (by norm_num)
        f g v.1 b.2 m x.1 x.2
    · linarith only [u,floor_long d m]
    linarith only [sq_nonneg (d-2*(knot w.curve.n-μ w.L))]


def bending (l H d : ℝ) :=
    0.04+(0.33-H)*1.7112-0.00005*max 0 (H-0.33) - max 0 (0.33-H)*0.4884*d^2 +
        0.04*l*d*(1.14-0.196*d^2)

theorem curvature {l H z h d r : ℝ} (hl : 0 ≤ l) (hz : l ≤ z) (hh : h ≤ H)
        (t : Target 0 z h d r) (hd : d ≤ 1.375) :
        h+bending l H d*d^2 ≤ r+d^2/25+0.08*z*d := by
    have p := t.nonneg
    have m := hl.trans hz
    have v : 0 ≤ 1.14-0.196*d^2 := by nlinarith
    have j := mul_le_mul_of_nonneg_right hz (mul_nonneg (pow_nonneg p 3) v)
    unfold bending
    rcases le_total H 0.33 with e|e
    · rw [max_eq_right (sub_nonneg.mpr e),max_eq_left (sub_nonpos.mpr e)]
      linarith only [Price.oscillator t m (by linarith) hh e,j]
    rw [max_eq_left (sub_nonpos.mpr e),max_eq_right (sub_nonneg.mpr e)]
    have u : 0 ≤ 37/20*d := by positivity
    have o := t.oscillator (37/20) (by norm_num) (by linarith [pi_gt_d2])
    have a := cos_le_one (37/20*d)
    have b := one_sub_sq_div_two_le_cos (x := 37/20*d)
    have c := sin_le_quintic u
    simp only [pe] at c
    have f := mul_le_mul_of_nonneg_right
        (show 0.33-H ≤ crest (37/20)-h by linarith only [hh,crest_backward])
        (sub_nonneg.mpr a)
    rw [zero_sub, show ∀ x : ℝ, x/(37/20) = 20*x/37 from fun x => by ring] at o
    linarith only [o,f,j,mul_le_mul_of_nonneg_left c m,
        mul_nonneg m (pow_nonneg p 3),mul_nonneg m (pow_nonneg p 5),
        mul_le_mul_of_nonneg_left b (sub_nonneg.mpr e),
        mul_nonneg (sub_nonneg.mpr e) (sq_nonneg d)]

theorem concave_bend {l H u v d c : ℝ} (hl : 0 ≤ l) (hu : 0 ≤ u)
        (du : u ≤ d) (dv : d ≤ v) (h₁ : c ≤ bending l H u)
        (h₂ : c ≤ bending l H v) : c ≤ bending l H d := by
    rcases (du.trans dv).eq_or_lt with e|e
    · rw [le_antisymm (dv.trans e.ge) du]; exact h₁
    apply le_of_mul_le_mul_left _ (sub_pos.mpr e)
    have g := mul_nonneg (sub_nonneg.mpr e.le)
        (mul_nonneg (sub_nonneg.mpr du) (sub_nonneg.mpr dv))
    unfold bending at h₁ h₂ ⊢
    linarith only [mul_le_mul_of_nonneg_right h₁ (sub_nonneg.mpr dv),
        mul_le_mul_of_nonneg_right h₂ (sub_nonneg.mpr du),
        mul_nonneg g (le_max_left 0 (0.33-H)),
        mul_nonneg g (mul_nonneg hl (show 0 ≤ u+d+v by linarith))]

def segment (l H X a k u v : ℝ) :=
    ∀ d x : ℝ, u ≤ d → d ≤ v → 0 ≤ x → x ≤ X →
        0.08*x*d ≤ max 0 (bending l H d)*d^2+a*x+k*x^2

theorem young {l H X a k u v c y : ℝ}
        (hl : 0 ≤ l) (hu : 0 ≤ u) (hk : 0 < k)
        (h : c = 0 ∨ (c ≤ bending l H u ∧ c ≤ bending l H v))
        (hy : y^2 ≤ 4*k*c) (e : y ≤ 0.08) (f : (0.08-y)*v ≤ a) :
        segment l H X a k u v := by
    intro d x du dv hx _
    have j : c ≤ max 0 (bending l H d) := by
        rcases h with u|⟨p,q⟩
        · exact u.le.trans (le_max_left _ _)
        exact le_max_of_le_right (concave_bend hl hu du dv p q)
    have w : y*x*d ≤ c*d^2+k*x^2 := by
        apply le_of_mul_le_mul_left _ hk
        linarith only [mul_le_mul_of_nonneg_right hy (sq_nonneg d),sq_nonneg (2*k*x-y*d)]
    linarith only [w,mul_le_mul_of_nonneg_right j (sq_nonneg d),
        mul_le_mul_of_nonneg_right
            ((mul_le_mul_of_nonneg_left dv (sub_nonneg.mpr e)).trans f) hx]

theorem end_segment {l H X a k u v c : ℝ}
        (hl : 0 ≤ l) (hu : 0 ≤ u) (hk : 0 ≤ k) (ha : 0 ≤ a)
        (h : c ≤ bending l H u ∧ c ≤ bending l H v)
        (e : 2*k*X ≤ 0.08*u) (y : 0.04*X ≤ c*u)
        (f : 0.08*u*X ≤ c*u^2+k*X^2) :
        segment l H X a k u v := by
    intro d x du dv hx he
    have j : c ≤ max 0 (bending l H d) :=
        le_max_of_le_right (concave_bend hl hu du dv h.1 h.2)
    have p := mul_nonneg (le_max_left 0 (bending l H d)) (sq_nonneg (d-u))
    linarith only [p,f,mul_le_mul_of_nonneg_right j (sq_nonneg u),
        mul_le_mul_of_nonneg_right (y.trans (mul_le_mul_of_nonneg_right j hu))
            (sub_nonneg.mpr du),mul_nonneg hk (sq_nonneg (X-x)),
        mul_le_mul_of_nonneg_right (e.trans (mul_le_mul_of_nonneg_left du (by norm_num)))
            (sub_nonneg.mpr he),mul_nonneg ha hx]

theorem join {l H X a k u v w : ℝ}
        (f : segment l H X a k u v) (g : segment l H X a k v w) :
        segment l H X a k u w := by
    intro d x du dw hx he
    rcases le_total d v with b|b
    · exact f d x du b hx he
    exact g d x b dw hx he

theorem of_segments {l H X a k : ℝ} (hl : 0 ≤ l)
        (s : segment l H X a k 0 1.375) : small l H X a k := by
    intro z h hz hh d r t hd x hx hy
    have c : h+max 0 (bending l H d)*d^2 ≤ r+d^2/25+0.08*z*d := by
        rcases le_total 0 (bending l H d) with v|v
        · rw [max_eq_right v]
          exact curvature hl hz hh t hd
        rw [max_eq_left v]
        linarith only [t.tested]
    linarith only [c,s d x t.nonneg hd hx hy]


structure Region (p : Profile) (q : Slice) (b : Bounds) : Prop where
    low : μ b.lo ≤ Excess.mean q.b-q.b
    high : Excess.mean q.b-q.b ≤ μ b.hi
    raw : Excess.raw q.b ≤ μ b.raw
    ratio : μ b.ratio ≤ SecondProjection.ratio q
    mass : survival (q.b+knot p.n-1/64) ≤ survival q.b*μ b.mass
    call : excessCall (q.b+knot p.n) ≤ survival q.b*μ b.call
    rem : move (q.b+knot p.n) (q.b+knot p.n) ≤ survival q.b*μ b.rem

def regionTest (p : Profile) (i j u x : ℕ) (b : Bounds) :=
    let d := 125*p.n/2
    20000 ≤ i ∧ 20000 ≤ j ∧ 20000 ≤ x ∧ x ≤ i ∧
    (i ≤ x+u ∨ 52000 ≤ x) ∧ 63 ≤ d ∧ 125*p.n = 2*d ∧
    Row i i b.hi b.rem 10 d 0 ∧
    (400000000+i^2)*qHi i ≤ 20000*i*φLo i+16*b.raw*qLo i ∧
    (250*j+b.lo)*qHi j ≤ 5000000*φLo j ∧
    (b.ratio+1000000)*qHi i ≤ 1000000*qLo x ∧
    1000000*qHi (i+(d-63)) ≤ b.mass*qLo i ∧
    5000000*φHi (i+d) ≤ 250*(i+d)*qLo (i+d)+b.call*qLo i

instance (p : Profile) (i j u x : ℕ) (b : Bounds) :
        Decidable (regionTest p i j u x b) := by unfold regionTest; infer_instance

theorem at_least {i : ℕ} (hi : 20000 ≤ i) : 5 ≤ cut i := by
    have h : (20000:ℝ) ≤ i := by exact_mod_cast hi
    unfold cut
    linarith

theorem le_tail {i j a b : ℕ} (hi : 20000 ≤ i) (hj : 20000 ≤ j)
        (h : a*qHi i ≤ b*qLo j) :
        a*survival (cut i) ≤ b*survival (cut j) := by
    rw [survival_eq,survival_eq,cut_eq,cut_eq]
    have f : (a:ℝ)*qHi i ≤ b*qLo j := by exact_mod_cast h
    have g := mul_le_mul_of_nonneg_left (tail_hi hi) (show 0 ≤ (a:ℝ) by positivity)
    have e := mul_le_mul_of_nonneg_left (tail_lo hj) (show 0 ≤ (b:ℝ) by positivity)
    unfold unit at e g
    linarith only [f,e,g]

theorem call_shift {x y d V : ℝ} (hx : 0 < x) (h : x ≤ y) (hd : 0 ≤ d)
        (he : excessCall (x+d) ≤ survival x * V) :
        excessCall (y+d) ≤ survival y * V := by
    let m := Excess.mean (x+d)-(x+d)
    have f := first_moment (show 0 ≤ x+d by linarith)
    have p : excessCall (x+d) = survival (x+d)*m := by
        unfold m excessCall
        linarith only [f]
    have nn : 0 ≤ m := by
        apply nonneg_of_mul_nonneg_right _ (surv_pos (x+d))
        rw [← p,excessCall,sourcePDF,pdf_eq,survival_eq]
        linarith only [mul_Q_le (show 0 < (x+d)/5 by positivity)]
    have a := moment_upper (by linarith : 0 < x+d)
        (show x+d ≤ y+d by linarith) (M := m) (by
            unfold m
            rw [sourcePDF,pdf_eq] at f
            linarith only [f])
    have e : excessCall (y+d) ≤ survival (y+d)*m := by
        unfold excessCall
        linarith only [mul_le_mul_of_nonneg_left a (surv_pos (y+d)).le,
            first_moment (show 0 ≤ y+d by linarith)]
    apply le_of_mul_le_mul_right _ (surv_pos x)
    linarith only [mul_le_mul_of_nonneg_left (ratio_shift hx h hd) nn,
        mul_le_mul_of_nonneg_right (p.ge.trans he) (surv_pos y).le,
        mul_le_mul_of_nonneg_right e (surv_pos x).le]

theorem region {p : Profile} {q : Slice} {b : Bounds} {i j u x : ℕ}
        (f : Fine q) (g : cut u ≤ q.b-q.a) (h : q.b ∈ Icc (cut i) (cut j))
        (e : regionTest p i j u x b) : Region p q b := by
    let d := 125*p.n/2
    obtain ⟨hi,hj,hx,xi,xu,ds,dn,row,raw,lo,rat,mass,call⟩ := e
    have sc : knot p.n = cut d := by
        have a : 125*(p.n:ℝ) = 2*d := by exact_mod_cast dn
        unfold knot cut
        linarith only [a]
    have bp := at_least hi
    have xp := at_least hx
    have b₀ := bp.trans h.1
    have dp : 0 ≤ cut d := by unfold cut; positivity
    obtain ⟨v,w,_⟩ := row_spec hi (by omega) row
    refine ⟨?_,moment_upper (by linarith) h.1 v,Price.raw_bound h.1 hi raw,?_,?_,?_,?_⟩
    · apply mean_lower (by linarith) h.2
      have a : (250*(j:ℝ)+b.lo)*qHi j ≤ 5000000*φLo j := by exact_mod_cast lo
      rw [survival_eq,cut_eq]
      have f := mul_le_mul_of_nonneg_left (tail_hi hj)
          (show 0 ≤ cut j+μ b.lo by unfold cut μ; positivity)
      have y := phi_lo j
      simp only [unit,cut,μ] at f y ⊢
      linarith only [a,f,y]
    · have l : (μ b.ratio+1)*survival (cut i) ≤ survival (cut x) := by
          have y := le_tail hi hx rat
          push_cast at y
          unfold μ
          linarith only [y]
      have a : (μ b.ratio+1)*survival q.b ≤ survival q.a := by
          rcases le_total q.a (cut x) with k|k
          · exact (mul_le_mul_of_nonneg_left (surv_anti h.1)
                (by linarith [μ_nn b.ratio] : 0 ≤ μ b.ratio+1)).trans
                (l.trans (surv_anti k))
          have y : cut i-cut x ≤ cut u := by
              rcases xu with m|m
              · have j : (i:ℝ) ≤ x+u := by exact_mod_cast m
                unfold cut
                linarith only [j]
              have t : (52000:ℝ) ≤ x := by exact_mod_cast m
              have r := (fine_region f).1.2
              unfold cut at k
              linarith
          apply short_ratio (by linarith) k
              (show 0 ≤ cut i-cut x by apply sub_nonneg.mpr; unfold cut; gcongr)
              (by linarith)
          rwa [add_sub_cancel]
      rw [SecondProjection.ratio,le_div_iff₀ (surv_pos _),localMass,
          source_Ioo f.eligible.ordered]
      rw [survival_eq,survival_eq] at a
      rw [survival_eq]
      linarith only [a]
    · rw [sc]
      have a := le_tail (i := i+(d-63)) (by omega) hi mass
      have b' : cut (i+(d-63)) = cut i+cut (d-63) := by
          unfold cut
          push_cast
          ring
      rw [b'] at a
      push_cast at a
      have r := ratio_shift (by linarith : 0 < cut i) h.1
          (show 0 ≤ cut (d-63) by unfold cut; positivity)
      have j : cut (d-63) ≤ cut d-1/64 := by
          unfold cut
          rw [Nat.cast_sub ds]
          norm_num
          linarith
      apply le_of_mul_le_mul_right _ (surv_pos (cut i))
      unfold μ
      linarith only [r,mul_le_mul_of_nonneg_right a (surv_pos q.b).le,
          mul_le_mul_of_nonneg_right (surv_anti
              (show q.b+cut (d-63) ≤ q.b+cut d-1/64 by linarith)) (surv_pos (cut i)).le]
    · rw [sc]
      apply call_shift (by linarith) h.1 dp
      have a : 5000000*(φHi (i+d):ℝ) ≤ 250*((i:ℝ)+d)*qLo (i+d)+b.call*qLo i := by
          exact_mod_cast call
      rw [excessCall,sourcePDF,pdf_eq,survival_eq,survival_eq,cut_eq,
          show (cut i+cut d)/5 = pos (i+d) by unfold cut pos;push_cast;ring]
      have e := phi_hi (i+d)
      have l := mul_le_mul_of_nonneg_left (tail_lo (i := i+d) (by omega))
          (show 0 ≤ cut i+cut d by linarith)
      have t := mul_le_mul_of_nonneg_right (tail_lo hi) (μ_nn b.call)
      simp only [unit,μ,cut] at e l t ⊢
      linarith only [a,e,l,t]
    · rw [sc]
      exact tail_move bp h.1 dp le_rfl w


theorem weighted {q : Slice} {b : Bounds} {p : Profile} (reg : Region p q b)
        (hn : 1 ≤ p.n) (a : ℝ) :
        a*survival q.b - survival q.b*μ b.mass*max 0 a ≤
        a*∑ i ∈ Finset.range p.n, weight q.b i := by
    let x := q.b+knot p.n-1/64
    have h : 1/64 ≤ knot p.n := by unfold knot; gcongr; exact_mod_cast hn
    have j : x ≤ q.b+knot p.n := by unfold x; linarith
    have e := weights q.b p.n
    rw [call,max_eq_right (by linarith : q.b ≤ q.b+knot p.n-1/64)] at e
    change _ = survival q.b + 64*(excessCall (q.b+knot p.n) - excessCall x) at e
    have l := le_of_deriv_Icc (F := fun t => excessCall t + t*survival x) j
        (fun t _ _ => (call_deriv t).add ((hasDerivAt_id' t).mul_const _))
        (fun t ht _ => by linarith only [surv_anti ht])
    have r := le_of_deriv_Icc (F := fun t => -excessCall t) j
        (fun t _ _ => (call_deriv t).neg) (fun t _ _ => by simpa using (surv_pos t).le)
    have y : survival q.b - ∑ i ∈ Finset.range p.n, weight q.b i ≤
            survival q.b*μ b.mass := by
        unfold x at l e
        linarith only [e,l,reg.mass]
    linarith only [mul_le_mul_of_nonneg_right y (le_max_left 0 a),
        mul_le_mul_of_nonneg_right (le_max_right 0 a)
            (show 0 ≤ survival q.b - ∑ i ∈ Finset.range p.n, weight q.b i by
                linarith only [e,r])]

theorem collected {q : Slice} {b : Bounds} {p : Profile} (reg : Region p q b)
        (hn : 1 ≤ p.n) (kb : μ p.bend ≤ 0.04) (hb : 0 ≤ q.b)
        {z h : ℝ} (hz : z ≤ knot p.n) :
        move q.b (q.b+z)+survival q.b*(h-fee p b z h/25) ≤
        ∑ i ∈ Finset.range p.n, curveValue p z h i * weight q.b i := by
    let X := knot p.n
    let a := rate p z
    let k := μ p.bend
    let C := 25*h+(X-z)^2-a*X-25*k*X^2
    let D := 2*(X-z)-a-50*k*X
    have ap : 0 ≤ a := by
        unfold a rate
        exact add_nonneg (mul_nonneg (by norm_num) (μ_nn _))
            (mul_nonneg (by positivity) (sub_nonneg.mpr hz))
    have kp := μ_nn p.bend
    have f (i : ℕ) : curveValue p z h i * weight q.b i =
            (1-25*k)*(parabola p.n i*weight q.b i) +
            (-D/25)*((knot p.n-knot i)*weight q.b i)+(C/25)*weight q.b i := by
        unfold curveValue parabola D C k a X
        ring
    have h₁ := weighted reg hn C
    have h₂ : D*excessCall (q.b+X) ≤ max 0 D*(survival q.b*μ b.call) := by
        have u : 0 < (q.b+X)/5 := by
            have l : 0 < knot p.n := by unfold knot; positivity
            unfold X
            positivity
        apply mul_le_mul (le_max_right _ _) reg.call _ (le_max_left _ _)
        rw [excessCall,sourcePDF,pdf_eq,survival_eq]
        linarith only [mul_Q_le u]
    have m : 0 ≤ 1-25*k := by unfold k; linarith
    have w := mul_le_mul_of_nonneg_left (quadratic_sum q.b p.n) m
    have t := mul_le_mul_of_nonneg_left reg.rem m
    have r := mul_le_mul_of_nonneg_left reg.raw (mul_nonneg (surv_pos q.b).le kp)
    have j := mul_le_mul_of_nonneg_left reg.high (mul_nonneg (surv_pos q.b).le ap)
    simp_rw [f, Finset.sum_add_distrib, ← Finset.mul_sum]
    rw [linear_sum]
    have i := congrArg (fun v => (a-25*k*q.b)*v) (first_moment hb)
    have g := congrArg (fun v => k*survival q.b*v) (Excess.moment q.b)
    dsimp only [fee,C,D,k,a,X,move,excessCall] at w t h₁ h₂ j i g ⊢
    linarith only [w,t,r,j,i,g,h₁,h₂]

theorem osc_tilt {s D : ℝ} (hs : s ∈ Icc (2.4:ℝ) 3.39) (hd : 0 ≤ D) :
        0.9999*D-0.16 ≤
            (D+0.053)*(1-Q (2.25*s))-0.0551*tiltMass 2.25 s 0.386 := by
    have p := tiny_tail (t := 2.25*s) (j := 100000) (a := 100000000000000)
        (by norm_num [pos]; linarith [hs.1]) (by decide) (by decide +kernel)
    have q : tiltMass 2.25 s 0.386 ≤ 3.84 := by
        refine (exp_le_exp.mpr (show s*0.386+(0.386/2.25)^2/2 ≤ 1.33 by
            linarith [hs.2])).trans ?_
        exp_bound
    unfold unit at p
    linarith only [q, mul_le_mul_of_nonneg_left p (show 0 ≤ D+0.053 by positivity)]


def credit (g : Offer) (s h : ℝ) := μ g.base + μ g.slope*s - μ g.risk*h

def Earns (g : Offer) (D : ℝ) :=
    ∃ s k t : ℝ, 0 < k ∧ 0 ≤ t ∧ μ g.risk = 0.989*k ∧
        μ g.base + μ g.slope*(5.5-D) ≤
            0.989 * dual 2.25 s D k (D+0.053) 0.0551 0.386 (2.25*t)

def estimate (D t k A B : ℝ) :=
    0.989*(2*t*(0.9999*D-0.16) - t^2*1.676*(A+B/k))

theorem earn {g : Offer} {D l r s t k A B C : ℝ}
        (hd : D ∈ Icc l r) (hlt : l < r) (hl : 0 ≤ l)
        (hs : s ∈ Icc (2.4:ℝ) 3.39) (hk : 0 < k) (ht : 0 ≤ t)
        (he : μ g.risk = 0.989*k)
        (a : exp (0.555*s^2) ≤ A)
        (b : exp (0.555*(l-s)^2) ≤ B) (c : exp (0.555*(r-s)^2) ≤ C)
        (u : μ g.base + μ g.slope*(5.5-l) ≤ estimate l t k A B)
        (v : μ g.base + μ g.slope*(5.5-r) ≤ estimate r t k A C) : Earns g D := by
    let x := (r-D)/(r-l)
    let y := (D-l)/(r-l)
    have p : 0 < r-l := by linarith
    have hx : 0 ≤ x := div_nonneg (sub_nonneg.mpr hd.2) p.le
    have hy : 0 ≤ y := div_nonneg (sub_nonneg.mpr hd.1) p.le
    have xy : x+y = 1 := by unfold x y; field_simp; ring
    have e : D = x*l+y*r := by unfold x y; field_simp; ring
    have f : (D-s)^2 ≤ x*(l-s)^2 + y*(r-s)^2 := by
        linarith only [mul_nonneg (mul_nonneg hx hy) (sq_nonneg (l-r)),
            congrArg (fun z => (z-s)^2) e,
            congrArg (fun z => (x*l^2+y*r^2-s^2)*z) xy]
    have z : exp (0.555*(D-s)^2) ≤ x*B+y*C := by
        have h := convexOn_exp.2 (mem_univ (0.555*(l-s)^2)) (mem_univ (0.555*(r-s)^2))
            hx hy xy
        simp only [smul_eq_mul] at h
        exact (exp_le_exp.mpr (by linarith only [f])).trans
            (h.trans (add_le_add (mul_le_mul_of_nonneg_left b hx)
                (mul_le_mul_of_nonneg_left c hy)))
    have h := add_le_add (mul_le_mul_of_nonneg_left u hx) (mul_le_mul_of_nonneg_left v hy)
    unfold estimate at h
    have q := div_le_div_of_nonneg_right z hk.le
    rw [add_div,mul_div_assoc,mul_div_assoc] at q
    have i := energy_upper s 0
    rw [zero_sub,neg_sq] at i
    have j := div_le_div_of_nonneg_right (energy_upper s D) hk.le
    rw [mul_div_assoc,mul_div_assoc] at j
    refine ⟨s,k,t,hk,ht,he,?_⟩
    unfold dual
    rw [show ∀ x : ℝ, 2*(2.25*t)*x/2.25 = 2*t*x from fun x => by ring]
    linarith only [h,mul_le_mul_of_nonneg_left (osc_tilt hs (hl.trans hd.1)) ht,
        mul_le_mul_of_nonneg_left (j.trans (mul_le_mul_of_nonneg_left q (by norm_num)))
            (sq_nonneg t),
        mul_le_mul_of_nonneg_left (i.trans (mul_le_mul_of_nonneg_left a (by norm_num)))
            (sq_nonneg t),
        congrArg (fun z => t*z) e,congrArg (fun z => μ g.slope*z) e,
        congrArg (fun z => (μ g.base+5.5*μ g.slope+
            0.989*(2*t*0.16+t^2*1.676*A))*z) xy]

theorem earned {q : Slice} {g : Offer} (f : Fine q) (e : Earns g (q.u-q.mean))
        (h : 0 ≤ credit g (5.5-(q.u-q.mean)) q.h) :
        ∃ β, 0 ≤ β ∧ ENNReal.ofReal
            (survival q.b * (ratio q * credit g (5.5-(q.u-q.mean)) q.h) + β*q.h) ≤
            ∫⁻ y, ENNReal.ofReal (gain q 0.386 0.125 0.021 β y) := by
    let E := exp (-(0.021/2))
    let D := q.u-q.mean
    let d := dual 2.25
    obtain ⟨s,k,t,hk,ht,he,u⟩ := e
    have ep : 0.989 ≤ E := by unfold E; exp_bound
    have mp : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
    have r : survival q.b * ratio q = localMass q := mul_div_cancel₀ _ (surv_pos _).ne'
    have c : credit g (5.5-D) q.h ≤
            0.989*(d s D k (D+0.053) 0.0551 0.386 (2.25*t) - k*q.h) := by
        unfold credit D d
        rw [he]
        linarith only [u]
    have z := c.trans (mul_le_mul_of_nonneg_right ep
        (nonneg_of_mul_nonneg_right (h.trans c) (by norm_num : (0:ℝ) < 0.989)))
    refine ⟨localMass q*E*k, by have : 0 < E := exp_pos _; positivity, ?_⟩
    have x := gain_bound (W := 0.386) (w := 0.386) (L := 0.125) (V := 0.021) (a := 2.25)
        (c := D+0.053) (e := 0.0551) (t := 2.25*t) mp (by norm_num) hk (by norm_num)
        (fun x hx => by unfold D; linarith only [mean_drift x hx]) s (by positivity)
    refine le_trans (ENNReal.ofReal_le_ofReal ?_) x
    rw [← mul_assoc (survival q.b),r]
    unfold d E D at z
    unfold D E
    linarith only [mul_le_mul_of_nonneg_left z mp.le]

def Viable (t : Trial) :=
    let δ := 5.5+μ t.step
    δ ∈ Icc (6.4375:ℝ) 7.5 ∧
    ∃ (n : ℕ) (T : ℕ → ℕ), 0 < n ∧ ∀ M B, 0 ≤ M → 0 ≤ B →
        bill M B 0.386 0.021 δ n (pos ∘ T) ≤ M*μ t.localFee+B*(μ t.fixedFee-0.001025)

theorem viable {t : Trial} {n d a b c : ℕ} (T : ℕ → ℕ) (hn : 0 < n)
        (ok : within T n d 7720 = true) (h : valid T n d a b = true)
        (y : validSlope T n d 7720 c = true)
        (he : pos d = 5.5+μ t.step)
        (hd : 5.5+μ t.step ∈ Icc (6.4375:ℝ) 7.5)
        (ha : a/(10^9:ℝ) + 0.021*(c/(10^9:ℝ)) ≤ μ t.localFee)
        (hb : b/(10^9:ℝ) ≤ μ t.fixedFee-0.001025) : Viable t := by
    refine ⟨hd,n,T,hn,?_⟩
    intro M B hm hp
    have e := bill_bound (u := 7720) (v := 7720) (by decide) (by decide)
        (within_spec ok) (a := 1) (b := 0) (w := 0.386) (V := 0.021) (by norm_num)
        le_rfl (by norm_num) (by norm_num) (by norm_num [pos]) hm hp (by norm_num)
    rw [he] at e
    obtain ⟨g,h'⟩ := valid_spec hn h
    have u := slope_spec hn (by decide) y
    apply e.trans
    exact add_le_add (mul_le_mul_of_nonneg_left (by linarith only [g,u,ha]) hm)
        (mul_le_mul_of_nonneg_left (h'.trans hb) hp)

theorem overhead_bound {δ : ℝ} (h : δ ∈ Icc (6.4375:ℝ) 7.5) :
        overhead δ (δ+5.157) 0.386 240000 + 256/104857600 ≤ 0.001025 := by
    have a := tiny_tail (t := 4) (j := 80000) (a := 32000000000000)
        (by norm_num [pos]) (by decide) (by decide +kernel)
    have b := tiny_tail (t := δ+5.157-5) (j := 131800) (a := 24000000)
        (by norm_num [pos]; linarith [h.1]) (by decide) (by decide +kernel)
    have c := tiny_tail (t := δ-0.386) (j := 120000) (a := 1100000000)
        (by norm_num [pos]; linarith [h.1]) (by decide) (by decide +kernel)
    unfold overhead
    unfold unit at a b c
    linarith only [a,mul_le_mul_of_nonneg_left b (sq_nonneg (δ+5.157)),
        mul_le_mul_of_nonneg_left c (sq_nonneg (δ+1)),
        pow_le_pow_left₀ (by linarith [h.1] : 0 ≤ δ+5.157)
            (by linarith [h.2] : δ+5.157 ≤ 12.657) 2,
        pow_le_pow_left₀ (by linarith [h.1] : 0 ≤ δ+1)
            (by linarith [h.2] : δ+1 ≤ 8.5) 2]


theorem exclude {w : Box} {b : Bounds} {g : Offer} {t : Trial} {q : Slice}
        (f : Fine q) (reg : Region w.curve q b)
        (hz : q.u-q.b ∈ Icc (μ w.L) (μ w.U)) (hh : q.h ∈ Icc (μ w.H) (μ w.K))
        (hs : 5.5-(q.u-q.mean) ∈ Icc (0:ℝ) 0.6875)
        (check : Works w) (hn : 1 ≤ w.curve.n) (hk : μ w.curve.bend ≤ 0.04)
        (e : Earns g (q.u-q.mean)) (v : Viable t) (c : ok w b g t) : False := by
    let s := 5.5-(q.u-q.mean)
    let δ := 5.5+μ t.step
    let z := q.u-q.b
    let X := knot w.curve.n
    let m := Excess.mean q.b-q.b
    let C := fee w.curve b z q.h
    let G := credit g s q.h
    let J := (z^2-X^2+2*(X-z)*m+25*q.h-C)/25+move (q.b+X) (q.b+X)/survival q.b
    have sp := surv_pos q.b
    have mp : 0 < localMass q := Anchor.source_Ioo f.eligible.ordered
    obtain ⟨a,l,r,o⟩ := fine_region f
    have hb : 0 ≤ q.b := by linarith [a.1,l.1,r.1]
    have x : z ≤ X := by
        apply hz.2.trans
        have w : (w.U:ℝ) ≤ 15625*w.curve.n := by exact_mod_cast c.2.1
        unfold μ X knot
        linarith only [w]
    obtain ⟨m₀,g₀⟩ := corners hz hh hs c
    have m₁ : 0 ≤ G := by
        change 0 ≤ net g t q.h s at m₀
        unfold G credit
        unfold net at m₀
        linarith only [m₀,μ_nn t.localFee]
    obtain ⟨β,hβ,win⟩ := earned f e m₁
    obtain ⟨d,n,T,hT,cost⟩ := v
    have k : varianceCap 0.386 0.021 0 0.125 = 0.021 := by norm_num [varianceCap]
    have j : survival q.b*J =
            survival q.b*((z^2-X^2+2*(X-z)*m+25*q.h-C)/25)+move (q.b+X) (q.b+X) := by
        unfold J
        rw [mul_add,mul_div_cancel₀ _ sp.ne']
    have p := score (g := w.curve.n) (G := ratio q*G) (J := J) (β := β)
        (δ := δ) (lo := 0) (hi := 0.125) (n := n) (T := pos ∘ T) f hb o
        le_rfl (by norm_num) (by norm_num) (by unfold δ;linarith [μ_nn t.step])
        (by change 10 ≤ 5.5+μ t.step+5.157;linarith [μ_nn t.step]) (H := 240000)
        (by norm_num) (mass_second (by linarith [a.2,l.2,r.2])) hT
        (by intro i _; unfold Function.comp pos; positivity) hβ
        (by rw [sub_zero,k];exact win) (check z q.h hz hh (price q f).le)
        (by
            have w' := collected reg hn hk hb (h := q.h) x
            unfold X m C move at j
            unfold move at w' ⊢
            linarith only [w',j,congrArg (fun y => (knot w.curve.n-z)*y) (first_moment hb)])
    dsimp only at p
    rw [k,sub_zero,show Level.second.gap = 5.157 by rfl] at p
    have h : 25*q.h + 25*ratio q*(G-μ t.localFee) ≤
            (μ t.step+s)*(2*z+(μ t.step+s)-2*m)+25*μ t.fixedFee+C := by
        apply le_of_mul_le_mul_left _ sp
        have r' : survival q.b*ratio q = localMass q := mul_div_cancel₀ _ sp.ne'
        have f' := cost _ _ mp.le sp.le
        have v := mul_le_mul_of_nonneg_left (overhead_bound d) sp.le
        have ey : q.mean+δ-q.b = z+(μ t.step+s) := by unfold z s δ; ring
        rw [ey] at p
        dsimp only [δ,X,m] at p j ⊢
        linarith only [p,j,f',v,congrArg (fun a => a*μ t.localFee) r']
    have y₀ := mul_le_mul_of_nonneg_right reg.ratio m₀
    have y₁ := mul_le_mul_of_nonneg_left reg.low (add_nonneg (μ_nn t.step) hs.1)
    dsimp only [G,surplus,net,s,m,C,z,credit] at h y₀ g₀
    linarith only [y₀,y₁,g₀,h]

def offer : ℕ → Offer
    | 0 => ⟨10502,10186,11868⟩
    | 1 => ⟨14415,13986,19780⟩
    | 2 => ⟨17677,17280,27692⟩
    | 3 => ⟨20540,20138,35604⟩
    | 4 => ⟨23432,23117,44505⟩
    | 5 => ⟨27708,27466,59340⟩
    | 6 => ⟨32687,32634,79120⟩
    | 7 => ⟨39141,39205,108790⟩
    | 8 => ⟨45656,45962,143405⟩
    | 9 => ⟨52971,53488,187910⟩
    | 10 => ⟨62781,63434,257140⟩
    | _ => ⟨74670,75651,356040⟩

theorem gain0 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 0) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.2375 D with l0|r1
    · refine earn (s := 3.364) (t := 0.0022331) (k := 0.012)
          (A := 534.13856) (B := 7.01501) (C := 12.58097) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 3.244) (t := 0.0031554) (k := 0.012)
        (A := 343.97277) (B := 3.91732) (C := 9.07564) ⟨l,r1⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain1 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 1) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.275 D with l0|r1
    · refine earn (s := 3.294) (t := 0.0029895) (k := 0.02)
          (A := 412.39927) (B := 8.82882) (C := 14.89272) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 3.176) (t := 0.0041948) (k := 0.02)
        (A := 269.95943) (B := 4.42099) (C := 11.53309) ⟨l,r1⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain2 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 2) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.2875 D with l0|r1
    · refine earn (s := 3.248) (t := 0.0036445) (k := 0.028)
          (A := 348.96608) (B := 10.05989) (C := 16.68792) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 3.128) (t := 0.0050928) (k := 0.028)
        (A := 228.22526) (B := 4.82995) (C := 13.30593) ⟨l,r1⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain3 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 3) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.3 D with l0|r1
    · refine earn (s := 3.212) (t := 0.004196) (k := 0.036)
          (A := 306.71039) (B := 11.24202) (C := 18.27245) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    rcases le_total 4.8375 D with l1|r2
    · refine earn (s := 3.098) (t := 0.0058236) (k := 0.036)
          (A := 205.75173) (B := 5.36209) (C := 14.74769) ⟨l1,r1⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 2.952) (t := 0.0086055) (k := 0.036)
        (A := 126.02) (B := 6.82854) (C := 7.19285) ⟨l,r2⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain4 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 4) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.3125 D with l0|r1
    · refine earn (s := 3.182) (t := 0.004766) (k := 0.045)
          (A := 275.73599) (B := 12.41819) (C := 19.72889) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    rcases le_total 4.875 D with l1|r2
    · refine earn (s := 3.072) (t := 0.0064956) (k := 0.045)
          (A := 188.22483) (B := 6.07511) (C := 16.21621) ⟨l1,r1⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 2.93) (t := 0.0095357) (k := 0.045)
        (A := 117.28649) (B := 7.14786) (C := 8.16274) ⟨l,r2⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain5 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 5) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.325 D with l0|r1
    · refine earn (s := 3.142) (t := 0.0056008) (k := 0.06)
          (A := 239.61921) (B := 14.08129) (C := 21.88696) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    rcases le_total 4.9 D with l1|r2
    · refine earn (s := 3.036) (t := 0.0075528) (k := 0.06)
          (A := 166.6006) (B := 6.87812) (C := 18.31892) ⟨l1,r1⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 2.892) (t := 0.0110741) (k := 0.06)
        (A := 103.73438) (B := 7.74477) (C := 9.37265) ⟨l,r2⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain6 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 6) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.3375 D with l0|r1
    · refine earn (s := 3.1) (t := 0.0065515) (k := 0.08)
          (A := 207.17214) (B := 16.09576) (C := 24.45416) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    rcases le_total 4.9375 D with l1|r2
    · refine earn (s := 3) (t := 0.0087022) (k := 0.08)
          (A := 147.67295) (B := 8.03188) (C := 20.74838) ⟨l1,r1⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 2.86) (t := 0.0126837) (k := 0.08)
        (A := 93.66064) (B := 8.29624) (C := 10.97241) ⟨l,r2⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain7 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 7) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.35 D with l0|r1
    · refine earn (s := 3.056) (t := 0.0078029) (k := 0.11)
          (A := 178.25596) (B := 18.55338) (C := 27.52489) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    rcases le_total 4.975 D with l1|r2
    · refine earn (s := 2.96) (t := 0.0101734) (k := 0.11)
          (A := 129.37149) (B := 9.52029) (C := 23.81262) ⟨l1,r1⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 2.824) (t := 0.0147426) (k := 0.11)
        (A := 83.6057) (B := 8.97591) (C := 13.03809) ⟨l,r2⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain8 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 8) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.35 D with l0|r1
    · refine earn (s := 3.016) (t := 0.0090971) (k := 0.145)
          (A := 155.77647) (B := 20.56095) (C := 30.70705) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    rcases le_total 4.975 D with l1|r2
    · refine earn (s := 2.918) (t := 0.0118703) (k := 0.145)
          (A := 112.80626) (B := 10.46822) (C := 26.6454) ⟨l1,r1⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 2.78) (t := 0.0172351) (k := 0.145)
        (A := 72.91264) (B := 9.902) (C := 14.49791) ⟨l,r2⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain9 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 9) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.3625 D with l0|r1
    · refine earn (s := 2.978) (t := 0.0104917) (k := 0.19)
          (A := 137.27808) (B := 23.46809) (C := 34.12631) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    rcases le_total 5.0125 D with l1|r2
    · refine earn (s := 2.886) (t := 0.0134563) (k := 0.19)
          (A := 101.75753) (B := 12.30138) (C := 30.07951) ⟨l1,r1⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 2.75) (t := 0.019376) (k := 0.19)
        (A := 66.49904) (B := 10.60068) (C := 17.13277) ⟨l,r2⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain10 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 10) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.375 D with l0|r1
    · refine earn (s := 2.934) (t := 0.0123604) (k := 0.26)
          (A := 118.82331) (B := 27.30192) (C := 38.64115) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    rcases le_total 5.0375 D with l1|r2
    · refine earn (s := 2.846) (t := 0.0156388) (k := 0.26)
          (A := 89.59885) (B := 14.3749) (C := 34.80259) ⟨l1,r1⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 2.71) (t := 0.0225039) (k := 0.26)
        (A := 58.90792) (B := 11.6276) (C := 20.21808) ⟨l,r2⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem gain11 {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) : Earns (offer 11) D := by
    obtain ⟨l,r0⟩ := hd
    rcases le_total 5.375 D with l0|r1
    · refine earn (s := 2.886) (t := 0.014671) (k := 0.36)
          (A := 101.75753) (B := 31.13375) (C := 44.35888) ⟨l0,r0⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    rcases le_total 5.05 D with l1|r2
    · refine earn (s := 2.8) (t := 0.0185732) (k := 0.36)
          (A := 77.5715) (B := 16.60473) (C := 39.64628) ⟨l1,r1⟩
          (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
          (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
      all_goals first | exp_bound | norm_num [offer,μ,estimate]
    refine earn (s := 2.664) (t := 0.0265191) (k := 0.36)
        (A := 51.35577) (B := 12.96054) (C := 23.56148) ⟨l,r2⟩
        (by norm_num) (by norm_num) (by norm_num [mem_Icc]) (by norm_num)
        (by norm_num) (by norm_num [offer,μ]) ?_ ?_ ?_ ?_ ?_
    all_goals first | exp_bound | norm_num [offer,μ,estimate]

theorem offer_ok {D : ℝ} (hd : D ∈ Icc (4.8125:ℝ) 5.5) (i : ℕ) : Earns (offer i) D := by
    rcases i with _|i
    · exact gain0 hd
    rcases i with _|i
    · exact gain1 hd
    rcases i with _|i
    · exact gain2 hd
    rcases i with _|i
    · exact gain3 hd
    rcases i with _|i
    · exact gain4 hd
    rcases i with _|i
    · exact gain5 hd
    rcases i with _|i
    · exact gain6 hd
    rcases i with _|i
    · exact gain7 hd
    rcases i with _|i
    · exact gain8 hd
    rcases i with _|i
    · exact gain9 hd
    rcases i with _|i
    · exact gain10 hd
    exact gain11 hd

def trial : ℕ → Trial
    | 0 => ⟨937500,8475,58857⟩
    | 1 => ⟨1062500,5643,60372⟩
    | 2 => ⟨1187500,4003,58057⟩
    | 3 => ⟨1250000,2984,62698⟩
    | 4 => ⟨1375000,2262,56304⟩
    | 5 => ⟨1500000,1688,50847⟩
    | 6 => ⟨1750000,922,41148⟩
    | 7 => ⟨1875000,652,37891⟩
    | _ => ⟨2000000,411,37859⟩

def levels0 := thresholds [
    57460, 61020, 62740, 63920, 64820, 65580, 66240, 66820,
    67340, 67820, 68300, 68740, 69160, 69560, 69960, 70360,
    70760, 71160, 71560, 71980, 72400, 72840, 73300, 73780,
    74320, 74900, 75560, 76300, 77220, 78400, 80140, 83740]

theorem test0 : Viable (trial 0) := by
    refine viable (n := 32) (d := 128750) (a := 6729895) (b := 57831655)
        (c := 83089137) levels0 (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) ?_ ?_ ?_ ?_
    all_goals norm_num [trial,μ,pos,mem_Icc]

def levels1 := thresholds [
    60120, 63620, 65300, 66460, 67360, 68100, 68720, 69300,
    69820, 70300, 70740, 71180, 71600, 72000, 72400, 72780,
    73180, 73560, 73960, 74360, 74780, 75220, 75660, 76140,
    76660, 77240, 77880, 78620, 79520, 80680, 82380, 85900]

theorem test1 : Viable (trial 1) := by
    refine viable (n := 32) (d := 131250) (a := 4408512) (b := 59346280)
        (c := 58745160) levels1 (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) ?_ ?_ ?_ ?_
    all_goals norm_num [trial,μ,pos,mem_Icc]

def levels2 := thresholds [
    62360, 65800, 67460, 68600, 69460, 70200, 70820, 71380,
    71880, 72360, 72800, 73220, 73640, 74040, 74420, 74800,
    75180, 75560, 75960, 76360, 76760, 77180, 77620, 78100,
    78620, 79180, 79800, 80540, 81400, 82540, 84220, 87680]

theorem test2 : Viable (trial 2) := by
    refine viable (n := 32) (d := 133750) (a := 3083678) (b := 57031361)
        (c := 43762815) levels2 (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) ?_ ?_ ?_ ?_
    all_goals norm_num [trial,μ,pos,mem_Icc]

def levels3 := thresholds [
    64100, 67500, 69140, 70260, 71140, 71860, 72480, 73020,
    73540, 74000, 74440, 74860, 75260, 75660, 76040, 76420,
    76800, 77180, 77560, 77960, 78360, 78780, 79220, 79700,
    80200, 80760, 81380, 82100, 82960, 84100, 85740, 89180]

theorem test3 : Viable (trial 3) := by
    refine viable (n := 32) (d := 135000) (a := 2271978) (b := 61672159)
        (c := 33877533) levels3 (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) ?_ ?_ ?_ ?_
    all_goals norm_num [trial,μ,pos,mem_Icc]

def levels4 := thresholds [
    65920, 69260, 70880, 71980, 72820, 73540, 74140, 74680,
    75180, 75640, 76080, 76480, 76880, 77260, 77640, 78020,
    78380, 78760, 79140, 79520, 79920, 80340, 80760, 81220,
    81720, 82260, 82880, 83580, 84440, 85560, 87180, 90560]

theorem test4 : Viable (trial 4) := by
    refine viable (n := 32) (d := 137500) (a := 1702072) (b := 55278151)
        (c := 26659104) levels4 (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) ?_ ?_ ?_ ?_
    all_goals norm_num [trial,μ,pos,mem_Icc]

def levels5 := thresholds [
    67760, 71060, 72640, 73720, 74560, 75260, 75840, 76380,
    76880, 77320, 77740, 78160, 78540, 78920, 79300, 79660,
    80020, 80380, 80760, 81140, 81520, 81940, 82360, 82820,
    83300, 83840, 84440, 85140, 85980, 87060, 88660, 91980]

theorem test5 : Viable (trial 5) := by
    refine viable (n := 32) (d := 140000) (a := 1253622) (b := 49821402)
        (c := 20641793) levels5 (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) ?_ ?_ ?_ ?_
    all_goals norm_num [trial,μ,pos,mem_Icc]

def levels6 := thresholds [
    71440, 74620, 76160, 77200, 78000, 78680, 79260, 79780,
    80240, 80680, 81100, 81480, 81860, 82220, 82580, 82940,
    83280, 83640, 84000, 84360, 84740, 85140, 85540, 85980,
    86460, 86980, 87560, 88220, 89040, 90080, 91620, 94820]

theorem test6 : Viable (trial 6) := by
    refine viable (n := 32) (d := 145000) (a := 667059) (b := 40122807)
        (c := 12118730) levels6 (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) ?_ ?_ ?_ ?_
    all_goals norm_num [trial,μ,pos,mem_Icc]

def levels7 := thresholds [
    73440, 76560, 78060, 79100, 79880, 80540, 81120, 81620,
    82080, 82520, 82920, 83300, 83680, 84040, 84380, 84740,
    85080, 85420, 85780, 86140, 86500, 86900, 87300, 87720,
    88200, 88700, 89280, 89940, 90720, 91760, 93280, 96420]

theorem test7 : Viable (trial 7) := by
    refine viable (n := 32) (d := 147500) (a := 464849) (b := 36865715)
        (c := 8904269) levels7 (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) ?_ ?_ ?_ ?_
    all_goals norm_num [trial,μ,pos,mem_Icc]

def levels8 := thresholds [
    75920, 78980, 80460, 81480, 82260, 82920, 83480, 83960,
    84420, 84840, 85240, 85620, 85980, 86340, 86680, 87020,
    87360, 87720, 88060, 88420, 88780, 89160, 89560, 89980,
    90440, 90940, 91500, 92140, 92920, 93940, 95440, 98520]

theorem test8 : Viable (trial 8) := by
    refine viable (n := 32) (d := 150000) (a := 286972) (b := 36833986)
        (c := 5874194) levels8 (by decide) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) ?_ ?_ ?_ ?_
    all_goals norm_num [trial,μ,pos,mem_Icc]

theorem trial_ok (i : ℕ) : Viable (trial i) := by
    rcases i with _|i
    · exact test0
    rcases i with _|i
    · exact test1
    rcases i with _|i
    · exact test2
    rcases i with _|i
    · exact test3
    rcases i with _|i
    · exact test4
    rcases i with _|i
    · exact test5
    rcases i with _|i
    · exact test6
    rcases i with _|i
    · exact test7
    exact test8


instance (p : Profile) (b : Bounds) (g : Offer) (t : Trial) (z h s : ℕ) :
        Decidable (corner p b g t z h s) := by unfold corner; infer_instance

instance (w : Box) (b : Bounds) (g : Offer) (t : Trial) : Decidable (ok w b g t) := by
    unfold ok
    infer_instance

structure Band where
    stop : ℕ
    start : ℕ
    gainId : ℕ
    trialId : ℕ
    bounds : Bounds

def verify (w : Box) (i : ℕ) (r : Band) :=
    regionTest w.curve i r.stop w.gap r.start r.bounds ∧
    ok w r.bounds (offer r.gainId) (trial r.trialId)

instance (w : Box) (i : ℕ) (r : Band) : Decidable (verify w i r) := by
    unfold verify
    infer_instance

def cover (w : Box) : ℕ → List Band → Bool
    | i, [] => decide (85000 ≤ i)
    | i, r::rs => decide (verify w i r) && cover w r.stop rs

structure Valid (w : Box) : Prop where
    profile : Works w
    size : 1 ≤ w.curve.n
    bend : μ w.curve.bend ≤ 0.04
    span : cut w.gap ≤ 4.9375 ∨ cut w.gap ≤ 7.3125-μ w.U ∨
        9.875*(cut w.gap-2.375) ≤ 4.9375^2+25*(μ w.H-0.18)
    cells : ∃ rows, cover w (20000+w.gap) rows = true

structure Candidate (q : Slice) : Prop where
    fine : Fine q
    upper : q.u-q.c ≤ 5.5

theorem denied {w : Box} {q : Slice} (f : Candidate q) (v : Valid w)
        (hz : q.u-q.b ∈ Icc (μ w.L) (μ w.U)) (hh : q.h ∈ Icc (μ w.H) (μ w.K)) : False := by
    obtain ⟨a,l,r,o⟩ := fine_region f.fine
    have t := length q f.fine
    have d := f.fine.displacement
    have g : cut w.gap ≤ q.b-q.a := by
        rcases v.span with x|x|x
        · linarith only [x,l.1,t.1]
        · linarith only [x,l.1,hz.2,d]
        have e := f.fine.eligible.price_upper
        have j : q.base < 0.18 := f.fine.risk
        unfold Slice.price at e
        have k := pow_le_pow_left₀ (show 0 ≤ 4.9375-(q.b-q.c) by linarith [t.2])
            (by linarith : 4.9375-(q.b-q.c) ≤ q.u-q.b) 2
        linarith only [x,e,j,k,hh.1,l.1]
    have h : q.b < cut 85000 := by norm_num [cut]; linarith [t.2,a.2,l.2]
    have tab {i : ℕ} (rs : List Band) (c : cover w i rs = true) (left : cut i ≤ q.b) : False := by
        induction rs generalizing i with
        | nil =>
            have y : 85000 ≤ i := of_decide_eq_true c
            exact (not_lt_of_ge left) (h.trans_le (by unfold cut; gcongr))
        | cons r rs ih =>
            obtain ⟨a,b⟩ := Bool.and_eq_true _ _ |>.mp c
            obtain ⟨y,z⟩ := of_decide_eq_true a
            rcases le_total q.b (cut r.stop) with k|k
            · have d' : q.u-q.mean ∈ Icc (4.8125:ℝ) 5.5 := by
                  constructor <;> linarith only [d,f.upper,o.1,o.2]
              exact exclude f.fine (region f.fine g ⟨left,k⟩ y) hz hh
                  ⟨by linarith only [d'.2],by linarith only [d'.1]⟩
                  v.profile v.size v.bend (offer_ok d' _) (trial_ok _) z
            exact ih b k
    obtain ⟨rows,c⟩ := v.cells
    apply tab rows c
    unfold cut at g ⊢
    push_cast
    linarith [a.1]

def box0 : Box := ⟨1965000,2938000,0,120000,19750,⟨296,0,4007,0⟩⟩

def bands0 : List Band := [
    ⟨51432,20000,11,0,⟨1582362,1873573,6390894,77281,110702,12023,5734837⟩⟩,
    ⟨85000,31682,11,0,⟨1072365,1582437,4654007,47104,58557,5601,10177125⟩⟩]

theorem valid0 : Valid box0 := by
    refine ⟨?_, by decide, by norm_num [box0,μ], ?_, ⟨bands0, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 4.625) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 0.78125) ?_ ?_
        · apply young (c := 0.399352) (y := 0.08)
          all_goals norm_num [box0,μ,knot,bending,max_def]
        refine join (v := 1.1875) ?_ ?_
        · apply end_segment (c := 0.335327)
          all_goals norm_num [box0,μ,knot,bending,max_def]
        apply end_segment (c := 0.288598)
        all_goals norm_num [box0,μ,knot,bending,max_def]
      · norm_num [box0,μ,knot]
    · norm_num [box0,cut,μ]

def box1 : Box := ⟨1899000,2887000,120000,145000,19750,⟨288,0,4828,0⟩⟩

def bands1 : List Band := [
    ⟨43763,20000,9,0,⟨1763365,1873573,6390894,83691,120658,13179,5734837⟩⟩,
    ⟨64551,24013,9,0,⟨1339105,1763744,5707624,71028,97336,10162,7007669⟩⟩,
    ⟨85000,44801,9,2,⟨1072365,1339112,3389846,29771,32273,2725,19093248⟩⟩]

theorem valid1 : Valid box1 := by
    refine ⟨?_, by decide, by norm_num [box1,μ], ?_, ⟨bands1, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 4.5) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 1.03125) ?_ ?_
        · apply young (c := 0.333455) (y := 0.08)
          all_goals norm_num [box1,μ,knot,bending,max_def]
        apply end_segment (c := 0.26611)
        all_goals norm_num [box1,μ,knot,bending,max_def]
      · norm_num [box1,μ,knot]
    · norm_num [box1,cut,μ]

def box2 : Box := ⟨1860000,2830000,145000,160000,19750,⟨280,0,4837,0⟩⟩

def bands2 : List Band := [
    ⟨43506,20000,9,0,⟨1770041,1873573,6390894,90581,131437,14439,5734837⟩⟩,
    ⟨60203,23756,9,0,⟨1411911,1770441,5748324,78029,107943,11365,6919444⟩⟩,
    ⟨85000,40453,9,1,⟨1072365,1411925,3749675,39676,45253,4003,15509048⟩⟩]

theorem valid2 : Valid box2 := by
    refine ⟨?_, by decide, by norm_num [box2,μ], ?_, ⟨bands2, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 4.375) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 0.875) ?_ ?_
        · apply young (c := 0.330904) (y := 0.08)
          all_goals norm_num [box2,μ,knot,bending,max_def]
        refine join (v := 1.21875) ?_ ?_
        · apply end_segment (c := 0.284549)
          all_goals norm_num [box2,μ,knot,bending,max_def]
        apply end_segment (c := 0.252642)
        all_goals norm_num [box2,μ,knot,bending,max_def]
      · norm_num [box2,μ,knot]
    · norm_num [box2,cut,μ]

def box3 : Box := ⟨1821000,2796000,160000,175000,19750,⟨272,0,5242,0⟩⟩

def bands3 : List Band := [
    ⟨42639,20000,8,0,⟨1792880,1873573,6390894,97981,143100,15811,5734837⟩⟩,
    ⟨54148,22889,8,0,⟨1525845,1793362,5888571,87663,123372,13190,6629050⟩⟩,
    ⟨85000,34398,8,1,⟨1072365,1525888,4344648,55899,68533,6473,11599626⟩⟩]

theorem valid3 : Valid box3 := by
    refine ⟨?_, by decide, by norm_num [box3,μ], ?_, ⟨bands3, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 4.25) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 0.90625) ?_ ?_
        · apply young (c := 0.305236) (y := 0.08)
          all_goals norm_num [box3,μ,knot,bending,max_def]
        refine join (v := 1.25) ?_ ?_
        · apply end_segment (c := 0.262864)
          all_goals norm_num [box3,μ,knot,bending,max_def]
        apply end_segment (c := 0.239174)
        all_goals norm_num [box3,μ,knot,bending,max_def]
      · norm_num [box3,μ,knot]
    · norm_num [box3,cut,μ]

def box4 : Box := ⟨1781000,2762000,175000,190000,19750,⟨264,0,5724,0⟩⟩

def bands4 : List Band := [
    ⟨42780,20000,8,0,⟨1789132,1873573,6390894,105924,155714,17304,5734837⟩⟩,
    ⟨53793,23030,8,0,⟨1533029,1789600,5865448,94586,133722,14354,6675533⟩⟩,
    ⟨85000,34043,7,1,⟨1072365,1533076,4383452,62297,77125,7349,11403226⟩⟩]

theorem valid4 : Valid box4 := by
    refine ⟨?_, by decide, by norm_num [box4,μ], ?_, ⟨bands4, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 4.125) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 0.96875) ?_ ?_
        · apply young (c := 0.279568) (y := 0.08)
          all_goals norm_num [box4,μ,knot,bending,max_def]
        refine join (v := 1.28125) ?_ ?_
        · apply end_segment (c := 0.242008)
          all_goals norm_num [box4,μ,knot,bending,max_def]
        apply end_segment (c := 0.225664)
        all_goals norm_num [box4,μ,knot,bending,max_def]
      · norm_num [box4,μ,knot]
    · norm_num [box4,cut,μ]

def box5 : Box := ⟨1742000,2728000,190000,205000,19750,⟨264,0,7690,0⟩⟩

def bands5 : List Band := [
    ⟨41550,20000,7,0,⟨1822277,1873573,6390894,105924,155714,17304,5734837⟩⟩,
    ⟨47284,21800,7,0,⟨1676055,1822889,6071396,99044,142242,15483,6279356⟩⟩,
    ⟨73769,27534,7,0,⟨1205324,1676233,5187421,79822,106708,10896,8324926⟩⟩,
    ⟨85000,52000,7,4,⟨1072365,1205327,2771096,28692,28806,2267,40318066⟩⟩]

theorem valid5 : Valid box5 := by
    refine ⟨?_, by decide, by norm_num [box5,μ], ?_, ⟨bands5, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 4.125) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        apply young (c := 0.212197) (y := 0.08)
        all_goals norm_num [box5,μ,knot,bending,max_def]
      · norm_num [box5,μ,knot]
    · norm_num [box5,cut,μ]

def box6 : Box := ⟨1702000,2694000,205000,220000,19750,⟨256,0,8064,0⟩⟩

def bands6 : List Band := [
    ⟨43269,20000,7,0,⟨1776235,1873573,6390894,114445,169347,18929,5734837⟩⟩,
    ⟨55006,23519,7,0,⟨1508724,1776656,5786207,100747,142452,15293,6838966⟩⟩,
    ⟨85000,35256,6,1,⟨1072365,1508761,4252786,65405,80318,7597,12088073⟩⟩]

theorem valid6 : Valid box6 := by
    refine ⟨?_, by decide, by norm_num [box6,μ], ?_, ⟨bands6, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 4) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        apply young (c := 0.198687) (y := 0.08)
        all_goals norm_num [box6,μ,knot,bending,max_def]
      · norm_num [box6,μ,knot]
    · norm_num [box6,cut,μ]

def box7 : Box := ⟨1650000,2660000,220000,240000,19780,⟨240,0,8248,0⟩⟩

def bands7 : List Band := [
    ⟨44750,20000,6,0,⟨1738120,1872708,6385384,133233,199691,22575,5758752⟩⟩,
    ⟨61832,24970,6,0,⟨1383818,1738426,5554906,112532,158149,16886,7377620⟩⟩,
    ⟨85000,42052,6,2,⟨1072365,1383829,3608931,62193,71602,6387,16832034⟩⟩]

theorem valid7 : Valid box7 := by
    refine ⟨?_, by decide, by norm_num [box7,μ], ?_, ⟨bands7, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 3.75) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 1.25) ?_ ?_
        · apply young (c := 0.194008) (y := 0.08)
          all_goals norm_num [box7,μ,knot,bending,max_def]
        apply end_segment (c := 0.18073)
        all_goals norm_num [box7,μ,knot,bending,max_def]
      · norm_num [box7,μ,knot]
    · norm_num [box7,cut,μ]

def box8 : Box := ⟨1597000,2614000,240000,260000,19982,⟨232,0,10014,0⟩⟩

def bands8 : List Band := [
    ⟨48100,20000,6,0,⟨1656874,1866905,6348450,142764,214825,24371,5922360⟩⟩,
    ⟨80946,28118,6,0,⟨1117096,1657024,5076137,109255,148183,15328,8872506⟩⟩,
    ⟨85000,52000,5,8,⟨1072365,1117097,2393880,35708,34141,2568,178927329⟩⟩]

theorem valid8 : Valid box8 := by
    refine ⟨?_, by decide, by norm_num [box8,μ], ?_, ⟨bands8, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 3.625) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        apply young (c := 0.159784) (y := 0.08)
        all_goals norm_num [box8,μ,knot,bending,max_def]
      · norm_num [box8,μ,knot]
    · norm_num [box8,cut,μ]

def box9 : Box := ⟨1545000,2569000,260000,280000,20185,⟨232,0,13140,0⟩⟩

def bands9 : List Band := [
    ⟨49105,20000,6,0,⟨1633768,1861103,6311625,141821,212831,24087,6091413⟩⟩,
    ⟨85000,28920,5,1,⟨1072365,1633889,4943499,105661,141558,14482,9520106⟩⟩]

theorem valid9 : Valid box9 := by
    refine ⟨?_, by decide, by norm_num [box9,μ], ?_, ⟨bands9, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 3.625) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        apply young (c := 0.125559) (y := 0.08)
        all_goals norm_num [box9,μ,knot,bending,max_def]
      · norm_num [box9,μ,knot]
    · norm_num [box9,cut,μ]

def box10 : Box := ⟨1492000,2523000,280000,300000,20387,⟨216,5000,12000,0⟩⟩

def bands10 : List Band := [
    ⟨50648,20000,5,0,⟨1599363,1855361,6275269,163858,248533,28394,6264388⟩⟩,
    ⟨85000,30261,5,1,⟨1072365,1599451,4748893,119536,159093,16180,10495373⟩⟩]

theorem valid10 : Valid box10 := by
    refine ⟨?_, by decide, by norm_num [box10,μ], ?_, ⟨bands10, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 3.375) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 0.34375) ?_ ?_
        · apply young (c := 0.091336) (y := 0.0654546)
          all_goals norm_num [box10,μ,knot,bending,max_def]
        refine join (v := 0.75) ?_ ?_
        · apply young (c := 0.112516) (y := 0.0733334)
          all_goals norm_num [box10,μ,knot,bending,max_def]
        apply young (c := 0.126774) (y := 0.0763637)
        all_goals norm_num [box10,μ,knot,bending,max_def]
      · norm_num [box10,μ,knot]
    · norm_num [box10,cut,μ]

def box11 : Box := ⟨1440000,2478000,300000,320000,20590,⟨208,13000,12000,0⟩⟩

def bands11 : List Band := [
    ⟨51615,20000,5,0,⟨1578439,1849622,6239019,175514,267276,30642,6443148⟩⟩,
    ⟨85000,31025,4,1,⟨1072365,1578512,4632232,126625,167579,16957,11254275⟩⟩]

theorem valid11 : Valid box11 := by
    refine ⟨?_, by decide, by norm_num [box11,μ], ?_, ⟨bands11, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 3.25) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 0.46875) ?_ ?_
        · apply young (c := 0.057112) (y := 0.0522667)
          all_goals norm_num [box11,μ,knot,bending,max_def]
        refine join (v := 0.8125) ?_ ?_
        · apply young (c := 0.085656) (y := 0.064)
          all_goals norm_num [box11,μ,knot,bending,max_def]
        refine join (v := 1.25) ?_ ?_
        · apply young (c := 0.101184) (y := 0.0696)
          all_goals norm_num [box11,μ,knot,bending,max_def]
        apply young (c := 0.108817) (y := 0.0705455)
        all_goals norm_num [box11,μ,knot,bending,max_def]
      · norm_num [box11,μ,knot]
    · norm_num [box11,cut,μ]

def box12 : Box := ⟨1387000,2432000,320000,340000,20792,⟨208,17000,16000,0⟩⟩

def bands12 : List Band := [
    ⟨47403,20000,5,1,⟨1673234,1843941,6203231,174480,264982,30307,6626086⟩⟩,
    ⟨75127,26611,4,1,⟨1187663,1673408,5170987,143577,200125,21212,9302133⟩⟩,
    ⟨85000,52000,3,5,⟨1072365,1187665,2693597,61868,63420,5086,53071036⟩⟩]

theorem valid12 : Valid box12 := by
    refine ⟨?_, by decide, by norm_num [box12,μ], ?_, ⟨bands12, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 2.5) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 0.40625) ?_ ?_
        · apply young (c := 0.022887) (y := 0.0381539)
          all_goals norm_num [box12,μ,knot,bending,max_def]
        refine join (v := 0.6875) ?_ ?_
        · apply young (c := 0.047852) (y := 0.0552728)
          all_goals norm_num [box12,μ,knot,bending,max_def]
        refine join (v := 1) ?_ ?_
        · apply young (c := 0.062836) (y := 0.063)
          all_goals norm_num [box12,μ,knot,bending,max_def]
        apply young (c := 0.07526) (y := 0.0676364)
        all_goals norm_num [box12,μ,knot,bending,max_def]
      · norm_num [box12,μ,knot]
    · norm_num [box12,cut,μ]

def box13 : Box := ⟨1335000,2387000,340000,360000,20995,⟨208,54000,10000,0⟩⟩

def bands13 : List Band := [
    ⟨43009,20000,4,1,⟨1783073,1838262,6167545,173447,262698,29974,6815171⟩⟩,
    ⟨49694,22014,4,1,⟨1620484,1783518,5828157,163493,241105,26869,7572943⟩⟩,
    ⟨75065,28699,3,1,⟨1188459,1620592,4867951,134110,181684,18774,10663344⟩⟩,
    ⟨85000,52000,3,5,⟨1072365,1188461,2697069,61987,63580,5102,52405951⟩⟩]

theorem valid13 : Valid box13 := by
    refine ⟨?_, by decide, by norm_num [box13,μ], ?_, ⟨bands13, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 3.25) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 0.65625) ?_ ?_
        · apply young (c := 0) (y := 0)
          all_goals norm_num [box13,μ,knot,bending,max_def]
        refine join (v := 1.125) ?_ ?_
        · apply young (c := 0.025654) (y := 0.032)
          all_goals norm_num [box13,μ,knot,bending,max_def]
        apply young (c := 0.042245) (y := 0.0407273)
        all_goals norm_num [box13,μ,knot,bending,max_def]
      · norm_num [box13,μ,knot]
    · norm_num [box13,cut,μ]

def box14 : Box := ⟨1282000,1780000,360000,380000,22130,⟨216,92000,6000,0⟩⟩

def bands14 : List Band := [
    ⟨62135,20000,3,2,⟨1378703,1807060,5973079,155391,230299,25778,7977243⟩⟩,
    ⟨85000,40005,3,4,⟨1072365,1378713,3583561,83377,97245,8778,23039416⟩⟩]

theorem valid14 : Valid box14 := by
    refine ⟨?_, by decide, by norm_num [box14,μ], ?_, ⟨bands14, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 2.5) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 1.125) ?_ ?_
        · apply young (c := 0) (y := 0)
          all_goals norm_num [box14,μ,knot,bending,max_def]
        refine join (v := 1.34375) ?_ ?_
        · apply young (c := 0.005893) (y := 0.0115349)
          all_goals norm_num [box14,μ,knot,bending,max_def]
        apply young (c := 0.008604) (y := 0.013091)
        all_goals norm_num [box14,μ,knot,bending,max_def]
      · norm_num [box14,μ,knot]
    · norm_num [box14,cut,μ]

def box15 : Box := ⟨1780000,2341000,360000,380000,21197,⟨248,75000,6000,0⟩⟩

def bands15 : List Band := [
    ⟨49892,20000,4,1,⟨1616060,1832641,6132312,117480,171698,18982,7008706⟩⟩,
    ⟨85000,28695,3,1,⟨1072365,1616164,4842909,86365,113236,11363,10997271⟩⟩]

theorem valid15 : Valid box15 := by
    refine ⟨?_, by decide, by norm_num [box15,μ], ?_, ⟨bands15, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 3.875) rfl (by norm_num [mem_Icc]) ?_ ?_
      · left
        refine ⟨rfl,of_segments (μ_nn _) ?_⟩
        refine join (v := 0.9375) ?_ ?_
        · apply young (c := 0) (y := 0)
          all_goals norm_num [box15,μ,knot,bending,max_def]
        refine join (v := 1.25) ?_ ?_
        · apply young (c := 0.019033) (y := 0.02)
          all_goals norm_num [box15,μ,knot,bending,max_def]
        apply young (c := 0.028641) (y := 0.0254546)
        all_goals norm_num [box15,μ,knot,bending,max_def]
      · norm_num [box15,μ,knot]
    · norm_num [box15,cut,μ]

def box16 : Box := ⟨1230000,1650000,380000,400000,22650,⟨200,114000,0,0⟩⟩

def bands16 : List Band := [
    ⟨68976,20000,3,2,⟨1271684,1793068,5886762,178397,266076,29950,8575065⟩⟩,
    ⟨85000,46326,2,5,⟨1072365,1271688,3071066,83260,91263,7784,35480866⟩⟩]

theorem valid16 : Valid box16 := by
    refine ⟨?_, by decide, by norm_num [box16,μ], ?_, ⟨bands16, by decide +kernel⟩⟩
    · refine by_shape (R := 1.425) (Y := 3.125) rfl (by norm_num [mem_Icc]) ?_ ?_
      · right; norm_num [box16,μ]
      · norm_num [box16,μ,knot]
    · norm_num [box16,cut,μ]

def box17 : Box := ⟨1650000,2296000,380000,400000,21400,⟨232,110000,0,0⟩⟩

def bands17 : List Band := [
    ⟨44656,20000,4,2,⟨1740498,1827022,6097180,136296,201284,22460,7208776⟩⟩,
    ⟨55170,23256,3,1,⟨1505490,1740810,5569210,122458,173399,18639,8560657⟩⟩,
    ⟨85000,33770,2,2,⟨1072365,1505526,4235532,86238,107532,10313,14723742⟩⟩]

theorem valid17 : Valid box17 := by
    refine ⟨?_, by decide, by norm_num [box17,μ], ?_, ⟨bands17, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 3.625) rfl (by norm_num [mem_Icc]) ?_ ?_
      · right; norm_num [box17,μ]
      · norm_num [box17,μ,knot]
    · norm_num [box17,cut,μ]

def box18 : Box := ⟨1177000,1650000,400000,420000,22650,⟨200,132000,0,0⟩⟩

def bands18 : List Band := [
    ⟨63342,20000,2,2,⟨1358661,1793068,5886762,178397,266076,29950,8575065⟩⟩,
    ⟨85000,40692,2,5,⟨1072365,1358669,3484917,98259,114344,10300,26207195⟩⟩]

theorem valid18 : Valid box18 := by
    refine ⟨?_, by decide, by norm_num [box18,μ], ?_, ⟨bands18, by decide +kernel⟩⟩
    · refine by_shape (R := 1.65) (Y := 3.125) rfl (by norm_num [mem_Icc]) ?_ ?_
      · right; norm_num [box18,μ]
      · norm_num [box18,μ,knot]
    · norm_num [box18,cut,μ]

def box19 : Box := ⟨1650000,2250000,400000,420000,21602,⟨224,110000,0,0⟩⟩

def bands19 : List Band := [
    ⟨49872,20000,4,2,⟨1616506,1821460,6062492,146264,216852,24281,7413587⟩⟩,
    ⟨83146,28270,2,1,⟨1092401,1616610,4845430,112334,150010,15302,11448930⟩⟩,
    ⟨85000,52000,1,8,⟨1072365,1092403,2292790,37545,35342,2620,288486497⟩⟩]

theorem valid19 : Valid box19 := by
    refine ⟨?_, by decide, by norm_num [box19,μ], ?_, ⟨bands19, by decide +kernel⟩⟩
    · refine by_shape (R := 1.375) (Y := 3.5) rfl (by norm_num [mem_Icc]) ?_ ?_
      · right; norm_num [box19,μ]
      · norm_num [box19,μ,knot]
    · norm_num [box19,cut,μ]

def box20 : Box := ⟨1125000,1650000,420000,440000,22650,⟨200,150000,0,0⟩⟩

def bands20 : List Band := [
    ⟨57023,20000,2,2,⟨1469787,1793068,5886762,178397,266076,29950,8575065⟩⟩,
    ⟨85000,34373,1,4,⟨1072365,1469812,4047089,118150,147572,14175,18666190⟩⟩]

theorem valid20 : Valid box20 := by
    refine ⟨?_, by decide, by norm_num [box20,μ], ?_, ⟨bands20, by decide +kernel⟩⟩
    · refine by_shape (R := 1.875) (Y := 3.125) rfl (by norm_num [mem_Icc]) ?_ ?_
      · right; norm_num [box20,μ]
      · norm_num [box20,μ,knot]
    · norm_num [box20,cut,μ]

def box21 : Box := ⟨1650000,2205000,420000,440000,21805,⟨216,116000,0,0⟩⟩

def bands21 : List Band := [
    ⟨50031,20000,3,2,⟨1612968,1815900,6027901,156938,233592,26246,7625348⟩⟩,
    ⟨85000,28226,3,2,⟨1072365,1613068,4825433,121848,163390,16729,11783479⟩⟩]

theorem valid21 : Valid box21 := by
    refine ⟨?_, by decide, by norm_num [box21,μ], ?_, ⟨bands21, by decide +kernel⟩⟩
    · refine by_shape (R := 1.45) (Y := 3.375) rfl (by norm_num [mem_Icc]) ?_ ?_
      · right; norm_num [box21,μ]
      · norm_num [box21,μ,knot]
    · norm_num [box21,cut,μ]

def box22 : Box := ⟨1072000,1650000,440000,460000,22650,⟨242,0,0,1⟩⟩

def bands22 : List Band := [
    ⟨46170,20000,2,5,⟨1702864,1793068,5886762,118510,170800,18651,8575065⟩⟩,
    ⟨58592,23520,1,4,⟨1440713,1703090,5344774,104981,144705,15186,10402359⟩⟩,
    ⟨85000,35942,1,5,⟨1072365,1440731,3896434,67996,80996,7453,20306637⟩⟩]

theorem valid22 : Valid box22 := by
    refine ⟨?_, by decide, by norm_num [box22,μ], ?_, ⟨bands22, by decide +kernel⟩⟩
    · apply via_cone (w := box22) rfl rfl rfl
      norm_num [box22,μ,knot]
    · norm_num [box22,cut,μ]

def box23 : Box := ⟨1650000,2160000,440000,460000,22007,⟨216,128000,0,0⟩⟩

def bands23 : List Band := [
    ⟨51974,20000,3,2,⟨1570793,1810397,5993747,155975,231540,25954,7842162⟩⟩,
    ⟨85000,29967,2,2,⟨1072365,1570860,4589918,114706,150247,15063,13319232⟩⟩]

theorem valid23 : Valid box23 := by
    refine ⟨?_, by decide, by norm_num [box23,μ], ?_, ⟨bands23, by decide +kernel⟩⟩
    · refine by_shape (R := 1.6) (Y := 3.375) rfl (by norm_num [mem_Icc]) ?_ ?_
      · right; norm_num [box23,μ]
      · norm_num [box23,μ,knot]
    · norm_num [box23,cut,μ]

def box24 : Box := ⟨1020000,1650000,460000,480000,22650,⟨246,0,0,1⟩⟩

def bands24 : List Band := [
    ⟨48590,20000,1,4,⟨1645538,1793068,5886762,113887,163611,17815,8575065⟩⟩,
    ⟨73875,25940,1,4,⟨1203929,1645674,5010870,92452,123319,12567,11859611⟩⟩,
    ⟨85000,51225,1,6,⟨1072365,1203931,2764935,37204,37721,2995,46198981⟩⟩]

theorem valid24 : Valid box24 := by
    refine ⟨?_, by decide, by norm_num [box24,μ], ?_, ⟨bands24, by decide +kernel⟩⟩
    · apply via_cone (w := box24) rfl rfl rfl
      norm_num [box24,μ,knot]
    · norm_num [box24,cut,μ]

def box25 : Box := ⟨1650000,2114000,460000,480000,22210,⟨216,140000,0,0⟩⟩

def bands25 : List Band := [
    ⟨51267,20000,3,3,⟨1585914,1804895,5959688,155012,229496,25664,8066370⟩⟩,
    ⟨85000,29057,2,2,⟨1072365,1585992,4673760,117258,154899,15648,13102862⟩⟩]

theorem valid25 : Valid box25 := by
    refine ⟨?_, by decide, by norm_num [box25,μ], ?_, ⟨bands25, by decide +kernel⟩⟩
    · refine by_shape (R := 1.75) (Y := 3.375) rfl (by norm_num [mem_Icc]) ?_ ?_
      · right; norm_num [box25,μ]
      · norm_num [box25,μ,knot]
    · norm_num [box25,cut,μ]

def box26 : Box := ⟨967000,1650000,480000,500000,22650,⟨250,0,0,1⟩⟩

def bands26 : List Band := [
    ⟨51314,20000,1,4,⟨1584901,1793068,5886762,109429,156703,17014,8575065⟩⟩,
    ⟨85000,28664,1,5,⟨1072365,1584978,4668121,80258,103311,10197,13735312⟩⟩]

theorem valid26 : Valid box26 := by
    refine ⟨?_, by decide, by norm_num [box26,μ], ?_, ⟨bands26, by decide +kernel⟩⟩
    · apply via_cone (w := box26) rfl rfl rfl
      norm_num [box26,μ,knot]
    · norm_num [box26,cut,μ]

def box27 : Box := ⟨1650000,2069000,480000,500000,22412,⟨232,160000,0,0⟩⟩

def bands27 : List Band := [
    ⟨49264,20000,2,3,⟨1630163,1799449,5926057,131847,192156,21191,8295964⟩⟩,
    ⟨81869,26852,2,3,⟨1106611,1630281,4922948,105103,140538,14353,12017769⟩⟩,
    ⟨85000,52000,0,8,⟨1072365,1106612,2350715,34584,32787,2446,218348792⟩⟩]

theorem valid27 : Valid box27 := by
    refine ⟨?_, by decide, by norm_num [box27,μ], ?_, ⟨bands27, by decide +kernel⟩⟩
    · refine by_shape (R := 1.98) (Y := 3.625) rfl (by norm_num [mem_Icc]) ?_ ?_
      · right; norm_num [box27,μ]
      · norm_num [box27,μ,knot]
    · norm_num [box27,cut,μ]

def box28 : Box := ⟨915000,2023000,500000,520000,22615,⟨266,0,0,1⟩⟩

def bands28 : List Band := [
    ⟨44168,20000,1,4,⟨1752932,1794004,5892519,93264,131920,14167,8533425⟩⟩,
    ⟨49295,21553,1,4,⟨1629462,1753278,5644277,87942,121980,12873,9296576⟩⟩,
    ⟨70848,26680,1,4,⟨1244990,1629579,4918955,72335,94245,9404,12277911⟩⟩,
    ⟨85000,48233,0,5,⟨1072365,1244992,2948737,31264,32255,2602,39051226⟩⟩]

theorem valid28 : Valid box28 := by
    refine ⟨?_, by decide, by norm_num [box28,μ], ?_, ⟨bands28, by decide +kernel⟩⟩
    · apply via_cone (w := box28) rfl rfl rfl
      norm_num [box28,μ,knot]
    · norm_num [box28,cut,μ]

def box29 : Box := ⟨810000,1978000,520000,560000,22818,⟨272,0,0,1⟩⟩

def bands29 : List Band := [
    ⟨45494,20000,1,5,⟨1719494,1788588,5859238,87059,122245,13043,8777852⟩⟩,
    ⟨54740,22676,1,4,⟨1513995,1719755,5443436,78479,106580,11038,10177836⟩⟩,
    ⟨85000,31922,1,5,⟨1072365,1514034,4280978,54606,66501,6243,16812818⟩⟩]

theorem valid29 : Valid box29 := by
    refine ⟨?_, by decide, by norm_num [box29,μ], ?_, ⟨bands29, by decide +kernel⟩⟩
    · apply via_cone (w := box29) rfl rfl rfl
      norm_num [box29,μ,knot]
    · norm_num [box29,cut,μ]

def box30 : Box := ⟨705000,1887000,560000,600000,23223,⟨274,0,0,1⟩⟩

def bands30 : List Band := [
    ⟨57470,20000,1,4,⟨1461398,1777867,5793599,83960,117108,12421,9287213⟩⟩,
    ⟨85000,34247,0,4,⟨1072365,1461421,4003363,47809,56400,5144,20387390⟩⟩]

theorem valid30 : Valid box30 := by
    refine ⟨?_, by decide, by norm_num [box30,μ], ?_, ⟨bands30, by decide +kernel⟩⟩
    · apply via_cone (w := box30) rfl rfl rfl
      norm_num [box30,μ,knot]
    · norm_num [box30,cut,μ]

def box31 : Box := ⟨687000,1796000,600000,730000,23628,⟨274,0,0,1⟩⟩

def bands31 : List Band := [
    ⟨64398,20000,0,5,⟨1341552,1767256,5728954,82644,114689,12109,9827077⟩⟩,
    ⟨85000,40770,0,5,⟨1072365,1341559,3401677,36193,39653,3381,31361635⟩⟩]

theorem valid31 : Valid box31 := by
    refine ⟨?_, by decide, by norm_num [box31,μ], ?_, ⟨bands31, by decide +kernel⟩⟩
    · apply via_cone (w := box31) rfl rfl rfl
      norm_num [box31,μ,knot]
    · norm_num [box31,cut,μ]


def Outside (L U H K : ℕ) :=
    (μ L ≤ 0.6875 ∨ 4.761*μ L ≤ 0.479*4.761^2-12.5*μ K) ∧
    (2.9375 ≤ μ U ∨ 2.75-25*(μ H-0.18)/11 ≤ μ U)

theorem gap {L U H K : ℕ} {q : Slice} (f : Candidate q)
        (h : q.h ∈ Icc (μ H) (μ K)) (e : Outside L U H K) :
        q.u-q.b ∈ Icc (μ L) (μ U) := by
    have t := length q f.fine
    have d := f.fine.displacement
    have j := f.upper
    have u : q.u-q.b ≤ 2.9375 := by linarith only [t.1,j]
    have v : 0.6875 ≤ q.u-q.b := by linarith only [t.2,d]
    constructor
    · rcases e.1 with a|a
      · exact a.trans v
      have m := f.fine.floor
      unfold Slice.price at m
      have w := pow_le_pow_left₀
          (show 0 ≤ 4.761-(q.u-q.b) by linarith)
          (by linarith : 4.761-(q.u-q.b) ≤ q.b-q.c-90/512) 2
      have y := pow_le_pow_left₀ (show 0 ≤ 4.761-(q.u-q.b) by linarith)
          (by linarith : 4.761-(q.u-q.b) ≤ 4.761) 2
      linarith only [a,m,w,y,h.2]
    rcases e.2 with a|a
    · exact u.trans a
    have b := f.fine.eligible.price_upper
    have g : q.base < 0.18 := f.fine.risk
    unfold Slice.price at b
    have k := pow_le_pow_left₀ (show 0 ≤ q.b-q.c by linarith [t.1])
        (by linarith : q.b-q.c ≤ 5.5-(q.u-q.b)) 2
    linarith only [a,b,g,k,h.1]

def Closed (H K : ℕ) := ∀ q : Slice, Candidate q → q.h ∈ Icc (μ H) (μ K) → False

theorem extend {H K L : ℕ} (x : Closed H K) (y : Closed K L) : Closed H L := by
    intro q f h
    rcases le_total q.h (μ K) with e|e
    · exact x q f ⟨h.1,e⟩
    exact y q f ⟨e,h.2⟩

theorem single {w : Box} (v : Valid w) (x : Outside w.L w.U w.H w.K) :
        Closed w.H w.K := by
    intro q f h
    exact denied f v (gap f h x) h

theorem pair {w v : Box} (a : Valid w) (b : Valid v)
        (l : w.H = v.H) (r : w.K = v.K) (t : w.U = v.L)
        (x : Outside w.L v.U w.H w.K) : Closed w.H w.K := by
    intro q f h
    have z := gap f h x
    rcases le_total (q.u-q.b) (μ w.U) with e|e
    · exact denied f a ⟨z.1,e⟩ h
    rw [l,r] at h
    rw [t] at e
    exact denied f b ⟨e,z.2⟩ h

theorem covered : Closed 0 730000 := by
    refine extend (single valid0 (by norm_num [Outside,box0,μ])) ?_
    refine extend (single valid1 (by norm_num [Outside,box1,μ])) ?_
    refine extend (single valid2 (by norm_num [Outside,box2,μ])) ?_
    refine extend (single valid3 (by norm_num [Outside,box3,μ])) ?_
    refine extend (single valid4 (by norm_num [Outside,box4,μ])) ?_
    refine extend (single valid5 (by norm_num [Outside,box5,μ])) ?_
    refine extend (single valid6 (by norm_num [Outside,box6,μ])) ?_
    refine extend (single valid7 (by norm_num [Outside,box7,μ])) ?_
    refine extend (single valid8 (by norm_num [Outside,box8,μ])) ?_
    refine extend (single valid9 (by norm_num [Outside,box9,μ])) ?_
    refine extend (single valid10 (by norm_num [Outside,box10,μ])) ?_
    refine extend (single valid11 (by norm_num [Outside,box11,μ])) ?_
    refine extend (single valid12 (by norm_num [Outside,box12,μ])) ?_
    refine extend (single valid13 (by norm_num [Outside,box13,μ])) ?_
    refine extend (pair valid14 valid15 rfl rfl rfl
        (by norm_num [Outside,box14,box15,μ])) ?_
    refine extend (pair valid16 valid17 rfl rfl rfl
        (by norm_num [Outside,box16,box17,μ])) ?_
    refine extend (pair valid18 valid19 rfl rfl rfl
        (by norm_num [Outside,box18,box19,μ])) ?_
    refine extend (pair valid20 valid21 rfl rfl rfl
        (by norm_num [Outside,box20,box21,μ])) ?_
    refine extend (pair valid22 valid23 rfl rfl rfl
        (by norm_num [Outside,box22,box23,μ])) ?_
    refine extend (pair valid24 valid25 rfl rfl rfl
        (by norm_num [Outside,box24,box25,μ])) ?_
    refine extend (pair valid26 valid27 rfl rfl rfl
        (by norm_num [Outside,box26,box27,μ])) ?_
    refine extend (single valid28 (by norm_num [Outside,box28,μ])) ?_
    refine extend (single valid29 (by norm_num [Outside,box29,μ])) ?_
    refine extend (single valid30 (by norm_num [Outside,box30,μ])) ?_
    exact single valid31 (by norm_num [Outside,box31,μ])

end Spacing

theorem spacing (q : Slice) (p : Fine q) : 5.5 < q.u-q.c := by
    by_contra! h
    apply Spacing.covered q ⟨p,h⟩
    have k := price q p
    unfold Slice.price at k
    norm_num [Spacing.μ]
    exact ⟨p.eligible.risk_nn,by linarith only [k,sq_nonneg (q.u-q.b)]⟩


end

end Witsenhausen.Anchor.Discharge.SecondProjection
