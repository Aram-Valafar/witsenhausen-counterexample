import Discharge.ShapeCert.Trials.GridAll
import Discharge.ShapeCert.Trials.Supports
import Discharge.ShapeCert.Trials.QuoteBound

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Gauss

open Shape Cal Set

/-- Coordinates in units of 1/(8192d), with a single step from the
preceding tabulated point. The fine denominator allows comparisons
at the algebraic cutoff of the exterior cone. -/
def lookup (d n : ℕ) : Row :=
    let i := n / (16 * d)
    nextRow (8192 * d) (16 * i * d) (n % (16 * d)) (gridRow i)

theorem lookup_ok {d n : ℕ} (hd : 0 < d) (hn : n ≤ 294912 * d) :
        (lookup d n).Contains ((n : ℝ) / (8192 * d)) := by
    let i := n / (16 * d)
    have e : 16 * i * d + n % (16 * d) = n := by
        rw [Nat.mul_right_comm, Nat.div_add_mod]
    have u : n % (16 * d) < 16 * d := Nat.mod_lt _ (by positivity)
    have h : i ≤ 18432 := by
        apply Nat.le_of_mul_le_mul_right _ hd
        rw [Nat.mul_assoc] at e
        omega
    have p : (gridRow i).Contains (((16 * i * d : ℕ) : ℝ) / ↑(8192 * d : ℕ)) := by
        convert grid_ok h using 1
        push_cast
        field_simp
    have v := next_ok (h := n % (16 * d)) (by positivity : 0 < 8192 * d)
        (by omega) (by rw [e]; omega) p
    rw [e, Nat.cast_mul (m := 8192), Nat.cast_ofNat] at v
    exact v

def Row.reflect (r : Row) : Row := ⟨r.fl, r.fh, unit - r.ph, unit - r.pl⟩

private theorem reflect_prob (x : ℝ) : F (-x) = 1 - F x := by
    have u := intervalIntegral.integral_comp_neg (a := (0 : ℝ)) (b := x) sourcePDF
    have p : (fun t => sourcePDF (-t)) = sourcePDF := by
        funext t
        rw [sourcePDF_exp (-t), sourcePDF_exp t, neg_sq]
    rw [p, neg_zero, prob_integral, prob_integral] at u
    have z : F 0 = 1 / 2 := by
        rw [F_tail, survival_eq, zero_div, Discharge.Q_zero]
        norm_num
    linarith only [u, z]

theorem Row.Contains.reflect {r : Row} {x : ℝ} (h : r.Contains x) :
        r.reflect.Contains (-x) := by
    have f : sourcePDF (-x) = sourcePDF x := by
        rw [sourcePDF_exp (-x), sourcePDF_exp x, neg_sq]
    simp only [Row.Contains, Row.reflect, f, reflect_prob]
    refine ⟨h.1, ?_, ?_⟩
    · rcases le_total r.ph unit with a | a
      · rw [Nat.cast_sub a]
        linarith only [h.2.2]
      rw [Nat.sub_eq_zero_of_le a, Nat.cast_zero, ← reflect_prob]
      exact mul_nonneg MeasureTheory.measureReal_nonneg (Nat.cast_nonneg _)
    have v : F x ≤ 1 := by
        rw [F_tail]
        exact sub_le_self _ MeasureTheory.measureReal_nonneg
    have w : (r.pl : ℝ) ≤ unit := h.2.1.trans
        (mul_le_of_le_one_left (Nat.cast_nonneg _) v)
    rw [Nat.cast_sub (by exact_mod_cast w : r.pl ≤ unit)]
    linarith only [h.2.1]

def atTick (i : ℤ) :=
    let r := lookup 1 i.natAbs
    if i < 0 then r.reflect else r

