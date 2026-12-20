import AnchorRankReflect

/-! Numerical witnesses for the rank cone. The remaining scalar Gaussian
comparisons are mass lower bounds and the two endpoint density tests
on each of the actual and nominal intervals. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

structure RankRate where
    weight : ℝ
    slope : ℝ
    offset : ℝ

def fixedRate : Fin 4 → RankRate :=
    ![⟨0.4900343145,0.3815803659,1.794413863e-6⟩,
      ⟨0.2318132735,1.058096479,2.608955744e-6⟩,
      ⟨0.02277417829,4.238981624,8.323663292e-6⟩,
      ⟨0.0003690758527,27.42801678,6.538498766e-5⟩]

def fixedWidth : Fin 4 → ℝ := ![0.000058,0.000104,0.000356,0.002625]

def finalRate : Fin 6 → RankRate :=
    ![⟨0.4900557097,0.3815553222,2.401400285e-8⟩,
      ⟨0.2318258635,1.057966355,3.491454137e-8⟩,
      ⟨0.02277611867,4.238067617,1.113903135e-7⟩,
      ⟨0.0003691281156,27.41103363,8.749812001e-7⟩,
      ⟨6.697775656e-7,317.7294421,2.05410191e-5⟩,
      ⟨8.053248978e-11,7985.578616,0.001873275795⟩]

namespace RankRate

variable (u : RankRate)

structure Works (gap width : ℝ) : Prop where
    positive : 0 < u.slope
    room : width-u.offset ∈ Icc (0:ℝ) u.slope
    offset : 0 ≤ u.offset
    mean : gap ≤ u.weight*(0.0019*u.offset^2)
    shape : gap ≤ u.weight*(0.0399*((width-u.offset)^3/(3*u.slope)))

def Test (x y : ℝ) :=
    0.05*mass x y ≤ u.slope*sourcePDF x ∧ 0.05*mass x y ≤ u.slope*sourcePDF y

structure Fits (I : Interval) : Prop where
    mass : u.weight ≤ I.m
    current : u.Test I.c I.e
    trial : u.Test I.P.a I.P.b

variable {u} {x y gap width : ℝ} {I : Interval}

theorem Test.bound (v : u.Test x y) (p : 0 < u.slope) (e : x < y) (t : ℝ) :
        0.05*speed x y t ≤ u.slope := by
    rw [speed,← mul_div_assoc,div_le_iff₀ (sourcePDF_pos _)]
    obtain ⟨a,b⟩ := Q_in e t
    rcases le_total 0 (Q x y t) with h|h
    · exact v.2.trans (mul_le_mul_of_nonneg_left (sourcePDF_mono h b) p.le)
    rw [← pdf_flip]
    exact v.1.trans (mul_le_mul_of_nonneg_left ((pdf_flip x).symm.le.trans
        (sourcePDF_mono (neg_nonneg.mpr h) (neg_le_neg a))) p.le)

theorem Fits.tube (v : u.Fits I) (h : u.Works gap width) (o : I.c < I.e)
        (q : I.P.a < I.P.b) : Tube I gap width := by
    have a := h.positive
    have b := h.room.1
    exact ⟨u.slope,width-u.offset,u.offset,a,h.room,h.offset,by linarith,
        h.mean.trans (mul_le_mul_of_nonneg_right v.mass (by positivity)),
        h.shape.trans (mul_le_mul_of_nonneg_right v.mass (by positivity)),
        fun t _ => ⟨v.current.bound a o t,v.trial.bound a q t⟩⟩

end RankRate

theorem fixed_rate (i : Fin 4) : (fixedRate i).Works fixedGap (fixedWidth i) := by
    fin_cases i <;> constructor <;> norm_num [fixedRate,fixedWidth,Matrix.cons_val,
        fixedGap,provisional,fixedFloor,mem_Icc]

theorem final_rate (i : Fin 6) : (finalRate i).Works finalGap (Reference.uniform i) := by
    fin_cases i <;> constructor <;> norm_num [finalRate,Reference.uniform,Matrix.cons_val,
        finalGap,trialCap,finalBase,interactionFloor,finalSide,mem_Icc]

end Cal

end

end Witsenhausen.Anchor
