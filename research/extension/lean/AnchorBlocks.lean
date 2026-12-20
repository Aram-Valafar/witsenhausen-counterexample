import AnchorCorners

/-! Transfer of the grid lower bound to the two directed prefix sums. The
fixed cell midpoints partition the retained source independent of the corners. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace CGrid

open Tariff Mesh
open scoped Classical

variable {D : Table} {i j : Cell} {a b h k : ℝ} {m n : Center.Mix Corner}
variable {s g : ℝ → ℝ}

def leftOf (i : Cell) := Iic i.mid
def rightOf (i : Cell) := Ioi i.mid
def gapOf (i j : Cell) := Ioc i.mid j.mid
def block (D : Table) (u : Set ℝ) (f : ℝ → ℝ) := price D.w (u.indicator f)
def leftSum (D : Table) (i : Cell) (f : ℝ → ℝ) := block D (leftOf i) f
def rightSum (D : Table) (i : Cell) (f : ℝ → ℝ) := block D (rightOf i) f
def gapSum (D : Table) (i j : Cell) (f : ℝ → ℝ) := block D (gapOf i j) f

def Table.inRay (D : Table) (i : Cell) (c : Corner) :=
    leftSum D i fun x => (D.row i.j).ray (D.h i c) (i.pos c-x) - 0.305
def Table.outRay (D : Table) (i : Cell) (c : Corner) :=
    rightSum D i fun x => (D.row i.j).ray (D.h i c) (x-i.pos c) - 0.305
def Table.link (D : Table) (i j : Cell) (c d : Corner) :=
    gapSum D i j fun x => (D.row i.j).between (D.row j.j) (D.short i j)
        (D.h i c) (D.h j d) (i.pos c) (j.pos d) x - 0.305

theorem block_mono {u : Set ℝ} {f v : ℝ → ℝ}
        (e : ∀ x ∈ Ioo (-21:ℝ) 21, x ∈ u → f x ≤ v x) : block D u f ≤ block D u v := by
    apply price_mono
    intro x hx
    by_cases h : x ∈ u
    · simpa only [indicator_of_mem h] using e x hx h
    · simp only [indicator_of_notMem h,le_refl]

theorem left_right (D : Table) (i : Cell) (f : ℝ → ℝ) :
        leftSum D i f + rightSum D i f = price D.w f := by
    rw [leftSum,rightSum,block,block,← price_add]
    congr 1
    funext x
    rcases le_or_gt x i.mid with l|l
    · simp [leftOf,rightOf,l,not_lt.mpr l]
    · simp [leftOf,rightOf,l,not_le.mpr l]

theorem left_extend (D : Table) (e : i.follows j) (f : ℝ → ℝ) :
        gapSum D i j f = leftSum D j f - leftSum D i f := by
    rw [gapSum,leftSum,leftSum,block,block,block,← price_sub]
    congr 1
    funext x
    rcases le_or_gt x i.mid with l|l
    · simp [gapOf,leftOf,l,not_lt.mpr l,l.trans (Cell.mid_order e)]
    · simp [gapOf,leftOf,indicator,l,not_le.mpr l]

theorem right_extend (D : Table) (e : i.follows j) (f : ℝ → ℝ) :
        gapSum D i j f = rightSum D i f - rightSum D j f := by
    rw [left_extend D e]
    linarith [left_right D i f,left_right D j f]

theorem block_avg (D : Table) (u : Set ℝ) (m : Center.Mix Corner) (v : Corner → ℝ → ℝ) :
        m.avg (fun c => block D u (v c)) = block D u (fun x => m.avg (fun c => v c x)) := by
    unfold block price Center.Mix.avg
    simp only [Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    by_cases e : x j ∈ u
    · simp only [indicator_of_mem e,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro c _
      ring
    · simp only [indicator_of_notMem e,mul_zero,Finset.sum_const_zero]

structure Located (D : Table) (g : ℝ → ℝ) (a : ℝ) where
    i : Cell
    m : Center.Mix Corner
    retained : Retained g a
    valid : (D.row i.j).Valid
    interp : Interpolates D i a (risk g a) m

theorem Located.follows (u : Located D g a) (v : Located D g b) (f : FloorCells)
        (t : Moderate g) (y : a < b) : u.i.follows v.i :=
    Cell.index_order u.interp.pos v.interp.pos (u.retained.1.separated f t v.retained.1 y)

theorem Located.start (u : Located D g a) (f : FloorCells) (t : Moderate g)
        (r : Response s g) (first : ∀ y, Retained g y → a ≤ y) :
        u.m.avg (D.inRay u.i) ≤ leftSum D u.i (adjusted s g) := by
    unfold Table.inRay leftSum
    rw [block_avg]
    apply block_mono
    intro x hx e
    have l : x ≤ u.i.mid := e
    have b := left_floor u.valid f t u.retained.1 u.interp.ht first (r x) hx
        (by linarith [(abs_le.mp (Cell.mid_bounds u.interp.pos)).2])
    rw [Center.Mix.sub,Center.Mix.const]
    unfold adjusted envelope
    linarith [u.interp.ray_left u.valid x]

theorem Located.finish (u : Located D g a) (f : FloorCells) (t : Moderate g)
        (r : Response s g) (last : ∀ y, Retained g y → y ≤ a) :
        u.m.avg (D.outRay u.i) ≤ rightSum D u.i (adjusted s g) := by
    unfold Table.outRay rightSum
    rw [block_avg]
    apply block_mono
    intro x hx e
    have l : u.i.mid < x := e
    have b := right_floor u.valid f t u.retained.1 u.interp.ht last (r x) hx
        (by linarith [(abs_le.mp (Cell.mid_bounds u.interp.pos)).1])
    rw [Center.Mix.sub,Center.Mix.const]
    unfold adjusted envelope
    linarith [u.interp.ray_right u.valid x]

theorem Located.gap (u : Located D g a) (v : Located D g b) (f : FloorCells)
        (t : Moderate g) (r : Response s g) (empty : ∀ y ∈ Ioo a b, ¬Well g y) :
        u.m.pair v.m (D.link u.i v.i) ≤ gapSum D u.i v.i (adjusted s g) := by
    unfold Table.link gapSum Center.Mix.pair
    simp_rw [block_avg]
    apply block_mono
    intro x hx e
    have l : u.i.mid < x ∧ x ≤ v.i.mid := e
    have bnd := gap_floor u.valid v.valid (D.fits u.interp.pos v.interp.pos)
        f t u.retained.1 v.retained.1 u.interp.ht v.interp.ht empty (r x)
        (by linarith [l.1,(abs_le.mp (Cell.mid_bounds u.interp.pos)).1])
        (by linarith [l.2,(abs_le.mp (Cell.mid_bounds v.interp.pos)).2])
    have y := u.interp.between v.interp u.valid v.valid x
    simp only [Center.Mix.sub,Center.Mix.const]
    unfold adjusted envelope
    unfold Center.Mix.pair at y
    linarith

end CGrid

end

end Witsenhausen.Anchor
