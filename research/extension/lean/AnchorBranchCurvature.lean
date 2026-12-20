import AnchorGapProjection

/-! Posterior density at b-z. On the current strip retain its Gaussian
likelihood relative to the outgoing action. Discard the rest at its
actual probability, with no hypotheses on the next conditional mean. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

variable {early : Bool}

namespace Bend

open Budget

theorem prior (h : Zone j) : Prior j := by
    refine ⟨h.start,by linarith only [h.here.distance.1],
        by linarith only [h.here.distance.2,h.start],?_⟩
    have a : 6.384 ≤ j.T-j.S := by linarith only [h.here.step.1,h.here.distance.1]
    have b : 72 ≤ j.T+j.S := by linarith only [h.start,h.level]
    unfold exponent
    linarith only [mul_le_mul a b (by norm_num) (by linarith only [a])]

theorem thirteen (f : Physical p l j early k) (d : 13 ≤ k) :
        Physical p l j early 13 := by
    have i := one_div_le_one_div_of_le (by norm_num : (0:ℝ)<13) d
    exact ⟨f.stat,f.same,f.growth,by norm_num,f.lo,f.hi,
        f.past.relax i,f.here.relax i,f.first,f.density,f.entry⟩

theorem local_price (v₀ : 0 ≤ v) (d : v ≤ a) (b₀ : 0 ≤ b) (i : z ≤ b) :
        phi z * (1-b*a-1/2*a^2) ≤ phi (z+v) := by
    rw [phi_exp (z+v),show -((z+v)^2/2) = -(z^2/2)+(-(z*v)-v^2/2) by ring,
        Real.exp_add,← mul_assoc,← phi_exp]
    refine mul_le_mul_of_nonneg_left (le_trans ?_ (Real.add_one_le_exp _)) (phi_pos _).le
    linarith only [mul_le_mul i d v₀ b₀,pow_le_pow_left₀ v₀ d 2]

theorem density_floor (f : Physical p l j early k) (d : 13 ≤ k) (h : Zone j)
        (i : z ≤ b) (q : 0 ≤ b) (s : r ≤ 0.997-0.048*b) :
        phi z * survival j.T * r ≤ density (enc p l) (j.b-z) := by
    let w := affine j.T 0 (1/13)
    let y := fun x => phi (j.b-z-enc p l x)
    let a := (Ici j.V).indicator (fun _ => (1:ℝ))
    have iw : Integrable w (law j.T) := Excess.moderate _ (affine_mod _ _ _)
    have iu : Integrable (fun x => w x^2) (law j.T) :=
        Excess.moderate _ ((affine_mod _ _ _).pow 2)
    have ia : Integrable a (law j.T) := (integrable_const _).indicator measurableSet_Ici
    have iy : Integrable y source := kernel_integrable (f.stat.ordered_side l).measurable _
    have ib : (∫ x, a x ∂law j.T) ≤ 0.000001 := by
        have e := beyond (T := j.T) (f := fun _ => (1:ℝ)) (sub_pos.mpr f.hi)
        rw [add_sub_cancel,Moments.constant,mul_one] at e
        exact e.trans_le (h.probability.trans (by apply discount 13 0.9 <;> norm_num))
    have m : phi z*r ≤ ∫ x, y x ∂law j.T := by
        have iw' := iw.const_mul b
        have iu' := iu.const_mul (1/2:ℝ)
        have c : Integrable (fun _ => (1:ℝ)) (law j.T) := integrable_const _
        let w' x := 1-b*w x-1/2*w x^2-a x
        have iw'' : Integrable w' (law j.T) := ((c.sub iw').sub iu').sub ia
        refine le_trans ?_ (integral_mono_ae (iw''.const_mul (phi z)) (Excess.integrable _ iy) ?_)
        · unfold w'
          have i₀ : Integrable (fun x => 1-b*w x) (law j.T) := c.sub iw'
          have i₁ : Integrable (fun x => 1-b*w x-1/2*w x^2) (law j.T) := i₀.sub iu'
          rw [integral_const_mul,integral_sub i₁ ia,
              integral_sub i₀ iu',integral_sub c iw',Moments.constant,
              integral_const_mul,integral_const_mul]
          apply mul_le_mul_of_nonneg_left _ (phi_pos z).le
          have t (n : ℕ) : (∫ x, w x^n ∂law j.T) ≤ bound 0 (25*(1/13)/40.312) n :=
              affine_bound le_rfl (by norm_num) (by norm_num) h.level n
          have t₁ := t 1
          have t₂ := t 2
          norm_num [bound] at t₁ t₂
          linarith only [s,ib,t₂,q,mul_le_mul_of_nonneg_left t₁ q]
        filter_upwards [above j.T] with x hx
        unfold w' a y
        by_cases e : x < j.V
        · obtain ⟨v₀,g⟩ := ((thirteen f d).local_at x).2.2.2.1 ⟨hx,e⟩
          rw [indicator_of_notMem (show x ∉ Ici j.V from not_le.mpr e),sub_zero,
              ← phi_even (j.b-z-enc p l x),
              show -(j.b-z-enc p l x) = z+(enc p l x-j.b) by ring]
          exact local_price (sub_nonneg.mpr v₀) (by unfold w affine; linarith only [g]) q i
        rw [indicator_of_mem (mem_Ici.mpr (le_of_not_gt e))]
        have u : 0 ≤ w x := by unfold w affine; linarith only [hx]
        exact (mul_nonpos_of_nonneg_of_nonpos (phi_pos _).le
            (by linarith only [mul_nonneg q u,sq_nonneg (w x)])).trans (phi_pos _).le
    rw [mul_right_comm,mul_comm _ (survival j.T)]
    refine (mul_le_mul_of_nonneg_left m (survival_pos _).le).trans ?_
    rw [Excess.physical]
    exact setIntegral_le_integral iy (.of_forall fun _ => (phi_pos _).le)

/-! An upper bound on the earlier numerator, including observations to
the right of b. This argument uses stationarity only. -/

theorem transfer (d : 6 ≤ v) (i : z ≤ x) :
        phi x * phi (v-z) ≤ phi z * Real.exp (6*(z-x)) * phi (v-x) := by
    rw [phi_exp x,phi_exp z,phi_exp (v-z),phi_exp (v-x),
        mul_mul_mul_comm, mul_assoc (phi 0) (Real.exp (-(z^2/2))),
            mul_mul_mul_comm (phi 0) (Real.exp _ * _),
        ← Real.exp_add,← Real.exp_add,← Real.exp_add]
    apply mul_le_mul_of_nonneg_left _ (mul_self_nonneg _)
    exact Real.exp_le_exp.mpr (by linarith only [mul_nonneg (sub_nonneg.mpr d) (sub_nonneg.mpr i)])

variable (f : Physical p l j early 13) (h : Zone j)
include f h

theorem separation (v : x < j.T) : 6 ≤ j.b-enc p l x := by
    have m := f.stat.ordered_side l
    have e : enc p l x ≤ before p l j.T := m.le_leftLim v
    have w := (probe_at m f.past f.lo (right_mem_Icc.mpr f.lo.le) j.T).2.1
    rw [trace,if_neg f.lo.ne',if_pos rfl,← f.actions.1] at w
    have a := h.here.distance.1
    have b := h.here.step.2
    unfold D at a b
    linarith only [a,b,e,w]

theorem numerator (a : z ≤ x) (i : 0 ≤ x) (b : x ≤ 2.1) :
        (∫ t in Iio j.T, backCharge (enc p l) j.b (j.b-z) t ∂source) ≤
        phi z*survival j.T*(2.861*j.D*Real.exp ((x-j.c)*j.D+6*(z-x))) := by
    have m := (f.stat.ordered_side l).measurable
    have d : 0 < j.D := by linarith only [h.here.distance.1]
    have q := phi_pos x
    apply le_of_mul_le_mul_left _ q
    let r := phi z*Real.exp (6*(z-x))
    have t : 0 ≤ r := mul_nonneg (phi_pos _).le (Real.exp_pos _).le
    have u := (past_price f (prior h) (by linarith only [b,h.here.distance.1] :
        x ≤ 0.8*j.D)).trans (add_le_add le_rfl
            (mul_le_mul_of_nonneg_left (strip_gain f (prior h) i) d.le))
    rw [atoms f.lo d] at u
    refine le_trans ?_ ((mul_le_mul_of_nonneg_left u t).trans_eq ?_)
    · rw [← integral_const_mul,← integral_const_mul]
      refine integral_mono_ae (((charge_int m _ _).const_mul _).integrableOn)
          (((charge_int m _ _).const_mul _).integrableOn) ?_
      filter_upwards [ae_restrict_mem measurableSet_Iio] with y hy
      have k := separation f h (mem_Iio.mp hy)
      rw [backCharge,backCharge,sub_right_comm,sub_right_comm j.b x,mul_left_comm,
          mul_left_comm r]
      exact mul_le_mul_of_nonneg_left (transfer k a) (by linarith only [k])
    rw [Real.exp_add]
    unfold r
    ring

omit f h in
theorem damp (d : 8.4 ≤ v) (e : x ≤ 2.1) :
        v ≤ 8.4*Real.exp ((v-8.4)*(2.6-x)) := by
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) (by norm_num))
    linarith only [d,mul_nonneg (sub_nonneg.mpr d) (sub_nonneg.mpr e)]

theorem front (u₀ : 0 ≤ u) (g : z ≤ 2.1) :
        j.b-dec p l (j.b+u-z) ≤
            3.4*8.4*Real.exp (8.4*(max z 0-2.6)-6*u) := by
    let x := max (z-u) 0
    have a := le_max_left (z-u) 0
    have b : x ≤ 2.1 := max_le (by linarith only [u₀,g]) (by norm_num)
    have e : x ≤ max z 0 := max_le_max (sub_le_self z u₀) le_rfl
    have y : 0 < phi (z-u) * survival j.T := mul_pos (phi_pos _) (survival_pos _)
    rw [show j.b+u-z = j.b-(z-u) by ring]
    refine le_trans (le_max_left (residue (dec p l) j.b (z-u)) 0)
        (positive_bound f (by positivity) (mul_pos y (by norm_num : (0:ℝ) < 0.85))
            (density_floor f le_rfl h (by linarith only [g,u₀] : z-u ≤ 2.1)
                (by norm_num) (by norm_num)) ?_)
    refine (numerator f h a (le_max_right _ _) b).trans ?_
    rw [mul_assoc (phi _*_) 0.85]
    apply mul_le_mul_of_nonneg_left _ y.le
    have d := h.here.distance.1
    have v := mul_le_mul_of_nonneg_right (damp d b)
        (Real.exp_pos ((x-j.c)*j.D+6*(z-u-x))).le
    rw [mul_assoc,← Real.exp_add] at v
    have g : 8.4*Real.exp ((j.D-8.4)*(2.6-x)+((x-j.c)*j.D+6*(z-u-x))) ≤
            8.4*Real.exp (8.4*(max z 0-2.6)-6*u) := by
        refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (by norm_num)
        linarith only [mul_le_mul_of_nonneg_right h.here.cross.1
            (show 0 ≤ j.D by linarith only [d]),e,le_max_left z 0]
    linarith only [v.trans g,Real.exp_pos (8.4*(max z 0-2.6)-6*u)]

end Bend

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

variable {early : Bool}

namespace Bend

open Budget

/-! The factor beyond V and its product with the outgoing spacing.
Both are controlled at the same trial spacing, 11.4. -/

theorem far_likelihood (a : 8.4 ≤ u) (e : u ≤ v) (d : t ≤ 0.54*u) :
        v*phi (t-v) ≤ u*Real.exp (0.04*u^2)*phi t := by
    have s : 1 ≤ 0.46*u := by linarith only [a]
    have p : v ≤ u*Real.exp (0.04*u^2-(v*t-v^2/2)) := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _)
            (by linarith only [a]))
        have q : v-u ≤ 0.04*u^2-(v*t-v^2/2) := by
            linarith only [mul_le_mul_of_nonneg_left d (show 0 ≤ v by linarith only [a,e]),
                mul_le_mul_of_nonneg_right s (sub_nonneg.mpr e),sq_nonneg (v-u)]
        linarith only [q,e,mul_nonneg (show 0 ≤ u-1 by linarith only [a])
            ((sub_nonneg.mpr e).trans q)]
    refine (mul_le_mul_of_nonneg_right p (phi_pos _).le).trans_eq ?_
    rw [phi_tilt,tilt,mul_comm (phi t),← mul_assoc,mul_assoc u,← Real.exp_add,
        sub_add_cancel]

theorem far_rate (h : Zone j) : 0.11*j.E^2 ≤ exponent j.T j.V := by
    have e : 0 ≤ j.E := by linarith only [h.next.distance.1]
    have b : 7.42*j.E ≤ j.V+j.T := by
        linarith only [e,h.next.step.1,h.next.distance.2]
    unfold exponent
    linarith only [mul_le_mul h.next.step.1 b (by positivity)
        (by linarith only [e,h.next.step.1]),sq_nonneg j.E]

theorem far_exponent (h : Zone j) :
        max j.E 11.4 * j.E * Real.exp (0.04*j.E^2-exponent j.T j.V) ≤
            11.4*0.00194*0.99 := by
    have a : Real.exp (-8.7016) ≤ 0.000167 := by
        apply discount 8 0.7016 <;> norm_num
    have i : 0 < j.E := by linarith only [h.next.distance.1]
    apply le_trans (b := 11.4^2*Real.exp (-8.7016))
    swap
    · linarith only [a]
    rcases le_total j.E 11.4 with v|v
    · rw [max_eq_right v]
      refine mul_le_mul (by linarith only [v]) (Real.exp_le_exp.mpr ?_)
          (Real.exp_pos _).le (by positivity)
      linarith only [h.fall,pow_le_pow_left₀ i.le v 2]
    rw [max_eq_left v,← sq]
    have k : j.E^2 ≤ 11.4^2 * Real.exp (-8.7016-(0.04*j.E^2-exponent j.T j.V)) := by
        refine le_trans ?_ (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) (by positivity))
        linarith only [far_rate h,pow_le_pow_left₀ (by norm_num) v 2]
    refine (mul_le_mul_of_nonneg_right k (Real.exp_pos _).le).trans_eq ?_
    rw [mul_assoc,← Real.exp_add,sub_add_cancel]

def beta (k : ℝ) := k/25-0.54*0.3

theorem beta_pos (d : 13 ≤ k) : 0 < beta k := by unfold beta; linarith only [d]

