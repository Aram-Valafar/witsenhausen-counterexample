import Discharge.CoreStartBase

/-! Nominal energy and curvature in the six reference bands.
Use the same observation moments as the gradient certificate. Subtract
a common energy from both sides before estimating the Gaussian integral,
so that its normalizing factor is needed only as a one-sided bound. -/

open MeasureTheory ProbabilityTheory Set

namespace Witsenhausen.Anchor.Discharge.CoreStepsCert.ReferenceEnergy

open Frozen CoreStartBase CoreStartBase.Source CoreStartBase.Source.Fixed
open CoreStartBase.Observation (mesh extReceiver ext_bound re_axis strip bound
    receiver_bound loc normalizer norm_bound)
open CoreStart (receiver)
open Reference

noncomputable section

set_option maxHeartbeats 3000000
set_option maxRecDepth 4096

structure Probe where
    e : ℝ
    d : ℝ
    c : ℝ

def Probe.Valid (b : Probe) := |b.e| ≤ 1 ∧ |b.d| ≤ 0.04 ∧ |b.c| ≤ 10

def test (b : Probe) (z v : ℝ) := (b.e+b.d*z^2)*v^2 - 4*b.d*z*v + b.c

def target (b : Probe) (u : ℝ) :=
    ∫ z, test b z (err receiver u z) ∂noise

def integrand (b : Probe) (u c t : ℝ) :=
    phi (t - (u-c)) * test b (t - (u-c)) (receiver (c+t) - u)

theorem value_eq (b : Probe) (u c : ℝ) :
        (∫ t, integrand b u c t) = target b u := by
    rw [target,Lateral.Budget.normal]
    conv_rhs => rw [← integral_sub_right_eq_self _ (u-c)]
    refine integral_congr_ae (.of_forall fun t => ?_)
    simp only [integrand, err, show u + (t - (u-c)) = c+t by ring]

def extensionAt (b : Probe) (u c : ℝ) (z : ℂ) :=
    let t := (mesh:ℂ)*z - ↑(u-c)
    let v := extReceiver ((c:ℂ) + (mesh:ℂ)*z) - u
    (mesh:ℂ) * ((phi 0:ℂ)*Complex.exp (-(t^2/2)) * (((b.e:ℂ) + b.d*t^2)*v^2 - 4*b.d*t*v + b.c))

theorem real_line (b : Probe) (u c x : ℝ) :
        line (extensionAt b u c) 0 x = ↑(mesh * integrand b u c (mesh*x)) := by
    simp only [line, extensionAt, Complex.ofReal_zero, zero_mul, add_zero,
        ← Complex.ofReal_mul, ← Complex.ofReal_add, re_axis]
    rw [integrand, phi_exp (mesh*x-(u-c)), test]
    push_cast
    rfl

theorem differential (b : Probe) (u c : ℝ) (z : ℂ) (hz : |z.im| ≤ 11.52) :
        DifferentiableAt ℂ (extensionAt b u c) z := by
    have k : |((c:ℂ) + (mesh:ℂ)*z).im| ≤ 0.03 := by
        simp only [Complex.add_im, Complex.ofReal_im, zero_add, Complex.im_ofReal_mul,
            abs_mul, abs_of_pos (by norm_num [mesh] : 0 < mesh)]
        unfold mesh
        linarith
    have h : DifferentiableAt ℂ (fun w : ℂ => extReceiver (c + mesh*w)) z :=
        (((cap.entire 1 _).div (cap.entire 0 _) (norm_pos_iff.mp (cap.positive strip k))).comp
            z (f := fun w : ℂ => c + mesh*w) (by fun_prop))
    have d : DifferentiableAt ℂ (fun w : ℂ => mesh*w - ↑(u-c)) z := by fun_prop
    have v := h.sub_const (u:ℂ)
    exact ((((d.pow 2).div_const 2).neg.cexp.const_mul (phi 0 : ℂ)).mul
                (((((d.pow 2).const_mul (b.d:ℂ)).const_add (b.e:ℂ)).mul (v.pow 2)).sub
                ((d.const_mul (4*(b.d:ℂ))).mul v) |>.add_const (b.c:ℂ))).const_mul (mesh:ℂ)

theorem majorant {b : Probe} {u c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : b.Valid)
        (y : ℝ) (p : |y| ≤ 11.52) (x : ℝ) :
        ‖line (extensionAt b u c) y x‖ ≤ bound x := by
    let z : ℂ := x + y * Complex.I
    let t : ℂ := mesh*z - ↑(u-c)
    let a : ℂ := c + mesh*z
    let v : ℂ := extReceiver a - u
    have hm : 0 < mesh := by norm_num [mesh]
    have q : |mesh*y| ≤ 0.03 := by
        rw [abs_mul, abs_of_pos hm]
        unfold mesh
        linarith
    have s : |a.im| ≤ 0.03 := by simpa [a,z] using q
    have r : |t.im| ≤ 0.03 := by simpa [t,z] using q
    have f : t.re = mesh*x - (u-c) := by simp [t,z]
    have g : ‖v‖ ≤ 800 := (norm_sub_le _ _).trans (by
        rw [Complex.norm_real, Real.norm_eq_abs]
        linarith only [ext_bound s,j])
    have w : ‖t‖ ≤ |mesh*x| + 1 := by
        refine (Complex.norm_le_abs_re_add_abs_im t).trans ?_
        rw [f]
        linarith only [r,abs_sub (mesh*x) (u-c),h]
    have e : ‖((b.e:ℂ) + b.d*t^2)*v^2 - 4*b.d*t*v + b.c‖ ≤
            1e6 * (1+(mesh*x)^2) := by
        refine (norm_add_le _ _).trans ((add_le_add (norm_sub_le _ _) le_rfl).trans ?_)
        rw [norm_mul, norm_pow, norm_mul, norm_mul, norm_mul, Complex.norm_ofNat]
        refine (add_le_add (add_le_add (mul_le_mul_of_nonneg_right (norm_add_le _ _)
            (sq_nonneg _)) le_rfl) le_rfl).trans ?_
        simp only [norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs]
        calc
            _ ≤ (1 + 0.04*(|mesh*x|+1)^2)*800^2 + 4*0.04*(|mesh*x|+1)*800 + 10 := by
                gcongr
                all_goals first | exact k.1 | exact k.2.1 | exact k.2.2
            _ ≤ _ := by nlinarith only [sq_nonneg (|mesh*x|-1),sq_abs (mesh*x)]
    have l : Real.exp (t.im^2/2) ≤ 2 := by
        have i : t.im^2/2 ≤ 0.5 := by
            nlinarith only [sq_le_sq.mpr (r.trans (le_abs_self _))]
        exact (Real.exp_le_exp.mpr i).trans (by exp_bound)
    change ‖(mesh:ℂ) * ((phi 0 * Complex.exp (-(t^2/2))) *
        (((b.e:ℂ) + b.d*t^2)*v^2 - 4*b.d*t*v + b.c))‖ ≤ _
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hm, norm_mul,
        Frozen.size, f, bound, mul_assoc mesh]
    refine mul_le_mul_of_nonneg_left ?_ hm.le
    refine (mul_le_mul (mul_le_mul_of_nonneg_left l (phi_pos _).le) e (norm_nonneg _)
        (by have := phi_pos (mesh*x-(u-c)); positivity)).trans ?_
    have q₁ : 1+(mesh*x)^2 ≤
            10 * Real.exp ((mesh*x-(u-c))^2/2 - (mesh*x/2)^2/2) := by
        nlinarith only [Real.add_one_le_exp ((mesh*x-(u-c))^2/2 - (mesh*x/2)^2/2),
            sq_le_sq.mpr (h.trans (le_abs_self _)),sq_nonneg (mesh*x-2*(u-c))]
    have t₁ := mul_le_mul_of_nonneg_left q₁ (phi_pos (mesh*x-(u-c))).le
    rw [phi_exp (mesh*x-(u-c)),mul_left_comm _ 10,mul_assoc _ (Real.exp _) (Real.exp _),
        ← Real.exp_add,show -((mesh*x-(u-c))^2/2)+((mesh*x-(u-c))^2/2-(mesh*x/2)^2/2) =
            -((mesh*x/2)^2/2) by ring, ← phi_exp, ← phi_exp] at t₁
    linarith only [t₁]

