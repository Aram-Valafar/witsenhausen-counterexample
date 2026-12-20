import AnchorCalSites

/-! The actual partitions have nine or eleven intervals. Boundary
traces are taken independently at each end of every open interval. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

namespace Board

variable {n : ℕ}

def make (x : Vec (n+2)) (F : Fin (n+1) → Curve) (v k : Fin n → Bool)
        (r : Fin n → RateBox) : Board n :=
    ⟨fun i => ⟨F i,x i.castSucc,x i.succ⟩,v,k,r⟩

def lo (P : Board n) (s : ℝ → ℝ) (i : Fin (n+1)) := rightLim s (P.tile i).c
def hi (P : Board n) (s : ℝ → ℝ) (i : Fin (n+1)) := leftLim s (P.tile i).e
def Geometry (P : Board n) (s : ℝ → ℝ) := P.Live s (P.lo s) (P.hi s)

theorem geometry {x : Vec (n+2)} {F : Fin (n+1) → Curve} {v k : Fin n → Bool}
        {r : Fin n → RateBox} {s : ℝ → ℝ}
        (a : ∀ i : Fin (n+1), Track s (x i.castSucc) (x i.succ))
        (b : ∀ j : Fin n, Meet s (x j.castSucc.castSucc) (x j.succ.castSucc)
            (x j.succ.succ) (k j)) : (make x F v k r).Geometry s :=
    ⟨fun i => Track.live (a i),fun j => b j⟩

end Board

variable {p : Policy} {e : Extended} {q : Six}

def nine (e : Extended) (F : Fin 9 → Curve) : Board 8 :=
    Board.make ![-e.moving true,-e.w true,-e.u true,-e.v true,-e.t true,
        e.t false,e.v false,e.u false,e.w false,e.moving false] F
        (fun i => decide (i.val < 4)) (fun _ => false)
        (RateBox.common ∘ ![3,2,1,0,0,1,2,3])

def eleven (q : Six) (x : Bool → ℝ) (F : Fin 11 → Curve) (moving : Bool) : Board 10 :=
    Board.make ![-x true,-q.y true,-q.w true,-q.u true,-q.v true,-q.t true,
        q.t false,q.v false,q.u false,q.w false,q.y false,x false] F
        (fun i => decide (i.val < 5)) (fun i => decide (i = 0 ∨ i = 9))
        ((if moving then RateBox.moving else RateBox.fixed) ∘ ![4,3,2,1,0,0,1,2,3,4])

theorem nine_geometry (r : Regular p) (h : ∀ l, Sites p e l) (F : Fin 9 → Curve) :
        (nine e F).Geometry p.signal := by
    have u := h true
    have v := h false
    apply Board.geometry
    · intro i
      fin_cases i
      · exact u.fourth.back r
      · exact u.third.back r
      · exact u.second.back r
      · exact u.first.back r
      · exact v.middle
      · exact v.first
      · exact v.second
      · exact v.third
      · exact v.fourth
    intro j
    fin_cases j
    · exact u.atW.back r
    · exact u.atU.back r
    · exact u.atV.back r
    · simpa only [Bool.not_true,neg_neg] using u.atT.back r
    · exact v.atT
    · exact v.atV
    · exact v.atU
    · exact v.atW

theorem eleven_geometry (r : Regular p) (h : ∀ l, Sites p q.toExtended l) (j : Located p q)
        (k : WideMass) (z : Shape.MassCells) {x : Bool → ℝ} (u : ∀ l, 39.125 ≤ x l)
        (v : ∀ l, x l ≤ q.h l) (F : Fin 11 → Curve) (moving : Bool) :
        (eleven q x F moving).Geometry p.signal := by
    have a := h true
    have b := h false
    have t := outer_sites r j k z true _ (u _) (v _)
    have w := outer_sites r j k z false _ (u _) (v _)
    apply Board.geometry
    · intro i
      fin_cases i
      · exact t.1.back r
      · exact moving_eq j true ▸ a.fourth.back r
      · exact a.third.back r
      · exact a.second.back r
      · exact a.first.back r
      · exact b.middle
      · exact b.first
      · exact b.second
      · exact b.third
      · exact moving_eq j false ▸ b.fourth
      · exact w.1
    intro i
    fin_cases i
    · exact t.2.back r
    · exact moving_eq j true ▸ a.atW.back r
    · exact a.atU.back r
    · exact a.atV.back r
    · simpa only [Bool.not_true,neg_neg] using a.atT.back r
    · exact b.atT
    · exact b.atV
    · exact b.atU
    · exact moving_eq j false ▸ b.atW
    · exact w.2

end Cal

end

end Witsenhausen.Anchor