theorem atTick_ok (i : ℤ) (hi : i.natAbs ≤ 294912) : (atTick i).Contains (coord i) := by
    have e := lookup_ok (by decide : 0 < 1) (n := i.natAbs) (by omega)
    simp only [Nat.cast_one, mul_one] at e
    unfold atTick coord
    split
    · have q : (i : ℝ) = -↑i.natAbs := by exact_mod_cast (by omega : i = -(i.natAbs : ℤ))
      rw [q, neg_div]
      exact e.reflect
    have q : (i : ℝ) = ↑i.natAbs := by
        have t := congrArg (fun z : ℤ => (z : ℝ)) (by omega : i = (i.natAbs : ℤ))
        simpa using t
    rw [q]
    exact e

end Witsenhausen.Anchor.Discharge.ShapeCert.Gauss


namespace Witsenhausen.Anchor.Discharge.ShapeCert

open Shape Set

noncomputable section

/-- Tighten a lower boundary demand at a fixed mass. -/
theorem Vertex.reduce {P : Set Vertex} {m x y : ℝ}
        (p : Vertex.Covers P ⟨m, y⟩) (h : x ≤ y) : Vertex.Covers P ⟨m, x⟩ := by
    intro u hu
    obtain ⟨w, hw, b⟩ := p u hu
    exact ⟨w, hw, (sub_le_sub h le_rfl).trans b⟩

theorem Vertex.segment {P : Set Vertex} {w v : Vertex}
        (l : w ∈ P) (r : v ∈ P) {m c : ℝ} (pos : w.mass < v.mass)
        (h : m ∈ Icc w.mass v.mass)
        (lo : (v.mass - w.mass) * c ≤
            (v.mass - m) * w.debt + (m - w.mass) * v.debt) :
        Vertex.Covers P ⟨m, c⟩ := by
    intro u hu
    rcases le_total (w.debt - u * w.mass) (v.debt - u * v.mass) with e | e
    · refine ⟨v, r, ?_⟩
      apply le_of_mul_le_mul_left _ (sub_pos.mpr pos)
      change (v.mass - w.mass) * (c - u * m) ≤ _
      linarith only [lo, mul_le_mul_of_nonneg_left e (sub_nonneg.mpr h.2)]
    refine ⟨w, l, ?_⟩
    apply le_of_mul_le_mul_left _ (sub_pos.mpr pos)
    change (v.mass - w.mass) * (c - u * m) ≤ _
    linarith only [lo, mul_le_mul_of_nonneg_left e (sub_nonneg.mpr h.1)]

def floorUnits (x : ℝ) := ⌊x * (2 * scale)⌋

theorem to_units (x : ℝ) :
        x - units 1 ≤ units (floorUnits x) ∧ units (floorUnits x) ≤ x := by
    unfold units floorUnits
    have p : 0 < 2 * scale := by norm_num [scale]
    rw [sub_le_iff_le_add, ← add_div, le_div_iff₀ p, div_le_iff₀ p, Int.cast_one]
    exact ⟨(Int.lt_floor_add_one _).le, Int.floor_le _⟩

private theorem units_order {a b : ℤ} : units a ≤ units b ↔ a ≤ b := by
    rw [units, units, div_le_div_iff_of_pos_right (by norm_num [scale])]
    exact Int.cast_le

private theorem units_neg (i : ℤ) : units (-i) = -units i := by
    rw [units, units, Int.cast_neg, neg_div]

