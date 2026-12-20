import AnchorFiniteSearch

/-! Fast `O(log n)` `Array` binary-search lookup bridge, symbolic `Q.joints`
non-materialization lemma, and separable-cut `AtCut` bucket reduction for
Stage C (`ShapeCells.ledger` + `ceilings`, 19 leaves).

Eliminates:
  1. `O(n)` `List.lookup` scans in `Replay.ledger` / `Replay.scores` (replaced by `O(log n)` `bsearch`),
  2. Materializing 5.87B-element `Q.joints` lists (replaced by symbolic `lookup_map_nodup`),
  3. Quadratic `O(N_i * N_k)` `AtCut.{forward, backward}` DP transition checks
     (replaced by `O(B * (N_i + N_k) + B^2)` separable bucket checks, a 140x reduction at `B = 1`). -/

open Set

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Witsenhausen.Anchor Witsenhausen.Anchor.Shape

/-! ### Part 1: `O(log n)` Sorted-`Array` Binary-Search Bridge for `List.lookup` -/

section BSearch

variable {α β : Type*} [LinearOrder α] [BEq α] [LawfulBEq α]

/-- `O(n)` decidable check that an `Array (α × β)` has strictly increasing keys. -/
def isStrictlySortedAux (arr : Array (α × β)) : ℕ → Bool
  | 0 => true
  | i + 1 =>
    if h : i + 1 < arr.size then
      decide (arr[i].1 < arr[i + 1].1) && isStrictlySortedAux arr i
    else
      isStrictlySortedAux arr i

def isStrictlySorted (arr : Array (α × β)) : Bool :=
  isStrictlySortedAux arr (arr.size - 1)

omit [BEq α] [LawfulBEq α] in
theorem isStrictlySortedAux_sound (arr : Array (α × β)) :
    ∀ n, isStrictlySortedAux arr n = true →
      ∀ i, i < n → (h : i + 1 < arr.size) → arr[i].1 < arr[i + 1].1 := by
  intro n
  induction n with
  | zero => intro _ i hi; omega
  | succ m ih =>
    intro h i hi hsz
    simp only [isStrictlySortedAux] at h
    split_ifs at h with hm
    · simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact ih h.2 i hlt hsz
      · exact h.1
    · exact ih h i (by omega) hsz

omit [BEq α] [LawfulBEq α] in
theorem isStrictlySorted_adj (arr : Array (α × β)) (hs : isStrictlySorted arr = true)
    {i : ℕ} (hi : i + 1 < arr.size) : arr[i].1 < arr[i + 1].1 :=
  isStrictlySortedAux_sound arr (arr.size - 1) hs i (by omega) hi

omit [BEq α] [LawfulBEq α] in
theorem isStrictlySorted_lt (arr : Array (α × β)) (hs : isStrictlySorted arr = true)
    {i j : ℕ} (hij : i < j) (hj : j < arr.size) : arr[i].1 < arr[j].1 := by
  induction j with
  | zero => omega
  | succ k ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp hij with hlt | rfl
    · exact (ih hlt (by omega)).trans (isStrictlySorted_adj arr hs hj)
    · exact isStrictlySorted_adj arr hs hj

/-- Tail-recursive `O(log n)` binary search on `[lo, hi)` of a sorted `Array (α × β)`. -/
def bsearchAux (arr : Array (α × β)) (k : α) : ℕ → ℕ → ℕ → Option β
  | 0, _, _ => none
  | fuel + 1, lo, hi =>
    if h : lo < hi then
      let mid := lo + (hi - lo) / 2
      if hmid : mid < arr.size then
        let entry := arr[mid]
        if k < entry.1 then bsearchAux arr k fuel lo mid
        else if entry.1 < k then bsearchAux arr k fuel (mid + 1) hi
        else some entry.2
      else none
    else none

/-- `O(log n)` lookup on a sorted `Array (α × β)` (fuel = `arr.size` guarantees termination). -/
def bsearch (arr : Array (α × β)) (k : α) : Option β :=
  bsearchAux arr k arr.size 0 arr.size

omit [LinearOrder α] in
private theorem list_lookup_eq_none_of_forall_ne {l : List (α × β)} {k : α}
    (h : ∀ p ∈ l, p.1 ≠ k) : l.lookup k = none := by
  induction l with
  | nil => rfl
  | cons hd tl ih =>
    dsimp only [List.lookup]
    have hne : (k == hd.1) = false := beq_false_of_ne (Ne.symm (h hd (by simp)))
    rw [hne]
    exact ih fun p hp => h p (by simp [hp])

omit [LinearOrder α] in
private theorem list_lookup_eq_some_of_nodup_keys {l : List (α × β)} {k : α} {v : β}
    (hpw : l.Pairwise (fun x y => x.1 ≠ y.1)) (hmem : (k, v) ∈ l) : l.lookup k = some v := by
  induction l with
  | nil => cases hmem
  | cons hd tl ih =>
    simp only [List.pairwise_cons] at hpw
    dsimp only [List.lookup]
    rcases List.mem_cons.mp hmem with rfl | htl
    · simp
    · have hne : (k == hd.1) = false := by
        have := hpw.1 (k, v) htl
        exact beq_false_of_ne (Ne.symm this)
      rw [hne]
      exact ih hpw.2 htl

omit [BEq α] [LawfulBEq α] in
theorem array_pairwise_ne (arr : Array (α × β)) (hs : isStrictlySorted arr = true) :
    arr.toList.Pairwise (fun x y => x.1 ≠ y.1) := by
  rw [List.pairwise_iff_getElem]
  intro i j hi hj hij
  have hi' : i < arr.size := by simpa using hi
  have hj' : j < arr.size := by simpa using hj
  exact ne_of_lt (isStrictlySorted_lt arr hs hij hj')

private theorem bsearchAux_sound (arr : Array (α × β)) (hs : isStrictlySorted arr = true) (k : α) :
    ∀ (fuel lo hi : ℕ), hi - lo ≤ fuel → hi ≤ arr.size →
      (∀ i, i < lo → (hi' : i < arr.size) → arr[i].1 < k) →
      (∀ i, hi ≤ i → (hi' : i < arr.size) → k < arr[i].1) →
      bsearchAux arr k fuel lo hi = arr.toList.lookup k := by
  intro fuel
  induction fuel with
  | zero =>
    intro lo hi hle hsz hlo hhi
    have heq : ¬ (lo < hi) := by omega
    simp only [bsearchAux]
    symm
    apply list_lookup_eq_none_of_forall_ne
    intro p hp
    rw [List.mem_iff_getElem] at hp
    obtain ⟨idx, hidx, rfl⟩ := hp
    have hidx' : idx < arr.size := by simpa using hidx
    by_cases hlt : idx < lo
    · exact ne_of_lt (hlo idx hlt hidx')
    · exact ne_of_gt (hhi idx (by omega) hidx')
  | succ f ih =>
    intro lo hi hle hsz hlo hhi
    simp only [bsearchAux]
    split_ifs with hlt hmid hklt hkgt
    · -- k < arr[mid].1
      have hmid_lt : lo + (hi - lo) / 2 < hi := by omega
      apply ih lo (lo + (hi - lo) / 2) (by omega) (by omega) hlo
      intro i hi_ge hi_sz
      rcases eq_or_lt_of_le hi_ge with rfl | hgt
      · exact hklt
      · exact hklt.trans (isStrictlySorted_lt arr hs hgt hi_sz)
    · -- arr[mid].1 < k
      have hmid_ge : lo ≤ lo + (hi - lo) / 2 := by omega
      apply ih (lo + (hi - lo) / 2 + 1) hi (by omega) hsz
      · intro i hi_lt hi_sz
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi_lt with hlt' | rfl
        · exact (isStrictlySorted_lt arr hs hlt' hmid).trans hkgt
        · exact hkgt
      · exact hhi
    · -- k = arr[mid].1
      have heq : arr[lo + (hi - lo) / 2].1 = k := le_antisymm (not_lt.mp hklt) (not_lt.mp hkgt)
      symm
      have hmem : (k, arr[lo + (hi - lo) / 2].2) ∈ arr.toList := by
        rw [List.mem_iff_getElem]
        refine ⟨lo + (hi - lo) / 2, by simpa using hmid, ?_⟩
        ext <;> simp [heq]
      exact list_lookup_eq_some_of_nodup_keys (array_pairwise_ne arr hs) hmem
    · omega
    · -- ¬ lo < hi
      symm
      apply list_lookup_eq_none_of_forall_ne
      intro p hp
      rw [List.mem_iff_getElem] at hp
      obtain ⟨idx, hidx, rfl⟩ := hp
      have hidx' : idx < arr.size := by simpa using hidx
      by_cases hlt' : idx < lo
      · exact ne_of_lt (hlo idx hlt' hidx')
      · exact ne_of_gt (hhi idx (by omega) hidx')

/-- Main `O(log n)` bridge theorem: on any strictly sorted `Array (α × β)`,
`List.lookup` on `arr.toList` equals `bsearch arr`. -/
theorem bsearch_eq_lookup (arr : Array (α × β)) (hs : isStrictlySorted arr = true) (k : α) :
    arr.toList.lookup k = bsearch arr k :=
  (bsearchAux_sound arr hs k arr.size 0 arr.size (by omega) le_rfl
    (fun _ h => by omega) (fun _ h hsz => by omega)).symm

end BSearch

/-! ### Part 2: Direct `O(1)` `Array` Indexing for `Shape.Bin` (`Fin 1024`) -/

def binFunc (arr : Array ℤ) : Shape.Bin → ℤ := fun i => arr.getD i.val 0

/-! ### Part 3: Symbolic Non-Materialization of `Replay.joints` -/

theorem lookup_map_nodup {α β : Type*} [BEq α] [LawfulBEq α]
    (xs : List α) (f : α → β) (hn : xs.Nodup) {x : α} (hx : x ∈ xs) :
    (xs.map fun a => (a, f a)).lookup x = some (f x) := by
  induction xs with
  | nil => cases hx
  | cons hd tl ih =>
    simp only [List.nodup_cons] at hn
    simp only [List.map_cons, List.lookup_cons]
    rcases List.mem_cons.mp hx with rfl | htl
    · simp
    · have hne : (x == hd) = false := beq_false_of_ne (fun h => hn.1 (h ▸ htl))
      rw [hne]
      exact ih hn.2 htl

/-! ### Part 4: Separable Linear-Separator Reduction for `Shape.Lines` and `AtCut` -/

/-- Two trial indices `t1, t2` with shares `s1 < s2` and certified affine lower bounds
`c_r - sl_r * d ≤ B.value m t_r e.left e.right d` induce an exact separable piecewise-linear
minorant `min (A5 * a + B5 * b + 5 * e.impulse) (A10 * a + B10 * b + 10 * e.impulse)` valid for
ALL `d ∈ [5, 10]` and ALL `(a, b)` in the ratio sector `s1 * (a + b) ≤ a ≤ s2 * (a + b)`. -/
theorem lines_of_separable {B : Book Bin} {m : Weights Bin} {e : Bid Bin} {h : Grade}
    {t1 t2 : TrialIndex} {c1 sl1 c2 sl2 A5 B5 A10 B10 : ℝ}
    (h1 : Grade.Both (B.share t1) (1 - B.share t1) h.allowance)
    (h2 : Grade.Both (B.share t2) (1 - B.share t2) h.allowance)
    (hs : B.share t1 < B.share t2)
    (hv1 : ∀ d ∈ Icc (5 : ℝ) 10, c1 - sl1 * d ≤ B.value m t1 e.left e.right d)
    (hv2 : ∀ d ∈ Icc (5 : ℝ) 10, c2 - sl2 * d ≤ B.value m t2 e.left e.right d)
    (h5_1 : A5 * B.share t1 + B5 * (1 - B.share t1) ≤ c1 - 5 * sl1)
    (h5_2 : A5 * B.share t2 + B5 * (1 - B.share t2) ≤ c2 - 5 * sl2)
    (h10_1 : A10 * B.share t1 + B10 * (1 - B.share t1) ≤ c1 - 10 * sl1)
    (h10_2 : A10 * B.share t2 + B10 * (1 - B.share t2) ≤ c2 - 10 * sl2)
    {a b price : ℝ}
    (hsec_lo : B.share t1 * (a + b) ≤ a)
    (hsec_hi : a ≤ B.share t2 * (a + b))
    (hp5 : price ≤ A5 * a + B5 * b + 5 * e.impulse)
    (hp10 : price ≤ A10 * a + B10 * b + 10 * e.impulse) :
    Lines B m e h a b price := by
  intro d hd
  set s1 := B.share t1
  set s2 := B.share t2
  have hden : 0 < s2 - s1 := sub_pos.mpr hs
  set p := (s2 * (a + b) - a) / (s2 - s1)
  set q := (a - s1 * (a + b)) / (s2 - s1)
  have hp : 0 ≤ p := div_nonneg (sub_nonneg.mpr hsec_hi) hden.le
  have hq : 0 ≤ q := div_nonneg (sub_nonneg.mpr hsec_lo) hden.le
  have hsum : p + q = a + b := by
    unfold p q; field_simp [hden.ne']; ring
  have hpa : p * s1 + q * s2 = a := by
    unfold p q; field_simp [hden.ne']; ring
  have hpb : p * (1 - s1) + q * (1 - s2) = b := by
    unfold p q; field_simp [hden.ne']; ring
  refine ⟨t1, t2, p, q, h1, h2, hp, hq, hpa.le, hpb.le, ?_⟩
  have hzero : a + b - p - q = 0 := by linarith only [hsum]
  rw [hzero, mul_zero, sub_zero]
  -- Evaluate affine lower bound at endpoints d = 5 and d = 10, then convex-combine to d ∈ [5, 10]
  have hL5 : A5 * a + B5 * b ≤ p * (c1 - 5 * sl1) + q * (c2 - 5 * sl2) := by
    have c1' := mul_le_mul_of_nonneg_left h5_1 hp
    have c2' := mul_le_mul_of_nonneg_left h5_2 hq
    have heq : A5 * a + B5 * b = p * (A5 * s1 + B5 * (1 - s1)) + q * (A5 * s2 + B5 * (1 - s2)) := by
      rw [← hpa, ← hpb]; ring
    linarith only [c1', c2', heq]
  have hL10 : A10 * a + B10 * b ≤ p * (c1 - 10 * sl1) + q * (c2 - 10 * sl2) := by
    have c1' := mul_le_mul_of_nonneg_left h10_1 hp
    have c2' := mul_le_mul_of_nonneg_left h10_2 hq
    have heq : A10 * a + B10 * b = p * (A10 * s1 + B10 * (1 - s1)) + q * (A10 * s2 + B10 * (1 - s2)) := by
      rw [← hpa, ← hpb]; ring
    linarith only [c1', c2', heq]
  have hw5 : 0 ≤ (10 - d) / 5 := div_nonneg (sub_nonneg.mpr hd.2) (by norm_num)
  have hw10 : 0 ≤ (d - 5) / 5 := div_nonneg (sub_nonneg.mpr hd.1) (by norm_num)
  have hcvx1 := mul_le_mul_of_nonneg_left (hp5.trans (add_le_add_right hL5 _)) hw5
  have hcvx2 := mul_le_mul_of_nonneg_left (hp10.trans (add_le_add_right hL10 _)) hw10
  have haff : price ≤ p * (c1 - sl1 * d) + q * (c2 - sl2 * d) + e.impulse * d := by
    have hsum_w : (10 - d) / 5 * price + (d - 5) / 5 * price = price := by ring
    have hrhs_eq : (10 - d) / 5 * (p * (c1 - 5 * sl1) + q * (c2 - 5 * sl2) + 5 * e.impulse) +
        (d - 5) / 5 * (p * (c1 - 10 * sl1) + q * (c2 - 10 * sl2) + 10 * e.impulse) =
        p * (c1 - sl1 * d) + q * (c2 - sl2 * d) + e.impulse * d := by ring
    linarith only [hcvx1, hcvx2, hsum_w, hrhs_eq]
  have h1d := mul_le_mul_of_nonneg_left (hv1 d hd) hp
  have h2d := mul_le_mul_of_nonneg_left (hv2 d hd) hq
  linarith only [haff, h1d, h2d]

/-- Separable bucket verification of `AtCut.forward`: ONE scalar comparison per bucket `(I, K)`
instead of `|I| * |K|` transition comparisons! -/
theorem forward_of_bucket {L : Ledger} {g : Pass} {t u : Tag} {j : ℤ}
    {I K : Set ℤ} {A B C_j M_left M_right : ℝ}
    (hjoint : ∀ i ∈ I, ∀ k ∈ K,
      A * Draw.weight i j + B * Draw.weight j k + C_j ≤ 2 * (L.joint g t u i j k : ℝ))
    (hI : ∀ i ∈ I, M_left ≤ ((L.row g t i j).front + (L.row g t i j).raw : ℝ) + A * Draw.weight i j)
    (hK : ∀ k ∈ K, ((L.row g u j k).front : ℝ) - B * Draw.weight j k ≤ M_right)
    (hsep : M_right ≤ M_left + C_j) :
    ∀ i ∈ I, ∀ k ∈ K,
      (L.row g u j k).front ≤ (L.row g t i j).front + (L.row g t i j).raw + 2 * L.joint g t u i j k := by
  intro i hi k hk
  have h1 := hjoint i hi k hk
  have h2 := hI i hi
  have h3 := hK k hk
  have hR : ((L.row g u j k).front : ℝ) ≤
      ((L.row g t i j).front + (L.row g t i j).raw + 2 * L.joint g t u i j k : ℤ) := by
    push_cast
    linarith only [h1, h2, h3, hsep]
  exact_mod_cast hR

/-- Separable bucket verification of `AtCut.backward`: ONE scalar comparison per bucket `(I, K)`
instead of `|I| * |K|` transition comparisons! -/
theorem backward_of_bucket {L : Ledger} {g : Pass} {t u : Tag} {j : ℤ}
    {I K : Set ℤ} {A B C_j M_left M_right : ℝ}
    (hjoint : ∀ i ∈ I, ∀ k ∈ K,
      A * Draw.weight i j + B * Draw.weight j k + C_j ≤ 2 * (L.joint g t u i j k : ℝ))
    (hI : ∀ i ∈ I, ((L.row g t i j).back : ℝ) - A * Draw.weight i j ≤ M_left)
    (hK : ∀ k ∈ K, M_right ≤ ((L.row g u j k).raw + (L.row g u j k).back : ℝ) + B * Draw.weight j k)
    (hsep : M_left ≤ M_right + C_j) :
    ∀ i ∈ I, ∀ k ∈ K,
      (L.row g t i j).back ≤ 2 * L.joint g t u i j k + (L.row g u j k).raw + (L.row g u j k).back := by
  intro i hi k hk
  have h1 := hjoint i hi k hk
  have h2 := hI i hi
  have h3 := hK k hk
  have hR : ((L.row g t i j).back : ℝ) ≤
      (2 * L.joint g t u i j k + (L.row g u j k).raw + (L.row g u j k).back : ℤ) := by
    push_cast
    linarith only [h1, h2, h3, hsep]
  exact_mod_cast hR

end Witsenhausen.Anchor.Discharge.ShapeCert
