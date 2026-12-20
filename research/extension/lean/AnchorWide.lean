import AnchorNarrow

/-! Extend the receiver test to the first crossing. Both alternatives
for a signal in the tail give explicit scalar sets, indexed by the source
coordinate. The supremum is taken separately at each scalar coordinate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T a b ξ x u : ℝ}

def possible (T x d : ℝ) :=
    0 ≤ d ∧ (d ≤ (x-T)/13 ∨ (3.96 < x-mean T ∧ 0.48*(d-0.055) < x-mean T))

def wideTest (T x z e : ℝ) :=
    ∃ m ∈ Icc (0:ℝ) 0.055, ∃ v ∈ Icc (0:ℝ) 0.046,
    ∀ w A B C k : ℝ, 0 ≤ k →
        (∀ d ≤ -6, phi 1.8*(w*residual (x+z) (x+e) d) ≤ k*phi (-1.8-d)) →
        ENNReal.ofReal (-(k+(A+B*m+C*v))) ≤
          ∫⁻ y, ⨆ d : {d // possible T y d},
            ENNReal.ofReal (w*residual (x+z) (x+e) d.val -
                (A+B*d.val+C*d.val^2)) ∂law T

def span (T : ℝ) := 0.012*T+0.875

structure WideCells : Prop where
    near : WindowCells
    exceptional : ∀ d v z : ℝ, d ∈ Icc 1 16 → |v| < 0.173 →
        affordable 0.203 z d v → 0.48*d < z
    wide : ∀ q ∈ Ioc (0:ℝ) (1/39), ∀ r ∈ Icc q (0.012+0.875*q),
        PositiveTest (fun z v => ∃ e, wideTest (1/q) (r/q) z e ∧
            v = expression z e - 2*0.48)

theorem upper_integral {Ω : Type} [MeasurableSpace Ω] {μ : Measure Ω}
        {f : Ω → ℝ} (i : Integrable f μ) :
        ENNReal.ofReal (∫ x, f x ∂μ) ≤ ∫⁻ x, ENNReal.ofReal (f x) ∂μ := by
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part i]
    exact (ENNReal.ofReal_le_ofReal (sub_le_self _ ENNReal.toReal_nonneg)).trans_eq
        (ENNReal.ofReal_toReal i.lintegral_lt_top.ne)

namespace Concentrated

variable (j : Concentrated s g T a b ξ)
include j

theorem long (c : ConcentrationCells) (f : WideCells) (l : T ≤ x)
        (p : b ≤ u) (q : Best g x u) (h : center s T+1 ≤ u) :
        3.96 < x-mean T ∧ 0.48*(u-center s T) < x-mean T := by
    have a := j.exceptional x u l p q h
    have g := j.price c.atom c.pair c.slope p q j.sigma.le (by norm_num)
    refine ⟨a,?_⟩
    rcases le_total (u-center s T) 16 with t|t
    · exact f.exceptional _ _ _ ⟨by linarith,t⟩ j.offset g
    exact (far_displacement g (by norm_num [budgetAt]) j.offset (t.trans (le_abs_self _))
        (by linarith only [a])).2

theorem attainable (c : ConcentrationCells) (f : WideCells) (hx : T < x) :
        possible T x (s x-b) := by
    have t := j.next hx
    refine ⟨sub_nonneg.mpr t,?_⟩
    rcases le_total (s x) (center s T+1) with p|p
    · exact Or.inl (j.near f.near (j.facing.response x) t p)
    obtain ⟨e,r⟩ := j.long c f hx.le t (j.facing.response x) p
    exact Or.inr ⟨e,by linarith only [r,j.mean_gap f.near]⟩

theorem moments (A B C : ℝ) :
        Accounts (law T) (fun y => A+B*(s y-b)+C*(s y-b)^2)
            (A+B*(center s T-b)+C*(stdev s T^2+(center s T-b)^2)) := by
    have i := signal_lp j.facing T
    have t : Accounts (law T) (fun x => (s x-b)^2) (stdev s T^2+(center s T-b)^2) :=
        ⟨(Moments.center_lp i b).integrable_sq,by rw [stdev_sq,Moments.square i]; rfl⟩
    have z : Accounts (law T) (fun x => s x-b) (center s T-b) := by
        have l := i.integrable (by norm_num)
        refine ⟨l.sub (integrable_const _),?_⟩
        rw [integral_sub l (integrable_const _),Moments.constant]
        rfl
    have a : Accounts (law T) (fun _ => A) A := ⟨integrable_const _,Moments.constant _⟩
    exact (a.add (z.scale B)).add (t.scale C)

