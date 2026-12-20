import AnchorReserve

/-! A finite witness allocates each grid slope among the hinges. The proof
of the continuous majorant and the integrated charge uses no hull algorithm. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

structure Hull (n : ℕ) where
    slope : Fin n → ℝ
    knot : Fin n → ℝ

namespace Hull

variable {n : ℕ} {η cap T : ℝ} (h : Hull n)

def lines (z : ℝ) := ∑ i, h.slope i * hinge (h.knot i) z
def price := ∑ i, h.slope i * charge (h.knot i)
def total (η : ℝ) := h.price + allowance + 0.0016/(0.04-η)*premium (threshold η)
def roof (η z : ℝ) := h.lines z + allowance + surcharge η z

structure Check (η cap : ℝ) : Prop where
    inc : ∀ i, 0 ≤ h.slope i
    start : ∀ i, 0 ≤ h.knot i
    node : ∀ j : Fin 4097, ∃ w : Fin n → ℝ,
        (∀ i, w i ∈ Icc 0 (h.slope i)) ∧
        (∑ i, w i) = 0.08*((j.val:ℝ)/128) ∧
        (∑ i, w i*h.knot i) ≤ debit η (j.val/128)
    cost : h.total η < cap

variable {h} (k : h.Check η cap)
include k

theorem Check.grid (z : ℝ) (j : Fin 4097) :
        0.08*z*((j.val:ℝ)/128)-debit η (j.val/128) ≤ h.lines z := by
    obtain ⟨w,b,s,p⟩ := k.node j
    have e : 0.08*z*((j.val:ℝ)/128) = (∑ i, w i)*z := by rw [s]; ring
    rw [e,Finset.sum_mul]
    refine le_trans (sub_le_sub_left p _) ?_
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_le_sum
    intro i _
    rw [← mul_sub]
    exact (mul_le_mul_of_nonneg_left (le_max_left _ 0) (b i).1).trans
        (mul_le_mul_of_nonneg_right (b i).2 (le_max_right _ _))

theorem Check.cover (p : 0 ≤ η) (q : η < 0.04) {r : ℝ} (u : 0 ≤ r) (z : ℝ) :
        0.08*z*r-debit η r ≤ h.roof η z := by
    rcases le_or_gt r 32 with v|v
    · refine (interpolate p (k.grid z) u v).trans (le_add_of_nonneg_right ?_)
      exact mul_nonneg (div_nonneg (by norm_num) (sub_nonneg.mpr q.le)) (rare_nn _ _)
    · refine (distant q v).trans (le_add_of_nonneg_left (add_nonneg ?_ ?_))
      · exact Finset.sum_nonneg fun i _ => mul_nonneg (k.inc i) (le_max_right _ _)
      · unfold allowance
        positivity

theorem Check.evaluate (q : η < 0.04) (t : 39 < T) :
        Integrable (fun z => h.roof η |z.1-z.2|) ((law T).prod (law T)) ∧
        (∫ z, h.roof η |z.1-z.2| ∂(law T).prod (law T)) < cap := by
    have d := sub_pos.mpr q
    have a := rare_bound t (show 0 ≤ threshold η by unfold threshold; positivity)
    have b (i : Fin n) (_ : i ∈ Finset.univ) :
            Integrable (fun z => h.slope i*hinge (h.knot i) |z.1-z.2|) ((law T).prod (law T)) :=
        (hinge_bound t (k.start i)).1.const_mul _
    have i : Integrable (fun z => h.lines |z.1-z.2|) ((law T).prod (law T)) :=
        integrable_finset_sum _ b
    have l : (∫ z, h.lines |z.1-z.2| ∂(law T).prod (law T)) ≤ h.price := by
        unfold lines price
        rw [integral_finset_sum _ b]
        apply Finset.sum_le_sum
        intro j _
        rw [integral_const_mul]
        exact mul_le_mul_of_nonneg_left (hinge_bound t (k.start j)).2 (k.inc j)
    have j : Integrable (fun z => h.lines |z.1-z.2|+allowance) ((law T).prod (law T)) :=
        i.add (integrable_const _)
    have m : Integrable (fun z => surcharge η |z.1-z.2|) ((law T).prod (law T)) :=
        a.1.const_mul _
    refine ⟨j.add m,lt_of_le_of_lt ?_ k.cost⟩
    unfold roof total
    rw [integral_add j m,integral_add i (integrable_const _),Moments.constant]
    unfold surcharge
    rw [integral_const_mul]
    exact add_le_add (add_le_add l le_rfl) (mul_le_mul_of_nonneg_left a.2 (by positivity))

end Hull

end Excess

end

end Witsenhausen.Anchor
