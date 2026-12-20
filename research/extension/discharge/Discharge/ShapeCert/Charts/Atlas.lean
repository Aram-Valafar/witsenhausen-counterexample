import Discharge.ShapeCert.Charts.Joint
import Discharge.ShapeCert.Trials.ReadFee
import Discharge.ShapeCert.Reduction

/-!
# Integer polygons for incident bands

A record stores the common tick, the row of trial prices and four cutoffs
for the grade test. Four traces follow, in forward then backward order.
Their coordinates are dyadic numbers with denominator 2^68. Neither the
index map nor the data are trusted. Every selected record must match its
tick, every vertex pair must pass the cut test, and all the corners must
pass the interpolation test.
-/

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Charts

open Shape Transform.Fixed.Debit

set_option maxHeartbeats 50000000
set_option maxRecDepth 20000

noncomputable def raw : ℕ → ℕ := rateData% "Atlas.bin"

structure Range where
    start : ℕ
    first : ℕ
    stride : ℕ
    count : ℕ

def ranges : Pass → Layer → Range
    | .split₁, .central => ⟨0,0,64,321⟩
    | .split₁, .first => ⟨321,40960,64,671⟩
    | .split₁, .second => ⟨992,81408,64,1449⟩
    | .split₁, .third => ⟨2441,123904,64,1009⟩
    | .split₂, .central => ⟨3450,0,4,3297⟩
    | .split₂, .first => ⟨6747,40960,8,3337⟩
    | .split₂, .second => ⟨10084,95680,16,1773⟩
    | .split₂, .third => ⟨11857,151360,64,580⟩
    | .double₁, .central => ⟨12437,3264,64,590⟩
    | .double₁, .first => ⟨13027,44544,64,935⟩
    | .double₁, .second => ⟨13962,81408,64,1449⟩
    | .double₁, .third => ⟨15411,123904,64,1009⟩
    | .double₂, .central => ⟨16420,12928,4,7009⟩
    | .double₂, .first => ⟨23429,67200,8,3633⟩
    | .double₂, .second => ⟨27062,122752,16,2037⟩
    | .double₂, .third => ⟨29099,175680,64,200⟩
    | .late₁, .central => ⟨29299,14052,4,6479⟩
    | .late₁, .first => ⟨35778,68408,8,3319⟩
    | .late₁, .second => ⟨39097,124432,16,1748⟩
    | .late₁, .third => ⟨40845,184448,64,605⟩
    | .late₂, .central => ⟨41450,24736,1,4509⟩
    | .late₂, .first => ⟨45959,79312,2,2313⟩
    | .late₂, .second => ⟨48272,135792,8,609⟩
    | .late₂, .third => ⟨48881,194880,32,209⟩
    | _, .fourth => ⟨0,0,1,0⟩

def grade : ℕ → Grade
    | 0 => .small
    | 1 => .medium
    | 2 => .wide
    | 3 => .outer
    | _ => .extreme

def mark (w : ℕ) : Mark :=
    ⟨⟨(w % 2^69 : ℕ), (↑((w >>> 69) % 2^77 : ℕ) : ℤ) - 2^76⟩, grade ((w >>> 146) % 8)⟩

def line (w : ℕ) : ℕ → Trace
    | 0 => []
    | n+1 => mark w :: line (w >>> 149) n

structure Gate where
    left : Side
    right : Side
    y : ℕ
    guards : ℕ

def stamp (w : ℕ) : ℤ := (w % 2^19 : ℕ)
def priceRow (w : ℕ) : ℕ := (w >>> 19) % 2^15

def gate (w : ℕ) : Gate :=
    let a := (w >>> 129) % 32
    let b := (w >>> 134) % 32
    let c := (w >>> 139) % 32
    let d := (w >>> 144) % 32
    let x := line (w >>> 149) a
    let y := line (w >>> (149*(1+a))) b
    let z := line (w >>> (149*(1+a+b))) c
    let t := line (w >>> (149*(1+a+b+c))) d
    let l : Side := ⟨z,x⟩
    let r : Side := ⟨y,t⟩
    ⟨if stamp w = 0 then r else l, r, (w >>> 34) % 2^19, (w >>> 53) % 2^76⟩

