import Discharge.ValueSecondMatrix.SiteEval

/-! The 585 stored products cover the upper triangle of the first 17 entries,
their products with the last 24 entries and the final 24 squares. A layout
chooses exactly one entry from each exterior group at every site. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.SiteSum

open Witsenhausen.Anchor.Discharge
open ValueSecondMatrix.SiteEval ValueSecondMatrix.Data
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.SiteEval
    (addScaledGo addDiagList addRowOuter)

set_option maxRecDepth 4096
set_option maxHeartbeats 2000000

abbrev Phase := Fin 4 × Fin 24

def rowIdx (p : Phase) (a : Fin 15) : ℕ :=
  if a.val < 6 then a.val
  else if a.val = 6 then 13 + p.1.val
  else if a.val = 7 then 17 + p.2.val
  else a.val - 2

def pairIdx41 (u v : ℕ) : ℕ :=
  if u < 17 then u * (83 - u) / 2 + (v - u)
  else 561 + (u - 17)

def pairIdx (p : Phase) (a b : Fin 15) : ℕ :=
  let u := rowIdx p a
  let v := rowIdx p b
  pairIdx41 (min u v) (max u v)

theorem rowIdx_lt_41 (p : Phase) (a : Fin 15) : rowIdx p a < 41 := by
  unfold rowIdx
  split_ifs <;> omega

theorem pairIdx_lt_585 (p : Phase) (a b : Fin 15) : pairIdx p a b < 585 := by
  have hbnd : ∀ u v : ℕ, u < 41 → v < 41 → pairIdx41 u v < 585 := by
    intro u v hu hv
    unfold pairIdx41
    split_ifs with h
    · interval_cases u <;> omega
    · omega
  exact hbnd _ _ (lt_of_le_of_lt (min_le_left _ _) (rowIdx_lt_41 p a))
    (max_lt (rowIdx_lt_41 p a) (rowIdx_lt_41 p b))

private theorem list_getD_drop {α : Type*} (l : List α) (d : α) (n k : ℕ) :
    (l.drop n).getD k d = l.getD (n + k) d := by
  rw [List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_drop]

private theorem addScaledGo_spec (ri : ℕ) (kfn : List ℕ → List ℕ) :
    ∀ (rs acc : List ℕ), rs.length ≤ acc.length →
      (addScaledGo ri rs acc kfn).length = rs.length + (kfn (acc.drop rs.length)).length ∧
      (∀ idx, idx < rs.length →
        (addScaledGo ri rs acc kfn).getD idx 0 = acc.getD idx 0 + ri * rs.getD idx 0) ∧
      (∀ idx, rs.length ≤ idx →
        (addScaledGo ri rs acc kfn).getD idx 0 = (kfn (acc.drop rs.length)).getD (idx - rs.length) 0) := by
  intro rs
  induction rs with
  | nil => intro acc _; simp [addScaledGo]
  | cons rj rs ih =>
    intro acc hlen
    rcases acc with _ | ⟨a, as⟩
    · simp at hlen
    · simp only [addScaledGo, List.length_cons, List.drop_succ_cons]
      have hrec := ih as (by simp at hlen; omega)
      refine ⟨by rw [hrec.1]; omega, fun idx hidx => ?_, fun idx hidx => ?_⟩
      · cases idx with
        | zero => simp
        | succ idx' =>
          simp only [List.getD_cons_succ]
          exact hrec.2.1 idx' (Nat.lt_of_succ_lt_succ hidx)
      · cases idx with
        | zero => omega
        | succ idx' =>
          simp only [List.getD_cons_succ, show idx' + 1 - (rs.length + 1) = idx' - rs.length by omega]
          exact hrec.2.2 idx' (by omega)

private theorem addDiagList_spec :
    ∀ (rs acc : List ℕ), rs.length = acc.length →
      (addDiagList rs acc).length = rs.length ∧
      ∀ k, k < rs.length → (addDiagList rs acc).getD k 0 = acc.getD k 0 + rs.getD k 0 * rs.getD k 0 := by
  intro rs
  induction rs with
  | nil => intro acc hlen; cases acc <;> simp_all [addDiagList]
  | cons rp rs ih =>
    intro acc hlen
    rcases acc with _ | ⟨a, as⟩
    · simp at hlen
    · have hrec := ih as (by simpa using hlen)
      refine ⟨by simp [addDiagList, hrec.1], fun k hk => ?_⟩
      cases k with
      | zero => simp [addDiagList]
      | succ k' => simp only [addDiagList, List.getD_cons_succ]; exact hrec.2 k' (Nat.lt_of_succ_lt_succ hk)

