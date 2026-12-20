import ParameterBounds
import LinkA.Transfer

/-! The physical Gaussian problem. Policy values are extended nonnegative reals.
The signal is the post-control position. The only identifications are on
source-null sets for signals and Lebesgue-null sets for receivers. -/

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal NNReal

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

abbrev source := gaussianReal 0 25
abbrev noise := gaussianReal 0 1

def Optimal (s g : ℝ → ℝ) : Prop :=
    Measurable s ∧ Measurable g ∧
    ∀ u v : ℝ → ℝ, Measurable u → Measurable v → gaussianCost s g ≤ gaussianCost u v

abbrev cost (p : Policy) := gaussianCost p.signal p.receiver
abbrev value := Policy.value 25 (1/25)

def Minimizes (p : Policy) : Prop := ∀ q : Policy, cost p ≤ cost q

theorem minimizes_iff (p : Policy) : Minimizes p ↔ Optimal p.signal p.receiver :=
    ⟨fun h => ⟨p.measurable_signal, p.measurable_receiver,
        fun u v hu hv => h ⟨u, v, hu, hv⟩⟩,
     fun h q => h.2.2 _ _ q.measurable_signal q.measurable_receiver⟩

theorem value_le (p : Policy) : value ≤ cost p := by
    rw [cost, ← p.anchor_cost]
    exact iInf_le _ p

theorem Minimizes.eq_value {p : Policy} (hp : Minimizes p) : cost p = value := by
    refine le_antisymm (le_iInf fun q => ?_) (value_le p)
    rw [q.anchor_cost]
    exact hp q

def Agrees (p q : Policy) : Prop :=
    p.signal =ᵐ[source] q.signal ∧ p.receiver =ᵐ[volume] q.receiver

@[refl] theorem Agrees.refl (p : Policy) : Agrees p p := ⟨.rfl, .rfl⟩

@[symm] theorem Agrees.symm {p q : Policy} (h : Agrees p q) : Agrees q p :=
    ⟨h.1.symm, h.2.symm⟩

theorem Agrees.trans {p q r : Policy} (h : Agrees p q) (k : Agrees q r) : Agrees p r :=
    ⟨h.1.trans k.1, h.2.trans k.2⟩

theorem shifted_ae {f g : ℝ → ℝ} (h : f =ᵐ[volume] g) (a : ℝ) :
        ∀ᵐ z ∂noise, f (a + z) = g (a + z) := by
    apply ae_of_ae_map (f := fun z : ℝ => a + z) (p := fun y => f y = g y)
        (measurable_const.add measurable_id).aemeasurable
    rw [noise, gaussianReal_map_const_add]
    exact (gaussianReal_absolutelyContinuous _ one_ne_zero).ae_le h

theorem Agrees.cost_eq {p q : Policy} (h : Agrees p q) : cost p = cost q := by
    apply lintegral_congr_ae
    filter_upwards [h.1] with x hx
    rw [hx]
    apply lintegral_congr_ae
    filter_upwards [shifted_ae h.2 (q.signal x)] with z hz
    rw [hz]

theorem Agrees.minimizes {p q : Policy} (h : Agrees p q) (hp : Minimizes p) :
        Minimizes q := fun r => h.cost_eq ▸ hp r

def reflect (s : ℝ → ℝ) (x : ℝ) : ℝ := -s (-x)

theorem measurable_reflect {s : ℝ → ℝ} (hs : Measurable s) : Measurable (reflect s) :=
    (hs.comp measurable_neg).neg

def mirror (p : Policy) : Policy :=
    ⟨reflect p.signal, reflect p.receiver, measurable_reflect p.measurable_signal,
        measurable_reflect p.measurable_receiver⟩

theorem lintegral_neg_gaussian {f : ℝ → ℝ≥0∞} (hf : Measurable f) (v : ℝ≥0) :
        (∫⁻ x, f (-x) ∂gaussianReal 0 v) = ∫⁻ x, f x ∂gaussianReal 0 v := by
    rw [← lintegral_map hf (show Measurable (fun x : ℝ => -x) from measurable_neg),
        gaussianReal_map_neg, neg_zero]

theorem mirror_cost (p : Policy) : cost (mirror p) = cost p := by
    have hs := p.measurable_signal
    have hg := p.measurable_receiver
    change (∫⁻ x, lossAt (reflect p.signal) (reflect p.receiver) x ∂source) =
        ∫⁻ x, lossAt p.signal p.receiver x ∂source
    rw [← lintegral_neg_gaussian (measurable_lossAt hs hg)]
    apply lintegral_congr
    intro x
    let f (z : ℝ) := ENNReal.ofReal
        ((p.signal (-x) - -x)^2 / 25 + (p.receiver (p.signal (-x) + z) - p.signal (-x))^2)
    have hf : Measurable f := by
        unfold f
        fun_prop
    change _ = ∫⁻ z, f z ∂noise
    rw [← lintegral_neg_gaussian hf]
    apply lintegral_congr
    intro z
    unfold reflect f
    rw [show -(-p.signal (-x) + z) = p.signal (-x) + -z by ring]
    congr 1
    ring

theorem Minimizes.mirror {p : Policy} (h : Minimizes p) : Minimizes (Anchor.mirror p) := by
    intro q
    rw [mirror_cost]
    exact h q

def oddPart (s : ℝ → ℝ) (x : ℝ) := (s x - s (-x)) / 2

theorem oddPart_odd (s : ℝ → ℝ) (x : ℝ) : oddPart s (-x) = -oddPart s x := by
    simp only [oddPart, neg_neg]
    ring

theorem measurable_oddPart {s : ℝ → ℝ} (hs : Measurable s) : Measurable (oddPart s) :=
    (hs.sub (hs.comp measurable_neg)).div_const _

def oddPair (p : Policy) : Policy :=
    ⟨oddPart p.signal, oddPart p.receiver, measurable_oddPart p.measurable_signal,
        measurable_oddPart p.measurable_receiver⟩

theorem ae_oddPart {μ : Measure ℝ} {s : ℝ → ℝ} (h : s =ᵐ[μ] reflect s) :
        s =ᵐ[μ] oddPart s := by
    filter_upwards [h] with x hx
    unfold reflect at hx
    unfold oddPart
    linarith

def UniqueAE : Prop := ∀ p q : Policy, Minimizes p → Minimizes q → Agrees p q

def GlobalSolution : Prop :=
    ∃ s g : ℝ → ℝ, Optimal s g ∧ (∀ x, s (-x) = -s x) ∧ (∀ y, g (-y) = -g y) ∧
        ∀ u v : ℝ → ℝ, Optimal u v → u =ᵐ[source] s ∧ v =ᵐ[volume] g

theorem unique_odd (attained : ∃ p, Minimizes p) (unique : UniqueAE) : GlobalSolution := by
    obtain ⟨p, hp⟩ := attained
    have h := unique p (mirror p) hp hp.mirror
    have hagree : Agrees p (oddPair p) := ⟨ae_oddPart h.1, ae_oddPart h.2⟩
    have ho := hagree.minimizes hp
    refine ⟨_, _, (minimizes_iff _).mp ho, oddPart_odd _, oddPart_odd _, ?_⟩
    intro u v huv
    let q : Policy := ⟨u, v, huv.1, huv.2.1⟩
    exact unique q (oddPair p) ((minimizes_iff q).mpr huv) ho

end

end Witsenhausen.Anchor
