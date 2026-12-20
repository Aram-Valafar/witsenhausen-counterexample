import AnchorFirstCell

/-! The revealed-population estimate on the first exterior. Stein's
identity trades the linear coefficient for the third central moment. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A : Cloud} {l r v M D : ℝ}

theorem Within.improved (w : Within A l r) (m : |A.predict v-v| ≤ D)
        (u : ∀ᵐ t ∂A.μ, (v-A.center)*(t-A.center) ≤ M) :
        -((2+D*(r-l))*A.variance*Real.exp (A.variance/2+M)) ≤ A.loss v := by
    let x := A.predict v-v
    let V (z : ℝ) := A.spread (v+z)
    let K (z : ℝ) := A.skew (v+z)
    have d := (abs_nonneg _).trans m
    have p := sub_nonneg.mpr w.lt
    have hv : Moderate V := w.bounded_spread.translate v
    have hk : Moderate K := w.bounded_skew.translate v
    have a := stein hv hk (fun z => (A.spread_deriv (v+z)).comp_const_add v z)
    have h := w.weighted_spread u (moderate_const 1) (fun _ => zero_le_one)
        (B := 1) zero_le_one (.of_forall fun t => by
            rw [smooth_eq measurable_const]
            simp)
    simp only [one_mul] at h
    have b : (∫ z, x*K z ∂noise) ≥ ∫ z, -(D*(r-l))*V z ∂noise := by
        apply integral_mono ((hv.integrable 0 1).const_mul _) ((hk.integrable 0 1).const_mul _)
        intro z
        have j := mul_le_mul m (w.skew_bound (v+z)) (abs_nonneg _) d
        rw [← abs_mul, ← mul_assoc,abs_le] at j
        exact (neg_mul _ _).le.trans j.1
    have i := (moderate_id.mul hv).integrable 0 1
    have j := hv.integrable 0 1
    have y : (∫ z, x*(z*V z) - 2*V z ∂noise) ≤ A.loss v := by
        rw [w.loss_eq]
        apply integral_mono ((i.const_mul x).sub (j.const_mul 2)) (w.loss_int v)
        intro z
        have t : 0 ≤ z*(err A.predict v z - x) := by
            unfold err x
            rcases le_total 0 z with hz|hz
            · exact mul_nonneg hz (by linarith [A.predict_mono (show v ≤ v+z by linarith)])
            · exact mul_nonneg_of_nonpos_of_nonpos hz
                  (by linarith [A.predict_mono (show v+z ≤ v by linarith)])
        change x*(z*V z)-2*V z ≤ (z*err A.predict v z-2)*V z
        linarith only [mul_nonneg t (show 0 ≤ V z from A.spread_nn _)]
    rw [integral_sub (i.const_mul _) (j.const_mul _),integral_const_mul,integral_const_mul,a] at y
    rw [integral_const_mul,integral_const_mul] at b
    change (∫ z, V z ∂noise) ≤ _ at h
    linarith only [y,b,mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ 2+D*(r-l))]

end Cloud

def firstReveal (m v : ℝ) :=
    1 - (2+0.9625*1.0625)*v*Real.exp (v/2+(0.4+|m|)*max (0.5625-m) (0.5+m))

def FirstRevealCheck :=
    ∀ m v : ℝ, m ∈ Icc (-0.27:ℝ) 0.17 → 0 ≤ v → v+m^2 ≤ 0.105 →
        0.565 < firstReveal m v

open Cloud

theorem revealed_first (z : FirstRevealCheck) {A : Cloud} {c v : ℝ}
        (w : Within A (c-0.5) (c+0.5625)) (p : |v-c| ≤ 0.4)
        (m : A.center-c ∈ Icc (-0.27:ℝ) 0.17) (q : A.variance+(A.center-c)^2 ≤ 0.105) :
        0.565 < 1 + A.loss v := by
    have j : |A.predict v-v| ≤ 0.9625 := by
        obtain ⟨a,b⟩ := w.predict v
        exact abs_le.mpr ⟨by linarith [(abs_le.mp p).2], by linarith [(abs_le.mp p).1]⟩
    have u : ∀ᵐ t ∂A.μ, (v-A.center)*(t-A.center) ≤
            (0.4+|A.center-c|)*max (0.5625-(A.center-c)) (0.5+(A.center-c)) := by
        filter_upwards [w.bound] with t ht
        obtain ⟨l,r⟩ := ht
        apply (le_abs_self _).trans
        rw [abs_mul]
        have b := abs_sub_le v c A.center
        rw [abs_sub_comm c] at b
        apply mul_le_mul (b.trans (add_le_add_right p _)) _ (abs_nonneg _) (by positivity)
        exact abs_le.mpr ⟨by linarith [le_max_right (0.5625-(A.center-c)) (0.5+(A.center-c))],
            by linarith [le_max_left (0.5625-(A.center-c)) (0.5+(A.center-c))]⟩
    have h := w.improved j u
    rw [show c+0.5625-(c-0.5) = 1.0625 by ring] at h
    apply (z _ _ m A.variance_nn q).trans_le
    unfold firstReveal
    linarith

end

end Witsenhausen.Anchor
