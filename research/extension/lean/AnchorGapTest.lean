import AnchorShortfall

/-! Integrate the posterior bound on the exact 1/256 noise grid.
A scalar lower sum can rule out a short gap for every facing optimizer. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape
namespace Guard

def node (i : ℕ) : ℝ := 1 + i/256

def cell (M d : ℝ) (i : ℕ) :=
    noise.real (Ioc (-node (i+1)) (-node i)) * (max 0 (shortfall M d (node i)))^2

def sum (M d : ℝ) := ∑ i ∈ Finset.range 1024, cell M d i

variable {s g : ℝ → ℝ} {a b c d M : ℝ}

theorem partial_sum (h : Facing s g) (v : Inputs s a b M d) (n : ℕ) (t : n ≤ 1024) :
        ∑ i ∈ Finset.range n, cell M d i ≤
            ∫ z in Ioc (-node n) (-node 0), (g (rightLim s b+z)-rightLim s b)^2 ∂noise := by
    induction n with
    | zero => simp
    | succ i ih =>
        have r : (i:ℝ) + 1 ≤ 1024 := by exact_mod_cast t
        have e : node i = 1 + (i:ℝ)/256 := rfl
        have f : node (i+1) = 1 + ((i:ℝ)+1)/256 := by simp [node]
        have j : 1 ≤ node i := by rw [e]; linarith [Nat.cast_nonneg (α := ℝ) i]
        have k : node (i+1) ≤ 5 := by linarith only [f,r]
        have p : -node (i+1) ≤ -node i := by linarith only [e,f]
        have q : -node i ≤ -node 0 := neg_le_neg (by simpa [node] using j)
        have w : Disjoint (Ioc (-node (i+1)) (-node i)) (Ioc (-node i) (-node 0)) :=
            disjoint_left.mpr fun _ x y => y.1.not_ge x.2
        have m := risk_integrable h.moderate (rightLim s b)
        rw [Finset.sum_range_succ,add_comm,← Ioc_union_Ioc_eq_Ioc p q,
            setIntegral_union w measurableSet_Ioc m.restrict m.restrict]
        refine add_le_add ?_ (ih (by omega))
        rw [cell,← smul_eq_mul,← setIntegral_const]
        apply setIntegral_mono_on (integrable_const _) m.restrict measurableSet_Ioc
        intro x hx
        have step := v.loss j (z := -x) (by linarith only [hx.2]) (by linarith only [hx.1,k])
        rw [h.bayes,← sub_neg_eq_add]
        exact step

theorem Inputs.risk_bound (v : Inputs s a b M d) (h : Facing s g) :
        sum M d ≤ risk g (rightLim s b) :=
    (partial_sum h v 1024 le_rfl).trans
        (setIntegral_le_integral (risk_integrable h.moderate _) (.of_forall fun _ => sq_nonneg _))

structure Tests : Prop where
    omitted : eta < 0.1
    medium : 0.22 < sum 45 5.375
    wide : 0.22 < sum 110 5.625
    outer : 0.22 < sum 490 6
    extreme : 0.22 < sum 1600 6.25

structure Comparison (s g : ℝ → ℝ) (a b c : ℝ) : Prop where
    facing : Facing s g
    order : a < b
    width : leftLim s b-rightLim s a ≤ 0.362
    gap : 5.125 ≤ rightLim s b-leftLim s b
    price : risk g (rightLim s b) < 0.22
    remaining : (1-eta)*source.real (Ioi b) ≤ mass b c
    forward : mass a b ≤ 5500*mass b c
    backward : mass b c ≤ 45*mass a b

theorem Comparison.test (h : Comparison s g a b c) (y : Tests) (p : 0 < M)
        (t : 0.22 < sum M d) (e : M*mass b c ≤ mass a b) :
        d ≤ rightLim s b - leftLim s b := by
    by_contra! bad
    have z : Inputs s a b M d :=
        ⟨h.facing.response.monotone,h.order,h.gap,by linarith only [bad,h.width],
            by rw [mul_assoc]; exact (mul_le_mul_of_nonneg_left h.remaining p.le).trans e,
            p,y.omitted⟩
    exact (h.price.trans t).not_ge (z.risk_bound h.facing)

theorem Comparison.select (h : Comparison s g a b c) (y : Tests) : matched s a b c := by
    have x : 0 < mass a b := source_Ioo h.order
    rcases le_total (mass a b) (45*mass b c) with i|i
    · exact ⟨.small,h.gap,i,h.backward⟩
    rcases le_total (mass a b) (110*mass b c) with j|j
    · exact ⟨.medium,h.test y (by norm_num) y.medium i,j,
          by norm_num [Grade.ratio]; linarith only [x,h.backward]⟩
    rcases le_total (mass a b) (490*mass b c) with k|k
    · exact ⟨.wide,h.test y (by norm_num) y.wide j,k,
          by norm_num [Grade.ratio]; linarith only [x,h.backward]⟩
    rcases le_total (mass a b) (1600*mass b c) with l|l
    · exact ⟨.outer,h.test y (by norm_num) y.outer k,l,
          by norm_num [Grade.ratio]; linarith only [x,h.backward]⟩
    exact ⟨.extreme,h.test y (by norm_num) y.extreme l,h.forward,
        by norm_num [Grade.ratio]; linarith only [x,h.backward]⟩

end Guard
end Shape

end

end Witsenhausen.Anchor
