import AnchorCalTotal

/-! Both continuations in outward coordinates. The left open ray
and its terminal population are reflected together. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {p : Policy} {s g : ℝ → ℝ} {a b l r : ℝ} {A : Cloud}

def rayCost (s g : ℝ → ℝ) (b : ℝ) := ∫ x in Ioi b, Anchor.envelope s g x ∂source

def fringe (s g : ℝ → ℝ) (b : ℝ) (A : Cloud) := A.high g + rayCost s g b

theorem neg_source (S : Set ℝ) :
        source.restrict S = (source.restrict ((-·) ⁻¹' S)).map (-·) := by
    have k := measurableEmbedding_neg.restrict_map source S
    have t : source.map (-·) = source := by rw [source,gaussianReal_map_neg,neg_zero]
    rw [t] at k
    exact k

theorem neg_pop (m : Measurable s) (h : a < b) :
        (middlePop m h).mirror = middlePop (measurable_reflect m) (neg_lt_neg h) := by
    apply Cloud.ext_measure
    change ((source.restrict (Ioo a b)).map s).map (-·) =
        (source.restrict (Ioo (-b) (-a))).map (reflect s)
    have u : ((-·) : ℝ → ℝ) ⁻¹' Ioo (-b) (-a) = Ioo a b := by
        ext x
        simp only [mem_preimage,mem_Ioo,neg_lt_neg_iff,and_comm]
    rw [neg_source (Ioo (-b) (-a)),u,Measure.map_map measurable_neg m,
        Measure.map_map (measurable_reflect m) measurable_neg]
    simp [Function.comp_def,reflect]

theorem neg_ray (m : Regular p) (a : ℝ) :
        Shape.earlierCost p a = rayCost (enc p true) (dec p true) (-a) := by
    have u : ((-·) : ℝ → ℝ) ⁻¹' Ioi (-a) = Iio a := by
        ext x
        simp
    have h : Measurable (Anchor.envelope (enc p true) (dec p true)) := by
        have t : Measurable (enc p true) := measurable_reflect p.measurable_signal
        have f := (risk_differentiable (m.facing true).moderate).continuous.measurable
        unfold Anchor.envelope conditional
        fun_prop
    rw [rayCost,neg_source (Ioi (-a)),u,integral_map measurable_neg.aemeasurable
        h.aestronglyMeasurable]
    simp only [Shape.earlierCost,Shape.envelope_neg,neg_neg]

theorem neg_high (h : A.Within l r) (m : Moderate g) :
        A.mirror.high (reflect g) = A.low g := by
    rw [(h.mirror.high_eq m.reflect).2,(h.low_eq m).2]
    have f := A.mirror.den_continuous.measurable
    have d := A.mirror.predict_continuous.measurable
    have e := m.reflect.measurable
    have j : Measurable (fun y =>
            A.mirror.weight y * (max (reflect g y - A.mirror.predict y) 0)^2) :=
        by unfold Cloud.weight; fun_prop
    rw [← symmetric_integral j]
    simp only [Cloud.weight,Cloud.predict_mirror,Cloud.den_mirror,reflect,neg_neg,phi_even,
        neg_sub_neg]

namespace Board

variable {k : ℕ} {T : Board (k+1)} {E : ℝ}

theorem rays (h : T.Geometry p.signal) (m : Regular p) (u : T.Plan E) :
        h.ordered + (∑ j, h.award j) +
            fringe (enc p true) (dec p true) (-(T.tile 0).c) ((h.pop 0).mirror) +
            fringe (enc p false) (dec p false) (T.tile (Fin.last (k+1))).e
                (h.pop (Fin.last (k+1))) ≤ (cost p).toReal := by
    have x := total h m u
    rw [neg_ray m,← neg_high (h.within 0) m.moderate] at x
    exact x

end Board
end Cal

end

end Witsenhausen.Anchor
