import AnchorCalEndpoints

/-! Integration by parts on rank. Only the nominal profile needs a
derivative. The clipped quantile need not have two-sided derivatives at
ranks zero and one. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

structure Smooth (f d : ℝ → ℝ) : Prop where
    cont : Continuous f
    slope : Continuous d
    rate : ∀ x ∈ Ioo (0:ℝ) 1, HasDerivAt f (d x) x

variable {a b : ℝ} {f g d e : ℝ → ℝ}

theorem small_cont (p : Continuous f) : Small f := by
    obtain ⟨M,h⟩ := isCompact_Icc.bddAbove_image (K := Icc (0:ℝ) 1) p.abs.continuousOn
    exact ⟨p.measurable,M,uniform_ae.mono fun _ ht =>
        h (mem_image_of_mem _ (Ioo_subset_Icc_self ht))⟩

theorem Smooth.primitive (p : Smooth f d) : avg d = f 1-f 0 := by
    rw [avg,uniform,← intervalIntegral.integral_of_le zero_le_one]
    exact intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le zero_le_one
        p.cont.continuousOn p.rate (p.slope.intervalIntegrable _ _)

theorem Smooth.mul (p : Smooth f d) (q : Smooth g e) :
        Smooth (fun t => f t*g t) (fun t => d t*g t + f t*e t) :=
    ⟨p.cont.mul q.cont,(p.slope.mul q.cont).add (p.cont.mul q.slope),
        fun t ht => (p.rate t ht).mul (q.rate t ht)⟩

theorem Smooth.parts (p : Smooth f d) (q : Smooth g e) :
        cross d g + cross f e = f 1*g 1 - f 0*g 0 := by
    have h := (p.mul q).primitive
    rw [avg_add ((small_cont p.slope).mul (small_cont q.cont))
        ((small_cont p.cont).mul (small_cont q.slope))] at h
    exact h

theorem Smooth.comp (p : Smooth f d) (h : Continuous e)
        (k : ∀ x, HasDerivAt g (e x) x) :
        Smooth (fun t => g (f t)) (fun t => e (f t)*d t) :=
    ⟨(continuous_iff_continuousAt.mpr fun x => (k x).continuousAt).comp p.cont,
        (h.comp p.cont).mul p.slope,fun t ht => (k _).comp t (p.rate t ht)⟩

theorem Smooth.affine (p : Smooth f d) (l r : ℝ) :
        (r-l)*avg f + cross d (fun t => (1-t)*l+t*r) = f 1*r - f 0*l := by
    have q : Smooth (fun t => (1-t)*l+t*r) (fun _ => r-l) := by
        refine ⟨by fun_prop,continuous_const,?_⟩
        intro t _
        apply ((((hasDerivAt_id' t).const_sub 1).mul_const l).add
            ((hasDerivAt_id' t).mul_const r)).congr_deriv
        ring
    have j := p.parts q
    rw [show cross f (fun _ => r-l) = (r-l)*avg f by
        rw [cross,avg,integral_mul_const,mul_comm,avg]] at j
    simpa only [sub_self,zero_mul,one_mul,zero_add,sub_zero,add_zero,add_comm] using j

theorem Q_smooth (h : a < b) : Smooth (Q a b) (speed a b) :=
    ⟨Q_cont h,speed_cont h,fun _ j => Q_deriv h j⟩

theorem moment_smooth (h : a < b) :
        Smooth (fun t => L (Q a b t)) (fun t => mass a b * Q a b t) := by
    have j := (Q_smooth h).comp (by fun_prop) L_deriv
    convert j using 1
    ext t
    have := (sourcePDF_pos (Q a b t)).ne'
    unfold speed
    field_simp

theorem first_moment (h : a < b) : mass a b * avg (Q a b) = L b-L a := by
    simpa only [avg_scale,Q_one h,Q_zero h] using (moment_smooth h).primitive

theorem second_moment (h : a < b) :
        mass a b * avg (fun t => Q a b t^2) = J b-J a := by
    have j := (Q_smooth h).comp (by fun_prop) J_deriv
    have e (t : ℝ) : Q a b t^2 * sourcePDF (Q a b t) * speed a b t = mass a b * Q a b t^2 := by
        have := (sourcePDF_pos (Q a b t)).ne'
        unfold speed
        field_simp
    simpa only [e,avg_scale,Q_one h,Q_zero h] using j.primitive

theorem cross_moment (p : Smooth f d) (h : a < b) :
        mass a b * cross f (Q a b) = f 1*L b-f 0*L a-cross d (fun t => L (Q a b t)) := by
    have j := p.parts (moment_smooth h)
    rw [Q_one h,Q_zero h,cross_scale] at j
    linarith only [j]

theorem first_change {c e : ℝ} (h : a < b) (k : c < e) :
        ∃ u ∈ uIcc a c, ∃ v ∈ uIcc b e,
        mass c e * avg (Q c e-Q a b) =
            (avg (Q a b)-u)*dq a c + (v-avg (Q a b))*dq b e := by
    obtain ⟨u,p,s⟩ := average_endpoint a c
    obtain ⟨v,q,t⟩ := average_endpoint b e
    have j : mass c e = mass a b + dq b e-dq a c := by
        rw [mass_eq k.le,mass_eq h.le,dq,dq]
        ring
    refine ⟨u,p,v,q,?_⟩
    rw [show avg (Q c e-Q a b) = _ from
        avg_sub (Q_arc k).small (Q_arc h).small,mul_sub,first_moment k,j]
    linarith only [first_moment h,s,t]

end Cal

end

end Witsenhausen.Anchor