theorem strip (f : Physical p l j early k) (d : 13 ≤ k) (h : Zone j) (a : t ≤ 0.54*j.E) :
        (∫ x in Ioo j.T j.V, influence (enc p l) (j.b+t) (j.b+1/(beta k*j.T)) x ∂source)
            ≤ 0 := by
    have m := f.stat.ordered_side l
    have e : 0 < j.T := by linarith only [h.level]
    have v := beta_pos d
    have w := f.positive
    have b : max (j.b+t-j.b) 0 ≤ 0.54*0.3*j.T :=
        max_le (by linarith only [h.next.distance.2,a]) (by positivity)
    apply GaussianOrder.strip_mean f.hi (show 0 < beta k*j.T/k by positivity) w
        (by field_simp; exact le_rfl) _ m.measurable _ (fun _ i _ g => strip_cone f.here m i g)
    · rw [le_sub_iff_add_le,← add_div,div_le_iff₀ w]
      unfold beta
      linarith only [b]
    intro x hx
    obtain ⟨y,r⟩ := (f.local_at x).2.2.2.1 hx
    exact ⟨sub_nonneg.mpr y,r⟩

end Bend

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

variable {early : Bool}

namespace Bend

open Budget

variable (f : Physical p l j early k) (d : 13 ≤ k) (h : Zone j)

/-! The positive receiver displacement. Near the strip use its local
tilt. Far from the strip integrate a tangent to the inverse likelihood
over the entire later half-line. -/

include f d h

theorem right_density (i : 0 ≤ t) :
        phi t*survival j.T*0.99 ≤ density (enc p l) (j.b+t) := by
    rw [← sub_neg_eq_add j.b,← phi_even t]
    exact density_floor f d h (neg_nonpos.mpr i) le_rfl (by norm_num)

theorem price_strip (a : t ≤ 0.54*j.E) :
        density (enc p l) (j.b+t)*(dec p l (j.b+t)-(j.b+1/(beta k*j.T))) ≤
            survival j.V*(j.E*Real.exp (0.04*j.E^2)*phi t) := by
    have m := f.stat.ordered_side l
    let r := j.b+1/(beta k*j.T)
    have w : j.b ≤ r := le_add_of_nonneg_right (one_div_nonneg.mpr
        (mul_nonneg (beta_pos d).le (by linarith only [h.level])))
    let v := influence (enc p l) (j.b+t) r
    have i : Integrable v source := influence_int m.measurable _ _
    have u : (∫ x in Iio j.T, v x ∂source) ≤ 0 := by
        apply integral_nonpos_of_ae
        filter_upwards [ae_restrict_mem measurableSet_Iio] with x hx
        have b : enc p l x ≤ j.b := by
            rw [f.actions.2.2.1]
            exact m.le_rightLim (mem_Iio.mp hx).le
        exact mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr (b.trans w)) (phi_pos _).le
    rw [← f.balance,← source_parts f.hi.le,
        integral_add_measure (i.restrict.add_measure i.restrict) i.restrict,
        integral_add_measure i.restrict i.restrict]
    refine (add_le_of_nonpos_right u).trans ((add_le_of_nonpos_left (strip f d h a)).trans ?_)
    change _ ≤ source.real (Ioi j.V)*_
    rw [← smul_eq_mul,← setIntegral_const]
    refine integral_mono_ae i.integrableOn (integrable_const _) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have b : j.E ≤ enc p l x-j.b := sub_le_sub ((f.local_at x).2.2.2.2.1 hx) le_rfl
    refine le_trans (mul_le_mul_of_nonneg_right (sub_le_sub_left w (enc p l x))
        (phi_pos _).le) ?_
    rw [show j.b+t-enc p l x = t-(enc p l x-j.b) by ring]
    exact far_likelihood h.next.distance.1 b a

theorem near (a : t ≤ 0.54*j.E) :
        max j.E 11.4 * (dec p l (j.b+t)-j.b-1/(beta k*j.T)) ≤ 11.4*0.00194 := by
    let v := max t 0
    let r := max j.E 11.4
    have g : 0 ≤ v := le_max_right _ _
    have s : 0 < r := lt_of_lt_of_le (by norm_num) (le_max_right _ _)
    have y := survival_pos j.T
    have c := phi_pos v
    have e : 0 < j.E := by linarith only [h.next.distance.1]
    have b : Monotone (dec p l) := by
        rw [f.stat.side_bayes l]
        exact posterior_mono (f.stat.ordered_side l).measurable
    have u := right_density f d h g
    have i := price_strip f d h (show v ≤ 0.54*j.E from max_le a (by positivity))
    have m := (div_le_iff₀ y).mp (survival_fall f.hi.le)
    have n : r*(survival j.V*(j.E*Real.exp (0.04*j.E^2)*phi v)) ≤
            11.4*0.00194*(phi v*survival j.T*0.99) := by
        have w := mul_le_mul_of_nonneg_right (far_exponent h) (mul_pos y c).le
        rw [sub_eq_add_neg,Real.exp_add] at w
        have z := mul_le_mul_of_nonneg_left m
            (show 0 ≤ r*j.E*Real.exp (0.04*j.E^2)*phi v by positivity)
        unfold r at z ⊢
        linarith only [w,z]
    have p := (mul_le_mul_of_nonneg_left i s.le).trans (n.trans
        (mul_le_mul_of_nonneg_left u (by norm_num)))
    apply le_trans (mul_le_mul_of_nonneg_left (sub_le_sub
        (sub_le_sub (b (add_le_add_left (le_max_left t 0) j.b)) le_rfl) le_rfl) s.le)
    apply le_of_mul_le_mul_right _ (lt_of_lt_of_le (by positivity) u)
    change r*(dec _ _ (j.b+v)-j.b-1/(beta k*j.T))*_ ≤ _
    linarith only [p]

omit f d h in
theorem tangent (v t : ℝ) : (1+t*(v-2*t))*phi (t-v) ≤ phi t := by
    have g : 1+t*(v-2*t) ≤ Real.exp (-(v*t-v^2/2)) := by
        refine le_trans ?_ (Real.add_one_le_exp _)
        linarith only [sq_nonneg (v-2*t)]
    refine (mul_le_mul_of_nonneg_right g (phi_pos _).le).trans_eq ?_
    rw [phi_tilt,tilt,mul_left_comm,← Real.exp_add,neg_add_cancel,Real.exp_zero,mul_one]

theorem remote (e : 3 ≤ x) (b : x ≤ t) :
        dec p l (j.b+t)-j.b ≤ 2*t+0.01*x := by
    have a : 0 < t := by linarith only [b,e]
    let v := density (enc p l) (j.b+t)
    have s : 0 < v := density_pos (f.stat.ordered_side l).measurable _
    let w (y : ℝ) := phi (j.b+t-enc p l y)
    let g := influence (enc p l) (j.b+t) (j.b+2*t)
    have k : Integrable w source := kernel_integrable (f.stat.ordered_side l).measurable _
    have i : Integrable g source := influence_int (f.stat.ordered_side l).measurable _ _
    have o : v+t*(∫ y, g y ∂source) ≤ survival j.T * phi t := by
        have j₀ : Integrable (fun y => w y+t*g y) source := k.add (i.const_mul _)
        change (∫ y, w y ∂source) + _ ≤ _
        rw [← integral_const_mul,← integral_add k (i.const_mul _),← source_split j.T,
            integral_add_measure j₀.restrict j₀.restrict]
        have u : (∫ y in Iio j.T, w y+t*g y ∂source) ≤ 0 := by
            refine integral_nonpos_of_ae ?_
            filter_upwards [ae_restrict_mem measurableSet_Iio] with y hy
            have q : enc p l y ≤ j.b := by
                rw [f.actions.2.2.1]
                exact (f.stat.ordered_side l).le_rightLim (mem_Iio.mp hy).le
            have r : 1+t*(enc p l y-(j.b+2*t)) ≤ 0 := by
                linarith only [mul_le_mul_of_nonneg_left q a.le, b, e,
                    mul_nonneg (show 0 ≤ t-3 by linarith) (show 0 ≤ t+3 by linarith)]
            unfold w g influence
            rw [Pi.zero_apply]
            linarith only [mul_nonpos_of_nonpos_of_nonneg r (phi_pos (j.b+t-enc p l y)).le]
        refine (add_le_of_nonpos_left u).trans ?_
        change _ ≤ source.real (Ioi j.T)*phi t
        rw [← smul_eq_mul,← setIntegral_const]
        refine integral_mono_ae j₀.integrableOn (integrable_const _) ?_
        filter_upwards with y
        unfold w g influence
        have g := tangent (enc p l y-j.b) t
        rw [show t-(enc p l y-j.b) = j.b+t-enc p l y by ring] at g
        linarith only [g]
    unfold g at o
    rw [f.balance] at o
    have h₀ : 9 ≤ x*t := by
        linarith only [mul_le_mul e (e.trans b) (by norm_num) (show 0 ≤ x by linarith)]
    apply le_of_mul_le_mul_left _ (mul_pos a s)
    unfold v at o s ⊢
    linarith only [o,right_density f d h a.le,mul_le_mul_of_nonneg_right h₀ s.le,s]

