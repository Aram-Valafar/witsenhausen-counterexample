import Discharge.CoreStartBase
import Discharge.CalLinksBands
import Discharge.EarlyBoard
import Discharge.Calibration

/-! Calibration sheet residuals.

The incident receivers depend only on the nominal curves. Translating each
paired law first gives fixed support bounds for quadrature on an observation
lattice centred at the current curve. Complex bounds in phase and in the
local position then control tensor interpolation, including rounded nodes.

Exact reflection reduces each sheet to one half of the tiles. The kernel
checks each phase row against its source data, then checks a bound on the
sum of absolute cosine coefficients using packed integer arithmetic. -/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal NNReal

namespace Witsenhausen.Anchor.Discharge.CalSheetResidual

open Frozen

set_option maxHeartbeats 3000000
set_option maxRecDepth 4096

namespace Observation

open Filter Asymptotics
variable {law : Cloud}

noncomputable section

def mesh : ℝ := 1 / 48

def test (b u t g : ℝ) := (t*(g-u)^2 - 2*(g-u)) + b

def integrand (law : Cloud) (b u c t : ℝ) :=
    phi (t - (u-c)) * test b u (t - (u-c)) (law.predict (c+t))

theorem value_eq (mod : Moderate law.predict) (b u c : ℝ) :
        (∫ t, integrand law b u c t) = Cal.moment true law.predict u + b := by
    have h := mod.err u
    have d := (moderate_id.mul h.sq).sub ((moderate_const 2).mul h)
    rw [Cal.first_eq mod,velocity_integral mod]
    have a : (∫ _ : ℝ, b ∂noise) = b := by simp
    conv_rhs => rhs; rw [← a]
    rw [← integral_add (d.integrable _ _) (integrable_const _), Lateral.Budget.normal]
    conv_rhs => rw [← integral_sub_right_eq_self _ (u-c)]
    refine integral_congr_ae (.of_forall fun t => ?_)
    simp only [integrand, test, err, show u + (t - (u-c)) = c+t by ring]

def extReceiver (law : Cloud) (z : ℂ) := Frozen.moment law 1 z / Frozen.moment law 0 z

