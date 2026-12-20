import AnchorCalLayout
import AnchorCalData

/-! Exact trial frames at a common physical phase. The central interval
is used once. All other negative intervals are reflected in both the
argument and the signal. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {n : ℕ}

def outward (θ : ℝ) (l : Bool) := if l then -θ else θ

theorem abs_outward (θ : ℝ) (l : Bool) : |outward θ l| = |θ| := by
    cases l <;> simp [outward]

structure Frame (n : ℕ) where
    edge : Bool → Fin (n+1) → ℝ
    coeff : Bool → Fin (n+1) → Fin 16 → ℝ

namespace Frame

variable (F : Frame n)

def prev (l : Bool) (i : Fin (n+1)) :=
    if i = 0 then -F.edge (!l) 0 else F.edge l (i-1)

def row (l : Bool) (i : Fin (n+1)) : Curve :=
    ⟨F.prev l i,F.edge l i,F.coeff l i,false⟩

def left (i : Fin (n+1)) : Curve :=
    ⟨-F.edge true i,-F.prev true i,F.coeff true i,true⟩

def short (F : Frame 4) : Fin 9 → Curve :=
    ![F.left 4,F.left 3,F.left 2,F.left 1,F.row false 0,F.row false 1,
        F.row false 2,F.row false 3,F.row false 4]

def long (F : Frame 5) : Fin 11 → Curve :=
    ![F.left 5,F.left 4,F.left 3,F.left 2,F.left 1,F.row false 0,F.row false 1,
        F.row false 2,F.row false 3,F.row false 4,F.row false 5]

theorem reflect_value (i : Fin (n+1)) (h : F.prev true i < F.edge true i) (x : ℝ) :
        (F.left i).physical (-x) = -(F.row true i).physical x := by
    have u : -(F.left i).up (-x) = (F.row true i).up x := by
        simp only [Curve.up,left,row,neg_sub_neg]
        field_simp [(sub_pos.mpr h).ne']
        ring
    simp only [Curve.physical,left,row,Bool.false_eq_true,if_false,if_true] at *
    simp_rw [u]

end Frame

def Nine.eval (c : Fin 10 → ℤ) (z : ℝ) :=
    (∑ i, (c i : ℝ) * Reference.mode z i) / 10^14

def Nine.atPhase (θ : ℝ) : Frame 4 :=
    ⟨fun l i => eval (edges i) (16*outward θ l/3),
        fun l i j => eval (curves i j) (16*outward θ l/3)⟩

def Eleven.atPhase (θ : ℝ) : Frame 5 :=
    ⟨fun l i => Reference.phasePoly (edges i) (200*outward θ l),
        fun l i j => Reference.phasePoly (curves i j) (200*outward θ l)⟩

def finalFrame (θ : ℝ) : Frame 5 :=
    ⟨fun l i => Reference.cut i (200*outward θ l),
        fun l i j => Reference.phasePoly (Reference.curves i j) (200*outward θ l)⟩

def early (e : Extended) := nine e (Nine.atPhase (midpoint e.toFirst)).short

def fixedBoard (q : Six) :=
    eleven q (fun _ => 39.125) (Eleven.atPhase (midpoint q.toFirst)).long false

def movingBoard (q : Six) := eleven q q.h (finalFrame (midpoint q.toFirst)).long true

theorem final_signal (q : Six) (l : Bool) (i : Fin 6) :
        ((finalFrame (midpoint q.toFirst)).row l i).physical =
            Reference.signal i (200*Reference.phase q l) := by
    have t : 200*outward (midpoint q.toFirst) (!l) = -(200*Reference.phase q l) := by
        cases l <;> simp [outward,Reference.phase]
    ext x
    simp only [Curve.physical,Frame.row,Frame.prev,finalFrame,Bool.false_eq_true,if_false,
        Curve.up,t]
    rfl

end Cal

end

end Witsenhausen.Anchor
