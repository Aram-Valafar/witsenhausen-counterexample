import AnchorCalForms

/-! Each noncentral axis is a signed probability displacement. The
two central cuts share one signed physical half-width. Grouping signed
terms before taking absolute values preserves the central cancellation. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {n d : ℕ}

structure Axis.Valid (a : Axis d) (x : Vec d) (j b e : ℝ) : Prop where
    location : dq b e = a.factor * x a.index
    jump : 0 ≤ j
    pos : 0 < a.density
    lower : a.physical = true → (e-b)^2 = (x a.index)^2 ∧
        (∀ y ∈ uIcc b e, a.density ≤ sourcePDF y) ∧ a.scale ≤ j*a.density/25
    upper : a.physical = false → a.factor = 1 ∧
        (∀ y ∈ uIcc b e, sourcePDF y ≤ a.density) ∧ a.scale*a.density ≤ j/25

theorem Axis.Valid.paid {a : Axis d} {x : Vec d} {j b e : ℝ} (k : a.Valid x j b e) :
        a.scale*x a.index^2 ≤ 2/25*j*bend b e := by
    cases z : a.physical
    · obtain ⟨f,g,r⟩ := k.upper z
      have p := k.location
      rw [f,one_mul] at p
      have u := bend_probability g
      rw [p] at u
      apply le_of_mul_le_mul_left _ k.pos
      linarith only [mul_le_mul_of_nonneg_left u k.jump,
          mul_le_mul_of_nonneg_right r (sq_nonneg (x a.index))]
    obtain ⟨f,g,r⟩ := k.lower z
    have u := bend_physical g
    rw [f] at u
    linarith only [mul_le_mul_of_nonneg_left u k.jump,
        mul_le_mul_of_nonneg_right r (sq_nonneg (x a.index))]

namespace Board

variable (P : Board n) (E : ℝ)

def jump (j : Fin n) :=
    (P.tile j.succ).P.signal 0 - (P.tile j.castSucc).P.signal 1

def tie (j : Fin n) :=
    let i := j.castSucc
    let k := j.succ
    let b := (P.tile i).P.b
    (((P.tile i).P.signal 1-b)^2/25 + P.risk i 1) -
        (((P.tile k).P.signal 0-b)^2/25 + P.risk k 0)

def drag (i : Fin (n+1)) := 0.1*E*((P.tile i).P.b-(P.tile i).P.a)

def changeL (i : Fin (n+1)) := dq (P.tile i).P.a (P.tile i).c
def changeR (i : Fin (n+1)) := dq (P.tile i).P.b (P.tile i).e

def outsideL := -P.lower 0 - P.drag E 0 * |P.changeL 0|
def outsideR := P.upper (Fin.last n) - P.drag E (Fin.last n) * |P.changeR (Fin.last n)|

def axisCost (j : Fin n) :=
    P.upper j.castSucc - P.lower j.succ -
        (P.drag E j.castSucc + P.drag E j.succ) * |P.changeR j.castSucc|

def principal (i : Fin (n+1)) := P.initial i - (P.tile i).m*(10000*E^2)

variable {P E}

theorem Plan.tied (p : P.Plan E) (j : Fin n) :
        P.changeL j.succ = P.changeR j.castSucc := by
    rw [changeL,changeR,p.adjacent,p.matchCut]

theorem Plan.split (p : P.Plan E) :
        (∑ i, P.anchor i E) =
            (∑ i, P.principal E i) + P.outsideL E + P.outsideR E + ∑ j, P.axisCost E j := by
    let L i := -P.lower i - P.drag E i * |P.changeL i|
    let R i := P.upper i - P.drag E i * |P.changeR i|
    have e (i : Fin (n+1)) : P.anchor i E = P.principal E i + L i + R i := by
        unfold anchor principal L R remainder tangentDebit drag changeL changeR Interval.m
        ring
    have g (j : Fin n) : R j.castSucc + L j.succ = P.axisCost E j := by
        unfold R L axisCost
        rw [p.tied]
        ring
    simp_rw [e]
    rw [Finset.sum_add_distrib,Finset.sum_add_distrib,add_assoc,adjacent_sum L R]
    simp_rw [g]
    change _ + (P.outsideL E + P.outsideR E + _) = _
    ring

theorem Plan.crossing (p : P.Plan E) (j : Fin n) :
        P.upper j.castSucc - P.lower j.succ =
        P.changeR j.castSucc * P.tie j +
            2/25*P.jump j*bend (P.tile j.castSucc).P.b (P.tile j.castSucc).e := by
    unfold upper lower
    dsimp only
    rw [← p.adjacent,← p.matchCut,jump_toll]
    rfl

