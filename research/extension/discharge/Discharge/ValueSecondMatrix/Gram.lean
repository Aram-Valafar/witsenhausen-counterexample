import Discharge.ValueSecondMatrix.Chunks
import Discharge.ValueSecondWitness

/-! A layout selects one phase of each outer band. The Gram test uses those
same two phases for every site in the consecutive sum from 1 through 43776. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix

open Frozen ValueSecondWitness SiteSum SiteEval Chunks

def checkGram (values : List ℕ) : Bool :=
  (List.finRange 4).all fun i =>
    (List.finRange 24).all fun j =>
      (List.finRange 15).all fun a =>
        (List.finRange 15).all fun b =>
          decide (values.getD (pairIdx (i, j) a b) 0 * 10^7 ≤ gramUnits a b * (608 * 2^96))

def ColumnBounds : Prop :=
  ∀ X : Layout 7, wider.accepts X → valid X.cuts large.R →
    ∃ p : Phase, ∀ j : Fin (72 * 608), safeSite (j.val + 1) = true →
      ∃ c : Column 7, ColumnTests large X t j c ∧
        ∀ a : Fin 15, c.Z t large.h a ≤
          (((evalSiteRow (j.val + 1)).getD (rowIdx p a) 0 : ℕ) : ℝ) /
            (Real.sqrt 608 * (2 : ℝ)^48)

private theorem sum_sites (f : ℕ → ℕ) :
    (∑ j : Fin (72 * 608), f (j.val + 1)) = ∑ k ∈ Finset.Ico 1 43777, f k := by
  refine Finset.sum_bij (fun j _ => j.val + 1) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro j _
    change j.val + 1 ∈ Finset.Ico 1 43777
    exact Finset.mem_Ico.mpr ⟨by omega, by omega⟩
  · intro i _ j _ h
    exact Fin.ext (Nat.add_right_cancel h)
  · intro k hk
    rw [Finset.mem_Ico] at hk
    exact ⟨⟨k - 1, by omega⟩, Finset.mem_univ _, by simp; omega⟩

theorem matrix_of_chunks {values : List ℕ} (cert : Valid 1 43777 values)
    (bound : checkGram values = true) (cols : ColumnBounds) :
    ∀ X : Layout 7, wider.accepts X → valid X.cuts large.R →
      ∃ C : Fin (72 * 608) → Column 7,
        (∀ j, ColumnTests large X t j (C j)) ∧
        ∀ a b, (∑ j, (C j).Z t large.h a * (C j).Z t large.h b) ≤ N a b := by
  intro X hX hv
  obtain ⟨p, hp⟩ := cols X hX hv
  have hs (j : Fin (72 * 608)) := hp j (cert.safe _ (by omega) (by omega))
  choose C hCT hz using hs
  refine ⟨C, hCT, fun a b => ?_⟩
  let term (k : ℕ) := (evalSiteRow k).getD (rowIdx p a) 0 * (evalSiteRow k).getD (rowIdx p b) 0
  have hterm (j : Fin (72 * 608)) :
      (C j).Z t large.h a * (C j).Z t large.h b ≤
        (term (j.val + 1) : ℝ) / (608 * (2 : ℝ)^96) := by
    refine (mul_le_mul (hz j a) (hz j b) ((hCT j).sign b) (by positivity)).trans_eq ?_
    unfold term
    rw [div_mul_div_comm, Nat.cast_mul]
    have hsq : Real.sqrt 608 * (2 : ℝ)^48 * (Real.sqrt 608 * (2 : ℝ)^48) =
        608 * (2 : ℝ)^96 := by
      rw [mul_mul_mul_comm, Real.mul_self_sqrt (by norm_num)]
      norm_num
    rw [hsq]
  have hn : (∑ j : Fin (72 * 608), term (j.val + 1)) = values.getD (pairIdx p a b) 0 :=
    (sum_sites term).trans (cert.total p a b).symm
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun j _ => hterm j)
  rw [← Finset.sum_div, ← Nat.cast_sum, hn] at hsum
  apply hsum.trans
  obtain ⟨i, j⟩ := p
  unfold checkGram at bound
  simp only [List.all_eq_true, List.mem_finRange, forall_const, decide_eq_true_eq] at bound
  unfold N
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  exact_mod_cast bound i j a b

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix
