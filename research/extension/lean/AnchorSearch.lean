import AnchorGeometry

/-! Integer cell interfaces for the six invocations of shape_prices.solve.
Coordinates are signed ticks of size 1/8192. Scores through a cell are signed
integers of size 2⁻⁴⁵. The interface tests a single edge at a time. -/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

inductive Pass
    | split₁ | split₂ | double₁ | double₂ | late₁ | late₂
    deriving DecidableEq

inductive Layer
    | central | first | second | third | fourth
    deriving DecidableEq

open Pass Layer

def Pass.minimum : Pass → ℤ
    | split₁ => 5873029586453
    | split₂ => 5873061198176
    | double₁ => 5872989834581
    | double₂ => 5873020074000
    | late₁ => 5873056384873
    | late₂ => 5873056551183

def scale : ℝ := 2^45
def ceiling : ℤ := 5873056668346

theorem ceiling_exact :
        (ceiling : ℝ) - 1 < 0.166922310096 * scale ∧
        0.166922310096 * scale ≤ ceiling := by
    norm_num [ceiling, scale]

theorem trial_rounding :
        trialCap < 0.166922310096 ∧ (0.166922310096 : ℝ) < 0.16692231010 ∧
        (0.16692231010 : ℝ) < 0.166923 := by
    norm_num [trialCap]

theorem split_margin :
        (0.16692231010 : ℝ) + 0.00000012874 ≤ 0.16692243884 ∧
        (0.16692243884 : ℝ) < split₂.minimum / scale := by
    norm_num [Pass.minimum, scale]

def rankFloor : ℝ := late₂.minimum / scale

theorem rank_precision :
        (0.166922306766 : ℝ) < rankFloor ∧
        100 * (trialCap - 0.166922306766) < 0.000002 * (0.166922306766 : ℝ) := by
    norm_num [rankFloor, Pass.minimum, scale, trialCap]

structure Box where
    lo : ℤ
    hi : ℤ

def Box.tick (b : Box) (x : ℤ) : Prop := b.lo ≤ x ∧ x ≤ b.hi
def Box.holds (b : Box) (x : ℝ) : Prop := (b.lo : ℝ) ≤ x * 8192 ∧ x * 8192 ≤ b.hi
def Box.expand (b : Box) (h : ℤ) : Box := ⟨b.lo - h, b.hi + h⟩

structure Slab where
    left : Box
    right : Box
    span : Box

def Slab.tick (b : Slab) (x y : ℤ) : Prop := b.left.tick x ∧ b.right.tick y ∧ b.span.tick (y - x)
def Slab.holds (b : Slab) (x y : ℝ) : Prop :=
    b.left.holds x ∧ b.right.holds y ∧ b.span.holds (y - x)

def Slab.expand (b : Slab) (s t : ℤ) : Slab :=
    ⟨b.left.expand s, b.right.expand t, b.span.expand (s+t)⟩

def NearTick (x : ℝ) (j h : ℤ) : Prop := |x * 8192 - (j : ℝ)| ≤ h

theorem Box.pull {b : Box} {x : ℝ} {j h : ℤ} (i : b.tick j) (e : NearTick x j h) :
        (b.expand h).holds x := by
    have l : (b.lo : ℝ) ≤ j := by exact_mod_cast i.1
    have r : (j : ℝ) ≤ b.hi := by exact_mod_cast i.2
    obtain ⟨a, c⟩ := abs_le.mp e
    simp only [expand, holds, Int.cast_add, Int.cast_sub]
    constructor <;> linarith

theorem Slab.pull {b : Slab} {x y : ℝ} {i j s t : ℤ} (u : b.tick i j)
        (a : NearTick x i s) (c : NearTick y j t) : (b.expand s t).holds x y := by
    refine ⟨Box.pull u.1 a, Box.pull u.2.1 c, Box.pull u.2.2 ?_⟩
    obtain ⟨l,r⟩ := abs_le.mp a
    obtain ⟨m,n⟩ := abs_le.mp c
    simp only [NearTick, Int.cast_add, Int.cast_sub, abs_le]
    constructor <;> linarith

def Pass.uses (g : Pass) : Layer → Prop
    | central => g ≠ split₁ ∧ g ≠ split₂
    | fourth => g = late₁ ∨ g = late₂
    | _ => True

/-- Ticks between adjacent mesh points in the outward order. -/
def Pass.steps (g : Pass) (k : Layer) : ℤ × ℤ :=
    match g with
    | split₁ | double₁ => (64, 64)
    | split₂ | double₂ | late₁ =>
        match k with
        | central => (4, 4)
        | first => (4, 8)
        | second => (8, 16)
        | third => (16, 64)
        | fourth => (64, 64)
    | late₂ =>
        match k with
        | central => (1, 1)
        | first => (1, 2)
        | second => (2, 8)
        | third => (8, 32)
        | fourth => (32, 64)

