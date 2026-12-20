import AnchorStripReceipt
import AnchorTriplePayment

/-! Combine the two strip estimates and the five disjoint triple
corrections. Keep the sharper enclosures through the last rank comparison. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cal

variable {p : Policy} {a : Chart} {q : Six}

def raw (g : (movingBoard q).Geometry p.signal) :=
    g.side Endpoint.final Terms.final (midpoint q.toFirst) q.h (fun l => finalDelta q l 4)

theorem charge (u : Inputs) (t : TailCells) (c : FinalCells)
        (g : (movingBoard a.toSix).Geometry p.signal)
        (r : Regular p) (j : Located p a.toSix) (b : Chain p a)
        (z : |midpoint a.toFirst| < 0.000168175)
        (y : ∀ l, a.y l ∈ Ioo (31.93512:ℝ) 32.00906)
        (d : ∀ l, 5.2 < a.cut l 1-a.h l) (l : Bool) :
        Receipt (midpoint a.toFirst) (a.h l) (raw g l) := by
    have e := pair t.launch r j b l (d l)
    rw [raw,Board.Geometry.side,final_population g r j l]
    apply u.pay t.induction.concentration.atom e (y l) (j.outer l).1
    · exact population_mass _ _
    · have w := c.y _ z l
      change a.y l ≤ 31.972098 + (|a.y l-(finalFrame (midpoint a.toFirst)).edge l 4|+
          1.226*|midpoint a.toFirst|)
      linarith only [w,le_abs_self (a.y l-(finalFrame (midpoint a.toFirst)).edge l 4)]
    exact c.mean a.toSix z l

/-- Return the extra precision of the interior lower bound in equal halves. -/
def allocation (s : Bool → ℝ) (l : Bool) := s l + (center-interiorFloor)/2

theorem allocation_le {s : Bool → ℝ} (u : center + s false + s true ≤ (cost p).toReal) :
        interiorFloor + allocation s false + allocation s true ≤ (cost p).toReal := by
    unfold allocation
    linarith only [u]

theorem allocation_phase {s : Bool → ℝ} {θ : ℝ} (l : Bool)
        (u : Cal.Receipt Terms.final center trialCap radius θ (s l))
        (h : interiorFloor + 2*allocation s l < trialCap) : |θ| < 0.000002326 := by
    unfold allocation at h
    exact (u.phase (by linarith only [h])).trans (by norm_num [radius])

theorem allocation_floor {s : Bool → ℝ} (l : Bool)
        (h : finalSide ≤ s l) : sideFloor ≤ allocation s l := by
    apply le_trans _ (add_le_add_right h _)
    norm_num [sideFloor,finalSide,center,finalBase,interactionFloor,interiorFloor]

theorem sixth_price (c : Cal.Cells) (z : FinalCells) (t : TailCells)
        (u : Inputs) (v : Triple.Tests) (w : Cal.RankCells)
        (g : (movingBoard a.toSix).Geometry p.signal) (f : Fixed p a.toSix)
        (r : Regular p) (j : Located p a.toSix) (b : Chain p a)
        (phase : |midpoint a.toFirst| < 0.000168175)
        (y : ∀ l, a.y l ∈ Ioo (31.93512:ℝ) 32.00906)
        (d : ∀ l, 5.2 < a.cut l 1-a.h l) (cap : (cost p).toReal < trialCap) :
        ∃ side, SixthPrice p a side := by
    have h : finalZone a.toSix := ⟨phase,f.narrow,fun l => (j.outer l).1⟩
    have k := z.sheet _ h
    obtain ⟨R,m,x⟩ := Sheet.moving k (z.ends _ h) g r c final_limits Terms.final rfl
        (by norm_num [Terms.final])
    have nn := g.profile_total (Sheet.plan k)
    have extra := Triple.payment v w f r j
        (cap.trans (by norm_num [trialCap,provisional])) g
    let s := raw g
    change finalBase + _ + R + (movingBoard a.toSix).profileCost p.signal +
        s false + s true ≤ _ at x
    have pay : center + R + (movingBoard a.toSix).profileCost p.signal + s false + s true ≤
            (cost p).toReal := by unfold center; linarith only [x,extra]
    have bill : center + s false + s true ≤ (cost p).toReal := by
        linarith only [pay,nn,m.nonneg]
    have each := charge u t z g r j b phase y d
    have joint : Cal.Split Terms.final center trialCap radius (midpoint a.toFirst) s :=
        ⟨fun l => (each l).bill,bill.trans_lt cap⟩
    have dyad : SixthBox a.toSix := fun l => (each l).dyadic (joint.one l)
    have floors (l : Bool) : finalSide ≤ s l := (joint.receipt l).floor
    have bound : R + (movingBoard a.toSix).profileCost p.signal < finalGap := by
        change _ < trialCap - (center + 2*finalSide)
        linarith only [cap,pay,floors true,floors false]
    have n := m.bounds (lt_of_le_of_lt (le_add_of_nonneg_right nn) bound)
    have profiles := lt_of_le_of_lt (le_add_of_nonneg_left m.nonneg) bound
    have j₀ := final_inside dyad n joint.phase
    exact ⟨allocation s,allocation_le bill,fun l => allocation_phase l (joint.receipt l),
        fun l => allocation_floor l (floors l),dyad,final_locate n joint.phase,n,
        matched w j₀ g k profiles r j,prior_estimate w j₀ g k profiles r j z phase,
        chain_mean b r⟩

end StripPrice

end

end Witsenhausen.Anchor
