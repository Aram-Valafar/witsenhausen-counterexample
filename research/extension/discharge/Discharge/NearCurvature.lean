import Discharge.Crest
import Discharge.Phi
import Discharge.Fix
import Discharge.Gaussian

/-! `WindowCells.curvature`: the receiver window test near the tail mean.

For `t = x+e`, `y = x+z` and `c = z²-1`,
`expression z e - 0.966 = 1.034 + 4zx + cx² - 2g` with `g = (2z+cx)t - ct²/2`.
The first part integrates to `1.034` against the noise. The window bounds `t` above
through its tail test and below, when the old source is far, through the leak of the
old density. On each noise cell `g` is then at most a one-sided quadratic maximum,
checked in fixed point by the kernel; beyond six deviations the vertex suffices. -/

namespace Witsenhausen.Anchor.Discharge.NearCurvature

open MeasureTheory ProbabilityTheory Real Set Filter
open scoped ENNReal Topology
open Fix Excess

set_option maxHeartbeats 1200000

/-- Integrate a minorant in coordinates t = b * (z - a). Multiplying the
score by its density first keeps the numerical problem well scaled. -/
private theorem positive {S : ℝ → ℝ → Prop} {a b r : ℝ} (hb : 0 < b) (hr : 0 < r)
        {f : ℝ → ℝ} (p : 0 < ∫ t, f t)
        (lower : ∀ z x, S z x → r * f (b*(z-a)) ≤ phi z * x) : PositiveTest S := by
    let g := fun z => r * f (b*(z-a)) / phi z
    have hg : 0 < ∫ z, g z ∂noise := by
        rw [integral_gaussianReal_eq_integral_smul one_ne_zero]
        have e : (fun z => gaussianPDFReal 0 1 z • g z) = fun z => r * f (b*(z-a)) := by
            funext z
            change phi z * (_ / phi z) = _
            exact mul_div_cancel₀ _ (phi_pos _).ne'
        rw [e, integral_const_mul, integral_sub_right_eq_self (fun z => f (b*z)),
            Measure.integral_comp_mul_left f, smul_eq_mul]
        positivity
    have ig : Integrable g noise := by
        by_contra e
        exact hg.ne' (integral_undef e)
    have h (z x : ℝ) (hx : S z x) : g z ≤ x :=
        (div_le_iff₀' (phi_pos _)).mpr (lower _ _ hx)
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part ig, sub_pos] at hg
    have pos := (ENNReal.toReal_lt_toReal ig.neg.lintegral_lt_top.ne
        ig.lintegral_lt_top.ne).mp hg
    exact lt_of_le_of_lt (lintegral_mono fun z => iSup_le fun x =>
        ENNReal.ofReal_le_ofReal (neg_le_neg (h z _ x.property)))
        (pos.trans_le (lintegral_mono fun z => le_iInf fun x =>
            ENNReal.ofReal_le_ofReal (h z _ x.property)))

private theorem scaled (a b : ℤ) : val (a*b) = a*val b := by
    unfold val
    push_cast
    ring

private def total (v : ℤ → ℤ) (i : ℤ) : ℕ → ℤ
    | 0 => 0
    | n+1 => total v i n + v (i+n)