private theorem addRowOuter_gen :
    ∀ (n : ℕ) (remRow acc : List ℕ),
      remRow.length = n + 24 →
      acc.length = n * (n + 49) / 2 + 24 →
      (addRowOuter n remRow acc).length = acc.length ∧
      (∀ u v, u < n → u ≤ v → v < n + 24 →
        let idx := u * (2 * n + 49 - u) / 2 + (v - u)
        (addRowOuter n remRow acc).getD idx 0 =
          acc.getD idx 0 + remRow.getD u 0 * remRow.getD v 0) ∧
      (∀ q, q < 24 →
        let idx := n * (n + 49) / 2 + q
        (addRowOuter n remRow acc).getD idx 0 =
          acc.getD idx 0 + remRow.getD (n + q) 0 * remRow.getD (n + q) 0) := by
  intro n
  induction n with
  | zero =>
    intro remRow acc hr ha
    simp only [Nat.zero_add, Nat.zero_mul, Nat.zero_div] at hr ha ⊢
    have hd := addDiagList_spec remRow acc (by omega)
    refine ⟨by simp [addRowOuter, hd.1, hr, ha], fun u _ hu => by omega, fun q hq => ?_⟩
    simpa [addRowOuter] using hd.2 q (by omega)
  | succ m ih =>
    intro remRow acc hr ha
    rcases remRow with _ | ⟨ri, rs⟩
    · simp at hr
    · simp only [addRowOuter]
      have hrs_len : rs.length = m + 24 := by simp at hr; omega
      have htri : (m + 1) * (m + 1 + 49) / 2 = (m + 25) + m * (m + 49) / 2 := by
        have h1 : (m + 1) * (m + 50) = 2 * (m + 25) + m * (m + 49) := by ring
        rw [show m + 1 + 49 = m + 50 by omega, h1]
        omega
      have hsc_le : (ri :: rs).length ≤ acc.length := by simp; omega
      have hsc := addScaledGo_spec ri (addRowOuter m rs) (ri :: rs) acc hsc_le
      have hdrop_len : (acc.drop (ri :: rs).length).length = m * (m + 49) / 2 + 24 := by
        rw [List.length_drop]; simp [hrs_len]; omega
      have hrec := ih rs (acc.drop (ri :: rs).length) hrs_len hdrop_len
      refine ⟨by rw [hsc.1, hrec.1, hdrop_len]; simp [hrs_len]; omega, ?_, ?_⟩
      · intro u v hu huv hv
        cases u with
        | zero =>
          have hidx0 : 0 * (2 * (m + 1) + 49 - 0) / 2 + (v - 0) = v := by omega
          rw [hidx0]; exact hsc.2.1 v (by simp; omega)
        | succ u' =>
          cases v with
          | zero => omega
          | succ v' =>
            have hidx : (u' + 1) * (2 * (m + 1) + 49 - (u' + 1)) / 2 + (v' + 1 - (u' + 1)) =
                (m + 25) + (u' * (2 * m + 49 - u') / 2 + (v' - u')) := by
              have h1 : (u' + 1) * (2 * m + 50 - u') = 2 * (m + 25) + u' * (2 * m + 49 - u') := by
                zify [show u' ≤ 2 * m + 49 by omega, show u' ≤ 2 * m + 50 by omega]; ring
              rw [show 2 * (m + 1) + 49 - (u' + 1) = 2 * m + 50 - u' by omega, h1]
              omega
            have hrl : (ri :: rs).length = m + 25 := by simp [hrs_len]
            rw [hidx, hsc.2.2 _ (by omega), hrl,
                show m + 25 + (u' * (2 * m + 49 - u') / 2 + (v' - u')) - (m + 25) =
                  u' * (2 * m + 49 - u') / 2 + (v' - u') by omega]
            rw [show acc.drop (m + 25) = acc.drop (ri :: rs).length by rw [hrl]]
            rw [hrec.2.1 u' v' (by omega) (by omega) (by omega), list_getD_drop, hrl]
            simp only [List.getD_cons_succ]
      · intro q hq
        have hrl : (ri :: rs).length = m + 25 := by simp [hrs_len]
        rw [htri, hsc.2.2 _ (by omega), hrl,
            show m + 25 + m * (m + 49) / 2 + q - (m + 25) = m * (m + 49) / 2 + q by omega]
        rw [show acc.drop (m + 25) = acc.drop (ri :: rs).length by rw [hrl]]
        rw [hrec.2.2 q hq, list_getD_drop, hrl]
        have heq1 : m + 25 + (m * (m + 49) / 2 + q) = m + 25 + m * (m + 49) / 2 + q := by omega
        have heq2 : m + 1 + q = (m + q) + 1 := by omega
        rw [heq1, heq2]; simp only [List.getD_cons_succ]

theorem evalSiteRow_length (k : ℕ) : (evalSiteRow k).length = 41 := by
  have h (yd yu gd gu bk : ℕ) (b0 b1 b2 b3 b4 b5 : ℕ × ℕ) :
      (assembleRow yd yu gd gu bk b0 b1 b2 b3 b4 b5).length = 41 := by
    simp only [assembleRow, List.length_append, List.length_cons, List.length_nil, evalOuter,
      List.length_map]
    rfl
  unfold evalSiteRow
  exact h _ _ _ _ _ _ _ _ _ _ _

