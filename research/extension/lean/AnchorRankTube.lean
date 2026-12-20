import AnchorRankSlope
import AnchorTerminalChord

/-! A scalar test on a pair of cut intervals suffices to convert the
retained profile payment into strict uniform error at equal rank. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

def Tube (I : Interval) (gap width : ℝ) : Prop :=
    ∃ L d b : ℝ, 0 < L ∧ d ∈ Icc (0:ℝ) L ∧ 0 ≤ b ∧ d+b ≤ width ∧
        gap ≤ I.m*(0.0019*b^2) ∧ gap ≤ I.m*(0.0399*(d^3/(3*L))) ∧
        ∀ t ∈ Ioo (0:ℝ) 1, 0.05*speed I.c I.e t ≤ L ∧ 0.05*speed I.P.a I.P.b t ≤ L

variable {n : ℕ} {P : Board n} {l r : Vec (n+1)} {s : ℝ → ℝ}
    {E gap width x y : ℝ} {I : Interval} {i : Fin (n+1)}

def Interval.energy (I : Interval) (s : ℝ → ℝ) :=
    I.m*(0.0019*avg (I.diff s)^2 + 0.0399*variance (I.diff s))

theorem Board.Live.payment (h : P.Live s l r) (p : P.Plan E)
        (g : P.profileCost s < gap) (i : Fin (n+1)) :
        (P.tile i).energy s < gap := by
    rw [Interval.energy,← Board.profile_eq]
    exact (h.single p i).trans_lt g

theorem Tube.error (t : Tube I gap width)
        (h : Ramp s I.c I.e 0.05) (k : I.P.Test) (v : Small (I.diff s))
        (g : I.energy s < gap) (x : ℝ) (u : x ∈ Icc (0:ℝ) 1) :
        |I.closure s x-I.P.signal x| < width := by
    obtain ⟨L,d,b,m,q,f,c,o,y,z⟩ := t
    have a : 0 < I.m := source_Ioo h.order
    have j := variance_pos v
    unfold Interval.energy at g
    have w : |avg (I.diff s)| < b := by
        apply abs_lt.mpr
        apply abs_lt_of_sq_lt_sq' _ f
        have e := (mul_lt_mul_iff_right₀ a).mp (g.trans_le o)
        linarith only [e,j]
    have l : variance (I.diff s) < d^3/(3*L) := by
        have e := (mul_lt_mul_iff_right₀ a).mp (g.trans_le y)
        linarith only [e,sq_nonneg (avg (I.diff s))]
    have p₀ : Rise I.P.signal L := k.smooth.rise fun r hr =>
        ⟨(k.slope r).1,(k.slope r).2.trans (z r hr).2⟩
    have p₁ : Rise (I.closure s) L := actual_rise h (fun r hr => (z r hr).1)
    have e : |I.closure s x-I.P.signal x-avg (I.diff s)| < d := by
        refine cone_variance v m q u ?_ l
        intro r hr
        have i := p₁.difference p₀ u (Ioo_subset_Icc_self hr)
        simpa only [Interval.closure,interior_value s (Q_interior h.order hr),
            Interval.diff,Interval.signal,Pi.sub_apply] using i
    linarith only [e,w,c,abs_sub_abs_le_abs_sub (I.closure s x-I.P.signal x) (avg (I.diff s))]

theorem rank_at {a b : ℝ} (h : a < b) (u : x ∈ Icc a b) :
        rank a b x ∈ Icc (0:ℝ) 1 ∧ Q a b (rank a b x) = x := by
    have t : 0 < survival a - survival b := by rw [← mass_tail h.le]; exact source_Ioo h
    have z : rank a b x ∈ Icc (0:ℝ) 1 :=
        ⟨div_nonneg (sub_nonneg.mpr (survival_mono u.1)) t.le,
            (div_le_one t).mpr (sub_le_sub_left (survival_mono u.2) _)⟩
    refine ⟨z,F_strict.injective ?_⟩
    rw [Q_prob h,clip_id z,mass_tail h.le,rank,div_mul_cancel₀ _ t.ne',F_tail,F_tail]
    ring

theorem Tube.traces (t : Tube I gap width)
        (h : Ramp s I.c I.e 0.05) (k : I.P.Test) (v : Small (I.diff s))
        (g : I.energy s < gap) (a : x ∈ Icc I.c I.e) (b : y ∈ Icc I.P.a I.P.b)
        (e : rank I.c I.e x = rank I.P.a I.P.b y) :
        |insideValue s I.c I.e x-I.P.physical y| < width := by
    obtain ⟨r,d⟩ := rank_at h.order a
    have p := t.error h k v g _ r
    rw [Interval.closure,d,Curve.signal,e,(rank_at k.ordered b).2] at p
    exact p

end Cal

end

end Witsenhausen.Anchor