/-- Unexpanded live extrema from the signed integer replay, in outward order.
The empty box also records all the rows of the excluded search. -/
def Pass.live : Pass → Layer → Slab
    | split₁, first => ⟨⟨-13120, 13120⟩, ⟨40960, 67584⟩, ⟨53952, 54464⟩⟩
    | split₁, second => ⟨⟨40960, 67584⟩, ⟨95744, 123968⟩, ⟨54784, 56576⟩⟩
    | split₁, third => ⟨⟨95744, 123968⟩, ⟨151424, 193472⟩, ⟨52416, 70080⟩⟩
    | double₁, central => ⟨⟨-40960, -12992⟩, ⟨12992, 40960⟩, ⟨53824, 54144⟩⟩
    | double₁, first => ⟨⟨12992, 40960⟩, ⟨67264, 96192⟩, ⟨54208, 55232⟩⟩
    | double₁, second => ⟨⟨67264, 96192⟩, ⟨122816, 155264⟩, ⟨54976, 59328⟩⟩
    | double₁, third => ⟨⟨122816, 155264⟩, ⟨175744, 228480⟩, ⟨40832, 73344⟩⟩
    | double₂, central => ⟨⟨-39960, -14056⟩, ⟨14056, 39960⟩, ⟨53852, 54104⟩⟩
    | double₂, first => ⟨⟨14056, 39960⟩, ⟨68416, 94944⟩, ⟨54292, 55084⟩⟩
    | double₂, second => ⟨⟨68416, 94944⟩, ⟨124448, 152368⟩, ⟨55408, 58384⟩⟩
    | double₂, third => ⟨⟨124448, 152368⟩, ⟨184512, 224704⟩, ⟨40880, 73296⟩⟩
    | late₁, central => ⟨⟨-29240, -24740⟩, ⟨24740, 29240⟩, ⟨53968, 53988⟩⟩
    | late₁, first => ⟨⟨24740, 29240⟩, ⟨79320, 83928⟩, ⟨54576, 54692⟩⟩
    | late₁, second => ⟨⟨79320, 83928⟩, ⟨135808, 140640⟩, ⟨56456, 56752⟩⟩
    | late₁, third => ⟨⟨135808, 140640⟩, ⟨194944, 201472⟩, ⟨57936, 61952⟩⟩
    | late₁, fourth => ⟨⟨194944, 201472⟩, ⟨230400, 258048⟩, ⟨32640, 63104⟩⟩
    | late₂, central => ⟨⟨-28425, -25555⟩, ⟨25555, 28425⟩, ⟨53972, 53986⟩⟩
    | late₂, first => ⟨⟨25555, 28425⟩, ⟨80152, 83094⟩, ⟨54596, 54670⟩⟩
    | late₂, second => ⟨⟨80152, 83094⟩, ⟨136680, 139768⟩, ⟨56502, 56696⟩⟩
    | late₂, third => ⟨⟨136680, 139768⟩, ⟨196000, 200160⟩, ⟨58568, 61104⟩⟩
    | late₂, fourth => ⟨⟨196000, 200160⟩, ⟨244032, 258048⟩, ⟨48032, 62016⟩⟩
    | _, _ => ⟨⟨1, 0⟩, ⟨1, 0⟩, ⟨1, 0⟩⟩

def Pass.envelope (g : Pass) (k : Layer) :=
    (g.live k).expand (g.steps k).1 (g.steps k).2

/-- A table entry is the prefix plus the reflected suffix less one copy of
the band. An absent entry corresponds to a missing sparse edge. -/
abbrev Scores := Pass → Layer → ℤ → ℤ → Option ℤ

def Checked (s : Scores) (g : Pass) : Prop :=
    ∀ k i j z, s g k i j = some z →
        g.minimum ≤ z ∧ (z ≤ ceiling → (g.live k).tick i j)

structure SixChecks (s : Scores) : Prop where
    oneCoarse : Checked s split₁
    oneFine : Checked s split₂
    twoCoarse : Checked s double₁
    twoFine : Checked s double₂
    fourCoarse : Checked s late₁
    fourFine : Checked s late₂

theorem SixChecks.get {s : Scores} (h : SixChecks s) (g : Pass) : Checked s g := by
    cases g
    · exact h.oneCoarse
    · exact h.oneFine
    · exact h.twoCoarse
    · exact h.twoFine
    · exact h.fourCoarse
    · exact h.fourFine

def Cuts.endpoints (d : Cuts) (r : Bool → ℝ) (l : Bool) : Layer → ℝ × ℝ
    | central => (-d.t (!l), d.t l)
    | first => (d.t l, d.v l)
    | second => (d.v l, d.u l)
    | third => (d.u l, d.w l)
    | fourth => (d.w l, r l)

def Covers (g : Pass) (d : Cuts) (r : Bool → ℝ) : Prop :=
    ∀ l k, g.uses k →
        (g.envelope k).holds (d.endpoints r l k).1 (d.endpoints r l k).2

/-- Analytic output of transport, support pricing and the two Bellman bounds.
No policy predicate is part of Checked or SixChecks. -/
def Priced (s : Scores) (g : Pass) (p : Policy) (d : Cuts) (r : Bool → ℝ) : Prop :=
    ∀ l k, g.uses k → ∃ i j z, s g k i j = some z ∧
        NearTick (d.endpoints r l k).1 i (g.steps k).1 ∧
        NearTick (d.endpoints r l k).2 j (g.steps k).2 ∧
        (z : ℝ) ≤ (cost p).toReal * scale

variable {s : Scores} {g : Pass} {p : Policy} {d : Cuts} {r : Bool → ℝ}

theorem Priced.lower (a : Priced s g p d r) (h : Checked s g) :
        (g.minimum : ℝ) / scale ≤ (cost p).toReal := by
    obtain ⟨i, j, z, e, _, _, u⟩ := a false first trivial
    have l : (g.minimum : ℝ) ≤ z := by exact_mod_cast (h first i j z e).1
    exact (div_le_iff₀ (by norm_num [scale] : 0 < scale)).mpr (l.trans u)

theorem Priced.cover (a : Priced s g p d r) (h : Checked s g)
        (hp : (cost p).toReal < trialCap) : Covers g d r := by
    intro l k hk
    obtain ⟨i, j, z, e, x, y, u⟩ := a l k hk
    have v : (z : ℝ) ≤ ceiling :=
        u.trans ((mul_le_mul_of_nonneg_right (hp.trans trial_rounding.1).le
            (by norm_num [scale])).trans ceiling_exact.2)
    exact Slab.pull ((h k i j z e).2 (by exact_mod_cast v)) x y

end

end Witsenhausen.Anchor
