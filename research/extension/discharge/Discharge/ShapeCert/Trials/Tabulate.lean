import Discharge.ShapeCert.Trials.Blend

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

open Shape Fields

/-- All captured bracket widths are powers of two. Validation only needs
the two actual neighbors returned by the frozen binary search. -/
structure Span where
    left : Knot
    right : Knot
    tick : ℕ

namespace Span

def width (s : Span) := s.right.tick - s.left.tick
def target (s : Span) := min s.tick s.right.tick
def shift (s : Span) := Nat.log2 s.width

def checked (s : Span) : Bool :=
    decide (s.left.tick ≤ s.target ∧ s.width = 2 ^ s.shift ∧ s.shift ≤ 8)

def source (k : Knot) (side : Bool) := if side then k.bidA else k.bidB

def packed (s : Span) (side : Bool) :=
    Fields.clip (blend (source s.left side) (source s.right side) (s.right.tick - s.target)
        (s.target - s.left.tick) s.shift)

end Span

noncomputable def span (t : ℕ) : Span :=
    let (a,b) := capture.bracket t 12 0 3770
    ⟨a,b,t⟩

noncomputable def needed (j : ℤ) : Bool := (span j.natAbs).checked

theorem packed_at {t : ℕ} (h : (span t).checked = true) (side : Bool) (i : Bin) :
        (field ((span t).packed side) i.val : ℤ) = capture.interpolate t side i + 65536 := by
    unfold span Capture.interpolate at *
    generalize capture.bracket t 12 0 3770 = p at *
    obtain ⟨left, right⟩ := p
    let s := Span.mk left right t
    change s.checked = true at h
    rw [Span.checked, decide_eq_true_eq] at h
    obtain ⟨l, e, hk⟩ := h
    have u : s.target ≤ s.right.tick := min_le_right _ _
    have eq : s.right.tick - s.target + (s.target - s.left.tick) = 2 ^ s.shift := by
        rw [← e, Span.width]
        omega
    have f := clipped (Span.source s.left side) (Span.source s.right side) eq hk i.isLt
    rw [← e] at f
    exact f

def Word (x : ℕ) (v : Bin → ℤ) : Prop :=
    ∀ i : Bin, (field x i.val : ℤ) = v i + 65536 ∧ v i ≤ 65536

def negate (x : ℕ) := minus (fill 76 1024 131072) (widen 76 x true)

theorem Word.negate {x : ℕ} {v : Bin → ℤ} (h : Word x v) : Word (Debit.negate x) (turn v) := by
    have wide (i : Bin) :
            (slot 76 (widen 76 x true) i.val : ℤ) = v i.rev + 65536 := by
        rw [widen_at true (by decide) i.isLt]
        rw [show dest true 1024 i.val = i.rev.val by simp [dest, Fin.val_rev]]
        exact (h i.rev).1
    have b (j : ℕ) (hj : j < 1024) :
            slot 76 (widen 76 x true) j ≤ slot 76 (fill 76 1024 131072) j := by
        rw [slot_fill (by decide) (by decide) hj]
        have u := wide ⟨j,hj⟩
        dsimp only at u
        have t := (h (Fin.rev ⟨j,hj⟩)).2
        omega
    intro i
    change (slot 76 (Debit.negate x) i.val : ℤ) = _ ∧ _
    rw [Debit.negate, slot_minus b i.isLt, slot_fill (by decide) (by decide) i.isLt]
    have u := wide i
    have t := (h i.rev).2
    unfold turn
    omega

def readWord (x : ℕ) :=
    let v := widen 76 x true
    PriceData.mk (weight x 12) v (↑(inner packedWeights v) - 2 ^ 37)

theorem Word.read {x : ℕ} {v : Bin → ℤ} (h : Word x v) : (readWord x).Valid v := by
    apply fromFields _ rfl
    have b (i : Bin) : field x i.val < 2 ^ 18 := by
        have u := h i
        omega
    have e (i : Bin) : (field (readWord x).weighted i.val : ℤ) = binSize i * (v i + 65536) := by
        rw [← (h i).1]
        exact field_weight (v := fun j => field x j.val) (fun _ => rfl) b i
    have w (i : Bin) : (field (readWord x).reverse (1023-i.val) : ℤ) = v i + 65536 := by
        change (slot 76 (widen 76 x true) (1023-i.val) : ℤ) = _
        rw [widen_at true (by decide) (by omega)]
        have eq : dest true 1024 (1023-i.val) = i.val := Nat.sub_sub_self (by omega)
        rw [eq]
        exact (h i).1
    apply Blocks.check_intro
    intro j _ _
    let i := Blocks.index j
    change matchPrice (readWord x) v i = true
    rw [matchPrice]
    exact decide_eq_true ⟨e i, w i, by have t := (h i).2; omega⟩


noncomputable def table (j : ℤ) : Table :=
    let s := span j.natAbs
    let l := if j ≤ 0 then negate (s.packed false) else s.packed true
    let r := if j < 0 then negate (s.packed true) else s.packed false
    ⟨capture.impulse j.natAbs, readWord l, readWord r⟩

theorem valid (j : ℤ) (h : needed j = true) : (table j).Valid j := by
    have word (side : Bool) : Word ((span j.natAbs).packed side)
            (capture.interpolate j.natAbs side) := by
        intro i
        exact ⟨packed_at h side i, (capture.interpolate_range _ _ _).2⟩
    refine ⟨rfl, ?_, ?_⟩
    · by_cases a : j ≤ 0
      · simp only [table, Capture.price, if_pos a]
        exact (word false).negate.read
      simp only [table, Capture.price, if_neg a]
      exact (word true).read
    by_cases a : j < 0
    · simp only [table, Capture.price, if_pos a]
      exact (word true).negate.read
    simp only [table, Capture.price, if_neg a]
    exact (word false).read

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit