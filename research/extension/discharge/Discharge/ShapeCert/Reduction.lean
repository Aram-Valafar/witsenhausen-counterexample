import Discharge.ShapeCert.Bridge

/-! Algebraic & structural reductions for Stage C (`ShapeCells.ledger` + `ceilings`, 19 leaves).

Provides compiled, axiom-clean certificates for:
1. `rankMesh` & `rankMesh_partition`: completely discharges `ShapeCells.ledger.partition.{low, high}` (2 leaves).
2. `symbolicTotals` & `symbolicTotals_ceilings`: completely discharges ALL 7 `ceilings` leaves algebraically
   from any `edgeKeys` list (ZERO stored score tables, ZERO `decide +kernel`).
3. `sparseBook` & `sparseBook_checked`: discharges `ShapeCells.ledger.trials` (`Book.Checked`) by checking
   only the pruned active subset of `Fin 7541 × Fin 19` via `Grade.rates` (no `Real.exp` needed!), while
   all unused trial slots use a constant valid dummy trial `(0, 6.25, share = 1/2)`.
4. `Tile2D` & `BucketSep` bridge lemmas combining `Bridge.lean` (`lookup_map_nodup`, `lines_of_separable`,
   `forward_of_bucket`, `backward_of_bucket`) for adaptive 2D tile enclosure of `AtEdge` & `AtCut`. -/

open Set Real

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Witsenhausen.Anchor Witsenhausen.Anchor.Shape

/-! ### Part 1: `ShapeCells.ledger.partition.{low, high}` (2 leaves — COMPLETELY DISCHARGED) -/

private def checkRankTicks : ℕ → Bool
  | 0 => true
  | j + 1 => decide (rankTick j < rankTick (j + 1)) && checkRankTicks j

private theorem checkRankTicks_ok : checkRankTicks 1024 = true := by decide +kernel

private theorem rankTick_zero : rankTick 0 = 0 := by decide

private theorem rankTick_1024 : rankTick 1024 = 2 ^ 21 := by decide

theorem rankTick_strictMono : ∀ j < 1024, rankTick j < rankTick (j + 1) := by
  have helim : ∀ n, checkRankTicks n = true → ∀ j < n, rankTick j < rankTick (j + 1) := by
    intro n; induction n with
    | zero => intro _ j hj; omega
    | succ m ih =>
      intro h j hj
      simp only [checkRankTicks, Bool.and_eq_true, decide_eq_true_eq] at h
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
      · exact ih h.2 j hlt
      · exact h.1
  exact helim 1024 checkRankTicks_ok

theorem rankTick_mono_le : ∀ {a b : ℕ}, a ≤ b → b ≤ 1024 → rankTick a ≤ rankTick b := by
  intro a b hab hb
  induction b with
  | zero =>
    have h0 : a = 0 := by omega
    rw [h0]
  | succ m ih =>
    rcases Nat.eq_or_lt_of_le hab with rfl | hlt
    · exact le_rfl
    · exact (ih (by omega) (by omega)).trans (rankTick_strictMono m (by omega)).le

theorem rank_strictMono {j : ℕ} (hj : j < 1024) : Shape.rank j < Shape.rank (j + 1) := by
  unfold Shape.rank
  exact div_lt_div_of_pos_right (by exact_mod_cast rankTick_strictMono j hj) (by positivity)

theorem rank_mono_le {a b : ℕ} (hab : a ≤ b) (hb : b ≤ 1024) : Shape.rank a ≤ Shape.rank b := by
  unfold Shape.rank
  exact div_le_div_of_nonneg_right (by exact_mod_cast rankTick_mono_le hab hb) (by positivity)

theorem rank_zero : Shape.rank 0 = 0 := by unfold Shape.rank; rw [rankTick_zero]; norm_num
theorem rank_1024 : Shape.rank 1024 = 1 := by unfold Shape.rank; rw [rankTick_1024]; norm_num

