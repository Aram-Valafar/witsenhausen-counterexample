import AnchorLatePass

/-! Close all six policy-to-price reductions from scalar comparisons.
No field of ShapeCells quantifies over controls, receivers or search paths. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Pass

structure ShapeCells (S : Scores) (L : Shape.Ledger) : Prop where
    ledger : Shape.LedgerChecks S L
    convexity : Shape.Convexity
    ratios : Shape.RatioCells

variable {D : CGrid.Table} {S : Scores} {L : Shape.Ledger}

theorem stageC (a : CenterCells D) (b : ExteriorCells) (c : ShapeCells S L) : StageC S := by
    have z : Shape.Tariffs S L := ⟨c.ledger,c.convexity,a.gaussian⟩
    constructor
    · intro p d m i _ x y
      have h : Shape.Panel p split₁ d d.w := ⟨i,y,fun _ w => False.elim w⟩
      exact h.split rfl m x z c.ratios.cuts (h.early rfl m a b c.ratios)
    · intro p d m i _ x y
      have h : Shape.Panel p split₂ d d.w :=
          ⟨i,split_start x,fun _ w => by cases w; exact y⟩
      exact h.split rfl m x z c.ratios.cuts (h.early rfl m a b c.ratios)
    · intro p d m i _ x y
      have h : Shape.Panel p double₁ d d.w := ⟨i,y,fun _ w => False.elim w⟩
      exact h.double rfl m x z c.ratios.cuts (h.early rfl m a b c.ratios)
    · intro p d m i _ x y
      have h : Shape.Panel p double₂ d d.w :=
          ⟨i,middle_start x,fun _ w => by cases w; exact y⟩
      exact h.double rfl m x z c.ratios.cuts (h.early rfl m a b c.ratios)
    · intro p e m w _
      have h := Shape.late_coarse w
      exact h.double rfl m w.middle z c.ratios.cuts
          (h.late w rfl (by simp) m a b c.ratios)
    intro p e m w _ v
    have h := Shape.late_fine w v
    exact h.double rfl m w.middle z c.ratios.cuts
        (h.late w rfl (fun _ => v) m a b c.ratios)

/-- All Borel optimizers have the two-jump geometry up to source-null
sets. All Borel competitors satisfy the lower bound, including infinite
cost policies. The last clause compares the bounds in percent. -/
theorem rank_certificate (a : CenterCells D) (b : ExteriorCells) (c : ShapeCells S L)
        (t : SixChecks S) : RankConclusion :=
    rank_connector (stageA a) (stageB a b) (stageC a b c) t

theorem no_split_certificate (a : CenterCells D) (b : ExteriorCells) (c : ShapeCells S L)
        (t : SixChecks S) {p : Policy} {d : Cuts} (m : Regular p) (i : Initial p d) :
        ¬ Split d.toFirst :=
    (stageC a b c).no_split t m ((stageA a).trial.real_bound m.minimum) i

/-- Changing the values of a signal on a null set cannot change the
one-sided traces of a monotone representative. -/
theorem traces_of_ae {u v : ℝ → ℝ} (m : Monotone u) (n : Monotone v)
        (h : u =ᵐ[source] v) (x : ℝ) :
        leftLim u x ≤ leftLim v x ∧ rightLim v x ≤ rightLim u x := by
    have dense {a b : ℝ} (lt : a < b) : ∃ z ∈ Ioo a b, u z = v z := by
        by_contra! k
        have e := measure_mono_null (show Ioo a b ⊆ {z | ¬u z = v z} from
            fun z hz => k z hz) (ae_iff.mp h)
        exact (source_Ioo lt).ne' (by simp [Measure.real,e])
    constructor
    · refine le_of_tendsto (m.tendsto_leftLim x) ?_
      filter_upwards [self_mem_nhdsWithin] with y hy
      obtain ⟨z,⟨a,b⟩,e⟩ := dense (show y < x from hy)
      exact (m a.le).trans (e.le.trans (n.le_leftLim b))
    refine ge_of_tendsto (m.tendsto_rightLim x) ?_
    filter_upwards [self_mem_nhdsWithin] with y hy
    obtain ⟨z,⟨a,b⟩,e⟩ := dense (show x < y from hy)
    exact (n.rightLim_le a).trans (e.ge.trans (m b.le))

theorem optimizer_jumps (a : CenterCells D) (b : ExteriorCells) (c : ShapeCells S L)
        (t : SixChecks S) {s g u : ℝ → ℝ} (p : Optimal s g) (m : Monotone u)
        (hu : s =ᵐ[source] u) :
        ∃ l ∈ Ico (-5 : ℝ) 0, ∃ r ∈ Ioc (0 : ℝ) 5,
            ∀ x ∈ Icc (-5 : ℝ) 5, Jump u x ↔ x = l ∨ x = r := by
    obtain ⟨v,n,h,l,i,r,j,e⟩ := (rank_certificate a b c t).1 s g p
    refine ⟨l,i,r,j,fun x hx => ?_⟩
    have d := traces_of_ae m n (hu.symm.trans h) x
    have k := traces_of_ae n m (h.symm.trans hu) x
    rw [Jump,le_antisymm d.1 k.1,le_antisymm k.2 d.2]
    exact e x hx

end

end Witsenhausen.Anchor
