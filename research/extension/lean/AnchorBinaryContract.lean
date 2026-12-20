import AnchorBinaryZone

/-! Compress an arbitrary supported population to a single atom.
Use the scalar crossing bounds for every intermediate population of
the same mass in the common support. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Binary

open Cloud

variable {A B : Cloud} {W : Window} {l r u v m : ℝ}

theorem Pair.convex (h : Pair W A B l r u v) (c : Check W) :
        ConvexOn ℝ (Icc l r) (fun x => risk (A.merge B).predict x - risk A.predict x) := by
    have p := (h.first.merge h.last).bounded_predict
    have q := h.first.bounded_predict
    refine convex_slope (fun x => (risk_deriv p x).sub (risk_deriv q x))
        (fun x => (velocity_deriv p x).sub (velocity_deriv q x)) ?_
    intro x hx
    obtain ⟨t,i,e⟩ := h.root c
    have k : Fits W (A.mass/B.mass) (l-x) (r-x) (u-x) (v-x) :=
        ⟨h.box.ratio,by simpa using h.box.left,by simpa using h.box.right,
            by simpa using h.box.dist,by simpa using h.box.span⟩
    have y := c.test _ _ _ _ _ _ _ (div_pos A.mass_pos B.mass_pos)
        (sub_le_sub_right h.first.lt x) (sub_le_sub_right h.last.lt x) k (h.pivot hx i e)
    have a := (p.err x).psi.integrable 0 1
    have b := (q.err x).psi.integrable 0 1
    have j := y.sound (a.sub' b) (fun z => h.score_at x z e)
    rw [integral_sub a b] at j
    linarith only [j,curvature_psi p x,curvature_psi q x]

def point (h : 0 < m) (x : ℝ) : Cloud where
    μ := ENNReal.ofReal m • Measure.dirac x
    finite := ⟨by simp [ENNReal.ofReal_lt_top]⟩
    live := by simp [measureReal_def,ENNReal.toReal_ofReal h.le,h]

theorem point_mass (h : 0 < m) (x : ℝ) : (point h x).mass = m := by
    simp [Cloud.mass,point,measureReal_def,ENNReal.toReal_ofReal h.le]

theorem point_eval (h : 0 < m) (x : ℝ) (f : ℝ → ℝ) :
        (∫ y, f y ∂(point h x).μ) = m*f x := by
    rw [point]
    simp [integral_smul_measure,smul_eq_mul,ENNReal.toReal_ofReal h.le]

theorem point_den (h : 0 < m) (x y : ℝ) : (point h x).den y = m * phi (y-x) :=
    point_eval h x _

theorem point_in (h : 0 < m) {x : ℝ} (d : x ∈ Icc l r) :
        (point h x).Within l r := by
    refine ⟨d.1.trans d.2,?_⟩
    rw [ae_iff]
    simp [point,Measure.smul_apply,Measure.dirac_apply,d.1,d.2]

theorem point_predict (h : 0 < m) (x y : ℝ) : (point h x).predict y = x := by
    have v := (point_in h (show x ∈ Icc x x from ⟨le_rfl,le_rfl⟩)).predict y
    exact le_antisymm v.2 v.1

theorem point_D (h : 0 < m) (x : ℝ) : (point h x).D = 0 := by
    rw [D,area,point_eval]
    simp [risk,point_predict]

theorem compress (h : A.Within l r) :
        A.Compression (point A.mass_pos A.center) l r := by
    refine ⟨h,point_in _ h.center,point_mass _ _,?_⟩
    intro f hf k
    haveI : NeZero A.μ := ⟨by
        intro d
        have q := A.live
        simp [d] at q⟩
    have a := k.map_average_le hf.continuousOn isClosed_Icc (f := id)
        h.bound (h.integrable continuous_id) (h.integrable hf)
    rw [average_eq,average_eq,smul_eq_mul,smul_eq_mul,← div_eq_inv_mul,← div_eq_inv_mul,
        le_div_iff₀ A.live,mul_comm] at a
    rw [point_eval]
    exact a

theorem Pair.shrink (h : Pair W A B l r u v) (c : Check W) :
        ((point A.mass_pos A.center).merge B).D ≤ (A.merge B).D - A.D := by
    have z := (compress h.first).swap h.last (fun Q i e =>
        Pair.convex (W := W) ⟨i,h.last,by rw [e]; exact h.box⟩ c)
    rwa [point_D,sub_zero] at z

end Binary

end

end Witsenhausen.Anchor