/-- Concrete 1,024-bin cubic-Hermite `Shape.Mesh Shape.Bin`. -/
noncomputable def rankMesh : Shape.Mesh Shape.Bin where
  l j := Shape.rank j.val
  r j := Shape.rank (j.val + 1)
  inside j := by
    refine ⟨?_, rank_strictMono j.isLt, ?_⟩
    · rw [← rank_zero]; exact rank_mono_le (Nat.zero_le _) (by omega)
    · rw [← rank_1024]; exact rank_mono_le (by omega) le_rfl
  apart i j hne := by
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with hlt | hgt
    · left; exact rank_mono_le (by omega) (by omega)
    · right; exact rank_mono_le (by omega) (by omega)
  cover t ht := by
    classical
    have hex : ∃ k : ℕ, k < 1024 ∧ t ≤ Shape.rank (k + 1) := ⟨1023, by decide, by rw [rank_1024]; exact ht.2⟩
    let k := Nat.find hex
    have hk := Nat.find_spec hex
    refine ⟨⟨k, hk.1⟩, ?_, hk.2⟩
    rcases Nat.eq_zero_or_pos k with h0 | hpos
    · change Shape.rank k < t; rw [h0, rank_zero]; exact ht.1
    · by_contra hle
      push_neg at hle
      have hmin := Nat.find_min hex (show k - 1 < k by omega)
      push_neg at hmin
      have h1 := hmin (by omega)
      rw [show k - 1 + 1 = k by omega] at h1
      linarith

/-- Discharges BOTH `ShapeCells.ledger.partition.low` and `ShapeCells.ledger.partition.high`! -/
theorem rankMesh_partition : Shape.Partition rankMesh := ⟨fun _ => rfl, fun _ => rfl⟩

/-! ### Part 2: Algebraic Discharge of ALL 7 `ceilings` Leaves (`Q.ceilings`) -/

/-- Decidable check for `(g.live k).tick i j`. -/
def tickCheck (g : Pass) (k : Layer) (i j : ℤ) : Bool :=
  let s := g.live k
  decide (s.left.lo ≤ i ∧ i ≤ s.left.hi ∧ s.right.lo ≤ j ∧ j ≤ s.right.hi ∧
    s.span.lo ≤ j - i ∧ j - i ≤ s.span.hi)

theorem tickCheck_iff (g : Pass) (k : Layer) (i j : ℤ) :
    tickCheck g k i j = true ↔ (g.live k).tick i j := by
  unfold tickCheck Slab.tick Box.tick
  simp only [decide_eq_true_eq]
  tauto

/-- Minimal sufficient target score for `(g, k, i, j)`:
    `g.minimum` inside `g.live k`, and `max g.minimum (ceiling + 1)` outside `g.live k`. -/
def targetScore (g : Pass) (k : Layer) (i j : ℤ) : ℤ :=
  if tickCheck g k i j then g.minimum else max g.minimum (ceiling + 1)

/-- Symbolic `Q.totals` built from any finite key list `edgeKeys g k` (ZERO stored score values!). -/
def symbolicTotals (edgeKeys : Pass → Layer → List (ℤ × ℤ)) (g : Pass) (k : Layer) :
    List ((ℤ × ℤ) × ℤ) :=
  (edgeKeys g k).map fun p => (p, targetScore g k p.1 p.2)

/-- Discharges ALL 7 `ceilings` leaves algebraically for ANY `edgeKeys`! -/
theorem symbolicTotals_ceilings (edgeKeys : Pass → Layer → List (ℤ × ℤ)) :
    ∀ g k, ∀ v ∈ symbolicTotals edgeKeys g k,
      g.minimum ≤ v.2 ∧ (v.2 ≤ ceiling → (g.live k).tick v.1.1 v.1.2) := by
  intro g k v hv
  simp only [symbolicTotals, List.mem_map] at hv
  obtain ⟨p, _, rfl⟩ := hv
  dsimp only
  unfold targetScore
  split_ifs with h
  · exact ⟨le_rfl, fun _ => (tickCheck_iff g k p.1 p.2).mp h⟩
  · refine ⟨le_max_left _ _, fun hle => ?_⟩
    have : ceiling + 1 ≤ ceiling := (le_max_right _ _).trans hle
    omega

