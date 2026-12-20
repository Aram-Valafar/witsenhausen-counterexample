import AnchorRankBoxes
import AnchorTerminalMean

/-! Transfer the uniform bounds on the ordered eleven-row board to the
outward convention of Matched. At the shared endpoints only the inward
one-sided value of the encoder enters. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Reference

def innerBand (i : Fin 7) : Fin 11 := ⟨i.val+2,by omega⟩
def bandIndex (i : Fin 7) : Fin 4 := ![3,2,1,0,1,2,3] i

structure RankCells : Prop where
    fixed : ∀ i, Corners (fixedRate (bandIndex i)) fixedBoxes (innerBand i)
    final : ∀ l i, Corners (finalRate i) finalBoxes (slot l i)

variable {q : Six} {p : Policy} {l : Bool} {i : Index}

theorem final_trace (u : RankCells) (h : Inside (movingBoard q) finalBoxes)
        (g : (movingBoard q).Geometry p.signal) (w : finalSheet q)
        (d : (movingBoard q).profileCost p.signal < finalGap)
        (m : Slopes (movingBoard q) p) (l : Bool) (i : Index) :
        let I := (movingBoard q).tile (slot l i)
        I.c < I.e ∧ I.P.a < I.P.b ∧ ∀ x ∈ Icc I.c I.e, ∀ y ∈ Icc I.P.a I.P.b,
            rank I.c I.e x = rank I.P.a I.P.b y →
            |insideValue p.signal I.c I.e x-I.P.physical y| < Reference.uniform i := by
    have a := g.band (slot l i)
    have b := (Sheet.plan w).nominal (slot l i)
    have t := final_rate i
    have v := (u.final l i).fits h t.positive a.ordered b.ordered
    have k := v.tube t a.ordered b.ordered
    exact ⟨a.ordered,b.ordered,fun _ x _ y e =>
        k.traces (m _) b (a.small b) (Board.Live.payment g (Sheet.plan w) d _) x y e⟩

theorem matched (u : RankCells) (h : Inside (movingBoard q) finalBoxes)
        (g : (movingBoard q).Geometry p.signal) (w : finalSheet q)
        (d : (movingBoard q).profileCost p.signal < finalGap)
        (r : Regular p) (j : Located p q) (l : Bool) (i : Index) : Matched p q l i := by
    have v := final_trace u h g w d (final_slopes r j) l i
    have a := actual_limits q l i
    have b := reference_limits q l i
    cases l
    · simp only [Bool.false_eq_true,if_false,Prod.mk.injEq] at a b
      simp only [a.1,a.2,b.1,b.2,right_value] at v
      exact v.2.2
    simp only [if_true,Prod.mk.injEq] at a b
    simp only [a.1,a.2,b.1,b.2,neg_lt_neg_iff] at v
    intro x hx y hy e
    have t := v.2.2 (-x) ⟨neg_le_neg hx.2,neg_le_neg hx.1⟩ (-y)
        ⟨neg_le_neg hy.2,neg_le_neg hy.1⟩ (by rw [rank_neg v.1,rank_neg v.2.1,e])
    rw [trace_neg r v.1,left_value _ _ v.2.1,neg_sub_neg,abs_sub_comm] at t
    exact t

theorem fixed_error (u : RankCells) (f : Fixed p q) (r : Regular p)
        (j : Located p q) (cap : (cost p).toReal < provisional) (i : Fin 7)
        (t : ℝ) (ht : t ∈ Ioo (0:ℝ) 1) :
        |((fixedBoard q).tile (innerBand i)).diff p.signal t| < fixedWidth (bandIndex i) := by
    have a := f.geometry.band (innerBand i)
    have b := (Sheet.plan f.sheet).nominal (innerBand i)
    have y := fixed_rate (bandIndex i)
    have v := (u.fixed i).fits (fixed_inside f cap) y.positive a.ordered b.ordered
    have k := v.tube y a.ordered b.ordered
    have e := k.error (fixed_slopes r j _) b (a.small b)
        (Board.Live.payment f.geometry (Sheet.plan f.sheet) f.profiles _) t (Ioo_subset_Icc_self ht)
    rw [Interval.closure,interior_value p.signal (Shape.Q_interior a.ordered ht)] at e
    exact e

theorem final_population (g : (movingBoard q).Geometry p.signal) (r : Regular p)
        (o : Located p q) (l : Bool) :
        g.tailPop l = middlePop (r.ordered_side l).measurable (o.step l).band.ordered := by
    apply Board.Live.tail_eq g
    cases l
    · rfl
    change (- -q.y true,- -q.h true) = _
    rw [neg_neg,neg_neg]

theorem prior_debit (u : RankCells) (h : Inside (movingBoard q) finalBoxes)
        (g : (movingBoard q).Geometry p.signal) (w : finalSheet q)
        (d : (movingBoard q).profileCost p.signal < finalGap) (l : Bool) :
        |(g.tailPop l).center-(movingBoard q).target l| < 0.00187328 := by
    have a := g.band (slot l 5)
    have b := (Sheet.plan w).nominal (slot l 5)
    have v := (u.final l 5).fits h (final_rate 5).positive a.ordered b.ordered
    have m : (g.tailPop l).mass = ((movingBoard q).tile (slot l 5)).m := by
        cases l
        · exact a.arc.mass a.pos
        rw [Board.Live.tailPop,if_pos rfl,Cloud.mass_mirror]
        exact a.arc.mass a.pos
    have t := (Board.Live.tail_debit g (Sheet.plan w) l).trans_lt d
    have i := (final_rate 5).mean
    rw [m] at t
    have o : ((movingBoard q).tile (slot l 5)).m * (0.0019*(finalRate 5).offset^2)
            ≥ finalGap := i.trans (mul_le_mul_of_nonneg_right v.mass (by positivity))
    have k := t.trans_le o
    rw [mul_assoc,mul_left_comm] at k
    have j := (mul_lt_mul_iff_right₀ (by norm_num : (0:ℝ) < 0.0019)).mp
        ((mul_lt_mul_iff_right₀ a.pos).mp k)
    exact (abs_lt.mpr (abs_lt_of_sq_lt_sq' j (final_rate 5).offset)).trans (by
        change (0.001873275795:ℝ) < 0.00187328; norm_num)

theorem prior_estimate {a : Chart} (u : RankCells) (h : Inside (movingBoard a.toSix) finalBoxes)
        (g : (movingBoard a.toSix).Geometry p.signal) (w : finalSheet a.toSix)
        (d : (movingBoard a.toSix).profileCost p.signal < finalGap)
        (r : Regular p) (o : Located p a.toSix) (z : FinalCells)
        (t : |midpoint a.toFirst| < 0.000168175) (l : Bool) :
        |priorMean p a l - 35.89975556| ≤ 0.00187328 + 3e-9 + 1.27*|midpoint a.toFirst| := by
    have q := prior_debit u h g w d l
    rw [final_population g r o l,center_eq,← mean_eq (o.step l).band.ordered] at q
    unfold priorMean
    linarith only [q,z.mean a.toSix t l,abs_sub_le (bandMean p l (a.y l) (a.h l))
        ((movingBoard a.toSix).target l) 35.89975556]

end Cal

end

end Witsenhausen.Anchor
