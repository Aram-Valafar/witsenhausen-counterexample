import AnchorFixed

/-! Centered Lipschitz control at every rank. Splitting at the vertex
and translating the decreasing half-cone shows that placing it at an
endpoint gives the smallest possible integrated square. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace Cal

open Shape

variable {L d t : ℝ}

def cone (L d x : ℝ) := (max (d-L*x) 0)^2

theorem cone_decreasing (p : 0 ≤ L) (d : ℝ) : Antitone (cone L d) := by
    intro x y h
    exact pow_le_pow_left₀ (le_max_right _ _)
        (max_le_max (sub_le_sub_left (mul_le_mul_of_nonneg_left h p) _) le_rfl) 2

theorem cone_integral (p : 0 < L) (h : d ∈ Icc (0:ℝ) L) :
        d^3/(3*L) ≤ ∫ x in (0:ℝ)..1, cone L d x := by
    have q := div_nonneg h.1 p.le
    refine le_trans ?_ (intervalIntegral.integral_mono_interval le_rfl q ((div_le_one p).mpr h.2)
        (.of_forall (fun _ => sq_nonneg _)) ((show Continuous (cone L d)
            by unfold cone; fun_prop).intervalIntegrable _ _))
    let f (x : ℝ) := -((d-L*x)^3)/(3*L)
    have e (x : ℝ) (u : x ∈ uIcc (0:ℝ) (d/L)) : HasDerivAt f (cone L d x) x := by
        rw [uIcc_of_le q] at u
        have v := (le_div_iff₀ p).mp u.2
        rw [cone,max_eq_left (by linarith)]
        apply ((((((hasDerivAt_id' x).const_mul L).const_sub d).pow 3).neg).div_const
            (3*L)).congr_deriv
        field_simp
        ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt e
        ((show Continuous (cone L d) by unfold cone; fun_prop).intervalIntegrable _ _)]
    simp [f,mul_div_cancel₀ _ p.ne',neg_div]

theorem cone_bound (p : 0 < L) (h : d ∈ Icc (0:ℝ) L) (k : t ∈ Icc (0:ℝ) 1) :
        d^3/(3*L) ≤ avg (fun x => cone L d |x-t|) := by
    have m : Continuous (cone L d) := by unfold cone; fun_prop
    have n : Continuous (fun x => cone L d |x-t|) := by fun_prop
    have a : (∫ x in (0:ℝ)..t, cone L d (t-x)) ≤
            ∫ x in (0:ℝ)..t, cone L d |x-t| := by
        refine intervalIntegral.integral_mono_on k.1
            ((show Continuous (fun x => cone L d (t-x)) by fun_prop).intervalIntegrable _ _)
            (n.intervalIntegrable _ _) (fun x hx => ?_)
        rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr hx.2)]
    rw [intervalIntegral.integral_comp_sub_left,sub_self,sub_zero] at a
    have b : (∫ x in t..1, cone L d x) ≤ ∫ x in t..1, cone L d |x-t| := by
        refine intervalIntegral.integral_mono_on k.2 (m.intervalIntegrable _ _)
            (n.intervalIntegrable _ _) (fun x hx => ?_)
        rw [abs_of_nonneg (sub_nonneg.mpr hx.1)]
        exact cone_decreasing p.le d (sub_le_self _ k.1)
    rw [avg,uniform,← intervalIntegral.integral_of_le zero_le_one,
        ← intervalIntegral.integral_add_adjacent_intervals (n.intervalIntegrable 0 t)
            (n.intervalIntegrable t 1)]
    have w := cone_integral p h
    rw [← intervalIntegral.integral_add_adjacent_intervals (m.intervalIntegrable 0 t)
        (m.intervalIntegrable t 1)] at w
    exact w.trans (add_le_add a b)

theorem cone_variance {u : ℝ → ℝ} {x : ℝ} (v : Small u)
        (p : 0 < L) (h : d ∈ Icc (0:ℝ) L) (k : t ∈ Icc (0:ℝ) 1)
        (w : ∀ r ∈ Ioo (0:ℝ) 1, |x-u r| ≤ L*|r-t|)
        (b : variance u < d^3/(3*L)) : |x-avg u| < d := by
    by_contra! q
    have m := (small_cont (show Continuous (fun r => cone L d |r-t|) by
        unfold cone; fun_prop)).int
    have y := v.sub (small_const (avg u))
    have o : avg (fun r => (u r-avg u)^2) = variance u := by
        simpa [avg,variance_eq v] using Moments.square v.lp (avg u)
    refine b.not_ge (le_trans (cone_bound p h k) ?_)
    rw [← o]
    apply integral_mono_ae m (y.pow 2).int
    filter_upwards [uniform_ae] with r hr
    apply (pow_le_pow_left₀ (le_max_right _ _) (b := |u r-avg u|) _ 2).trans
    · rw [sq_abs]
    refine max_le ?_ (abs_nonneg _)
    linarith only [q,w r hr,abs_sub_le x (u r) (avg u)]

end Cal

end

end Witsenhausen.Anchor
