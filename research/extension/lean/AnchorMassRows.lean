import AnchorSourceShift

/-! Reduce all source ratio tests to fixed Gaussian tails and interval
masses. The pilot cutoff and the later cutoff use different minimum lengths. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

structure MassCells : Prop where
    center : 0.13 ≤ mass 0 2.5
    incident : 0.13 ≤ mass 5 10
    decreasing : tail 9 ≤ 0.5*tail 5
    v : tail (13-8) ≤ 45*mass 13 (13+4.9375)
    u : tail (21.25-8.25) ≤ 500*mass 21.25 (21.25+5)
    pilot : tail (23-8.9375) ≤ 1200*mass 23 (23+5.3125)
    late : tail (27.5-8.625) ≤ 4247*mass 27.5 (27.5+4)
    truncated : tail 26.3125 ≤ Guard.eta*tail 22.3125

structure RatioCells : Prop where
    cuts : MassCells
    tests : Guard.Tests

variable {a b c : ℝ} {s g : ℝ → ℝ}

theorem MassCells.near (z : MassCells) (p : -5 ≤ a) (q : a ≤ 5)
        (h : 5 ≤ b-a) : 0.13 ≤ mass a b := by
    rcases le_total 0 a with i|i
    · exact z.incident.trans (right_mass i q h)
    rcases le_total 2.5 b with j|j
    · exact z.center.trans (mass_mono i j)
    have l : 0.13 ≤ mass (-2.5) 0 := by
        simpa using (z.center.trans_eq (mass_flip 0 2.5).symm)
    exact l.trans (mass_mono (by linarith) (by linarith))

theorem MassCells.reverse (z : MassCells) (x : 5 ≤ a) (y : 4 ≤ b-a) (c : ℝ) :
        mass b c ≤ mass a b := by
    have k := decreasing_ratio (by norm_num) (by norm_num) (by norm_num) z.decreasing x
        (show 9-5 ≤ b-a by linarith)
    rw [mass_tail (by linarith : a ≤ b)]
    exact (mass_of_tail b c).trans (by linarith only [k])

theorem central_match (h : 0.13 ≤ mass a b) (k : 0.13 ≤ mass b c)
        (q : 5.125 ≤ rightLim s b-leftLim s b) : matched s a b c := by
    refine ⟨.small,q,?_,?_⟩ <;> norm_num [Grade.ratio]
    · linarith only [k,mass_one a b]
    linarith only [h,mass_one b c]

theorem MassCells.at_v (z : MassCells)
        (t : a ∈ Icc (-2.5:ℝ) 5) (v : b ≤ 13)
        (x : b-a ∈ Icc (5.05:ℝ) 7.725) (y : 4.9375 ≤ c-b)
        (q : 5.125 ≤ rightLim s b-leftLim s b) : matched s a b c := by
    have r := z.near (b := b) (by linarith only [t.1]) t.2 (by linarith only [x.1])
    refine ⟨.small,q,ratio_endpoint (by norm_num [Grade.ratio]) v (by linarith only [x.2]) y z.v,?_⟩
    norm_num [Grade.ratio]
    linarith only [r,mass_one b c]

theorem RatioCells.retain (z : RatioCells) (j : 9.9375 ≤ b) (k : 5 ≤ c-b) :
        (1-Guard.eta)*source.real (Ioi b) ≤ mass b c := by
    have pos : 0 < Guard.eta := div_pos (source_Ioi _) (source_Ioi _)
    have e : tail 14.9375 ≤ Guard.eta * tail 9.9375 :=
        (div_mul_cancel₀ _ (tail_pos 9.9375).ne').ge
    have r := decreasing_ratio pos.le (z.tests.omitted.le.trans (by norm_num))
        (by norm_num) e j (show 14.9375-9.9375 ≤ c-b by linarith)
    change (1-Guard.eta)*tail b ≤ _
    rw [mass_tail (by linarith : b ≤ c)]
    linarith only [r]

theorem RatioCells.retain_late (z : RatioCells) (j : 22.3125 ≤ b) (k : 4 ≤ c-b) :
        (1-Guard.eta)*source.real (Ioi b) ≤ mass b c := by
    have pos : 0 < Guard.eta := div_pos (source_Ioi _) (source_Ioi _)
    have r := decreasing_ratio pos.le (z.tests.omitted.le.trans (by norm_num))
        (by norm_num) z.cuts.truncated j (show 26.3125-22.3125 ≤ c-b by linarith)
    change (1-Guard.eta)*tail b ≤ _
    rw [mass_tail (by linarith : b ≤ c)]
    linarith only [r]

theorem RatioCells.compare (z : RatioCells) (m : Facing s g)
        (i : 5 ≤ a) (j : 4 ≤ b-a)
        (w : leftLim s b-rightLim s a ≤ 0.362)
        (q : 5.125 ≤ rightLim s b-leftLim s b)
        (r : risk g (rightLim s b) < 0.22)
        (k : (1-Guard.eta)*source.real (Ioi b) ≤ mass b c)
        (u : mass a b ≤ 5500*mass b c) : matched s a b c := by
    have x := z.cuts.reverse i j c
    exact Guard.Comparison.select ⟨m,by linarith,w,q,r,k,u,
        by linarith only [x,mass_nonneg a b]⟩ z.tests

end Shape

end

end Witsenhausen.Anchor
