import AnchorCalAxes

/-! Construction of the signed mass and mean rows and of the
unsigned shape rows. Their values at the actual coordinates are the
correction terms from the rank and pair calculations. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal.Board.Coordinates

open Shape

variable {n d : ℕ} {P : Board n} {C : Coordinates P d} {E : ℝ}

def fractional (C : Coordinates P d) (i : Fin (n+1)) : Form d :=
    ((C.right i).sub (C.left i)).scale (1/(P.tile i).P.m)

def ratioRow (C : Coordinates P d) (j : Fin n) : Form d :=
    if P.rev j then (C.fractional j.castSucc).sub (C.fractional j.succ)
    else (C.fractional j.succ).sub (C.fractional j.castSucc)

def amountRow (C : Coordinates P d) (j : Fin n) :=
    (C.ratioRow j).scale (P.link j).B.P.m

def leftRow (C : Coordinates P d) : Fin (n+1) → Form d := Fin.cases (Form.bias 0) C.amountRow

def rightRow (C : Coordinates P d) : Fin (n+1) → Form d := Fin.lastCases (Form.bias 0) C.amountRow

def meanRow (C : Coordinates P d) (X Y : Vec (n+1)) (i : Fin (n+1)) :=
    let a := (P.tile i).P
    let μ := avg (Shape.Q a.a a.b)
    let h := ((C.leftRow i).scale (avg (P.left i).H)).plus
        ((C.rightRow i).scale (avg (P.right i).H))
    let g := ((C.left i).scale (μ-X i)).plus ((C.right i).scale (Y i-μ))
    h.sub (g.scale (1/25))

def shapeRow (C : Coordinates P d) (T : Form d) (i : Fin (n+1)) :=
    let h := ((C.leftRow i).mag.scale (P.left i).dev).plus
        ((C.rightRow i).mag.scale (P.right i).dev)
    h.plus (T.scale (1/25))

theorem Valid.fraction (h : C.Valid) (p : P.Plan E) (i : Fin (n+1)) :
        (C.fractional i).atVec C.x = (P.tile i).m / (P.tile i).P.m - 1 := by
    rw [fractional,Form.at_scale,Form.at_sub,h.right_eval,h.left_eval p]
    have z : 0 < (P.tile i).P.m := (p.nominal i).pos
    have j : (P.tile i).m = (P.tile i).P.m + P.changeR i - P.changeL i := by
        unfold Interval.m Curve.m changeR changeL
        rw [mass_eq (p.actual i).le,mass_eq (p.nominal i).ordered.le,dq,dq]
        ring
    rw [j]
    field_simp
    ring

theorem Valid.ratio (h : C.Valid) (p : P.Plan E) (j : Fin n) :
        (C.ratioRow j).atVec C.x =
        let J := P.link j
        delta J.A.P.m J.B.P.m J.A.m J.B.m := by
    unfold ratioRow link Link.A Link.B delta
    dsimp only
    split <;> rw [Form.at_sub,h.fraction p,h.fraction p] <;> ring

theorem Valid.left_amount (h : C.Valid) (p : P.Plan E) (i : Fin (n+1)) :
        (C.leftRow i).atVec C.x = (P.left i).factor := by
    refine Fin.cases ?_ (fun j => ?_) i
    · exact Form.at_bias _ _
    rw [leftRow,Fin.cases_succ,amountRow,Form.at_scale,h.ratio p,left_succ]
    rfl

theorem Valid.right_amount (h : C.Valid) (p : P.Plan E) (i : Fin (n+1)) :
        (C.rightRow i).atVec C.x = (P.right i).factor := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · rw [rightRow,Fin.lastCases_last,right_last,Form.at_bias]
      rfl
    rw [rightRow,Fin.lastCases_castSucc,amountRow,Form.at_scale,h.ratio p,right_cast]
    rfl

theorem Valid.mean (h : C.Valid) (p : P.Plan E) (X Y : Vec (n+1)) (i : Fin (n+1)) :
        (C.meanRow X Y i).atVec C.x = P.mean X Y i := by
    simp only [meanRow,Form.at_sub,Form.at_plus,Form.at_scale,h.left_amount p,
        h.right_amount p,h.left_eval p,h.right_eval,Board.mean,meanCharge,changeL,changeR]
    ring

theorem Valid.shape {s : ℝ → ℝ} {l r : Vec (n+1)} (h : C.Valid) (p : P.Plan E)
        (a : P.Live s l r) (T : Form d) (i : Fin (n+1)) :
        P.maxShape i (T.atVec (magnitude C.x)) ≤ (C.shapeRow T i).atVec (magnitude C.x) := by
    obtain ⟨v,w⟩ := p.slots a i
    have j := (C.leftRow i).at_mag C.x
    have k := (C.rightRow i).at_mag C.x
    rw [h.left_amount p] at j
    rw [h.right_amount p] at k
    have x := mul_le_mul_of_nonneg_right j ((sd_nn _).trans v.limit)
    have y := mul_le_mul_of_nonneg_right k ((sd_nn _).trans w.limit)
    simp only [shapeRow,Form.at_plus,Form.at_scale,maxShape]
    linarith only [x,y]

end Cal.Board.Coordinates

end

end Witsenhausen.Anchor
