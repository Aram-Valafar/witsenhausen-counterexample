import AnchorOpposite

/-! Finite positive populations for rank projection and trial support.
Individual labels are retained even when two of the atoms coincide. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

structure Weights (ι : Type) where
    w : ι → ℝ
    pos : ∀ i, 0 < w i

namespace Weights

variable {ι κ : Type} [Fintype ι] [Nonempty ι] [Fintype κ] [Nonempty κ]

def atom (m x : ℝ) : Measure ℝ := ENNReal.ofReal m • Measure.dirac x

theorem atom_mass (m x : ℝ) : atom m x univ = ENNReal.ofReal m := by
    simp [atom]

def total (m : Weights ι) := ∑ i, m.w i

theorem positive (m : Weights ι) : 0 < m.total :=
    Finset.sum_pos (fun i _ => m.pos i) Finset.univ_nonempty

omit [Nonempty ι] in
theorem finite_mass (m : Weights ι) (x : ι → ℝ) :
        Measure.sum (fun i => atom (m.w i) (x i)) univ = ENNReal.ofReal m.total := by
    rw [Measure.sum_apply_of_countable,tsum_fintype,total,ENNReal.ofReal_sum_of_nonneg
        (fun i _ => (m.pos i).le)]
    simp_rw [atom_mass]

def cloud (m : Weights ι) (x : ι → ℝ) : Cloud where
    μ := Measure.sum (fun i => atom (m.w i) (x i))
    finite := ⟨by rw [finite_mass]; exact ENNReal.ofReal_lt_top⟩
    live := by
        rw [measureReal_def,finite_mass,ENNReal.toReal_ofReal m.positive.le]
        exact m.positive

theorem mass (m : Weights ι) (x : ι → ℝ) : (m.cloud x).mass = m.total := by
    unfold Cloud.mass cloud
    rw [measureReal_def,finite_mass,ENNReal.toReal_ofReal m.positive.le]

theorem eval (m : Weights ι) (x : ι → ℝ) (f : ℝ → ℝ) :
        (∫ u, f u ∂(m.cloud x).μ) = ∑ i, m.w i * f (x i) := by
    have j (s : Finset ι) : Integrable f (∑ i ∈ s, atom (m.w i) (x i)) := by
        classical
        induction s using Finset.induction_on with
        | empty => simp
        | @insert i s h ih =>
            rw [Finset.sum_insert h]
            exact ((integrable_dirac (by finiteness)).smul_measure
                ENNReal.ofReal_ne_top).add_measure ih
    have k : Integrable f (m.cloud x).μ := by
        unfold cloud
        dsimp only
        rw [Measure.sum_fintype]
        exact j _
    unfold cloud
    dsimp only
    rw [integral_sum_measure k,tsum_fintype]
    apply Finset.sum_congr rfl
    intro i _
    rw [atom,integral_smul_measure,integral_dirac,ENNReal.toReal_ofReal (m.pos i).le,smul_eq_mul]

theorem within (m : Weights ι) {x : ι → ℝ} {l r : ℝ} (h : ∀ i, x i ∈ Icc l r) :
        (m.cloud x).Within l r := by
    obtain ⟨i⟩ := ‹Nonempty ι›
    refine ⟨(h i).1.trans (h i).2,?_⟩
    rw [ae_iff]
    unfold cloud
    dsimp only
    rw [Measure.sum_apply_of_countable,tsum_fintype]
    apply Finset.sum_eq_zero
    intro a _
    simp [atom,(h a).1,(h a).2]

theorem bounded (x : ι → ℝ) : ∃ R : ℝ, 0 < R ∧ ∀ i, |x i| ≤ R := by
    obtain ⟨a,_,h⟩ := Finset.exists_max_image Finset.univ (fun i => |x i|) Finset.univ_nonempty
    exact ⟨|x a|+1,by positivity,fun i => (h i (Finset.mem_univ _)).trans
        (le_add_of_nonneg_right zero_le_one)⟩

theorem contained (m : Weights ι) (x : ι → ℝ) : ∃ l r, (m.cloud x).Within l r := by
    obtain ⟨R,_,h⟩ := bounded x
    exact ⟨-R,R,m.within fun i => abs_le.mp (h i)⟩

theorem moderate (m : Weights ι) (x : ι → ℝ) : Moderate (m.cloud x).predict := by
    obtain ⟨l,r,h⟩ := m.contained x
    exact h.bounded_predict

theorem weight (m : Weights ι) (x : ι → ℝ) (y : ℝ) :
        (m.cloud x).weight y = ∑ i, m.w i * tilt (x i) y := by
    rw [Cloud.weight_eq,m.eval]

theorem first (m : Weights ι) (x : ι → ℝ) (y : ℝ) :
        (m.cloud x).weight y*(m.cloud x).predict y = ∑ i, m.w i * (x i*tilt (x i) y) := by
    rw [Cloud.weight_num,m.eval]

theorem area (m : Weights ι) (x : ι → ℝ) (g : ℝ → ℝ) :
        (m.cloud x).area g = ∑ i, m.w i * risk g (x i) := m.eval x _

theorem rebase (m : Weights ι) (x : ι → ℝ) (a : ℝ) :
        (m.cloud x).rebase a = m.cloud (fun i => x i-a) := by
    apply Cloud.ext_measure
    ext S hs
    unfold Cloud.rebase cloud
    dsimp only
    rw [Measure.map_apply (by fun_prop) hs,Measure.sum_apply_of_countable,
        Measure.sum_apply_of_countable,tsum_fintype,tsum_fintype]
    apply Finset.sum_congr rfl
    intro i _
    simp only [atom,Measure.smul_apply,Measure.dirac_apply,indicator,mem_preimage]
    rfl

def join (m : Weights ι) (n : Weights κ) : Weights (ι ⊕ κ) :=
    ⟨Sum.elim m.w n.w,fun i => by cases i with
        | inl i => exact m.pos i
        | inr i => exact n.pos i⟩

theorem merge (m : Weights ι) (n : Weights κ) (x : ι → ℝ) (y : κ → ℝ) :
        (m.join n).cloud (Sum.elim x y) = (m.cloud x).merge (n.cloud y) := by
    apply Cloud.ext_measure
    unfold Cloud.merge cloud
    simp only [Measure.sum_fintype,Fintype.sum_sum_type,join,Sum.elim_inl,Sum.elim_inr]

end Weights

end

end Witsenhausen.Anchor
