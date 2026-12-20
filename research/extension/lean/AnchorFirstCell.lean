import AnchorSlice

/-! Scalar inputs to the two projections at the first exterior jump.
The initial estimates are obtained before using curvature. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

variable {s g : ℝ → ℝ} {a b c k : ℝ}

structure Incoming (s : ℝ → ℝ) (a b c k : ℝ) : Prop where
    ordered : a < b
    mono : Monotone s
    fixed : s c = c
    pos : 0 < k
    bound : ∀ x ∈ Ioo a b, |s x - c| ≤ k * |x-c|

structure InnerMoments (a b c k M N S : ℝ) : Prop where
    neg : moment a b (fun x => k*max (c-x) 0) ≤ ENNReal.ofReal (source.real (Ioo a b)*M)
    pos : moment a b (fun x => k*max (x-c) 0) ≤ ENNReal.ofReal (source.real (Ioo a b)*N)
    sq : moment a b (fun x => (k*(x-c))^2) ≤ ENNReal.ofReal (source.real (Ioo a b)*S)

theorem Incoming.moments (h : Incoming s a b c k) {M N S : ℝ} (p : 0 ≤ M)
        (q : 0 ≤ N) (r : 0 ≤ S) (z : InnerMoments a b c k M N S) :
        let A := middlePop h.mono.measurable h.ordered
        A.center-c ∈ Icc (-M) N ∧ A.variance + (A.center-c)^2 ≤ S := by
    have u (x : ℝ) (e : x ∈ Ioo a b) : c - s x ≤ k*max (c-x) 0 := by
        rcases le_total c x with t|t
        · have j := h.mono t
          rw [h.fixed] at j
          exact (sub_nonpos.mpr j).trans (mul_nonneg h.pos.le (le_max_right _ _))
        · have j := (abs_le.mp (h.bound _ e)).1
          rw [abs_of_nonpos (sub_nonpos.mpr t)] at j
          rw [max_eq_left (sub_nonneg.mpr t)]
          linarith
    have v (x : ℝ) (e : x ∈ Ioo a b) : s x - c ≤ k*max (x-c) 0 := by
        rcases le_total x c with t|t
        · have j := h.mono t
          rw [h.fixed] at j
          exact (sub_nonpos.mpr j).trans (mul_nonneg h.pos.le (le_max_right _ _))
        · have j := (abs_le.mp (h.bound _ e)).2
          rwa [abs_of_nonneg (sub_nonneg.mpr t),
              ← max_eq_left (sub_nonneg.mpr t)] at j
    have w (x : ℝ) (e : x ∈ Ioo a b) : (s x-c)^2 ≤ (k*(x-c))^2 := by
        have j := pow_le_pow_left₀ (abs_nonneg _) (h.bound _ e) 2
        rwa [sq_abs,mul_pow,sq_abs,← mul_pow] at j
    have j := moment_neg h.mono h.ordered u p z.neg
    exact ⟨⟨by linarith,moment_lin h.mono h.ordered v q z.pos⟩,
        moment_sq h.mono h.ordered w r z.sq⟩

structure FirstRange (a b c : ℝ) : Prop where
    start : a ∈ Icc (-2.5:ℝ) 5
    left : c-a ∈ Ioo (2.7:ℝ) 3.85
    right : b-c ∈ Ioo (2.35:ℝ) 4.625
    out : 5 < b
    center : 1.15 < c

structure FirstBase (q : Slice) : Prop where
    range : FirstRange q.a q.b q.c
    gap : 5.125 < q.l-q.prev
    base : q.base ≤ 0.14
    eligible : q.Checks none

structure FirstPass (q : Slice) (k L R M N S : ℝ) : Prop extends FirstBase q where
    left : q.c-L ≤ q.l
    right : q.r ≤ q.c+R
    mean : q.mean-q.c ∈ Icc (-M) N
    sq : q.variance + (q.mean-q.c)^2 ≤ S
    lower : q.base + (1-k)*(q.b-q.c)^2/25 ≤ q.price

def FirstRough (q : Slice) := FirstPass q 0.12 0.5 0.5625 0.27 0.17 0.105
def FirstFine (q : Slice) := FirstPass q 0.0455 0.196 0.211 0.10 0.063 0.0151

structure FirstProjection : Prop where
    exit : FirstExit
    coarse : ∀ a b c, FirstRange a b c → InnerMoments a b c 0.12 0.27 0.17 0.105
    fine : ∀ a b c, FirstRange a b c → InnerMoments a b c 0.0455 0.10 0.063 0.0151
    initial : ∀ q, FirstRough q → 13/4 < q.u-q.c → 37/8 < q.u-q.c
    final : ∀ q, FirstFine q → 37/8 < q.u-q.c →
        q.h < 0.18 ∧ 85/16 < q.u-q.c ∧ q.u-q.b ∈ Ioo (19/8:ℝ) 4 ∧
            q.b-q.c < 31/8 ∧ q.price < 0.66

namespace FirstCross

variable (h : FirstCross s g a c b)
include h

theorem range : FirstRange a b c := ⟨h.inputs,h.length,h.span,h.out,h.center⟩

theorem base : FirstBase (sliceOf s g h.facing.response.monotone h.lt c) :=
    ⟨h.range,h.gap,h.charge,checks h.facing h.lt h.tall h.jump ⟨h.bounds.2.1,h.bounds.2.2.1⟩
        (by simp)⟩

theorem initial (f : IncidentCells) (z : FirstProjection) :
        FirstRough (sliceOf s g h.facing.response.monotone h.lt c) := by
    have u := h.facing.response
    have t : Incoming s a b c 0.12 := by
        refine ⟨h.lt,u.monotone,h.fixed,by norm_num,fun x e => ?_⟩
        exact h.tight f ⟨e.1.le,e.2.le⟩ ⟨u.monotone.rightLim_le e.1,u.monotone.le_leftLim e.2⟩
            (u x)
    have j := t.moments (by norm_num) (by norm_num) (by norm_num) (z.coarse _ _ _ h.range)
    refine ⟨h.base,h.bounds.1,h.bounds.2.2.2,j.1,j.2,?_⟩
    rw [price_eq h.facing]
    simpa only [sliceOf,show (1:ℝ)-0.12 = 0.88 by norm_num] using h.wall f

end FirstCross

end

end Witsenhausen.Anchor