theorem wide_window (c : ConcentrationCells) (f : WideCells) (u z : ℝ) :
        wideTest T (u-b) z (err g u z) := by
    let y := u+z
    have e (t : ℝ) :
            residual (u-b+z) (u-b+err g u z) (t-b) = residual y (g y) t := by
        rw [show (u-b)+err g u z = g y-b by unfold err y;ring,residual,residual,
            sub_sub_sub_cancel_right,show u-b+z-(t-b) = y-t by unfold y;ring]
    have h := sub_nonneg.mpr (center_ge j.toEdge)
    have l := j.mean_gap f.near
    refine ⟨_,⟨h,l.le⟩,stdev s T^2+(center s T-b)^2,
        ⟨by positivity,by nlinarith only [stdev_nn s T,j.sigma,h,l]⟩,?_⟩
    intro w A B C k k0 old
    have b₁ := j.ready.clear.transfer j.ready.behind
        ((residual_old j.past y (g y)).const_mul w) k0 (by
            intro x hx
            have r := old (x-b) (by linarith only [hx,j.gap])
            rw [e,show -1.8-(x-b) = b-1.8-x by ring] at r
            exact r)
    rw [integral_const_mul] at b₁
    change w*(∫ u, residual y (g y) u ∂(j.facing.past T).old.μ) ≤ survival T*k at b₁
    have b₂ := balance j.facing T y
    have i := integrable T (residual_int j.facing.measurable y (g y))
    have t := j.moments A B C
    refine le_trans ?_ ((upper_integral (((i.const_mul w).sub t.int))).trans ?_)
    · apply ENNReal.ofReal_le_ofReal
      simp only [Pi.sub_apply]
      rw [integral_sub (i.const_mul _) t.int,t.total,integral_const_mul]
      apply le_of_mul_le_mul_left _ (show 0 < survival T from source_Ioi _)
      linarith only [b₁,congrArg (w * ·) b₂]
    · apply lintegral_mono_ae
      filter_upwards [above T] with x hx
      refine le_iSup_of_le ⟨_,j.attainable c f hx⟩ ?_
      simp only [Pi.sub_apply,e,le_refl]

theorem convex_full (c : ConcentrationCells) (f : WideCells)
        (p : b ≤ u) (r : u ≤ b+span T) : 0.48 < curvature g u / 2 := by
    rcases le_total u (center s T+1) with v|v
    · exact lt_trans (by norm_num) (j.convex f.near p v)
    have h : 0 < T := by linarith only [j.start]
    have l : 1/T ∈ Ioc (0:ℝ) (1/39) := ⟨by positivity,by gcongr; exact j.start.le⟩
    have w : (u-b)/T ∈ Icc (1/T) (0.012+0.875*(1/T)) := by
        refine ⟨div_le_div_of_nonneg_right (by linarith [center_ge j.toEdge]) h.le,?_⟩
        rw [div_le_iff₀ h]
        unfold span at r
        field_simp
        linarith
    have y := f.wide _ l _ w
    rw [one_div,one_div,inv_inv,div_inv_eq_mul,div_mul_cancel₀ _ h.ne'] at y
    have m : Moderate (fun z => expression z (err g u z)) := by
        have k := j.facing.moderate.err u
        unfold expression
        fun_prop
    have i := m.integrable 0 1
    have e := y.sound (i.sub (integrable_const (2*0.48)))
        (fun z => ⟨_,j.wide_window c f u z,rfl⟩)
    simp only [Pi.sub_apply] at e
    rw [integral_sub i (integrable_const _),Moments.constant] at e
    rw [curvature_integral j.facing.moderate]
    unfold expression at e
    linarith only [e]

theorem crossing :
        ∃ V, T < V ∧ leftLim s V ≤ b+span T ∧ b+span T ≤ rightLim s V := by
    let m := j.facing.moderate
    have n : b < b+span T := by unfold span; linarith only [j.start]
    have h : Continuous (inverseInput g) := continuous_iff_continuousAt.mpr
        fun v => (inverse_deriv m v).continuousAt
    obtain ⟨v,_,w⟩ := isCompact_Icc.exists_isMaxOn (nonempty_Icc.mpr n.le) h.continuousOn
    let x := max T (inverseInput g v)+1
    have l : T < x := by unfold x; linarith [le_max_left T (inverseInput g v)]
    have u : b+span T < s x := by
        by_contra! q
        have z := w (show s x ∈ Icc b (b+span T) from ⟨j.next l,q⟩)
        change inverseInput g (s x) ≤ inverseInput g v at z
        rw [(j.facing.response x).inverse m] at z
        unfold x at z
        linarith [le_max_right T (inverseInput g v)]
    have t := j.facing.response.monotone
    obtain ⟨V,b',p⟩ := strict_cross t (j.right ▸ n : rightLim s T < b+span T)
        (u.trans_le (t.le_leftLim (lt_add_one x)))
    exact ⟨V,b'.1,p⟩

end Concentrated
end Excess

end

end Witsenhausen.Anchor
