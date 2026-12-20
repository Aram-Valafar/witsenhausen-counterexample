import AnchorStripDebit

/-! Comparison for short, intermediate and long distances with one common
discount. Contractions are applied in opposite orders at the two mass ratios. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor

open Parameters

noncomputable section

namespace StripPrice

open Cloud Cal

structure Contractions : Prop where
    left : Binary.Check Binary.earlier
    right : Binary.Check Binary.reflected

def nominal (H d R : ℝ) := fraction H*((d+reference-mean H)^2/25 + R)

def allowance (dx t c : ℝ) := debit dx t + 0.4*|reference-c|

theorem variance_nn (H : ℝ) : 0 ≤ variance H :=
    div_nonneg (integral_nonneg fun _ => sq_nonneg _) (source_Ioo (ordered H)).le

namespace Pair

variable {s g : ℝ → ℝ} {H l M d t v : ℝ} {A : Cloud} (j : Pair s g H l A)

theorem compare {R : ℝ} (h : v ∈ Icc (0:ℝ) 1) (r : 0 ≤ R) (d t : ℝ)
        (k : v ≤ nominal H j.distance R)
        (p : survival H * (fraction H * ((j.fresh.center-mean H)^2/25 + discount d t * R)) ≤
            fringe s g H A) :
        survival H*v ≤ fringe s g H A + survival H*allowance d t A.center := by
    have q := adjust (Ioo_subset_Icc_self (fraction_bounds H)) h r k d t (j.fresh.center-mean H)
    rw [show j.distance+reference-mean H-(j.fresh.center-mean H) =
        reference-A.center by unfold distance; ring] at q
    unfold allowance
    linarith only [p,mul_le_mul_of_nonneg_left q (survival_pos H).le]

theorem near (z : Past.AtomCells) (m : M ∈ Icc (30000:ℝ) 7000000)
        (e : discount d t * M ≤ A.mass/survival H)
        (h : v ∈ Icc (0:ℝ) 1) (k : v ≤ nominal H j.distance (Binary.short 0.412 M j.distance)) :
        survival H*v ≤ fringe s g H A + survival H*allowance d t A.center := by
    have p : 0 < M := by linarith only [m.1]
    have u := discount_bounds d t
    have b := j.distance_ge
    have w := Binary.short_bound j.prior p j.width
        (show 0.412 ≤ j.distance by linarith only [b]) (by linarith only [b])
        (threshold_nn p m.2 b)
    have i := short_cost z j.prior j.bounds (survival_pos H) j.ready
    apply j.compare h (by unfold Binary.short; positivity) d t k
    apply j.alone
    exact (mul_le_mul_of_nonneg_left w u.1).trans
        ((Binary.discount A p.le u.1 u.2 e _).trans i)

theorem fits (m : M ∈ Icc (30000:ℝ) 7000000) (b : j.distance ∈ Icc (7.55:ℝ) 10) :
        Binary.Fits Binary.earlier M l (leftLim s H) j.fresh.center j.fresh.center := by
    have a := j.prior.center
    unfold distance at b
    refine ⟨m,j.width,?_,?_,?_⟩ <;> simp only [Binary.earlier] <;>
        linarith only [b.1,b.2,a.1,a.2,j.width]

theorem reversed (m : A.mass/survival H ∈ Icc (30000:ℝ) 7000000)
        (b : j.distance ∈ Icc (7.55:ℝ) 10) :
        Binary.Fits Binary.reflected (survival H/A.mass) (-leftLim s (H+5.2))
            (-rightLim s H) (-leftLim s H) (-l) := by
    have a := j.prior.center
    have w := j.ramp.width
    have q := j.bounds.center
    unfold distance at b
    refine ⟨?_,?_,?_,?_,?_⟩
    · rw [← one_div_div]
      exact ⟨one_div_le_one_div_of_le (lt_of_lt_of_le (by norm_num) m.1) m.2,
          one_div_le_one_div_of_le (by norm_num) m.1⟩
    all_goals
        simp only [Binary.reflected]
        linarith only [w,b.1,b.2,a.1,a.2,q.1,j.width,j.drift]

theorem intermediate (z : Contractions) (m : M ∈ Icc (30000:ℝ) 7000000)
        (n : A.mass/survival H ∈ Icc (30000:ℝ) 7000000)
        (e : discount d t * M ≤ A.mass/survival H)
        (b : j.distance ∈ Icc (7.55:ℝ) 10) (h : v ∈ Icc (0:ℝ) 1)
        (k : v ≤ nominal H j.distance (Binary.Q M j.distance + 0.03845*variance H)) :
        survival H*v ≤ fringe s g H A + survival H*allowance d t A.center := by
    have p : 0 < M := by linarith only [m.1]
    have u := discount_bounds d t
    have f := Binary.contract j.prior z.left p (j.fits m b)
    have y := (mul_le_mul_of_nonneg_left f u.1).trans
        (Binary.discount A p.le u.1 u.2 e _)
    have q := survival_pos H
    have w := long_cost z.right j.prior j.bounds q (j.reversed n b)
    have a := restore q j.bounds (by linarith only [j.ramp.width]) (small j.ramp j.start)
    have g : 0 ≤ Binary.Q M j.distance := by
        rw [← sub_zero j.distance,← Binary.atomic p 0]
        exact Binary.B_nn _ p.le _
    have r : 0 ≤ 0.03845*variance H := mul_nonneg (by norm_num) (variance_nn H)
    apply j.compare h (add_nonneg g r) d t k
    have i := j.pay (R := discount d t * Binary.Q M j.distance) centered (by
        unfold distance
        linarith only [a,w,y])
    refine le_trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left ?_
        (fraction_bounds H).1.le) q.le) i
    linarith only [mul_le_of_le_one_left r u.2]

theorem distant (h : v ∈ Icc (0:ℝ) 1) (d t : ℝ) (k : v ≤ nominal H j.distance 0) :
        survival H*v ≤ fringe s g H A + survival H*allowance d t A.center := by
    apply j.compare h le_rfl d t k
    rw [mul_zero]
    exact j.alone (increment_nn j.prior j.bounds _)

end Pair
end StripPrice

end

end Witsenhausen.Anchor
