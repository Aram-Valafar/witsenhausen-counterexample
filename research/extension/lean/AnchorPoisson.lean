import AnchorStageG
import Mathlib.Analysis.Fourier.PoissonSummation
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Real.Pi.Bounds

/-! Shift an integrable line of a holomorphic function using rectangles.
One uniform bound on the closed strip controls both vertical sides. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Frozen

open Complex Asymptotics
open scoped FourierTransform Real Interval

variable {F : ℂ → ℂ} {G : ℝ → ℝ} {r s w x y C : ℝ}

def line (F : ℂ → ℂ) (y x : ℝ) := F (x+y*I)
def edge (F : ℂ → ℂ) (s x : ℝ) := ∫ y in (0:ℝ)..s, line F y x

structure Reach (F : ℂ → ℂ) (G : ℝ → ℝ) (s : ℝ) : Prop where
    diff : ∀ z : ℂ, z.im ∈ [[0,s]] → DifferentiableAt ℂ F z
    small : ∀ y ∈ [[0,s]], ∀ x, ‖line F y x‖ ≤ G x
    finite : Integrable G
    limit : Tendsto G (cocompact ℝ) (𝓝 0)

namespace Reach

variable (h : Reach F G s)

include h

theorem rect (x : ℝ) :
        ((∫ t in -x..x, line F 0 t) - ∫ t in -x..x, line F s t) +
            I • edge F s x - I • edge F s (-x) = 0 := by
    have k := integral_boundary_rect_eq_zero_of_differentiableOn F (↑(-x)) (↑x+↑s*I)
    simp only [ofReal_re,ofReal_im,add_re,add_im,mul_re,mul_im,I_re,I_im,mul_zero,
        mul_one,sub_zero,add_zero,zero_add] at k
    exact k fun z e => (h.diff z e.2).differentiableWithinAt

theorem horizontal (e : y ∈ [[0,s]]) : Integrable (line F y) := by
    have k : Continuous (line F y) := by
        have g : Continuous (fun t : ℝ => (t:ℂ)+y*I) := by fun_prop
        refine continuous_iff_continuousAt.mpr fun x => ?_
        exact (h.diff (x+y*I) (by simpa using e)).continuousAt.comp
            (f := fun t : ℝ => (t:ℂ)+y*I) (x := x)
            (g.continuousAt (x := x))
    exact h.finite.mono' k.aestronglyMeasurable (ae_of_all _ (h.small y e))

theorem vertical : Tendsto (edge F s) (cocompact ℝ) (𝓝 0) := by
    refine squeeze_zero_norm (a := fun x => G x*|s|) (fun x => ?_)
        (by simpa using h.limit.mul_const |s|)
    simpa only [edge,sub_zero] using intervalIntegral.norm_integral_le_of_norm_le_const
        (a := (0:ℝ)) (b := s) (f := fun y => line F y x)
        (fun y e => h.small y (uIoc_subset_uIcc e) x)

theorem shift : (∫ x, line F 0 x) = ∫ x, line F s x := by
    have m := intervalIntegral_tendsto_integral (h.horizontal left_mem_uIcc)
        tendsto_neg_atTop_atBot tendsto_id
    have n := intervalIntegral_tendsto_integral (h.horizontal right_mem_uIcc)
        tendsto_neg_atTop_atBot tendsto_id
    have e : Tendsto (edge F s) atTop (𝓝 0) ∧ Tendsto (edge F s) atBot (𝓝 0) := by
        simpa only [cocompact_eq_atBot_atTop,tendsto_sup, and_comm] using h.vertical
    have k := ((m.sub n).add (e.1.const_smul I)).sub
        ((e.2.comp tendsto_neg_atTop_atBot).const_smul I)
    simp only [id,Function.comp_def,h.rect,smul_zero,add_zero,sub_zero] at k
    exact sub_eq_zero.mp (tendsto_nhds_unique k tendsto_const_nhds)

end Reach

end Frozen

namespace Frozen

open Complex Asymptotics
open scoped FourierTransform Real Interval

variable {F : ℂ → ℂ} {G : ℝ → ℝ} {r s w x y C : ℝ}

/-! Fourier decay from contour translation. The sign of each frequency
chooses the edge where its complex exponential decreases. -/

def wave (F : ℂ → ℂ) (w : ℝ) (z : ℂ) :=
    exp ((-2*π*z*w)*I) * F z

theorem wave_size (F : ℂ → ℂ) (w y x : ℝ) :
        ‖line (wave F w) y x‖ = Real.exp (2*π*(w*y)) * ‖line F y x‖ := by
    rw [line,wave,norm_mul,norm_exp,line]
    congr 2
    simp
    ring

theorem wave_real (F : ℂ → ℂ) (w : ℝ) :
        𝓕 (line F 0) w = ∫ x, line (wave F w) 0 x := by
    rw [Real.fourierIntegral_real_eq_integral_exp_smul]
    simp [line,wave,smul_eq_mul]

def span (r : ℝ) := fun x : ℝ => |x| ^ (-r)

theorem fall : Tendsto (span 2) (cocompact ℝ) (𝓝 0) :=
    (tendsto_rpow_neg_atTop (by norm_num : (0:ℝ) < 2)).comp
        (show Tendsto (fun x : ℝ => |x|) (cocompact ℝ) atTop from
            tendsto_norm_cocompact_atTop)

