import Mathlib.Tactic

open Finset
open scoped BigOperators

namespace Witsenhausen

/-- The blocks of the replay are indexed by occupied rounded positions. -/
structure BlockPath (active : ℕ → Finset ℕ) (sep : ℕ → ℕ → ℕ) where
  centers : Finset ℕ
  first : ℕ → ℕ
  last : ℕ → ℕ
  nonempty : ∀ c ∈ centers, first c ≤ last c
  window : ∀ c ∈ centers, Icc (first c) (last c) ⊆ active c
  ordered : ∀ c ∈ centers, ∀ d ∈ centers, c < d → last c < first d
  apart : ∀ c ∈ centers, ∀ d ∈ centers, c < d →
    (∀ b ∈ centers, ¬ (c < b ∧ b < d)) → c + sep c d ≤ d

def BlockPath.gain {active sep} (p : BlockPath active sep) (word : ℕ → ℕ → ℕ) : ℕ :=
  ∑ c ∈ p.centers, ∑ i ∈ Icc (p.first c) (p.last c), word c i

/-- The two endpoints are constructed from the assigned atoms. Every missing atom
between them has a nonnegative saving. The window and separation hypotheses
speak only about local cells; they do not assume existence of a path. -/
theorem assigned_gain_le {s : Finset ℕ} {g lo hi : ℕ → ℕ} {sep word : ℕ → ℕ → ℕ}
    (mon : MonotoneOn g (↑s)) (window : ∀ i ∈ s, i ∈ Icc (lo (g i)) (hi (g i)))
    (apart : ∀ c ∈ s.image g, ∀ d ∈ s.image g, c < d →
      (∀ b ∈ s.image g, ¬ (c < b ∧ b < d)) → c + sep c d ≤ d)
    (G : ℕ) (replay : ∀ p : BlockPath (fun c ↦ Icc (lo c) (hi c)) sep,
      p.gain word ≤ G) : ∑ i ∈ s, word (g i) i ≤ G := by
  classical
  let fiber := fun c ↦ s.filter (fun i ↦ g i = c)
  let first := fun c ↦ if h : (fiber c).Nonempty then (fiber c).min' h else 0
  let last := fun c ↦ if h : (fiber c).Nonempty then (fiber c).max' h else 0
  have occ (c) (hc : c ∈ s.image g) : (fiber c).Nonempty := by
    obtain ⟨i, hi', rfl⟩ := mem_image.mp hc
    exact ⟨i, mem_filter.mpr ⟨hi', rfl⟩⟩
  have hf (c) (hc : c ∈ s.image g) : first c ∈ fiber c := by
    simp only [first, dif_pos (occ c hc)]
    exact min'_mem _ _
  have hl (c) (hc : c ∈ s.image g) : last c ∈ fiber c := by
    simp only [last, dif_pos (occ c hc)]
    exact max'_mem _ _
  have cover (c) (hc : c ∈ s.image g) : fiber c ⊆ Icc (first c) (last c) := by
    intro i hi'
    simp only [first, last, dif_pos (occ c hc), mem_Icc]
    exact ⟨min'_le _ _ hi', le_max' _ _ hi'⟩
  let p : BlockPath (fun c ↦ Icc (lo c) (hi c)) sep := {
    centers := s.image g
    first := first
    last := last
    nonempty := fun c hc ↦ (mem_Icc.mp (cover c hc (hf c hc))).2
    window := by
      intro c hc i hi'
      obtain ⟨h₁, h₂⟩ := mem_filter.mp (hf c hc)
      obtain ⟨h₃, h₄⟩ := mem_filter.mp (hl c hc)
      have low := (mem_Icc.mp (window _ h₁)).1
      have high := (mem_Icc.mp (window _ h₃)).2
      rw [h₂] at low
      rw [h₄] at high
      exact mem_Icc.mpr ⟨low.trans (mem_Icc.mp hi').1, (mem_Icc.mp hi').2.trans high⟩
    ordered := by
      intro c hc d hd hcd
      obtain ⟨h₁, h₂⟩ := mem_filter.mp (hl c hc)
      obtain ⟨h₃, h₄⟩ := mem_filter.mp (hf d hd)
      by_contra! h
      have bad := mon h₃ h₁ h
      rw [h₄, h₂] at bad
      omega
    apart := apart }
  apply le_trans _ (replay p)
  change _ ≤ ∑ c ∈ s.image g, ∑ i ∈ Icc (first c) (last c), word c i
  have partition := Finset.sum_fiberwise_of_maps_to
    (fun i (hi' : i ∈ s) ↦ mem_image_of_mem g hi') (fun i ↦ word (g i) i)
  calc
    ∑ i ∈ s, word (g i) i =
        ∑ c ∈ s.image g, ∑ i ∈ fiber c, word (g i) i := partition.symm
    _ = ∑ c ∈ s.image g, ∑ i ∈ fiber c, word c i := by
      apply sum_congr rfl
      intro c _
      apply sum_congr rfl
      intro i h
      rw [(mem_filter.mp h).2]
    _ ≤ _ := by
      apply sum_le_sum
      intro c hc
      exact sum_le_sum_of_subset_of_nonneg (cover c hc) (by intros; omega)

/-- Adding the two best-response comparisons proves ordered actions even for
atoms of unequal mass (each comparison is for a single atom). -/
theorem best_response_order {x y u v ru rv : ℝ} (h : x < y)
    (hu : (u-x)^2/25+ru ≤ (v-x)^2/25+rv)
    (hv : (v-y)^2/25+rv ≤ (u-y)^2/25+ru) : u ≤ v := by
  by_contra! bad
  nlinarith [mul_pos (sub_pos.mpr h) (sub_pos.mpr bad)]

/-- With an earlier greedy center at the left or at the right, a reversal
would have assigned both points to that center when it was chosen. -/
theorem no_reversal {x y c d R : ℝ} (hxy : x ≤ y) (hcd : c < d)
    (hx : |x-d| < R) (hy : |y-c| < R) : |x-c| < R ∧ |y-d| < R := by
  rw [abs_lt] at hx hy
  constructor <;> rw [abs_lt] <;> constructor <;> linarith

end Witsenhausen
