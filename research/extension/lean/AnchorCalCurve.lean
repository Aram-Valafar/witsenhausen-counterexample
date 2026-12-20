import AnchorCalCorrection
import AnchorReference

/-! A band of a phase trial is specified by sixteen real coefficients
and two nominal endpoints. The negative orientation uses the positive
polynomial in reflected input coordinates. Actual input cuts are separate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

structure Curve where
    a : ℝ
    b : ℝ
    coeff : Fin 16 → ℝ
    mirror : Bool

theorem mode_smooth (n : ℕ) : ContDiff ℝ 1 (fun x => Reference.mode x n) := by
    induction n using Nat.twoStepInduction with
    | zero =>
        simp only [Reference.mode]
        fun_prop
    | one =>
        simp only [Reference.mode]
        fun_prop
    | more n h k =>
        simp only [Reference.mode]
        exact ((contDiff_const.mul contDiff_id).mul k).sub h

namespace Curve

variable (p : Curve)

def up (x : ℝ) := 2*(x-p.a)/(p.b-p.a)-1

def physical (x : ℝ) :=
    if p.mirror then -(∑ j, p.coeff j * Reference.mode (-p.up x) j)
    else ∑ j, p.coeff j * Reference.mode (p.up x) j

def signal (t : ℝ) := p.physical (Q p.a p.b t)
def speedAt (t : ℝ) := deriv p.physical (Q p.a p.b t) * speed p.a p.b t
def m := mass p.a p.b
def low := p.physical p.a
def high := p.physical p.b

theorem smooth_physical : ContDiff ℝ 1 p.physical := by
    have u : ContDiff ℝ 1 p.up := by unfold up; fun_prop
    unfold physical
    split
    · exact (ContDiff.sum (fun j _ => contDiff_const.mul
        ((mode_smooth (j : Fin 16)).comp u.neg))).neg
    exact ContDiff.sum (fun j _ => contDiff_const.mul ((mode_smooth (j : Fin 16)).comp u))

structure Test : Prop where
    ordered : p.a < p.b
    derivative : ∀ x ∈ Icc p.a p.b, deriv p.physical x ∈ Icc (0:ℝ) 0.05
    width : p.high-p.low ≤ 0.412

variable {p}

theorem Test.pos (h : p.Test) : 0 < p.m := source_Ioo h.ordered

theorem Test.smooth (h : p.Test) : Smooth p.signal p.speedAt :=
    (Q_smooth h.ordered).comp (p.smooth_physical.continuous_deriv le_rfl)
        (fun x => (p.smooth_physical.differentiable le_rfl x).hasDerivAt)

theorem Test.slope (h : p.Test) (t : ℝ) :
        p.speedAt t ∈ Icc (0:ℝ) (0.05*speed p.a p.b t) := by
    have k := h.derivative _ (Q_in h.ordered t)
    have j := (speed_pos h.ordered t).le
    exact ⟨mul_nonneg k.1 j,mul_le_mul_of_nonneg_right k.2 j⟩

theorem Test.arc (h : p.Test) : Arc p.signal p.low p.high := by
    have m : MonotoneOn p.physical (Icc p.a p.b) := monotoneOn_of_deriv_nonneg
        (convex_Icc _ _) p.smooth_physical.continuous.continuousOn
        (p.smooth_physical.differentiable le_rfl).differentiableOn
        fun x hx => (h.derivative x (interior_subset hx)).1
    refine ⟨h.smooth.cont.measurable,?_,fun _ _ => h.smooth.cont.continuousAt⟩
    intro t _
    have j := Q_in h.ordered t
    exact ⟨m (left_mem_Icc.mpr h.ordered.le) j j.1,m j (right_mem_Icc.mpr h.ordered.le) j.2⟩

theorem Test.ends (h : p.Test) : p.signal 0 = p.low ∧ p.signal 1 = p.high := by
    simp [signal,Q_zero h.ordered,Q_one h.ordered,low,high]

end Curve

structure Interval where
    P : Curve
    c : ℝ
    e : ℝ

namespace Interval

variable (I : Interval)

def m := mass I.c I.e
def signal (s : ℝ → ℝ) (t : ℝ) := s (Q I.c I.e t)
def diff (s : ℝ → ℝ) := I.signal s - I.P.signal

structure Live (s : ℝ → ℝ) (l r : ℝ) : Prop where
    ordered : I.c < I.e
    arc : Arc (I.signal s) l r
    width : r-l ≤ 0.412

variable {I} {s : ℝ → ℝ} {l r : ℝ}

theorem Live.pos (h : I.Live s l r) : 0 < I.m := source_Ioo h.ordered

theorem Live.small (h : I.Live s l r) (p : I.P.Test) : Small (I.diff s) :=
    h.arc.small.sub p.arc.small

def Live.pop (h : I.Live s l r) := h.arc.law h.pos

theorem Live.within (h : I.Live s l r) : h.pop.Within l r := h.arc.within h.pos

end Interval

end Cal

end

end Witsenhausen.Anchor