/-- There is no need to store a Bellman label on each band. The values
of four polygons at its mass and a lower estimate for its cost suffice.
For a terminal side use zero in the initial direction. -/
theorem band_from_prices {D : Inputs} {g : Pass} {x : Node}
        {L R : Tag → ℤ → Grade → Bool → Set Vertex} {u f b a d : ℝ}
        (cost : u ≤ D.lowerIncome g x)
        (start : f ≤ units (initial false x)) (stop : b ≤ units (initial true x))
        (left : ∀ h, (∃ y, Contact g x y h) →
            Vertex.Covers (L x.1 x.2.2 h false) ⟨Draw.weight x.2.1 x.2.2, a⟩ ∧
            Vertex.Covers (L x.1 x.2.2 h true) ⟨Draw.weight x.2.1 x.2.2, b + units 1⟩)
        (right : ∀ h, (∃ y, Contact g y x h) →
            Vertex.Covers (R x.1 x.2.1 h false) ⟨Draw.weight x.2.1 x.2.2, f⟩ ∧
            Vertex.Covers (R x.1 x.2.1 h true) ⟨Draw.weight x.2.1 x.2.2, d⟩)
        (fore : 3 * units 1 ≤ u + f + a) (rear : 2 * units 1 ≤ u + b + d)
        (total : ∀ l, l = x.1.neg ∨ x.1.layer = Layer.central → g.uses x.1.layer →
            units (2 * targetScore g x.1.layer (outX l x.2.1 x.2.2) (outY l x.2.1 x.2.2)) +
                3 * units 1 ≤ f + u + b) :
        ∃ r : Entry, r.front ≤ initial false x ∧ r.back ≤ initial true x ∧
            units r.raw ≤ D.lowerIncome g x ∧
            (∀ h, (∃ y, Contact g x y h) → ∀ rev,
                Vertex.Covers (L x.1 x.2.2 h rev) (leftDebt x r rev)) ∧
            (∀ h, (∃ y, Contact g y x h) → ∀ rev,
                Vertex.Covers (R x.1 x.2.1 h rev) (rightDebt x r rev)) ∧
            ∀ l, l = x.1.neg ∨ x.1.layer = Layer.central → g.uses x.1.layer →
                2 * targetScore g x.1.layer (outX l x.2.1 x.2.2) (outY l x.2.1 x.2.2) ≤
                    r.front + r.raw + r.back := by
    obtain ⟨fl, fh⟩ := to_units f
    obtain ⟨bl, bh⟩ := to_units b
    obtain ⟨ul, uh⟩ := to_units u
    refine ⟨⟨floorUnits u, floorUnits f, floorUnits b⟩, units_order.mp (fh.trans start),
        units_order.mp (bh.trans stop), uh.trans cost, ?_, ?_, ?_⟩
    · intro h e rev
      cases rev
      · apply Vertex.reduce (left h e).1
        change units (-floorUnits f - floorUnits u + 1) ≤ a
        rw [sub_eq_add_neg, units_add, units_add, units_neg, units_neg]
        linarith only [fore, fl, ul]
      apply Vertex.reduce (left h e).2
      rw [units_add]
      exact add_le_add bh le_rfl
    · intro h e rev
      cases rev
      · exact Vertex.reduce (right h e).1 fh
      apply Vertex.reduce (right h e).2
      change units (-floorUnits b - floorUnits u) ≤ d
      rw [sub_eq_add_neg, units_add, units_neg, units_neg]
      linarith only [rear, bl, ul]
    intro l hl hu
    apply units_order.mp
    rw [units_add, units_add]
    linarith only [total l hl hu, fl, ul, bl]

end
end Witsenhausen.Anchor.Discharge.ShapeCert


namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform

open Shape Set Frozen

noncomputable section

variable {ι : Type} [Fintype ι] [Nonempty ι]
variable {m : Weights ι} {a c : ι → ℝ} {y : ℝ}

/-- Test the unnormalized numerator residual, even at the end of the
grid. The density factor in the reverse pass absorbs the denominator. -/
def Residual (m : Weights ι) (a c : ι → ℝ) (y p : ℝ) : Prop :=
    |p| ≤ 6 ∧ |(∑ i, m.w i * density (c i) (a i) y * a i) -
        (∑ i, m.w i * density (c i) (a i) y) * p| ≤ 1e-32

omit [Nonempty ι] in
theorem residual_single (m : Weights ι) (a : ι → ℝ) (z y p : ℝ) :
        Residual m a (fun _ => z) y p ↔ |p| ≤ 6 ∧
            |forward m a a z y - forward m a 1 z y * p| ≤ 1e-32 := by
    simp only [Residual, forward_eq, Pi.one_apply, mul_one]

omit [Nonempty ι] in
theorem residual_pair (m n : Weights ι) (a b : ι → ℝ) (z w y p : ℝ) :
        Residual (m.join n) (Sum.elim a b) (Sum.elim (fun _ => z) (fun _ => w)) y p ↔
            |p| ≤ 6 ∧ |forward m a a z y + forward n b b w y -
                (forward m a 1 z y + forward n b 1 w y) * p| ≤ 1e-32 := by
    simp only [Residual, forward_eq, Weights.join, Fintype.sum_sum_type, Sum.elim_inl,
        Sum.elim_inr, Pi.one_apply, mul_one]