theorem tube {b : Probe} {u c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : b.Valid) :
        Tube (extensionAt b u c) bound 11.52 4e7 := by
    have r := CoreStartBase.Observation.tube h j k.2.2
    exact ⟨r.radius, r.pos, differential _ _ _, majorant h j k, r.finite, r.budget, r.decay⟩

private theorem test_bound {b : Probe} (k : b.Valid) {z v X : ℝ}
        (hz : |z| ≤ X) (hv : |v| ≤ 76) :
        |test b z v| ≤ (1 + 0.04*X^2)*76^2 + 4*0.04*X*76 + 10 := by
    refine (abs_add_le _ _).trans ((add_le_add (abs_sub _ _) le_rfl).trans ?_)
    rw [abs_mul, abs_pow, abs_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<4)]
    refine (add_le_add (add_le_add (mul_le_mul_of_nonneg_right (abs_add_le _ _)
        (sq_nonneg _)) le_rfl) le_rfl).trans ?_
    rw [abs_mul,abs_pow]
    have hX := (abs_nonneg z).trans hz
    gcongr
    all_goals first | exact k.1 | exact k.2.1 | exact k.2.2

theorem real_tail {b : Probe} {u c t : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : b.Valid)
        (l : 10.65 ≤ |t|) :
        |integrand b u c t| ≤ 1e6 * phi (|t|-0.25) := by
    let v := receiver (c+t)-u
    have a : |v| ≤ 76 := (abs_sub _ _).trans (by linarith only [j,receiver_bound (c+t)])
    have r := test_bound k ((abs_sub t (u-c)).trans (add_le_add le_rfl h)) a
    have e : (1 + 0.04*(|t|+0.14)^2)*76^2 + 4*0.04*(|t|+0.14)*76 + 10 ≤
            1e6 * Real.exp ((t-(u-c))^2/2-(|t|-0.25)^2/2) := by
        have p : |t| - 0.14 ≤ |t-(u-c)| := by linarith [abs_sub_abs_le_abs_sub t (u-c)]
        have q := pow_le_pow_left₀ (by linarith : 0 ≤ |t|-0.14) p 2
        rw [sq_abs (t-(u-c))] at q
        let D := (t-(u-c))^2/2-(|t|-0.25)^2/2
        have m : 0.05*|t|+0.9 ≤ Real.exp (D/2) :=
            le_trans (by unfold D; linarith only [l,q]) (Real.add_one_le_exp _)
        have n := pow_le_pow_left₀ (by positivity : 0 ≤ 0.05*|t|+0.9) m 2
        rw [sq (Real.exp _),← Real.exp_add,add_halves] at n
        change _ ≤ 1e6 * Real.exp D
        nlinarith only [l,n,sq_nonneg |t|]
    rw [integrand, abs_mul, abs_of_pos (phi_pos _)]
    refine (mul_le_mul_of_nonneg_left (r.trans e) (phi_pos _).le).trans_eq ?_
    rw [phi_exp (t-(u-c)), phi_exp (|t|-0.25), mul_left_comm _ (1e6:ℝ), mul_assoc,
        ← Real.exp_add]
    ring_nf

theorem price {b : Probe} {u c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : b.Valid)
        (n : ℕ) (m : ℤ) (e : |(m:ℝ)| = n + 4096 + 1) :
        ‖line (extensionAt b u c) 0 m‖ ≤ (0.98:ℝ)^n * 2e-20 := by
    have p : 0 < mesh := by norm_num [mesh]
    have t : |mesh*m| = mesh * (n + 4096 + 1) := by rw [abs_mul, abs_of_pos p, e]
    rw [real_line, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_of_pos p]
    refine (mul_le_mul_of_nonneg_left (real_tail h j k ?_) p.le).trans ?_
    · rw [t,mesh]
      linarith [(Nat.cast_nonneg (α := ℝ) n)]
    have m₀ : |(10.4:ℝ)+mesh*n| ≤ |(|mesh*m|-0.25)| := by
        rw [abs_of_nonneg (by positivity : (0:ℝ) ≤ 10.4+mesh*n)]
        refine le_trans ?_ (le_abs_self _)
        rw [t,mesh]
        linarith
    have g := (phi_mono m₀).trans (Frozen.geometric n)
    have r : Frozen.ratio mesh 10.4 ≤ 0.98 := by
        rw [Frozen.ratio, Real.exp_neg, inv_le_iff_one_le_mul₀ (Real.exp_pos _),mesh]
        linarith only [Real.add_one_le_exp (10.4*(1/384))]
    have d : phi 10.4 ≤ 4e-24 := by
        rw [phi_exp]
        exact (mul_le_of_le_one_left (Real.exp_pos _).le (phi_zero_lt.le.trans
            (by norm_num))).trans ((decays 54 (by norm_num)).trans (by norm_num))
    have w := g.trans (mul_le_mul (pow_le_pow_left₀ (Real.exp_pos _).le r n) d
        (phi_pos _).le (by positivity))
    unfold mesh at w ⊢
    linarith only [w,show (0:ℝ) ≤ 0.98^n by positivity]

theorem grid_eq (b : Probe) (u c : ℝ) :
        centeredSum 4096 (fun m : ℤ => line (extensionAt b u c) 0 m) =
            ↑(mesh * ∑ i ∈ Finset.range 8193, integrand b u c (loc i)) := by
    let f := integrand b u c
    have a : (∑ i ∈ Finset.range 8193, f (loc i)) =
            f 0 + ∑ j : Fin 4096, (f (mesh*(j.val+1)) + f (-(mesh*(j.val+1)))) := by
        rw [show 8193 = 4096 + (4096+1) from rfl, Finset.sum_range_add,
            Finset.sum_range_succ' (fun j => f (loc (4096+j))) 4096,
            Finset.sum_add_distrib, ← Fin.sum_univ_eq_sum_range,
            ← Fin.sum_univ_eq_sum_range]
        have t := Equiv.sum_comp (Fin.revPerm (n := 4096)) (fun j => f (loc j.val))
        rw [← t]
        simp only [loc, Fin.revPerm_apply, Fin.val_rev, mesh, Nat.cast_add, Nat.cast_one,
            Nat.cast_ofNat, add_zero, sub_self, zero_div]
        have r (j : Fin 4096) :
                (((4096 - (j.val+1):ℕ):ℝ) - 4096)/384 = -(1/384*(j.val+1)) := by
            rw [Nat.cast_sub (by omega)]
            push_cast
            ring
        have s (j : Fin 4096) :
                ((4096:ℝ)+(j.val+1)-4096)/384 = 1/384*(j.val+1) := by ring
        simp only [r,s]
        ring
    rw [a, centeredSum]
    simp only [pairAt, real_line, Int.cast_zero, mul_zero, Int.cast_add, Int.cast_natCast,
        Int.cast_one, Int.cast_neg, mul_neg, Finset.mul_sum, mul_add, Complex.ofReal_add,
        Complex.ofReal_sum, f]

