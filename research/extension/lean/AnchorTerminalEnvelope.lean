import AnchorTerminalChord

/-! The nominal price is the finite maximum of all 205 affine supports.
A constant share of the old receiver error pays for a single insertion
at every later action. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

theorem Cloud.Within.addition {A D : Cloud} {l r u v : ℝ} {g : ℝ → ℝ}
        (h : A.Within l r) (k : D.Within u v) (e : r ≤ u)
        (m : Moderate g) : (A.merge D).D - A.D ≤ A.high g + D.area g := by
    have q := h.ordered k e m
    unfold C at q
    unfold high
    linarith only [q,k.bills m,k.pay_right m]

theorem Binary.pay {A : Cloud} {l r u t : ℝ} {g : ℝ → ℝ}
        (h : A.Within l r) (m : Moderate g) (p : 0 < t) (o : r ≤ u) :
        B A (A.mass/t) u ≤ A.high g/t + risk g u := by
    have v := h.addition (point_in p (show u ∈ Icc u u from ⟨le_rfl,le_rfl⟩)) o m
    rw [← gain h p,area,point_eval] at v
    apply le_of_mul_le_mul_left _ p
    rw [mul_add,mul_div_cancel₀ _ p.ne']
    exact v

namespace TerminalGrid

variable {C : Cell} {S : Samples} {R W : ℝ} {g : ℝ → ℝ}

def mean : ℝ := 27.82573513
def rate : ℝ := 204/512

def Cell.line (C : Cell) (j : Fin 205) (x : ℝ) :=
    C.ref j - slope j*(x-mean) - 25*(slope j)^2/4

def Cell.price (C : Cell) (x : ℝ) := Finset.univ.sup' Finset.univ_nonempty fun j => C.line j x

theorem Cell.best (C : Cell) (x : ℝ) : ∃ j, C.price x = C.line j x := by
    obtain ⟨j,_,v⟩ := Finset.exists_mem_eq_sup' Finset.univ_nonempty (fun j => C.line j x)
    exact ⟨j,v⟩

theorem Cell.decreasing (C : Cell) : Antitone C.price := by
    intro x y h
    obtain ⟨j,e⟩ := C.best y
    rw [e]
    refine le_trans ?_ (Finset.le_sup' (fun k => C.line k x) (Finset.mem_univ j))
    unfold line
    linarith only [mul_le_mul_of_nonneg_left h (slope_range j).1]

theorem Cell.integrable (C : Cell) (R : ℝ) : Integrable C.price (Excess.law R) := by
    have m : Continuous C.price :=
        Continuous.finset_sup'_apply (f := C.line) Finset.univ_nonempty fun j _ => by
            unfold line
            fun_prop
    apply (integrable_const (|C.price R|+|C.ref 0|)).mono' m.aestronglyMeasurable
    filter_upwards [Excess.above R] with x h
    rw [Real.norm_eq_abs]
    have t : C.ref 0 ≤ C.price x := by
        refine le_trans ?_ (Finset.le_sup' (fun j => C.line j x) (Finset.mem_univ 0))
        simp [line,slope]
    exact abs_le.mpr ⟨by linarith [abs_nonneg (C.price R),neg_le_abs (C.ref 0)],
        by linarith [C.decreasing h.le,le_abs_self (C.price R),abs_nonneg (C.ref 0)]⟩

theorem Tested.point (h : Tested S C) (a : Table S) {A : Cloud} {l r u : ℝ}
        (f : A.Within l r) (b : r-l ≤ 0.362) (p : 43/8 ≤ u-A.center)
        (w : W ≤ stop) (k : C.y ≤ R) (m : Moderate g)
        (y : A.mass = survival W-survival R) (x : ℝ) :
        C.price x ≤ conditional g x u + A.high g/survival R +
            C.change*displacement W + rate*|A.center-mean| := by
    obtain ⟨j,e⟩ := C.best x
    have z : 0 < survival R := source_Ioi R
    have t := Binary.pay f m z (show r ≤ u by linarith [f.center.1])
    rw [y,sub_div,div_self z.ne'] at t
    have q := h.price a f b p w k j
    unfold ratio at q
    have d := (mul_le_mul_of_nonneg_left (neg_le_abs (A.center-mean))
        (slope_range j).1).trans (mul_le_mul_of_nonneg_right (slope_range j).2 (abs_nonneg _))
    rw [e,Cell.line,conditional,rate]
    linarith only [t,q,d,sq_nonneg (2*(u-x)-25*slope j)]

end TerminalGrid

end

end Witsenhausen.Anchor
