import AnchorStripVariance

/-! Integration of the two centered squares on an open strip. The
linear term recovers exactly the movement between the conditional means. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cloud Cal Shape

variable {s g : ℝ → ℝ} {H : ℝ} {A : Cloud} {l r : ℝ}

abbrev portion (H : ℝ) := source.restrict (Ioo H (H+5.2))

theorem amount (m : Measurable s) (H : ℝ) :
        (strip m H).mass = Shape.mass H (H+5.2) := population_mass m _

theorem average (w : Facing s g) (H : ℝ) :
        Accounts (portion H) (fun x => s x-x)
            ((strip w.measurable H).mass*((strip w.measurable H).center-mean H)) := by
    have i : Integrable s (portion H) :=
        (pop_support w.response.monotone (ordered H)).int.comp_measurable w.measurable
    have k : Integrable (fun x => x) (portion H) := (moderate_id.integrable 0 25).restrict
    refine ⟨i.sub k,?_⟩
    rw [integral_sub i k,amount,strip,center_eq,mean,meanOn,meanOn,mul_sub,
        mul_div_cancel₀ _ (show 0 < Shape.mass H (H+5.2) from source_Ioo (ordered H)).ne',
        mul_div_cancel₀ _ (show 0 < Shape.mass H (H+5.2) from source_Ioo (ordered H)).ne']
    rfl

theorem centered_source (H : ℝ) :
        Accounts (portion H) (fun x => (x-mean H)^2)
            (Shape.mass H (H+5.2)*variance H) := by
    refine ⟨((moderate_id.sub (moderate_const _)).sq.integrable 0 25).restrict,?_⟩
    exact (mul_div_cancel₀ _ (source_Ioo (ordered H)).ne').symm

theorem centered_signal (w : Facing s g) (H : ℝ) :
        let B := strip w.measurable H
        Accounts (portion H) (fun x => (s x-B.center)^2) (B.mass*B.variance) := by
    intro B
    have k := pop_support w.response.monotone (ordered H)
    have i := k.integrable (f := fun x => (x-B.center)^2) (by fun_prop)
    refine ⟨i.comp_measurable w.measurable,?_⟩
    rw [mass_mul_variance]
    exact (population_integral w.measurable (source_Ioo (ordered H))
        (f := fun x => (x-B.center)^2) (by fun_prop)).symm

theorem risk_strip (w : Facing s g) (H : ℝ) :
        Accounts (portion H) (fun x => risk g (s x)) ((strip w.measurable H).area g) :=
    ⟨((pop_support w.response.monotone (ordered H)).area_int w.moderate).comp_measurable
        w.measurable, (population_integral w.measurable (source_Ioo (ordered H))
        (risk_differentiable w.moderate).continuous.measurable).symm⟩

theorem movement (w : Facing s g) {η ρ : ℝ}
        (t : ∀ x u : ℝ, ρ*x^2 ≤ (u-x)^2/25+η*u^2) (H : ℝ) :
        let B := strip w.measurable H
        B.mass*((B.center-mean H)^2/25 + ρ*variance H) + B.area g ≤
            rayCost s g H + η*(B.mass*B.variance) := by
    intro B
    let c := B.center-mean H
    have j : Accounts (portion H) (fun _ => -c^2/25) (B.mass*(-c^2/25)) :=
        ⟨integrable_const _,by
            rw [portion,setIntegral_const,smul_eq_mul]
            exact congrArg (· * (-c^2/25)) (amount w.measurable H).symm⟩
    have z := (average w H).scale (2*c/25)
    have i := (cost_real w.measurable w.moderate w.finite).1
    have v : Integrable (Anchor.envelope s g) (portion H) := i.restrict
    have h := ((((centered_source H).scale ρ).add z).add j).add (risk_strip w H)
    have a := h.compare ((Accounts.known v).add ((centered_signal w H).scale η))
        (.of_forall fun x => by
            dsimp only [Anchor.envelope,conditional,c,B]
            linarith only [t (x-mean H) (s x-(strip w.measurable H).center)])
    have e : (∫ x, Anchor.envelope s g x ∂portion H) ≤ rayCost s g H := by
        exact setIntegral_mono_set i.restrict (.of_forall (envelope_nn s g))
            (Eventually.of_forall fun _ h => h.1)
    rw [← amount w.measurable] at a
    dsimp only [c,B] at a ⊢
    linarith only [a,e]

theorem combine (w : Facing s g) {η ρ R : ℝ}
        (h : A.Within l r) (o : r ≤ rightLim s H)
        (t : ∀ x u : ℝ, ρ*x^2 ≤ (u-x)^2/25+η*u^2)
        (d : let B := strip w.measurable H
             R + η*B.variance ≤ increment A B (show 0 < survival H from source_Ioi H)) :
        let B := strip w.measurable H
        survival H * (fraction H * ((B.center-mean H)^2/25 + ρ*variance H + R)) ≤
            fringe s g H A := by
    intro B
    have k := pop_support w.response.monotone (ordered H)
    have p : 0 < survival H := source_Ioi H
    have z : B.mass ≤ survival H := by
        rw [show B = _ from rfl,strip_mass]
        exact mul_le_of_le_one_right p.le (fraction_bounds H).2.le
    have b := added h k o w.moderate p z
    have e := mul_le_mul_of_nonneg_left d B.mass_pos.le
    have u := movement w t H
    rw [← mul_assoc,← strip_mass w.measurable,fringe]
    dsimp only [B,strip] at b e u ⊢
    linarith only [b,e,u]

end StripPrice

end

end Witsenhausen.Anchor
