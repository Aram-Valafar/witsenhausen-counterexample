import AnchorCalRefit

/-! Mass-weighted support of the charge on one edge. A single-band
debit is included once per incidence and the extreme half terms are added
back at the two ends. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

def exposure (a u d : ℝ → ℝ) := Rbar a d + 2*cross u (G a d)
def pay (a u d : ℝ → ℝ) :=
    exposure a u d - exposure a u (solo a)/2 + 0.25*variance u
def capPay (a u : ℝ → ℝ) := exposure a u (solo a)/2 + 0.25*variance u

variable {a b x y : ℝ → ℝ} {m n l r u v l' r' u' v' : ℝ} {last : Bool}

theorem single_support (h : Arc a l r) (i : Arc x l' r') (p : 0 < m)
        (e : r-l ≤ 0.412) (w : r'-l' ≤ 0.412) :
        m*capPay a (x-a) ≤ (i.law p).D/2 := by
    have z := h.single i p e w
    rw [h.single_D,h.solo_eq,work_eq _ _ h.solo_mod] at z
    unfold capPay exposure
    linarith only [z]

theorem pair_support (cells : Cells)
        (h : Arc a l r) (k : Arc b u v) (i : Arc x l' r') (j : Arc y u' v')
        (p : 0 < m) (q : 0 < n) (e : Range last m n l r u v)
        (w : Range last m n l' r' u' v') :
        m*pay a (x-a) (fit m n a b) + n*pay b (y-b) (fit m n a b) ≤
            (i.law p).C (j.law q) := by
    have z := Arc.pair cells h k i j p q e w
    have d := h.fit_mod k p q
    rw [Cloud.C,h.joint_D k p q,h.single_D,k.single_D,pairWork,h.fit_eq,
        h.solo_eq,k.solo_eq,work_eq _ _ d,work_eq _ _ d,work_eq _ _ h.solo_mod,
        work_eq _ _ k.solo_mod] at z
    unfold pay exposure joint at *
    linarith only [z]

def Oriented (rev last : Bool) (m n l r u v : ℝ) :=
    if rev then Range last n m u v l r else Range last m n l r u v

theorem fit_comm (m n : ℝ) (a b : ℝ → ℝ) : fit n m b a = fit m n a b := by
    ext y
    rw [fit,fit,add_comm,add_comm (n*den b y)]

theorem pair_oriented (cells : Cells) {rev : Bool}
        (h : Arc a l r) (k : Arc b u v) (i : Arc x l' r') (j : Arc y u' v')
        (p : 0 < m) (q : 0 < n) (e : Oriented rev last m n l r u v)
        (w : Oriented rev last m n l' r' u' v') :
        m*pay a (x-a) (fit m n a b) + n*pay b (y-b) (fit m n a b) ≤
            (i.law p).C (j.law q) := by
    cases rev
    · exact pair_support (last := last) cells h k i j p q e w
    have z := pair_support (last := last) cells k h j i q p e w
    rw [fit_comm,add_comm,Cloud.C,Cloud.merge_comm] at z
    rw [Cloud.C]
    linarith only [z]

theorem push (h : Arc a l r) (i : Arc x l' r') {d : ℝ → ℝ} (p : Moderate d) (c : ℝ) :
        pay (shift a c) (x-shift a c) d =
        Rbar (shift a c) d - 2*c*avg (G (shift a c) d) +
            2*cross (x-a) (G (shift a c) d) - exposure a (x-a) (solo a)/2 +
            0.25*variance (x-a) := by
    have s : Small (x-a) := i.small.sub h.small
    have v : variance (x-shift a c) = variance (x-a) := by
        convert variance_add s (-c) using 2
        ext t
        simp only [Pi.sub_apply,shift]
        ring
    have t : x-shift a c = fun t => (x-a) t-c := by
        ext t
        simp only [Pi.sub_apply,shift]
        ring
    unfold pay exposure
    rw [v,h.same_risk,h.same_slope,t,cross_shift s (small_G (h.shifted c).small p),
        cross_shift s (small_G h.small h.solo_mod),h.no_drift]
    ring

end Cal

end

end Witsenhausen.Anchor