theorem addRowOuter_17_spec {row acc : List ℕ} (hr : row.length = 41) (ha : acc.length = 585) :
    (addRowOuter 17 row acc).length = 585 ∧
    ∀ (p : Phase) (a b : Fin 15),
      (addRowOuter 17 row acc).getD (pairIdx p a b) 0 =
        acc.getD (pairIdx p a b) 0 + row.getD (rowIdx p a) 0 * row.getD (rowIdx p b) 0 := by
  have hgen := addRowOuter_gen 17 row acc (by omega) (by omega)
  refine ⟨by rw [hgen.1, ha], fun p a b => ?_⟩
  unfold pairIdx pairIdx41
  set u := rowIdx p a; set v := rowIdx p b
  have hu41 : u < 41 := rowIdx_lt_41 p a; have hv41 : v < 41 := rowIdx_lt_41 p b
  by_cases hlt : min u v < 17
  · rw [if_pos hlt]
    have h1 := hgen.2.1 (min u v) (max u v) hlt (min_le_max) (by omega)
    have hmul : row.getD (min u v) 0 * row.getD (max u v) 0 = row.getD u 0 * row.getD v 0 := by
      rcases le_total u v with h | h
      · rw [min_eq_left h, max_eq_right h]
      · rw [min_eq_right h, max_eq_left h, mul_comm]
    simpa only [hmul] using h1
  · rw [if_neg hlt]
    have hu17 : 17 ≤ u := by omega
    have hv17 : 17 ≤ v := by omega
    have hup : u = 17 + p.2.val := by unfold u rowIdx at hu17 ⊢; split_ifs at hu17 ⊢ <;> omega
    have hvp : v = 17 + p.2.val := by unfold v rowIdx at hv17 ⊢; split_ifs at hv17 ⊢ <;> omega
    have hmin : min u v = 17 + p.2.val := by rw [hup, hvp, min_self]
    have h1 := hgen.2.2 p.2.val p.2.isLt
    rw [hmin, hup, hvp]
    simpa only [show 17 * (17 + 49) / 2 = 561 by norm_num, show 17 + p.2.val - 17 = p.2.val by omega] using h1

theorem accumChunkAux_spec (row : ℕ → List ℕ) (hrow : ∀ k, (row k).length = 41)
    (k0 n : ℕ) (acc : List ℕ) (ha : acc.length = 585) :
    (accumChunkAux row k0 n acc).length = 585 ∧
    ∀ (p : Phase) (a b : Fin 15),
      (accumChunkAux row k0 n acc).getD (pairIdx p a b) 0 =
        acc.getD (pairIdx p a b) 0 +
        ∑ j ∈ Finset.Ico k0 (k0 + n),
          (row j).getD (rowIdx p a) 0 * (row j).getD (rowIdx p b) 0 := by
  induction n generalizing k0 acc with
  | zero => simp [accumChunkAux, ha]
  | succ m ih =>
    simp only [accumChunkAux]
    have hstep := addRowOuter_17_spec (hrow k0) ha
    have hrec := ih (k0 + 1) (addRowOuter 17 (row k0) acc) hstep.1
    refine ⟨hrec.1, fun p a b => ?_⟩
    rw [hrec.2 p a b, hstep.2 p a b]
    have hsum : ∑ j ∈ Finset.Ico k0 (k0 + (m + 1)),
        (row j).getD (rowIdx p a) 0 * (row j).getD (rowIdx p b) 0 =
        (row k0).getD (rowIdx p a) 0 * (row k0).getD (rowIdx p b) 0 +
        ∑ j ∈ Finset.Ico (k0 + 1) (k0 + 1 + m),
          (row j).getD (rowIdx p a) 0 * (row j).getD (rowIdx p b) 0 := by
      rw [show k0 + (m + 1) = k0 + 1 + m by omega,
          Finset.sum_eq_sum_Ico_succ_bot (by omega : k0 < k0 + 1 + m)]
    rw [hsum]; omega

theorem accumChunk_spec (k0 n : ℕ) (p : Phase) (a b : Fin 15) :
    (accumChunk k0 n).getD (pairIdx p a b) 0 =
      ∑ j ∈ Finset.Ico k0 (k0 + n),
        (evalSiteRow j).getD (rowIdx p a) 0 * (evalSiteRow j).getD (rowIdx p b) 0 := by
  have hz : zeroAcc.length = 585 := by exact List.length_replicate
  have h := (accumChunkAux_spec evalSiteRow evalSiteRow_length k0 n zeroAcc hz).2 p a b
  have h0 : zeroAcc.getD (pairIdx p a b) 0 = 0 := by
    unfold zeroAcc
    rw [List.getD_eq_getElem?_getD, List.getElem?_replicate, if_pos (pairIdx_lt_585 p a b), Option.getD_some]
  simpa only [accumChunk, h0, Nat.zero_add] using h

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.SiteSum