def flat (n : ℤ) : Trace :=
    [⟨⟨0,n*2^68⟩,.small⟩,⟨⟨2^68,n*2^68⟩,.small⟩]

def vacant (j : ℤ) : Gate :=
    ⟨⟨[],[]⟩, if j = 0 then ⟨[],[]⟩ else ⟨flat 100,flat 100⟩, 0, 0⟩

noncomputable def lookup (g : Pass) (k : Layer) (j : ℤ) : Gate :=
    let r := ranges g k
    let a := (j.toNat - r.first) / r.stride
    let n := r.start + a
    let w := raw n
    if a < r.count ∧ n < 49090 ∧ stamp w = j then gate w else vacant j

def Gate.bar (z : Gate) (n : ℕ) : ℕ := (z.guards >>> (19*n)) % 2^19

def Gate.excludes (z : Gate) (x : ℤ) (n : ℕ) : Bool :=
    decide (0 < z.bar n ∧ x ≤ ↑(z.bar n))

def Gate.minimum (z : Gate) (x y : ℤ) : Grade :=
    if y < z.y then .small
    else if z.excludes x 3 then .extreme
    else if z.excludes x 2 then .outer
    else if z.excludes x 1 then .wide
    else if z.excludes x 0 then .medium
    else .small

noncomputable def inner (g : Pass) (k : Layer) (i : ℤ) : Side :=
    match k with
    | .central => (lookup g .central (-i)).left
    | .first => if single g && decide (i < 0) then (lookup g .central (-i)).left
        else (lookup g .central i).right
    | .second => (lookup g .first i).right
    | .third => (lookup g .second i).right
    | .fourth => (lookup g .third i).right

noncomputable def outer (g : Pass) (k : Layer) (last : Bool) (j : ℤ) : Side :=
    if last then ⟨flat 0,flat 100⟩ else (lookup g k j).left

def interpolate (l r : Transform.Fixed.Debit.Point) (m : ℤ) : ℤ :=
    ((r.mass-m)*l.debt + (m-l.mass)*r.debt) / (r.mass-l.mass)

/-- A lower bound at the low end, less the entire width, is also a
lower bound after the permitted disposal charge at every mass in the box. -/
def bound (h : Grade) (lo hi : ℤ) : Trace → Option ℤ
    | l :: r :: rest =>
        if lo ≤ r.point.mass then
            if l.point.mass ≤ lo ∧ l.point.mass < r.point.mass ∧
                    ratio l.grade ≤ ratio h ∧ ratio r.grade ≤ ratio h then
                some (interpolate l.point r.point lo - (hi-lo))
            else none
        else bound h lo hi (r :: rest)
    | _ => none

def target (g : Pass) (k : Layer) (i j : ℤ) : ℤ :=
    let z := targetScore g k i j
    if k = .central then max z (targetScore g k (-j) (-i)) else z

def tests (g : Pass) (k : Layer) (i j u f b a d : ℤ) : Bool :=
    decide (f ≤ 100*2^68 ∧ b ≤ 100*2^68 ∧ u+f+a ≥ 4*2^22 ∧ u+b+d ≥ 4*2^22) &&
    (decide (k = .fourth ∧ extended g = false) ||
        decide (u+f+b ≥ (2*target g k i j+5)*2^22))

noncomputable def allowance (g : Pass) (k : Layer) (last : Bool) (i j : ℤ) : Grade :=
    let t := Tag.mk k false last
    (lookup g k j).minimum (i+t.dx g) (j-t.dy g)

noncomputable def extra (g : Pass) (k : Layer) (last : Bool)
        (i j lo hi u : ℤ) : Bool :=
    let x := inner g k i
    let y := outer g k last j
    let h := allowance g k last i j
    match bound .small lo hi x.receive, bound h lo hi y.receive,
            bound h lo hi y.demand, bound .small lo hi x.demand with
    | some f, some b, some a, some d => decide (last = false ∨ b ≤ 0) &&
        tests g k i j u f b a d
    | _, _, _, _ => false

end Witsenhausen.Anchor.Discharge.ShapeCert.Charts
