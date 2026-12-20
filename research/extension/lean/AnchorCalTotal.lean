import AnchorTransit

/-! The profiles used by the lower estimate push forward to the
actual populations. Telescoping the open intervals accounts for the
whole Gaussian source, including the costs on both exterior rays. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {p : Policy} {s g : ℝ → ℝ} {a b l r : ℝ}

theorem Interval.Live.eq_pop {I : Interval} (h : I.Live s l r) (m : Measurable s) :
        h.pop = middlePop m h.ordered := by
    apply Cloud.ext_measure
    change ENNReal.ofReal (mass I.c I.e) • uniform.map (I.signal s) =
        (source.restrict (Ioo I.c I.e)).map s
    rw [source_rank h.ordered,Measure.map_smul,Measure.map_map m (Q_cont h.ordered).measurable]
    rfl

namespace Board

variable {n : ℕ} {P : Board n} {L R : Vec (n+1)}

theorem split (h : P.Live p.signal L R) (m : Regular p) (i : Fin (n+1)) :
        insideCost p (P.tile i).c (P.tile i).e =
            P.movement p.signal i + (h.pop i).area p.receiver := by
    let f (x : ℝ) := (p.signal x-x)^2/25
    have t := (h.band i).ordered
    have v := (pop_support m.ordered t).area_int m.moderate
    have j : IntegrableOn (fun x => Anchor.risk p.receiver (p.signal x))
            (Ioo (P.tile i).c (P.tile i).e) source := v.comp_measurable p.measurable_signal
    have k : IntegrableOn f (Ioo (P.tile i).c (P.tile i).e) source := by
        have u := (cost_real p.measurable_signal m.moderate m.finite_cost).1
        simpa only [Anchor.envelope,conditional,add_sub_cancel_right] using (u.restrict.sub' j)
    have q : Measurable f := by
        have := p.measurable_signal
        unfold f
        fun_prop
    change (∫ x in Ioo _ _, f x + Anchor.risk p.receiver (p.signal x) ∂source) = _
    rw [integral_add k j,Live.pop,(h.band i).eq_pop p.measurable_signal,Cloud.area,
        population_integral _ _ (risk_differentiable m.moderate).continuous.measurable,
        Q_push t q]
    unfold movement
    simp only [walk,avg,Interval.signal,Interval.m,f,integral_div]

theorem telescoping (h : P.Live p.signal L R) (m : Regular p) {E : ℝ} (u : P.Plan E) :
        earlierCost p (P.tile 0).c + (∑ i, P.movement p.signal i) +
        (∑ i, (h.pop i).area p.receiver) + laterCost p (P.tile (Fin.last n)).e =
            (cost p).toReal := by
    have e (i : Fin (n+1)) : earlierCost p (P.tile i).c +
            (P.movement p.signal i + (h.pop i).area p.receiver) =
            earlierCost p (P.tile i).e := by
        rw [← split h m,earlierCost_add m (h.band i).ordered]
    have t := Finset.sum_congr (s₁ := Finset.univ) rfl fun i _ => e i
    rw [Finset.sum_add_distrib,Finset.sum_add_distrib,
        Fin.sum_univ_succ (fun i => earlierCost p (P.tile i).c),
        Fin.sum_univ_castSucc (fun i => earlierCost p (P.tile i).e)] at t
    simp_rw [u.matchCut] at t
    linarith only [t,splitCost m (P.tile (Fin.last n)).e]

variable {k : ℕ} {T : Board (k+1)} {U V : Vec (k+2)} {E : ℝ}

theorem total (h : T.Live p.signal U V) (m : Regular p) (u : T.Plan E) :
        h.ordered + (∑ j, h.award j) +
            ((h.pop 0).low p.receiver + earlierCost p (T.tile 0).c) +
            ((h.pop (Fin.last (k+1))).high p.receiver + laterCost p (T.tile (Fin.last (k+1))).e)
            ≤ (cost p).toReal := by
    have x := h.core m.moderate
    unfold Live.ordered
    linarith only [x,telescoping h m u]

theorem basic (h : T.Live p.signal U V) (m : Regular p) (u : T.Plan E) :
        h.ordered ≤ (cost p).toReal := by
    have t := Finset.sum_nonneg (s := Finset.univ) (fun i _ => h.award_nn i)
    linarith only [total h m u,t,(h.within 0).low_nn m.moderate,
        (h.within (Fin.last (k+1))).high_nn m.moderate,earlier_nn p (T.tile 0).c,
        later_nn p (T.tile (Fin.last (k+1))).e]

end Board

end Cal

end

end Witsenhausen.Anchor
