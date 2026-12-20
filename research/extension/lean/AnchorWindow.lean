import AnchorRefine

/-! A scalar test for the full receiver. The old law is charged by its
one density constraint. The tail uses its first two centered moments and
one exceptional probability. No optimizer or estimator occurs in the test. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T a b ξ : ℝ}

def residual (y v u : ℝ) := (u-v)*phi (y-u)
def bad (d : ℝ) := (Ici 1).indicator (fun _ => (1:ℝ)) d
def quadratic (A B C D d : ℝ) := A+B*d+C*d^2+D*bad d

/-- Support inequality for the sum of two posterior numerators after
subtracting the claimed receiver value times the total density. -/
def Window (x z e : ℝ) : Prop :=
    ∃ c ∈ Icc (0:ℝ) 0.375, -c ≤ x ∧
    ∃ v ∈ Icc (0:ℝ) 0.042, ∃ p ∈ Icc (0:ℝ) 0.0007,
    ∀ (w A B C D k : ℝ), 0 ≤ k →
        (∀ d ≤ -6-c, phi 1.8*(w*residual (x+z) (x+e) d) ≤ k*phi (-c-1.8-d)) →
        (∀ d ≥ -c, w*residual (x+z) (x+e) d ≤ quadratic A B C D d) →
        0 ≤ k+(A+C*v+D*p)

def expression (z e : ℝ) := z*(z*e^2)-e^2-4*(z*e)+2

structure WindowCells : Prop where
    curvature : ∀ x ∈ Icc (-0.375:ℝ) 1,
        PositiveTest (fun z u => ∃ e, Window x z e ∧ u = expression z e-2*0.483)

theorem residual_int (m : Measurable s) (y v : ℝ) :
        Integrable (fun x => residual y v (s x)) source := by
    simp only [residual,sub_mul]
    exact (numerator_integrable m y).sub ((kernel_integrable m y).const_mul _)

theorem residual_old (P : Past) (y v : ℝ) :
        Integrable (residual y v) P.old.μ := by
    have e : residual y v = fun u => u*phi (y-u)-v*phi (y-u) := by
        funext u
        rw [residual,sub_mul]
    rw [e]
    exact (P.old.num_int y).sub ((P.old.den_int y).const_mul _)

theorem balance (h : Facing s g) (T y : ℝ) :
        (∫ u, residual y (g y) u ∂(h.past T).old.μ) +
        survival T*(∫ x, residual y (g y) (s x) ∂law T) = 0 := by
    rw [physical,Facing.past]
    simp only [leftPop,population_integral h.measurable (source_Iio T)
        (show Measurable (residual y (g y)) by unfold residual; fun_prop)]
    have i := residual_int h.measurable y (g y)
    rw [← integral_add_measure i.integrableOn i.integrableOn,source_split]
    simp only [residual,sub_mul]
    rw [integral_sub (numerator_integrable h.measurable _)
        ((kernel_integrable h.measurable _).const_mul _),integral_const_mul,h.bayes,mul_comm]
    exact sub_eq_zero.mpr (density_mul_posterior h.measurable y).symm

def probability (s : ℝ → ℝ) (T : ℝ) := (law T).real {x | center s T+1 ≤ s x}

