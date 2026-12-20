import AnchorTriad

/-! Sum the receiver charges with one more band of memory. The
interaction of consecutive triples can be retained even when their
intervals overlap. The two outside excesses remain available. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A B C : Cloud} {l r u v s t : ℝ} {g : ℝ → ℝ}

theorem Within.transfer (h : A.Within l r) (k : B.Within u v) (w : C.Within s t)
        (e : r ≤ u) (f : v ≤ s) (m : Moderate g) :
        (B.merge C).high g + B.C C + C.D/2 - B.D/2 + A.rebate B C ≤
            (A.merge B).high g + C.area g := by
    have x := (h.merge k).append w (max_le (e.trans (k.lt.trans f)) f) m
    have y := h.high_grows (k.merge w) (le_min e (e.trans (k.lt.trans f))) m
    rw [show A.merge (B.merge C) = (A.merge B).merge C from
        ext_measure (add_assoc _ _ _).symm] at y
    unfold Cloud.C rebate
    linarith only [x,y]

end Cloud

namespace Cal.Board

variable {n : ℕ} {P : Board n} {s g : ℝ → ℝ} {l r : Vec (n+1)}

namespace Live

variable (a : P.Live s l r)

def relay (g : ℝ → ℝ) : Fin (n+1) → ℝ :=
    Fin.cases ((a.pop 0).high g) (fun j => ((a.pop j.castSucc).merge (a.pop j.succ)).high g)

theorem within (i : Fin (n+1)) : (a.pop i).Within (l i) (r i) := (a.band i).within

include a in
theorem order (j : Fin n) : r j.castSucc ≤ l j.succ := by
    have k := a.pair j
    unfold Range at k
    split at k <;> linarith only [k.gap]

theorem paid (m : Moderate g) (i : Fin (n+1)) : (a.pop i).high g ≤ a.relay g i := by
    refine Fin.cases le_rfl (fun j => ?_) i
    rw [relay,Fin.cases_succ]
    exact (a.within _).high_grows (a.within _) (a.order j) m

end Live

namespace Live

variable {k : ℕ} {T : Board (k+1)} {l r : Vec (k+2)} (a : T.Live s l r)

def extra (i : Fin k) :=
    (a.pop i.castSucc.castSucc).rebate (a.pop i.succ.castSucc) (a.pop i.succ.succ)

def award : Fin (k+1) → ℝ := Fin.cases 0 a.extra

theorem extra_nn (i : Fin k) : 0 ≤ a.extra i :=
    (a.within _).rebate_nn (a.within _) (a.within _)
        (a.order i.castSucc) (a.order i.succ)

theorem award_nn (j : Fin (k+1)) : 0 ≤ a.award j := by
    refine Fin.cases le_rfl (fun i => ?_) j
    exact a.extra_nn i

theorem step (m : Moderate g) (j : Fin (k+1)) :
        a.relay g j.succ + a.edge j + (a.pop j.succ).D/2 - (a.pop j.castSucc).D/2 +
            a.award j ≤ a.relay g j.castSucc + (a.pop j.succ).area g := by
    refine Fin.cases ?_ (fun i => ?_) j
    · have e := (a.within _).append (a.within _) (a.order 0) m
      rw [relay,Fin.cases_succ,Fin.castSucc_zero,relay,Fin.cases_zero,edge,Cloud.C,award,Fin.cases_zero]
      simp only [Fin.castSucc_zero] at e ⊢
      linarith only [e]
    rw [relay,Fin.cases_succ,← Fin.succ_castSucc,relay,Fin.cases_succ,award,Fin.cases_succ]
    exact (a.within _).transfer (a.within _) (a.within _)
        (a.order i.castSucc) (a.order i.succ) m

theorem core (m : Moderate g) :
        (a.pop 0).D/2 + (a.pop (Fin.last (k+1))).D/2 + (∑ j, a.edge j) +
            (∑ j, a.award j) + (a.pop 0).low g + (a.pop (Fin.last (k+1))).high g ≤
        ∑ i, (a.pop i).area g := by
    have t := Finset.sum_le_sum (s := Finset.univ) fun j _ => a.step m j
    simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib] at t
    have e (f : Vec (k+2)) : f 0 + ∑ j : Fin (k+1), f j.succ =
            (∑ j : Fin (k+1), f j.castSucc) + f (Fin.last (k+1)) :=
        (Fin.sum_univ_succ f).symm.trans (Fin.sum_univ_castSucc f)
    rw [Fin.sum_univ_succ (fun i => (a.pop i).area g)]
    have d := e (a.relay g)
    rw [show a.relay g 0 = (a.pop 0).high g by rfl] at d
    linarith only [t,e (fun i => (a.pop i).D/2),d,
        a.paid m (Fin.last (k+1)),(a.within 0).split_area m]

end Live
end Cal.Board

end

end Witsenhausen.Anchor
