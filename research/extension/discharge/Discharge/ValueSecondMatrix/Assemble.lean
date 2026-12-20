import Discharge.ValueSecondMatrix.Columns

/-! Match each column coordinate to the corresponding stored entry.
The seven cut coordinates occur before the exterior phases in the packed row. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Columns

open Frozen ValueSecondWitness Data SiteSum
open ValueFirstMatrix.Data (OuterPart)

private theorem head_read (l r : List ℕ) {k : ℕ} (hk : k < l.length) :
    (l ++ r).getD k 0 = l.getD k 0 := by
  simp only [List.getD_eq_getElem?_getD, List.getElem?_append_left hk]

private theorem tail_read (l r : List ℕ) (k : ℕ) :
    (l ++ r).getD (l.length + k) 0 = r.getD k 0 := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_append_right (by omega),
    Nat.add_sub_cancel_left, List.getD_eq_getElem?_getD]

private theorem map_read {α : Type} (l : List α) (f : α → ℕ) (d : α)
    {k : ℕ} (hk : k < l.length) : (l.map f).getD k 0 = f (l.getD k d) := by
  simp only [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_eq_getElem hk,
    Option.map_some, Option.getD_some]

def packedRow (inner : Fin 6 → ℕ) (cut : CutBox → ℕ) (out6 out7 : OuterPart → ℕ) : List ℕ :=
  [inner 0, inner 1, inner 2, inner 3, inner 4, inner 5] ++
    cutBoxes.map cut ++ Outer6.outerParts.map out6 ++ Outer7.outerParts.map out7

private theorem panel_index (p : Phase) (i : Fin 6) :
    rowIdx p (finSumFinEquiv (Sum.inl i.castSucc.castSucc : Fin 8 ⊕ Fin 7)) = i.val := by
  fin_cases i <;> rfl

private theorem cut_index (p : Phase) (i : Fin 7) :
    rowIdx p (finSumFinEquiv (Sum.inr i : Fin 8 ⊕ Fin 7)) = 6 + i.val := by
  fin_cases i <;> rfl

private def extend (f : Fin 6 → ℝ) (a b : ℝ) : Fin 8 → ℝ :=
  Fin.snoc (Fin.snoc f a) b

private theorem sum_extend (f : Fin 6 → ℝ) (a b : ℝ) :
    (∑ i, extend f a b i) = (∑ i, f i) + a + b := by
  rw [Fin.sum_univ_castSucc, Fin.sum_univ_castSucc]
  simp only [extend, Fin.snoc_castSucc, Fin.snoc_last]

theorem of_packed {X : Layout 7} {j : Fin (72 * 608)} {bk : ℕ}
    (p : Phase) (inner : Fin 6 → ℕ) (cut : CutBox → ℕ) (out6 out7 : OuterPart → ℕ)
    (mass value : Fin 6 → ℝ) (m6 m7 v6 v7 : ℝ) :
    let den := (∑ i, mass i) + m6 + m7
    0 < den →
    (∀ i : Fin 6, Panel large t X j i.castSucc.castSucc bk (mass i) (value i) den (inner i)) →
    Panel large t X j 6 bk m6 v6 den (out6 (Outer6.outerParts.getD p.1.val ⟨0, 0, []⟩)) →
    Panel large t X j 7 bk m7 v7 den (out7 (Outer7.outerParts.getD p.2.val ⟨0, 0, []⟩)) →
    (∀ i : Fin 7, Sweep large t 608 X j i (unscale bk * den)
      (cut (cutBoxes.getD i.val ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩))) →
    ∃ c : Column 7, ColumnTests large X t j c ∧
      ∀ a : Fin 15, c.Z t large.h a ≤
        (((packedRow inner cut out6 out7).getD (rowIdx p a) 0 : ℕ) : ℝ) /
          (Real.sqrt 608 * (2 : ℝ)^48) := by
  intro den hd hi h6 h7 hcut
  let row := [inner 0, inner 1, inner 2, inner 3, inner 4, inner 5]
  let cuts := cutBoxes.map cut
  let r6 := Outer6.outerParts.map out6
  let r7 := Outer7.outerParts.map out7
  have len0 : row.length = 6 := rfl
  have lenc : (row ++ cuts).length = 13 := by
    rw [List.length_append, len0, show cuts.length = 7 by unfold cuts; rw [List.length_map]; rfl]
  have len6 : (row ++ cuts ++ r6).length = 17 := by
    rw [List.length_append, lenc, show r6.length = 4 by unfold r6; rw [List.length_map]; rfl]
  let ent (a : Fin 15) := (row ++ cuts ++ r6 ++ r7).getD (rowIdx p a) 0
  refine assemble (P := large) (fees := t) (rate := 608) (bk := bk) (by norm_num) rfl
    (extend mass m6 m7) (extend value v6 v7) ent ?_ ?_ ?_
  · rw [sum_extend]
    exact hd
  · intro i
    rw [sum_extend]
    cases i using Fin.lastCases with
    | last =>
      have hidx : rowIdx p (finSumFinEquiv
          (Sum.inl (Fin.last 7) : Fin 8 ⊕ Fin 7)) = 17 + p.2.val := rfl
      simp only [extend, Fin.snoc_last, ent, hidx]
      rw [← len6, tail_read, show r7.getD p.2.val 0 = _ from
        map_read Outer7.outerParts out7 ⟨0, 0, []⟩ p.2.isLt]
      exact h7
    | cast i =>
      cases i using Fin.lastCases with
      | last =>
        have hidx : rowIdx p (finSumFinEquiv
            (Sum.inl (Fin.last 6).castSucc : Fin 8 ⊕ Fin 7)) = 13 + p.1.val := rfl
        simp only [extend, Fin.snoc_castSucc, Fin.snoc_last, ent, hidx]
        rw [head_read _ _ (by omega), ← lenc, tail_read,
          show r6.getD p.1.val 0 = _ from map_read Outer6.outerParts out6 ⟨0, 0, []⟩ p.1.isLt]
        exact h6
      | cast i =>
        simp only [extend, Fin.snoc_castSucc, ent]
        rw [panel_index, head_read _ _ (by omega), head_read _ _ (by omega),
          head_read _ _ (by omega)]
        rw [show row.getD i.val 0 = inner i by fin_cases i <;> rfl]
        exact hi i
  · intro i
    rw [sum_extend]
    unfold ent
    rw [cut_index, head_read _ _ (by omega), head_read _ _ (by omega),
      show 6 + i.val = row.length + i.val by rw [len0], tail_read,
      show cuts.getD i.val 0 = _ from map_read cutBoxes cut
        ⟨0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0⟩ i.isLt]
    exact hcut i

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Columns
