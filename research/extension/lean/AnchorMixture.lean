import AnchorOrdered

/-! Convex order and the comparison along mixtures. The two Bayes costs
have supporting affine functions at every mixture. Summing the one-step
bounds leaves just two endpoint slopes divided by the mesh size. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

theorem compare_support (F G f g : ℝ → ℝ)
        (p : ∀ t ∈ Icc (0:ℝ) 1, ∀ u ∈ Icc (0:ℝ) 1,
            F u ≤ F t + (u-t)*f t)
        (q : ∀ t ∈ Icc (0:ℝ) 1, ∀ u ∈ Icc (0:ℝ) 1,
            G u ≤ G t + (u-t)*g t)
        (h : ∀ t ∈ Icc (0:ℝ) 1, f t ≤ g t) :
        F 1 - G 1 ≤ F 0 - G 0 := by
    by_contra! bad
    let c := F 1 - G 1 - (F 0 - G 0)
    have pos : 0 < c := sub_pos.mpr bad
    obtain ⟨n,hn⟩ := exists_nat_gt ((g 0 - g 1)/c)
    let m := (n:ℝ) + 1
    have mp : 0 < m := by unfold m; positivity
    have step (k : ℕ) (hk : k ≤ n+1) : (k:ℝ)/m ∈ Icc (0:ℝ) 1 := by
        refine ⟨by positivity, (div_le_iff₀ mp).mpr ?_⟩
        rw [one_mul]
        unfold m
        exact_mod_cast hk
    have seq (k : ℕ) (hk : k ≤ n+1) :
            m * (F (k/m) - G (k/m) - (F 0 - G 0)) ≤ g 0 - g (k/m) := by
        induction k with
        | zero => simp
        | succ k ih =>
            have l := step k (by omega)
            have r := step (k+1) hk
            have e : ((k+1 : ℕ) : ℝ)/m - k/m = 1/m := by push_cast; ring
            have a := p _ l _ r
            have b := q _ r _ l
            rw [e] at a
            rw [← neg_sub, e] at b
            have z := (a.trans (add_le_add le_rfl
                (mul_le_mul_of_nonneg_left (h _ l) (by positivity))))
            have u := mul_le_mul_of_nonneg_left z mp.le
            have v := mul_le_mul_of_nonneg_left b mp.le
            rw [mul_add,← mul_assoc,mul_one_div_cancel mp.ne'] at u
            rw [mul_add,← mul_assoc,mul_neg,mul_one_div_cancel mp.ne'] at v
            linarith only [u,v,ih (by omega)]
    have w := seq (n+1) le_rfl
    rw [Nat.cast_add,Nat.cast_one,show ((n:ℝ)+1)/m = 1 from div_self mp.ne'] at w
    have k := (div_lt_iff₀ pos).mp hn
    change m*c ≤ _ at w
    unfold m at w
    linarith

namespace Cloud

theorem ext_measure {A B : Cloud} (e : A.μ = B.μ) : A = B := by
    cases A
    cases B
    congr

theorem merge_comm (A B : Cloud) : A.merge B = B.merge A :=
    ext_measure (add_comm A.μ B.μ)

theorem merge_mirror (A B : Cloud) : (A.merge B).mirror = A.mirror.merge B.mirror :=
    ext_measure (Measure.map_add _ _ measurable_neg)

theorem Within.D_mirror {A : Cloud} {l r : ℝ} (w : A.Within l r) : A.mirror.D = A.D := by
    rw [D,area,A.predict_mirror,risk_reflect A.predict_continuous.measurable]
    change (∫ u, risk A.predict (-u) ∂A.μ.map (-·)) = _
    have h : Measurable (fun u => risk A.predict (-u)) :=
        (risk_differentiable w.bounded_predict).continuous.measurable.comp measurable_neg
    rw [integral_map (show Measurable (fun x : ℝ => -x) from measurable_neg).aemeasurable
        h.aestronglyMeasurable]
    simp [D,area]

theorem finite_scaled (A : Cloud) (x : ℝ) :
        (ENNReal.ofReal x • A.μ) univ ≠ ⊤ :=
    ENNReal.mul_ne_top ENNReal.ofReal_ne_top (measure_ne_top _ _)

def blend (A B : Cloud) (t : ℝ) : Cloud where
    μ := ENNReal.ofReal (1-t) • A.μ + ENNReal.ofReal t • B.μ
    finite := ⟨by
        rw [Measure.add_apply]
        exact lt_top_iff_ne_top.mpr (ENNReal.add_ne_top.mpr ⟨finite_scaled A _,finite_scaled B _⟩)⟩
    live := by
        rw [measureReal_add_apply (finite_scaled A (1-t)) (finite_scaled B t),
        measureReal_ennreal_smul_apply,measureReal_ennreal_smul_apply]
        have a := A.mass_pos
        have b := B.mass_pos
        change 0 < _ * A.mass + _ * B.mass
        rcases lt_or_ge 0 t with p|p
        · rw [ENNReal.toReal_ofReal p.le]
          exact add_pos_of_nonneg_of_pos (mul_nonneg ENNReal.toReal_nonneg a.le) (mul_pos p b)
        · rw [ENNReal.toReal_ofReal (by linarith : 0 ≤ 1-t)]
          exact add_pos_of_pos_of_nonneg (mul_pos (by linarith) a)
              (mul_nonneg ENNReal.toReal_nonneg b.le)

theorem blend_zero (A B : Cloud) : A.blend B 0 = A := by
    apply ext_measure
    simp [blend]

theorem blend_one (A B : Cloud) : A.blend B 1 = B := by
    apply ext_measure
    simp [blend]

variable {A B E : Cloud} {l r u v t : ℝ} {g : ℝ → ℝ}

theorem blend_mass (h : B.mass = A.mass) (p : t ∈ Icc (0:ℝ) 1) :
        (A.blend B t).mass = A.mass := by
    unfold mass blend
    dsimp only
    rw [measureReal_add_apply (finite_scaled A (1-t)) (finite_scaled B t),
        measureReal_ennreal_smul_apply,measureReal_ennreal_smul_apply,
        ENNReal.toReal_ofReal (sub_nonneg.mpr p.2),ENNReal.toReal_ofReal p.1]
    unfold mass at h
    rw [h]
    ring

theorem Within.blend (a : A.Within l r) (b : B.Within l r) (t : ℝ) :
        (A.blend B t).Within l r :=
    ⟨a.lt,ae_add_measure_iff.mpr
        ⟨Measure.smul_absolutelyContinuous.ae_le a.bound,
         Measure.smul_absolutelyContinuous.ae_le b.bound⟩⟩

theorem Within.area_blend (a : A.Within l r) (b : B.Within l r)
        (p : t ∈ Icc (0:ℝ) 1) (m : Moderate g) :
        (A.blend B t).area g = (1-t)*A.area g + t*B.area g := by
    unfold area Cloud.blend
    dsimp only
    rw [integral_add_measure ((a.area_int m).smul_measure ENNReal.ofReal_ne_top)
        ((b.area_int m).smul_measure ENNReal.ofReal_ne_top),
        integral_smul_measure,integral_smul_measure,
        ENNReal.toReal_ofReal (sub_nonneg.mpr p.2),ENNReal.toReal_ofReal p.1]
    rfl

structure Compression (A B : Cloud) (l r : ℝ) : Prop where
    old : A.Within l r
    new : B.Within l r
    mass : B.mass = A.mass
    lower : ∀ f : ℝ → ℝ, Continuous f → ConvexOn ℝ (Icc l r) f →
        (∫ x, f x ∂B.μ) ≤ ∫ x, f x ∂A.μ

theorem Compression.swap (h : Compression A B l r) (k : E.Within u v)
        (cv : ∀ Q : Cloud, Q.Within l r → Q.mass = A.mass →
            ConvexOn ℝ (Icc l r) (fun x => risk (Q.merge E).predict x - risk Q.predict x)) :
        (B.merge E).D - B.D ≤ (A.merge E).D - A.D := by
    let w := A.blend B
    let df (g : ℝ → ℝ) := B.area g - A.area g
    have c (t : ℝ) := h.old.blend h.new t
    have p (t : ℝ) (pt : t ∈ Icc (0:ℝ) 1) (s : ℝ) (ps : s ∈ Icc (0:ℝ) 1)
            (g : ℝ → ℝ) (m : Moderate g) :
            (w s).area g = (w t).area g + (s-t)*df g := by
        unfold df w
        rw [h.old.area_blend h.new pt m,h.old.area_blend h.new ps m]
        ring
    have z := compare_support (fun t => ((w t).merge E).D) (fun t => (w t).D)
        (fun t => df ((w t).merge E).predict) (fun t => df (w t).predict)
    have a : ∀ t ∈ Icc (0:ℝ) 1, ∀ s ∈ Icc (0:ℝ) 1,
            ((w s).merge E).D ≤ ((w t).merge E).D + (s-t)*df ((w t).merge E).predict := by
        intro t pt s ps
        have m := ((c t).merge k).bounded_predict
        refine (((c s).merge k).optimal m).trans_eq ?_
        rw [(c s).area_merge k m,p _ pt _ ps _ m,add_right_comm,← (c t).area_merge k m]
        rfl
    have b : ∀ t ∈ Icc (0:ℝ) 1, ∀ s ∈ Icc (0:ℝ) 1,
            (w s).D ≤ (w t).D + (s-t)*df (w t).predict := by
        intro t pt s ps
        exact ((c s).optimal (c t).bounded_predict).trans_eq (p _ pt _ ps _ (c t).bounded_predict)
    have d (t : ℝ) (pt : t ∈ Icc (0:ℝ) 1) : df ((w t).merge E).predict ≤ df (w t).predict := by
        have m := ((c t).merge k).bounded_predict
        have n := (c t).bounded_predict
        have f := h.lower _ ((risk_differentiable m).continuous.sub
            (risk_differentiable n).continuous) (cv (w t) (c t) (blend_mass h.mass pt))
        rw [integral_sub (h.new.area_int m) (h.new.area_int n),
            integral_sub (h.old.area_int m) (h.old.area_int n)] at f
        change B.area _ - B.area _ ≤ A.area _ - A.area _ at f
        unfold df w
        linarith only [f]
    simpa only [w,blend_zero,blend_one] using z a b d

theorem Compression.mirror (h : Compression A B l r) :
        Compression A.mirror B.mirror (-r) (-l) := by
    refine ⟨h.old.mirror,h.new.mirror,by rw [mass_mirror,mass_mirror,h.mass],?_⟩
    intro f hf cv
    have s : ConvexOn ℝ (Icc l r) (fun x => f (-x)) := by
        refine ⟨convex_Icc _ _,?_⟩
        intro x hx y hy a b p q e
        have t := cv.2 (show -x ∈ Icc (-r) (-l) from ⟨neg_le_neg hx.2,neg_le_neg hx.1⟩)
            (show -y ∈ Icc (-r) (-l) from ⟨neg_le_neg hy.2,neg_le_neg hy.1⟩) p q e
        simpa only [smul_neg,neg_add] using t
    unfold Cloud.mirror
    dsimp only
    rw [integral_map measurable_neg.aemeasurable hf.aestronglyMeasurable,
        integral_map measurable_neg.aemeasurable hf.aestronglyMeasurable]
    exact h.lower _ (hf.comp continuous_neg) s

end Cloud

end

end Witsenhausen.Anchor
