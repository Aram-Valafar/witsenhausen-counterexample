import Discharge.ProjectionFirst
import Discharge.ProjectionOuter
import Discharge.Incident
import Discharge.Series
import Discharge.Fix

/-! A single replacement at the band mean plus 129/16.  The likelihood
comparison is homogeneous in tail mass.  Its credit is concave in the
remaining mass ratio, while a fixed estimator gives an affine fee.
Consequently only two endpoints of each ratio interval need quadrature. -/

namespace Witsenhausen.Anchor.Discharge.FifthCompareRest

open MeasureTheory ProbabilityTheory Set Real ProjectionOuter Fix
open scoped ENNReal

noncomputable section

set_option maxRecDepth 4096
set_option maxHeartbeats 1200000

private abbrev Eligible (q : Slice) :=
    Projection Level.outgoing q none (61/16) 5.75 0.362 (3/64) 0.0036 0.04081 (89/512)

private abbrev T : ℝ := 129/16

private def mix (r k d x : ℝ) := inward (r*phi x) (k*phi (x-d)) 1

private theorem mix_pos {r k : ℝ} (hr : 0 < r) (hk : 0 < k) (d x : ℝ) :
        0 < mix r k d x := by
    have := phi_pos x
    have := phi_pos (x-d)
    unfold mix inward
    positivity

private theorem mix_cont {r k : ℝ} (hr : 0 < r) (hk : 0 < k) (d : ℝ) :
        Continuous (mix r k d) := by
    unfold mix inward
    have := continuous_phi
    refine Continuous.div (by fun_prop) (by fun_prop) ?_
    exact fun x => (add_pos (mul_pos hr (phi_pos _)) (mul_pos hk (phi_pos _))).ne'

private theorem mix_dual {r k : ℝ} (hr : 0 < r) (hk : 0 < k) (d x a : ℝ) :
        mix r k d x ≤ r*phi x*a^2 + k*phi (x-d)*(1-a)^2 := by
    simpa only [Point.pair, Point.square, sub_zero, sub_sq_comm a (1:ℝ), mix] using
        Point.pair_le ⟨r*phi x,0⟩ ⟨k*phi (x-d),1⟩ (mul_pos hr (phi_pos _))
            (mul_pos hk (phi_pos _)).le a

private theorem mix_chord {r l u k a b : ℝ} (hl : 0 < l) (hu : 0 < u)
        (hr : 0 < r) (hk : 0 < k) (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : a+b = 1)
        (he : a*l+b*u = r) (d x : ℝ) :
        a*mix l k d x + b*mix u k d x ≤ mix r k d x := by
    let p := r*phi x
    let q := k*phi (x-d)
    let t := q/(p+q)
    have ep : 0 < p := mul_pos hr (phi_pos _)
    have eq : 0 < q := mul_pos hk (phi_pos _)
    have h : mix r k d x = p*t^2 + q*(1-t)^2 := by
        change inward p q 1 = _
        unfold inward t
        field_simp
        ring
    rw [h]
    refine (add_le_add (mul_le_mul_of_nonneg_left (mix_dual hl hk d x t) ha)
        (mul_le_mul_of_nonneg_left (mix_dual hu hk d x t) hb)).trans_eq ?_
    unfold p q
    linear_combination phi x*t^2 * he + k*phi (x-d)*(1-t)^2 * hs

private theorem exp_pair {x s : ℝ} (hx : |x| ≤ 7) (hs : |s| ≤ 1/128) :
        exp ((x+s)^2/2) + exp ((x-s)^2/2) ≤ 2.004 * exp (x^2/2) ∧
        phi (x+s) + phi (x-s) ≤ 2.004 * phi x := by
    have t : |x*s| ≤ 7/128 := by
        rw [abs_mul]
        exact (mul_le_mul hx hs (abs_nonneg _) (by norm_num)).trans (by norm_num)
    have v : s^2/2 ≤ 1/32768 := by
        nlinarith only [sq_abs s, pow_le_pow_left₀ (abs_nonneg s) hs 2]
    have small (z : ℝ) (h : |z| ≤ 0.055) : exp z ≤ 1+z+0.0016 := by
        have e := (abs_le.mp (Real.exp_bound (h.trans (by norm_num)) (n := 3)
            (by decide))).2
        norm_num [Finset.sum_range_succ, Nat.factorial] at e
        nlinarith only [e, sq_abs z, pow_le_pow_left₀ (abs_nonneg z) h 2,
            pow_le_pow_left₀ (abs_nonneg z) h 3]
    have lo := (abs_le.mp t).1
    have hi := (abs_le.mp t).2
    constructor
    · rw [show (x+s)^2/2 = x^2/2+(x*s+s^2/2) by ring,
          show (x-s)^2/2 = x^2/2+(-x*s+s^2/2) by ring, exp_add (x^2/2), exp_add (x^2/2), ← mul_add,
          mul_comm (2.004:ℝ)]
      apply mul_le_mul_of_nonneg_left _ (exp_pos _).le
      linarith [small (x*s+s^2/2) (by rw [abs_le]; constructor <;> nlinarith),
          small (-x*s+s^2/2) (by rw [abs_le]; constructor <;> nlinarith)]
    · rw [phi_shift (x+s) x, phi_shift (x-s) x, ← mul_add, mul_comm (2.004:ℝ)]
      apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
      refine (add_le_add (exp_le_exp.mpr (show _ ≤ -(x*s) by nlinarith))
          (exp_le_exp.mpr (show _ ≤ x*s by nlinarith))).trans ?_
      linarith [small (x*s) (by linarith), small (-(x*s)) (by rw [abs_neg]; linarith)]

private theorem mix_inverse {r k : ℝ} (hr : 0 < r) (hk : 0 < k) (d x : ℝ) :
        (mix r k d x)⁻¹ = (exp (x^2/2)/r + exp ((x-d)^2/2)/k) / phi 0 := by
    have := phi_pos 0
    rw [mix, inward, phi_exp x, phi_exp (x-d), exp_neg, exp_neg]
    field_simp
    ring

private theorem mix_lower {r k d x s : ℝ} (hr : 0 < r) (hk : 0 < k)
        (hx : |x| ≤ 7) (hd : |x-d| ≤ 7) (hs : |s| ≤ 1/128) :
        1.996 * mix r k d x ≤ mix r k d (x+s) + mix r k d (x-s) := by
    have w : (mix r k d (x+s))⁻¹ + (mix r k d (x-s))⁻¹ ≤
            2.004 * (mix r k d x)⁻¹ := by
        rw [mix_inverse hr hk, mix_inverse hr hk, mix_inverse hr hk,
            show x+s-d = x-d+s by ring, show x-s-d = x-d-s by ring]
        have h := div_le_div_of_nonneg_right (add_le_add
            (div_le_div_of_nonneg_right (exp_pair hx hs).1 hr.le)
            (div_le_div_of_nonneg_right (exp_pair hd hs).1 hk.le)) (phi_pos 0).le
        linear_combination h
    generalize ha : mix r k d (x+s) = a, hb : mix r k d (x-s) = b,
        hc : mix r k d x = c at *
    have pa : 0 < a := ha ▸ mix_pos hr hk d (x+s)
    have pb : 0 < b := hb ▸ mix_pos hr hk d (x-s)
    have pc : 0 < c := hc ▸ mix_pos hr hk d x
    field_simp at w
    apply le_of_mul_le_mul_right _ (add_pos pa pb)
    nlinarith only [w, sq_nonneg (a-b), mul_pos pa pb]

private def edge (i : ℕ) : ℝ := 3+i/64
private def mid (i : ℕ) : ℝ := edge i + 1/128

