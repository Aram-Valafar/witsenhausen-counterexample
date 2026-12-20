import AnchorPoisson
import Discharge.ShapeCert.Book
import Discharge.ShapeCert.Quotes

/-! A common observation grid for every atom of the joined and separate trials.
The denominator is controlled on the whole complex strip by the same angular
bound used for the frozen populations. Widening the Gaussian absorbs the
linear factor in the derivative. -/

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Quadrature

open MeasureTheory ProbabilityTheory Set Parameters Complex Frozen
open scoped Real

noncomputable section

variable {A : Cloud} {z : ℂ} {t : ℝ}

def integrand (s : Bool) (f : ℝ → ℝ) (t y : ℝ) :=
    let u := f y - t
    phi (y - t) * (if s then (y - t) * u ^ 2 - 2 * u else u ^ 2)

private def estimate (A : Cloud) (z : ℂ) := Frozen.moment A 1 z / Frozen.moment A 0 z

private def continuation (s : Bool) (A : Cloud) (t : ℝ) (z : ℂ) :=
    let u := estimate A z - t
    ((phi 0 : ℂ) * exp (-((z - t) ^ 2 / 2))) *
        (if s then (z - t) * u ^ 2 - 2 * u else u ^ 2)

private theorem real_axis (s : Bool) (A : Cloud) (t x : ℝ) :
        continuation s A t x = ↑(integrand s A.predict t x) := by
    have n : (phi x : ℂ) * Frozen.moment A 1 x = ↑(A.num x) := by
        simpa only [pow_one] using real_moment A 1 x
    have d : (phi x : ℂ) * Frozen.moment A 0 x = ↑(A.den x) := by
        simpa only [pow_zero, one_mul, Cloud.raw, Cloud.den] using real_moment A 0 x
    have e : estimate A x = ↑(A.predict x) := by
        rw [Cloud.predict, ofReal_div, ← n, ← d, mul_div_mul_left _ _ (ofReal_ne_zero.mpr
            (phi_pos x).ne')]
        rfl
    have g : (phi 0 : ℂ) * exp (-(((x : ℂ) - t) ^ 2 / 2)) = ↑(phi (x - t)) := by
        rw [phi_exp (x - t)]
        push_cast
        rfl
    cases s <;> simp [continuation, integrand, e, g]

private theorem strip : Width 5 0.29 := ⟨by norm_num, by linarith [Real.pi_gt_d2]⟩

private theorem smooth (s : Bool) (d : Bounded A 5) (t : ℝ) (k : |z.im| ≤ 0.29) :
        DifferentiableAt ℂ (continuation s A t) z := by
    have e : DifferentiableAt ℂ (estimate A) z :=
        (d.entire 1 z).div (d.entire 0 z) (norm_pos_iff.mp (d.positive strip k))
    unfold continuation
    cases s <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> fun_prop

private theorem magnitude (d : Bounded A 5) (k : |z.im| ≤ 0.29) :
        ‖estimate A z‖ ≤ 100 := by
    rw [estimate, norm_div, div_le_iff₀ (d.positive strip k)]
    have h := d.upper 1 z
    rw [pow_one] at h
    have b := beam_bound d.width strip (by norm_num)
    linarith only [h, d.lower strip k, mul_le_mul_of_nonneg_right b (laplace_pos A z.re).le]

private theorem widen (x : ℝ) : (|x| + 2) * phi x ≤ 4 * phi (0.8 * x) := by
    have r : phi (0.8 * x) = Real.exp (0.18 * x ^ 2) * phi x := by
        rw [phi_exp (0.8 * x), phi_exp x, mul_left_comm, ← Real.exp_add]
        ring_nf
    rw [r, ← mul_assoc]
    apply mul_le_mul_of_nonneg_right _ (phi_pos _).le
    nlinarith only [Real.add_one_le_exp (0.18 * x ^ 2), sq_nonneg (|x| - 1), sq_abs x]

private theorem bound (s : Bool) (d : Bounded A 5) (p : |t| ≤ 5) (k : |z.im| ≤ 0.29) :
        ‖continuation s A t z‖ ≤ 96000 * phi (0.8 * (z.re - t)) := by
    have u : ‖estimate A z - t‖ ≤ 105 := by
        refine (norm_sub_le _ _).trans ?_
        rw [Complex.norm_real, Real.norm_eq_abs]
        linarith only [magnitude d k, p]
    have q : ‖z - t‖ ≤ |z.re - t| + 1 := by
        refine (norm_le_abs_re_add_abs_im _).trans ?_
        simp only [sub_re, sub_im, ofReal_re, ofReal_im, sub_zero]
        linarith only [k]
    have v : ‖(if s then (z - t) * (estimate A z - t) ^ 2 - 2 * (estimate A z - t)
            else (estimate A z - t) ^ 2)‖ ≤ 12000 * (|z.re - t| + 2) := by
        have b := pow_le_pow_left₀ (norm_nonneg _) u 2
        split
        · refine (norm_sub_le _ _).trans ?_
          rw [norm_mul, norm_pow, norm_mul, Complex.norm_ofNat]
          linarith only [mul_le_mul q b (sq_nonneg _) (by positivity), u, abs_nonneg (z.re - t)]
        rw [norm_pow]
        linarith only [b, abs_nonneg (z.re - t)]
    have e : Real.exp (z.im ^ 2 / 2) ≤ 2 := by
        have b : z.im ^ 2 / 2 ≤ 0.5 := by
            nlinarith only [sq_le_sq.mpr (k.trans (le_abs_self _))]
        exact (Real.exp_le_exp.mpr b).trans
            ((Real.exp_bound_div_one_sub_of_interval (by norm_num) (by norm_num)).trans
                (by norm_num))
    unfold continuation
    dsimp only
    rw [norm_mul, size, sub_re, sub_im, ofReal_re, ofReal_im, sub_zero]
    have a := mul_le_mul_of_nonneg_left e (phi_pos (z.re - t)).le
    refine (mul_le_mul a v (norm_nonneg _) (by have := phi_pos (z.re - t); positivity)).trans ?_
    linarith only [widen (z.re - t)]

private def point (t : ℝ) : Cloud :=
    ⟨Measure.dirac (0.8 * t), inferInstance, by simp⟩

private theorem point_support (p : |t| ≤ 5) : Bounded (point t) 4 := by
    refine ⟨by norm_num, by simp [point, Cloud.mass], ?_⟩
    simp only [point, ae_dirac_eq, Filter.eventually_pure, abs_mul, abs_of_pos
        (by norm_num : (0 : ℝ) < 0.8)]
    linarith only [p]

private def rescale (s : Bool) (A : Cloud) (t : ℝ) (z : ℂ) :=
    ((1 / 40 : ℝ) : ℂ) * continuation s A t (((1 / 40 : ℝ) : ℂ) * z)

private theorem tube (s : Bool) (d : Bounded A 5) (p : |t| ≤ 5) :
        Tube (rescale s A t) (cover (point t) (1 / 50) 200000) (0.29 / (1 / 40)) 200000 := by
    have a : (0 : ℝ) < 1 / 40 := by norm_num
    have b : (0 : ℝ) < 1 / 50 := by norm_num
    have k (y : ℝ) (h : |y| ≤ 0.29 / (1 / 40)) : |1 / 40 * y| ≤ 0.29 := by
        rw [abs_mul, abs_of_pos a, mul_comm]
        exact (le_div_iff₀ a).mp h
    have f : Integrable (fun x => (point t).den (1 / 50 * x)) :=
        (integrable_comp_mul_left_iff _ b.ne').mpr (marginal _)
    refine ⟨by norm_num, by norm_num, ?_, ?_, f.const_mul _, ?_, ?_⟩
    · intro z h
      have g := smooth s d t (z := ((1 / 40 : ℝ) : ℂ) * z) (by simpa using k _ h)
      unfold rescale
      exact (g.comp z (f := fun w : ℂ => ((1 / 40 : ℝ) : ℂ) * w) (by fun_prop)).const_mul _
    · intro y h x
      have u := bound s d p (z := ((1 / 40 : ℝ) : ℂ) * (x + y * I)) (by simpa using k _ h)
      simp only [mul_re, add_re, ofReal_re, ofReal_im, I_re, I_im, mul_zero, zero_mul,
          sub_zero, add_zero] at u
      rw [line, rescale, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos a, cover]
      refine (mul_le_mul_of_nonneg_left u a.le).trans ?_
      rw [show 0.8 * (1 / 40 * x - t) = 1 / 50 * x - 0.8 * t by ring,
          ← mul_assoc, point, Cloud.den, integral_dirac]
      exact mul_le_mul_of_nonneg_right (by norm_num) (phi_pos _).le
    · unfold cover
      rw [integral_const_mul, Measure.integral_comp_mul_left, abs_of_pos (inv_pos.mpr b),
          smul_eq_mul, marginal_mass]
      norm_num [point, Cloud.mass]
    exact ((point_support p).fast b).const_mul_left _

private theorem allowance : aliasLoss (0.29 / (1 / 40)) 200000 +
        unpaid (1 / 50) 14 200000 ≤ 1e-24 := by
    have a : aliasRatio (0.29 / (1 / 40)) ≤ 6e-32 := by
        unfold aliasRatio
        rw [neg_mul, neg_mul]
        refine (decays 72 ?_).trans (by norm_num)
        norm_num
        linarith [Real.pi_gt_d2]
    have b : ratio (1 / 50) 14 ≤ 100 / 101 := by
        rw [ratio, Real.exp_neg, inv_le_iff_one_le_mul₀ (Real.exp_pos _)]
        linarith only [Real.add_one_le_exp (14 * (1 / 50))]
    have c : (1 - aliasRatio (0.29 / (1 / 40)))⁻¹ ≤ 2 := by
        rw [inv_le_iff_one_le_mul₀ (by linarith only [a])]
        linarith only [a]
    have e : (1 - ratio (1 / 50) 14)⁻¹ ≤ 101 := by
        rw [inv_le_iff_one_le_mul₀ (by linarith only [b])]
        linarith only [b]
    have u : 0 < aliasRatio (0.29 / (1 / 40)) := Real.exp_pos _
    unfold aliasLoss unpaid
    linarith only [a, mul_le_mul_of_nonneg_right c u.le, gaussian_end (le_refl 14),
        mul_le_mul_of_nonneg_right e (phi_pos 14).le]

private theorem omitted {F : ℂ → ℂ}
        (w : Tube F (cover (point t) (1 / 50) 200000) (0.29 / (1 / 40)) 200000)
        (p : |t| ≤ 5) :
        ‖(∑' j : ℤ, line F 0 j) - centeredSum 900 (fun j => line F 0 j)‖ ≤
            unpaid (1 / 50) 14 200000 := by
    have b : (0 : ℝ) < 1 / 50 := by norm_num
    have later (n : ℕ) (j : ℤ) (e : |(j : ℝ)| = (n : ℝ) + 900 + 1) :
            ‖line F 0 j‖ ≤ 1 / 50 * 200000 * (ratio (1 / 50) 14 ^ n * phi 14) := by
        refine (w.small 0 w.zero _).trans (mul_le_mul_of_nonneg_left ?_ (by norm_num))
        refine ((point_support p).tail (by positivity) ?_).trans (geometric n)
        rw [abs_mul, abs_of_pos b, e]
        linarith only
    have r : ratio (1 / 50) 14 < 1 := Real.exp_lt_one_iff.mpr (by norm_num)
    apply truncate w.samples 900 (Real.exp_pos _).le r
    intro n
    unfold pairAt
    refine (norm_add_le _ _).trans ((add_le_add (later n _ ?_) (later n _ ?_)).trans_eq ?_)
    · push_cast
      exact abs_of_nonneg (by positivity)
    · push_cast
      rw [abs_neg, abs_of_nonneg (by positivity)]
    unfold ratio
    ring

theorem grid_bound (s : Bool) (d : Bounded A 5) (p : |t| ≤ 5) :
        |(∫ x, integrand s A.predict t x) - grid 900 (1 / 40) (integrand s A.predict t)| ≤
            1e-24 := by
    have obs (x : ℝ) : line (rescale s A t) 0 x =
            ↑(1 / 40 * integrand s A.predict t (1 / 40 * x)) := by
        simp only [line, rescale, ofReal_zero, zero_mul, add_zero, ← ofReal_mul, real_axis]
    have real_line : (∫ x, line (rescale s A t) 0 x) = ↑(∫ x, integrand s A.predict t x) := by
        rw [← scaled_integral (by norm_num : (0 : ℝ) < 1 / 40), ← integral_complex_ofReal]
        exact integral_congr_ae (.of_forall obs)
    have sites : centeredSum 900 (fun j => line (rescale s A t) 0 j) =
            ↑(grid 900 (1 / 40) (integrand s A.predict t)) := by
        simp only [centeredSum, pairAt, obs, grid, site, Finset.mul_sum, mul_add,
            Int.cast_zero, Int.cast_add, Int.cast_one, Int.cast_natCast, Int.cast_neg,
            mul_neg, mul_zero, ofReal_add, ofReal_sum]
    have i := (tube s d p).poisson
    rw [real_line, norm_sub_rev] at i
    have j := omitted (tube s d p) p
    rw [sites] at j
    have t := (norm_add_le _ _).trans ((add_le_add i j).trans allowance)
    rw [sub_add_sub_cancel, ← ofReal_sub, Complex.norm_real, Real.norm_eq_abs] at t
    exact t

open Shape

variable {ι : Type} [Fintype ι] [Nonempty ι]

/-- Each risk and derivative uses the same 1801 observation nodes. -/
def Evaluated (m : Weights ι) (a : ι → ℝ) : Prop :=
    ∀ i, |m.riskAt a (a i) - grid 900 (1 / 40) (integrand false (m.ordinate a) (a i))| ≤
            1e-24 ∧
        |m.slope a (a i) - grid 900 (1 / 40) (integrand true (m.ordinate a) (a i))| ≤
            1e-24

theorem evaluate (m : Weights ι) {a : ι → ℝ} (h : m.total ≤ 1) (ha : ∀ i, |a i| ≤ 5) :
        Evaluated m a := by
    have d : Bounded (m.cloud a) 5 := by
        refine ⟨by norm_num, (m.mass a).trans_le h, ?_⟩
        exact (m.within (x := a) (l := -5) (r := 5) (fun i => abs_le.mp (ha i))).bound.mono
            (fun _ u => abs_le.mpr u)
    intro i
    have e (s : Bool) := grid_bound s d (ha i)
    simp only [← Weights.ordinate_eq] at e
    have r : m.riskAt a (a i) = ∫ x, integrand false (m.ordinate a) (a i) x := by
        rw [Weights.riskAt, noise, integral_gaussianReal_eq_integral_smul one_ne_zero,
            ← integral_add_left_eq_self (integrand false (m.ordinate a) (a i)) (a i)]
        simp only [integrand, Bool.false_eq_true, ↓reduceIte, add_sub_cancel_left, smul_eq_mul]
        rfl
    have v : m.slope a (a i) = ∫ x, integrand true (m.ordinate a) (a i) x := by
        rw [Weights.slope, noise, integral_gaussianReal_eq_integral_smul one_ne_zero,
            ← integral_add_left_eq_self (integrand true (m.ordinate a) (a i)) (a i)]
        simp only [integrand, ↓reduceIte, add_sub_cancel_left, smul_eq_mul]
        rfl
    rw [r, v]
    exact ⟨e false, e true⟩

theorem trials (d : Capture) (j : TrialIndex) :
        Evaluated (firstMass d.book j) (d.book.a j) ∧
        Evaluated (secondMass d.book j) (d.book.b j) ∧
        Evaluated ((firstMass d.book j).join (secondMass d.book j))
            (Sum.elim (d.book.a j) (d.book.b j)) := by
    have range (l : Bool) (i : Bin) : |(d.atom j l i : ℝ)| ≤ 401750 := by
        have b := d.base_bounds j l
        have a := d.atom_range j l i
        have z : 0 ≤ d.atom j l i := by omega
        have u : d.atom j l i ≤ 401750 := by omega
        rw [abs_of_nonneg (by exact_mod_cast z)]
        exact_mod_cast u
    have ha (i : Bin) : |d.book.a j i| ≤ 5 := by
        simp only [Book.a, Capture.book, Int.cast_neg, abs_div, abs_neg,
            abs_of_pos (by norm_num : (0 : ℝ) < 81920)]
        linarith only [range true i]
    have hb (i : Bin) : |d.book.b j i| ≤ 5 := by
        simp only [Book.b, Capture.book, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 81920)]
        linarith only [range false i]
    have u : (firstMass d.book j).total + (secondMass d.book j).total = 1 := by
        simp only [firstMass, secondMass, Weights.total_scale, Mesh.unit]
        ring
    refine ⟨evaluate _ (by linarith only [u, (secondMass d.book j).positive]) ha,
        evaluate _ (by linarith only [u, (firstMass d.book j).positive]) hb, evaluate _ ?_ ?_⟩
    · simp only [Weights.join, Weights.total, Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr]
      exact u.le
    rintro (i | i)
    · exact ha i
    exact hb i

def gridLoss (m : Weights ι) (a : ι → ℝ) :=
    ∑ i, m.w i * grid 900 (1 / 40) (integrand false (m.ordinate a) (a i))

def gridSlope (m : Weights ι) (a : ι → ℝ) (x : ℝ) :=
    grid 900 (1 / 40) (integrand true (m.ordinate a) x)

omit [Nonempty ι] in
private theorem weighted {m : Weights ι} {x y : ι → ℝ} {e : ℝ}
        (h : ∀ i, |x i - y i| ≤ e) :
        |(∑ i, m.w i * x i) - ∑ i, m.w i * y i| ≤ m.total * e := by
    rw [← Finset.sum_sub_distrib, Weights.total, Finset.sum_mul]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    apply Finset.sum_le_sum
    intro i _
    rw [← mul_sub, abs_mul, abs_of_pos (m.pos i)]
    exact mul_le_mul_of_nonneg_left (h i) (m.pos i).le

omit [Nonempty ι] in
private theorem loss_error {m : Weights ι} {a : ι → ℝ} (h : Evaluated m a) :
        |m.mmse a - gridLoss m a| ≤ m.total * 1e-24 :=
    weighted (fun i => (h i).1)

private theorem centered_error {m : Weights Bin} {g u : Bin → ℝ}
        (h : ∀ i, |g i - u i| ≤ 2e-24) (i : Bin) :
        |m.center g i - m.center u i| ≤ 4e-24 := by
    have w := weighted (m := m) h
    rw [← m.mass_mean, ← m.mass_mean, ← mul_sub, abs_mul, abs_of_pos m.positive] at w
    have b := le_of_mul_le_mul_left w m.positive
    unfold Weights.center
    rw [abs_le] at *
    constructor <;> linarith only [b, abs_le.mp (h i)]

/-- Round the centered derivative outwards before squaring. This subtracts
an upper bound on the penalty without assuming any bound on its slope. -/
def charge (m : Weights Bin) (a u : Bin → ℝ) :=
    ∑ i, m.w i * (0.125 * m.center a i ^ 2 +
        2 * (|m.center u i - 0.25 * m.center a i| + 4e-24) ^ 2)

private theorem charge_le (m : Weights Bin) (a : Bin → ℝ) {g u : Bin → ℝ}
        (h : ∀ i, |g i - u i| ≤ 2e-24) :
        (∑ i, m.w i * (0.125 * m.center a i ^ 2 +
            2 * (m.center g i - 0.25 * m.center a i) ^ 2)) ≤ charge m a u := by
    apply Finset.sum_le_sum
    intro i _
    apply mul_le_mul_of_nonneg_left _ (m.pos i).le
    apply add_le_add le_rfl
    apply mul_le_mul_of_nonneg_left _ (by norm_num)
    apply sq_le_sq.mpr
    rw [abs_of_nonneg (by positivity : 0 ≤ |_| + (4e-24 : ℝ))]
    have e := abs_le.mp (centered_error (m := m) h i)
    have p := abs_le.mp (le_refl |m.center u i - 0.25 * m.center a i|)
    exact abs_le.mpr ⟨by linarith only [e, p], by linarith only [e, p]⟩

def finiteQuote (m n : Weights Bin) (a b : Bin → ℝ) : Quote :=
    let w := m.join n
    let t := Sum.elim a b
    let u i := gridSlope w t (a i) - gridSlope m a (a i) / 2
    let v i := gridSlope w t (b i) - gridSlope n b (b i) / 2
    let rate := ∑ i, m.w i * u i
    let gap := n.mean b - m.mean a
    let base := gridLoss w t - gridLoss m a / 2 - gridLoss n b / 2 -
        charge m a u - charge n b v + rate * gap - 2e-24 * (1 + |gap|)
    ⟨base, rate + 2e-24, sensitivity m a u, sensitivity n b v⟩

structure Checked (p q : Quote) : Prop where
    base : p.intercept + 1.2e-10 ≤ q.intercept
    rate : q.slope ≤ p.slope
    first : ∀ i, |p.left i - q.left i| + 16e-24 ≤ 0.51 / 2 ^ 30
    second : ∀ i, |p.right i - q.right i| + 16e-24 ≤ 0.51 / 2 ^ 30

private theorem vector_bound (m : Weights Bin) (a : Bin → ℝ) {g u p : Bin → ℝ}
        (h : ∀ i, |g i - u i| ≤ 2e-24)
        (v : ∀ i, |p i - sensitivity m a u i| + 16e-24 ≤ 0.51 / 2 ^ 30) (i : Bin) :
        |p i - sensitivity m a g i| ≤ 0.51 / 2 ^ 30 := by
    refine (abs_sub_le (p i) (sensitivity m a u i) _).trans (le_trans ?_ (v i))
    apply add_le_add le_rfl
    have e := abs_le.mp (centered_error (m := m) h i)
    unfold sensitivity
    exact abs_le.mpr ⟨by linarith only [e], by linarith only [e]⟩

theorem Checked.below {m n : Weights Bin} {a b : Bin → ℝ} {p : Quote}
        (check : Checked p (finiteQuote m n a b)) (mass : m.total + n.total = 1)
        (l : Evaluated m a) (r : Evaluated n b)
        (w : Evaluated (m.join n) (Sum.elim a b)) : p.Below (coefficients m n a b) := by
    let M := m.join n
    let t := Sum.elim a b
    let g i := M.slope t (a i) - m.slope a (a i) / 2
    let h i := M.slope t (b i) - n.slope b (b i) / 2
    let u i := gridSlope M t (a i) - gridSlope m a (a i) / 2
    let v i := gridSlope M t (b i) - gridSlope n b (b i) / 2
    have f (i : Bin) : |g i - u i| ≤ 2e-24 := by
        have e : |M.slope t (a i) - gridSlope M t (a i)| ≤ 1e-24 := (w (.inl i)).2
        have j : |m.slope a (a i) - gridSlope m a (a i)| ≤ 1e-24 := (l i).2
        unfold g u
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp e, abs_le.mp j]
    have k (i : Bin) : |h i - v i| ≤ 2e-24 := by
        have e : |M.slope t (b i) - gridSlope M t (b i)| ≤ 1e-24 := (w (.inr i)).2
        have j : |n.slope b (b i) - gridSlope n b (b i)| ≤ 1e-24 := (r i).2
        unfold h v
        rw [abs_le]
        constructor <;> linarith only [abs_le.mp e, abs_le.mp j]
    have rate : |(∑ i, m.w i * g i) - ∑ i, m.w i * u i| ≤ 2e-24 :=
        (weighted (m := m) f).trans (by linarith only [mass, n.positive])
    have se : (∑ i, m.w i * g i) ≤ (∑ i, m.w i * u i) + 2e-24 :=
        sub_le_iff_le_add'.mp (abs_le.mp rate).2
    have slope := check.rate
    simp only [finiteQuote] at slope
    refine ⟨check.base.trans ?_, ?_,
        vector_bound m a f check.first, vector_bound n b k check.second⟩
    · have both : M.total = 1 := by
          simp only [M, Weights.join, Weights.total, Fintype.sum_sum_type,
              Sum.elim_inl, Sum.elim_inr]
          exact mass
      have x : |M.mmse t - gridLoss M t| ≤ 1e-24 := (loss_error w).trans
          (by rw [show (m.join n).total = 1 from both, one_mul])
      have y := mul_le_mul_of_nonneg_right rate (abs_nonneg (n.mean b - m.mean a))
      rw [← abs_mul] at y
      simp only [coefficients, Weights.quote, Pi.zero_apply, zero_mul, add_zero, sub_zero]
      change gridLoss M t - gridLoss m a / 2 - gridLoss n b / 2 -
          charge m a u - charge n b v + (∑ i, m.w i * u i) * (n.mean b - m.mean a) -
          2e-24 * (1 + |n.mean b - m.mean a|) ≤ _
      linarith only [mass, (abs_le.mp x).1, (abs_le.mp (loss_error l)).2,
          (abs_le.mp (loss_error r)).2, charge_le m a f, charge_le n b k, (abs_le.mp y).1]
    simp only [coefficients]
    exact se.trans slope

theorem trial_below {p : Quote} {d : Capture} {j : TrialIndex}
        (h : Checked p (finiteQuote (firstMass d.book j) (secondMass d.book j)
            (d.book.a j) (d.book.b j))) : p.Below (recorded d.book j) := by
    obtain ⟨l, r, w⟩ := trials d j
    apply h.below _ l r w
    simp only [firstMass, secondMass, Weights.total_scale, Mesh.unit]
    ring

end
end Witsenhausen.Anchor.Discharge.ShapeCert.Quadrature
