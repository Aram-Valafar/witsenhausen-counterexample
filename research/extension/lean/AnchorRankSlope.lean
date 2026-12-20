import AnchorRankCone

/-! Rank Lipschitz bounds for the earlier and final calibrations. The
actual rank signal uses the inward trace at each closed endpoint. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {a b x y k : ℝ} {s : ℝ → ℝ}

def insideValue (s : ℝ → ℝ) (a b x : ℝ) :=
    if x = a then rightLim s a else if x = b then leftLim s b else s x

theorem interior_value (s : ℝ → ℝ) (u : x ∈ Ioo a b) :
        insideValue s a b x = s x := by
    rw [insideValue,if_neg u.1.ne',if_neg u.2.ne]

theorem upto (h : Ramp s a b k) (e : x ∈ Ioo a b) :
        leftLim s b - s x ≤ k*(b-x) := by
    have q : Tendsto (fun y => k*(y-x)) (𝓝[<] b) (𝓝 (k*(b-x))) :=
        (show Continuous (fun y => k*(y-x)) by fun_prop).continuousAt.continuousWithinAt
    apply le_of_tendsto_of_tendsto ((h.mono.tendsto_leftLim b).sub_const _) q
    filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (Ioi_mem_nhds e.2)]
        with y hy hx
    exact h.lip e ⟨e.1.trans hx,hy⟩ (mem_Ioi.mp hx).le

theorem closed_lip (h : Ramp s a b k) (u : x ∈ Icc a b) (v : y ∈ Icc a b) (p : x ≤ y) :
        insideValue s a b y - insideValue s a b x ∈ Icc (0:ℝ) (k*(y-x)) := by
    rcases p.eq_or_lt with e|e
    · rw [e]; simp
    rcases u.1.eq_or_lt with i|i
    · subst x
      rw [show insideValue s a b a = rightLim s a by simp [insideValue]]
      rcases v.2.eq_or_lt with j|j
      · subst y
        rw [insideValue,if_neg h.order.ne',if_pos rfl]
        obtain ⟨z,l,r⟩ := exists_between h.order
        exact ⟨sub_nonneg.mpr ((h.mono.rightLim_le l).trans (h.mono.le_leftLim r)),h.width⟩
      rw [interior_value s ⟨e,j⟩]
      exact ⟨sub_nonneg.mpr (h.mono.rightLim_le e),h.through ⟨e,j⟩⟩
    have c : x ∈ Ioo a b := ⟨i,e.trans_le v.2⟩
    rw [interior_value s c]
    rcases v.2.eq_or_lt with j|j
    · subst y
      rw [insideValue,if_neg h.order.ne',if_pos rfl]
      exact ⟨sub_nonneg.mpr (h.mono.le_leftLim c.2),upto h c⟩
    have d : y ∈ Ioo a b := ⟨i.trans e,j⟩
    rw [interior_value s d]
    exact ⟨sub_nonneg.mpr (h.mono e.le),h.lip c d e.le⟩

def Rise (f : ℝ → ℝ) (L : ℝ) :=
    ∀ x ∈ Icc (0:ℝ) 1, ∀ y ∈ Icc (0:ℝ) 1, x ≤ y →
        f y - f x ∈ Icc (0:ℝ) (L*(y-x))

theorem Smooth.rise {f d : ℝ → ℝ} {L : ℝ} (h : Smooth f d)
        (w : ∀ x ∈ Ioo (0:ℝ) 1, d x ∈ Icc (0:ℝ) L) : Rise f L := by
    intro x a y b p
    rcases p.eq_or_lt with rfl|q
    · simp
    have t := Ioo_subset_Ioo a.1 b.2
    obtain ⟨z,e,g⟩ := exists_hasDerivAt_eq_slope f d q h.cont.continuousOn
        (fun z hz => h.rate z (t hz))
    rw [eq_div_iff (sub_pos.mpr q).ne'] at g
    rw [← g]
    exact ⟨mul_nonneg (w z (t e)).1 (sub_nonneg.mpr q.le),
        mul_le_mul_of_nonneg_right (w z (t e)).2 (sub_nonneg.mpr q.le)⟩

variable {I : Interval} {L : ℝ}

def Interval.closure (I : Interval) (s : ℝ → ℝ) (t : ℝ) :=
    insideValue s I.c I.e (Q I.c I.e t)

theorem actual_rise (h : Ramp s I.c I.e 0.05)
        (w : ∀ t ∈ Ioo (0:ℝ) 1, 0.05*speed I.c I.e t ≤ L) : Rise (I.closure s) L := by
    have t : Rise (Q I.c I.e) (20*L) := (Q_smooth h.order).rise
        (fun z hz => ⟨(speed_pos h.order z).le,by linarith only [w z hz]⟩)
    intro x u y v p
    have g := closed_lip h (Q_in h.order x) (Q_in h.order y) (Q_mono h.order p)
    exact ⟨g.1,g.2.trans (by linarith only [(t x u y v p).2])⟩

theorem Rise.difference {f g : ℝ → ℝ} (h : Rise f L) (k : Rise g L)
        (a : x ∈ Icc (0:ℝ) 1) (b : y ∈ Icc (0:ℝ) 1) :
        |(f x-g x)-(f y-g y)| ≤ L*|y-x| := by
    rw [abs_le]
    rcases le_total x y with p|p
    · rw [abs_of_nonneg (sub_nonneg.mpr p)]
      obtain ⟨c,d⟩ := h x a y b p
      obtain ⟨e,i⟩ := k x a y b p
      constructor <;> linarith
    rw [abs_sub_comm y,abs_of_nonneg (sub_nonneg.mpr p)]
    obtain ⟨c,d⟩ := h y b x a p
    obtain ⟨e,i⟩ := k y b x a p
    constructor <;> linarith

end Cal

end

end Witsenhausen.Anchor
