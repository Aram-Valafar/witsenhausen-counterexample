import LinkA.Blocks
import Mathlib.Analysis.Calculus.LocalExtr.Basic

open Set Metric Filter
namespace Witsenhausen

/-- The removal is open, hence the remaining feasible set is compact. -/
inductive Greedy (r : ℝ → ℝ) (R : ℝ) : Set ℝ → List ℝ → Prop where
  | nil : Greedy r R ∅ []
  | take {S c tail} (hc : c ∈ S) (minimal : IsMinOn r S c)
      (rest : Greedy r R (S \ ball c R) tail) : Greedy r R S (c :: tail)

theorem greedy_exists {S : Set ℝ} {r : ℝ → ℝ} {R : ℝ}
    (compact : IsCompact S) (continuous : Continuous r) (rad : 0 < R) :
    ∃ centers, Greedy r R S centers := by
  classical
  let U := fun c : ℝ ↦ ball c (R/2)
  obtain ⟨B, hB⟩ := compact.elim_finite_subcover U (fun _ ↦ isOpen_ball) (by
    intro x _
    exact mem_iUnion.mpr ⟨x, mem_ball_self (by linarith)⟩)
  suffices go : ∀ (N : ℕ) (T : Set ℝ) (B : Finset ℝ), B.card = N →
      IsCompact T → T ⊆ ⋃ c ∈ B, U c → ∃ cs, Greedy r R T cs by
    exact go B.card S B rfl compact hB
  intro N
  induction N using Nat.strong_induction_on with
  | h N ih =>
    intro T V hN hT hV
    rcases T.eq_empty_or_nonempty with ht | ht
    · subst T
      exact ⟨[],.nil⟩
    obtain ⟨c,hc,hm⟩ := hT.exists_isMinOn ht continuous.continuousOn
    obtain ⟨b,hb,hbc⟩ := mem_iUnion₂.mp (hV hc)
    have cover : T \ ball c R ⊆ ⋃ a ∈ V.erase b, U a := by
      intro x hx
      obtain ⟨a,ha,hxa⟩ := mem_iUnion₂.mp (hV hx.1)
      have hne : a ≠ b := by
        rintro rfl
        apply hx.2
        have dist1 : dist x a < R/2 := hxa
        have dist2 : dist c a < R/2 := hbc
        rw [dist_comm c a] at dist2
        exact lt_of_le_of_lt (dist_triangle x a c) (by linarith)
      exact mem_iUnion₂.mpr ⟨a, Finset.mem_erase.mpr ⟨hne,ha⟩,hxa⟩
    obtain ⟨cs,hs⟩ := ih (V.erase b).card (hN ▸ Finset.card_erase_lt_of_mem hb)
      _ _ rfl (hT.diff isOpen_ball) cover
    exact ⟨c :: cs,.take hc hm hs⟩

theorem greedy_subset {S cs r R} (g : Greedy r R S cs) : ∀ c ∈ cs, c ∈ S := by
  induction g with
  | nil => simp
  | take hc _ _ ih =>
    intro c h
    rcases List.mem_cons.mp h with h | h
    · simpa [h] using hc
    · exact (ih c h).1

theorem greedy_covers {S cs r R} (g : Greedy r R S cs) :
    ∀ x ∈ S, ∃ c ∈ cs, dist x c < R ∧ r c ≤ r x := by
  induction g with
  | nil => simp
  | @take S c cs hc hm rest ih =>
    intro x hx
    by_cases h : x ∈ ball c R
    · exact ⟨c, List.mem_cons_self, h, hm hx⟩
    · obtain ⟨b,hb,hr,hle⟩ := ih x ⟨hx,h⟩
      exact ⟨b,List.mem_cons_of_mem _ hb,hr,hle⟩

theorem greedy_separated {S cs r R} (g : Greedy r R S cs) :
    cs.Pairwise (fun c d ↦ R ≤ dist c d) := by
  induction g with
  | nil => exact List.Pairwise.nil
  | take _ _ rest ih =>
    apply List.pairwise_cons.mpr
    refine ⟨?_,ih⟩
    intro d hd
    have h := (greedy_subset rest d hd).2
    rw [dist_comm]
    exact le_of_not_gt h