private theorem cell {f : ℝ → ℝ} (hf : Continuous f) (i : ℕ) :
        (∫ x in edge i..edge (i+1), f x) =
        ∫ s in (0:ℝ)..1/128, f (mid i+s) + f (mid i-s) := by
    rw [intervalIntegral.integral_add (by exact Continuous.intervalIntegrable (by fun_prop) _ _)
        (by exact Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_comp_add_left, intervalIntegral.integral_comp_sub_left,
        add_zero, sub_zero, add_comm (∫ x in mid i..mid i+1/128, f x),
        intervalIntegral.integral_add_adjacent_intervals (hf.intervalIntegrable _ _)
            (hf.intervalIntegrable _ _)]
    rw [mid, add_sub_cancel_right,
        show edge i + 1/128 + 1/128 = edge (i+1) by unfold edge; push_cast; ring]

/- Observation cells have width 1/64. Distances use units of 1/4096,
so each midpoint is integral and its squared half-exponent has an exact
representation on the 2^40 grid used by Fix. -/
private def grid (i : ℕ) := 32 * (385+2*i)
private def denom (j : ℕ) := nexpPosUp (32768*j*j)
private def base (j : ℕ) := max N1 (nexpPosDn (32768*j*j))

private theorem grid_eq (i : ℕ) : (grid i : ℝ) / 4096 = mid i := by
    unfold grid mid edge
    push_cast
    ring

private theorem exp_grid (j : ℕ) :
        (base j : ℝ) ≤ N1 * exp (((j:ℝ)/4096)^2/2) ∧
        (N1:ℝ) * exp (((j:ℝ)/4096)^2/2) ≤ denom j := by
    have low (n : ℕ) : val (nexpPosDn n : ℤ) ≤ exp (val (n : ℤ)) :=
        expDnN_le (n : ℤ)
    have high (n : ℕ) : exp (val (n : ℤ)) ≤ val (nexpPosUp n : ℤ) :=
        le_expUpN (n : ℤ)
    have h := low (32768*j*j)
    have g := high (32768*j*j)
    have e : val (↑(32768*j*j : ℕ)) = ((j:ℝ)/4096)^2/2 := by
        unfold val
        push_cast
        ring
    rw [e, val, Int.cast_natCast] at h g
    unfold base denom N1
    rw [Nat.cast_max]
    norm_num at h g ⊢
    constructor
    · constructor
      · positivity
      · linarith
    · linarith

private def term (R K D i : ℕ) :=
    let m := 998*R
    10^12*N1*m*K / (denom (grid i)*K + denom (D-grid i)*m)

private def total (R K D : ℕ) : ℕ → ℕ
    | 0 => 0
    | i+1 => total R K D i + term R K D i

private def valD (n : ℕ) : ℝ := n / 4096
private def valK (n : ℕ) : ℝ := n / 1000

private theorem term_le {R K D i : ℕ} (hr : 0 < R) (hk : 0 < K)
        (hd : valD D ∈ Icc (6.3:ℝ) 10) (hi : i < 192) :
        0.39894 * term R K D i / 10^15 ≤
            mix (0.998*R) (valK K) (valD D) (mid i) := by
    have hR : (0:ℝ) < R := by exact_mod_cast hr
    have hK : (0:ℝ) < K := by exact_mod_cast hk
    have k : 0 < valK K := by unfold valK; positivity
    have r : 0 < 0.998*(R:ℝ) := by positivity
    have v : grid i ≤ D := by
        have h := hd.1
        unfold valD at h
        have f : (25804:ℝ) ≤ D := by linarith
        have : 25804 ≤ D := by exact_mod_cast f
        unfold grid
        omega
    have a := (exp_grid (grid i)).2
    have b := (exp_grid (D-grid i)).2
    rw [grid_eq] at a
    rw [Nat.cast_sub v, sub_div, grid_eq, ← valD, sub_sq_comm] at b
    have t : (term R K D i:ℝ) * (denom (grid i)* (K:ℝ) +
            denom (D-grid i)*(998*(R:ℝ))) ≤ 10^12*(N1:ℝ)*(998*R)*K := by
        exact_mod_cast Nat.div_mul_le_self (10^12*N1*(998*R)*K)
            (denom (grid i)*K + denom (D-grid i)*(998*R))
    have q := mul_le_mul_of_nonneg_left (add_le_add
        (mul_le_mul_of_nonneg_right a hK.le)
        (mul_le_mul_of_nonneg_right b (by positivity : 0 ≤ 998*(R:ℝ))))
        (by positivity : 0 ≤ (term R K D i:ℝ))
    apply le_of_mul_le_mul_right _ (inv_pos.mpr (mix_pos r k (valD D) (mid i)))
    rw [mul_inv_cancel₀ (mix_pos r k _ _).ne', mix_inverse r k]
    unfold valK
    have p := phi_pos 0
    field_simp
    unfold N1 at t q
    norm_num at t q
    linarith only [t,q,mul_pos hR hK,mul_le_mul_of_nonneg_right phi_zero_gt16.le (mul_pos hR hK).le]

private theorem mid_range {i : ℕ} (hi : i < 256) :
        mid i ∈ Icc (3:ℝ) 7 := by
    have h : (i:ℝ) ≤ 255 := by exact_mod_cast (show i ≤ 255 by omega)
    unfold mid edge
    constructor <;> linarith [Nat.cast_nonneg (α := ℝ) i]

private theorem sum_lower {R K D : ℕ} (hr : 0 < R) (hk : 0 < K)
        (hd : valD D ∈ Icc (6.3:ℝ) 10) (n : ℕ) (hn : n ≤ 192) :
        1.996 * (0.39894 * total R K D n / 10^15) / 128 ≤
        ∫ x in (3:ℝ)..edge n, mix (0.998*R) (valK K) (valD D) x := by
    have hR : (0:ℝ) < R := by exact_mod_cast hr
    have hK : (0:ℝ) < K := by exact_mod_cast hk
    have k : 0 < valK K := by unfold valK; positivity
    have r : 0 < 0.998*(R:ℝ) := by positivity
    let f := mix (0.998*R) (valK K) (valD D)
    have hf : Continuous f := mix_cont r k _
    induction n with
    | zero => simp [total,edge]
    | succ i ih =>
        have h := mid_range (i := i) (by omega)
        have p : (∫ _ in (0:ℝ)..1/128, (1.996:ℝ) * ((0.39894:ℝ) * (term R K D i:ℝ) / 10^15)) ≤
                ∫ s in (0:ℝ)..1/128, f (mid i+s) + f (mid i-s) := by
            refine intervalIntegral.integral_mono_on (by norm_num)
                intervalIntegrable_const (Continuous.intervalIntegrable (by fun_prop) _ _) ?_
            intro s hs
            exact (mul_le_mul_of_nonneg_left (term_le hr hk hd (by omega))
                (by norm_num : (0:ℝ) ≤ 1.996)).trans (mix_lower r k
                    (by rw [abs_le]; constructor <;> linarith [h.1,h.2])
                    (by rw [abs_le]; constructor <;> linarith [h.1,h.2,hd.1,hd.2])
                    (by rw [abs_le]; constructor <;> linarith [hs.1,hs.2]))
        rw [intervalIntegral.integral_const, smul_eq_mul, ← cell hf] at p
        have t := (add_le_add (ih (by omega)) p).trans_eq
            (intervalIntegral.integral_add_adjacent_intervals
                (hf.intervalIntegrable _ _) (hf.intervalIntegrable _ _))
        rw [total, Nat.cast_add]
        exact le_trans (by apply le_of_eq; ring) t

/- The affine majorant uses a fixed estimator in each observation cell.
The weight is chosen for a ratio near the middle of the range. -/
private def coef (i : ℕ) := if i < 160 then 112 else 125
private def right (i : ℕ) := 33024-grid i
private def weightNum (i : ℕ) :=
    10^9 * base (grid i) / (base (grid i) + 85 * coef i * base (right i))

private def costA (i : ℕ) :=
    coef i * cdiv (N1 * (weightNum i)^2) (base (grid i))
private def costB (i : ℕ) :=
    cdiv (N1 * (10^9 - weightNum i)^2) (base (right i))

private def costs (f : ℕ → ℕ) : ℕ → ℕ
    | 0 => 0
    | n+1 => costs f n + f n

private theorem phi_grid (j a : ℕ) :
        phi (j/4096) * (a/10^9:ℝ)^2 ≤
            0.398943 * (cdiv (N1*a^2) (base j) : ℝ) / 10^18 := by
    have hp := phi_pos 0
    have h : 0 < base j := lt_of_lt_of_le (by decide : 0 < N1) (le_max_left _ _)
    have g : (N1:ℝ)*(a:ℝ)^2 ≤ (cdiv (N1*a^2) (base j) : ℝ) * base j := by
        have hh : N1*a^2 ≤ cdiv (N1*a^2) (base j) * base j := by
            rw [cdiv, show Nat.add (N1*a^2) (Nat.sub (base j) 1) = N1*a^2+(base j-1)
                from rfl]
            have t := Nat.mod_lt (N1*a^2+(base j-1)) h
            have w := Nat.mod_add_div (N1*a^2+(base j-1)) (base j)
            rw [mul_comm (base j)] at w
            change N1*a^2 ≤ (N1*a^2+(base j-1)) / base j * base j
            omega
        exact_mod_cast hh
    have b := g.trans (mul_le_mul_of_nonneg_left (exp_grid j).1 (by positivity))
    rw [phi_exp, exp_neg]
    field_simp
    rw [show (j:ℝ)^2/(4096^2*2) = ((j:ℝ)/4096)^2/2 by ring]
    have eqN : (N1:ℝ) = 1099511627776 := by norm_num [N1]
    rw [eqN] at b
    linarith only [mul_le_mul_of_nonneg_left b hp.le,
        mul_le_mul_of_nonneg_right (show phi 0 ≤ 0.398943 by linarith [phi_zero_lt16])
            (by positivity : 0 ≤ (cdiv (N1*a^2) (base j):ℝ) * exp (((j:ℝ)/4096)^2/2))]

private theorem cost_pair {i : ℕ} (hi : i < 256) {R s : ℝ} (hr : 0 < R)
        (hs : |s| ≤ 1/128) :
        let f := mix (R * (coef i / 100)) 1 T
        f (mid i+s) + f (mid i-s) ≤
            2.004 * 0.398943 * (R * costA i / 100 + costB i) / 10^18 := by
    intro f
    have hp : 0 < (coef i:ℝ) := by unfold coef; split <;> norm_num
    have h := mid_range hi
    have g : grid i ≤ 33024 := by unfold grid; omega
    have m : weightNum i ≤ 10^9 := by
        have e : 0 < base (grid i) := lt_of_lt_of_le (by decide : 0 < N1) (le_max_left _ _)
        apply (Nat.div_le_div_left (show base (grid i) ≤
            base (grid i) + 85 * coef i * base (right i) by omega) e).trans
        rw [Nat.mul_div_cancel _ e]
    let a := (weightNum i:ℝ) / 10^9
    have u := phi_grid (grid i) (weightNum i)
    rw [grid_eq] at u
    have v := phi_grid (right i) (10^9-weightNum i)
    have w : (right i:ℝ)/4096 = -(mid i-T) := by
        unfold right T
        rw [Nat.cast_sub g, sub_div, grid_eq]
        norm_num
    rw [w, phi_neg, Nat.cast_sub m, Nat.cast_pow, Nat.cast_ofNat,
        show ((10:ℝ)^9-weightNum i)/10^9 = 1-a by unfold a; ring] at v
    have e := (exp_pair (x := mid i) (by rw [abs_le]; constructor <;> linarith [h.1,h.2]) hs).2
    have j := (exp_pair (x := mid i-T) (by rw [abs_le]; unfold T
                                           constructor <;> linarith [h.1,h.2]) hs).2
    rw [show mid i-T+s = mid i+s-T by ring, show mid i-T-s = mid i-s-T by ring] at j
    refine (add_le_add (mix_dual (by positivity : 0 < R * (coef i / (100:ℝ)))
        zero_lt_one T (mid i+s) a) (mix_dual (by positivity) zero_lt_one T (mid i-s) a)).trans ?_
    unfold costA costB
    rw [Nat.cast_mul]
    change phi (mid i) * a^2 ≤ _ at u
    linarith only [mul_le_mul_of_nonneg_right e (by positivity : 0 ≤ R * (coef i:ℝ) * a^2),
        mul_le_mul_of_nonneg_right j (sq_nonneg (1-a)),
        mul_le_mul_of_nonneg_left u (by positivity : 0 ≤ R*(coef i:ℝ)),v]

private def localFee (R x : ℝ) :=
    mix (R * (if x ≤ 5.5 then 1.12 else 1.25)) 1 T x

private theorem local_int {R : ℝ} (hr : 0 < R) : Integrable (localFee R) := by
    refine (phi_integrable.comp_sub_right T).mono' ?_ ?_
    · have m (b : ℝ) (hb : 0 < b) := (mix_cont (mul_pos hr hb) zero_lt_one T).measurable
      have eq : localFee R = (Iic (5.5:ℝ)).piecewise (mix (R*1.12) 1 T)
              (mix (R*1.25) 1 T) := by
          funext x
          simp only [localFee,Set.piecewise,mem_Iic]
          split <;> rfl
      rw [eq]
      exact ((m 1.12 (by norm_num)).piecewise measurableSet_Iic
          (m 1.25 (by norm_num))).aestronglyMeasurable
    refine .of_forall fun x => ?_
    have j : 0 < R * (if x ≤ 5.5 then 1.12 else 1.25) := by split <;> positivity
    rw [localFee, Real.norm_eq_abs, abs_of_pos (mix_pos j zero_lt_one T x)]
    simpa only [zero_pow (by decide : 2 ≠ 0),mul_zero,sub_zero,one_pow,mul_one,
        one_mul,zero_add] using mix_dual j zero_lt_one T x 0

private theorem cost_sum {R : ℝ} (hr : 0 < R) (n : ℕ) (hn : n ≤ 256) :
        (∫ x in (3:ℝ)..edge n, localFee R x) ≤
            2.004 * 0.398943 * (R * costs costA n / 100 + costs costB n) / 10^18 / 128 := by
    induction n with
    | zero => simp [costs,edge]
    | succ i ih =>
        let f := mix (R * (coef i / 100)) 1 T
        have hp : 0 < (coef i:ℝ) := by unfold coef; split <;> norm_num
        have hf : Continuous f := mix_cont (by positivity) zero_lt_one _
        have w : edge i ≤ edge (i+1) := by unfold edge; push_cast; linarith
        have e : (∫ x in edge i..edge (i+1), localFee R x) =
                ∫ x in edge i..edge (i+1), f x := by
            rw [intervalIntegral.integral_of_le w, intervalIntegral.integral_of_le w]
            apply setIntegral_congr_fun measurableSet_Ioc
            intro x hx
            unfold localFee f coef
            unfold edge at hx
            push_cast at hx
            split
            next h =>
                have a : i < 160 := by
                    have b : (i:ℝ) < 160 := by linarith [hx.1]
                    exact_mod_cast b
                rw [if_pos a]
                norm_num
            next h =>
                have a : ¬ i < 160 := by
                    intro b
                    have c : (i:ℝ) ≤ 159 := by exact_mod_cast (show i ≤ 159 by omega)
                    linarith [hx.2]
                rw [if_neg a]
                norm_num
        have p : (∫ s in (0:ℝ)..1/128, f (mid i+s) + f (mid i-s)) ≤
                ∫ _ in (0:ℝ)..1/128,
                    2.004 * 0.398943 * (R * costA i / 100 + costB i) / 10^18 := by
            refine intervalIntegral.integral_mono_on (by norm_num)
                (Continuous.intervalIntegrable (by fun_prop) _ _) intervalIntegrable_const ?_
            intro s hs
            exact cost_pair (by omega) hr (by rw [abs_le]; constructor <;> linarith [hs.1,hs.2])
        rw [intervalIntegral.integral_const, smul_eq_mul, ← cell hf, ← e] at p
        rw [← intervalIntegral.integral_add_adjacent_intervals
            ((local_int hr).intervalIntegrable (a := 3) (b := edge i))
            (local_int hr).intervalIntegrable, costs, costs, Nat.cast_add, Nat.cast_add]
        linarith only [p, ih (by omega)]

private theorem fee_quad {R : ℝ} (hr : 0 < R) :
        T^2 * (∫ x in Ioc (3:ℝ) 7, localFee R x) ≤ 0.09674 + 0.000007011*R := by
    have c : costs costA 256 = 1726623582256317 ∧
            costs costB 256 = 238267673102272350 := by decide +kernel
    have t := cost_sum hr 256 le_rfl
    rw [show edge 256 = 7 by norm_num [edge], intervalIntegral.integral_of_le (by norm_num),
        c.1, c.2] at t
    norm_num at t
    unfold T
    linarith

/- Source envelope.  Close to the old action, the oscillator puts a quadratic
floor under the conditional loss. Farther out we only charge a call on the
squared excess above 1.5. -/

private def moveAt (b z x : ℝ) := (z-(x-b))^2/25
private def charge (q : Slice) (s : ℝ) :=
    ENNReal.ofReal ((∫ x in Ioi q.b, moveAt q.b (q.u-q.b) x ∂source) +
        survival q.b * s) ≤ oldTail q.b q.u q.h

private theorem move_int (b z : ℝ) : Integrable (moveAt b z) source :=
    (((moderate_const z).sub (moderate_id.sub (moderate_const b))).sq.div_const _).integrable 0 25

private theorem excess {b : ℝ} (hb : 31.75 ≤ b) :
        Excess.mean b-b ≤ 0.79 ∧ Excess.raw b ≤ 1.25 := by
    have bp : 0 < b := by linarith
    have m : Excess.mean b-b ≤ 0.79 := (Excess.mean_le bp).trans
        ((div_le_iff₀ bp).mpr (by linarith))
    exact ⟨m, le_of_mul_le_mul_left (by linarith [Excess.moment_bound b]) bp⟩

private theorem excess_low {b : ℝ} (hb : b ∈ Ioo (31.75:ℝ) 32.25) :
        0.735 ≤ Excess.mean b-b := by
    have m := excess hb.1.le
    have k := Excess.moment b
    have t := mul_le_mul_of_nonneg_right hb.2.le (sub_nonneg.mpr (Excess.mean_ge b))
    linarith

private theorem envelope_bound {q : Slice} (hb : 31.75 ≤ q.b)
        {s w v t e : ℝ} (hw : 0 ≤ w) (hv : 0 ≤ v) (ht : 0 ≤ t)
        (he : exp (-1.27*t) ≤ e)
        (hs : s ≤ q.h - 0.05*w - 0.79*v - 0.05*e)
        (bound : ∀ x > 0, ENNReal.ofReal
            (moveAt 0 (q.u-q.b) x + q.h - w*(x^2/25) - v*x - (max 0 (x-t))^2/25)
            ≤ oldLower q.b q.u q.h (x+q.b)) :
        charge q s := by
    let b := q.b
    let f := moveAt b (q.u-b)
    let g := (Ioi (b+t)).indicator (fun x => (x-(b+t))^2/25)
    let F (x : ℝ) := f x + q.h - w*((x-b)^2/25) - v*(x-b) - g x
    have fi : Integrable f (source.restrict (Ioi b)) := (move_int _ _).restrict
    have xi : Integrable (fun x => x-b) (source.restrict (Ioi b)) :=
        ((moderate_id.sub (moderate_const _)).integrable 0 25).restrict
    have yi : Integrable (fun x => (x-b)^2/25) (source.restrict (Ioi b)) :=
        (((moderate_id.sub (moderate_const _)).sq.div_const _).integrable 0 25).restrict
    have gi : Integrable g (source.restrict (Ioi b)) :=
        (((moderate_id.sub (moderate_const _)).sq.div_const _).integrable 0 25
            |>.indicator measurableSet_Ioi).restrict
    have i₁ : Integrable (fun x => f x + q.h) (source.restrict (Ioi b)) :=
        fi.add (integrable_const _)
    have i₂ : Integrable (fun x => f x + q.h - w*((x-b)^2/25)) (source.restrict (Ioi b)) :=
        i₁.sub (yi.const_mul w)
    have i : Integrable (fun x => f x + q.h - w*((x-b)^2/25) - v*(x-b))
            (source.restrict (Ioi b)) := i₂.sub (xi.const_mul v)
    have hF : Integrable F (source.restrict (Ioi b)) := i.sub gi
    have sb : 0 < survival b := Anchor.source_Ioi _
    have st : 0 < survival (b+t) := Anchor.source_Ioi _
    have G : (∫ x in Ioi b, g x ∂source) ≤ survival b * (0.05*e) := by
        have high := Shape.tail_less ht b
        have small := (exp_le_exp.mpr (show -(b*t+t^2/2)/25 ≤ -1.27*t by
            have : 31.75 ≤ b := hb
            nlinarith)).trans he
        have j : survival (b+t) ≤ e * survival b :=
            high.trans (mul_le_mul_of_nonneg_right small sb.le)
        unfold g
        rw [setIntegral_indicator measurableSet_Ioi, inter_eq_right.mpr
            (Ioi_subset_Ioi (by linarith : b ≤ b+t)),integral_div, ← Excess.physical]
        have h : 31.75 ≤ b := hb
        change survival _ * Excess.raw _ / 25 ≤ _
        linarith only [j, mul_le_mul_of_nonneg_left (excess (by linarith : 31.75 ≤ b+t)).2 st.le]
    have a : (∫ x in Ioi b, f x ∂source) + survival b*s ≤ ∫ x in Ioi b, F x ∂source := by
        unfold F
        rw [integral_sub i gi, integral_sub i₂
            (xi.const_mul v),integral_sub i₁ (yi.const_mul w),
            integral_add fi (integrable_const _), setIntegral_const, smul_eq_mul,
            integral_const_mul, integral_const_mul,integral_div,
            ← Excess.physical b (fun x => (x-b)^2),
            ← Excess.physical b (fun x => x-b), Excess.average]
        change _ ≤ _ + survival b*q.h - w*(survival b * Excess.raw b/25) - _ - _
        linarith only [G,mul_le_mul_of_nonneg_left hs sb.le,
            mul_le_mul_of_nonneg_left (excess hb).2 (mul_nonneg hw sb.le),
            mul_le_mul_of_nonneg_left (excess hb).1 (mul_nonneg hv sb.le)]
    have mi := hF.sup (integrable_const 0)
    refine (ENNReal.ofReal_le_ofReal (a.trans (integral_mono hF mi le_sup_left))).trans ?_
    rw [ofReal_integral_eq_lintegral_ofReal mi (.of_forall fun _ => le_max_right _ _)]
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have g_eq : g x = (max 0 (x-b-t))^2/25 := by
        unfold g
        by_cases h : x ∈ Ioi (b+t)
        · rw [indicator_of_mem h, max_eq_right (by linarith [mem_Ioi.mp h])]
          ring
        · rw [indicator_of_notMem h, max_eq_left (by linarith [not_lt.mp (mt mem_Ioi.mpr h)])]
          norm_num
    have k := bound (x-b) (sub_pos.mpr hx)
    change ENNReal.ofReal (max (F x) 0) ≤ _
    rw [ENNReal.ofReal_max, ENNReal.ofReal_zero, max_eq_left (by exact bot_le)]
    unfold F f
    rw [g_eq]
    unfold b moveAt at k ⊢
    simpa only [sub_zero,sub_add_cancel] using k

private theorem cone_charge {q : Slice} (hb : 31.75 ≤ q.b)
        (hh : 0 ≤ q.h) (hp : 3.5^2 ≤ 25*q.price) :
        charge q (q.h - 0.0632*(√(25*q.price)-(q.u-q.b)) - 0.0006) := by
    let c := √(25*q.price)
    have hc : c^2 = 25*q.price := sq_sqrt (by linarith)
    have hz' : q.u-q.b ≤ c := by
        apply le_of_sq_le_sq _ (sqrt_nonneg _)
        rw [hc,Slice.price]
        linarith
    have hc' : 3.5 ≤ c := le_of_sq_le_sq (by linarith) (sqrt_nonneg _)
    refine envelope_bound hb (w := 0) (v := 2*(c-(q.u-q.b))/25)
        (t := 3.5) (e := 0.012) le_rfl (by linarith) (by norm_num) (by exp_bound)
        (by unfold c; linarith) ?_
    intro x hx
    refine le_trans ?_ (le_max_right _ _)
    apply ENNReal.ofReal_le_ofReal
    rw [cone,add_sub_cancel_right,abs_of_pos hx,moveAt,sub_zero]
    change _ ≤ (max 0 (c-x))^2/25
    have eq : (max 0 (c-x))^2 + (max 0 (x-c))^2 = (c-x)^2 := by
        rcases le_total x c with h|h
        · rw [max_eq_right (by linarith), max_eq_left (by linarith)]
          ring
        · rw [max_eq_left (by linarith), max_eq_right (by linarith)]
          ring
    unfold Slice.price at hc
    linarith only [hc,eq,pow_le_pow_left₀ (le_max_left 0 (x-c))
        (max_le_max le_rfl (sub_le_sub_left hc' x)) 2]

private theorem target_gap {b u h d r H A : ℝ}
        (j : Target b u h d r) (hz : 3.1 ≤ u-b) (hh : h ≤ H)
        (hH : 0.24 ≤ H) (high : H ≤ 0.33)
        (hA : A ≤ 1+25*(0.33-H)*1.71) (hd : d ≤ 1.67) :
        A*d^2 ≤ d^2+2*(u-b)*d+25*(r-h) := by
    have d0 := j.nonneg
    have k := j.oscillator (37/20) (by norm_num) (by linarith [pi_gt_d2])
    have a := cos_le_quartic (x := 37/20*d) (by positivity)
    have b' := sin_le_quintic (x := 37/20*d) (by positivity)
    simp only [pe] at a b'
    have d2 := pow_le_pow_left₀ d0 hd 2
    have cosB : (1.71-0.49*d^2)*d^2 ≤ 1-cos (37/20*d) := by
        linarith only [a, sq_nonneg d, sq_nonneg (d^2)]
    have sinB : 0.298*d^3 ≤ d-sin (37/20*d)/(37/20) := by
        linarith only [b',mul_le_mul_of_nonneg_right d2 (pow_nonneg d0 3),pow_nonneg d0 3]
    have c := mul_le_mul (show 0.33-H ≤ crest (37/20)-h by linarith [crest_backward])
        cosB (mul_nonneg (by linarith) (sq_nonneg _)) (by linarith [crest_backward])
    have s := mul_le_mul hz sinB (by positivity) (by linarith)
    have t := mul_le_mul_of_nonneg_right (show 0.33-H ≤ 0.09 by linarith) (sq_nonneg (d^2))
    linarith only [k,c,s,t,mul_le_mul_of_nonneg_right hA (sq_nonneg d),
        mul_le_mul_of_nonneg_right hd (pow_nonneg d0 3),pow_nonneg d0 3]

private theorem smooth_charge {q : Slice} (hb : 31.75 ≤ q.b) (hz : 3.1 ≤ q.u-q.b)
        {H A : ℝ} (hh : q.h ≤ H) (hH : 0.24 ≤ H) (high : H ≤ 0.33)
        (hA : A ≤ 1+25*(0.33-H)*1.71) (ha : 1 ≤ A)
        (late : 2*1.67*(3.1-1.5*(1-1/A)) ≥ 25*H) :
        charge q (q.h - 0.05*(1/A) - 0.0075) := by
    have h0 : 0 < A := by linarith
    refine envelope_bound hb (w := 1/A) (v := 0) (t := 1.5) (e := 0.15)
        (by positivity) le_rfl (by norm_num) (by exp_bound) (by linarith) ?_
    intro x hx
    refine le_trans ?_ (le_max_left _ _)
    refine le_iInf fun d => le_iInf fun r => le_iInf fun j => ENNReal.ofReal_le_ofReal ?_
    have d0 := j.nonneg
    unfold moveAt
    rw [sub_zero]
    rcases le_total d 1.67 with hd|hd
    · have s : 2*x*d ≤ A*d^2 + 1/A*x^2 := by
          field_simp
          nlinarith only [sq_nonneg (A*d-x)]
      linarith only [s,target_gap j hz hh hH high hA hd,sq_nonneg (max 0 (x-1.5))]
    · have h1 : 0 ≤ 1-1/A := sub_nonneg.mpr ((div_le_iff₀ h0).mpr (by linarith))
      have t : 25*q.h ≤ 2*d*((q.u-q.b)-1.5*(1-1/A)) := by
          refine le_trans (by linarith : 25*q.h ≤ 2*1.67*(3.1-1.5*(1-1/A))) ?_
          have p : 0 ≤ 1/A := by positivity
          gcongr
          linarith
      have s : 2*(x-1.5)*d ≤ d^2 + (max 0 (x-1.5))^2 := by
          linarith only [sq_nonneg (d-max 0 (x-1.5)),
              mul_le_mul_of_nonneg_right (le_max_right 0 (x-1.5)) d0]
      linarith only [t,j.risk_nn,mul_le_mul_of_nonneg_left s h1,
          mul_nonneg (by positivity : 0 ≤ 1/A) (sq_nonneg (x-d)),
          mul_nonneg (by positivity : 0 ≤ 1/A) (sq_nonneg (max 0 (x-1.5)))]

/- Specialize the moment bounds of ProjectionOuter to a single trial.
These lemmas are private there.  The remote point uses the geometric
mean estimate with the factor 1/2 retained. -/
section Posterior

variable {x y w l r m c v u β : ℝ}

private theorem exp_bounds (hy : 0 ≤ y) (hx : x ≤ w) (hw : 0 < w) :
        x * (exp (y*x) - 1) ≤ x^2 * ((exp (y*w) - 1) / w) ∧
        exp (y*x) - 1 - y*x ≤ x^2 * ((exp (y*w) - 1 - y*w) / w^2) := by
    have first (a : ℝ) : exp (y*a) - 1 = a * ∫ t in (0:ℝ)..y, exp (t*a) := by
        rw [← intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun t => exp (t*a))]
        · simp
        · intro t _
          convert ((hasDerivAt_id' t).mul_const a).exp using 1
          ring
        · exact Continuous.intervalIntegrable (by fun_prop) _ _
    have second (a : ℝ) :
            exp (y*a) - 1 - y*a = a^2 * ∫ t in (0:ℝ)..y, (y-t)*exp (t*a) := by
        rw [← intervalIntegral.integral_const_mul,
            intervalIntegral.integral_eq_sub_of_hasDerivAt
                (f := fun t => ((y-t)*a+1)*exp (t*a))]
        · simp
          ring
        · intro t _
          convert ((((hasDerivAt_id' t).const_sub y).mul_const a).add_const 1).mul
              ((hasDerivAt_id' t).mul_const a).exp using 1
          ring
        · exact Continuous.intervalIntegrable (by fun_prop) _ _
    constructor
    · rw [first x, first w, mul_div_cancel_left₀ _ hw.ne', ← mul_assoc, ← sq]
      apply mul_le_mul_of_nonneg_left _ (sq_nonneg x)
      apply intervalIntegral.integral_mono_on hy
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      exact fun t ht => exp_le_exp.mpr (mul_le_mul_of_nonneg_left hx ht.1)
    · rw [second x, second w, mul_div_cancel_left₀ _ (pow_ne_zero 2 hw.ne')]
      apply mul_le_mul_of_nonneg_left _ (sq_nonneg x)
      apply intervalIntegral.integral_mono_on hy
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      · exact Continuous.intervalIntegrable (by fun_prop) _ _
      exact fun t ht => mul_le_mul_of_nonneg_left
          (exp_le_exp.mpr (mul_le_mul_of_nonneg_left hx ht.1)) (sub_nonneg.mpr ht.2)

private theorem translate (y t c : ℝ) :
        phi (y-t) = phi (y-c) * exp ((y-c)*(t-c) - (t-c)^2/2) := by
    rw [phi_exp (y-t), phi_exp (y-c), mul_assoc, ← exp_add]
    ring_nf

variable {a : Point}

private theorem density_upper (ha : Point.Local m l r c v y a) (hy : c ≤ y)
        (hw : 0 < w) (hr : r-c ≤ w) (hm : 0 ≤ m) {V : ℝ} (hv : v ≤ V) :
        a.p ≤ m * ProjectionOuter.density (y-c) w V := by
    let p := phi (y-c)
    let k := (exp ((y-c)*w) - 1 - (y-c)*w) / w^2
    have pk : 0 ≤ p*k := mul_nonneg (phi_pos _).le
        (div_nonneg (by linarith [add_one_le_exp ((y-c)*w)]) (sq_nonneg _))
    have h := ha.moments 1 0 (p-p*(y-c)*c) (p*(y-c)) (p*k) (by
        intro t ht
        simp only [one_mul, zero_mul, add_zero]
        rw [translate y t c]
        have e := (exp_bounds (sub_nonneg.mpr hy)
            (show t-c ≤ w by linarith [ht.2]) hw).2
        have f : exp ((y-c)*(t-c)-(t-c)^2/2) ≤ 1+(y-c)*(t-c)+k*(t-c)^2 := by
            apply le_trans (exp_le_exp.mpr (sub_le_self _ (by positivity)))
            unfold k
            linarith
        exact (mul_le_mul_of_nonneg_left f (phi_pos _).le).trans_eq (by unfold p; ring))
    simp only [one_mul, zero_mul, add_zero, sub_add_cancel] at h
    unfold ProjectionOuter.density
    change a.p ≤ m * (p * (1+k*V))
    apply h.trans
    apply mul_le_mul_of_nonneg_left _ hm
    linarith only [mul_le_mul_of_nonneg_left hv pk]

private theorem drift_upper (ha : Point.Local m l r c v y a) (hy : c ≤ y)
        (hw : 0 < w) (hr : r-c ≤ w) (hm : 0 < m) {L V : ℝ}
        (hl : c-l ≤ L) (hL : 0 ≤ L) (hv : v ≤ V) (hV : 0 ≤ V) :
        a.m ≤ c + drift (y-c) w L V := by
    let p := phi (y-c)
    let k := (exp ((y-c)*w) - 1) / w + L/2
    have sec : y-c ≤ (exp ((y-c)*w) - 1) / w := by
        rw [le_div_iff₀ hw]
        linarith only [add_one_le_exp ((y-c)*w)]
    have hk : y-c ≤ k := by
        unfold k
        linarith
    have k0 : 0 ≤ k := (sub_nonneg.mpr hy).trans hk
    have h := ha.moments (-c) 1 (-(p*c)) p (p*k) (by
        intro t ht
        have e : (t-c)*exp ((y-c)*(t-c) - (t-c)^2/2) ≤ t-c + k*(t-c)^2 := by
            rcases le_total c t with h | h
            · apply le_trans (mul_le_mul_of_nonneg_left
                  (exp_le_exp.mpr (sub_le_self _ (by positivity))) (sub_nonneg.mpr h))
              have s := (exp_bounds (sub_nonneg.mpr hy)
                  (show t-c ≤ w by linarith [ht.2]) hw).1
              unfold k
              linarith only [s,mul_nonneg hL (sq_nonneg (t-c))]
            · apply le_trans (mul_le_mul_of_nonpos_left (add_one_le_exp _)
                  (sub_nonpos.mpr h))
              have b : y-c - (t-c)/2 ≤ k := by
                  unfold k
                  linarith only [ht.1, hl, sec]
              linarith only [mul_le_mul_of_nonneg_right b (sq_nonneg (t-c))]
        rw [translate y t c]
        unfold p
        linarith only [mul_le_mul_of_nonneg_left e (phi_pos (y-c)).le])
    have low : m*(p*exp (-(V/2))) ≤ a.p := by
        refine le_trans (mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_left (exp_le_exp.mpr ?_) (phi_pos _).le) hm.le) ha.lower
        linarith
    rw [← sub_le_iff_le_add']
    refine le_min (by linarith [ha.end_le]) ?_
    change a.m-c ≤ k*V/exp (-(V/2))
    rw [le_div_iff₀ (exp_pos _)]
    apply le_of_mul_le_mul_left _ ha.pos
    have t := mul_le_mul_of_nonneg_left hv
        (mul_nonneg hm.le (mul_nonneg (show 0 ≤ p from (phi_pos _).le) k0))
    linarith only [mul_le_mul_of_nonneg_right h (exp_pos (-(V/2))).le,
        mul_le_mul_of_nonneg_right t (exp_pos (-(V/2))).le,
        mul_le_mul_of_nonneg_right low (mul_nonneg k0 hV)]

private theorem mean_lower (ha : Point.Local m l r c v y a) (hy : r ≤ y)
        (hc : c ≤ r) : c ≤ a.m := by
    have h := ha.moments c (-1) (phi (y-c)*c) (-(phi (y-c))) 0 (by
        intro t ht
        have hty : 0 ≤ y-t := by linarith [ht.2]
        have hcy : 0 ≤ y-c := by linarith
        rcases le_total t c with h | h
        · have z : phi (y-t) ≤ phi (y-c) := phi_mono (by
              rw [abs_of_nonneg hty, abs_of_nonneg hcy]
              linarith)
          linarith only [mul_le_mul_of_nonneg_left z (sub_nonneg.mpr h)]
        · have z : phi (y-c) ≤ phi (y-t) := phi_mono (by
              rw [abs_of_nonneg hty, abs_of_nonneg hcy]
              linarith)
          linarith only [mul_le_mul_of_nonneg_left z (sub_nonneg.mpr h)])
    apply le_of_mul_le_mul_left _ ha.pos
    linarith only [h]

private theorem inward_mono {p q P Q d D : ℝ} (hp : 0 < p) (hq : 0 ≤ q)
        (pP : p ≤ P) (qQ : q ≤ Q) (dd : 0 ≤ d) (dD : d ≤ D) :
        inward p q d ≤ inward P Q D := by
    have hP := hp.trans_le pP
    have hQ := hq.trans qQ
    unfold inward
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have e : p*q*(P+Q) ≤ P*Q*(p+q) := by
        linarith only [mul_le_mul_of_nonneg_left qQ (mul_pos hp hP).le,
            mul_le_mul_of_nonneg_left pP (mul_nonneg hq hQ)]
    simp only [mul_assoc]
    apply mul_le_mul (pow_le_pow_left₀ dd dD 2) _ (by positivity) (by positivity)
    linarith only [e]

/-- Bound the overlap of the remote population with the new signal by
a wider Gaussian centered 6.975 units behind the signal. -/
private theorem fifth_remote_kernel {d : ℝ} (hd : 13.95 ≤ d) (x : ℝ) :
        d^2 * (140000 * (phi 0 * exp (-((x+d)^2/4+x^2/4)))) ≤
            0.0008 * phi ((x+6.975)/2) := by
    have t : d^2 ≤ 194.6025 * exp ((d^2-194.6025)/16) := by
        nlinarith [add_one_le_exp ((d^2-194.6025)/16)]
    have e : (d^2-194.6025)/16 + -((x+d)^2/4+x^2/4) ≤
            -24.3253125 + -(((x+6.975)/2)^2/2) := by
        nlinarith only [sq_nonneg (x+6.975+(d-13.95)*2/3), sq_nonneg (d-13.95), hd]
    have u : exp (-24.3253125) ≤ 0.000000000028 := by exp_bound
    have p := phi_pos 0
    calc
        _ ≤ 194.6025 * exp ((d^2-194.6025)/16) * (140000 * (phi 0 * exp (-((x+d)^2/4+x^2/4)))) :=
            mul_le_mul_of_nonneg_right t (by positivity)
        _ = 194.6025 * 140000 * phi 0 * exp ((d^2-194.6025)/16 + -((x+d)^2/4+x^2/4)) := by
            rw [exp_add]
            ring
        _ ≤ 194.6025 * 140000 * phi 0 * exp (-24.3253125 + -(((x+6.975)/2)^2/2)) :=
            mul_le_mul_of_nonneg_left (exp_le_exp.mpr e) (by positivity)
        _ ≤ _ := by
            rw [exp_add, phi_exp ((x+6.975)/2)]
            linarith only [mul_le_mul_of_nonneg_right u
                (mul_pos p (exp_pos (-(((x+6.975)/2)^2/2)))).le,
                mul_pos p (exp_pos (-(((x+6.975)/2)^2/2)))]

private theorem fifth_remote {a b z x : ℝ} {p : Point} (h : pooled a b (x+z) p)
        (hd : 13.95 ≤ z-b) {B : ℝ} (hB : 0.000000000055 ≤ B) :
        inward p.p (B * phi x) (z-p.m) ≤ B * (0.0004 * phi ((x+6.975)/2)) := by
    have hp := h.pos
    have hb : 0 < B := by linarith
    have hx := phi_pos x
    have hm : p.p ≤ 140000^2 * B * phi (x+(z-p.m)) := by
        rw [show x+(z-p.m) = x+z-p.m by ring]
        exact h.density.trans (mul_le_mul_of_nonneg_right
            (measureReal_le_one.trans (by linarith)) (phi_pos _).le)
    let K := 140000 * (phi 0 * exp (-((x+(z-p.m))^2/4+x^2/4)))
    have pk : p.p * (B*phi x) ≤ (B*K)^2 := by
        refine (mul_le_mul_of_nonneg_right hm (by positivity : 0 ≤ B*phi x)).trans_eq ?_
        unfold K
        rw [phi_exp (x+(z-p.m)), phi_exp x, mul_pow B, mul_pow (140000:ℝ),
            mul_pow (phi 0), sq (exp _), ← exp_add]
        rw [show -((x+(z-p.m))^2/4+x^2/4) + -((x+(z-p.m))^2/4+x^2/4) =
            -((x+(z-p.m))^2/2) + -(x^2/2) by ring, exp_add]
        ring
    have k0 : 0 ≤ B*K := by
        unfold K
        have := phi_pos 0
        positivity
    have t : 2*(p.p * (B*phi x)) ≤ B*K * (p.p + B*phi x) := by
        apply le_of_sq_le_sq _ (by positivity)
        linarith only [mul_le_mul_of_nonneg_right pk (by positivity : 0 ≤ (p.p+B*phi x)^2),
            mul_nonneg (mul_pos hp (mul_pos hb hx)).le (sq_nonneg (p.p-B*phi x))]
    have u := fifth_remote_kernel (d := z-p.m) (by linarith [h.end_le]) x
    unfold inward
    calc
        _ ≤ (z-p.m)^2 * (B*K) / 2 := by
            rw [div_le_iff₀ (by positivity)]
            linarith only [mul_le_mul_of_nonneg_left t (sq_nonneg (z-p.m))]
        _ = B * ((z-p.m)^2 * K) / 2 := by ring
        _ ≤ _ := by unfold K; linarith only [mul_le_mul_of_nonneg_left u hb.le]

private theorem pair_split {p q : Point} (hp : 0 < p.p) (hq : 0 < q.p)
        {w : ℝ} (hw : 0 < w) (z : ℝ) :
        inward (p.add q).p w (z-(p.add q).m) ≤
            inward p.p w (z-p.m) + inward q.p w (z-q.m) := by
    have e : (p.p+q.p)*(z-(p.add q).m) = p.p*(z-p.m)+q.p*(z-q.m) := by
        simp only [Point.add]
        field_simp
        ring
    have t : (p.p+q.p)*(z-(p.add q).m)^2 ≤
            p.p*(z-p.m)^2+q.p*(z-q.m)^2 := by
        apply le_of_mul_le_mul_left _ (add_pos hp hq)
        linear_combination (p.p*(z-p.m)+q.p*(z-q.m)+(p.p+q.p)*(z-(p.add q).m)) * e +
            (mul_nonneg (mul_pos hp hq).le (sq_nonneg (p.m-q.m)))
    simp only [inward, Point.add] at *
    calc
        _ ≤ (p.p*(z-p.m)^2 + q.p*(z-q.m)^2)*w / (p.p+q.p+w) := by
            apply div_le_div_of_nonneg_right _ (by positivity)
            rw [mul_comm (_ ^ 2)]
            exact mul_le_mul_of_nonneg_right t hw.le
        _ = (z-p.m)^2*p.p*w/(p.p+q.p+w) + (z-q.m)^2*q.p*w/(p.p+q.p+w) := by ring
        _ ≤ _ := by
            apply add_le_add <;> apply div_le_div_of_nonneg_left (by positivity)
                (by positivity) <;> linarith

private theorem equal_fee {p : Point} (hp : 0 < p.p) (b z x : ℝ) :
        (Insertion.mk b z z).fee (x+z) p =
            inward p.p (survival b * phi x) (z-p.m) := by
    have h : source.real (Ioo b (b+7)) + source.real (Ioi (b+7)) = survival b := by
        rw [source_Ioo (by linarith), source_Ioi, survival_eq]
        ring
    have a := Anchor.source_Ioo (show b < b+7 by linarith)
    have c := Anchor.source_Ioi (b+7)
    have f := phi_pos x
    have key (u v : ℝ) (hu : 0 < u) (hv : 0 < v) :
            let y := ((p.p+u)*((p.p*p.m+u*z)/(p.p+u))+v*z)/(p.p+u+v)
            p.p*(y-p.m)^2 + u*(y-z)^2 + v*(y-z)^2 =
                inward p.p (u+v) (z-p.m) := by
        dsimp only [inward]
        rw [mul_div_cancel₀ _ (by positivity : p.p+u ≠ 0), add_assoc p.p u v,
            add_assoc (p.p*p.m), ← add_mul]
        generalize hsum : u+v = s
        have hs : 0 < s := hsum ▸ add_pos hu hv
        rw [add_assoc, ← add_mul, hsum]
        field_simp
        ring
    simp only [Insertion.fee, Insertion.average, Insertion.near, Insertion.far,
        Point.square, Point.add, add_sub_cancel_right, ← h,
        add_mul (source.real (Ioo b (b+7))) (source.real (Ioi (b+7))) (phi x)]
    exact key _ _ (mul_pos a f) (mul_pos c f)


end Posterior

private def ratio (q : Slice) := source.real (Ioo q.a q.b) / survival q.b
private def gap (q : Slice) := q.u-q.mean
private def offset (q : Slice) := q.u-q.b

private theorem mass_id (q : Slice) :
        source.real (Ioo q.a q.b) = survival q.b * ratio q :=
    (mul_div_cancel₀ _ (show survival q.b ≠ 0 from (Anchor.source_Ioi q.b).ne')).symm

private theorem ratio_pos {q : Slice} (p : Eligible q) : 0 < ratio q :=
    div_pos (Anchor.source_Ioo p.eligible.ordered) (Anchor.source_Ioi _)

private theorem center_bounds {q : Slice} (p : Eligible q) :
        0 ≤ q.mean-q.c ∧ q.mean-q.c ≤ 3/64 ∧ q.r-q.mean ≤ 0.362 ∧ q.variance ≤ 0.0036 := by
    have h : q.c ≤ q.mean := p.start.trans_le p.eligible.average.1
    exact ⟨sub_nonneg.mpr h,p.moments.mean,by linarith only [p.width,h],
        by linarith only [p.moments.sq,sq_nonneg (q.mean-q.c)]⟩

private theorem ratio_bounds {q : Slice} (p : Eligible q) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25) :
        0.000000000055 ≤ survival q.b ∧ ratio q ∈ Icc (5600:ℝ) 12700 := by
    have a : 0.0000000000558 ≤ Q 6.45 := by
        apply le_Q_of (N := [0, 1]) (D := [1, 0, 1]) (R := [1]) (c := -2)
            (E := 0.000000000924)
        all_goals first | exp_bound | (intro x; simp only [pe, pd, padd]; ring) | norm_num [pe]
    have b : Q 4.825 ≤ 0.000000705 := by
        apply Q_le_of (N := [2, 0, 1]) (D := [0, 3, 0, 1]) (R := [0, 1]) (c := 6)
            (E := 0.00000881)
        all_goals first | exp_bound | (intro x; simp only [pe, pd, padd]; ring) | norm_num [pe]
    have c : Q 6.35 ≤ 0.000000000108 := by
        apply Q_le_of (N := [2, 0, 1]) (D := [0, 3, 0, 1]) (R := [0, 1]) (c := 6)
            (E := 0.000000001755)
        all_goals first | exp_bound | (intro x; simp only [pe, pd, padd]; ring) | norm_num [pe]
    have d : 0.000000610 ≤ Q 4.85 := by
        apply le_Q_of (N := [0, 1]) (D := [1, 0, 1]) (R := [1]) (c := -2)
            (E := 0.00000779)
        all_goals first | exp_bound | (intro x; simp only [pe, pd, padd]; ring) | norm_num [pe]
    have aa : 24.125 ≤ q.a := p.region.1
    have ab : q.a ≤ 24.25 := p.region.2
    have s := a.trans (Q_anti (by linarith [hb.2] : q.b/5 ≤ 6.45))
    have t := (Q_anti (by linarith [hb.1] : 6.35 ≤ q.b/5)).trans c
    have u := d.trans (Q_anti (by linarith : q.a/5 ≤ 4.85))
    have v := (Q_anti (by linarith : 4.825 ≤ q.a/5)).trans b
    unfold ratio
    rw [mem_Icc, le_div_iff₀ (show 0 < survival q.b from Anchor.source_Ioi _),
        div_le_iff₀ (show 0 < survival q.b from Anchor.source_Ioi _),
        source_Ioo p.eligible.ordered, survival_eq]
    exact ⟨by linarith,by linarith,by linarith⟩

private theorem ratio_short {q : Slice} (p : Eligible q) {d u : ℝ}
        (hd : q.b-q.a ≤ d) (hu : exp (d*(48.5+d)/50) * (1+d/24.125) ≤ u) :
        ratio q ≤ u := by
    have aa : 24.125 ≤ q.a := p.region.1
    have ab : q.a ≤ 24.25 := p.region.2
    have lt := p.eligible.ordered
    have sb : 0 < Q (q.b/5) := by rw [← survival_eq]; exact Anchor.source_Ioi _
    have a := xratio_mono (by linarith : 1 ≤ q.a/5) (by linarith : q.a/5 ≤ q.b/5)
    have e : phi (q.a/5) ≤ phi (q.b/5)*exp (d*(48.5+d)/50) := by
        rw [phi_shift (q.a/5) (q.b/5)]
        apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
        exact exp_le_exp.mpr (by
            linarith only [mul_le_mul hd (by linarith : q.a+q.b ≤ 48.5+d)
                (by linarith) (by linarith)])
    have c : q.b ≤ q.a*(1+d/24.125) := by
        norm_num
        linarith only [hd,mul_le_mul_of_nonneg_right aa (by linarith : 0 ≤ d)]
    have t := (mul_le_mul_of_nonneg_right c (exp_pos (d*(48.5+d)/50)).le).trans
        (by linarith only [mul_le_mul_of_nonneg_left hu (by linarith : 0 ≤ q.a)] :
            q.a*(1+d/24.125)*exp (d*(48.5+d)/50) ≤ q.a*u)
    rw [ratio,survival_eq,source_Ioo lt,div_le_iff₀ sb]
    have h := phi_pos (q.b/5)
    apply le_of_mul_le_mul_left _ (show 0 < q.a * phi (q.b/5) by
        have : 0 < q.a := by linarith
        positivity)
    linarith only [a,mul_le_mul_of_nonneg_left e (show 0 ≤ q.b*Q (q.b/5) by
        have : 0 < q.b := by linarith
        positivity),mul_le_mul_of_nonneg_right t (mul_pos h sb).le,
        mul_pos (show 0 < q.a by linarith) (mul_pos h sb)]

private theorem centered_density {x : ℝ} (hx : x ∈ Ioc (3:ℝ) 7) :
        ProjectionOuter.density x 0.362 0.0036 ≤
            (if x ≤ 5.5 then 1.12 else 1.25) * phi x := by
    unfold ProjectionOuter.density
    rw [mul_comm _ (phi x)]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    have mono {b : ℝ} (h : x ≤ b) :
            exp (x*0.362)-1-x*0.362 ≤ exp (b*0.362)-1-b*0.362 := by
        have l := mul_le_mul_of_nonneg_left (add_one_le_exp (b*0.362-x*0.362))
            (exp_pos (x*0.362)).le
        rw [← exp_add, add_sub_cancel] at l
        linarith only [l,mul_le_mul_of_nonneg_right
            (one_le_exp (show 0 ≤ x*0.362 by linarith [hx.1]))
            (by linarith : 0 ≤ b*0.362-x*0.362)]
    split
    next h =>
        have a := mono h
        have b : exp (5.5*0.362) ≤ 7.33 := by exp_bound
        norm_num at a b ⊢
        linarith
    next =>
        have a := mono hx.2
        have b : exp (7*0.362) ≤ 12.61 := by exp_bound
        norm_num at a b ⊢
        linarith

private def expenses (R x : ℝ) :=
    0.0004 * phi ((x-T+6.975)/2) +
    66 * ((Iic (3-T)).indicator phi (x-T) +
        12700 * (Ioi (7-0.362:ℝ)).indicator phi (x-0.362)) +
    T^2 * (Ioc (3:ℝ) 7).indicator (localFee R) x

private theorem fee_control {q : Slice} (p : Eligible q) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25)
        (x : ℝ) (a : Point) (ha : (q.history none).range (x+q.mean) a) :
        (Insertion.mk q.b (q.mean+T) (q.mean+T)).fee (x+q.mean) a ≤
            survival q.b * expenses (ratio q) x := by
    obtain ⟨hp,b,z,hb',hz,rfl⟩ := ha
    change Point.Local (source.real (Ioo q.a q.b)) q.l q.r q.mean q.variance (x+q.mean) z at hz
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have f := phi_pos (x-T)
    have g := phi_pos (x-0.362)
    have r := ratio_bounds p hb
    have m := center_bounds p
    have gap0 : 5.888 < q.l-q.prev := p.gap
    have ht : 13.95 ≤ q.mean+T-q.prev := by
        unfold T
        linarith only [gap0,p.eligible.average.1]
    have e : x-T+(q.mean+T) = x+q.mean := by ring
    have u := equal_fee hp.pos q.b (q.mean+T) (x-T)
    rw [e] at u
    have v := fifth_remote (a := q.a) (b := q.prev) (x := x-T)
        (z := q.mean+T) (p := b) (by rw [e]; exact hb'.1) ht r.1
    rw [u,expenses,add_assoc (0.0004 * _),mul_add]
    refine (pair_split hb'.1.pos hz.pos (mul_pos B f) _).trans (add_le_add v ?_)
    have s : 0 ≤ q.mean+T-z.m := by unfold T; linarith [m.2.2.1,hz.end_le]
    have sq : (q.mean+T-z.m)^2 ≤ 66 := by
        exact (pow_le_pow_left₀ s (by unfold T; linarith [p.start,m.2.1,hz.left] :
            q.mean+T-z.m ≤ 8.11) 2).trans (by norm_num)
    have zp := hz.pos
    rcases le_or_gt x 3 with h|h
    · rw [indicator_of_mem (mem_Iic.mpr (sub_le_sub h le_rfl)),
          indicator_of_notMem (show x-0.362 ∉ Ioi (7-0.362:ℝ) by
              simp only [mem_Ioi,not_lt]; linarith),
          indicator_of_notMem (show x ∉ Ioc (3:ℝ) 7 from fun j => h.not_gt j.1)]
      unfold inward
      rw [div_le_iff₀ (by positivity)]
      linarith only [mul_le_mul_of_nonneg_right sq
          (by positivity : 0 ≤ z.p*(survival q.b*phi (x-T))),
          sq_nonneg (survival q.b*phi (x-T))]
    rw [indicator_of_notMem (show x-T ∉ Iic (3-T) by simp only [mem_Iic,not_le]; linarith)]
    rcases le_or_gt x 7 with j|j
    · rw [indicator_of_notMem (show x-0.362 ∉ Ioi (7-0.362:ℝ) by
              simp only [mem_Ioi,not_lt]; linarith),
          indicator_of_mem (show x ∈ Ioc (3:ℝ) 7 from ⟨h,j⟩)]
      simp only [mul_zero,add_zero,zero_add]
      have h₁ := density_upper hz (by linarith) (by norm_num) m.2.2.1
          (Anchor.source_Ioo p.eligible.ordered).le m.2.2.2
      rw [add_sub_cancel_right] at h₁
      have h₂ := h₁.trans (mul_le_mul_of_nonneg_left (centered_density ⟨h,j⟩)
          (Anchor.source_Ioo p.eligible.ordered).le)
      rw [mass_id] at h₂
      have h₃ := mean_lower hz (by linarith [m.2.2.1]) p.eligible.average.2
      refine (inward_mono zp (mul_pos B f).le h₂ le_rfl s
          (by linarith : q.mean+T-z.m ≤ T)).trans_eq ?_
      unfold localFee mix inward
      generalize (if x ≤ 5.5 then (1.12:ℝ) else 1.25) = c
      rw [show survival q.b * ratio q * (c*phi x) + survival q.b*phi (x-T) =
          survival q.b * (ratio q*c*phi x+phi (x-T)) by ring, ← div_div]
      simp only [one_pow,one_mul]
      rw [show T^2 * (survival q.b * ratio q * (c*phi x)) * (survival q.b*phi (x-T)) =
          (T^2 * survival q.b * (ratio q*c*phi x)*phi (x-T))*survival q.b by ring,
          mul_div_cancel_right₀ _ B.ne']
      ring
    · rw [indicator_of_mem (show x-0.362 ∈ Ioi (7-0.362:ℝ) by
              simp only [mem_Ioi]; linarith),
          indicator_of_notMem (show x ∉ Ioc (3:ℝ) 7 from fun k => j.not_ge k.2)]
      have h₁ := hz.density
      rw [mass_id] at h₁
      have d := h₁.trans (mul_le_mul (mul_le_mul_of_nonneg_left r.2.2 B.le)
          (phi_anti (by linarith : 0 ≤ x-0.362) (by linarith [hz.end_le,m.2.2.1]))
          (phi_pos _).le (by positivity))
      unfold inward
      calc
          _ ≤ (q.mean+T-z.m)^2*z.p := by
              rw [div_le_iff₀ (by positivity)]
              exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_left zp.le) (by positivity)
          _ ≤ _ := by linarith only [mul_le_mul sq d zp.le (by norm_num)]

/- Integer exclusion rows.  L,U are the endpoints for the distance from
the conditional mean.  Z bounds twice the outgoing offset on the side
selected by the sign of L-T. The source charge is K/1000 times the
risk plus E/10000 - 0.1. The shift keeps all tests in Nat. -/

private def lhs (R K E Z Y L U : ℕ) :=
    let f := 10^15 * 128 * 10^8
    1996*39894 * total R K U 192 * (L-328)^2 * 25 * 10^9 +
        f * (25 * 4096^2 * E * 100000 + (L*Z + 33024*Y + 2*L*33024)*10^9)

private def rhs (R Z Y L : ℕ) :=
    let f := 10^15 * 128 * 10^8
    f * (25 * 4096^2 * (197650000 + 7011*R) +
        (33024*Z + L*Y + L^2 + 33024^2)*10^9)

private def test (R K E Z Y L U : ℕ) := decide (rhs R Z Y L < lhs R K E Z Y L U)

private def rows (R K E C M : ℕ) : ℕ → ℕ → List ℕ → Bool
    | _, _, [] => false
    | L, H, U::us =>
        let Z := C+M*U
        let Y := if L < 33024 then 6021 else 6472
        decide (23347 ≤ L ∧ L ≤ U ∧ U ≤ 38912 ∧ 25805 ≤ U) &&
        test 5600 K E Z Y L U && test R K E Z Y L U &&
        (decide (H ≤ U) || rows R K E C M U H us)

section Tables
set_option maxHeartbeats 30000000
private theorem smallRows : rows 12700 1000 0 25396 0 23347 29696
    [26886, 28593, 29413, 29696] = true := by
    decide +kernel

private theorem weakRows : rows 12700 500 1100 25396 0 23347 28672
    [25973, 27445, 28280, 28672] = true := by
    decide +kernel

private theorem shortRows : rows 12700 500 1480 25396 0 28672 30310
    [29255, 29636, 29893, 30070, 30195, 30285, 30310] = true := by
    decide +kernel

private theorem farRows : rows 12700 500 1650 25396 0 30310 31388
    [30539, 30718, 30861, 30978, 31075, 31157, 31228, 31290, 31344, 31388] = true := by
    decide +kernel

private theorem riskLeftRows : rows 12700 500 1920 103 1 23347 33024
    [26194, 27769, 28699, 29292, 29699, 29994, 30219, 30398, 30545, 30670,
     30779, 30877, 30966, 31050, 31130, 31208, 31286, 31366, 31449, 31538,
     31616, 31686, 31750, 31809, 31864, 31916, 31967, 32017, 32066, 32116,
     32167, 32220, 32276, 32337, 32404, 32479, 32566, 32670, 32799, 32968,
     33024] = true := by
    decide +kernel

private theorem riskRightRows : rows 12700 500 1920 25395 0 33024 38912
    [33291, 33596, 33979, 34532, 35574, 38912] = true := by
    decide +kernel

private theorem closeRows : rows 12700 1000 820 30208 0 23347 30720
    [26803, 28595, 29567, 30126, 30463, 30673, 30720] = true := by
    decide +kernel

private theorem lowRows : rows 12700 1000 820 27136 0 23347 31293
    [27008, 28889, 29898, 30472, 30812, 31021, 31152, 31235, 31288, 31293] = true := by
    decide +kernel

private theorem upperARows : rows 7300 825 994 37376 0 34112 34243
    [34186, 34243] = true := by
    decide +kernel

private theorem upperBRows : rows 9100 825 994 37376 0 34243 34939
    [34267, 34312, 34399, 34575, 34939] = true := by
    decide +kernel

private theorem upperCRows : rows 12700 825 994 37376 0 34939 38912
    [35203, 35914, 38912] = true := by
    decide +kernel


end Tables

private theorem fee_integral {R : ℝ} (hr : 0 < R) :
        Integrable (expenses R) ∧ (∫ x, expenses R x) ≤ 0.09765+0.000007011*R := by
    have a := ((phi_integrable.comp_div (by norm_num : (2:ℝ) ≠ 0)).comp_add_right
        6.975).comp_sub_right T
    have b := (phi_integrable.indicator (measurableSet_Iic (a := (3-T)))).comp_sub_right T
    have c := ((phi_integrable.indicator (measurableSet_Ioi (a := (7-0.362:ℝ)))).comp_sub_right
        0.362).const_mul (12700:ℝ)
    have d := (local_int hr).indicator (measurableSet_Ioc (a := (3:ℝ)) (b := 7))
    have e : Integrable (fun x => 0.0004 * phi ((x-T+6.975)/2) +
            66 * ((Iic (3-T)).indicator phi (x-T) +
                12700 * (Ioi (7-0.362:ℝ)).indicator phi (x-0.362))) :=
        (a.const_mul _).add ((b.add c).const_mul _)
    refine ⟨e.add (d.const_mul _), ?_⟩
    have j : Q (T-3) ≤ 0.00000022 := by
        unfold T
        apply Q_le_of (N := [2,0,1]) (D := [0,3,0,1]) (R := [0,1]) (c := 6)
            (E := 0.00000273)
        all_goals first | exp_bound | (intro x; simp only [pe,pd,padd]; ring) | norm_num [pe]
    have k : Q (7-0.362) ≤ 0.000000000017 := by
        apply Q_le_of (N := [2,0,1]) (D := [0,3,0,1]) (R := [0,1]) (c := 6)
            (E := 0.000000000271)
        all_goals first | exp_bound | (intro x; simp only [pe,pd,padd]; ring) | norm_num [pe]
    unfold expenses
    rw [integral_add e (d.const_mul _),
        integral_add (a.const_mul _) (by exact (b.add c).const_mul _),
        integral_const_mul, integral_sub_right_eq_self (fun y : ℝ => phi ((y+6.975)/2)),
        integral_add_right_eq_self (fun y : ℝ => phi (y/2)),Measure.integral_comp_div,
        integral_const_mul,integral_add b c,integral_const_mul,
        integral_sub_right_eq_self,integral_sub_right_eq_self,integral_const_mul,
        integral_indicator measurableSet_Iic,integral_indicator measurableSet_Ioi,
        integral_indicator measurableSet_Ioc,show 3-T = -(T-3) by ring,
        ← noise_real_eq,noise_Iic_neg,← Q]
    have u : ∫ x, phi x = 1 := integral_gaussianPDFReal_eq_one 0 one_ne_zero
    rw [u,smul_eq_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
    linarith only [j,k,fee_quad hr]

private theorem fee_bound {q : Slice} (p : Eligible q) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25) :
        (∫⁻ y, surcharge ⟨q.b,q.mean+T,q.mean+T⟩ (q.history none).range y) ≤
        ENNReal.ofReal (survival q.b * (0.09765 + 0.000007011*ratio q)) := by
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have r := ratio_pos p
    have t := fee_integral r
    have i := (t.1.comp_sub_right q.mean).const_mul (survival q.b)
    calc
        _ ≤ ∫⁻ y, ENNReal.ofReal (survival q.b * expenses (ratio q) (y-q.mean)) := by
            apply lintegral_mono
            intro y
            obtain ⟨x,rfl⟩ : ∃ x, y = x+q.mean := ⟨y-q.mean,by ring⟩
            simp only [add_sub_cancel_right]
            exact iSup_le fun a => ENNReal.ofReal_le_ofReal
                (fee_control p hb x a.val a.property)
        _ ≤ _ := by
            rw [← ofReal_integral_eq_lintegral_ofReal i, integral_const_mul,
                integral_sub_right_eq_self]
            · exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left t.2 B.le)
            refine .of_forall fun y => mul_nonneg B.le ?_
            have w : ∀ x, 0 ≤ localFee (ratio q) x := fun x =>
                (mix_pos (by split <;> positivity :
                    0 < ratio q * (if x ≤ 5.5 then (1.12:ℝ) else 1.25)) zero_lt_one T x).le
            exact add_nonneg (add_nonneg (mul_nonneg (by norm_num) (phi_pos _).le)
                (mul_nonneg (by norm_num) (add_nonneg
                    (indicator_nonneg (fun _ _ => (phi_pos _).le) _)
                    (mul_nonneg (by norm_num) (indicator_nonneg (fun _ _ => (phi_pos _).le) _)))))
                (mul_nonneg (sq_nonneg _) (indicator_nonneg (fun _ _ => w _) _))

private def creditInt (R K D : ℝ) :=
    ∫ x in Ioc (3:ℝ) 6, mix (0.998*R) K D x

private theorem credit_point {q : Slice} (p : Eligible q) {K D : ℝ} (hk : 0 < K)
        (hD : gap q ≤ D) (hd : 6.3 ≤ D) {x : ℝ} (hx : x ∈ Ioc (3:ℝ) 6) :
        ENNReal.ofReal (survival q.b * ((gap q-0.08)^2 * mix (0.998*ratio q) K D x)) ≤
            credit q.u (survival q.b*K) (q.history none).range (x+q.mean) := by
    refine le_iInf fun ⟨a,ha⟩ => ENNReal.ofReal_le_ofReal ?_
    obtain ⟨_,b,z,hb,hz,rfl⟩ := ha
    change Point.Local (source.real (Ioo q.a q.b)) q.l q.r q.mean q.variance (x+q.mean) z at hz
    have m := center_bounds p
    have hg : 5.7 ≤ gap q := by unfold gap; linarith only [p.displacement,m.2.1]
    have bp := hb.1.pos
    have bz : b.m ≤ z.m := (hb.1.end_le.trans p.eligible.gap.le).trans hz.left
    have az : (b.add z).m ≤ z.m := by
        rw [Point.add, div_le_iff₀ (add_pos bp hz.pos)]
        linarith only [mul_le_mul_of_nonneg_left bz bp.le]
    have h := drift_upper (L := 3/64) hz (by linarith [hx.1]) (by norm_num) m.2.2.1
        (Anchor.source_Ioo p.eligible.ordered) (by rw [← p.start]; exact m.2.1)
        (by norm_num) m.2.2.2 (by norm_num)
    rw [add_sub_cancel_right] at h
    have j : drift x 0.362 (3/64) 0.0036 ≤ 0.08 := by
        refine (min_le_right _ _).trans ((div_le_iff₀ (exp_pos _)).mpr ?_)
        have e : exp (x*0.362) ≤ 8.78 :=
            (exp_le_exp.mpr (by linarith [hx.2] : x*0.362 ≤ 6*0.362)).trans (by exp_bound)
        norm_num
        linarith [add_one_le_exp (-(0.0036/2))]
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have r := ratio_pos p
    have f := phi_pos x
    have g := phi_pos (x-D)
    have low : survival q.b*(0.998*ratio q*phi x) ≤ (b.add z).p := by
        have a := hz.lower
        rw [add_sub_cancel_right] at a
        have v : 0.998 ≤ exp (-(q.variance/2)) := by
            linarith [m.2.2.2, add_one_le_exp (-(q.variance/2))]
        refine le_trans ?_ (a.trans (le_add_of_nonneg_left bp.le))
        rw [mass_id]
        linarith only [mul_le_mul_of_nonneg_left v
            (by positivity : 0 ≤ survival q.b*ratio q*phi x)]
    have le : phi (x-D) ≤ phi (x+q.mean-q.u) := by
        apply phi_mono
        rw [abs_of_nonpos (by linarith [hx.2] : x-D ≤ 0),abs_le]
        unfold gap at *
        constructor <;> linarith [hx.2]
    refine le_trans ?_ (inward_mono (by positivity) (by positivity)
        low (mul_le_mul_of_nonneg_left le (mul_pos B hk).le)
        (show 0 ≤ gap q-0.08 by linarith) (show gap q-0.08 ≤ q.u-(b.add z).m by
            unfold gap; linarith))
    unfold mix inward
    rw [show survival q.b*(0.998*ratio q*phi x) + survival q.b*K*phi (x-D) =
        survival q.b * (0.998*ratio q*phi x+K*phi (x-D)) by ring, ← div_div]
    rw [show (gap q-0.08)^2 * (survival q.b*(0.998*ratio q*phi x)) *
        (survival q.b*K*phi (x-D)) =
        ((gap q-0.08)^2 * survival q.b * (0.998*ratio q*phi x) * (K*phi (x-D))) *
            survival q.b by ring, mul_div_cancel_right₀ _ B.ne']
    exact le_of_eq (by ring)

private theorem credit_integral {q : Slice} (p : Eligible q) {K D : ℝ} (hk : 0 < K)
        (hD : gap q ≤ D) (hd : 6.3 ≤ D) :
        ENNReal.ofReal (survival q.b * ((gap q-0.08)^2 * creditInt (ratio q) K D)) ≤
            ∫⁻ y, credit q.u (survival q.b*K) (q.history none).range y := by
    let g := (Ioc (3:ℝ) 6).indicator (mix (0.998*ratio q) K D)
    have r := ratio_pos p
    have w : 0 < 0.998*ratio q := by positivity
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have i : Integrable g :=
        ((mix_cont w hk D).integrableOn_Icc.mono_set Ioc_subset_Icc_self).integrable_indicator
            measurableSet_Ioc
    have eq : creditInt (ratio q) K D = ∫ y, g (y-q.mean) := by
        rw [integral_sub_right_eq_self,show g = _ from rfl,integral_indicator measurableSet_Ioc]
        rfl
    rw [eq,← integral_const_mul,← integral_const_mul,
        ofReal_integral_eq_lintegral_ofReal
            (((i.comp_sub_right q.mean).const_mul _).const_mul _)]
    · apply lintegral_mono
      intro y
      obtain ⟨x,rfl⟩ : ∃ x, y = x+q.mean := ⟨y-q.mean,by ring⟩
      simp only [add_sub_cancel_right,g]
      by_cases h : x ∈ Ioc (3:ℝ) 6
      · rw [indicator_of_mem h]
        exact credit_point p hk hD hd h
      · simp [h]
    · exact .of_forall fun _ => mul_nonneg B.le (mul_nonneg (sq_nonneg _)
          (indicator_nonneg (fun _ _ => (mix_pos w hk D _).le) _))

private def movementGain (q : Slice) :=
    (gap q-T)*(2*offset q-2*(Excess.mean q.b-q.b)-(gap q-T))/25

private theorem payment {q : Slice} (p : Eligible q) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25)
        {K D s : ℝ} (hk : 0 < K) (hd : 6.3 ≤ D) (hD : gap q ≤ D) (hs : charge q s) :
        movementGain q + (s-K*q.h) + (gap q-0.08)^2 * creditInt (ratio q) K D ≤
            0.09765+0.000007011*ratio q := by
    let b := q.b
    let z := q.mean+T
    let f := moveAt b (q.u-b)
    let g := moveAt b (z-b)
    have B : 0 < survival q.b := Anchor.source_Ioi _
    have R := ratio_pos p
    have h := p.eligible.risk_nn
    have g0 (x : ℝ) : 0 ≤ g x := by unfold g moveAt; positivity
    have gi : Integrable g (source.restrict (Ioi b)) := (move_int _ _).restrict
    have fi : Integrable f (source.restrict (Ioi b)) := (move_int _ _).restrict
    have gpos : 0 ≤ ∫ x in Ioi b, g x ∂source := integral_nonneg g0
    have e : travel (Ioi b) (Insertion.mk b z z).send =
            ENNReal.ofReal (∫ x in Ioi b, g x ∂source) := by
        rw [ofReal_integral_eq_lintegral_ofReal gi (.of_forall g0)]
        unfold travel
        apply lintegral_congr
        intro x
        simp only [Insertion.send,ite_self,g,moveAt,sub_sub_sub_cancel_right]
    have t := p.eligible.test z z (survival q.b*K) (mul_pos B hk).le
    have a := (add_le_add hs (credit_integral p hk hD hd)).trans
        (t.trans (add_le_add le_rfl (fee_bound p hb)))
    change _ ≤ travel (Ioi b) (Insertion.mk b z z).send +
        ENNReal.ofReal (survival q.b*K)*ENNReal.ofReal q.h + _ at a
    rw [e, ← ENNReal.ofReal_mul (mul_pos B hk).le, ← ENNReal.ofReal_add gpos
        (by positivity),
        ← ENNReal.ofReal_add (add_nonneg gpos (by positivity)) (by positivity)] at a
    have l := (ENNReal.ofReal_le_ofReal_iff (add_nonneg (add_nonneg gpos (by positivity))
        (by positivity))).mp (ENNReal.ofReal_add_le.trans a)
    have diff : (∫ x in Ioi b, f x ∂source) - (∫ x in Ioi b, g x ∂source) =
            survival q.b * movementGain q := by
        have i : Integrable (fun x => x-b) (source.restrict (Ioi b)) :=
            ((moderate_id.sub (moderate_const _)).integrable 0 25).restrict
        rw [← integral_sub fi gi]
        have ident (x : ℝ) : f x-g x =
                (gap q-T)*(2*offset q-(gap q-T))/25 - (2*(gap q-T)/25)*(x-b) := by
            unfold f g moveAt offset gap b z
            ring
        simp_rw [ident]
        rw [integral_sub (integrable_const _) (i.const_mul _),setIntegral_const,smul_eq_mul,
            integral_const_mul,← Excess.physical,Excess.average]
        unfold movementGain b survival
        ring
    apply le_of_mul_le_mul_left _ B
    unfold f b at diff
    change _ + survival q.b * s + _ ≤ (∫ x in Ioi q.b, g x ∂source) + _ + _ at l
    linarith only [diff,l]

private def margin (E : ℕ) : ℝ := E/10000 - 0.1

private theorem test_sound {R K E Z Y L U : ℕ} (hr : 0 < R) (hk : 0 < K)
        (hl : 23347 ≤ L) (hu : valD U ∈ Icc (6.3:ℝ) 10)
        (t : test R K E Z Y L U = true) :
        0.09765 + 0.000007011*(R:ℝ) <
        (valD L-T)*(valD Z-valD Y-(valD L-T))/25 + margin E +
        (valD L-0.08)^2 * creditInt R (valK K) (valD U) := by
    have h : (rhs R Z Y L:ℝ) < lhs R K E Z Y L U := by
        exact_mod_cast (of_decide_eq_true t : rhs R Z Y L < lhs R K E Z Y L U)
    have a := sum_lower hr hk hu 192 le_rfl
    rw [show edge 192 = 6 by norm_num [edge], intervalIntegral.integral_of_le (by norm_num)] at a
    change _ ≤ creditInt R (valK K) (valD U) at a
    have b : (23347:ℝ) ≤ L := by exact_mod_cast hl
    have j : (((L:ℝ)-328)/4096)^2 ≤ (valD L-0.08)^2 := by
        unfold valD
        exact pow_le_pow_left₀ (by linarith) (by linarith) 2
    refine lt_of_lt_of_le ?_ (add_le_add le_rfl (mul_le_mul j a (by positivity) (sq_nonneg _)))
    simp only [rhs,lhs,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,
        Nat.cast_sub (show 328 ≤ L by omega),Nat.cast_ofNat] at h
    unfold valD T margin
    linarith only [h]

/- Interpolate in the mass ratio at a fixed gap interval. Concavity
gives a lower bound on the credit while the fee interpolates exactly. -/
private theorem endpoint {q : Slice} {R K E Z Y L U : ℕ}
        (hr : ratio q ∈ Icc (5600:ℝ) R) (huR : 5600 < R) (hk : 0 < K)
        (hl : 23347 ≤ L) (hu : valD U ∈ Icc (6.3:ℝ) 10)
        (t : test 5600 K E Z Y L U = true) (u : test R K E Z Y L U = true) :
        0.09765 + 0.000007011*ratio q <
        (valD L-T)*(valD Z-valD Y-(valD L-T))/25 + margin E +
        (valD L-0.08)^2 * creditInt (ratio q) (valK K) (valD U) := by
    have r : (5600:ℝ) < R := by exact_mod_cast huR
    have m : 0 < (R:ℝ)-5600 := by linarith
    let a := ((R:ℝ)-ratio q)/(R-5600)
    let b := (ratio q-5600)/((R:ℝ)-5600)
    have pa : 0 ≤ a := div_nonneg (sub_nonneg.mpr hr.2) m.le
    have pb : 0 ≤ b := div_nonneg (sub_nonneg.mpr hr.1) m.le
    have hs : a+b = 1 := by unfold a b; field_simp; ring
    have e : a*5600+b*R = ratio q := by unfold a b; field_simp; ring
    have k : 0 < valK K := by unfold valK; positivity
    have l : 0 < (0.998:ℝ)*5600 := by norm_num
    have v : 0 < 0.998*(R:ℝ) := by linarith
    have w : 0 < 0.998*ratio q := by linarith [hr.1]
    have c : a * creditInt 5600 (valK K) (valD U) + b * creditInt R (valK K) (valD U)
            ≤ creditInt (ratio q) (valK K) (valD U) := by
        have int {x : ℝ} (hx : 0 < x) : Integrable (mix x (valK K) (valD U))
                (volume.restrict (Ioc 3 6)) :=
            ((mix_cont hx k _).integrableOn_Icc.mono_set Ioc_subset_Icc_self).integrable
        have i := (int l).const_mul a
        have j := (int v).const_mul b
        unfold creditInt
        rw [← integral_const_mul,← integral_const_mul,
            ← integral_add i j]
        apply integral_mono (i.add j) (int w)
        exact fun x => mix_chord l v w k pa pb hs (by linarith only [e]) _ x
    have t₀ := test_sound (by decide) hk hl hu t
    have t₁ := test_sound (by omega) hk hl hu u
    simp only [Nat.cast_ofNat] at t₀
    have both := mul_nonneg pa (sub_pos.mpr t₀).le
    have d := mul_le_mul_of_nonneg_left c (sq_nonneg (valD L-0.08))
    have h₀ := congrArg (fun x => x*((valD L-T)*(valD Z-valD Y-(valD L-T))/25 + margin E)) hs
    dsimp only at h₀
    rcases lt_or_eq_of_le pb with pos|zero
    · linarith only [both,mul_pos pos (sub_pos.mpr t₁),d,h₀,hs,e]
    · have : ratio q = 5600 := by
          rw [← zero,zero_mul,add_zero] at e
          rw [← zero,add_zero] at hs
          rw [hs,one_mul] at e
          exact e.symm
      rw [this]
      exact t₀

private theorem exclude {q : Slice} (p : Eligible q) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25)
        {R K E C M L H : ℕ} {us : List ℕ} (cert : rows R K E C M L H us = true)
        (hr : ratio q ≤ R) (hr' : 5600 < R) (hk : 0 < K)
        (hc : charge q (valK K*q.h + margin E))
        (h₁ : valD L ≤ gap q) (h₂ : gap q ≤ valD H)
        (side : (H ≤ 33024 ∧ 2*offset q ≤ valD C + M*gap q) ∨
            (33024 ≤ L ∧ M = 0 ∧ valD C ≤ 2*offset q)) : False := by
    induction us generalizing L with
    | nil => simp [rows] at cert
    | cons U us ih =>
        simp only [rows,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq] at cert
        obtain ⟨⟨⟨⟨l,lu,u,ud⟩,a⟩,b⟩,tail⟩ := cert
        rcases le_or_gt (gap q) (valD U) with gu|gu
        case inr =>
            have cap : ¬H ≤ U := by
                intro g
                exact gu.not_ge (h₂.trans (by unfold valD; gcongr))
            apply ih (tail.resolve_left cap) gu.le
            exact side.imp_right fun z => ⟨z.1.trans lu,z.2⟩
        have D : valD U ∈ Icc (6.3:ℝ) 10 := by
            have i : (25805:ℝ) ≤ U := by exact_mod_cast ud
            have j : (U:ℝ) ≤ 38912 := by exact_mod_cast u
            unfold valD
            constructor <;> linarith
        let Z := C+M*U
        let Y : ℕ := if L < 33024 then 6021 else 6472
        have e := endpoint (q := q) ⟨(ratio_bounds p hb).2.1, hr⟩ hr' hk l D a b
        have k : 0 < valK K := by unfold valK; positivity
        have pay := payment p hb k D.1 gu hc
        have m : (valD L-T)*(valD Z-valD Y-(valD L-T))/25 ≤ movementGain q := by
            have t : 2*offset q-2*(Excess.mean q.b-q.b)-(gap q-T)-(valD L-T) ≥ 0 := by
                have j : q.b-q.c < 73/16 := p.length.2
                have c := (center_bounds p).1
                unfold gap at h₁
                unfold T offset gap
                linarith only [h₁,j,c,(excess hb.1.le).1]
            have x := mul_nonneg (sub_nonneg.mpr h₁) t
            unfold movementGain
            have eq : valD Z = valD C+M*valD U := by
                unfold Z valD
                push_cast
                ring
            unfold Y
            split
            next h =>
                have left : valD L < T := by
                    have i : (L:ℝ) < 33024 := by exact_mod_cast h
                    unfold valD T
                    linarith
                have w : 2*offset q ≤ valD Z := by
                    rcases side with w|w
                    · rw [eq]
                      exact w.2.trans (by gcongr)
                    · omega
                have step : 2*offset q-2*(Excess.mean q.b-q.b) ≤ valD Z-valD 6021 := by
                    norm_num [valD] at w ⊢
                    linarith only [w,excess_low hb]
                linear_combination x/25 +
                    (mul_le_mul_of_nonpos_left step (sub_nonpos.mpr left.le))/25
            next h =>
                have right : T ≤ valD L := by
                    have i : (33024:ℝ) ≤ L := by exact_mod_cast (not_lt.mp h)
                    unfold valD T
                    linarith
                rcases side with w|w
                · have j : valD H ≤ T := by
                      unfold T valD
                      have : (H:ℝ) ≤ 33024 := by exact_mod_cast w.1
                      linarith
                  rw [le_antisymm (h₁.trans (h₂.trans j)) right,
                      le_antisymm (h₂.trans j) (right.trans h₁)]
                  simp
                have step : valD Z-valD 6472 ≤ 2*offset q-2*(Excess.mean q.b-q.b) := by
                    rw [eq,w.2.1, Nat.cast_zero,zero_mul,add_zero]
                    have g : valD 6472 ≥ 1.58 := by norm_num [valD]
                    linarith only [w.2.2,g,(excess hb.1.le).1]
                linear_combination x/25 + (mul_le_mul_of_nonneg_left step (sub_nonneg.mpr right))/25
        have n : 0 ≤ creditInt (ratio q) (valK K) (valD U) := by
            have r := ratio_pos p
            exact integral_nonneg fun _ => (mix_pos (by positivity) k _ _).le
        have j : 0 ≤ valD L-0.08 := by
            have i : (23347:ℝ) ≤ L := by exact_mod_cast l
            unfold valD
            linarith
        have s := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ j (sub_le_sub h₁ le_rfl) 2) n
        change _ < (valD L-T)*(valD Z-valD Y-(valD L-T))/25 + _ + _ at e
        linarith only [s,pay,e,m]

private theorem weaker {q : Slice} {s t : ℝ} (h : charge q s) (ht : t ≤ s) : charge q t :=
    (ENNReal.ofReal_le_ofReal (add_le_add le_rfl
        (mul_le_mul_of_nonneg_left ht
            (show 0 ≤ survival q.b from (Anchor.source_Ioi _).le)))).trans h

private theorem geometry {q : Slice} (p : Eligible q) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25) :
        1.1875 ≤ offset q ∧ offset q ≤ 4.8 ∧ valD 23347 ≤ gap q ∧ gap q ≤ valD 38912 ∧
        3.5^2 ≤ 25*q.price := by
    have h : q.b-q.c < 73/16 := p.length.2
    have m := center_bounds p
    have z : 1.1875 ≤ q.u-q.b := by linarith only [p.displacement,h]
    have r := fifth_compare_price q hb p
    unfold Slice.price at r
    have u : q.u-q.b ≤ 4.8 := by nlinarith only [r,p.eligible.risk_nn,sq_nonneg (q.u-q.b-4.8)]
    refine ⟨z,u,?_,?_,?_⟩
    · norm_num [gap,valD]
      linarith only [p.displacement,m.2.1]
    · norm_num [gap,valD]
      linarith only [u,h,m.1]
    · linarith only [p.floor, pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 61/16-89/512)
          (sub_le_sub p.length.1.le le_rfl) 2]

private theorem cone_half {q : Slice} (p : Eligible q) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25)
        {z h d s : ℝ} (hz : z ≤ offset q) (hh : h ≤ q.h)
        (hd : 0 ≤ d) (a : 2 ≤ z+d) (b : 25*h ≤ d^2+2*z*d)
        (e : s ≤ h/2-0.0632*d-0.0006) :
        charge q (q.h/2+s) := by
    refine weaker (cone_charge hb.1.le p.eligible.risk_nn (geometry p hb).2.2.2.2) ?_
    have u : √(25*q.price) ≤ offset q + d + 7*(q.h-h) := by
        apply sqrt_le_iff.mpr
        refine ⟨by linarith,?_⟩
        change 25*((offset q)^2/25+q.h) ≤ _
        linarith only [b,mul_le_mul_of_nonneg_right hz hd,sq_nonneg (q.h-h),
            mul_le_mul_of_nonneg_right (show 2 ≤ offset q+d by linarith) (sub_nonneg.mpr hh),hh]
    unfold offset at u
    linarith

private theorem risk_charge {q : Slice} (p : Eligible q) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25)
        (hz : 3.1 ≤ offset q) (hh : 0.22 ≤ q.h) :
        charge q (valK 500*q.h + margin 1920) := by
    norm_num [valK,margin]
    rcases le_or_gt q.h 0.24 with h|h
    · exact weaker (smooth_charge hb.1.le hz h (A := 4.8) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) (by norm_num)) (by norm_num; linarith)
    rcases le_or_gt q.h 0.27 with j|j
    · exact weaker (smooth_charge hb.1.le hz j (A := 3.5) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) (by norm_num)) (by norm_num; linarith)
    rcases le_or_gt q.h 0.30 with k|k
    · exact weaker (smooth_charge hb.1.le hz k (A := 2.25) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) (by norm_num)) (by norm_num; linarith)
    rcases le_or_gt q.h 0.33 with l|l
    · exact weaker (smooth_charge hb.1.le hz l (A := 1) (by norm_num) (by norm_num)
          (by norm_num) (by norm_num) (by norm_num)) (by norm_num; linarith)
    exact weaker (cone_half p hb hz l.le (s := 0.092) (d := 1.13)
        (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by linarith)

private theorem floor_bound {q : Slice} (p : Eligible q) {s z : ℝ}
        (hs : s ≤ gap q) (hz : offset q ≤ z) (h₀ : 0 ≤ offset q)
        (hd : 0 ≤ s-z-89/512) :
        (1-0.04081)*(s-z-89/512)^2/25-z^2/25 ≤ q.h := by
    have e : s-z-89/512 ≤ q.b-q.c-89/512 := by
        unfold gap at hs
        unfold offset at hz
        linarith only [hs,hz,(center_bounds p).1]
    have f := p.floor
    change _ ≤ (offset q)^2/25+q.h at f
    linarith only [f,pow_le_pow_left₀ h₀ hz 2,pow_le_pow_left₀ hd e 2]

theorem risk (q : Slice) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25)
        (p : Eligible q) : q.h < 0.22 := by
    by_contra! hh
    obtain ⟨z₀,z₁,lo,hi,_⟩ := geometry p hb
    have r : ratio q ≤ (12700:ℕ) := by norm_num; exact (ratio_bounds p hb).2.2
    rcases le_total 3.1 (offset q) with hz|hz
    · have c := risk_charge p hb hz hh
      rcases le_total (gap q) (valD 33024) with g|g
      · refine exclude p hb riskLeftRows r (by decide) (by decide) c lo g
            (.inl ⟨by decide,?_⟩)
        have a := p.eligible.price_upper
        have b : q.base < 0.21 := p.risk
        have l : q.b-q.c < 73/16 := p.length.2
        have s : q.u-q.b+0.025 ≤ q.b-q.c := by
            unfold Slice.price at a
            unfold offset at z₁
            by_contra! j
            linarith only [a,b,hh,mul_nonneg (sub_nonneg.mpr j.le)
                (show 0 ≤ q.b-q.c+(q.u-q.b) by linarith [p.displacement]),z₁,l]
        norm_num [offset,gap,valD]
        linarith only [s,(center_bounds p).2.1]
      exact exclude p hb riskRightRows r (by decide) (by decide) c g hi
          (.inr ⟨by decide,rfl,by norm_num [valD]; linarith⟩)
    have s : 2*offset q ≤ valD 25396 + (0:ℕ)*gap q := by norm_num [valD]; linarith
    have upper : q.b-q.c < 73/16 := p.length.2
    rcases le_total (gap q) (valD 28672) with g|g
    · refine exclude p hb weakRows r (by decide) (by decide) ?_ lo g (.inl ⟨by decide,s⟩)
      exact weaker (cone_half p hb z₀ hh (s := 0.01) (d := 1.45)
          (by norm_num) (by norm_num) (by norm_num) (by norm_num))
          (by norm_num [valK,margin]; linarith)
    rcases le_total (gap q) (valD 30310) with j|j
    · refine exclude p hb shortRows r (by decide) (by decide) ?_ g j (.inl ⟨by decide,s⟩)
      have z : 2.4375 ≤ offset q := by
          norm_num [gap,valD] at g
          unfold offset
          linarith only [g,upper,(center_bounds p).1]
      exact weaker (cone_half p hb z hh (s := 0.048) (d := 0.95)
          (by norm_num) (by norm_num) (by norm_num) (by norm_num))
          (by norm_num [valK,margin]; linarith)
    have w := floor_bound p j hz (by linarith) (by norm_num [valD])
    have narrow : 0.268 ≤ q.h := by norm_num [valD] at w; linarith
    refine exclude p hb farRows r (by decide) (by decide) ?_ j ?_ (.inl ⟨by decide,s⟩)
    · have z : 2.837 ≤ offset q := by
          norm_num [gap,valD] at j
          unfold offset
          linarith only [j,upper,(center_bounds p).1]
      exact weaker (cone_half p hb z narrow (s := 0.065) (d := 1.01)
          (by norm_num) (by norm_num) (by norm_num) (by norm_num))
          (by norm_num [valK,margin]; linarith)
    norm_num [gap,valD]
    unfold offset at hz
    linarith only [hz,upper,(center_bounds p).1]

private theorem low_clear {q : Slice} (p : Eligible q)
        (hb : q.b ∈ Ioo (31.75:ℝ) 32.25) : 3.1 ≤ offset q := by
    by_contra! z
    obtain ⟨z₀,_,lo,_,a⟩ := geometry p hb
    have h := risk q hb p
    have g : gap q ≤ valD 29696 := by
        by_contra! e
        have t := floor_bound p e.le z.le (by linarith) (by norm_num [valD])
        norm_num [valD] at t
        linarith
    have r : ratio q ≤ (12700:ℕ) := by norm_num; exact (ratio_bounds p hb).2.2
    refine exclude p hb smallRows r (by decide) (by decide) ?_ lo g
        (.inl ⟨by decide,by norm_num [valD]; linarith⟩)
    have u : √(25*q.price) ≤ offset q+1.5 := by
        apply sqrt_le_iff.mpr
        change 0 ≤ offset q + 1.5 ∧ 25*((offset q)^2/25 + q.h) ≤ _
        constructor <;> linarith
    refine weaker (cone_charge hb.1.le p.eligible.risk_nn a) ?_
    unfold offset at u
    norm_num [valK,margin] at u ⊢
    linarith

private theorem light {q : Slice} (p : Eligible q) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25) :
        charge q (valK 1000*q.h + margin 820) := by
    have h : q.h ≤ 0.24 := by linarith [risk q hb p]
    exact weaker (smooth_charge hb.1.le (low_clear p hb) h (A := 4.8)
        (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
        (by norm_num [valK,margin]; linarith)

theorem spacing (q : Slice) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25)
        (p : Eligible q) : 7.5 < q.u-q.c := by
    by_contra! h
    have r : ratio q ≤ (12700:ℕ) := by norm_num; exact (ratio_bounds p hb).2.2
    refine exclude p hb closeRows r (by decide) (by decide) (light p hb)
        (geometry p hb).2.2.1 ?_ (.inl ⟨by decide,?_⟩)
    · norm_num [gap,valD]
      linarith only [h,(center_bounds p).1]
    · norm_num [offset,valD]
      linarith only [h,p.length.1]

theorem outgoing (q : Slice) (hb : q.b ∈ Ioo (31.75:ℝ) 32.25)
        (p : Eligible q) : q.u-q.b ∈ Ioo (53/16:ℝ) (73/16) := by
    have r : ratio q ≤ (12700:ℕ) := by norm_num; exact (ratio_bounds p hb).2.2
    obtain ⟨z₀,_,lo,hi,a⟩ := geometry p hb
    constructor
    · by_contra! z
      have g : gap q ≤ valD 31293 := by
          by_contra! w
          have t := floor_bound p w.le (z := 53/16) z (by linarith) (by norm_num [valD])
          norm_num [valD] at t
          linarith [risk q hb p]
      exact exclude p hb lowRows r (by decide) (by decide) (light p hb)
          lo g (.inl ⟨by decide,by norm_num [offset,valD]; linarith⟩)
    by_contra! z
    have c : charge q (valK 825*q.h + margin 994) := by
        have h := p.eligible.risk_nn
        have t : √(25*q.price) ≤ q.u-q.b+2.75*q.h := by
            apply sqrt_le_iff.mpr
            rw [Slice.price]
            constructor
            · linarith
            · linarith only [h,mul_le_mul_of_nonneg_right z h,sq_nonneg q.h]
        refine weaker (cone_charge hb.1.le h a) ?_
        norm_num [valK,margin] at t ⊢
        linarith
    have g : valD 34112 ≤ gap q := by
        norm_num [valD,gap]
        linarith only [p.length.1,(center_bounds p).2.1,z]
    have b : valD 37376 ≤ 2*offset q := by norm_num [valD,offset]; linarith
    have j : q.c-q.a < 3.8125 := p.offset.2
    rcases le_total (gap q) (valD 34243) with u|u
    · refine exclude p hb upperARows ?_ (by decide) (by decide) c g u (.inr ⟨by decide,rfl,b⟩)
      apply ratio_short p (d := 7.657)
      · norm_num [valD,gap] at u
        linarith only [u,z,j,(center_bounds p).2.1]
      · have e : exp (7.657*(48.5+7.657)/50) ≤ 5440 := by exp_bound
        norm_num at e ⊢
        linarith
    rcases le_total (gap q) (valD 34939) with w|w
    · refine exclude p hb upperBRows ?_ (by decide) (by decide) c u w (.inr ⟨by decide,rfl,b⟩)
      apply ratio_short p (d := 7.828)
      · norm_num [valD,gap] at w
        linarith only [w,z,j,(center_bounds p).2.1]
      · have e : exp (7.828*(48.5+7.828)/50) ≤ 6760 := by exp_bound
        norm_num at e ⊢
        linarith
    exact exclude p hb upperCRows r (by decide) (by decide) c w hi (.inr ⟨by decide,rfl,b⟩)

end

end Witsenhausen.Anchor.Discharge.FifthCompareRest
