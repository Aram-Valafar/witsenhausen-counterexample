import Init

/-! Data for nonnegative cut locations. The reflected trial and price rows
are reconstructed from the same knots. Each side stores its smallest anchor,
one rank profile shared by all offsets, and one interpolated bid profile. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

structure Knot where
    tick : Nat
    share : Nat
    lowA : Nat
    lowB : Nat
    shifts : Nat
    profileA : Nat
    profileB : Nat
    bidA : Nat
    bidB : Nat

def Knot.low (k : Knot) : Nat := if k.share ≤ 16746767 then 230400 else 256000

def Knot.check (k : Knot) : Bool :=
    decide (8388608 ≤ k.share ∧ k.share ≤ 16775119 ∧
        k.low ≤ k.lowA ∧ k.lowA ≤ 310000 ∧ k.low ≤ k.lowB ∧ k.lowB ≤ 310000)

structure Capture where
    rows : List Knot
    count : rows.length = 3771
    valid : rows.all Knot.check = true
    center : (rows.head (by simp [List.ne_nil_iff_length_pos, count])).share = 8388608
    impulses : Array Nat

end Witsenhausen.Anchor.Discharge.ShapeCert