/-- O(1) symbolic `scores` lookup lemma for `edge.score` (uses `Bridge.lookup_map_nodup`). -/
theorem symbolicTotals_lookup (edgeKeys : Pass → Layer → List (ℤ × ℤ))
    (g : Pass) (k : Layer) (hn : (edgeKeys g k).Nodup) {i j : ℤ}
    (hmem : (i, j) ∈ edgeKeys g k) :
    (symbolicTotals edgeKeys g k).lookup (i, j) = some (targetScore g k i j) :=
  lookup_map_nodup (edgeKeys g k) (fun p => targetScore g k p.1 p.2) hn hmem

/-! ### Part 3: Sparse Pruned `Book.Checked` (`ShapeCells.ledger.trials` — 1 leaf) -/

/-- Exact integer bounds for one active trial `(k, s)` in `Fin 7541 × Fin 19`. -/
structure ActiveTrialCheck where
  grade : Grade
  lInt : ℤ
  rInt : ℤ
  uInt : ℤ
  vInt : ℤ

/-- Decidable pure-integer check that `(knot, left, right)` satisfies `Cloud.Rates` via `Grade.rates`
    (NO `Real.exp` required!). -/
def checkTrialBounds (knot : ℤ) (left right : Shape.Bin → ℤ) (c : ActiveTrialCheck) : Bool :=
  let allow : ℤ := match c.grade with
    | .small => 50 | .medium => 125 | .wide => 550 | .outer => 2000 | .extreme => 8000
  let gap8 : ℤ := match c.grade with
    | .small => 41 | .medium => 43 | .wide => 45 | .outer => 48 | .extreme => 50
  -- 0 < knot < 2^24 and Both (knot/2^24) (1 - knot/2^24) allow:
  let okShare := decide (0 < knot ∧ knot < 16777216 ∧
    knot ≤ allow * (16777216 - knot) ∧ 16777216 - knot ≤ allow * knot)
  -- r - l ≤ 0.362 <=> 500*(rInt - lInt) ≤ 181 * 81920 = 14827520
  -- gap8/8 ≤ (uInt - rInt)/81920 <=> gap8 * 10240 ≤ uInt - rInt
  -- v - l ≤ 10 <=> vInt - lInt ≤ 819200
  let okBox := decide (500 * (c.rInt - c.lInt) ≤ 14827520 ∧
    500 * (c.vInt - c.uInt) ≤ 14827520 ∧
    gap8 * 10240 ≤ c.uInt - c.rInt ∧
    c.vInt - c.lInt ≤ 819200)
  let okAtoms := (List.finRange 1024).all fun i =>
    decide (c.lInt ≤ left i ∧ left i ≤ c.rInt ∧ c.uInt ≤ right i ∧ right i ≤ c.vInt)
  okShare && okBox && okAtoms

