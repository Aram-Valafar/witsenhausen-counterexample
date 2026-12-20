import AnchorCalPayment

/-! The three finite trial and comparison tests. Quantifiers here
range over scalar cut positions, scalar phases and finite arrays.
The phase is recomputed from the physical pair of central cuts. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

def shortCuts (e : Extended) (l : Bool) : Vec 4 := ![e.t l,e.v l,e.u l,e.w l]

def earlyDelta (e : Extended) (l : Bool) (i : Fin 4) :=
    shortCuts e l i - (Nine.atPhase (midpoint e.toFirst)).edge l i.castSucc

def wideDelta (q : Six) (F : Frame 5) (l : Bool) (i : Fin 5) :=
    q.atCut l i.castSucc - F.edge l i.castSucc

def fixedDelta (q : Six) := wideDelta q (Eleven.atPhase (midpoint q.toFirst))
def finalDelta (q : Six) := wideDelta q (finalFrame (midpoint q.toFirst))

def narrowed (e : Extended) :=
    ∀ l i, |earlyDelta e l i| < earlyWeights.limit i

def fixedNarrow (q : Six) := ∀ l i, |fixedDelta q l i| < fixedWeights.limit i

def fixedZone (q : Six) : Prop :=
    |midpoint q.toFirst| < 0.004047 ∧ narrowed q.toExtended ∧
        ∀ l, q.y l ∈ Ioo (31.7788:ℝ) 32.221

def finalZone (q : Six) : Prop :=
    |midpoint q.toFirst| < 0.000168175 ∧ fixedNarrow q ∧
        ∀ l, q.h l ∈ Ioo (39.125:ℝ) 42.3125

def shortSheet (e : Extended) :=
    Sheet (early e) earlyWeights (earlyDelta e) 7 true 2e-12
        (earlyFloor + 1.058e-7*(midpoint e.toFirst)^2) (Board.endCost Endpoint.early e.moving)

def fixedSheet (q : Six) :=
    Sheet (fixedBoard q) fixedWeights (fixedDelta q) 9 false 2e-12
        (fixedFloor + 1.06e-7*(midpoint q.toFirst)^2) 0

def finalSheet (q : Six) :=
    Sheet (movingBoard q) finalWeights (finalDelta q) 9 true 3e-14
        (finalBase + 1.06e-7*(midpoint q.toFirst)^2) (Board.endCost Endpoint.final q.h)

structure ShortCells : Prop where
    sheet : ∀ e, (∀ l, RankBox e l) → Moving e → shortSheet e
    ends : ∀ e, (∀ l, RankBox e l) → Moving e →
        (early e).Ends Endpoint.early 2e-12 (midpoint e.toFirst) e.moving
    w : ∀ θ : ℝ, |θ| < 3/16 → ∀ l,
        (Nine.atPhase θ).edge l 3 ≤ 24.168835 + 1.15*|θ|
    mean : ∀ e, |midpoint e.toFirst| < 3/16 → ∀ l,
        |(early e).target l - 27.82573513| ≤ 1e-8 + 1.19*|midpoint e.toFirst|
    cut : ∀ θ : ℝ, |θ| < 0.004047 → ∀ l, (Nine.atPhase θ).edge l 3 ∈
        Icc (24.14714 + 0.017071:ℝ) (24.19053 - 0.017071)

structure FixedCells : Prop where
    mass : WideMass
    sheet : ∀ q, fixedZone q → fixedSheet q

structure FinalCells : Prop where
    sheet : ∀ q, finalZone q → finalSheet q
    ends : ∀ q, finalZone q →
        (movingBoard q).Ends Endpoint.final 3e-14 (midpoint q.toFirst) q.h
    y : ∀ θ : ℝ, |θ| < 0.000168175 → ∀ l,
        (finalFrame θ).edge l 4 ≤ 31.972098 + 1.226*|θ|
    mean : ∀ q, |midpoint q.toFirst| < 0.000168175 → ∀ l,
        |(movingBoard q).target l - 35.89975556| ≤ 3e-9 + 1.27*|midpoint q.toFirst|

end Cal

end

end Witsenhausen.Anchor
