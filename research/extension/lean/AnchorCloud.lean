import AnchorCount

/-! Posterior calculus for arbitrary positive populations. The Gaussian factor
controls every polynomial moment, including those for unbounded exterior laws. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

structure Cloud where
    μ : Measure ℝ
    finite : IsFiniteMeasure μ
    live : 0 < μ.real univ

attribute [instance] Cloud.finite

variable {f g : ℝ → ℝ}

theorem moderate_pow (n : ℕ) : Moderate (fun x => x^n) := by
    induction n with
    | zero => simpa using moderate_const 1
    | succ n h => simpa only [pow_succ] using h.mul moderate_id

theorem phi_deriv (x : ℝ) : HasDerivAt phi (-x*phi x) x := by
    rw [show phi = fun z => phi 0 * Real.exp (-(z^2/2)) from funext phi_exp]
    apply ((((((hasDerivAt_id' x).pow 2).div_const 2).neg).exp).const_mul (phi 0)).congr_deriv
    norm_num
    ring

theorem phi_even (x : ℝ) : phi (-x) = phi x := by rw [phi_exp,phi_exp x,neg_sq]

theorem phi_mono {x y : ℝ} (h : |x| ≤ |y|) : phi y ≤ phi x := by
    rw [phi_exp y,phi_exp x]
    apply mul_le_mul_of_nonneg_left _ (phi_pos 0).le
    apply Real.exp_le_exp.mpr
    have t := pow_le_pow_left₀ (abs_nonneg _) h 2
    rw [sq_abs,sq_abs] at t
    linarith

theorem Moderate.damped (h : Moderate f) (R : ℝ) :
        ∃ C : ℝ, 0 ≤ C ∧ ∀ y : ℝ, |y| ≤ R → ∀ u, ‖f u * phi (y-u)‖ ≤ C := by
    obtain ⟨c,d,hc,k⟩ := h.bound
    refine ⟨c*phi 0*Real.exp (|d| * R + d^2/2),by have := phi_pos 0; positivity,
        fun y hy u => ?_⟩
    rw [Real.norm_eq_abs,abs_mul,abs_of_pos (phi_pos _)]
    refine (mul_le_mul_of_nonneg_right (k u) (phi_pos _).le).trans ?_
    rw [phi_exp (y-u),mul_mul_mul_comm,← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (mul_nonneg hc (phi_pos _).le)
    apply Real.exp_le_exp.mpr
    have v := abs_sub y (y-u)
    rw [sub_sub_cancel] at v
    have p := mul_le_mul (le_abs_self d) (by linarith : |u| ≤ R + |y-u|)
        (abs_nonneg _) (abs_nonneg _)
    nlinarith only [p,sq_nonneg (|d| - |y-u|),sq_abs d,sq_abs (y-u)]

namespace Cloud

variable (A : Cloud)

def mass := A.μ.real univ
def raw (f : ℝ → ℝ) (y : ℝ) := ∫ t, f t * phi (y-t) ∂A.μ
def den (y : ℝ) := ∫ t, phi (y-t) ∂A.μ
def num (y : ℝ) := ∫ t, t*phi (y-t) ∂A.μ
def predict (y : ℝ) := A.num y / A.den y
def second (y : ℝ) := A.raw (fun t => t^2) y / A.den y
def third (y : ℝ) := A.raw (fun t => t^3) y / A.den y
def spread (y : ℝ) := A.second y - A.predict y ^ 2
def skew (y : ℝ) := A.third y - 3*A.predict y*A.second y + 2*A.predict y^3

theorem mass_pos : 0 < A.mass := A.live

theorem raw_int (hf : Moderate f) (y : ℝ) :
        Integrable (fun t => f t * phi (y-t)) A.μ := by
    obtain ⟨C,_,e⟩ := hf.damped |y|
    exact Integrable.of_bound
        (hf.measurable.mul (measurable_phi.comp
            (measurable_const.sub measurable_id))).aestronglyMeasurable C (.of_forall (e y le_rfl))

theorem num_int (y : ℝ) : Integrable (fun t => t*phi (y-t)) A.μ :=
    A.raw_int moderate_id y

theorem den_int (y : ℝ) : Integrable (fun t => phi (y-t)) A.μ := by
    simpa only [one_mul] using A.raw_int (moderate_const 1) y

theorem den_pos (y : ℝ) : 0 < A.den y := by
    refine (integral_pos_iff_support_of_nonneg (fun t => (phi_pos _).le) (A.den_int y)).mpr ?_
    rw [show support (fun t => phi (y-t)) = univ from eq_univ_of_forall fun _ =>
        (phi_pos _).ne']
    exact ENNReal.toReal_pos_iff.mp A.live |>.1

theorem den_mul (y : ℝ) : A.den y * A.predict y = A.num y :=
    mul_div_cancel₀ _ (A.den_pos y).ne'

theorem den_mul_second (y : ℝ) : A.den y * A.second y = A.raw (fun t => t^2) y :=
    mul_div_cancel₀ _ (A.den_pos y).ne'

theorem den_mul_third (y : ℝ) : A.den y * A.third y = A.raw (fun t => t^3) y :=
    mul_div_cancel₀ _ (A.den_pos y).ne'

theorem raw_deriv (hf : Moderate f) (y : ℝ) :
        HasDerivAt (A.raw f) (A.raw (fun t => t*f t) y - y*A.raw f y) y := by
    let F (x t : ℝ) := f t * phi (x-t)
    let G (x t : ℝ) := t*f t*phi (x-t) - x*(f t*phi (x-t))
    let R := |y|+1
    have rp : 0 ≤ R := by unfold R; positivity
    obtain ⟨c,_,hc⟩ := hf.damped R
    obtain ⟨d,_,hd⟩ := (moderate_id.mul hf).damped R
    have bound (t x : ℝ) (hx : x ∈ Metric.ball y 1) : ‖G x t‖ ≤ d+R*c := by
        have z : |x| ≤ R := by
            have v := abs_add_le (x-y) y
            rw [sub_add_cancel] at v
            rw [Metric.mem_ball,Real.dist_eq] at hx
            unfold R
            linarith
        refine (norm_sub_le _ _).trans (add_le_add (hd x z t) ?_)
        rw [norm_mul,Real.norm_eq_abs]
        exact mul_le_mul z (hc x z t) (norm_nonneg _) rp
    have dv (t x : ℝ) (_ : x ∈ Metric.ball y 1) :
            HasDerivAt (fun x => F x t) (G x t) x :=
        (((phi_deriv (x-t)).comp_sub_const x t).const_mul (f t)).congr_deriv (by unfold G; ring)
    have i := A.raw_int (moderate_id.mul hf) y
    have j := (A.raw_int hf y).const_mul y
    have h := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := A.μ) (x₀ := y)
        (F := F) (F' := G) (ε := 1) one_pos
        (.of_forall fun x => (A.raw_int hf x).aestronglyMeasurable) (A.raw_int hf y)
        (i.sub j).aestronglyMeasurable (.of_forall bound)
        (integrable_const (d+R*c)) (.of_forall dv)).2
    apply h.congr_deriv
    rw [show G y = fun t => t*f t*phi (y-t) - y*(f t*phi (y-t)) from rfl,
        integral_sub i j,integral_const_mul]
    rfl

theorem den_deriv (y : ℝ) : HasDerivAt A.den (A.den y * (A.predict y - y)) y := by
    rw [mul_sub,A.den_mul,mul_comm (A.den y) y]
    have eq : A.raw (fun _ => 1) = A.den := by ext; simp [raw,den]
    simpa only [eq,mul_one,one_mul,raw,den,num] using A.raw_deriv (moderate_const 1) y

theorem num_deriv (y : ℝ) :
        HasDerivAt A.num (A.den y * (A.second y - y*A.predict y)) y := by
    rw [mul_sub,A.den_mul_second,mul_left_comm (A.den y),A.den_mul]
    simpa only [raw,pow_two,num] using A.raw_deriv moderate_id y

theorem predict_deriv (y : ℝ) : HasDerivAt A.predict (A.spread y) y := by
    apply ((A.num_deriv y).div (A.den_deriv y) (A.den_pos y).ne').congr_deriv
    rw [← A.den_mul]
    unfold spread
    have := (A.den_pos y).ne'
    field_simp
    ring

theorem second_deriv (y : ℝ) :
        HasDerivAt A.second (A.third y - A.second y*A.predict y) y := by
    have e := A.raw_deriv (moderate_pow 2) y
    rw [show (fun t : ℝ => t*t^2) = fun t => t^3 from funext fun t => by ring,
        ← A.den_mul_third,← A.den_mul_second] at e
    apply (e.div (A.den_deriv y) (A.den_pos y).ne').congr_deriv
    rw [← A.den_mul_second]
    have := (A.den_pos y).ne'
    field_simp
    ring

theorem spread_deriv (y : ℝ) : HasDerivAt A.spread (A.skew y) y := by
    apply ((A.second_deriv y).sub ((A.predict_deriv y).pow 2)).congr_deriv
    norm_num [spread,skew]
    ring

@[fun_prop] theorem den_continuous : Continuous A.den :=
    continuous_iff_continuousAt.mpr fun y => (A.den_deriv y).continuousAt

@[fun_prop] theorem predict_continuous : Continuous A.predict :=
    continuous_iff_continuousAt.mpr fun y => (A.predict_deriv y).continuousAt

@[fun_prop] theorem spread_continuous : Continuous A.spread :=
    continuous_iff_continuousAt.mpr fun y => (A.spread_deriv y).continuousAt

theorem raw_sub (hf : Moderate f) (hg : Moderate g) (y : ℝ) :
        A.raw (fun t => f t - g t) y = A.raw f y - A.raw g y := by
    unfold raw
    simp_rw [sub_mul]
    rw [integral_sub (A.raw_int hf _) (A.raw_int hg _)]

theorem raw_add (hf : Moderate f) (hg : Moderate g) (y : ℝ) :
        A.raw (fun t => f t + g t) y = A.raw f y + A.raw g y := by
    unfold raw
    simp_rw [add_mul]
    rw [integral_add (A.raw_int hf _) (A.raw_int hg _)]

theorem raw_const (c y : ℝ) : A.raw (fun _ => c) y = c * A.den y :=
    integral_const_mul _ _

theorem raw_scale (f : ℝ → ℝ) (c y : ℝ) :
        A.raw (fun t => c*f t) y = c * A.raw f y := by
    unfold raw
    simp_rw [mul_assoc,integral_const_mul]

theorem raw_mono (hf : Moderate f) (hg : Moderate g) {y : ℝ}
        (h : ∀ᵐ t ∂A.μ, f t ≤ g t) : A.raw f y ≤ A.raw g y := by
    apply integral_mono_ae (A.raw_int hf y) (A.raw_int hg y)
    exact h.mono fun t ht => mul_le_mul_of_nonneg_right ht (phi_pos _).le

end Cloud

theorem stein (hf : Moderate f) (hg : Moderate g) (d : ∀ x, HasDerivAt f (g x) x) :
        (∫ z, z*f z ∂noise) = ∫ z, g z ∂noise := by
    obtain ⟨c,r,hc,k⟩ := hg.bound
    let C := c*Real.exp |r|
    let H (z : ℝ) := C*Real.exp (|r| * |z|)
    have b (z u : ℝ) (hu : u ∈ Metric.ball (0:ℝ) 1) : ‖g (u+z)‖ ≤ H z := by
        rw [Metric.mem_ball,Real.dist_eq,sub_zero] at hu
        rw [Real.norm_eq_abs]
        unfold H C
        rw [mul_assoc,← Real.exp_add]
        refine (k (u+z)).trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hc)
        have a := (abs_add_le u z).trans (add_le_add_right hu.le |z|)
        linarith [mul_le_mul (le_abs_self r) a (abs_nonneg _) (abs_nonneg _)]
    have t (z u : ℝ) (_ : u ∈ Metric.ball (0:ℝ) 1) :
            HasDerivAt (fun v => f (v+z)) (g (u+z)) u := (d (u+z)).comp_add_const u z
    have e := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := noise) (x₀ := (0:ℝ))
        (F := fun u z => f (u+z)) (F' := fun u z => g (u+z)) (ε := 1) one_pos
        (.of_forall fun x => (hf.shift x).aestronglyMeasurable) (hf.shift 0)
        (hg.shift 0).aestronglyMeasurable (.of_forall b)
        ((exp_abs_integrable |r| 0 1).const_mul C) (.of_forall t)).2
    rw [show (fun u => ∫ z, f (u+z) ∂noise) = smooth f from
        funext fun u => (smooth_eq hf.measurable u).symm] at e
    simpa only [smooth_zero,zero_mul,sub_zero,zero_add] using (smooth_deriv hf 0).unique e

theorem Moderate.bounded (h : Measurable f) (C : ℝ) (k : ∀ x, |f x| ≤ C) : Moderate f :=
    ⟨h,C,0,(abs_nonneg _).trans (k 0),fun x => by simpa using k x⟩

def psi (z v : ℝ) := (z^2-1)*v^2/2 - 2*z*v

theorem Moderate.psi (h : Moderate f) : Moderate (fun z => Anchor.psi z (f z)) := by
    have m := ((((moderate_pow 2).sub (moderate_const 1)).mul h.sq).mul
        (moderate_const (1/2))).sub (((moderate_const 2).mul moderate_id).mul h)
    simpa only [Anchor.psi,div_eq_mul_inv,one_mul] using m

theorem curvature_psi (h : Moderate f) (a : ℝ) :
        curvature f a / 2 = 1 + ∫ z, psi z (err f a z) ∂noise := by
    have k := ((h.err a).psi.integrable 0 1).const_mul 2
    have e (z : ℝ) : z*(z*err f a z ^ 2) - err f a z ^ 2 - 4*(z*err f a z) + 2 =
            2*psi z (err f a z) + 2 := by unfold psi; ring
    rw [curvature_integral h]
    simp_rw [e]
    rw [integral_add k (integrable_const _),integral_const_mul,integral_const,
        measureReal_univ_eq_one,one_smul]
    ring

theorem revealed_identity (hf : Moderate f) (hg : Moderate g)
        (d : ∀ x, HasDerivAt f (g x) x) :
        (∫ z, psi z (f z) ∂noise) = ∫ z, (z*f z-2)*g z ∂noise := by
    have s := stein hf hg d
    have t := stein (moderate_id.mul hf.sq) (hf.sq.add
        ((((moderate_const 2).mul moderate_id).mul hf).mul hg)) (fun x =>
          ((hasDerivAt_id' x).mul ((d x).pow 2)).congr_deriv (by norm_num; ring))
    have i := hf.sq.integrable 0 1
    have j := ((moderate_id.mul hf).mul hg).integrable 0 1
    have k := (moderate_id.mul hf).integrable 0 1
    have l := (moderate_id.mul (moderate_id.mul hf.sq)).integrable 0 1
    simp_rw [show ∀ z : ℝ, 2*z*f z*g z = 2*(z*f z*g z) by intro z; ring] at t
    rw [integral_add i (j.const_mul _),integral_const_mul] at t
    have e (z : ℝ) : psi z (f z) = (z*(z*f z^2) - f z^2)/2 - 2*(z*f z) := by
        unfold psi
        ring
    simp_rw [e,sub_mul ( _ * _ ) (2:ℝ)]
    rw [integral_sub ((l.sub' i).div_const _) (k.const_mul _),integral_div,
        integral_sub l i,integral_const_mul,integral_sub j ((hg.integrable _ _).const_mul _),
        integral_const_mul]
    linarith

end

end Witsenhausen.Anchor
