import AnchorMiddle

/-! Transfer from a pointwise risk curvature bound on a closed interval of
actions to the open interval of inputs. Endpoint estimates use both traces. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {a b x y u v k : ℝ}

def inverseInput (g : ℝ → ℝ) (v : ℝ) := v + 12.5 * velocity g v

theorem inverse_deriv (h : Moderate g) (v : ℝ) :
        HasDerivAt (inverseInput g) (1 + 25 * (curvature g v / 2)) v := by
    convert (hasDerivAt_id' v).add ((velocity_deriv h v).const_mul 12.5) using 1
    ring

theorem Best.inverse (j : Best g x u) (h : Moderate g) : inverseInput g u = x := by
    unfold inverseInput
    rw [j.stationary h]
    ring

structure Ruling (s g : ℝ → ℝ) (a b k : ℝ) : Prop where
    response : Response s g
    moderate : Moderate g
    ordered : a < b
    pos : 0 < k
    lower : ∀ v ∈ Icc (rightLim s a) (leftLim s b),
        1 ≤ k * (1 + 25 * (curvature g v / 2))

namespace Ruling

theorem compare (r : Ruling s g a b k) (j : Best g x u) (f : Best g y v)
        (hu : rightLim s a ≤ u) (hv : v ≤ leftLim s b) (huv : u ≤ v) :
        v - u ≤ k * (y - x) := by
    have d := inverse_deriv r.moderate
    have l : ∀ z ∈ interior (Icc (rightLim s a) (leftLim s b)),
            k⁻¹ ≤ deriv (inverseInput g) z := by
        intro z hz
        rw [(d z).deriv, inv_le_iff_one_le_mul₀ r.pos, mul_comm]
        exact r.lower z (interior_subset hz)
    have c := (convex_Icc _ _).mul_sub_le_image_sub_of_le_deriv
        (continuous_iff_continuousAt.mpr (fun z => (d z).continuousAt)).continuousOn
        (fun z _ => (d z).differentiableAt.differentiableWithinAt)
        l u ⟨hu,huv.trans hv⟩ v ⟨hu.trans huv,hv⟩ huv
    rwa [j.inverse r.moderate,f.inverse r.moderate,inv_mul_le_iff₀ r.pos] at c

theorem width (r : Ruling s g a b k) : leftLim s b - rightLim s a ≤ k * (b - a) :=
    r.compare (r.response.right r.moderate a) (r.response.left r.moderate b)
        le_rfl le_rfl (r.response.monotone.rightLim_le_leftLim r.ordered)

theorem lip (r : Ruling s g a b k) (hx : x ∈ Ioo a b) (hy : y ∈ Ioo a b) (xy : x ≤ y) :
        s y - s x ≤ k * (y - x) :=
    r.compare (r.response x) (r.response y) (r.response.monotone.rightLim_le hx.1)
        (r.response.monotone.le_leftLim hy.2) (r.response.monotone xy)

theorem continuous (r : Ruling s g a b k) (hx : x ∈ Ioo a b) : ContinuousAt s x := by
    have m := r.response.monotone
    have j := m.leftLim_le_rightLim (le_refl x)
    have c := r.compare (r.response.left r.moderate x) (r.response.right r.moderate x)
        (m.rightLim_le_leftLim hx.1) (m.rightLim_le_leftLim hx.2) j
    rw [m.continuousAt_iff_leftLim_eq_rightLim]
    linarith

theorem slope (r : Ruling s g a b k) (hx : x ∈ Ioo a b) :
        ∃ d ∈ Ioc (0 : ℝ) k, HasDerivAt s d x := by
    have m := r.response.monotone
    have j := r.lower (s x) ⟨m.rightLim_le hx.1,m.le_leftLim hx.2⟩
    have l := (inv_le_iff_one_le_mul₀ r.pos).mpr
        (show 1 ≤ (1 + 25 * (curvature g (s x) / 2)) * k by rwa [mul_comm])
    have p := lt_of_lt_of_le (inv_pos.mpr r.pos) l
    exact ⟨_, ⟨inv_pos.mpr p, (inv_le_iff_one_le_mul₀ p).mpr j⟩,
        HasDerivAt.of_local_left_inverse (r.continuous hx) (inverse_deriv r.moderate _)
            p.ne' (Eventually.of_forall fun y => (r.response y).inverse r.moderate)⟩

theorem band {p : Policy} {l : Bool} {K W : ℝ} (r : Ruling (enc p l) g a b k)
        (j : k < K) (w : k*(b-a) < W) : Band p l a b K W := by
    refine ⟨r.ordered,?_,r.width.trans_lt w⟩
    intro x hx
    obtain ⟨d,⟨e,f⟩,i⟩ := r.slope hx
    exact ⟨d,⟨e,f.trans_lt j⟩,i⟩

end Ruling

/-- The only two Gaussian moments used in the slope iteration. -/
structure GaussianCells : Prop where
    absolute : (∫ z, |z| ∂noise) ≤ 0.8
    truncated : ∀ a b : ℝ, a < b → ∃ c ∈ Ioo a b,
        (∫ x in Ioo a b, (x-c)^2 ∂source) ≤ source.real (Ioo a b)*(b-a)^2/12

theorem variance_by_lip (m : Monotone s) (e : a < b) (c : GaussianCells)
        (h : ∀ {x y}, x ∈ Ioo a b → y ∈ Ioo a b → x ≤ y → s y-s x ≤ k*(y-x)) :
        (middlePop m.measurable e).variance ≤ (k*(b-a))^2/12 := by
    obtain ⟨t,ht,j⟩ := c.truncated a b e
    let A := middlePop m.measurable e
    have w := pop_support m e
    have i : Integrable (fun u => (u-s t)^2) A.μ := w.integrable (by fun_prop)
    have i₁ : IntegrableOn (fun x => (s x-s t)^2) (Ioo a b) source :=
        i.comp_measurable m.measurable
    have i₂ : IntegrableOn (fun x => k^2*(x-t)^2) (Ioo a b) source :=
        (ContinuousOn.integrableOn_Icc (a := a) (b := b) (by fun_prop)).mono_set
            Ioo_subset_Icc_self
    have h (x : ℝ) (hx : x ∈ Ioo a b) : (s x-s t)^2 ≤ k^2*(x-t)^2 := by
        rw [← mul_pow]
        rcases le_total t x with e|e
        · exact pow_le_pow_left₀ (sub_nonneg.mpr (m e)) (h ht hx e) 2
        · rw [← neg_sq,← neg_sq (k*_ ),neg_sub,← mul_neg, neg_sub]
          exact pow_le_pow_left₀ (sub_nonneg.mpr (m e)) (h hx ht e) 2
    apply le_of_mul_le_mul_left _ A.mass_pos
    calc
        _ ≤ ∫ u, (u-s t)^2 ∂A.μ := by
            rw [w.shifted]
            exact mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (sq_nonneg _)) A.mass_pos.le
        _ ≤ ∫ x in Ioo a b, k^2*(x-t)^2 ∂source := by
            rw [population_integral _ _ (show Measurable (fun u => (u-s t)^2) by fun_prop)]
            exact setIntegral_mono_on i₁ i₂ measurableSet_Ioo h
        _ ≤ _ := by
            rw [integral_const_mul,population_mass]
            nlinarith only [mul_le_mul_of_nonneg_left j (sq_nonneg k)]