theorem quadratic_total (h : Facing s g) (T A B C D : ℝ) :
        Accounts (law T) (fun x => quadratic A B C D (s x-center s T))
            (A+C*stdev s T^2+D*probability s T) := by
    let f (x : ℝ) := s x-center s T
    have i := signal_lp h T
    have z : Accounts (law T) f 0 := ⟨(Moments.center_lp i _).integrable (by norm_num),
        Moments.centered (i.integrable (by norm_num))⟩
    have v : Accounts (law T) (fun x => f x^2) (stdev s T^2) := by
        refine ⟨(Moments.center_lp i _).integrable_sq,?_⟩
        unfold f center
        rw [stdev_sq,Moments.square i,sub_self,zero_pow (by decide : 2 ≠ 0),add_zero]
    have p : Accounts (law T) (fun x => bad (f x)) (probability s T) := by
        have m : MeasurableSet {x | center s T+1 ≤ s x} :=
            measurableSet_le measurable_const h.measurable
        have e : (fun x => bad (f x)) =
                {x | center s T+1 ≤ s x}.indicator (fun _ => (1:ℝ)) := by
            funext x
            simp [bad,f,indicator,le_sub_iff_add_le',add_comm]
        rw [e]
        refine ⟨(integrable_const _).indicator m,?_⟩
        rw [integral_indicator m,setIntegral_const,smul_eq_mul,mul_one]
        rfl
    have a : Accounts (law T) (fun _ => A) A := ⟨integrable_const _,Moments.constant _⟩
    simpa only [mul_zero,add_zero] using (((a.add (z.scale B)).add (v.scale C)).add (p.scale D))

namespace Concentrated

variable (j : Concentrated s g T a b ξ) {u : ℝ}

include j

theorem window (l : b ≤ u) (z : ℝ) :
        Window (u-center s T) z (err g u z) := by
    let m := center s T
    let y := u+z
    have f : (u-m)+err g u z = g y-m := by unfold err y; ring
    have e (t : ℝ) :
            residual (u-m+z) (u-m+err g u z) (t-m) = residual y (g y) t := by
        rw [f,residual,residual,sub_sub_sub_cancel_right,
            show u-m+z-(t-m) = y-t by unfold y;ring]
    have p : 0 ≤ m-b := sub_nonneg.mpr (center_ge j.toEdge)
    refine ⟨m-b,⟨p,j.shortfall.le⟩,by change -(m-b) ≤ u-m; linarith,
        stdev s T^2,⟨sq_nonneg _,by nlinarith only [stdev_nn s T,j.sigma]⟩,
        probability s T,⟨measureReal_nonneg,j.rare.le⟩,?_⟩
    intro w A B C D k k0 old tail
    have i := (residual_old j.past y (g y)).const_mul w
    have h := j.ready.clear.transfer j.ready.behind i k0 (by
        intro x hx
        have r := old (x-m) (by linarith only [hx,j.gap])
        change phi 1.8*(w*residual (u-m+z) (u-m+err g u z) (x-m)) ≤ _ at r
        rw [e,show -(m-b)-1.8-(x-m) = b-1.8-x by ring] at r
        exact r)
    rw [integral_const_mul] at h
    have j₁ := integrable T (residual_int j.facing.measurable y (g y))
    have t := (Accounts.known (j₁.const_mul w)).compare (quadratic_total j.facing T A B C D) (by
            filter_upwards [above T] with x hx
            have r := tail (s x-m) (by linarith only [j.next hx])
            change w*residual (u-m+z) (u-m+err g u z) (s x-m) ≤ _ at r
            rw [e] at r
            exact r)
    rw [integral_const_mul] at t
    have a := balance j.facing T y
    change w*(∫ u, residual y (g y) u ∂(j.facing.past T).old.μ) ≤ survival T*k at h
    apply le_of_mul_le_mul_left _ (show 0 < survival T from source_Ioi _)
    linarith only [h,mul_le_mul_of_nonneg_left t (show 0 ≤ survival T from (source_Ioi _).le),
        congrArg (w * ·) a]

theorem convex (c : WindowCells) (l : b ≤ u) (r : u ≤ center s T+1) :
        0.483 < curvature g u / 2 := by
    have p := c.curvature (u-center s T) ⟨by linarith [j.shortfall],by linarith⟩
    have m : Moderate (fun z => expression z (err g u z)) := by
        have k := j.facing.moderate.err u
        unfold expression
        fun_prop
    have i := m.integrable 0 1
    have h := p.sound (i.sub (integrable_const (2*0.483)))
        (fun z => ⟨_,j.window l z,rfl⟩)
    simp only [Pi.sub_apply] at h
    rw [integral_sub i (integrable_const _),Moments.constant] at h
    rw [curvature_integral j.facing.moderate]
    unfold expression at h
    change 0 < (∫ z, z*(z*(err g u z)^2)-(err g u z)^2-4*(z*err g u z)+2 ∂noise) -
        2*0.483 at h
    linarith only [h]

end Concentrated

end Excess

end

end Witsenhausen.Anchor
