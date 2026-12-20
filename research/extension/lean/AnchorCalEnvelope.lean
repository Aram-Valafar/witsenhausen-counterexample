import AnchorCalTrial

/-! Envelope differentiation without differentiating the fitted decoder.
Both one-sided comparisons use optimality. The secant ordering reverses
when the increment is negative. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

theorem between {f d : ℝ → ℝ} {s t : ℝ} (h : ∀ x, HasDerivAt f (d x) x) (p : s ≠ t) :
        ∃ u ∈ uIcc t s, d u = slope f t s := by
    have j : Continuous f := continuous_iff_continuousAt.mpr fun x => (h x).continuousAt
    rw [slope_def_field]
    rcases lt_or_gt_of_ne p with k|k
    · obtain ⟨u,q,v⟩ := exists_hasDerivAt_eq_slope f d k j.continuousOn (fun x _ => h x)
      rw [uIcc_comm,uIcc_of_le k.le,← neg_div_neg_eq,neg_sub,neg_sub]
      exact ⟨u,Ioo_subset_Icc_self q,v⟩
    obtain ⟨u,q,v⟩ := exists_hasDerivAt_eq_slope f d k j.continuousOn (fun x _ => h x)
    rw [uIcc_of_le k.le]
    exact ⟨u,Ioo_subset_Icc_self q,v⟩

theorem envelope {f d : ℝ → ℝ → ℝ} {t : ℝ}
        (p : 0 < 1+t)
        (j : ∀ u, 0 < 1+u → ∀ v, HasDerivAt (f u) (d u v) v)
        (k : ∀ u v, 0 < 1+u → 0 < 1+v → f v v ≤ f u v)
        (c : ContinuousAt (uncurry d) (t,t)) :
        HasDerivAt (fun x => f x x) (d t t) t := by
    have g : Tendsto (fun x : ℝ => x) (𝓝[≠] t) (𝓝 t) := nhdsWithin_le_nhds
    have near : ∀ᶠ x in 𝓝[≠] t, 0 < 1+x ∧ x ≠ t :=
        ((g.const_add 1).eventually (lt_mem_nhds p)).and self_mem_nhdsWithin
    have e : ∀ᶠ x in 𝓝[≠] t, ∃ u ∈ uIcc t x, d x u = slope (f x) t x :=
        near.mono fun x hx => between (j x hx.1) hx.2
    classical
    let v (x : ℝ) :=
        if h : ∃ u ∈ uIcc t x, d x u = slope (f x) t x then h.choose else t
    have r : ∀ᶠ x in 𝓝[≠] t, v x ∈ uIcc t x ∧ d x (v x) = slope (f x) t x := by
        filter_upwards [e] with x hx
        simp only [v,dif_pos hx]
        exact hx.choose_spec
    have l : Tendsto v (𝓝[≠] t) (𝓝 t) :=
        (tendsto_const_nhds.uIcc g).of_smallSets (r.mono fun _ h => h.1)
    have a : Tendsto (fun x => slope (f x) t x) (𝓝[≠] t) (𝓝 (d t t)) :=
        (c.tendsto.comp (g.prodMk_nhds l)).congr' (r.mono fun _ h => h.2)
    have b := hasDerivAt_iff_tendsto_slope.mp (j t p t)
    have z : ∀ᶠ x in 𝓝[≠] t, slope (fun y => f y y) t x ∈
            Icc (min (slope (f x) t x) (slope (f t) t x))
                (max (slope (f x) t x) (slope (f t) t x)) := by
        filter_upwards [near] with x hx
        have h := k x t hx.1 p
        have i := k t x p hx.1
        simp only [mem_Icc,slope_def_field]
        rcases lt_or_gt_of_ne hx.2 with w|w
        · exact ⟨min_le_of_right_le (div_le_div_of_nonpos_of_le (sub_nonpos.mpr w.le)
              (sub_le_sub_right i _)),
              le_max_of_le_left (div_le_div_of_nonpos_of_le (sub_nonpos.mpr w.le)
                  (sub_le_sub_left h _))⟩
        exact ⟨min_le_of_left_le (div_le_div_of_nonneg_right (sub_le_sub_left h _)
            (sub_nonneg.mpr w.le)),le_max_of_le_right (div_le_div_of_nonneg_right
                (sub_le_sub_right i _) (sub_nonneg.mpr w.le))⟩
    rw [hasDerivAt_iff_tendsto_slope]
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le' (by simpa only [min_self] using a.min b)
        (by simpa only [max_self] using a.max b) (z.mono fun _ h => h.1) (z.mono fun _ h => h.2)

