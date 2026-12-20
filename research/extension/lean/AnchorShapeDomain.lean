import AnchorRank

/-! Scalar domains for the six passes. A tag denotes one oriented band.
The optional fourth band is unfolded only for the local price comparisons. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

open Pass Layer

def single : Pass → Bool
    | split₁ | split₂ => true
    | _ => false

def extended : Pass → Bool
    | late₁ | late₂ => true
    | _ => false

def prior (g : Pass) (j : Pass) : Prop :=
    match g with
    | split₁ | double₁ => False
    | split₂ => j = split₁
    | double₂ => j = double₁
    | late₁ => j = double₁ ∨ j = double₂
    | late₂ => j = double₁ ∨ j = double₂ ∨ j = late₁

def firstRange (g : Pass) :=
    if single g then Icc (-2.5:ℝ) 2.5 else Icc (0.4:ℝ) 5

def bounds (g : Pass) (a b : ℝ) : Layer → Prop
    | central => single g = false ∧ -a ∈ firstRange g ∧ b ∈ firstRange g ∧
        b-a ∈ Icc (5.4:ℝ) 7.5
    | first => a ∈ firstRange g ∧ b ∈ Icc (5:ℝ) 13 ∧ b-a ∈ Icc (5.05:ℝ) 7.725
    | second => a ∈ Icc (5:ℝ) 13 ∧ b ∈ Icc (9.9375:ℝ) 21.25 ∧ b-a ∈ Icc (4.9375:ℝ) 8.25
    | third => a ∈ Icc (9.9375:ℝ) 21.25 ∧ b ∈ Icc (15.125:ℝ) 30.1875 ∧
        b-a ∈ Icc (5:ℝ) 8.9375 ∧ (extended g = true → b-a ≤ 8.625)
    | fourth =>
        if extended g then
            a ∈ Icc (15.125:ℝ) 30.1875 ∧ b ∈ Icc (28.125:ℝ) 31.5 ∧
            b-a ∈ Icc (4:ℝ) 8.5 ∧
            (g = late₂ → 29.6640625 ≤ b ∧ 5.875 ≤ b-a)
        else
            a ∈ Icc (15.125:ℝ) 23 ∧ b ∈ Icc (20.4375:ℝ) 31.5 ∧
            b-a ∈ Icc (5.3125:ℝ) 8.5

def ends (g : Pass) (b : ℝ) (last : Bool) : Layer → Prop
    | third => if extended g then last = false else
        (last = true ∧ 23 ≤ b) ∨ (last = false ∧ b ≤ 23)
    | fourth => last = true
    | _ => last = false

structure Domain (g : Pass) (k : Layer) (last : Bool) (a b : ℝ) : Prop where
    limits : bounds g a b k
    stop : ends g b last k
    earlier : ∀ j, prior g j → j.uses k → (j.envelope k).holds a b

theorem Domain.length {g k last a b} (h : Domain g k last a b) : 4 ≤ b-a := by
    have q := h.limits
    cases k <;> simp only [bounds] at q
    · linarith only [q.2.2.2.1]
    · linarith only [q.2.2.1]
    · linarith only [q.2.2.1]
    · linarith only [q.2.2.1.1]
    split at q
    · exact q.2.2.1.1
    linarith only [q.2.2.1]

structure Tag where
    layer : Layer
    neg : Bool
    last : Bool
    deriving DecidableEq

def centerTag : Tag := ⟨central,false,false⟩
def firstTag (l : Bool) : Tag := ⟨first,l,false⟩
def secondTag (l : Bool) : Tag := ⟨second,l,false⟩
def thirdTag (l e : Bool) : Tag := ⟨third,l,e⟩
def fourthTag (l : Bool) : Tag := ⟨fourth,l,true⟩

namespace Tag

variable (t : Tag)

def atLeft := t.neg && t.last
def atRight := !t.neg && t.last

def admits (g : Pass) (a b : ℝ) : Prop :=
    if t.neg then Domain g t.layer t.last (-b) (-a)
    else Domain g t.layer t.last a b

/-- The folded pilot edge uses 64 nodes per unit at the outer cut.
The late edge uses 128. For all exposed edges use the recorded steps. -/
def spacing (g : Pass) : ℤ × ℤ :=
    if t.layer = fourth ∧ extended g = false then (64,128) else g.steps t.layer

def dx (g : Pass) := if t.neg then (t.spacing g).2 else (t.spacing g).1
def dy (g : Pass) := if t.neg then (t.spacing g).1 else (t.spacing g).2

theorem regular (g : Pass) :
        0 < t.dx g ∧ t.dx g ≤ 128 ∧ 0 < t.dy g ∧ t.dy g ≤ 128 := by
    rcases t with ⟨k,l,e⟩
    cases k <;> cases g <;> cases l <;> decide +revert

theorem exposed (g : Pass) (u : g.uses t.layer) : t.spacing g = g.steps t.layer := by
    rw [spacing,if_neg]
    rintro ⟨e,h⟩
    rw [e] at u
    rcases u with rfl|rfl <;> contradiction

theorem length {g a b} (h : t.admits g a b) : 4 ≤ b-a := by
    unfold admits at h
    split at h
    · linarith only [h.length]
    exact h.length

end Tag

inductive Neighbors (g : Pass) : Tag → Tag → Prop
    | split (h : single g = true) : Neighbors g (firstTag true) (firstTag false)
    | left (h : single g = false) : Neighbors g (firstTag true) centerTag
    | right (h : single g = false) : Neighbors g centerTag (firstTag false)
    | firstL : Neighbors g (secondTag true) (firstTag true)
    | firstR : Neighbors g (firstTag false) (secondTag false)
    | secondL (e : Bool) : Neighbors g (thirdTag true e) (secondTag true)
    | secondR (e : Bool) : Neighbors g (secondTag false) (thirdTag false e)
    | thirdL : Neighbors g (fourthTag true) (thirdTag true false)
    | thirdR : Neighbors g (thirdTag false false) (fourthTag false)

theorem Neighbors.shared {g t u} (h : Neighbors g t u) :
        t.atRight = false ∧ u.atLeft = false ∧ t.dy g = u.dx g := by
    cases h <;> cases g <;> exact ⟨rfl,rfl,rfl⟩

end Shape

end

end Witsenhausen.Anchor
