import Discharge.ShapeCert.Charts.Regions

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Regions

def rows (g : Pass) (k : Layer) (last : Bool) : Box :=
    let x := (frame g k last).left
    if x.lo ≤ x.hi then ⟨(x.lo+512)/1024,(x.hi+512)/1024⟩ else ⟨1,0⟩

def columns (g : Pass) (k : Layer) (last : Bool) (m : ℤ) : Box :=
    let b := frame g k last
    let x := max b.left.lo (1024*m-512)
    let y := min b.left.hi (1024*m+511)
    ⟨(max b.right.lo (x+b.span.lo)+512)/1024,
     (min b.right.hi (y+b.span.hi)+512)/1024⟩

def interval (b : Box) : List ℤ :=
    (List.range (b.hi-b.lo+1).toNat).map fun (n : ℕ) => b.lo+(n:ℤ)

def tiles (g : Pass) (k : Layer) (last : Bool) : List (ℤ × ℤ) :=
    (interval (rows g k last)).flatMap fun m =>
        (interval (columns g k last m)).map fun n => (m,n)

variable {g : Pass} {k : Layer} {last : Bool} {i j : ℤ}

theorem Contains.tiles (h : Contains g k last i j) :
        (rows g k last).tick ((i+512)/1024) ∧
        (columns g k last ((i+512)/1024)).tick ((j+512)/1024) := by
    obtain ⟨⟨hi,hj,hs⟩,_⟩ := h
    unfold Box.tick at hi hj hs
    simp only [rows,columns,Box.tick,if_pos (hi.1.trans hi.2)]
    omega

theorem mem_interval {x : ℤ} {b : Box} (h : b.tick x) : x ∈ interval b := by
    unfold Box.tick at h
    unfold interval
    refine List.mem_map.mpr ⟨(x-b.lo).toNat,List.mem_range.mpr ?_,?_⟩ <;> omega

theorem Contains.mem_tiles (h : Contains g k last i j) :
        ((i+512)/1024,(j+512)/1024) ∈ Regions.tiles g k last := by
    obtain ⟨m,n⟩ := h.tiles
    exact List.mem_flatMap.mpr ⟨_,mem_interval m,List.mem_map.mpr ⟨_,mem_interval n,rfl⟩⟩

end Witsenhausen.Anchor.Discharge.ShapeCert.Regions
