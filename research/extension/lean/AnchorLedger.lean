import AnchorGrades

/-! Local scalar and integer inputs at a single band or a single junction.
Prices and the two Bellman offsets are stored in half-units so an internal
cut debit can be divided equally without losing an integer unit. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

open Draw

abbrev Bin := Fin 1024

def rankTick (j : ℕ) := (j*j*(3*1024-2*j)*2^21+1024^3/2)/1024^3

def rank (j : ℕ) := (rankTick j : ℝ)/2^21

structure Partition (P : Mesh Bin) : Prop where
    low : ∀ j, P.l j = rank j.val
    high : ∀ j, P.r j = rank (j.val+1)

def charge (i j : ℤ) :=
    let a := coord i
    let b := coord j
    0.10*(F a-F b)^2 / min (gaussianPDFReal 0 25 a) (gaussianPDFReal 0 25 b)

def sag (terminal : Bool) (n i : ℤ) :=
    let debit := max (charge i (i-n)) (charge i (i+n))
    if terminal then debit else debit/2

/-- Terminal bonus is zero only for the late truncation or a nonterminal side. -/
def leftBonus (g : Pass) (t : Tag) (a : ℝ) :=
    if t.atLeft = true ∧ ¬(extended g = true ∧ a = -31.5)
    then ∫ x in Iio a, cone a 0.36672788 x ∂source else 0

def rightBonus (g : Pass) (t : Tag) (b : ℝ) :=
    if t.atRight = true ∧ ¬(extended g = true ∧ b = 31.5)
    then ∫ x in Ioi b, cone b 0.36672788 x ∂source else 0

def Tag.X (t : Tag) (g : Pass) (a : ℝ) := grid (t.dx g) a
def Tag.Y (t : Tag) (g : Pass) (b : ℝ) := grid (t.dy g) b

def Tag.due (t : Tag) (g : Pass) (i j : ℤ) :=
    sag t.atLeft (t.dx g) i + sag t.atRight (t.dy g) j

theorem Tag.sorted {g : Pass} {a b : ℝ} {t : Tag} (h : t.admits g a b) :
        (t.X g a).Ordered (t.Y g b) := by
    obtain ⟨p,k,q,w⟩ := t.regular g
    have l : (t.dx g:ℝ) ≤ 128 := by exact_mod_cast k
    have r : (t.dy g:ℝ) ≤ 128 := by exact_mod_cast w
    exact ordered p q (by linarith only [t.length h,l,r])

structure Supports (t : Tag) (a b l r : ℝ) : Prop where
    order : l ≤ r
    width : r-l ≤ 0.362
    left : r-a ≤ if t.atLeft then 9.984375 else 4.984375
    right : b-l ≤ if t.atRight then 9.984375 else 4.984375

structure Prices where
    impulse : ℤ
    left : Bin → ℤ
    right : Bin → ℤ

def Prices.bid (e : Prices) : Bid Bin :=
    ⟨e.impulse / scale,fun i => (e.left i : ℝ)/2^18,fun i => (e.right i : ℝ)/2^18⟩

structure Entry where
    raw : ℤ
    front : ℤ
    back : ℤ

structure Ledger where
    mesh : Mesh Bin
    book : Book Bin
    prices : Pass → ℤ → Prices
    row : Pass → Tag → ℤ → ℤ → Entry
    joint : Pass → Tag → Tag → ℤ → ℤ → ℤ → ℤ

def units (i : ℤ) := (i:ℝ)/(2*scale)

theorem units_mono : Monotone units := by
    intro i j u
    exact div_le_div_of_nonneg_right (by exact_mod_cast u) (by norm_num [scale])

theorem units_add (i j : ℤ) : units (i+j) = units i+units j := by
    rw [units,Int.cast_add,add_div]
    rfl

namespace Ledger

variable (L : Ledger) (g : Pass) (t u : Tag)

def bid (j : ℤ) := (L.prices g j).bid

def lhs (i : ℤ) := if t.atLeft then terminal Bin else (L.bid g i).incoming
def rhs (j : ℤ) := if t.atRight then terminal Bin else (L.bid g j).outgoing

def band (i j : ℤ) := units (L.row g t i j).raw
def front (i j : ℤ) := units (L.row g t i j).front
def back (i j : ℤ) := units (L.row g t i j).back
def bond (i j k : ℤ) := units (2 * L.joint g t u i j k)

def ask (i j : ℤ) := unary L.mesh (L.lhs g t i) (L.rhs g t j) (coord i) (coord j)

theorem curvature (i j : ℤ) : 0 < 0.04 + (L.lhs g t i).k + (L.rhs g t j).k := by
    unfold lhs rhs
    split <;> split <;> norm_num [terminal,Bid.incoming,Bid.outgoing]

end Ledger

def outX (l : Bool) (i j : ℤ) := if l then -j else i
def outY (l : Bool) (i j : ℤ) := if l then -i else j

structure AtEdge (S : Scores) (L : Ledger) (g : Pass) (t : Tag) (a b : ℝ) (i j : ℤ) : Prop where
    localCost : L.band g t i j + t.due g i j ≤
        L.ask g t i j + leftBonus g t a + rightBonus g t b
    origin : t.atLeft = true → (L.row g t i j).front ≤ 0
    finish : t.atRight = true → (L.row g t i j).back ≤ 0
    score : ∀ l, l = t.neg ∨ t.layer = Layer.central → g.uses t.layer →
        ∃ z, S g t.layer (outX l i j) (outY l i j) = some z ∧
            2*z ≤ (L.row g t i j).front + (L.row g t i j).raw + (L.row g t i j).back

structure AtCut (L : Ledger) (g : Pass) (t u : Tag) (h : Grade) (i j k : ℤ) : Prop where
    capped : (L.bid g j).capped
    support : Lines L.book L.mesh.m (L.bid g j) h (weight i j) (weight j k) (L.bond g t u i j k)
    forward : (L.row g u j k).front ≤
        (L.row g t i j).front + (L.row g t i j).raw + 2 * L.joint g t u i j k
    backward : (L.row g t i j).back ≤
        2 * L.joint g t u i j k + (L.row g u j k).raw + (L.row g u j k).back

/-- All free positions and trace bounds here are scalars. Even when an
earlier pass has narrowed a box, these tests see at most three cuts. -/
structure LedgerChecks (S : Scores) (L : Ledger) : Prop where
    partition : Partition L.mesh
    trials : L.book.Checked
    edge : ∀ g t a b, Tag.admits t g a b → ∀ i j,
        AtEdge S L g t a b ((t.X g a).tick i) ((t.Y g b).tick j)
    motion : ∀ g t a b l r, Tag.admits t g a b → Supports t a b l r →
        StepTest (t.X g a) (t.Y g b) a b l r ((t.X g a).two (t.Y g b) (t.due g))
    cut : ∀ g t u a b c (h : Grade), Neighbors g t u → t.admits g a b → u.admits g b c →
        Grade.Both (mass a b) (mass b c) h.ratio → ∀ i j k,
        AtCut L g t u h ((t.X g a).tick i) ((t.Y g b).tick j) ((u.Y g c).tick k)

end Shape

end

end Witsenhausen.Anchor
