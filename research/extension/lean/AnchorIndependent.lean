import AnchorPairPenalty

/-! The second receiver penalty uses a weighted variance at each
observation. The two signal draws are independent conditional on the
source tail, with no independence assumption on the receiver. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Moments

variable {μ : Measure ℝ} [IsProbabilityMeasure μ] {f g : ℝ → ℝ} {M : ℝ}

def distance (f g : ℝ → ℝ) (z : ℝ × ℝ) := f z.1*f z.2*(g z.1-g z.2)^2

theorem weighted (m : Measurable g) (i : Integrable f μ)
        (k : Integrable (fun x => f x*g x^2) μ) (p : ∀ x, 0 ≤ f x) (q : ∀ x, f x ≤ M) :
        Integrable (distance f g) (μ.prod μ) ∧ (∫ z, distance f g z ∂μ.prod μ) ≤
            2*M*(∫ x, f x*g x^2 ∂μ) := by
    let U (x : ℝ) := f x*g x^2
    let V (x : ℝ) := f x*g x
    have j : Integrable V μ := by
        apply (i.add k).mono' (i.aestronglyMeasurable.mul m.aestronglyMeasurable)
        refine .of_forall fun x => ?_
        simp only [Pi.mul_apply,Real.norm_eq_abs,abs_mul,abs_of_nonneg (p x),Pi.add_apply]
        have y : |g x| ≤ 1+g x^2 := by
            nlinarith only [sq_abs (g x),sq_nonneg (|g x|-1), sq_nonneg (g x)]
        linarith only [mul_le_mul_of_nonneg_left y (p x)]
    have left : Integrable (fun z => U z.1*f z.2) (μ.prod μ) := k.mul_prod i
    have right : Integrable (fun z => f z.1*U z.2) (μ.prod μ) := i.mul_prod k
    have both : Integrable (fun z => 2*(V z.1*V z.2)) (μ.prod μ) :=
        (j.mul_prod j).const_mul 2
    have a : Integrable (fun z => U z.1*f z.2 + f z.1*U z.2) (μ.prod μ) := left.add right
    have eq : distance f g = fun z =>
            U z.1*f z.2 + f z.1*U z.2 - 2*(V z.1*V z.2) := by
        funext z
        unfold distance U V
        ring
    rw [eq]
    refine ⟨a.sub both,?_⟩
    rw [integral_sub a both,integral_add left right,integral_const_mul,
        integral_prod_mul,integral_prod_mul,integral_prod_mul]
    have h := integral_mono i (integrable_const M) q
    rw [constant] at h
    have n : 0 ≤ ∫ x, U x ∂μ := integral_nonneg fun x => mul_nonneg (p x) (sq_nonneg _)
    change _ ≤ 2*M*(∫ x, U x ∂μ)
    linarith only [mul_le_mul_of_nonneg_right h n,sq_nonneg (∫ x, V x ∂μ)]

theorem weighted_le (m : Measurable f) (n : Measurable g) (h : 0 < M)
        (p : ∀ x, 0 ≤ f x) (q : ∀ x, f x ≤ M) :
        (∫⁻ z, ENNReal.ofReal (distance f g z/M) ∂μ.prod μ) ≤
            ENNReal.ofReal 2 * ∫⁻ x, ENNReal.ofReal (f x*g x^2) ∂μ := by
    have i : Integrable f μ := Integrable.of_bound m.aestronglyMeasurable M
        (.of_forall fun x => by rw [Real.norm_eq_abs,abs_of_nonneg (p _)]; exact q _)
    have r (x : ℝ) := mul_nonneg (p x) (sq_nonneg (g x))
    by_cases b : (∫⁻ x, ENNReal.ofReal (f x*g x^2) ∂μ) = ⊤
    · rw [b, ENNReal.mul_top (by norm_num)]
      exact le_top
    have k : Integrable (fun x => f x*g x^2) μ :=
        ⟨by fun_prop,(hasFiniteIntegral_iff_ofReal (.of_forall r)).mpr (lt_top_iff_ne_top.mpr b)⟩
    obtain ⟨s,t⟩ := weighted n i k p q
    have a (z : ℝ × ℝ) : 0 ≤ distance f g z / M :=
        div_nonneg (mul_nonneg (mul_nonneg (p _) (p _)) (sq_nonneg _)) h.le
    rw [← ofReal_integral_eq_lintegral_ofReal k (.of_forall r),
        ← ofReal_integral_eq_lintegral_ofReal (s.div_const M) (.of_forall a),
        ← ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 2),integral_div]
    exact ENNReal.ofReal_le_ofReal ((div_le_iff₀ h).mpr (t.trans_eq (by ring)))

end Moments

namespace Past

variable (P : Past)