/-- The cells are open on the left and closed on the right. -/
private theorem panels (v : ℤ → ℤ) (i : ℤ) (n : ℕ) {δ : ℝ} (hd : 0 < δ) :
        ∃ f : ℝ → ℝ, Accounts volume f (δ * val (total v i n)) ∧
        (∀ t, t ∉ Ioc (i*δ) ((i+n)*δ) → f t = 0) ∧
        ∀ t ∈ Ioc (i*δ) ((i+n)*δ), ∃ j : ℤ, t ∈ Ioc (j*δ) ((j+1)*δ) ∧
            i ≤ j ∧ j < i + n ∧ f t = val (v j) := by
    induction n with
    | zero =>
        refine ⟨0, ⟨integrable_zero _ _ _, by simp [total,val]⟩, by simp, ?_⟩
        simp
    | succ n ih =>
        obtain ⟨f, h, out, inside⟩ := ih
        let j := i + n
        let g := (Ioc ((j:ℝ)*δ) ((j+1)*δ)).indicator (fun _ => val (v j))
        have hj : (j:ℝ) = i+(n:ℝ) := by unfold j; push_cast; rfl
        have w : Accounts volume g (δ * val (v j)) := by
            constructor
            · exact (integrable_indicator_iff measurableSet_Ioc).mpr
                  (integrableOn_const measure_Ioc_lt_top.ne)
            · unfold g
              rw [integral_indicator measurableSet_Ioc,
                  setIntegral_const, smul_eq_mul, Real.volume_real_Ioc,
                  show ((j:ℝ)+1)*δ-j*δ = δ by ring, max_eq_left hd.le]
        refine ⟨fun t => f t + g t, ?_, ?_, ?_⟩
        · rw [total, val_add, mul_add]
          exact h.add w
        · intro t ht
          simp only [mem_Ioc, Nat.cast_succ] at ht
          have neg : t ∉ Ioc (i*δ) (((i:ℝ)+n)*δ) :=
              fun a => ht ⟨a.1, by linarith [a.2]⟩
          have neg' : t ∉ Ioc ((j:ℝ)*δ) ((j+1)*δ) := by
              rw [hj]
              intro a
              exact ht ⟨by nlinarith [a.1, Nat.cast_nonneg (α := ℝ) n], by linarith [a.2]⟩
          dsimp only [g]
          rw [out t neg, indicator_of_notMem neg', zero_add]
        · rintro t ⟨ht,hu⟩
          push_cast at hu
          by_cases h₁ : t ≤ j*δ
          · obtain ⟨k,hk,l,u,m⟩ := inside t ⟨ht, by rwa [← hj]⟩
            refine ⟨k,hk,l,by omega,?_⟩
            dsimp only [g]
            rw [indicator_of_notMem (s := Ioc ((j:ℝ)*δ) ((j+1)*δ)) (a := t)
                (fun a => h₁.not_gt a.1), add_zero, m]
          have tmem : t ∈ Ioc ((j:ℝ)*δ) ((j+1)*δ) :=
              ⟨lt_of_not_ge h₁, by rw [hj, add_assoc]; exact hu⟩
          refine ⟨j,tmem,by omega,by omega,?_⟩
          dsimp only [g]
          rw [out t (fun a => h₁ (by rw [hj]; exact a.2)), zero_add, indicator_of_mem tmem]


private theorem vzero : val 0 = 0 := by simp [val]

private theorem val_max (a b : ℤ) : val (max a b) = max (val a) (val b) := by
    rcases le_total a b with h | h
    · rw [max_eq_right h, max_eq_right (val_le h)]
    · rw [max_eq_left h, max_eq_left (val_le h)]

private theorem val_min (a b : ℤ) : val (min a b) = min (val a) (val b) := by
    rcases le_total a b with h | h
    · rw [min_eq_left h, min_eq_left (val_le h)]
    · rw [min_eq_right h, min_eq_right (val_le h)]

private theorem val_two (a : ℤ) : val (2*a) = 2*val a := by unfold val; push_cast; ring

private theorem half_le (a : ℤ) : val (a/2) ≤ val a/2 := by
    have h := val_ediv_le a (by norm_num : (0:ℤ) < 2)
    push_cast at h
    exact h

private theorem le_half (a : ℤ) : val a/2 ≤ val (-((-a)/2)) := by
    have h := le_val_ediv_up a (by norm_num : (0:ℤ) < 2)
    push_cast at h
    exact h

/-! ### Window bounds -/

/-- Density ratio for a displacement `d` from the tail mean. -/
private noncomputable def R (y d : ℝ) := exp (y*d - d^2/2)

private theorem R_pos (y d : ℝ) : 0 < R y d := exp_pos _

private theorem R_lower (y d : ℝ) : 1 + (y*d - d^2/2) ≤ R y d := by
    unfold R
    linarith [add_one_le_exp (y*d - d^2/2)]

private theorem ratio (y d : ℝ) : phi (y-d) = phi y * R y d := by
    rw [phi_exp (y-d), phi_exp y, R, mul_assoc, ← exp_add]
    congr 2
    ring

private theorem weighted (y t d : ℝ) : 1/phi y * residual y t d = (d-t) * R y d := by
    have p := (phi_pos y).ne'
    rw [Excess.residual, ratio]
    calc 1/phi y * ((d-t) * (phi y * R y d)) = (d-t) * R y d * (phi y / phi y) := by ring
        _ = (d-t) * R y d := by rw [div_self p, mul_one]

private theorem weighted_neg (y t d : ℝ) : -1/phi y * residual y t d = (t-d) * R y d := by
    have p := (phi_pos y).ne'
    rw [Excess.residual, ratio]
    calc -1/phi y * ((d-t) * (phi y * R y d)) = (t-d) * R y d * (phi y / phi y) := by ring
        _ = (t-d) * R y d := by rw [div_self p, mul_one]


private theorem peak (x : ℝ) : |x| * exp (-(x^2/2)) ≤ 0.607 := by
    have h : |x| ≤ exp ((x^2-1)/2) := by
        nlinarith [sq_abs x,sq_nonneg (|x|-1),add_one_le_exp ((x^2-1)/2)]
    refine (mul_le_mul_of_nonneg_right h (exp_pos _).le).trans ?_
    rw [← exp_add,show (x^2-1)/2 + -(x^2/2) = -0.5 by ring]
    exp_bound

private theorem lip (y d : ℝ) : |d * R y d - d| ≤ 0.607 * exp (y^2/2) * d^2 := by
    have h : |phi (y-d) - phi y| ≤ phi 0 * 0.607 * |d| := by
        have m := Convex.norm_image_sub_le_of_norm_hasDerivWithin_le
            (f := phi) (f' := fun x => -(x*phi x)) (C := phi 0 * 0.607)
            (fun x _ => (hasDerivAt_phi x).hasDerivWithinAt) (fun x _ => by
                rw [Real.norm_eq_abs,abs_neg,abs_mul,abs_of_pos (phi_pos x),phi_exp x,
                    mul_left_comm]
                exact mul_le_mul_of_nonneg_left (peak _) (phi_pos _).le)
            (convex_univ (𝕜 := ℝ)) (mem_univ y) (mem_univ (y-d))
        rwa [Real.norm_eq_abs,Real.norm_eq_abs,sub_right_comm,sub_self,zero_sub,abs_neg] at m
    have p := phi_pos y
    apply le_of_mul_le_mul_left _ p
    conv_lhs => rw [← abs_of_pos p, ← abs_mul]
    rw [phi_shift (y-d) y, show (y^2-(y-d)^2)/2 = y*d-d^2/2 by ring,
        phi_shift 0 y, zero_pow (by decide : 2 ≠ 0), sub_zero] at h
    have t := mul_le_mul_of_nonneg_left h (abs_nonneg d)
    rw [← abs_mul,show d*(phi y*exp (y*d-d^2/2)-phi y) = phi y*(d*R y d-d) by
        unfold R; ring] at t
    convert t using 1
    rw [← sq_abs d] 
    ring

private theorem chord {x u : ℝ} (hx : 0 ≤ x) (hu : x ≤ 1) :
        exp (u*x) ≤ 1+x*(exp u-1) := by
    have a := convexOn_exp.2 (mem_univ 0) (mem_univ u)
        (sub_nonneg.mpr hu) hx (show 1-x+x = 1 by ring)
    rw [smul_eq_mul,smul_eq_mul,smul_eq_mul,smul_eq_mul,mul_zero,zero_add,exp_zero] at a
    rw [mul_comm u]
    linarith

private theorem right_gain {y d : ℝ} (hd : -0.375 ≤ d) :
        d*R y d - d ≤ max (exp (max y 0)-1) (max y 0+0.1875)*d^2 +
            (max y 0+1)*exp (y^2/2)*bad d := by
    have l : 0 ≤ max y 0 := le_max_right _ _
    have ly : y ≤ max y 0 := le_max_left _ _
    have k1 := le_max_left (exp (max y 0)-1) (max y 0+0.1875)
    have k2 := le_max_right (exp (max y 0)-1) (max y 0+0.1875)
    by_cases h : 1 ≤ d
    · rw [bad, indicator_of_mem (mem_Ici.mpr h), mul_one]
      have r : d * exp (-((y-d)^2/2)) ≤ max y 0+1 := by
          have e : exp (-((y-d)^2/2)) ≤ 1 := exp_le_one_iff.mpr (by nlinarith [sq_nonneg (y-d)])
          have p := peak (y-d)
          have a : d ≤ max y 0 + |y-d| := by linarith [neg_le_abs (y-d)]
          have ep := exp_pos (-((y-d)^2/2))
          nlinarith [mul_le_mul_of_nonneg_right a ep.le, mul_le_mul_of_nonneg_left e l]
      rw [R, show y*d-d^2/2 = -((y-d)^2/2)+y^2/2 by ring, exp_add]
      nlinarith [mul_le_mul_of_nonneg_right r (exp_pos (y^2/2)).le,
          mul_nonneg (show (0:ℝ) ≤ max (exp (max y 0)-1) (max y 0+0.1875) by linarith)
              (sq_nonneg d)]
    rw [bad, indicator_of_notMem (mt mem_Ici.mp h), mul_zero, add_zero]
    rcases le_total 0 d with p | p
    · have u : R y d ≤ 1 + d*(exp (max y 0)-1) := by
          refine (exp_le_exp.mpr ?_).trans (chord p (not_le.mp h).le)
          nlinarith [mul_le_mul_of_nonneg_right ly p]
      nlinarith [mul_le_mul_of_nonneg_left u p, mul_le_mul_of_nonneg_right k1 (sq_nonneg d)]
    · have m := R_lower y d
      nlinarith [mul_le_mul_of_nonpos_left m p, mul_le_mul_of_nonneg_right k2 (sq_nonneg d),
          mul_le_mul_of_nonneg_right ly (sq_nonneg d),
          mul_le_mul_of_nonneg_right (show -d/2 ≤ 0.1875 by linarith) (sq_nonneg d)]


/-- Upper bound on `t ≥ 0` from the tail test with multiplier `1/φ(y)`. -/
private theorem right_opt {y t v p K M c : ℝ} (ht : 0 ≤ t)
        (gain : ∀ d, -c ≤ d → d * R y d - d ≤ K*d^2 + M*bad d)
        (W : ∀ (w A B C D k : ℝ), 0 ≤ k →
            (∀ d ≤ -6-c, phi 1.8*(w*residual y t d) ≤ k*phi (-c-1.8-d)) →
            (∀ d ≥ -c, w*residual y t d ≤ quadratic A B C D d) →
            0 ≤ k+(A+C*v+D*p)) (hc : 0 ≤ c) :
        0 ≤ -t + (K + t/2)*v + M*p := by
    have h := W (1/phi y) (-t) (1-t*y) (K+t/2) M 0 le_rfl (fun d hd => by
        rw [weighted, zero_mul]
        exact mul_nonpos_of_nonneg_of_nonpos (phi_pos _).le
            (mul_nonpos_of_nonpos_of_nonneg (by linarith) (R_pos y d).le)) (fun d hd => by
        rw [weighted, quadratic]
        have g := gain d hd
        have l := mul_le_mul_of_nonneg_left (R_lower y d) ht
        nlinarith [g, l])
    linarith

/-- Lower bound on `t ≤ 0` with multiplier `-1/φ(y)`; the old source is charged by `k`. -/
private theorem left_opt {y t v p K k c : ℝ} (ht : t ≤ 0) (hk : 0 ≤ k)
        (gain : ∀ d, -c ≤ d → d - d * R y d ≤ K*d^2)
        (old : ∀ d ≤ -6-c, phi 1.8*((t-d)*R y d) ≤ k*phi (-c-1.8-d))
        (W : ∀ (w A B C D k : ℝ), 0 ≤ k →
            (∀ d ≤ -6-c, phi 1.8*(w*residual y t d) ≤ k*phi (-c-1.8-d)) →
            (∀ d ≥ -c, w*residual y t d ≤ quadratic A B C D d) →
            0 ≤ k+(A+C*v+D*p)) :
        0 ≤ k + (t + (K - t/2)*v) := by
    have h := W (-1/phi y) t (t*y-1) (K-t/2) 0 k hk (fun d hd => by
        rw [weighted_neg]
        exact old d hd) (fun d hd => by
        rw [weighted_neg, quadratic]
        have g := gain d hd
        have l := mul_le_mul_of_nonpos_left (R_lower y d) ht
        nlinarith [g, l])
    linarith

private noncomputable def E (c y : ℝ) := -1.62 + (c+1.8)^2/2 - (6+c)*(y+c+1.8)

/-- The old density sits at least `6+c` below the tail mean. -/
private theorem leak {y t c : ℝ} (ht : t ≤ 0) (hc : 0 ≤ c) (hl : 1/6 ≤ y+c+1.8) :
        ∀ d ≤ -6-c, phi 1.8*((t-d)*R y d) ≤ (6+c)*exp (E c y)*phi (-c-1.8-d) := by
    intro d hd
    have key : phi 1.8 * R y d =
            exp (-1.62 + (c+1.8)^2/2 + d*(y+c+1.8)) * phi (-c-1.8-d) := by
        have l : phi 1.8 * R y d = phi 0 * exp (-((1.8:ℝ)^2/2) + (y*d - d^2/2)) := by
            rw [phi_exp 1.8, R, mul_assoc, ← exp_add]
        have r : exp (-1.62 + (c+1.8)^2/2 + d*(y+c+1.8)) * phi (-c-1.8-d) =
                phi 0 * exp (-((-c-1.8-d)^2/2) + (-1.62 + (c+1.8)^2/2 + d*(y+c+1.8))) := by
            rw [phi_exp (-c-1.8-d), mul_comm, mul_assoc, ← exp_add]
        rw [l, r]
        congr 2
        ring
    have s0 : 6 + c ≤ -d := by linarith
    have Lp : 1 ≤ (6+c)*(y+c+1.8) := by nlinarith
    have mono : -d * exp (d*(y+c+1.8)) ≤ (6+c)*exp (-(6+c)*(y+c+1.8)) := by
        have e := mul_le_mul_of_nonneg_left (add_one_le_exp ((-d-(6+c))*(y+c+1.8)))
            (by linarith : (0:ℝ) ≤ 6+c)
        have m : -d ≤ (6+c)*exp ((-d-(6+c))*(y+c+1.8)) := by
            nlinarith [mul_nonneg (sub_nonneg.mpr s0) (sub_nonneg.mpr Lp)]
        calc -d * exp (d*(y+c+1.8))
                ≤ (6+c)*exp ((-d-(6+c))*(y+c+1.8)) * exp (d*(y+c+1.8)) :=
                    mul_le_mul_of_nonneg_right m (exp_pos _).le
            _ = (6+c)*exp (-(6+c)*(y+c+1.8)) := by
                rw [mul_assoc, ← exp_add]
                congr 2
                ring
    have ph := (phi_pos (-c-1.8-d)).le
    have ea := exp_pos (-1.62 + (c+1.8)^2/2)
    calc phi 1.8*((t-d)*R y d)
            = (t-d) * exp (-1.62 + (c+1.8)^2/2 + d*(y+c+1.8)) * phi (-c-1.8-d) := by
                rw [mul_assoc (t-d), ← key]
                ring
        _ ≤ -d * exp (-1.62 + (c+1.8)^2/2 + d*(y+c+1.8)) * phi (-c-1.8-d) :=
                mul_le_mul_of_nonneg_right
                    (mul_le_mul_of_nonneg_right (by linarith) (exp_pos _).le) ph
        _ = exp (-1.62 + (c+1.8)^2/2) * (-d * exp (d*(y+c+1.8))) * phi (-c-1.8-d) := by
                rw [exp_add]
                ring
        _ ≤ exp (-1.62 + (c+1.8)^2/2) * ((6+c)*exp (-(6+c)*(y+c+1.8))) * phi (-c-1.8-d) :=
                mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left mono ea.le) ph
        _ = (6+c)*exp (E c y)*phi (-c-1.8-d) := by
                rw [show E c y = (-1.62 + (c+1.8)^2/2) + (-(6+c)*(y+c+1.8)) by unfold E; ring,
                    exp_add (-1.62 + (c+1.8)^2/2) (-(6+c)*(y+c+1.8))]
                ring

/-- What the window says about `t = x+e`, with `y = x+z`. -/
private theorem bounds {x z e : ℝ} (W : Excess.Window x z e) :
        ∃ c ∈ Icc (0:ℝ) 0.375, -c ≤ x ∧
        (0 ≤ x+e → (x+e)*0.979 ≤ 0.042*(0.607*exp ((x+z)^2/2)) ∧
            (x+e)*0.979 ≤ 0.042*max (exp (max (x+z) 0)-1) (max (x+z) 0+0.1875) +
                0.0007*((max (x+z) 0+1)*exp ((x+z)^2/2))) ∧
        (x+e ≤ 0 → 1/6 ≤ x+z+c+1.8 →
            -(x+e)*0.979 ≤ (6+c)*exp (E c (x+z)) + 0.042*(0.607*exp ((x+z)^2/2))) := by
    obtain ⟨c, hc, hx, v, hv, p, hp, W⟩ := W
    have K0 : 0 ≤ 0.607*exp ((x+z)^2/2) := by positivity
    refine ⟨c, hc, hx, fun ht => ⟨?_, ?_⟩, fun ht hl => ?_⟩
    · have h := right_opt (y := x+z) (t := x+e) (v := v) (p := p)
          (K := 0.607*exp ((x+z)^2/2)) (M := 0) (c := c) ht (fun d _ => by
              have := lip (x+z) d
              rw [zero_mul, add_zero]
              linarith [le_abs_self (d * R (x+z) d - d)]) W hc.1
      nlinarith [mul_le_mul_of_nonneg_left hv.2 K0, mul_le_mul_of_nonneg_left hv.2 ht]
    · have m0 : 0 ≤ max (x+z) 0 := le_max_right _ _
      have K1 : 0 ≤ max (exp (max (x+z) 0)-1) (max (x+z) 0+0.1875) :=
          le_trans (by linarith) (le_max_right _ _)
      have M0 : 0 ≤ (max (x+z) 0+1)*exp ((x+z)^2/2) :=
          mul_nonneg (by linarith) (exp_pos _).le
      have h := right_opt (y := x+z) (t := x+e) (v := v) (p := p)
          (K := max (exp (max (x+z) 0)-1) (max (x+z) 0+0.1875))
          (M := (max (x+z) 0+1)*exp ((x+z)^2/2))
          (c := c) ht (fun d hd => right_gain (by linarith [hc.2])) W hc.1
      nlinarith [mul_le_mul_of_nonneg_left hv.2 K1, mul_le_mul_of_nonneg_left hv.2 ht,
          mul_le_mul_of_nonneg_left hp.2 M0]
    · have k0 : 0 ≤ (6+c)*exp (E c (x+z)) :=
          mul_nonneg (by linarith [hc.1]) (exp_pos _).le
      have h := left_opt (y := x+z) (t := x+e) (v := v) (p := p)
          (K := 0.607*exp ((x+z)^2/2)) (k := (6+c)*exp (E c (x+z))) (c := c) ht k0
          (fun d _ => by
              have := lip (x+z) d
              linarith [neg_abs_le (d * R (x+z) d - d)])
          (leak ht hc.1 (by linarith)) W
      nlinarith [mul_le_mul_of_nonneg_left hv.2 K0, mul_le_mul_of_nonpos_left hv.2 ht]

/-- The leak at the actual cut is at most the leak at the smallest admissible cut. -/
private theorem kmono {c₀ y m l : ℝ} (hm : 0 ≤ m) (hc : m ≤ c₀) (hy : l ≤ y)
        (hl : 1/6 ≤ l+m+1.8) :
        (6+c₀)*exp (E c₀ y) ≤ (6+m)*exp (E m l) := by
    have a : 6 + c₀ ≤ (6+m)*exp ((c₀-m)/6) := by
        have := mul_le_mul_of_nonneg_left (add_one_le_exp ((c₀-m)/6))
            (by linarith : (0:ℝ) ≤ 6+m)
        nlinarith [mul_nonneg (sub_nonneg.mpr hc) hm]
    have b : E c₀ y + (c₀-m)/6 ≤ E m l := by
        unfold E
        nlinarith [mul_nonneg (sub_nonneg.mpr hc) (show 0 ≤ (c₀+m)/2+6+y-1/6 by linarith),
            mul_nonneg (show 0 ≤ 6+m by linarith) (sub_nonneg.mpr hy)]
    calc (6+c₀)*exp (E c₀ y) ≤ (6+m)*exp ((c₀-m)/6)*exp (E c₀ y) :=
            mul_le_mul_of_nonneg_right a (exp_pos _).le
        _ = (6+m)*exp (E c₀ y + (c₀-m)/6) := by
            rw [mul_assoc, ← exp_add, add_comm ((c₀-m)/6)]
        _ ≤ (6+m)*exp (E m l) := mul_le_mul_of_nonneg_left (exp_le_exp.mpr b) (by linarith)

/-- Beyond six standard deviations the unconstrained quadratic suffices. -/
private theorem tail_le {z x t : ℝ} (hz : 6 ≤ |z|) (hx : |x| ≤ 1) :
        2*phi z*((2*z+(z^2-1)*x)*t-(z^2-1)*t^2/2) ≤ exp (-1.9*|z|) := by
    set a := |z| with ha
    have z2 : z^2 = a^2 := (sq_abs z).symm
    have c35 : 35 ≤ z^2-1 := by nlinarith
    have hB : |2*z+(z^2-1)*x| ≤ 2*a+(z^2-1) := by
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2),
            abs_of_pos (by linarith : (0:ℝ) < z^2-1)]
        nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ z^2-1) (sub_nonneg.mpr hx)]
    have g2 : 2*((2*z+(z^2-1)*x)*t-(z^2-1)*t^2/2) ≤ a^2+4*a+3.2 := by
        have s : 2*(z^2-1)*((2*z+(z^2-1)*x)*t-(z^2-1)*t^2/2) ≤ (2*z+(z^2-1)*x)^2 := by
            nlinarith [sq_nonneg ((2*z+(z^2-1)*x)-(z^2-1)*t)]
        have b2 : (2*z+(z^2-1)*x)^2 ≤ (2*a+(z^2-1))^2 := by
            rw [← sq_abs]
            exact pow_le_pow_left₀ (abs_nonneg _) hB 2
        have q : (2*a+(z^2-1))^2 ≤ (z^2-1)*(a^2+4*a+3.2) := by
            rw [z2] at c35 ⊢
            nlinarith
        have c0 : 0 < z^2-1 := by linarith
        refine le_of_mul_le_mul_left ?_ c0
        nlinarith [s, b2, q]
    have p := phi_exp z
    have p0 := phi_zero_lt
    have a6 : 6 ≤ a := hz
    have u0 : 6.6 ≤ a^2/2-1.9*a := by
        nlinarith [mul_nonneg (sub_nonneg.mpr a6) (by linarith : (0:ℝ) ≤ a/2+1.1)]
    have qe := Real.quadratic_le_exp_of_nonneg (show 0 ≤ a^2/2-1.9*a by linarith)
    have big : 0.4*(a^2+4*a+3.2) ≤ exp (a^2/2-1.9*a) := by
        nlinarith [mul_nonneg (show 0 ≤ a^2/2-1.9*a-6.6 by linarith)
            (show 0 ≤ a^2/2-1.9*a by linarith),
            mul_nonneg (sub_nonneg.mpr a6) (by linarith : (0:ℝ) ≤ a)]
    have e : exp (-(z^2/2)) * exp (a^2/2-1.9*a) = exp (-1.9*a) := by
        rw [← exp_add, z2]
        congr 1
        ring
    have pz : 0 ≤ phi z := (phi_pos z).le
    have ez := exp_pos (-(z^2/2))
    calc 2*phi z*((2*z+(z^2-1)*x)*t-(z^2-1)*t^2/2)
            = phi z*(2*((2*z+(z^2-1)*x)*t-(z^2-1)*t^2/2)) := by ring
        _ ≤ phi z*(a^2+4*a+3.2) := mul_le_mul_of_nonneg_left g2 pz
        _ ≤ 0.4*exp (-(z^2/2))*(a^2+4*a+3.2) := by
            rw [p]
            apply mul_le_mul_of_nonneg_right _ (by nlinarith)
            exact mul_le_mul_of_nonneg_right (by linarith) ez.le
        _ = exp (-(z^2/2))*(0.4*(a^2+4*a+3.2)) := by ring
        _ ≤ exp (-(z^2/2))*exp (a^2/2-1.9*a) := mul_le_mul_of_nonneg_left big ez.le
        _ = exp (-1.9*a) := e


