import AnchorCenters

/-! An oriented optimizer and a decomposition valid on any input set. In
particular the receiver for a replacement acts on the whole observation
law, including the retained signals. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {p : Policy} {S : Set ℝ}

structure Facing (s g : ℝ → ℝ) : Prop where
    response : Response s g
    moderate : Moderate g
    bayes : g = posterior s
    minimum : ∀ q : Policy, gaussianCost s g ≤ cost q

theorem Regular.facing (h : Regular p) (l : Bool) : Facing (enc p l) (dec p l) := by
    cases l
    · exact ⟨h.response,h.moderate,h.bayes,h.minimum⟩
    · exact ⟨h.response.reflected h.moderate,h.moderate.reflect,
          (congrArg reflect h.bayes).trans (reflect_posterior p.measurable_signal).symm,
          h.minimum.mirror⟩

theorem Facing.measurable (f : Facing s g) : Measurable s := f.response.monotone.measurable

theorem Facing.finite (f : Facing s g) : gaussianCost s g ≠ ⊤ := by
    change cost ⟨s,g,f.measurable,f.moderate.measurable⟩ ≠ ⊤
    rw [(show Minimizes ⟨s,g,f.measurable,f.moderate.measurable⟩ from f.minimum).eq_value]
    exact value_finite

theorem Facing.square (f : Facing s g) : Integrable (fun x => s x ^ 2) source :=
    signal_sq (p := ⟨s,g,f.measurable,f.moderate.measurable⟩) f.finite

def travel (S : Set ℝ) (s : ℝ → ℝ) :=
    ∫⁻ x in S, ENNReal.ofReal ((s x - x)^2 / 25) ∂source

def portion (S : Set ℝ) (s g : ℝ → ℝ) (y : ℝ) :=
    ∫⁻ x in S, ENNReal.ofReal (likelihoodLoss s y (g y) x) ∂source

theorem measurable_portion (hs : Measurable s) (hg : Measurable g) (S : Set ℝ) :
        Measurable (portion S s g) :=
    (measurable_observation hs hg).lintegral_prod_left'

theorem portion_eq (hs : Measurable s) (sq : Integrable (fun x => s x^2) source)
        (S : Set ℝ) (g : ℝ → ℝ) (y : ℝ) :
        portion S s g y = ENNReal.ofReal (∫ x in S, likelihoodLoss s y (g y) x ∂source) :=
    (ofReal_integral_eq_lintegral_ofReal (likelihoodLoss_integrable hs sq y (g y)).restrict
        (.of_forall (likelihoodLoss_nonneg _ _ _))).symm

theorem expense (hs : Measurable s) (hg : Measurable g) (S : Set ℝ) :
        (∫⁻ x in S, lossAt s g x ∂source) = travel S s + ∫⁻ y, portion S s g y := by
    have e (x : ℝ) : lossAt s g x =
            ENNReal.ofReal ((s x - x)^2 / 25) +
            ∫⁻ y, ENNReal.ofReal (likelihoodLoss s y (g y) x) := by
        rw [lossAt]
        simp_rw [ENNReal.ofReal_add (by positivity : 0 ≤ (s x-x)^2/25) (sq_nonneg _)]
        rw [lintegral_add_left measurable_const,noise_shift hg]
        simp [likelihoodLoss]
    simp_rw [e]
    rw [lintegral_add_left (by fun_prop)]
    exact congrArg (_ + ·) (lintegral_lintegral_swap (measurable_observation hs hg).aemeasurable)

theorem expense_split (hs : Measurable s) (hg : Measurable g) (b : ℝ) :
        gaussianCost s g = travel (Iio b) s + (∫⁻ y, portion (Iio b) s g y) +
            ∫⁻ x in Ioi b, lossAt s g x ∂source := by
    rw [← expense hs hg, ← lintegral_add_measure, source_split]
    rfl

theorem expense_all (hs : Measurable s) (hg : Measurable g) (b : ℝ) :
        gaussianCost s g = travel (Iio b) s + travel (Ioi b) s +
            ∫⁻ y, portion univ s g y := by
    have e := expense hs hg univ
    rw [Measure.restrict_univ] at e
    rw [show travel univ s = travel (Iio b) s + travel (Ioi b) s by
        unfold travel
        rw [← lintegral_add_measure,source_split,Measure.restrict_univ]] at e
    exact e

def testCharge (g : ℝ → ℝ) (u β y : ℝ) :=
    ENNReal.ofReal β * ENNReal.ofReal (phi (y-u) * (g y-u)^2)

theorem test_total (h : Moderate g) (u β : ℝ) :
        (∫⁻ y, testCharge g u β y) = ENNReal.ofReal β * ENNReal.ofReal (risk g u) := by
    have := h.measurable
    rw [risk,ofReal_integral_eq_lintegral_ofReal (risk_integrable h u)
        (.of_forall fun _ => sq_nonneg _),noise_shift h.measurable]
    exact lintegral_const_mul _ (by fun_prop)

theorem Facing.test (f : Facing s g) {t j : ℝ → ℝ} {L U : ℝ → ℝ≥0∞} {b u β : ℝ}
        (ht : Measurable t) (hj : Measurable j) (e : ∀ x < b, t x = s x)
        (check : ∀ y, portion univ t j y + L y ≤
            portion (Iio b) s g y + testCharge g u β y + U y) :
        (∫⁻ x in Ioi b, lossAt s g x ∂source) + (∫⁻ y, L y) ≤
            travel (Ioi b) t + ENNReal.ofReal β * ENNReal.ofReal (risk g u) +
                ∫⁻ y, U y := by
    have m := f.moderate.measurable
    have meas : Measurable (testCharge g u β) := by unfold testCharge; fun_prop
    have c := lintegral_mono (μ := volume) check
    rw [lintegral_add_left (measurable_portion ht hj _),
        lintegral_add_left ((measurable_portion f.measurable m _).add meas),
        lintegral_add_left (measurable_portion f.measurable m _),test_total f.moderate] at c
    have tail : travel (Iio b) t = travel (Iio b) s := by
        apply lintegral_congr_ae
        filter_upwards [ae_restrict_mem measurableSet_Iio] with x hx
        rw [e x hx]
    have min : gaussianCost s g ≤ gaussianCost t j := f.minimum ⟨_,_,ht,hj⟩
    have fin := f.finite
    rw [expense_split f.measurable m b] at fin min
    rw [expense_all ht hj b, tail] at min
    apply (ENNReal.add_le_add_iff_left (ne_top_of_le_ne_top fin (le_add_right le_rfl))).mp
    rw [← add_assoc]
    apply (add_le_add_right min _).trans
    rw [add_assoc]
    apply (add_le_add_left c _).trans
    exact le_of_eq (by simp only [add_assoc]; rw [add_left_comm (travel (Ioi b) t)])

end

end Witsenhausen.Anchor
