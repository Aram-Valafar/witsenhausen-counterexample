import Discharge.ShapeCert.Trials.Cuts
import Discharge.ShapeCert.Trials.Mirror
import Discharge.ShapeCert.Data

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

open Shape

def Rate.flip (v : Rate) : Rate := ⟨2 ^ 24 - v.share, v.base, v.slope⟩

@[simp] theorem Rate.flip_flip (v : Rate) : v.flip.flip = v := by
    simp [Rate.flip]

structure Paired (v : Rate) (j : ℤ) (k : TrialIndex) : Prop where
    direct : v.Valid capture.book (capture.price j) k
    reverse : v.flip.Valid capture.book (capture.price (-j)) (opposite k)

theorem opposite_opposite (k : TrialIndex) : opposite (opposite k) = k := by
    simp [opposite]

theorem Paired.reverse_pair {v : Rate} {j : ℤ} {k : TrialIndex} (h : Paired v j k) :
        Paired v.flip (-j) (opposite k) := by
    refine ⟨h.reverse, ?_⟩
    rw [neg_neg, opposite_opposite, Rate.flip_flip]
    exact h.direct

theorem share_opposite (k : TrialIndex) :
        capture.book.knot (opposite k).1 = 2 ^ 24 - capture.book.knot k.1 := by
    have e : Capture.index (opposite k).1 = Capture.index k.1 := by
        apply Fin.ext
        simp only [opposite, Capture.index, Fin.val_rev]
        split_ifs <;> omega
    have eq : capture.row (opposite k).1 = capture.row k.1 := by
        unfold Capture.row
        exact congrArg capture.knot e
    change capture.share (opposite k).1 = 2 ^ 24 - capture.share k.1
    rcases lt_trichotomy k.1.val 3770 with h | h | h
    · have t : ¬(opposite k).1.val < 3770 := by simp only [opposite, Fin.val_rev]; omega
      rw [Capture.share, Capture.share, if_neg t, if_pos h, eq]
      norm_num
    · have q : k.1 = 3770 := Fin.ext h
      have r : (opposite k).1 = 3770 := by rw [opposite, q]; rfl
      have b := capture.balanced
      change (capture.share 3770 : ℝ) / 2 ^ 24 = 1 / 2 at b
      rw [r, q]
      apply Int.cast_injective (α := ℝ)
      push_cast
      linarith only [b]
    have t : (opposite k).1.val < 3770 := by simp only [opposite, Fin.val_rev]; omega
    rw [Capture.share, Capture.share, if_pos t, if_neg h.not_gt, eq]
    rfl

def Rate.atDistance (u : Rate) (d : ℤ) := u.base - u.slope * d

/-- The minimum of two affine functions is concave. Its secant is valid
on both cuts. Rounding its slope up keeps equality at the left endpoint
and loses less than five units in the last place at the right endpoint. -/
def secant (u v : Rate) : Rate :=
    let p := min (u.atDistance 5) (v.atDistance 5)
    let q := min (u.atDistance 10) (v.atDistance 10)
    let r := -((q - p) / 5)
    ⟨u.share, p + 5 * r, r⟩

def Rate.Refines (u v : Rate) : Prop :=
    u.atDistance 5 ≤ v.atDistance 5 ∧ u.atDistance 10 ≤ v.atDistance 10

theorem secant_le (u v : Rate) :
        (secant u v).Refines u ∧ (secant u v).flip.Refines v := by
    let p := min (u.atDistance 5) (v.atDistance 5)
    let q := min (u.atDistance 10) (v.atDistance 10)
    have a : (secant u v).atDistance 5 = p := by
        change p + 5 * -((q-p)/5) - -((q-p)/5)*5 = p
        ring
    have b : (secant u v).atDistance 10 ≤ q := by
        change p + 5 * -((q-p)/5) - -((q-p)/5)*10 ≤ q
        omega
    exact ⟨⟨a.le.trans (min_le_left _ _), b.trans (min_le_left _ _)⟩,
        ⟨a.le.trans (min_le_right _ _), b.trans (min_le_right _ _)⟩⟩

theorem Rate.Valid.weaken {u v : Rate} {e : Prices} {k : TrialIndex}
        (hu : u.Valid capture.book e k) (share : capture.book.knot k.1 = v.share)
        (h : v.Refines u) : v.Valid capture.book e k := by
    refine ⟨share, ?_⟩
    intro d hd
    apply le_trans _ (hu.lower d hd)
    have a := Int.cast_le (R := ℝ) |>.mpr h.1
    have b := Int.cast_le (R := ℝ) |>.mpr h.2
    unfold atDistance at a b
    push_cast at a b
    linarith only [mul_le_mul_of_nonneg_right a (sub_nonneg.mpr hd.2),
        mul_le_mul_of_nonneg_right b (sub_nonneg.mpr hd.1)]

theorem Paired.of_rates {u v : Rate} {j : ℤ} {k : TrialIndex}
        (a : u.Valid capture.book (capture.price j) k)
        (b : v.Valid capture.book (capture.price (-j)) (opposite k)) :
        Paired (secant u v) j k := by
    refine ⟨a.weaken a.share (secant_le u v).1, b.weaken ?_ (secant_le u v).2⟩
    rw [share_opposite, a.share]
    rfl

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit