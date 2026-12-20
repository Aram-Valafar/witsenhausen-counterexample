import AnchorRankBands

/-! Equal-rank reflection in the signed eleven-row board. The center
uses exactly one row. Its reflected representation is proved from all
sixteen Chebyshev coefficients, without any symmetry of the optimizer. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Reference

theorem mode_sign (x : ℝ) (n : ℕ) : mode (-x) n = (-1:ℝ)^n*mode x n := by
    induction n using Nat.twoStepInduction with
    | zero => simp [mode]
    | one => simp [mode]
    | more n h k =>
        rw [mode,k,h,mode,pow_succ,pow_succ]
        ring

theorem central_sign (θ : ℝ) (j : Fin 16) :
        -((finalFrame θ).coeff true 0 j * (-1:ℝ)^j.val) =
            (finalFrame θ).coeff false 0 j := by
    have a : ∀ j : Fin 16, ∀ k : Fin 6,
            -(curves 0 j k * (-1:ℤ)^k.val * (-1:ℤ)^j.val) = curves 0 j k := by decide
    have e (k : Fin 6) :
            -((curves 0 j k : ℝ) * (-1:ℝ)^k.val * (-1:ℝ)^j.val) = curves 0 j k := by
        exact_mod_cast a j k
    change -(phasePoly (curves 0 j) (200 * -θ) * (-1:ℝ)^j.val) =
        phasePoly (curves 0 j) (200 * θ)
    unfold phasePoly
    have h₀ := e 0
    have h₁ := e 1
    have h₂ := e ⟨2,by decide⟩
    have h₃ := e ⟨3,by decide⟩
    have h₄ := e ⟨4,by decide⟩
    have h₅ := e ⟨5,by decide⟩
    norm_num at h₀ h₁ h₂ h₃ h₄ h₅
    rw [mul_neg]
    generalize (200:ℝ) * θ = z
    linear_combination (h₀ + z*h₁ + (2*z^2-1)*h₂ + (4*z^3-3*z)*h₃ +
        (8*z^4-8*z^2+1)*h₄ + (16*z^5-20*z^3+5*z)*h₅) / 10^15

theorem central_physical (θ x : ℝ) :
        ((finalFrame θ).left 0).physical x = ((finalFrame θ).row false 0).physical x := by
    have e : ((finalFrame θ).left 0).up x = ((finalFrame θ).row false 0).up x := by
        simp [Curve.up,Frame.left,Frame.row,Frame.prev]
    rw [Curve.physical,Curve.physical,if_pos (show ((finalFrame θ).left 0).mirror = true from rfl),
        if_neg (show ((finalFrame θ).row false 0).mirror ≠ true from Bool.false_ne_true),e,← Finset.sum_neg_distrib]
    apply Finset.sum_congr rfl
    intro j _
    rw [mode_sign,← mul_assoc,← neg_mul]
    exact congrArg (· * _) (central_sign _ j)

def slot (l : Bool) (i : Index) : Fin 11 :=
    if l then ⟨5-i.val,by omega⟩ else ⟨5+i.val,by omega⟩

variable (q : Six) (l : Bool) (i : Index)

theorem actual_limits :
        let I := (movingBoard q).tile (slot l i)
        (I.c,I.e) = if l then (-q.atCut l i,-q.atPrev l i) else
            (q.atPrev l i,q.atCut l i) := by
    cases l <;> fin_cases i <;> try rfl
    change (-q.t true,q.t false) = (-q.t true,- -q.t false)
    rw [neg_neg]

theorem reference_limits :
        let I := (movingBoard q).tile (slot l i)
        let z := 200 * phase q l
        (I.P.a,I.P.b) = if l then (-cut i z,-prev i z) else (prev i z,cut i z) := by
    have e : 200*outward (midpoint q.toFirst) (!l) = -(200*phase q l) := by
        cases l <;> simp [outward,phase]
    have v (i : Index) : (finalFrame (midpoint q.toFirst)).prev l i =
            prev i (200*phase q l) := by
        simp only [Frame.prev,prev,finalFrame,e]
        rfl
    have a : (finalFrame (midpoint q.toFirst)).edge l i = cut i (200*phase q l) := rfl
    dsimp only
    rw [← v,← a]
    cases l <;> fin_cases i <;> try rfl
    let F := finalFrame (midpoint q.toFirst)
    change (-F.edge true 0,F.edge false 0) = (-F.edge true 0,- -F.edge false 0)
    rw [neg_neg]

theorem right_value :
        ((movingBoard q).tile (slot false i)).P.physical =
            signal i (200*phase q false) := by
    rw [← final_signal]
    fin_cases i <;> rfl

theorem left_value (h : prev i (200*phase q true) < cut i (200*phase q true))
        (x : ℝ) :
        ((movingBoard q).tile (slot true i)).P.physical (-x) =
            -signal i (200*phase q true) x := by
    let F := finalFrame (midpoint q.toFirst)
    have e : F.prev true i = prev i (200*phase q true) := by
        have t : 200*outward (midpoint q.toFirst) (!true) = -(200*phase q true) := by
            simp [outward,phase]
        simp only [F,Frame.prev,prev,finalFrame,t]
        rfl
    rw [← final_signal,← Frame.reflect_value F i (e ▸ h)]
    fin_cases i <;> try rfl
    exact (central_physical _ _).symm

end Cal

end

end Witsenhausen.Anchor