/-! ### Cells

Fixed-point numbers carry 40 fractional bits. A segment holds `x ∈ [xl, xr]` and the
noise cells `(i u, (i+1) u]` for `lo ≤ i < lo + cnt`. -/

private def Vu : ℤ := 46179488367
private def Pu : ℤ := 769658140
private def Ku : ℤ := 667403558061
private def Qd : ℤ := 1076421883592
private def PU : ℤ := 438641676771

private structure Seg where
    xl : ℤ
    xr : ℤ
    u : ℤ
    lo : ℤ
    cnt : ℕ

/-- Upper bound of `B s - c s²/2` over `s ∈ [0, D]`. -/
private def lossUp (D B c : ℤ) : ℤ :=
    if 0 < c then
        if B ≤ 0 then 0
        else if mulUp c D ≤ B then max 0 (mulUp B D - mulDn c (mulDn D D) / 2)
        else divUp (mulUp B B) (2*c)
    else max 0 (mulUp B D - mulDn c (mulUp D D) / 2)

/-- Upper bound of `B s - c s²/2` over `s ≥ 0`, for `c > 0`. -/
private def vertexUp (B c : ℤ) : ℤ := if B ≤ 0 then 0 else divUp (mulUp B B) (2*c)

private theorem vertex_le {B c : ℤ} (hc : 0 < c) {s : ℝ} (hs : 0 ≤ s) :
        val B * s - val c * s^2/2 ≤ val (vertexUp B c) := by
    have cp := val_pos hc
    unfold vertexUp
    split_ifs with h
    · rw [vzero]
      have := val_le h
      rw [vzero] at this
      nlinarith [sq_nonneg s, mul_nonpos_of_nonpos_of_nonneg this hs]
    · have two : (0:ℤ) < 2*c := by omega
      have v := le_divUp (mulUp B B) two
      rw [val_two] at v
      have w : val B * val B ≤ val (mulUp B B) := le_mulUp B B
      have q : val B * s - val c * s^2/2 ≤ val B * val B / (2 * val c) := by
          rw [le_div_iff₀ (by positivity)]
          nlinarith [sq_nonneg (val B - val c * s)]
      exact q.trans ((div_le_div_of_nonneg_right w (by positivity)).trans v)

