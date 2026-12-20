import AnchorJumpVariance

/-! From the infinite chain to a scalar tuple at each cut. The movement
comparison uses the preceding outgoing action. The incoming trace enters
separately through the tie and the support gap. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

section

variable {p : Policy} {a : Chart} {l : Bool} {u v k k' : ℝ}

theorem PhysicalLip.relax (h : PhysicalLip p l u v k) (d : k ≤ k') :
        PhysicalLip p l u v k' :=
    fun x hx y hy => (h x hx y hy).trans (mul_le_mul_of_nonneg_right d (abs_nonneg _))

namespace Lateral

open Triple

structure Launch (p : Policy) (a : Chart) : Prop where
    reg : Regular p
    core : Core p a.toSix
    chain : Chain p a
    start : BaseInput p a

namespace Launch

variable (h : Launch p a) (l : Bool) (n : ℕ)

include h

theorem physical : Physical p l (band p a l n) true 13 := by
    have c := h.chain.step l n
    have m := h.reg.ordered_side l
    refine ⟨h.reg.toStationary,rfl,h.core.growth,by norm_num,?_,c.branch.ordered,?_,
        (Shape.whole c.branch m).physical,?_,⟨?_,c.density⟩,fun _ => ⟨h.reg,c.risk_lt.le⟩⟩
    · change a.prev l n < a.cut l n
      cases n with
      | zero =>
        rw [Chart.prev,a.start]
        linarith [(h.core.sides l).fifth.2,(h.core.sides l).sixth.1]
      | succ i => exact (h.chain.step l i).branch.ordered
    · change PhysicalLip p l (a.prev l n) (a.cut l n) _
      cases n with
      | zero =>
        rw [Chart.prev,a.start]
        exact ((h.core.sides l).lip 5).relax (by norm_num)
      | succ i => exact (Shape.whole (h.chain.step l i).branch m).physical
    · cases n with
      | zero => exact le_trans (by norm_num : (6:ℝ) ≤ 7) (h.core.sides l).fifth_gap
      | succ i => exact (h.chain.step l i).jump
    · cases n with
      | zero => exact h.chain.fifth l
      | succ i => exact (h.chain.step l i).density

theorem trial : let j := band p a l n
        2*j.h*j.D ≤ j.D^2+25*risk (dec p l) j.B := by
    let j := band p a l n
    have e : conditional (dec p l) j.T j.b ≤ conditional (dec p l) j.T j.B :=
        (h.chain.step l n).best _
    change 2*j.h*j.D ≤ j.D^2+25*risk (dec p l) j.B
    unfold conditional at e
    unfold Triple.h D
    linarith only [e,risk_nonneg (dec p l) j.b]

theorem spacing : 5.2 < (band p a l n).length := by
    have c := h.chain.step l n
    have d := h.chain.step l (n+1)
    have e := (h.reg.ordered_side l).rightLim_le_leftLim c.branch.ordered
    refine next_strip c.shift.1 (c := after p l (a.cut l (n+1))) ?_ c.risk_lt ?_
    · have t := d.jump
      unfold gap before at t
      change 6 ≤ _ - rightLim (enc p l) _
      unfold after at t ⊢
      linarith only [t,e]
    exact (le_add_of_nonneg_right (risk_nonneg _ _)).trans (d.best _)

theorem tie : let j := band p a l n
        (j.a-j.T)^2 ≤ j.h^2+25*risk (dec p l) j.b := by
    let j := band p a l n
    have e : conditional (dec p l) j.T j.a = conditional (dec p l) j.T j.b :=
        h.reg.side_tie l _
    unfold conditional at e
    change (j.a-j.T)^2 ≤ (j.b-j.T)^2+25*risk (dec p l) j.b
    linarith only [e,risk_nonneg (dec p l) j.a]

theorem prior_cap : let j := band p a l n
        j.a-j.B ≤ j.width/13 := by
    let j := band p a l n
    have u := h.physical l n
    have v := probe_at (h.reg.ordered_side l) u.past u.lo (right_mem_Icc.mpr u.lo.le) 0
    have b : trace p l j.S j.T j.T = j.a := by rw [trace,if_neg u.lo.ne',if_pos rfl]; rfl
    change j.a-j.B ≤ j.width/13
    rw [← b]
    exact v.2.1

end Launch

end Lateral

end

namespace Lateral

open Triple

variable {p : Policy} {l : Bool} {j : Triple} {s t d : ℝ}

/-! The Gaussian hazard comparison for two consecutive cuts and the
lower crossing test obtained by retaining the entire earlier band. -/

def exponent (s t : ℝ) := (t-s)*(t+s)/50

theorem survival_fall (g : s ≤ t) :
        survival t / survival s ≤ Real.exp (-exponent s t) := by
    have e := Shape.tail_less (sub_nonneg.mpr g) s
    rw [add_sub_cancel,Shape.shiftFactor,show -(s*(t-s)+(t-s)^2/2)/25 =
        -exponent s t by unfold exponent; ring] at e
    exact (div_le_iff₀ (survival_pos s)).mpr e

theorem lower_log_exp (e : s < t) (z : 8.32 ≤ exponent s t) :
        exponent s t - 0.001 ≤ Real.log (survival s / survival t - 1) := by
    have b : Real.exp (-exponent s t) + Real.exp (-0.001) ≤ 1 := by
        have i := pow_le_pow_left₀ (by norm_num : (0:ℝ) ≤ 8.32/32+1)
            (Real.add_one_le_exp (8.32/32)) 32
        rw [← Real.exp_nat_mul,show ((32:ℕ):ℝ)*(8.32/32) = 8.32 by norm_num] at i
        rw [Real.exp_neg,Real.exp_neg,← one_div,← one_div]
        refine le_trans (add_le_add (one_div_le_one_div_of_le (by norm_num : (0:ℝ) < (8.32/32+1)^32)
            (i.trans (Real.exp_le_exp.mpr z))) (one_div_le_one_div_of_le
            (by norm_num : (0:ℝ) < 0.001+1) (Real.add_one_le_exp _))) ?_
        norm_num
    have w : 0 < survival s / survival t - 1 :=
        sub_pos.mpr ((one_lt_div (survival_pos _)).mpr (survival_strict e))
    rw [← Real.exp_le_exp,Real.exp_log w,le_sub_iff_add_le,le_div_iff₀ (survival_pos _)]
    have k := (div_le_iff₀ (survival_pos _)).mp (survival_fall e.le)
    refine (mul_le_mul_of_nonneg_left k (by positivity)).trans ?_
    rw [← mul_assoc,add_mul,one_mul,← Real.exp_add,
        show exponent s t - 0.001 + -exponent s t = -0.001 by ring]
    exact mul_le_of_le_one_left (survival_pos _).le ((add_comm _ _).trans_le b)

theorem lower_log (u : 40 ≤ s) (v : 5.2 ≤ t-s) :
        exponent s t - 0.001 ≤ Real.log (survival s / survival t - 1) := by
    have e : s < t := by linarith
    have z : 8.32 ≤ exponent s t := by
        unfold exponent
        nlinarith only [v,u,mul_nonneg (show 0 ≤ t-s-5.2 by linarith)
            (show 0 ≤ t+s-80 by linarith)]
    exact lower_log_exp e z

theorem upper_log (u : 0 < s) (e : s < t) :
        Real.log (survival s / survival t - 1) ≤ exponent s t + (t-s)/s := by
    let f (x : ℝ) := -Real.log (survival x)-x^2/50
    let k (x : ℝ) := sourcePDF x/survival x-x/25
    have a (x : ℝ) : HasDerivAt survival (-sourcePDF x) x := by
        have y := (Cal.F_deriv x).const_sub 1
        simpa only [Cal.F_tail,sub_sub_cancel] using y
    have b (x : ℝ) : HasDerivAt f (k x) x := by
        apply (((a x).log (survival_pos x).ne').neg.sub
            (((hasDerivAt_id' x).pow 2).div_const _)).congr_deriv
        unfold k
        norm_num
        ring
    obtain ⟨x,hx,w⟩ := exists_hasDerivAt_eq_slope f k e
        (continuous_iff_continuousAt.mpr fun x => (b x).continuousAt).continuousOn
        (fun x _ => b x)
    have r := u.trans hx.1
    have h : k x ≤ 1/s := by
        have m : sourcePDF x/survival x ≤ (x+25/x)/25 := by
            rw [div_le_iff₀ (survival_pos _)]
            linarith only [Excess.mills r]
        unfold k
        rw [div_eq_mul_inv (25:ℝ)] at m
        refine le_trans ?_ (one_div_le_one_div_of_le u hx.1.le)
        rw [one_div]
        linarith only [m]
    have g : 0 < survival s / survival t - 1 :=
        sub_pos.mpr ((one_lt_div (survival_pos _)).mpr (survival_strict e))
    refine (Real.log_le_log g (sub_le_self _ zero_le_one)).trans ?_
    rw [Real.log_div (survival_pos _).ne' (survival_pos _).ne']
    rw [w,div_le_iff₀ (sub_pos.mpr e)] at h
    unfold exponent
    unfold f at h
    rw [one_div,inv_mul_eq_div] at h
    linarith only [h]

theorem Physical.density_ineq {early : Bool} {k : ℝ} (h : Physical p l j early k)
        (d : 6 ≤ j.height) :
        Shape.mass j.S j.T * phi (j.D-1.8) ≤ survival j.T * phi 1.8 := by
    let f := fun x => phi (j.b-1.8-enc p l x)
    have m := h.stat.ordered_side l
    have i : Integrable f source := kernel_integrable m.measurable _
    have u : (∫ x in Ioo j.S j.T, f x ∂source) ≤ ∫ x in Iio j.T, f x ∂source :=
        setIntegral_mono_set i.integrableOn (.of_forall fun _ => (phi_pos _).le)
            (Eventually.of_forall fun _ x => x.2)
    have v : (∫ x in Iio j.T, f x ∂source) ≤ survival j.T * phi 1.8 := by
        unfold f
        rw [h.actions.2.2.1]
        exact h.density.2
    rw [Shape.mass,← smul_eq_mul,← setIntegral_const]
    refine le_trans ?_ (u.trans v)
    apply integral_mono_ae (integrable_const _) i.integrableOn
    filter_upwards [ae_restrict_mem measurableSet_Ioo] with x e
    obtain ⟨a,b,_⟩ := (h.local_at x).2.2.1 e
    unfold height at d
    apply phi_mono
    unfold D
    rw [abs_of_nonneg (by linarith : 0 ≤ j.b-1.8-enc p l x),
        abs_of_nonneg (by linarith : 0 ≤ j.b-j.B-1.8)]
    linarith

end Lateral

namespace GaussianOrder

variable {s t v y a b k : ℝ} {f : ℝ → ℝ}

/-! Stochastic comparison by a single crossing. This uses only two-point
likelihood ratios, avoiding differentiability assumptions at the cuts. -/

/-- An exponential majorant matched at its own mean has a nonpositive
first moment about that mean on any right-truncated interval. -/
theorem clock_mean (e : s < t) (d : 0 < k) :
        (∫ x in Ioo s t, (x-(s+1/k))*Real.exp (-k*(x-(s+1/k)))) ≤ 0 := by
    let u := s+1/k
    let w := fun x => Real.exp (-k*(x-u))
    have j (x : ℝ) (_ : x ∈ uIcc s t) :
            HasDerivAt (fun x => -(x-s)/k * w x) ((x-u)*w x) x := by
        have b : HasDerivAt w (w x*(-k*1)) x :=
            (((hasDerivAt_id' x).sub_const u).const_mul (-k)).exp
        apply ((((hasDerivAt_id' x).sub_const s).neg.div_const k).mul b).congr_deriv
        simp only [u,w,Pi.neg_apply]
        field_simp
        ring
    have a := intervalIntegral.integral_eq_sub_of_hasDerivAt j
        (Continuous.intervalIntegrable (by unfold w; fun_prop) _ _)
    rw [intervalIntegral.integral_of_le e.le] at a
    rw [setIntegral_congr_set Ioo_ae_eq_Ioc]
    refine a.trans_le ?_
    simp only [sub_self,neg_zero,zero_div,zero_mul,sub_zero]
    exact mul_nonpos_of_nonpos_of_nonneg (div_nonpos_of_nonpos_of_nonneg
        (neg_nonpos.mpr (sub_nonneg.mpr e.le)) d.le) (Real.exp_pos _).le

theorem exponential_order {w : ℝ → ℝ} (e : s < t) (d : 0 < k)
        (g : ∀ x ∈ Ioo s t, 0 ≤ w x)
        (h : ∀ x ∈ Ioo s t, ∀ v ∈ Ioo s t, x ≤ v → w v ≤ w x * Real.exp (-k*(v-x)))
        (i : IntegrableOn f (Ioo s t))
        (m : ∀ x ∈ Ioo s t, f x ≤ (x-(s+1/k))*w x) :
        (∫ x in Ioo s t, f x) ≤ 0 := by
    let u := s+1/k
    by_cases j : u < t
    · have y : u ∈ Ioo s t := ⟨lt_add_of_pos_right _ (by positivity),j⟩
      have l (x : ℝ) (hx : x ∈ Ioo s t) :
            f x ≤ w u*((x-u)*Real.exp (-k*(x-u))) := by
        rw [mul_left_comm]
        apply (m x hx).trans
        rcases le_total u x with o|o
        · exact mul_le_mul_of_nonneg_left (h _ y _ hx o) (sub_nonneg.mpr o)
        apply mul_le_mul_of_nonpos_left _ (sub_nonpos.mpr o)
        have v := h _ hx _ y o
        rw [show -k*(u-x) = -(-k*(x-u)) by ring,Real.exp_neg,← div_eq_mul_inv] at v
        exact (le_div_iff₀ (Real.exp_pos _)).mp v
      have r := setIntegral_mono_on i (Continuous.integrableOn_Icc
          (by fun_prop) |>.mono_set Ioo_subset_Icc_self) measurableSet_Ioo l
      rw [integral_const_mul] at r
      exact r.trans (mul_nonpos_of_nonneg_of_nonpos (g u y) (clock_mean e d))
    exact setIntegral_nonpos measurableSet_Ioo fun x hx => (m x hx).trans
        (mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (hx.2.le.trans (le_of_not_gt j)))
            (g _ hx))

theorem kernel_rate {x l r : ℝ} (d : x ≤ v) (u : s ≤ x) (e : a ≤ b)
        (g : l-b ∈ Icc (0:ℝ) ((v-x)/r)) (m : k ≤ s/25-max (y-a) 0/r) :
        sourcePDF v*phi (y-l) ≤ sourcePDF x*phi (y-b)*Real.exp (-k*(v-x)) := by
    have n := mul_le_mul (show y-b ≤ max (y-a) 0 from
        (sub_le_sub_left e _).trans (le_max_left _ _)) g.2 g.1 (le_max_right _ _)
    rw [sourcePDF_exp v,sourcePDF_exp x,phi_exp (y-l),phi_exp (y-b),
        mul_mul_mul_comm,mul_mul_mul_comm (sourcePDF 0) (Real.exp _),
        mul_assoc (sourcePDF 0*phi 0),← Real.exp_add,← Real.exp_add,← Real.exp_add]
    apply mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_)
        (mul_pos (sourcePDF_pos _) (phi_pos _)).le
    simp only [div_eq_mul_inv] at n m
    linarith only [mul_le_mul_of_nonneg_right m (sub_nonneg.mpr d),n,sq_nonneg (l-b),
        mul_nonneg (sub_nonneg.mpr d) (show 0 ≤ v+x-2*s by linarith only [d,u])]

theorem strip_mean {r c : ℝ} (e : s < t) (d : 0 < k) (p : 0 < r)
        (q : 1/k ≤ r*c) (m : k ≤ s/25-max (y-a) 0/r)
        (b : Measurable f) (u : ∀ x ∈ Ioo s t, f x-a ∈ Icc 0 ((x-s)/r))
        (h : ∀ x ∈ Ioo s t, ∀ v ∈ Ioo s t, x ≤ v →
            f v - f x ∈ Icc 0 ((v-x)/r)) :
        (∫ x in Ioo s t, influence f y (a+c) x ∂source) ≤ 0 := by
    let w := fun x => sourcePDF x*phi (y-f x)
    have i := influence_int b y (a+c)
    have v : Integrable (fun x => sourcePDF x*influence f y (a+c) x) volume :=
        pdf_integrable (m := 0) (v := 25) (by norm_num) i
    have l (x : ℝ) (hx : x ∈ Ioo s t) (z : ℝ) (hz : z ∈ Ioo s t) (d : x ≤ z) :
            w z ≤ w x * Real.exp (-k*(z-x)) :=
        kernel_rate d hx.1.le (sub_nonneg.mp (u x hx).1) (h x hx z hz d) m
    have g (x : ℝ) (hx : x ∈ Ioo s t) :
            r*(sourcePDF x*influence f y (a+c) x) ≤ (x-(s+1/k))*w x := by
        have j := (le_div_iff₀ p).mp (u _ hx).2
        have o : r*(f x-(a+c)) ≤ x-(s+1/k) := by linarith only [j,q]
        unfold w influence
        linarith only [mul_le_mul_of_nonneg_right o
            (mul_nonneg (sourcePDF_pos x).le (phi_pos (y-f x)).le)]
    have z := exponential_order e d
        (fun x _ => mul_nonneg (sourcePDF_pos x).le (phi_pos _).le)
        l (v.const_mul _).integrableOn g
    rw [integral_const_mul,← source_integral measurableSet_Ioo] at z
    exact nonpos_of_mul_nonpos_right z p

end GaussianOrder

namespace Lateral

open Triple

variable {p : Policy} {a : Chart} {l : Bool} {j : Triple} {r : ℝ}

/-! Quantities passed to the first spacing test. These descriptions use
only the three cuts, four actions and the price at one real argument. -/

theorem crossing_id (d : 0 < j.D) :
        Real.log (survival j.S / survival j.T - 1) = j.D * (j.D/2 - j.c) := by
    unfold c crossing
    rw [sub_sub_cancel,mul_div_cancel₀ _ d.ne']

theorem Physical.cross_min {early : Bool} {k : ℝ} (h : Physical p l j early k)
        (g : 6 ≤ j.height) (d : 0 < j.D) : 1.8 ≤ j.c := by
    have e := h.density_ineq g
    rw [Cal.mass_tail h.lo.le,phi_exp (j.D-1.8),phi_exp 1.8] at e
    have u : 0 < survival j.S / survival j.T - 1 :=
        sub_pos.mpr ((one_lt_div (survival_pos _)).mpr (survival_strict h.lo))
    have k' : Real.log (survival j.S/survival j.T-1) ≤ (j.D-1.8)^2/2-1.8^2/2 := by
        rw [← Real.exp_le_exp,Real.exp_log u,
            show (j.D-1.8)^2/2-1.8^2/2 = -(1.8^2/2) - -((j.D-1.8)^2/2) by ring,
            Real.exp_sub,le_div_iff₀ (Real.exp_pos _),div_sub_one (survival_pos j.T).ne',
            div_mul_eq_mul_div,div_le_iff₀ (survival_pos _)]
        apply le_of_mul_le_mul_left _ (phi_pos 0)
        linarith only [e]
    rw [crossing_id d] at k'
    apply le_of_mul_le_mul_left _ d
    linarith only [k']

namespace Triple

structure Coarse (j : Triple) (r : ℝ) : Prop where
    Smin : 31.97 ≤ j.S
    Tlow : 40.312 ≤ j.T
    height : 6 ≤ j.height
    wide : 0.8*j.D ≤ j.height
    gap : 6 ≤ j.D
    maxD : j.D ≤ 0.338*j.S
    spread : j.a-j.B ≤ j.width/13
    rise : 2.922 ≤ j.h
    size : j.h ≤ 0.06*j.T+3.75
    length : 5.2 ≤ j.length
    width : 5.2 ≤ j.width
    price : r ∈ Icc (0:ℝ) (0.1*j.h+0.04)
    incoming : (j.a-j.T)^2 ≤ j.h^2+25*r
    cross : 1.8 ≤ j.c

structure Outer (j : Triple) : Prop where
    start : 40.312 ≤ j.S
    prior_low : 3.1 ≤ j.prior
    prior_high : j.prior ≤ 0.06*j.S+3.75
    upper : 2*j.h*j.D ≤ j.D^2+2.5*j.prior+1
    lower_log : exponent j.S j.T - 0.001 ≤ j.D*(j.D/2-j.c)
    upper_log : j.D*(j.D/2-j.c) ≤ exponent j.S j.T+j.width/j.S

def Base (j : Triple) :=
    |j.S-31.9720972| ≤ 0.00004 ∧ |j.T-40.372| ≤ 0.060 ∧
    |j.b-44.575| ≤ 0.134 ∧ |j.B-35.877725291343689| ≤ 0.00012

end Triple

namespace Launch

variable (h : Launch p a) (l : Bool) (n : ℕ)

include h

theorem base : (band p a l 0).Base := by
    obtain ⟨u,v,w,y⟩ := h.start l
    simp only [Base,band,atCuts,Chart.prev,a.start]
    exact ⟨u.le,v.le,w,y.le⟩

theorem start_le : 40.312 ≤ a.cut l n := by
    induction n with
    | zero =>
        rw [a.start]
        linarith only [(h.core.sides l).sixth.1]
    | succ i w => exact w.trans (h.chain.step l i).branch.ordered.le

theorem width : 5.2 ≤ (band p a l n).width := by
    cases n with
    | zero =>
        obtain ⟨u,v,_⟩ := h.base l
        unfold Triple.width
        linarith only [(abs_le.mp u).2,(abs_le.mp v).1]
    | succ i => exact (h.spacing l i).le

theorem start_min : 31.97 ≤ (band p a l n).S := by
    cases n with
    | zero => linarith only [(abs_le.mp (h.base l).1).1]
    | succ i => exact le_trans (by norm_num : (31.97:ℝ) ≤ 40.312) (h.start_le l i)

theorem height_le : let j := band p a l n
        j.a-j.B ≤ j.height/5 := by
    cases n with
    | zero =>
        have k := h.prior_cap l 0
        obtain ⟨u,v,_⟩ := h.base l
        have r : 6 ≤ (band p a l 0).height := (h.chain.step l 0).jump
        unfold Triple.width at k
        dsimp only
        linarith only [r,k,(abs_le.mp u).1,(abs_le.mp v).2]
    | succ i => exact (h.chain.step l i).branch.width_lt.le

theorem bound : (band p a l n).D ≤ 0.338*(band p a l n).S := by
    cases n with
    | zero =>
        obtain ⟨u,_,v,w⟩ := h.base l
        unfold D
        linarith only [(abs_le.mp u).1,(abs_le.mp v).2,(abs_le.mp w).1]
    | succ i =>
        have k := h.chain.step l i
        have e := (h.chain.step l (i+1)).shift.2
        simp only [band,atCuts,D,Chart.prev]
        linarith only [k.length.2,k.end_lt,e,h.start_le l i]

end Launch

end Lateral

namespace Lateral

open Triple

variable {p : Policy} {a : Chart} {j : Triple} {r : ℝ}

/-! Assemble the spacing inputs on both sides, including the two
different hypotheses needed at the sixth cut and in the induction. -/

def price (p : Policy) (l : Bool) (j : Triple) := risk (dec p l) j.b

namespace Launch

variable (h : Launch p a) (l : Bool) (n : ℕ)

include h

theorem coarse : let j := band p a l n
        j.Coarse (price p l j) := by
    let j := band p a l n
    have u := h.physical l n
    have e := h.chain.step l n
    have d : 6 ≤ j.height := e.jump
    have c : j.B ≤ j.a := (h.reg.ordered_side l).rightLim_le_leftLim u.lo
    have g : 6 ≤ j.D := by unfold height at d; unfold D; linarith only [d,c]
    refine ⟨h.start_min l n,h.start_le l n,d,?_,g,h.bound l n,h.prior_cap l n,e.shift.1.le,
        e.shift.2,(h.spacing l n).le,h.width l n,⟨risk_nonneg _ _,e.risk_lt.le⟩,
        h.tie l n,u.cross_min d (lt_of_lt_of_le (by norm_num) g)⟩
    have f : j.a-j.B ≤ j.height/5 := h.height_le l n
    change 0.8*j.D ≤ j.height
    unfold height at d f ⊢
    unfold D
    linarith only [f,d]

theorem outer (d : 3.1 ≤ (band p a l n).h) : (band p a l (n+1)).Outer := by
    let j := band p a l (n+1)
    have g : Coarse j _ := h.coarse l (n+1)
    have k : 40.312 ≤ j.S := h.start_le l n
    have v : 5.2 ≤ j.T-j.S := g.width
    have m : 0 < j.D := lt_of_lt_of_le (by norm_num) g.gap
    refine ⟨k,d,(h.chain.step l n).shift.2,?_,?_,?_⟩
    · have t : 2*j.h*j.D ≤ j.D^2+25*risk (dec p l) j.B := h.trial l (n+1)
      have y : risk (dec p l) j.B < 0.1*j.prior+0.04 := (h.chain.step l n).risk_lt
      change 2*j.h*j.D ≤ j.D^2+2.5*j.prior+1
      linarith only [t,y]
    · rw [← crossing_id m]
      exact lower_log (by linarith only [k]) v
    · rw [← crossing_id m]
      exact upper_log (by linarith only [k]) (by linarith only [v])

end Launch

namespace Triple

structure Broad (j : Triple) : Prop where
    gap : 8 ≤ j.D
    cross : 2.6 ≤ j.c
    offset : 3.1 ≤ j.h
    start : (40.312 ≤ j.T ∧ 4 ≤ j.h) ∨ 46.55 ≤ j.T
    width : 6.55 ≤ j.width

structure Limits (s t d p h c : ℝ) : Prop where
    distance : 8.4 ≤ d ∧ d ≤ 0.30*s
    scale : 4*d ≤ t ∧ t ≤ 15*d
    step : 0.76*d ≤ t-s ∧ t-s ≤ 1.24*d
    earlier : 0.28*d ≤ p ∧ p ≤ 0.65*d
    offset : 0.41*d ≤ h ∧ h ≤ 0.55*d
    shift : 0.03*t+1.9 ≤ h ∧ h ≤ 0.056*t+3.5
    cross : 2.6 ≤ c ∧ c ≤ 0.38*d ∧ t/(25*(d-c)) ≤ 0.60

def Bounds (j : Triple) := Limits j.S j.T j.D j.prior j.h j.c

theorem Base.broad (u : j.Base) (r : 2.8245 ≤ j.c) : j.Broad := by
    obtain ⟨s,t,b,e⟩ := u
    refine ⟨?_,by linarith only [r],?_,Or.inl ⟨?_,?_⟩,?_⟩ <;>
        (try simp only [D,h,width]) <;>
        linarith only [(abs_le.mp s).2,(abs_le.mp t).1,(abs_le.mp t).2,
            (abs_le.mp b).1,(abs_le.mp e).2]

theorem Base.bounds (u : j.Base) (r : j.c ∈ Icc (2.8245:ℝ) 3.0252) : j.Bounds := by
    obtain ⟨s,t,b,e⟩ := u
    obtain ⟨sl,su⟩ := abs_le.mp s
    obtain ⟨tl,tu⟩ := abs_le.mp t
    obtain ⟨bl,bu⟩ := abs_le.mp b
    obtain ⟨el,eu⟩ := abs_le.mp e
    obtain ⟨y,z⟩ := r
    have k : 0 < 25*(j.D-j.c) := by unfold D; linarith only [z,bl,eu]
    refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,
        by linarith only [y],?_,(div_le_iff₀ k).mpr ?_⟩ <;>
        (try simp only [D,h,prior]) <;>
        linarith only [sl,su,tl,tu,bl,bu,el,eu,z]

end Triple

end Lateral

namespace Lateral.Triple

variable {j : Triple} {r : ℝ}

/-! Algebra before and after the small-gap test. A wide ending gap
forces the prior shift to be at most 1.2 times the outgoing distance. -/

theorem step_id (j : Triple) : j.width = j.D-j.h+j.prior := by
    unfold width D h prior
    ring

theorem area (j : Triple) : exponent j.S j.T = j.width*(2*j.S+j.width)/50 := by
    unfold width exponent
    ring

theorem width_trial (l : j.Coarse r) (o : j.Outer) :
        j.D/2+3.1-4.375/j.D ≤ j.width := by
    have d : 0 < j.D := lt_of_lt_of_le (by norm_num) l.gap
    rw [step_id,sub_le_iff_le_add,← sub_le_iff_le_add',le_div_iff₀ d]
    nlinarith only [o.upper,mul_nonneg (show 0 ≤ 2*j.D-2.5 by linarith only [l.gap])
        (sub_nonneg.mpr o.prior_low)]

theorem prior_range (l : j.Coarse r) (o : j.Outer) (d : 8 ≤ j.D) :
        j.prior ≤ 1.2*j.D := by
    by_contra! e
    have f : 1.48*j.D ≤ j.width := by
        rw [step_id]
        apply le_of_mul_le_mul_left _ (show 0 < 2*j.D by linarith)
        nlinarith only [o.upper,d,mul_nonneg (sub_nonneg.mpr e.le)
            (show 0 ≤ 2*j.D-2.5 by linarith),mul_nonneg (sub_nonneg.mpr d)
            (show 0 ≤ j.D by linarith)]
    have v : 12*j.D ≤ j.S := by linarith only [e,d,o.prior_high]
    have w := o.lower_log
    rw [area] at w
    have z := mul_le_mul f (show 24*j.D ≤ 2*j.S+j.width by linarith)
        (by linarith) (by linarith)
    nlinarith only [z,w,mul_le_mul_of_nonneg_left l.cross
        (show 0 ≤ j.D by linarith),sq_nonneg j.D,d]

theorem shift_range (l : j.Coarse r) (o : j.Outer) (d : 8 ≤ j.D) :
        j.h ≤ 0.70*j.D := by
    apply le_of_mul_le_mul_left _ (show 0 < 2*j.D by linarith)
    nlinarith only [prior_range l o d,o.upper,d,
        mul_nonneg (sub_nonneg.mpr d) (show 0 ≤ j.D by linarith)]

theorem broad (l : j.Coarse r) (o : j.Outer) (d : 8 ≤ j.D) (c : 2.6 ≤ j.c) :
        j.Broad := by
    have v : 6.55 ≤ j.width := by
        have w : 4.375/j.D ≤ 4.375/8 := by gcongr
        linarith only [width_trial l o,w,d]
    refine ⟨d,c,?_,Or.inr (by unfold width at v; linarith only [v,o.start]),v⟩
    by_contra! x
    have y : j.T-j.a ≤ 4.285 := by
        have m := l.price.2
        nlinarith only [x,l.rise,m,l.incoming,
            mul_nonneg (sub_nonneg.mpr x.le) (show 0 ≤ 3.1+j.h by linarith only [l.rise])]
    have z : j.D ≤ 9.25 := by
        have t := l.wide
        unfold height D at t
        unfold D
        unfold h at x
        linarith only [t,x,y]
    have e := o.lower_log
    rw [area] at e
    have a : 40*j.width/25-0.001 ≤ j.D*(j.D/2-2.6) := by
        refine le_trans ?_ (e.trans (mul_le_mul_of_nonneg_left (sub_le_sub_left c _)
            (by linarith)))
        nlinarith only [mul_nonneg (show 0 ≤ j.width by linarith)
            (show 0 ≤ 2*j.S+j.width-80 by linarith only [o.start,v])]
    have w : j.D ≤ j.h+4.285+j.width/13 := by
        have t := l.spread
        unfold D h
        linarith only [t,y]
    nlinarith only [a,x,w,d,mul_nonneg (sub_nonneg.mpr d) (sub_nonneg.mpr z)]

end Lateral.Triple

end

end Witsenhausen.Anchor