structure Coordinates (P : Board n) (d : ℕ) where
    axis : Fin n → Axis d
    x : Vec d

namespace Coordinates

variable (C : Coordinates P d)

def Q := byAxis C.axis (fun j => (C.axis j).scale)
def signed := byAxis C.axis (fun j => (C.axis j).factor * P.tie j)
def fees (E : ℝ) := byAxis C.axis (fun j =>
    (P.drag E j.castSucc + P.drag E j.succ) * |(C.axis j).factor|)

def internal (j : Fin n) : Form d := Form.single (C.axis j).index (C.axis j).factor

def left : Fin (n+1) → Form d := Fin.cases (Form.bias (P.changeL 0)) C.internal
def right : Fin (n+1) → Form d :=
    Fin.lastCases (Form.bias (P.changeR (Fin.last n))) C.internal

def Valid := ∀ j, (C.axis j).Valid C.x (P.jump j) (P.tile j.castSucc).P.b (P.tile j.castSucc).e

variable {C}

theorem Valid.left_eval (h : C.Valid) (p : P.Plan E) (i : Fin (n+1)) :
        (C.left i).atVec C.x = P.changeL i := by
    refine Fin.cases ?_ (fun j => ?_) i
    · exact Form.at_bias _ _
    rw [left,Fin.cases_succ,internal,Form.at_single,p.tied]
    exact (h j).location.symm

theorem Valid.right_eval (h : C.Valid) (i : Fin (n+1)) :
        (C.right i).atVec C.x = P.changeR i := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · simp [right,Form.at_bias]
    rw [right,Fin.lastCases_castSucc,internal,Form.at_single]
    exact (h j).location.symm

def linear (C : Coordinates P d) (E : ℝ) (i : Fin d) :=
    C.signed i*C.x i - C.fees E i * |C.x i|

theorem Valid.sum (h : C.Valid) (p : P.Plan E) :
        energy C.Q C.x + (∑ i, C.linear E i) ≤ ∑ j, P.axisCost E j := by
    have k (j : Fin n) :
            (C.axis j).scale * C.x (C.axis j).index ^ 2 +
            ((C.axis j).factor * P.tie j) * C.x (C.axis j).index -
            ((P.drag E j.castSucc + P.drag E j.succ) * |(C.axis j).factor|) *
                magnitude C.x (C.axis j).index ≤ P.axisCost E j := by
        rw [axisCost,p.crossing,changeR,(h j).location,abs_mul,magnitude]
        linarith only [(h j).paid]
    have t := Finset.sum_le_sum (s := Finset.univ) fun j _ => k j
    rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,regroup_sq,regroup,regroup] at t
    simp only [Q,linear,Finset.sum_sub_distrib,signed,fees]
    rw [← add_sub_assoc]
    exact t

def priceOfLinear (C : Coordinates P d) (A B : Vec d) :=
    ∑ i, (A i/2)^2/(0.001*C.Q i-B i)

structure Tangent (C : Coordinates P d) (E : ℝ) (A B : Vec d) : Prop where
    room : ∀ i, B i < 0.001*C.Q i
    estimate : ∀ i, |C.signed i| + C.fees E i ≤ A i + B i * |C.x i|

theorem Tangent.bound {A B : Vec d} (p : C.Tangent E A B) :
        -C.priceOfLinear A B ≤ 0.001*energy C.Q C.x + ∑ i, C.linear E i := by
    rw [energy,priceOfLinear,Finset.mul_sum,← Finset.sum_add_distrib,← Finset.sum_neg_distrib]
    apply Finset.sum_le_sum
    intro i _
    have t := mul_le_mul_of_nonneg_right (p.estimate i) (abs_nonneg (C.x i))
    have l := neg_le_abs (C.signed i*C.x i)
    rw [abs_mul] at l
    rw [add_mul,add_mul,mul_assoc,← pow_two (|C.x i|),sq_abs] at t
    have y := pay_square (x := -|C.x i|) (A := A i/2) (sub_pos.mpr (p.room i))
    rw [neg_sq,sq_abs] at y
    unfold linear
    linarith only [l,t,y]

theorem anchor_bound {A B : Vec d} (p : P.Plan E) (h : C.Valid) (v : C.Tangent E A B) :
        (∑ i, P.principal E i) - C.priceOfLinear A B +
        P.outsideL E + P.outsideR E + 0.999*energy C.Q C.x ≤ ∑ i, P.anchor i E := by
    rw [p.split]
    linarith only [h.sum p,v.bound]

end Coordinates

end Board

end Cal

end

end Witsenhausen.Anchor
