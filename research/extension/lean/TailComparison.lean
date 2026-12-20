import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
Scalar comparison for the two infinite continuations at the Gaussian anchor.
The allowances include the forced and spectral comparisons at the anchor.
The posterior, curvature, localization and integral bounds are hypotheses here.
The inequalities use outward coordinates. Interchange the two solutions at a
given index as needed to orient the outgoing action difference nonnegatively.
-/

namespace Witsenhausen.Tail

/-- Bound for the normalized velocities of the two posterior profiles. -/
noncomputable def profiles (x : ℝ) : ℝ := 0.75002 + 0.07 * |x| / 8.4

/-- Debits after applying the cost tie at the current jump. -/
noncomputable def price (x : ℝ) : ℝ :=
  0.149 + (0.0017 + 0.004 + 0.44 * 0.07302) / (0.08 * 8.4) +
    0.04417 / 0.08 *
      (0.17 * |x| / 8.4 + 0.19 * (25/24) / 8.4 + 4.4 * profiles x / 8.4 ^ 2)

/-- Coefficient of the change of the ratio of the forces at two signals. -/
noncomputable def strength (x : ℝ) : ℝ :=
  0.04417 * (1.27 * |x| + 1.91 * (25/24) + 10.32 * profiles x / 8.4)

/-- A comparison row at one jump. The first three arguments are the normalized
absolute action change, signed cut change, and norm of the profile change.
The crossing variable x is the signed crossing change times the smaller gap. -/
structure Row (u w shape : ℝ) where
  x : ℝ
  gap : ℝ
  beta : ℝ
  factor : ℝ
  mass : ℝ
  c : ℝ
  tau : ℝ
  t : ℝ
  prev : ℝ
  force : ℝ
  e : ℝ
  chi : ℝ
  p : ℝ
  hu : 0 ≤ u ∧ u ≤ 1
  hw : |w| ≤ 1
  gap_min : 8.4 ≤ gap
  beta_range : 1.81 ≤ beta ∧ beta ≤ 3.09
  factor_range : 1.99 ≤ factor ∧ factor ≤ 2.47
  mass_range : 0 ≤ mass ∧ mass ≤ 1
  crossing_lower : 2.51 ≤ c
  t_range : 0 ≤ t ∧ t ≤ 0.60 * (1 - tau) ∧ t ≤ 0.684 - 1.315 * tau
  earlier : |prev| ≤ 1 / 24
  forcing : |force| ≤ 0.07302 / 0.08
  end_width : 0 ≤ e ∧ e ≤ 0.054
  risk_coeff : -0.004 / 8.4 ≤ chi ∧ chi ≤ 0.44 / 8.4
  shift : 0.41 ≤ p ∧ p ≤ 0.55
  log_secant :
    |c*x - mass*(factor*(u-prev)-beta*(u-w+force))| ≤
      6.1 * profiles x / 8.4
  tie : |(1-e+chi)*w-(p+chi)*u| ≤ price x
  crossing : |(1-tau)*u-t*w-x/gap| ≤ 0.0892 + 0.006 * |x| / 8.4
  profile :
    1.85 * 0.04 * shape ≤
      max (0.0021 + (0.151 + 0.30 + strength x) / 23 + 0.24 * (0.08 * |u-w| + 0.07302))
        ((0.001 + 0.10 + 0.20 + 0.07302 + (0.08 * |u-w| + 0.07302) + 0.21 * strength x) / 8)

namespace Row

variable {u w s : ℝ} (r : Row u w s)