end Bend

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

variable {early : Bool}

namespace Bend

open Budget

/-! The earlier (R nonnegative) part of the loss of curvature. The
exponential tangent and the free quadratic maximum meet at w = 2.1. -/

def charge (z u r : ℝ) := (1-z^2)*(r^2+2*u*r)+4*z*r

theorem phi_integrable : Integrable phi volume := by
    simpa only [mul_one] using normal_int (integrable_const (μ := noise) (1:ℝ))

theorem phi_one : (∫ x, phi x) = 1 := by
    simpa using (normal (fun _ => 1)).symm

def headLoss (z : ℝ) :=
    0.00002*phi z + 4*2.1*0.399*0.001654*3.4*8.4*ramp 2.1 6.3 z +
        5.18*(Ici (2.1:ℝ)).indicator phi z

theorem head_integral : Integrable headLoss volume ∧ (∫ z, headLoss z) ≤ 0.118 := by
    have i : Integrable (fun z => 0.00002*phi z +
            4*2.1*0.399*0.001654*3.4*8.4*ramp 2.1 6.3 z) volume :=
        (phi_integrable.const_mul _).add ((ramp_int (by norm_num) _).const_mul _)
    have j := (phi_integrable.indicator (measurableSet_Ici (a := 2.1))).const_mul (5.18:ℝ)
    refine ⟨i.add j,?_⟩
    have t : power 2.1 0 ≤ 0.01791 := by
        have a : phi 2.1 ≤ 0.043991 := by
            rw [phi_exp]
            refine (mul_le_mul phi_sharp ?_ (Real.exp_pos _).le (by norm_num)).trans
                (by norm_num : (0.399:ℝ)*0.110253 ≤ 0.043991)
            apply discount 2 0.205 <;> norm_num
        have b := power_eq 2.1 0
        have c := power_eq 2.1 1
        have d := power_eq 2.1 2
        have e := power_eq 2.1 3
        have f := power_eq 2.1 4
        norm_num at b c d e f
        linarith only [a,b,c,d,e,f,power_nonneg 2.1 5]
    simp only [power,pow_zero,mul_one] at t
    unfold headLoss
    rw [integral_add i j,integral_add (phi_integrable.const_mul _)
        ((ramp_int (by norm_num) _).const_mul _),integral_const_mul,integral_const_mul,
        integral_const_mul,phi_one,ramp_area (by norm_num),integral_indicator measurableSet_Ici,
        integral_Ici_eq_integral_Ioi]
    linarith only [t]

theorem head_pos (z : ℝ) : 0 ≤ headLoss z := by
    have a := phi_pos z
    unfold headLoss ramp
    simp only [indicator,mem_Ici,mem_Iio]
    split_ifs <;> positivity

theorem top (h : 2.1 ≤ z) (d : 0 ≤ u) (s : 0 ≤ r) : charge z u r ≤ 5.18 := by
    have a : 4.41 ≤ z^2 := by
        linarith only [pow_le_pow_left₀ (by norm_num) h 2]
    have b : 0 < z^2-1 := by linarith
    apply le_of_mul_le_mul_left _ b
    unfold charge
    linarith only [sq_nonneg ((z^2-1)*r-2*z),a,mul_nonneg (sq_nonneg (z^2-1))
        (mul_nonneg d s)]

theorem tiny (h : z ≤ 1) (d : 0 ≤ u) (s : 0 ≤ r)
        (p : r ≤ 3.4*8.4*Real.exp (8.4*(max z 0-2.6)-6*u)) :
        r^2+2*u*r ≤ 0.00002 := by
    have b : r*Real.exp (6*u) ≤ 0.000045 := by
        refine (mul_le_mul_of_nonneg_right p (Real.exp_pos _).le).trans ?_
        rw [mul_assoc,← Real.exp_add,sub_add_cancel]
        apply le_trans _ (by norm_num : (3.4:ℝ)*8.4*0.0000015 ≤ 0.000045)
        apply mul_le_mul_of_nonneg_left _ (by norm_num)
        rw [← neg_neg (8.4*_)]
        apply discount 13 0.44 <;> norm_num
        linarith only [max_le h (by norm_num : (0:ℝ) ≤ 1)]
    have k := (mul_le_mul_of_nonneg_left (Real.add_one_le_exp _) s).trans b
    have a : r ≤ 0.000045 := by linarith only [k,mul_nonneg d s]
    linarith only [k,s,pow_le_pow_left₀ s a 2]

theorem tangent_price (h : 0 ≤ z) (i : z < 2.1) (d : 0 ≤ u)
        (p : r ≤ 3.4*8.4*Real.exp (8.4*(max z 0-2.6)-6*u)) :
        phi z*(4*z*r) ≤ 4*2.1*0.399*0.001654*3.4*8.4*ramp 2.1 6.3 z := by
    rw [max_eq_left h] at p
    have e : Real.exp (-6.405) ≤ 0.001654 := by apply discount 6 0.405 <;> norm_num
    have a : Real.exp (-(z^2/2))*Real.exp (8.4*(z-2.6)-6*u) ≤
            0.001654*ramp 2.1 6.3 z := by
        rw [ramp,indicator_of_mem (mem_Iio.mpr i),← Real.exp_add]
        refine le_trans ?_ (mul_le_mul_of_nonneg_right e (Real.exp_pos _).le)
        rw [← Real.exp_add,Real.exp_le_exp]
        linarith only [sq_nonneg (z-2.1),d]
    have b := mul_le_mul phi_sharp a (by positivity) (by norm_num)
    rw [← mul_assoc,← phi_exp] at b
    have v := mul_le_mul_of_nonneg_left p (phi_pos z).le
    have c := mul_le_mul (show z ≤ 2.1 from i.le) b (mul_nonneg (phi_pos _).le
        (Real.exp_pos _).le) (by norm_num)
    linarith only [c,mul_le_mul_of_nonneg_left v h]

