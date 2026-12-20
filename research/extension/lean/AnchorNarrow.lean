import AnchorWindow

/-! Inverting the stationary score through the central part of the tail.
A quadratic majorant implements the exceptional-set Cauchy estimate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T a b ξ x y u v : ℝ}

theorem inverse_compare (m : Moderate g) (p : Best g x u) (q : Best g y v) (h : u ≤ v)
        (c : ∀ z ∈ Icc u v, 0.48 ≤ curvature g z / 2) :
        v-u ≤ (y-x)/13 := by
    have d := inverse_deriv m
    have l : ∀ z ∈ interior (Icc u v), 13 ≤ deriv (inverseInput g) z := by
        intro z hz
        rw [(d z).deriv]
        linarith only [c z (interior_subset hz)]
    have k := (convex_Icc u v).mul_sub_le_image_sub_of_le_deriv
        (continuous_iff_continuousAt.mpr (fun z => (d z).continuousAt)).continuousOn
        (fun z _ => (d z).differentiableAt.differentiableWithinAt)
        l _ (left_mem_Icc.mpr h) _ (right_mem_Icc.mpr h) h
    rw [p.inverse m,q.inverse m] at k
    linarith only [k]

theorem _root_.Witsenhausen.Anchor.Edge.best (j : Edge s g T a b) : Best g T b := by
    rw [j.right]
    exact j.facing.response.right j.facing.moderate T

namespace Concentrated

variable (j : Concentrated s g T a b ξ)
include j

theorem near (c : WindowCells) (p : Best g x u) (l : b ≤ u) (q : u ≤ center s T+1) :
        u-b ≤ (x-T)/13 :=
    inverse_compare j.facing.moderate j.toEdge.best p l fun _ h =>
        le_trans (by norm_num : (0.48:ℝ) ≤ 0.483) (j.convex c h.1 (h.2.trans q)).le

theorem mean_gap (c : WindowCells) : center s T-b < 0.055 := by
    have i : Accounts (law T) (fun x => s x-b) (center s T-b) := by
        have l := (signal_lp j.facing T).integrable (by norm_num)
        refine ⟨l.sub (integrable_const _),?_⟩
        rw [integral_sub l (integrable_const _),Moments.constant]
        rfl
    have m : Accounts (law T) (fun x => x-T) (mean T-T) :=
        ⟨moderate _ (by fun_prop),average T⟩
    have H := i.compare ((m.scale (1/13)).add
        (quadratic_total j.facing T 0 0 (1/16) 4.375)) (by
            filter_upwards [above T] with x hx
            unfold quadratic bad
            by_cases h : center s T+1 ≤ s x
            · rw [indicator_of_mem (mem_Ici.mpr (show 1 ≤ s x-center s T by linarith))]
              linarith only [hx,j.shortfall,sq_nonneg (s x-center s T-8)]
            · rw [indicator_of_notMem (show s x-center s T ∉ Ici 1 from
                  mt mem_Ici.mp (by linarith))]
              linarith only [j.near c (j.facing.response _) (j.next hx) (not_le.mp h).le,
                  sq_nonneg (s x-center s T)])
    have p : probability s T < 0.0007 := j.rare
    have q : stdev s T^2 < 0.203^2 := by nlinarith only [j.sigma,stdev_nn s T]
    linarith only [H,p,q,(moment_cap j.start).1]

theorem short (c : WindowCells) : ξ-b < 0.228 := by
    linarith only [j.mean_gap c,(abs_lt.mp j.offset).1]

theorem shift (c : WindowCells) : 2.922 < b-T := by
    linarith only [j.short c,j.scalar]

theorem entry (c : WindowCells) (k : Past.AtomCells) :
        risk g b < 0.1*(b-T)+0.04 := by
    have p := j.contact.domain
    have w := j.pointwise j.toEdge.best
    have d := j.ready.decrease k p
    have l := j.contact.right
    unfold Past.marginal at l
    unfold Current.regret Past.objective at w
    have o : j.past.A b + j.past.R g b = j.past.C g + risk g b := j.facing.identity T b
    have v := (delta_le j.facing j.start).trans
        (mul_le_mul_of_nonneg_left j.sigma.le (by norm_num))
    have r : (ξ-mean T)^2 - (b-mean T)^2 ≤ 0.228*(2*(b-T)+0.228) := by
        have a := j.short c
        have e := mean_ge T
        have h := j.shift c
        linarith only [mul_le_mul a.le (show ξ+b-2*mean T ≤ 2*(b-T)+0.228 by linarith)
            (by linarith [(moment_cap j.start).1]) (by norm_num)]
    have H := mul_le_mul (moment_cap j.start).1 (j.mean_gap c).le
        (sub_nonneg.mpr (center_ge j.toEdge)) (by norm_num)
    change j.past.A ξ < -j.past.A₁ ξ at d
    change 0 ≤ 0.08*(ξ-mean T)+j.past.A₁ ξ at l
    linarith only [d,l,w,o,v,r,H,j.past.C_nn g,j.short c,mean_ge T,j.shift c]

end Concentrated
end Excess

end

end Witsenhausen.Anchor