theorem re_axis (x : ℝ) : extReceiver law x = (law.predict x : ℂ) := by
    have n : (phi x:ℂ) * Frozen.moment law 1 x = ↑(law.num x) := by
        simpa only [pow_one] using real_moment law 1 x
    have d : (phi x:ℂ) * Frozen.moment law 0 x = ↑(law.den x) := by
        simpa only [pow_zero,one_mul,Cloud.raw,Cloud.den] using real_moment law 0 x
    rw [extReceiver, Cloud.predict,
        Complex.ofReal_div, ← n, ← d, mul_div_mul_left _ _ (Complex.ofReal_ne_zero.mpr
            (phi_pos x).ne')]

theorem strip : Width 6 0.24 := ⟨by norm_num,by linarith [Real.pi_gt_three]⟩

variable (cap : Bounded law 6)
include cap in
theorem ext_bound {z : ℂ} (h : |z.im| ≤ 0.24) : ‖extReceiver law z‖ ≤ 120 := by
    rw [extReceiver, norm_div, div_le_iff₀ (cap.positive strip h)]
    have a := cap.upper 1 z
    rw [pow_one] at a
    have b := mul_le_mul_of_nonneg_right (beam_bound cap.width strip (by norm_num))
        (laplace_pos law z.re).le
    linarith only [a,b,cap.lower strip h]

def extensionAt (law : Cloud) (b u c : ℝ) (z : ℂ) :=
    let t := (mesh:ℂ)*z - ↑(u-c)
    let v := extReceiver law ((c:ℂ) + (mesh:ℂ)*z) - u
    (mesh:ℂ) * ((phi 0:ℂ)*Complex.exp (-(t^2/2)) * ((t*v^2 - 2*v) + b))

theorem real_line (b u c x : ℝ) :
        line (extensionAt law b u c) 0 x = ↑(mesh * integrand law b u c (mesh*x)) := by
    simp only [line, extensionAt, Complex.ofReal_zero, zero_mul, add_zero,
        ← Complex.ofReal_mul, ← Complex.ofReal_add, re_axis]
    rw [integrand, phi_exp (mesh*x-(u-c)), test]
    push_cast
    rfl

include cap in
theorem differential (b u c : ℝ) (z : ℂ) (hz : |z.im| ≤ 11.52) :
        DifferentiableAt ℂ (extensionAt law b u c) z := by
    have k : |((c:ℂ) + (mesh:ℂ)*z).im| ≤ 0.24 := by
        simp only [Complex.add_im, Complex.ofReal_im, zero_add, Complex.im_ofReal_mul,
            abs_mul, abs_of_pos (by norm_num [mesh] : 0 < mesh)]
        unfold mesh
        linarith
    have h : DifferentiableAt ℂ (fun w : ℂ => extReceiver law (c + mesh*w)) z :=
        (((cap.entire 1 _).div (cap.entire 0 _) (norm_pos_iff.mp (cap.positive strip k))).comp
            z (f := fun w : ℂ => c + mesh*w) (by fun_prop))
    have d : DifferentiableAt ℂ (fun w : ℂ => mesh*w - ↑(u-c)) z := by fun_prop
    exact ((((d.pow 2).div_const 2).neg.cexp.const_mul (phi 0 : ℂ)).mul
        (((d.mul ((h.sub_const (u:ℂ)).pow 2)).sub ((h.sub_const (u:ℂ)).const_mul 2)).add_const
            (b:ℂ))).const_mul (mesh:ℂ)

def bound (x : ℝ) := mesh * 2e7 * phi (mesh*x/2)

include cap in
theorem majorant {u b c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10)
        (y : ℝ) (p : |y| ≤ 11.52) (x : ℝ) :
        ‖line (extensionAt law b u c) y x‖ ≤ bound x := by
    let z : ℂ := x + y * Complex.I
    let t : ℂ := mesh*z - ↑(u-c)
    let a : ℂ := c + mesh*z
    let v : ℂ := extReceiver law a - u
    have hm : 0 < mesh := by norm_num [mesh]
    have q : |mesh*y| ≤ 0.24 := by
        rw [abs_mul, abs_of_pos hm]
        unfold mesh
        linarith
    have s : |a.im| ≤ 0.24 := by simpa [a,z] using q
    have r : |t.im| ≤ 0.24 := by simpa [t,z] using q
    have f : t.re = mesh*x - (u-c) := by simp [t,z]
    have g : ‖v‖ ≤ 800 := (norm_sub_le _ _).trans (by
        rw [Complex.norm_real, Real.norm_eq_abs]
        linarith only [ext_bound cap s,j])
    have w : ‖t‖ ≤ |mesh*x| + 1 := by
        refine (Complex.norm_le_abs_re_add_abs_im t).trans ?_
        rw [f]
        linarith only [r,abs_sub (mesh*x) (u-c),h]
    have e : ‖(t*v^2-2*v) + b‖ ≤ 1e6 * (|mesh*x|+2) := by
        refine (norm_add_le _ _).trans ((add_le_add (norm_sub_le _ _) le_rfl).trans ?_)
        rw [norm_mul, norm_pow, norm_mul, Complex.norm_ofNat, Complex.norm_real, Real.norm_eq_abs]
        have m := mul_le_mul w (pow_le_pow_left₀ (norm_nonneg _) g 2)
            (sq_nonneg _) (by positivity)
        linarith only [k,m,g,abs_nonneg (mesh*x)]
    have l : Real.exp (t.im^2/2) ≤ 2 := by
        have i : t.im^2/2 ≤ 0.5 := by
            nlinarith only [sq_le_sq.mpr (r.trans (le_abs_self _))]
        exact (Real.exp_le_exp.mpr i).trans (by exp_bound)
    change ‖(mesh:ℂ) * ((phi 0 * Complex.exp (-(t^2/2))) * ((t*v^2-2*v) + b))‖ ≤ _
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hm, norm_mul,
        Frozen.size, f, bound, mul_assoc mesh]
    refine mul_le_mul_of_nonneg_left ?_ hm.le
    refine (mul_le_mul (mul_le_mul_of_nonneg_left l (phi_pos _).le) e (norm_nonneg _)
        (by have := phi_pos (mesh*x-(u-c)); positivity)).trans ?_
    linarith only [CoreStartBase.Observation.envelope (t := mesh*x) h]

include cap in
theorem tube {u b c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10) :
        Tube (extensionAt law b u c) bound 11.52 4e7 := by
    have p : 0 < mesh/2 := by norm_num [mesh]
    have eq : bound = fun x => mesh*2e7 * phi (mesh/2*x) := by
        ext x
        rw [bound,div_mul_eq_mul_div]
    refine ⟨by norm_num,by norm_num,differential cap _ _ _,majorant cap h j k,?_,?_,?_⟩
    · rw [eq]
      exact ((integrable_comp_mul_left_iff _ p.ne').mpr
          (show Integrable phi volume from integrable_gaussianPDFReal 0 1)).const_mul _
    · rw [eq, integral_const_mul, Measure.integral_comp_mul_left, abs_of_pos (inv_pos.mpr p),
          smul_eq_mul, show (∫ x, phi x) = 1 from integral_gaussianPDFReal_eq_one 0
              (one_ne_zero : (1:NNReal) ≠ 0)]
      norm_num [mesh]
    rw [eq]
    apply IsBigO.const_mul_left
    refine isBigO_iff.mpr ⟨2*phi 0/(mesh/2)^2,?_⟩
    filter_upwards [tendsto_norm_cocompact_atTop.eventually (eventually_ge_atTop (1:ℝ))]
        with x hx
    have a : 0 < |x| := lt_of_lt_of_le zero_lt_one hx
    simp only [Frozen.span, Real.norm_eq_abs, abs_of_pos (phi_pos _),
        Real.rpow_neg (abs_nonneg _), Real.rpow_two, abs_of_nonneg (by positivity : 0 ≤ (|x|^2)⁻¹)]
    rw [← div_eq_mul_inv, le_div_iff₀ (by positivity), le_div_iff₀ (by positivity)]
    rw [sq_abs]
    linarith only [quadratic (mesh/2*x)]

include cap in
theorem receiver_bound (y : ℝ) : |law.predict y| ≤ 38 := by
    have h : law.Within (-6) 6 := ⟨by norm_num,cap.support.mono fun _ t => abs_le.mp t⟩
    exact (abs_le.mpr (h.predict y)).trans (by norm_num)

include cap in
theorem real_tail {u b c t : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10)
        (l : 10.65 ≤ |t|) :
        |integrand law b u c t| ≤ 2e5 * phi (|t|-0.25) := by
    let v := law.predict (c+t)-u
    have a : |v| ≤ 76 := (abs_sub _ _).trans (by linarith only [j,receiver_bound cap (c+t)])
    have r : |test b u (t-(u-c)) (law.predict (c+t))| ≤ 6000 * (|t|+1) := by
        unfold test
        refine (abs_add_le _ _).trans ((add_le_add (abs_sub _ _) k).trans ?_)
        rw [abs_mul, abs_pow, abs_mul, abs_of_pos (by norm_num : (0:ℝ)<2)]
        have q := mul_le_mul ((abs_sub t (u-c)).trans (add_le_add le_rfl h))
            (pow_le_pow_left₀ (abs_nonneg _) a 2) (sq_nonneg _) (by positivity)
        unfold v at a q
        linarith only [q,a,l]
    have e : 6000 * (|t|+1) ≤ 2e5 * Real.exp ((t-(u-c))^2/2-(|t|-0.25)^2/2) := by
        have p : |t| - 0.14 ≤ |t-(u-c)| := by linarith [abs_sub_abs_le_abs_sub t (u-c)]
        have q := pow_le_pow_left₀ (by linarith : 0 ≤ |t|-0.14) p 2
        rw [sq_abs (t-(u-c))] at q
        linarith only [l,q,Real.add_one_le_exp ((t-(u-c))^2/2-(|t|-0.25)^2/2)]
    rw [integrand, abs_mul, abs_of_pos (phi_pos _)]
    refine (mul_le_mul_of_nonneg_left (r.trans e) (phi_pos _).le).trans_eq ?_
    rw [phi_exp (t-(u-c)), phi_exp (|t|-0.25), mul_left_comm _ (2e5:ℝ), mul_assoc,
        ← Real.exp_add]
    ring_nf

include cap in
theorem price {u b c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10)
        (n : ℕ) (m : ℤ) (e : |(m:ℝ)| = n + 512 + 1) :
        ‖line (extensionAt law b u c) 0 m‖ ≤ (0.98:ℝ)^n * 2e-20 := by
    have p : 0 < mesh := by norm_num [mesh]
    have t : |mesh*m| = mesh * (n + 512 + 1) := by rw [abs_mul, abs_of_pos p, e]
    rw [real_line, Complex.norm_real, Real.norm_eq_abs, abs_mul, abs_of_pos p]
    refine (mul_le_mul_of_nonneg_left (real_tail cap h j k ?_) p.le).trans ?_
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
        linarith only [Real.add_one_le_exp (10.4*(1/48))]
    have d : phi 10.4 ≤ 4e-24 := by
        rw [phi_exp]
        exact (mul_le_of_le_one_left (Real.exp_pos _).le (phi_zero_lt.le.trans
            (by norm_num))).trans ((decays 54 (by norm_num)).trans (by norm_num))
    have w := g.trans (mul_le_mul (pow_le_pow_left₀ (Real.exp_pos _).le r n) d
        (phi_pos _).le (by positivity))
    unfold mesh at w ⊢
    linarith only [w,show (0:ℝ) ≤ 0.98^n by positivity]

def loc (i : ℕ) : ℝ := ((i:ℝ) - 512) / 48

theorem grid_eq (law : Cloud) (b u c : ℝ) :
        centeredSum 512 (fun m : ℤ => line (extensionAt law b u c) 0 m) =
            ↑(mesh * ∑ i ∈ Finset.range 1025, integrand law b u c (loc i)) := by
    let f := integrand law b u c
    have a : (∑ i ∈ Finset.range 1025, f (loc i)) =
            f 0 + ∑ j : Fin 512, (f (mesh*(j.val+1)) + f (-(mesh*(j.val+1)))) := by
        rw [show 1025 = 512 + (512+1) from rfl, Finset.sum_range_add,
            Finset.sum_range_succ' (fun j => f (loc (512+j))) 512,
            Finset.sum_add_distrib, ← Fin.sum_univ_eq_sum_range,
            ← Fin.sum_univ_eq_sum_range]
        have t := Equiv.sum_comp (Fin.revPerm (n := 512)) (fun j => f (loc j.val))
        rw [← t]
        simp only [loc, Fin.revPerm_apply, Fin.val_rev, mesh, Nat.cast_add, Nat.cast_one,
            Nat.cast_ofNat, add_zero, sub_self, zero_div]
        have r (j : Fin 512) :
                (((512 - (j.val+1):ℕ):ℝ) - 512)/48 = -(1/48*(j.val+1)) := by
            rw [Nat.cast_sub (by omega)]
            push_cast
            ring
        have s (j : Fin 512) :
                ((512:ℝ)+(j.val+1)-512)/48 = 1/48*(j.val+1) := by ring
        simp only [r,s]
        ring
    rw [a, centeredSum]
    simp only [pairAt, real_line, Int.cast_zero, mul_zero, Int.cast_add, Int.cast_natCast,
        Int.cast_one, Int.cast_neg, mul_neg, Finset.mul_sum, mul_add, Complex.ofReal_add,
        Complex.ofReal_sum, f]

include cap in
theorem grid_bound {u b c : ℝ} (h : |u-c| ≤ 0.14) (j : |u| ≤ 38) (k : |b| ≤ 10) :
        |Cal.moment true law.predict u + b - mesh *
            ∑ i ∈ Finset.range 1025, integrand law b u c (loc i)| ≤ 4e-18 := by
    have d := tube cap h j k
    have l : (∫ x, line (extensionAt law b u c) 0 x) = ↑(Cal.moment true law.predict u + b) := by
        rw [← value_eq (show Moderate law.predict from
            (show law.Within (-6) 6 from ⟨by norm_num,cap.support.mono fun _ t =>
                abs_le.mp t⟩).bounded_predict) b u c,
            ← scaled_integral (by norm_num [mesh] : 0 < mesh),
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
    have v : ‖(∑' n : ℤ, line (extensionAt law b u c) 0 n) -
            centeredSum 512 (fun n => line (extensionAt law b u c) 0 n)‖ ≤ 3e-18 := by
        refine (truncate d.samples 512 (by norm_num : (0:ℝ) ≤ 0.98) (by norm_num)
            (K := 4e-20) ?_).trans (by norm_num)
        intro n
        refine (norm_add_le _ _).trans ((add_le_add (price cap h j k n _ ?_)
            (price cap h j k n _ ?_)).trans_eq (by ring))
        · push_cast
          exact abs_of_nonneg (by positivity)
        push_cast
        rw [abs_neg,abs_of_nonneg (by positivity)]
    rw [grid_eq] at v
    have a := (norm_add_le _ _).trans (add_le_add (p.trans t) v)
    rw [sub_add_sub_cancel, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at a
    exact a.trans (by norm_num)

end
end Observation

open Cal Shape

noncomputable section

def center (p : Curve) := if p.mirror then -p.coeff 0 else p.coeff 0
def half (p : Curve) := (p.b-p.a)/2
def point (p : Curve) (s : ℝ) := (p.a+p.b)/2 + half p*s
def action (p : Curve) (s : ℝ) := p.physical (point p s)

structure Band (p : Curve) : Prop where
    length : half p ∈ Icc (2:ℝ) 5
    bounds : -41 ≤ p.a ∧ p.b ≤ 41
    signal : |center p| ≤ 38
    radius : (∑ j : Fin 15, |p.coeff j.succ|) ≤ 0.14
    disc : (∑ j : Fin 15, |p.coeff j.succ| * 9^(j.val+1)) ≤ 2

variable {p q : Curve}

theorem Band.ordered (h : Band p) : p.a < p.b := by
    have := h.length.1
    unfold half at this
    linarith

theorem Band.arc (h : Band p) : Arc p.signal (center p - 0.14) (center p + 0.14) := by
    have hc := p.smooth_physical.continuous.comp (Q_smooth h.ordered).cont
    refine ⟨hc.measurable,?_,fun _ _ => hc.continuousAt⟩
    intro t _
    have b : |p.signal t - center p| ≤ 0.14 :=
        (curve_dev p h.ordered (Q_in h.ordered t)).trans h.radius
    exact ⟨by linarith [(abs_le.mp b).1],by linarith [(abs_le.mp b).2]⟩

theorem Band.point_mem (h : Band p) {s : ℝ} (hs : |s| ≤ 1) :
        point p s ∈ Icc p.a p.b := by
    have t : |half p*s| ≤ half p := by
        rw [abs_mul,abs_of_pos (show 0 < half p by linarith [h.length.1])]
        exact mul_le_of_le_one_right (by linarith [h.length.1]) hs
    rw [abs_le] at t
    unfold point half at *
    constructor <;> linarith only [t]

theorem Band.dev (h : Band p) {s : ℝ} (hs : |s| ≤ 1) :
        |action p s - center p| ≤ 0.14 :=
    (curve_dev p h.ordered (h.point_mem hs)).trans h.radius

theorem Band.pos (h : Band p) : 0 < p.m := Anchor.source_Ioo h.ordered

theorem mass_small (p : Curve) : p.m / 2 ≤ 1 / 2 := by
    have v : p.m ≤ 1 := by
        unfold Curve.m Shape.mass
        exact (measureReal_mono (subset_univ _)).trans_eq (by simp)
    linarith

def pair (p q : Curve) := fit p.m q.m p.signal q.signal

def slopeTerm (u c t g : ℝ) :=
    phi (t - (u-c)) * Observation.test 0 u (t - (u-c)) g

def lattice (u c : ℝ) (g : ℝ → ℝ) :=
    Observation.mesh * ∑ i ∈ Finset.range 1025,
        slopeTerm u c (Observation.loc i) (g (c + Observation.loc i))

theorem pair_grid (hp : Band p) (hq : Band q) (gap : |center p - center q| ≤ 10)
        {u : ℝ} (hu : |u - center p| ≤ 0.14) :
        |Cal.moment true (pair p q) u - lattice u (center p) (pair p q)| ≤ 4e-18 := by
    let a := (center p + center q)/2
    have pm := half_pos hp.pos
    have qm := half_pos hq.pos
    let A := hp.arc.law pm
    let B := hq.arc.law qm
    have h : (A.merge B).predict = pair p q := by
        rw [Cal.Arc.fit_eq]
        simpa only [div_eq_inv_mul,pair] using
            fit_scale p.signal q.signal p.m q.m (show (0:ℝ) < 2⁻¹ by norm_num)
    have w : (A.merge B).Within (a - 6) (a + 6) := by
        have e := abs_le.mp gap
        unfold a
        exact ((hp.arc.within pm).enlarge (by linarith) (by linarith)).join
            ((hq.arc.within qm).enlarge (by linarith) (by linarith))
    have cap : Bounded ((A.merge B).rebase a) 6 := by
        refine ⟨by norm_num,?_,(w.rebase a).bound.mono fun t ht => ?_⟩
        · rw [Cloud.mass_rebase,Cloud.mass,Cloud.merge]
          simp only [measureReal_def,Measure.add_apply,ENNReal.toReal_add
              (measure_ne_top _ _) (measure_ne_top _ _)]
          change A.mass + B.mass ≤ 1
          rw [show A.mass = p.m/2 from hp.arc.mass pm,show B.mass = q.m/2 from hq.arc.mass qm]
          linarith only [mass_small p,mass_small q]
        rw [abs_le]
        constructor <;> linarith [ht.1,ht.2]
    have u0 : |(u-a) - (center p-a)| ≤ 0.14 := by rwa [sub_sub_sub_cancel_right]
    have u1 : |u-a| ≤ 38 := by
        unfold a
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp gap,abs_le.mp hu]
    have g := Observation.grid_bound cap u0 u1 (b := 0) (by norm_num)
    rw [Cloud.predict_rebase,Cal.first_eq (w.bounded_predict.err a),
        velocity_err w.bounded_predict] at g
    rw [← h,Cal.first_eq w.bounded_predict]
    simp only [add_sub_cancel,add_zero,Observation.integrand,Cloud.predict_rebase,err,
        Observation.test,sub_sub_sub_cancel_right,
        show ∀ t, a + (center p-a+t) = center p+t by intro t; ring] at g
    simpa only [lattice,slopeTerm,Observation.test,add_zero] using g

namespace Source

/- The public quadrature bound fixes these exact nodes. Giving the integers
here also makes the sampling rule available for arithmetic certificates. -/
def unit : ℤ := 10^89

def nodeList : List (ℤ × ℤ) :=
    [(-99944993445296264218185381764720819194303776394249847125012853586272624613367009601642475,
      141151639397343413571906171709048182833703195267548145838113316823493865957211958634377),
      (-99710287164272907846596653635227148142356241463383340684981222052987949020379815168281013,
      328316977466749580190051290237988359823071781861954630903622863187975396966268272255880),
      (-99288495101680190822810384090338051728703681200372299627821358509444521682746006715157191,
      515143601879088690825063475802335592854806742050500307242729889818196563398991132518331),
      (-98680315237583046580807339245460223606149075983667554233062774740164926425429322753240883,
      701027232186186329608132445567622581487516765270516992421281770860513377631049449013359),
      (-97886877855723377179618672995517478240860078515144474473952130688522659449992993810061256,
      885599607370615338395741352752975711654079341890774524505374308066953937138402462383677),
      (-96909669799878042592217093964428382178343421305524731475550227797059159753132862260823898,
      1068510816535189715895830768752297668477149362350386938036010110647519759614357174837941),
      (-95750524757769822566420330579685058776140113744281612565193240772898201341320122953889002,
      1249416561987375776778289136268610311932006205781234510501035979942412412306836181002604),
      (-94411618527253796500718097633072791938460833333760375780395158808663332920534659732803818,
      1427976905455419326655529295827919623183611909849797148902131304935168945506907369679542),
      (-92895464588091801057222379911871446739161884998693842276804305763389258039668090068726159,
      1603856495028515521816121217887276445649651771062734795792816336234007251635983031537269),
      (-91204909268867146992302984651383133351726543757177566541712591406157965822567443142915694,
      1776725078920065359435979545882641780572982257840819441610884524292299754527417519709439),
      (-89343126358809125619589704568611043668697429772027198482617736353335564092485182802388841,
      1946258086329427804301723141531633495923724928498231361367909661626274060772956397884427),
      (-87313611129877890528170816980532848377788232416253300202675823602250230355174841060009626,
      2112137221644055350981951970033962053790032954013742438795776286789150817842635768710057),
      (-85120173765443785111195000087711577285008459400748526127439211444651383892920834745943914,
      2274051055503575445593134306345836666763047526380818801633588164916090750079052820146678),
      (-82766932202275431461656018973524940143195326966844547659867852075968852606663953284981985,
      2431695606441916432634714217577027049004301788054138070802109671745024911156174699529543),
      (-80258304396929185202700296106316977581499273602836933404579457222961772398917876662550261,
      2584774910065589028389772259245042405750958573304585451376796767498668003389906790746840),
      (-77599000029998256214219668381360941887139010503474890321132142098979672924341743300212572,
      2733001573895093443379624824313227283068050238697383415139889318717770110488561266401709),
      (-74794011663283239067080599453847693484056281677903740130872935801731638538597071858472827,
      2876097316470176109512501371003770770861579951692169465447776857801170457457897268461024),
      (-71848605366223496136246157486237559253001238714519739222205755415293169554648925603462916,
      3013793489537547929298274198746710645461169745000693873355745355213540213268294200242968),
      (-68768310829046780749140937830916468025710872911423950138428345228569182573082417618667995,
      3145831582256181397777593548738288541940659288113902227829840620274582923445444601285479),
      (-65558910981120105614889694342024404384357732071661902602368667829067573723141324961809041,
      3271963706429384670431270108320267499303976678111308425824886421911576205761700019785406),
      (-62226431133946819100772379455238009636569507367064592953225667404243710866799735717739325,
      3391953061828605949719614977516785822143066668703113586860987199150393835057634874456774),
      (-58777127669165559920377298328639922393443116648779496352946607854276031570187667399214655,
      3505574380721787043413841051993345624291674516072578361193994387147541609813385982517493),
      (-55217476292771439740025823496724503252859057411775209017535504240628023116878220023285770,
      3612614350763799298563105790220259631502073195386623322719932197332372255404810415589028),
      (-51554159877600352386015865509149243774530130179087060397578258805617910804983894640230011,
      3712872015450289946055521202154504162209075369091563097676510943818950606850668480446803),
      (-47794055916894045718375104040326893676857112387055709471681596834921432269108231705743203,
      3806159151380216383437552814621917170683791732555645246451821984554103122429436393794388),
      (-43944223612496073208387577882104269463851045575122037941049238648288048814376274677190713,
      3892300621616966379996293276585264131771738149854955099155307911807555649890084541026784),
      (-40011890621916161270270767415753935593038448592228864322948218196437247870319870277134765,
      3971134704483490178239863879045562567024277370894050651319419713424665997201436017526970),
      (-36004439489141923754007377254972527982300638505972609353853103458388282684654226918108543,
      4042513397173397004332891425634177618609889778239307981057885425692454185227036468321886),
      (-31929393784671217133298246473717422064673572487119689631588558674030960375982747539343605,
      4106302693607506110193603455150615247219049297449354242351802602259650636491784433757400),
      (-27794403980784760698011086385474248770606168813920923670488182314798223425572556020760457,
      4162382836013859820760780726625958723951869762528001050332543545221766071220827206335413),
      (-23607233088575992505780507780505802309900124939539688250785858021455673266316805793003726,
      4210648539758646414658728178674726788258224349525311833467295224694162100817435133474251),
      (-19375742083702605980313294523111840101055084447582825794276888221615467506062810580359633,
      4251009191005772007780082765554103290560448912578524130868152548646078794913796509598454),
      (-15107875148221003032670709592442268125741050393078056377459431142228569442692474415880616,
      4283389016833881366683981940803429976208445717317834374812434407520025622887105600672155),
      (-10811644756210281480963328769226531826994886326193659774379406361518171172752307668385857,
      4307727227491369974525036059703775001087810101896610591796327380389691558689581853061277),
      (-6495116631185711407467554389264184506219298684723837216325201851452557333407296787824799,
      4323978130522261748526514119232974226370931447476813001697904746676190605026317225679728),
      (-2166394603542404467032637911531922077334028216076841996134443069527960602100398642972930,
      4332111216548653707639383689938117347771552625336472460909360250362007629732610478974630),
      (2166394603542404467032637911531922077334028216076841996134443069527960602100398642972930,
      4332111216548653707639383689938117347771552625336472460909360250362007629732610478974630),
      (6495116631185711407467554389264184506219298684723837216325201851452557333407296787824799,
      4323978130522261748526514119232974226370931447476813001697904746676190605026317225679728),
      (10811644756210281480963328769226531826994886326193659774379406361518171172752307668385857,
      4307727227491369974525036059703775001087810101896610591796327380389691558689581853061277),
      (15107875148221003032670709592442268125741050393078056377459431142228569442692474415880616,
      4283389016833881366683981940803429976208445717317834374812434407520025622887105600672155),
      (19375742083702605980313294523111840101055084447582825794276888221615467506062810580359633,
      4251009191005772007780082765554103290560448912578524130868152548646078794913796509598454),
      (23607233088575992505780507780505802309900124939539688250785858021455673266316805793003726,
      4210648539758646414658728178674726788258224349525311833467295224694162100817435133474251),
      (27794403980784760698011086385474248770606168813920923670488182314798223425572556020760457,
      4162382836013859820760780726625958723951869762528001050332543545221766071220827206335413),
      (31929393784671217133298246473717422064673572487119689631588558674030960375982747539343605,
      4106302693607506110193603455150615247219049297449354242351802602259650636491784433757400),
      (36004439489141923754007377254972527982300638505972609353853103458388282684654226918108543,
      4042513397173397004332891425634177618609889778239307981057885425692454185227036468321886),
      (40011890621916161270270767415753935593038448592228864322948218196437247870319870277134765,
      3971134704483490178239863879045562567024277370894050651319419713424665997201436017526970),
      (43944223612496073208387577882104269463851045575122037941049238648288048814376274677190713,
      3892300621616966379996293276585264131771738149854955099155307911807555649890084541026784),
      (47794055916894045718375104040326893676857112387055709471681596834921432269108231705743203,
      3806159151380216383437552814621917170683791732555645246451821984554103122429436393794388),
      (51554159877600352386015865509149243774530130179087060397578258805617910804983894640230011,
      3712872015450289946055521202154504162209075369091563097676510943818950606850668480446803),
      (55217476292771439740025823496724503252859057411775209017535504240628023116878220023285770,
      3612614350763799298563105790220259631502073195386623322719932197332372255404810415589028),
      (58777127669165559920377298328639922393443116648779496352946607854276031570187667399214655,
      3505574380721787043413841051993345624291674516072578361193994387147541609813385982517493),
      (62226431133946819100772379455238009636569507367064592953225667404243710866799735717739325,
      3391953061828605949719614977516785822143066668703113586860987199150393835057634874456774),
      (65558910981120105614889694342024404384357732071661902602368667829067573723141324961809041,
      3271963706429384670431270108320267499303976678111308425824886421911576205761700019785406),
      (68768310829046780749140937830916468025710872911423950138428345228569182573082417618667995,
      3145831582256181397777593548738288541940659288113902227829840620274582923445444601285479),
      (71848605366223496136246157486237559253001238714519739222205755415293169554648925603462916,
      3013793489537547929298274198746710645461169745000693873355745355213540213268294200242968),
      (74794011663283239067080599453847693484056281677903740130872935801731638538597071858472827,
      2876097316470176109512501371003770770861579951692169465447776857801170457457897268461024),
      (77599000029998256214219668381360941887139010503474890321132142098979672924341743300212572,
      2733001573895093443379624824313227283068050238697383415139889318717770110488561266401709),
      (80258304396929185202700296106316977581499273602836933404579457222961772398917876662550261,
      2584774910065589028389772259245042405750958573304585451376796767498668003389906790746840),
      (82766932202275431461656018973524940143195326966844547659867852075968852606663953284981985,
      2431695606441916432634714217577027049004301788054138070802109671745024911156174699529543),
      (85120173765443785111195000087711577285008459400748526127439211444651383892920834745943914,
      2274051055503575445593134306345836666763047526380818801633588164916090750079052820146678),
      (87313611129877890528170816980532848377788232416253300202675823602250230355174841060009626,
      2112137221644055350981951970033962053790032954013742438795776286789150817842635768710057),
      (89343126358809125619589704568611043668697429772027198482617736353335564092485182802388841,
      1946258086329427804301723141531633495923724928498231361367909661626274060772956397884427),
      (91204909268867146992302984651383133351726543757177566541712591406157965822567443142915694,
      1776725078920065359435979545882641780572982257840819441610884524292299754527417519709439),
      (92895464588091801057222379911871446739161884998693842276804305763389258039668090068726159,
      1603856495028515521816121217887276445649651771062734795792816336234007251635983031537269),
      (94411618527253796500718097633072791938460833333760375780395158808663332920534659732803818,
      1427976905455419326655529295827919623183611909849797148902131304935168945506907369679542),
      (95750524757769822566420330579685058776140113744281612565193240772898201341320122953889002,
      1249416561987375776778289136268610311932006205781234510501035979942412412306836181002604),
      (96909669799878042592217093964428382178343421305524731475550227797059159753132862260823898,
      1068510816535189715895830768752297668477149362350386938036010110647519759614357174837941),
      (97886877855723377179618672995517478240860078515144474473952130688522659449992993810061256,
      885599607370615338395741352752975711654079341890774524505374308066953937138402462383677),
      (98680315237583046580807339245460223606149075983667554233062774740164926425429322753240883,
      701027232186186329608132445567622581487516765270516992421281770860513377631049449013359),
      (99288495101680190822810384090338051728703681200372299627821358509444521682746006715157191,
      515143601879088690825063475802335592854806742050500307242729889818196563398991132518331),
      (99710287164272907846596653635227148142356241463383340684981222052987949020379815168281013,
      328316977466749580190051290237988359823071781861954630903622863187975396966268272255880),
      (99944993445296264218185381764720819194303776394249847125012853586272624613367009601642475,
      141151639397343413571906171709048182833703195267548145838113316823493865957211958634377)]

def nodes (i : Fin 72) : ℤ × ℤ := nodeList.get ⟨i.val, i.isLt⟩

private theorem node_bound : ∀ i, |(nodes i).1| ≤ unit ∧
        0 ≤ (nodes i).2 ∧ (nodes i).2 ≤ unit := by
    decide +kernel

def abscissa (i : Fin 72) : ℝ := (nodes i).1 / (unit : ℝ)
def weight (i : Fin 72) : ℝ := (nodes i).2 / (unit : ℝ)

def rule (f : ℝ → ℝ) : ℝ := ∑ i, weight i * f (abscissa i)

private theorem node_mem (i : Fin 72) :
        |abscissa i| ≤ 1 ∧ 0 ≤ weight i ∧ weight i ≤ 1 := by
    have u : (0:ℝ) < unit := by norm_num [unit]
    rw [abscissa, weight, abs_div, abs_of_pos u, div_le_one u, div_le_one u]
    exact ⟨by exact_mod_cast (node_bound i).1,
        div_nonneg (by exact_mod_cast (node_bound i).2.1) u.le,
        by exact_mod_cast (node_bound i).2.2⟩

def mode (z : ℂ) : ℕ → ℂ
    | 0 => 1
    | 1 => z
    | n+2 => 2*z*mode z (n+1) - mode z n

private theorem mode_real (x : ℝ) (n : ℕ) : mode x n = Reference.mode x n := by
    induction n using Nat.twoStepInduction with
    | zero => simp [mode, Reference.mode]
    | one => rfl
    | more n a b => rw [mode, Reference.mode, a, b]; push_cast; rfl

private theorem mode_diff (n : ℕ) : Differentiable ℂ (fun z => mode z n) := by
    induction n using Nat.twoStepInduction with
    | zero => simp only [mode]; fun_prop
    | one => simp only [mode]; fun_prop
    | more n a b => simp only [mode]; fun_prop

private theorem mode_size {z : ℂ} (h : ‖z‖ ≤ 4) (n : ℕ) : ‖mode z n‖ ≤ 9^n := by
    induction n using Nat.twoStepInduction with
    | zero => simp [mode]
    | one => simpa [mode] using h.trans (by norm_num : (4:ℝ) ≤ 9)
    | more n a b =>
        rw [mode]
        refine (norm_sub_le _ _).trans ?_
        rw [norm_mul, norm_mul, Complex.norm_ofNat]
        refine (add_le_add (mul_le_mul (mul_le_mul_of_nonneg_left h (by norm_num)) b
            (norm_nonneg _) (by norm_num)) a).trans ?_
        rw [pow_succ _ (n+1), pow_succ _ n]
        linarith only [show (0:ℝ) ≤ 9^n by positivity]

def curve (p : Curve) (z : ℂ) :=
    if p.mirror then -(∑ j, (p.coeff j : ℂ) * mode (-z) j)
    else ∑ j, (p.coeff j : ℂ) * mode z j

def lineX (p : Curve) (z : ℂ) := ↑((p.a+p.b)/2) + (half p : ℂ)*z

theorem at_point (hp : Band p) (s : ℝ) : p.up (point p s) = s := by
    unfold Curve.up point half
    field_simp [(sub_pos.mpr hp.ordered).ne']
    ring

theorem curve_real (hp : Band p) (s : ℝ) : curve p s = ↑(action p s) := by
    simp only [action,Curve.physical,at_point hp,curve]
    split <;> simp only [← Complex.ofReal_neg,mode_real] <;> push_cast <;> rfl

theorem curve_diff (p : Curve) : Differentiable ℂ (curve p) := by
    unfold curve
    split_ifs
    · exact (Differentiable.fun_sum fun j _ => (differentiable_const _).mul
        ((mode_diff _).comp differentiable_id.neg)).neg
    exact Differentiable.fun_sum fun j _ => (differentiable_const _).mul (mode_diff _)

theorem curve_radius (hp : Band p) {z : ℂ} (hz : ‖z‖ ≤ 4) :
        ‖curve p z - center p‖ ≤ 2 := by
    have t (w : ℂ) (hw : ‖w‖ ≤ 4) :
            ‖(∑ j, (p.coeff j : ℂ) * mode w j) - ↑(p.coeff 0)‖ ≤ 2 := by
        rw [Fin.sum_univ_succ,Fin.val_zero,mode,mul_one,add_sub_cancel_left]
        refine (norm_sum_le _ _).trans ((Finset.sum_le_sum fun j _ => ?_).trans hp.disc)
        rw [norm_mul,Complex.norm_real,Real.norm_eq_abs]
        exact mul_le_mul_of_nonneg_left (mode_size hw _) (abs_nonneg _)
    unfold curve center
    split
    · rw [Complex.ofReal_neg,← neg_sub',norm_neg]
      exact t (-z) (by rwa [norm_neg])
    exact t z hz

def gaussian (x v : ℝ) := Real.exp (-(x^2/50+v^2/2))

def integrand (p : Curve) (y g s : ℝ) :=
    (action p s - g) * gaussian (point p s) (y - action p s)

def extension (p : Curve) (y g : ℝ) (z : ℂ) :=
    (curve p z - g) * Complex.exp (-(lineX p z ^ 2 / 50 + (y - curve p z)^2 / 2))

private theorem gauss_bound {x v : ℂ} (hx : |x.im| ≤ 20) (hv : |v.im| ≤ 2) :
        ‖Complex.exp (-(x^2/50 + v^2/2))‖ ≤ 3^10 := by
    have b : (-(x^2/50 + v^2/2)).re ≤ 10 := by
        simp only [sq,Complex.neg_re,Complex.add_re,Complex.div_ofNat_re,Complex.mul_re]
        nlinarith only [sq_le_sq.mpr (hx.trans (le_abs_self _)),
            sq_le_sq.mpr (hv.trans (le_abs_self _)),sq_nonneg x.re,sq_nonneg v.re]
    rw [Complex.norm_exp]
    refine (Real.exp_le_exp.mpr b).trans ?_
    rw [show (10:ℝ) = (10:ℕ)*1 by norm_num,Real.exp_nat_mul]
    exact pow_le_pow_left₀ (Real.exp_pos _).le (Real.exp_one_lt_d9.le.trans (by norm_num)) _

theorem quadrature (hp : Band p) (y : ℝ) {g : ℝ} (hg : |g| ≤ 40) :
        |rule (integrand p y g) - ∫ s in (-1:ℝ)..1, integrand p y g s| ≤ 1e-68 := by
    have d : Differentiable ℂ (extension p y g) := by
        have := curve_diff p
        unfold extension lineX
        fun_prop
    have e (s : ℝ) : (extension p y g s).re = integrand p y g s := by
        have r : extension p y g s = ↑(integrand p y g s) := by
            rw [extension,curve_real hp,integrand,gaussian,lineX,point]
            push_cast
            rfl
        rw [r,Complex.ofReal_re]
    refine CoreStartBase.Source.quadrature d e ?_
    intro z hz
    have a := curve_radius hp hz
    have hv : |((y:ℂ) - curve p z).im| ≤ 2 := by
        have l := (Complex.abs_im_le_norm _).trans a
        simpa only [Complex.sub_im,Complex.ofReal_im,sub_zero,zero_sub,abs_neg] using l
    have hx : |(lineX p z).im| ≤ 20 := by
        simp only [lineX,Complex.add_im,Complex.ofReal_im,zero_add,
            Complex.im_ofReal_mul,abs_mul,abs_of_pos (show 0 < half p by linarith [hp.length.1])]
        exact (mul_le_mul hp.length.2 ((Complex.abs_im_le_norm _).trans hz)
            (abs_nonneg _) (by norm_num)).trans (by norm_num)
    have v : ‖curve p z - g‖ ≤ 80 := by
        refine (norm_sub_le _ _).trans ?_
        rw [Complex.norm_real,Real.norm_eq_abs]
        have c : ‖(center p : ℂ)‖ ≤ 38 := by
            rw [Complex.norm_real,Real.norm_eq_abs]
            exact hp.signal
        linarith only [norm_sub_norm_le (curve p z) (center p : ℂ),a,c,hg]
    rw [extension,norm_mul]
    exact (mul_le_mul v (gauss_bound hx hv) (norm_nonneg _) (by norm_num)).trans (by norm_num)

def factor := (Real.sqrt (50 * Real.pi))⁻¹ * phi 0

theorem profile_integral (hp : Band p) (y g : ℝ) :
        p.m * (num p.signal y - g * den p.signal y) =
            factor * (half p * ∫ s in (-1:ℝ)..1, integrand p y g s) := by
    let f (x : ℝ) := (p.physical x - g) * phi (y - p.physical x)
    have cf : Continuous f := by
        have := p.smooth_physical.continuous
        unfold f
        fun_prop
    have d : num p.signal y - g * den p.signal y =
            avg (fun s => f (Shape.Q p.a p.b s)) := by
        rw [num,den,← avg_scale,← avg_sub]
        · exact avg_congr fun s => by simp only [f,Curve.signal,sub_mul]
        · exact hp.arc.small.mul (hp.arc.small.comp (v := fun x => phi (y-x)) (by fun_prop))
        exact (small_const _).mul (hp.arc.small.comp (v := fun x => phi (y-x)) (by fun_prop))
    rw [d,CalLinksBands.avg_Q_eq_scaled_ratio hp.ordered 0 cf, Curve.m,
        CalLinksBands.mass_eq_scaled_integral hp.ordered 0]
    let w (s : ℝ) := Real.exp (-(point p s * point p s) / 50)
    have pos : 0 < ∫ s in (-1:ℝ)..1, w s :=
        intervalIntegral.integral_pos (by norm_num)
            (show Continuous w by unfold w point; fun_prop).continuousOn
            (fun _ _ => (Real.exp_pos _).le) ⟨0,by norm_num,Real.exp_pos _⟩
    simp only [sub_zero,add_zero,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow,
        neg_zero,zero_div,Real.exp_zero,mul_one,mul_assoc]
    have eq (s : ℝ) : f (point p s) * w s = phi 0 * integrand p y g s := by
        unfold f w
        rw [integrand,gaussian,phi_exp (y-p.physical (point p s)),action,
            neg_add,Real.exp_add]
        rw [show -(point p s*point p s)/50 = -(point p s^2/50) by ring]
        ring
    change half p * ((Real.sqrt (50*Real.pi))⁻¹ *
        ((∫ s in (-1:ℝ)..1, w s) *
            ((∫ s in (-1:ℝ)..1, f (point p s)*w s) / ∫ s in (-1:ℝ)..1, w s))) = _
    rw [mul_div_cancel₀ _ pos.ne']
    simp_rw [eq]
    rw [intervalIntegral.integral_const_mul,factor]
    ring

def weightAt (p : Curve) (y : ℝ) (j : Fin 72) :=
    half p * weight j * gaussian (point p (abscissa j)) (y - action p (abscissa j))

def massAt (p : Curve) (y : ℝ) := ∑ j, weightAt p y j
def amount (p : Curve) (y : ℝ) := ∑ j, weightAt p y j * action p (abscissa j)
def predict (p q : Curve) (y : ℝ) :=
    (amount p y + amount q y)/(massAt p y + massAt q y)

theorem nonneg (hp : Band p) (y : ℝ) (j : Fin 72) : 0 ≤ weightAt p y j :=
    mul_nonneg (mul_nonneg (by linarith [hp.length.1]) (node_mem j).2.1) (Real.exp_pos _).le

theorem floor (hp : Band p) {y : ℝ} (hy : |y - center p| ≤ 10.67) :
        1e-43 ≤ massAt p y := by
    have w : 0.04 ≤ weight 36 := by
        have h : 4 * unit ≤ 100 * (nodes 36).2 := by decide +kernel
        have t : 4 * (unit:ℝ) ≤ 100 * ((nodes 36).2:ℝ) := by exact_mod_cast h
        rw [weight,le_div_iff₀ (by norm_num [unit] : (0:ℝ) < unit)]
        linarith
    have h := (node_mem 36).1
    have a : |point p (abscissa 36)| ≤ 41 := by
        have m := hp.point_mem h
        rw [abs_le]
        constructor <;> linarith [m.1,m.2,hp.bounds.1,hp.bounds.2]
    have b : |y - action p (abscissa 36)| ≤ 10.81 := by
        have e := abs_le.mp (hp.dev h)
        rw [abs_le]
        constructor <;> linarith [abs_le.mp hy]
    have e : 1e-41 ≤ gaussian (point p (abscissa 36)) (y - action p (abscissa 36)) := by
        have r : Real.exp 93 ≤ 2.719^93 := by
            rw [show (93:ℝ) = (93:ℕ)*1 by norm_num,Real.exp_nat_mul]
            exact pow_le_pow_left₀ (Real.exp_pos _).le
                (Real.exp_one_lt_d9.le.trans (by norm_num)) _
        refine le_trans (b := Real.exp (-93)) ?_ (Real.exp_le_exp.mpr ?_)
        · rw [Real.exp_neg,← one_div,le_div_iff₀ (Real.exp_pos _)]
          linarith only [r]
        nlinarith only [sq_le_sq.mpr (a.trans (le_abs_self _)),
            sq_le_sq.mpr (b.trans (le_abs_self _))]
    refine le_trans ?_ (Finset.single_le_sum (f := weightAt p y)
        (fun j _ => nonneg hp y j) (Finset.mem_univ 36))
    rw [weightAt]
    exact le_trans (by norm_num : (1e-43:ℝ) ≤ 2 * 0.04 * 1e-41)
        (mul_le_mul (mul_le_mul hp.length.1 w (by norm_num) (by linarith [hp.length.1])) e
            (by norm_num) (by have := hp.length.1; positivity))

theorem imbalance (hp : Band p) (y : ℝ) {g : ℝ} (hg : |g| ≤ 40) :
        |amount p y - g * massAt p y -
            half p * ∫ s in (-1:ℝ)..1, integrand p y g s| ≤ 5e-68 := by
    have t : amount p y - g * massAt p y = half p * rule (integrand p y g) := by
        simp only [amount,massAt,rule,Finset.mul_sum,← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun j _ => ?_
        unfold weightAt integrand
        ring
    rw [t,← mul_sub,abs_mul,abs_of_pos (show 0 < half p by linarith [hp.length.1])]
    exact (mul_le_mul hp.length.2 (quadrature hp y hg) (abs_nonneg _) (by norm_num)).trans
        (by norm_num)

theorem pair_bound (hp : Band p) (hq : Band q) (y : ℝ) :
        |pair p q y| ≤ 40 := by
    rw [pair,← hp.arc.fit_eq hq.arc hp.pos hq.pos]
    have w := ((hp.arc.within hp.pos).merge (hq.arc.within hq.pos)).predict y
    rw [abs_le]
    exact ⟨le_trans (le_min (by linarith [abs_le.mp hp.signal])
        (by linarith [abs_le.mp hq.signal])) w.1,
        w.2.trans (max_le (by linarith [abs_le.mp hp.signal])
            (by linarith [abs_le.mp hq.signal]))⟩

theorem predicted (hp : Band p) (hq : Band q) {y : ℝ} (hy : |y - center p| ≤ 10.67) :
        |predict p q y - pair p q y| ≤ 1e-24 := by
    let g := pair p q y
    have b := pair_bound hp hq y
    have e : p.m * (num p.signal y - g * den p.signal y) +
            q.m * (num q.signal y - g * den q.signal y) = 0 := by
        have t := ((hp.arc.law hp.pos).merge (hq.arc.law hq.pos)).den_mul y
        rw [hp.arc.fit_eq hq.arc,Cloud.merge_den,Cloud.merge_num,hp.arc.den,hq.arc.den,
            hp.arc.num,hq.arc.num] at t
        change (_ + _) * g = _ at t
        linarith only [t]
    rw [profile_integral hp,profile_integral hq,← mul_add] at e
    have a := (mul_eq_zero.mp e).resolve_left
        (show factor ≠ 0 from (mul_pos (inv_pos.mpr (Real.sqrt_pos.mpr (by positivity)))
            (phi_pos 0)).ne')
    have t : 1e-43 ≤ massAt p y + massAt q y :=
        (floor hp hy).trans (le_add_of_nonneg_right (Finset.sum_nonneg fun j _ => nonneg hq y j))
    have u : 0 < massAt p y + massAt q y := by linarith
    rw [predict,div_sub' u.ne',abs_div,abs_of_pos u,div_le_iff₀ u]
    have v := abs_le.mp (imbalance hp y b)
    have w := abs_le.mp (imbalance hq y b)
    unfold g at a
    rw [abs_le]
    constructor <;> linarith only [a,v,w,t]

end Source

def approx (p q : Curve) (u : ℝ) := lattice u (center p) (Source.predict p q) / 2

theorem approx_error (hp : Band p) (hq : Band q) (gap : |center p - center q| ≤ 10)
        {u : ℝ} (hu : |u - center p| ≤ 0.14) :
        |Cal.moment true (pair p q) u / 2 - approx p q u| ≤ 1e-17 := by
    have e : |lattice u (center p) (pair p q) -
            lattice u (center p) (Source.predict p q)| ≤ 1e-17 := by
        rw [lattice,lattice,← mul_sub,abs_mul,← Finset.sum_sub_distrib]
        refine (mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _)
            (abs_nonneg _)).trans ?_
        refine le_trans (b := |Observation.mesh| * ∑ _ ∈ Finset.range 1025, (1e-20:ℝ))
            (mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun j hj => ?_) (abs_nonneg _))
            (by norm_num [Observation.mesh])
        let t := Observation.loc j
        let y := center p + t
        have ht : |t| ≤ 10.67 := by
            have r : (j:ℝ) ≤ 1024 := by
                exact_mod_cast Nat.le_of_lt_succ (Finset.mem_range.mp hj)
            unfold t Observation.loc
            rw [abs_le]
            constructor <;> linarith [Nat.cast_nonneg (α := ℝ) j]
        have hy : |y - center p| ≤ 10.67 := by rwa [show y - center p = t by unfold y; ring]
        let x := pair p q y
        let z := Source.predict p q y
        have b : |x| ≤ 40 := Source.pair_bound hp hq y
        have d : |x-z| ≤ 1e-24 := by rw [abs_sub_comm]; exact Source.predicted hp hq hy
        have r : |t - (u - center p)| ≤ 11 :=
            (abs_sub _ _).trans (by linarith only [ht,hu])
        have w : |x+z-2*u| ≤ 160 := by
            rw [abs_le]
            constructor <;> linarith [abs_le.mp hu,abs_le.mp hp.signal,abs_le.mp b,abs_le.mp d]
        have l : |(t-(u-center p))*(x+z-2*u)-2| ≤ 1800 := by
            refine (abs_sub _ _).trans ?_
            rw [abs_mul]
            linarith only [mul_le_mul r w (abs_nonneg _) (by norm_num),
                show |(2:ℝ)| = 2 by norm_num]
        change |slopeTerm u (center p) t x - slopeTerm u (center p) t z| ≤ _
        have a : |phi (t-(u-center p))| ≤ 1 := by
            rw [abs_of_pos (phi_pos _)]
            exact (phi_mono (by simp : |(0:ℝ)| ≤ |t-(u-center p)|)).trans
                (phi_zero_lt.le.trans (by norm_num))
        rw [show slopeTerm u (center p) t x - slopeTerm u (center p) t z =
            phi (t-(u-center p)) * ((x-z)*((t-(u-center p))*(x+z-2*u)-2)) by
                unfold slopeTerm Observation.test; ring,abs_mul,abs_mul]
        exact (mul_le_mul a (mul_le_mul d l (abs_nonneg _) (by norm_num))
            (by positivity) (by norm_num)).trans (by norm_num)
    have k := abs_le.mp (pair_grid hp hq gap hu)
    unfold approx
    rw [abs_le]
    constructor <;> linarith only [k,abs_le.mp e]

/- On an outside tile, taking the missing neighbour to be the tile
itself gives its solo receiver. The order of any fitted pair is immaterial. -/
def balance (l p r : Curve) (s : ℝ) :=
    let u := action p s
    (u-point p s)/25 + (approx p l u + approx p r u - approx p p u)

def prev {n : ℕ} : Fin (n+1) → Fin (n+1) := Fin.cases 0 Fin.castSucc
def next {n : ℕ} : Fin (n+1) → Fin (n+1) := Fin.lastCases (Fin.last n) Fin.succ

theorem solo_pair (hp : Band p) : solo p.signal = pair p p := by
    ext y
    rw [pair,fit,solo,← two_mul,← two_mul,← mul_assoc,← mul_assoc]
    exact (mul_div_mul_left _ _ (mul_ne_zero two_ne_zero hp.pos.ne')).symm

theorem pair_comm (p q : Curve) : pair p q = pair q p := by
    ext y
    rw [pair,pair,fit,fit,add_comm,add_comm (p.m*den p.signal y)]

variable {n : ℕ}

theorem link_pair (P : Board n) (j : Fin n) : (P.link j).model =
        pair (P.tile j.castSucc).P (P.tile j.succ).P := by
    unfold Link.model Link.A Link.B
    split
    · exact pair_comm _ _
    rfl

theorem left_pair (P : Board n) (i : Fin (n+1)) (hp : Band (P.tile i).P) :
        (P.left i).model = pair (P.tile i).P (P.tile (prev i)).P := by
    induction i using Fin.cases with
    | zero => exact solo_pair hp
    | succ j =>
        rw [Board.left_succ,Slot.model,link_pair,pair_comm]
        simp [prev]

theorem right_pair (P : Board n) (i : Fin (n+1)) (hp : Band (P.tile i).P) :
        (P.right i).model = pair (P.tile i).P (P.tile (next i)).P := by
    induction i using Fin.lastCases with
    | last =>
        rw [Board.right_last,Slot.model,solo_pair hp]
        simp [next]
    | cast j =>
        rw [Board.right_cast,Slot.model,link_pair]
        simp [next]

theorem transfer (P : Board n) (i : Fin (n+1)) (t : ℝ)
        (hp : Band (P.tile i).P) (hl : Band (P.tile (prev i)).P)
        (hr : Band (P.tile (next i)).P)
        (g : |center (P.tile i).P - center (P.tile (prev i)).P| ≤ 10)
        (h : |center (P.tile i).P - center (P.tile (next i)).P| ≤ 10) :
        ∃ s : ℝ, |s| ≤ 1 ∧ |P.error i t -
            balance (P.tile (prev i)).P (P.tile i).P (P.tile (next i)).P s| ≤ 3e-17 := by
    let f := (P.tile i).P
    let x := Shape.Q f.a f.b t
    have hx : x ∈ Icc f.a f.b := Q_in hp.ordered t
    have d : 0 < f.b-f.a := sub_pos.mpr hp.ordered
    have s : |f.up x| ≤ 1 := by
        rw [Curve.up,abs_le]
        constructor
        · rw [le_sub_iff_add_le,le_div_iff₀ d]
          linarith [hx.1]
        rw [sub_le_iff_le_add,div_le_iff₀ d]
        linarith [hx.2]
    have e : point f (f.up x) = x := by
        unfold point half Curve.up
        field_simp [d.ne']
        ring
    have u : action f (f.up x) = f.signal t := by rw [action,e]; rfl
    have a := hp.dev s
    rw [u] at a
    have m := abs_le.mp (approx_error hp hl g a)
    have b := abs_le.mp (approx_error hp hr h a)
    have c := abs_le.mp (approx_error hp hp (by simp) a)
    refine ⟨_,s,?_⟩
    rw [Board.error]
    simp only [signalError,Cal.residual,gradTotal,G,left_pair P i hp,right_pair P i hp,
        solo_pair hp]
    change |(f.signal t-x)/25 + _ -
        balance (P.tile (prev i)).P f (P.tile (next i)).P (f.up x)| ≤ _
    rw [balance]
    rw [u,e,abs_le]
    constructor <;> linarith only [m,b,c]

namespace Data

open Calibration (rad)

variable {m k : ℕ}
abbrev Coeff (m : ℕ) := Fin (m+1) → ℤ

def read (D : ℤ) (c : Coeff m) (z : ℝ) :=
    (∑ j, (c j : ℝ) * Reference.mode z j) / (D:ℝ)

def reflect (c : Coeff m) : Coeff m := fun j => (-1)^j.val * c j

theorem read_reflect (D : ℤ) (c : Coeff m) (z : ℝ) :
        read D (reflect c) z = read D c (-z) := by
    simp only [read,reflect,Int.cast_mul,Int.cast_pow,Int.cast_neg,Int.cast_one,
        CalLinksBands.mode_neg]
    congr 1
    exact Finset.sum_congr rfl fun _ _ => by ring

theorem read_neg (D : ℤ) (c : Coeff m) (z : ℝ) :
        read D (-c) z = -read D c z := by
    simp only [read,Pi.neg_apply,Int.cast_neg,neg_mul,Finset.sum_neg_distrib,neg_div]

structure Row (m : ℕ) where
    a : Coeff m
    b : Coeff m
    c : Fin 16 → Coeff m
    mirror : Bool

def Row.get (R : Row m) (D : ℤ) (z : ℝ) : Curve :=
    ⟨read D R.a z,read D R.b z,fun j => read D (R.c j) z,R.mirror⟩

def Row.mid (R : Row m) : Coeff m := if R.mirror then -R.c 0 else R.c 0

theorem mid_read (R : Row m) (D : ℤ) (z : ℝ) :
        center (R.get D z) = read D R.mid z := by
    unfold center Row.get Row.mid
    dsimp only
    split
    · exact (read_neg _ _ _).symm
    rfl

def size (c : Coeff m) := |c 0| + rad c

def Row.ok (D : ℤ) (R : Row m) : Prop :=
    4*D ≤ (R.b 0 - rad R.b) - (R.a 0 + rad R.a) ∧
    (R.b 0 + rad R.b) - (R.a 0 - rad R.a) ≤ 10*D ∧
    -41*D ≤ R.a 0 - rad R.a ∧ R.b 0 + rad R.b ≤ 41*D ∧
    size R.mid ≤ 38*D ∧
    100*(∑ j : Fin 15, size (R.c j.succ)) ≤ 14*D ∧
    (∑ j : Fin 15, size (R.c j.succ) * 9^(j.val+1)) ≤ 2*D

def close (D : ℤ) (R S : Row m) : Prop :=
    |R.mid 0 - S.mid 0| + rad R.mid + rad S.mid ≤ 10*D

def Valid (D : ℤ) (A : Fin (n+1) → Row m) : Prop :=
    ∀ i, (A i).ok D ∧ close D (A i) (A (prev i)) ∧ close D (A i) (A (next i))

instance (D : ℤ) (R : Row m) : Decidable (R.ok D) := by unfold Row.ok; infer_instance
instance (D : ℤ) (R S : Row m) : Decidable (close D R S) := by unfold close; infer_instance
instance (D : ℤ) (A : Fin (n+1) → Row m) : Decidable (Valid D A) := by
    unfold Valid
    infer_instance

variable {D : ℤ} {z : ℝ}

theorem read_bound (hd : 0 < D) (hz : |z| ≤ 1) (c : Coeff m) :
        |read D c z * D - c 0| ≤ (rad c : ℝ) := by
    rw [read,div_mul_cancel₀ _ (by exact_mod_cast hd.ne')]
    exact Calibration.series_radius c hz

theorem read_size (hd : 0 < D) (hz : |z| ≤ 1) (c : Coeff m) :
        |read D c z| * D ≤ (size c : ℝ) := by
    have d : (0:ℝ) < D := by exact_mod_cast hd
    have h := (abs_sub_abs_le_abs_sub _ _).trans (read_bound hd hz c)
    rw [abs_mul,abs_of_pos d] at h
    rw [size,Int.cast_add,Int.cast_abs]
    linarith

theorem band {R : Row m} (hd : 0 < D) (hz : |z| ≤ 1) (hr : R.ok D) :
        Band (R.get D z) := by
    obtain ⟨u,v,l,r,f,g,h⟩ := hr
    have d : (0:ℝ) < D := by exact_mod_cast hd
    have ha := abs_le.mp (read_bound hd hz R.a)
    have hb := abs_le.mp (read_bound hd hz R.b)
    have a : 4*(D:ℝ) ≤ ((R.b 0:ℝ)-rad R.b) - ((R.a 0:ℝ)+rad R.a) := by exact_mod_cast u
    have b : ((R.b 0:ℝ)+rad R.b) - ((R.a 0:ℝ)-rad R.a) ≤ 10*D := by exact_mod_cast v
    have c : -41*(D:ℝ) ≤ (R.a 0:ℝ)-rad R.a := by exact_mod_cast l
    have e : (R.b 0:ℝ)+rad R.b ≤ 41*D := by exact_mod_cast r
    constructor
    · unfold half Row.get
      constructor <;> apply le_of_mul_le_mul_right _ d <;> dsimp only <;>
          linarith only [ha,hb,a,b]
    · unfold Row.get
      constructor <;> apply le_of_mul_le_mul_right _ d <;> dsimp only <;>
          linarith only [ha,hb,c,e]
    · rw [mid_read]
      exact le_of_mul_le_mul_right ((read_size hd hz _).trans (by exact_mod_cast f)) d
    · have w : 100 * (∑ j : Fin 15, (size (R.c j.succ) : ℝ)) ≤ 14*D := by
          exact_mod_cast g
      apply le_of_mul_le_mul_right _ d
      rw [Finset.sum_mul]
      exact (Finset.sum_le_sum fun j _ => read_size hd hz (R.c j.succ)).trans
          (by linarith only [w])
    have w : (∑ j : Fin 15, (size (R.c j.succ) : ℝ) * 9^(j.val+1)) ≤ 2*D := by
        exact_mod_cast h
    apply le_of_mul_le_mul_right _ d
    rw [Finset.sum_mul]
    refine (Finset.sum_le_sum fun j _ => ?_).trans w
    rw [mul_right_comm]
    exact mul_le_mul_of_nonneg_right (read_size hd hz _) (by positivity)

theorem gap {R S : Row m} (hd : 0 < D) (hz : |z| ≤ 1) (h : close D R S) :
        |center (R.get D z) - center (S.get D z)| ≤ 10 := by
    have d : (0:ℝ) < D := by exact_mod_cast hd
    have w : |(R.mid 0:ℝ) - S.mid 0| + rad R.mid + rad S.mid ≤ 10*D := by
        unfold close at h
        exact_mod_cast h
    rw [mid_read,mid_read]
    apply le_of_mul_le_mul_right _ d
    rw [← abs_of_pos d,← abs_mul,abs_of_pos d,abs_le]
    constructor <;> linarith only [abs_le.mp (read_bound hd hz R.mid),
        abs_le.mp (read_bound hd hz S.mid),w,le_abs_self ((R.mid 0:ℝ)-S.mid 0),
        neg_le_abs ((R.mid 0:ℝ)-S.mid 0)]

structure Table (k m : ℕ) where
    edges : Fin (k+1) → Coeff m
    curves : Fin (k+1) → Fin 16 → Coeff m

def Table.row (T : Table k m) (i : Fin (k+1)) : Row m :=
    ⟨if i = 0 then -reflect (T.edges 0) else T.edges (i-1),T.edges i,T.curves i,false⟩

def Table.left (T : Table k m) (i : Fin (k+1)) : Row m :=
    ⟨-reflect (T.edges i),-reflect (T.edges (i-1)),fun j => reflect (T.curves i j),true⟩

def Table.frame (T : Table k m) (D : ℤ) (z : ℝ) : Frame k :=
    ⟨fun l i => read D (T.edges i) (outward z l),
        fun l i j => read D (T.curves i j) (outward z l)⟩

theorem row_eq (T : Table k m) (i : Fin (k+1)) (D : ℤ) (z : ℝ) :
        (T.frame D z).row false i = (T.row i).get D z := by
    by_cases h : i = 0 <;> simp [Frame.row,Frame.prev,Table.frame,Table.row,Row.get,
        h,outward,read_neg,read_reflect]

theorem left_eq (T : Table k m) (i : Fin (k+1)) (h : i ≠ 0) (D : ℤ) (z : ℝ) :
        (T.frame D z).left i = (T.left i).get D z := by
    simp [Frame.left,Frame.prev,Table.frame,Table.left,Row.get,h,outward,read_neg,read_reflect]

def small : Table 4 9 := ⟨Nine.edges,Nine.curves⟩
def large (b : Bool) : Table 5 5 := ⟨Calibration.knots b,Calibration.data b⟩

def short : Fin 9 → Row 9 :=
    ![small.left 4,small.left 3,small.left 2,small.left 1,small.row 0,
        small.row 1,small.row 2,small.row 3,small.row 4]

def long (b : Bool) : Fin 11 → Row 5 :=
    let T := large b
    ![T.left 5,T.left 4,T.left 3,T.left 2,T.left 1,T.row 0,
        T.row 1,T.row 2,T.row 3,T.row 4,T.row 5]

theorem short_valid : Valid (10^14) short := by decide +kernel
theorem long_valid : ∀ b, Valid (10^15) (long b) := by decide +kernel

theorem short_eq (θ : ℝ) (i : Fin 9) :
        (Nine.atPhase θ).short i = (short i).get (10^14) (16*θ/3) := by
    have w : Nine.atPhase θ = small.frame (10^14) (16*θ/3) := by
        have h (l : Bool) : 16*outward θ l/3 = outward (16*θ/3) l := by
            cases l <;> simp [outward]
            ring
        simp only [Nine.atPhase,Table.frame,small,Nine.eval,read,Int.cast_pow,Int.cast_ofNat,h]
    rw [w]
    fin_cases i
    · exact left_eq small 4 (by decide) _ _
    · exact left_eq small 3 (by decide) _ _
    · exact left_eq small 2 (by decide) _ _
    · exact left_eq small 1 (by decide) _ _
    all_goals exact row_eq small _ _ _

theorem long_eq (b : Bool) (θ : ℝ) (i : Fin 11) :
        (Calibration.frame b θ).long i = (long b i).get (10^15) (200*θ) := by
    have w : Calibration.frame b θ = (large b).frame (10^15) (200*θ) := by
        have h (l : Bool) : 200*outward θ l = outward (200*θ) l := by
            cases l <;> simp [outward]
        cases b <;> simp only [Calibration.frame,Bool.false_eq_true,if_false,if_true,
            Eleven.atPhase,finalFrame,Table.frame,large,Calibration.knots,Calibration.data,
            Reference.cut,Calibration.phase_sum,read,Int.cast_pow,Int.cast_ofNat,h]
    rw [w]
    fin_cases i
    · exact left_eq _ 5 (by decide) _ _
    · exact left_eq _ 4 (by decide) _ _
    · exact left_eq _ 3 (by decide) _ _
    · exact left_eq _ 2 (by decide) _ _
    · exact left_eq _ 1 (by decide) _ _
    all_goals exact row_eq _ _ _ _

def profile (A : Fin (n+1) → Row m) (D : ℤ) (i : Fin (n+1)) (z s : ℝ) :=
    balance ((A (prev i)).get D z) ((A i).get D z) ((A (next i)).get D z) s

theorem error {A : Fin (n+1) → Row m} (hd : 0 < D) (ha : Valid D A)
        (P : Board n) (hz : |z| ≤ 1)
        (e : ∀ i, (P.tile i).P = (A i).get D z) (i : Fin (n+1)) (t : ℝ) :
        ∃ s : ℝ, |s| ≤ 1 ∧ |P.error i t - profile A D i z s| ≤ 3e-17 := by
    have h (j) : Band (P.tile j).P := e j ▸ band hd hz (ha j).1
    have g {j : Fin (n+1)} (v : close D (A i) (A j)) :
            |center (P.tile i).P - center (P.tile j).P| ≤ 10 := by
        rw [e,e]
        exact gap hd hz v
    simpa only [e,profile] using transfer P i t (h _) (h _) (h _)
        (g (ha i).2.1) (g (ha i).2.2)

end Data

open Data

theorem early_error (e : Extended) (hm : Moving e) (i : Fin 9) (t : ℝ) :
        ∃ s : ℝ, |s| ≤ 1 ∧ |(early e).error i t -
            Data.profile short (10^14) i (16*midpoint e.toFirst/3) s| ≤ 3e-17 := by
    refine Data.error (by norm_num) short_valid (early e) ?_ (short_eq (midpoint e.toFirst)) i t
    rw [abs_div,abs_mul]
    norm_num
    linarith [hm.shift]

theorem fixed_error (q : Six) (h : fixedZone q) (i : Fin 11) (t : ℝ) :
        ∃ s : ℝ, |s| ≤ 1 ∧ |(fixedBoard q).error i t -
            Data.profile (long false) (10^15) i (200*midpoint q.toFirst) s| ≤ 3e-17 := by
    refine Data.error (by norm_num) (long_valid false) (fixedBoard q) ?_
        (long_eq false (midpoint q.toFirst)) i t
    rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 200)]
    linarith [h.1]

theorem final_error (q : Six) (h : finalZone q) (i : Fin 11) (t : ℝ) :
        ∃ s : ℝ, |s| ≤ 1 ∧ |(movingBoard q).error i t -
            Data.profile (long true) (10^15) i (200*midpoint q.toFirst) s| ≤ 3e-17 := by
    refine Data.error (by norm_num) (long_valid true) (movingBoard q) ?_
        (long_eq true (midpoint q.toFirst)) i t
    rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 200)]
    linarith [h.1]

namespace ComplexProfile

open Source (mode mode_real mode_size mode_diff abscissa weight node_mem)

variable {m : ℕ} {B D : ℤ} {z s : ℂ} {v : ℝ}

/- Integer upper bounds for |T_j| on the disc of radius B/4. -/
def major (B : ℤ) : ℕ → ℤ
    | 0 => 1
    | 1 => B
    | j+2 => 2*B*major B (j+1) + 16*major B j

def swing (B : ℤ) (a : Coeff m) : ℤ :=
    ∑ j : Fin m, |a j.succ| * major B (j.val+1) * 4^(m-j.succ.val)

def volume (B : ℤ) (a : Coeff m) := |a 0| * 4^m + swing B a

def evaluate (D : ℤ) (a : Coeff m) (z : ℂ) :=
    (∑ j, (a j : ℂ) * mode z j) / (D:ℂ)

theorem evaluate_real (D : ℤ) (a : Coeff m) (x : ℝ) :
        evaluate D a x = (Data.read D a x : ℂ) := by
    simp only [evaluate,Data.read,mode_real]
    push_cast
    rfl

theorem major_le (hz : 4*‖z‖ ≤ B) (j : ℕ) :
        ‖mode z j‖ * 4^j ≤ (major B j : ℝ) := by
    have b : (0:ℝ) ≤ B := by linarith [norm_nonneg z]
    induction j using Nat.twoStepInduction with
    | zero => simp [mode,major]
    | one => simpa [mode,major,mul_comm] using hz
    | more j a c =>
        rw [mode,major]
        push_cast
        refine (mul_le_mul_of_nonneg_right (norm_sub_le _ _) (by positivity)).trans ?_
        rw [norm_mul,norm_mul,Complex.norm_ofNat]
        have t := mul_le_mul hz c (by positivity) b
        rw [pow_add _ j 2,pow_succ _ j] at *
        linarith only [a,t]

theorem swing_le (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (a : Coeff m) :
        ‖evaluate D a z - ((a 0:ℂ) / D)‖ * (D * (4:ℝ)^m) ≤ (swing B a:ℝ) := by
    have d : (0:ℝ) < D := by exact_mod_cast hd
    rw [evaluate,Fin.sum_univ_succ,Fin.val_zero,mode,mul_one,← sub_div,add_sub_cancel_left,
        norm_div,Complex.norm_intCast,abs_of_pos d,← mul_assoc,div_mul_cancel₀ _ d.ne',
        swing,Int.cast_sum]
    refine (mul_le_mul_of_nonneg_right (norm_sum_le _ _) (by positivity)).trans ?_
    rw [Finset.sum_mul]
    refine Finset.sum_le_sum fun j _ => ?_
    rw [norm_mul,Complex.norm_intCast,Int.cast_mul,Int.cast_mul,Int.cast_abs,Int.cast_pow,
        Int.cast_ofNat,Fin.val_succ]
    have w : (4:ℝ)^m = 4^(j.val+1) * 4^(m-(j.val+1)) := by
        rw [← pow_add,Nat.add_sub_of_le j.isLt]
    rw [w,← mul_assoc, mul_assoc (|((a j.succ):ℝ)|)]
    exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left (major_le hz _)
        (abs_nonneg _)) (by positivity)

theorem im_le (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (a : Coeff m) :
        |(evaluate D a z).im| * (D * (4:ℝ)^m) ≤ (swing B a:ℝ) := by
    have w := swing_le hd hz a
    have v := mul_le_mul_of_nonneg_right (Complex.abs_im_le_norm
        (evaluate D a z - (a 0 : ℂ) / D)) (by positivity : 0 ≤ D * (4:ℝ)^m)
    simp only [← Complex.ofReal_intCast,← Complex.ofReal_div,Complex.sub_im,
        Complex.ofReal_im,sub_zero] at v w
    exact v.trans w

theorem size_le (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (a : Coeff m) :
        ‖evaluate D a z‖ * (D * (4:ℝ)^m) ≤ (volume B a:ℝ) := by
    have d : (0:ℝ) < D := by exact_mod_cast hd
    have w := mul_le_mul_of_nonneg_right
        (norm_sub_norm_le (evaluate D a z) ((a 0:ℂ) / D))
        (show (0:ℝ) ≤ D * (4:ℝ)^m by positivity)
    rw [sub_mul,norm_div,Complex.norm_intCast,Complex.norm_intCast,abs_of_pos d,
        ← mul_assoc (_ / (D:ℝ)) (D:ℝ),div_mul_cancel₀ _ d.ne'] at w
    rw [volume,Int.cast_add,Int.cast_mul,Int.cast_abs,Int.cast_pow,Int.cast_ofNat]
    linarith only [w,swing_le hd hz a]

def Safe (B D : ℤ) (R : Data.Row m) : Prop :=
    let L := D * 4^m
    100*swing B R.a ≤ 38*L ∧ 100*swing B R.b ≤ 38*L ∧
    |R.a 0| ≤ 41*D ∧ |R.b 0| ≤ 41*D ∧
    6*D ≤ R.b 0 - R.a 0 ∧ R.b 0 - R.a 0 ≤ 9*D ∧
    volume B R.mid ≤ 39*L ∧
    100*(∑ j : Fin 15, volume B (R.c j.succ)) ≤ 14*L ∧
    1000*(∑ j : Fin 15, swing B (R.c j.succ)) ≤ 7*L

def Near (B D : ℤ) (P Q : Data.Row m) : Prop :=
    let a := P.mid - Q.mid
    volume B a ≤ 9*(D*4^m) ∧ 100*swing B a ≤ 2*(D*4^m)

def Good (B D : ℤ) (A : Fin (n+1) → Data.Row m) : Prop :=
    ∀ i, Safe B D (A i) ∧ Near B D (A i) (A (prev i)) ∧
        Near B D (A i) (A (next i))

instance (B D : ℤ) (R : Data.Row m) : Decidable (Safe B D R) := by unfold Safe; infer_instance
instance (B D : ℤ) (P Q : Data.Row m) : Decidable (Near B D P Q) := by unfold Near; infer_instance
instance (B D : ℤ) (A : Fin (n+1) → Data.Row m) : Decidable (Good B D A) := by
    unfold Good
    infer_instance

set_option maxHeartbeats 8000000 in
theorem short_good : Good 7 (10^14) short := by decide +kernel
set_option maxHeartbeats 8000000 in
theorem long_good : ∀ b, Good 192 (10^15) (long b) := by decide +kernel

variable {R P Q : Data.Row m}

def base (D : ℤ) (R : Data.Row m) (z : ℂ) := evaluate D R.mid z
def width (D : ℤ) (R : Data.Row m) (z : ℂ) := (evaluate D R.b z - evaluate D R.a z) / 2
def loc (D : ℤ) (R : Data.Row m) (z s : ℂ) :=
    (evaluate D R.a z + evaluate D R.b z)/2 + width D R z*s
def signal (D : ℤ) (R : Data.Row m) (z s : ℂ) :=
    if R.mirror then -(∑ j, evaluate D (R.c j) z * mode (-s) j)
    else ∑ j, evaluate D (R.c j) z * mode s j

theorem signal_real (D : ℤ) (R : Data.Row m) (x : ℝ) (s : ℂ) :
        signal D R x s = Source.curve (R.get D x) s := by
    simp only [signal,Source.curve,Data.Row.get,evaluate_real]

theorem base_real (D : ℤ) (R : Data.Row m) (x : ℝ) :
        base D R x = (center (R.get D x) : ℂ) := by
    rw [mid_read,base,evaluate_real]

theorem loc_real (D : ℤ) (R : Data.Row m) (x s : ℝ) :
        loc D R x s = (point (R.get D x) s : ℂ) := by
    simp only [loc,width,point,half,Data.Row.get,evaluate_real]
    push_cast
    rfl

theorem evaluate_sub (D : ℤ) (a b : Coeff m) (z : ℂ) :
        evaluate D (a-b) z = evaluate D a z - evaluate D b z := by
    simp only [evaluate,Pi.sub_apply,Int.cast_sub,sub_mul,Finset.sum_sub_distrib,sub_div]

theorem near_self (B D : ℤ) (hd : 0 < D) (R : Data.Row m) : Near B D R R := by
    simp [Near,volume,swing,show 0 ≤ D*4^m by positivity]

theorem base_bound (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (h : Safe B D R) :
        ‖base D R z‖ ≤ 39 := by
    apply le_of_mul_le_mul_right _ (by positivity : 0 < D * (4:ℝ)^m)
    exact (size_le hd hz _).trans (by exact_mod_cast h.2.2.2.2.2.2.1)

theorem gap_bound (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (h : Near B D P Q) :
        ‖base D P z - base D Q z‖ ≤ 9 ∧ |(base D P z - base D Q z).im| ≤ 0.02 := by
    rw [base,base,← evaluate_sub]
    constructor
    · apply le_of_mul_le_mul_right _ (by positivity : 0 < D * (4:ℝ)^m)
      exact (size_le hd hz _).trans (by exact_mod_cast h.1)
    have t : 100*(swing B (P.mid-Q.mid):ℝ) ≤ 2*(D * (4:ℝ)^m) := by exact_mod_cast h.2
    apply le_of_mul_le_mul_right _ (by positivity : 0 < D * (4:ℝ)^m)
    exact (im_le hd hz _).trans (by linarith only [t])

theorem deviation (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (hr : Safe B D R) (hv : |v| ≤ 1) :
        ‖signal D R z v - base D R z‖ ≤ 0.14 ∧
            |(signal D R z v - base D R z).im| ≤ 0.007 := by
    obtain ⟨_,_,_,_,_,_,_,a,b⟩ := hr
    have u : 100*(∑ j : Fin 15, (volume B (R.c j.succ):ℝ)) ≤ 14*(D * (4:ℝ)^m) := by
        exact_mod_cast a
    have w : 1000*(∑ j : Fin 15, (swing B (R.c j.succ):ℝ)) ≤ 7*(D * (4:ℝ)^m) := by
        exact_mod_cast b
    have d : 0 < (D * (4:ℝ)^m) := by positivity
    have t (x : ℝ) (hx : |x| ≤ 1) :
            let l := ∑ j : Fin 15, evaluate D (R.c j.succ) z * mode (x:ℂ) j.succ
            ‖l‖ ≤ 0.14 ∧ |l.im| ≤ 0.007 := by
        dsimp only
        constructor
        · apply le_of_mul_le_mul_right _ d
          refine (mul_le_mul_of_nonneg_right (norm_sum_le _ _) d.le).trans ?_
          rw [Finset.sum_mul]
          refine le_trans (b := ∑ j : Fin 15, (volume B (R.c j.succ):ℝ))
              (Finset.sum_le_sum fun j _ => ?_) (by linarith only [u])
          rw [norm_mul,mode_real,Complex.norm_real,Real.norm_eq_abs]
          exact (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (norm_nonneg _)
              (abs_mode_le hx _)) d.le).trans (size_le hd hz _)
        apply le_of_mul_le_mul_right _ d
        rw [Complex.im_sum]
        refine (mul_le_mul_of_nonneg_right (Finset.abs_sum_le_sum_abs _ _) d.le).trans ?_
        rw [Finset.sum_mul]
        refine le_trans (b := ∑ j : Fin 15, (swing B (R.c j.succ):ℝ))
            (Finset.sum_le_sum fun j _ => ?_) (by linarith only [w])
        rw [mode_real,Complex.im_mul_ofReal,abs_mul]
        exact (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (abs_nonneg _)
            (abs_mode_le hx _)) d.le).trans (im_le hd hz _)
    unfold signal base Data.Row.mid
    split
    · have ne (c : Coeff m) : evaluate D (-c) z = -evaluate D c z := by
          simp only [evaluate,Pi.neg_apply,Int.cast_neg,neg_mul,Finset.sum_neg_distrib,neg_div]
      rw [ne,Fin.sum_univ_succ,Fin.val_zero,mode,mul_one,neg_sub_neg,
          sub_add_cancel_left,norm_neg,Complex.neg_im,abs_neg]
      simpa only [Complex.ofReal_neg] using t (-v) (by rwa [abs_neg])
    rw [Fin.sum_univ_succ,Fin.val_zero,mode,mul_one,add_sub_cancel_left]
    exact t v hv

structure Segment (a b : ℂ) : Prop where
    left : ‖a‖ ≤ 42
    right : ‖b‖ ≤ 42
    imL : |a.im| ≤ 0.38
    imR : |b.im| ≤ 0.38
    length : 5 ≤ b.re - a.re ∧ b.re - a.re ≤ 10

theorem segment (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (hr : Safe B D R) :
        Segment (evaluate D R.a z) (evaluate D R.b z) := by
    obtain ⟨a,b,c,d,e,f,_⟩ := hr
    have p : (0:ℝ) < D := by exact_mod_cast hd
    have near (t : Coeff m) (h : 100*swing B t ≤ 38*(D*4^m)) (k : |t 0| ≤ 41*D) :
            ‖evaluate D t z‖ ≤ 42 ∧ |(evaluate D t z).im| ≤ 0.38 ∧
            |(evaluate D t z).re * D - (t 0:ℝ)| ≤ 0.38*D := by
        have w : 100*(swing B t:ℝ) ≤ 38*(D*(4:ℝ)^m) := by exact_mod_cast h
        have g : ‖evaluate D t z - ((t 0:ℂ)/D)‖ ≤ 0.38 := by
            apply le_of_mul_le_mul_right _ (by positivity : 0 < D*(4:ℝ)^m)
            exact (swing_le hd hz _).trans (by linarith only [w])
        have i := (Complex.abs_im_le_norm _).trans g
        have r := (Complex.abs_re_le_norm _).trans g
        simp only [← Complex.ofReal_intCast,← Complex.ofReal_div,Complex.sub_im,Complex.sub_re,
            Complex.ofReal_im,Complex.ofReal_re,sub_zero] at i r
        have n : ‖(t 0:ℂ)/D‖ ≤ 41 := by
            rw [norm_div,Complex.norm_intCast,Complex.norm_intCast,abs_of_pos p,div_le_iff₀ p]
            exact_mod_cast k
        refine ⟨by linarith only [norm_sub_norm_le (evaluate D t z) ((t 0:ℂ)/D),n,g],i,?_⟩
        have l := mul_le_mul_of_nonneg_right r p.le
        rwa [← abs_of_pos p,← abs_mul,abs_of_pos p,sub_mul,div_mul_cancel₀ _ p.ne'] at l
    obtain ⟨j,k,l⟩ := near _ a c
    obtain ⟨r,t,u⟩ := near _ b d
    have g : 6*(D:ℝ) ≤ (R.b 0:ℝ) - R.a 0 := by exact_mod_cast e
    have h : (R.b 0:ℝ) - R.a 0 ≤ 9*D := by exact_mod_cast f
    refine ⟨j,r,k,t,?_⟩
    constructor <;> apply le_of_mul_le_mul_right _ p <;>
        linarith only [abs_le.mp l,abs_le.mp u,g,h,p]

theorem width_bounds (h : Segment (evaluate D R.a z) (evaluate D R.b z)) :
        2.5 ≤ (width D R z).re ∧ |(width D R z).im| ≤ 0.38 ∧ ‖width D R z‖ ≤ 6 := by
    have w : 2.5 ≤ (width D R z).re ∧ (width D R z).re ≤ 5 := by
        rw [width,Complex.div_ofNat_re,Complex.sub_re]
        constructor <;> linarith only [h.length]
    have e : |(width D R z).im| ≤ 0.38 := by
        rw [width,Complex.div_ofNat_im,Complex.sub_im,abs_le]
        constructor <;> linarith only [abs_le.mp h.imL,abs_le.mp h.imR]
    refine ⟨w.1,e,(Complex.norm_le_abs_re_add_abs_im _).trans ?_⟩
    rw [abs_of_pos (by linarith only [w] : 0 < (width D R z).re)]
    linarith only [w,e]

theorem loc_bounds (h : Segment (evaluate D R.a z) (evaluate D R.b z)) (hv : |v| ≤ 1) :
        |(loc D R z v).re| ≤ 42 ∧ |(loc D R z v).im| ≤ 0.38 := by
    have t (x y c : ℝ) (a : |x| ≤ c) (b : |y| ≤ c) :
            |(x+y)/2 + (y-x)/2*v| ≤ c := by
        rw [show (x+y)/2+(y-x)/2*v = x*((1-v)/2)+y*((1+v)/2) by ring]
        exact (abs_add_le _ _).trans (by
            rw [abs_mul,abs_mul,abs_of_nonneg (by linarith [abs_le.mp hv] : 0 ≤ (1-v)/2),
                abs_of_nonneg (by linarith [abs_le.mp hv] : 0 ≤ (1+v)/2)]
            nlinarith only [mul_le_mul_of_nonneg_right a
                (show 0 ≤ (1-v)/2 by linarith [abs_le.mp hv]),
                mul_le_mul_of_nonneg_right b (show 0 ≤ (1+v)/2 by linarith [abs_le.mp hv])])
    simp only [loc,width,Complex.add_re,Complex.add_im,Complex.div_ofNat_re,
        Complex.div_ofNat_im,Complex.re_mul_ofReal,Complex.im_mul_ofReal,Complex.sub_re,
        Complex.sub_im]
    exact ⟨t _ _ _ ((Complex.abs_re_le_norm _).trans h.left)
        ((Complex.abs_re_le_norm _).trans h.right),t _ _ _ h.imL h.imR⟩

def exponent (x v : ℂ) := -(x^2/50 + v^2/2)
def atom (D : ℤ) (R : Data.Row m) (z y : ℂ) (j : Fin 72) :=
    (weight j : ℂ) * (width D R z * Complex.exp
        (exponent (loc D R z (abscissa j)) (y - signal D R z (abscissa j))))
def mass (D : ℤ) (R : Data.Row m) (z y : ℂ) := ∑ j, atom D R z y j
def first (D : ℤ) (R : Data.Row m) (z y : ℂ) :=
    ∑ j, atom D R z y j * signal D R z (abscissa j)

def forecast (D : ℤ) (P Q : Data.Row m) (z y : ℂ) :=
    (first D P z y + first D Q z y) / (mass D P z y + mass D Q z y)

theorem angle_bound {x t : ℂ} (hx : |x.re| ≤ 42 ∧ |x.im| ≤ 0.38)
        (ht : ‖t‖ ≤ 20 ∧ |t.im| ≤ 0.027) : |(exponent x t).im| ≤ 1.2 := by
    have e : (exponent x t).im = -(x.re*x.im/25 + t.re*t.im) := by
        simp only [exponent,sq,Complex.neg_im,Complex.add_im,Complex.div_ofNat_im,
            Complex.mul_im]
        ring
    rw [e,abs_neg]
    refine (abs_add_le _ _).trans ?_
    rw [abs_div,abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 25)]
    linarith only [mul_le_mul hx.1 hx.2 (abs_nonneg _) (by norm_num),
        mul_le_mul ((Complex.abs_re_le_norm t).trans ht.1) ht.2 (abs_nonneg _) (by norm_num)]

theorem sector {w a : ℂ} (h : 2.5 ≤ w.re ∧ |w.im| ≤ 0.38 ∧ ‖w‖ ≤ 6)
        (ha : |a.im| ≤ 1.2) :
        0 < (w * Complex.exp a).re ∧
            ‖w * Complex.exp a‖ ≤ 20 * (w * Complex.exp a).re := by
    have c : 0.28 ≤ Real.cos a.im := by
        apply le_trans _ Real.one_sub_sq_div_two_le_cos
        nlinarith only [sq_le_sq.mpr (ha.trans (le_abs_self _))]
    have b : 0.32 ≤ w.re * Real.cos a.im - w.im * Real.sin a.im := by
        have r : w.im * Real.sin a.im ≤ 0.38 := (le_abs_self _).trans (by
            rw [abs_mul]
            exact (mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)).trans h.2.1)
        linarith only [r,mul_le_mul h.1 c (by norm_num) (by linarith only [h.1])]
    have e : (w * Complex.exp a).re =
            (w.re * Real.cos a.im - w.im * Real.sin a.im) * Real.exp a.re := by
        rw [Complex.mul_re,Complex.exp_re,Complex.exp_im]
        ring
    rw [e,norm_mul,Complex.norm_exp,← mul_assoc]
    exact ⟨mul_pos (by linarith only [b]) (Real.exp_pos _),
        mul_le_mul_of_nonneg_right (by linarith only [b,h.2.2]) (Real.exp_pos _).le⟩

theorem atom_sector (hd : 0 < D) (hz : 4*‖z‖ ≤ B)
        (h : Safe B D Q) (g : Near B D P Q) (hv : |v| ≤ 10.67) (j : Fin 72) :
        let t := atom D Q z (base D P z + v) j
        0 < t.re ∧ ‖t * signal D Q z (abscissa j)‖ ≤ 800*t.re := by
    have w := segment hd hz h
    have r := deviation hd hz h (node_mem j).1
    have l := gap_bound hd hz g
    have a : ‖signal D Q z (abscissa j)‖ ≤ 40 := by
        linarith only [r.1,base_bound hd hz h,norm_sub_norm_le
            (signal D Q z (abscissa j)) (base D Q z)]
    let x := base D P z + v - signal D Q z (abscissa j)
    have b : ‖x‖ ≤ 20 ∧ |x.im| ≤ 0.027 := by
        rw [show x = base D P z - base D Q z + v -
            (signal D Q z (abscissa j) - base D Q z) by unfold x; ring]
        constructor
        · refine (norm_sub_le _ _).trans ((add_le_add (norm_add_le _ _) r.1).trans ?_)
          rw [Complex.norm_real,Real.norm_eq_abs]
          linarith only [hv,l.1]
        rw [Complex.sub_im,Complex.add_im,Complex.ofReal_im,add_zero]
        exact (abs_sub _ _).trans (by linarith only [l.2,r.2])
    obtain ⟨u,t⟩ := sector (width_bounds w)
        (angle_bound (loc_bounds w (node_mem j).1) b)
    have wp : 0 < weight j := by
        have p : ∀ i, 0 < (Source.nodes i).2 := by decide +kernel
        exact div_pos (by exact_mod_cast p j) (by norm_num [Source.unit])
    dsimp only [atom]
    rw [Complex.re_ofReal_mul,norm_mul,norm_mul,Complex.norm_real,Real.norm_eq_abs,
        abs_of_pos wp]
    refine ⟨mul_pos wp u,?_⟩
    refine (mul_le_mul (mul_le_mul_of_nonneg_left t wp.le) a (norm_nonneg _)
        (by positivity)).trans_eq ?_
    ring

theorem mass_sector (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (h : Safe B D Q)
        (g : Near B D P Q) (hv : |v| ≤ 10.67) :
        let y := base D P z + v
        0 < (mass D Q z y).re ∧ ‖first D Q z y‖ ≤ 800 * (mass D Q z y).re := by
    dsimp only [mass,first]
    rw [Complex.re_sum,Finset.mul_sum]
    exact ⟨Finset.sum_pos (fun j _ => (atom_sector hd hz h g hv j).1) Finset.univ_nonempty,
        (norm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => (atom_sector hd hz h g hv j).2)⟩

theorem forecast_bound (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (a : Safe B D P)
        (b : Safe B D Q) (g : Near B D P Q) (hv : |v| ≤ 10.67) :
        let y := base D P z + v
        mass D P z y + mass D Q z y ≠ 0 ∧ ‖forecast D P Q z y‖ ≤ 800 := by
    let y := base D P z + v
    have h := mass_sector hd hz a (near_self B D hd P) hv
    have k := mass_sector hd hz b g hv
    have t : (mass D P z y).re + (mass D Q z y).re ≤ ‖mass D P z y + mass D Q z y‖ := by
        rw [← Complex.add_re]
        exact (le_abs_self _).trans (Complex.abs_re_le_norm _)
    have r := lt_of_lt_of_le (add_pos h.1 k.1) t
    refine ⟨norm_pos_iff.mp r,?_⟩
    rw [forecast,norm_div,div_le_iff₀ r]
    refine (norm_add_le _ _).trans ?_
    linarith only [t,h.2,k.2]

def value (u c g : ℂ) (t : ℝ) :=
    let x := (t:ℂ) - (u-c)
    (phi 0:ℂ) * Complex.exp (-(x^2/2)) * (x*(g-u)^2-2*(g-u))

def gradient (D : ℤ) (P Q : Data.Row m) (z s : ℂ) :=
    (Observation.mesh:ℂ) * (∑ j ∈ Finset.range 1025,
        value (signal D P z s) (base D P z)
            (forecast D P Q z (base D P z + Observation.loc j)) (Observation.loc j)) / 2

def surface (A : Fin (n+1) → Data.Row m) (D : ℤ) (i : Fin (n+1)) (z s : ℂ) :=
    let P := A i
    (signal D P z s - loc D P z s) / 25 +
        (gradient D P (A (prev i)) z s + gradient D P (A (next i)) z s -
            gradient D P P z s)

theorem mesh_bound {j : ℕ} (h : j ∈ Finset.range 1025) : |Observation.loc j| ≤ 10.67 := by
    have r : (j:ℝ) ≤ 1024 := by exact_mod_cast Nat.le_of_lt_succ (Finset.mem_range.mp h)
    unfold Observation.loc
    rw [abs_le]
    constructor <;> linarith [Nat.cast_nonneg (α := ℝ) j]

theorem value_bound {u c g : ℂ} (h : ‖u-c‖ ≤ 2) (hc : ‖c‖ ≤ 39) (hg : ‖g‖ ≤ 800)
        (ht : |v| ≤ 10.67) : ‖value u c g v‖ ≤ 1e8 := by
    let x := (v:ℂ) - (u-c)
    have r : ‖x‖ ≤ 13 := by
        refine (norm_sub_le _ _).trans ?_
        rw [Complex.norm_real,Real.norm_eq_abs]
        linarith
    have e : |x.im| ≤ 2 := by
        rw [show x = (v:ℂ)-(u-c) by rfl,Complex.sub_im,Complex.ofReal_im,zero_sub,abs_neg]
        exact (Complex.abs_im_le_norm _).trans h
    have f : ‖(phi 0:ℂ) * Complex.exp (-(x^2/2))‖ ≤ 4 := by
        have b : x.im^2/2 ≤ 2 := by
            nlinarith only [sq_le_sq.mpr (e.trans (le_abs_self _))]
        rw [Frozen.size]
        refine (mul_le_mul (phi_mono (by simp : |(0:ℝ)| ≤ |x.re|))
            (Real.exp_le_exp.mpr b) (Real.exp_pos _).le (phi_pos _).le).trans ?_
        exact (mul_le_mul phi_zero_lt.le (show Real.exp 2 ≤ 9 by exp_bound)
            (Real.exp_pos _).le (by norm_num)).trans (by norm_num)
    have d : ‖g-u‖ ≤ 850 := (norm_sub_le _ _).trans (by
        linarith only [hg,h,hc,norm_sub_norm_le u c])
    rw [value,norm_mul]
    refine (mul_le_mul f (norm_sub_le _ _) (norm_nonneg _) (by norm_num)).trans ?_
    rw [norm_mul,norm_pow,norm_mul,Complex.norm_ofNat]
    linarith only [mul_le_mul r (pow_le_pow_left₀ (norm_nonneg _) d 2)
        (sq_nonneg _) (by norm_num),d]

theorem gradient_bound (hd : 0 < D) (hz : 4*‖z‖ ≤ B) (a : Safe B D P)
        (b : Safe B D Q) (g : Near B D P Q) (hs : ‖signal D P z s - base D P z‖ ≤ 2) :
        ‖gradient D P Q z s‖ ≤ 2e9 := by
    rw [gradient,norm_div,norm_mul,Complex.norm_ofNat,Complex.norm_real,Real.norm_eq_abs]
    have e : |Observation.mesh| = 1/48 := by norm_num [Observation.mesh]
    rw [e]
    refine le_trans (b := 1/48 * (∑ _ ∈ Finset.range 1025, (1e8:ℝ))/2)
        (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left
        ((norm_sum_le _ _).trans (Finset.sum_le_sum fun j hj =>
            value_bound hs (base_bound hd hz a) (forecast_bound hd hz a b g (mesh_bound hj)).2
                (mesh_bound hj))) (by norm_num)) (by norm_num)) (by norm_num)

theorem surface_bound {A : Fin (n+1) → Data.Row m} (hd : 0 < D) (hz : 4*‖z‖ ≤ B)
        (h : Good B D A) (i : Fin (n+1)) (hs : ‖s‖ ≤ 4)
        (hu : ‖signal D (A i) z s - base D (A i) z‖ ≤ 2) :
        ‖surface A D i z s‖ ≤ 1e10 := by
    obtain ⟨a,b,c⟩ := h i
    have u := segment hd hz a
    have l : ‖loc D (A i) z s‖ ≤ 66 := by
        unfold loc
        refine (norm_add_le _ _).trans ?_
        rw [norm_div,Complex.norm_ofNat,norm_mul]
        linarith only [norm_add_le (evaluate D (A i).a z) (evaluate D (A i).b z),
            u.left,u.right,mul_le_mul (width_bounds u).2.2 hs (norm_nonneg _) (by norm_num)]
    have r : ‖signal D (A i) z s‖ ≤ 41 := by
        linarith only [hu,base_bound hd hz a,
            norm_sub_norm_le (signal D (A i) z s) (base D (A i) z)]
    unfold surface
    refine (norm_add_le _ _).trans ?_
    rw [norm_div,Complex.norm_ofNat]
    refine (add_le_add (div_le_div_of_nonneg_right ((norm_sub_le _ _).trans
        (add_le_add r l)) (by norm_num)) ((norm_sub_le _ _).trans (add_le_add
        ((norm_add_le _ _).trans (add_le_add (gradient_bound hd hz a (h _).1 b hu)
            (gradient_bound hd hz a (h _).1 c hu)))
        (gradient_bound hd hz a a (near_self B D hd _) hu)))).trans (by norm_num)

theorem atom_real {x : ℝ} (h : Band (R.get D x)) (y : ℝ) (j : Fin 72) :
        atom D R x y j = (Source.weightAt (R.get D x) y j : ℂ) := by
    have d : width D R x = (half (R.get D x):ℂ) := by
        simp only [width,half,Data.Row.get,evaluate_real]
        push_cast
        rfl
    rw [atom,signal_real,Source.curve_real h,loc_real,Source.weightAt,Source.gaussian,
        exponent,d]
    push_cast
    ring

theorem forecast_real {x : ℝ} (h : Band (P.get D x)) (k : Band (Q.get D x)) (y : ℝ) :
        forecast D P Q x y = (Source.predict (P.get D x) (Q.get D x) y : ℂ) := by
    simp only [forecast,mass,first,atom_real h,atom_real k,signal_real,
        Source.curve_real h,Source.curve_real k,Source.predict,Source.amount,Source.massAt]
    push_cast
    rfl

theorem gradient_real {x : ℝ} (h : Band (P.get D x)) (k : Band (Q.get D x)) (u : ℝ) :
        gradient D P Q x u =
            (approx (P.get D x) (Q.get D x) (action (P.get D x) u) : ℂ) := by
    simp only [gradient,signal_real,Source.curve_real h,base_real,← Complex.ofReal_add,
        forecast_real h k,approx,lattice]
    push_cast
    congr 2
    apply Finset.sum_congr rfl
    intro j _
    rw [slopeTerm,phi_exp,Observation.test,value]
    push_cast
    ring

theorem surface_real {A : Fin (n+1) → Data.Row m} {x : ℝ} (hd : 0 < D)
        (h : Valid D A) (hx : |x| ≤ 1) (i : Fin (n+1)) (u : ℝ) :
        surface A D i x u = (Data.profile A D i x u : ℂ) := by
    have k (j) := band hd hx (h j).1
    simp only [surface,Data.profile,balance,signal_real,Source.curve_real (k i),loc_real,
        gradient_real (k i) (k (prev i)),gradient_real (k i) (k (next i)),
        gradient_real (k i) (k i)]
    push_cast
    rfl

variable {Z S : ℂ → ℂ} {w : ℂ}

theorem eval_diff (d : DifferentiableAt ℂ Z w) (D : ℤ) (a : Coeff m) :
        DifferentiableAt ℂ (fun x => evaluate D a (Z x)) w := by
    unfold evaluate
    apply DifferentiableAt.div_const
    apply DifferentiableAt.fun_sum
    intro j _
    exact ((mode_diff j.val (Z w)).comp w d).const_mul (a j : ℂ)

theorem sig_diff (d : DifferentiableAt ℂ Z w) (e : DifferentiableAt ℂ S w)
        (D : ℤ) (R : Data.Row m) :
        DifferentiableAt ℂ (fun x => signal D R (Z x) (S x)) w := by
    unfold signal
    split_ifs
    · apply DifferentiableAt.neg
      apply DifferentiableAt.fun_sum
      intro j _
      have r := (mode_diff j.val (-(S w))).comp w (f := fun x => -S x) e.neg
      exact (eval_diff d D (R.c j)).mul r
    apply DifferentiableAt.fun_sum
    intro j _
    exact (eval_diff d D (R.c j)).mul ((mode_diff j.val (S w)).comp w e)

theorem loc_diff (d : DifferentiableAt ℂ Z w) (e : DifferentiableAt ℂ S w)
        (D : ℤ) (R : Data.Row m) :
        DifferentiableAt ℂ (fun x => loc D R (Z x) (S x)) w :=
    (((eval_diff d D _).add (eval_diff d D _)).div_const _).add
        ((((eval_diff d D _).sub (eval_diff d D _)).div_const _).mul e)

theorem atom_diff (d : DifferentiableAt ℂ Z w) (D : ℤ) (P Q : Data.Row m)
        (v : ℝ) (j : Fin 72) :
        DifferentiableAt ℂ (fun x => atom D Q (Z x) (base D P (Z x) + v) j) w := by
    have a : DifferentiableAt ℂ (fun _ : ℂ => (abscissa j : ℂ)) w := differentiableAt_const _
    have b := loc_diff d a D Q
    have c := ((eval_diff d D P.mid).add_const (v:ℂ)).sub (sig_diff d a D Q)
    exact ((((eval_diff d D Q.b).sub (eval_diff d D Q.a)).div_const 2).mul
        ((((b.pow 2).div_const 50).add ((c.pow 2).div_const 2)).neg.cexp)).const_mul _

theorem gradient_diff (hd : 0 < D) (hz : 4*‖Z w‖ ≤ B) (d : DifferentiableAt ℂ Z w)
        (e : DifferentiableAt ℂ S w) (a : Safe B D P) (b : Safe B D Q) (g : Near B D P Q) :
        DifferentiableAt ℂ (fun x => gradient D P Q (Z x) (S x)) w := by
    apply DifferentiableAt.div_const
    apply DifferentiableAt.const_mul
    apply DifferentiableAt.fun_sum
    intro j hj
    let t := Observation.loc j
    let y (x : ℂ) := base D P (Z x) + t
    have massD (R : Data.Row m) : DifferentiableAt ℂ (fun x => mass D R (Z x) (y x)) w :=
        DifferentiableAt.fun_sum fun i _ => atom_diff d D P R t i
    have firstD (R : Data.Row m) : DifferentiableAt ℂ (fun x => first D R (Z x) (y x)) w :=
        DifferentiableAt.fun_sum fun i _ => (atom_diff d D P R t i).mul
            (sig_diff d (differentiableAt_const _) D R)
    have f := ((firstD P).add (firstD Q)).div ((massD P).add (massD Q))
        (forecast_bound hd hz a b g (mesh_bound hj)).1
    have u := sig_diff d e D P
    have r := (u.sub (eval_diff d D P.mid)).const_sub (t:ℂ)
    have k := f.sub u
    exact ((((r.pow 2).div_const 2).neg.cexp.const_mul (phi 0:ℂ)).mul
        ((r.mul (k.pow 2)).sub (k.const_mul 2)))

theorem surface_diff {A : Fin (n+1) → Data.Row m} (hd : 0 < D) (hz : 4*‖Z w‖ ≤ B)
        (d : DifferentiableAt ℂ Z w) (e : DifferentiableAt ℂ S w)
        (h : Good B D A) (i : Fin (n+1)) :
        DifferentiableAt ℂ (fun x => surface A D i (Z x) (S x)) w := by
    obtain ⟨a,b,c⟩ := h i
    exact (((sig_diff d e D _).sub (loc_diff d e D _)).div_const 25).add
        (((gradient_diff hd hz d e a (h _).1 b).add (gradient_diff hd hz d e a (h _).1 c)).sub
            (gradient_diff hd hz d e a a (near_self B D hd _)))

end ComplexProfile

namespace Reflection

open Data Source
variable {n m : ℕ} {D : ℤ} {z : ℝ}
variable {p q p' q' : Curve} {A : Fin (n+1) → Data.Row m}

def coef (r : Data.Row m) (j : Fin 16) (i : Fin (m+1)) :=
    if r.mirror then -(r.c j i * (-1)^j.val) else r.c j i

def sym (A : Fin (n+1) → Data.Row m) : Prop :=
    ∀ i, (prev i).rev = next i.rev ∧ (next i).rev = prev i.rev ∧
        (∀ k, (A i).a k = -Data.reflect (A i.rev).b k) ∧
        (∀ k, (A i).b k = -Data.reflect (A i.rev).a k) ∧
        ∀ j k, coef (A i) j k =
            -((coef (A i.rev) j k * (-1)^k.val) * (-1)^j.val)

instance : Decidable (sym A) := by unfold sym; infer_instance

theorem short_sym : sym short := by decide +kernel
theorem long_sym : ∀ b, sym (long b) := by decide +kernel

theorem read_action (r : Data.Row m) (b : Band (r.get D z)) (s : ℝ) :
        action (r.get D z) s =
            ∑ j, Data.read D (coef r j) z * Reference.mode s j := by
    rw [action,Curve.physical,Source.at_point b]
    cases e : r.mirror <;> simp only [Row.get,coef,e,Bool.false_eq_true,if_false,if_true,
        Data.read,CalLinksBands.mode_neg,Int.cast_neg,Int.cast_mul,Int.cast_pow,Int.cast_one]
    rw [← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j _
    simp only [div_mul_eq_mul_div,Finset.sum_mul,← neg_div,← Finset.sum_neg_distrib]
    congr 1
    exact Finset.sum_congr rfl fun _ _ => by ring

structure Opp (p p' : Curve) : Prop where
    a : p.a = -p'.b
    b : p.b = -p'.a
    c : center p = -center p'
    act : ∀ s, action p s = -action p' (-s)

theorem opposite (hd : 0 < D) (v : Valid D A) (e : sym A) (hz : |z| ≤ 1)
        (i : Fin (n+1)) : Opp ((A i).get D z) ((A i.rev).get D (-z)) := by
    obtain ⟨_,_,a,b,c⟩ := e i
    have g (j) : Data.read D (coef (A i) j) z =
            -(Data.read D (coef (A i.rev) j) (-z) * (-1)^j.val) := by
        simp only [Data.read,c j,Int.cast_neg,Int.cast_mul,Int.cast_pow,Int.cast_one,
            CalLinksBands.mode_neg,div_mul_eq_mul_div,Finset.sum_mul,← neg_div,
            ← Finset.sum_neg_distrib]
        congr 1
        exact Finset.sum_congr rfl fun _ _ => by ring
    have g0 (r : Data.Row m) : coef r 0 = r.mid := by
        funext k
        cases e : r.mirror <;> simp [coef,Row.mid,e]
    refine ⟨?_,?_,?_,fun s => ?_⟩
    · change Data.read D (A i).a z = -Data.read D (A i.rev).b (-z)
      rw [show (A i).a = -Data.reflect (A i.rev).b from funext a,read_neg,read_reflect]
    · change Data.read D (A i).b z = -Data.read D (A i.rev).a (-z)
      rw [show (A i).b = -Data.reflect (A i.rev).a from funext b,read_neg,read_reflect]
    · rw [mid_read,mid_read]
      simpa only [g0,Fin.val_zero,pow_zero,mul_one] using g 0
    rw [read_action _ (band hd hz (v i).1),
        read_action _ (band hd (by simpa) (v i.rev).1),← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun j _ => by rw [g,CalLinksBands.mode_neg]; ring

theorem Opp.width (h : Opp p p') : half p = half p' := by
    rw [half,half,h.a,h.b]
    ring

theorem Opp.point (h : Opp p p') (s : ℝ) :
        CalSheetResidual.point p s = -CalSheetResidual.point p' (-s) := by
    rw [CalSheetResidual.point,CalSheetResidual.point,h.width,h.a,h.b]
    ring

theorem gauss : ∀ j : Fin 72,
        (Source.nodes j.rev).1 = -(Source.nodes j).1 ∧
        (Source.nodes j.rev).2 = (Source.nodes j).2 := by decide +kernel

theorem flip (j : Fin 72) : abscissa j.rev = -abscissa j := by
    rw [Source.abscissa,Source.abscissa,(gauss j).1,Int.cast_neg,neg_div]

theorem Opp.site (h : Opp p p') (j : Fin 72) (y : ℝ) :
        Source.weightAt p y j = Source.weightAt p' (-y) j.rev := by
    have w : Source.weight j.rev = Source.weight j := by
        rw [Source.weight,Source.weight,(gauss j).2]
    rw [Source.weightAt,Source.weightAt,flip,w,h.width,h.point,h.act,gaussian,gaussian]
    congr 3
    ring

theorem Opp.total (h : Opp p p') (y : ℝ) :
        massAt p y = massAt p' (-y) ∧ amount p y = -amount p' (-y) := by
    constructor
    · rw [massAt,massAt,← Equiv.sum_comp Fin.revPerm (Source.weightAt p' (-y))]
      exact Finset.sum_congr rfl fun j _ => h.site j y
    rw [amount,amount,← Equiv.sum_comp Fin.revPerm
        (fun j => Source.weightAt p' (-y) j * action p' (abscissa j)),
        ← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j _
    change _ = -(Source.weightAt p' (-y) j.rev * action p' (abscissa j.rev))
    rw [h.site,h.act,flip,mul_neg]

theorem forecast (h : Opp p p') (g : Opp q q') (y : ℝ) :
        Source.predict p q y = -Source.predict p' q' (-y) := by
    rw [Source.predict,Source.predict,(h.total y).1,(h.total y).2,
        (g.total y).1,(g.total y).2]
    ring

theorem pair (h : Opp p p') (g : Opp q q') (u : ℝ) :
        approx p q u = -approx p' q' (-u) := by
    have r :
            lattice u (center p) (Source.predict p q) =
                -lattice (-u) (center p') (Source.predict p' q') := by
        rw [lattice,lattice,← mul_neg,← Finset.sum_neg_distrib]
        congr 1
        rw [← Finset.sum_range_reflect (fun j =>
            -slopeTerm (-u) (center p') (Observation.loc j)
                (Source.predict p' q' (center p' + Observation.loc j)))]
        apply Finset.sum_congr rfl
        intro i hi
        have w : Observation.loc (1025-1-i) = -Observation.loc i := by
            rw [Observation.loc,Observation.loc,show 1025-1 = 1024 by rfl,
                Nat.cast_sub (show i ≤ 1024 by have := Finset.mem_range.mp hi; omega)]
            ring
        rw [w,h.c,forecast h g,show -(-center p' + Observation.loc i) =
            center p' + -Observation.loc i by ring,slopeTerm,slopeTerm,
            show -Observation.loc i - (-u-center p') = -(Observation.loc i -
                (u - -center p')) by ring,CalLinksCore.phi_neg,Observation.test,
                Observation.test]
        ring
    rw [approx,approx,r,neg_div]

theorem profile (hd : 0 < D) (v : Valid D A) (e : sym A) (hz : |z| ≤ 1)
        (i : Fin (n+1)) (s : ℝ) :
        Data.profile A D i z s = -Data.profile A D i.rev (-z) (-s) := by
    have h := opposite hd v e hz i
    have b := opposite hd v e hz (prev i)
    have c := opposite hd v e hz (next i)
    rw [(e i).1] at b
    rw [(e i).2.1] at c
    simp only [Data.profile,balance]
    rw [pair h b,pair h c,pair h h,h.point,h.act,neg_neg]
    ring

theorem fold (hd : 0 < D) (v : Valid D A) (e : sym A)
        {w E : ℝ} (hw : |w| ≤ 1) (h : ∀ i : Fin (n+1), n ≤ 2*i.val →
            ∀ z s : ℝ, |z| ≤ 1 → |s| ≤ 1 → |Data.profile A D i (w*z) s| ≤ E)
        (i : Fin (n+1)) {s : ℝ} (hz : |z| ≤ 1) (hs : |s| ≤ 1) :
        |Data.profile A D i (w*z) s| ≤ E := by
    by_cases k : n ≤ 2*i.val
    · exact h i k _ _ hz hs
    have p : |w*z| ≤ 1 := by rw [abs_mul]; exact mul_le_one₀ hw (abs_nonneg _) hz
    rw [profile hd v e p,abs_neg,← mul_neg]
    exact h i.rev (by rw [Fin.val_rev]; omega) _ _
        (by rwa [abs_neg]) (by rwa [abs_neg])

end Reflection

namespace Interpolate

open ComplexProfile

structure Disc (f : ℝ → ℝ) (F : ℂ → ℂ) (radius : ℝ) : Prop where
    real : ∀ x : ℝ, |x| ≤ 1 → (F x).re = f x
    diff : ∀ z, ‖z‖ ≤ radius → DifferentiableAt ℂ F z
    bound : ∀ z, ‖z‖ ≤ radius → ‖F z‖ ≤ 1e10

variable {m : ℕ} {B D : ℤ} {A : Fin (n+1) → Data.Row m} {x : ℝ}

theorem position (hd : 0 < D) (hv : Valid D A) (h : Good B D A)
        (hb : 4 ≤ B) (i : Fin (n+1)) (hx : |x| ≤ 1) :
        Disc (Data.profile A D i x) (surface A D i x) 4 := by
    have hz : 4*‖(x:ℂ)‖ ≤ B := by
        rw [Complex.norm_real,Real.norm_eq_abs]
        exact (mul_le_of_le_one_right (by norm_num) hx).trans (by exact_mod_cast hb)
    refine ⟨fun t _ => ?_,fun z _ => ?_,fun z he => ?_⟩
    · rw [surface_real hd hv hx,Complex.ofReal_re]
    · exact surface_diff (Z := fun _ => (x:ℂ)) (S := id) (w := z) hd hz
          (differentiableAt_const _) differentiableAt_id h i
    apply surface_bound hd hz h i he
    rw [signal_real,base_real]
    exact Source.curve_radius (band hd hx (hv i).1) he

theorem phase (hd : 0 < D) (hv : Valid D A) (h : Good B D A)
        (i : Fin (n+1)) {r u : ℝ} (hu : |u| ≤ 1) (hr : 4 * |u| * r ≤ B) (hx : |x| ≤ 1) :
        Disc (fun t => Data.profile A D i (u*t) x) (fun t => surface A D i (u*t) x) r := by
    have d (t : ℂ) : DifferentiableAt ℂ (fun w : ℂ => (u:ℂ)*w) t := by fun_prop
    have hz (t : ℂ) (ht : ‖t‖ ≤ r) : 4*‖(u:ℂ)*t‖ ≤ B := by
        rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,← mul_assoc]
        exact (mul_le_mul_of_nonneg_left ht (by positivity)).trans hr
    refine ⟨fun t ht => ?_,fun t ht => ?_,fun t ht => ?_⟩
    · have a : |u*t| ≤ 1 := by rw [abs_mul]; exact mul_le_one₀ hu (abs_nonneg _) ht
      rw [← Complex.ofReal_mul,surface_real hd hv a,Complex.ofReal_re]
    · exact surface_diff (Z := fun w => (u:ℂ)*w) (S := fun _ => (x:ℂ)) (w := t)
          hd (hz t ht) (d t) (differentiableAt_const _) h i
    exact surface_bound (s := (x:ℂ)) hd (hz t ht) h i
        (by rw [Complex.norm_real,Real.norm_eq_abs]; linarith)
        ((deviation hd (hz t ht) (h i).1 hx).1.trans (by norm_num))

theorem taylor {F : ℂ → ℂ} {f : ℝ → ℝ} {R : ℝ} {N : ℕ}
        (h : Disc f F R) (hr : 1 < R) (u : 1e10 * (R⁻¹)^N * (1-R⁻¹)⁻¹ ≤ 1e-26) :
        ∃ c : ℕ → ℝ, (∀ k, |c k| ≤ 1e10 * (R⁻¹)^k) ∧ ∀ x : ℝ, |x| ≤ 1 →
            |f x - ∑ k ∈ Finset.range N, c k * x^k| ≤ 1e-26 := by
    have pos : 0 < R := by linarith
    have a := inv_lt_one_of_one_lt₀ hr
    let p := cauchyPowerSeries F 0 R
    have cb (k : ℕ) : |(p.coeff k).re| ≤ 1e10 * (R⁻¹)^k := by
        have v := (p k).le_opNorm (fun _ => (1:ℂ))
        simp only [FormalMultilinearSeries.apply_eq_prod_smul_coeff, Finset.prod_const_one,
            one_smul, norm_one, mul_one] at v
        refine (Complex.abs_re_le_norm _).trans (v.trans
            ((norm_cauchyPowerSeries_le F 0 R k).trans ?_))
        rw [abs_of_pos pos]
        refine mul_le_mul_of_nonneg_right ?_ (by positivity)
        rw [inv_mul_le_iff₀ Real.two_pi_pos]
        have t := intervalIntegral.norm_integral_le_of_norm_le_const
            (a := 0) (b := 2*Real.pi) (C := 1e10)
            (f := fun θ => ‖F (circleMap 0 R θ)‖) (fun θ _ => by
                rw [norm_norm]
                exact h.bound _ (by rw [norm_circleMap_zero,abs_of_pos pos]))
        rw [Real.norm_eq_abs, sub_zero, abs_of_pos Real.two_pi_pos, mul_comm (1e10:ℝ)] at t
        exact (le_abs_self _).trans t
    refine ⟨fun k => (p.coeff k).re, cb, ?_⟩
    intro x hx
    have s : HasSum (fun k => (p.coeff k).re * x^k) (F x).re := by
        have d : DifferentiableOn ℂ F (Metric.closedBall 0 R) := fun z hz =>
            (h.diff z (by simpa using hz)).differentiableWithinAt
        have t := (d.hasFPowerSeriesOnBall (R := ⟨R,pos.le⟩) (by exact pos)).hasSum
            (y := (x:ℂ)) (by
                rw [EMetric.mem_ball,edist_dist,dist_zero_right,Complex.norm_real,
                    Real.norm_eq_abs]
                rw [← ENNReal.ofReal_coe_nnreal]
                exact (ENNReal.ofReal_lt_ofReal_iff pos).mpr (hx.trans_lt hr))
        simpa [p, FormalMultilinearSeries.apply_eq_prod_smul_coeff, smul_eq_mul,
            ← Complex.ofReal_pow, mul_comm] using Complex.hasSum_re t
    rw [← h.real x hx]
    let g := fun k => (p.coeff k).re * x^k
    have r : HasSum (fun k => g (k+N)) ((F x).re - ∑ k ∈ Finset.range N, g k) :=
        (hasSum_nat_add_iff N).mpr (by rw [sub_add_cancel]; exact s)
    rw [← Real.norm_eq_abs]
    refine (r.norm_le_of_bounded
        ((hasSum_geometric_of_lt_one (by positivity : (0:ℝ) ≤ R⁻¹)
            a).mul_left (1e10 * (R⁻¹)^N)) ?_).trans u
    intro k
    unfold g
    rw [Real.norm_eq_abs, abs_mul, abs_pow]
    refine ((mul_le_of_le_one_right (abs_nonneg _) (pow_le_one₀ (abs_nonneg _) hx)).trans
        (cb _)).trans_eq ?_
    rw [pow_add, mul_assoc, mul_comm ((R⁻¹)^k)]

open Reference (mode)

variable {d : ℕ}

structure Grid (d : ℕ) where
    node : Fin d → ℝ
    size : 0 < d ∧ d ≤ 200
    mem : ∀ j, |node j| ≤ 1
    check : ∀ k : ℕ, 0 < k → k < 2*d → |∑ i, mode (node i) k| ≤ 1e-48

namespace Grid

variable (G : Grid d)

def weight (j i : Fin d) := (if j.val = 0 then (1:ℝ) else 2) * mode (G.node i) j / d

def apply (x : ℝ) (f : Fin d → ℝ) :=
    ∑ j, (∑ i, G.weight j i * f i) * mode x j

theorem weight_le (j i : Fin d) : |G.weight j i| ≤ 2/d := by
    rw [weight,abs_div,abs_mul,abs_of_nonneg (show (0:ℝ) ≤ d from Nat.cast_nonneg d)]
    apply div_le_div_of_nonneg_right _ (by positivity)
    apply (mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le (G.mem i) _)).trans
    split <;> norm_num

theorem linear (x a b : ℝ) (f g : Fin d → ℝ) :
        G.apply x (fun i => a*f i + b*g i) = a*G.apply x f + b*G.apply x g := by
    simp only [apply,mul_add,Finset.sum_add_distrib,Finset.mul_sum,add_mul]
    congr 1 <;> apply Finset.sum_congr rfl <;> intro j _ <;>
        rw [← mul_assoc,Finset.mul_sum] <;> congr 1 <;>
        exact Finset.sum_congr rfl fun i _ => by ring

theorem lip {e : ℝ} (hx : |x| ≤ 1) {f g : Fin d → ℝ} (h : ∀ i, |f i - g i| ≤ e) :
        |G.apply x f - G.apply x g| ≤ 400 * e := by
    have d0 : 0 < (d:ℝ) := by exact_mod_cast G.size.1
    have e0 := (abs_nonneg _).trans (h ⟨0,G.size.1⟩)
    rw [apply,apply,← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    refine le_trans (b := ∑ _ : Fin d, 2*e) (Finset.sum_le_sum fun j _ => ?_) ?_
    · rw [← sub_mul,abs_mul,← Finset.sum_sub_distrib]
      refine (mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hx _)).trans
          ((Finset.abs_sum_le_sum_abs _ _).trans ?_)
      refine le_trans (b := ∑ _ : Fin d, 2/(d:ℝ)*e) (Finset.sum_le_sum fun i _ => ?_) ?_
      · rw [← mul_sub,abs_mul]
        exact mul_le_mul (G.weight_le j i) (h i) (abs_nonneg _) (by positivity)
      simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
      exact le_of_eq (by field_simp)
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
    have b : (d:ℝ) ≤ 200 := by exact_mod_cast G.size.2
    nlinarith only [b,e0]

theorem product (ht : |x| ≤ 1) (i j : ℕ) :
        2 * mode x i * mode x j =
            mode x (i+j) + mode x (i-j+(j-i)) := by
    rw [← Real.cos_arccos (abs_le.mp ht).1 (abs_le.mp ht).2]
    simp only [refMode_cos,Nat.cast_add,add_mul,Real.cos_add]
    rcases le_total i j with h|h
    · rw [Nat.sub_eq_zero_of_le h,Nat.cast_zero,zero_mul,Real.cos_zero,Real.sin_zero,
          Nat.cast_sub h,sub_mul,Real.cos_sub]
      ring
    rw [Nat.sub_eq_zero_of_le h,Nat.cast_zero,zero_mul,Real.cos_zero,Real.sin_zero,
        Nat.cast_sub h,sub_mul,Real.cos_sub]
    ring

theorem gram (i j : Fin d) :
        |(∑ k, G.weight j k * mode (G.node k) i) -
            (if j = i then (1:ℝ) else 0)| ≤ 2e-48 := by
    have d0 : (1:ℝ) ≤ d := by exact_mod_cast G.size.1
    have d1 : (0:ℝ) < d := by linarith
    have e : (∑ k, 2 * mode (G.node k) j * mode (G.node k) i) =
            (∑ k, mode (G.node k) (j.val+i.val)) +
            ∑ k, mode (G.node k) (j.val-i.val+(i.val-j.val)) := by
        rw [← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun k _ => product (G.mem k) _ _
    by_cases a : j.val = 0
    · simp only [weight,a,if_true,mode,one_mul,div_mul_eq_mul_div,← Finset.sum_div]
      by_cases b : j = i
      · subst i
        norm_num [a,mode,d1.ne']
      rw [if_neg b,sub_zero,abs_div,abs_of_pos d1,div_le_iff₀ d1]
      have h := G.check i.val (by omega) (by omega)
      linarith
    simp only [weight,if_neg a,div_mul_eq_mul_div,← Finset.sum_div,e]
    have h := abs_le.mp (G.check (j.val+i.val) (by omega) (by omega))
    by_cases b : j = i
    · rw [if_pos b,show j.val-i.val+(i.val-j.val) = 0 by omega]
      simp only [mode,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,mul_one]
      rw [abs_le]
      constructor
      · rw [le_sub_iff_add_le,le_div_iff₀ d1]
        linarith
      rw [sub_le_iff_le_add,div_le_iff₀ d1]
      linarith
    have g := abs_le.mp (G.check (j.val-i.val+(i.val-j.val)) (by omega) (by omega))
    rw [if_neg b,sub_zero,abs_div,abs_of_pos d1,div_le_iff₀ d1,abs_le]
    constructor <;> linarith only [d0,h,g]

theorem mode_error (hx : |x| ≤ 1) {k : ℕ} (hk : k < d) :
        |G.apply x (fun i => mode (G.node i) k) - mode x k| ≤ 4e-46 := by
    let l : Fin d := ⟨k,hk⟩
    have t : mode x k = ∑ j : Fin d, (if j = l then (1:ℝ) else 0)*mode x j := by
        simp [ite_mul,l]
    rw [apply,t,← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    refine le_trans (b := ∑ _ : Fin d, (2e-48:ℝ)) (Finset.sum_le_sum fun j _ => ?_) ?_
    · rw [← sub_mul,abs_mul]
      exact (mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hx _)).trans (G.gram l j)
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
    linarith only [show (d:ℝ) ≤ 200 by exact_mod_cast G.size.2]

def envelope (q : ℝ) (j : ℕ) := q^j + (q⁻¹)^j

theorem envelope_step {q : ℝ} (hq : 1 < q) (j : ℕ) :
        envelope q (1+j) + envelope q (1-j+(j-1)) =
            (q+q⁻¹)*envelope q j := by
    have nz : q ≠ 0 := by linarith
    cases j with
    | zero => simp [envelope]; ring
    | succ j =>
        simp only [show 1+(j+1) = j+2 by omega,show 1-(j+1)+(j+1-1) = j by omega]
        unfold envelope
        rw [pow_succ _ (j+1),pow_succ _ (j+1),pow_succ,pow_succ _ j]
        field_simp
        ring

/- Multiplying a Chebyshev mode by the variable averages its neighbours.
The exponential envelope is an eigenfunction of that averaging, controlling
the contribution of high Taylor degrees to the interpolation error. -/
theorem weighted (hx : |x| ≤ 1) {q : ℝ} (hq : 1 < q) (k j : ℕ) :
        |G.apply x (fun i => G.node i ^ k * mode (G.node i) j) - x^k*mode x j| ≤
            4e-46 + 401 * ((q+q⁻¹)/2)^k * envelope q j / q^d := by
    have qp : 0 < q := by linarith
    induction k generalizing j with
    | zero =>
        simp only [pow_zero,one_mul,mul_one]
        by_cases h : j < d
        · exact (G.mode_error hx h).trans (le_add_of_nonneg_right
              (by unfold envelope; positivity))
        have b : |G.apply x (fun i => mode (G.node i) j)| ≤ 400 := by
            have t := G.lip (f := fun i => mode (G.node i) j) (g := fun _ => 0)
                (e := 1) hx (fun i => by simpa using abs_mode_le (G.mem i) j)
            simpa [apply] using t
        have e : q^d ≤ envelope q j := (pow_le_pow_right₀ hq.le (le_of_not_gt h)).trans
            (le_add_of_nonneg_right (by positivity))
        have s : 401 ≤ 401*envelope q j/q^d := by
            rw [le_div_iff₀ (by positivity)]
            exact mul_le_mul_of_nonneg_left e (by norm_num)
        refine (abs_sub _ _).trans ?_
        linarith only [b,abs_mode_le hx j,s]
    | succ k ih =>
        have e (t : ℝ) (ht : |t| ≤ 1) :
                t^(k+1) * mode t j =
                    0.5*(t^k*mode t (1+j)) + 0.5*(t^k*mode t (1-j+(j-1))) := by
            have v := product ht 1 j
            rw [mode] at v
            rw [pow_succ]
            linarith only [congrArg (fun a => t^k*a) v]
        rw [show (fun i => G.node i ^ (k+1) * mode (G.node i) j) = _ from
            funext fun i => e (G.node i) (G.mem i),linear,e x hx,abs_le]
        have a := abs_le.mp (ih (1+j))
        have b := abs_le.mp (ih (1-j+(j-1)))
        have c := congrArg (fun z => 401*((q+q⁻¹)/2)^k*z/q^d) (envelope_step hq j)
        rw [pow_succ]
        simp only [div_eq_mul_inv] at a b c ⊢
        constructor <;> linarith only [a,b,c]

theorem approximation {f : ℝ → ℝ} {F : ℂ → ℂ} {R q ε : ℝ}
        (hf : Disc f F R) (hr : 1 < R)
        (a : 1e10 * (R⁻¹)^156 * (1-R⁻¹)⁻¹ ≤ 1e-26)
        (hq : 1 < q) (hs : (q+q⁻¹)/2 ≤ R)
        (tol : 156*(4e-36 + 8.02e12/q^d) + 401*1e-26 ≤ ε) (hx : |x| ≤ 1) :
        |G.apply x (fun i => f (G.node i)) - f x| ≤ ε := by
    have qp : 0 < q := by linarith
    have rp : 0 < R := by linarith
    obtain ⟨c,k,t⟩ := taylor hf hr a
    let p (x : ℝ) := ∑ j ∈ Finset.range 156, c j * x^j
    have e : G.apply x (fun i => p (G.node i)) =
            ∑ j ∈ Finset.range 156, c j * G.apply x (fun i => (G.node i)^j) := by
        unfold p apply
        simp only [Finset.mul_sum,Finset.sum_mul]
        rw [Finset.sum_comm (s := Finset.range 156)]
        exact Finset.sum_congr rfl fun _ _ => by
            rw [Finset.sum_comm]
            exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => by ring
    have b : |G.apply x (fun i => p (G.node i)) - p x| ≤
            156*(4e-36 + 8.02e12/q^d) := by
        rw [e]
        unfold p
        rw [← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        refine le_trans (b := ∑ _ ∈ Finset.range 156, (4e-36 + 8.02e12/q^d))
            (Finset.sum_le_sum fun j _ => ?_) ?_
        · rw [← mul_sub,abs_mul]
          have g := G.weighted hx hq j 0
          simp only [mode,mul_one,envelope,pow_zero] at g
          refine (mul_le_mul (k j) g (abs_nonneg _) (by positivity)).trans ?_
          have u : (R⁻¹)^j ≤ 1 := pow_le_one₀ (by positivity) (inv_lt_one_of_one_lt₀ hr).le
          have v : (R⁻¹)^j * ((q+q⁻¹)/2)^j ≤ 1 := by
              rw [← mul_pow]
              exact pow_le_one₀ (by positivity) (by rwa [inv_mul_le_iff₀ rp,mul_one])
          have w := div_le_div_of_nonneg_right v (by positivity : 0 ≤ q^d)
          simp only [div_eq_mul_inv] at u w ⊢
          linarith only [u,w]
        simp only [Finset.sum_const,Finset.card_range,nsmul_eq_mul,Nat.cast_ofNat]
        exact le_rfl
    have g := G.lip (f := fun i => f (G.node i)) (g := fun i => p (G.node i)) hx
        (fun i => t _ (G.mem i))
    have v : |f x - p x| ≤ 1e-26 := t x hx
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp g,abs_le.mp b,abs_le.mp v,tol]

end Grid

variable {k : ℕ}

def tensor (G : Grid d) (H : Grid k) (a : Fin d → Fin k → ℝ) (l : Fin d) (r : Fin k) :=
    ∑ i, G.weight l i * ∑ j, H.weight r j * a i j

def cost (G : Grid d) (H : Grid k) (a : Fin d → Fin k → ℝ) :=
    ∑ l, ∑ r, |tensor G H a l r|

theorem cost_bound (G : Grid d) (H : Grid k) (a : Fin d → Fin k → ℝ) {y : ℝ}
        (hx : |x| ≤ 1) (hy : |y| ≤ 1) :
        |G.apply x (fun i => H.apply y (a i))| ≤ cost G H a := by
    have e (l : Fin d) : (∑ i, G.weight l i * H.apply y (a i)) =
            ∑ r, tensor G H a l r * mode y r := by
        simp only [Grid.apply,tensor,Finset.mul_sum,Finset.sum_mul]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ =>
            Finset.sum_congr rfl fun _ _ => by ring
    rw [Grid.apply,cost]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun l _ => ?_)
    rw [abs_mul]
    refine (mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hx _)).trans ?_
    rw [e]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun r _ => ?_)
    rw [abs_mul]
    exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hy _)

structure Rule (d : ℕ) (R ε : ℝ) extends Grid d where
    large : 1 < R
    tail : 1e10 * (R⁻¹)^156 * (1-R⁻¹)⁻¹ ≤ 1e-26
    q : ℝ
    pos : 1 < q
    speed : (q+q⁻¹)/2 ≤ R
    tol : 156*(4e-36 + 8.02e12/q^d) + 401*1e-26 ≤ ε

def samples (A : Fin (n+1) → Data.Row m) (D : ℤ) (u : ℝ) (i : Fin (n+1))
        (G : Grid d) (H : Grid k) (l : Fin d) (r : Fin k) :=
    Data.profile A D i (u * G.node l) (H.node r)

theorem uniform {u R y : ℝ} (hd : 0 < D) (hv : Valid D A) (h : Good B D A)
        (hb : 4 ≤ B) (i : Fin (n+1)) (hu : |u| ≤ 1) (hr : 4 * |u| * R ≤ B)
        (G : Rule d R 5e-16) (H : Rule k 4 2e-18) (a : Fin d → Fin k → ℝ)
        (check : ∀ l r, |a l r - samples A D u i G.toGrid H.toGrid l r| ≤ 1e-20)
        (hx : |x| ≤ 1) (hy : |y| ≤ 1) :
        |Data.profile A D i (u*x) y| ≤ cost G.toGrid H.toGrid a + 3e-15 := by
    have p := G.toGrid.approximation (phase hd hv h i hu hr hy) G.large G.tail
        G.pos G.speed G.tol hx
    have q (l : Fin d) :
            |H.toGrid.apply y (a l) - Data.profile A D i (u*G.node l) y| ≤ 6e-18 := by
        have hl : |u*G.node l| ≤ 1 := by
            rw [abs_mul]
            exact mul_le_one₀ hu (abs_nonneg _) (G.mem l)
        have r := H.toGrid.approximation (position hd hv h hb i hl) H.large H.tail
            H.pos H.speed H.tol hy
        have t := H.toGrid.lip (f := a l)
            (g := fun j => Data.profile A D i (u*G.node l) (H.node j)) hy (check l)
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp t,abs_le.mp r]
    have v := G.toGrid.lip (f := fun l => H.toGrid.apply y (a l))
        (g := fun l => Data.profile A D i (u*G.node l) y) hx q
    have c := cost_bound G.toGrid H.toGrid a hx hy
    rw [abs_le]
    constructor <;> linarith only [abs_le.mp p,abs_le.mp v,abs_le.mp c]

namespace Cosine

def S : ℤ := 10^80
def val (a : ℤ) := (a:ℝ)/S
def twice (a b : ℤ) : ℤ := 2*a*b/S

def modes (u : ℤ) : ℕ → ℕ → ℤ × ℤ
    | 0,_ => (S,u)
    | k+1,j =>
        let p := modes u k (j/2)
        let mid := twice p.1 p.2 - u
        if j%2 = 0 then (twice p.1 p.1 - S,mid) else (mid,twice p.2 p.2 - S)

def eval (u : ℤ) (j : ℕ) := (modes u 9 j).1

theorem pos : (0:ℝ) < S := by norm_num [S]
theorem unit : val S = 1 := div_self pos.ne'
theorem sub (a b : ℤ) : val (a-b) = val a - val b := by rw [val,val,val,Int.cast_sub,sub_div]

theorem rounded (a : ℤ) {b : ℤ} (hb : 0 < b) :
        |((a/b:ℤ):ℝ) - (a:ℝ)/b| ≤ 1 := by
    have b0 : (0:ℝ) < b := by exact_mod_cast hb
    have l : ((a/b:ℤ):ℝ)*b ≤ a := by exact_mod_cast Int.ediv_mul_le a hb.ne'
    have u : (a:ℝ) ≤ ((a/b:ℤ):ℝ)*b + b := by
        have k := Int.emod_add_mul_ediv a b
        have m := Int.emod_lt_of_pos a hb
        rw [mul_comm b] at k
        exact_mod_cast (show a ≤ a / b * b + b by omega)
    rw [abs_le]
    constructor
    · rw [le_sub_comm,div_le_iff₀ b0]
      linarith
    rw [sub_le_comm,le_div_iff₀ b0]
    linarith

theorem twice_bound {a b : ℤ} {x y e : ℝ} (hx : |x| ≤ 1) (hy : |y| ≤ 1)
        (ha : |val a - x| ≤ e) (hb : |val b - y| ≤ e) (he : e ≤ 1) :
        |val (twice a b) - 2*x*y| ≤ 1e-80 + 6*e := by
    have w : |val (twice a b) - 2*val a*val b| ≤ 1e-80 := by
        have t := div_le_div_of_nonneg_right
            (rounded (2*a*b) (by norm_num [S] : 0 < S)) pos.le
        rw [← abs_of_pos pos,← abs_div,abs_of_pos pos,sub_div] at t
        have q : (((2*a*b:ℤ):ℝ) / S) / S = 2*val a*val b := by
            unfold val
            push_cast
            ring
        rw [q] at t
        exact t.trans (by norm_num [S])
    have u : |val b| ≤ 2 := by linarith only [hy,hb,he,abs_sub_abs_le_abs_sub (val b) y]
    have m := mul_le_mul ha u (abs_nonneg _) ((abs_nonneg _).trans ha)
    have n := mul_le_mul hx hb (abs_nonneg _) (by norm_num)
    rw [← abs_mul,abs_le] at m n
    rw [abs_le]
    constructor <;> linarith only [m,n,abs_le.mp w]

theorem modes_spec (u : ℤ) {x ε : ℝ} (h : |x| ≤ 1) (hε : 1e-80 ≤ ε) (uε : ε ≤ 1e-74)
        (bε : |val u-x| ≤ ε) (k : ℕ) (hk : k ≤ 9) (j : ℕ)
        (hj : j < 2^k) :
        |val (modes u k j).1 - mode x j| ≤ 10^k*ε ∧
        |val (modes u k j).2 - mode x (j+1)| ≤ 10^k*ε := by
    induction k generalizing j with
    | zero =>
        have : j = 0 := by simpa using hj
        simpa [this,modes,mode,unit] using And.intro ((abs_nonneg _).trans bε) bε
    | succ k ih =>
        have p : j/2 < 2^k := by rw [pow_succ] at hj; omega
        obtain ⟨a,b⟩ := ih (by omega) _ p
        have e : 10^k*ε ≤ 1 := by
            have t := pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 10) (by omega : k ≤ 9)
            exact (mul_le_mul t uε (by linarith only [hε]) (by norm_num)).trans (by norm_num)
        let n := j/2
        have l := abs_mode_le h n
        have r := abs_mode_le h (n+1)
        have A := abs_le.mp (twice_bound l l a a e)
        have C := abs_le.mp (twice_bound r r b b e)
        have M := abs_le.mp (twice_bound l r a b e)
        have u0 := Grid.product h n n
        have u1 := Grid.product h n (n+1)
        have u2 := Grid.product h (n+1) (n+1)
        rw [show n-n+(n-n) = 0 by omega,mode] at u0
        rw [show n-(n+1)+(n+1-n) = 1 by omega,mode] at u1
        rw [show n+1-(n+1)+(n+1-(n+1)) = 0 by omega,mode] at u2
        have w : ε ≤ 10^k * ε := le_mul_of_one_le_left (by linarith only [hε])
            (one_le_pow₀ (by norm_num))
        rw [modes,pow_succ]
        split
        · rename_i h0
          simp only [sub,unit,abs_le]
          rw [show n+n = j by unfold n; omega] at u0
          rw [show n+(n+1) = j+1 by unfold n; omega] at u1
          constructor <;> constructor <;> linarith only [A,M,u0,u1,w,hε,abs_le.mp bε]
        rename_i h0
        simp only [sub,unit,abs_le]
        rw [show n+(n+1) = j by unfold n; omega] at u1
        rw [show n+1+(n+1) = j+1 by unfold n; omega] at u2
        constructor <;> constructor <;> linarith only [M,C,u1,u2,w,hε,abs_le.mp bε]

theorem eval_spec (u : ℤ) (h : |val u| ≤ 1) {j : ℕ} (hj : j < 512) :
        |val (eval u j) - mode (val u) j| ≤ 1e-71 :=
    (modes_spec u h (le_refl 1e-80) (by norm_num) (by norm_num) 9 le_rfl j hj).1.trans (by norm_num)

def Check (u : Fin d → ℤ) : Prop :=
    (∀ i, |val (u i)| ≤ 1) ∧ ∀ j : ℕ, 0 < j → j < 2*d →
        |∑ i, mode (val (u i)) j| ≤ (d:ℝ)^2 * 1e-53

theorem seed {u : Fin d → ℤ} (hd : 0 < d ∧ d ≤ 200) (h : ∀ i, |u i| ≤ S)
        (hm : ∀ j : Fin (2*d), j.val ≠ 0 → |∑ i, eval (u i) j| ≤ 10^26) : Check u := by
    have mem (i) : |val (u i)| ≤ 1 := by
        rw [val,abs_div,abs_of_pos pos,div_le_one pos]
        exact_mod_cast h i
    refine ⟨mem,fun j hj bj => ?_⟩
    have e : |∑ i, val (eval (u i) j)| ≤ 1e-54 := by
        simp only [val,← Finset.sum_div,← Int.cast_sum,abs_div,abs_of_pos pos,
            div_le_iff₀ pos]
        have v : |((∑ i, eval (u i) j:ℤ):ℝ)| ≤ 10^26 := by
            exact_mod_cast hm ⟨j,bj⟩ hj.ne'
        exact v.trans (by norm_num [S])
    have v : |(∑ i, val (eval (u i) j)) - ∑ i, mode (val (u i)) j| ≤ 2e-69 := by
        rw [← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        refine le_trans (b := ∑ _ : Fin d, (1e-71:ℝ)) (Finset.sum_le_sum fun i _ => ?_) ?_
        · exact eval_spec _ (mem i) (by omega)
        simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
        linarith only [show (d:ℝ) ≤ 200 by exact_mod_cast hd.2]
    have p : (1:ℝ) ≤ d := by exact_mod_cast hd.1
    rw [abs_le]
    constructor <;> nlinarith only [abs_le.mp v,abs_le.mp e,p]

/- T₂ sends the positive half of the doubled grid to the entire parent
grid. The negative half cancels odd modes. Thus only the small seed grids
need a direct moment computation. -/
def paired (v : Fin d → ℤ) := Fin.append v (-v)

theorem lift_check {u v : Fin d → ℤ} (hd : 0 < d ∧ d ≤ 100) (h : Check u)
        (t : ∀ i, |v i| ≤ S ∧ |2*(v i)^2 - S^2 - u i*S| ≤ 10^85) :
        Check (paired v) := by
    have b (i) : |val (v i)| ≤ 1 := by
        rw [val,abs_div,abs_of_pos pos,div_le_one pos]
        exact_mod_cast (t i).1
    have neg (a : ℤ) : val (-a) = -val a := by rw [val,val,Int.cast_neg,neg_div]
    constructor
    · intro i
      refine Fin.addCases ?_ ?_ i
      · intro r
        rw [paired,Fin.append_left]
        exact b r
      intro r
      rw [paired,Fin.append_right,Pi.neg_apply,neg,abs_neg]
      exact b r
    intro j hj bj
    rw [Fin.sum_univ_add]
    simp only [paired,Fin.append_left,Fin.append_right,Pi.neg_apply,neg,
        CalLinksBands.mode_neg,← Finset.mul_sum]
    rcases Nat.even_or_odd j with ⟨k,hk⟩|⟨k,hk⟩
    · rw [hk,← two_mul,pow_mul]
      norm_num
      have a := h.2 k (by omega) (by omega)
      have r (i) : |mode (val (v i)) (2*k) - mode (val (u i)) k| ≤ 2e-65 := by
          let x := val (v i)
          let y := 2*x^2-1
          have m : x = Real.cos (Real.arccos x) :=
              (Real.cos_arccos (abs_le.mp (b i)).1 (abs_le.mp (b i)).2).symm
          have w : y = Real.cos (2*Real.arccos x) := by
              rw [Real.cos_two_mul,← m]
          have p : mode x (2*k) = mode y k := by
              rw [w,refMode_cos]
              conv_lhs => rw [m,refMode_cos]
              push_cast
              ring_nf
          have e : |val (u i) - y| ≤ 1e-74 := by
              have q : |2*((v i):ℝ)^2 - (S:ℝ)^2 - (u i:ℝ)*S| ≤ 10^85 := by
                  exact_mod_cast (t i).2
              rw [abs_sub_comm,show y-val (u i) =
                  (2*((v i):ℝ)^2 - (S:ℝ)^2 - (u i:ℝ)*S) / (S:ℝ)^2 by
                      unfold y x val
                      field_simp [pos.ne'],abs_div,abs_of_pos (pow_pos pos _)]
              exact (div_le_div_of_nonneg_right q (sq_nonneg _)).trans (by norm_num [S])
          have z : |y| ≤ 1 := by rw [w]; exact Real.abs_cos_le_one _
          have v₁ := (modes_spec (u i) z (by norm_num) le_rfl e 9 le_rfl k (by
              norm_num; omega)).1
          have v₂ := eval_spec _ (h.1 i) (by omega : k < 512)
          rw [p,abs_le]
          unfold eval at v₂
          constructor <;> linarith only [abs_le.mp v₁,abs_le.mp v₂]
      have e := (Finset.abs_sum_le_sum_abs _ (Finset.univ : Finset (Fin d))).trans
          (Finset.sum_le_sum fun i _ => r i)
      rw [Finset.sum_sub_distrib] at e
      simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at e
      have d0 : (1:ℝ) ≤ d := by exact_mod_cast hd.1
      rw [abs_le]
      constructor <;> nlinarith only [abs_le.mp a,abs_le.mp e,d0]
    rw [hk,pow_succ,pow_mul]
    norm_num

def grid {u : Fin d → ℤ} (hd : 0 < d ∧ d ≤ 200) (h : Check u) : Grid d where
    node i := val (u i)
    size := hd
    mem := h.1
    check j hj bj := by
        have p : (d:ℝ) ≤ 200 := by exact_mod_cast hd.2
        exact (h.2 j hj bj).trans ((mul_le_mul_of_nonneg_right
            (pow_le_pow_left₀ (by positivity) p 2) (by norm_num)).trans (by norm_num))

def factor (j : ℕ) : ℤ := if j = 0 then 1 else 2
def entry (u : Fin d → ℤ) (j i : Fin d) := factor j.val * eval (u i) j
def transform (u : Fin d → ℤ) (a : Fin d → ℤ) (j : Fin d) :=
    ∑ i, entry u j i * a i

def costInt (u : Fin d → ℤ) (v : Fin k → ℤ) (a : Fin d → Fin k → ℤ) :=
    ∑ j, ∑ r, |transform u (fun i => transform v (a i) r) j|

theorem weight_error {u : Fin d → ℤ} {hd : 0 < d ∧ d ≤ 200} (h : Check u)
        (j i : Fin d) :
        |val (entry u j i) / d - (grid hd h).weight j i| ≤ 2e-71 := by
    have k : j.val < 512 := by omega
    have v := eval_spec _ ((grid hd h).mem i) k
    have p : (1:ℝ) ≤ d := by exact_mod_cast hd.1
    have t : (0:ℝ) < d := by linarith
    rw [Grid.weight,← sub_div,abs_div,abs_of_pos t,div_le_iff₀ t]
    have r : val (entry u j i) = (factor j.val:ℝ) * val (eval (u i) j) := by
        rw [entry,val,val,Int.cast_mul,mul_div_assoc]
    rw [r]
    change |val (eval (u i) j) - mode (val (u i)) j| ≤ _ at v
    simp only [grid,factor]
    split <;> push_cast <;> rw [abs_le] <;> constructor <;> linarith only [abs_le.mp v,p]

theorem sum_error {u : Fin d → ℤ} {hd : 0 < d ∧ d ≤ 200} (h : Check u)
        {b : Fin d → ℝ} {a : Fin d → ℤ} {q K e : ℝ}
        (cap : ∀ i, |b i| ≤ K) (acc : ∀ i, |(a i:ℝ)/q - b i| ≤ e) (j : Fin d) :
        |(transform u a j:ℝ)/(S*d*q) - ∑ i, (grid hd h).weight j i * b i| ≤
            200 * (2e-71*K + 3*e) := by
    have p : (1:ℝ) ≤ d := by exact_mod_cast hd.1
    have m : (0:ℝ) < d := by linarith
    have w := (grid hd h).weight_le j
    have he := (abs_nonneg _).trans (acc ⟨0,hd.1⟩)
    have hk := (abs_nonneg _).trans (cap ⟨0,hd.1⟩)
    rw [transform,Int.cast_sum,Finset.sum_div,← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    refine le_trans (b := ∑ _ : Fin d, (2e-71 * K + 3*e))
        (Finset.sum_le_sum fun i _ => ?_) ?_
    · let y := val (entry u j i) / d
      have r : |y - (grid hd h).weight j i| ≤ 2e-71 := weight_error h j i
      have c : |y| ≤ 3 := by
          have v := w i
          rw [le_div_iff₀ m] at v
          have f : |(grid hd h).weight j i| ≤ 2 := by
              nlinarith only [v,p,abs_nonneg ((grid hd h).weight j i)]
          linarith only [f,abs_sub_abs_le_abs_sub y ((grid hd h).weight j i),r]
      rw [Int.cast_mul, ← div_mul_div_comm,← div_div]
      change |y * _ - _| ≤ _
      rw [show y*((a i:ℝ)/q) - (grid hd h).weight j i * b i =
          (y-(grid hd h).weight j i)*b i + y*((a i:ℝ)/q-b i) by ring]
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul,abs_mul]
      exact add_le_add (mul_le_mul r (cap i) (abs_nonneg _) (by norm_num))
          (mul_le_mul c (acc i) (abs_nonneg _) (by norm_num))
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast hd.2) (by positivity)

def U : ℤ := 10^35

def sizeTest (u : Fin d → ℤ) (v : Fin k → ℤ) (a : Fin d → Fin k → ℤ) (L : ℤ) : Prop :=
    (∀ i j, |a i j| ≤ U) ∧ costInt u v a * 10^18 ≤ L*(S*d*(S*k*U))

instance (u : Fin d → ℤ) (v : Fin k → ℤ) (a : Fin d → Fin k → ℤ) (L : ℤ) :
        Decidable (sizeTest u v a L) := by unfold sizeTest; infer_instance

theorem size_sound {u : Fin d → ℤ} {v : Fin k → ℤ} {a : Fin d → Fin k → ℤ}
        {L : ℤ} {hd : 0 < d ∧ d ≤ 200} {hk : 0 < k ∧ k ≤ 200}
        (gu : Check u) (gv : Check v) (h : sizeTest u v a L) :
        cost (grid hd gu) (grid hk gv) (fun i j => (a i j:ℝ)/U) ≤ L/1e18 + 1e-55 := by
    let f (i : Fin d) (j : Fin k) := (a i j:ℝ)/U
    let t (r : Fin k) (i : Fin d) := ∑ j, (grid hk gv).weight r j * f i j
    have p : (0:ℝ) < U := by norm_num [U]
    have b (i j) : |f i j| ≤ 1 := by
        rw [show f i j = (a i j:ℝ)/U from rfl,abs_div,abs_of_pos p,div_le_one p]
        exact_mod_cast h.1 i j
    have t1 (r i) : |t r i| ≤ 400 := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        refine le_trans (b := ∑ _ : Fin k, (2:ℝ)) (Finset.sum_le_sum fun j _ => ?_) ?_
        · rw [abs_mul]
          refine (mul_le_of_le_one_right (abs_nonneg _) (b i j)).trans
              (((grid hk gv).weight_le _ _).trans ?_)
          rw [div_le_iff₀ (by exact_mod_cast hk.1 : (0:ℝ) < k)]
          linarith only [show (1:ℝ) ≤ k by exact_mod_cast hk.1]
        simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
        linarith only [show (k:ℝ) ≤ 200 by exact_mod_cast hk.2]
    let Z := (S:ℝ)*d*(S*k*(U:ℝ))
    have z0 : 0 < Z := by
        have := pos
        have := hd.1
        have := hk.1
        unfold Z
        positivity
    have err (l : Fin d) (r : Fin k) :
            |(transform u (fun i => transform v (a i) r) l : ℝ)/Z -
                tensor (grid hd gu) (grid hk gv) f l r| ≤ 1e-62 := by
        have w (i) : |(transform v (a i) r : ℝ)/(S*k*(U:ℝ)) - t r i| ≤ 4e-69 :=
            (sum_error (hd := hk) (a := a i) (q := U) (e := 0) gv (b i)
                (fun j => by simp [f]) r).trans (by norm_num)
        exact (sum_error (hd := hd) gu (t1 r) w l).trans (by norm_num)
    have e : (costInt u v a:ℝ) * 10^18 ≤ (L:ℝ)*Z := by
        unfold Z
        exact_mod_cast h.2
    have g : (costInt u v a:ℝ)/Z ≤ L/1e18 := by
        rw [div_le_div_iff₀ z0 (by norm_num)]
        norm_num at e ⊢
        exact e
    unfold cost
    refine le_trans (b := ∑ i : Fin d, ∑ j : Fin k,
        (|((transform u (fun l => transform v (a l) j) i:ℤ):ℝ)|/Z+1e-62))
        (Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_) ?_
    · rw [← abs_of_pos z0,← abs_div]
      have w := err i j
      rw [abs_sub_comm] at w
      exact sub_le_iff_le_add'.mp ((abs_sub_abs_le_abs_sub _ _).trans w)
    simp only [Finset.sum_add_distrib,← Finset.sum_div,Finset.sum_const,Finset.card_univ,
        Fintype.card_fin,nsmul_eq_mul]
    rw [costInt,Int.cast_sum] at g
    simp only [Int.cast_sum,Int.cast_abs] at g
    have c := Nat.mul_le_mul hd.2 hk.2
    have u0 : (d:ℝ)*k ≤ 200*200 := by exact_mod_cast c
    linarith only [u0,g]

def nodes39 (i : Fin 39) : ℤ :=
    let a : List ℤ :=
        [99918899817156963770090694663906795554859916767167066116207860848161924181286293,
        99270887409805399280075164949252017934367563297016685577099756051186744621396290,
        97979065204226770147063198527382558739750484438940936191539466634792026049218233,
        96051811163137229843997160395111343694042305397432144142274225416415715082784961,
        93501624268541482343978459983783072905051746957843187069638027009183054288001197,
        90345043461038227501585025867543257879952252604105698842006789485142334629083154,
        86602540378443864676372317075293618347140262690519031402790348972596650845439995,
        82298386589365639457961742343938199065506769308757380582700272457163570015031433,
        77460496182765458306955478116091435052755829215748186621000325160255961028086565,
        72120244734381453129121787769090154173725003123601542806758253550232558797709771,
        66312265824079520237678549266676627952476410704410618818078632971572621298488471,
        60074226423797891691706987434498377067067547937057264611189124973400245013009567,
        53446582612780109204489161150596317799086330233920168420805392346495152774130662,
        46472317204376854565601533513310477755773586533246897695402468501666771407155633,
        39196660986007507588368177514753640867300015359959420965910631077786499608386710,
        31666799380147249909384649260705930787274073734530317373460833663219404750729767,
        23931566428755776714875372626021189520317302273830601335515971866183156285075185,
        16041128085776024037022981867691637852295917742095000448637701848927093259914627,
        8046656871672588043623283523605058814445483295348318259306517027978764614051714,
      0,
        -8046656871672588043623283523605058814445483295348318259306517027978764614051725,
        -16041128085776024037022981867691637852295917742095000448637701848927093259914625,
        -23931566428755776714875372626021189520317302273830601335515971866183156285075190,
        -31666799380147249909384649260705930787274073734530317373460833663219404750729763,
        -39196660986007507588368177514753640867300015359959420965910631077786499608386717,
        -46472317204376854565601533513310477755773586533246897695402468501666771407155631,
        -53446582612780109204489161150596317799086330233920168420805392346495152774130661,
        -60074226423797891691706987434498377067067547937057264611189124973400245013009576,
        -66312265824079520237678549266676627952476410704410618818078632971572621298488470,
        -72120244734381453129121787769090154173725003123601542806758253550232558797709776,
        -77460496182765458306955478116091435052755829215748186621000325160255961028086572,
        -82298386589365639457961742343938199065506769308757380582700272457163570015031428,
        -86602540378443864676372317075293618347140262690519031402790348972596650845440003,
        -90345043461038227501585025867543257879952252604105698842006789485142334629083153,
        -93501624268541482343978459983783072905051746957843187069638027009183054288001196,
        -96051811163137229843997160395111343694042305397432144142274225416415715082784964,
        -97979065204226770147063198527382558739750484438940936191539466634792026049218234,
        -99270887409805399280075164949252017934367563297016685577099756051186744621396292,
        -99918899817156963770090694663906795554859916767167066116207860848161924181286294]
    a.get ⟨i.val,i.isLt⟩

set_option maxRecDepth 16000 in
set_option maxHeartbeats 50000000 in
theorem good39 : Check nodes39 :=
    seed (by decide) (by decide +kernel) (by decide +kernel)

def nodes12 (i : Fin 12) : ℤ :=
    let a : List ℤ :=
        [99144486137381041114455752692856287127773827444810227145877460352892206840508253,
        92387953251128675612818318939678828682241662586364248611509773128053500750110236,
        79335334029123516457977696150129927662867592105191023422448078294540218227127873,
        60876142900872063941609754289816400451639371196247523002497396790137603444499284,
        38268343236508977172845998403039886676134456248562704143380063562754603396008969,
        13052619222005159154840622789548901019374070481173225189061694833513282522982363,
        -13052619222005159154840622789548901019374070481173225189061694833513282522982363,
        -38268343236508977172845998403039886676134456248562704143380063562754603396008969,
        -60876142900872063941609754289816400451639371196247523002497396790137603444499284,
        -79335334029123516457977696150129927662867592105191023422448078294540218227127873,
        -92387953251128675612818318939678828682241662586364248611509773128053500750110236,
        -99144486137381041114455752692856287127773827444810227145877460352892206840508253]
    a.get ⟨i.val,i.isLt⟩

set_option maxRecDepth 16000 in
set_option maxHeartbeats 50000000 in
theorem good12 : Check nodes12 :=
    seed (by decide) (by decide +kernel) (by decide +kernel)

def nodes8 (i : Fin 8) : ℤ :=
    let a : List ℤ :=
        [98078528040323044912618223613423903697393373089333609500291608854530651354960531,
        83146961230254523707878837761790575673856081198724996344612459022763792014464255,
        55557023301960222474283081394853287437493719075480404592415352820294924757747976,
        19509032201612826784828486847702224092769161775195480775450208949476331878592448,
        -19509032201612826784828486847702224092769161775195480775450208949476331878592477,
        -55557023301960222474283081394853287437493719075480404592415352820294924757748006,
        -83146961230254523707878837761790575673856081198724996344612459022763792014464241,
        -98078528040323044912618223613423903697393373089333609500291608854530651354960508]
    a.get ⟨i.val,i.isLt⟩

set_option maxRecDepth 16000 in
set_option maxHeartbeats 50000000 in
theorem good8 : Check nodes8 :=
    seed (by decide) (by decide +kernel) (by decide +kernel)

def roots16 (i : Fin 8) : ℤ :=
    let a : List ℤ :=
        [99518472667219688624483695310947992157547486872985706183361296578489016689458659,
        95694033573220886493579788698026996948284920563003726130120719988416014536816087,
        88192126434835502971275686366038834950844262067472798063253861671206664704500340,
        77301045336273696081090660975846980097104129290080960935640289668795060530598726,
        63439328416364549821517161322549337067568709484172160643382471869668672612354831,
        47139673682599764855638762590525437765746031893248062140161403100883522166516175,
        29028467725446236763619237581739527469147627832415111142066711312539289829945738,
        9801714032956060199419556388864184586113667316750056725726497980938730278908749]
    a.get ⟨i.val,i.isLt⟩

def nodes16 := paired roots16

theorem good16 : Check nodes16 :=
    lift_check (by decide) good8 (v := roots16) (by decide +kernel)

def roots32 (i : Fin 16) : ℤ :=
    let a : List ℤ :=
        [99879545620517239271477160475910069444320361470461179434281707368560990595215741,
        98917650996478097345167373801624306398368953333690740101915036448498723986223412,
        97003125319454399260398420728610025145686596224807410098349745067991123925932765,
        94154406518302077841250940259950235718558979582518286754682587896999712036304968,
        90398929312344333158620029723053704871013202505060804966467357599586544056631921,
        85772861000027206990226998428477013704249079943373401860471854234951908732946444,
        80320753148064490980667651296314192387956942717046083497650465434577405334801530,
        74095112535495909117561689749516272972895530930909004573641204384668253556395974,
        4906767432741801425495497694268265831474536302575292021012255326916593956396049,
        14673047445536175165885012964671781970621531652939206689739387689231716768677575,
        24298017990326388994827416207747111832099078328383212604232084179469816639588714,
        33688985339222005068925321261914757047776677967122228405153094215235929335981044,
        42755509343028209432096685688879853430457862934245863936484720465184382490985198,
        51410274419322172659369383896881577260804912041621780428793645398603792727422011,
        59569930449243334346703652882996988951192633843750478689779473451297389362872569,
        67155895484701840062537685042742180322875063219979449888321307310946491187900143]
    a.get ⟨i.val,i.isLt⟩

def nodes32 := paired roots32

theorem good32 : Check nodes32 :=
    lift_check (by decide) good16 (v := roots32) (by decide +kernel)

def roots64 (i : Fin 32) : ℤ :=
    let a : List ℤ :=
        [99969881869620422011576564966617219685006108125772962464412378792638166875471477,
        99729045667869021613559714018256782117168867916622137320757852405054268088416421,
        99247953459870999815676725166111782001082065463415954649070927805136666982655839,
        98527764238894124477401843317854778716012915581281487444425342590358946013183639,
        97570213003852854446039576641952797164401226579204316541318486014973883408194908,
        96377606579543986668646435550783515366308384882663270430891604140115479473866507,
        94952818059303666719593607418934502825222415383241085244397096539739320837072344,
        93299279883473888771166025554330249829501552051229504889231477127666844267032030,
        72424708295146692094106924329055316748309300480043688016507137877408842711143547,
        75720884650648454757546405360578447304043371573161685005551176897363189852004249,
        78834642762660626200916470535968928265649313714964865069489173806825961427398405,
        81758481315158369650492088413063380947104251756691409415894570117345698547891010,
        84485356524970707325957120510495709771978598138910862666262101433853717869207474,
        87008699110871141865229240448384884391082778952982548710939382285393618128184162,
        89322430119551532034241644749339797800062558899887278960793346151800058804059751,
        91420975570353065463501482939357740104469111568217700135656624105913049755189467,
        2454122852291228803173452945928292506546611923945147757675677378849294813739467,
        7356456359966742352946562157523432181329926567788724420916920015251494652499028,
        12241067519921619849870447415094578757522360908510724857731870240635101948722569,
        17096188876030122636364235720826353196632905914459100125968945577341029290762878,
        21910124015686979722773754749735779884836079670559210850262463290981124358235510,
        26671275747489838632528651511643639404211698835615620819890243450802128312314188,
        31368174039889147665647884599410030999337750945654678519328473880333981373446792,
        35989503653498814877510457232675642020231742112902584976301007787564013895227032,
        68954054473706692461673062995748470284553684427912322586182039249781604572887796,
        65317284295377676408420301365630541507686002371416054751330365827981740674527994,
        61523159058062684548491356341398427765943000776442422745446092980062156929031918,
        57580819141784530074597245381573084177600845531409660220298892624423678852276702,
        53499761988709721066307690463701791556026569217190026845567385102068314125983373,
        49289819222978403687302668875880926823968730654836358111143187448638258674279220,
        44961132965460660004629457942422707588318704837785726236557788122419047573623056,
        40524131400498987090848130550505246651194775410508901380582898933943110233511353]
    a.get ⟨i.val,i.isLt⟩

def nodes64 := paired roots64

theorem good64 : Check nodes64 :=
    lift_check (by decide) good32 (v := roots64) (by decide +kernel)

def startRule : Rule 64 1.75 5e-16 :=
    ⟨grid (by decide) good64,by norm_num,by norm_num,3,by norm_num,by norm_num,by norm_num⟩

def fixedRule : Rule 16 48 5e-16 :=
    ⟨grid (by decide) good16,by norm_num,by norm_num,80,by norm_num,by norm_num,by norm_num⟩

def finalRule : Rule 12 1200 5e-16 :=
    ⟨grid (by decide) good12,by norm_num,by norm_num,1000,by norm_num,by norm_num,by norm_num⟩

def spaceRule : Rule 39 4 2e-18 :=
    ⟨grid (by decide) good39,by norm_num,by norm_num,7,by norm_num,by norm_num,by norm_num⟩

end Cosine
end Interpolate

namespace Numeric

set_option exponentiation.threshold 8192

open CoreStartBase.Source.Fixed (spos sreal val_nonneg val_le decay_spec
    decay sqr sqr_le sqr_error trunc_mul)
open Source (nodes weight weightAt abscissa massAt amount predict)
open Real (exp)
variable {m : ℕ}

open CoreStartBase.Source.Fixed renaming scale → scale512, value → value512

private theorem mul_error {a b x y s t e f : ℝ} (ha : |a| ≤ s) (hy : |y| ≤ t)
        (u : |a-x| ≤ e) (v : |b-y| ≤ f) : |a*b-x*y| ≤ s*f + e*t := by
    rw [show a*b-x*y = a*(b-y) + (a-x)*y by ring]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul]
    exact add_le_add (mul_le_mul ha v (abs_nonneg _) ((abs_nonneg _).trans ha))
        (mul_le_mul u hy (abs_nonneg _) ((abs_nonneg _).trans u))

private theorem chain {x y z a b : ℝ} (u : |x-y| ≤ a) (v : |y-z| ≤ b) :
        |x-z| ≤ a+b := (abs_sub_le _ _ _).trans (add_le_add u v)

private def cheb (a b : ℤ) : List ℤ → ℤ → ℤ → ℤ
    | [], _, _ => 0
    | c :: cs, x, y => c*x*b^(cs.length+1) + cheb a b cs y (2*a*y-b^2*x)

private theorem cheb_eq (a b : ℤ) (hb : 0 < b) {m : ℕ} (c : Fin m → ℤ)
        (x y : ℤ) (k : ℕ) (v : ℝ)
        (hx : (x:ℝ) = v * Reference.mode (a/(b:ℝ)) k)
        (hy : (y:ℝ) = v * b * Reference.mode (a/(b:ℝ)) (k+1)) :
        (cheb a b (List.ofFn c) x y : ℝ) =
            v * (b:ℝ)^m * ∑ j, (c j : ℝ) * Reference.mode (a/(b:ℝ)) (k+j.val) := by
    induction m generalizing x y k v with
    | zero => simp [cheb]
    | succ m ih =>
        have p : (0:ℝ) < b := by exact_mod_cast hb
        have t : ((2*a*y-b^2*x : ℤ) : ℝ) =
                v * b * b * Reference.mode (a/(b:ℝ)) (k+2) := by
            rw [Reference.mode]
            push_cast
            rw [hx,hy]
            field_simp
        rw [List.ofFn_succ, cheb, List.length_ofFn, Int.cast_add,
            ih (fun i => c i.succ) y _ (k+1) (v*b) hy t, Fin.sum_univ_succ]
        push_cast
        simp only [Fin.val_zero, Fin.val_succ, Nat.add_zero, Nat.add_right_comm k 1,
            Nat.add_assoc]
        rw [hx, pow_succ]
        ring1

/-- Fractions here retain the common denominator of a whole Chebyshev expansion. -/
structure Fraction where
    num : ℤ
    den : ℤ
    pos : 0 < den

namespace Fraction

def real (x : Fraction) : ℝ := x.num / (x.den:ℝ)

theorem positive (x : Fraction) : (0:ℝ) < x.den := by exact_mod_cast x.pos

def neg (x : Fraction) : Fraction := ⟨-x.num,x.den,x.pos⟩

def sub (x y : Fraction) : Fraction :=
    ⟨x.num*y.den - y.num*x.den,x.den*y.den,mul_pos x.pos y.pos⟩

def times (x y : Fraction) : Fraction :=
    ⟨x.num*y.num,x.den*y.den,mul_pos x.pos y.pos⟩

def portion (x : Fraction) (k : ℕ) (h : 0 < k) : Fraction :=
    ⟨x.num,x.den*k,mul_pos x.pos (by exact_mod_cast h)⟩

theorem real_neg (x : Fraction) : x.neg.real = -x.real := by
    simp [real,neg,neg_div]

theorem real_sub (x y : Fraction) : (x.sub y).real = x.real - y.real := by
    simp only [sub,real,Int.cast_sub,Int.cast_mul]
    field_simp [x.positive.ne',y.positive.ne']

theorem real_times (x y : Fraction) : (x.times y).real = x.real * y.real := by
    simp only [times,real,Int.cast_mul,mul_div_mul_comm]

theorem real_portion (x : Fraction) (k : ℕ) (h : 0 < k) :
        (x.portion k h).real = x.real / k := by simp [real,portion,div_div]

def round (x : Fraction) (D : ℤ) := x.num*D/x.den

theorem round_error (x : Fraction) {D : ℤ} (hd : 0 < (D:ℝ)) :
        |((x.round D:ℤ):ℝ) / D - x.real| ≤ 1/D := by
    have e := div_le_div_of_nonneg_right
        (Interpolate.Cosine.rounded (x.num*D) x.pos) hd.le
    rw [← abs_of_pos hd,← abs_div,abs_of_pos hd,sub_div,Int.cast_mul,
        mul_div_right_comm, mul_div_cancel_right₀ _ hd.ne'] at e
    exact e

def polynomial (x : Fraction) (c : Fin m → ℤ) :=
    cheb x.num x.den (List.ofFn c) 1 x.num

theorem polynomial_eq (x : Fraction) (c : Fin m → ℤ) :
        (x.polynomial c:ℝ) =
            (x.den:ℝ)^m * ∑ j, (c j:ℝ)*Reference.mode x.real j := by
    have e := cheb_eq x.num x.den x.pos c 1 x.num 0 1 (by simp [Reference.mode])
        (by simp [Reference.mode]; field_simp [x.positive.ne'])
    simpa only [one_mul,zero_add] using e

end Fraction

structure Panel where
    den : ℤ
    positive : 0 < den
    a : ℤ
    b : ℤ
    c : Fin 16 → ℤ
    mirror : Bool

def panel (R : Data.Row m) (D : ℤ) (hd : 0 < D) (z : Fraction) : Panel :=
    ⟨D*z.den^(m+1),mul_pos hd (pow_pos z.pos _),z.polynomial R.a,z.polynomial R.b,
        fun j => z.polynomial (R.c j),R.mirror⟩

namespace Panel

def curve (P : Panel) : Curve :=
    ⟨P.a / (P.den:ℝ),P.b / (P.den:ℝ),fun j => P.c j / (P.den:ℝ),P.mirror⟩

theorem curve_eq (R : Data.Row m) (D : ℤ) (hd : 0 < D) (z : Fraction) :
        (panel R D hd z).curve = R.get D z.real := by
    have e (c : Coeff m) :
            (z.polynomial c:ℝ) / ((D*z.den^(m+1):ℤ):ℝ) = read D c z.real := by
        rw [Fraction.polynomial_eq,Int.cast_mul,Int.cast_pow,Data.read]
        field_simp [z.positive.ne']
    simp only [curve,panel,e,Row.get]

def base (P : Panel) : Fraction :=
    ⟨if P.mirror then -P.c 0 else P.c 0,P.den,P.positive⟩

def width (P : Panel) : Fraction :=
    ⟨P.b-P.a,2*P.den,mul_pos (by decide) P.positive⟩

def loc (P : Panel) (s : Fraction) : Fraction :=
    ⟨(P.a+P.b)*s.den+(P.b-P.a)*s.num,2*P.den*s.den,
        mul_pos (mul_pos (by decide) P.positive) s.pos⟩

def signal (P : Panel) (s : Fraction) : Fraction :=
    ⟨if P.mirror then -s.neg.polynomial P.c else s.polynomial P.c,
        P.den*s.den^16,mul_pos P.positive (pow_pos s.pos _)⟩

variable (P : Panel)

theorem base_eq : P.base.real = center P.curve := by
    simp only [center,curve,base,Fraction.real]
    split <;> simp [neg_div]

theorem width_eq : P.width.real = half P.curve := by
    simp only [width,curve,half,Fraction.real,Int.cast_sub,Int.cast_mul,Int.cast_ofNat]
    ring

theorem loc_eq (s : Fraction) : (P.loc s).real = point P.curve s.real := by
    simp only [loc,curve,point,half,Fraction.real,Int.cast_add,Int.cast_sub,
        Int.cast_mul,Int.cast_ofNat]
    field_simp [s.positive.ne',show (P.den:ℝ) ≠ 0 by exact_mod_cast P.positive.ne']

theorem signal_eq (h : Band P.curve) (s : Fraction) :
        (P.signal s).real = action P.curve s.real := by
    rw [action,Curve.physical,Source.at_point h]
    have e (y : Fraction) : (y.polynomial P.c:ℝ) / ((P.den*y.den^16:ℤ):ℝ) =
            ∑ j, P.curve.coeff j * Reference.mode y.real j := by
        rw [Fraction.polynomial_eq,Int.cast_mul,Int.cast_pow]
        simp only [curve,div_mul_eq_mul_div,← Finset.sum_div]
        field_simp [y.positive.ne']
    simp only [signal,Fraction.real,curve]
    split
    · rw [Int.cast_neg,neg_div]
      simpa only [Fraction.real_neg, Fraction.neg,curve,Fraction.real,Int.cast_neg,neg_div]
          using congrArg Neg.neg (e s.neg)
    exact e s

end Panel

/- Pack 512 adjacent observations at a time. The high 736 bits of each
digit accommodate a shifted first moment and the sum over the source rule. -/
def radix : ℕ := 2^1248

private def pack (n : ℕ) (f : ℕ → ℕ) := ∑ k ∈ Finset.range n, f k * radix^k

private theorem radix_pos : 0 < radix := by norm_num [radix]

private theorem pack_step (n : ℕ) (f : ℕ → ℕ) :
        pack (n+1) f = f 0 + radix * pack n (fun j => f (j+1)) := by
    rw [pack, Finset.sum_range_succ', pack, pow_zero, mul_one, add_comm, Finset.mul_sum]
    apply congrArg (f 0 + ·)
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [pow_succ]
    ring

private theorem pack_join (n : ℕ) (f : ℕ → ℕ) :
        pack (n+n) f = pack n f + (pack n (fun j => f (n+j)) <<< (1248*n)) := by
    rw [pack, Finset.sum_range_add, Nat.shiftLeft_eq, pow_mul, pack, pack, Finset.sum_mul]
    apply congrArg (_ + ·)
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [pow_add]
    unfold radix
    ring

private theorem pack_mul (n a : ℕ) (f : ℕ → ℕ) :
        pack n f * a = pack n (fun k => f k * a) := by
    rw [pack, Finset.sum_mul, pack]
    exact Finset.sum_congr rfl fun _ _ => mul_right_comm _ _ _

def digit (x k : ℕ) := (x >>> (1248*k)) &&& (2^1248 - 1)

private theorem pack_digit {n k : ℕ} {f : ℕ → ℕ} (h : ∀ j < n, f j < radix)
        (hk : k < n) : digit (pack n f) k = f k := by
    unfold digit
    rw [Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow, pow_mul]
    change pack n f / radix^k % radix = _
    induction k generalizing n f with
    | zero =>
        cases n with
        | zero => omega
        | succ n =>
            rw [pow_zero, Nat.div_one, pack_step, Nat.add_mul_mod_self_left,
                Nat.mod_eq_of_lt (h _ hk)]
    | succ k ih =>
        cases n with
        | zero => omega
        | succ n =>
            rw [pow_succ', ← Nat.div_div_eq_div_mul, pack_step,
                Nat.add_mul_div_left _ _ radix_pos, Nat.div_eq_of_lt (h 0 (by omega)), zero_add]
            exact ih (f := fun i => f (i+1)) (fun j e => h _ (by omega)) (by omega)

def mask : ℕ → ℕ
    | 0 => 2^513-1
    | i+1 => let a := mask i; a + (a <<< (1248*2^i))

private theorem mask_eq (n : ℕ) : mask n = pack (2^n) (fun _ => 2^513-1) := by
    induction n with
    | zero => simp [mask, pack]
    | succ n ih => rw [mask, ih, pow_succ 2 n, mul_two, pack_join]

private theorem cut (n x : ℕ) :
        x &&& pack n (fun _ => 2^513-1) =
            pack n (fun i => x / radix^i % 2^513) := by
    have h : 2^513-1 < radix := by norm_num [radix]
    induction n generalizing x with
    | zero => simp [pack]
    | succ n ih =>
        rw [pack_step, pack_step, pow_zero, Nat.div_one]
        let p := pack n (fun _ => 2^513-1)
        let y := 2^513-1 + radix*p
        have q : y / radix = p ∧ y % radix = 2^513-1 :=
            (Nat.div_mod_unique radix_pos).mpr ⟨rfl,h⟩
        unfold radix at q
        have d : (x &&& y) / radix = (x / radix &&& p) := by
            change (x &&& y) / 2^1248 = (x / 2^1248 &&& p)
            rw [← Nat.shiftRight_eq_div_pow, Nat.shiftRight_and_distrib,
                Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow, q.1]
        have m : (x &&& y) % radix = x % 2^513 := by
            change (x &&& y) % 2^1248 = _
            rw [Nat.and_mod_two_pow, q.2, Nat.and_two_pow_sub_one_eq_mod]
            exact Nat.mod_mod_of_dvd _ (pow_dvd_pow _ (by decide : 513 ≤ 1248))
        change x &&& y = _
        rw [← Nat.mod_add_div (x &&& y) radix, d, m, ih]
        simp only [Nat.div_div_eq_div_mul, pow_succ' radix]

private theorem masked {f : ℕ → ℕ} (n : ℕ) (b : ∀ j < 2^n, f j ≤ scale512^2) :
        ((pack (2^n) f >>> 512) &&& mask n) = pack (2^n) (fun i => f i / scale512) := by
    rw [mask_eq, cut]
    apply Finset.sum_congr rfl
    intro i hi
    apply congrArg (· * radix^i)
    dsimp only
    rw [Nat.shiftRight_eq_div_pow, Nat.div_div_eq_div_mul, mul_comm (2^512),
        ← Nat.div_div_eq_div_mul]
    have u : ∀ j < 2^n, f j < radix := fun j hj =>
        (b j hj).trans_lt (by norm_num [scale512, radix])
    have t := pack_digit u (Finset.mem_range.mp hi)
    rw [digit,Nat.and_two_pow_sub_one_eq_mod,Nat.shiftRight_eq_div_pow,pow_mul] at t
    change pack (2^n) f / radix^i % radix = f i at t
    have a : f i / scale512 ≤ scale512 :=
        (Nat.div_le_div_right (b i (Finset.mem_range.mp hi))).trans_eq
            (by rw [sq, Nat.mul_div_cancel _ spos])
    have r := Nat.mod_add_div (pack (2^n) f / radix^i) radix
    rw [t] at r
    change pack (2^n) f / radix^i / scale512 % 2^513 = _
    conv_lhs => rw [← r]
    rw [show radix = scale512 * (2^513 * 2^223) by norm_num [radix, scale512],
        mul_assoc scale512, Nat.add_mul_div_left _ _ spos, mul_assoc, Nat.add_mul_mod_self_left,
        Nat.mod_eq_of_lt (a.trans_lt (by norm_num [scale512]))]

private def stair (q a : ℕ) : ℕ → ℕ → ℕ
    | 0, _ => a
    | n+1, j => if j < 2^n then stair q a n j else
        (stair q a n (j-2^n) * sqr q n) / scale512

def geometric (q a : ℕ) : ℕ → ℕ
    | 0 => a
    | n+1 =>
        let z := geometric q a n
        let t := ((z * sqr q n) >>> 512) &&& mask n
        z + (t <<< (1248 * 2^n))

private theorem stair_le {q a : ℕ} (hq : q ≤ scale512) (ha : a ≤ scale512) (n j : ℕ) :
        stair q a n j ≤ scale512 := by
    induction n generalizing j with
    | zero => exact ha
    | succ n ih =>
        rw [stair]
        split
        · exact ih _
        exact (Nat.div_le_div_right (Nat.mul_le_mul (ih _) (sqr_le hq _))).trans_eq
            (Nat.mul_div_cancel _ spos)

private theorem geometric_eq {q a : ℕ} (hq : q ≤ scale512) (ha : a ≤ scale512) (n : ℕ) :
        geometric q a n = pack (2^n) (stair q a n) := by
    induction n with
    | zero => simp [geometric, pack, stair]
    | succ n ih =>
        have t (j : ℕ) : stair q a (n+1) (2^n+j) = stair q a n j * sqr q n / scale512 := by
            rw [stair, if_neg (by omega), Nat.add_sub_cancel_left]
        rw [geometric, ih, pack_mul, masked _ (fun j _ => (Nat.mul_le_mul (stair_le hq ha n j)
            (sqr_le hq n)).trans_eq (sq _).symm), pow_succ 2 n, mul_two, pack_join]
        simp only [t]
        congr 1
        refine Finset.sum_congr rfl fun j hj => ?_
        rw [stair, if_pos (Finset.mem_range.mp hj)]

private theorem stair_error {q a : ℕ} (hq : q ≤ scale512) (ha : a ≤ scale512)
        {x y : ℝ} (u : |x| ≤ 1) (e : |value512 q-x| ≤ 1.1e-134) (r : |value512 a-y| ≤ 2e-134)
        (n j : ℕ) (hj : j < 2^n) :
        |value512 (stair q a n j) - y*x^j| ≤ 2e-134 * (2:ℝ)^n := by
    induction n generalizing j with
    | zero =>
        have : j = 0 := by simpa using hj
        simpa [this, stair] using r
    | succ n ih =>
        rw [stair]
        split
        · rename_i h
          refine (ih j h).trans ?_
          rw [pow_succ]
          linarith only [show (0:ℝ) ≤ 2^n by positivity]
        rename_i h
        have tj : j-2^n < 2^n := by rw [pow_succ] at hj; omega
        have eq : y*x^j = y*x^(j-2^n) * x^(2^n) := by
            rw [mul_assoc, ← pow_add, Nat.sub_add_cancel (by omega)]
        have m := mul_error (val_le (stair_le hq ha n (j-2^n)))
            (show |x^(2^n)| ≤ 1 by rw [abs_pow]; exact pow_le_one₀ (abs_nonneg _) u)
            (ih _ tj) (sqr_error hq u e n)
        rw [eq]
        have f := trunc_mul (stair q a n (j-2^n)) (sqr q n)
        rw [Nat.shiftRight_eq_div_pow] at f
        refine (chain f m).trans ?_
        rw [pow_succ]
        linarith only [show (0:ℝ) ≤ 2^n by positivity]

namespace Fraction

def add (x y : Fraction) : Fraction :=
    ⟨x.num*y.den + y.num*x.den,x.den*y.den,mul_pos x.pos y.pos⟩

theorem real_add (x y : Fraction) : (x.add y).real = x.real + y.real := by
    simp only [add,real,Int.cast_add,Int.cast_mul]
    field_simp [x.positive.ne',y.positive.ne']

/- Quantize only the exponent. This keeps the powers in the exponential
series independent of the denominator of the input Chebyshev expansion. -/
def down (x : Fraction) := decay (x.round scale512).toNat scale512

theorem down_eq (x : Fraction) (hx : 0 ≤ x.real) :
        x.down ≤ scale512 ∧ |value512 x.down - exp (-x.real)| ≤ 1.1e-134 := by
    have hn : 0 ≤ x.num := by
        rw [real,le_div_iff₀ x.positive,zero_mul] at hx
        exact_mod_cast hx
    have a : 0 ≤ x.round scale512 :=
        Int.ediv_nonneg (mul_nonneg hn (by positivity)) x.pos.le
    let u := (x.round scale512).toNat
    have e : |value512 u - x.real| ≤ 1e-154 := by
        have b := x.round_error (D := scale512) (by exact_mod_cast sreal)
        rw [Int.cast_natCast] at b
        rw [value512,show u = (x.round scale512).toNat from rfl,
            ← Int.cast_natCast,Int.toNat_of_nonneg a]
        exact b.trans (by norm_num [scale512])
    have lip (z w : ℝ) (hz : 0 ≤ z) (h : w-z ≤ 1e-154) :
            exp (-z) - exp (-w) ≤ 1e-154 := by
        have l := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (z-w)) (Real.exp_pos (-z)).le
        rw [← Real.exp_add,show -z+(z-w) = -w by ring] at l
        have r := mul_le_mul_of_nonneg_left h (Real.exp_pos (-z)).le
        linarith only [l,r,Real.exp_le_one_iff.mpr (neg_nonpos.mpr hz)]
    have v : |exp (-value512 u) - exp (-x.real)| ≤ 1e-154 := by
        rw [abs_sub_le_iff]
        exact ⟨lip _ _ (val_nonneg _) (by linarith only [abs_le.mp e]),lip _ _ hx (abs_le.mp e).2⟩
    have h := decay_spec u spos
    exact ⟨h.1,(chain h.2 v).trans (by norm_num)⟩

def weighted (x m : Fraction) := (m.num.toNat * x.down) / m.den.toNat

theorem weighted_eq (x m : Fraction) (hx : 0 ≤ x.real) (hm : m.real ∈ Icc (0:ℝ) 1) :
        x.weighted m ≤ scale512 ∧ |value512 (x.weighted m) - m.real * exp (-x.real)| ≤ 2e-134 := by
    obtain ⟨a,b⟩ := x.down_eq hx
    have l := hm.1
    have r := hm.2
    rw [real,le_div_iff₀ m.positive,zero_mul] at l
    rw [real,div_le_one m.positive] at r
    have hn : 0 ≤ m.num := by exact_mod_cast l
    have ht : m.num ≤ m.den := by exact_mod_cast r
    have hp : 0 < m.den.toNat := by have := m.pos; omega
    constructor
    · exact (Nat.div_le_div_right (Nat.mul_le_mul (Int.toNat_le_toNat ht) a)).trans_eq
          (Nat.mul_div_cancel_left _ hp)
    have t : |value512 (x.weighted m) - m.real*value512 x.down| ≤ 1e-154 := by
        have e := div_le_div_of_nonneg_right
            (CoreStartBase.Source.Fixed.rounded (m.num.toNat * x.down) hp) sreal.le
        rw [← abs_of_pos sreal,← abs_div,abs_of_pos sreal,sub_div,Nat.cast_mul,
            ← Int.cast_natCast m.num.toNat, ← Int.cast_natCast m.den.toNat,
            Int.toNat_of_nonneg hn, Int.toNat_of_nonneg m.pos.le,
            mul_div_right_comm,mul_div_assoc] at e
        exact e.trans (by norm_num [scale512])
    refine (chain t ?_).trans (by norm_num : (1e-154:ℝ)+1.1e-134 ≤ 2e-134)
    rw [← mul_sub,abs_mul,abs_of_nonneg hm.1]
    exact (mul_le_of_le_one_left (abs_nonneg _) hm.2).trans b

end Fraction

/- Factoring out the same Gaussian and linear tilt on both sides of a
receiver leaves a geometric progression with ratio at most one. -/
def U : ℕ := 10^122

def sign (s : Bool) : ℝ := if s then -1 else 1

def location (s : Bool) (j : ℕ) := sign s * j / 48

def tilt (s : Bool) (j : ℕ) := exp ((location s j)^2/2 - 11*(j:ℝ)/48) / 8

structure Atom where
    mass : Fraction
    height : Fraction
    rate : Fraction
    level : ℕ

def argument (k : Fin 72) : Fraction := ⟨(nodes k).1,Source.unit,by norm_num [Source.unit]⟩
def share (k : Fin 72) : Fraction := ⟨(nodes k).2,Source.unit,by norm_num [Source.unit]⟩

def atom (P : Panel) (c : Fraction) (s : Bool) (k : Fin 72) : Atom :=
    let x := P.loc (argument k)
    let u := P.signal (argument k)
    let d := u.sub c
    let y := if s then d.neg else d
    ⟨((P.width.times (share k)).portion 8 (by decide)),
        ((x.times x).portion 50 (by decide)).add ((d.times d).portion 2 (by decide)),
        ((Fraction.mk 11 1 (by decide)).sub y).portion 48 (by decide),
        (60*(U:ℤ) + u.round U).toNat⟩

def Atom.Valid (a : Atom) : Prop :=
    a.mass.real ∈ Icc (0:ℝ) 1 ∧ 0 ≤ a.height.real ∧ 0 ≤ a.rate.real ∧ a.level ≤ 110*U

def Atom.exact (a : Atom) (j : ℕ) :=
    a.mass.real * exp (-a.height.real) * exp (-a.rate.real)^j

def Atom.seed (a : Atom) := a.height.weighted a.mass
def Atom.grid (a : Atom) :=
    let q := a.rate.down
    geometric q a.seed 9 + (((a.seed * sqr q 9) >>> 512) <<< (1248*512))
def Atom.atSite (a : Atom) := stair a.rate.down a.seed 10

variable {P Q : Panel} {c : Fraction} {a : Atom}

theorem seed_bound (h : a.Valid) : a.seed ≤ scale512 :=
    (Fraction.weighted_eq _ _ h.2.1 h.1).1

theorem grid_eq (h : a.Valid) : a.grid = pack 513 a.atSite := by
    let q := a.rate.down
    have head : pack 512 a.atSite = geometric q a.seed 9 := by
        rw [geometric_eq (a.rate.down_eq h.2.2.1).1 (seed_bound h)]
        refine Finset.sum_congr rfl fun j hj => ?_
        rw [Atom.atSite,stair,if_pos (Finset.mem_range.mp hj)]
    have last : a.atSite 512 = a.seed * sqr q 9 / scale512 := by
        have zero (n : ℕ) : stair q a.seed n 0 = a.seed := by
            induction n with
            | zero => rfl
            | succ n ih => rw [stair,if_pos (by positivity),ih]
        change stair q a.seed (9+1) (2^9) = _
        rw [stair,if_neg (lt_irrefl _),Nat.sub_self,zero]
    rw [pack,Finset.sum_range_succ]
    change _ = pack 512 a.atSite + a.atSite 512 * radix^512
    have shift (x k : ℕ) : x <<< (1248*k) = x*radix^k := by
        rw [Nat.shiftLeft_eq,pow_mul]
        rfl
    rw [head,last,Atom.grid,shift,Nat.shiftRight_eq_div_pow]
    rfl

theorem entry_bound (h : a.Valid) (j : ℕ) : a.atSite j ≤ scale512 :=
    stair_le (a.rate.down_eq h.2.2.1).1 (seed_bound h) 10 j

theorem entry_error (h : a.Valid) {j : ℕ} (hj : j < 513) :
        |value512 (a.atSite j) - a.exact j| ≤ 3e-131 := by
    obtain ⟨r,t⟩ := a.rate.down_eq h.2.2.1
    obtain ⟨m,e⟩ := a.height.weighted_eq _ h.2.1 h.1
    have z : |exp (-a.rate.real)| ≤ 1 := by
        rw [Real.abs_exp,Real.exp_le_one_iff]
        exact neg_nonpos.mpr h.2.2.1
    exact (stair_error r m z t e 10 j (by norm_num; omega)).trans (by norm_num)

theorem tilt_identity (s : Bool) (j : ℕ) (x d r : ℝ) :
        r/8 * exp (-(x*x/50 + d*d/2)) * exp (-((11-sign s*d)/48))^j =
            tilt s j * (r * exp (-(x^2/50 + (location s j-d)^2/2))) := by
    rw [← Real.exp_nat_mul,mul_assoc,← Real.exp_add,tilt,
        show ∀ a b y : ℝ, a/8 * (b * y) = b/8 * (a*y) by intros; ring,← Real.exp_add]
    congr 2
    cases s <;> simp [location,sign] <;> ring

theorem atom_eq (h : Band P.curve) (c : Fraction) (s : Bool) (k : Fin 72) (j : ℕ) :
        (atom P c s k).exact j =
            tilt s j * weightAt P.curve (c.real+location s j) k := by
    have f (d : Fraction) : (if s then d.neg else d).real = sign s * d.real := by
        cases s <;> simp [sign,Fraction.real_neg]
    have l : (Fraction.mk 11 1 (by decide)).real = 11 := by norm_num [Fraction.real]
    have x : (argument k).real = abscissa k := rfl
    have y : (share k).real = weight k := rfl
    simp only [Atom.exact,atom,Fraction.real_portion,Fraction.real_add,Fraction.real_times,
        Fraction.real_sub,f,P.loc_eq,P.signal_eq h,P.width_eq,x,y,l,weightAt,Source.gaussian,
        Nat.cast_ofNat]
    rw [tilt_identity,show location s j - (action P.curve (abscissa k) - c.real) =
        c.real + location s j - action P.curve (abscissa k) by ring]

theorem action_bound (h : Band P.curve) (k : Fin 72) :
        |action P.curve (abscissa k)| ≤ 40 := by
    have e := abs_le.mp (h.dev (Source.node_mem k).1)
    rw [abs_le]
    constructor <;> linarith only [e,abs_le.mp h.signal]

theorem level_error (h : Band P.curve) (c : Fraction) (s : Bool) (k : Fin 72) :
        |((atom P c s k).level:ℝ) / U - (60 + action P.curve (abscissa k))| ≤ 1e-122 := by
    have p : (0:ℝ) < U := by norm_num [U]
    let u := P.signal (argument k)
    have e : |((u.round U:ℤ):ℝ)/U - action P.curve (abscissa k)| ≤ 1e-122 := by
        have w := u.round_error (D := U) (by positivity)
        unfold u at *
        rw [Panel.signal_eq _ h] at w
        push_cast at w
        exact w.trans (by norm_num [U])
    have r : (0:ℝ) ≤ 60*U + ((u.round U:ℤ):ℝ) := by
        have v : -60 ≤ ((u.round U:ℤ):ℝ)/U := by
            linarith only [abs_le.mp e,abs_le.mp (action_bound h k)]
        linarith only [(le_div_iff₀ p).mp v]
    have n : 0 ≤ 60*(U:ℤ) + u.round U := by exact_mod_cast r
    change |(((60*(U:ℤ)+u.round U).toNat:ℕ):ℝ)/U - _| ≤ _
    rw [← Int.cast_natCast,Int.toNat_of_nonneg n,Int.cast_add,Int.cast_mul,
        Int.cast_ofNat,Int.cast_natCast,add_div,mul_div_cancel_right₀ _ p.ne',
        add_sub_add_left_eq_sub]
    exact e

theorem atom_valid (h : Band P.curve) (hc : |center P.curve - c.real| ≤ 10)
        (s : Bool) (k : Fin 72) : (atom P c s k).Valid := by
    have hw : (share k).real ∈ Icc (0:ℝ) 1 := (Source.node_mem k).2
    refine ⟨?_,?_,?_,?_⟩
    · simp only [atom,Fraction.real_portion,Fraction.real_times,Panel.width_eq]
      constructor
      · exact div_nonneg (mul_nonneg (by linarith [h.length.1]) hw.1) (by positivity)
      linarith only [mul_le_mul h.length.2 hw.2 hw.1 (by norm_num)]
    · simp only [atom,Fraction.real_add,Fraction.real_portion,Fraction.real_times]
      exact add_nonneg (div_nonneg (mul_self_nonneg _) (by positivity))
          (div_nonneg (mul_self_nonneg _) (by positivity))
    · have q : |(P.signal (argument k)).real - center P.curve| ≤ 0.14 := by
          rw [Panel.signal_eq _ h]
          exact h.dev (Source.node_mem k).1
      cases s <;> simp only [atom,Fraction.real_portion,Fraction.real_sub,
          Fraction.real_neg,Bool.false_eq_true,if_false,if_true]
        <;> refine div_nonneg ?_ (by positivity)
        <;> norm_num [Fraction.real] at q hc ⊢ <;> linarith only [abs_le.mp q,abs_le.mp hc]
    have v : ((atom P c s k).level:ℝ)/U ≤ 110 := by
        linarith only [abs_le.mp (level_error h c s k),abs_le.mp (action_bound h k)]
    exact_mod_cast (div_le_iff₀ (by norm_num [U] : (0:ℝ) < U)).mp v

/-- Packed mass and first moment of a single source panel. -/
structure Totals where
    mass : ℕ
    first : ℕ

def accumulate (P : Panel) (c : Fraction) (s : Bool) : Totals :=
    let v := atom P c s
    ⟨∑ k, (v k).grid, ∑ k, (v k).grid * (v k).level⟩

def Totals.d (t : Totals) (j : ℕ) := digit t.mass j
def Totals.firstAt (t : Totals) (j : ℕ) := digit t.first j

theorem recover (f : Fin 72 → Atom) (h : ∀ k, (f k).Valid) (j : ℕ) (hj : j < 513)
        (w : Fin 72 → ℕ) (hw : ∀ k, w k ≤ 110*U) :
        digit (∑ k, (f k).grid * w k) j = ∑ k, (f k).atSite j * w k := by
    have eq : (∑ k, (f k).grid * w k) =
            pack 513 (fun l => ∑ k, (f k).atSite l * w k) := by
        simp only [fun k => grid_eq (h k),pack_mul]
        simp only [pack,Finset.sum_mul]
        rw [Finset.sum_comm]
    rw [eq]
    refine pack_digit ?_ hj
    intro l _
    refine lt_of_le_of_lt (b := ∑ _ : Fin 72, scale512 * (110*U))
        (Finset.sum_le_sum fun k _ => Nat.mul_le_mul (entry_bound (h k) _) (hw k)) ?_
    simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,smul_eq_mul]
    norm_num [scale512,U,radix]

theorem first_error (a b : ℕ) (t w x : ℝ)
        (e : |value512 a*((b:ℝ)/U) - t*w*(60+x)| ≤ 1*1e-122 + 3e-131*100) :
        |((a*b:ℕ):ℝ)/scale512/U - t*(w*x+60*w)| ≤ 2e-122 := by
    rw [Nat.cast_mul,mul_div_right_comm,mul_div_assoc,
        show t*(w*x+60*w) = t*w*(60+x) by ring]
    exact e.trans (by norm_num)

theorem totals_error (h : Band P.curve) (hc : |center P.curve - c.real| ≤ 10)
        (s : Bool) {j : ℕ} (hj : j < 513) :
        let t := accumulate P c s
        let y := c.real + location s j
        |value512 (t.d j) - tilt s j * massAt P.curve y| ≤ 3e-129 ∧
        |value512 (t.firstAt j) / U - tilt s j *
            (amount P.curve y + 60 * massAt P.curve y)| ≤ 1e-119 := by
    let f := atom P c s
    let y := c.real + location s j
    have v : ∀ k, (f k).Valid := atom_valid h hc s
    have d : (accumulate P c s).d j = ∑ k, (f k).atSite j := by
        simpa only [mul_one] using recover f v j hj (fun _ => 1) (by intro; norm_num [U])
    have n : (accumulate P c s).firstAt j = ∑ k, (f k).atSite j * (f k).level :=
        recover f v j hj (fun k => (f k).level) (fun k => (v k).2.2.2)
    have w (k) :
            |value512 ((f k).atSite j) - tilt s j * weightAt P.curve y k| ≤ 3e-131 := by
        unfold y
        rw [← atom_eq h]
        exact entry_error (v k) hj
    dsimp only
    constructor
    · rw [d,value512,Nat.cast_sum,Finset.sum_div,massAt,Finset.mul_sum,
          ← Finset.sum_sub_distrib]
      refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
      exact (Finset.sum_le_sum (fun k _ => w k)).trans (by norm_num)
    rw [n,value512,Nat.cast_sum,Finset.sum_div,Finset.sum_div,amount,massAt,
        Finset.mul_sum,← Finset.sum_add_distrib,Finset.mul_sum,← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    refine le_trans (b := ∑ _ : Fin 72, (2e-122:ℝ)) (Finset.sum_le_sum fun k _ => ?_)
        (by norm_num)
    have b : |60 + action P.curve (abscissa k)| ≤ 100 := by
        exact (abs_add_le _ _).trans (by linarith [action_bound h k,show |(60:ℝ)| = 60 by norm_num])
    exact first_error ((f k).atSite j) (f k).level (tilt s j) (weightAt P.curve y k)
        (action P.curve (abscissa k))
        (mul_error (val_le (entry_bound (v k) j)) b (w k) (level_error h c s k))

open Observation (loc)
open CoreStartBase.Source.Fixed (B bp scaled_error)
open CoreStartBase.Source.Fixed renaming Row → SiteRow

def diff (a b : ℕ) := a-b + (b-a)

private theorem diff_real (a b : ℕ) : (diff a b : ℝ) = |(a:ℝ)-b| := by
    unfold diff
    rcases le_total a b with h|h
    · rw [Nat.sub_eq_zero_of_le h, zero_add, Nat.cast_sub h,
          abs_of_nonpos (sub_nonpos.mpr (by exact_mod_cast h)), neg_sub]
    rw [Nat.sub_eq_zero_of_le h, add_zero, Nat.cast_sub h,
        abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast h))]

def side (i : ℕ) := decide (i < 512)

theorem site (i : ℕ) : location (side i) (diff i 512) = loc i := by
    rw [location,diff_real]
    by_cases h : i < 512
    · rw [abs_of_neg (sub_neg.mpr (by exact_mod_cast h))]
      simp [side,h,sign,loc]
    rw [abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast le_of_not_gt h))]
    simp [side,h,sign,loc]

theorem tilt_floor (s : Bool) (j : ℕ) : 1e-29 ≤ tilt s j := by
    have b : exp 61 ≤ 2.719^61 := by
        rw [show (61:ℝ) = (61:ℕ)*1 by norm_num,Real.exp_nat_mul]
        exact pow_le_pow_left₀ (Real.exp_pos _).le
            (Real.exp_one_lt_d9.le.trans (by norm_num)) _
    have e : (location s j)^2 = ((j:ℝ)/48)^2 := by
        cases s <;> simp [location,sign]
        ring
    rw [tilt,le_div_iff₀ (by norm_num),e]
    refine le_trans (b := exp (-61)) ?_ (Real.exp_le_exp.mpr ?_)
    · rw [Real.exp_neg,← one_div,le_div_iff₀ (Real.exp_pos _)]
      linarith only [b]
    linarith only [sq_nonneg ((j:ℝ)/48-11)]

structure Sides (α : Type) where
    negative : α
    positive : α

def both {α : Type} (f : Bool → α) : Sides α := ⟨f true,f false⟩

def Sides.pick {α : Type} (a : Sides α) (s : Bool) :=
    if s then a.negative else a.positive

theorem pick_both {α : Type} (f : Bool → α) (s : Bool) : (both f).pick s = f s := by
    cases s <;> rfl

def predictedRow (A C : Sides Totals) (i : ℕ) : SiteRow :=
    let t := A.pick (side i)
    let u := C.pick (side i)
    let j := diff i 512
    ⟨decay (j^2) (2*48^2) * B / scale512,
        (t.firstAt j + u.firstAt j)*B / ((t.d j + u.d j)*U)⟩

structure Accurate (g : ℕ → ℝ) (i : ℕ) (r : SiteRow) : Prop where
    size : r.ok
    weight : |(r.w:ℝ)/B - exp (-(loc i ^ 2 / 2))| ≤ 2e-35
    mean : |(r.g:ℝ)/B - (60 + g i)| ≤ 1e-30

def response (P Q : Panel) (i : ℕ) :=
    predict P.curve Q.curve (P.base.real + loc i)

theorem response_bound (h : Band P.curve) (k : Band Q.curve) {i : ℕ} (hi : i < 1025) :
        |response P Q i| ≤ 41 := by
    have v := Source.predicted h k (y := P.base.real + loc i) (by
        rw [P.base_eq,add_sub_cancel_left]
        exact ComplexProfile.mesh_bound (Finset.mem_range.mpr hi))
    have w := Source.pair_bound h k (P.base.real + loc i)
    unfold response
    linarith only [w,(abs_sub_abs_le_abs_sub _ _).trans v]

theorem row_accurate (h : Band P.curve) (k : Band Q.curve)
        (hc : |center P.curve - center Q.curve| ≤ 10)
        {i : ℕ} (hi : i < 1025) :
        Accurate (response P Q) i
            (predictedRow (both (accumulate P P.base)) (both (accumulate Q P.base)) i) := by
    simp only [predictedRow,pick_both]
    let j := diff i 512
    let s := side i
    let A := accumulate P P.base s
    let C := accumulate Q P.base s
    let d := A.d j + C.d j
    let n := A.firstAt j + C.firstAt j
    let y := P.base.real + loc i
    let x := 60 + response P Q i
    let t := tilt s j
    let den := massAt P.curve y + massAt Q.curve y
    have hj : j < 513 := by unfold j diff; omega
    have ha := totals_error (c := P.base) h (by rw [P.base_eq]; simp) s hj
    have hb := totals_error (c := P.base) k (by rw [P.base_eq,abs_sub_comm]; exact hc) s hj
    have eq : location s j = loc i := site i
    dsimp only at ha hb
    rw [eq] at ha hb
    have l : (1e-43:ℝ) ≤ den := by
        exact (Source.floor h (y := y) (by
            unfold y
            rw [P.base_eq,add_sub_cancel_left]
            exact ComplexProfile.mesh_bound (Finset.mem_range.mpr hi))).trans
                (le_add_of_nonneg_right (Finset.sum_nonneg fun a _ => Source.nonneg k y a))
    have lt : 1e-72 ≤ t*den :=
        (by norm_num : (1e-72:ℝ) ≤ 1e-29 * 1e-43).trans
            (mul_le_mul (tilt_floor s j) l (by norm_num) (by linarith [tilt_floor s j]))
    have b : |x| ≤ 101 := (abs_add_le _ _).trans (by
        linarith only [show |(60:ℝ)| = 60 by norm_num,response_bound h k hi])
    have add (a b : ℕ) : value512 (a+b) = value512 a + value512 b := by
        rw [value512,value512,value512,Nat.cast_add,add_div]
    have m : |value512 d - t * den| ≤ 6e-129 := by
        rw [show d = A.d j + C.d j from rfl,add,abs_le]
        unfold A C den t y
        constructor <;> linarith only [abs_le.mp ha.1,abs_le.mp hb.1]
    have p : 1e-73 ≤ value512 d := by linarith only [abs_le.mp m,lt]
    have p0 : 0 < value512 d := by linarith only [p]
    have pd : 0 < d := by
        by_contra! r
        rw [Nat.eq_zero_of_le_zero r] at p0
        simp [value512] at p0
    have f : |value512 n/U - x*(t*den)| ≤ 2e-119 := by
        have e : x*(t*den) =
                t*((amount P.curve y + 60*massAt P.curve y) +
                   (amount Q.curve y + 60*massAt Q.curve y)) := by
            have d0 : den ≠ 0 := by linarith only [l]
            change (60 + (amount P.curve y + amount Q.curve y)/den)*(t*den) = _
            rw [add_mul,mul_left_comm ((_ + _)/den) t,div_mul_cancel₀ _ d0]
            unfold den
            ring
        rw [e,show n = A.firstAt j + C.firstAt j from rfl,add,add_div,abs_le]
        unfold A C t y
        constructor <;> linarith only [abs_le.mp ha.2,abs_le.mp hb.2]
    have pu : 0 < U := by norm_num [U]
    have v : |(n:ℝ)/((d*U:ℕ):ℝ) - x| ≤ 1e-31 := by
        rw [show (n:ℝ)/((d*U:ℕ):ℝ) = value512 n/U/value512 d by
            rw [Nat.cast_mul,value512,value512]
            field_simp [sreal.ne'],div_sub' p0.ne',abs_div,abs_of_pos p0,div_le_iff₀ p0]
        have w := mul_le_mul b m (abs_nonneg _) (by norm_num)
        rw [← abs_mul,mul_sub] at w
        rw [abs_le]
        constructor <;> linarith only [p,abs_le.mp f,abs_le.mp w]
    have mean : |((n*B/(d*U):ℕ):ℝ)/B - x| ≤ 1e-30 :=
        (chain (scaled_error _ (Nat.mul_pos pd pu)) v).trans (by norm_num)
    have w := decay_spec (j^2) (by decide : 0 < 2*48^2)
    refine ⟨⟨?_,?_⟩,?_,mean⟩
    · exact (Nat.div_le_div_right (Nat.mul_le_mul_right B w.1)).trans_eq
          (Nat.mul_div_cancel_left _ spos)
    · have u : ((n*B/(d*U):ℕ):ℝ)/B ≤ 120 := by
          linarith only [abs_le.mp b,abs_le.mp mean]
      exact_mod_cast (div_le_iff₀ bp).mp u
    have z := w.2
    unfold j at z
    rw [Nat.cast_pow,diff_real,sq_abs] at z
    push_cast at z
    rw [show ((i:ℝ)-512)^2/4608 = loc i^2/2 by unfold loc; ring] at z
    exact (chain (scaled_error _ spos) z).trans (by norm_num)

/- The same three sequences of lattice moments serve all position nodes
for a fixed phase and receiver. -/
def powers (j : ℕ) : ℕ :=
    if j = 0 then 1 else ((radix*j)^33 - 1)/(radix*j - 1)

def contribution (i : ℕ) (s : Bool) (r : SiteRow) (l : ℕ) :=
    if side i = s then powers (diff i 512) * r.w * r.g ^ l else 0

structure Moments where
    mass : ℕ
    first : ℕ
    second : ℕ

abbrev Ledger := Sides Moments

def packed (a : Ledger) (s : Bool) (l : ℕ) :=
    let m := a.pick s
    if l = 0 then m.mass else if l = 1 then m.first else m.second

def capture (f : ℕ → SiteRow) : Ledger :=
    both fun s =>
        let sum := fun l => ∑ i ∈ Finset.range 1025, contribution i s (f i) l
        ⟨sum 0,sum 1,sum 2⟩

theorem capture_eq (f : ℕ → SiteRow) (s : Bool) (l : ℕ) (hl : l ≤ 2) :
        packed (capture f) s l = ∑ i ∈ Finset.range 1025, contribution i s (f i) l := by
    rw [packed,capture,pick_both]
    interval_cases l <;> rfl

private theorem powers_eq (j : ℕ) : powers j = pack 33 (fun k => j^k) := by
    by_cases h : j = 0
    · subst j
      rw [powers, if_pos rfl, pack_step]
      simp [pack]
    have m : 1 < radix*j := lt_of_lt_of_le (by norm_num [radix] : 1 < radix)
        (Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero h))
    rw [powers, if_neg h, ← geom_sum_mul_of_one_le m.le, Nat.mul_div_cancel _
        (Nat.sub_pos_of_lt m), pack]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [mul_pow, mul_comm]

def term (i : ℕ) (r : SiteRow) (l k : ℕ) := diff i 512 ^ k * r.w * r.g ^ l

theorem contribution_eq (i : ℕ) (s : Bool) (r : SiteRow) (l : ℕ) :
        contribution i s r l =
            pack 33 (fun k => if side i = s then term i r l k else 0) := by
    by_cases v : side i = s
    · simp only [contribution,v,if_true,term,powers_eq,pack_mul]
    simp [contribution,v,pack]

def raw (a : Ledger) (s : Bool) (l k : ℕ) := digit (packed a s l) k

theorem raw_eq {g : ℕ → ℝ} {a : Ledger} {f : ℕ → SiteRow}
        (h : ∀ i < 1025, Accurate g i (f i))
        (e : ∀ s l, l ≤ 2 → packed a s l = ∑ i ∈ Finset.range 1025, contribution i s (f i) l)
        (s : Bool) {l k : ℕ} (hl : l ≤ 2) (hk : k ≤ 32) :
        raw a s l k = ∑ i ∈ Finset.range 1025,
            if side i = s then term i (f i) l k else 0 := by
    let F (i j : ℕ) := if side i = s then term i (f i) l j else 0
    have u : packed a s l = pack 33 (fun j => ∑ i ∈ Finset.range 1025, F i j) := by
        rw [e s l hl]
        simp only [contribution_eq, pack, F, Finset.sum_mul]
        rw [Finset.sum_comm]
    rw [raw,u]
    refine pack_digit ?_ (by omega : k < 33)
    intro j hj
    have m : 1025 * (512^32 * B * (120*B)^2) < radix := by decide +kernel
    refine lt_of_le_of_lt ?_ m
    refine (Finset.sum_le_sum (g := fun _ => 512^32 * B * (120*B)^2) ?_).trans_eq (by simp)
    intro i hi
    have b := h i (Finset.mem_range.mp hi)
    unfold F
    split
    · unfold term
      have d : diff i 512 ≤ 512 := by
          unfold diff
          have := Finset.mem_range.mp hi
          omega
      exact Nat.mul_le_mul (Nat.mul_le_mul ((Nat.pow_le_pow_left d _).trans
          (Nat.pow_le_pow_right (by decide) (by omega : j ≤ 32))) b.size.1)
          ((Nat.pow_le_pow_left b.size.2 _).trans (Nat.pow_le_pow_right (by norm_num [B]) hl))
    exact Nat.zero_le _

def coeff (a : Ledger) (l k : ℕ) : ℤ :=
    raw a false l k + (-1:ℤ)^k * raw a true l k

noncomputable def W (r : SiteRow) : ℝ := r.w / (B:ℝ)
noncomputable def G (r : SiteRow) : ℝ := r.g / (B:ℝ)

noncomputable def M (a : Ledger) (l k : ℕ) : ℝ :=
    (coeff a l k : ℝ) / (48^k * B * (B:ℝ)^l)

theorem moments_eq {g : ℕ → ℝ} {a : Ledger} {f : ℕ → SiteRow}
        (h : ∀ i < 1025, Accurate g i (f i))
        (e : ∀ s l, l ≤ 2 → packed a s l = ∑ i ∈ Finset.range 1025, contribution i s (f i) l)
        {l k : ℕ} (hl : l ≤ 2) (hk : k ≤ 32) :
        M a l k = ∑ i ∈ Finset.range 1025, loc i ^ k * W (f i) * G (f i) ^ l := by
    rw [M,coeff,raw_eq h e _ hl hk,raw_eq h e _ hl hk]
    push_cast
    rw [Finset.mul_sum,← Finset.sum_add_distrib, Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    have d := diff_real i 512
    by_cases r : i < 512
    · rw [abs_of_neg (sub_neg.mpr (by exact_mod_cast r))] at d
      simp only [side, decide_eq_true r, Bool.true_eq_false, if_false, if_true, term,
          W, G, loc, div_pow]
      push_cast
      push_cast at d
      rw [d, ← mul_assoc, ← mul_assoc, ← mul_pow, neg_mul, one_mul, neg_neg]
      ring
    rw [abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast le_of_not_gt r))] at d
    simp only [side,decide_eq_false r, Bool.false_eq_true, if_false, if_true, term, W,G,loc,div_pow]
    push_cast
    push_cast at d
    rw [d]
    ring

open CoreStartBase.Observation (seriesAt normalizer norm_bound)
open Observation renaming test → slopeTest
open Real (abs_exp exp_le_one_iff exp_add)

def approxTerm (b u c : ℝ) (i : ℕ) (r : SiteRow) :=
    W r * seriesAt (loc i * (u-c)) * slopeTest b u (loc i - (u-c)) (G r - 60)

theorem approx_error {g : ℕ → ℝ} {i : ℕ} {r : SiteRow} {b u c : ℝ} (a : Accurate g i r)
        (hi : i < 1025) (h : |u-c| ≤ 0.1401) (j : |u| ≤ 40) (k : |b| ≤ 10)
        (hg : |g i| ≤ 41) :
        |(phi (loc i - (u-c)) * slopeTest b u (loc i - (u-c)) (g i)) -
            normalizer u c * approxTerm b u c i r| ≤ 2e-23 := by
    let v := u-c
    let t := loc i
    let w := g i
    let z := t-v
    let d := G r - 60
    let E := exp (-(t^2/2))
    have l : |t| ≤ 10.7 :=
        (ComplexProfile.mesh_bound (Finset.mem_range.mpr hi)).trans (by norm_num)
    have m : |t*v| ≤ 1.5 := by
        rw [abs_mul]
        exact (mul_le_mul l h (abs_nonneg _) (by norm_num)).trans (by norm_num)
    obtain ⟨e,f⟩ := CoreStartBase.Observation.approx m
    have t₁ : |z| ≤ 11 := (abs_sub _ _).trans (by unfold v; linarith)
    have w₁ : |w-u| ≤ 81 := (abs_sub _ _).trans (by linarith only [j,hg])
    have d₁ : |d-w| ≤ 1e-30 := by
        rw [show d-w = G r - (60 + w) by unfold d; ring]
        exact a.mean
    have d₂ : |d-u| ≤ 82 := by
        linarith only [abs_sub_abs_le_abs_sub (d-u) (w-u),w₁,
            show |(d-u)-(w-u)| ≤ 1e-30 by rw [sub_sub_sub_cancel_right]; exact d₁]
    have e₁ : |slopeTest b u z w| ≤ 80000 := by
        refine (abs_add_le _ _).trans ((add_le_add (abs_sub _ _) k).trans ?_)
        rw [abs_mul,abs_pow,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
        linarith only [mul_le_mul t₁ (pow_le_pow_left₀ (abs_nonneg _) w₁ 2)
            (sq_nonneg _) (by norm_num),w₁]
    have e₂ : |slopeTest b u z w - slopeTest b u z d| ≤ 2e-27 := by
        rw [show slopeTest b u z w - slopeTest b u z d = (d-w)*(2-z*((w-u)+(d-u))) by
            unfold slopeTest; ring, abs_mul]
        refine (mul_le_mul d₁ (abs_sub _ _) (abs_nonneg _) (by norm_num)).trans ?_
        rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
        linarith only [mul_le_mul t₁ ((abs_add_le _ _).trans (add_le_add w₁ d₂))
            (abs_nonneg _) (by norm_num)]
    have ww : |W r| ≤ 1 := by
        rw [W, abs_of_nonneg (div_nonneg (Nat.cast_nonneg _) bp.le), div_le_one bp]
        exact_mod_cast a.size.1
    have e₀ : |E| ≤ 1 := by rw [abs_exp, exp_le_one_iff]; exact neg_nonpos.mpr (by positivity)
    have we : |E * exp (t*v) - W r * seriesAt (t*v)| ≤ 2e-28 := by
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
    change |phi z * slopeTest b u z w - normalizer u c *
        (W r * seriesAt (t*v) * slopeTest b u z d)| ≤ _
    rw [eq, mul_assoc, ← mul_sub, abs_mul]
    have est : |E * exp (t*v) * slopeTest b u z w - W r * seriesAt (t*v) * slopeTest b u z d| ≤
            2e-23 := by
        rw [show E * exp (t*v) * slopeTest b u z w - W r * seriesAt (t*v) * slopeTest b u z d =
            (E * exp (t*v) - W r * seriesAt (t*v)) * slopeTest b u z w +
            W r * seriesAt (t*v) * (slopeTest b u z w - slopeTest b u z d) by ring]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul,abs_mul,abs_mul]
        exact (add_le_add (mul_le_mul we e₁ (abs_nonneg _) (by norm_num))
            (mul_le_mul (mul_le_mul ww f (abs_nonneg _) (by norm_num)) e₂
                (abs_nonneg _) (by norm_num))).trans (by norm_num)
    exact (mul_le_mul (norm_bound _ _) est (abs_nonneg _) (by norm_num)).trans (by norm_num)

def second (a : Ledger) (A : ℝ) (k : ℕ) :=
    M a 2 k - 2 * A * M a 1 k + A^2 * M a 0 k

def component (a : Ledger) (b u c : ℝ) (k : ℕ) :=
    second a (60+u) (k+1) - (u-c)*second a (60+u) k -
        2 * (M a 1 k - (60+u)*M a 0 k) + b * M a 0 k

/-- Sum before multiplying by the lattice spacing and Gaussian normalizer. -/
def totalCost (a : Ledger) (b u c : ℝ) := ∑ k ∈ Finset.range 32,
    component a b u c k * (u-c)^k / k.factorial

theorem collect {g : ℕ → ℝ} {a : Ledger} {f : ℕ → SiteRow}
        (h : ∀ i < 1025, Accurate g i (f i))
        (e : ∀ s l, l ≤ 2 → packed a s l = ∑ i ∈ Finset.range 1025, contribution i s (f i) l)
        (b u c : ℝ) :
        totalCost a b u c = ∑ i ∈ Finset.range 1025, approxTerm b u c i (f i) := by
    simp only [approxTerm, seriesAt, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k hk => ?_
    have r : k+1 ≤ 32 := Finset.mem_range.mp hk
    have t : k ≤ 32 := by omega
    simp only [component, second, moments_eq h e (by decide : 2 ≤ 2) r,
        moments_eq h e (by decide : 1 ≤ 2) r, moments_eq h e (by decide : 0 ≤ 2) r,
        moments_eq h e (by decide : 2 ≤ 2) t, moments_eq h e (by decide : 1 ≤ 2) t,
        moments_eq h e (by decide : 0 ≤ 2) t, Finset.mul_sum, ← Finset.sum_sub_distrib,
        ← Finset.sum_add_distrib, Finset.sum_mul, Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [pow_succ, mul_pow]
    unfold slopeTest
    ring

private theorem gaussian_lip (x y : ℝ) :
        |exp (-(x^2/2)) - exp (-(y^2/2))| ≤ |x-y| := by
    let f (t : ℝ) := exp (-(t^2/2))
    have d (t : ℝ) (_ : t ∈ (univ : Set ℝ)) :
            HasDerivWithinAt f (f t * (-t)) univ t := by
        have h := ((((hasDerivAt_id' t).pow 2).div_const 2).neg).exp
        convert h.hasDerivWithinAt using 1
        simp only [f, Pi.neg_apply, Pi.pow_apply]
        ring1
    have u (t : ℝ) (_ : t ∈ (univ : Set ℝ)) : ‖f t * (-t)‖ ≤ 1 := by
        unfold f
        rw [Real.norm_eq_abs, abs_mul, abs_neg, Real.abs_exp, Real.exp_neg,
            inv_mul_le_iff₀ (Real.exp_pos _), mul_one]
        exact le_trans (by nlinarith [sq_nonneg (|t| - 1), sq_abs t])
            (Real.add_one_le_exp (t^2/2))
    simpa only [Real.norm_eq_abs, one_mul] using
        (convex_univ : Convex ℝ (univ : Set ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
            d u (mem_univ y) (mem_univ x)

theorem perturbed {t u c v d g : ℝ} (ht : |t| ≤ 10.7) (hu : |u| ≤ 39)
        (hc : |u-c| ≤ 0.14) (hg : |g| ≤ 41)
        (hv : |v-u| ≤ 1e-35) (hd : |d-c| ≤ 1e-35) :
        |slopeTerm u c t g - slopeTerm v d t g| ≤ 1e-28 := by
    let z := t-(u-c)
    let w := t-(v-d)
    have j : |z-w| ≤ 2e-35 := by
        unfold z w
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp hv,abs_le.mp hd]
    have r : |z| ≤ 11 := (abs_sub _ _).trans (by linarith only [ht,hc])
    have l : |w| ≤ 12 := by linarith only [r,j,abs_sub_abs_le_abs_sub w z,abs_sub_comm z w]
    have p : |phi z - phi w| ≤ 2e-35 := by
        rw [phi_exp,phi_exp w,← mul_sub,abs_mul,abs_of_pos (phi_pos _)]
        exact (mul_le_of_le_one_left (abs_nonneg _) (by linarith [phi_zero_lt])).trans
            ((gaussian_lip _ _).trans j)
    have e : |phi z| ≤ 1 := by
        rw [abs_of_pos (phi_pos _)]
        exact (phi_mono (by simp : |(0:ℝ)| ≤ |z|)).trans (by linarith [phi_zero_lt])
    have a : |g-u| ≤ 80 := (abs_sub _ _).trans (by linarith only [hg,hu])
    have b : |g-v| ≤ 81 := by
        linarith only [a,hv,abs_sub_abs_le_abs_sub (g-v) (g-u),
            show |g-v-(g-u)| = |v-u| by rw [sub_sub_sub_cancel_left,abs_sub_comm]]
    have k : |slopeTest 0 v w g| ≤ 80000 := by
        simp only [slopeTest,add_zero]
        refine (abs_sub _ _).trans ?_
        rw [abs_mul,abs_pow,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
        linarith only [mul_le_mul l (pow_le_pow_left₀ (abs_nonneg _) b 2)
            (sq_nonneg _) (by norm_num),b]
    have m : |slopeTest 0 u z g - slopeTest 0 v w g| ≤ 2e-31 := by
        rw [show slopeTest 0 u z g - slopeTest 0 v w g =
            (z-w)*(g-u)^2 + (v-u)*(w*((g-u)+(g-v))-2) by unfold slopeTest; ring]
        refine (abs_add_le _ _).trans ?_
        rw [abs_mul,abs_pow,abs_mul]
        have f : |w*((g-u)+(g-v))-2| ≤ 2000 := by
            refine (abs_sub _ _).trans ?_
            rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
            linarith only [mul_le_mul l ((abs_add_le _ _).trans (add_le_add a b))
                (abs_nonneg _) (by norm_num)]
        exact (add_le_add (mul_le_mul j (pow_le_pow_left₀ (abs_nonneg _) a 2)
            (sq_nonneg _) (by norm_num)) (mul_le_mul hv f (abs_nonneg _) (by norm_num))).trans
            (by norm_num)
    exact (mul_error e k p m).trans (by norm_num)

def frac (u : ℤ) := (u:ℝ)/B

theorem roundB (x : Fraction) : |frac (x.round B) - x.real| ≤ 1e-35 := by
    have p := x.round_error (D := B) (by exact_mod_cast bp)
    rw [Int.cast_natCast] at p
    exact p.trans (by norm_num [B])

def receiverLedger (P Q : Panel) :=
    capture (predictedRow (both (accumulate P P.base)) (both (accumulate Q P.base)))

def sampled (a : Ledger) (v d : ℤ) :=
    normalizer (frac v) (frac d) * totalCost a 0 (frac v) (frac d) / 96

theorem sampled_error (h : Band P.curve) (k : Band Q.curve)
        (gap : |center P.curve - center Q.curve| ≤ 10)
        {u : ℝ} (hu : |u-center P.curve| ≤ 0.14)
        {v d : ℤ} (hv : |frac v-u| ≤ 1e-35) (hd : |frac d-center P.curve| ≤ 1e-35) :
        |approx P.curve Q.curve u - sampled (receiverLedger P Q) v d| ≤ 3e-22 := by
    let f := predictedRow (both (accumulate P P.base)) (both (accumulate Q P.base))
    have r : ∀ i < 1025, Accurate (response P Q) i (f i) := fun _ hi =>
        row_accurate h k gap hi
    have e : |u| ≤ 39 := by
        linarith only [hu,h.signal,abs_sub_abs_le_abs_sub u (center P.curve)]
    have l : |frac v| ≤ 40 := by linarith only [e,hv,abs_sub_abs_le_abs_sub (frac v) u]
    have b : |frac v-frac d| ≤ 0.1401 := by
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp hu,abs_le.mp hv,abs_le.mp hd]
    have t := collect (a := capture f) r (capture_eq f) 0 (frac v) (frac d)
    unfold sampled receiverLedger
    rw [t,approx,lattice,Observation.mesh,show ∀ x : ℝ, 1/48*x/2=x/96 by intro; ring,
        ← sub_div,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 96),div_le_iff₀ (by norm_num),
        Finset.mul_sum,← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    refine le_trans (b := ∑ _ ∈ Finset.range 1025, (2.1e-23:ℝ))
        (Finset.sum_le_sum fun i hi => ?_) (by norm_num)
    have w := response_bound h k (Finset.mem_range.mp hi)
    have m := perturbed ((ComplexProfile.mesh_bound hi).trans (by norm_num)) e hu w hv hd
    have y := approx_error (r i (Finset.mem_range.mp hi)) (Finset.mem_range.mp hi)
        b l (by norm_num : |(0:ℝ)| ≤ 10) w
    unfold response at m y
    rw [P.base_eq] at m y
    exact (chain m y).trans (by norm_num)

/- Clear the powers of 48 and of the fixed signal unit before evaluating the
Taylor polynomial. Every term then has the same integer denominator. -/
def spatial (k : ℕ) : ℤ := 48^(32-k)
def baseD : ℤ := 48^32 * (B:ℤ)^3

def squareN (a : Ledger) (u : ℤ) (k : ℕ) : ℤ :=
    let x := 60*(B:ℤ)+u
    spatial k * (coeff a 2 k - 2*x*coeff a 1 k + x^2*coeff a 0 k)

def firstN (a : Ledger) (u : ℤ) (k : ℕ) : ℤ :=
    spatial k * ((B:ℤ)*coeff a 1 k - (60*(B:ℤ)+u)*B*coeff a 0 k)

def partN (a : Ledger) (u c : ℤ) (k : ℕ) : ℤ :=
    B*(squareN a u (k+1) - 2*firstN a u k) - (u-c)*squareN a u k

def priceN (a : Ledger) (u c : ℤ) : ℤ :=
    ∑ k ∈ Finset.range 32, partN a u c k * (u-c)^k *
        (B:ℤ)^(31-k) * (Nat.factorial 31 / Nat.factorial k : ℕ)

def priceD : ℤ := baseD * (B:ℤ)^32 * Nat.factorial 31

theorem spatial_eq {k : ℕ} (h : k ≤ 32) :
        (spatial k:ℝ) = 48^32 / (48:ℝ)^k := by
    rw [spatial,Int.cast_pow,Int.cast_ofNat,eq_div_iff (by positivity),← pow_add,
        Nat.sub_add_cancel h]

theorem part_eq (a : Ledger) (u c : ℤ) {k : ℕ} (h : k < 32) :
        (partN a u c k:ℝ) = baseD * (B:ℝ) * component a 0 (frac u) (frac c) k := by
    have w (j : ℕ) (hj : j ≤ 32) :
            (squareN a u j:ℝ) = baseD * second a (60+frac u) j := by
        unfold squareN baseD second frac M
        push_cast
        rw [spatial_eq hj]
        field_simp [bp.ne']
        ring
    have f : (firstN a u k:ℝ) = baseD * (M a 1 k - (60+frac u)*M a 0 k) := by
        unfold firstN baseD frac M
        push_cast
        rw [spatial_eq h.le]
        field_simp [bp.ne']
        ring
    rw [partN,Int.cast_sub,Int.cast_mul,Int.cast_natCast,Int.cast_sub,Int.cast_mul,
        Int.cast_ofNat,Int.cast_mul,Int.cast_sub,w _ h,w _ h.le,f,component]
    simp only [zero_mul,add_zero,frac]
    field_simp [bp.ne']
    ring

theorem price_eq (a : Ledger) (u c : ℤ) :
        (priceN a u c : ℝ) = priceD * totalCost a 0 (frac u) (frac c) := by
    rw [priceN,Int.cast_sum,totalCost,Finset.mul_sum]
    refine Finset.sum_congr rfl fun k hk => ?_
    have h := Finset.mem_range.mp hk
    have l : k ≤ 31 := by omega
    have t : (B:ℝ)^(31-k) = (B:ℝ)^31 / (B:ℝ)^k := by
        rw [eq_div_iff (pow_ne_zero _ bp.ne'),← pow_add,Nat.sub_add_cancel l]
    rw [priceD]
    simp only [Int.cast_mul,Int.cast_pow,Int.cast_sub,Int.cast_natCast]
    rw [Nat.cast_div (Nat.factorial_dvd_factorial l) (by positivity : (k.factorial:ℝ) ≠ 0),
        t,part_eq a u c h]
    rw [show frac u - frac c = ((u:ℝ)-c)/B by rw [frac,frac,sub_div],div_pow]
    field_simp [bp.ne']

theorem price_bound (h : Band P.curve) (k : Band Q.curve)
        (gap : |center P.curve - center Q.curve| ≤ 10)
        {u c : ℝ} (hu : |u| ≤ 40) (hc : |u-c| ≤ 0.1401) :
        |totalCost (receiverLedger P Q) 0 u c| ≤ 1e10 := by
    let f := predictedRow (both (accumulate P P.base)) (both (accumulate Q P.base))
    have r : ∀ i < 1025, Accurate (response P Q) i (f i) := fun _ hi =>
        row_accurate h k gap hi
    rw [receiverLedger,collect (a := capture f) r (capture_eq f)]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    refine le_trans (b := ∑ _ ∈ Finset.range 1025, (4e6:ℝ))
        (Finset.sum_le_sum fun i hi => ?_) (by norm_num)
    obtain ⟨p,e⟩ := (r i (Finset.mem_range.mp hi)).size
    have w : |W (f i)| ≤ 1 := by
        rw [W,abs_of_nonneg (by positivity : 0 ≤ ((f i).w:ℝ)/B),div_le_one bp]
        exact_mod_cast p
    have g : |G (f i)| ≤ 120 := by
        rw [G,abs_of_nonneg (by positivity : 0 ≤ ((f i).g:ℝ)/B),div_le_iff₀ bp]
        exact_mod_cast e
    have l := ComplexProfile.mesh_bound hi
    have t : |loc i * (u-c)| ≤ 1.5 := by
        rw [abs_mul]
        exact (mul_le_mul l hc (abs_nonneg _) (by norm_num)).trans (by norm_num)
    have b : |G (f i) - 60 - u| ≤ 220 := by
        linarith only [abs_sub (G (f i) - 60) u,abs_sub (G (f i)) 60,
            show |(60:ℝ)| = 60 by norm_num,g,hu]
    have a : |loc i - (u-c)| ≤ 11 := (abs_sub _ _).trans (by linarith only [l,hc])
    have z := (CoreStartBase.Observation.approx t).2
    rw [approxTerm,abs_mul,abs_mul]
    refine (mul_le_mul (mul_le_mul w z (abs_nonneg _) (by norm_num)) (show
        |slopeTest 0 u (loc i-(u-c)) (G (f i)-60)| ≤ 600000 from ?_) (abs_nonneg _)
        (by norm_num)).trans (by norm_num)
    simp only [slopeTest,add_zero]
    refine (abs_sub _ _).trans ?_
    rw [abs_mul,abs_pow,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)]
    linarith only [mul_le_mul a (pow_le_pow_left₀ (abs_nonneg _) b 2)
        (sq_nonneg _) (by norm_num),b]

open CoreStartBase.Source.Fixed.Pi (constant)

def normal (u c : ℤ) : Fraction :=
    let t := decay ((u-c).natAbs^2) (2*B^2)
    ⟨(constant:ℤ)*t,10^90*(scale512:ℤ),by have := spos; positivity⟩

theorem normal_eq (u c : ℤ) :
        |(normal u c).real - normalizer (frac u) (frac c)| ≤ 2e-90 := by
    have e := (decay_spec ((u-c).natAbs^2) (by norm_num [B] : 0 < 2*B^2)).2
    rw [Nat.cast_pow,Int.cast_natAbs,Int.cast_abs,sq_abs,Int.cast_sub,Nat.cast_mul,
        Nat.cast_ofNat,Nat.cast_pow,show ((u:ℝ)-c)^2/(2*(B:ℝ)^2) =
            (frac u-frac c)^2/2 by unfold frac; ring] at e
    have w : |(constant:ℝ)/10^90| ≤ 1 := by norm_num [constant]
    have t : |exp (-((frac u-frac c)^2/2))| ≤ 1 := by
        rw [Real.abs_exp, Real.exp_le_one_iff]
        exact neg_nonpos.mpr (by positivity)
    have h := mul_error w t CoreStartBase.Source.Fixed.Pi.density e
    simp only [normal,Fraction.real,Int.cast_mul,Int.cast_natCast,Int.cast_pow,
        Int.cast_ofNat,mul_div_mul_comm]
    exact h.trans (by norm_num)

def output (a : Ledger) (v d : ℤ) : Fraction :=
    let q := normal v d
    ⟨q.num * priceN a v d,q.den*priceD*96,
        mul_pos (mul_pos q.pos (by unfold priceD baseD B; positivity)) (by decide)⟩

theorem output_eq (a : Ledger) (v d : ℤ) :
        (output a v d).real =
            (normal v d).real * totalCost a 0 (frac v) (frac d) / 96 := by
    have p : (0:ℝ) < priceD := by unfold priceD baseD B; positivity
    simp only [output,Fraction.real,Int.cast_mul,Int.cast_ofNat,price_eq,← div_div]
    rw [← div_mul_eq_mul_div,mul_div_assoc,mul_div_cancel_left₀ _ p.ne']

theorem output_error (h : Band P.curve) (k : Band Q.curve)
        (gap : |center P.curve - center Q.curve| ≤ 10)
        {u : ℝ} (hu : |u-center P.curve| ≤ 0.14)
        {v d : ℤ} (hv : |frac v-u| ≤ 1e-35) (hd : |frac d-center P.curve| ≤ 1e-35) :
        |frac ((output (receiverLedger P Q) v d).round B) - approx P.curve Q.curve u|
            ≤ 4e-22 := by
    have e : |u| ≤ 39 := by
        linarith only [hu,h.signal,abs_sub_abs_le_abs_sub u (center P.curve)]
    have l : |frac v| ≤ 40 := by linarith only [e,hv,abs_sub_abs_le_abs_sub (frac v) u]
    have b : |frac v-frac d| ≤ 0.1401 := by
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp hu,abs_le.mp hv,abs_le.mp hd]
    have a := price_bound h k gap l b
    have t : |(output (receiverLedger P Q) v d).real -
            sampled (receiverLedger P Q) v d| ≤ 1e-80 := by
        rw [output_eq,sampled,← sub_div,← sub_mul,abs_div,abs_mul]
        exact (div_le_div_of_nonneg_right
            (mul_le_mul (normal_eq v d) a (abs_nonneg _) (by norm_num))
            (abs_nonneg _)).trans (by norm_num)
    have z := sampled_error h k gap hu hv hd
    rw [abs_sub_comm] at z
    exact (chain (roundB _) (chain t z)).trans (by norm_num)

structure Phase where
    panel : Panel
    left : Ledger
    right : Ledger
    own : Ledger

def prepare (L P R : Panel) : Phase :=
    let own := both (accumulate P P.base)
    let pair := fun Q => capture (predictedRow own (both (accumulate Q P.base)))
    ⟨P,pair L,pair R,capture (predictedRow own own)⟩

def sample (a : Phase) (x : Fraction) : ℤ :=
    let u := a.panel.signal x
    let v := u.round B
    let d := a.panel.base.round B
    let term := fun q => (output q v d).round B
    ((u.sub (a.panel.loc x)).portion 25 (by decide)).round B +
        (term a.left + term a.right - term a.own)

theorem sample_error {L R : Panel} (l : Band L.curve) (h : Band P.curve)
        (r : Band R.curve) (hl : |center P.curve - center L.curve| ≤ 10)
        (hr : |center P.curve - center R.curve| ≤ 10)
        {x : Fraction} (hx : |x.real| ≤ 1) :
        |frac (sample (prepare L P R) x) - balance L.curve P.curve R.curve x.real| ≤ 1e-20 := by
    have a := roundB (P.signal x)
    have b := roundB P.base
    have z := roundB (((P.signal x).sub (P.loc x)).portion 25 (by decide))
    rw [Fraction.real_portion,Fraction.real_sub,P.signal_eq h,P.loc_eq,Nat.cast_ofNat] at z
    rw [P.signal_eq h] at a
    rw [P.base_eq] at b
    have e := abs_le.mp (output_error h l hl (h.dev hx) a b)
    have f := abs_le.mp (output_error h r hr (h.dev hx) a b)
    have g := abs_le.mp (output_error h h (by simp) (h.dev hx) a b)
    have add (s t : ℤ) : frac (s+t) = frac s + frac t := by
        rw [frac,frac,frac,Int.cast_add,add_div]
    have sub (s t : ℤ) : frac (s-t) = frac s - frac t := by
        rw [frac,frac,frac,Int.cast_sub,sub_div]
    have t : prepare L P R =
            ⟨P,receiverLedger P L,receiverLedger P R,receiverLedger P P⟩ := rfl
    simp only [t,sample,add,sub,balance,abs_le]
    constructor <;> linarith only [abs_le.mp z,e,f,g]

open Interpolate
open Interpolate.Cosine (S Check grid val sizeTest size_sound)

def node (a : ℤ) : Fraction := ⟨a,S,by norm_num [S]⟩

variable {d k : ℕ} {D : ℤ} {A : Fin (n+1) → Data.Row m}

def matrix (A : Fin (n+1) → Data.Row m) (D : ℤ) (hd : 0 < D)
        (w : Fraction) (u : Fin d → ℤ) (v : Fin k → ℤ) (i : Fin (n+1))
        (j : Fin d) (l : Fin k) : ℤ :=
    let z := w.times (node (u j))
    let row := fun k => panel (A k) D hd z
    sample (prepare (row (prev i)) (row i) (row (next i))) (node (v l))

theorem matrix_error (hd : 0 < D) (hv : Valid D A) {w : Fraction} (hw : |w.real| ≤ 1)
        {u : Fin d → ℤ} {v : Fin k → ℤ} {h₁ : 0 < d ∧ d ≤ 200} {h₂ : 0 < k ∧ k ≤ 200}
        (gu : Check u) (gv : Check v) (i : Fin (n+1)) (j : Fin d) (l : Fin k) :
        |frac (matrix A D hd w u v i j l) -
            samples A D w.real i (grid h₁ gu) (grid h₂ gv) j l| ≤ 1e-20 := by
    let z := w.times (node (u j))
    let f := fun k => panel (A k) D hd z
    have m : |z.real| ≤ 1 := by
        rw [show z = w.times (node (u j)) from rfl,Fraction.real_times,abs_mul]
        exact mul_le_one₀ hw (abs_nonneg _) ((grid h₁ gu).mem j)
    have b (k) : Band (f k).curve := by
        rw [show f k = panel (A k) D hd z from rfl,Panel.curve_eq]
        exact band hd m (hv k).1
    have p (k) (h : Data.close D (A i) (A k)) :
            |center (f i).curve - center (f k).curve| ≤ 10 := by
        simp only [f,Panel.curve_eq]
        exact Data.gap hd m h
    have t := sample_error (b (prev i)) (b i) (b (next i)) (p _ (hv i).2.1)
        (p _ (hv i).2.2) (x := node (v l)) ((grid h₂ gv).mem l)
    simp only [f,Panel.curve_eq] at t
    rw [show z.real = w.real * (grid h₁ gu).node j from Fraction.real_times _ _] at t
    exact t

end Numeric

open Numeric (Fraction)
open Interpolate.Cosine

def full : Fraction := ⟨1,1,by decide⟩
def narrow : Fraction := ⟨1,25,by decide⟩

namespace Numeric

open CoreStartBase.Source.Fixed (B)

/- Write each term as the product of a power of the signal displacement
and a cubic in that displacement. Collecting the cubics once per receiver
gives a single polynomial to evaluate at all position nodes. -/
structure Cubic where
    a : ℤ
    b : ℤ
    c : ℤ
    d : ℤ

def Cubic.atX (p : Cubic) (x : ℤ) := p.a + x*(p.b + x*(p.c + x*p.d))

def jet (q : Ledger) (v : ℤ) (k : ℕ) : Cubic :=
    let w := (B:ℤ)^(31-k) * (Nat.factorial 31 / Nat.factorial k : ℕ)
    let X := 60*(B:ℤ) + v
    let l := fun j => spatial j * (2*X*coeff q 0 j - 2*coeff q 1 j)
    let m := fun j => spatial j * coeff q 0 j
    ⟨w * (B*(squareN q v (k+1) - 2*firstN q v k)),
        w * (B*(l (k+1) + 2*B*m k) - squareN q v k),
        w * (B*m (k+1) - l k), -w * m k⟩

structure Series where
    a : ℤ
    b : ℤ
    c : ℤ
    tail : List ℤ

def Series.atX (p : Series) (x : ℤ) :=
    p.a + x*(p.b + x*(p.c + x*p.tail.foldr (fun b y => b + x*y) 0))

def combine (p : Cubic) (q : Series) : Series :=
    ⟨p.a,p.b+q.a,p.c+q.b,(p.d+q.c) :: q.tail⟩

def seriesOf (f : ℕ → Cubic) : ℕ → ℕ → Series
    | 0, _ => ⟨0,0,0,[]⟩
    | n+1, k => combine (f k) (seriesOf f n (k+1))

def fastPrice (q : Ledger) (v c : ℤ) := (seriesOf (jet q c) 32 0).atX (v-c)

theorem jet_eq (q : Ledger) (c v : ℤ) (k : ℕ) :
        (jet q c k).atX (v-c) = partN q v c k * (B:ℤ)^(31-k) *
            (Nat.factorial 31 / Nat.factorial k : ℕ) := by
    simp only [jet,Cubic.atX,partN,squareN,firstN]
    ring

theorem combine_eq (p : Cubic) (q : Series) (x : ℤ) :
        (combine p q).atX x = p.atX x + x*q.atX x := by
    simp only [combine,Series.atX,Cubic.atX,List.foldr_cons]
    ring

theorem series_eq (f : ℕ → Cubic) (n k : ℕ) (x : ℤ) :
        (seriesOf f n k).atX x =
            ∑ j ∈ Finset.range n, (f (k+j)).atX x * x^j := by
    induction n generalizing k with
    | zero => simp [seriesOf,Series.atX]
    | succ n ih =>
        rw [seriesOf,combine_eq,ih,Finset.sum_range_succ',Finset.mul_sum]
        simp only [Nat.add_zero,pow_zero,mul_one,add_comm _ ((f k).atX x)]
        congr 1
        apply Finset.sum_congr rfl
        intro j _
        rw [show k+1+j = k+(j+1) by omega,pow_succ]
        ring

theorem fastPrice_eq (q : Ledger) (v c : ℤ) : fastPrice q v c = priceN q v c := by
    rw [fastPrice,series_eq,priceN]
    apply Finset.sum_congr rfl
    intro j _
    rw [Nat.zero_add,jet_eq]
    ring

def fastSample (a : Phase) (x : Fraction) : ℤ :=
    let u := a.panel.signal x
    let v := u.round B
    let d := a.panel.base.round B
    let q := normal v d
    let term := fun r => q.num * fastPrice r v d * B / (q.den*priceD*96)
    ((u.sub (a.panel.loc x)).portion 25 (by decide)).round B +
        (term a.left + term a.right - term a.own)

theorem fastSample_eq (a : Phase) (x : Fraction) : fastSample a x = sample a x := by
    simp only [fastSample,sample,output,Fraction.round,fastPrice_eq]

def each (f : ℕ → Bool) : ℕ → Bool
    | 0 => true
    | n+1 => each f n && f n

theorem each_iff (f : ℕ → Bool) (n : ℕ) :
        each f n = true ↔ ∀ i < n, f i = true := by
    induction n with
    | zero => simp [each]
    | succ n ih =>
        rw [each,Bool.and_eq_true,ih]
        exact ⟨fun ⟨h,k⟩ i hi => if e : i = n then e.symm ▸ k else h i (by omega),
            fun h => ⟨fun i hi => h i (by omega),h n (by omega)⟩⟩

variable {d k m n : ℕ} {A : Fin (n+1) → Data.Row m} {D : ℤ}
variable [NeZero k]

/- Each word stores a signed sample with a fixed offset. Equality and
the sample bound are checked separately for every word, so the producer
needs no arithmetic assumptions about packing. -/
def readCell (a j : ℕ) : ℤ := ((a >>> (116*j)) &&& (2^116-1) : ℕ) - (2:ℤ)^115

def phaseAt (A : Fin (n+1) → Data.Row m) (D : ℤ) (hd : 0 < D)
        (w : Fraction) (i : Fin (n+1)) (z : ℤ) : Phase :=
    let f := fun k => panel (A k) D hd (w.times (node z))
    prepare (f (prev i)) (f i) (f (next i))

def rowTest (p : Phase) (v : Fin k → ℤ) (a : ℕ) :=
    each (fun j =>
        let y := readCell a j
        y == fastSample p (node (v (Fin.ofNat k j))) && decide (|y| ≤ (10:ℤ)^35)) k

theorem read_of_test {p : Phase} {v : Fin k → ℤ} {a : ℕ}
        (ok : rowTest p v a = true) (l : Fin k) :
        readCell a l = sample p (node (v l)) ∧ |readCell a l| ≤ (10:ℤ)^35 := by
    have h := (each_iff _ _).mp ok l.val l.isLt
    have e : Fin.ofNat k l.val = l := Fin.ext (Nat.mod_eq_of_lt l.isLt)
    simpa only [e,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,fastSample_eq] using h

open Interpolate.Cosine (eval costInt transform sizeTest S)

def sumZ (f : ℕ → ℤ) : ℕ → ℤ
    | 0 => 0
    | n+1 => sumZ f n + f n

theorem sumZ_eq (f : ℕ → ℤ) (n : ℕ) : sumZ f n = ∑ i : Fin n, f i := by
    induction n with
    | zero => simp [sumZ]
    | succ n ih => rw [sumZ,ih,Fin.sum_univ_castSucc]; rfl

def kernelEntry (u : Fin k → ℤ) (j i : ℕ) :=
    Interpolate.Cosine.factor j * eval (u (Fin.ofNat k i)) j

theorem kernelEntry_eq (u : Fin k → ℤ) (j i : Fin k) :
        kernelEntry u j i = Interpolate.Cosine.entry u j i := by
    have e : Fin.ofNat k i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
    rw [kernelEntry,e]
    rfl

variable [NeZero d]

def readRow (a k i : ℕ) := (a >>> (116*k*i)) &&& (2^(116*k)-1)

end Numeric

namespace Numeric
set_option exponentiation.threshold 8192

open Interpolate.Cosine (eval Check S val costInt transform sizeTest grid)
variable {d k : ℕ} [NeZero d] [NeZero k] {u : Fin d → ℤ} {v : Fin k → ℤ}

def sumN (f : ℕ → ℕ) : ℕ → ℕ
    | 0 => 0
    | n+1 => sumN f n + f n

theorem sumN_eq (f : ℕ → ℕ) (n : ℕ) :
        sumN f n = ∑ i ∈ Finset.range n, f i := by
    induction n with
    | zero => rfl
    | succ n ih => rw [sumN,ih,Finset.sum_range_succ]

theorem sumN_fin (f : ℕ → ℕ) (n : ℕ) : sumN f n = ∑ i : Fin n, f i := by
    induction n with
    | zero => simp [sumN]
    | succ n ih => rw [sumN,ih,Fin.sum_univ_castSucc]; rfl

def weightWord (u : Fin d → ℤ) (i j : ℕ) := (kernelEntry u j i + 3*S).toNat

theorem boundedEntry (hs : 0 < d ∧ d ≤ 200) (h : Check u) (j i : Fin d) :
        |kernelEntry u j i| ≤ 3*S := by
    have m := (grid hs h).mem i
    have e := eval_spec _ m (show j.val < 512 by omega)
    have z : |val (eval (u i) j)| ≤ 1.1 := by
        change |val (eval (u i) j) - Reference.mode (val (u i)) j| ≤ _ at e
        have t : |Reference.mode (val (u i)) j| ≤ 1 := abs_mode_le m j
        linarith only [t,
            abs_sub_abs_le_abs_sub (val (eval (u i) j)) (Reference.mode (val (u i)) j),e]
    rw [val,abs_div,abs_of_pos Interpolate.Cosine.pos,
        div_le_iff₀ Interpolate.Cosine.pos] at z
    have p : |eval (u i) j| ≤ 11*10^79 := by
        exact_mod_cast (show |(eval (u i) j:ℝ)| ≤ (11:ℝ)*10^79 by norm_num [S] at z ⊢; exact z)
    rw [kernelEntry_eq,Interpolate.Cosine.entry,Interpolate.Cosine.factor,abs_mul]
    split <;> norm_num [S] <;> linarith only [p]

theorem weightWord_eq (hs : 0 < d ∧ d ≤ 200) (h : Check u) (i j : Fin d) :
        (weightWord u i j : ℤ) = Interpolate.Cosine.entry u j i + 3*S ∧
            weightWord u i j ≤ 6*10^80 := by
    have e := abs_le.mp (boundedEntry hs h j i)
    rw [weightWord,Int.toNat_of_nonneg (by linarith only [e])]
    constructor
    · rw [kernelEntry_eq]
    rw [Int.toNat_le]
    norm_num [S] at e ⊢
    linarith only [e]

def column (u : Fin d → ℤ) (i : ℕ) :=
    sumN (fun j => weightWord u i j <<< (1248*j)) d

theorem column_eq (u : Fin d → ℤ) (i : ℕ) : column u i = pack d (weightWord u i) := by
    simp only [column,sumN_eq,pack,Nat.shiftLeft_eq,pow_mul,radix]

def weightedSum (u : Fin d → ℤ) (a : ℕ → ℕ) := sumN (fun i => column u i * a i) d

theorem weightedSum_eq (hs : 0 < d ∧ d ≤ 200) (h : Check u)
        {a : ℕ → ℕ} (ha : ∀ i : Fin d, a i ≤ 10^120) (j : Fin d) :
        (digit (weightedSum u a) j : ℤ) =
            ∑ i, (Interpolate.Cosine.entry u j i + 3*S)*(a i:ℤ) := by
    have p : weightedSum u a = pack d (fun m => ∑ i : Fin d, weightWord u i m * a i) := by
        simp only [weightedSum,sumN_fin,column_eq,pack_mul]
        simp only [pack,Finset.sum_mul]
        rw [Finset.sum_comm]
    have b (m : ℕ) (hm : m < d) :
            (∑ i : Fin d, weightWord u i m * a i) < radix := by
        refine lt_of_le_of_lt (b := ∑ _ : Fin d, (6*10^80 : ℕ) * 10^120)
            (Finset.sum_le_sum fun i _ => Nat.mul_le_mul
                (weightWord_eq hs h i ⟨m,hm⟩).2 (ha i)) ?_
        simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,smul_eq_mul]
        exact lt_of_le_of_lt (Nat.mul_le_mul_right _ hs.2) (by norm_num [radix])
    rw [p,pack_digit b j.isLt,Nat.cast_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [Nat.cast_mul,(weightWord_eq hs h i j).1]

def vector (u : Fin d → ℤ) (a : ℕ → ℤ) (j : ℕ) : ℤ :=
    (digit (weightedSum u (fun i => (a i).toNat)) j : ℤ) -
        digit (weightedSum u (fun i => (-a i).toNat)) j - 3*S*sumZ a d

theorem vector_eq (hs : 0 < d ∧ d ≤ 200) (h : Check u)
        {a : ℕ → ℤ} (ha : ∀ i : Fin d, |a i| ≤ 10^120) (j : Fin d) :
        vector u a j = transform u (fun i => a i) j := by
    have p (i : Fin d) : (a i).toNat ≤ 10^120 := by
        rw [Int.toNat_le]
        exact_mod_cast (abs_le.mp (ha i)).2
    have l (i : Fin d) : (-a i).toNat ≤ 10^120 := by
        rw [Int.toNat_le]
        exact_mod_cast neg_le.mp (abs_le.mp (ha i)).1
    rw [vector,weightedSum_eq hs h p j,weightedSum_eq hs h l j,sumZ_eq,
        transform,Finset.mul_sum,← Finset.sum_sub_distrib,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    rw [← mul_sub,show ((a i).toNat:ℤ) - (-a i).toNat = a i by omega]
    ring

def vectorCost (u : Fin d → ℤ) (v : Fin k → ℤ) (a : ℕ) : ℤ :=
    let h := fun i => vector v (readCell (readRow a k i))
    sumZ (fun r => sumZ (fun j => |vector u (fun i => h i r) j|) d) k

theorem vectorCost_eq (hd : 0 < d ∧ d ≤ 200) (hk : 0 < k ∧ k ≤ 200)
        (hu : Check u) (hv : Check v) (a : ℕ)
        (bound : ∀ i : Fin d, ∀ j : Fin k, |readCell (readRow a k i) j| ≤ 10^35) :
        vectorCost u v a = costInt u v (fun i l => readCell (readRow a k i) l) := by
    let cell := fun i => readCell (readRow a k i)
    have row (i : Fin d) (r : Fin k) :
            vector v (cell i) r = transform v (fun j => cell i j) r :=
        vector_eq hk hv (a := cell i)
            (fun j => (bound i j).trans (by norm_num)) r
    have cap (r : Fin k) (i : Fin d) : |vector v (cell i) r| ≤ 10^120 := by
        rw [row,transform]
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        refine le_trans (b := ∑ _ : Fin k, 3*S*(10:ℤ)^35) (Finset.sum_le_sum ?_) ?_
        · intro j _
          rw [abs_mul,← kernelEntry_eq]
          exact mul_le_mul (boundedEntry hk hv r j) (bound i j) (abs_nonneg _)
              (by norm_num [S])
        simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul]
        have h : (k:ℤ) ≤ 200 := by exact_mod_cast hk.2
        norm_num [S]
        linarith
    simp only [vectorCost,costInt,sumZ_eq]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    apply Finset.sum_congr rfl
    intro r _
    rw [vector_eq hd hu (a := fun i => vector v (cell i) r) (cap r) j]
    congr 2
    exact funext fun i => row i r

variable {m : ℕ} {A : Fin (n+1) → Data.Row m} {D : ℤ}

theorem certify (hd : 0 < D) (w : Fraction)
        (u : Fin d → ℤ) (v : Fin k → ℤ) (i : Fin (n+1)) (a : ℕ) (L : ℤ)
        (du : 0 < d ∧ d ≤ 200) (dv : 0 < k ∧ k ≤ 200) (gu : Check u) (gv : Check v)
        (h : ∀ j, rowTest (phaseAt A D hd w i (u j)) v (readRow a k j) = true)
        (b : vectorCost u v a * 10^18 ≤ L*(S*d*(S*k*Interpolate.Cosine.U))) :
        sizeTest u v (matrix A D hd w u v i) L := by
    have e : matrix A D hd w u v i =
            fun (j : Fin d) (l : Fin k) => readCell (readRow a k j) l := by
        funext j l
        exact (read_of_test (h j) l).1.symm
    rw [e]
    rw [vectorCost_eq du dv gu gv _ (fun i j => (read_of_test (h i) j).2)] at b
    exact ⟨fun j l => (read_of_test (h j) l).2,b⟩

/- The producer only suggests integers. Each row is compared to the
original data and the transform is checked on these same integers. -/
def rowCode (p : Phase) (v : Fin k → ℤ) : ℕ :=
    (List.finRange k).foldr (fun l a =>
        (a <<< 116) + (sample p (node (v l)) + 2^115).toNat) 0

def boardCode (f : Fin d → Phase) (v : Fin k → ℤ) : ℕ :=
    (List.finRange d).foldr (fun j a => (a <<< (116*k)) + rowCode (f j) v) 0

end Numeric

namespace Numeric

open Interpolate Interpolate.Cosine

variable {m k d : ℕ} {D : ℤ} {A : Fin (n+1) → Data.Row m}

def Facing (A : Fin (n+1) → Data.Row m) (D : ℤ) (hd : 0 < D)
        (w : Fraction) (u : Fin d → ℤ) (L : ℤ) : Prop :=
    ∀ i : Fin (n+1), n ≤ 2*i.val →
        sizeTest u nodes39 (matrix A D hd w u nodes39 i) L

theorem compact (hd : 0 < D) (hv : Valid D A) (e : Reflection.sym A)
        {K : ℤ} (ha : ComplexProfile.Good K D A) (hk : 4 ≤ K)
        {w : Fraction} (hw : |w.real| ≤ 1) {u : Fin d → ℤ}
        {R : ℝ} (hr : 4 * |w.real| * R ≤ K) (G : Rule d R 5e-16)
        (gu : Check u) (eg : G.toGrid = grid G.size gu)
        {L : ℤ} (ok : Facing A D hd w u L)
        (i : Fin (n+1)) {x y : ℝ} (hx : |x| ≤ 1) (hy : |y| ≤ 1) :
        |Data.profile A D i (w.real*x) y| ≤ L / 1e18 + 3.01e-15 := by
    refine Reflection.fold hd hv e hw (fun j hj t s ht hs => ?_) i hx hy
    have r := uniform hd hv ha hk j hw hr G spaceRule
        (fun p l => frac (matrix A D hd w u nodes39 j p l))
        (fun p l => by
            rw [eg]
            exact matrix_error (h₂ := spaceRule.size) hd hv hw gu good39 j p l) ht hs
    have b := size_sound (hd := G.size) (hk := spaceRule.size) gu good39 (ok j hj)
    rw [eg] at r
    refine r.trans ?_
    refine (add_le_add b (le_refl (3e-15:ℝ))).trans ?_
    linarith only

end Numeric

namespace Numeric

open Interpolate.Cosine (sizeTest)
section Certificates
set_option maxRecDepth 48000
set_option maxHeartbeats 800000000
set_option Elab.async false

open Lean Elab Command in
run_cmd
    let emit := fun {m n d : ℕ} (A : Fin (n+1) → Data.Row m) (D : ℤ) (hd : 0 < D)
            (w : Fraction) (u : Fin d → ℤ) (a scale grid valid : Term)
            (limit : ℕ) (label : String) => do
        let denom := quote D.toNat
        let threshold := quote limit
        let mut tiles : Array (TSyntax `tactic) := #[]
        for i in [n/2:n+1] do
            let values := boardCode (fun j =>
                phaseAt A D hd w (Fin.ofNat (n+1) i) (u j)) nodes39
            let key := Name.mkSimple s!"{label}Block{i}"
            let tab := mkIdent key
            liftCoreM <| addDecl (.defnDecl {
                name := (← getCurrNamespace) ++ key
                levelParams := []
                type := mkConst ``Nat
                value := mkNatLit values
                hints := .regular 1
                safety := .safe })
            let mut rows : Array (TSyntax `tactic) := #[]
            for j in [:d] do
                let name := mkIdent (.mkSimple s!"{label}Row{i}_{j}")
                elabCommand (← `(theorem $name :
                        rowTest (phaseAt $a $denom (by norm_num)
                            $scale $(quote i) ($grid $(quote j))) nodes39
                            (readRow $tab 39 $(quote j)) = true := by
                    decide +kernel))
                rows := rows.push (← `(tactic| exact $name))
            let proof := mkIdent (.mkSimple s!"{label}Tile{i}")
            elabCommand (← `(theorem $proof :
                    sizeTest $grid nodes39 (matrix $a $denom (by norm_num)
                        $scale $grid nodes39 $(quote i)) $threshold := by
                refine certify _ _ _ _ _ $tab _ (by decide) (by decide)
                    $valid good39 ?_ (by decide +kernel)
                intro j
                fin_cases j
                $rows:tactic*))
            tiles := tiles.push (← `(tactic| exact $proof))
        let name := mkIdent (.mkSimple s!"{label}Verified")
        elabCommand (← `(theorem $name :
                Facing $a $denom (by norm_num) $scale $grid $threshold := by
            intro i hi
            fin_cases i
            all_goals try exact absurd hi (by decide)
            $tiles:tactic*))
    emit (Data.long true) (10^15) (by norm_num) narrow nodes12
        (← `(Data.long true)) (← `(narrow)) (← `(nodes12)) (← `(good12)) 25000 "final"
    emit (Data.long false) (10^15) (by norm_num) full nodes16
        (← `(Data.long false)) (← `(full)) (← `(nodes16)) (← `(good16)) 100000 "fixed"
    emit Data.short (10^14) (by norm_num) full nodes64
        (← `(Data.short)) (← `(full)) (← `(nodes64)) (← `(good64)) 1000000 "early"

end Certificates
end Numeric

theorem early_residual :
        ∀ e, (∀ l, RankBox e l) → Moving e → ∀ i, ∀ t ∈ Ioo (0:ℝ) 1,
            |(early e).error i t| ≤ 2e-12 := by
    intro e _ h i t _
    obtain ⟨s,hs,b⟩ := early_error e h i t
    have r : |16*midpoint e.toFirst/3| ≤ 1 := by
        rw [abs_div,abs_mul]
        norm_num
        linarith [h.shift]
    have a := Numeric.compact (by norm_num) short_valid Reflection.short_sym
        ComplexProfile.short_good (by decide)
        (w := full) (by norm_num [full,Fraction.real]) (by norm_num [full,Fraction.real])
        startRule good64 rfl (L := 1000000) Numeric.earlyVerified i r hs
    rw [show full.real = 1 by norm_num [full,Fraction.real],one_mul] at a
    norm_num only [Int.cast_ofNat] at a
    linarith only [a,(abs_sub_abs_le_abs_sub _ _).trans b]

theorem fixed_residual :
        ∀ q, fixedZone q → ∀ i, ∀ t ∈ Ioo (0:ℝ) 1, |(fixedBoard q).error i t| ≤ 2e-12 := by
    intro q h i t _
    obtain ⟨s,hs,b⟩ := fixed_error q h i t
    have r : |200*midpoint q.toFirst| ≤ 1 := by
        rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 200)]
        linarith [h.1]
    have a := Numeric.compact (by norm_num) (long_valid false) (Reflection.long_sym false)
        (ComplexProfile.long_good false)
        (by decide) (w := full) (by norm_num [full,Fraction.real])
        (by norm_num [full,Fraction.real]) fixedRule good16 rfl
        (L := 100000) Numeric.fixedVerified i r hs
    rw [show full.real = 1 by norm_num [full,Fraction.real],one_mul] at a
    norm_num only [Int.cast_ofNat] at a
    linarith only [a,(abs_sub_abs_le_abs_sub _ _).trans b]

theorem final_residual :
        ∀ q, finalZone q → ∀ i, ∀ t ∈ Ioo (0:ℝ) 1, |(movingBoard q).error i t| ≤ 3e-14 := by
    intro q h i t _
    obtain ⟨s,hs,b⟩ := final_error q h i t
    have r : |5000*midpoint q.toFirst| ≤ 1 := by
        rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 5000)]
        linarith [h.1]
    have a := Numeric.compact (by norm_num) (long_valid true) (Reflection.long_sym true)
        (ComplexProfile.long_good true)
        (by decide) (w := narrow) (by norm_num [narrow,Fraction.real])
        (by norm_num [narrow,Fraction.real]) finalRule good12 rfl
        (L := 25000) Numeric.finalVerified i r hs
    rw [show narrow.real*(5000*midpoint q.toFirst) = 200*midpoint q.toFirst by
        norm_num [narrow,Fraction.real]; ring] at a
    norm_num only [Int.cast_ofNat] at a
    linarith only [a,(abs_sub_abs_le_abs_sub _ _).trans b]

end

end Witsenhausen.Anchor.Discharge.CalSheetResidual