variable {a b d : ℝ → ℝ} {l r L R M : ℝ}

theorem shifted_deriv (h : Arc a l r) (k : Moderate d) (c v : ℝ) :
        HasDerivAt (fun t => Rbar (shift a (c*t)) d)
            (2*c*avg (G (shift a (c*v)) d)) v := by
    let F (t x : ℝ) := risk d (a x+c*t)
    let D (t x : ℝ) := velocity d (a x+c*t)*c
    have s : Continuous (velocity d) :=
        continuous_iff_continuousAt.mpr fun x => (velocity_deriv k x).continuousAt
    have i (t : ℝ) : Small (F t) :=
        (h.shifted (c*t)).small.comp (risk_differentiable k).continuous
    have j (t : ℝ) : Small (D t) := ((h.shifted (c*t)).small.comp s).mul (small_const c)
    obtain ⟨C,w⟩ := (isCompact_Icc.prod isCompact_Icc).bddAbove_image
        (K := (Icc l r) ×ˢ Icc (v-1) (v+1))
        (f := fun x => ‖velocity d (x.1+c*x.2) * c‖) (by fun_prop)
    have e : ∀ᵐ x ∂Shape.uniform, ∀ y ∈ Metric.ball v 1, ‖D y x‖ ≤ C := by
        filter_upwards [Shape.uniform_ae] with x hx
        intro y hy
        rw [Metric.mem_ball,Real.dist_eq,abs_lt] at hy
        exact w (mem_image_of_mem _ (show (a x,y) ∈ (Icc l r) ×ˢ Icc (v-1) (v+1)
            from ⟨h.band x hx,by constructor <;> linarith [hy.1,hy.2]⟩))
    have rate (x t : ℝ) : HasDerivAt (fun y => F y x) (D t x) t := by
        simpa only [mul_one,Function.comp_def,F,D] using (risk_deriv k (a x+c*t)).comp t
            (((hasDerivAt_id' t).const_mul c).const_add (a x))
    have z := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := Shape.uniform)
        (x₀ := v) (F := F) (F' := D) (ε := 1) one_pos
        (.of_forall fun t => (i t).meas.aestronglyMeasurable) (i v).int
        (j v).meas.aestronglyMeasurable e (integrable_const _)
        (.of_forall fun x t _ => rate x t)).2
    apply z.congr_deriv
    rw [← avg_scale]
    apply avg_congr
    intro x
    rw [G,first_eq k]
    unfold shift D
    ring

def bill (M c : ℝ) (a b d : ℝ → ℝ) (t : ℝ) :=
    M*Rbar (shift a (c*t)) d + (1+t)*Rbar (shift b (-c*t)) d

def rate (M c : ℝ) (a b d : ℝ → ℝ) (t : ℝ) :=
    Rbar (shift b (-c*t)) d + 2*c*(M*avg (G (shift a (c*t)) d) -
        (1+t)*avg (G (shift b (-c*t)) d))

def refit (M c : ℝ) (a b : ℝ → ℝ) (t : ℝ) :=
    fit M (1+t) (shift a (c*t)) (shift b (-c*t))

theorem bill_deriv (h : Arc a l r) (k : Arc b L R) (j : Moderate d) (M c v : ℝ) :
        HasDerivAt (bill M c a b d) (rate M c a b d v) v := by
    apply (((shifted_deriv h j c v).const_mul M).add
        (((hasDerivAt_id' v).const_add 1).mul (shifted_deriv k j (-c) v))).congr_deriv
    unfold rate
    ring

theorem bill_min (h : Arc a l r) (k : Arc b L R) (j : Moderate d)
        (p : 0 < M) (c : ℝ) {t : ℝ} (q : 0 < 1+t) :
        bill M c a b (refit M c a b t) t ≤ bill M c a b d t := by
    have x := h.shifted (c*t)
    have y := k.shifted (-c*t)
    have z := ((x.within p).merge (y.within q)).optimal j
    rw [x.joint_D y p q,(x.within p).area_merge (y.within q) j,
        x.area p j,y.area q j] at z
    exact z

end Cal

end

end Witsenhausen.Anchor
