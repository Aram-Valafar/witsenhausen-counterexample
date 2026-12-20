import AnchorAlerts

/-! A globally feasible replacement and comparison on the three disjoint
source regions. The two cut points have zero source mass. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Excess

variable {s g : ℝ → ℝ} {T a b R C D : ℝ}

theorem feasible_limit (w : Facing s g) {t h : ℝ → ℝ} (m : Measurable t)
        (n : Moderate h) (i : Integrable (envelope t h) source) :
        (∫ x, envelope s g x ∂source) ≤ ∫ x, envelope t h x ∂source := by
    have l : gaussianCost s g ≤ gaussianCost t h := w.minimum ⟨t,h,m,n.measurable⟩
    have e : gaussianCost t h = ∫⁻ x, ENNReal.ofReal (envelope t h x) ∂source :=
        lintegral_congr fun x => loss_eq n t x
    rw [(cost_real w.measurable w.moderate w.finite).2]
    rw [e,← ofReal_integral_eq_lintegral_ofReal i (.of_forall (envelope_nn _ _))] at l
    exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top l).trans_eq
        (ENNReal.toReal_ofReal (integral_nonneg (envelope_nn _ _)))

theorem region {S : Set ℝ} {t h F : ℝ → ℝ}
        (m : Measurable t) (n : Moderate h) (u : MeasurableSet S)
        (i : IntegrableOn F S source) (v : ∀ x ∈ S, envelope t h x ≤ F x) :
        IntegrableOn (envelope t h) S source ∧
        (∫ x in S, envelope t h x ∂source) ≤ ∫ x in S, F x ∂source := by
    have j : Measurable (envelope t h) :=
        (conditional_continuous n).measurable.comp (measurable_id.prodMk m)
    have k : IntegrableOn (envelope t h) S source := i.mono' j.aestronglyMeasurable (by
        filter_upwards [ae_restrict_mem u] with x hx
        rw [Real.norm_eq_abs,abs_of_nonneg (envelope_nn _ _ _)]
        exact v x hx)
    exact ⟨k,setIntegral_mono_on k i u v⟩

theorem Walk.replace (j : Walk s g T a b R) (f : AlertCells) (m : MissCells)
        (k : Test T R C D) :
        (∫ x, envelope s g x ∂law R) ≤
            (∫ x, (b+D-x)^2/25 ∂law R) + 0.00089*D^2 +
                0.00049*(D+Real.sqrt (2*risk g b))^2 := by
    let t := (Iio R).piecewise s (fun _ => b+D)
    let h := capped g b C D
    have mt : Measurable t := j.facing.measurable.piecewise measurableSet_Iio measurable_const
    have mh : Moderate h := moderate_cap j.facing.moderate b C D
    have i := (cost_real j.facing.measurable j.facing.moderate j.facing.finite).1
    obtain ⟨p,q,r⟩ := j.alert f k
    have e : IntegrableOn (fun x => envelope s g x+earlyPrice b C D (s x)) (Iio T) source :=
        i.restrict.add p
    obtain ⟨i₁,l₁⟩ := region mt mh measurableSet_Iio e (by
        intro x hx
        have l : s x ≤ a := j.left ▸ j.facing.response.monotone.le_leftLim hx
        have u : x < R := (mem_Iio.mp hx).trans j.ordered
        simp only [envelope,t,piecewise,mem_Iio,if_pos u,h,conditional,add_assoc]
        exact add_le_add le_rfl (j.early f k l))
    have v : IntegrableOn (fun x => envelope s g x+middlePrice T C D x) (Ioo T R) source :=
        i.restrict.add q
    obtain ⟨i₂,l₂⟩ := region mt mh measurableSet_Ioo v (by
        intro x hx
        simp only [envelope,t,piecewise,mem_Iio,if_pos hx.2,h,conditional,add_assoc]
        exact add_le_add le_rfl (j.middle f k hx))
    have z : Integrable (fun x => (b+D-x)^2/25) source :=
        (show Moderate (fun x => (b+D-x)^2/25) by fun_prop).integrable 0 25
    have a : IntegrableOn (fun x => (b+D-x)^2/25+risk h (b+D)) (Ioi R) source :=
        z.restrict.add (integrable_const _)
    obtain ⟨i₃,l₃⟩ := region mt mh measurableSet_Ioi a (by
        intro x hx
        simp [envelope,t,conditional,not_lt.mpr (mem_Ioi.mp hx).le])
    have it : Integrable (envelope t h) source := by
        rw [← source_parts j.ordered.le]
        unfold IntegrableOn at i₁ i₂ i₃
        exact (i₂.add_measure i₃).add_measure i₁
    have b₁ := feasible_limit j.facing mt mh it
    rw [← population_sum j.ordered.le i,← population_sum j.ordered.le it] at b₁
    rw [integral_add i.restrict p] at l₁
    rw [integral_add i.restrict q] at l₂
    rw [integral_add z.restrict (integrable_const _),setIntegral_const,smul_eq_mul] at l₃
    have c : risk h (b+D) ≤ 0.00049*(D+Real.sqrt (2*risk g b))^2 :=
        cap_miss j.facing m (by linarith only [k.cut,k.new]) k.new (risk_nonneg _ _)
    have y : 0 < survival R := source_Ioi _
    apply le_of_mul_le_mul_left _ y
    rw [physical,mul_add,mul_add,physical]
    unfold survival at r y ⊢
    linarith only [r,b₁,l₁,l₂,l₃,mul_le_mul_of_nonneg_left c y.le]

end Excess

end

end Witsenhausen.Anchor
