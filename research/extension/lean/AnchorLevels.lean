import AnchorEntrance

/-! The four later level tests. A level crossing is defined by its
two ordered traces. At this point no gap at the crossing is assumed. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

structure Level where
    minimum : ℝ
    maximum : ℝ
    offset : ℝ
    top : ℝ
    gap : ℝ
    risk : ℝ
    cost : ℝ
    slope : ℝ
    radius : ℝ
    height : ℝ
    length : ℝ

namespace Level

def second : Level :=
    ⟨5,12.995,19/8,4,5.157,0.18,0.66,0.134,0.5,7/8,5.25⟩

def third : Level :=
    ⟨9.9375,21.245,2.5,4.1875,5.168,0.22,0.73,0.175,0.53,0.688,5.5⟩

def early : Level :=
    ⟨15.125,23,2.625,4.625,5.388,0.22,0.78,0.175,0.55,0.688,5.5⟩

def late : Level :=
    ⟨22.3125,27.5,2.875,4.4375,5.888,0.21,0.85,0.175,0.56,0.64,5.5⟩

variable (j : Level)

structure Valid : Prop where
    pos : 0 < j.offset
    gap : 0 < j.gap
    level : j.radius < j.height
    reach : j.height < j.length

theorem valid_second : second.Valid := by constructor <;> norm_num [second]
theorem valid_third : third.Valid := by constructor <;> norm_num [third]
theorem valid_early : early.Valid := by constructor <;> norm_num [early]
theorem valid_late : late.Valid := by constructor <;> norm_num [late]

def Exit : Prop :=
    ∀ a c : ℝ, a ∈ Icc j.minimum j.maximum → c-a ∈ Ioo j.offset j.top →
        let b := c+j.length
        ExitGain b ((j.length-j.height)^2/25)
            (divided a b (c-j.gap) c (c+j.height))

def Cells := EntranceCells j.risk j.cost j.slope j.radius ∧ j.Exit

end Level

variable {j : Level} {s g : ℝ → ℝ} {a b c : ℝ}

structure Starts (j : Level) (s g : ℝ → ℝ) (a : ℝ) : Prop where
    facing : Facing s g
    valid : j.Valid
    region : a ∈ Icc j.minimum j.maximum
    offset : rightLim s a - a ∈ Ioo j.offset j.top
    gap : j.gap < rightLim s a-leftLim s a
    risk_lt : risk g (rightLim s a) < j.risk
    cost_lt : envelope s g a < j.cost

structure Reaches (j : Level) (s g : ℝ → ℝ) (a b : ℝ) : Prop extends Starts j s g a where
    positive : 0 < j.slope
    beyond : rightLim s a < b
    stop : b < rightLim s a + j.length
    left : leftLim s b ≤ rightLim s a + j.height
    right : rightLim s a + j.height ≤ rightLim s b
    cap : ∀ x ∈ Ioc a (a+j.offset), s x - rightLim s a ≤ j.slope * (x-a)

theorem Starts.before (w : Starts j s g a) : a < rightLim s a :=
    by linarith [w.valid.pos,w.offset.1]

theorem Starts.jump (w : Starts j s g a) : Jump s a :=
    by unfold Jump; linarith [w.valid.gap,w.gap]

theorem Starts.reach (w : Starts j s g a) (f : FloorCells) (z : j.Cells) :
        ∃ b, Reaches j s g a b := by
    have h := w.facing
    have r := h.response
    have m := r.monotone
    let u := rightLim s a
    let R := u+j.length
    obtain ⟨c,l,t,v,k⟩ := entrance z.1 f r h.moderate w.before w.risk_lt.le w.cost_lt.le
    have lb : rightLim s c < u+j.height := by
        unfold u
        linarith only [v,t,w.valid.level]
    have lt : a < R := by
        unfold R u
        linarith only [w.before,z.1.positive,w.valid.level,w.valid.reach]
    have ub : u+j.height < leftLim s R := by
        by_contra! e
        have y : (j.length-j.height)^2/25 ≤ envelope s g R := by
            rw [r.value_at (r.left h.moderate R),conditional]
            refine le_add_of_le_of_nonneg ?_ (risk_nonneg _ _)
            have i : j.length-j.height ≤ R-leftLim s R := by unfold R;linarith
            rw [sub_sq_comm (leftLim s R)]
            exact div_le_div_of_nonneg_right
                (pow_le_pow_left₀ (sub_nonneg.mpr w.valid.reach.le) i 2) (by norm_num)
        exact exit_impossible h y _ (divided_ok m lt
            (show leftLim s a ≤ u-j.gap by unfold u;linarith [w.gap]) le_rfl e)
            (z.2 a u w.region w.offset)
    obtain ⟨b,⟨j₁,j₂⟩,q,p⟩ := strict_cross m lb ub
    refine ⟨b,w,z.1.slope,l.trans j₁,j₂,q,p,fun x hx => k.start _ ⟨hx.1,?_⟩⟩
    linarith [w.offset.1,hx.2]

theorem Reaches.lt (w : Reaches j s g a b) : a < b := w.before.trans w.beyond

def Level.accepts (j : Level) (a b x d : ℝ) :=
    0 ≤ d ∧ (x ≤ a+j.offset → d ≤ j.slope*(x-a)) ∧ (x < b → d ≤ j.height)

theorem Reaches.allowed (w : Reaches j s g a b) (x : ℝ) (h : a < x) :
        j.accepts a b x (s x - rightLim s a) := by
    have m := w.facing.response.monotone
    exact ⟨sub_nonneg.mpr (m.rightLim_le h),fun e => w.cap _ ⟨h,e⟩,
        fun e => by linarith [m.le_leftLim e,w.left]⟩

end

end Witsenhausen.Anchor
