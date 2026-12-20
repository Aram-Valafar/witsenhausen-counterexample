import AnchorCrossing

/-! The scalar minimizer on a closed ray. At the left endpoint only
the right inequality on the derivative is available. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Past

variable {P : Past} {a b u v x y : ℝ}

def objective (P : Past) (x u : ℝ) := (u-x)^2/25 + P.A u

def marginal (P : Past) (x u : ℝ) := 0.08*(u-x) + P.A₁ u

structure Contact (P : Past) (b x u : ℝ) : Prop where
    domain : b ≤ u
    right : 0 ≤ P.marginal x u
    left : b < u → P.marginal x u = 0

theorem Ready.monotone (w : P.Ready a b) (k : AtomCells) :
        MonotoneOn P.A₁ (Ici b) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici _)
        (fun x _ => (P.deriv_first x).continuousAt.continuousWithinAt)
        (fun x _ => (P.deriv_first x).differentiableAt.differentiableWithinAt)
    intro x hx
    obtain ⟨q,t⟩ := w.signs k (mem_Ici.mp (interior_subset hx))
    rw [(P.deriv_first x).deriv]
    linarith

theorem Ready.contact (w : P.Ready a b) (k : AtomCells) (x : ℝ) :
        ∃ u, P.Contact b x u := by
    rcases le_or_gt 0 (P.marginal x b) with h|h
    · exact ⟨b,le_rfl,h,fun q => (lt_irrefl _ q).elim⟩
    let r := x-12.5*P.A₁ b
    have hr : b < r := by unfold r; unfold marginal at h; linarith
    have j : 0 ≤ P.marginal x r := by
        have t := w.monotone k (mem_Ici.mpr le_rfl) (mem_Ici.mpr hr.le) hr.le
        unfold marginal r at *
        linarith
    have c : Continuous P.A₁ := continuous_iff_continuousAt.mpr
        (fun y => (P.deriv_first y).continuousAt)
    obtain ⟨u,l,p⟩ := intermediate_value_Icc hr.le
        (show Continuous (P.marginal x) by unfold marginal; fun_prop).continuousOn
        (show (0:ℝ) ∈ Icc (P.marginal x b) (P.marginal x r) from ⟨h.le,j⟩)
    exact ⟨u,l.1,p.ge,fun _ => p⟩

theorem Contact.beyond (j : P.Contact b x u) (w : P.Ready a b) (k : AtomCells)
        (h : b ≤ v) (e : P.marginal x v < 0) : v < u := by
    by_contra! p
    have m := w.monotone k j.domain h p
    have r := j.right
    unfold marginal at r e
    linarith

theorem Ready.scaled (w : P.Ready a b) (k : AtomCells) :
        MonotoneOn (fun u => Real.exp (u/2)*P.A₁ u) (Ici b) := by
    have t (u : ℝ) := (((hasDerivAt_id' u).div_const 2).exp).mul (P.deriv_first u)
    apply monotoneOn_of_deriv_nonneg (convex_Ici _)
        (fun u _ => (t u).continuousAt.continuousWithinAt)
        (fun u _ => (t u).differentiableAt.differentiableWithinAt)
    intro u hu
    rw [(t u).deriv]
    linarith only [mul_pos (Real.exp_pos (u/2))
        (w.curvature k (mem_Ici.mp (interior_subset hu)))]

theorem Ready.tangent (w : P.Ready a b) (k : AtomCells) (i : b ≤ u) (j : b ≤ v) :
        2*P.A₁ u*(1-Real.exp (-(v-u)/2)) ≤ P.A v - P.A u := by
    let f (y : ℝ) := P.A y+2*P.A₁ u*Real.exp (-(y-u)/2)
    have t (y : ℝ) : HasDerivAt f
            (P.A₁ y-P.A₁ u*Real.exp (-(y-u)/2)) y := by
        have p := ((((hasDerivAt_id' y).sub_const u).neg.div_const 2).exp)
        apply ((P.deriv_A y).add (p.const_mul (2*P.A₁ u))).congr_deriv
        simp only [Pi.neg_apply]
        ring
    have d (y : ℝ) : Real.exp (y/2)*deriv f y =
            Real.exp (y/2)*P.A₁ y - Real.exp (u/2)*P.A₁ u := by
        rw [(t y).deriv,mul_sub,mul_comm (P.A₁ u),← mul_assoc,← Real.exp_add,
            show y/2+ -(y-u)/2 = u/2 by ring]
    have m : f u ≤ f v := by
        rcases le_total u v with e|e
        · have c : MonotoneOn f (Ici u) := by
              apply monotoneOn_of_deriv_nonneg (convex_Ici _)
                  (fun y _ => (t y).continuousAt.continuousWithinAt)
                  (fun y _ => (t y).differentiableAt.differentiableWithinAt)
              intro y hy
              have p := mem_Ici.mp (interior_subset hy)
              apply nonneg_of_mul_nonneg_right _ (Real.exp_pos (y/2))
              rw [d]
              exact sub_nonneg.mpr (w.scaled k i (i.trans p) p)
          exact c (mem_Ici.mpr le_rfl) (mem_Ici.mpr e) e
        · have c : AntitoneOn f (Icc v u) := by
              apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
                  (fun y _ => (t y).continuousAt.continuousWithinAt)
                  (fun y _ => (t y).differentiableAt.differentiableWithinAt)
              intro y hy
              have p := mem_Icc.mp (interior_subset hy)
              apply nonpos_of_mul_nonpos_right _ (Real.exp_pos (y/2))
              rw [d]
              exact sub_nonpos.mpr (w.scaled k (j.trans p.1) i p.2)
          exact c (left_mem_Icc.mpr e) (right_mem_Icc.mpr e) e
    simp only [f,sub_self,neg_zero,zero_div,Real.exp_zero] at m
    linarith only [m]

def remainder (t : ℝ) := t + 2*(Real.exp (-t/2)-1)
def J (t : ℝ) := t^2/25 + 0.2*remainder t

theorem remainder_nn (t : ℝ) : 0 ≤ remainder t := by
    unfold remainder
    linarith only [Real.add_one_le_exp (-t/2)]

theorem Contact.growth (h : P.Contact b x u) (w : P.Ready a b) (k : AtomCells)
        (e : 2.5 ≤ u-x) (p : b ≤ v) : J (v-u) ≤ P.objective x v-P.objective x u := by
    have l := w.tangent k h.domain p
    have m := mul_le_mul_of_nonneg_right e (remainder_nn (v-u))
    unfold remainder at m
    have q : 0 ≤ P.marginal x u*(1-Real.exp (-(v-u)/2)) := by
        rcases h.domain.eq_or_lt with r|r
        · have z := Real.exp_le_one_iff.mpr (show -(v-u)/2 ≤ 0 by linarith only [r,p])
          exact mul_nonneg h.right (sub_nonneg.mpr z)
        rw [h.left r,zero_mul]
    unfold marginal at q
    unfold objective J remainder
    linarith only [l,m,q]

theorem Contact.best (h : P.Contact b x u) (w : P.Ready a b) (k : AtomCells)
        (e : 2.5 ≤ u-x) (p : b ≤ v) : P.objective x u ≤ P.objective x v := by
    have t := h.growth w k e p
    unfold J at t
    linarith only [t,remainder_nn (v-u),sq_nonneg (v-u)]

end Past

end

end Witsenhausen.Anchor
