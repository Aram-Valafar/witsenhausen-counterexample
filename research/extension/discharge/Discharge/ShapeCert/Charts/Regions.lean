import Discharge.ShapeCert.Domain

/-!
# Domains of the signed shape tests

Store endpoint intervals in units of 1/40960, so all decimal limits are exact.
Intersect the active constraints before rounding outwards. At a grid endpoint
both ticks coincide, hence the strict bound on the last rounding error.
-/

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Regions

open Shape Pass Layer

def permitted (g : Pass) (k : Layer) (last : Bool) : Bool :=
    match k with
    | .central => !single g && !last
    | .first | .second => !last
    | .third => !extended g || !last
    | .fourth => last

def limits (g : Pass) (last : Bool) : Layer → Slab
    | .central => ⟨⟨-204800,-16384⟩,⟨16384,204800⟩,⟨221184,307200⟩⟩
    | .first =>
        let start : Box := if single g then ⟨-102400,102400⟩ else ⟨16384,204800⟩
        ⟨start,⟨204800,532480⟩,⟨206848,316416⟩⟩
    | .second => ⟨⟨204800,532480⟩,⟨407040,870400⟩,⟨202240,337920⟩⟩
    | .third =>
        let finish : Box := if extended g then ⟨619520,1236480⟩
            else if last then ⟨942080,1236480⟩ else ⟨619520,942080⟩
        ⟨⟨407040,870400⟩,finish,⟨204800,if extended g then 353280 else 366080⟩⟩
    | .fourth =>
        if extended g then
            if g = late₂ then ⟨⟨619520,1236480⟩,⟨1215040,1290240⟩,⟨240640,348160⟩⟩
            else ⟨⟨619520,1236480⟩,⟨1152000,1290240⟩,⟨163840,348160⟩⟩
        else ⟨⟨619520,942080⟩,⟨837120,1290240⟩,⟨217600,348160⟩⟩

def restrict (b c : Box) : Box := ⟨max b.lo (c.lo*5), min b.hi (c.hi*5)⟩

def meet (s : Slab) (j : Pass) (k : Layer) : Slab :=
    let p := j.envelope k
    ⟨restrict s.left p.left, restrict s.right p.right, restrict s.span p.span⟩

def trim (s : Slab) (g : Pass) (k : Layer) : Slab :=
    let core := if k = fourth then s else meet s double₁ k
    let fine := if k = fourth then s else meet core double₂ k
    match g with
    | .split₁ | .double₁ => s
    | .split₂ => if k = fourth then s else meet s split₁ k
    | .double₂ => core
    | .late₁ => fine
    | .late₂ => meet fine late₁ k

def expand (b : Box) (s : ℤ) : Box :=
    ⟨b.lo/5-s+1,(b.hi+4)/5+s-1⟩

def frame (g : Pass) (k : Layer) (last : Bool) : Slab :=
    let t : Tag := ⟨k,false,last⟩
    let b := trim (limits g last k) g k
    if permitted g k last then
        ⟨expand b.left (t.dx g), expand b.right (t.dy g), expand b.span (t.dx g + t.dy g)⟩
    else ⟨⟨1,0⟩,⟨1,0⟩,⟨1,0⟩⟩

def Contains (g : Pass) (k : Layer) (last : Bool) (i j : ℤ) : Prop :=
    (frame g k last).tick i j ∧ i % (Tag.mk k false last).dx g = 0 ∧
        j % (Tag.mk k false last).dy g = 0

end Witsenhausen.Anchor.Discharge.ShapeCert.Regions
