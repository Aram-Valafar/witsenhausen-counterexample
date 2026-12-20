import AnchorRamp

/-! Translate an outward band to its slot in signed source order. The
endpoint bonus is paid by the corresponding true exterior integral. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

structure Run (p : Policy) (g : Pass) (k : Layer) (l e : Bool) (a b : ℝ) : Prop where
    domain : Domain g k e a b
    ramp : ∃ d, Ramp (enc p l) a b d ∧ d*(b-a) ≤ 0.362
    entry : before p l b - a ≤ 4.984375
    exit : b - after p l a ≤ if e then 9.984375 else 4.984375
    tail : e = true → ¬(extended g = true ∧ b = 31.5) →
        0.36672788 ≤ envelope (enc p l) (dec p l) b

variable {p : Policy} {g : Pass} {k : Layer} {a b c : ℝ} {l e : Bool}

theorem earlier_nn (p : Policy) (a : ℝ) : 0 ≤ earlierCost p a :=
    integral_nonneg (envelope_nn _ _)

theorem later_nn (p : Policy) (a : ℝ) : 0 ≤ laterCost p a :=
    integral_nonneg (envelope_nn _ _)

theorem cone_paid (r : Regular p) (h : 0.36672788 ≤ envelope p.signal p.receiver a)
        (T : Set ℝ) :
        (∫ x in T, cone a 0.36672788 x ∂source) ≤
            ∫ x in T, envelope p.signal p.receiver x ∂source := by
    have u (x : ℝ) : cone a 0.36672788 x ≤ envelope p.signal p.receiver x :=
        cone_lower (h.trans (r.response a (p.signal x))) x
    have i := (cost_real p.measurable_signal r.moderate r.finite_cost).1
    have j : Integrable (cone a 0.36672788) source := by
        refine i.mono' (by unfold cone; fun_prop) (.of_forall fun x => ?_)
        rw [Real.norm_eq_abs,abs_of_nonneg (by unfold cone; positivity)]
        exact u x
    exact integral_mono j.restrict i.restrict u

theorem envelope_neg (p : Policy) (x : ℝ) :
        envelope (enc p true) (dec p true) x = envelope p.signal p.receiver (-x) := by
    change conditional (reflect p.receiver) x (-p.signal (-x)) = _
    simp only [conditional,risk_reflect p.measurable_receiver,neg_neg,envelope]
    ring

theorem right_trace (r : Regular p) (x : ℝ) :
        after p true x = -leftLim p.signal (-x) := by
    simpa only [neg_neg] using reflected_right r.response r.moderate (-x)

theorem left_trace (r : Regular p) (x : ℝ) :
        before p true x = -rightLim p.signal (-x) := by
    simpa only [neg_neg] using reflected_left r.response r.moderate (-x)

theorem Run.positive (w : Run p g k false e a b) (r : Regular p) (q : GaussianCells) :
        Slot p g ⟨k,false,e⟩ a b := by
    obtain ⟨d,u,v⟩ := w.ramp
    have i : Piece p.signal a b := u.piece q v
    refine ⟨i,w.domain,⟨r.ordered.rightLim_le_leftLim i.order,i.width,w.entry,w.exit⟩,?_,?_⟩
    · exact earlier_nn p a
    unfold rightBonus
    split
    · next h => exact cone_paid r (w.tail h.1 h.2) _
    exact later_nn p b

theorem Run.negative (w : Run p g k true e a b) (r : Regular p) (q : GaussianCells) :
        Slot p g ⟨k,true,e⟩ (-b) (-a) := by
    obtain ⟨d,u,v⟩ := w.ramp
    have j : Ramp p.signal (-b) (-a) d := by
        have z : reflect (enc p true) = p.signal := by ext; simp [reflect,enc,turn]
        exact z ▸ u.mirror
    have i := j.piece q (by rwa [neg_sub_neg])
    refine ⟨i,?_,⟨r.ordered.rightLim_le_leftLim j.order,i.width,?_,?_⟩,?_,?_⟩
    · simpa [Tag.admits] using w.domain
    · have t := w.exit
      rw [right_trace r] at t
      change leftLim p.signal (-a) - -b ≤ if e then 9.984375 else 4.984375
      linarith only [t]
    · have t := w.entry
      rw [left_trace r] at t
      change -a - rightLim p.signal (-b) ≤ 4.984375
      linarith only [t]
    · unfold leftBonus
      split
      · next h =>
            have d := w.tail h.1 (fun f => h.2 ⟨f.1,by rw [f.2]⟩)
            rw [envelope_neg] at d
            exact cone_paid r d _
      exact earlier_nn p (-b)
    exact later_nn p (-a)

theorem mass_flip (a b : ℝ) : mass (-b) (-a) = mass a b := by
    let f := (Ioo a b).indicator (1 : ℝ → ℝ)
    have t : (fun x => f (-x)) = (Ioo (-b) (-a)).indicator (1 : ℝ → ℝ) := by
        ext x
        have q : -x ∈ Ioo a b ↔ x ∈ Ioo (-b) (-a) :=
            ⟨fun h => ⟨by linarith [h.2],by linarith [h.1]⟩,
            fun h => ⟨by linarith [h.2],by linarith [h.1]⟩⟩
        simp only [f,indicator,q,Pi.one_apply]
    have k := symmetric_integral (show Measurable f from measurable_one.indicator measurableSet_Ioo)
        25
    rw [t,integral_indicator_one measurableSet_Ioo] at k
    unfold f at k
    rw [integral_indicator_one measurableSet_Ioo] at k
    exact k

theorem matched.flip (h : matched (enc p true) a b c) (r : Regular p) :
        matched p.signal (-c) (-b) (-a) := by
    obtain ⟨d,k⟩ := h
    change d.Fits _ _ (after p true b-before p true b) at k
    rw [right_trace r,left_trace r,neg_sub_neg] at k
    refine ⟨d,?_⟩
    rw [mass_flip,mass_flip]
    exact k.reverse

end Shape

end

end Witsenhausen.Anchor
