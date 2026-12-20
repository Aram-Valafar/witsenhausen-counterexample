import AnchorPacket

/-! Tail expenses from the old action. These are scalar integrals in
source or observation coordinates. The optimizations inside a single
integrand involve only numbers, independently at each coordinate. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {a b u v x h y : ℝ}

def cone (b h x : ℝ) := (max 0 (Real.sqrt (25*h) - |x-b|))^2/25

theorem cone_lower (w : h ≤ conditional g b u) (x : ℝ) : cone b h x ≤ conditional g x u := by
    let t := Real.sqrt ((u-x)^2+25*risk g u)
    have j := risk_nonneg g u
    have k : 0 ≤ t := Real.sqrt_nonneg _
    have e : t^2 = (u-x)^2+25*risk g u := Real.sq_sqrt (by positivity)
    have i : |u-x| ≤ t := by
        apply le_of_sq_le_sq _ k
        rw [sq_abs,e]
        linarith
    have d := abs_sub_le u x b
    have z : Real.sqrt (25*h) ≤ t + |x-b| := by
        apply Real.sqrt_le_iff.mpr
        refine ⟨by positivity,?_⟩
        have q := pow_le_pow_left₀ (abs_nonneg _) d 2
        rw [sq_abs] at q
        have r := pow_le_pow_left₀ (abs_nonneg _) i 2
        rw [sq_abs] at r
        unfold conditional at w
        nlinarith only [mul_le_mul_of_nonneg_right i (abs_nonneg (x-b)),w,e,q,sq_abs (u-x)]
    have l : max 0 (Real.sqrt (25*h) - |x-b|) ≤ t := max_le k (by linarith)
    unfold cone conditional
    nlinarith only [e,pow_le_pow_left₀ (le_max_left 0 _) l 2]

def coneCost (b h : ℝ) := ∫⁻ x in Ioi b, ENNReal.ofReal (cone b h x) ∂source

theorem coneCost_lower (r : Response s g) (m : Moderate g) (w : h ≤ envelope s g b) :
        coneCost b h ≤ ∫⁻ x in Ioi b, lossAt s g x ∂source := by
    apply lintegral_mono
    intro x
    rw [loss_eq m]
    exact ENNReal.ofReal_le_ofReal (cone_lower (w.trans (r b (s x))) x)

/-- Allowed displacement and loss at a single competing action. -/
structure Target (b u h d r : ℝ) : Prop where
    nonneg : 0 ≤ d
    risk_nn : 0 ≤ r
    tested : (u-b)^2/25 + h ≤ (u+d-b)^2/25 + r
    binary : ∀ w : ℝ, 0 ≤ w → cross d w 1 ≤ w*h + r
    oscillator : ∀ k : ℝ, 1 < k → k*d ≤ Real.pi →
        crest k + (h-crest k)*Real.cos (k*d) + 0.08*(b-u)*Real.sin (k*d)/k ≤ r

theorem target (m : Moderate g) (j : Best g b u) (l : u ≤ v) :
        Target b u (risk g u) (v-u) (risk g v) := by
    refine ⟨sub_nonneg.mpr l,risk_nonneg _ _,?_,?_,?_⟩
    · rw [add_sub_cancel]
      exact j v
    · intro w hw
      simpa using full_price m l hw zero_le_one
    · intro k hk o
      rw [← j.stationary m]
      exact right_oscillator m hk l o

def profile (b u h x : ℝ) : ℝ≥0∞ :=
    ⨅ d : ℝ, ⨅ r : ℝ, ⨅ _ : Target b u h d r, ENNReal.ofReal ((u+d-x)^2/25 + r)

def oldLower (b u h x : ℝ) :=
    max (profile b u h x) (ENNReal.ofReal (cone b ((u-b)^2/25+h) x))

def oldTail (b u h : ℝ) := ∫⁻ x in Ioi b, oldLower b u h x ∂source

theorem oldLower_le (f : Response s g) (m : Moderate g) (j : Best g b u) (hx : b < x) :
        oldLower b u (risk g u) x ≤ lossAt s g x := by
    rw [loss_eq m]
    apply max_le
    · have t := target m j (j.order (f x) hx)
      unfold profile
      refine iInf_le_of_le (s x-u) (iInf_le_of_le (risk g (s x)) (iInf_le_of_le t ?_))
      rw [add_sub_cancel]
      exact le_rfl
    · exact ENNReal.ofReal_le_ofReal (cone_lower (j (s x)) x)

theorem oldTail_le (f : Response s g) (m : Moderate g) (j : Best g b u) :
        oldTail b u (risk g u) ≤ ∫⁻ x in Ioi b, lossAt s g x ∂source :=
    lintegral_mono_ae ((ae_restrict_mem measurableSet_Ioi).mono fun _ hx =>
        oldLower_le f m j hx)

/-- A sufficient numerical test to force an exit at a level. Only one
new atom is needed, represented by two identical labels. -/
def ExitGain (b h : ℝ) (S : ℝ → Point → Prop) :=
    ∃ z : ℝ, let i : Insertion := ⟨b,z,z⟩
             travel (Ioi b) i.send + (∫⁻ y, surcharge i S y) < coneCost b h

theorem exit_impossible (f : Facing s g) (w : h ≤ envelope s g b)
        (S : ℝ → Point → Prop) (j : ∀ y, S y ((leftPop f.measurable b).point y))
        (k : ExitGain b h S) : False := by
    obtain ⟨z,r⟩ := k
    let i : Insertion := ⟨b,z,z⟩
    have y := i.compare f 0 (le_refl (0:ℝ)) S j
    rw [ENNReal.ofReal_zero,zero_mul,add_zero] at y
    exact (not_lt_of_ge ((coneCost_lower f.response f.moderate w).trans
        ((le_add_right le_rfl).trans y))) r

/-- All parameters here are scalars. The old threshold, the action and
its loss specify the action-side envelope. -/
def History.NoGain (h : History) (u v : ℝ) : Prop :=
    ∀ a b β : ℝ, 0 ≤ β →
        let i : Insertion := ⟨h.toCut,a,b⟩
        oldTail h.toCut u v + (∫⁻ y, credit u β h.range y) ≤
            travel (Ioi h.toCut) i.send + ENNReal.ofReal β * ENNReal.ofReal v +
                ∫⁻ y, surcharge i h.range y

theorem no_gain (f : Facing s g) {H : History} (t : H.Tracks s f.response.monotone)
        (j : Best g H.toCut u) : H.NoGain u (risk g u) := by
    intro a b β hp
    let i : Insertion := ⟨H.toCut,a,b⟩
    exact (add_le_add_right (oldTail_le f.response f.moderate j) _).trans
        (i.compare f u hp H.range (H.included t))

end

end Witsenhausen.Anchor