theorem size : |r.x| ≤ 3.06 := by
  have hf : |r.factor - r.beta| ≤ 1.10 := by
    obtain ⟨a, b⟩ := r.factor_range
    obtain ⟨c, d⟩ := r.beta_range
    rw [abs_le]
    constructor <;> linarith
  have hn : 0 ≤ r.factor := by linarith [r.factor_range.1]
  have hp : 0 ≤ r.beta := by linarith [r.beta_range.1]
  have bounded :
      |r.factor*(u-r.prev) - r.beta*(u-w+r.force)| ≤
        1.10 + 2.47 * (1 / 24) + 3.09 * (1 + 0.07302 / 0.08) := by
    rw [show r.factor*(u-r.prev) - r.beta*(u-w+r.force) =
        ((r.factor-r.beta)*u - r.factor*r.prev) + r.beta*(w-r.force) by ring]
    refine (abs_add_le ..).trans (add_le_add ?_ ?_)
    · refine (abs_sub ..).trans (add_le_add ?_ ?_)
      · rw [abs_mul, abs_of_nonneg r.hu.1]
        exact (mul_le_mul hf r.hu.2 r.hu.1 (by norm_num)).trans (by norm_num)
      · rw [abs_mul, abs_of_nonneg hn]
        exact mul_le_mul r.factor_range.2 r.earlier (abs_nonneg _) (by norm_num)
    · rw [abs_mul, abs_of_nonneg hp]
      exact mul_le_mul r.beta_range.2
        ((abs_sub ..).trans (add_le_add r.hw r.forcing)) (abs_nonneg _) (by norm_num)
  have h := r.log_secant
  have h' := abs_sub_abs_le_abs_sub (r.c*r.x)
    (r.mass*(r.factor*(u-r.prev)-r.beta*(u-w+r.force)))
  rw [abs_mul, abs_of_nonneg (by linarith [r.crossing_lower] : 0 ≤ r.c),
      abs_mul, abs_of_nonneg r.mass_range.1] at h'
  have small := mul_le_of_le_one_left (abs_nonneg
    (r.factor*(u-r.prev)-r.beta*(u-w+r.force))) r.mass_range.2
  unfold profiles at h
  have hi := mul_le_mul_of_nonneg_right r.crossing_lower (abs_nonneg r.x)
  norm_num at h bounded hi ⊢
  linarith only [h, h', bounded, small, hi]

theorem prices : price r.x ≤ 0.280 ∧ strength r.x ≤ 0.302 := by
  unfold price strength profiles
  have h := r.size
  norm_num at h ⊢
  constructor <;> linarith only [h]

include r

theorem cuts : |w| < 0.90 ∧ |u-w| < 0.94 := by
  have hp : 0 ≤ r.p+r.chi := by linarith [r.shift.1, r.risk_coeff.1]
  have hq : 0 < 1-r.e+r.chi := by linarith [r.end_width.2, r.risk_coeff.1]
  have hk : 0 ≤ 1-r.e-r.p := by linarith [r.end_width.2, r.shift.2]
  have tie := r.tie.trans r.prices.1
  constructor
  · have t := abs_sub_abs_le_abs_sub ((1-r.e+r.chi)*w) ((r.p+r.chi)*u)
    rw [abs_mul, abs_of_nonneg hq.le, abs_mul, abs_of_nonneg hp,
      abs_of_nonneg r.hu.1] at t
    apply (mul_lt_mul_iff_right₀ hq).mp
    linarith only [tie, t, r.end_width.2, r.risk_coeff.2, r.shift.2,
      mul_le_of_le_one_right hp r.hu.2]
  · have id : (1-r.e+r.chi)*(u-w) - (1-r.e-r.p)*u =
        -((1-r.e+r.chi)*w-(r.p+r.chi)*u) := by ring
    have t := abs_sub_abs_le_abs_sub ((1-r.e+r.chi)*(u-w)) ((1-r.e-r.p)*u)
    rw [id, abs_neg, abs_mul, abs_of_nonneg hq.le, abs_mul, abs_of_nonneg hk,
      abs_of_nonneg r.hu.1] at t
    apply (mul_lt_mul_iff_right₀ hq).mp
    linarith only [tie, t, r.end_width.1, r.end_width.2, r.risk_coeff.1,
      r.shift.1, mul_le_of_le_one_right hk r.hu.2]

theorem crossing_upper (hu : 0.98 ≤ u) : r.x / r.gap ≤ 0.28 := by
  have hw := (abs_lt.mp r.cuts.1).2
  have hprev := (abs_le.mp r.earlier).1
  have hforce := (abs_le.mp r.forcing).1
  have a : r.factor*(u-r.prev) ≤ 2.47 * (25/24) := by
    have h : u - r.prev ≤ 25/24 := by linarith [r.hu.2]
    exact (mul_le_mul_of_nonneg_left h (by linarith [r.factor_range.1])).trans
      (mul_le_mul_of_nonneg_right r.factor_range.2 (by norm_num))
  have b : -(3.09 * (0.07302 / 0.08)) + 1.81 * 0.08 ≤ r.beta*(u-w+r.force) := by
    have h : 0.08 ≤ u-w := by linarith
    linarith only [mul_le_mul_of_nonneg_left h (by linarith [r.beta_range.1] : 0 ≤ r.beta),
      mul_le_mul_of_nonneg_right r.beta_range.1 (by norm_num : (0:ℝ) ≤ 0.08),
      mul_le_mul_of_nonneg_left hforce (by linarith [r.beta_range.1] : 0 ≤ r.beta),
      mul_le_mul_of_nonneg_right r.beta_range.2
        (by norm_num : (0:ℝ) ≤ 0.07302 / 0.08)]
  have h : r.mass*(r.factor*(u-r.prev)-r.beta*(u-w+r.force)) ≤ 5.25 := by
    have t : r.factor*(u-r.prev)-r.beta*(u-w+r.force) ≤ 5.25 := by
      norm_num at a b ⊢
      linarith only [a,b]
    exact (mul_le_mul_of_nonneg_left t r.mass_range.1).trans
      (mul_le_of_le_one_left (by norm_num) r.mass_range.2)
  have log := (abs_le.mp r.log_secant).2
  have bnd : r.x ≤ 2.35 := by
    by_contra! hx
    have cs := mul_le_mul_of_nonneg_right r.crossing_lower
      (by linarith : 0 ≤ r.x)
    have mag := r.size
    unfold profiles at log
    norm_num at log h cs hx mag
    linarith only [log,h,cs,hx,mag]
  apply (div_le_iff₀ (by linarith [r.gap_min] : 0 < r.gap)).mpr
  linarith only [bnd,r.gap_min]

theorem action : u < 0.98 := by
  by_contra! hu
  obtain ⟨ht, h₁, h₂⟩ := r.t_range
  have hl : 0.38 < (1-r.tau)*u - r.t*w := by
    have a := mul_le_mul_of_nonneg_left hu (by linarith : 0 ≤ 1-r.tau)
    have b := mul_le_mul_of_nonneg_left (abs_lt.mp r.cuts.1).2.le ht
    by_cases h : r.tau ≤ 0.118
    · linarith only [a,b,h₁,h]
    · linarith only [a,b,h₂,h]
  have cross := (abs_le.mp r.crossing).2
  have mag := r.size
  have high := r.crossing_upper hu
  norm_num at cross mag high hl
  linarith only [cross,mag,high,hl]

theorem continuous_shape : s < 0.99 := by
  have h := r.profile
  have t := r.prices.2
  have d := r.cuts.2
  norm_num at h t d ⊢
  rcases h with h|h <;> linarith only [t,h,d]

theorem improve : max u (max |w| s) < 0.99 := by
  rw [max_lt_iff, max_lt_iff]
  exact ⟨by linarith [r.action], by linarith [r.cuts.1], r.continuous_shape⟩

end Row

/-- No positive metric supremum survives all rows, even if the index set
is infinite and a profile supremum is approached near a moving endpoint. -/
theorem no_positive_supremum {ι : Type*} (d : ℝ) (hd : 0 < d)
    (u w profile : ι → ℝ)
    (rows : ∀ i, Row (u i) (w i) (profile i))
    (top : IsLUB (Set.range fun i ↦ d * max (u i) (max |w i| (profile i))) d) :
    False := by
  have upper : d ≤ d * 0.99 := by
    apply top.2
    rintro _ ⟨i, rfl⟩
    exact mul_le_mul_of_nonneg_left (rows i).improve.le hd.le
  linarith

/-- Conditional uniqueness on any class admitting the comparison.
The separation hypothesis is supplied by the interior inverse for zero
tail distance, with representatives chosen up to null sets. -/
theorem unique_of_rows {α ι : Type*} (root : α → Prop) (dist : α → α → ℝ)
    (sep : ∀ a b, root a → root b → a ≠ b → 0 < dist a b)
    (compare : ∀ a b, root a → root b → 0 < dist a b →
      ∃ u w s : ι → ℝ, (∀ i, Nonempty (Row (u i) (w i) (s i))) ∧
        IsLUB (Set.range fun i ↦ dist a b * max (u i) (max |w i| (s i))) (dist a b)) :
    ∀ a b, root a → root b → a = b := by
  intro a b ha hb
  by_contra h
  have hd := sep a b ha hb h
  obtain ⟨u,w,s,rows,top⟩ := compare a b ha hb hd
  exact no_positive_supremum _ hd u w s (fun i ↦ Classical.choice (rows i)) top

/-- The cost of the earlier history stays bounded relative to the next
gap when weighted by powers of 24. -/
theorem history_step (a b length d old new : ℝ)
    (hb : 0 ≤ b) (hd : 0 ≤ d)
    (ratio : 0.41 * a ≤ 0.65 * b) (size : length ≤ 1.24 * b)
    (start : |old| ≤ 0.147 * a * d)
    (step : |new| ≤ |old| + (a + 0.054 * b + 1.32 * length) * d) :
    |new| ≤ 0.147 * b * (24*d) := by
  linarith only [step, start, mul_nonneg hb hd, mul_le_mul_of_nonneg_right ratio hd,
    mul_le_mul_of_nonneg_right size hd]

/-- Exact difference of the equations tying the preceding branch to the
outgoing branch, including the remainder from the integrated input shifts. -/
theorem tie_difference (t₁ t₂ b₁ b₂ r₁ r₂ c₁ c₂ i₁ i₂ z : ℝ)
    (h₁ : c₁ + t₁^2 / 25 - 2*i₁ / 25 = (b₁-t₁)^2 / 25 + r₁)
    (h₂ : c₂ + t₂^2 / 25 - 2*i₂ / 25 = (b₂-t₂)^2 / 25 + r₂) :
    ((b₁+b₂)/2-z)*(t₁-t₂) - (b₁+b₂-t₁-t₂)/2*(b₁-b₂) - 25/2*(r₁-r₂) =
      i₁-i₂ - z*(t₁-t₂) - 25/2*(c₁-c₂) := by
  linear_combination 25/2*h₁ - 25/2*h₂

/-- The force equation at the initial signal fixes the amplitude shared
by the risk and the rest of the force profile. -/
theorem eliminate_amplitude (p h x u a f f₀ e e₀ b q j j₀ r : ℝ)
    (hj : j₀ ≠ 0)
    (zero : 2*h/25 = f₀ + a*j₀ + e₀)
    (force : 2*(h+u-x)/25 = f + a*j + e)
    (cost : r = b + a*q)
    (hp : p = 2*h/25 - f₀ - e₀) :
    r = b + p*(q/j₀) ∧ 2*(u-x)/25 = f-f₀ + e-e₀ + p*(j/j₀-1) := by
  have eq : p = a*j₀ := by linarith only [zero,hp]
  rw [eq]
  constructor
  · rw [cost]
    field_simp
  · have h' : a*j₀*(j/j₀-1) = a*j - a*j₀ := by field_simp
    rw [h']
    linarith only [zero,force]

/-- Test-signal squared loss and its first variation when a new population
is added to an existing posterior. -/
theorem posterior_increment (u p a b da db l r : ℝ) :
    let g := a+p*(b-a)
    let dh := p*(db-da)+p*(1-p)*(b-a)*(r-l)
    (u-g)^2-(u-a)^2 = p*(b-a)*(g+a-2*u) ∧
    -2*(u-g)*(da+dh)+2*(u-a)*da = 2*p*(b-a)*da + 2*(g-u)*dh := by
  dsimp
  constructor <;> ring

end Witsenhausen.Tail
