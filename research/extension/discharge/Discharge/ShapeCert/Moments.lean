import Discharge.ShapeCert.Replay
import AnchorCalParts

/-! Endpoint primitives for the score comparison. A rank bin needs two
Gaussian first moments, and the whole interval needs one second moment.
The terminal cone is a truncated quadratic on an interval of fixed length. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Set Shape MeasureTheory

noncomputable section

def binMean (a b : ℝ) (i : Bin) :=
    (Cal.L (Shape.Q a b (rankMesh.r i)) - Cal.L (Shape.Q a b (rankMesh.l i))) /
        (mass a b * rankMesh.m.w i)

theorem bin_mean_eq {a b : ℝ} (h : a < b) :
        rankMesh.avg (Shape.Q a b) = binMean a b := by
    funext i
    obtain ⟨hl, hlt, hr⟩ := rankMesh.inside i
    have u := Cal.moment_smooth h
    have m : 0 < mass a b := source_Ioo h
    rw [binMean, eq_div_iff (mul_pos m (rankMesh.m.pos i)).ne', mul_comm,
        mul_assoc, Mesh.mass_avg, Mesh.bin, uniform,
        Measure.restrict_restrict_of_subset (Ioc_subset_Ioc hl hr), ← integral_const_mul,
        ← intervalIntegral.integral_of_le hlt.le]
    exact intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hlt.le u.cont.continuousOn
        (fun t ht => u.rate t ⟨hl.trans_lt ht.1, ht.2.trans_le hr⟩)
        (u.slope.intervalIntegrable _ _)

def rankCost (l r : Side Bin) (a b : ℝ) :=
    let m := mass a b
    let p := l.mean + r.mean
    let u := binMean a b
    let residual := (Cal.J b - Cal.J a) / m - ∑ i, rankMesh.m.w i * u i ^ 2
    p * ((Cal.L b - Cal.L a) / m) - 25 * p ^ 2 / (4 * m) +
        m * (centeredCost rankMesh.m l r u + residualRate * residual)

theorem rankCost_eq (l r : Side Bin) {a b : ℝ} (h : a < b) :
        rankCost l r a b = unary rankMesh l r a b := by
    have p : mass a b ≠ 0 := (source_Ioo h).ne'
    unfold rankCost unary
    dsimp only
    rw [← bin_mean_eq h, ← Cal.first_moment h, ← Cal.second_moment h,
        mul_div_cancel_left₀ _ p, mul_div_cancel_left₀ _ p,
        Mesh.mean _ (Q_profile h).int, Mesh.residual]
    rfl

def radius := Real.sqrt (25 * 0.36672788)

def tail (x : ℝ) := Cal.toll x (x + radius) (x + radius) 0

private theorem radius_nn : 0 ≤ radius := Real.sqrt_nonneg _

private theorem tail_integral (x : ℝ) :
        tail x = ∫ t in (0 : ℝ)..radius, (t - radius) ^ 2 / 25 * sourcePDF (x + t) := by
    rw [tail, Cal.toll_integral]
    have ht := intervalIntegral.integral_comp_add_right (a := (0 : ℝ)) (b := radius)
        (fun t => ((t - (x + radius)) ^ 2 / 25 + 0) * sourcePDF t) x
    rw [zero_add, add_comm radius x] at ht
    rw [← ht]
    apply intervalIntegral.integral_congr
    intro t _
    dsimp only
    rw [add_comm t x, add_sub_add_left_eq_sub, add_zero]

theorem tail_anti {x y : ℝ} (hx : 0 ≤ x) (h : x ≤ y) : tail y ≤ tail x := by
    rw [tail_integral, tail_integral]
    have cont (a : ℝ) : Continuous fun t => (t - radius) ^ 2 / 25 * sourcePDF (a + t) :=
        (by fun_prop : Continuous fun t : ℝ => (t - radius) ^ 2 / 25).mul
            (sourcePDF_cont.comp (continuous_const.add continuous_id))
    apply intervalIntegral.integral_mono_on radius_nn ((cont y).intervalIntegrable _ _)
        ((cont x).intervalIntegrable _ _)
    intro t ht
    exact mul_le_mul_of_nonneg_left
        (sourcePDF_mono (add_nonneg hx ht.1) (add_le_add_right h t)) (by positivity)

