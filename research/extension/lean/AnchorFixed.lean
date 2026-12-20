import AnchorCalLocations

/-! Fixed 39.125 calibration with the displacement information
retained for the next comparison and the triple correction. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

variable {p : Policy} {q : Six} {D : CGrid.Table}

theorem fixed_locate (n : fixedNarrow q) (f : |midpoint q.toFirst| < 0.00016817434)
        (l : Bool) (i : Fin 5) :
        q.atCut l i.castSucc ∈ Ioo (fixedCaps i).1 (fixedCaps i).2 := by
    have z : |200*outward (midpoint q.toFirst) l| ≤ 0.033634868 := by
        rw [abs_mul,abs_outward,abs_of_pos (by norm_num : (0:ℝ) < 200)]
        linarith only [f]
    obtain ⟨a,b⟩ := fixed_edges z i
    have d : |q.atCut l i.castSucc -
            Reference.phasePoly (Eleven.edges i.castSucc) (200*outward (midpoint q.toFirst) l)|
            < fixedWeights.limit i := n l i
    obtain ⟨c,e⟩ := abs_lt.mp d
    constructor <;> linarith only [a,b,c,e]

theorem final_locate (n : ∀ l i, |finalDelta q l i| < finalWeights.limit i)
        (f : |midpoint q.toFirst| < 0.00000232505) (l : Bool) (i : Fin 5) :
        q.atCut l i.castSucc ∈
            Ioo (Reference.limits i.castSucc).1 (Reference.limits i.castSucc).2 := by
    have z : |200*outward (midpoint q.toFirst) l| ≤ 0.00046501 := by
        rw [abs_mul,abs_outward,abs_of_pos (by norm_num : (0:ℝ) < 200)]
        linarith only [f]
    obtain ⟨a,b⟩ := final_edges z i
    have d : |q.atCut l i.castSucc -
            Reference.cut i.castSucc (200*outward (midpoint q.toFirst) l)|
            < Reference.allowance i.castSucc := n l i
    obtain ⟨c,e⟩ := abs_lt.mp d
    constructor <;> linarith only [a,b,c,e]

theorem fixed_ends (q : Six) :
        (fixedBoard q).outsideL 2e-12 + (fixedBoard q).outsideR 2e-12 = 0 := by
    let P := fixedBoard q
    have h (l : Bool) : (Eleven.atPhase (midpoint q.toFirst)).edge l 5 = 39.125 := by
        change Reference.phasePoly ![39125000000000000,0,0,0,0,0]
            (200*outward (midpoint q.toFirst) l) = _
        norm_num [Reference.phasePoly]
    have i : (P.tile 0).P.a = (P.tile 0).c := congrArg Neg.neg (h true)
    have j : (P.tile (Fin.last 10)).P.b = (P.tile (Fin.last 10)).e := h false
    change P.outsideL _ + P.outsideR _ = 0
    simp only [Board.outsideL,Board.outsideR,Board.lower,Board.upper,Board.changeL,
        Board.changeR,i,j,toll,dq,sub_self,abs_zero,mul_zero,zero_div,zero_add,neg_zero]

structure Fixed (p : Policy) (q : Six) : Prop where
    price : FixedPrice p q
    narrow : fixedNarrow q
    geometry : (fixedBoard q).Geometry p.signal
    sheet : fixedSheet q
    profiles : (fixedBoard q).profileCost p.signal < fixedGap

theorem fixed_calibration (a : CenterCells D) (b : ExteriorCells) (z : Shape.RatioCells)
        (c : Cells) (v : FixedCells) (r : Regular p) (j : Located p q)
        (n : narrowed q.toExtended) (cap : (cost p).toReal < provisional) : Fixed p q := by
    have y : fixedZone q := ⟨j.terminal.shift,n,j.terminal.y⟩
    have h := v.sheet q y
    have g : (fixedBoard q).Geometry p.signal :=
        eleven_geometry r (sites a b z r j.ranked) j v.mass z.cuts
            (x := fun _ => 39.125) (fun _ => le_rfl) (fun l => (j.fixed l).2.1.le) _ false
    obtain ⟨R,u,t⟩ := Sheet.fixed h (fixed_ends q) g r c fixed_limits rfl
    have nn := g.profile_total (Sheet.plan h)
    have e : fixedFloor + 1.06e-7*(midpoint q.toFirst)^2 ≤ (cost p).toReal :=
        le_trans ((le_add_of_nonneg_right u.nonneg).trans (le_add_of_nonneg_right nn)) t
    have d : R + (fixedBoard q).profileCost p.signal < fixedGap := by
        unfold fixedGap
        linarith only [t,cap,sq_nonneg (midpoint q.toFirst)]
    have w := u.bounds (lt_of_le_of_lt (le_add_of_nonneg_right nn) d)
    exact ⟨⟨e,fixed_locate w (fixed_phase e cap)⟩,w,g,h,
        lt_of_le_of_lt (le_add_of_nonneg_left u.nonneg) d⟩

end Cal

end

end Witsenhausen.Anchor
