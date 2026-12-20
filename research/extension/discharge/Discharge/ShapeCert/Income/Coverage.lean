import Discharge.ShapeCert.Income.Scan

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Regions

/-- Certificates can be checked in independent modules and combined in a
balanced tree, without evaluating the income arithmetic again. -/
def Segment (p : ℤ → Prop) (lo hi : ℤ) := ∀ i, lo ≤ i → i ≤ hi → p i

namespace Segment

variable {p : ℤ → Prop} {lo hi : ℤ}

theorem empty (h : hi < lo) : Segment p lo hi := fun _ l r => (h.not_ge (l.trans r)).elim

theorem one (h : p lo) : Segment p lo lo := fun i l r => by rwa [le_antisymm r l]

theorem join (m : ℤ) (a : Segment p lo m) (b : Segment p (m+1) hi) :
        Segment p lo hi := by
    intro i l r
    rcases le_or_gt i m with h|h
    · exact a _ l h
    exact b _ (by omega) r

theorem applyTo {b : Anchor.Box} (e : b.lo = lo ∧ b.hi = hi) (h : Segment p lo hi)
        {i : ℤ} (hi : b.tick i) : p i := by
    exact h i (e.1 ▸ hi.1) (e.2 ▸ hi.2)

end Segment

variable {f : Extra} {g : Pass} {k : Layer} {last : Bool}

def RowDone (f : Extra) (g : Pass) (k : Layer) (last : Bool) (m : ℤ) :=
    ∀ n, (columns g k last m).tick n → Done (Earns f g k last) g k last m n

def Complete (f : Extra) (g : Pass) (k : Layer) (last : Bool) :=
    ∀ i j, Contains g k last i j → Earns f g k last i j

theorem checkedRow (m lo hi : ℤ)
        (e : (columns g k last m).lo = lo ∧ (columns g k last m).hi = hi)
        (h : Segment (Done (Earns f g k last) g k last m) lo hi) : RowDone f g k last m :=
    fun _ hy => Segment.applyTo e h hy

theorem checkedFrame (lo hi : ℤ) (e : (rows g k last).lo = lo ∧ (rows g k last).hi = hi)
        (h : Segment (RowDone f g k last) lo hi) : Complete f g k last := by
    intro i j c
    obtain ⟨u,v⟩ := c.tiles
    have w := Segment.applyTo e h u _ v
    exact w i j c rfl rfl (by omega) (by omega)

theorem lookup (h : ∀ g k last, Complete f g k last) :
        ∀ g k last i j, Contains g k last i j → Earns f g k last i j := h

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
