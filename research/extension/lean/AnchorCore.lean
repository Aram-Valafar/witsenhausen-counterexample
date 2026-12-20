import AnchorRegion
import Audit

/-! The weighted central comparison. The two physical exterior laws enter
through a common upper bound on their normalized bounded Lipschitz distances.
The outer cut is an input to the inverse, not a coordinate of its maximum. -/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor

open Parameters Reference

noncomputable section

variable {p q : Policy} {a b : Chart} {d : ℝ}

def exteriorTest (p : Policy) (a : Chart) (l : Bool) (f : ℝ → ℝ) :=
    ∫ x in Ioi (a.h l), f (enc p l x) ∂source

def BLBound (p : Policy) (a : Chart) (q : Policy) (b : Chart) (d : ℝ) : Prop :=
    ∀ l (f : ℝ → ℝ), (∀ x, |f x| ≤ 1) → (∀ x y, |f x - f y| ≤ |x - y|) →
        |exteriorTest p a l f - exteriorTest q b l f| ≤ d * survival 40.312

theorem survival_pos (t : ℝ) : 0 < survival t := by
    apply ENNReal.toReal_pos _ (measure_ne_top _ _)
    intro h
    have hv := gaussianReal_absolutelyContinuous' 0 (by norm_num : (25 : NNReal) ≠ 0) h
    exact (isOpen_Ioi.measure_pos volume (nonempty_Ioi (a := t))).ne' hv

def TailMassTest : Prop :=
    ∀ x ∈ Icc (40.312 : ℝ) 40.432, ∀ y ∈ Icc (40.312 : ℝ) 40.432,
        |x-y| * survival 40.312 ≤ 0.742 * |survival x - survival y|

def endDiff (a b : Chart) := max |a.h false - b.h false| |a.h true - b.h true|

theorem BLBound.endpoints (h : BLBound p a q b d) (m : TailMassTest)
        (u : Root p a) (v : Root q b) : endDiff a b ≤ 0.742*d := by
    have cut {r : Policy} {c : Chart} (hr : Root r c) (l : Bool) :
            c.h l ∈ Icc (40.312 : ℝ) 40.432 := by
        obtain ⟨x,y⟩ := (hr.core.sides l).sixth
        exact ⟨by linarith, by linarith⟩
    have step (l : Bool) : |a.h l - b.h l| ≤ 0.742*d := by
        have one := h l (fun _ => 1) (by simp) (by simp)
        simp only [exteriorTest, setIntegral_const, smul_eq_mul, mul_one] at one
        apply (mul_le_mul_iff_left₀ (survival_pos 40.312)).mp
        rw [mul_assoc]
        exact (m _ (cut u l) _ (cut v l)).trans (mul_le_mul_of_nonneg_left one (by norm_num))
    exact max_le (step false) (step true)

namespace CentralNorm

abbrev Row := Fin 17
abbrev Inner := Fin 16

/-- Eleven profile components, five cut components, then phase. -/
def weight : Row → ℝ :=
    ![6e-12, 9e-12, 1e-11, 5e-11, 6e-11, 1.6e-9, 6e-9, 6e-7, 4e-5, 0.0025, 0.041,
        4e-12, 2e-11, 3e-10, 9e-8, 0.0008, 1.2e-6]

def net : Inner → ℝ :=
    ![1.21e-7, 1.37e-7, 1.39e-7, 1.39e-7, 1.42e-7, 2.48e-7, 2.56e-7, 9.79e-7,
        0.0000404, 0.002501, 0.041001, 1.201e-6, 1.231e-6, 1.289e-6, 1.46e-6, 0.000802]

def shapeRow (i : Index) (x : ℝ) : Inner :=
    if i = 0 then 0
    else ⟨2*i.val - (if x ≤ base i - 1 then 1 else 0), by omega⟩

def cutRow (i : Fin 5) : Inner := ⟨11+i.val, by omega⟩

theorem positive (i : Row) : 0 < weight i := by
    fin_cases i <;> norm_num [weight, Matrix.cons_val]

theorem ratios :
        (0.88836069 : ℝ) + 1.77e-9 < 0.888361 ∧ (0.888361 : ℝ) < 0.889 ∧
        (0.889 : ℝ) < 1 ∧ (0.742 : ℝ) < 0.743 := by norm_num

def MappedBounds (p : Policy) (a : Chart) (q : Policy) (b : Chart)
        (w : Inner → ℝ) : Prop :=
    (∀ l (i : Fin 5), |a.atCut l i.castSucc - b.atCut l i.castSucc| ≤ w (cutRow i)) ∧
    (∀ l i x y, x ∈ Icc (a.atPrev l i) (a.atCut l i) →
        y ∈ Icc (b.atPrev l i) (b.atCut l i) →
        mapped a.toSix l i x = mapped b.toSix l i y →
        |centered p a.toSix l i x - centered q b.toSix l i y| ≤
            w (shapeRow i (mapped a.toSix l i x)))

theorem MappedBounds.mono {u v : Inner → ℝ} (h : MappedBounds p a q b u)
        (le : u ≤ v) : MappedBounds p a q b v :=
    ⟨fun l i => (h.1 l i).trans (le _),
        fun l i x y hx hy e => (h.2 l i x y hx hy e).trans (le _)⟩

