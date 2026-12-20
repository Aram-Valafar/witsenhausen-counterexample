import AnchorCalEdge

/-! Bookkeeping of a finite calibration. The grid, coefficients and
price tables contain only scalars and finite arrays. Live profiles enter
separately and are absent from the cell tests. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

inductive Slot where
    | cap (P : Curve)
    | near (J : Link)
    | far (J : Link)

namespace Slot

def model : Slot → ℝ → ℝ
    | .cap P => solo P.signal
    | .near J | .far J => J.model

def H : Slot → ℝ → ℝ
    | .cap _ => fun _ => 0
    | .near J => J.leftH
    | .far J => J.rightH

def factor : Slot → ℝ
    | .cap _ => 0
    | .near J | .far J => J.amount

def dev : Slot → ℝ
    | .cap _ => 0
    | .near J => J.leftDev
    | .far J => J.rightDev

def due (K : Slot) (I : Interval) (s : ℝ → ℝ) :=
    incident I.m I.P.signal (I.signal s) K.model K.factor K.H

structure Valid (K : Slot) : Prop where
    mod : Moderate K.model
    small : Small K.H
    limit : sd K.H ≤ K.dev

theorem endpoint {P : Curve} (h : P.Test) : Valid (cap P) :=
    ⟨h.arc.solo_mod,small_const _,by simp [H,dev,sd,variance,avg]⟩

theorem ends {J : Link} (p : J.L.P.Test) (q : J.R.P.Test) (a : 0 < J.L.m)
        (b : 0 < J.R.m) (e : J.Test) : Valid (near J) ∧ Valid (far J) :=
    ⟨⟨J.moderate p q,(J.small p q a b).1,(J.deviations e).1⟩,
        ⟨J.moderate p q,(J.small p q a b).2,(J.deviations e).2⟩⟩

theorem last_bound {s : ℝ → ℝ} {l r : ℝ} {I : Interval}
        (h : I.Live s l r) (p : I.P.Test) : (cap I.P).due I s ≤ h.pop.D/2 := by
    have t := single_support p.arc h.arc h.pos p.width h.width
    unfold due incident
    simp only [model,factor,mul_zero,zero_mul,add_zero]
    unfold pay
    unfold capPay at t
    unfold Interval.Live.pop
    linarith only [t]

end Slot

structure Board (n : ℕ) where
    tile : Fin (n+1) → Interval
    rev : Fin n → Bool
    last : Fin n → Bool
    rates : Fin n → RateBox

namespace Board

variable {n : ℕ} (P : Board n)

def link (j : Fin n) : Link :=
    ⟨P.rev j,P.last j,P.rates j,P.tile j.castSucc,P.tile j.succ⟩

def left : Fin (n+1) → Slot :=
    Fin.cases (.cap (P.tile 0).P) (fun j => .far (P.link j))

def right : Fin (n+1) → Slot :=
    Fin.lastCases (.cap (P.tile (Fin.last n)).P) (fun j => .near (P.link j))

theorem left_zero : P.left 0 = .cap (P.tile 0).P := rfl

theorem right_last : P.right (Fin.last n) = .cap (P.tile (Fin.last n)).P := by
    simp [right]

theorem left_succ (j : Fin n) : P.left j.succ = .far (P.link j) := by simp [left]

theorem right_cast (j : Fin n) : P.right j.castSucc = .near (P.link j) := by simp [right]

def risk (i : Fin (n+1)) :=
    riskTotal (P.tile i).P.signal (P.left i).model (P.right i).model

def error (i : Fin (n+1)) :=
    let f := (P.tile i).P
    signalError f.a f.b f.signal (P.left i).model (P.right i).model

def initial (i : Fin (n+1)) :=
    let f := (P.tile i).P
    price f.a f.b f.signal (P.risk i)

def lower (i : Fin (n+1)) :=
    let I := P.tile i
    toll I.P.a I.c (I.P.signal 0) (P.risk i 0)

def upper (i : Fin (n+1)) :=
    let I := P.tile i
    toll I.P.b I.e (I.P.signal 1) (P.risk i 1)

def remainder (i : Fin (n+1)) (E : ℝ) :=
    let I := P.tile i
    tangentDebit I.P.a I.P.b I.c I.e E

def anchor (i : Fin (n+1)) (E : ℝ) :=
    P.initial i + P.upper i - P.lower i - P.remainder i E

def kept (κ : Vec (n+1)) (s : ℝ → ℝ) (i : Fin (n+1)) :=
    retained (P.tile i).m (κ i) ((P.tile i).diff s)

structure Plan (E : ℝ) : Prop where
    nominal : ∀ i, (P.tile i).P.Test
    actual : ∀ i, (P.tile i).c < (P.tile i).e
    adjacent : ∀ j : Fin n, (P.tile j.castSucc).P.b = (P.tile j.succ).P.a
    matchCut : ∀ j : Fin n, (P.tile j.castSucc).e = (P.tile j.succ).c
    pair : ∀ j, (P.link j).Test
    residual : ∀ i, ∀ t ∈ Ioo (0:ℝ) 1, |P.error i t| ≤ E

structure Live (s : ℝ → ℝ) (l r : Vec (n+1)) : Prop where
    band : ∀ i, (P.tile i).Live s (l i) (r i)
    pair : ∀ j : Fin n, Range (P.last j) (P.tile j.castSucc).m (P.tile j.succ).m
        (l j.castSucc) (r j.castSucc) (l j.succ) (r j.succ)

variable {P} {s : ℝ → ℝ} {l r : Vec (n+1)} {E : ℝ}

theorem Plan.ends (b : P.Plan E) (a : P.Live s l r) (j : Fin n) :
        Slot.Valid (.near (P.link j)) ∧ Slot.Valid (.far (P.link j)) :=
    Slot.ends (b.nominal _) (b.nominal _) (a.band _).pos (a.band _).pos (b.pair j)

theorem Plan.slots (b : P.Plan E) (a : P.Live s l r) (i : Fin (n+1)) :
        (P.left i).Valid ∧ (P.right i).Valid := by
    constructor
    · refine Fin.cases ?_ (fun j => ?_) i
      · exact Slot.endpoint (b.nominal _)
      rw [left_succ]
      exact (b.ends a j).2
    refine Fin.lastCases ?_ (fun j => ?_) i
    · rw [right_last]
      exact Slot.endpoint (b.nominal _)
    rw [right_cast]
    exact (b.ends a j).1

end Board

end Cal

end

end Witsenhausen.Anchor
