import AnchorMixed

/-! Moments and the two exterior projection passes. Early source caps
do not use either smoothness or an assumption of no skipped jumps. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

open Cloud

variable {s g : ℝ → ℝ} {j : Level} {a b k r q u v W M N : ℝ}

structure UpperMoments (a b : ℝ) (f : ℝ → ℝ) (M N : ℝ) : Prop where
    mean : moment a b f ≤ ENNReal.ofReal (source.real (Ioo a b)*M)
    sq : moment a b (fun x => f x^2) ≤ ENNReal.ofReal (source.real (Ioo a b)*N)

def Level.earlyBound (j : Level) (a x : ℝ) :=
    if x ≤ a+j.offset then j.slope*(x-a) else j.height

def initialMoments (j : Level) (r M N : ℝ) :=
    ∀ a b : ℝ, a ∈ Icc j.minimum j.maximum → a+j.offset+r < b →
        b < a+j.top+j.length → UpperMoments a b (j.earlyBound a) M N

def linearMoments (l k M N : ℝ) :=
    ∀ a b : ℝ, l ≤ a → a < b → UpperMoments a b (fun x => k*(x-a)) M N

structure Expected (q : Slice) (M N : ℝ) : Prop where
    mean : q.mean-q.c ≤ M
    sq : q.variance + (q.mean-q.c)^2 ≤ N

structure Projection (j : Level) (q : Slice) (p : Option (ℝ × ℝ))
        (r u W M N k v : ℝ) : Prop where
    region : q.a ∈ Icc j.minimum j.maximum
    offset : q.c-q.a ∈ Ioo j.offset j.top
    start : q.c = q.l
    gap : j.gap < q.l-q.prev
    risk : q.base < j.risk
    length : q.b-q.c ∈ Ioo r j.length
    displacement : u < q.u-q.c
    width : q.r-q.c ≤ W
    moments : Expected q M N
    floor : (1-k)*(q.b-q.c-v)^2/25 ≤ q.price
    eligible : q.Checks p

def Reaches.slice (w : Reaches j s g a b) :=
    sliceOf s g w.facing.response.monotone w.lt (rightLim s a)

namespace Reaches

variable (w : Reaches j s g a b)
include w

theorem moments {f : ℝ → ℝ} (y : UpperMoments a b f M N)
        (p : 0 ≤ M) (n : 0 ≤ N) (h : ∀ x ∈ Ioo a b, s x-rightLim s a ≤ f x) :
        Expected w.slice M N := by
    have m := w.facing.response.monotone
    refine ⟨moment_lin m w.lt h p y.mean, moment_sq m w.lt ?_ n y.sq⟩
    exact fun x e => pow_le_pow_left₀ (sub_nonneg.mpr (m.rightLim_le e.1)) (h x e) 2

theorem early_moments (u : r < b-rightLim s a) (y : initialMoments j r M N)
        (p : 0 ≤ M) (n : 0 ≤ N) : Expected w.slice M N := by
    obtain ⟨l,h⟩ := w.offset
    apply w.moments (y a b w.region (by linarith) (by linarith [w.stop])) p n
    intro x hx
    rw [Level.earlyBound]
    split
    · exact (w.allowed _ hx.1).2.1 ‹_›
    · exact (w.allowed _ hx.1).2.2 hx.2

theorem smooth_moments (y : linearMoments r k M N) (i : r ≤ a)
        (d : Ruling s g a b k) (p : 0 ≤ M) (n : 0 ≤ N) : Expected w.slice M N :=
    w.moments (y a b i w.lt) p n d.start

theorem growth (h : Ruling s g a b k) (v₀ : 0 ≤ v)
        (l : v < b-rightLim s a) (z : k*j.top ≤ (1-k)*v) :
        (1-k)*(b-rightLim s a-v)^2/25 ≤ w.slice.price := by
    let c := rightLim s a+v
    have e : c < b := by unfold c; linarith
    have bnd (x : ℝ) (hx : x ∈ Ioc c b) : leftLim s x-c ≤ k*(x-c) := by
        have ax : a < x := by unfold c at hx;linarith [w.before,hx.1]
        have t := h.from_left x ⟨ax,hx.2⟩
        unfold c
        linarith only [t,mul_le_mul_of_nonneg_left w.offset.2.le h.pos.le,z]
    rw [slice,price_eq w.facing]
    have y := w.facing.response.growth w.facing.moderate e bnd
    rw [show b-c = b-rightLim s a-v by unfold c; ring] at y
    exact (le_add_of_nonneg_left (envelope_nn _ _ _)).trans y

theorem entry {p : Option (ℝ × ℝ)} (h : Jump s b)
        (pr : ∀ x d, p = some (x,d) → x < a ∧ leftLim s x ≤ d)
        (x : r < b-rightLim s a) (d : u < rightLim s b-rightLim s a)
        (l : leftLim s b-rightLim s a ≤ W) (t : Expected w.slice M N)
        (m : (1-k)*(b-rightLim s a-v)^2/25 ≤ w.slice.price) :
        Projection j w.slice p r u W M N k v := by
    have i := w.facing.response.monotone
    exact ⟨w.region,w.offset,rfl,w.gap,w.risk_lt,
        ⟨x,by change b-rightLim s a < _; linarith [w.stop]⟩,d,l,t,m,
        checks w.facing w.lt w.jump h ⟨le_rfl,i.rightLim_le_leftLim w.lt⟩ pr⟩

theorem initial_price (t : j.height ≤ v) (l : v < b-rightLim s a) :
        (1-0)*(b-rightLim s a-v)^2/25 ≤ w.slice.price := by
    rw [slice,price_eq w.facing,w.facing.response.value_at
        (w.facing.response.left w.facing.moderate b),conditional,sub_zero,one_mul,
        sub_sq_comm (leftLim s b)]
    exact le_add_of_le_of_nonneg (div_le_div_of_nonneg_right
        (pow_le_pow_left₀ (by linarith) (by linarith [w.left]) 2) (by norm_num))
        (risk_nonneg _ _)

end Reaches

structure Result (q : Slice) (L R d H P : ℝ) : Prop where
    length : q.b-q.c ∈ Ioo L R
    spacing : d < q.u-q.c
    risk : q.h < H
    price : q.price < P

/-- The extra cut is used to separate the preceding part of the old
source from more distant signals. Only its mass and support bound enter. -/
def Earlier (a c t d : ℝ) :=
    t < a ∧ a-t < 8.25 ∧ d ≤ c-10

structure SecondProjection : Prop where
    rough : initialMoments Level.second 2.16 0.47 0.42
    sharp : linearMoments 5 0.0417 (1/8) 0.021
    initial : ∀ q, Projection Level.second q none
        2.16 (21/8) (7/8) 0.47 0.42 0 (7/8) → 79/16 < q.u-q.c
    final : ∀ q, Projection Level.second q none
        2.16 (79/16) 0.386 (1/8) 0.021 0.0417 (90/512) →
        Result q (41/16) 4.25 5.5 0.22 0.73 ∧ q.u-q.b ∈ Ioo (2.5:ℝ) 4.1875

structure ThirdProjection : Prop where
    rough : initialMoments Level.third 1.915 0.32 0.165
    sharp : linearMoments 9.9375 0.0407 (5/64) 0.0107
    late : linearMoments 14.875 0.0405 (4/64) 0.007
    initial : ∀ (q : Slice) (t d : ℝ), Earlier q.a q.c t d →
        Projection Level.third q (some (t,d))
            1.915 (71/16) 0.688 0.32 0.165 0 (353/512) → 5.25 < q.u-q.c
    final : ∀ (q : Slice) (t d : ℝ), Earlier q.a q.c t d →
        Projection Level.third q (some (t,d))
            1.915 5.25 0.395 (5/64) 0.0107 0.0407 (92/512) →
        q.u-q.b ∈ Ioo (2.625:ℝ) 4.625 ∧
        (q.b ≤ 23 → Result q 2.6875 4.375 5.75 0.22 0.78) ∧
        (23 ≤ q.b → Result q 2.5 4.75 5.5 0.30 0.90)
    sharpen : ∀ (q : Slice) (t d : ℝ), Earlier q.a q.c t d →
        q.b ∈ Icc (22.3125:ℝ) 27.5 → q.a ∈ Icc (14.875:ℝ) 19.1875 →
        q.a-t ≤ 7.5 → q.b-q.c < 4.75 →
        Projection Level.third q (some (t,d))
            2.5 5.5 0.362 (4/64) 0.007 0.0405 (91/512) →
        Result q 2.5 4.4375 6.25 0.21 0.85 ∧ q.u-q.b ∈ Ioo (2.875:ℝ) 4.4375

end

end Witsenhausen.Anchor
