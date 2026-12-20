import Discharge.ShapeCert.Book

/-! The captured bid predictor uses linear interpolation at nonnegative
integer ticks followed by rounding, saturation, and signed reflection. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Shape

def Knot.coefficient (k : Knot) (l : Bool) (i : Bin) : ℤ :=
    let packed := if l then k.bidA else k.bidB
    (((packed >>> (53 * i.val)) % (2 ^ 53) : ℕ) : ℤ) - 2 ^ 52

namespace Capture

variable (d : Capture)

def knot (j : Fin 3771) := d.rows[j.val]'(by rw [d.count]; exact j.isLt)

def bracket (n : ℕ) : ℕ → Fin 3771 → Fin 3771 → Knot × Knot
    | 0, l, r => (d.knot l, d.knot r)
    | fuel + 1, l, r =>
        let mid : Fin 3771 := ⟨(l.val + r.val) / 2, by omega⟩
        if (d.knot mid).tick ≤ n then bracket n fuel mid r else bracket n fuel l mid

def interpolate (t : ℕ) (side : Bool) (i : Bin) : ℤ :=
    let (a, b) := d.bracket t 12 0 3770
    let j := min t b.tick
    let num := (b.tick - j : ℕ) * a.coefficient side i + (j - a.tick : ℕ) * b.coefficient side i
    let den : ℤ := ((b.tick - a.tick : ℕ) : ℤ) * 2 ^ 35
    max (-65536) (min 65536 ((num + den / 2) / den))

def impulse (t : ℕ) : ℤ :=
    let chunk := d.impulses.getD (t / 256) 0
    ((chunk >>> (40 * (t % 256))) % (2 ^ 40) : ℕ)

def price (j : ℤ) : Prices where
    impulse := d.impulse j.natAbs
    left i := if j ≤ 0 then -d.interpolate j.natAbs false (Fin.rev i)
        else d.interpolate j.natAbs true i
    right i := if j < 0 then -d.interpolate j.natAbs true (Fin.rev i)
        else d.interpolate j.natAbs false i

theorem interpolate_range (t : ℕ) (side : Bool) (i : Bin) :
        -65536 ≤ d.interpolate t side i ∧ d.interpolate t side i ≤ 65536 :=
    ⟨le_max_left _ _, max_le (by decide) (min_le_left _ _)⟩

theorem price_capped (j : ℤ) : (d.price j).bid.capped := by
    apply checkPricesCapped_sound
    simp only [checkPricesCapped, List.all_eq_true, decide_eq_true_eq]
    intro i _
    have a := d.interpolate_range j.natAbs true i
    have b := d.interpolate_range j.natAbs false i
    have c := d.interpolate_range j.natAbs true (Fin.rev i)
    have e := d.interpolate_range j.natAbs false (Fin.rev i)
    simp only [price]
    split_ifs <;> omega

def inputs : Inputs where
    book := d.book
    balanced := d.balanced
    prices _ := d.price

end Capture
end Witsenhausen.Anchor.Discharge.ShapeCert
