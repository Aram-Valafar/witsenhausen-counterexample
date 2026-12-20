import AnchorTripleProfile

/-! The five numerical panel sums involve scalar moments of a fixed
polynomial only. At a node two scalar error bars, a mass interval and
the exact harmonic formula specify the allowed observations. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Triple

open Cal

abbrev Index := Fin 5

def left (i : Index) := i.castSucc.castSucc
def middle (i : Index) := i.succ.castSucc
def right (i : Index) := i.succ.succ

def minMass (i : BandNo) := Shape.mass (signed fixedBoxes (innerBand i).castSucc).2
    (signed fixedBoxes (innerBand i).succ).1

def maxMass (i : BandNo) := Shape.mass (signed fixedBoxes (innerBand i).castSucc).1
    (signed fixedBoxes (innerBand i).succ).2

def Observation (i : BandNo) (y a b : ℝ) : Prop :=
    let z := y-centerOf i
    ∃ m ∈ Icc (minMass i) (maxMass i), ∃ p q : ℝ, 0 < p ∧
        |p-moment (ref i) z| ≤ mod₀ z*error i ∧
        |q-tilted (ref i) z| ≤ mod₁ z*error i ∧
        a = m*phi z*p ∧ b = centerOf i + q/p

def location (i : Index) (k : Node) := center (centerOf (middle i)) k

def part : Index → ℝ :=
    ![1.05149e-21,4.10307e-19,2.97520e-18,4.10307e-19,1.05149e-21]

theorem part_sum : interactionFloor ≤ ∑ i, part i := by
    norm_num [interactionFloor,part,Fin.sum_univ_succ,Matrix.cons_val]

structure Tests : Prop where
    profiles : Profiles
    order : ∀ i, centerOf (left i)+0.26 ≤ centerOf (middle i) ∧
        centerOf (middle i)+0.26 ≤ centerOf (right i) ∧
        centerOf (right i)-centerOf (left i)+0.26 ≤ 15
    total : ∀ i, ∃ price : Node → ℝ,
        part i ≤ ∑ k, weight * price k ∧
        ∀ k a b c x y z,
            Observation (left i) (location i k) a x →
            Observation (middle i) (location i k) b y →
            Observation (right i) (location i k) c z →
            price k ≤ Triple.sample a b c (y-x) (z-y)

variable {p : Policy} {q : Six}

def Output (A : Cloud) (θ : ℝ) (i : BandNo) :=
    A.Within (θ+centerOf i-0.13) (θ+centerOf i+0.13) ∧
    ∀ x, Observation i x (A.den (θ+x)) (A.predict (θ+x)-θ)

theorem observe (v : Profiles) (u : Cal.RankCells) (f : Fixed p q) (r : Regular p)
        (j : Located p q) (cap : (cost p).toReal < provisional) (i : BandNo) :
        Output (f.geometry.pop (innerBand i)) (midpoint q.toFirst) i := by
    let I := (fixedBoard q).tile (innerBand i)
    let θ := midpoint q.toFirst
    have a := f.geometry.band (innerBand i)
    obtain ⟨k,b⟩ := profile_error v u f r j cap i
    have h : Arc (I.signal p.signal) (θ+centerOf i-0.13) (θ+centerOf i+0.13) := by
        refine ⟨a.arc.meas,?_,a.arc.cont⟩
        intro t ht
        have e : |I.signal p.signal t-(θ+centerOf i)| ≤ 0.13 := (k t ht).1
        obtain ⟨l,o⟩ := abs_le.mp e
        exact ⟨by linarith,by linarith⟩
    refine ⟨h.within a.pos,?_⟩
    intro x
    have g : Small (actualSignal p q i) := a.arc.small.sub (small_const _)
    have e := compare g (ref_small v i) k b (x-centerOf i)
    have t := response a.arc a.pos (θ+x) (θ+centerOf i)
    dsimp only at t
    rw [show θ+x-(θ+centerOf i) = x-centerOf i by ring] at t
    obtain ⟨lo,hi,_,_⟩ := fixed_inside f cap (innerBand i)
    refine ⟨I.m,⟨Shape.mass_mono lo.2 hi.1,Shape.mass_mono lo.1 hi.2⟩,
        moment (actualSignal p q i) (x-centerOf i),tilted (actualSignal p q i) (x-centerOf i),
        t.1,e.1,e.2,t.2.1,?_⟩
    rw [show (f.geometry.pop (innerBand i)).predict (θ+x) = _ from t.2.2]
    unfold actualSignal θ
    ring

end Triple

end

end Witsenhausen.Anchor