theorem head_bound (d : 0 ≤ u) (s : 0 ≤ r)
        (p : z ≤ 2.1 → r ≤ 3.4*8.4*Real.exp (8.4*(max z 0-2.6)-6*u)) :
        phi z*charge z u r ≤ headLoss z := by
    have v := phi_pos z
    unfold headLoss
    rcases lt_or_ge z 2.1 with h|h
    · rw [indicator_of_notMem (show z ∉ Ici (2.1:ℝ) from not_le.mpr h),mul_zero,add_zero]
      unfold charge
      rw [mul_add,mul_comm 0.00002]
      apply add_le_add
      · apply mul_le_mul_of_nonneg_left _ v.le
        have a : 0 ≤ r^2+2*u*r := by positivity
        rcases le_total z 1 with e|e
        · exact (mul_le_of_le_one_left a (by linarith only [sq_nonneg z])).trans
              (tiny e d s (p h.le))
        exact le_trans (mul_nonpos_of_nonpos_of_nonneg
            (by linarith only [pow_le_pow_left₀ (by norm_num) e 2]) a) (by norm_num)
      rcases le_total 0 z with a|a
      · exact tangent_price a h d (p h.le)
      rw [ramp,indicator_of_mem (mem_Iio.mpr h)]
      exact le_trans (mul_nonpos_of_nonneg_of_nonpos v.le
          (mul_nonpos_of_nonpos_of_nonneg (by linarith only [a]) s)) (by positivity)
    rw [ramp,indicator_of_notMem (show z ∉ Iio (2.1:ℝ) from not_lt.mpr h),
        indicator_of_mem (mem_Ici.mpr h)]
    linarith only [mul_le_mul_of_nonneg_left (top h d s) v.le,v]

/-! Even moments on a Gaussian half-line. Subtract the boundary
primitive before applying the one-sided Mills estimate. -/

def bill (t a b c x : ℝ) :=
    (Ici t).indicator (fun y => phi y * (a + b*(y^2-1) + c*(y^4-3*y^2))) x

theorem bill_int (t a b c : ℝ) : Integrable (bill t a b c) volume := by
    have m := ((moderate_const a).add ((moderate_const b).mul
        (moderate_id.sq.sub (moderate_const 1)))).add ((moderate_const c).mul
            ((moderate_pow 4).sub ((moderate_const 3).mul moderate_id.sq)))
    exact (normal_int (m.integrable 0 1)).indicator measurableSet_Ici

