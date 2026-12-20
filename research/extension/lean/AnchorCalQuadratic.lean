import AnchorCalRows

/-! The witness test uses exactly the moving-endpoint Young factors.
Uncharged exterior constants must vanish. The seven or nine dimensional
comparison is applied to the mass, mean and shape costs simultaneously. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {n d : ℕ}

def endBand (i : Fin (n+1)) : Prop := i = 0 ∨ i = Fin.last n

instance (i : Fin (n+1)) : Decidable (endBand i) := by unfold endBand; infer_instance

def reserve (moving : Bool) (i : Fin (n+1)) : ℝ :=
    if moving ∧ endBand i then 0.028 else 0.038

theorem reserve_pos (moving : Bool) (i : Fin (n+1)) : 0 < reserve moving i := by
    unfold reserve
    split <;> norm_num

def feeFactor (moving : Bool) (j : Fin n) : Option Penalty :=
    if moving ∧ (j.val = 0 ∨ j.val+1 = n) then some .last else none

def factor (moving shape : Bool) (i : Fin (n+1)) : Option Penalty :=
    if moving then
        if endBand i then some (if shape then .shape else .mean)
        else if i.val = 1 ∨ i.val+1 = n then some .previous else none
    else none

def Link.weight (J : Link) := J.B.P.m / (J.A.m/J.A.P.m) * J.rates.K

namespace Board.Coordinates

variable {P : Board n} (C : Coordinates P d) (moving : Bool)
    (T : Fin (n+1) → Form d) (X Y : Vec (n+1))

def debitRow (j : Fin n) := (C.ratioRow j).charge (P.link j).weight (feeFactor moving j)
def centerRow (i : Fin (n+1)) :=
    (C.meanRow X Y i).charge (1/(reserve moving i*(P.tile i).m)) (factor moving false i)
def stdRow (i : Fin (n+1)) :=
    (C.shapeRow (T i) i).charge (1/(0.5*(P.tile i).m)) (factor moving true i)
def allSigned := Sum.elim (C.debitRow moving) (C.centerRow moving X Y)
def W (i : Fin (n+1)) := (T i).atVec (magnitude C.x)
def S (i : Fin (n+1)) := (C.shapeRow (T i) i).atVec (magnitude C.x)

def extra := (∑ j, (C.allSigned moving X Y j).extra) + ∑ i, (C.stdRow moving T i).extra

structure Test (D : ℝ) : Prop where
    loss : ∀ j, (C.debitRow moving j).Valid
    mean : ∀ i, (C.centerRow moving X Y i).Valid
    shape : ∀ i, (C.stdRow moving T i).Valid
    scaling : ∃ v : Vec d, Scaled (C.allSigned moving X Y) (C.stdRow moving T) C.Q v
    exterior : C.extra moving T X Y ≤ D

variable {C moving T X Y} {E D : ℝ}

theorem Valid.link_fee (h : C.Valid) (p : P.Plan E) (moving : Bool) (j : Fin n) :
        (C.debitRow moving j).budget C.x = (P.link j).fee := by
    rw [debitRow,Form.budget,h.ratio p]
    rfl

theorem Valid.band_expense (h : C.Valid) (p : P.Plan E) (moving : Bool)
        (T : Fin (n+1) → Form d) (X Y : Vec (n+1)) (i : Fin (n+1)) :
        (C.centerRow moving X Y i).budget C.x + (C.stdRow moving T i).budget (magnitude C.x) =
        P.expense (reserve moving) (C.S T) X Y i := by
    rw [centerRow,stdRow,Form.budget,Form.budget,h.mean p,expense,absorb,S]
    ring

theorem Test.valid_rows (k : C.Test moving T X Y D) (j : Fin n ⊕ Fin (n+1)) :
        (C.allSigned moving X Y j).Valid := by
    cases j with
    | inl j => exact k.loss j
    | inr i => exact k.mean i

theorem Test.cost (k : C.Test moving T X Y D) (h : C.Valid) (p : P.Plan E) :
        (∑ j, (P.link j).fee) + (∑ i, P.expense (reserve moving) (C.S T) X Y i) ≤
            0.83*energy C.Q C.x+D := by
    obtain ⟨v,g⟩ := k.scaling
    have j := g.spend k.valid_rows k.shape C.x
    rw [add_assoc (0.83*_)] at j
    apply le_trans _ (add_le_add (le_refl _) k.exterior)
    refine le_trans ?_ j
    rw [Fintype.sum_sum_type,add_assoc]
    simp only [allSigned,Sum.elim_inl,Sum.elim_inr,h.link_fee p,← Finset.sum_add_distrib,
        h.band_expense p]
    exact le_rfl

structure Comparison (C : Coordinates P d) (moving : Bool) (T : Fin (n+1) → Form d)
        (D : ℝ) : Prop where
    transport : ∀ i, Transport (P.tile i).P.a (P.tile i).P.b (P.tile i).c (P.tile i).e (C.W T i)
    rows : ∀ X Y, P.Secants X Y → C.Test moving T X Y D

variable {s : ℝ → ℝ} {l r : Vec (n+1)}

theorem Comparison.reduce (k : C.Comparison moving T D) (h : C.Valid)
        (p : P.Plan E) (a : P.Live s l r) (cells : Cells) :
        (∑ i, P.anchor i E) + (∑ i, P.kept (reserve moving) s i) -
            (0.83*energy C.Q C.x+D) ≤ a.ordered := by
    have z : P.Speeds (reserve moving) (C.W T) (C.S T) :=
        ⟨reserve_pos _,k.transport,fun i => h.shape p a (T i) i⟩
    obtain ⟨X,Y,t,e⟩ := p.account a cells z
    exact (sub_le_sub_left ((k.rows X Y t).cost h p) _).trans e

theorem calibrate {A B : Vec d} (k : C.Comparison moving T D) (h : C.Valid)
        (p : P.Plan E) (v : C.Tangent E A B) (a : P.Live s l r) (cells : Cells) :
        (∑ i, P.principal E i) - C.priceOfLinear A B + P.outsideL E + P.outsideR E -
        D + 0.169*energy C.Q C.x + (∑ i, P.kept (reserve moving) s i) ≤ a.ordered := by
    linarith only [k.reduce h p a cells,anchor_bound p h v]

end Board.Coordinates

end Cal

end

end Witsenhausen.Anchor
