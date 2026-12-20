import AnchorCalGrid

/-! Continuous changes of the observation argument matter in the limit
of the first variation. Convergence of likelihoods at fixed arguments alone
would not justify evaluating a varying predictor on moving atoms. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

structure Models (P : ℕ → Cloud) (A : Cloud) : Prop where
    box : ∃ l r, A.Within l r ∧ ∀ n, (P n).Within l r
    den : ∀ {y : ℕ → ℝ} {z}, Tendsto y atTop (𝓝 z) →
        Tendsto (fun n => (P n).den (y n)) atTop (𝓝 (A.den z))
    num : ∀ {y : ℕ → ℝ} {z}, Tendsto y atTop (𝓝 z) →
        Tendsto (fun n => (P n).num (y n)) atTop (𝓝 (A.num z))

variable {P Q : ℕ → Cloud} {A B : Cloud} {l r m : ℝ} {x : Tab} {f : ℝ → ℝ}

theorem Models.merge (a : Models P A) (b : Models Q B) :
        Models (fun n => (P n).merge (Q n)) (A.merge B) := by
    obtain ⟨l,r,h,k⟩ := a.box
    obtain ⟨u,v,j,o⟩ := b.box
    refine ⟨⟨_,_,h.merge j,fun n => (k n).merge (o n)⟩,?_,?_⟩
    · intro y z p
      simp_rw [Cloud.merge_den]
      exact (a.den p).add (b.den p)
    intro y z p
    simp_rw [Cloud.merge_num]
    exact (a.num p).add (b.num p)

theorem Models.predict (a : Models P A) {y : ℕ → ℝ} {z} (h : Tendsto y atTop (𝓝 z)) :
        Tendsto (fun n => (P n).predict (y n)) atTop (𝓝 (A.predict z)) :=
    (a.num h).div (a.den h) (A.den_pos z).ne'

theorem Limit.constant {y : ℕ → ℝ} {z} (h : Tendsto y atTop (𝓝 z)) :
        Limit (fun n _ => y n) (fun _ => z) := by
    obtain ⟨M,k⟩ := h.abs.bddAbove_range
    exact ⟨⟨M,fun n _ => k (mem_range_self n)⟩,fun _ _ => h⟩

def weights (p : 0 < m) (n : ℕ) := (grid n).m.scaleBy p

theorem total (p : 0 < m) (n : ℕ) : (weights p n).total = m := by
    rw [weights,Weights.total_scale,Mesh.unit,mul_one]

def series (p : 0 < m) (f : ℝ → ℝ) (n : ℕ) := (weights p n).cloud (sample f n)

theorem scaled_sum (p : 0 < m) {n : ℕ} (R : Fin (n+1) → ℝ) :
        (∑ i, (weights p n).w i * R i) = m * ∑ i, (grid n).m.w i * R i := by
    simp only [weights,Weights.scaleBy,mul_assoc,Finset.mul_sum]

theorem Limit.sum (h : Limit x f) (p : 0 < m) :
        Tendsto (fun n => ∑ i, (weights p n).w i * x n i) atTop (𝓝 (m * Cal.avg f)) := by
    simp_rw [scaled_sum]
    exact h.avg.const_mul _

theorem Arc.models (h : Arc f l r) (p : 0 < m) : Models (series p f) (h.law p) := by
    refine ⟨⟨_,_,h.within p,fun n => (weights p n).within (h.range n)⟩,?_,?_⟩
    · intro y z k
      simp_rw [Cloud.den,series,Weights.eval]
      rw [h.eval p (by fun_prop)]
      exact (((Limit.constant k).sub h.limit).comp continuous_phi).sum p
    intro y z k
    simp_rw [Cloud.num,series,Weights.eval]
    rw [h.eval p (by fun_prop)]
    exact (h.limit.mul (((Limit.constant k).sub h.limit).comp continuous_phi)).sum p

def test (first : Bool) (z d : ℝ) := if first then z*d^2 - 2*d else d^2

def moment (first : Bool) (g : ℝ → ℝ) (a : ℝ) :=
    ∫ z, test first z (err g a z) ∂noise

theorem first_eq {g : ℝ → ℝ} (h : Moderate g) : moment true g = velocity g := by
    ext a
    exact (velocity_integral h a).symm

theorem Models.moment (a : Models P A) (e : Limit x f) (first : Bool) :
        Limit (fun n i => Cal.moment first (P n).predict (x n i))
            (fun t => Cal.moment first A.predict (f t)) := by
    obtain ⟨l,r,_,w⟩ := a.box
    obtain ⟨M,k⟩ := e.bounded
    let D := max |l| |r| + M
    let R (z : ℝ) := (|z|+1)*D^2+2*D
    have pos : 0 ≤ D := add_nonneg (le_max_of_le_left (abs_nonneg l))
        ((abs_nonneg _).trans (k 0 0))
    have h (n : ℕ) (i : Fin (n+1)) (z : ℝ) :
            ‖test first z (err (P n).predict (x n i) z)‖ ≤ R z := by
        let d := err (P n).predict (x n i) z
        have m : |d| ≤ D := by
            obtain ⟨q,s⟩ := (w n).predict (x n i+z)
            exact (abs_sub _ _).trans (add_le_add (abs_le.mpr
                ⟨(neg_le.mpr ((neg_le_abs l).trans (le_max_left _ _))).trans q,
                    s.trans ((le_abs_self _).trans (le_max_right _ _))⟩) (k n i))
        have j : d^2 ≤ D^2 := by simpa using pow_le_pow_left₀ (abs_nonneg _) m 2
        change ‖test first z d‖ ≤ R z
        simp only [Real.norm_eq_abs,test,R]
        split
        · apply (abs_sub _ _).trans
          rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg d),abs_of_pos (by norm_num : (0:ℝ)<2)]
          exact add_le_add (mul_le_mul (le_add_of_nonneg_right zero_le_one)
              j (sq_nonneg _) (by positivity)) (by linarith only [m])
        rw [abs_of_nonneg (sq_nonneg _)]
        linarith only [j,pos,mul_nonneg (abs_nonneg z) (sq_nonneg D)]
    have I : Integrable R noise :=
        (((moderate_id.integrable 0 1).abs.add (integrable_const (1:ℝ))).mul_const
            (D^2)).add (integrable_const _)
    refine ⟨⟨∫ z, R z ∂noise,fun n i => ?_⟩,?_⟩
    · rw [← Real.norm_eq_abs]
      exact norm_integral_le_of_norm_le I (.of_forall (h n i))
    intro t ht
    unfold Cal.moment
    refine tendsto_integral_of_dominated_convergence R (fun n => ?_) I
        (fun n => .of_forall (h n (index n t))) (.of_forall fun z => ?_)
    · unfold test err
      split <;> fun_prop
    have j := e.point t ht
    have d := (a.predict (j.add_const z)).sub j
    unfold test
    cases first
    · exact d.pow 2
    exact ((d.pow 2).const_mul z).sub (d.const_mul 2)

end Cal

end

end Witsenhausen.Anchor
