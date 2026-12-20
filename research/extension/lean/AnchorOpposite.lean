import AnchorSecant

/-! From the scalar signed tests and the secant moment comparison to the
opposite-band kernel inequality. The scalar tests use only two masses,
two support intervals and one test distance. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cloud

def SignCell (m n l r u v T : ℝ) := ∀ x ∈ Icc l r, ∀ z ∈ Icc u v,
    0 ≤ m*(x*phi (T-x))+n*(z*phi (T-z))

def AcrossCell (m n l r u v b : ℝ) : Prop :=
    ∃ T L H c d : ℝ, 0 < c ∧ 0 < d ∧ SignCell m n l r u v T ∧
        (∀ x ∈ Icc l r ∪ Icc u v, x^2 ∈ Icc (L^2) (H^2)) ∧
        (∀ y U, U ∈ Icc (L^2) (H^2) → c-d*y^2 ≤ moment b y U) ∧
        0 < ∫ y in Ici (0:ℝ), envelope T L H c d y ∂noise

def OppositeCells : Prop :=
    ∀ m n l r u v b : ℝ, 0 < m → 0 < n → Zone m n l r u v →
        m ≤ 8000*n → n ≤ 8000*m → -b ∈ Icc l r → b ∈ Icc u v →
        AcrossCell m n l r u v b

variable {A B : Cloud} {l r u v b a T : ℝ}

