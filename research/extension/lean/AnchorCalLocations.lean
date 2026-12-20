import AnchorCalChecks

/-! Absolute locations require the unrounded displacement and
phase tests. Enclose the two degree-five families directly in Lean. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Reference

theorem fixed_phase {p : Policy} {q : Six}
        (h : fixedFloor + 1.06e-7*(midpoint q.toFirst)^2 ≤ (cost p).toReal)
        (u : (cost p).toReal < provisional) : |midpoint q.toFirst| < 0.00016817434 := by
    unfold fixedFloor at h
    unfold provisional at u
    rw [abs_lt]
    constructor <;> nlinarith only [h,u]

theorem power_range {z ε : ℝ} (h : |z| ≤ ε) (u : ε ≤ 1) (n : ℕ) :
        |z^(n+2)| ≤ ε^2 := by
    rw [abs_pow,pow_add]
    have p := (abs_nonneg z).trans h
    exact (mul_le_of_le_one_left (by positivity)
        (pow_le_one₀ (abs_nonneg z) (h.trans u))).trans (pow_le_pow_left₀ (abs_nonneg _) h 2)

set_option maxHeartbeats 1200000 in
theorem fixed_edges {z : ℝ} (h : |z| ≤ 0.033634868) (i : Fin 5) :
        phasePoly (Eleven.edges i.castSucc) z ∈
        Icc ((fixedCaps i).1 + fixedWeights.limit i) ((fixedCaps i).2 - fixedWeights.limit i) := by
    have t := power_range h (by norm_num)
    obtain ⟨a,b⟩ := abs_le.mp h
    obtain ⟨c,d⟩ := abs_le.mp (t 0)
    obtain ⟨e,f⟩ := abs_le.mp (t 1)
    obtain ⟨g,j⟩ := abs_le.mp (t 2)
    obtain ⟨k,m⟩ := abs_le.mp (t 3)
    fin_cases i <;>
        norm_num [phasePoly,Eleven.edges,fixedCaps,fixedWeights,Matrix.cons_val] <;>
        constructor <;> linarith

set_option maxHeartbeats 1200000 in
theorem final_edges {z : ℝ} (h : |z| ≤ 0.00046501) (i : Fin 5) :
        cut i.castSucc z ∈
        Icc ((limits i.castSucc).1 + allowance i.castSucc)
            ((limits i.castSucc).2 - allowance i.castSucc) := by
    have t := power_range h (by norm_num)
    obtain ⟨a,b⟩ := abs_le.mp h
    obtain ⟨c,d⟩ := abs_le.mp (t 0)
    obtain ⟨e,f⟩ := abs_le.mp (t 1)
    obtain ⟨g,j⟩ := abs_le.mp (t 2)
    obtain ⟨k,m⟩ := abs_le.mp (t 3)
    fin_cases i <;>
        norm_num [cut,phasePoly,edges,limits,allowance,Matrix.cons_val] <;>
        constructor <;> linarith

end Cal

end

end Witsenhausen.Anchor