theorem right_cone (x : ℝ) :
        (∫ t in Ioi x, cone x 0.36672788 t ∂source) = tail x := by
    let f := fun t => ((t - (x + radius)) ^ 2 / 25 + 0) * sourcePDF t
    have e : EqOn (fun t => sourcePDF t * cone x 0.36672788 t)
            ((Ioc x (x + radius)).indicator f) (Ioi x) := by
        intro t ht
        change x < t at ht
        dsimp only
        rw [cone, abs_of_pos (sub_pos.mpr ht)]
        change sourcePDF t * ((max 0 (radius - (t - x))) ^ 2 / 25) =
            (Ioc x (x + radius)).indicator f t
        by_cases he : t ≤ x + radius
        · rw [indicator_of_mem (show t ∈ Ioc x (x + radius) from ⟨ht, he⟩),
              max_eq_right (by linarith)]
          unfold f
          ring
        rw [indicator_of_notMem (show t ∉ Ioc x (x + radius) from fun u => he u.2),
            max_eq_left (by linarith)]
        ring
    rw [source_integral measurableSet_Ioi, setIntegral_congr_fun measurableSet_Ioi e,
        setIntegral_indicator measurableSet_Ioc, inter_eq_right.mpr (fun _ u => u.1),
        tail, Cal.toll_integral, intervalIntegral.integral_of_le (le_add_of_nonneg_right radius_nn)]

theorem left_cone (x : ℝ) :
        (∫ t in Iio x, cone x 0.36672788 t ∂source) = tail (-x) := by
    let f := fun t => ((t - (x - radius)) ^ 2 / 25 + 0) * sourcePDF t
    have e : EqOn (fun t => sourcePDF t * cone x 0.36672788 t)
            ((Ioo (x - radius) x).indicator f) (Iio x) := by
        intro t ht
        change t < x at ht
        dsimp only
        rw [cone, abs_of_neg (sub_neg.mpr ht)]
        change sourcePDF t * ((max 0 (radius - -(t - x))) ^ 2 / 25) =
            (Ioo (x - radius) x).indicator f t
        by_cases he : x - radius < t
        · rw [indicator_of_mem (show t ∈ Ioo (x - radius) x from ⟨he, ht⟩),
              max_eq_right (by linarith)]
          unfold f
          ring
        rw [indicator_of_notMem (show t ∉ Ioo (x - radius) x from fun u => he u.1),
            max_eq_left (by linarith)]
        ring
    rw [source_integral measurableSet_Iio, setIntegral_congr_fun measurableSet_Iio e,
        setIntegral_indicator measurableSet_Ioo, inter_eq_right.mpr (fun _ u => u.2),
        Measure.restrict_congr_set Ioo_ae_eq_Ioc,
        ← intervalIntegral.integral_of_le (sub_le_self x radius_nn), tail_integral]
    have ht := intervalIntegral.integral_comp_sub_left (a := (0 : ℝ)) (b := radius) f x
    rw [sub_zero] at ht
    rw [← ht]
    apply intervalIntegral.integral_congr
    intro t _
    dsimp only [f]
    rw [show -x + t = -(x - t) by ring, sourcePDF_exp (-(x - t)), neg_sq, ← sourcePDF_exp]
    ring

private theorem terminal_positive {g k a b} (h : Domain g k true a b) : 0 ≤ b := by
    have u := h.limits
    have e := h.stop
    cases k <;> simp only [ends, bounds] at u e <;> try contradiction
    · linarith only [u.2.1.1]
    split at u <;> linarith only [u.2.1.1]

private theorem step_divides (g : Pass) (t : Tag) :
        t.dx g ∣ (-258048 : ℤ) ∧ t.dy g ∣ (258048 : ℤ) := by
    rcases t with ⟨k, l, e⟩
    cases g <;> cases k <;> cases l <;> decide +revert

private theorem fixed_end {n z : ℤ} (hn : 0 < n) (hd : n ∣ z)
        {x : ℝ} (hx : x * 8192 = (z : ℝ)) (i : Bool) : (Draw.grid n x).tick i = z := by
    obtain ⟨q, hq⟩ := hd
    rw [hq, mul_comm n q] at hx ⊢
    exact Draw.fixed hn q (by simpa only [Int.cast_mul] using hx) i

