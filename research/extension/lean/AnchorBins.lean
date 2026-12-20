import AnchorMesh

/-! Exact projection onto the rank bins. The comparison
uses conditional Jensen for arbitrary continuous convex functions,
then the two revealed-loss estimates for the square. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

variable {ι : Type} {l r a b : ℝ} {f g s : ℝ → ℝ}

theorem segment_profile (m : Monotone s) (e : a < b) :
        Profile (fun t => s (Q a b t)) (rightLim s a) (leftLim s b) := by
    refine ⟨m.measurable.comp (Q_mono e).measurable,?_⟩
    filter_upwards [uniform_ae] with t ht
    have h := Q_interior e ht
    exact ⟨m.rightLim_le h.1,m.le_leftLim h.2⟩

namespace Mesh

variable (P : Mesh ι) [Fintype ι]

def residual (f : ℝ → ℝ) :=
    (∫ t, f t^2 ∂uniform) - ∑ i, P.m.w i * P.avg f i ^ 2

omit [Fintype ι] in
theorem avg_sub (p : Integrable f uniform) (q : Integrable g uniform) :
        P.avg (fun t => f t-g t) = P.avg f - P.avg g := by
    ext i
    rw [avg,integral_sub p.restrict q.restrict,sub_div]
    rfl

theorem residual_eq (p : Profile f l r) : P.residual f =
        ∑ i, ∫ t in P.bin i, (f t-P.avg f i)^2 ∂uniform := by
    rw [residual,P.partition p.square,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    have e (t : ℝ) : (f t-P.avg f i)^2 =
            f t^2-2*P.avg f i*f t+P.avg f i^2 := by ring
    have q := p.int.restrict (s := P.bin i)
    have k := p.square.restrict (s := P.bin i)
    simp_rw [e]
    rw [integral_add (k.sub' (q.const_mul _)) (integrable_const _),
        integral_sub k (q.const_mul _),integral_const_mul,← mass_avg P f,
        setIntegral_const,P.measure,smul_eq_mul]
    ring

theorem residual_nn (p : Profile f l r) : 0 ≤ P.residual f := by
    rw [P.residual_eq p]
    exact Finset.sum_nonneg fun _ _ => integral_nonneg fun _ => sq_nonneg _

theorem scatter_loss [Nonempty ι] (p : Profile f l r) :
        P.m.scatter (P.avg f) + P.residual f =
            (∫ t, f t^2 ∂uniform) - (∫ t, f t ∂uniform)^2 := by
    rw [P.m.scatter_eq,P.mean p.int,P.unit,residual]
    ring

variable [Nonempty ι]

def projected (s : ℝ → ℝ) (h : a < b) :=
    (P.m.scaleBy (source_Ioo h)).cloud (P.avg (fun t => s (Q a b t)))

theorem compressed (m : Monotone s) (h : a < b) :
        Cloud.Compression (middlePop m.measurable h) (P.projected s h)
            (rightLim s a) (leftLim s b) := by
    have p := segment_profile m h
    refine ⟨pop_support m h,(P.m.scaleBy (source_Ioo h)).within (P.avg_in p),?_,?_⟩
    · rw [projected,Weights.mass,Weights.total_scale,P.unit,mul_one,population_mass]
    intro f hf k
    rw [projected,Weights.eval,population_integral _ _ hf.measurable,
        Q_push h (f := fun x => f (s x)) (hf.measurable.comp m.measurable),P.partition (p.comp hf)]
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    have j := P.jensen p i hf k
    rw [Weights.scaleBy]
    dsimp only
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left j (source_Ioo h).le

theorem moment_drop (m : Monotone s) (h : a < b) :
        (∫ x, x^2 ∂(middlePop m.measurable h).μ) - (∫ x, x^2 ∂(P.projected s h).μ) =
        mass a b * P.residual (fun t => s (Q a b t)) := by
    rw [population_integral _ _ (by fun_prop),Q_push h (by have := m.measurable; fun_prop),
        projected,Weights.eval,residual,mul_sub,Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    exact mul_assoc _ _ _

theorem projected_stats (h : a < b) (s : ℝ → ℝ) :
        (P.projected s h).mass = mass a b ∧
        (P.projected s h).variance = P.m.scatter (P.avg (fun t => s (Q a b t))) := by
    let x := P.avg (fun t => s (Q a b t))
    have k : (P.projected s h).mass = mass a b := by
        rw [projected,Weights.mass,Weights.total_scale,P.unit,mul_one]
        rfl
    have t : (P.projected s h).center = P.m.mean x := by
        rw [projected,Cloud.center,Weights.eval,Weights.mass]
        exact P.m.mean_scale (source_Ioo h) x
    refine ⟨k,?_⟩
    rw [Cloud.variance,t,k,projected,Weights.eval,
        div_eq_iff (show 0 < mass a b from source_Ioo h).ne',mul_comm,
        Weights.scatter,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    exact mul_assoc _ _ _

end Mesh

end Shape

end

end Witsenhausen.Anchor