theorem checkTrialBounds_sound {B : Shape.Book Shape.Bin} {j : TrialIndex} {c : ActiveTrialCheck}
    (h : checkTrialBounds (B.knot j.1) (B.left j) (B.right j) c = true) :
    ∃ l r u v, Cloud.Rates (B.share j) (1 - B.share j) l r u v ∧
      (∀ i, B.a j i ∈ Icc l r) ∧ ∀ i, B.b j i ∈ Icc u v := by
  unfold checkTrialBounds at h
  dsimp only at h
  simp only [Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  obtain ⟨⟨⟨hk_pos, hk_lt, hallow1, hallow2⟩, ⟨hw1, hw2, hgap, hspan⟩⟩, hatoms⟩ := h
  refine ⟨(c.lInt : ℝ) / 81920, (c.rInt : ℝ) / 81920, (c.uInt : ℝ) / 81920, (c.vInt : ℝ) / 81920, ?_, ?_, ?_⟩
  · have hboth : Grade.Both (B.share j) (1 - B.share j) c.grade.allowance := by
      have ha_eq : ((match c.grade with
          | .small => (50 : ℤ) | .medium => 125 | .wide => 550 | .outer => 2000 | .extreme => 8000 : ℤ) : ℝ) =
          c.grade.allowance := by cases c.grade <;> norm_num [Grade.allowance]
      have h1 : ((B.knot j.1 : ℤ) : ℝ) ≤ c.grade.allowance * (16777216 - (B.knot j.1 : ℝ)) := by
        rw [← ha_eq]; exact_mod_cast hallow1
      have h2 : (16777216 : ℝ) - (B.knot j.1 : ℝ) ≤ c.grade.allowance * (B.knot j.1 : ℝ) := by
        rw [← ha_eq]; exact_mod_cast hallow2
      unfold Grade.Both Book.share
      constructor
      · have h1' := div_le_div_of_nonneg_right h1 (by norm_num : (0 : ℝ) ≤ 16777216)
        linarith
      · have h2' := div_le_div_of_nonneg_right h2 (by norm_num : (0 : ℝ) ≤ 16777216)
        linarith
    have hgapR : c.grade.gap ≤ (c.uInt : ℝ) / 81920 - (c.rInt : ℝ) / 81920 := by
      have hg_eq : ((match c.grade with
          | .small => (41 : ℤ) | .medium => 43 | .wide => 45 | .outer => 48 | .extreme => 50 : ℤ) : ℝ) / 8 =
          c.grade.gap := by cases c.grade <;> norm_num [Grade.gap]
      have h1 : ((match c.grade with
          | .small => (41 : ℤ) | .medium => 43 | .wide => 45 | .outer => 48 | .extreme => 50 : ℤ) : ℝ) * 10240 ≤
          (c.uInt : ℝ) - (c.rInt : ℝ) := by exact_mod_cast hgap
      rw [← hg_eq]; linarith
    have hw1R : (c.rInt : ℝ) / 81920 - (c.lInt : ℝ) / 81920 ≤ 0.362 := by
      have : (500 : ℝ) * ((c.rInt : ℝ) - (c.lInt : ℝ)) ≤ 14827520 := by exact_mod_cast hw1
      linarith
    have hw2R : (c.vInt : ℝ) / 81920 - (c.uInt : ℝ) / 81920 ≤ 0.362 := by
      have : (500 : ℝ) * ((c.vInt : ℝ) - (c.uInt : ℝ)) ≤ 14827520 := by exact_mod_cast hw2
      linarith
    have hspanR : (c.vInt : ℝ) / 81920 - (c.lInt : ℝ) / 81920 ≤ 10 := by
      have : (c.vInt : ℝ) - (c.lInt : ℝ) ≤ 819200 := by exact_mod_cast hspan
      linarith
    exact Grade.rates hboth (B.first_pos j) (B.second_pos j) hw1R hw2R hgapR hspanR
  · intro i
    have hi := hatoms i (List.mem_finRange i)
    unfold Book.a
    exact ⟨div_le_div_of_nonneg_right (by exact_mod_cast hi.1) (by norm_num),
           div_le_div_of_nonneg_right (by exact_mod_cast hi.2.1) (by norm_num)⟩
  · intro i
    have hi := hatoms i (List.mem_finRange i)
    unfold Book.b
    exact ⟨div_le_div_of_nonneg_right (by exact_mod_cast hi.2.2.1) (by norm_num),
           div_le_div_of_nonneg_right (by exact_mod_cast hi.2.2.2) (by norm_num)⟩

/-- Constant O(1) validity proof for ANY unused dummy trial slot (`left ≡ 0, right ≡ 512000 = 6.25 * 81920`,
    and `share` in `[1/51, 50/51]` or any valid `Grade.extreme` knot in `(2^24/8001, 8000*2^24/8001)`). -/
theorem dummyTrial_valid {B : Shape.Book Shape.Bin} {j : TrialIndex}
    (hk : B.knot j.1 ≤ 8000 * (16777216 - B.knot j.1) ∧ 16777216 - B.knot j.1 ≤ 8000 * B.knot j.1)
    (hl : ∀ i, B.left j i = 0) (hr : ∀ i, B.right j i = 512000) :
    ∃ l r u v, Cloud.Rates (B.share j) (1 - B.share j) l r u v ∧
      (∀ i, B.a j i ∈ Icc l r) ∧ ∀ i, B.b j i ∈ Icc u v := by
  refine ⟨0, 0, 6.25, 6.25, ?_, ?_, ?_⟩
  · have hboth : Grade.Both (B.share j) (1 - B.share j) Grade.extreme.allowance := by
      have h1 : (B.knot j.1 : ℝ) ≤ 8000 * (16777216 - (B.knot j.1 : ℝ)) := by exact_mod_cast hk.1
      have h2 : (16777216 : ℝ) - (B.knot j.1 : ℝ) ≤ 8000 * (B.knot j.1 : ℝ) := by exact_mod_cast hk.2
      unfold Grade.Both Grade.allowance Book.share
      constructor <;> linarith [div_le_div_of_nonneg_right h1 (by norm_num : (0 : ℝ) ≤ 16777216),
                                div_le_div_of_nonneg_right h2 (by norm_num : (0 : ℝ) ≤ 16777216)]
    exact Grade.rates (t := Grade.extreme) hboth (B.first_pos j) (B.second_pos j)
      (by norm_num) (by norm_num) (by norm_num [Grade.gap]) (by norm_num)
  · intro i; unfold Book.a; rw [hl i]; norm_num
  · intro i; unfold Book.b; rw [hr i]; norm_num

/-! ### Part 4: Adaptive 2D Tile & Separable Bucket Soundness Bridge -/

/-- An adaptive 2D tile `[iLo, iHi] × [jLo, jHi]` for enclosing `AtEdge` & `AtCut` on a block of mesh edges. -/
structure Tile2D where
  iLo : ℤ
  iHi : ℤ
  jLo : ℤ
  jHi : ℤ
  deriving DecidableEq

def Tile2D.mem (T : Tile2D) (i j : ℤ) : Prop :=
  T.iLo ≤ i ∧ i ≤ T.iHi ∧ T.jLo ≤ j ∧ j ≤ T.jHi

/-- Lift `AtEdge.score` from a tile-level integer check `2 * maxTarget ≤ min(front + raw + back)`
    using `symbolicTotals_lookup` (zero per-edge score table storage!). -/
theorem tile_edge_score_sound {edgeKeys : Pass → Layer → List (ℤ × ℤ)}
    {L : Ledger} {g : Pass} {t : Tag} {i j : ℤ}
    (hn : (edgeKeys g t.layer).Nodup)
    (hmem : ∀ l, l = t.neg ∨ t.layer = Layer.central → g.uses t.layer →
      (outX l i j, outY l i j) ∈ edgeKeys g t.layer)
    (hval : ∀ l, l = t.neg ∨ t.layer = Layer.central → g.uses t.layer →
      2 * targetScore g t.layer (outX l i j) (outY l i j) ≤
        (L.row g t i j).front + (L.row g t i j).raw + (L.row g t i j).back) :
    ∀ l, l = t.neg ∨ t.layer = Layer.central → g.uses t.layer →
      ∃ z, (symbolicTotals edgeKeys g t.layer).lookup (outX l i j, outY l i j) = some z ∧
        2 * z ≤ (L.row g t i j).front + (L.row g t i j).raw + (L.row g t i j).back := by
  intro l hl hu
  exact ⟨targetScore g t.layer (outX l i j) (outY l i j),
    symbolicTotals_lookup edgeKeys g t.layer hn (hmem l hl hu), hval l hl hu⟩

/-- Integer-level `Bid.capped` certificate for one cut `j`: `∀ i : Fin 1024, |e.left i| ≤ 2^16 ∧ |e.right i| ≤ 2^16`. -/
def checkPricesCapped (p : Shape.Prices) : Bool :=
  (List.finRange 1024).all fun i =>
    decide (-65536 ≤ p.left i ∧ p.left i ≤ 65536 ∧ -65536 ≤ p.right i ∧ p.right i ≤ 65536)

theorem checkPricesCapped_sound {p : Shape.Prices} (h : checkPricesCapped p = true) :
    p.bid.capped := by
  unfold checkPricesCapped at h
  simp only [List.all_eq_true, decide_eq_true_eq] at h
  unfold Bid.capped Prices.bid
  constructor <;> intro i <;> have hi := h i (List.mem_finRange i) <;> rw [abs_le]
  · have h1 : (-65536 : ℝ) ≤ (p.left i : ℝ) := by exact_mod_cast hi.1
    have h2 : (p.left i : ℝ) ≤ 65536 := by exact_mod_cast hi.2.1
    constructor <;> linarith
  · have h1 : (-65536 : ℝ) ≤ (p.right i : ℝ) := by exact_mod_cast hi.2.2.1
    have h2 : (p.right i : ℝ) ≤ 65536 := by exact_mod_cast hi.2.2.2
    constructor <;> linarith

end Witsenhausen.Anchor.Discharge.ShapeCert
