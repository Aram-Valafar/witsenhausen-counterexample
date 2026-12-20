import AnchorSpread

/-! Lower bounds for half the second derivative with the population revealed.
The width estimate applies before any continuity of the signal has been shown. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A : Cloud} {l r v M W : ℝ}

def loss (A : Cloud) (v : ℝ) := ∫ z, psi z (err A.predict v z) ∂noise

theorem Within.loss_eq (w : Within A l r) (v : ℝ) :
        A.loss v = ∫ z, (z*err A.predict v z-2)*A.spread (v+z) ∂noise :=
    revealed_identity (w.bounded_predict.err v) (w.bounded_spread.translate v)
        (fun z => ((A.predict_deriv (v+z)).comp_const_add v z).sub_const v)

theorem Within.loss_int (w : Within A l r) (v : ℝ) :
        Integrable (fun z => (z*err A.predict v z-2)*A.spread (v+z)) noise :=
    (((moderate_id.mul (w.bounded_predict.err v)).sub (moderate_const _)).mul
        (w.bounded_spread.translate v)).integrable 0 1

theorem Within.abs_err (w : Within A l r) (u : v ∈ Icc l r) (z : ℝ) :
        |err A.predict v z| ≤ r-l := by
    obtain ⟨a,b⟩ := w.predict (v+z)
    unfold err
    exact abs_le.mpr ⟨by linarith [u.2],by linarith [u.1]⟩

theorem Within.abs_displacement (w : Within A l r) :
        ∀ᵐ t ∂A.μ, |t-A.center| ≤ r-l := by
    obtain ⟨a,b⟩ := w.center
    filter_upwards [w.bound] with t ht
    exact abs_le.mpr ⟨by linarith [ht.1],by linarith [ht.2]⟩

theorem Within.loss_width (w : Within A l r) (u : v ∈ Icc l r)
        (h : (∫ z, |z| ∂noise) ≤ 0.8) :
        -((2+0.8*(r-l))*(r-l)^2/4) ≤ A.loss v := by
    let d := -( (r-l)^2/4 )
    have j := (moderate_id.abs.integrable 0 1).const_mul (r-l)
    have i : Integrable (fun z => 2 + (r-l)*|z|) noise := (integrable_const _).add j
    have p := sub_nonneg.mpr w.lt
    have k (z : ℝ) : d*(2+(r-l)*|z|) ≤ (z*err A.predict v z-2)*A.spread (v+z) := by
        have o := mul_le_mul_of_nonneg_right (w.spread (v+z))
            (show 0 ≤ 2+(r-l)*|z| by positivity)
        have b : -(r-l)*|z| ≤ z*err A.predict v z := by
            have c := neg_le_abs (z*err A.predict v z)
            rw [abs_mul] at c
            linarith [mul_le_mul_of_nonneg_left (w.abs_err u z) (abs_nonneg z)]
        unfold d
        linarith [mul_le_mul_of_nonneg_right b (A.spread_nn (v+z))]
    rw [w.loss_eq]
    apply le_trans _ (integral_mono (i.const_mul d) (w.loss_int v) k)
    rw [integral_const_mul,integral_add (integrable_const _) j,integral_const_mul,
        integral_const,measureReal_univ_eq_one,one_smul]
    unfold d
    linarith [mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h p) (sq_nonneg (r-l))]

theorem Within.loss_variance (w : Within A l r) (u : v ∈ Icc l r) :
        -(A.variance*Real.exp (A.variance/2+(r-l)^2)*
          (2+(r-l)*Real.sqrt (1+(r-l)^2))) ≤ A.loss v := by
    have p := sub_nonneg.mpr w.lt
    let f (z : ℝ) := 2+(r-l)*|z|
    have hf : Moderate f :=
        (moderate_const _).add ((moderate_const _).mul moderate_id.abs)
    have offset : ∀ᵐ t ∂A.μ, (v-A.center)*(t-A.center) ≤ (r-l)^2 := by
        have x : |v-A.center| ≤ r-l :=
            abs_le.mpr ⟨by linarith [u.1,w.center.2],by linarith [u.2,w.center.1]⟩
        filter_upwards [w.abs_displacement] with t ht
        apply (le_abs_self _).trans
        rw [abs_mul,pow_two]
        exact mul_le_mul x ht (abs_nonneg _) p
    have b : ∀ᵐ t ∂A.μ, smooth f (t-A.center) ≤ 2+(r-l)*Real.sqrt (1+(r-l)^2) := by
        filter_upwards [w.abs_displacement] with t ht
        have y := pow_le_pow_left₀ (abs_nonneg _) ht 2
        rw [sq_abs] at y
        have k := (shifted_abs (t-A.center)).trans
            (Real.sqrt_le_sqrt (add_le_add_left y 1))
        rw [smooth_eq moderate_id.abs.measurable] at k
        rw [smooth_eq hf.measurable]
        unfold f
        rw [integral_add (integrable_const _) ((moderate_id.abs.shift _).const_mul _),
            integral_const_mul,integral_const,measureReal_univ_eq_one,one_smul]
        exact add_le_add_left (mul_le_mul_of_nonneg_left k p) 2
    have ub := w.weighted_spread offset hf (by intro z; unfold f; positivity)
        (B := 2+(r-l)*Real.sqrt (1+(r-l)^2)) (by positivity) b
    have i := (hf.mul (w.bounded_spread.translate v)).integrable 0 1
    have e := integral_mono (w.loss_int v).neg i (fun z => by
        simp only [Pi.neg_apply]
        have k := neg_le_abs (z*err A.predict v z)
        rw [abs_mul] at k
        have c : f z ≥ -(z*err A.predict v z-2) := by
            unfold f
            linarith [mul_le_mul_of_nonneg_left (w.abs_err u z) (abs_nonneg z)]
        exact (show f z * A.spread (v+z) ≥ -((z*err A.predict v z-2)*A.spread (v+z))
            from by rw [← neg_mul]; exact mul_le_mul_of_nonneg_right c (A.spread_nn _)))
    simp only [Pi.neg_apply] at e
    rw [integral_neg,← w.loss_eq] at e
    linarith

end Cloud

end

end Witsenhausen.Anchor
