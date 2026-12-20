import AnchorCalTolls

/-! A single outward account on either side of the retained core.
The endpoint mean, cut payment, price and continuation all use the
same population and the same side. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {p : Policy} {f : ℝ → ℝ} {l r m E : ℝ} {n k : ℕ} {P : Board n}

theorem Arc.center (h : Arc f l r) (q : 0 < m) : (h.law q).center = avg f := by
    apply mul_left_cancel₀ (h.law q).mass_pos.ne'
    rw [Cloud.mass_mul_center,h.mass q]
    exact h.eval q measurable_id

namespace Board

variable {L R : Vec (n+1)} {s : ℝ → ℝ}

theorem endpoint_eq (h : P.Live s L R) (u : P.Plan E) (i : Fin (n+1)) :
        P.endpoint s i = 0.01*(h.pop i).mass *
            ((h.pop i).center - avg (P.tile i).P.signal)^2 := by
    have a := h.band i
    rw [endpoint,Interval.diff,Pi.sub_def,avg_sub a.arc.small (u.nominal i).arc.small,
        Live.pop,Interval.Live.pop,a.arc.center,a.arc.mass]

def target (P : Board n) (l : Bool) :=
    if l then -avg (P.tile 0).P.signal else avg (P.tile (Fin.last n)).P.signal

def Live.tailPop (h : P.Live s L R) (l : Bool) : Cloud :=
    if l then (h.pop 0).mirror else h.pop (Fin.last n)

theorem Live.tail_eq (h : P.Geometry p.signal) (l : Bool) {a b : ℝ}
        (o : a < b) (m : Measurable (enc p l))
        (v : (if l then (-(P.tile 0).e,-(P.tile 0).c) else
            ((P.tile (Fin.last n)).c,(P.tile (Fin.last n)).e)) = (a,b)) :
        h.tailPop l = middlePop m o := by
    cases l
    · simp only [Bool.false_eq_true,if_false,Prod.mk.injEq] at v
      obtain ⟨rfl,rfl⟩ := v
      exact (h.band _).eq_pop p.measurable_signal
    simp only [if_true,Prod.mk.injEq] at v
    obtain ⟨rfl,rfl⟩ := v
    rw [tailPop,if_pos rfl,pop,(h.band 0).eq_pop p.measurable_signal,neg_pop]

end Board

structure Terms where
    limit : ℝ
    stiffness : ℝ
    cut : ℝ
    sensitivity : ℝ

def Terms.early : Terms := ⟨earlySide,1.058e-7/2,1e-8,4e-9⟩
def Terms.final : Terms := ⟨finalSide,5e-8,2e-12,7.5e-13⟩

def sideCost (H : Endpoint) (w : Terms) (θ b dx a : ℝ) (s g : ℝ → ℝ) (A : Cloud) :=
    w.stiffness*θ^2 + w.cut*dx^2 + 0.01*A.mass*(A.center-a)^2 +
    H.charge θ b + fringe s g b A

namespace Board

variable {T : Board (k+1)} {H : Endpoint} {θ : ℝ} {x : Bool → ℝ}

def Geometry.side (h : T.Geometry p.signal) (H : Endpoint) (w : Terms)
        (θ : ℝ) (x dx : Bool → ℝ) (l : Bool) :=
    sideCost H w θ (x l) (dx l) (T.target l) (enc p l) (dec p l) (h.tailPop l)

theorem Geometry.combine (h : T.Geometry p.signal) (m : Regular p) (u : T.Plan E)
        (e : T.Ends H E θ x) (w : Terms) (dx : Bool → ℝ) :
        h.ordered + (∑ j, h.award j) + h.side H w θ x dx false + h.side H w θ x dx true ≤
            (cost p).toReal + T.extras p.signal true + 2*w.stiffness*θ^2 +
            w.cut*dx false^2 + w.cut*dx true^2 + (H.charge θ (x false) + H.charge θ (x true)) := by
    have j := rays h m u
    rw [e.l,e.r,neg_neg] at j
    simp only [side,sideCost,Live.tailPop,target,extras,Bool.false_eq_true,if_false,
        if_true,Cloud.mass_mirror,Cloud.center_mirror,neg_sub_neg,endpoint_eq h u]
    rw [sub_sq_comm (avg (T.tile 0).P.signal)]
    linarith only [j]

end Board
variable {d j : ℕ} {T : Board (k+1)} {H : Endpoint} {θ base phaseRate gap : ℝ}
    {y : Bool → ℝ} {x : Bool → Vec (j+1)} {z : CutWeights j}

theorem Sheet.moving (u : Sheet T z x d true E (base + phaseRate*θ^2)
        (Board.endCost H y)) (a : T.Ends H E θ y)
        (h : T.Geometry p.signal) (m : Regular p) (c : Cells) (k₀ : z.Limits gap)
        (w : Terms) (e : w.cut = z.spent) (o : 2*w.stiffness ≤ phaseRate) :
        ∃ R, Residue z x gap R ∧
            base + (∑ i, h.award i) + R + T.profileCost p.signal +
            h.side H w θ y (fun l => x l (Fin.last j)) false +
            h.side H w θ y (fun l => x l (Fin.last j)) true ≤ (cost p).toReal := by
    obtain ⟨R,f,g⟩ := u.use h c k₀ (Nat.succ_pos _)
    have t := h.combine m u.plan a w (fun l => x l (Fin.last j))
    rw [e] at t
    unfold CutWeights.last at g
    exact ⟨R,f,by linarith only [g,t,a.prices,mul_le_mul_of_nonneg_right o (sq_nonneg θ)]⟩

theorem Sheet.fixed {T : Board (k+1)} (u : Sheet T z x d false E base 0)
        (ends : T.outsideL E + T.outsideR E = 0)
        (h : T.Geometry p.signal) (m : Regular p) (c : Cells)
        (k₀ : z.Limits gap) (no : z.spent = 0) :
        ∃ R, Residue z x gap R ∧ base + R + T.profileCost p.signal ≤ (cost p).toReal := by
    obtain ⟨R,f,g⟩ := u.use h c k₀ (Nat.succ_pos _)
    simp only [ends,Board.extras,CutWeights.last,no,zero_mul,add_zero,sub_zero,
        Bool.false_eq_true,if_false] at g
    exact ⟨R,f,g.trans (Board.basic h m u.plan)⟩

theorem Board.Geometry.nonnegative {T : Board (k+1)} (h : T.Geometry p.signal) :
        0 ≤ ∑ i, h.award i := Finset.sum_nonneg fun i _ => h.award_nn i

end Cal

end

end Witsenhausen.Anchor