private theorem loss_le {D B c : ℤ} {s : ℝ} (hs : 0 ≤ s) (hD : s ≤ val D) :
        val B * s - val c * s^2/2 ≤ val (lossUp D B c) := by
    have d0 : 0 ≤ val D := hs.trans hD
    unfold lossUp
    split_ifs with h1 h2 h3
    · rw [vzero]
      have b0 := val_le h2
      rw [vzero] at b0
      have := val_pos h1
      nlinarith [sq_nonneg s, mul_nonpos_of_nonpos_of_nonneg b0 hs]
    · have cp := val_pos h1
      have m := (le_mulUp c D).trans (val_le h3)
      have q : 0 ≤ val B - val c*(val D + s)/2 := by
          nlinarith [mul_le_mul_of_nonneg_left hD cp.le]
      have a : val B * s - val c * s^2/2 ≤ val B * val D - val c * val D^2/2 := by
          nlinarith [mul_nonneg (sub_nonneg.mpr hD) q]
      have b := half_le (mulDn c (mulDn D D))
      have e : val (mulDn c (mulDn D D)) ≤ val c * val D^2 := by
          refine (mulDn_le _ _).trans ?_
          rw [sq]
          exact mul_le_mul_of_nonneg_left (mulDn_le D D) cp.le
      rw [val_max, vzero, val_sub]
      refine le_max_of_le_right ?_
      linarith [le_mulUp B D]
    · have := vertex_le (B := B) h1 hs
      unfold vertexUp at this
      rwa [if_neg h2] at this
    · have c0 : val c ≤ 0 := by
          have := val_le (not_lt.mp h1)
          rwa [vzero] at this
      have a1 : val B*s - val c*s^2/2 ≤ s*(val B - val c*val D/2) := by
          nlinarith [mul_nonneg (neg_nonneg.mpr c0) (mul_nonneg hs (sub_nonneg.mpr hD))]
      have a2 : s*(val B - val c*val D/2) ≤ max 0 (val D*(val B - val c*val D/2)) := by
          rcases le_total 0 (val B - val c*val D/2) with q | q
          · exact le_max_of_le_right (mul_le_mul_of_nonneg_right hD q)
          · exact le_max_of_le_left (mul_nonpos_of_nonneg_of_nonpos hs q)
      have b := half_le (mulDn c (mulUp D D))
      have e : val c * val (mulUp D D) ≤ val c * val D^2 := by
          rw [sq]
          exact mul_le_mul_of_nonpos_left (le_mulUp D D) c0
      have f := mulDn_le c (mulUp D D)
      refine (a1.trans a2).trans ?_
      rw [val_max, vzero, val_sub]
      refine max_le_max le_rfl ?_
      nlinarith [le_mulUp B D]

private theorem corner {a b c p q x : ℝ} (hc : c ∈ Icc a b) (hx : x ∈ Icc p q) :
        c*x ≤ max (max (a*p) (a*q)) (max (b*p) (b*q)) ∧
        min (min (a*p) (a*q)) (min (b*p) (b*q)) ≤ c*x := by
    constructor
    · rcases le_total 0 x with px | px
      · refine le_max_of_le_right ((mul_le_mul_of_nonneg_right hc.2 px).trans ?_)
        rcases le_total 0 b with pb | pb
        · exact le_max_of_le_right (mul_le_mul_of_nonneg_left hx.2 pb)
        · exact le_max_of_le_left (mul_le_mul_of_nonpos_left hx.1 pb)
      · refine le_max_of_le_left ((mul_le_mul_of_nonpos_right hc.1 px).trans ?_)
        rcases le_total 0 a with pa | pa
        · exact le_max_of_le_right (mul_le_mul_of_nonneg_left hx.2 pa)
        · exact le_max_of_le_left (mul_le_mul_of_nonpos_left hx.1 pa)
    · rcases le_total 0 x with px | px
      · refine le_trans ?_ (mul_le_mul_of_nonneg_right hc.1 px)
        refine min_le_of_left_le ?_
        rcases le_total 0 a with pa | pa
        · exact min_le_of_left_le (mul_le_mul_of_nonneg_left hx.1 pa)
        · exact min_le_of_right_le (mul_le_mul_of_nonpos_left hx.2 pa)
      · refine le_trans ?_ (mul_le_mul_of_nonpos_right hc.2 px)
        refine min_le_of_right_le ?_
        rcases le_total 0 b with pb | pb
        · exact min_le_of_left_le (mul_le_mul_of_nonneg_left hx.1 pb)
        · exact min_le_of_right_le (mul_le_mul_of_nonpos_left hx.2 pb)

private def zl (S : Seg) (i : ℤ) : ℤ := i * S.u
private def zr (S : Seg) (i : ℤ) : ℤ := (i+1) * S.u
private def msq (S : Seg) (i : ℤ) : ℤ :=
    if zl S i ≤ 0 ∧ 0 ≤ zr S i then 0
    else min (mulDn (zl S i) (zl S i)) (mulDn (zr S i) (zr S i))
private def cmin (S : Seg) (i : ℤ) : ℤ := msq S i - one
private def cmax (S : Seg) (i : ℤ) : ℤ :=
    max (mulUp (zl S i) (zl S i)) (mulUp (zr S i) (zr S i)) - one
private def bhi (S : Seg) (i : ℤ) : ℤ := 2*zr S i +
    max (max (mulUp (cmin S i) S.xl) (mulUp (cmin S i) S.xr))
        (max (mulUp (cmax S i) S.xl) (mulUp (cmax S i) S.xr))
private def blo (S : Seg) (i : ℤ) : ℤ := 2*zl S i +
    min (min (mulDn (cmin S i) S.xl) (mulDn (cmin S i) S.xr))
        (min (mulDn (cmax S i) S.xl) (mulDn (cmax S i) S.xr))
private def yl (S : Seg) (i : ℤ) : ℤ := S.xl + zl S i
private def yr (S : Seg) (i : ℤ) : ℤ := S.xr + zr S i
private def grow (S : Seg) (i : ℤ) : ℤ :=
    expUpN (-((-(max (mulUp (yl S i) (yl S i)) (mulUp (yr S i) (yr S i))))/2))
private def lipU (S : Seg) (i : ℤ) : ℤ := mulUp Vu (mulUp Ku (grow S i))
private def hi2 (S : Seg) (i : ℤ) : ℤ :=
    mulUp Vu (max (expUpN (max (yr S i) 0) - one) (max (yr S i) 0 + 206158430208)) +
        mulUp Pu (mulUp (max (yr S i) 0 + one) (grow S i))
private def dr (S : Seg) (i : ℤ) : ℤ := divUp (min (lipU S i) (hi2 S i)) Qd
private def cm (S : Seg) : ℤ := max 0 (-S.xr)
private def eu (S : Seg) (i : ℤ) : ℤ :=
    -((-(-81*one*one + (5*cm S+9*one)*(5*cm S+9*one) -
        10*(6*one+cm S)*(5*yl S i+5*cm S+9*one)))/(50*one))
private def dl (S : Seg) (i : ℤ) : ℤ :=
    divUp (mulUp (6*one+cm S) (expUpN (eu S i)) + lipU S i) Qd
private def lossL (S : Seg) (i : ℤ) : ℤ :=
    if 0 ≤ 30*(yl S i + cm S) + 49*one then lossUp (dl S i) (-blo S i) (cmin S i)
    else vertexUp (-blo S i) (cmin S i)
private def phiU (S : Seg) (i : ℤ) : ℤ := mulUp PU (expUpN (-(msq S i/2)))
private def cell (S : Seg) (i : ℤ) : ℤ :=
    -mulUp (2*phiU S i) (max 0 (max (lossUp (dr S i) (bhi S i) (cmin S i)) (lossL S i)))
private def good (S : Seg) (i : ℤ) : Bool :=
    decide (0 ≤ 30*(yl S i + cm S) + 49*one) || decide (0 < cmin S i)

private theorem cell_le {S : Seg} {i : ℤ} (hg : good S i = true) {x z e : ℝ}
        (hx : x ∈ Icc (val S.xl) (val S.xr))
        (hz : z ∈ Ioc ((i:ℝ) * val S.u) ((i+1) * val S.u)) (W : Excess.Window x z e) :
        val (cell S i) ≤ -2*phi z*((2*z+(z^2-1)*x)*(x+e) - (z^2-1)*(x+e)^2/2) := by
    have ZL : val (zl S i) = i * val S.u := scaled _ _
    have ZR : val (zr S i) = (i+1) * val S.u := by
        unfold zr
        rw [scaled, Int.cast_add, Int.cast_one]
    obtain ⟨z1, z2⟩ := hz
    rw [← ZL] at z1
    rw [← ZR] at z2
    have sq_lo : val (msq S i) ≤ z^2 := by
        unfold msq
        split_ifs with h
        · rw [vzero]
          positivity
        · rw [val_min]
          rcases lt_or_ge 0 (zl S i) with p | p
          · have p' : 0 < val (zl S i) := val_pos p
            exact min_le_of_left_le ((mulDn_le _ _).trans (by nlinarith))
          · have q : zr S i < 0 := by
                by_contra q
                exact h ⟨p, not_lt.mp q⟩
            have q' : val (zr S i) < 0 := by
                have := val_lt q
                rwa [vzero] at this
            exact min_le_of_right_le ((mulDn_le _ _).trans (by nlinarith))
    have sq_hi : z^2 ≤ val (max (mulUp (zl S i) (zl S i)) (mulUp (zr S i) (zr S i))) := by
        rw [val_max]
        rcases le_total 0 z with p | p
        · exact le_max_of_le_right
              ((by nlinarith : z^2 ≤ val (zr S i) * val (zr S i)).trans (le_mulUp _ _))
        · exact le_max_of_le_left
              ((by nlinarith : z^2 ≤ val (zl S i) * val (zl S i)).trans (le_mulUp _ _))
    have cminle : val (cmin S i) ≤ z^2-1 := by
        unfold cmin
        rw [val_sub, val_one]
        linarith
    have cmaxge : z^2-1 ≤ val (cmax S i) := by
        unfold cmax
        rw [val_sub, val_one]
        linarith
    have cx := corner ⟨cminle, cmaxge⟩ hx
    have Bhi : 2*z + (z^2-1)*x ≤ val (bhi S i) := by
        unfold bhi
        rw [val_add, val_two, val_max, val_max, val_max]
        have m := max_le_max
            (max_le_max (le_mulUp (cmin S i) S.xl) (le_mulUp (cmin S i) S.xr))
            (max_le_max (le_mulUp (cmax S i) S.xl) (le_mulUp (cmax S i) S.xr))
        linarith [cx.1]
    have Blo : val (blo S i) ≤ 2*z + (z^2-1)*x := by
        unfold blo
        rw [val_add, val_two, val_min, val_min, val_min]
        have m := min_le_min
            (min_le_min (mulDn_le (cmin S i) S.xl) (mulDn_le (cmin S i) S.xr))
            (min_le_min (mulDn_le (cmax S i) S.xl) (mulDn_le (cmax S i) S.xr))
        linarith [cx.2]
    have YL : val (yl S i) ≤ x+z := by
        unfold yl
        rw [val_add]
        linarith [hx.1]
    have YR : x+z ≤ val (yr S i) := by
        unfold yr
        rw [val_add]
        linarith [hx.2]
    have G : exp ((x+z)^2/2) ≤ val (grow S i) := by
        unfold grow
        refine le_trans (exp_le_exp.mpr ?_) (le_expUpN _)
        refine le_trans ?_ (le_half _)
        rw [val_max]
        have s : (x+z)^2 ≤ max (val (mulUp (yl S i) (yl S i))) (val (mulUp (yr S i) (yr S i))) := by
            rcases le_total 0 (x+z) with p | p
            · exact le_max_of_le_right
                  ((by nlinarith : (x+z)^2 ≤ val (yr S i) * val (yr S i)).trans (le_mulUp _ _))
            · exact le_max_of_le_left
                  ((by nlinarith : (x+z)^2 ≤ val (yl S i) * val (yl S i)).trans (le_mulUp _ _))
        linarith
    have pos_Qd : (0:ℤ) < Qd := by norm_num [Qd]
    have Qv : 0 < val Qd ∧ val Qd ≤ 0.979 := by norm_num [Qd, val]
    have Vv : 0.042 ≤ val Vu := by norm_num [Vu, val]
    have Kv : 0.607 ≤ val Ku := by norm_num [Ku, val]
    have Pv : 0.0007 ≤ val Pu := by norm_num [Pu, val]
    have PUv : 0.398942281 ≤ val PU := by norm_num [PU, val]
    have Gp : 0 < exp ((x+z)^2/2) := exp_pos _
    have L1 : 0.042*(0.607*exp ((x+z)^2/2)) ≤ val (lipU S i) := by
        unfold lipU
        refine le_trans ?_ (le_mulUp _ _)
        exact mul_le_mul Vv ((mul_le_mul Kv G Gp.le (by linarith)).trans (le_mulUp _ _))
            (by positivity) (by linarith)
    have L2 : 0.042*max (exp (max (x+z) 0)-1) (max (x+z) 0+0.1875) +
            0.0007*((max (x+z) 0+1)*exp ((x+z)^2/2)) ≤ val (hi2 S i) := by
        unfold hi2
        rw [val_add]
        have hm : max (x+z) 0 ≤ val (max (yr S i) 0) := by
            rw [val_max, vzero]
            exact max_le_max YR le_rfl
        have m0 : 0 ≤ max (x+z) 0 := le_max_right _ _
        have eh : exp (max (x+z) 0) ≤ val (expUpN (max (yr S i) 0)) :=
            (exp_le_exp.mpr hm).trans (le_expUpN _)
        have k1 : max (exp (max (x+z) 0)-1) (max (x+z) 0+0.1875) ≤
                val (max (expUpN (max (yr S i) 0) - one) (max (yr S i) 0 + 206158430208)) := by
            have q : val 206158430208 = 0.1875 := by norm_num [val]
            rw [val_max, val_sub, val_one, val_add, q]
            exact max_le_max (by linarith) (by linarith)
        have k2 : (max (x+z) 0+1)*exp ((x+z)^2/2) ≤
                val (mulUp (max (yr S i) 0 + one) (grow S i)) := by
            refine le_trans ?_ (le_mulUp _ _)
            rw [val_add, val_one]
            exact mul_le_mul (by linarith) G Gp.le (by linarith)
        have k1p : 0 ≤ max (exp (max (x+z) 0)-1) (max (x+z) 0+0.1875) :=
            le_trans (by linarith) (le_max_right _ _)
        have k2p : 0 ≤ (max (x+z) 0+1)*exp ((x+z)^2/2) := mul_nonneg (by linarith) Gp.le
        have a1 := (mul_le_mul Vv k1 k1p (by linarith)).trans (le_mulUp Vu _)
        have a2 := (mul_le_mul Pv k2 k2p (by linarith)).trans (le_mulUp Pu _)
        linarith
    obtain ⟨c₀, hc₀, hxc, hR, hL⟩ := bounds W
    have Drb : 0 ≤ x+e → x+e ≤ val (dr S i) := by
        intro ht
        obtain ⟨r1, r2⟩ := hR ht
        have m : (x+e)*0.979 ≤ val (min (lipU S i) (hi2 S i)) := by
            rw [val_min]
            exact le_min (r1.trans L1) (r2.trans L2)
        unfold dr
        refine le_trans ?_ (le_divUp _ pos_Qd)
        rw [le_div_iff₀ Qv.1]
        nlinarith [mul_le_mul_of_nonneg_left Qv.2 ht]
    have Dlb : x+e ≤ 0 → 0 ≤ 30*(yl S i + cm S) + 49*one → -(x+e) ≤ val (dl S i) := by
        intro ht hn
        have cmv : val (cm S) = max 0 (-val S.xr) := by
            unfold cm
            rw [val_max, vzero, val_neg]
        have cm0 : 0 ≤ val (cm S) := by
            rw [cmv]
            exact le_max_left _ _
        have cmc : val (cm S) ≤ c₀ := by
            rw [cmv]
            exact max_le hc₀.1 (by linarith [hx.2])
        have nv : 1/6 ≤ val (yl S i) + val (cm S) + 1.8 := by
            have := val_nonneg hn
            rw [val_add, scaled, scaled, val_add, val_one] at this
            push_cast at this
            linarith
        have k := kmono cm0 cmc YL nv
        have ev : E (val (cm S)) (val (yl S i)) ≤ val (eu S i) := by
            unfold eu
            refine le_trans (le_of_eq ?_) (le_val_ediv_up _ (by norm_num [one] : (0:ℤ) < 50*one))
            unfold E val
            push_cast
            rw [one_eq]
            field_simp
            ring
        have six : val (6*one + cm S) = 6 + val (cm S) := by
            rw [val_add, scaled, val_one]
            norm_num
        have lk : (6+c₀)*exp (E c₀ (x+z)) ≤ val (mulUp (6*one+cm S) (expUpN (eu S i))) := by
            refine k.trans (le_trans ?_ (le_mulUp _ _))
            rw [six]
            exact mul_le_mul le_rfl ((exp_le_exp.mpr ev).trans (le_expUpN _)) (exp_pos _).le
                (by linarith)
        have m := hL ht (by linarith)
        unfold dl
        refine le_trans ?_ (le_divUp _ pos_Qd)
        rw [le_div_iff₀ Qv.1, val_add]
        nlinarith [mul_le_mul_of_nonneg_left Qv.2 (neg_nonneg.mpr ht)]
    have gR : 0 ≤ x+e → (2*z+(z^2-1)*x)*(x+e) - (z^2-1)*(x+e)^2/2 ≤
            val (lossUp (dr S i) (bhi S i) (cmin S i)) := by
        intro ht
        refine le_trans ?_ (loss_le ht (Drb ht))
        nlinarith [mul_le_mul_of_nonneg_right Bhi ht,
            mul_le_mul_of_nonneg_right cminle (sq_nonneg (x+e))]
    have gL : x+e ≤ 0 → (2*z+(z^2-1)*x)*(x+e) - (z^2-1)*(x+e)^2/2 ≤ val (lossL S i) := by
        intro ht
        have hs : 0 ≤ -(x+e) := by linarith
        have q : (2*z+(z^2-1)*x)*(x+e) - (z^2-1)*(x+e)^2/2 ≤
                val (-blo S i) * (-(x+e)) - val (cmin S i) * (-(x+e))^2/2 := by
            rw [val_neg]
            nlinarith [mul_le_mul_of_nonneg_right Blo hs,
                mul_le_mul_of_nonneg_right cminle (sq_nonneg (x+e))]
        unfold lossL
        split_ifs with hn
        · exact q.trans (loss_le hs (Dlb ht hn))
        · have cpos : 0 < cmin S i := by
              simp only [good, Bool.or_eq_true, decide_eq_true_eq] at hg
              exact hg.resolve_left hn
          exact q.trans (vertex_le cpos hs)
    have gle : (2*z+(z^2-1)*x)*(x+e) - (z^2-1)*(x+e)^2/2 ≤
            val (max 0 (max (lossUp (dr S i) (bhi S i) (cmin S i)) (lossL S i))) := by
        rw [val_max, val_max, vzero]
        rcases le_total 0 (x+e) with ht | ht
        · exact le_max_of_le_right (le_max_of_le_left (gR ht))
        · exact le_max_of_le_right (le_max_of_le_right (gL ht))
    have L0 : 0 ≤ val (max 0 (max (lossUp (dr S i) (bhi S i) (cmin S i)) (lossL S i))) := by
        rw [val_max, vzero]
        exact le_max_left _ _
    have P : phi z ≤ val (phiU S i) := by
        unfold phiU
        rw [phi_exp z]
        refine le_trans ?_ (le_mulUp _ _)
        refine mul_le_mul (by linarith [phi_zero_lt]) ((exp_le_exp.mpr ?_).trans (le_expUpN _))
            (exp_pos _).le (by linarith)
        rw [val_neg]
        linarith [half_le (msq S i)]
    have m := le_mulUp (2*phiU S i)
        (max 0 (max (lossUp (dr S i) (bhi S i) (cmin S i)) (lossL S i)))
    rw [val_two] at m
    have pz := (phi_pos z).le
    rw [cell, val_neg]
    nlinarith [mul_le_mul_of_nonneg_left gle pz, mul_le_mul_of_nonneg_right P L0]

private def allGood (S : Seg) (i : ℤ) : ℕ → Bool
    | 0 => true
    | n+1 => allGood S i n && good S (i+n)

private theorem allGood_spec {S : Seg} {i : ℤ} {n : ℕ} (h : allGood S i n = true) :
        ∀ j, i ≤ j → j < i+n → good S j = true := by
    induction n with
    | zero =>
        intro j a b
        push_cast at b
        omega
    | succ n ih =>
        intro j a b
        simp only [allGood, Bool.and_eq_true] at h
        by_cases hj : j < i + n
        · exact ih h.1 j a hj
        · have : j = i + n := by
              push_cast at b
              omega
          rw [this]
          exact h.2

private def verified (S : Seg) : Bool :=
    decide (-10339*one*one ≤ 10000*(S.u * total (cell S) S.lo S.cnt)) && allGood S S.lo S.cnt

/-! ### Assembly -/

private theorem first (x : ℝ) :
        Accounts volume (fun z => phi z * (1.034 + 4*z*x + (z^2-1)*x^2)) 1.034 := by
    have e : (fun z => phi z * (1.034 + 4*z*x + (z^2-1)*x^2)) = fun z =>
            (1.034 - x^2) * (z^0 * phi z) + (4*x) * (z^1 * phi z) + x^2 * (z^2 * phi z) := by
        funext z
        ring
    rw [e]
    have a := integrable_pow_phi 0
    have b := integrable_pow_phi 1
    have c := integrable_pow_phi 2
    refine ⟨((a.const_mul _).add (b.const_mul _)).add (c.const_mul _), ?_⟩
    have s1 : (∫ z, (1.034 - x^2) * (z^0 * phi z) + 4*x * (z^1 * phi z) + x^2 * (z^2 * phi z)) =
            (∫ z, (1.034 - x^2) * (z^0 * phi z) + 4*x * (z^1 * phi z)) +
                ∫ z, x^2 * (z^2 * phi z) :=
        integral_add ((a.const_mul _).add (b.const_mul _)) (c.const_mul _)
    have s2 : (∫ z, (1.034 - x^2) * (z^0 * phi z) + 4*x * (z^1 * phi z)) =
            (∫ z, (1.034 - x^2) * (z^0 * phi z)) + ∫ z, 4*x * (z^1 * phi z) :=
        integral_add (a.const_mul _) (b.const_mul _)
    rw [s1, s2, integral_const_mul, integral_const_mul, integral_const_mul, moment_eq, moment_eq,
        moment_eq]
    norm_num [gm]

private noncomputable def far (z : ℝ) : ℝ :=
    (Ioi (6:ℝ)).indicator (fun z => exp (-1.9*z)) z +
        (Iic (-6:ℝ)).indicator (fun z => exp (1.9*z)) z

private theorem far_acc : Accounts volume far (2*(exp (-11.4)/1.9)) := by
    have i1 : Integrable ((Ioi (6:ℝ)).indicator (fun z => exp (-1.9*z))) :=
        (integrable_indicator_iff measurableSet_Ioi).mpr (integrableOn_exp_mul_Ioi (by norm_num) _)
    have i2 : Integrable ((Iic (-6:ℝ)).indicator (fun z => exp (1.9*z))) :=
        (integrable_indicator_iff measurableSet_Iic).mpr (integrableOn_exp_mul_Iic (by norm_num) _)
    refine ⟨i1.add i2, ?_⟩
    unfold far
    rw [integral_add i1 i2, integral_indicator measurableSet_Ioi,
        integral_indicator measurableSet_Iic, integral_exp_mul_Ioi (by norm_num),
        integral_exp_mul_Iic (by norm_num), show (-1.9:ℝ)*6 = -11.4 by norm_num,
        show (1.9:ℝ)*(-6) = -11.4 by norm_num]
    ring

private theorem seg_test {S : Seg} (hv : verified S = true) (hu : 0 < S.u)
        (hlo : (S.lo:ℝ) * val S.u = -6) (hhi : ((S.lo:ℝ) + S.cnt) * val S.u = 6)
        {x : ℝ} (hx : x ∈ Icc (val S.xl) (val S.xr)) (h1 : x ∈ Icc (-0.375:ℝ) 1) :
        PositiveTest (fun z u => ∃ e, Excess.Window x z e ∧ u = expression z e-2*0.483) := by
    simp only [verified, Bool.and_eq_true, decide_eq_true_eq] at hv
    obtain ⟨hT, hG⟩ := hv
    have up := val_pos hu
    obtain ⟨f, fi, out, inside⟩ := panels (cell S) S.lo S.cnt (δ := val S.u) up
    have acc := ((first x).add fi).add (far_acc.scale (-1))
    have good : 0 < ∫ z, (phi z * (1.034 + 4*z*x + (z^2-1)*x^2) + f z) + -1*far z := by
        rw [acc.total]
        have t : -1.0339 ≤ val S.u * val (total (cell S) S.lo S.cnt) := by
            have h : ((-10339*one*one : ℤ) : ℝ) ≤
                    ((10000*(S.u * total (cell S) S.lo S.cnt) : ℤ) : ℝ) := by exact_mod_cast hT
            push_cast at h
            rw [one_eq] at h
            unfold val
            rw [div_mul_div_comm, le_div_iff₀ (by positivity)]
            linarith
        have e : exp (-11.4) ≤ 0.00002 := by exp_bound
        -- linarith cannot read a division by a decimal on its own.
        have e' : exp (-11.4) / 1.9 ≤ 0.0000106 := by rw [div_le_iff₀ (by norm_num)]; linarith
        linarith
    refine positive (a := 0) (b := 1) (r := 1) one_pos one_pos good ?_
    rintro z u ⟨e, W, rfl⟩
    simp only [one_mul, sub_zero]
    have id : phi z * (expression z e - 2*0.483) = phi z * (1.034 + 4*z*x + (z^2-1)*x^2) +
            -2*phi z*((2*z+(z^2-1)*x)*(x+e) - (z^2-1)*(x+e)^2/2) := by
        unfold expression
        ring
    rw [id]
    by_cases hin : z ∈ Ioc ((S.lo:ℝ) * val S.u) ((S.lo + S.cnt) * val S.u)
    · obtain ⟨j, hj, l, r, fe⟩ := inside z hin
      rw [hlo, hhi] at hin
      have fz : far z = 0 := by
          unfold far
          rw [indicator_of_notMem (s := Ioi (6:ℝ)) (by simp; linarith [hin.2]),
              indicator_of_notMem (s := Iic (-6:ℝ)) (by simp; linarith [hin.1])]
          ring
      rw [fe, fz]
      have := cell_le (allGood_spec hG j l r) hx hj W
      linarith
    · rw [out z hin]
      rw [hlo, hhi] at hin
      have hx1 : |x| ≤ 1 := abs_le.mpr ⟨by linarith [h1.1], h1.2⟩
      have cases : z ≤ -6 ∨ 6 < z := by
          simp only [mem_Ioc, not_and_or, not_lt, not_le] at hin
          exact hin
      have key : far z = exp (-1.9*|z|) ∧ 6 ≤ |z| := by
          unfold far
          rcases cases with h | h
          · rw [indicator_of_notMem (s := Ioi (6:ℝ)) (by simp; linarith),
                indicator_of_mem (s := Iic (-6:ℝ)) (by simp; linarith), abs_of_neg (by linarith)]
            constructor
            · rw [show (-1.9:ℝ) * -z = 1.9*z by ring]
              ring
            · linarith
          · rw [indicator_of_mem (s := Ioi (6:ℝ)) (by simp; linarith),
                indicator_of_notMem (s := Iic (-6:ℝ)) (by simp; linarith), abs_of_pos (by linarith)]
            constructor
            · ring
            · linarith
      have tl := tail_le (t := x+e) key.2 hx1
      rw [key.1]
      linarith

set_option maxRecDepth 100000

private def seg0 : Seg := ⟨-48*8589934592, -46*8589934592, 8589934592, -768, 1536⟩
private theorem cert0 : verified seg0 = true := by decide +kernel
private def seg1 : Seg := ⟨-46*8589934592, -44*8589934592, 17179869184, -384, 768⟩
private theorem cert1 : verified seg1 = true := by decide +kernel
private def seg2 : Seg := ⟨-44*8589934592, -41*8589934592, 17179869184, -384, 768⟩
private theorem cert2 : verified seg2 = true := by decide +kernel
private def seg3 : Seg := ⟨-41*8589934592, -35*8589934592, 17179869184, -384, 768⟩
private theorem cert3 : verified seg3 = true := by decide +kernel
private def seg4 : Seg := ⟨-35*8589934592, -29*8589934592, 34359738368, -192, 384⟩
private theorem cert4 : verified seg4 = true := by decide +kernel
private def seg5 : Seg := ⟨-29*8589934592, -18*8589934592, 34359738368, -192, 384⟩
private theorem cert5 : verified seg5 = true := by decide +kernel
private def seg6 : Seg := ⟨-18*8589934592, 3*8589934592, 34359738368, -192, 384⟩
private theorem cert6 : verified seg6 = true := by decide +kernel
private def seg7 : Seg := ⟨3*8589934592, 56*8589934592, 68719476736, -96, 192⟩
private theorem cert7 : verified seg7 = true := by decide +kernel
private def seg8 : Seg := ⟨56*8589934592, 107*8589934592, 68719476736, -96, 192⟩
private theorem cert8 : verified seg8 = true := by decide +kernel
private def seg9 : Seg := ⟨107*8589934592, 117*8589934592, 68719476736, -96, 192⟩
private theorem cert9 : verified seg9 = true := by decide +kernel
private def seg10 : Seg := ⟨117*8589934592, 124*8589934592, 34359738368, -192, 384⟩
private theorem cert10 : verified seg10 = true := by decide +kernel
private def seg11 : Seg := ⟨124*8589934592, 128*8589934592, 17179869184, -384, 768⟩
private theorem cert11 : verified seg11 = true := by decide +kernel

/-- `WindowCells.curvature`. -/
theorem near_curvature : ∀ x ∈ Icc (-0.375:ℝ) 1,
        PositiveTest (fun z u => ∃ e, Excess.Window x z e ∧ u = expression z e-2*0.483) := by
    intro x hx
    have h0 := hx.1
    have h1 := hx.2
    by_cases c0 : x ≤ -46/128
    · exact seg_test cert0 (by norm_num [seg0]) (by norm_num [seg0, val]) (by norm_num [seg0, val])
            ⟨by (norm_num [seg0, val]; linarith), by (norm_num [seg0, val]; linarith)⟩ hx
    by_cases c1 : x ≤ -44/128
    · exact seg_test cert1 (by norm_num [seg1]) (by norm_num [seg1, val]) (by norm_num [seg1, val])
            ⟨by (norm_num [seg1, val]; linarith), by (norm_num [seg1, val]; linarith)⟩ hx
    by_cases c2 : x ≤ -41/128
    · exact seg_test cert2 (by norm_num [seg2]) (by norm_num [seg2, val]) (by norm_num [seg2, val])
            ⟨by (norm_num [seg2, val]; linarith), by (norm_num [seg2, val]; linarith)⟩ hx
    by_cases c3 : x ≤ -35/128
    · exact seg_test cert3 (by norm_num [seg3]) (by norm_num [seg3, val]) (by norm_num [seg3, val])
            ⟨by (norm_num [seg3, val]; linarith), by (norm_num [seg3, val]; linarith)⟩ hx
    by_cases c4 : x ≤ -29/128
    · exact seg_test cert4 (by norm_num [seg4]) (by norm_num [seg4, val]) (by norm_num [seg4, val])
            ⟨by (norm_num [seg4, val]; linarith), by (norm_num [seg4, val]; linarith)⟩ hx
    by_cases c5 : x ≤ -18/128
    · exact seg_test cert5 (by norm_num [seg5]) (by norm_num [seg5, val]) (by norm_num [seg5, val])
            ⟨by (norm_num [seg5, val]; linarith), by (norm_num [seg5, val]; linarith)⟩ hx
    by_cases c6 : x ≤ 3/128
    · exact seg_test cert6 (by norm_num [seg6]) (by norm_num [seg6, val]) (by norm_num [seg6, val])
            ⟨by (norm_num [seg6, val]; linarith), by (norm_num [seg6, val]; linarith)⟩ hx
    by_cases c7 : x ≤ 56/128
    · exact seg_test cert7 (by norm_num [seg7]) (by norm_num [seg7, val]) (by norm_num [seg7, val])
            ⟨by (norm_num [seg7, val]; linarith), by (norm_num [seg7, val]; linarith)⟩ hx
    by_cases c8 : x ≤ 107/128
    · exact seg_test cert8 (by norm_num [seg8]) (by norm_num [seg8, val]) (by norm_num [seg8, val])
            ⟨by (norm_num [seg8, val]; linarith), by (norm_num [seg8, val]; linarith)⟩ hx
    by_cases c9 : x ≤ 117/128
    · exact seg_test cert9 (by norm_num [seg9]) (by norm_num [seg9, val]) (by norm_num [seg9, val])
            ⟨by (norm_num [seg9, val]; linarith), by (norm_num [seg9, val]; linarith)⟩ hx
    by_cases c10 : x ≤ 124/128
    · exact seg_test cert10 (by norm_num [seg10]) (by norm_num [seg10, val]) (by norm_num [seg10, val])
            ⟨by (norm_num [seg10, val]; linarith), by (norm_num [seg10, val]; linarith)⟩ hx
    exact seg_test cert11 (by norm_num [seg11]) (by norm_num [seg11, val]) (by norm_num [seg11, val])
            ⟨by (norm_num [seg11, val]; linarith), by (norm_num [seg11, val]; linarith)⟩ hx

end Witsenhausen.Anchor.Discharge.NearCurvature
