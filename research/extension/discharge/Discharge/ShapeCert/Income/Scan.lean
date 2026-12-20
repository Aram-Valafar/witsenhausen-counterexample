import Discharge.ShapeCert.Income.Pay
import Discharge.ShapeCert.Charts.Tiles

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income

open Shape Regions

set_option maxHeartbeats 800000
set_option maxRecDepth 2500

/-- A closed interval of first-coordinate ticks. Neighboring strips may
have different extra predicates, provided both imply the same local goal. -/
def Slice (G : ℤ → ℤ → Prop) (g : Pass) (k : Layer) (last : Bool)
        (m n lo hi : ℤ) : Prop :=
    ∀ i j, Contains g k last i j → (i+512)/1024 = m → (j+512)/1024 = n →
        lo ≤ i → i ≤ hi → G i j

def Done (G : ℤ → ℤ → Prop) (g : Pass) (k : Layer) (last : Bool) (m n : ℤ) :=
    Slice G g k last m n (m*1024-512) (m*1024+511)

variable {m n i j lo hi d : ℤ} {g : Pass} {k : Layer} {last : Bool} {f : Extra}
    {G H : ℤ → ℤ → Prop} {D : Ledger}

theorem Slice.map (h : Slice G g k last m n lo hi) (w : ∀ i j, G i j → H i j) :
        Slice H g k last m n lo hi :=
    fun i j a b c x y => w i j (h i j a b c x y)

theorem Slice.join (mid : ℤ) (l : Slice G g k last m n lo mid)
        (r : Slice G g k last m n (mid+1) hi) : Slice G g k last m n lo hi := by
    intro i j h u v a b
    rcases le_or_gt i mid with t|t
    · exact l i j h u v a t
    exact r i j h u v (by omega) b

theorem finish (h : ∀ z ∈ tiles g k last, Done G g k last z.1 z.2)
        (c : Contains g k last i j) : G i j :=
    h _ c.mem_tiles i j c rfl rfl (by dsimp; omega) (by dsimp; omega)

def mesh (lo hi d : ℤ) : List ℤ :=
    (interval ⟨-((-lo)/d),hi/d⟩).map (fun u => u*d)

theorem mesh_ok (hd : 0 < d) (a : lo ≤ i) (b : i ≤ hi) (q : i % d = 0) :
        i ∈ mesh lo hi d := by
    have eq : i / d * d = i := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero q)
    refine List.mem_map.mpr ⟨i/d,mem_interval ⟨?_,?_⟩,eq⟩
    · rw [neg_le,Int.le_ediv_iff_mul_le hd,neg_mul,eq]
      exact neg_le_neg a
    exact (Int.le_ediv_iff_mul_le hd).mpr (eq.le.trans b)

def firstTicks (b : Slab) (m n lo hi d : ℤ) :=
    let x := max b.left.lo (max lo (m*1024-512))
    let y := min b.left.hi (min hi (m*1024+511))
    let a := max b.right.lo (n*1024-512)
    let c := min b.right.hi (n*1024+511)
    mesh (max x (a-b.span.hi)) (min y (c-b.span.lo)) d

def nextTicks (b : Slab) (n i d : ℤ) :=
    mesh (max b.right.lo (max (n*1024-512) (i+b.span.lo)))
        (min b.right.hi (min (n*1024+511) (i+b.span.hi))) d

/-- Reduce a tick to its constructor form before applying endpoint functions.
Identical coordinates reached from distinct rows then share kernel reductions. -/
def onTick (i : ℤ) (f : ℤ → Bool) : Bool :=
    match i with
    | .ofNat 0 => f 0
    | .ofNat (k+1) => f (.ofNat (k+1))
    | .negSucc 0 => f (.negSucc 0)
    | .negSucc (k+1) => f (.negSucc (k+1))

theorem onTick_eq (i : ℤ) (f : ℤ → Bool) : onTick i f = f i := by
    cases i <;> rename_i k <;> cases k <;> rfl

noncomputable def scan (D : Ledger) (f : Extra) (g : Pass) (k : Layer) (last : Bool)
        (m n lo hi : ℤ) : Bool :=
    let a := direct k last
    let b := frame g k last
    (firstTicks b m n lo hi (a.dx g)).all fun i =>
        (nextTicks b n i (a.dy g)).all fun j =>
            onTick j fun y => decide (i < y) && checkOne D m n f g k last i y

theorem scanned (h : D.Valid m n) (e : scan D f g k last m n lo hi = true) :
        Slice (Earns f g k last) g k last m n lo hi := by
    intro i j c u v a b
    obtain ⟨⟨l,r,s⟩,x,y⟩ := c
    have r' := (direct k last).regular g
    unfold Anchor.Box.tick at l r s
    have li : i ∈ firstTicks (frame g k last) m n lo hi ((direct k last).dx g) := by
        unfold firstTicks
        exact mesh_ok r'.1 (by omega) (by omega) x
    have rj : j ∈ nextTicks (frame g k last) n i ((direct k last).dy g) := by
        unfold nextTicks
        exact mesh_ok r'.2.2.1 (by omega) (by omega) y
    have p := List.all_eq_true.mp (List.all_eq_true.mp e _ li) _ rj
    rw [onTick_eq,Bool.and_eq_true,decide_eq_true_eq] at p
    exact checkOne_ok h p.2 p.1 u v

end Witsenhausen.Anchor.Discharge.ShapeCert.Income
