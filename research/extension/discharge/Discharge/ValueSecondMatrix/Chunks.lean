import Discharge.ValueSecondMatrix.SiteSum

/-! Kernel receipts for consecutive, half-open intervals of sites. Joining two
receipts enforces an exact common endpoint and addition of the 585 totals. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Chunks

open SiteSum SiteEval

structure Valid (lo hi : ℕ) (values : List ℕ) : Prop where
  order : lo ≤ hi
  size : values.length = 585
  safe : ∀ k, lo ≤ k → k < hi → safeSite k = true
  total : ∀ (p : Phase) (a b : Fin 15),
    values.getD (pairIdx p a b) 0 =
      ∑ k ∈ Finset.Ico lo hi,
        (evalSiteRow k).getD (rowIdx p a) 0 * (evalSiteRow k).getD (rowIdx p b) 0

theorem checked (lo n : ℕ) (values : List ℕ)
    (h : (accumChunk lo n, (List.range' lo n).all safeSite) = (values, true)) :
    Valid lo (lo + n) values := by
  obtain ⟨hv, hs⟩ := Prod.mk.inj h
  subst values
  have hz : zeroAcc.length = 585 := List.length_replicate
  refine ⟨by omega, (accumChunkAux_spec evalSiteRow evalSiteRow_length lo n zeroAcc hz).1,
    ?_, accumChunk_spec lo n⟩
  intro k hk hk'
  exact List.all_eq_true.mp hs _ (List.mem_range'.mpr ⟨k - lo, by omega, by omega⟩)

theorem Valid.join {lo mid hi : ℕ} {u v : List ℕ} (left : Valid lo mid u)
    (right : Valid mid hi v) : Valid lo hi (List.zipWith Nat.add u v) := by
  have hsize : (List.zipWith Nat.add u v).length = 585 := by
    simp only [List.length_zipWith, left.size, right.size, min_self]
  refine ⟨left.order.trans right.order, hsize, ?_, ?_⟩
  · intro k hk hk'
    rcases lt_or_ge k mid with h | h
    · exact left.safe k hk h
    · exact right.safe k h hk'
  · intro p a b
    have hk := pairIdx_lt_585 p a b
    rw [← Finset.sum_Ico_consecutive _ left.order right.order, ← left.total, ← right.total]
    simp only [List.getD_eq_getElem?_getD, List.getElem?_zipWith]
    rw [List.getElem?_eq_getElem (show pairIdx p a b < u.length by rw [left.size]; exact hk),
      List.getElem?_eq_getElem (show pairIdx p a b < v.length by rw [right.size]; exact hk)]
    rfl

theorem Valid.sum_eq {lo hi : ℕ} {u v : List ℕ} (h : Valid lo hi u) (he : u = v) :
    Valid lo hi v := he ▸ h

open Lean Elab Command in
/-- Materialize totals and emit a kernel proof for each block. The generator
does not furnish any evidence for a value it computes. -/
def buildShard (lo count stride : ℕ) : CommandElabM Unit := do
  if stride == 0 || count == 0 then throwError "empty site shard"
  let mut totals := zeroAcc
  let mut proof : Option (TSyntax `term) := none
  for i in [:(count + stride - 1) / stride] do
    let offset := stride * i
    let k := lo + offset
    let n := min stride (count - offset)
    let name := mkIdent (.mkSimple s!"block{offset}")
    let cert := mkIdent (.mkSimple s!"cert{offset}")
    let v := accumChunk k n
    let words : Array (TSyntax `term) := v.toArray.map quote
    elabCommand (← `(def $name : List ℕ := [$[$words],*]))
    elabCommand (← `(theorem $cert : Valid $(quote k) $(quote (k+n)) $name :=
      checked $(quote k) $(quote n) $name (by decide +kernel)))
    totals := List.zipWith Nat.add totals v
    proof ← match proof with
      | none => pure (some (← `($cert)))
      | some h => pure (some (← `(Valid.join $h $cert)))
  let some h := proof | throwError "no site blocks"
  let words : Array (TSyntax `term) := totals.toArray.map quote
  let name := mkIdent `totals
  elabCommand (← `(def $name : List ℕ := [$[$words],*]))
  elabCommand (← `(theorem $(mkIdent `valid) : Valid $(quote lo) $(quote (lo+count)) $name :=
    Valid.sum_eq $h (by decide +kernel)))

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Chunks