def allowance (g : Pass) (active : Bool) (i n : ℤ) :=
    if active = true ∧ ¬(extended g = true ∧ i = 258048) then tail (coord (i + n)) else 0

theorem left_allowance {g t a b} (ha : Tag.admits t g a b) (i : Bool) :
        allowance g t.atLeft (-((t.X g a).tick i)) (t.dx g) ≤ leftBonus g t a := by
    by_cases h : t.atLeft = true
    · have ⟨hn, he⟩ := Bool.and_eq_true _ _ |>.mp h
      have hp : 0 ≤ -a := by
          rw [Tag.admits, if_pos hn, he] at ha
          exact terminal_positive ha
      have p := (t.regular g).1
      have hu : -a ≤ coord (-((t.X g a).tick i) + t.dx g) := by
          have hu := (abs_le.mp (Draw.near p a i)).1
          rw [coord, le_div_iff₀ (by norm_num), Int.cast_add, Int.cast_neg, Tag.X]
          linarith
      have hc : extended g = true ∧ a = -31.5 → extended g = true ∧
              -((t.X g a).tick i) = 258048 := by
          rintro ⟨e, rfl⟩
          rw [Tag.X, fixed_end p (step_divides g t).1 (by norm_num)]
          exact ⟨e, by norm_num⟩
      simp only [allowance, leftBonus, h, true_and]
      split_ifs with hh
      · exact le_rfl
      · exact integral_nonneg fun _ => div_nonneg (sq_nonneg _) (by norm_num)
      · exact (hh (hc (by assumption))).elim
      rw [left_cone]
      exact tail_anti hp hu
    simp [allowance, leftBonus, h]

theorem right_allowance {g t a b} (ha : Tag.admits t g a b) (j : Bool) :
        allowance g t.atRight ((t.Y g b).tick j) (t.dy g) ≤ rightBonus g t b := by
    by_cases h : t.atRight = true
    · have ⟨hn, he⟩ := Bool.and_eq_true _ _ |>.mp h
      have hp : 0 ≤ b := by
          rw [Tag.admits, if_neg (by simp_all), he] at ha
          exact terminal_positive ha
      have p := (t.regular g).2.2.1
      have hu : b ≤ coord ((t.Y g b).tick j + t.dy g) := by
          have hu := (abs_le.mp (Draw.near p b j)).2
          rw [coord, le_div_iff₀ (by norm_num), Int.cast_add, Tag.Y]
          linarith
      have hc : extended g = true ∧ b = 31.5 → extended g = true ∧
              (t.Y g b).tick j = 258048 := by
          rintro ⟨e, rfl⟩
          exact ⟨e, fixed_end p (step_divides g t).2 (by norm_num) j⟩
      simp only [allowance, rightBonus, h, true_and]
      split_ifs with hh
      · exact le_rfl
      · exact integral_nonneg fun _ => div_nonneg (sq_nonneg _) (by norm_num)
      · exact (hh (hc (by assumption))).elim
      rw [right_cone]
      exact tail_anti hp hu
    simp [allowance, rightBonus, h]

namespace Inputs

def lowerIncome (D : Inputs) (g : Pass) (x : Node) :=
    let l := if x.1.atLeft then terminal Bin else (D.prices g x.2.1).bid.incoming
    let r := if x.1.atRight then terminal Bin else (D.prices g x.2.2).bid.outgoing
    rankCost l r (coord x.2.1) (coord x.2.2) - x.1.due g x.2.1 x.2.2 +
        allowance g x.1.atLeft (-x.2.1) (x.1.dx g) + allowance g x.1.atRight x.2.2 (x.1.dy g)

theorem lowerIncome_le (D : Inputs) {g x a b} (h : Corner g x a b) :
        D.lowerIncome g x ≤ D.income g x a b := by
    rcases x with ⟨t, i, j⟩
    obtain ⟨ha, ⟨p, hp⟩, ⟨q, hq⟩⟩ := h
    dsimp only at hp hq
    subst i j
    have hlt : coord ((t.X g a).tick p) < coord ((t.Y g b).tick q) := Tag.sorted ha p q
    simp only [lowerIncome, income, net, rankCost_eq _ _ hlt]
    exact add_le_add (add_le_add le_rfl (left_allowance ha p)) (right_allowance ha q)

end Inputs
end
end Witsenhausen.Anchor.Discharge.ShapeCert
