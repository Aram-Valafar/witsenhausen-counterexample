import Discharge.ShapeCert.Quadrature
import Discharge.CalLinksKernel

/-! Each side of a captured trial has radius less than 0.18 about a grid
point. Factor the Gaussian likelihood into 56 products, with a uniform
relative error. The same factorization can be used in the forward and
transposed sums, including for the joined population. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform

open Shape Set Frozen

noncomputable section

variable {ι : Type} [Fintype ι] [Nonempty ι]

def origin (d : Capture) (j : TrialIndex) (left : Bool) : ℤ :=
    let n := (d.base j left + 13108 + 1024) / 2048
    if left then -n else n

def center (d : Capture) (j : TrialIndex) (left : Bool) : ℝ := origin d j left / 40

structure Close (a c : ι → ℝ) : Prop where
    atom : ∀ i, |a i| ≤ 5
    grid : ∀ i, |c i| ≤ 5
    near : ∀ i, |a i - c i| ≤ 0.18

omit [Fintype ι] [Nonempty ι] in
theorem Close.join {a b c d : ι → ℝ} (l : Close a c) (r : Close b d) :
        Close (Sum.elim a b) (Sum.elim c d) :=
    ⟨Sum.rec l.atom r.atom, Sum.rec l.grid r.grid, Sum.rec l.near r.near⟩

theorem close (d : Capture) (j : TrialIndex) :
        Close (d.book.a j) (fun _ => center d j true) ∧
        Close (d.book.b j) (fun _ => center d j false) := by
    have centered (l : Bool) (i : Bin) :
            let n := ((d.base j l + 13108 + 1024) / 2048 : ℤ)
            |(d.atom j l i : ℝ) / 81920| ≤ 5 ∧ |(n : ℝ) / 40| ≤ 5 ∧
            |(d.atom j l i : ℝ) / 81920 - n / 40| ≤ 0.18 := by
        intro n
        have u := d.base_bounds j l
        have v := d.atom_range j l i
        have x : 0 ≤ (d.atom j l i : ℝ) := by exact_mod_cast (show 0 ≤ d.atom j l i by omega)
        have y : (d.atom j l i : ℝ) ≤ 401750 := by exact_mod_cast
            (show d.atom j l i ≤ 401750 by omega)
        have b : 0 ≤ (n : ℝ) := by exact_mod_cast (show 0 ≤ n by unfold n; omega)
        have c : (n : ℝ) ≤ 200 := by exact_mod_cast (show n ≤ 200 by unfold n; omega)
        have g : -14132 ≤ (d.atom j l i : ℝ) - 2048 * n := by exact_mod_cast
            (show -14132 ≤ d.atom j l i - 2048 * n by unfold n; omega)
        have h : (d.atom j l i : ℝ) - 2048 * n ≤ 14132 := by exact_mod_cast
            (show d.atom j l i - 2048 * n ≤ 14132 by unfold n; omega)
        simp only [abs_le]
        refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩ <;> linarith
    constructor <;> constructor <;> intro i
    all_goals simp only [Book.a, Book.b, Capture.book, center, origin, Bool.false_eq_true,
        if_true, if_false, Int.cast_neg, neg_div, neg_sub_neg, abs_neg]
    · exact (centered true i).1
    · exact (centered true i).2.1
    · rw [abs_sub_comm]
      exact (centered true i).2.2
    · exact (centered false i).1
    · exact (centered false i).2.1
    · exact (centered false i).2.2

abbrev Degree := Fin 56

def signal (u : ℝ) (k : Degree) := Real.exp (-(u ^ 2 / 2)) * u ^ k.val

def observation (z : ℝ) (k : Degree) := phi z * z ^ k.val / k.val.factorial

def density (c t y : ℝ) :=
    ∑ k : Degree, signal (t - c) k * observation (y - c) k