theorem grid_bound {b : Probe} {u c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : b.Valid) :
        |target b u - mesh *
            ∑ i ∈ Finset.range 8193, integrand b u c (loc i)| ≤ 3e-18 := by
    have d := tube h j k
    have l : (∫ x, line (extensionAt b u c) 0 x) = ↑(target b u) := by
        rw [← value_eq b u c, ← scaled_integral (by norm_num [mesh] : 0 < mesh),
            ← integral_complex_ofReal]
        exact integral_congr_ae (.of_forall (real_line b u c))
    have p := d.poisson
    rw [l, norm_sub_rev] at p
    have t : aliasLoss 11.52 4e7 ≤ 1e-20 := by
        have r : aliasRatio 11.52 ≤ 1e-29 := by
            unfold aliasRatio
            rw [neg_mul, neg_mul]
            exact (decays 68 (by norm_num; linarith [Real.pi_gt_three])).trans (by norm_num)
        rw [aliasLoss, inv_mul_le_iff₀ (by linarith : 0 < 1-aliasRatio 11.52)]
        linarith
    have v : ‖(∑' n : ℤ, line (extensionAt b u c) 0 n) -
            centeredSum 4096 (fun n => line (extensionAt b u c) 0 n)‖ ≤ 2e-18 := by
        refine (truncate d.samples 4096 (by norm_num : (0:ℝ) ≤ 0.98) (by norm_num)
            (K := 4e-20) ?_).trans (by norm_num)
        intro n
        refine (norm_add_le _ _).trans ((add_le_add (price h j k n _ ?_)
            (price h j k n _ ?_)).trans_eq (by ring))
        · push_cast
          exact abs_of_nonneg (by positivity)
        push_cast
        rw [abs_neg,abs_of_nonneg (by positivity)]
    rw [grid_eq] at v
    have a := (norm_add_le _ _).trans (add_le_add (p.trans t) v)
    rw [sub_add_sub_cancel, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at a
    exact a.trans (by norm_num)

open Real

def seriesAt (x : ℝ) := ∑ k ∈ Finset.range 31, x^k / k.factorial

theorem approx {x : ℝ} (h : |x| ≤ 1.5) :
        |seriesAt x - exp x| ≤ 1e-27 ∧ |seriesAt x| ≤ 5 := by
    have u := Complex.exp_bound' (n := 31) (x := x) (by
        rw [Complex.norm_real,Real.norm_eq_abs]
        norm_num
        linarith)
    have p : |seriesAt x - exp x| ≤ 1e-27 := by
        rw [abs_sub_comm, ← Real.norm_eq_abs, ← Complex.norm_real,seriesAt]
        push_cast
        refine u.trans ?_
        rw [Complex.norm_real,Real.norm_eq_abs]
        exact (mul_le_mul_of_nonneg_right
            (div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) h 31) (by positivity))
            (by norm_num)).trans (by norm_num [Nat.factorial])
    have e := (Real.exp_le_exp.mpr ((le_abs_self _).trans h)).trans
        (show exp 1.5 ≤ 4.5 by exp_bound)
    exact ⟨p,by rw [abs_le] at p ⊢; constructor <;> linarith [exp_pos x]⟩

def approxTerm (b : Probe) (u c : ℝ) (i : ℕ) (r : Row) :=
    W r * seriesAt (loc i * (u-c)) * test b (loc i - (u-c)) (G r - 60 - u)

theorem approx_error {q i : ℕ} {r : Row} {b : Probe} {u : ℝ} (a : Accurate q i r)
        (hi : i < 8193) (h : |u-origin q| ≤ 0.14) (j : |u| ≤ 38) (k : b.Valid) :
        |integrand b u (origin q) (loc i) -
            normalizer u (origin q) * approxTerm b u (origin q) i r| ≤ 6e-21 := by
    let c := origin q
    let v := u-c
    let t := loc i
    let g := receiver (c+t)
    let z := t-v
    let d := G r - 60
    let E := exp (-(t^2/2))
    have l : |t| ≤ 10.7 := by
        have p : (i:ℝ) ≤ 8192 := by exact_mod_cast (by omega : i ≤ 8192)
        unfold t loc
        rw [abs_le]
        constructor <;> linarith [Nat.cast_nonneg (α := ℝ) i]
    have m : |t*v| ≤ 1.5 := by
        rw [abs_mul]
        exact (mul_le_mul l h (abs_nonneg _) (by norm_num)).trans (by norm_num)
    obtain ⟨e,f⟩ := approx m
    have g₁ : |g-u| ≤ 76 := (abs_sub _ _).trans (by linarith [receiver_bound (c+t)])
    have d₁ : |d-g| ≤ 1e-24 := by
        rw [show d-g = G r - (60 + g) by unfold d; ring]
        exact a.mean
    have d₂ : |d-u| ≤ 77 := by
        linarith only [abs_sub_abs_le_abs_sub (d-u) (g-u),g₁,
            show |(d-u)-(g-u)| ≤ 1e-24 by rw [sub_sub_sub_cancel_right]; exact d₁]
    have hz : |z| ≤ 11 := (abs_sub _ _).trans (by unfold v c; linarith)
    have e₁ : |test b z (g-u)| ≤ 40000 :=
        (test_bound k hz g₁).trans (by norm_num)
    have e₂ : |test b z (g-u) - test b z (d-u)| ≤ 1e-21 := by
        rw [show test b z (g-u) - test b z (d-u) =
                (d-g)*(4*b.d*z - (b.e+b.d*z^2)*((g-u)+(d-u))) by unfold test; ring,
            abs_mul]
        refine (mul_le_mul d₁ (abs_sub _ _) (abs_nonneg _) (by norm_num)).trans ?_
        rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<4),abs_mul]
        have he := (abs_add_le b.e (b.d*z^2)).trans (add_le_add k.1 (show
                |b.d*z^2| ≤ 0.04 * 11^2 by rw [abs_mul,abs_pow]; gcongr; exact k.2.1))
        have hh := mul_le_mul he ((abs_add_le _ _).trans (add_le_add g₁ d₂))
            (abs_nonneg _) (by norm_num)
        have hp := mul_le_mul (mul_le_mul_of_nonneg_left k.2.1 (by norm_num : (0:ℝ) ≤ 4))
            hz (abs_nonneg _) (by norm_num)
        linarith only [hh,hp]
    have w : |W r| ≤ 1 := by
        rw [W, abs_of_nonneg (div_nonneg (Nat.cast_nonneg _) bp.le), div_le_one bp]
        exact_mod_cast a.size.1
    have e₀ : |E| ≤ 1 := by rw [abs_exp, exp_le_one_iff]; exact neg_nonpos.mpr (by positivity)
    have we : |E * exp (t*v) - W r * seriesAt (t*v)| ≤ 2e-27 := by
        rw [show E * exp (t*v) - W r * seriesAt (t*v) =
            (E-W r) * seriesAt (t*v) + E * (exp (t*v)-seriesAt (t*v)) by ring]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul,abs_mul,abs_sub_comm E,abs_sub_comm (exp _)]
        exact (add_le_add (mul_le_mul a.weight f (abs_nonneg _) (by norm_num))
            (mul_le_mul e₀ e (abs_nonneg _) (by norm_num))).trans (by norm_num)
    have eq : phi z = normalizer u c * (E * exp (t*v)) := by
        unfold normalizer E z v
        rw [phi_exp, mul_assoc, ← exp_add, ← exp_add]
        ring_nf
    change |phi z * test b z (g-u) - normalizer u c *
        (W r * seriesAt (t*v) * test b z (d-u))| ≤ _
    rw [eq, mul_assoc, ← mul_sub, abs_mul]
    have est : |E * exp (t*v) * test b z (g-u) - W r * seriesAt (t*v) * test b z (d-u)| ≤
            6e-21 := by
        rw [show E * exp (t*v) * test b z (g-u) - W r * seriesAt (t*v) * test b z (d-u) =
            (E * exp (t*v) - W r * seriesAt (t*v)) * test b z (g-u) +
            W r * seriesAt (t*v) * (test b z (g-u) - test b z (d-u)) by ring]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul,abs_mul,abs_mul]
        exact (add_le_add (mul_le_mul we e₁ (abs_nonneg _) (by norm_num))
            (mul_le_mul (mul_le_mul w f (abs_nonneg _) (by norm_num)) e₂
                (abs_nonneg _) (by norm_num))).trans (by norm_num)
    exact (mul_le_mul (norm_bound _ _) est (abs_nonneg _) (by norm_num)).trans (by norm_num)