structure Tube (F : ℂ → ℂ) (G : ℝ → ℝ) (r C : ℝ) : Prop where
    radius : 0 < r
    pos : 0 ≤ C
    diff : ∀ z : ℂ, |z.im| ≤ r → DifferentiableAt ℂ F z
    small : ∀ y, |y| ≤ r → ∀ x, ‖line F y x‖ ≤ G x
    finite : Integrable G
    budget : (∫ x, G x) ≤ C
    decay : G =O[cocompact ℝ] span 2

namespace Tube

variable (h : Tube F G r C)

include h

theorem zero : |(0:ℝ)| ≤ r := (abs_zero).trans_le h.radius.le

theorem cont : Continuous (line F 0) := by
    unfold line
    simp only [Complex.ofReal_zero,zero_mul,add_zero]
    refine continuous_iff_continuousAt.mpr fun x => ?_
    exact (h.diff x h.zero).continuousAt.comp (f := ofReal) (x := x)
        continuous_ofReal.continuousAt

theorem order : line F 0 =O[cocompact ℝ] span 2 :=
    (isBigO_of_le (cocompact ℝ) (fun x =>
        (h.small 0 h.zero x).trans (le_abs_self _))).trans h.decay

theorem wave_reach (a : |s| ≤ r) (b : w*s ≤ 0) : Reach (wave F w) G s := by
    have m : [[0,s]] ⊆ Icc (-r) r := uIcc_subset_Icc (abs_le.mp h.zero) (abs_le.mp a)
    refine ⟨fun z e => ?_,fun y e x => ?_,h.finite,h.decay.trans_tendsto fall⟩
    · unfold wave
      exact DifferentiableAt.mul (by fun_prop) (h.diff z (abs_le.mpr (m e)))
    have p : w*y ≤ 0 := by
        rcases mem_uIcc.mp e with v|v
        · rcases le_total w 0 with k|k
          · exact mul_nonpos_of_nonpos_of_nonneg k v.1
          exact (mul_le_mul_of_nonneg_left v.2 k).trans b
        rcases le_total w 0 with k|k
        · exact (mul_le_mul_of_nonpos_left v.1 k).trans b
        exact mul_nonpos_of_nonneg_of_nonpos k v.2
    rw [wave_size]
    exact (mul_le_of_le_one_left (norm_nonneg _)
        (Real.exp_le_one_iff.mpr (mul_nonpos_of_nonneg_of_nonpos (by positivity) p))).trans
            (h.small y (abs_le.mpr (m e)) x)

theorem fourier_bound (a : |s| ≤ r) (b : w*s ≤ 0) :
        ‖𝓕 (line F 0) w‖ ≤ Real.exp (2*π*(w*s))*C := by
    have m := h.wave_reach a b
    rw [wave_real,m.shift]
    refine (norm_integral_le_integral_norm _).trans ?_
    apply le_trans _ (mul_le_mul_of_nonneg_left h.budget (Real.exp_pos _).le)
    rw [← integral_const_mul]
    refine integral_mono (m.horizontal right_mem_uIcc).norm (h.finite.const_mul _) ?_
    intro x
    dsimp only
    rw [wave_size]
    exact mul_le_mul_of_nonneg_left (h.small s a x) (Real.exp_pos _).le

theorem leakage (n : ℕ) :
        ‖𝓕 (line F 0) n‖ ≤ Real.exp (-2*π*r)^n*C ∧
        ‖𝓕 (line F 0) (-n)‖ ≤ Real.exp (-2*π*r)^n*C := by
    rw [← Real.exp_nat_mul]
    have p : |r| ≤ r := (abs_of_pos h.radius).le
    have k : 0 ≤ (n:ℝ)*r := mul_nonneg (by positivity) h.radius.le
    constructor
    · refine (h.fourier_bound (s := -r) (by rwa [abs_neg])
          (by rw [mul_neg]; exact neg_nonpos.mpr k)).trans_eq ?_
      ring_nf
    refine (h.fourier_bound p (by rw [neg_mul]; exact neg_nonpos.mpr k)).trans_eq ?_
    ring_nf

end Tube

end Frozen

namespace Frozen

open Complex Asymptotics
open scoped FourierTransform Real Interval

variable {F : ℂ → ℂ} {G : ℝ → ℝ} {r s w x y C : ℝ}

/-! Two-sided geometric error estimates for both truncations.
The zero Fourier coefficient is the continuum integral. -/

def pairAt (f : ℤ → ℂ) (n : ℕ) := f (n+1)+f (-(n+1))

def centeredSum (m : ℕ) (f : ℤ → ℂ) := f 0 + ∑ i : Fin m, pairAt f i

variable {f : ℤ → ℂ} {q K : ℝ}

theorem pair_summable (a : Summable f) : Summable (pairAt f) := by
    obtain ⟨b,c⟩ := summable_int_iff_summable_nat_and_neg.mp a
    simpa only [pairAt,Nat.cast_add,Nat.cast_one] using
        ((summable_nat_add_iff 1).mpr b).add ((summable_nat_add_iff 1).mpr c)