theorem area (t a b c : ℝ) :
        (∫ x, bill t a b c x) = a*power t 0 + phi t*(b*t+c*t^3) := by
    let f (x : ℝ) := phi x*(a+b*(x^2-1)+c*(x^4-3*x^2))
    have m : Moderate (fun x => b*x+c*x^3) :=
        ((moderate_const b).mul moderate_id).add ((moderate_const c).mul (moderate_pow 3))
    have d (x : ℝ) (_ : x ∈ Ici t) :
            HasDerivAt (fun y => -(phi y*(b*y+c*y^3))) (f x-a*phi x) x := by
        apply ((phi_deriv _).mul (((hasDerivAt_id' x).const_mul b).add
            (((hasDerivAt_id' x).pow 3).const_mul c))).neg.congr_deriv
        norm_num [f]
        ring
    have g : Tendsto (fun y => -(phi y*(b*y+c*y^3))) atTop (𝓝 0) :=
        by simpa only [neg_zero] using (decay m).neg
    have i : IntegrableOn f (Ioi t) volume :=
        (integrable_indicator_iff (measurableSet_Ici (a := t))).mp
            (bill_int t a b c) |>.mono_set Ioi_subset_Ici_self
    have j : IntegrableOn (fun x => a*phi x) (Ioi t) volume :=
        (phi_integrable.const_mul _).integrableOn
    have e := integral_Ioi_of_hasDerivAt_of_tendsto' d (i.sub j) g
    rw [integral_sub i j,integral_const_mul,zero_sub,neg_neg] at e
    unfold bill
    rw [integral_indicator measurableSet_Ici,integral_Ici_eq_integral_Ioi]
    simp only [power,pow_zero,mul_one]
    unfold f at e
    linarith only [e]

def stripe (x : ℝ) := bill 1 0 1 0 x

theorem stripe_pos (x : ℝ) : 0 ≤ stripe x := by
    unfold stripe bill
    by_cases i : 1 ≤ x
    · rw [indicator_of_mem (mem_Ici.mpr i)]
      apply mul_nonneg (phi_pos _).le
      linarith only [pow_le_pow_left₀ (by norm_num) i 2]
    rw [indicator_of_notMem (show x ∉ Ici (1:ℝ) from i)]

theorem stripe_area : (∫ x, stripe x) ≤ 0.2421 := by
    unfold stripe
    rw [area]
    have i : Real.exp (-(1^2/2)) ≤ 0.6066 := by apply discount 0 0.5 <;> norm_num
    rw [phi_exp 1]
    linarith only [mul_le_mul phi_sharp i (Real.exp_pos _).le (by norm_num)]

def coeff (a : ℝ) := 2*(1+a)+0.01

def lastLoss (t a x : ℝ) :=
    coeff a*bill t (4+4*a) (4+4*a) (2*a) x

theorem last_eq (q : t ≤ x) :
        lastLoss t a x = phi x*(coeff a*x*(4*x+2*a*x*(x^2-1))) := by
    rw [lastLoss,bill,indicator_of_mem (mem_Ici.mpr q)]
    ring

theorem last_pos (b : 0 ≤ a) (g : 3 ≤ t) (x : ℝ) : 0 ≤ lastLoss t a x := by
    rcases le_or_gt t x with i|i
    · have h : 0 < x := by linarith
      have k : 0 ≤ x^2-1 := by linarith only [pow_le_pow_left₀ (by norm_num) (g.trans i) 2]
      rw [last_eq i,coeff]
      exact mul_nonneg (phi_pos x).le (by positivity)
    rw [lastLoss,bill,indicator_of_notMem (show x ∉ Ici t from not_le.mpr i),mul_zero]

def lastPrice (t a : ℝ) :=
    coeff a * ((4+4*a)/t + (4+4*a)*t + 2*a*t^3)

theorem last_area (b : 0 ≤ a) (g : 3 ≤ t) :
        (∫ x, lastLoss t a x) ≤ phi t*lastPrice t a := by
    have d : 0 < t := by linarith only [g]
    have p : 0 ≤ coeff a := by unfold coeff; positivity
    have k := power_eq t 0
    norm_num at k
    have m : power t 0 ≤ phi t / t := by
        rw [le_div_iff₀ d]
        linarith only [k,power_nonneg t 1]
    unfold lastLoss lastPrice
    rw [integral_const_mul,area]
    have e := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left m
        (by positivity : 0 ≤ 4+4*a)) p
    simp only [div_eq_mul_inv] at e ⊢
    linarith only [e]

end Bend

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

variable {early : Bool}

namespace Bend

open Budget

variable {K : ℝ}

/-! Constants for the two passes. The two moment bounds control both
the receiver error and its product with the local action displacement. -/

structure Pass (k K : ℝ) where
    M : ℝ
    N : ℝ
    cutoff : ℝ
    alpha : ℝ
    slope : 13 ≤ k
    pos : 0 ≤ M ∧ 0 ≤ N ∧ 0 ≤ alpha
    mass : 1/(beta k*40.312)+0.00194 ≤ M
    moment : 0.3*(1.24/k)/beta k + (1.24/k)*11.4*0.00194 ≤ N
    low : 3 ≤ cutoff
    high : cutoff ≤ (0.54-1.24/k)*8.4
    scale : 1.24/k ≤ alpha*(0.54-1.24/k)
    price : 0.118+M^2+4*0.399*M+4*0.2421*N+phi cutoff*lastPrice cutoff alpha < 2.08-K

def first : Pass 13 1.724 := by
    refine ⟨0.07124,0.08205,3.7347,0.2146,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
        norm_num [beta,lastPrice,coeff]
    have i : Real.exp (-(3.7347^2/2)) ≤ 0.000937 := by
        apply discount 6 0.97399 <;> norm_num
    have b := mul_le_mul phi_sharp i (Real.exp_pos _).le (by norm_num)
    rw [← phi_exp] at b
    linarith only [b]

def second : Pass 20 1.85 := by
    refine ⟨0.04083,0.03054,4.0152,0.1298,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
        norm_num [beta,lastPrice,coeff]
    have i : Real.exp (-(4.0152^2/2)) ≤ 0.0003157 := by
        apply discount 8 0.06091 <;> norm_num
    have b := mul_le_mul phi_sharp i (Real.exp_pos _).le (by norm_num)
    rw [← phi_exp] at b
    linarith only [b]

variable (s : Pass k K) (h : Zone j) (f : Physical p l j early k)
    (w : u ≤ j.length/k)

include s h w

theorem span : u ≤ 1.24/k*j.E := by
    have e : 0 < k := by linarith only [s.slope]
    rw [div_mul_eq_mul_div]
    exact w.trans (div_le_div_of_nonneg_right h.next.step.2 e.le)

include f

theorem near_bounds (a : u-z ≤ 0.54*j.E) (i : 0 ≤ u) :
        dec p l (j.b+u-z)-j.b ≤ s.M ∧ u*(dec p l (j.b+u-z)-j.b) ≤ s.N := by
    have e := f.positive
    have v := beta_pos s.slope
    have b : 0 < j.T := by linarith only [h.level]
    have k₀ : 0 < max j.E 11.4 := lt_of_lt_of_le (by norm_num) (le_max_right _ _)
    have q := near f s.slope h a
    rw [← add_sub_assoc] at q
    constructor
    · refine le_trans ?_ s.mass
      have g : dec p l (j.b+u-z)-j.b-1/(beta k*j.T) ≤ 0.00194 := by
          apply le_of_mul_le_mul_left _ k₀
          exact q.trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (by norm_num))
      linarith only [g,one_div_le_one_div_of_le (by positivity)
          (mul_le_mul_of_nonneg_left h.level v.le)]
    refine le_trans ?_ s.moment
    have r : u ≤ 1.24/k*max j.E 11.4 :=
        (span s h w).trans (mul_le_mul_of_nonneg_left (le_max_left _ _) (by positivity))
    have c : u*(dec p l (j.b+u-z)-j.b-1/(beta k*j.T)) ≤ 1.24/k*11.4*0.00194 := by
        rcases le_total (dec p l (j.b+u-z)-j.b-1/(beta k*j.T)) 0 with y|y
        · exact (mul_nonpos_of_nonneg_of_nonpos i y).trans (by positivity)
        linarith only [mul_le_mul_of_nonneg_right r y,
            mul_le_mul_of_nonneg_left q (show 0 ≤ 1.24/k by positivity)]
    have d : u*(1/(beta k*j.T)) ≤ 0.3*(1.24/k)/beta k := by
        rw [← mul_div_assoc,mul_one,div_le_div_iff₀ (by positivity) v]
        have g := (span s h w).trans (mul_le_mul_of_nonneg_left h.next.distance.2
            (by positivity : 0 ≤ 1.24/k))
        linarith only [mul_le_mul_of_nonneg_right g v.le]
    linarith only [c,d]

theorem distant_bounds (u₀ : 0 ≤ u) (a : 0.54*j.E < u-z) :
        s.cutoff ≤ -z ∧ u ≤ s.alpha*(-z) ∧
        dec p l (j.b+u-z)-j.b ≤ coeff s.alpha*(-z) := by
    have d : 0 ≤ j.E := by linarith only [h.next.distance.1]
    have b : 0 ≤ 0.54-1.24/k := by
        linarith only [s.high,s.low]
    have i : (0.54-1.24/k)*j.E ≤ -z := by linarith only [a,span s h w]
    have e := s.high.trans ((mul_le_mul_of_nonneg_left h.next.distance.1 b).trans i)
    have g : u ≤ s.alpha*(-z) := by
        linarith only [mul_le_mul_of_nonneg_left i s.pos.2.2,
            mul_le_mul_of_nonneg_right s.scale d,span s h w]
    refine ⟨e,g,?_⟩
    have c := remote f s.slope h (s.low.trans e) (show -z ≤ u-z by linarith)
    rw [← add_sub_assoc] at c
    unfold coeff
    linarith only [c,g]

end Bend

end Lateral

namespace Lateral

open Triple Excess

variable {p : Policy} {l : Bool} {j : Triple} {r x y z t k a b u v : ℝ}

variable {early : Bool}

namespace Bend

open Budget

variable {K : ℝ} (s : Pass k K)

/-! Splitting at the signed posterior displacement. All three
majorants are nonnegative, so each can be integrated on its full domain. -/

def middle (z : ℝ) :=
    s.M^2*phi z + 4*s.M*linear 0 (-z) + 2*s.N*(stripe z+stripe (-z))

theorem middle_int : Integrable (middle s) volume ∧
        (∫ z, middle s z) ≤ s.M^2+4*0.399*s.M+4*0.2421*s.N := by
    have i : Integrable (fun z => s.M^2*phi z + 4*s.M*linear 0 (-z)) volume :=
        (phi_integrable.const_mul _).add ((linear_int _).comp_neg.const_mul _)
    have j : Integrable stripe volume := bill_int 1 0 1 0
    have k : Integrable (fun z => 2*s.N*(stripe z+stripe (-z))) volume :=
        (j.add j.comp_neg).const_mul _
    refine ⟨i.add k,?_⟩
    unfold middle
    rw [integral_add i k,integral_add (phi_integrable.const_mul _)
        ((linear_int _).comp_neg.const_mul _),integral_const_mul,integral_const_mul,
        integral_const_mul,integral_add j j.comp_neg,phi_one,
        integral_neg_eq_self,linear_area,integral_neg_eq_self]
    linarith only [mul_le_mul_of_nonneg_left phi_sharp s.pos.1,
        mul_le_mul_of_nonneg_left stripe_area s.pos.2.1]

theorem lin_pos (z : ℝ) : 0 ≤ linear 0 z := by
    unfold linear
    by_cases i : 0 ≤ z
    · rw [indicator_of_mem (mem_Ici.mpr i)]
      exact mul_nonneg (phi_pos _).le i
    rw [indicator_of_notMem (show z ∉ Ici (0:ℝ) from i)]

theorem middle_pos (z : ℝ) : 0 ≤ middle s z :=
    add_nonneg (add_nonneg (mul_nonneg (sq_nonneg _) (phi_pos _).le)
        (mul_nonneg (mul_nonneg (by norm_num) s.pos.1) (lin_pos _)))
        (mul_nonneg (mul_nonneg (by norm_num) s.pos.2.1)
            (add_nonneg (stripe_pos _) (stripe_pos _)))

theorem strip_charge (d : 0 ≤ u) (i : 0 ≤ r) (b : u*r ≤ s.N) :
        phi z * ((z^2-1)*(2*u*r)) ≤ 2*s.N*(stripe z+stripe (-z)) := by
    have e : 0 ≤ 2*s.N := mul_nonneg (by norm_num) s.pos.2.1
    have v := phi_pos z
    have a (x : ℝ) (g : 1 ≤ x) :
            phi x * ((x^2-1)*(2*u*r)) ≤ 2*s.N*stripe x := by
        have k : 0 ≤ x^2-1 := by linarith only [pow_le_pow_left₀ (by norm_num) g 2]
        rw [stripe,bill,indicator_of_mem (mem_Ici.mpr g)]
        linarith only [mul_le_mul_of_nonneg_right b (mul_nonneg (phi_pos x).le k)]
    rcases le_total 1 z with q|q
    · exact (a z q).trans (mul_le_mul_of_nonneg_left
          (le_add_of_nonneg_right (stripe_pos _)) e)
    rcases le_total 1 (-z) with h|h
    · have g := a (-z) h
      rw [phi_even,neg_sq] at g
      exact g.trans (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (stripe_pos _)) e)
    exact (mul_nonpos_of_nonneg_of_nonpos v.le (mul_nonpos_of_nonpos_of_nonneg
        (by linarith only [mul_nonneg (sub_nonneg.mpr q) (sub_nonneg.mpr h)])
            (by positivity))).trans
        (mul_nonneg e (add_nonneg (stripe_pos _) (stripe_pos _)))

theorem middle_bound (d : 0 ≤ u) (i : 0 ≤ r) (a : r ≤ s.M) (b : u*r ≤ s.N) :
        phi z*charge z u (-r) ≤ middle s z := by
    have v := phi_pos z
    have g : phi z*(4*z*(-r)) ≤ 4*s.M*linear 0 (-z) := by
        rcases le_total 0 (-z) with h|h
        · rw [linear,indicator_of_mem (mem_Ici.mpr h),phi_even]
          linarith only [mul_le_mul_of_nonneg_left a (mul_nonneg v.le h)]
        exact (mul_nonpos_of_nonneg_of_nonpos v.le
            (mul_nonpos_of_nonneg_of_nonpos (by linarith) (neg_nonpos.mpr i))).trans
            (mul_nonneg (mul_nonneg (by norm_num) s.pos.1) (lin_pos _))
    unfold middle charge
    linarith only [g,strip_charge s (z := z) d i b,
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ i a 2) v.le,
        mul_nonneg v.le (sq_nonneg (z*r))]

theorem remote_bound (i : 0 ≤ r) (a : s.cutoff ≤ x) (b : u ≤ s.alpha*x)
        (c : r ≤ coeff s.alpha*x) :
        phi (-x)*charge (-x) u (-r) ≤ lastLoss s.cutoff s.alpha x := by
    have v : 0 < x := by linarith only [s.low,a]
    have e : 0 ≤ x^2-1 := by
        linarith only [pow_le_pow_left₀ (by norm_num) (s.low.trans a) 2]
    have m : 0 ≤ 4*x+2*s.alpha*x*(x^2-1) := by have := s.pos.2.2; positivity
    rw [phi_even,last_eq a,charge]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    linarith only [mul_le_mul_of_nonneg_right c m,
        mul_le_mul_of_nonneg_right b (mul_nonneg i e),mul_nonneg (sq_nonneg r) e]

def loss (z : ℝ) := headLoss z + middle s z + lastLoss s.cutoff s.alpha (-z)

theorem loss_int : Integrable (loss s) volume ∧ (∫ z, loss s z) < 2.08-K := by
    obtain ⟨i,a⟩ := head_integral
    obtain ⟨j,b⟩ := middle_int s
    have k : Integrable (lastLoss s.cutoff s.alpha) volume :=
        (bill_int _ _ _ _).const_mul _
    have m : Integrable (fun z => headLoss z+middle s z) volume := i.add j
    refine ⟨m.add k.comp_neg,?_⟩
    unfold loss
    rw [integral_add m k.comp_neg,integral_add i j,integral_neg_eq_self]
    linarith only [a,b,last_area s.pos.2.2 s.low,s.price]

theorem point (h : Zone j) (f : Physical p l j early k)
        (i : 0 ≤ u) (w : u ≤ j.length/k) (z : ℝ) :
        phi z * charge z u (j.b-dec p l (j.b+u-z)) ≤ loss s z := by
    unfold loss
    have a := head_pos z
    have b := middle_pos s z
    have c := last_pos s.pos.2.2 s.low (-z)
    rcases le_total (dec p l (j.b+u-z)) j.b with d|d
    · refine (head_bound i (sub_nonneg.mpr d) (front (thirteen f s.slope) h i)).trans ?_
      exact (le_add_of_nonneg_right b).trans (le_add_of_nonneg_right c)
    rw [← neg_sub (dec p l (j.b+u-z)) j.b]
    rcases le_or_gt (u-z) (0.54*j.E) with g|g
    · obtain ⟨m,n⟩ := near_bounds s h f w g i
      exact (middle_bound s i (sub_nonneg.mpr d) m n).trans
          ((le_add_of_nonneg_left a).trans (le_add_of_nonneg_right c))
    obtain ⟨m,n,e⟩ := distant_bounds s h f w i g
    have q := remote_bound s (sub_nonneg.mpr d) m n e
    rw [neg_neg] at q
    exact q.trans (le_add_of_nonneg_left (add_nonneg a b))

end Bend

end Lateral

namespace Lateral

variable {p : Policy} {a : Chart} {l : Bool} {j : Triple} {k x y K : ℝ} {early : Bool}

open Lateral.Budget

/-! Frozen curvature at each point of a whole interval of trial actions.
The Euler equation is only used on the two traces in the subsequent
mean value argument. -/

theorem baseline (u : ℝ) :
        let f := fun z => 2 + u^2*(z^2-1) + (4*u)*z
        Integrable f noise ∧ (∫ z, f z ∂noise) = 2 := by
    have i : Integrable (fun z => z^2-1) noise :=
        ((moderate_pow 2).integrable 0 1).sub (integrable_const _)
    have a : Integrable (fun z => 2+u^2*(z^2-1)) noise :=
        (integrable_const _).add (i.const_mul _)
    have b := (moderate_id.integrable 0 1).const_mul (4*u)
    refine ⟨a.add b,?_⟩
    dsimp only
    rw [integral_add a b,integral_add (integrable_const _) (i.const_mul _),
        integral_const_mul,integral_const_mul,integral_sub
        ((moderate_pow 2).integrable 0 1) (integrable_const _),noise_second,
        Moments.constant,Moments.constant,integral_id_gaussianReal]
    ring

theorem Physical.frozen (h : Physical p l j early k) : Physical p l j false k :=
    ⟨h.stat,h.same,h.growth,h.positive,h.lo,h.hi,h.past,h.here,h.first,h.density,
        fun e => nomatch e⟩

theorem Physical.bend (h : Physical p l j early k) (v : Zone j) (s : Bend.Pass k K)
        (a : x ∈ Icc j.b (j.b+j.length/k)) :
        K < 0.08+curvature (dec p l) x := by
    let u := x-j.b
    have i : 0 ≤ u := sub_nonneg.mpr a.1
    have w : u ≤ j.length/k := sub_le_iff_le_add'.mpr a.2
    have n := h.stat.side_mod l
    have m := n.err x
    have c := (((moderate_id.mul (moderate_id.mul m.sq)).sub m.sq).sub
        ((moderate_const 4).mul (moderate_id.mul m))).add (moderate_const 2)
    have e := c.integrable 0 1
    obtain ⟨g,b⟩ := baseline u
    obtain ⟨i₀,r⟩ := Bend.loss_int s
    have d : 2-curvature (dec p l) x < 2.08-K := by
        rw [← b,curvature_integral n,← integral_sub g e,normal]
        refine lt_of_le_of_lt (integral_mono_ae (normal_int (g.sub e)) i₀.comp_neg ?_)
            ((integral_neg_eq_self _ _).trans_lt r)
        filter_upwards with z
        have q := Bend.point s v h i w (-z)
        rw [phi_even,show j.b+u- -z = x+z by unfold u; ring] at q
        refine le_trans (le_of_eq ?_) q
        unfold Bend.charge u err
        ring
    linarith only [d]

def gradient (g : ℝ → ℝ) (v : ℝ) := 0.08*v + velocity g v

theorem grad_bound {g : ℝ → ℝ} (m : Moderate g) {u v : ℝ} (r : x ∈ Icc u v)
        (t : y ∈ Icc u v) (f : ∀ z ∈ Icc u v, K < 0.08+curvature g z) :
        K*|x-y| ≤ |gradient g x-gradient g y| := by
    have d (z : ℝ) : HasDerivAt (gradient g) (0.08+curvature g z) z := by
        simpa only [mul_one] using (((hasDerivAt_id' z).const_mul 0.08).add
            (velocity_deriv m z))
    have e {s t : ℝ} (i : s ∈ Icc u v) (j : t ∈ Icc u v) (w : s ≤ t) :
            K*|t-s| ≤ |gradient g t-gradient g s| := by
        rcases w.eq_or_lt with b|b
        · simp [b]
        obtain ⟨z,hz,a⟩ := exists_hasDerivAt_eq_slope (gradient g) _ b
            (continuous_iff_continuousAt.mpr fun z => (d z).continuousAt).continuousOn
            (fun z _ => d z)
        have k := (f z ⟨i.1.trans hz.1.le,hz.2.le.trans j.2⟩).le.trans_eq a
        rw [abs_of_pos (sub_pos.mpr b)]
        exact ((le_div_iff₀ (sub_pos.mpr b)).mp k).trans (le_abs_self _)
    rcases le_total y x with b|b
    · exact e t r b
    rw [abs_sub_comm,abs_sub_comm (gradient g x)]
    exact e r t b

theorem Physical.trace_range (h : Physical p l j early k) (w : x ∈ Icc j.T j.V) :
        trace p l j.T j.V x ∈ Icc j.b (j.b+j.length/k) := by
    have a := probe_at (h.stat.ordered_side l) h.here h.hi w x
    rw [h.actions.2.2.1]
    exact ⟨sub_nonneg.mp a.1,by
        have b := a.2.1.trans (div_le_div_of_nonneg_right
            (sub_le_sub w.2 (le_refl j.T)) h.positive.le)
        unfold Triple.length
        linarith only [b]⟩

theorem Physical.improve (h : Physical p l j early k) (u : Zone j)
        (f : Bend.Pass k K) (d : 0 < K) : PhysicalLip p l j.T j.V (0.08/K) := by
    intro x hx y hy
    have b := grad_bound (h.stat.side_mod l) (h.trace_range hx) (h.trace_range hy)
        (fun _ => h.bend u f)
    have e (t : ℝ) : gradient (dec p l) (trace p l j.T j.V t) = 0.08*t := by
        rw [gradient,h.stat.trace_euler]
        ring
    rw [e,e,← mul_sub,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 0.08)] at b
    rw [div_mul_eq_mul_div,le_div_iff₀ d,mul_comm _ K]
    exact b

end Lateral

namespace Lateral

open Triple

/-! Two curvature passes, each simultaneous over every branch. The
second pass and its frozen gradient estimate also work for stationary
roots without a global best-response hypothesis. -/

structure GeometryCells : Prop where
    steps : JumpCells
    projection : Triple.Projection

variable {p : Policy} {a : Chart} {l : Bool} {n : ℕ} {j : Triple}

theorem previous_lip {k : ℝ} (c : Core p a.toSix)
        (w : ∀ i, PhysicalLip p l (a.cut l i) (a.cut l (i+1)) k) (e : 0.041 ≤ k) (n : ℕ) :
        PhysicalLip p l (a.prev l n) (a.cut l n) k := by
    cases n with
    | zero =>
        rw [Chart.prev,a.start]
        exact ((c.sides l).lip 5).relax e
    | succ i => exact w i

theorem Launch.physical_twenty (h : Launch p a) (f : GeometryCells) (l : Bool) (n : ℕ) :
        Physical p l (band p a l n) false 20 := by
    have k (i : ℕ) : PhysicalLip p l (a.cut l i) (a.cut l (i+1)) (1/20) :=
        ((h.physical l i).improve (h.zone f.steps f.projection l i)
            Bend.first (by norm_num)).relax (by norm_num)
    have y := (h.physical l n).frozen
    exact ⟨y.stat,y.same,y.growth,by norm_num,y.lo,y.hi,
        previous_lip h.core k (by norm_num) _,k _,y.first,y.density,fun e => nomatch e⟩

theorem refineTail (f : GeometryCells) (h : Launch p a) (l : Bool) (n : ℕ) :
        Geometry p l (a.prev l n) (a.cut l n) (a.cut l (n+1)) :=
    let z := h.zone f.steps f.projection l n
    let y := z.here
    ⟨y.distance,y.scale,y.step,y.earlier,y.offset,y.shift,h.cost f.steps l n,y.cross,
        z.length,z.probability,z.fall,(h.physical_twenty f l n).improve z
            Bend.second (by norm_num)⟩

theorem root_lip (h : Root p a) (l : Bool) (n : ℕ) :
        PhysicalLip p l (a.prev l n) (a.cut l n) (1/23) :=
    previous_lip h.core (fun i => (h.geometry l i).lip.relax (by norm_num)) (by norm_num) n

theorem root_ord (h : Root p a) (l : Bool) (n : ℕ) : a.prev l n < a.cut l n := by
    obtain ⟨u,_⟩ := (h.geometry l n).step
    linarith only [u,(h.geometry l n).distance.1]

theorem past_span (h : Root p a) (l : Bool) (n : ℕ) :
        let j := band p a l n
        j.a-j.B ≤ j.width/23 := by
    have o := root_ord h l n
    have t := probe_at (h.equations.ordered_side l) (root_lip h l n) o
        (right_mem_Icc.mpr o.le) 0
    have u := t.2.1
    rw [trace,if_neg o.ne',if_pos rfl] at u
    exact u

theorem root_jump (h : Root p a) (l : Bool) (n : ℕ) : 6 ≤ gap p l (a.cut l n) := by
    let j := band p a l n
    have z : Zone j := root_zone h l n
    have k : j.a-j.B ≤ j.width/23 := past_span h l n
    have f : j.width ≤ 1.24*j.D := z.here.step.2
    have d : 8.4 ≤ j.D := z.here.distance.1
    unfold D at d f
    change 6 ≤ j.b-j.a
    linarith only [d,f,k]

theorem physical_root (h : Root p a) (l : Bool) (n : ℕ) :
        Physical p l (band p a l n) false 23 := by
    have o : a.cut l n < a.cut l (n+1) := root_ord h l (n+1)
    refine ⟨h.equations,rfl,h.core.growth,by norm_num,root_ord h l n,o,root_lip h l n,
        (h.geometry l n).lip.relax (by norm_num),?_,⟨?_,h.density l n⟩,fun e => nomatch e⟩
    · cases n with
      | zero => exact le_trans (by norm_num : (6:ℝ) ≤ 7) (h.core.sides l).fifth_gap
      | succ i => exact root_jump h l i
    cases n with
    | zero => exact h.fifth l
    | succ i => exact h.density l i

theorem root_bend (h : Root p a) (l : Bool) (n : ℕ) :
        let j := band p a l n
        ∀ x ∈ Icc j.b (j.b+j.length/20), 1.85 < 0.08+curvature (dec p l) x := by
    have w := physical_root h l n
    have d : Physical p l (band p a l n) false 20 :=
        ⟨w.stat,w.same,w.growth,by norm_num,w.lo,w.hi,w.past.relax (by norm_num),
            w.here.relax (by norm_num),w.first,w.density,w.entry⟩
    exact fun _ x => d.bend (root_zone h l n) Bend.second x

end Lateral

end

end Witsenhausen.Anchor
