import AnchorBins

/-! Pass physical receiver cost to the projected populations. At an
interior cut one common receiver prices all alternative shares. At a
terminal cut there is just a half-loss of one population. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

variable {A B : Cloud} {l r : ℝ}

theorem Compression.variance (j : Compression A B l r) : B.variance ≤ A.variance := by
    have c : ConvexOn ℝ (Icc l r) (fun x => (x-A.center)^2) := by
        refine ⟨convex_Icc _ _,?_⟩
        intro x _ y _ a b p q u
        simp only [smul_eq_mul]
        have e : a = 1-b := by linarith
        have h := mul_nonneg (mul_nonneg p q) (sq_nonneg (x-y))
        rw [e] at h ⊢
        linarith only [h]
    have t := j.lower _ (by fun_prop) c
    rw [j.new.shifted,← mass_mul_variance,j.mass] at t
    exact le_trans (le_add_of_nonneg_right (sq_nonneg _))
        ((mul_le_mul_iff_right₀ A.mass_pos).mp t)

end Cloud

namespace Shape

structure Piece (s : ℝ → ℝ) (a b : ℝ) : Prop where
    mono : Monotone s
    order : a < b
    width : leftLim s b - rightLim s a ≤ 0.362
    variance : (middlePop mono.measurable order).variance ≤ varCap

def signal (s : ℝ → ℝ) (a b : ℝ) (t : ℝ) := s (Q a b t)

variable {ι : Type} [Fintype ι] [Nonempty ι]
variable {s g : ℝ → ℝ} {a b c : ℝ}

def reserve (P : Mesh ι) (s : ℝ → ℝ) (a b : ℝ) := 0.485 * P.residual (signal s a b)

namespace Piece

variable (h : Piece s a b) (P : Mesh ι)
include h

theorem compressed_loss (k : IndividualCells) :
        (P.projected s h.order).D + mass a b*(2*reserve P s a b) ≤
            (middlePop h.mono.measurable h.order).D := by
    have t := (P.compressed h.mono h.order).individual k h.width h.variance
    rw [P.moment_drop h.mono h.order] at t
    unfold reserve signal
    linarith only [t]

theorem outer (k : IndividualCells) :
        mass a b * (0.494046*P.m.scatter (P.avg (signal s a b)) + reserve P s a b) ≤
        (middlePop h.mono.measurable h.order).D / 2 := by
    have c := P.compressed h.mono h.order
    have e := c.new.individual k h.width (c.variance.trans h.variance)
    obtain ⟨p,q⟩ := P.projected_stats h.order s
    rw [p,q] at e
    unfold signal
    linarith only [e,h.compressed_loss P k]

theorem pair (j : Piece s b c) (k : IndividualCells) (z : MixtureCells)
        (u : Cloud.Zone (mass a b) (mass b c) (rightLim s a) (leftLim s b)
            (rightLim s b) (leftLim s c)) :
        let X := P.avg (signal s a b)
        let Y := P.avg (signal s b c)
        let A := middlePop h.mono.measurable h.order
        let B := middlePop j.mono.measurable j.order
        ∃ g : ℝ → ℝ, Moderate g ∧
            mass a b * (P.m.gross X g + reserve P s a b) +
            mass b c * (P.m.gross Y g + reserve P s b c) ≤ A.C B := by
    intro X Y A B
    let M := P.projected s h.order
    let N := P.projected s j.order
    have f := P.compressed h.mono h.order
    have t := P.compressed j.mono j.order
    have e : Cloud.Two A B (rightLim s a) (leftLim s b) (rightLim s b) (leftLim s c) := by
        refine ⟨f.old,t.old,?_⟩
        unfold A B
        rw [population_mass,population_mass]
        exact u
    have i := e.shrink z f t
    have d : M.C N = mass a b * P.m.gross X (M.merge N).predict +
            mass b c * P.m.gross Y (M.merge N).predict :=
        P.m.gross_eq X Y (source_Ioo h.order) (source_Ioo j.order)
    refine ⟨(M.merge N).predict,(f.new.merge t.new).bounded_predict,?_⟩
    have q : M.D + mass a b*(2*reserve P s a b) ≤ A.D := h.compressed_loss P k
    have w : N.D + mass b c*(2*reserve P s b c) ≤ B.D := j.compressed_loss P k
    change M.C N + (A.D-M.D)/2 + (B.D-N.D)/2 ≤ A.C B at i
    linarith only [i,d,q,w]

end Piece
end Shape

end

end Witsenhausen.Anchor