@[fun_prop] theorem pred_joint : Continuous (fun t : ℝ × ℝ => P.pred t.1 t.2) := by
    unfold pred share
    have h : Continuous (fun t : ℝ × ℝ => P.combined t.1 t.2) := by unfold combined; fun_prop
    exact continuous_fst.sub (((P.old.den_continuous.comp continuous_snd).div h
        (fun _ => (P.positive _ _).ne')).mul
        (continuous_fst.sub (P.old.predict_continuous.comp continuous_snd)))

theorem intensity_product (u v y : ℝ) :
        phi (y-u)*phi (y-v)/phi 0 ≤ P.intensity u y * P.intensity v y /
            (P.old.den y/P.mass + phi 0) := by
    let d := P.old.den y/P.mass
    have p : 0 < d := div_pos (P.old.den_pos y) P.pos
    have n := phi_pos 0
    rw [intensity_eq,intensity_eq,div_le_div_iff₀ n (add_pos p n)]
    change phi (y-u)*phi (y-v)*(d+phi 0) ≤ (d+phi (y-u))*(d+phi (y-v))*phi 0
    have t := mul_le_mul_of_nonneg_left (phi_le (y-v)) (mul_nonneg p.le (phi_pos (y-u)).le)
    linarith only [t,mul_nonneg (sq_nonneg d) n.le,
        mul_nonneg (mul_nonneg p.le (phi_pos (y-v)).le) n.le]

@[fun_prop] theorem pred_measurable {α : Type} [MeasurableSpace α] {u v : α → ℝ}
        (i : Measurable u) (j : Measurable v) :
        Measurable (fun x => P.pred (u x) (v x)) :=
    P.pred_joint.measurable.comp (i.prodMk j)

theorem independent {μ : Measure ℝ} [IsProbabilityMeasure μ] {s g : ℝ → ℝ}
        (m : Measurable s) (n : Measurable g) :
        (∫⁻ z, ∫⁻ y, ENNReal.ofReal (P.pairLoss (s z.1) (s z.2) y) ∂volume ∂μ.prod μ) ≤
            ENNReal.ofReal 2 *
                ∫⁻ x, ∫⁻ y, ENNReal.ofReal (P.residual g (s x) y) ∂volume ∂μ := by
    rw [lintegral_lintegral_swap (by
            simp only [pairLoss]
            fun_prop),
        lintegral_lintegral_swap (μ := μ) (by
            simp only [residual,intensity,combined]
            fun_prop),
        ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_mono
    intro y
    let M := P.old.den y/P.mass + phi 0
    let F (x : ℝ) := P.intensity (s x) y
    let G (x : ℝ) := g y-P.pred (s x) y
    have i : Measurable F := by unfold F intensity combined; fun_prop
    have j : Measurable G := measurable_const.sub (P.pred_measurable m measurable_const)
    have h : 0 < M := add_pos (div_pos (P.old.den_pos _) P.pos) (phi_pos _)
    have q (x : ℝ) : F x ≤ M := by
        unfold F M
        rw [intensity_eq]
        exact add_le_add le_rfl (phi_le _)
    refine le_trans ?_ (Moments.weighted_le i j h (fun _ => (P.intensity_pos _ _).le) q)
    apply lintegral_mono
    intro z
    apply ENNReal.ofReal_le_ofReal
    refine le_trans (mul_le_mul_of_nonneg_right (P.intensity_product (s z.1) (s z.2) y)
        (sq_nonneg (P.pred (s z.2) y-P.pred (s z.1) y))) ?_
    unfold Moments.distance M
    exact le_of_eq (by ring)

end Past

namespace Excess

theorem both_above (T : ℝ) :
        ∀ᵐ z ∂(law T).prod (law T), T < z.1 ∧ T < z.2 :=
    (Measure.quasiMeasurePreserving_fst.ae (above T)).and
        (Measure.quasiMeasurePreserving_snd.ae (above T))

theorem Current.pair_bound {s g : ℝ → ℝ} {T a b ξ : ℝ} (j : Current s g T a b ξ)
        (k : Past.AtomCells) (p : Past.PenaltyCells) :
        Integrable (fun z => Past.Q (s z.1-s z.2)) ((law T).prod (law T)) ∧
        (∫ z, Past.Q (s z.1-s z.2) ∂(law T).prod (law T)) ≤ 2*j.L := by
    have H : (∫⁻ z, ENNReal.ofReal (Past.Q (s z.1-s z.2)) ∂(law T).prod (law T)) ≤
            ENNReal.ofReal (2*j.L) := by
        have e := j.past.independent (μ := law T) j.facing.measurable j.facing.moderate.measurable
        rw [ENNReal.ofReal_mul (by norm_num : (0:ℝ) ≤ 2)]
        unfold L
        rw [ofReal_integral_eq_lintegral_ofReal (j.residual_int k)
            (.of_forall fun x => j.past.R_nn _ _)]
        refine le_trans ?_ (e.trans_eq (congrArg (ENNReal.ofReal 2 * ·) ?_))
        · apply lintegral_mono_ae
          filter_upwards [both_above T] with z h
          exact j.ready.pairs (j.next h.1) (j.next h.2) p
        · apply lintegral_congr
          intro x
          exact (ofReal_integral_eq_lintegral_ofReal
              (j.past.residual_int j.facing.moderate (j.facing.retained_int T) (s x))
              (.of_forall (j.past.residual_nn _ _))).symm
    have m := j.facing.measurable
    have pos (z : ℝ × ℝ) := Past.Q_nn (s z.1-s z.2)
    have i : Integrable (fun z => Past.Q (s z.1-s z.2)) ((law T).prod (law T)) :=
        ⟨by unfold Past.Q; fun_prop, (hasFiniteIntegral_iff_ofReal (.of_forall pos)).mpr
            (lt_of_le_of_lt H ENNReal.ofReal_lt_top)⟩
    have r : 0 ≤ j.L := integral_nonneg fun _ => j.past.R_nn _ _
    rw [← ofReal_integral_eq_lintegral_ofReal i (.of_forall pos)] at H
    exact ⟨i,(ENNReal.ofReal_le_ofReal_iff (by positivity)).mp H⟩

end Excess

end

end Witsenhausen.Anchor