open CoreStartBase.Observation (second)

def first (a : Ledger) (A : ℝ) (k : ℕ) := M a 1 k - A * M a 0 k

def bend (a : Ledger) (u c : ℝ) (k : ℕ) :=
    let A := 60+u
    second a A (k+2) - 2*(u-c)*second a A (k+1) + (u-c)^2*second a A k -
        4 * (first a A (k+1) - (u-c)*first a A k)

def component (a : Ledger) (b : Probe) (u c : ℝ) (k : ℕ) :=
    b.e*second a (60+u) k + b.d*bend a u c k + b.c*M a 0 k

def totalCost (a : Ledger) (b : Probe) (u c : ℝ) := ∑ k ∈ Finset.range 31,
    component a b u c k * (u-c)^k / k.factorial

theorem collect {q : ℕ} {a : Ledger} {f : ℕ → Row}
        (h : ∀ i < 8193, Accurate q i (f i))
        (e : ∀ s l, (a.get s).get l = ∑ i ∈ Finset.range 8193, contribution i s (f i) l)
        (b : Probe) (u c : ℝ) :
        totalCost a b u c = ∑ i ∈ Finset.range 8193, approxTerm b u c i (f i) := by
    simp only [approxTerm, seriesAt, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k hk => ?_
    have t : k+2 ≤ 32 := Nat.succ_le_succ (Finset.mem_range.mp hk)
    have s : k+1 ≤ 32 := by omega
    have r : k ≤ 32 := by omega
    simp only [component, bend, first, second,
        moments_eq h e (by decide : 2 ≤ 2) t,
        moments_eq h e (by decide : 1 ≤ 2) t,
        moments_eq h e (by decide : 0 ≤ 2) t,
        moments_eq h e (by decide : 2 ≤ 2) s,
        moments_eq h e (by decide : 1 ≤ 2) s,
        moments_eq h e (by decide : 0 ≤ 2) s,
        moments_eq h e (by decide : 2 ≤ 2) r,
        moments_eq h e (by decide : 1 ≤ 2) r,
        moments_eq h e (by decide : 0 ≤ 2) r,
        Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib,
        Finset.sum_mul, Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [pow_succ,mul_pow,test]
    ring

theorem transfer {q : ℕ} {a : Ledger} {xs : List Atom}
        (tab : xs = atomsOf (nodesOf bands)) (data : Valid bands model)
        (steps : Scan q xs 8193 a) (clean : a.bad = 0)
        {b : Probe} {u : ℝ} (h : |u-origin q| ≤ 0.14) (j : |u| ≤ 38) (k : b.Valid)
        {p : ℝ} (cert : |totalCost a b u (origin q)| ≤ p) :
        |target b u| ≤ 4e-18 + mesh * 0.4 * p := by
    obtain ⟨f,hf,eq⟩ := scan_correct tab data steps clean
    simp only [zero_add] at hf eq
    let y := normalizer u (origin q)
    have p : |(∑ i ∈ Finset.range 8193, integrand b u (origin q) (loc i)) -
            y * totalCost a b u (origin q)| ≤ 8193 * 6e-21 := by
        rw [collect hf eq, Finset.mul_sum, ← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans
            ((Finset.sum_le_sum (fun i hi =>
                approx_error (hf _ (Finset.mem_range.mp hi)) (Finset.mem_range.mp hi) h j k))
            |>.trans_eq (by simp))
    have m := mul_le_mul (norm_bound u (origin q)) cert (abs_nonneg _) (by norm_num)
    rw [← abs_mul] at m
    have w := grid_bound h j k
    have hn : 0 < mesh := by norm_num [mesh]
    have t := mul_le_mul_of_nonneg_left p hn.le
    rw [← abs_of_pos hn, ← abs_mul, mul_sub] at t
    have r := mul_le_mul_of_nonneg_left m hn.le
    rw [← abs_of_pos hn, ← abs_mul] at r
    have s := (abs_add_le _ _).trans (add_le_add ((abs_add_le _ _).trans (add_le_add w t)) r)
    rw [sub_add_sub_cancel,sub_add_cancel] at s
    exact s.trans (by rw [abs_of_pos hn]; unfold mesh; linarith only)

/- The common denominator makes the 31 terms separately checkable by the
kernel using only integer arithmetic. -/

def coeffInt (a : Ledger) (l k : ℕ) := coeff a l k * 384^(32-k) * (B:ℤ)^(2-l)

theorem coeff_eq (a : Ledger) {l k : ℕ} (hl : l ≤ 2) (hk : k ≤ 32) :
        (coeffInt a l k : ℝ) = M a l k * Fourier.L := by
    have t : (B:ℝ) ≠ 0 := bp.ne'
    rw [coeffInt,M,Fourier.L]
    push_cast
    rw [div_mul_eq_mul_div, eq_div_iff (mul_ne_zero (mul_ne_zero
        (pow_ne_zero _ (by norm_num : (384:ℝ) ≠ 0)) t) (pow_ne_zero _ t))]
    calc
        _ = (coeff a l k:ℝ) * ((384:ℝ)^(32-k)*384^k) *
                (B * ((B:ℝ)^(2-l)*B^l)) := by ring
        _ = _ := by rw [← pow_add,← pow_add,Nat.sub_add_cancel hk,Nat.sub_add_cancel hl]; ring

def scale : ℤ := 25 * 10^30

def compInt (a : Ledger) (b u : ℤ) (k : ℕ) :=
    let t := 60*10^15+u
    scale*coeffInt a 2 k - 50*t*10^15*coeffInt a 1 k +
        (25*t^2 + b) * coeffInt a 0 k

theorem comp_eq (a : Ledger) (b u : ℤ) (c : ℝ) {k : ℕ} (hk : k ≤ 32) :
        (compInt a b u k : ℝ) =
            component a ⟨1,0,b/(scale:ℝ)⟩ (u/(10:ℝ)^15) c k * scale * Fourier.L := by
    simp only [compInt,Int.cast_add,Int.cast_mul,Int.cast_sub,Int.cast_pow,Int.cast_ofNat,
        coeff_eq a (by decide : 2 ≤ 2) hk,coeff_eq a (by decide : 1 ≤ 2) hk,
        coeff_eq a (by decide : 0 ≤ 2) hk]
    simp only [component,one_mul,zero_mul,add_zero,second,scale]
    push_cast
    ring

def deltaScale : ℤ := 384 * 10^15

def deltaInt (u : ℤ) (i : Index) := u*384 - (anchorSite i:ℤ) * 10^15

def denom : ℤ := scale * Fourier.L * deltaScale^32 * (Nat.factorial 32:ℤ)

def priceInt (a : Ledger) (b u : ℤ) (i : Index) :=
    ∑ k ∈ Finset.range 31, compInt a b u k * deltaInt u i ^ k *
        deltaScale^(32-k) * ((Nat.factorial 32 / Nat.factorial k : ℕ) : ℤ)

theorem price_eq (a : Ledger) (b u : ℤ) (i : Index) :
        (priceInt a b u i : ℝ) =
            totalCost a ⟨1,0,b/(scale:ℝ)⟩ (u/(10:ℝ)^15) (origin (anchorSite i + 128)) * denom := by
    rw [priceInt,totalCost,Finset.sum_mul,Int.cast_sum]
    apply Finset.sum_congr rfl
    intro k hk
    have he : k ≤ 32 := le_trans (Finset.mem_range.mp hk).le (by decide)
    have hd : (deltaInt u i : ℝ) =
            (u/(10:ℝ)^15 - origin (anchorSite i + 128)) * deltaScale := by
        unfold deltaInt deltaScale origin
        push_cast
        ring
    have hm : (deltaScale:ℝ)^k * (deltaScale:ℝ)^(32-k) = (deltaScale:ℝ)^32 := by
        rw [← pow_add,Nat.add_sub_of_le he]
    simp only [Int.cast_mul,Int.cast_pow,Int.cast_natCast,
        comp_eq _ _ _ (origin (anchorSite i + 128)) he,hd,
        Nat.cast_div (Nat.factorial_dvd_factorial he) (by positivity : (k.factorial:ℝ) ≠ 0)]
    rw [mul_pow,denom]
    push_cast
    rw [← hm]
    ring

def good (a : Ledger) (b u : ℤ) (i : Index) : Prop :=
    |priceInt a b u i| * 10^13 ≤ 16 * denom ∧ |b| ≤ 10 * scale

instance (a : Ledger) (b u : ℤ) (i : Index) : Decidable (good a b u i) := by
    unfold good
    infer_instance

theorem good_bound {a : Ledger} {b u : ℤ} {i : Index} (h : good a b u i) :
        |totalCost a ⟨1,0,b/(scale:ℝ)⟩ (u/(10:ℝ)^15) (origin (anchorSite i + 128))| ≤ 1.6e-12 ∧
            |(b:ℝ)/scale| ≤ 10 := by
    have hp : (0:ℝ) < denom := by exact_mod_cast (show 0 < denom by decide +kernel)
    have hd : (0:ℝ) < scale := by norm_num [scale]
    have hf : |(priceInt a b u i:ℝ)| * 10^13 ≤ 16 * (denom:ℝ) := by exact_mod_cast h.1
    rw [price_eq,abs_mul,abs_of_pos hp] at hf
    refine ⟨(mul_le_mul_iff_left₀ hp).mp (by linarith only [hf]),?_⟩
    rw [abs_div,abs_of_pos hd,div_le_iff₀ hd]
    exact_mod_cast h.2

/-- An integer approximation to twice the common energy at a cut, in units of 10⁻¹⁷. -/
def level : Fin 5 → ℤ :=
    ![44238412949333173,47495611038438053,53342440919218028,61137931781713215,
        70618709369146499]

def value (j : Fin 5) := (level j:ℝ) / 10^17

def edgeAt (i : Index) (r : Bool) := if r then CoreStart.edge i else CoreStart.start i

def endAt (i : Index) (r : Bool) := if r then Reference.base i else prev i 0

def actionInt (i : Index) (r : Bool) :=
    if r then ∑ k, Panel.coefficient i k else Panel.atLeft i

theorem action_eq (i : Index) (r : Bool) :
        signal i 0 (endAt i r) = (actionInt i r : ℝ)/10^15 := by
    cases r
    · rw [show endAt i false = prev i 0 from rfl, Panel.start_signal]
      simp only [actionInt,Bool.false_eq_true,if_false,Panel.atLeft,Int.cast_sum,
          Int.cast_mul,Int.cast_pow,Int.cast_neg,Int.cast_one,Finset.sum_div,Panel.scaled,
          div_mul_eq_mul_div]
    have h : 2 * (Reference.base i - prev i 0) / (cut i 0 - prev i 0) - 1 = 1 := by
        rw [cut_zero, mul_div_cancel_right₀ _ (by linarith only [Panel.nominal_width i])]
        norm_num
    have e (n : ℕ) : mode 1 n = 1 := by simpa using Panel.mode_cos 0 n
    simp only [signal,endAt,if_true,h,e,mul_one,actionInt,Int.cast_sum,Finset.sum_div,Panel.scaled]

def offset (j : Fin 5) (i : Index) (r : Bool) :=
    (actionInt i r - edgeAt i r)^2 - 25*10^13*level j

def energy (i : Index) (x : ℝ) :=
    let u := signal i 0 x
    ((u-x)^2 / 25 + Cal.moment false receiver u) / 2

def CheckedEnd (j : Fin 5) (i : Index) (r : Bool) :=
    ∃ a, Scan (anchorSite i + 128) atoms 8193 a ∧ a.bad = 0 ∧
        good a (offset j i r) (actionInt i r) i

theorem close {j : Fin 5} {i : Index} {r : Bool} (h : CheckedEnd j i r) :
        |energy i (endAt i r) - value j/2| ≤ 1e-15 := by
    obtain ⟨a,ha,he,hg⟩ := h
    have hx : endAt i r ∈ Icc (prev i 0) (Reference.base i) := by
        have p : prev i 0 ≤ Reference.base i := by linarith only [Panel.nominal_width i]
        cases r
        · exact ⟨le_rfl,p⟩
        exact ⟨p,le_rfl⟩
    have e : endAt i r = (edgeAt i r:ℝ) / 10^15 := by
        cases r
        · exact (CoreStart.scaledEnds i).1
        exact (CoreStart.scaledEnds i).2
    obtain ⟨hp,hq,_⟩ := CoreStartBase.bounds i _ hx
    rw [action_eq] at hp hq
    obtain ⟨k,m⟩ := good_bound hg
    have hvalid : Probe.Valid ⟨1,0,(offset j i r:ℝ)/scale⟩ :=
        ⟨by norm_num,by norm_num,m⟩
    have t := transfer table_eq data ha he hp hq hvalid k
    have eq (u c : ℝ) : target ⟨1,0,c⟩ u = Cal.moment false receiver u + c := by
        simp only [target,test,Cal.moment,Cal.test,Bool.false_eq_true,if_false,
            mul_zero,zero_mul,add_zero,one_mul,sub_zero]
        have h₀ := (CoreStart.receiver_moderate.err u).sq
        rw [integral_add (h₀.integrable _ _) (integrable_const _)]
        simp
    rw [eq,mesh] at t
    rw [energy,action_eq,e,value]
    unfold offset scale at t
    push_cast at t
    rw [abs_le] at t ⊢
    constructor <;> linarith only [t]

theorem certified (j : Fin 5) : CheckedEnd j j.castSucc true ∧ CheckedEnd j j.succ false := by
    fin_cases j
    · exact ⟨⟨_,scan0_8193,by decide +kernel,by decide +kernel⟩,
             ⟨_,scan1_8193,by decide +kernel,by decide +kernel⟩⟩
    · exact ⟨⟨_,scan1_8193,by decide +kernel,by decide +kernel⟩,
             ⟨_,scan2_8193,by decide +kernel,by decide +kernel⟩⟩
    · exact ⟨⟨_,scan2_8193,by decide +kernel,by decide +kernel⟩,
             ⟨_,scan3_8193,by decide +kernel,by decide +kernel⟩⟩
    · exact ⟨⟨_,scan3_8193,by decide +kernel,by decide +kernel⟩,
             ⟨_,scan4_8193,by decide +kernel,by decide +kernel⟩⟩
    · exact ⟨⟨_,scan4_8193,by decide +kernel,by decide +kernel⟩,
             ⟨_,scan5_8193,by decide +kernel,by decide +kernel⟩⟩

theorem tie (j : Fin 5) :
        |energy j.castSucc (Reference.base j.castSucc) -
            energy j.succ (prev j.succ 0)| ≤ 2e-15 := by
    obtain ⟨a,b⟩ := certified j
    have ha := close a
    have hb := close b
    simp only [endAt,if_true,Bool.false_eq_true,if_false] at ha hb
    rw [abs_le] at ha hb ⊢
    constructor <;> linarith only [ha,hb]

namespace Diagonal

open CoreStartBase.Fourier

def diffMode (w : ℝ) (n : ℕ) := deriv (fun y => mode y n) w

theorem step (w : ℝ) (n : ℕ) :
        diffMode w (n+2) = 2*mode w (n+1) + 2*w*diffMode w (n+1) - diffMode w n := by
    have d₀ := ((Cal.mode_smooth n).differentiable le_rfl w).hasDerivAt
    have d₁ := ((Cal.mode_smooth (n+1)).differentiable le_rfl w).hasDerivAt
    have d : HasDerivAt (fun y : ℝ => 2*y) 2 w := by
        simpa using (hasDerivAt_id' w).const_mul (2:ℝ)
    exact ((d.mul d₁).sub d₀).deriv

/-- Integer polynomial for 2 zⁿ times the derivative of mode n. -/
def differentiated : ℕ → Code
    | 0 => num 0
    | 1 => times (num 2) (mon 1)
    | n+2 =>
        minus (plus (times (num 2) (times (mon 1) (plus (mon (2*(n+1))) (mon 0))))
            (times (plus (mon 2) (mon 0)) (differentiated (n+1))))
            (times (mon 2) (differentiated n))

variable {z : ℂ}

theorem differentiated_spec {w : ℝ} (e : 2*(w:ℂ)*z = z^2+1) (n : ℕ) :
        Carries z (differentiated n) (2*(diffMode w n:ℂ)*z^n) := by
    have eq (k : ℕ) : 2*(Reference.mode w k:ℂ)*z^k = z^(2*k)+1 := by
        induction k using Nat.twoStepInduction with
        | zero => simp [Reference.mode]; norm_num
        | one => simpa [Reference.mode] using e
        | more k a b =>
            rw [Reference.mode]
            push_cast
            rw [show 2*(k+2) = 2*k+4 by omega, pow_add z (2*k) 4, pow_succ z (k+1)]
            rw [show 2*(k+1) = 2*k+2 by omega, pow_add z (2*k) 2] at b
            rw [show 2*((2*(w:ℂ)*Reference.mode w (k+1)-Reference.mode w k))*(z^(k+1)*z) =
                2*(w:ℂ)*z*(2*(Reference.mode w (k+1):ℂ)*z^(k+1)) -
                z^2*(2*(Reference.mode w k:ℂ)*z^k) by ring]
            rw [e,a,b]
            ring
    induction n using Nat.twoStepInduction with
    | zero => simpa [differentiated,diffMode,mode] using (Carries.const (z := z) 0)
    | one =>
        simpa [differentiated,diffMode,mode] using
            ((Carries.const (z := z) 2).mul (Carries.shift 1))
    | more n a b =>
        have h := (Carries.const (z := z) 2).mul ((Carries.shift 1).mul
            ((Carries.shift (2*(n+1))).add (Carries.shift 0)))
        have g := ((Carries.shift 2).add (Carries.shift 0)).mul b
        refine ((h.add g).sub ((Carries.shift 2).mul a)).congr ?_
        rw [step,pow_zero,← eq (n+1),← e]
        push_cast
        ring

def width (i : Index) := CoreStart.edge i - CoreStart.start i

def slopeCode (i : Index) := sumCode (fun j =>
    times (num (Panel.coefficient i (Fin.ofNat 16 j)))
        (times (differentiated j) (mon (15-j)))) 16

theorem width_eq (i : Index) :
        (width i : ℝ) = (Reference.base i - prev i 0) * 10^15 := by
    obtain ⟨p,q⟩ := CoreStart.scaledEnds i
    unfold CoreStart.lower at p
    unfold CoreStart.upper at q
    rw [q,p,width,Int.cast_sub]
    ring

theorem slope_eq (i : Index) (x : ℝ) :
        Panel.slope i x * width i =
            ∑ j : Fin 16, (Panel.coefficient i j:ℝ) * (2*diffMode (Fourier.phase i x) j) := by
    have hp : 0 < Reference.base i - prev i 0 := sub_pos.mpr (CoreStart.order i)
    let c (j : Fin 16) := phasePoly (curves i j) 0
    have dw : HasDerivAt (Fourier.phase i) (2 / (Reference.base i - prev i 0)) x := by
        have dy := ((hasDerivAt_id' x).sub_const (prev i 0)).const_mul (2:ℝ)
        simpa only [mul_one] using (dy.div_const (Reference.base i - prev i 0)).sub_const 1
    have ds : HasDerivAt (signal i 0)
            ((∑ j : Fin 16, c j * diffMode (Fourier.phase i x) j) *
                (2 / (Reference.base i - prev i 0))) x := by
        change HasDerivAt (fun a => signal i 0 a) _ x
        simp only [signal,cut_zero]
        rw [Finset.sum_mul]
        apply HasDerivAt.fun_sum
        intro j _
        rw [mul_assoc]
        exact ((((Cal.mode_smooth j).differentiable le_rfl (Fourier.phase i x)).hasDerivAt.comp x
            dw).const_mul (c j))
    rw [Panel.slope,ds.deriv,width_eq,Finset.sum_mul,Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    rw [show c j = (Panel.coefficient i j:ℝ)/10^15 from Panel.scaled _ _]
    field_simp

theorem slope_spec (i : Index) (x : ℝ) (hz : 2*(Fourier.phase i x:ℂ)*z = z^2+1) :
        Carries z (slopeCode i) ((Panel.slope i x:ℂ)*width i*z^15) := by
    let f (j : ℕ) := Panel.coefficient i (Fin.ofNat 16 j)
    have p := sum_spec (z := z)
        (f := fun j => times (num (f j)) (times (differentiated j) (mon (15-j))))
        (g := fun j => (f j:ℂ) * ((2*(diffMode (Fourier.phase i x) j:ℂ)*z^j) * z^(15-j)))
        16 fun j _ => (Carries.const _).mul ((differentiated_spec hz j).mul (Carries.shift _))
    refine p.congr ?_
    rw [← Complex.ofReal_intCast,← Complex.ofReal_mul,slope_eq,Complex.ofReal_sum,
        Finset.sum_mul,← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun j _ => ?_
    have hj : Fin.ofNat 16 j.val = j := Fin.ext (Nat.mod_eq_of_lt j.isLt)
    simp only [f,hj,mul_assoc,← pow_add,Nat.add_sub_of_le (show j.val ≤ 15 by omega)]
    push_cast
    ring

def firstCode (a : Ledger) (i : Index) (k : ℕ) :=
    minus (times H (momentCode a 1 k)) (times (action i) (momentCode a 0 k))

def bendCode (a : Ledger) (i : Index) (k : ℕ) :=
    let t := delta i
    let v := minus (times H (firstCode a i (k+1))) (times t (firstCode a i k))
    let w := minus (times (power H 2) (squareCode a i (k+2)))
        (times (times (num 2) (times t H)) (squareCode a i (k+1)))
    minus (plus w (times (power t 2) (squareCode a i k))) (times (times (num 4) (power H 2)) v)

theorem first_spec (a : Ledger) (i : Index) {u : ℝ}
        (ha : Carries z (action i) (↑(60+u:ℝ)*Fourier.denom z)) {k : ℕ} (hk : k ≤ 32) :
        Carries z (firstCode a i k) (↑(first a (60+u) k) * L * Fourier.denom z) := by
    refine ((H_spec.mul (moment_spec a (by decide : 1 ≤ 2) hk)).sub
        (ha.mul (moment_spec a (by decide : 0 ≤ 2) hk))).congr ?_
    rw [first]
    push_cast
    ring

theorem bend_spec (a : Ledger) (i : Index) {u c : ℝ}
        (ha : Carries z (action i) (↑(60+u:ℝ)*Fourier.denom z))
        (hd : Carries z (delta i) (↑(u-c)*Fourier.denom z)) {k : ℕ} (hk : k < 31) :
        Carries z (bendCode a i k) (↑(bend a u c k) * L * Fourier.denom z ^ 4) := by
    have v := (H_spec.mul (first_spec a i ha (show k+1 ≤ 32 by omega))).sub
        (hd.mul (first_spec a i ha (show k ≤ 32 by omega)))
    have w := ((H_spec.pow 2).mul (square_spec a i ha (show k+2 ≤ 32 by omega))).sub
        (((Carries.const 2).mul (hd.mul H_spec)).mul
            (square_spec a i ha (show k+1 ≤ 32 by omega)))
    refine ((w.add ((hd.pow 2).mul (square_spec a i ha (show k ≤ 32 by omega)))).sub
        (((Carries.const 4).mul (H_spec.pow 2)).mul v)).congr ?_
    simp only [bend]
    push_cast
    ring

def probe (d : ℝ) : Probe := ⟨-d,d,(52*d-2)/25⟩

def termCode (a : Ledger) (i : Index) (k : ℕ) :=
    let D := slopeCode i
    let W := times (num (width i)) (mon 15)
    let t := minus (bendCode a i k) (times (power H 2) (squareCode a i k))
    let v := minus (times (num 52) D) (times (num 2) W)
    plus (times (times (num 25) D) t) (times v (times (power H 4) (momentCode a 0 k)))

theorem term_spec (a : Ledger) (i : Index) {u c d : ℝ}
        (ha : Carries z (action i) (↑(60+u:ℝ)*Fourier.denom z))
        (hd : Carries z (delta i) (↑(u-c)*Fourier.denom z))
        (hs : Carries z (slopeCode i) ((d:ℂ)*width i*z^15)) {k : ℕ} (hk : k < 31) :
        Carries z (termCode a i k)
            (↑(component a (probe d) u c k) * L * Fourier.denom z ^ 4 * 25 * width i * z^15) := by
    have h : k ≤ 32 := by omega
    have t := (bend_spec a i ha hd hk).sub ((H_spec.pow 2).mul (square_spec a i ha h))
    have v := ((Carries.const 52).mul hs).sub
        ((Carries.const 2).mul ((Carries.const (width i)).mul (Carries.shift 15)))
    refine ((((Carries.const 25).mul hs).mul t).add
        (v.mul ((H_spec.pow 4).mul (moment_spec a (by decide : 0 ≤ 2) h)))).congr ?_
    simp only [component,probe]
    push_cast
    ring

def code (a : Ledger) (i : Index) :=
    sumCode (fun k => times (times (termCode a i k) (power (delta i) k))
        (times (power H (30-k)) (num (↑(Nat.factorial 32 / k.factorial))))) 31

def weight (i : Index) := multiplier * 25 * width i

theorem weight_pos (i : Index) : 0 < weight i := by
    have t : (0:ℝ) < width i := by
        rw [width_eq]
        exact mul_pos (sub_pos.mpr (CoreStart.order i)) (by norm_num)
    exact mul_pos (by decide +kernel) (by exact_mod_cast t)

theorem code_spec (a : Ledger) (i : Index) (x : ℝ)
        (hz : 2*(Fourier.phase i x:ℂ)*z = z^2+1) :
        let u := signal i 0 x
        let c := origin (anchorSite i + 128)
        Carries z (code a i)
            ((totalCost a (probe (Panel.slope i x)) u c:ℂ) * weight i * (z^15)^35) := by
    let u := signal i 0 x
    let c := origin (anchorSite i + 128)
    let d := Panel.slope i x
    obtain ⟨ha,hd,_⟩ := coord_spec i x hz
    have hs := slope_spec i x hz
    change Carries z (code a i) ((totalCost a (probe d) u c:ℂ) * weight i * (z^15)^35)
    rw [totalCost,Complex.ofReal_sum,Finset.sum_mul,Finset.sum_mul]
    refine sum_spec 31 fun k hk => ?_
    refine (((term_spec a i ha hd hs hk).mul (hd.pow k)).mul
        ((H_spec.pow (30-k)).mul (Carries.const _))).congr ?_
    have v : (↑(Nat.factorial 32 / k.factorial : ℕ):ℂ) = (Nat.factorial 32:ℂ)/k.factorial := by
        rw [Nat.cast_div (Nat.factorial_dvd_factorial (by omega : k ≤ 32))
            (Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k))]
    have eq : (weight i:ℂ) * (z^15)^35 =
            (L:ℂ) * Fourier.denom z ^ 34 * (Nat.factorial 32:ℂ) * 25 * width i * z^15 := by
        unfold weight multiplier Fourier.denom unitZ
        push_cast
        ring
    rw [show Fourier.denom z ^ 34 =
            Fourier.denom z ^ 4 * Fourier.denom z ^ k * Fourier.denom z ^ (30-k) by
        rw [← pow_add,← pow_add, show 4+k+(30-k) = 34 by omega]] at eq
    change ((component a (probe d) u c k:ℂ) * L * Fourier.denom z ^ 4 * 25 * width i *
        z^15 * (↑(u-c)*Fourier.denom z)^k) *
        (Fourier.denom z^(30-k) * ↑(↑(Nat.factorial 32 / k.factorial):ℤ)) = _
    rw [mul_assoc _ (weight i:ℂ), eq, Int.cast_natCast, v]
    push_cast
    rw [mul_pow]
    ring

def check (a : Ledger) (i : Index) : Bool :=
    let p := code a i
    decide (a.bad = 0 ∧ 2*(p.budget:ℤ) < N ∧
        (normSum 11 p.val:ℤ)*10^10 ≤ weight i)

theorem sound {a : Ledger} {i : Index} (ok : check a i = true)
        (x : ℝ) (hx : x ∈ Icc (prev i 0) (Reference.base i)) :
        |totalCost a (probe (Panel.slope i x)) (signal i 0 x)
            (origin (anchorSite i + 128))| ≤ 1e-10 := by
    simp only [check, decide_eq_true_eq] at ok
    have d : 0 < Reference.base i - Reference.prev i 0 := sub_pos.mpr (CoreStart.order i)
    have t : Fourier.phase i x ∈ Icc (-1:ℝ) 1 := by
        rw [Fourier.phase,mem_Icc,le_sub_iff_add_le,sub_le_iff_le_add,le_div_iff₀ d,div_le_iff₀ d]
        constructor <;> linarith [hx.1,hx.2]
    let w := Fourier.phase i x
    let z := (w:ℂ) + ↑(Real.sqrt (1-w^2))*Complex.I
    have j : Real.sqrt (1-w^2) ^ 2 = 1 - w^2 := Real.sq_sqrt
        (sub_nonneg.mpr (by nlinarith only [show -1 ≤ w from t.1, show w ≤ 1 from t.2]))
    have e : 2*(w:ℂ)*z = z^2+1 := by
        unfold z
        simp only [sq] at j
        apply Complex.ext <;> simp [sq] <;> linarith only [j]
    have r : ‖z‖ = 1 := by
        rw [Complex.norm_def,Complex.normSq_apply]
        simp [z,← sq,j]
    obtain ⟨l,g,h⟩ := code_spec a i x e
    have m := h.extract r (lt_of_le_of_lt (by exact_mod_cast Nat.mul_le_mul_left 2 g)
        ok.2.1) 11
    have v : (0:ℝ) < weight i := by exact_mod_cast weight_pos i
    rw [norm_mul,norm_pow,norm_pow,r,one_pow,one_pow,mul_one,norm_mul,Complex.norm_real,
        Real.norm_eq_abs,Complex.norm_intCast,abs_of_pos v] at m
    have o : (normSum 11 (code a i).val:ℝ) * 10^10 ≤ (weight i:ℝ) := by
        exact_mod_cast ok.2.2
    apply le_of_mul_le_mul_right _ v
    exact m.trans (by linarith only [o])

/- Reuse the checked nominal observations on each band. -/
set_option maxHeartbeats 500000000 in
theorem checked (i : Index) :
        ∃ a, Scan (anchorSite i + 128) atoms 8193 a ∧ check a i = true := by
    fin_cases i
    · exact ⟨_,scan0_8193,by decide +kernel⟩
    · exact ⟨_,scan1_8193,by decide +kernel⟩
    · exact ⟨_,scan2_8193,by decide +kernel⟩
    · exact ⟨_,scan3_8193,by decide +kernel⟩
    · exact ⟨_,scan4_8193,by decide +kernel⟩
    · exact ⟨_,scan5_8193,by decide +kernel⟩

private theorem mode_bound {x : ℝ} (hx : x ∈ Icc (-1:ℝ) 1) (n : ℕ) :
        |diffMode x n| ≤ 3^n := by
    induction n using Nat.twoStepInduction with
    | zero => norm_num [diffMode,mode]
    | one => norm_num [diffMode,mode]
    | more n h₀ h₁ =>
        rw [step]
        refine (abs_sub _ _).trans ((add_le_add (abs_add_le _ _) h₀).trans ?_)
        rw [abs_mul, abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2)]
        have k := mul_le_mul (abs_le.mpr hx) h₁ (abs_nonneg _) zero_le_one
        have q : (1:ℝ) ≤ 3^n := one_le_pow₀ (by norm_num)
        rw [pow_succ,pow_succ]
        rw [pow_succ] at k
        linarith only [Panel.mode_bound hx (n+1),k,q]

def excess (i : Index) :=
    ∑ j : Fin 14, |Panel.coefficient i j.succ.succ| * 3^(j.val+2)

private theorem slope_check :
        ∀ i, width i ≤ 80 * (Panel.coefficient i 1 - excess i) ∧
            50 * (Panel.coefficient i 1 + excess i) ≤ width i := by decide +kernel

theorem slope_bounds (i : Index) {x : ℝ} (hx : x ∈ Icc (prev i 0) (Reference.base i)) :
        0.025 ≤ Panel.slope i x ∧ Panel.slope i x ≤ 0.04 := by
    let c (j : Fin 16) := (Panel.coefficient i j:ℝ)
    let d := diffMode (Fourier.phase i x)
    have hp : 0 < Reference.base i - prev i 0 := sub_pos.mpr (CoreStart.order i)
    have hw : Fourier.phase i x ∈ Icc (-1:ℝ) 1 := by
        rw [Fourier.phase,mem_Icc,le_sub_iff_add_le,sub_le_iff_le_add,le_div_iff₀ hp,div_le_iff₀ hp]
        constructor <;> linarith [hx.1,hx.2]
    have hq : (0:ℝ) < width i := by rw [width_eq]; positivity
    have hu : |∑ j : Fin 14, c j.succ.succ * (2*d (j.val+2))| ≤ 2 * (excess i:ℝ) := by
        rw [excess,Int.cast_sum,Finset.mul_sum]
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
        simp only [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2),Int.cast_mul,Int.cast_abs,
            Int.cast_pow,Int.cast_ofNat]
        rw [mul_left_comm]
        exact mul_le_mul_of_nonneg_left
            (mul_le_mul_of_nonneg_left (mode_bound hw _) (abs_nonneg _)) (by norm_num)
    have h := slope_eq i x
    change Panel.slope i x * width i = ∑ j : Fin 16, c j * (2*d j) at h
    rw [Fin.sum_univ_succ, Fin.val_zero, show d 0 = 0 by simp [d,diffMode,mode],
        mul_zero, mul_zero, zero_add, Fin.sum_univ_succ] at h
    change Panel.slope i x * width i = c 1 * (2*d 1) +
        ∑ j : Fin 14, c j.succ.succ * (2*d (j.val+2)) at h
    rw [show d 1 = 1 by simp [d,diffMode,mode],mul_one] at h
    have k : (width i:ℝ) ≤ 80 * (c 1 - (excess i:ℝ)) ∧
            50 * (c 1 + (excess i:ℝ)) ≤ width i := by
        unfold c
        exact_mod_cast slope_check i
    constructor <;> apply le_of_mul_le_mul_right _ hq <;> linarith only [k,h,abs_le.mp hu]

/-- Second variation of the half-energy of the nominal receiver,
including the input penalty. -/
def curvature (u : ℝ) :=
    let v := err receiver u
    ((∫ y, ((y^2-1) * (v y)^2 - 4*y*v y) ∂noise) + 2.08)/2

theorem target_eq (d u : ℝ) : target (probe d) u = 2 * (d*curvature u - 0.04) := by
    let v := err receiver u
    have h := CoreStart.receiver_moderate.err u
    have hp := ((moderate_id.sq.sub (moderate_const 1)).mul h.sq).sub
        (((moderate_const 4).mul moderate_id).mul h)
    have e (y : ℝ) : test (probe d) y (v y) =
            d*((y^2-1)*(v y)^2 - 4*y*v y) + (52*d-2)/25 := by
        unfold test probe
        ring
    change (∫ y, test (probe d) y (v y) ∂noise) = _
    simp only [e]
    rw [integral_add ((hp.integrable 0 1).const_mul d) (integrable_const _),
        integral_const_mul]
    simp [curvature,noise]
    ring

theorem diagonal (i : Index) {x : ℝ} (hx : x ∈ Icc (prev i 0) (Reference.base i)) :
        |0.04 / Panel.slope i x - curvature (signal i 0 x)| ≤ 3e-12 := by
    obtain ⟨a,ha,he⟩ := checked i
    obtain ⟨h,j,_⟩ := CoreStartBase.bounds i x hx
    have hv := slope_bounds i hx
    have hg : (probe (Panel.slope i x)).Valid := by
        simp only [probe,Probe.Valid,abs_le]
        constructor
        · constructor <;> linarith only [hv]
        constructor <;> constructor <;> linarith only [hv]
    have hc : a.bad = 0 := (of_decide_eq_true he).1
    have ht := transfer table_eq data ha hc h j hg (sound he x hx)
    have hp : 0 < Panel.slope i x := lt_of_lt_of_le (by norm_num) hv.1
    rw [target_eq,abs_le,mesh] at ht
    rw [div_sub' hp.ne',abs_div,abs_of_pos hp,div_le_iff₀ hp,abs_le]
    constructor <;> linarith only [ht,hv]

end Diagonal

end
end Witsenhausen.Anchor.Discharge.CoreStepsCert.ReferenceEnergy
