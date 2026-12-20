import AnchorOneBand

/-! Recenter the Gaussian on the actual crossing. The correction to
the one-band law has a common multiplier for risk and negative derivative. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral.Ribbon

open Triple Weight

variable {p q : Policy} {a b : Chart} {j k : Triple} {f g : ℝ → ℝ} {c u d t x : ℝ}

variable {i : Bool} {s r v w : Coord} {z y : ℝ}

variable {A B V : Pairing}

def dual (A : Pairing) (x : ℝ) :=
    single A x - A.atPoint.D*ell A.atPoint.D (sample A (-A.atPoint.c-x))

def gainSize (A : Pairing) := A.atPoint.D^2*phi A.atPoint.c

def power (A : Pairing) := gainSize A*amount A

theorem single_mod (a : Fit i A) (s : ProfileCells) : Moderate (single A) := by
    refine (moderate_const (0.107*A.atPoint.D)).majorant (single_cont a).measurable ?_
    intro x
    have w := a.single_cap s x
    exact (abs_of_nonneg w.1).trans_le w.2

theorem dual_mod (a : Fit i A) (s : ProfileCells) : Moderate (dual A) := by
    have m (x : ℝ) : single A x = (sample A (-A.atPoint.c-x)).m := by
        simp only [single,sample,Pairing.current,now_at]
    let f x := (sample A (-A.atPoint.c-x)).n
    have k : Continuous (fun x : ℝ => -A.atPoint.c-x) := by fun_prop
    have b : Moderate f := by
        refine (moderate_const (0.054*A.atPoint.D)).majorant
            ((profile_cont a).2.comp k).measurable ?_
        intro x
        have w := (a.means s (-A.atPoint.c-x)).past
        exact (abs_of_nonneg w.1).trans_le w.2
    have w : Moderate (fun x => chance (sample A (-A.atPoint.c-x))) := by
        have l : Continuous Cloud.logistic :=
            continuous_iff_continuousAt.mpr fun x => (logistic_deriv x).continuousAt
        refine (moderate_const 1).majorant (l.comp (a.logit_cont.comp k)).measurable ?_
        intro x
        have z := logistic_mem (logit A (-A.atPoint.c-x))
        exact (abs_of_nonneg z.1).trans_le z.2
    have z := single_mod a s
    have y := z.sub ((moderate_const A.atPoint.D).mul
        (((moderate_const 1).add ((z.sub b).mul (moderate_const A.atPoint.D⁻¹))).mul w))
    unfold dual
    simp only [ell,gain,← m]
    exact y

theorem at_shift (A : Pairing) (x : ℝ) :
        single A (-A.atPoint.c-x) = (sample A x).m := by
    simp only [single,sample,Pairing.current,Coord.alone,Coord.now]

theorem dual_shift (A : Pairing) (x : ℝ) :
        dual A (-A.atPoint.c-x) = (sample A x).m-A.atPoint.D*ell A.atPoint.D (sample A x) := by
    rw [dual,at_shift,sub_sub_cancel]

theorem centered (a : Measurable f) (c : ℝ) :
        (∫ x, f x ∂noise) = ∫ x, f (-c-x)*Anchor.tilt (-c) x ∂noise := by
    have k : Measurable (fun x => f (-c-x)) := by fun_prop
    rw [← smooth, smooth_eq k,← symmetric_integral a 1]
    simp only [sub_add_cancel_left]

theorem atten_eq (c u x : ℝ) :
        Anchor.tilt u (-c-x)*Anchor.tilt (-c) x =
            phi c*atten c u*factor c u x := by
    rw [phi_exp c,atten,factor,Anchor.tilt,Anchor.tilt,
        show u*(-c-x)-u^2/2 = (-c*u-u^2/2)+(-u*x) by ring]
    have y := (phi_pos 0).ne'
    rw [Real.exp_add,show -(c+u)*x = -c*x+ -u*x by ring,Real.exp_add,
        show -c*x-(-c)^2/2 = -c*x+ -(c^2/2) by ring,Real.exp_add]
    field_simp

theorem atten_zero (c : ℝ) : atten c 0 = 1 := by simp [atten]

/-! Exact risk and force contributions after the Gaussian change of
variable. Stationarity is not used in these identities. -/

theorem q_formula {D : ℝ} (a : 0 < D) (p : Profile) :
        (p.m-D*ell D p)^2-p.m^2 = D^2*priceQ D 0 p := by
    unfold priceQ slide
    field_simp
    ring

theorem j_formula {D : ℝ} (a : 0 < D) (c u x : ℝ) (p : Profile) :
        force (u-(-c-x)) (u-(p.m-D*ell D p))-force (u-(-c-x)) (u-p.m) =
            D^2*priceJ D c u x p := by
    unfold force priceJ priceQ slide
    field_simp
    ring

theorem dual_risk (a : Fit i A) (s : ProfileCells) (u : ℝ) :
        valueR (dual A)-valueR (single A) = gainSize A*(packetOf A u).q := by
    have m := (dual_mod a s).sq
    have k := (single_mod a s).sq
    rw [valueR,valueR,← integral_sub (m.integrable 0 1) (k.integrable 0 1),
        centered (m.sub k).measurable A.atPoint.c]
    change _ = gainSize A*(∫ x, (kernel A u x).q ∂noise)
    rw [← integral_const_mul]
    apply integral_congr_ae
    filter_upwards with x
    rw [dual_shift,at_shift,q_formula a.domain.pos.1]
    have y := atten_eq A.atPoint.c 0 x
    rw [atten_zero,mul_one,show Anchor.tilt 0 _ = 1 by simp [Anchor.tilt],one_mul] at y
    rw [y]
    simp only [gainSize,kernel,packet]
    ring

theorem dual_force (a : Fit i A) (s : ProfileCells) (u : ℝ) :
        valueF (dual A) u-valueF (single A) u =
        gainSize A*atten A.atPoint.c u*(packetOf A u).p := by
    have m := at_force_mod (dual_mod a s) u
    have k := at_force_mod (single_mod a s) u
    rw [valueF,valueF,← integral_sub (m.integrable 0 1) (k.integrable 0 1),
        centered (m.sub k).measurable A.atPoint.c]
    change _ = _*(∫ x, (kernel A u x).p ∂noise)
    rw [← integral_const_mul]
    apply integral_congr_ae
    filter_upwards with x
    rw [dual_shift,at_shift,atForce,atForce,← sub_mul,j_formula a.domain.pos.1,
        mul_assoc,atten_eq]
    simp only [gainSize,kernel,packet]
    ring

theorem fraction_zero (a : Fit i A) (s : ProfileCells) :
        valueF (dual A) 0-valueF (single A) 0 = power A := by
    have e := dual_force a s 0
    rw [atten_zero,mul_one] at e
    exact e

theorem power_risk (a : Fit i A) (s : ProfileCells) (h : 0 < amount A) :
        valueR (dual A)-valueR (single A) = power A*omega A := by
    rw [dual_risk a s 0,power,omega,Packet.omega,amount]
    unfold amount at h
    rw [mul_assoc,mul_div_cancel₀ _ h.ne']

theorem power_force (a : Fit i A) (s : ProfileCells) (h : 0 < amount A) (u : ℝ) :
        valueF (dual A) u-valueF (single A) u = power A*fraction A u := by
    rw [dual_force a s u,power,fraction,Packet.ratio,
        show (packetOf A u).j = amount A from rfl]
    field_simp

end Lateral.Ribbon

end

end Witsenhausen.Anchor