theorem merge_sign (h : A.Within l r) (k : B.Within u v)
        (p : SignCell A.mass B.mass l r u v T) : 0 ≤ (A.merge B).predict T := by
    apply div_nonneg _ ((A.merge B).den_pos _).le
    rw [merge_num,← neg_le_iff_add_nonneg']
    have d (x : ℝ) (hx : x ∈ Icc l r) : -(A.mass*(x*phi (T-x))) ≤ B.num T := by
        have e : -(A.mass*(x*phi (T-x))) = ∫ _ : ℝ, -(A.mass*(x*phi (T-x)))/B.mass ∂B.μ :=
            (by rw [integral_const_mass,mul_div_cancel₀ _ B.mass_pos.ne'])
        rw [e]
        apply integral_mono_ae (integrable_const _) (B.num_int _)
        filter_upwards [k.bound] with z hz
        rw [div_le_iff₀ B.mass_pos]
        linarith only [p x hx z hz]
    have e : B.num T = ∫ _ : ℝ, B.num T/A.mass ∂A.μ :=
        (by rw [integral_const_mass,mul_div_cancel₀ _ A.mass_pos.ne'])
    rw [e,num,← integral_neg]
    apply integral_mono_ae (A.num_int _).neg (integrable_const _)
    filter_upwards [h.bound] with x hx
    rw [Pi.neg_apply,le_div_iff₀ A.mass_pos]
    linarith only [d x hx]

theorem second_range {L H : ℝ} (p : ∀ᵐ x ∂A.μ, x^2 ∈ Icc (L^2) (H^2)) (y : ℝ) :
        A.second y ∈ Icc (L^2) (H^2) := by
    have a := A.raw_mono (moderate_const _) (moderate_pow 2) (y := y)
        (p.mono fun _ h => h.1)
    have b := A.raw_mono (moderate_pow 2) (moderate_const _) (y := y)
        (p.mono fun _ h => h.2)
    rw [raw_const,← den_mul_second,mul_comm,mul_le_mul_iff_right₀ (A.den_pos _)] at a
    rw [raw_const,← den_mul_second,mul_comm,mul_le_mul_iff_left₀ (A.den_pos _)] at b
    exact ⟨a,b⟩

theorem Two.positive_ray (s : Two A B l r u v) (k : OppositeCells)
        (small : A.mass ≤ 8000*B.mass) (large : B.mass ≤ 8000*A.mass)
        (p : -b ∈ Icc l r) (q : b ∈ Icc u v) :
        0 ≤ ∫ y in Ici (0:ℝ),
            moment b y ((A.merge B).second y)*(A.merge B).invW y ∂noise := by
    obtain ⟨T,L,H,c,d,i,j,t,e,f,g⟩ := k _ _ _ _ _ _ _ A.mass_pos B.mass_pos s.zone
        small large p q
    have m : ∀ᵐ x ∂(A.merge B).μ, x^2 ∈ Icc (L^2) (H^2) := ae_add_measure_iff.mpr
        ⟨s.left.bound.mono fun x h => e x (.inl h),s.right.bound.mono fun x h => e x (.inr h)⟩
    exact side_nonneg (merge_sign s.left s.right t) (second_range m)
        ((s.left.merge s.right).moment_form b).1 i j f g

theorem second_mirror (A : Cloud) (y : ℝ) : A.mirror.second y = A.second (-y) := by
    rw [second,second,den_mirror,raw,raw]
    unfold mirror
    rw [integral_map measurable_neg.aemeasurable (by fun_prop)]
    simp_rw [neg_sq,show ∀ t, y- -t = -(-y-t) by intro t; ring,phi_even]

theorem moment_mirror (A : Cloud) (b : ℝ) :
        (∫ y in Ici (0:ℝ), moment b y (A.mirror.second y)*A.mirror.invW y ∂noise) =
            ∫ y in Iic (0:ℝ), moment b y (A.second y)*A.invW y ∂noise := by
    have c : Continuous A.second := continuous_iff_continuousAt.mpr
        fun x => (A.second_deriv x).continuousAt
    let f (y : ℝ) := moment b y (A.second y)*A.invW y
    have m : Measurable f := by unfold f moment; fun_prop
    rw [← integral_indicator measurableSet_Ici,← integral_indicator measurableSet_Iic,
        ← symmetric_integral (m.indicator measurableSet_Iic) 1]
    apply integral_congr_ae
    filter_upwards with y
    simp only [indicator,mem_Ici,mem_Iic,neg_nonpos,f,moment,invW,weight,
        second_mirror,den_mirror,phi_even]
    ring_nf

theorem Two.both_rays (s : Two A B l r u v) (k : OppositeCells)
        (small : A.mass ≤ 8000*B.mass) (large : B.mass ≤ 8000*A.mass)
        (p : -b ∈ Icc l r) (q : b ∈ Icc u v) : 0 ≤ (A.merge B).kernel (-b) b := by
    have j := s.positive_ray k small large p q
    have i := s.reverse.positive_ray k (by rwa [mass_mirror,mass_mirror])
        (by rwa [mass_mirror,mass_mirror]) (show -b ∈ Icc (-v) (-u) from
            ⟨neg_le_neg q.2,neg_le_neg q.1⟩) (by constructor <;> linarith [p.1,p.2])
    haveI : NoAtoms noise := noAtoms_gaussianReal one_ne_zero
    rw [← merge_mirror,merge_comm B A,moment_mirror,integral_Iic_eq_integral_Iio] at i
    obtain ⟨t,e⟩ := (s.left.merge s.right).moment_form b
    rw [e,← integral_add_compl measurableSet_Ici t,compl_Ici]
    exact mul_nonneg (Real.exp_pos _).le (add_nonneg j i)

theorem Two.cross_kernel (s : Two A B l r u v) (k : OppositeCells)
        (small : A.mass ≤ 8000*B.mass) (large : B.mass ≤ 8000*A.mass)
        (p : a ∈ Icc l r) (q : b ∈ Icc u v) : 0 ≤ (A.merge B).kernel a b := by
    let x := (a+b)/2
    let y := (b-a)/2
    have t := (s.rebase x).both_rays k (by rwa [mass_rebase,mass_rebase])
        (by rwa [mass_rebase,mass_rebase])
        (show -y ∈ Icc (l-x) (r-x) by unfold x y; constructor <;> linarith [p.1,p.2])
        (by unfold x y; constructor <;> linarith [q.1,q.2])
    rwa [← merge_rebase,show -y = a-x by unfold x y; ring,
        show y = b-x by unfold x y; ring,kernel_rebase] at t

end Cloud

end

end Witsenhausen.Anchor
