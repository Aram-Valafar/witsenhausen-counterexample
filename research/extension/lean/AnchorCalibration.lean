import AnchorReference

/-! Two calibrations and the outgoing exclusion. In the last price the
one-sided budget, total excess and sixth-cut displacement are consequences
of the same inequalities. -/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor

open Parameters Reference

noncomputable section

variable {p : Policy} {a : Chart} {q : Six}

def fixedCaps : Fin 5 → ℝ × ℝ :=
    ![(3.2944557, 3.2947936), (9.9634355, 9.9637851), (16.8721212, 16.8725131),
        (24.1683403, 24.1693422), (31.9351271, 32.0090571)]

structure FixedPrice (p : Policy) (q : Six) : Prop where
    charge : 0.16692231009553765 + 1.06e-7 * (midpoint q.toFirst)^2 ≤ (cost p).toReal
    cuts : ∀ l (i : Fin 5), q.atCut l i.castSucc ∈ Ioo (fixedCaps i).1 (fixedCaps i).2

theorem FixedPrice.phase_bound (f : FixedPrice p q) (cap : (cost p).toReal < trialCap) :
        |midpoint q.toFirst| < 0.000168175 := by
    have a := f.charge
    unfold trialCap at cap
    rw [abs_lt]
    constructor <;> nlinarith

theorem FixedPrice.fifth (f : FixedPrice p q) (l : Bool) :
        q.y l ∈ Ioo (31.93512 : ℝ) 32.00906 := by
    have h : q.y l ∈ Ioo (31.9351271 : ℝ) 32.0090571 := f.cuts l 4
    exact ⟨by linarith [h.1], by linarith [h.2]⟩

def bandMean (p : Policy) (l : Bool) (u v : ℝ) :=
    (∫ x in Ioo u v, enc p l x ∂source) / (survival u - survival v)

def priorMean (p : Policy) (a : Chart) (l : Bool) :=
    bandMean p l (a.y l) (a.h l)

def stripMean (p : Policy) (a : Chart) (l : Bool) :=
    bandMean p l (a.h l) (a.h l + 5.2)

def interiorFloor : ℝ := 0.16692231009554017316425 - 3e-20 + 3.79781e-18
def sideFloor : ℝ := 2.35106808e-16

structure SixthPrice (p : Policy) (a : Chart) (side : Bool → ℝ) : Prop where
    charge : interiorFloor + side false + side true ≤ (cost p).toReal
    phase_root : ∀ l, interiorFloor + 2 * side l < trialCap →
        |midpoint a.toFirst| < 0.000002326
    payment : ∀ l, sideFloor ≤ side l
    dyadic : ∀ l, a.h l ∈ Icc (660477/16384 : ℝ) (662428/16384)
    inner : ∀ l (i : Fin 5), a.atCut l i.castSucc ∈
        Ioo (limits i.castSucc).1 (limits i.castSucc).2
    offset : ∀ l (i : Fin 5),
        |a.atCut l i.castSucc - cut i.castSucc (200 * phase a.toSix l)| < allowance i.castSucc
    ranks : ∀ l i, Matched p a.toSix l i
    mean : ∀ l, |priorMean p a l - 35.89975556| ≤
        0.00187328 + 3e-9 + 1.27 * |midpoint a.toFirst|
    strip : ∀ l, stripMean p a l ∈ Icc (after p l (a.h l)) (after p l (a.h l) + 0.055)

variable {side : Bool → ℝ}

theorem SixthPrice.available (h : SixthPrice p a side) (cap : (cost p).toReal < trialCap) :
        0.166922310095540647145 < (cost p).toReal ∧
        (cost p).toReal - (interiorFloor + 2*sideFloor) < 5.38e-19 ∧
        (∀ l, side l < 2.35644e-16) ∧ |midpoint a.toFirst| < 0.000002326 := by
    have b := h.charge
    have c := h.payment true
    have d := h.payment false
    have root : |midpoint a.toFirst| < 0.000002326 := by
        rcases le_total (side false) (side true) with e|e
        · exact h.phase_root false (by linarith only [b, cap, e])
        · exact h.phase_root true (by linarith only [b, cap, e])
    refine ⟨?_, ?_, fun l => ?_, root⟩ <;> unfold interiorFloor sideFloor trialCap at *
    · linarith
    · linarith
    · cases l <;> linarith

theorem SixthPrice.outer (h : SixthPrice p a side) (l : Bool) :
        a.h l ∈ Ioo (40.3123 : ℝ) 40.4314 ∧ |a.h l - 40.375| < 0.0627 := by
    obtain ⟨u,v⟩ := h.dyadic l
    rw [abs_lt]
    exact ⟨⟨by linarith, by linarith⟩, by constructor <;> linarith⟩

theorem SixthPrice.motion (h : SixthPrice p a side) (cap : (cost p).toReal < trialCap)
        (l : Bool) (i : Index) : |a.atCut l i - base i| < initial i := by
    refine Fin.lastCases ?_ (fun j => ?_) i
    · exact (h.outer l).2
    have hz : |200 * phase a.toSix l| ≤ 0.0004652 := by
        have m := (h.available cap).2.2.2
        cases l <;> simp only [phase, Bool.false_eq_true, if_false, if_true, abs_mul,
            abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 200)] <;> linarith
    have v := cut_motion j.castSucc hz
    have w := h.offset l j
    have u := abs_sub_le (a.atCut l j.castSucc) (cut j.castSucc (200 * phase a.toSix l))
        (base j.castSucc)
    linarith

structure StageE : Prop where
    continueTail : ∀ p q, Regular p → Located p q → ∃ a : Chart, a.toSix = q ∧ Chain p a
    fixed : ∀ p q, Regular p → Located p q →
        (∀ l, q.y l < 39.125 ∧ 39.125 < q.h l ∧ 0.041 * (39.125 - q.y l) < 0.31) →
        |midpoint q.toFirst| < 0.004047 → (cost p).toReal < 0.166922310095540647956366 →
        FixedPrice p q
    sharpen : ∀ p (a : Chart), Regular p → Located p a.toSix → Chain p a →
        FixedPrice p a.toSix → |midpoint a.toFirst| < 0.000168175 →
        (∀ l, a.y l ∈ Ioo (31.93512 : ℝ) 32.00906) →
        (∀ l, 5.2 < a.cut l 1 - a.h l) → (cost p).toReal < trialCap →
        ∃ side, SixthPrice p a side

structure Calibrated (p : Policy) (a : Chart) (side : Bool → ℝ) : Prop where
    located : Located p a.toSix
    chain : Chain p a
    sharp : SixthPrice p a side
    cap : (cost p).toReal < trialCap

theorem StageE.apply (e : StageE) (hp : Regular p) (h : Located p q)
        (cap : (cost p).toReal < trialCap) : ∃ a side, Calibrated p a side := by
    have f := e.fixed p q hp h h.fixed h.terminal.shift (cap.trans (by norm_num [trialCap]))
    obtain ⟨u, hu, t⟩ := e.continueTail p q hp h
    subst q
    obtain ⟨b, hb⟩ := e.sharpen p u hp h t f (f.phase_bound cap) f.fifth
        (t.strip hp.toStationary) cap
    exact ⟨u, b, h, t, hb, cap⟩

end

end Witsenhausen.Anchor