omit [Nonempty ι] in
private theorem residual_error {p : ℝ} (h : Close a c) (hy : |y| ≤ 22.5)
        (ok : Residual m a c y p) (i : ι) (hi : 1e-11 ≤ m.w i) :
        |density (c i) (a i) y * (prediction m a c y - p)| ≤ 1e-21 := by
    let w j := m.w j * density (c j) (a j) y
    have pos (j : ι) : 0 < w j := by
        apply mul_pos (m.pos j)
        have f := phi_pos (y - a j)
        linarith only [f, (abs_le.mp (density_error (h.grid j) (h.near j) hy)).2]
    have le : w i ≤ ∑ j, w j :=
        Finset.single_le_sum (fun j _ => (pos j).le) (Finset.mem_univ i)
    have sum := (pos i).trans_le le
    have q : |(∑ j, w j) * (prediction m a c y - p)| ≤ 1e-32 := by
        rw [mul_sub, prediction, mul_div_cancel₀ _ sum.ne']
        exact ok.2
    have t := mul_le_mul_of_nonneg_right le (abs_nonneg (prediction m a c y - p))
    rw [abs_mul, abs_of_pos sum] at q
    have v := t.trans q
    rw [← abs_of_pos (pos i), ← abs_mul] at v
    unfold w at v
    rw [mul_assoc, abs_mul, abs_of_pos (m.pos i)] at v
    apply le_of_mul_le_mul_left _ (m.pos i)
    linarith only [v, hi]

private theorem integrand_error {p : ℝ → ℝ} (h : Close a c) (hy : |y| ≤ 22.5)
        (ok : Residual m a c y (p y)) (i : ι) (hi : 1e-11 ≤ m.w i) (s : Bool) :
        |integrand s (c i) (a i) (prediction m a c) y - integrand s (c i) (a i) p y| ≤
            1e-18 := by
    let f := prediction m a c y
    let D := density (c i) (a i) y
    have b : |m.ordinate a y| ≤ 5 := by
        rw [Weights.ordinate_eq]
        exact abs_le.mpr ((m.within (x := a) (l := -5) (r := 5)
            (fun j => abs_le.mp (h.atom j))).predict y)
    have hf : |f| ≤ 6 := by
        have z := predict_error m h hy
        change |m.ordinate a y - f| ≤ _ at z
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp b, abs_le.mp z]
    have u : |f + p y - 2 * a i| ≤ 22 := by
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp hf, abs_le.mp ok.1, abs_le.mp (h.atom i)]
    have v : |y - a i| ≤ 28 := ((abs_sub _ _).trans
        (add_le_add hy (h.atom i))).trans (by norm_num)
    have e : |D * (f - p y)| ≤ 1e-21 := residual_error h hy ok i hi
    have bound : |D * (f - p y) * (f + p y - 2 * a i)| ≤ 22e-21 := by
        rw [abs_mul]
        exact (mul_le_mul e u (abs_nonneg _) (by norm_num)).trans (by norm_num)
    cases s
    · change |D * (f - a i) ^ 2 - D * (p y - a i) ^ 2| ≤ _
      rw [show D * (f - a i) ^ 2 - D * (p y - a i) ^ 2 =
          D * (f - p y) * (f + p y - 2 * a i) by ring]
      exact bound.trans (by norm_num)
    change |D * ((y - a i) * (f - a i) ^ 2 - 2 * (f - a i)) -
        D * ((y - a i) * (p y - a i) ^ 2 - 2 * (p y - a i))| ≤ _
    rw [show D * ((y - a i) * (f - a i) ^ 2 - 2 * (f - a i)) -
        D * ((y - a i) * (p y - a i) ^ 2 - 2 * (p y - a i)) =
        (y - a i) * (D * (f - p y) * (f + p y - 2 * a i)) - 2 * (D * (f - p y)) by ring]
    refine (abs_sub _ _).trans ?_
    rw [abs_mul, abs_mul 2, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    linarith only [e, mul_le_mul v bound (abs_nonneg _) (by norm_num)]

def OnGrid (n : ℕ) (P : ℝ → Prop) : Prop :=
    P 0 ∧ ∀ j : Fin n, P (site (1 / 40) j) ∧ P (-site (1 / 40) j)

private theorem grid_residual (f g : ℝ → ℝ) (n : ℕ) (hn : n ≤ 900)
        (h : OnGrid n (fun y => |y| ≤ 22.5 → |f y - g y| ≤ 1e-18)) :
        |Frozen.grid n (1 / 40) f - Frozen.grid n (1 / 40) g| ≤ 1e-16 := by
    have bound (j : Fin n) :
            |f (site (1 / 40) j) + f (-site (1 / 40) j) -
             (g (site (1 / 40) j) + g (-site (1 / 40) j))| ≤ 2e-18 := by
        have b : |site (1 / 40) j| ≤ 22.5 := by
            have u : (j.val : ℝ) ≤ 899 := by exact_mod_cast (show j.val ≤ 899 by omega)
            unfold site
            rw [abs_of_nonneg (by positivity)]
            linarith
        rw [add_sub_add_comm]
        exact (abs_add_le _ _).trans ((add_le_add ((h.2 j).1 b)
            ((h.2 j).2 (by rw [abs_neg]; exact b))).trans (by norm_num))
    rw [Frozen.grid, Frozen.grid, ← mul_sub, abs_mul, add_sub_add_comm,
        ← Finset.sum_sub_distrib]
    have x := Finset.sum_le_sum (s := Finset.univ) fun j _ => bound j
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at x
    refine (mul_le_mul_of_nonneg_left ((abs_add_le _ _).trans (add_le_add
        (h.1 (by norm_num)) ((Finset.abs_sum_le_sum_abs _ _).trans x)))
        (abs_nonneg _)).trans ?_
    have b : (n : ℝ) ≤ 900 := by exact_mod_cast hn
    rw [abs_of_pos (by norm_num : (0 : ℝ) < 1 / 40)]
    linarith only [b]

theorem near_of_residual (h : Close a c) (big : ∀ i, 1e-11 ≤ m.w i)
        {p : ℝ → ℝ} (ok : OnGrid 900 (fun y => Residual m a c y (p y)))
        {v : Samples ι} (est : ∀ i s, |backward s p (c i) (a i) - v i s| ≤ 8e-16) :
        Near m a c v := by
    intro i s
    have e : |sample m a c i s - backward s p (c i) (a i)| ≤ 1e-16 := by
        rw [sample, backward_eq]
        apply grid_residual _ _ 900 le_rfl
        refine ⟨fun hy => integrand_error h hy ok.1 i (big i) s, fun j => ?_⟩
        exact ⟨fun hy => integrand_error h hy (ok.2 j).1 i (big i) s,
            fun hy => integrand_error h hy (ok.2 j).2 i (big i) s⟩
    exact (abs_sub_le _ _ _).trans ((add_le_add e (est i s)).trans (by norm_num))

theorem masses (d : Capture) (j : TrialIndex) :
        (∀ i, 1e-11 ≤ (firstMass d.book j).w i) ∧
        (∀ i, 1e-11 ≤ (secondMass d.book j).w i) ∧
        ∀ i, 1e-11 ≤ ((firstMass d.book j).join (secondMass d.book j)).w i := by
    have small (i : Bin) : 1 / 2 ^ 21 ≤ rankMesh.m.w i := by
        change 1 / 2 ^ 21 ≤ Shape.rank (i.val + 1) - Shape.rank i.val
        rw [Shape.rank, Shape.rank, ← sub_div]
        apply div_le_div_of_nonneg_right _ (by positivity)
        have u := rankTick_strictMono i.val i.isLt
        rw [le_sub_iff_add_le]
        exact_mod_cast (show 1 + rankTick i.val ≤ rankTick (i.val + 1) by omega)
    have hc := d.check_row j.1
    simp only [Knot.check, decide_eq_true_eq] at hc
    have e : (1 : ℝ) / 8192 ≤ d.book.share j ∧ 1 / 8192 ≤ 1 - d.book.share j := by
        change (1 : ℝ) / 8192 ≤ (d.share j.1 : ℝ) / 2 ^ 24 ∧
            1 / 8192 ≤ 1 - (d.share j.1 : ℝ) / 2 ^ 24
        have lo : 2097 ≤ d.share j.1 := by unfold Capture.share; split <;> omega
        have hi : d.share j.1 ≤ 16775119 := by unfold Capture.share; split <;> omega
        constructor <;> linarith only [show (2097 : ℝ) ≤ d.share j.1 by exact_mod_cast lo,
            show (d.share j.1 : ℝ) ≤ 16775119 by exact_mod_cast hi]
    have b {r : ℝ} (hr : 1 / 8192 ≤ r) (i : Bin) : 1e-11 ≤ r * rankMesh.m.w i :=
        le_trans (by norm_num) (mul_le_mul hr (small i) (by norm_num) ((by norm_num :
            (0 : ℝ) ≤ 1 / 8192).trans hr))
    exact ⟨b e.1, b e.2, Sum.rec (b e.1) (b e.2)⟩

end
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform


namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform

open Shape Set Frozen

noncomputable section

/-- Rescale the factors before rounding. The common factor φ(0) cancels in
the forward equation and need only be restored once in the reverse sum. -/
def atomFactor (u : ℝ) (k : Degree) :=
    Real.exp (-(u ^ 2 / 2)) * (4 * u) ^ k.val

def siteFactor (v : ℝ) (k : Degree) :=
    Real.exp (-(v ^ 2 / 2)) * (v / 4) ^ k.val / k.val.factorial

structure Approximation (x y : Degree → ℝ) : Prop where
    small : ∀ k, |y k| ≤ 2
    diff : ∀ k, |x k - y k| ≤ 1e-38

structure Factors where
    atoms : ℝ → Degree → ℝ
    sites : ℝ → Degree → ℝ

def Factors.value (v : Factors) (u z : ℝ) := ∑ k, v.atoms u k * v.sites z k

def Factors.Close (v : Factors) (u z : ℝ) :=
    Approximation (atomFactor u) (v.atoms u) ∧ Approximation (siteFactor z) (v.sites z)

variable {v : Factors} {u z y : ℝ}

theorem Factors.loss {t : ℝ} (h : v.Close (t - z) (y - z)) :
        |density z t y - phi 0 * v.value (t - z) (y - z)| ≤ 1e-34 := by
    have p : phi 0 ≤ 1 := by
        simp only [phi, ProbabilityTheory.gaussianPDFReal, sub_zero, zero_pow
            (by decide : 2 ≠ 0), neg_zero, zero_div, NNReal.coe_one, mul_one, Real.exp_zero]
        exact inv_le_one_of_one_le₀ (Real.one_le_sqrt.mpr (by linarith [Real.pi_gt_three]))
    have point (k : Degree) :
            |signal (t - z) k * observation (y - z) k -
                phi 0 * (v.atoms (t - z) k * v.sites (y - z) k)| ≤ 5e-38 := by
        let a := atomFactor (t - z) k
        let b := siteFactor (y - z) k
        let c := v.atoms (t - z) k
        let d := v.sites (y - z) k
        have eq : signal (t - z) k * observation (y - z) k = phi 0 * (a * b) := by
            unfold signal observation a b atomFactor siteFactor
            rw [phi_exp, mul_pow, div_pow]
            field_simp
        have lo : |a| ≤ 3 := by
            have e : |a - c| ≤ 1e-38 := h.1.diff k
            have f : |c| ≤ 2 := h.1.small k
            rw [abs_le]
            constructor <;> linarith only [abs_le.mp e, abs_le.mp f]
        have f : |a * b - c * d| ≤ 5e-38 := by
            rw [show a * b - c * d = a * (b - d) + (a - c) * d by ring]
            refine (abs_add_le _ _).trans ?_
            rw [abs_mul, abs_mul]
            exact (add_le_add (mul_le_mul lo (h.2.diff k) (abs_nonneg _) (by norm_num))
                (mul_le_mul (h.1.diff k) (h.2.small k) (abs_nonneg _) (by norm_num))).trans
                (by norm_num)
        rw [eq, ← mul_sub, abs_mul, abs_of_pos (phi_pos _)]
        exact (mul_le_mul p f (abs_nonneg _) (by norm_num)).trans (by norm_num)
    rw [density, value, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans
        ((Finset.sum_le_sum (fun i _ => point i)).trans ?_)
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    norm_num

variable {ι : Type} [Fintype ι]

def Factors.total (v : Factors) (m : Weights ι) (a c f : ι → ℝ) (y : ℝ) :=
    ∑ i, m.w i * v.value (a i - c i) (y - c i) * f i

def Factors.aggregate (v : Factors) (m : Weights ι) (a f : ι → ℝ) (z y : ℝ) :=
    ∑ k, (∑ i, m.w i * v.atoms (a i - z) k * f i) * v.sites (y - z) k

theorem Factors.constant (v : Factors) (m : Weights ι) (a f : ι → ℝ) (z y : ℝ) :
        v.total m a (fun _ => z) f y = v.aggregate m a f z y := by
    simp only [total, aggregate, value, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

theorem Factors.pair (v : Factors) (m n : Weights ι)
        (a b f g : ι → ℝ) (z w y : ℝ) :
        v.total (m.join n) (Sum.elim a b) (Sum.elim (fun _ => z) (fun _ => w))
            (Sum.elim f g) y = v.aggregate m a f z y + v.aggregate n b g w y := by
    rw [← v.constant, ← v.constant]
    simp only [total, Weights.join, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr]

private theorem zero_le_one_phi : phi 0 ≤ 1 := by
    simp only [phi, ProbabilityTheory.gaussianPDFReal, sub_zero, zero_pow
        (by decide : 2 ≠ 0), neg_zero, zero_div, NNReal.coe_one, mul_one, Real.exp_zero]
    exact inv_le_one_of_one_le₀ (Real.one_le_sqrt.mpr (by linarith [Real.pi_gt_three]))

theorem Factors.residual {m : Weights ι} {a c : ι → ℝ} (h : Transform.Close a c)
        (hu : m.total ≤ 1) (hf : ∀ i, v.Close (a i - c i) (y - c i))
        {p : ℝ} (hp : |p| ≤ 6)
        (e : |v.total m a c a y - v.total m a c 1 y * p| ≤ 1e-33) : Residual m a c y p := by
    let d i := density (c i) (a i) y
    let q i := v.value (a i - c i) (y - c i)
    have err : |∑ i, m.w i * ((d i - phi 0 * q i) * (a i - p))| ≤ 11e-34 := by
        apply (Finset.abs_sum_le_sum_abs _ _).trans
        apply le_trans _ (show m.total * 11e-34 ≤ 11e-34 by linarith only [hu])
        rw [Weights.total, Finset.sum_mul]
        apply Finset.sum_le_sum
        intro i _
        rw [abs_mul, abs_of_pos (m.pos _), abs_mul]
        have u : |a i - p| ≤ 11 :=
            ((abs_sub _ _).trans (add_le_add (h.atom i) hp)).trans (by norm_num)
        exact mul_le_mul_of_nonneg_left ((mul_le_mul (loss (hf i)) u
            (abs_nonneg _) (by norm_num)).trans (by norm_num)) (m.pos i).le
    refine ⟨hp, ?_⟩
    have id : (∑ i, m.w i * d i * a i) - (∑ i, m.w i * d i) * p =
            phi 0 * (v.total m a c a y - v.total m a c 1 y * p) +
            ∑ i, m.w i * ((d i - phi 0 * q i) * (a i - p)) := by
        simp only [total, Pi.one_apply, q, Finset.sum_mul, ← Finset.sum_sub_distrib,
            Finset.mul_sum, ← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun i _ => by ring
    change |(∑ i, m.w i * d i * a i) - (∑ i, m.w i * d i) * p| ≤ _
    rw [id]
    apply (abs_add_le _ _).trans
    rw [abs_mul, abs_of_pos (phi_pos 0)]
    linarith only [mul_le_mul zero_le_one_phi e (abs_nonneg _) (by norm_num), err]

def Factors.kernel (v : Factors) (s : Bool) (z x : ℝ) (p : ℝ → ℝ) (y : ℝ) :=
    let u := p y - x
    phi 0 * v.value (x - z) (y - z) * (if s then (y - x) * u ^ 2 - 2 * u else u ^ 2)

private theorem Factors.kernel_error {t : ℝ} {p : ℝ → ℝ} (s : Bool)
        (h : v.Close (t - z) (y - z)) (hy : |y| ≤ 22.5) (ht : |t| ≤ 5) (hp : |p y| ≤ 6) :
        |integrand s z t p y - v.kernel s z t p y| ≤ 1e-18 := by
    have u : |p y - t| ≤ 11 := ((abs_sub _ _).trans (add_le_add hp ht)).trans (by norm_num)
    have w : |y - t| ≤ 28 := ((abs_sub _ _).trans (add_le_add hy ht)).trans (by norm_num)
    have k : |(p y - t) ^ 2| ≤ 121 := by
        rw [abs_pow]
        exact (pow_le_pow_left₀ (abs_nonneg _) u 2).trans_eq (by norm_num)
    have b : |if s then (y - t) * (p y - t) ^ 2 - 2 * (p y - t) else (p y - t) ^ 2| ≤ 4000 := by
        split
        · apply (abs_sub _ _).trans
          rw [abs_mul, abs_mul 2, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
          linarith only [u, mul_le_mul w k (abs_nonneg _) (by norm_num)]
        exact k.trans (by norm_num)
    simp only [integrand, kernel, ← sub_mul]
    rw [abs_mul]
    exact (mul_le_mul (loss h) b (abs_nonneg _) (by norm_num)).trans (by norm_num)

structure Factors.AtSite (v : Factors) (m : Weights ι) (a c : ι → ℝ) (y p : ℝ) : Prop where
    close : ∀ i, v.Close (a i - c i) (y - c i)
    range : |p| ≤ 6
    estimate : |v.total m a c a y - v.total m a c 1 y * p| ≤ 1e-33

theorem Factors.near [Nonempty ι] {m : Weights ι} {a c : ι → ℝ} {p : ℝ → ℝ} {g : Samples ι}
        (hc : Transform.Close a c) (hu : m.total ≤ 1) (big : ∀ i, 1e-11 ≤ m.w i)
        (sites : OnGrid 900 (fun y => v.AtSite m a c y (p y)))
        (out : ∀ i s, |Frozen.grid 900 (1 / 40) (v.kernel s (c i) (a i) p) - g i s| ≤ 7e-16) :
        Near m a c g := by
    have forward_test {z : ℝ} (e : v.AtSite m a c z (p z)) : Residual m a c z (p z) :=
        residual hc hu e.close e.range e.estimate
    apply near_of_residual hc big (p := p)
        ⟨forward_test sites.1, fun j =>
            ⟨forward_test (sites.2 j).1, forward_test (sites.2 j).2⟩⟩
    intro i s
    have e : |backward s p (c i) (a i) -
            Frozen.grid 900 (1 / 40) (v.kernel s (c i) (a i) p)| ≤ 1e-16 := by
        rw [backward_eq]
        apply grid_residual _ _ 900 le_rfl
        have test {z : ℝ} (b : v.AtSite m a c z (p z)) (hz : |z| ≤ 22.5) :=
            kernel_error s (b.close i) hz (hc.atom i) b.range
        exact ⟨test sites.1, fun j => ⟨test (sites.2 j).1, test (sites.2 j).2⟩⟩
    exact (abs_sub_le _ _ _).trans ((add_le_add e (out i s)).trans (by norm_num))

end
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform
