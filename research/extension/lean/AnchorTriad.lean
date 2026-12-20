import AnchorCalExcess
import AnchorDiscrepancy
import Contact

/-! Integrate the interaction of both neighbors of a band in
observation space, using unnormalized Gaussian densities. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A B C : Cloud} {l r u v s t : ℝ} {g : ℝ → ℝ}

def deviation (A : Cloud) (g : ℝ → ℝ) (y : ℝ) := A.den y*(g y-A.predict y)^2

theorem Within.excess (h : A.Within l r) (m : Moderate g) :
        Integrable (A.deviation g) volume ∧ A.area g - A.D = ∫ y, A.deviation g y := by
    obtain ⟨i,p⟩ := h.charge_integral m
    obtain ⟨j,q⟩ := h.charge_integral h.bounded_predict
    let f (y : ℝ) := A.charge y (g y) - A.charge y (A.predict y)
    have k : Integrable f noise := i.sub j
    have r : A.deviation g = fun y => phi y * f y := by
        ext y
        have w := (phi_pos y).ne'
        simp only [deviation,f,charge,weight]
        field_simp
        ring
    rw [r,D,p,q,← integral_sub i j]
    refine ⟨pdf_integrable one_ne_zero k,?_⟩
    rw [noise,integral_gaussianReal_eq_integral_smul one_ne_zero]
    rfl

def confuse (A B : Cloud) (y : ℝ) :=
    A.den y * B.den y/(A.den y+B.den y)*(B.predict y-A.predict y)^2

theorem Within.confusion (h : A.Within l r) (k : B.Within u v) :
        Integrable (A.confuse B) volume ∧
        (A.merge B).D - A.D - B.D = ∫ y, A.confuse B y := by
    have m := (h.merge k).bounded_predict
    obtain ⟨i,p⟩ := h.excess m
    obtain ⟨j,q⟩ := k.excess m
    have e : A.confuse B = A.deviation (A.merge B).predict + B.deviation (A.merge B).predict := by
        ext y
        have w := add_pos (A.den_pos y) (B.den_pos y)
        rw [Pi.add_apply,confuse,deviation,deviation,merge_predict]
        field_simp
        ring
    rw [e,integral_add' i j,← p,← q,show (A.merge B).D = _ from h.area_merge k m]
    exact ⟨i.add j,by ring⟩

def interaction (a b c x y : ℝ) :=
    a*c/(b+a+c)*(2*x*y+a/(b+a)*x^2+c/(b+c)*y^2)

def triad (A B C : Cloud) (y : ℝ) :=
    interaction (A.den y) (B.den y) (C.den y)
        (B.predict y-A.predict y) (C.predict y-B.predict y)

def rebate (A B C : Cloud) :=
    ((A.merge B).merge C).D - (A.merge B).D - (B.merge C).D + B.D

theorem triad_eq (A B C : Cloud) (y : ℝ) :
        A.triad B C y = (A.merge B).confuse C y - B.confuse C y := by
    have a := A.den_pos y
    have b := B.den_pos y
    have c := C.den_pos y
    rw [triad,interaction,← Contact.endpoint_interaction _ _ _ _ _ a b c,
        confuse,confuse,merge_predict,merge_den,add_comm (B.den y) (A.den y)]
    field_simp
    ring

theorem Within.triad_integral (h : A.Within l r) (k : B.Within u v) (w : C.Within s t) :
        Integrable (A.triad B C) volume ∧ A.rebate B C = ∫ y, A.triad B C y := by
    obtain ⟨i,p⟩ := (h.merge k).confusion w
    obtain ⟨j,q⟩ := k.confusion w
    simp_rw [triad_eq]
    rw [rebate,integral_sub i j,← p,← q]
    exact ⟨(i.sub j).congr (.of_forall fun y => (triad_eq A B C y).symm),by ring⟩

theorem Within.triad_nn (h : A.Within l r) (k : B.Within u v) (w : C.Within s t)
        (e : r ≤ u) (f : v ≤ s) (y : ℝ) : 0 ≤ A.triad B C y := by
    have x := sub_nonneg.mpr ((h.predict y).2.trans (e.trans (k.predict y).1))
    have z := sub_nonneg.mpr ((k.predict y).2.trans (f.trans (w.predict y).1))
    have := A.den_pos y
    have := B.den_pos y
    have := C.den_pos y
    unfold triad interaction
    positivity

theorem Within.rebate_nn (h : A.Within l r) (k : B.Within u v) (w : C.Within s t)
        (e : r ≤ u) (f : v ≤ s) : 0 ≤ A.rebate B C :=
    (integral_nonneg (h.triad_nn k w e f)).trans_eq (h.triad_integral k w).2.symm

end Cloud

end

end Witsenhausen.Anchor