theorem Ruling.variance (r : Ruling s g a b k) (c : GaussianCells) :
        (middlePop r.response.monotone.measurable r.ordered).variance ≤ (k*(b-a))^2/12 := by
    exact variance_by_lip r.response.monotone r.ordered c r.lip

def coarse (W : ℝ) := (2 + 0.8*W)*W^2/4

def refined (W V : ℝ) :=
    V * Real.exp (V/2 + W^2) * (2 + W*Real.sqrt (1 + W^2))

theorem refined_mono {w W v V : ℝ} (p : 0 ≤ w) (q : 0 ≤ v) (h : w ≤ W) (j : v ≤ V) :
        refined w v ≤ refined W V := by
    unfold refined
    have := p.trans h
    have := q.trans j
    gcongr

structure Pressure (s g : ℝ → ℝ) (a b W e : ℝ) : Prop where
    response : Response s g
    moderate : Moderate g
    ordered : a < b
    width : leftLim s b - rightLim s a ≤ W
    bound : ∀ v ∈ Icc (rightLim s a) (leftLim s b),
        1 + (middlePop response.monotone.measurable ordered).loss v - e ≤ curvature g v / 2

variable {W L V e : ℝ}

theorem Pressure.initial (h : Pressure s g a b W e) (c : GaussianCells) (p : 0 < k)
        (j : 1 ≤ k * (1 + 25 * (1 - coarse W - e))) : Ruling s g a b k := by
    refine ⟨h.response,h.moderate,h.ordered,p,fun v hv => j.trans ?_⟩
    have w := pop_support h.response.monotone h.ordered
    have hh := h.width
    have ll := sub_nonneg.mpr w.lt
    have := ll.trans hh
    have m : coarse (leftLim s b - rightLim s a) ≤ coarse W := by
        unfold coarse
        gcongr
    have u := w.loss_width hv c.absolute
    unfold coarse at m
    apply mul_le_mul_of_nonneg_left _ p.le
    unfold coarse
    linarith only [h.bound v hv,m,u]

