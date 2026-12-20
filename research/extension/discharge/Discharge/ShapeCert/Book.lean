import Discharge.ShapeCert.Packing
import Discharge.ShapeCert.Replay

/-! Exact reflection and decompression of the trial book. The two profiles
at a knot share the same 19 rounded translations. For each rank, the
translation contributes a carry on an initial segment of the thresholds.
This yields a uniform width bound independent of the encoded actions. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Set Shape

def Knot.shift (k : Knot) (j : Fin 19) := (k.shifts >>> (21 * j.val)) % 2097152

def Knot.anchor (k : Knot) (left : Bool) (j : Fin 19) : ℕ :=
    (if left then k.lowA else k.lowB) + k.shift j % 65536

def Knot.magnitude (k : Knot) (left : Bool) (j : Fin 19) (i : Bin) : ℕ :=
    let profile := if left then k.profileA else k.profileB
    let u := (profile >>> (19 * i.val)) % 524288
    k.anchor left j + u / 20 + (if k.shift j / 65536 < u % 20 then 1 else 0)

theorem Knot.magnitude_range (k : Knot) (left : Bool) (j : Fin 19) (i : Bin) :
        k.anchor left j ≤ k.magnitude left j i ∧
        k.magnitude left j i ≤ k.anchor left j + 26215 := by
    unfold magnitude
    dsimp only
    split_ifs <;> omega

namespace Capture

variable (d : Capture)

def index (i : Fin 7541) : Fin 3771 :=
    ⟨if i.val < 3770 then 3770 - i.val else i.val - 3770, by split <;> omega⟩

def row (i : Fin 7541) : Knot := d.rows[(index i).val]'(by rw [d.count]; exact (index i).isLt)

theorem check_row (i : Fin 7541) : (d.row i).check = true :=
    List.all_eq_true.mp d.valid _ (List.getElem_mem _)

def share (i : Fin 7541) : ℤ :=
    if i.val < 3770 then 16777216 - (d.row i).share else (d.row i).share

def side (j : TrialIndex) (left : Bool) : Bool :=
    if j.1.val < 3770 then !left else left

def atom (j : TrialIndex) (left : Bool) (i : Bin) : ℤ :=
    (d.row j.1).magnitude (side j left) j.2 (if j.1.val < 3770 then Fin.rev i else i)

def base (j : TrialIndex) (left : Bool) : ℤ := (d.row j.1).anchor (side j left) j.2

theorem atom_range (j : TrialIndex) (l : Bool) (i : Bin) :
        d.base j l ≤ d.atom j l i ∧ d.atom j l i ≤ d.base j l + 26215 := by
    unfold base atom
    exact_mod_cast (d.row j.1).magnitude_range (side j l) j.2
        (if j.1.val < 3770 then Fin.rev i else i)

theorem base_bounds (j : TrialIndex) (l : Bool) :
        ((d.row j.1).low : ℤ) ≤ d.base j l ∧ d.base j l ≤ 375535 := by
    have hc := d.check_row j.1
    simp only [Knot.check, decide_eq_true_eq] at hc
    unfold base Knot.anchor
    split <;> omega

def book : Book Bin where
    knot := d.share
    proper i := by
        have hc := d.check_row i
        simp only [Knot.check, decide_eq_true_eq] at hc
        unfold share
        norm_num
        split <;> omega
    left j i := -d.atom j true i
    right j i := d.atom j false i

theorem balanced : d.book.share (3770, 0) = 1 / 2 := by
    have h : (d.row 3770).share = 8388608 := by
        have he := d.center
        rw [List.head_eq_getElem] at he
        exact he
    change (d.share 3770 : ℝ) / 2 ^ 24 = _
    rw [share, if_neg (by decide), h]
    norm_num

private theorem odds (j : TrialIndex) :
        Grade.Both (d.book.share j) (1 - d.book.share j)
            (if (d.row j.1).share ≤ 16746767 then Grade.wide else Grade.extreme).allowance := by
    have hc := d.check_row j.1
    simp only [Knot.check, decide_eq_true_eq] at hc
    have lo : (8388608 : ℝ) ≤ (d.row j.1).share := by exact_mod_cast hc.1
    have hi : ((d.row j.1).share : ℝ) ≤ 16775119 := by exact_mod_cast hc.2.1
    unfold Grade.Both Book.share
    change (↑(d.share j.1) : ℝ) / 2 ^ 24 ≤ _ ∧ _
    simp only [book, share]
    split_ifs with h s <;> push_cast <;> norm_num [Grade.allowance]
    all_goals
        try have hh : ((d.row j.1).share : ℝ) ≤ 16746767 := by assumption_mod_cast
        all_goals constructor <;> linarith

theorem trials : d.book.Checked := by
    intro j
    let a : ℝ := d.base j true
    let b : ℝ := d.base j false
    have ha : ((d.row j.1).low : ℝ) ≤ a ∧ a ≤ 375535 := by
        unfold a
        exact_mod_cast d.base_bounds j true
    have hb : ((d.row j.1).low : ℝ) ≤ b ∧ b ≤ 375535 := by
        unfold b
        exact_mod_cast d.base_bounds j false
    refine ⟨-(a + 26215) / 81920, -a / 81920, b / 81920, (b + 26215) / 81920, ?_, ?_, ?_⟩
    · apply Grade.rates (d.odds j) (d.book.first_pos j) (d.book.second_pos j)
      · linarith
      · linarith
      · unfold Knot.low at ha hb
        split_ifs at ha hb ⊢ <;> norm_num [Grade.gap] at * <;> linarith
      · linarith
    · intro i
      have h : a ≤ (d.atom j true i : ℝ) ∧ (d.atom j true i : ℝ) ≤ a + 26215 := by
          unfold a
          exact_mod_cast d.atom_range j true i
      simp only [Book.a, book, Int.cast_neg, mem_Icc]
      constructor <;> linarith
    · intro i
      have h : b ≤ (d.atom j false i : ℝ) ∧ (d.atom j false i : ℝ) ≤ b + 26215 := by
          unfold b
          exact_mod_cast d.atom_range j false i
      simp only [Book.b, book, mem_Icc]
      constructor <;> linarith

end Capture
end Witsenhausen.Anchor.Discharge.ShapeCert
