import LinkA.Blocks
import LinkA.Statement

open Finset
open scoped BigOperators

namespace Witsenhausen

/-- Numeric cell interface for a *fixed draw*. B is an upper bound on the
integer prefix score at an occupied position, with its actual right label and
endpoint. The standalone/extend inequalities are scalar Bellman inequalities.
The same B bounds all block choices. -/
structure ReplayBound (active : ℕ → Finset ℕ) (sep word : ℕ → ℕ → ℕ) (G : ℕ) where
  B : ℕ → ℕ → ℕ
  standalone : ∀ c a b, a ≤ b → Icc a b ⊆ active c →
    ∑ i ∈ Icc a b, word c i ≤ B c b
  extend : ∀ d c a b k, d < c → d + sep d c ≤ c → k < a → a ≤ b → Icc a b ⊆ active c →
    B d k + ∑ i ∈ Icc a b, word c i ≤ B c b
  ceiling : ∀ c b, B c b ≤ G

theorem path_bound {active sep word G} (R : ReplayBound active sep word G)
    (p : BlockPath active sep) : p.gain word ≤ G := by
  classical
  let cost := fun c ↦ ∑ i ∈ Icc (p.first c) (p.last c), word c i
  have prefixBound (c : ℕ) : c ∈ p.centers →
      ∑ d ∈ p.centers.filter (· ≤ c), cost d ≤ R.B c (p.last c) := by
    induction c using Nat.strong_induction_on with
    | h c ih =>
      intro hc
      let T := p.centers.filter (· < c)
      have split : p.centers.filter (· ≤ c) = insert c T := by
        ext x
        simp only [mem_filter,mem_insert,T]
        grind
      rw [split,sum_insert (by simp [T] : c ∉ T)]
      by_cases ht : T.Nonempty
      · let d := T.max' ht
        have hd : d ∈ T := max'_mem _ _
        obtain ⟨hp,hlt⟩ := mem_filter.mp hd
        have prev : T = p.centers.filter (· ≤ d) := by
          ext x
          constructor
          · intro hx
            exact mem_filter.mpr ⟨(mem_filter.mp hx).1, le_max' _ _ hx⟩
          · intro hx
            exact mem_filter.mpr ⟨(mem_filter.mp hx).1, lt_of_le_of_lt (mem_filter.mp hx).2 hlt⟩
        have gap := p.apart d hp c hc hlt (by
          rintro z hz ⟨ha,hb⟩
          exact ha.not_ge (le_max' _ _ (show z ∈ T from mem_filter.mpr ⟨hz,hb⟩)))
        have ext := R.extend d c (p.first c) (p.last c) (p.last d) hlt gap
          (p.ordered d hp c hc hlt) (p.nonempty c hc) (p.window c hc)
        rw [prev,add_comm]
        exact (Nat.add_le_add_right (ih d hlt hp) _).trans ext
      · rw [not_nonempty_iff_eq_empty.mp ht,sum_empty,add_zero]
        exact R.standalone _ _ _ (p.nonempty c hc) (p.window c hc)
  by_cases hn : p.centers.Nonempty
  · let c := p.centers.max' hn
    have hc : c ∈ p.centers := max'_mem _ _
    have hall : p.centers.filter (· ≤ c) = p.centers := filter_eq_self.mpr
      (fun i hi ↦ le_max' _ _ hi)
    have h := prefixBound c hc
    rw [hall] at h
    exact h.trans (R.ceiling _ _)
  · simp [BlockPath.gain, not_nonempty_iff_eq_empty.mp hn]

/-- Weighted lower-word soundness. A nonnegative lower cost is essential when
flooring the mass. The integer ceiling is charged for each individual atom. -/
theorem weighted_cell {w localCost : ℝ} {W m n : ℕ}
    (mass : (W:ℝ) ≤ 10^9*w) (ww : 0 ≤ w) (hn : m ≤ 56221)
    (cell : (160:ℝ)/10^7*(56221-m) ≤ localCost)
    (ceilGain : W*m ≤ 65536*n) :
    (160:ℝ)/10^16*(56221*W-65536*n) ≤ w*localCost := by
  have hm : (m:ℝ) ≤ 56221 := by exact_mod_cast hn
  have hg : (W:ℝ)*(m:ℝ) ≤ 65536*(n:ℝ) := by exact_mod_cast ceilGain
  nlinarith only [mul_nonneg (sub_nonneg.mpr mass) (sub_nonneg.mpr hm),
    mul_le_mul_of_nonneg_left cell ww,hg]

/-- Conditional finite connector, before averaging: physical assignment -> its
ordered hulls -> the replay ceiling -> the rounded weighted lower cost.
Discarded atoms use the fallback cell and receive zero saving. -/
theorem fixed_draw_lower {s retained : Finset ℕ} {g lo hi W : ℕ → ℕ}
    {sep word : ℕ → ℕ → ℕ} {w cost : ℕ → ℝ} {G : ℕ}
    (subset : retained ⊆ s)
    (mon : MonotoneOn g (↑retained)) (window : ∀ i ∈ retained, i ∈ Icc (lo (g i)) (hi (g i)))
    (gap : ∀ c ∈ retained.image g, ∀ d ∈ retained.image g, c < d →
      (∀ b ∈ retained.image g, ¬ (c < b ∧ b < d)) → c+sep c d ≤ d)
    (R : ReplayBound (fun c ↦ Icc (lo c) (hi c)) sep word G)
    (lower : ∀ i ∈ s, (160:ℝ)/10^16*
      (56221*(W i:ℝ)-65536*(if i ∈ retained then (word (g i) i:ℝ) else 0)) ≤ w i*cost i) :
    (160:ℝ)/10^16*(56221*(∑ i ∈ s, (W i:ℝ))-65536*G) ≤ ∑ i ∈ s, w i*cost i := by
  classical
  have gain := assigned_gain_le mon window gap G (path_bound R)
  have realGain : (∑ i ∈ retained, (word (g i) i:ℝ)) ≤ (G:ℝ) := by exact_mod_cast gain
  have hsum := sum_le_sum lower
  rw [← mul_sum, sum_sub_distrib, ← mul_sum, ← mul_sum, ← sum_filter] at hsum
  have inter : s.filter (· ∈ retained) = retained := by
    ext x
    simp only [mem_filter]
    exact ⟨And.right, fun h ↦ ⟨subset h,h⟩⟩
  rw [inter] at hsum
  linarith

theorem quarter_endpoints :
    transferred 700127173 = 1322491124803179/(8*10^15) ∧
    transferred 700124347 = 1322514831009387/(8*10^15) ∧
    (transferred 700127173+transferred 700124347)/2 = 165312872238285375/10^18 ∧
    (101*(transferred 700127173+transferred 700124347)/2 - 100*20865337/125000000 : ℚ) =
      34643968534583/(8*10^15) := by norm_num [transferred]

end Witsenhausen