theorem complete (a : Summable f) :
        (∑' i, f i) = f 0 + ∑' n, pairAt f n := by
    obtain ⟨b,c⟩ := summable_int_iff_summable_nat_and_neg.mp a
    have d : Summable (fun n : ℕ => f (-(↑n+1))) := by
        simpa using (summable_nat_add_iff 1).mpr c
    have e : Summable (fun n : ℕ => f (↑n+1)) := by
        simpa using (summable_nat_add_iff 1).mpr b
    rw [← tsum_nat_add_neg_add_one a,b.tsum_add d,b.tsum_eq_zero_add]
    simp only [Nat.cast_zero,Nat.cast_add,Nat.cast_one,add_assoc,pairAt,e.tsum_add d]

theorem truncate (a : Summable f) (m : ℕ) (b : 0 ≤ q) (c : q < 1)
        (k : ∀ n : ℕ, ‖pairAt f (n+m)‖ ≤ q^n*K) :
        ‖(∑' i, f i) - centeredSum m f‖ ≤ (1-q)⁻¹*K := by
    rw [complete a,← (pair_summable a).sum_add_tsum_nat_add m,centeredSum,
        Fin.sum_univ_eq_sum_range,← add_assoc,add_sub_cancel_left]
    have e := ((summable_nat_add_iff m).mpr (pair_summable a)).norm
    refine (norm_tsum_le_tsum_norm e).trans ((e.tsum_le_tsum k
        ((summable_geometric_of_lt_one b c).mul_right K)).trans_eq ?_)
    rw [tsum_mul_right,tsum_geometric_of_lt_one b c]

def aliasRatio (r : ℝ) := Real.exp (-2*π*r)

def aliasLoss (r C : ℝ) := (1-aliasRatio r)⁻¹*(2*aliasRatio r*C)

namespace Tube

variable (h : Tube F G r C)

include h

theorem ratio : 0 < aliasRatio r ∧ aliasRatio r < 1 :=
    ⟨Real.exp_pos _,Real.exp_lt_one_iff.mpr
        (mul_neg_of_neg_of_pos (by have := Real.pi_pos; linarith) h.radius)⟩

theorem waves : Summable fun n : ℤ => 𝓕 (line F 0) n := by
    have z := (summable_geometric_of_lt_one h.ratio.1.le h.ratio.2).mul_right C
    apply summable_int_iff_summable_nat_and_neg.mpr
    constructor
    · exact Summable.of_norm_bounded z (fun n => by
          simpa only [Int.cast_natCast] using (h.leakage n).1)
    exact Summable.of_norm_bounded z (fun n => by
        simpa only [Int.cast_natCast,Int.cast_neg] using (h.leakage n).2)

theorem samples : Summable fun n : ℤ => line F 0 n :=
    summable_of_isBigO (Real.summable_abs_int_rpow (by norm_num : (1:ℝ) < 2))
        (h.order.comp_tendsto Int.tendsto_coe_cofinite)

theorem poisson :
        ‖(∑' n : ℤ, line F 0 n) - ∫ x, line F 0 x‖ ≤ aliasLoss r C := by
    have p := Real.tsum_eq_tsum_fourierIntegral_of_rpow_decay_of_summable h.cont
        (by norm_num : (1:ℝ) < 2) h.order h.waves 0
    simp only [zero_add,fourier_coe_apply,ofReal_zero,mul_zero,zero_div,exp_zero,mul_one] at p
    rw [p]
    have z : centeredSum 0 (fun n : ℤ => 𝓕 (line F 0) n) = ∫ x, line F 0 x := by
        simp [centeredSum,Real.fourierIntegral_real_eq_integral_exp_smul]
    rw [← z]
    apply truncate h.waves 0 h.ratio.1.le h.ratio.2
    intro n
    obtain ⟨a,b⟩ := h.leakage (n+1)
    simp only [Nat.cast_add,Nat.cast_one] at a b
    simp only [pairAt,Int.cast_natCast,Int.cast_neg,Int.cast_add,Int.cast_one,add_zero]
    refine (norm_add_le _ _).trans ((add_le_add a b).trans_eq ?_)
    unfold aliasRatio
    rw [pow_succ]
    ring

end Tube

end Frozen

namespace Frozen

open Complex Asymptotics
open scoped FourierTransform Real Interval

variable {F : ℂ → ℂ} {G : ℝ → ℝ} {r s w x y C : ℝ}

variable {A : Cloud} {B a h : ℝ}

/-! Remove the common Gaussian before estimating the complex moments.
On bounded support the parameter derivatives are locally uniformly bounded. -/

structure Bounded (A : Cloud) (B : ℝ) : Prop where
    width : 0 < B
    mass : A.mass ≤ 1
    support : ∀ᵐ t ∂A.μ, |t| ≤ B

def angle (z : ℂ) (t : ℝ) := z*t - ↑(t^2/2 : ℝ)

def kernel (n : ℕ) (z : ℂ) (t : ℝ) := (t:ℂ)^n * exp (angle z t)

def moment (A : Cloud) (n : ℕ) (z : ℂ) := ∫ t, kernel n z t ∂A.μ

theorem kernel_diff (n : ℕ) (z : ℂ) (t : ℝ) :
        HasDerivAt (fun u => kernel n u t) (kernel n z t * t) z := by
    have p : HasDerivAt (fun u => angle u t) (t:ℂ) z := by
        unfold angle
        simpa using (((hasDerivAt_id' z).mul_const (t:ℂ)).sub_const (↑(t^2/2 : ℝ):ℂ))
    simpa only [kernel,mul_assoc] using p.cexp.const_mul ((t:ℂ)^n)

namespace Bounded

variable (d : Bounded A B)

include d

theorem integral {E : Type} [NormedAddCommGroup E] {f : ℝ → E}
        (c : Continuous f) : Integrable f A.μ := by
    obtain ⟨M,k⟩ := (isCompact_Icc (a := -B) (b := B)).exists_bound_of_continuousOn
        c.continuousOn
    exact (integrable_const M).mono' c.aestronglyMeasurable
        (d.support.mono fun t e => k t (abs_le.mp e))

theorem int (n : ℕ) (z : ℂ) : Integrable (kernel n z) A.μ :=
    d.integral (by unfold kernel angle; fun_prop)

theorem entire (n : ℕ) : Differentiable ℂ (moment A n) := by
    intro z
    let F (u : ℂ) (t : ℝ) := kernel n u t * t
    have c : Continuous (fun w : ℂ × ℝ => F w.1 w.2) := by unfold F kernel angle; fun_prop
    obtain ⟨M,k⟩ := ((isCompact_closedBall z 1).prod
        (isCompact_Icc (a := -B) (b := B))).exists_bound_of_continuousOn c.continuousOn
    have q : Continuous (F z) := by unfold F kernel angle; fun_prop
    exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (F' := F) (F := kernel n)
        (show (0:ℝ) < 1 by norm_num) (Eventually.of_forall fun u =>
            (d.int n u).aestronglyMeasurable) (d.int n z) q.aestronglyMeasurable
        (d.support.mono fun t e u i =>
            k (u,t) ⟨Metric.ball_subset_closedBall i,abs_le.mp e⟩) (integrable_const M)
        (ae_of_all _ fun t u _ => kernel_diff n u t)).2.differentiableAt

end Bounded

def laplace (A : Cloud) (x : ℝ) := ∫ t, Real.exp (x*t-t^2/2) ∂A.μ

theorem real_moment (A : Cloud) (n : ℕ) (x : ℝ) :
        (phi x:ℂ) * moment A n x = ↑(A.raw (fun t => t^n) x) := by
    rw [moment,Cloud.raw,← integral_const_mul,← integral_complex_ofReal]
    apply integral_congr_ae
    filter_upwards with t
    simp only [kernel,angle,← ofReal_mul,← ofReal_sub,← ofReal_exp,← ofReal_pow]
    congr 1
    rw [phi_exp x,phi_exp (x-t),
        show -((x-t)^2/2) = -(x^2/2) + (x*t-t^2/2) by ring,Real.exp_add]
    ring

theorem den_eq (A : Cloud) (x : ℝ) : phi x * laplace A x = A.den x := by
    rw [laplace,Cloud.den,← integral_const_mul]
    apply integral_congr_ae
    filter_upwards with t
    rw [phi_exp x,phi_exp (x-t),mul_assoc,← Real.exp_add]
    congr 2
    ring

theorem laplace_pos (A : Cloud) (x : ℝ) : 0 < laplace A x := by
    exact pos_of_mul_pos_right (show 0 < phi x * laplace A x from
        (den_eq A x).symm ▸ A.den_pos x) (phi_pos x).le

end Frozen

namespace Frozen

open Complex Asymptotics
open scoped FourierTransform Real Interval

variable {F : ℂ → ℂ} {G : ℝ → ℝ} {r s w x y C : ℝ}

variable {A : Cloud} {B a h : ℝ}

variable {z : ℂ}

/-! After common phase removal, the real part of each likelihood is
at least its magnitude times the cosine of the sector half-angle. -/

theorem real_part (z : ℂ) (t : ℝ) : (angle z t).re = z.re*t-t^2/2 := by
    simp only [angle,sub_re,mul_re,ofReal_im,ofReal_re,mul_zero,sub_zero]

theorem norm_kernel (n : ℕ) (z : ℂ) (t : ℝ) :
        ‖kernel n z t‖ = |t|^n * Real.exp (z.re*t-t^2/2) := by
    rw [kernel,norm_mul,norm_pow,Complex.norm_real,Real.norm_eq_abs,norm_exp,real_part]

structure Width (B a : ℝ) : Prop where
    pos : 0 < a
    safe : B*a < π/2

theorem Width.beam (e : Width B a) (b : 0 < B) : 0 < Real.cos (B*a) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith [Real.pi_pos,mul_pos b e.pos],e.safe⟩

theorem Width.point (e : Width B a) (p : |z.im| ≤ a) {t : ℝ} (q : |t| ≤ B) :
        Real.cos (B*a)*Real.exp (z.re*t-t^2/2) ≤ (kernel 0 z t).re := by
    rw [kernel,pow_zero,one_mul,exp_re,real_part,mul_comm]
    apply mul_le_mul_of_nonneg_left _ (Real.exp_pos _).le
    rw [← Real.cos_abs (angle z t).im]
    refine Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith [e.safe,Real.pi_pos])
        ?_
    rw [show (angle z t).im = t*z.im by
        simp only [angle,sub_im,mul_im,ofReal_im,ofReal_re,mul_zero,zero_add,sub_zero,
            mul_comm],abs_mul]
    exact mul_le_mul q p (abs_nonneg _) ((abs_nonneg _).trans q)

namespace Bounded

variable (d : Bounded A B)

include d

theorem upper (n : ℕ) (z : ℂ) : ‖moment A n z‖ ≤ B^n * laplace A z.re := by
    rw [laplace,← integral_const_mul]
    refine norm_integral_le_of_norm_le (d.integral (by fun_prop)) (d.support.mono ?_)
    intro t q
    rw [norm_kernel]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) q n)
        (Real.exp_pos _).le

theorem lower (e : Width B a) (p : |z.im| ≤ a) :
        Real.cos (B*a)*laplace A z.re ≤ ‖moment A 0 z‖ := by
    refine le_trans ?_ ((le_abs_self _).trans (abs_re_le_norm _))
    rw [laplace,← integral_const_mul]
    have eq : (moment A 0 z).re = ∫ t, (kernel 0 z t).re ∂A.μ :=
        (integral_re (𝕜 := ℂ) (d.int 0 z)).symm
    rw [eq]
    refine integral_mono_ae (d.integral (by fun_prop)) (d.integral
        (by unfold kernel angle; fun_prop)) (d.support.mono ?_)
    exact fun _ q => e.point p q

theorem positive (e : Width B a) (p : |z.im| ≤ a) :
        0 < ‖moment A 0 z‖ :=
    (mul_pos (e.beam d.width) (laplace_pos _ _)).trans_le (d.lower e p)

end Bounded

def loss (A : Cloud) (z : ℂ) := moment A 2 z - (moment A 1 z)^2/moment A 0 z
def extension (A : Cloud) (z : ℂ) := ((phi 0 : ℂ)*exp (-(z^2/2))) * loss A z

theorem Bounded.holomorphic (d : Bounded A B) (e : Width B a) (p : |z.im| ≤ a) :
        DifferentiableAt ℂ (extension A) z := by
    unfold extension loss
    exact DifferentiableAt.mul (by fun_prop) ((d.entire 2 z).sub
        (((d.entire 1 z).pow 2).div (d.entire 0 z) (norm_pos_iff.mp (d.positive e p))))

end Frozen

namespace Frozen

open Complex Asymptotics
open scoped FourierTransform Real Interval

variable {F : ℂ → ℂ} {G : ℝ → ℝ} {r s w x y C : ℝ}

variable {A : Cloud} {B a h : ℝ}

/-! The complex loss is dominated by the real observation density.
The real-axis identity includes the exact competing denominator. -/

def valueAt (A : Cloud) (x : ℝ) := A.raw (fun t => t^2) x - A.num x^2/A.den x

def factor (B a : ℝ) := B^2 * Real.exp (a^2/2) * (1+1/Real.cos (B*a))

theorem Width.factor_pos (e : Width B a) (b : 0 < B) : 0 < factor B a := by
    have := e.beam b
    unfold factor
    positivity

theorem real_extension (A : Cloud) (x : ℝ) :
        extension A x = ↑(valueAt A x) := by
    have n : (phi x:ℂ) * moment A 1 x = ↑(A.num x) := by
        simpa only [pow_one] using real_moment A 1 x
    have d : (phi x:ℂ) * moment A 0 x = ↑(A.den x) := by
        simpa only [pow_zero,one_mul,Cloud.raw,Cloud.den] using real_moment A 0 x
    have g : (phi 0:ℂ)*exp (-((x:ℂ)^2/2)) = ↑(phi x) := by
        rw [phi_exp x]
        push_cast
        rfl
    rw [extension,g,loss,mul_sub,real_moment,valueAt,ofReal_sub,ofReal_div,ofReal_pow,
        ← d,← n,mul_pow,sq (phi x:ℂ),mul_assoc, mul_div_mul_left]
    · rw [mul_div_assoc]
    exact ofReal_ne_zero.mpr (phi_pos _).ne'

theorem Bounded.loss_bound (d : Bounded A B) (e : Width B a)
        {z : ℂ} (k : |z.im| ≤ a) :
        ‖loss A z‖ ≤ B^2 * (1+1/Real.cos (B*a)) * laplace A z.re := by
    have m := d.upper 1 z
    rw [pow_one] at m
    refine (norm_sub_le _ _).trans ((add_le_add (d.upper 2 z)
        (show ‖moment A 1 z ^ 2 / moment A 0 z‖ ≤
            B^2 * laplace A z.re / Real.cos (B*a) from ?_)).trans_eq ?_)
    · rw [norm_div,norm_pow]
      refine (div_le_div₀ (sq_nonneg _) (pow_le_pow_left₀ (norm_nonneg _) m 2)
          (mul_pos (e.beam d.width) (laplace_pos _ _)) (d.lower e k)).trans_eq ?_
      rw [mul_pow,sq (laplace _ _),← mul_assoc,mul_div_mul_right]
      exact (laplace_pos _ _).ne'
    ring

theorem size (z : ℂ) :
        ‖(phi 0:ℂ)*exp (-(z^2/2))‖ = phi z.re * Real.exp (z.im^2/2) := by
    rw [norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (phi_pos _),norm_exp,
        phi_exp z.re,mul_assoc,← Real.exp_add]
    congr 2
    simp [sq]
    ring

theorem Bounded.charge (d : Bounded A B) (e : Width B a)
        {z : ℂ} (k : |z.im| ≤ a) :
        ‖extension A z‖ ≤ factor B a * A.den z.re := by
    rw [extension,norm_mul]
    have r : Real.exp (z.im^2/2) ≤ Real.exp (a^2/2) :=
        Real.exp_le_exp.mpr (by nlinarith [sq_le_sq.mpr (k.trans (le_abs_self _))])
    have w := mul_le_mul_of_nonneg_left r (phi_pos z.re).le
    refine (mul_le_mul ((size z).trans_le w) (d.loss_bound e k)
        (norm_nonneg _) (mul_pos (phi_pos _) (Real.exp_pos _)).le).trans_eq ?_
    rw [← den_eq]
    unfold factor
    ring

/-! Unit-grid rescaling. The integrated majorant uses the unnormalized
retained mass. A quadratic tail suffices for Poisson summation. -/

theorem channel (A : Cloud) :
        Integrable (uncurry fun x t : ℝ => phi (x-t)) (volume.prod A.μ) := by
    have c : Continuous (uncurry fun x t : ℝ => phi (x-t)) :=
        continuous_phi.comp (continuous_fst.sub continuous_snd)
    refine (integrable_prod_iff' c.aestronglyMeasurable).mpr
        ⟨ae_of_all _ fun t => (integrable_gaussianPDFReal 0 1).comp_sub_right t,?_⟩
    simp only [Function.uncurry,Real.norm_eq_abs,abs_of_pos (phi_pos _),integral_sub_right_eq_self]
    exact integrable_const _

theorem marginal (A : Cloud) : Integrable A.den := (channel A).integral_prod_left

theorem marginal_mass (A : Cloud) : (∫ x, A.den x) = A.mass := by
    unfold Cloud.den
    rw [integral_integral_swap (channel A)]
    simp only [integral_sub_right_eq_self,show (∫ x, phi x) = 1 from
        integral_gaussianPDFReal_eq_one 0 (one_ne_zero : (1:ℝ≥0) ≠ 0)]
    rw [integral_const,smul_eq_mul,mul_one]
    rfl

theorem Bounded.tail (d : Bounded A B) {x u : ℝ} (i : 0 ≤ u) (j : B+u ≤ |x|) :
        A.den x ≤ phi u := by
    have e : A.den x ≤ ∫ _t, phi u ∂A.μ := by
        refine integral_mono_ae (A.den_int x) (integrable_const _) (d.support.mono ?_)
        intro t k
        apply phi_mono
        rw [abs_of_nonneg i]
        linarith only [j,k,abs_sub_abs_le_abs_sub x t]
    rw [integral_const,smul_eq_mul] at e
    exact e.trans (mul_le_of_le_one_left (phi_pos _).le d.mass)

theorem quadratic (x : ℝ) : phi x * x^2 ≤ 2*phi 0 := by
    rw [phi_exp x,Real.exp_neg,← div_eq_mul_inv,div_mul_eq_mul_div,
        div_le_iff₀ (Real.exp_pos _)]
    linarith only [mul_le_mul_of_nonneg_left (Real.add_one_le_exp (x^2/2))
        (phi_pos 0).le,phi_pos 0]

theorem Bounded.fast (d : Bounded A B) (p : 0 < h) :
        (fun x => A.den (h*x)) =O[cocompact ℝ] span 2 := by
    refine isBigO_iff.mpr ⟨8*phi 0/h^2,?_⟩
    filter_upwards [tendsto_norm_cocompact_atTop.eventually
        (eventually_ge_atTop (2*B/h))] with x e
    change 2*B/h ≤ |x| at e
    have k := (div_le_iff₀ p).mp e
    have i : 0 < |x| := lt_of_lt_of_le (div_pos (by have := d.width; positivity) p) e
    have u : B+h*|x|/2 ≤ |h*x| := by
        rw [abs_mul,abs_of_pos p]
        linarith
    dsimp only [span]
    rw [Real.norm_eq_abs,abs_of_pos (A.den_pos _),Real.norm_eq_abs,
        Real.rpow_neg (abs_nonneg _),Real.rpow_two,abs_of_nonneg (by positivity)]
    refine (d.tail (by positivity) u).trans ?_
    rw [← div_eq_mul_inv,le_div_iff₀ (by positivity : 0 < |x|^2),
        le_div_iff₀ (by positivity : 0 < h^2)]
    linarith only [quadratic (h*|x|/2)]

def scaled (A : Cloud) (h : ℝ) (z : ℂ) := (h:ℂ)*extension A (h*z)
def cover (A : Cloud) (h C x : ℝ) := h*C*A.den (h*x)

theorem scaled_integral (p : 0 < h) (f : ℝ → ℝ) :
        (∫ x, h * f (h*x)) = ∫ x, f x := by
    rw [integral_const_mul,Measure.integral_comp_mul_left,abs_of_pos (inv_pos.mpr p),
        smul_eq_mul,← mul_assoc,mul_inv_cancel₀ p.ne',one_mul]

theorem Bounded.tube (d : Bounded A B) (e : Width B a) (p : 0 < h) :
        Tube (scaled A h) (cover A h (factor B a)) (a/h) (factor B a) := by
    have k (y : ℝ) (b : |y| ≤ a/h) : |h*y| ≤ a := by
        rw [abs_mul,abs_of_pos p,mul_comm]
        exact (le_div_iff₀ p).mp b
    have r := e.factor_pos d.width
    have f : Integrable (fun x => A.den (h*x)) :=
        (integrable_comp_mul_left_iff _ p.ne').mpr (marginal A)
    refine ⟨div_pos e.pos p,r.le,?_,?_,f.const_mul _,?_,?_⟩
    · intro z b
      have g := d.holomorphic e (z := h*z) (by simpa using k _ b)
      unfold scaled
      exact (g.comp z (f := fun w : ℂ => (h:ℂ)*w) (by fun_prop)).const_mul _
    · intro y b x
      have u := d.charge e (z := h*(x+y*I)) (by simpa using k _ b)
      simp only [mul_re,add_re,ofReal_re,ofReal_im,I_re,I_im,mul_zero,zero_mul,sub_zero,
          add_zero] at u
      rw [line,scaled,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos p,cover,mul_assoc]
      exact mul_le_mul_of_nonneg_left u p.le
    · unfold cover
      rw [integral_const_mul,Measure.integral_comp_mul_left,
          abs_of_pos (inv_pos.mpr p),smul_eq_mul,marginal_mass]
      calc
          _ = factor B a * A.mass := by field_simp
          _ ≤ _ := mul_le_of_le_one_right r.le d.mass
    exact (d.fast p).const_mul_left _

end Frozen

namespace Frozen

open Complex Asymptotics
open scoped FourierTransform Real Interval

variable {F : ℂ → ℂ} {G : ℝ → ℝ} {r s w x y C : ℝ}

variable {A : Cloud} {B a h : ℝ}

variable {m : ℕ} {η : ℝ}

/-! Truncate the observation lattice using an explicit geometric series.
The only external strip test is a scalar inequality in the mesh parameters. -/

def site {m : ℕ} (h : ℝ) (j : Fin m) := h*(j.val+1)

def grid (m : ℕ) (h : ℝ) (f : ℝ → ℝ) :=
    h*(f 0 + ∑ j : Fin m, (f (site h j)+f (-site h j)))

def reach (m : ℕ) (h B : ℝ) := h*m-B
def ratio (h g : ℝ) := Real.exp (-(g*h))
def unpaid (h g C : ℝ) := (1-ratio h g)⁻¹*(2*h*C*phi g)

structure GridTest (m : ℕ) (h B a η : ℝ) : Prop where
    pitch : 0 < h
    strip : Width B a
    beyond : 0 < reach m h B
    error : aliasLoss (a/h) (factor B a) + unpaid h (reach m h B) (factor B a) ≤ η

def sample (A : Cloud) (h : ℝ) (j : ℤ) := line (scaled A h) 0 j

theorem site_price (A : Cloud) (h : ℝ) (j : ℤ) :
        sample A h j = ↑(h*valueAt A (h*j)) := by
    simp only [sample,line,scaled,ofReal_zero,zero_mul,add_zero,
        ← ofReal_mul,real_extension]

theorem all_sites (A : Cloud) (h : ℝ) (m : ℕ) :
        centeredSum m (sample A h) = ↑(grid m h (valueAt A)) := by
    simp only [centeredSum,pairAt,site_price,grid,site,Finset.mul_sum,mul_add,
        Int.cast_zero,Int.cast_add,Int.cast_one,Int.cast_natCast,Int.cast_neg,mul_neg,mul_zero,
        ofReal_add,ofReal_sum]

theorem all_lines (A : Cloud) (p : 0 < h) :
        (∫ x, line (scaled A h) 0 x) = ↑(∫ x, valueAt A x) := by
    rw [← scaled_integral p,← integral_complex_ofReal]
    apply integral_congr_ae
    filter_upwards with x
    simp only [line,scaled,ofReal_zero,zero_mul,add_zero,← ofReal_mul,real_extension]

theorem geometric {g h : ℝ} (n : ℕ) :
        phi (g+h*n) ≤ ratio h g^n*phi g := by
    rw [phi_exp (g+h*n),phi_exp g,ratio,← Real.exp_nat_mul,mul_left_comm,← Real.exp_add]
    refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (phi_pos _).le
    nlinarith only [sq_nonneg (h*(n:ℝ))]

namespace GridTest

variable (k : GridTest m h B a η)

include k

theorem later (d : Bounded A B) (n : ℕ) (j : ℤ)
        (e : |(j:ℝ)| = (n:ℝ)+m+1) :
        ‖sample A h j‖ ≤ h*factor B a*(ratio h (reach m h B)^n*phi (reach m h B)) := by
    have w := d.tube k.strip k.pitch
    refine (w.small 0 w.zero _).trans (mul_le_mul_of_nonneg_left ?_
        (mul_pos k.pitch (k.strip.factor_pos d.width)).le)
    refine (d.tail (add_nonneg k.beyond.le (mul_nonneg k.pitch.le (by positivity)))
        ?_).trans (geometric n)
    rw [abs_mul,abs_of_pos k.pitch,e,reach]
    linarith only [k.pitch]

theorem remote (d : Bounded A B) :
        ‖(∑' j, sample A h j) - centeredSum m (sample A h)‖ ≤
            unpaid h (reach m h B) (factor B a) := by
    have r : ratio h (reach m h B) < 1 :=
        Real.exp_lt_one_iff.mpr (neg_neg_of_pos (mul_pos k.beyond k.pitch))
    apply truncate (d.tube k.strip k.pitch).samples m (Real.exp_pos _).le r
    intro n
    unfold pairAt
    refine (norm_add_le _ _).trans ((add_le_add (k.later d n _ ?_)
        (k.later d n _ ?_)).trans_eq ?_)
    · push_cast
      exact abs_of_nonneg (by positivity)
    · push_cast
      rw [abs_neg,abs_of_nonneg (by positivity)]
    unfold ratio
    ring

theorem exact_bound (d : Bounded A B) :
        |(∫ x, valueAt A x) - grid m h (valueAt A)| ≤ η := by
    have i := (d.tube k.strip k.pitch).poisson
    rw [all_lines A k.pitch,norm_sub_rev] at i
    have j := k.remote d
    rw [all_sites] at j
    unfold sample at j
    have t := (norm_add_le _ _).trans ((add_le_add i j).trans k.error)
    rw [sub_add_sub_cancel,← ofReal_sub,Complex.norm_real,Real.norm_eq_abs] at t
    exact t

end GridTest

end Frozen

namespace Frozen

open Complex Asymptotics
open scoped FourierTransform Real Interval

variable {F : ℂ → ℂ} {G : ℝ → ℝ} {r s w x y C : ℝ}

variable {A : Cloud} {B a h : ℝ}

/-! Scalar estimates for the alias and geometric tails at both resolutions. -/

theorem decays {x : ℝ} (n : ℕ) (e : (n:ℝ) ≤ x) :
        Real.exp (-x) ≤ ((2.718:ℝ)^n)⁻¹ := by
    have w := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 2.718)
        (show (2.718:ℝ) ≤ Real.exp 1 by linarith [Real.exp_one_gt_d9]) n
    rw [← Real.exp_nat_mul,mul_one] at w
    rw [Real.exp_neg]
    exact inv_anti₀ (by positivity) (w.trans (Real.exp_le_exp.mpr e))

theorem gaussian_end {g : ℝ} (i : 14 ≤ g) : phi g ≤ 3e-43 := by
    have w : phi 0 ≤ 1 := by
        simp only [phi,gaussianPDFReal,sub_zero,zero_pow (by decide : 2 ≠ 0),neg_zero,
            zero_div,Real.exp_zero,NNReal.coe_one,mul_one]
        exact inv_le_one_of_one_le₀ (Real.one_le_sqrt.mpr (by linarith [Real.pi_gt_three]))
    rw [phi_exp g]
    refine (mul_le_of_le_one_left (Real.exp_pos _).le w).trans
        ((decays 98 (by norm_num; nlinarith)).trans ?_)
    norm_num

theorem beam_bound (i : 0 < B) (e : Width B a) (u : B*a ≤ 1.485) :
        0.05 ≤ Real.cos (B*a) := by
    rw [← Real.sin_pi_div_two_sub]
    apply le_trans _ (Real.mul_le_sin (sub_nonneg.mpr e.safe.le)
        (sub_le_self _ (mul_pos i e.pos).le))
    rw [div_mul_eq_mul_div,le_div_iff₀ Real.pi_pos]
    linarith only [u,Real.pi_gt_d2]

theorem constant_bound (i : 0 < B) (e : Width B a) (u : B*a ≤ 1.485)
        (r : B ≤ 55) (v : a ≤ 0.03) : factor B a ≤ 65000 := by
    have c : Real.exp (a^2/2) ≤ 1.01 := by
        have b : a^2/2 ≤ 0.001 := by nlinarith [e.pos]
        exact (Real.exp_le_exp.mpr b).trans
            ((Real.exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)).trans
                (by norm_num))
    have d : 1+1/Real.cos (B*a) ≤ 21 := by
        rw [← le_sub_iff_add_le',div_le_iff₀ (e.beam i)]
        linarith only [beam_bound i e u]
    refine (mul_le_mul (mul_le_mul
        (show B^2 ≤ 55^2 by nlinarith) c (Real.exp_pos _).le (by norm_num)) d
        (by have := e.beam i; positivity) (by norm_num)).trans ?_
    norm_num

theorem envelope {g r C h t : ℝ} (p : 0 < h) (i : h ≤ 0.003)
        (d : 14 ≤ g) (j : 0.01 ≤ g*h) (k : 0 < C) (b : C ≤ 65000)
        (u : aliasRatio r ≤ t) (v : t ≤ 0.001) :
        aliasLoss r C + unpaid h g C ≤ 1.01*(2*t*65000) + 101*(2*0.003*65000*3e-43) := by
    have a : (1-aliasRatio r)⁻¹ ≤ 1.01 := by
        rw [inv_le_iff_one_le_mul₀ (by linarith only [u,v])]
        linarith only [u,v]
    have c : ratio h g ≤ 100/101 := by
        rw [ratio,Real.exp_neg,inv_le_iff_one_le_mul₀ (Real.exp_pos _)]
        linarith only [Real.add_one_le_exp (g*h),j]
    have e : (1-ratio h g)⁻¹ ≤ 101 := by
        rw [inv_le_iff_one_le_mul₀ (by linarith only [c])]
        linarith only [c]
    have f : 0 < aliasRatio r := Real.exp_pos _
    have l := f.trans_le u
    exact add_le_add (mul_le_mul a (mul_le_mul (mul_le_mul_of_nonneg_left u (by norm_num))
        b k.le (by positivity)) (by positivity) (by norm_num))
        (mul_le_mul e (mul_le_mul (mul_le_mul (mul_le_mul_of_nonneg_left i (by norm_num))
            b k.le (by norm_num)) (gaussian_end d) (phi_pos _).le (by norm_num))
            (by have := phi_pos g; positivity) (by norm_num))

theorem test13 : GridTest (60*384) (1/384) 46 0.03 1e-26 := by
    have e : Width 46 0.03 := ⟨by norm_num,by linarith [Real.pi_gt_d2]⟩
    refine ⟨by norm_num,e,by norm_num [reach],?_⟩
    refine (envelope (by norm_num : (0:ℝ) < 1/384) (by norm_num)
        (g := reach (60*384) (1/384) 46) (by norm_num [reach]) (by norm_num [reach])
        (e.factor_pos (by norm_num)) (constant_bound (by norm_num) e
            (by norm_num) (by norm_num) (by norm_num))
        (t := 6e-32) ?_ (by norm_num)).trans (by norm_num)
    unfold aliasRatio
    rw [neg_mul,neg_mul]
    refine (decays 72 ?_).trans (by norm_num)
    norm_num
    linarith [Real.pi_gt_d2]

theorem test15 : GridTest (72*608) (1/608) 55 0.027 1e-37 := by
    have e : Width 55 0.027 := ⟨by norm_num,by linarith [Real.pi_gt_d2]⟩
    refine ⟨by norm_num,e,by norm_num [reach],?_⟩
    refine (envelope (by norm_num : (0:ℝ) < 1/608) (by norm_num)
        (g := reach (72*608) (1/608) 55) (by norm_num [reach]) (by norm_num [reach])
        (e.factor_pos (by norm_num)) (constant_bound (by norm_num) e
            (by norm_num) (by norm_num) (by norm_num))
        (t := 6e-45) ?_ (by norm_num)).trans (by norm_num)
    unfold aliasRatio
    rw [neg_mul,neg_mul]
    refine (decays 102 ?_).trans (by norm_num)
    norm_num
    linarith [Real.pi_gt_d2]

end Frozen

end

end Witsenhausen.Anchor