structure System (p : Policy) (a : Chart) (q : Policy) (b : Chart) (d : ℝ) where
    op : (Row → ℝ) → ℝ → ℝ → Row → ℝ
    x : Row → ℝ
    tangent : Inner → ℝ
    tangent_nonneg : ∀ i, 0 ≤ tangent i
    phase : |midpoint a.toFirst - midpoint b.toFirst| ≤ x 16
    physical : MappedBounds p a q b (fun i => x i.castSucc + x 16 * tangent i)
    compare : x ≤ op x (endDiff a b) d
    mono : ∀ y z r s t u, y ≤ z → r ≤ s → t ≤ u → op y r t ≤ op z s u
    homogeneous : ∀ c : ℝ, 0 < c → op (c • weight) (0.743*c) c = c • op weight 0.743 1
    test : ∀ i, op weight 0.743 1 i ≤ (0.88836069 + 1.77e-9) * weight i
    transfer : ∀ i, weight i.castSucc + weight 16 * tangent i ≤ net i

structure Comparison (p : Policy) (a : Chart) (q : Policy) (b : Chart) (d : ℝ) : Prop where
    phase : |midpoint a.toFirst - midpoint b.toFirst| ≤ d * 1.2e-6
    ends : endDiff a b ≤ 0.742*d
    inner : MappedBounds p a q b (fun i => d * net i)

theorem System.bound (s : System p a q b d) (hd : 0 ≤ d) (he : endDiff a b ≤ 0.742*d) :
        Comparison p a q b d := by
    have test (i : Row) : s.op weight 0.743 1 i ≤ 0.889*weight i :=
        (s.test i).trans (mul_le_mul_of_nonneg_right (ratios.1.trans ratios.2.1).le
            (positive i).le)
    have h := Audit.core_with_endpoint s.op weight s.x (endDiff a b) d positive hd he
        s.compare s.mono s.homogeneous test
    refine ⟨s.phase.trans (h 16), he, s.physical.mono ?_⟩
    intro i
    calc
        _ ≤ d*weight i.castSucc + d*weight 16 * s.tangent i :=
            add_le_add (h i.castSucc) (mul_le_mul_of_nonneg_right (h 16) (s.tangent_nonneg i))
        _ = d * (weight i.castSucc + weight 16 * s.tangent i) := by ring
        _ ≤ d * net i := mul_le_mul_of_nonneg_left (s.transfer i) hd

end CentralNorm

open CentralNorm

structure Shrunk (p : Policy) (a : Chart) : Prop where
    core : Core p a.toSix
    phase : |midpoint a.toFirst| < 4.57e-8
    fifth : ∀ l, |a.y l - base 4| < 0.000036
    signal : ∀ l, |after p l (a.y l) - Reference.phase a.toSix l - 35.877725291343689| <
        0.0001

theorem Shrunk.base_input (h : Shrunk p a) (l : Bool) :
        |a.y l - 31.9720972| < 0.00004 ∧ |a.h l - 40.372| < 0.060 ∧
        |after p l (a.h l) - 44.575| ≤ 0.134 ∧
        |after p l (a.y l) - 35.877725291343689| < 0.00012 := by
    have y : |a.y l - 31.972097192235628| < 0.000036 := h.fifth l
    obtain ⟨yl,yr⟩ := abs_lt.mp y
    obtain ⟨hl,hr⟩ := (h.core.sides l).sixth
    obtain ⟨bl,br⟩ := (h.core.sides l).action
    have z : |Reference.phase a.toSix l| < 4.57e-8 := by
        cases l <;> simp only [Reference.phase, Bool.false_eq_true, if_false, if_true,
            abs_neg] <;> exact h.phase
    obtain ⟨zl,zr⟩ := abs_lt.mp z
    obtain ⟨sl,sr⟩ := abs_lt.mp (h.signal l)
    simp only [abs_lt, abs_le]
    exact ⟨⟨by linarith, by linarith⟩,⟨by linarith, by linarith⟩,
        ⟨by linarith, by linarith⟩,⟨by linarith, by linarith⟩⟩

structure StageF : Prop where
    outgoing : ∀ p a side, Regular p → Calibrated p a side → EndpointTest p a
    shrink : ∀ p a side, Regular p → Calibrated p a side →
        (∀ l, after p l (a.h l) ∈ Ioo (44.441 : ℝ) 44.709) →
        (∀ l i, |a.atCut l i - base i| < initial i) →
        |midpoint a.toFirst| < 0.000002326 →
        Shrunk p a
    mass : TailMassTest
    comparison : ∀ p a q b d, Root p a → Root q b → 0 ≤ d → BLBound p a q b d →
        Nonempty (System p a q b d)

theorem StageF.compare (f : StageF) (u : Root p a) (v : Root q b) (hd : 0 ≤ d)
        (h : BLBound p a q b d) : Comparison p a q b d := by
    obtain ⟨s⟩ := f.comparison p a q b d u v hd h
    exact s.bound hd (h.endpoints f.mass u v)

end

end Witsenhausen.Anchor
