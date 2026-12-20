import AnchorTrialLine

/-! Prices at normalized mass shares. Testing at the same receiver gives
a linear upper on each separately optimized pair. The two coefficients
are nonnegative, including the subtraction of the revealed half-loss. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Weights

variable {ι : Type} [Fintype ι] [Nonempty ι] (m : Weights ι)

def scaleBy {s : ℝ} (p : 0 < s) : Weights ι :=
    ⟨fun i => s * m.w i, fun i => mul_pos p (m.pos i)⟩

def gross (x : ι → ℝ) (g : ℝ → ℝ) := (m.cloud x).area g - (m.cloud x).D / 2

theorem gross_nn (x : ι → ℝ) {g : ℝ → ℝ} (h : Moderate g) : 0 ≤ m.gross x g := by
    obtain ⟨l,r,j⟩ := m.contained x
    unfold gross
    linarith only [j.optimal h,(m.cloud x).D_nn]

variable {s : ℝ}

omit [Nonempty ι] in
theorem total_scale (p : 0 < s) : (m.scaleBy p).total = s*m.total :=
    (Finset.mul_sum _ _ _).symm

omit [Nonempty ι] in
theorem mean_scale (p : 0 < s) (x : ι → ℝ) :
        (m.scaleBy p).mean x = m.mean x := by
    rw [mean,total_scale,mean]
    simp only [scaleBy,mul_assoc,← Finset.mul_sum,mul_div_mul_left _ _ p.ne']

omit [Nonempty ι] in
theorem fee_scale (p : 0 < s) (x e : ι → ℝ) :
        (m.scaleBy p).fee x e = s*m.fee x e := by
    simp only [fee,center,mean_scale]
    simp only [scaleBy,Finset.mul_sum,mul_assoc]

theorem area_scale (p : 0 < s) (x : ι → ℝ) (g : ℝ → ℝ) :
        ((m.scaleBy p).cloud x).area g = s*(m.cloud x).area g := by
    simp only [area,scaleBy,Finset.mul_sum,mul_assoc]

theorem predict_scale (p : 0 < s) (x : ι → ℝ) :
        ((m.scaleBy p).cloud x).predict = (m.cloud x).predict := by
    ext y
    apply mul_left_cancel₀ (mul_pos p ((m.cloud x).weight_pos y)).ne'
    have d : ((m.scaleBy p).cloud x).weight y = s*(m.cloud x).weight y := by
        simp only [weight,scaleBy,Finset.mul_sum,mul_assoc]
    rw [← d,first,d,mul_assoc,m.first]
    simp only [scaleBy,Finset.mul_sum,mul_assoc]

theorem D_scale (p : 0 < s) (x : ι → ℝ) :
        ((m.scaleBy p).cloud x).D = s*(m.cloud x).D := by
    rw [Cloud.D,m.predict_scale,m.area_scale]
    rfl

theorem gross_eq (x y : ι → ℝ) {a b : ℝ} (p : 0 < a) (q : 0 < b) :
        let M := m.scaleBy p
        let N := m.scaleBy q
        let g := ((M.cloud x).merge (N.cloud y)).predict
        M.charge N x y = a*m.gross x g + b*m.gross y g := by
    intro M N g
    obtain ⟨l,r,h⟩ := M.contained x
    obtain ⟨u,v,k⟩ := N.contained y
    rw [charge,Cloud.C,Cloud.D,h.area_merge k (h.merge k).bounded_predict]
    change (M.cloud x).area g + (N.cloud y).area g - (M.cloud x).D/2 - (N.cloud y).D/2 = _
    unfold M N gross
    rw [area_scale,area_scale,D_scale,D_scale]
    ring

theorem gross_le (x y : ι → ℝ) {a b : ℝ} (p : 0 < a) (q : 0 < b)
        {g : ℝ → ℝ} (j : Moderate g) :
        (m.scaleBy p).charge (m.scaleBy q) x y ≤ a*m.gross x g + b*m.gross y g := by
    obtain ⟨l,r,h⟩ := (m.scaleBy p).contained x
    obtain ⟨u,v,k⟩ := (m.scaleBy q).contained y
    have t := (h.merge k).optimal j
    rw [h.area_merge k j,area_scale,area_scale] at t
    rw [charge,Cloud.C,D_scale,D_scale,gross,gross]
    linarith only [t]

theorem fee_le (x e : ι → ℝ) {l r : ℝ} (h : ∀ i, x i ∈ Icc l r)
        (b : r-l ≤ 0.362) (z : ∀ i, |e i| ≤ 0.25) (u : m.total = 1) :
        m.fee x e ≤ 0.25 := by
    have p := (m.within h).center
    rw [Cloud.center,mass,m.eval] at p
    change m.mean x ∈ Icc l r at p
    have q (i : ι) : |m.center x i| ≤ 0.362 := by
        unfold center
        exact abs_le.mpr ⟨by linarith [p.2,(h i).1],by linarith [p.1,(h i).2]⟩
    have k (i : ι) : 0.125 * m.center x i ^ 2 + e i * m.center x i ≤ 0.25 := by
        have f := pow_le_pow_left₀ (abs_nonneg _) (q i) 2
        rw [sq_abs] at f
        have a := mul_le_mul (z i) (q i) (abs_nonneg _) (by norm_num)
        rw [← abs_mul] at a
        linarith only [f,a,le_abs_self (e i*m.center x i)]
    apply le_trans (Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (k i) (m.pos i).le)
    rw [← Finset.sum_mul,← total,u,one_mul]

end Weights

end

end Witsenhausen.Anchor
