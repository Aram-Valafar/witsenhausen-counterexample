import AnchorCalChecks

/-! The two eleven-band boards use a single cut vector on both sides of
each tile boundary. Their nominal frames use reflected Chebyshev rows. -/

open Set

namespace Witsenhausen.Anchor.Discharge.BoardEnds

open Cal

noncomputable section

private theorem long_adjacent (F : Frame 5) (j : Fin 10) :
        (F.long j.castSucc).b = (F.long j.succ).a := by
    fin_cases j <;> rfl

theorem fixed_adjacent (q : Six) (_ : fixedZone q) (j : Fin 10) :
        ((fixedBoard q).tile j.castSucc).P.b = ((fixedBoard q).tile j.succ).P.a :=
    long_adjacent (Eleven.atPhase (midpoint q.toFirst)) j

theorem final_adjacent (q : Six) (_ : finalZone q) (j : Fin 10) :
        ((movingBoard q).tile j.castSucc).P.b = ((movingBoard q).tile j.succ).P.a :=
    long_adjacent (finalFrame (midpoint q.toFirst)) j

theorem fixed_match (q : Six) (_ : fixedZone q) (j : Fin 10) :
        ((fixedBoard q).tile j.castSucc).e = ((fixedBoard q).tile j.succ).c := rfl

theorem final_match (q : Six) (_ : finalZone q) (j : Fin 10) :
        ((movingBoard q).tile j.castSucc).e = ((movingBoard q).tile j.succ).c := rfl

private theorem outer_cut (z : ℝ) : Reference.cut 5 z = Endpoint.final.x := by
    have last : Reference.edges 5 = ![40375000000000000, 0, 0, 0, 0, 0] := rfl
    rw [Reference.cut, last]
    norm_num [Reference.phasePoly, Endpoint.final]

theorem ends_left (q : Six) (_ : finalZone q) :
        ((movingBoard q).tile 0).P.a = -Endpoint.final.x :=
    congrArg Neg.neg (outer_cut (200 * outward (midpoint q.toFirst) true))

theorem ends_right (q : Six) (_ : finalZone q) :
        ((movingBoard q).tile (Fin.last 10)).P.b = Endpoint.final.x :=
    outer_cut (200 * outward (midpoint q.toFirst) false)

theorem ends_l (q : Six) (_ : finalZone q) : ((movingBoard q).tile 0).c = -q.h true := rfl

theorem ends_r (q : Six) (_ : finalZone q) :
        ((movingBoard q).tile (Fin.last 10)).e = q.h false := rfl

end

end Witsenhausen.Anchor.Discharge.BoardEnds