/-- At a nonboundary minimizer of the remaining sublevel, a full neighborhood
remains feasible. If the derivative is nonzero, an earlier sphere must touch. -/
theorem greedy_stationary_or_touch {r : ℝ → ℝ} {R κ c : ℝ} (old : Finset ℝ)
    (hr : Continuous r) (hc : r c < κ) (clear : ∀ b ∈ old, R ≤ dist c b)
    (minimal : IsMinOn r {x | r x ≤ κ ∧ ∀ b ∈ old, R ≤ dist x b} c) :
    deriv r c = 0 ∨ ∃ b ∈ old, dist c b = R := by
  classical
  by_contra! h
  have avoid : ∀ b ∈ old, R < dist c b := by
    intro b hb
    exact lt_of_le_of_ne (clear _ hb) (Ne.symm (h.2 _ hb))
  have near : ∀ᶠ x in nhds c, ∀ b ∈ old, R < dist x b := by
    rw [Filter.eventually_all_finset]
    intro b hb
    exact continuousAt_const.eventually_lt
      (continuous_id.dist (continuous_const (y := b))).continuousAt (avoid _ hb)
  have hn : IsLocalMin r c := by
    filter_upwards [hr.continuousAt.eventually_lt continuousAt_const hc, near] with x hx hy
    exact minimal ⟨hx.le,fun b hb ↦ (hy b hb).le⟩
  exact h.1 hn.deriv_eq_zero

/-- Membership records the first hit in the original priority order. -/
inductive Assigned (R x : ℝ) : List ℝ → ℝ → Prop where
  | here {c tail} (hit : |x-c| < R) : Assigned R x (c :: tail) c
  | skip {c d tail} (miss : ¬ |x-c| < R) (next : Assigned R x tail d) :
      Assigned R x (c :: tail) d

theorem Assigned.close {R x cs c} (a : Assigned R x cs c) : |x-c| < R := by
  induction a with
  | here h => exact h
  | skip _ _ ih => exact ih

theorem greedy_assigns {r R S cs} (g : Greedy r R S cs) (x : ℝ) (hx : x ∈ S) :
    ∃ c, Assigned R x cs c ∧ r c ≤ r x := by
  induction g with
  | nil => exact False.elim hx
  | @take S c cs hc hm rest ih =>
    by_cases h : |x-c| < R
    · exact ⟨c,.here h,hm hx⟩
    · obtain ⟨d,had,hr⟩ := ih ⟨hx,by simpa [Real.dist_eq] using h⟩
      exact ⟨d,.skip h had,hr⟩

theorem assignments_ordered {cs : List ℝ} {x y c d R : ℝ} (hxy : x ≤ y)
    (a : Assigned R x cs c) (b : Assigned R y cs d) : c ≤ d := by
  induction a generalizing d with
  | here hx =>
    cases b with
    | here => exact le_rfl
    | skip hy tail =>
      by_contra! h
      exact hy (no_reversal hxy h hx tail.close).2
  | skip h a ih =>
    cases b with
    | here hy =>
      by_contra! bad
      exact h (no_reversal hxy bad a.close hy).1
    | skip _ tail => exact ih tail

theorem fallback_movement {x c t rounded : ℝ} (far : 15/2 ≤ |x-c|)
    (assigned : |t| ≤ 5/2) (rounded_error : |rounded-c| ≤ 1/256) :
    (89955:ℝ)/100000 ≤ (rounded+t-x)^2/25 := by
  have h₁ := abs_add_le (x-rounded-t) (t+(rounded-c))
  have h₂ := abs_add_le t (rounded-c)
  rw [show x-rounded-t+(t+(rounded-c)) = x-c by ring] at h₁
  have diff : 15/2-5/2-1/256 ≤ |x-rounded-t| := by linarith
  have sq := sq_le_sq' (show -( |x-rounded-t| ) ≤ 15/2-5/2-1/256 by linarith [abs_nonneg (x-rounded-t)]) diff
  rw [sq_abs] at sq
  linarith

end Witsenhausen