private theorem relative {x : ℝ} (hx : |x| ≤ 5) :
        |Real.exp x - ∑ k ∈ Finset.range 56, x ^ k / k.factorial| ≤ 1e-30 * Real.exp x := by
    have p : 5 ^ 56 / ((56 : ℕ).factorial : ℝ) * 25000 ≤ 1e-30 := by
        norm_num [Nat.factorial]
    have q : Real.exp |x| ≤ 25000 * Real.exp x := by
        rw [← div_le_iff₀ (Real.exp_pos _), ← Real.exp_sub]
        exact (Real.exp_le_exp.mpr (by linarith only [hx, (abs_le.mp hx).1] :
            |x| - x ≤ 10)).trans (by exp_bound)
    refine (CalLinksKernel.abs_exp_sub_sum_le x 56).trans ?_
    have w := div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg x) hx 56)
        (Nat.cast_nonneg (56 : ℕ).factorial)
    apply (mul_le_mul w q (Real.exp_pos _).le (by positivity)).trans
    rw [← mul_assoc]
    exact mul_le_mul_of_nonneg_right p (Real.exp_pos _).le

theorem density_error {c t y : ℝ} (hc : |c| ≤ 5) (ht : |t - c| ≤ 0.18)
        (hy : |y| ≤ 22.5) :
        |phi (y - t) - density c t y| ≤ 1e-30 * phi (y - t) := by
    have e : phi (y - t) = phi (y - c) * Real.exp (-((t - c) ^ 2 / 2)) *
            Real.exp ((t - c) * (y - c)) := by
        rw [phi_exp (y - t), phi_exp (y - c), mul_assoc, mul_assoc,
            ← Real.exp_add, ← Real.exp_add]
        ring_nf
    have p : |(t - c) * (y - c)| ≤ 5 := by
        rw [abs_mul]
        exact (mul_le_mul ht ((abs_sub _ _).trans (add_le_add hy hc))
            (abs_nonneg _) (by norm_num)).trans (by norm_num)
    have h : density c t y = phi (y - c) * Real.exp (-((t - c) ^ 2 / 2)) *
            ∑ k ∈ Finset.range 56, ((t - c) * (y - c)) ^ k / k.factorial := by
        rw [density, ← Fin.sum_univ_eq_sum_range, Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro k _
        rw [signal, observation, mul_pow]
        ring
    rw [e, h, ← mul_sub, abs_mul, abs_of_pos (mul_pos (phi_pos _) (Real.exp_pos _))]
    exact (mul_le_mul_of_nonneg_left (relative p)
        (mul_pos (phi_pos _) (Real.exp_pos _)).le).trans_eq (by ring)

def prediction (m : Weights ι) (a c : ι → ℝ) (y : ℝ) :=
    (∑ i, m.w i * density (c i) (a i) y * a i) / ∑ i, m.w i * density (c i) (a i) y

variable {a c : ι → ℝ} {y : ℝ}

theorem predict_error (m : Weights ι) (h : Close a c) (hy : |y| ≤ 22.5) :
        |m.ordinate a y - prediction m a c y| ≤ 2e-29 := by
    let w i := m.w i * phi (y - a i)
    let v i := m.w i * density (c i) (a i) y
    have p (i : ι) : 0 < w i := mul_pos (m.pos i) (phi_pos _)
    have rel (i : ι) : |w i - v i| ≤ 1e-30 * w i := by
        rw [show w i - v i = m.w i * (phi (y - a i) - density (c i) (a i) y) by
            unfold w v; ring, abs_mul, abs_of_pos (m.pos i)]
        exact (mul_le_mul_of_nonneg_left
            (density_error (h.grid i) (h.near i) hy) (m.pos i).le).trans_eq (by unfold w; ring)
    have large (i : ι) : w i ≤ 2 * v i := by
        linarith only [p i, (abs_le.mp (rel i)).2]
    have pos : 0 < ∑ i, v i := Finset.sum_pos
        (fun i _ => by linarith only [p i, large i]) Finset.univ_nonempty
    have eq : (∑ i, w i * (m.ordinate a y - a i)) = 0 := by
        simp only [w, phi_tilt, Weights.ordinate_eq, mul_sub, Finset.sum_sub_distrib,
            ← Finset.sum_mul]
        have wx : (∑ i, m.w i * (phi y * tilt (a i) y)) = phi y * (m.cloud a).weight y := by
            rw [m.weight, Finset.mul_sum]
            exact Finset.sum_congr rfl fun _ _ => by ring
        rw [sub_eq_zero, wx, mul_assoc, m.first, Finset.mul_sum]
        exact Finset.sum_congr rfl fun _ _ => by ring
    have b : |m.ordinate a y| ≤ 5 := by
        rw [Weights.ordinate_eq]
        exact abs_le.mpr ((m.within (x := a) (l := -5) (r := 5)
            (fun i => abs_le.mp (h.atom i))).predict y)
    change |m.ordinate a y - (∑ i, v i * a i) / ∑ i, v i| ≤ _
    rw [sub_div' pos.ne', abs_div, abs_of_pos pos, div_le_iff₀ pos]
    have id : m.ordinate a y * (∑ i, v i) - (∑ i, v i * a i) =
            ∑ i, (v i - w i) * (m.ordinate a y - a i) := by
        rw [← sub_zero (m.ordinate a y * _ - _), ← eq, Finset.mul_sum,
            ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun _ _ => by ring
    rw [id, Finset.mul_sum]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum ?_)
    intro i _
    rw [abs_mul, abs_sub_comm (v i)]
    exact (mul_le_mul (rel i) ((abs_sub _ _).trans (add_le_add b (h.atom i)))
        (abs_nonneg _) (mul_nonneg (by norm_num) (p i).le)).trans
            (by linarith only [large i])

def integrand (s : Bool) (c t : ℝ) (f : ℝ → ℝ) (y : ℝ) :=
    let u := f y - t
    density c t y * (if s then (y - t) * u ^ 2 - 2 * u else u ^ 2)

private theorem pointwise (m : Weights ι) (h : Close a c) (i : ι) (s : Bool)
        (hy : |y| ≤ 22.5) :
        |Quadrature.integrand s (m.ordinate a) (a i) y -
            integrand s (c i) (a i) (prediction m a c) y| ≤ 1e-25 := by
    let f := m.ordinate a y - a i
    let g := prediction m a c y - a i
    let u := y - a i
    have eu : |u| ≤ 28 := ((abs_sub _ _).trans (add_le_add hy (h.atom i))).trans (by norm_num)
    have ef : |f| ≤ 10 := by
        have b : |m.ordinate a y| ≤ 5 := by
            rw [Weights.ordinate_eq]
            exact abs_le.mpr ((m.within (x := a) (l := -5) (r := 5)
                (fun j => abs_le.mp (h.atom j))).predict y)
        exact (abs_sub _ _).trans ((add_le_add b (h.atom i)).trans (by norm_num))
    have e : |f - g| ≤ 2e-29 := by
        rw [show f - g = m.ordinate a y - prediction m a c y by unfold f g; ring]
        exact predict_error m h hy
    have eg : |g| ≤ 11 := by
        have t := abs_sub_le g f 0
        rw [sub_zero, sub_zero, abs_sub_comm g f] at t
        linarith only [t, ef, e]
    let P (x : ℝ) := if s then u * x ^ 2 - 2 * x else x ^ 2
    have sq : |f ^ 2 - g ^ 2| ≤ 5e-28 := by
        rw [sq_sub_sq, abs_mul]
        exact (mul_le_mul ((abs_add_le _ _).trans (add_le_add ef eg)) e (abs_nonneg _)
            (by norm_num)).trans (by norm_num)
    have small : |P f - P g| ≤ 2e-26 := by
        unfold P
        split
        · rw [show u * f ^ 2 - 2 * f - (u * g ^ 2 - 2 * g) =
              u * (f ^ 2 - g ^ 2) - 2 * (f - g) by ring]
          refine (abs_sub _ _).trans ?_
          rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
          linarith only [e, mul_le_mul eu sq (abs_nonneg _) (by norm_num)]
        exact sq.trans (by norm_num)
    have large : |P g| ≤ 4000 := by
        have b := sq_le_sq.mpr (eg.trans (le_abs_self _))
        unfold P
        split
        · refine (abs_sub _ _).trans ?_
          rw [abs_mul, abs_mul, abs_of_nonneg (sq_nonneg g),
              abs_of_pos (by norm_num : (0 : ℝ) < 2)]
          linarith only [eg, mul_le_mul eu b (sq_nonneg _) (by norm_num)]
        rw [abs_of_nonneg (sq_nonneg _)]
        exact b.trans (by norm_num)
    have phi1 : phi u ≤ 1 := by
        refine (phi_le _).trans ?_
        simp only [phi, ProbabilityTheory.gaussianPDFReal, sub_zero,
            zero_pow (by decide : 2 ≠ 0), neg_zero, zero_div, NNReal.coe_one, mul_one,
            Real.exp_zero]
        exact inv_le_one_of_one_le₀ (Real.one_le_sqrt.mpr (by linarith [Real.pi_gt_three]))
    have er : |phi u - density (c i) (a i) y| ≤ 1e-30 :=
        (density_error (h.grid i) (h.near i) hy).trans
            (mul_le_of_le_one_right (by norm_num) phi1)
    change |phi u * P f - density (c i) (a i) y * P g| ≤ _
    refine (abs_sub_le _ (phi u * P g) _).trans ?_
    rw [← mul_sub, ← sub_mul, abs_mul, abs_mul, abs_of_pos (phi_pos u)]
    linarith only [mul_le_mul phi1 small (abs_nonneg _) (by norm_num),
        mul_le_mul er large (abs_nonneg _) (by norm_num)]

def sample (m : Weights ι) (a c : ι → ℝ) (i : ι) (s : Bool) :=
    Frozen.grid 900 (1 / 40) (integrand s (c i) (a i) (prediction m a c))

private theorem grid_diff (f g : ℝ → ℝ) (n : ℕ) (hn : n ≤ 900)
        (h : ∀ y : ℝ, |y| ≤ 22.5 → |f y - g y| ≤ 1e-25) :
        |Frozen.grid n (1 / 40) f - Frozen.grid n (1 / 40) g| ≤ 5e-24 := by
    have bound (j : Fin n) :
            |f (site (1 / 40) j) + f (-site (1 / 40) j) -
             (g (site (1 / 40) j) + g (-site (1 / 40) j))| ≤ 2e-25 := by
        have b : |site (1 / 40) j| ≤ 22.5 := by
            have u : (j.val : ℝ) ≤ 899 := by exact_mod_cast (show j.val ≤ 899 by omega)
            unfold site
            rw [abs_of_nonneg (by positivity)]
            linarith
        rw [add_sub_add_comm]
        exact (abs_add_le _ _).trans ((add_le_add (h _ b)
            (h _ (by rw [abs_neg]; exact b))).trans (by norm_num))
    rw [Frozen.grid, Frozen.grid, ← mul_sub, abs_mul, add_sub_add_comm,
        ← Finset.sum_sub_distrib]
    have x := Finset.sum_le_sum (s := Finset.univ) fun j _ => bound j
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at x
    refine (mul_le_mul_of_nonneg_left ((abs_add_le _ _).trans (add_le_add
        (h 0 (by norm_num)) ((Finset.abs_sum_le_sum_abs _ _).trans x)))
        (abs_nonneg _)).trans ?_
    have b : (n : ℝ) ≤ 900 := by exact_mod_cast hn
    rw [abs_of_pos (by norm_num : (0 : ℝ) < 1 / 40)]
    linarith only [b]

theorem sample_error (m : Weights ι) (h : Close a c) (i : ι) (s : Bool) :
        |Frozen.grid 900 (1 / 40) (Quadrature.integrand s (m.ordinate a) (a i)) -
            sample m a c i s| ≤ 5e-24 :=
    grid_diff _ _ 900 le_rfl (fun _ hy => pointwise m h i s hy)

/-- All 1,801 sites reuse the same moments of a side. Setting the multiplier
to one and then to the signal gives the two sums in the predictor. -/
def moment (m : Weights ι) (a f : ι → ℝ) (z : ℝ) (k : Degree) :=
    ∑ i, m.w i * signal (a i - z) k * f i

def forward (m : Weights ι) (a f : ι → ℝ) (z y : ℝ) :=
    ∑ k, moment m a f z k * observation (y - z) k

omit [Nonempty ι] in
theorem forward_eq (m : Weights ι) (a f : ι → ℝ) (z y : ℝ) :
        forward m a f z y = ∑ i, m.w i * density z (a i) y * f i := by
    simp only [forward, moment, density, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    exact Finset.sum_congr rfl fun _ _ => by ring

omit [Nonempty ι] in
theorem single (m : Weights ι) (a : ι → ℝ) (z y : ℝ) :
        prediction m a (fun _ => z) y = forward m a a z y / forward m a 1 z y := by
    simp only [prediction, forward_eq, Pi.one_apply, mul_one]

omit [Nonempty ι] in
theorem joined (m n : Weights ι) (a b : ι → ℝ) (z w y : ℝ) :
        prediction (m.join n) (Sum.elim a b) (Sum.elim (fun _ => z) (fun _ => w)) y =
        (forward m a a z y + forward n b b w y) /
            (forward m a 1 z y + forward n b 1 w y) := by
    simp only [prediction, Weights.join, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr,
        forward_eq, Pi.one_apply, mul_one]

/-- Coefficients in the atom coordinate of risk and its derivative.
Their moments in the observation coordinate are shared by the entire side. -/
def coefficients (s : Bool) (f : ℝ → ℝ) (y : ℝ) : Fin 4 → ℝ :=
    if s then ![y * f y ^ 2 - 2 * f y, 2 - 2 * y * f y - f y ^ 2, y + 2 * f y, -1]
    else ![f y ^ 2, -2 * f y, 1, 0]

def reverseMoment (s : Bool) (f : ℝ → ℝ) (z : ℝ) (k : Degree) (r : Fin 4) :=
    Frozen.grid 900 (1 / 40) (fun y => observation (y - z) k * coefficients s f y r)

def backward (s : Bool) (f : ℝ → ℝ) (z x : ℝ) :=
    ∑ k : Degree, ∑ r : Fin 4, signal (x - z) k * x ^ r.val * reverseMoment s f z k r

private theorem grid_sum {α : Type} [Fintype α] (q : α → ℝ) (f : α → ℝ → ℝ)
        (h : ℝ) (n : ℕ) :
        Frozen.grid n h (fun y => ∑ i, q i * f i y) =
            ∑ i, q i * Frozen.grid n h (f i) := by
    simp only [Frozen.grid, ← Finset.sum_add_distrib, ← mul_add]
    rw [Finset.sum_comm (s := Finset.univ (α := Fin n))]
    simp only [← Finset.mul_sum, ← Finset.sum_add_distrib, ← mul_add]
    simp only [Finset.mul_sum]
    exact Finset.sum_congr rfl fun _ _ => by ring

theorem backward_eq (s : Bool) (f : ℝ → ℝ) (z x : ℝ) :
        backward s f z x = Frozen.grid 900 (1 / 40) (integrand s z x f) := by
    let q (k : Degree) (r : Fin 4) := signal (x - z) k * x ^ r.val
    let u (k : Degree) (r : Fin 4) (y : ℝ) := observation (y - z) k * coefficients s f y r
    have eq : integrand s z x f = fun y => ∑ k, ∑ r, q k r * u k r y := by
        funext y
        simp only [integrand, density, Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro k _
        cases s <;> norm_num [q, u, coefficients, Fin.sum_univ_succ] <;> ring
    rw [eq]
    have outer (w : Degree → ℝ → ℝ) : Frozen.grid 900 (1 / 40) (fun y => ∑ k, w k y) =
            ∑ k, Frozen.grid 900 (1 / 40) (w k) := by
        simpa only [one_mul] using grid_sum (fun _ => 1) w (1 / 40) 900
    rw [outer (fun k y => ∑ r, q k r * u k r y)]
    exact Finset.sum_congr rfl fun k _ => (grid_sum (q k) (u k) _ _).symm

end
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform