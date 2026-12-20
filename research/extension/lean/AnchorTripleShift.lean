import AnchorTripleMoment

/-! Moving both endpoints changes each conditional quantile by at most
the larger endpoint displacement. This follows from a Gaussian shift
comparison on the portions before and after the original quantile. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Triple

open Cal Shape

variable {a b c d H t : ℝ}

theorem balance (p : a < b) (q : t ∈ Ioo (0:ℝ) 1) :
        (1-t)*mass a (Q a b t) = t*mass (Q a b t) b := by
    obtain ⟨l,r⟩ := Q_in p t
    rw [mass_eq l,mass_eq r,Q_prob p,clip_id (Ioo_subset_Icc_self q),mass_eq p.le]
    ring

theorem upper (p : a < b) (q : c < d) (k : t ∈ Ioo (0:ℝ) 1) (w : 0 ≤ H)
        (l : c ≤ a+H) (r : d ≤ b+H) : Q c d t ≤ Q a b t+H := by
    let x := Q a b t
    have h : (1-t)*mass (a+H) (x+H) ≥ t*mass (x+H) (b+H) := by
        have g := mul_le_mul_of_nonneg_left (less_shift w a x) (sub_nonneg.mpr k.2.le)
        have f := mul_le_mul_of_nonneg_left (more_shift w x b) k.1.le
        have e : (1-t)*mass a x = t*mass x b := balance p k
        linarith only [f,g,congrArg (shiftFactor x H * ·) e]
    rw [mass_eq (add_le_add (Q_in p t).1 (le_refl H)),
        mass_eq (add_le_add (Q_in p t).2 (le_refl H))] at h
    apply F_strict.le_iff_le.mp
    rw [Q_prob q,clip_id (Ioo_subset_Icc_self k),mass_eq q.le]
    change _ ≤ F (x+H)
    linarith only [h,mul_le_mul_of_nonneg_left (F_strict.monotone l) (sub_nonneg.mpr k.2.le),
        mul_le_mul_of_nonneg_left (F_strict.monotone r) k.1.le]

theorem quantile (p : a < b) (q : c < d) (k : t ∈ Ioo (0:ℝ) 1)
        (l : |c-a| ≤ H) (r : |d-b| ≤ H) : |Q c d t-Q a b t| ≤ H := by
    have h := (abs_nonneg _).trans l
    obtain ⟨i,j⟩ := abs_le.mp l
    obtain ⟨o,y⟩ := abs_le.mp r
    exact abs_le.mpr ⟨by linarith only [upper q p k h (by linarith) (by linarith)],
        by linarith only [upper p q k h (by linarith) (by linarith)]⟩

theorem project {x : ℝ} (p : a < b) (q : c < d) (k : x ∈ Icc a b)
        (l : |c-a| ≤ H) (r : |d-b| ≤ H) :
        ∃ t ∈ Icc (0:ℝ) 1, line a b t = x ∧ line c d t ∈ Icc c d ∧
            |line c d t-x| ≤ H := by
    let u := (x-a)/(b-a)
    have h : u ∈ Icc (0:ℝ) 1 := ⟨div_nonneg (sub_nonneg.mpr k.1) (sub_pos.mpr p).le,
        (div_le_one (sub_pos.mpr p)).mpr (sub_le_sub k.2 le_rfl)⟩
    have e : line a b u = x := by
        unfold u line
        field_simp [(sub_pos.mpr p).ne']
        ring
    refine ⟨u,h,e,?_,?_⟩
    · unfold line
      constructor <;> nlinarith only [mul_nonneg h.1 (sub_nonneg.mpr q.le),
          mul_nonneg (sub_nonneg.mpr h.2) (sub_nonneg.mpr q.le)]
    rw [← e,line,line]
    obtain ⟨e₁,e₂⟩ := abs_le.mp l
    obtain ⟨f₁,f₂⟩ := abs_le.mp r
    rw [abs_le]
    constructor <;> linarith only [mul_le_mul_of_nonneg_left e₁ (sub_nonneg.mpr h.2),
        mul_le_mul_of_nonneg_left e₂ (sub_nonneg.mpr h.2),
        mul_le_mul_of_nonneg_left f₁ h.1,mul_le_mul_of_nonneg_left f₂ h.1]

def Motion (U V : Curve) (θ δ : ℝ) :=
    ∃ H : ℝ, |V.a-U.a| ≤ H ∧ |V.b-U.b| ≤ H ∧
        ∀ t ∈ Icc (0:ℝ) 1, |V.physical (line V.a V.b t)-θ-U.physical (line U.a U.b t)|
            + 0.1*H ≤ δ

theorem Motion.compare {U V : Curve} {θ δ : ℝ}
        (v : Motion U V θ δ) (h : U.a < U.b) (k : V.Test)
        (p : t ∈ Ioo (0:ℝ) 1) : |V.signal t-θ-U.signal t| ≤ δ := by
    obtain ⟨H,l,r,f⟩ := v
    obtain ⟨u,e,j,y,a⟩ := project h k.ordered (Q_in h t) l r
    have m := quantile h k.ordered p l r
    have w := f u e
    rw [j] at w
    have b := Q_in k.ordered t
    let x := line V.a V.b u
    have n : |V.signal t - V.physical x| ≤ 0.1*H := by
        have d : ∀ z, HasDerivAt V.physical (deriv V.physical z) z :=
            fun z => (V.smooth_physical.differentiable le_rfl z).hasDerivAt
        rcases eq_or_ne (Q V.a V.b t) x with g|g
        · rw [Curve.signal,g,sub_self,abs_zero]
          linarith only [(abs_nonneg _).trans l]
        obtain ⟨z,i,c⟩ := Cal.between d g
        have q := k.derivative z (uIcc_subset_Icc y b i)
        rw [slope_def_field,eq_div_iff (sub_ne_zero.mpr g)] at c
        rw [Curve.signal,← c,abs_mul,abs_of_nonneg q.1]
        have t₀ := abs_sub_le (Q V.a V.b t) (Q U.a U.b t) x
        rw [abs_sub_comm (Q U.a U.b t) x] at t₀
        change |x - Q U.a U.b t| ≤ H at a
        linarith only [t₀,m,a,mul_le_mul_of_nonneg_right q.2 (abs_nonneg (Q V.a V.b t-x))]
    change |V.physical x-θ-U.signal t| + 0.1*H ≤ δ at w
    rw [abs_le] at n
    rw [← le_sub_iff_add_le,abs_le] at w
    exact abs_le.mpr ⟨by linarith [n.1,w.1],by linarith [n.2,w.2]⟩

end Triple

end

end Witsenhausen.Anchor