def rate (W V e : ℝ) := 1 + 25 * (1 - min (coarse W) (refined W V) - e)

def nextSlope (W L e k : ℝ) :=
    let w := min W (k*L)
    (rate w (min (w^2/4) ((k*L)^2/12)) e)⁻¹

theorem Pressure.update (h : Pressure s g a b W e) (c : GaussianCells) (j : b-a ≤ L)
        (r : Ruling s g a b k) (p : 0 < nextSlope W L e k) :
        Ruling s g a b (nextSlope W L e k) := by
    let w := min W (k*L)
    let z := min (w^2/4) ((k*L)^2/12)
    let A := middlePop h.response.monotone.measurable h.ordered
    have l := pop_support h.response.monotone h.ordered
    have hp : 0 < rate w z e := inv_pos.mp p
    have xx := sub_nonneg.mpr l.lt
    have yy : leftLim s b-rightLim s a ≤ w :=
        le_min h.width (r.width.trans (mul_le_mul_of_nonneg_left j r.pos.le))
    have ww := xx.trans yy
    have zz : A.variance ≤ z := by
        refine le_min (l.variance_le.trans ?_) ((r.variance c).trans ?_)
        · gcongr
        · have := sub_pos.mpr h.ordered
          have := r.pos
          gcongr
    refine ⟨h.response,h.moderate,h.ordered,p,fun v hv => ?_⟩
    change 1 ≤ (rate w z e)⁻¹ * _
    rw [← div_eq_inv_mul, one_le_div hp]
    have q : -A.loss v ≤ min (coarse w) (refined w z) := by
        apply le_min
        · apply (neg_le.mp (l.loss_width hv c.absolute)).trans
          unfold coarse
          gcongr
        · exact (neg_le.mp (l.loss_variance hv)).trans
              (refined_mono xx A.variance_nn yy zz)
    unfold rate
    have t : 1 + A.loss v - e ≤ curvature g v / 2 := h.bound _ hv
    linarith only [q,t]

def slopeAfter (W L e k : ℝ) (n : ℕ) := (nextSlope W L e)^[n] k

structure Rounds (W L e k K : ℝ) (n : ℕ := 6) : Prop where
    pos : ∀ i ≤ n, 0 < slopeAfter W L e k i
    final : slopeAfter W L e k n < K

theorem Pressure.iterate (h : Pressure s g a b W e) (c : GaussianCells) (j : b-a ≤ L)
        (r : Ruling s g a b k) {K : ℝ} {n : ℕ} (z : Rounds W L e k K n) :
        ∃ t < K, Ruling s g a b t := by
    suffices ∀ i ≤ n, Ruling s g a b (slopeAfter W L e k i) from
        ⟨_,z.final,this n le_rfl⟩
    intro i hi
    induction i with
    | zero => exact r
    | succ i rec =>
        have o := z.pos (i+1) hi
        unfold slopeAfter at o ⊢
        rw [iterate_succ_apply'] at o ⊢
        exact h.update c j (rec (by omega)) o

end

end Witsenhausen.Anchor
