import AnchorJunction

/-! Recover slopes, trace widths and the variance bound on a cropped
open band. Reflection reverses the endpoint order and leaves the
Lipschitz constant unchanged. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Shape

structure Ramp (s : ℝ → ℝ) (a b k : ℝ) : Prop where
    mono : Monotone s
    order : a < b
    positive : 0 < k
    lip : ∀ {x y}, x ∈ Ioo a b → y ∈ Ioo a b → x ≤ y → s y-s x ≤ k*(y-x)

variable {s : ℝ → ℝ} {a b c k z : ℝ} {p : Policy} {l : Bool}

theorem crop (h : Band p l a b k z) (m : Monotone (enc p l)) (e : a < c) (q : c ≤ b) :
        Ramp (enc p l) a c k := by
    have u (x : ℝ) (hx : x ∈ Ioo a c) := h.smooth x ⟨hx.1,hx.2.trans_le q⟩
    obtain ⟨t,ht⟩ := exists_between e
    obtain ⟨_,⟨i,j⟩,_⟩ := u t ht
    have d : DifferentiableOn ℝ (enc p l) (Ioo a c) := by
        intro x hx
        obtain ⟨_,_,w⟩ := u x hx
        exact w.differentiableAt.differentiableWithinAt
    refine ⟨m,e,i.trans j,?_⟩
    intro y z hy hz yz
    refine (convex_Ioo a c).image_sub_le_mul_sub_of_deriv_le d.continuousOn
        (d.mono interior_subset) (C := k) ?_ y hy z hz yz
    intro x hx
    obtain ⟨_,v,w⟩ := u x (interior_subset hx)
    exact w.deriv.le.trans v.2.le

theorem whole (h : Band p l a b k z) (m : Monotone (enc p l)) :
        Ramp (enc p l) a b k := crop h m h.ordered le_rfl

namespace Ramp

variable (h : Ramp s a b k)

include h

theorem through {y : ℝ} (e : y ∈ Ioo a b) : s y - rightLim s a ≤ k*(y-a) := by
    have q : Tendsto (fun x => k*(y-x)) (𝓝[>] a) (𝓝 (k*(y-a))) :=
        (show Continuous (fun x => k*(y-x)) by fun_prop).continuousAt.continuousWithinAt
    apply le_of_tendsto_of_tendsto (tendsto_const_nhds.sub (h.mono.tendsto_rightLim a)) q
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds e.1)]
        with x hx hy
    have r := mem_Iio.mp hy
    exact h.lip ⟨hx,r.trans e.2⟩ e r.le

theorem width : leftLim s b - rightLim s a ≤ k*(b-a) := by
    have q : Tendsto (fun y => k*(y-a)) (𝓝[<] b) (𝓝 (k*(b-a))) :=
        (show Continuous (fun y => k*(y-a)) by fun_prop).continuousAt.continuousWithinAt
    apply le_of_tendsto_of_tendsto ((h.mono.tendsto_leftLim b).sub_const _) q
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds h.order)]
        with y hy hx
    exact h.through ⟨hx,hy⟩

theorem mirror : Ramp (reflect s) (-b) (-a) k := by
    refine ⟨fun _ _ q => neg_le_neg (h.mono (neg_le_neg q)),neg_lt_neg h.order,h.positive,?_⟩
    rintro x y ⟨x₁,x₂⟩ ⟨y₁,y₂⟩ e
    have i : -y ∈ Ioo a b := ⟨by linarith,by linarith⟩
    have j : -x ∈ Ioo a b := ⟨by linarith,by linarith⟩
    simpa only [reflect,neg_sub_neg] using h.lip i j (neg_le_neg e)

theorem piece (q : GaussianCells) (v : k*(b-a) ≤ 0.362) : Piece s a b := by
    refine ⟨h.mono,h.order,h.width.trans v,?_⟩
    have i := variance_by_lip h.mono h.order q h.lip
    exact i.trans (div_le_div_of_nonneg_right (pow_le_pow_left₀
        (mul_nonneg h.positive.le (sub_nonneg.mpr h.order.le)) v 2) (by norm_num))

end Ramp

end Shape

end

end Witsenhausen.Anchor
