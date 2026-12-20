import LinkA.Statement
import Mathlib.Tactic

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal

namespace Witsenhausen.Parameters

structure Policy where
  signal : ℝ → ℝ
  receiver : ℝ → ℝ
  measurable_signal : Measurable signal
  measurable_receiver : Measurable receiver

noncomputable section

namespace Policy

variable (p : Policy)

def moveLoss (x : ℝ) : ℝ≥0∞ := ENNReal.ofReal ((p.signal x - x)^2)

def decodeLoss (x z : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal ((p.receiver (p.signal x + z) - p.signal x)^2)

def risk (w : ℝ≥0) (x : ℝ) : ℝ≥0∞ :=
  ∫⁻ z, w * p.moveLoss x + p.decodeLoss x z ∂gaussianReal 0 1

/-- The parameters are source variance and movement weight (k squared). -/
def cost (v w : ℝ≥0) : ℝ≥0∞ := ∫⁻ x, p.risk w x ∂gaussianReal 0 v

def value (v w : ℝ≥0) : ℝ≥0∞ := ⨅ q : Policy, q.cost v w

theorem measurable_move : Measurable p.moveLoss :=
  ENNReal.measurable_ofReal.comp ((p.measurable_signal.sub measurable_id).pow_const _)

theorem measurable_decode : Measurable (fun q : ℝ × ℝ ↦ p.decodeLoss q.1 q.2) := by
  unfold decodeLoss
  have hs := p.measurable_signal
  have hg := p.measurable_receiver
  fun_prop

theorem measurable_risk (w : ℝ≥0) : Measurable (p.risk w) :=
  ((measurable_const.mul (p.measurable_move.comp measurable_fst)).add
    p.measurable_decode).lintegral_prod_right'

def movement (v : ℝ≥0) : ℝ≥0∞ := ∫⁻ x, p.moveLoss x ∂gaussianReal 0 v

def distortion (v : ℝ≥0) : ℝ≥0∞ :=
  ∫⁻ x, ∫⁻ z, p.decodeLoss x z ∂gaussianReal 0 1 ∂gaussianReal 0 v

theorem cost_eq (v w : ℝ≥0) :
    p.cost v w = w * p.movement v + p.distortion v := by
  have h (x : ℝ) : p.risk w x =
      w * p.moveLoss x + ∫⁻ z, p.decodeLoss x z ∂gaussianReal 0 1 := by
    rw [risk, lintegral_add_left measurable_const]
    simp
  simp_rw [cost, h]
  rw [lintegral_add_left (measurable_const.mul p.measurable_move),
    lintegral_const_mul _ p.measurable_move]
  rfl

theorem anchor_cost : p.cost 25 (1/25) = gaussianCost p.signal p.receiver := by
  unfold cost risk moveLoss decodeLoss gaussianCost
  apply lintegral_congr
  intro x
  apply lintegral_congr
  intro z
  rw [ENNReal.ofReal_add (by positivity) (sq_nonneg _), div_eq_inv_mul (α := ℝ),
    ENNReal.ofReal_mul (by positivity)]
  rw [ENNReal.ofReal_inv_of_pos (by norm_num : (0 : ℝ) < 25)]
  norm_num

theorem weighted_cost (v w₀ w₁ a b : ℝ≥0) (hab : a + b = 1) :
    p.cost v (a*w₀ + b*w₁) = a*p.cost v w₀ + b*p.cost v w₁ := by
  simp only [cost_eq, ENNReal.coe_add, ENNReal.coe_mul]
  have hone : (a : ℝ≥0∞) + b = 1 := by exact_mod_cast hab
  calc
    _ = (a * w₀ + b * w₁ : ℝ≥0∞) * p.movement v +
        ((a : ℝ≥0∞) + b) * p.distortion v := by rw [hone, one_mul]
    _ = _ := by ring

/-- Two universal lower bounds at one source variance enclose the entire chord. -/
theorem lower_chord (v w₀ w₁ a b : ℝ≥0) (hab : a + b = 1) (L₀ L₁ : ℝ≥0∞)
    (h₀ : L₀ ≤ value v w₀) (h₁ : L₁ ≤ value v w₁) :
    a*L₀ + b*L₁ ≤ value v (a*w₀ + b*w₁) := by
  apply le_iInf
  intro q
  rw [q.weighted_cost v w₀ w₁ a b hab]
  exact add_le_add (mul_le_mul_left' (h₀.trans (iInf_le _ q)) _)
    (mul_le_mul_left' (h₁.trans (iInf_le _ q)) _)

/-- Bounds for the two expectations of a single feasible policy give an upper line. -/
theorem upper_line (v w : ℝ≥0) (M D : ℝ≥0∞)
    (hM : p.movement v ≤ M) (hD : p.distortion v ≤ D) :
    value v w ≤ w*M + D := by
  apply (iInf_le _ p).trans
  rw [p.cost_eq]
  exact add_le_add (mul_le_mul_left' hM _) hD

/-- Restrict only the receiver. A witness approximating the unrestricted
value gives the upper error of the restricted optimization. -/
theorem receiver_model_bounds (v w : ℝ≥0) (allowed : (ℝ → ℝ) → Prop)
    (err : ℝ≥0∞) (hq : allowed p.receiver) (hc : p.cost v w ≤ value v w + err) :
    let restricted := ⨅ q : {q : Policy // allowed q.receiver}, q.1.cost v w
    value v w ≤ restricted ∧ restricted ≤ value v w + err := by
  dsimp only
  constructor
  · exact le_iInf fun q ↦ iInf_le _ q.1
  · exact (iInf_le (fun q : {q : Policy // allowed q.receiver} ↦ q.1.cost v w)
      ⟨p, hq⟩).trans hc

def translate (t : ℝ) : Policy where
  signal x := p.signal (t + x) - t
  receiver y := p.receiver (t + y) - t
  measurable_signal := (p.measurable_signal.comp (measurable_id.const_add t)).sub_const t
  measurable_receiver := (p.measurable_receiver.comp (measurable_id.const_add t)).sub_const t

theorem translated_risk (w : ℝ≥0) (t x : ℝ) :
    (p.translate t).risk w x = p.risk w (t + x) := by
  unfold risk
  apply lintegral_congr
  intro z
  simp only [moveLoss, decodeLoss, translate]
  rw [show t + (p.signal (t + x) - t + z) = p.signal (t + x) + z by ring,
    show p.signal (t + x) - t - x = p.signal (t + x) - (t + x) by ring,
    sub_sub_sub_cancel_right]

/-- A translated lower profile and an unrestricted source floor can be
combined pointwise before adding further Gaussian source variance. -/
theorem source_obstacle_step (v d w : ℝ≥0) (b : ℝ → ℝ≥0∞)
    (hb : ∀ t, b t ≤ ∫⁻ x, p.risk w (t+x) ∂gaussianReal 0 v) :
    (∫⁻ t, max (value v w) (b t) ∂gaussianReal 0 d) ≤ p.cost (v+d) w := by
  calc
    _ ≤ ∫⁻ t, ∫⁻ x, p.risk w (t+x) ∂gaussianReal 0 v ∂gaussianReal 0 d := by
      apply lintegral_mono
      intro t
      apply max_le _ (hb t)
      simpa only [cost, translated_risk] using
        (iInf_le (fun q : Policy ↦ q.cost v w) (p.translate t))
    _ = _ := by
      rw [← Measure.lintegral_conv (p.measurable_risk w), gaussianReal_conv_gaussianReal,
        zero_add, add_comm d v, cost]

/-- Increasing Gaussian source variance can only increase the optimal cost.
The shift translates both decisions, leaving the independent unit noise unchanged. -/
theorem value_mono_variance (w : ℝ≥0) {v₀ v₁ : ℝ≥0} (hv : v₀ ≤ v₁) :
    value v₀ w ≤ value v₁ w := by
  obtain ⟨d, rfl⟩ := exists_add_of_le hv
  apply le_iInf
  intro q
  have shift (t : ℝ) : value v₀ w ≤
      ∫⁻ x, q.risk w (t + x) ∂gaussianReal 0 v₀ := by
    simpa only [cost, translated_risk] using
      (iInf_le (fun p : Policy ↦ p.cost v₀ w) (q.translate t))
  calc
    _ = ∫⁻ _ : ℝ, value v₀ w ∂gaussianReal 0 d := by simp
    _ ≤ ∫⁻ t, ∫⁻ x, q.risk w (t + x) ∂gaussianReal 0 v₀ ∂gaussianReal 0 d :=
      lintegral_mono shift
    _ = q.cost (v₀ + d) w := by
      rw [← Measure.lintegral_conv (q.measurable_risk w), gaussianReal_conv_gaussianReal,
        zero_add, add_comm d v₀, cost]

end Policy

/-- A cost floor on one unnormalized subsource adds to a pointwise
charge on the rest of a dominated source mixture. -/
theorem source_cut_lower {μ ν σ : Measure ℝ} {f b : ℝ → ℝ≥0∞}
    {L : ℝ≥0∞} (hdom : μ + ν ≤ σ) (hcore : L ≤ ∫⁻ x, f x ∂μ)
    (htail : ∀ x, b x ≤ f x) :
    L + (∫⁻ x, b x ∂ν) ≤ ∫⁻ x, f x ∂σ := by
  calc
    _ ≤ (∫⁻ x, f x ∂μ) + ∫⁻ x, f x ∂ν := add_le_add hcore (lintegral_mono htail)
    _ = ∫⁻ x, f x ∂(μ+ν) := (lintegral_add_measure f μ ν).symm
    _ ≤ _ := lintegral_mono' hdom le_rfl

/-- Interpolating a unit-variance Gaussian mean multiplies the density chord
by at most the exponential of one eighth of the squared displacement. -/
theorem gaussian_chord (x y t : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    Real.exp (-((1-t)*x+t*y)^2/2) ≤
      Real.exp ((x-y)^2/8)*((1-t)*Real.exp (-x^2/2)+t*Real.exp (-y^2/2)) := by
  have h := sub_nonneg.mpr ht'
  have hj : Real.exp ((1-t)*(-x^2/2)+t*(-y^2/2)) ≤
      (1-t)*Real.exp (-x^2/2)+t*Real.exp (-y^2/2) :=
    convexOn_exp.2 (Set.mem_univ _) (Set.mem_univ _) h ht (by ring)
  have hc : t*(1-t)*(x-y)^2/2 ≤ (x-y)^2/8 := by
    nlinarith [sq_nonneg ((t-1/2)*(x-y))]
  rw [show -((1-t)*x+t*y)^2/2 =
    t*(1-t)*(x-y)^2/2+((1-t)*(-x^2/2)+t*(-y^2/2)) by ring, Real.exp_add]
  exact mul_le_mul (Real.exp_le_exp.mpr hc) hj (Real.exp_pos _).le (Real.exp_pos _).le

/-- The exact best-response change when a cheaper price is transported to
a proxy source coordinate at a more expensive price. -/
theorem proxy_tilt (r : ℝ → ℝ) (x s u q w : ℝ) :
    (w*(u-(q*x+(1-q)*s))^2+r u) - (w*(s-(q*x+(1-q)*s))^2+r s) =
      (q*w*(u-x)^2+r u)-(q*w*(s-x)^2+r s)+(1-q)*w*(u-s)^2 := by ring

/-- The same action minimizes the more expensive problem at its proxy source. -/
theorem proxy_minimizer (r : ℝ → ℝ) (x s q w : ℝ) (hw : 0 ≤ w) (hq : q ≤ 1)
    (hs : ∀ u, q*w*(s-x)^2+r s ≤ q*w*(u-x)^2+r u) (u : ℝ) :
    w*(s-(q*x+(1-q)*s))^2+r s ≤ w*(u-(q*x+(1-q)*s))^2+r u := by
  have h := proxy_tilt r x s u q w
  linarith only [h, hs u, mul_nonneg (mul_nonneg (sub_nonneg.mpr hq) hw) (sq_nonneg (u-s))]

/-- The two movement stages exactly recover the cheaper physical price. -/
theorem proxy_movement (x s q w : ℝ) (hq : q < 1) :
    w*(s-(q*x+(1-q)*s))^2+(q*w/(1-q))*((q*x+(1-q)*s)-x)^2 =
      q*w*(s-x)^2 := by
  field_simp [ne_of_gt (sub_pos.mpr hq)]
  ring

/-- A lower curvature price after minimizing over the proxy displacement. -/
theorem proxy_curvature (a b d j : ℝ) (hs : 0 < a+b) :
    a*b/(a+b)*d^2 ≤ a*j^2+b*(d-j)^2 := by
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ hs).2
  nlinarith only [sq_nonneg ((a+b)*j-b*d)]

/-- An ordinary displacement bound at the lower price can be tested at
any virtual coordinate with the same oriented risk increment. -/
theorem higher_price_movement (μ w t d j : ℝ) (h : w < μ) :
    w*(t-j)^2 - w*μ/(μ-w)*(d-j)^2 ≤ μ*(t-d)^2 := by
  rw [sub_le_iff_le_add, div_mul_eq_mul_div, ← sub_le_iff_le_add']
  apply (le_div_iff₀ (sub_pos.mpr h)).2
  nlinarith only [sq_nonneg ((μ-w)*t-μ*d+w*j)]

/-- A nondecreasing receiver constrained below the identity to the left
of the signal pays the squared distance to the closer of two bounds. -/
theorem one_sided_clip (s y a g : ℝ) (hy : y ≤ s) (ha : a ≤ s)
    (hg : g ≤ max y a) :
    (min (s-y) (s-a))^2 ≤ (s-g)^2 := by
  apply pow_le_pow_left₀ (le_min (sub_nonneg.mpr hy) (sub_nonneg.mpr ha))
  rcases le_total y a with h | h
  · rw [max_eq_right h] at hg
    exact (min_le_right _ _).trans (sub_le_sub_left hg s)
  · rw [max_eq_left h] at hg
    exact (min_le_left _ _).trans (sub_le_sub_left hg s)

/-- The radial tail comparison gives a scalar upper bound on the normalized cost. -/
theorem radial_tail_budget (q v : ℝ) (hv : 0 < v)
    (h : 1+q ≤ (1-q^2)/2 + Real.sqrt (((1-q^2)/2)^2+1/v)) :
    q*(1+q)^2*v ≤ 1 := by
  have hle : (1+q)^2/2 ≤ Real.sqrt (((1-q^2)/2)^2+1/v) := by nlinarith only [h]
  have hs := pow_le_pow_left₀ (by positivity : 0 ≤ (1+q)^2/2) hle 2
  rw [Real.sq_sqrt (by positivity)] at hs
  apply (le_div_iff₀ hv).mp
  nlinarith only [hs]

/-- The remaining normalized receiver budget, uniformly over occupied actions. -/
theorem tail_residual_budget (a q : ℝ) :
    (q^2-(a-1)^2)*(1-q^2) ≤ q^2*a^2 := by
  nlinarith only [sq_nonneg (a-1+q^2)]

theorem support_gap_midpoint (a b s : ℝ) (hab : a ≤ b) (hs : s ≤ a ∨ b ≤ s) :
    ((b-a)/2)^2 ≤ (s-(a+b)/2)^2 := by
  rcases hs with h | h
  · nlinarith only [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr (h.trans hab))]
  · nlinarith only [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr (hab.trans h))]

/-- Conditional averaging at mean m drops the last term. The product
in the first term is nonnegative for a signal outside the open gap. -/
theorem support_gap_variance (a b m s : ℝ) :
    (s-m)^2-(m-a)*(b-m) = (s-a)*(s-b)+(a+b-2*m)*(s-m) := by ring

/-- Gaussian radial support of the affine cap on the unmodified signal. -/
theorem radial_ellipse_support (a u z v : ℝ) (hv : 0 < v) (h : u^2+v*z^2 ≤ 1) :
    a*u+z ≤ Real.sqrt (a^2+1/v) := by
  have hn : 0 ≤ a^2+1/v := by positivity
  have hid : (a^2+1/v)*(u^2+v*z^2)-(a*u+z)^2 = (a*v*z-u)^2/v := by
    field_simp
    ring
  have hsq : (a*u+z)^2 ≤ a^2+1/v := by
    nlinarith only [hid, div_nonneg (sq_nonneg (a*v*z-u)) hv.le,
      mul_le_mul_of_nonneg_left h hn]
  apply (le_abs_self _).trans
  apply (sq_le_sq₀ (abs_nonneg _) (Real.sqrt_nonneg _)).mp
  rw [sq_abs, Real.sq_sqrt hn]
  exact hsq

/-- Posterior log odds advance at least one gap length per unit observation. -/
theorem gap_log_odds (g : ℝ → ℝ) (y w a b : ℝ) (hg : HasDerivAt g w y)
    (ha : a < g y) (hb : g y < b) (hw : (g y-a)*(b-g y) ≤ w) :
    HasDerivAt (fun z ↦ Real.log (g z-a)-Real.log (b-g z))
      (w/(g y-a)+w/(b-g y)) y ∧ b-a ≤ w/(g y-a)+w/(b-g y) := by
  constructor
  · have h₁ := (hg.sub_const a).log (ne_of_gt (sub_pos.mpr ha))
    have h₂ := (hg.const_sub b).log (ne_of_gt (sub_pos.mpr hb))
    simpa [sub_eq_add_neg, neg_div] using h₁.sub h₂
  · calc
      b-a = (g y-a)*(b-g y)/(g y-a)+(g y-a)*(b-g y)/(b-g y) := by
        field_simp [ne_of_gt (sub_pos.mpr ha), ne_of_gt (sub_pos.mpr hb)]
        ring
      _ ≤ _ := add_le_add (div_le_div_of_nonneg_right hw (sub_pos.mpr ha).le)
        (div_le_div_of_nonneg_right hw (sub_pos.mpr hb).le)

/-- First contact with an upper cost barrier whose excess over q²x² is increasing. -/
theorem first_contact_secant (x T s q cx cT : ℝ) (hx : x < T)
    (henv : 2*(T-x)*s ≤ T^2-x^2+cx-cT)
    (hcost : cx-q^2*x^2 ≤ cT-q^2*T^2) :
    s ≤ (1-q^2)/2*(T+x) := by
  apply (le_of_mul_le_mul_left ?_ (sub_pos.mpr hx) : s ≤ (1-q^2)/2*(T+x))
  nlinarith only [henv, hcost]

/-- At the critical root the radial support equals the chosen tail gain. -/
theorem critical_radial_equality (q : ℝ) (hq : 0 ≤ q) (h : 25*q*(1+q)^2 = 1) :
    (1-q^2)/2 + Real.sqrt (1+25*((1-q^2)/2)^2)/5 = 1+q := by
  have he : 1+25*((1-q^2)/2)^2 = (5*((1+q)^2/2))^2 := by
    nlinarith only [h, congrArg (fun z : ℝ => q*z) h]
  rw [he, Real.sqrt_sq (by positivity)]
  ring

/-- Exchanging two equal rank masses preserves the signal law and has
this exact movement surcharge before multiplying by the common price. -/
theorem swapped_rank_movement (x y a b : ℝ) :
    (b-x)^2+(a-y)^2-((a-x)^2+(b-y)^2) = 2*(y-x)*(b-a) := by ring

/-- A fourth-power encoder decrease and Bayes projection saving can be
charged simultaneously to one alternating step. -/
theorem response_step_descent (distance rate frozen projection : ℝ)
    (hr : 0 < rate) (hf : 0 ≤ frozen)
    (h : distance^2 ≤ rate * Real.sqrt frozen) :
    distance^4 / rate^2 + projection ≤ frozen + projection := by
  apply add_le_add_right
  apply (div_le_iff₀ (sq_pos_of_pos hr)).2
  have hs := pow_le_pow_left₀ (sq_nonneg distance) h 2
  rw [mul_pow, Real.sq_sqrt hf] at hs
  nlinarith only [hs]

/-- One fixed action and noise outcome have this exact interpolation
defect in source position and vertical receiver offset. -/
theorem shifted_receiver_chord (u e x y c d t w : ℝ) :
    (1-t)*(w*(u-x)^2+(e-c)^2)+t*(w*(u-y)^2+(e-d)^2) -
    (w*(u-((1-t)*x+t*y))^2+(e-((1-t)*c+t*d))^2) =
      t*(1-t)*(w*(y-x)^2+(d-c)^2) := by ring

/-- A remote bounded receiver forces a movement-plus-error charge. -/
theorem receiver_range_price (u x g w : ℝ) (hw : 0 ≤ w) :
    w/(1+w)*(x-g)^2 ≤ w*(u-x)^2+(u-g)^2 := by
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ (by positivity : 0 < 1+w)).2
  nlinarith only [sq_nonneg ((1+w)*u-w*x-g)]

/-- Exponentially tilting the prior translates its unit-noise posterior
argument. The additive exponent on the right cancels in the quotient. -/
theorem tilted_gaussian_exponent (y s t : ℝ) :
    t*s-(y-s)^2/2 = -(y+t-s)^2/2+t*y+t^2/2 := by ring

/-- The Bayes gain from learning which of two signals generated y. -/
theorem pooled_label_variance (p q g h : ℝ) (hp : 0 < p+q) :
    p*g^2+q*h^2-(p*g+q*h)^2/(p+q) = p*q/(p+q)*(g-h)^2 := by
  field_simp [ne_of_gt hp]
  ring

/-- Sorting two signals preserves their total movement at each input. -/
theorem sorted_movement (x s t : ℝ) :
    (min s t-x)^2+(max s t-x)^2 = (s-x)^2+(t-x)^2 := by
  rcases le_total s t with h | h
  · rw [min_eq_left h, max_eq_right h]
  · rw [min_eq_right h, max_eq_left h, add_comm]

/-- Average movement saved by centering after sorting, when d is the
mean absolute difference and m is the mean of the two original means. -/
theorem sorted_center_saving (m d : ℝ) :
    ((m-d/2)^2+(m+d/2)^2)/2 = m^2+d^2/4 := by ring

/-- A decoder correction at one observation has this exact signed price. -/
theorem receiver_correction_price (signal receiver change weight : ℝ) :
    weight*((signal-(receiver+change))^2-(signal-receiver)^2) =
      weight*change*(change+2*(receiver-signal)) := by ring

/-- Endpoint prices with a common curvature charge minorize a whole
correction interval, even when the encoder action depends on the price. -/
theorem receiver_window_chord (a b t p m cap : ℝ)
    (hp : 0 ≤ p) (hcap : p ≤ cap) :
    (1-t)*(p*a^2+m*a)+t*(p*b^2+m*b)-cap*(b-a)^2/4 ≤
      p*((1-t)*a+t*b)^2+m*((1-t)*a+t*b) := by
  have hs := mul_nonneg hp (sq_nonneg ((t-1/2)*(b-a)))
  have hc := mul_nonneg (sub_nonneg.mpr hcap) (sq_nonneg (b-a))
  nlinarith only [hs, hc]

/-- A strict upper fraction on the recoverable Bayes gain gives coercivity
after all allowed decoder changes and arbitrary encoder reoptimization. -/
theorem receiver_window_surplus (cost value frozen gain c : ℝ)
    (hgain : gain ≤ (1-c)*(frozen-value)) (hcost : frozen-gain ≤ cost) :
    c*(frozen-value) ≤ cost-value := by
  nlinarith only [hgain, hcost]

/-- The cross product of two Gaussian likelihoods is a Gaussian at
their midpoint times a factor depending only on their separation. -/
theorem posterior_sample_exponent (t u v : ℝ) :
    ((t-u)^2+(t-v)^2)/2 = (t-(u+v)/2)^2+(u-v)^2/4 := by ring

/-- The localized interpolation preserves three quarters of the
observation-product exponent at the point being reconstructed. -/
theorem sampling_weight_exponent (t x m : ℝ) :
    3*(x-m)^2/4 ≤ 3*(t-x)^2+(t-m)^2 := by
  nlinarith only [sq_nonneg (4*t-3*x-m)]

/-- Ordered observations at which a real function vanishes. -/
def HasOrderedZeros (f : ℝ → ℝ) (n : ℕ) : Prop :=
  ∃ x : Fin n → ℝ, StrictMono x ∧ ∀ i, f (x i) = 0

/-- One weighted Rolle step for a posterior-ratio filter. -/
theorem orderedZeros_filter {f g w v : ℝ → ℝ} {n : ℕ}
    (hv : ∀ t, v t ≠ 0)
    (hd : ∀ t, HasDerivAt (fun u ↦ w u * f u) (v t * g t) t)
    (h : HasOrderedZeros f (n+1)) : HasOrderedZeros g n := by
  obtain ⟨x, hx, hzero⟩ := h
  have gap (i : Fin n) : ∃ c ∈ Set.Ioo (x i.castSucc) (x i.succ), g c = 0 := by
    have hlt : i.castSucc < i.succ := by exact_mod_cast Nat.lt_succ_self i.val
    have hc : Continuous (fun u ↦ w u * f u) :=
      continuous_iff_continuousAt.mpr fun t ↦ (hd t).continuousAt
    obtain ⟨c, hi, he⟩ := exists_hasDerivAt_eq_zero (hx hlt) hc.continuousOn
      (by simp only [hzero, mul_zero]) (fun t _ ↦ hd t)
    exact ⟨c, hi, (mul_eq_zero.mp he).resolve_left (hv c)⟩
  choose c hc hz using gap
  refine ⟨c, ?_, hz⟩
  intro i j hij
  have hle : i.succ ≤ j.castSucc := by exact_mod_cast Nat.succ_le_of_lt hij
  exact (hc i).2.trans_le ((hx.monotone hle).trans (hc j).1.le)

/-- In an empty action interval, the log odds of the posterior mean
advance by at least the width times the observation distance. -/
theorem gap_sample_interval (g v : ℝ → ℝ) (a b y z : ℝ) (hyz : y < z)
    (hs : ∀ t ∈ Set.Icc y z, a < g t ∧ g t < b)
    (hd : ∀ t ∈ Set.Icc y z, HasDerivAt g (v t) t)
    (hv : ∀ t ∈ Set.Icc y z, (g t-a)*(b-g t) ≤ v t) :
    (b-a)*(z-y) ≤ (Real.log (g z-a)-Real.log (b-g z)) -
      (Real.log (g y-a)-Real.log (b-g y)) := by
  let f := fun t ↦ Real.log (g t-a)-Real.log (b-g t)
  let w := fun t ↦ v t/(g t-a)+v t/(b-g t)
  have hh (t) (ht : t ∈ Set.Icc y z) : HasDerivAt f (w t) t ∧ b-a ≤ w t :=
    gap_log_odds g t (v t) a b (hd t ht) (hs t ht).1 (hs t ht).2 (hv t ht)
  have hc : ContinuousOn f (Set.Icc y z) :=
    fun t ht ↦ (hh t ht).1.continuousAt.continuousWithinAt
  obtain ⟨t, ht, he⟩ := exists_hasDerivAt_eq_slope f w hyz hc
    (fun t ht ↦ (hh t (Set.Ioo_subset_Icc_self ht)).1)
  apply (le_div_iff₀ (sub_pos.mpr hyz)).1
  exact he ▸ (hh t (Set.Ioo_subset_Icc_self ht)).2

/-- A movement charge plus half the squared one-sided signal error
gives the conditional source floor used in a tail replacement. -/
theorem tail_cap_price (u x h : ℝ) (hx : h ≤ x) :
    (x-h)^2/27 ≤ (u-x)^2/25 + (max (u-h) 0)^2/2 := by
  rcases le_total h u with hu | hu
  · rw [max_eq_left (sub_nonneg.mpr hu)]
    nlinarith only [sq_nonneg (27*u-2*x-25*h)]
  · rw [max_eq_right (sub_nonpos.mpr hu)]
    have h := sq_le_sq' (by linarith : -(x-u) ≤ x-h)
      (by linarith : x-h ≤ x-u)
    nlinarith only [h, sq_nonneg (x-u)]

/-- Eliminating a common signal translation leaves a sum of squared
differences of residuals between pairs of occupied blocks. -/
theorem weighted_pair_movement {ι : Type*} [Fintype ι] (w e : ι → ℝ) :
    (∑ i, ∑ j, w i*w j*(e i-e j)^2) =
    2*((∑ i, w i)*(∑ i, w i*(e i)^2) - (∑ i, w i*e i)^2) := by
  classical
  have h (i j : ι) : w i*w j*(e i-e j)^2 =
      (w i*(e i)^2)*w j + w i*(w j*(e j)^2) - (2*(w i*e i))*(w j*e j) := by ring
  simp_rw [h, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.sum_mul, ← Finset.mul_sum]
  ring

/-- A quadratic lower bound on log density at opposite offsets gives a
midpoint panel bound, without first-order loss in the panel width. -/
theorem gaussian_panel_midpoint (w t v a b : ℝ) (hw : 0 ≤ w)
    (ha : w * Real.exp (-v + t) ≤ a) (hb : w * Real.exp (-v - t) ≤ b) :
    2*w*(1-v) ≤ a+b := by
  have ht : 2 ≤ Real.exp t + Real.exp (-t) := by
    linarith [Real.add_one_le_exp t, Real.add_one_le_exp (-t)]
  have hv : 1-v ≤ Real.exp (-v) := by linarith [Real.add_one_le_exp (-v)]
  calc
    2*w*(1-v) ≤ 2*w*Real.exp (-v) := mul_le_mul_of_nonneg_left hv (by positivity)
    _ = (w*Real.exp (-v))*2 := by ring
    _ ≤ (w*Real.exp (-v))*(Real.exp t + Real.exp (-t)) :=
      mul_le_mul_of_nonneg_left ht (by positivity)
    _ = w*Real.exp (-v+t) + w*Real.exp (-v-t) := by
      rw [Real.exp_add, sub_eq_add_neg (-v) t, Real.exp_add]
      ring
    _ ≤ a+b := add_le_add ha hb

/-- Propagation of distinct zeros through any finite sequence of filters. -/
theorem orderedZeros_chain (f : ℕ → ℝ → ℝ) (n k : ℕ)
    (step : ∀ j < n, ∀ p, HasOrderedZeros (f j) (p+1) → HasOrderedZeros (f (j+1)) p)
    (h : HasOrderedZeros (f 0) (k+n)) : HasOrderedZeros (f n) k := by
  induction n generalizing k with
  | zero => simpa using h
  | succ n ih =>
    apply step n (Nat.lt_succ_self n) k
    apply ih (k+1) (fun j hj ↦ step j (Nat.lt_trans hj (Nat.lt_succ_self n)))
    simpa only [Nat.add_succ, Nat.succ_add] using h

end

/-- Averaging endpoint costs with barycentric weights cancels a linear
risk perturbation and charges exactly the conditional rounding variance. -/
theorem endpoint_rounding_cost (a u b x k h v slope : ℝ) :
    (b-u)*(k*(a-x)^2+v+slope*(a-u)+h*(a-u)^2) +
    (u-a)*(k*(b-x)^2+v+slope*(b-u)+h*(b-u)^2) =
    (b-a)*(k*(u-x)^2+v+(k+h)*(u-a)*(b-u)) := by ring

/-- Two conditional source means assigned opposite displacements save a
linear movement term; their common signal and source location cancel. -/
theorem median_split_movement (s l h t : ℝ) :
    (((s-t-l)^2-(s-l)^2)+((s+t-h)^2-(s-h)^2))/2 =
      t^2-t*(h-l) := by ring

/-- Combining m-cell source partitions with a fixed Darboux partition
reduces its absolute-distortion price to a finite Cauchy inequality. -/
theorem partition_distortion {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    (∑ i, v i)^2 ≤ (Fintype.card ι : ℝ) * (∑ i, (v i)^2) := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq (s := Finset.univ)
    (fun _ : ι => (1 : ℝ)) v
  simpa using h

/-- A stationary occupied action can be merged into another at a
quadratic cost whenever the frozen risk has the indicated upper remainder. -/
theorem merge_stationary_action (u v x k c a b slope : ℝ)
    (h : 2*k*(u-x)+slope = 0)
    (hr : b ≤ a+slope*(v-u)+c*(v-u)^2) :
    k*(v-x)^2+b-(k*(u-x)^2+a) ≤ (k+c)*(v-u)^2 := by
  nlinarith only [hr, mul_eq_zero_of_left h (v-u)]

/-- Energy of the remainder after subtracting the constant and linear
terms of a likelihood ratio. For the Gaussian translation by t one has
z = tX/σ², d = t²/σ² and the second moment of l is exp d. -/
theorem tilt_remainder_energy {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (l z : Ω → ℝ) (d : ℝ)
    (il : Integrable l μ) (iz : Integrable z μ)
    (ill : Integrable (fun x ↦ l x ^ 2) μ) (izz : Integrable (fun x ↦ z x ^ 2) μ)
    (ilz : Integrable (fun x ↦ l x * z x) μ)
    (hl : ∫ x, l x ∂μ = 1) (hz : ∫ x, z x ∂μ = 0)
    (hzz : ∫ x, z x ^ 2 ∂μ = d) (hlz : ∫ x, l x * z x ∂μ = -d) :
    ∫ x, (l x - 1 + z x)^2 ∂μ = (∫ x, l x ^ 2 ∂μ) - 1 - d := by
  have h (x : Ω) : (l x - 1 + z x)^2 =
      ((l x ^ 2 + z x ^ 2) + 1) + (2 * (l x * z x) - 2 * (l x + z x)) := by ring
  simp_rw [h]
  have iA : Integrable (fun x ↦ l x ^ 2 + z x ^ 2) μ := ill.add izz
  have iB : Integrable (fun x ↦ l x ^ 2 + z x ^ 2 + 1) μ :=
    iA.add (integrable_const (1 : ℝ))
  have iC : Integrable (fun x ↦ 2 * (l x * z x)) μ := ilz.const_mul 2
  have iD : Integrable (fun x ↦ 2 * (l x + z x)) μ := (il.add iz).const_mul 2
  have iE : Integrable (fun x ↦ 2 * (l x * z x) - 2 * (l x + z x)) μ := iC.sub iD
  rw [integral_add iB iE, integral_add iA (integrable_const 1), integral_add ill izz,
    integral_sub iC iD,
    integral_const_mul, integral_const_mul, integral_add il iz, hl, hz, hzz, hlz]
  simp
  ring

/-- An inward endpoint step trades a linear pressure against a quadratic
upper bound for the risk. The chosen step is admissible if s/H fits in the gap. -/
theorem endpoint_pressure_saving (s H old new : ℝ) (hH : 0 < H)
    (h : new ≤ old - s*(s/H) + H*(s/H)^2/2) :
    s^2/(2*H) ≤ old-new := by
  have he : old - s*(s/H) + H*(s/H)^2/2 = old - s^2/(2*H) := by
    field_simp
    ring
  linarith [he]

/-- Changing the source towards the reference and increasing the price
adds an exact squared-distance penalty to the original cost difference.
This is the pointwise movement identity before integration. -/
theorem source_ray_movement (x s u t k : ℝ) (ht : t ≠ 1) :
    k/(1-t)*((u-((1-t)*x+t*s))^2-(s-((1-t)*x+t*s))^2) =
    k*((u-x)^2-(s-x)^2)+k*t/(1-t)*(u-s)^2 := by
  have hn : 1-t ≠ 0 := sub_ne_zero.mpr (Ne.symm ht)
  field_simp
  ring

/-- Two feasible costs for opposite source perturbations bound the
separation of two original optimal projections. The error also allows
the original costs of both tested policies to lie below a common U. -/
theorem opposite_source_secants (Lplus Lminus U q k var slope1 slope2 : ℝ)
    (hq : 0 < q) (hk : 0 < k)
    (hp1 : Lplus ≤ U+2*k*q*slope1+k*q^2*var)
    (hp2 : Lplus ≤ U+2*k*q*slope2+k*q^2*var)
    (hm1 : Lminus ≤ U-2*k*q*slope1+k*q^2*var)
    (hm2 : Lminus ≤ U-2*k*q*slope2+k*q^2*var) :
    |slope1-slope2| ≤ (2*U-Lplus-Lminus+2*k*q^2*var)/(2*k*q) := by
  rw [abs_le]
  constructor
  · rw [neg_le, le_div_iff₀ (by positivity)]
    linarith only [hp1, hm2]
  · rw [le_div_iff₀ (by positivity)]
    linarith only [hp2, hm1]

/-- When two interior source states move outwards past opposite
endpoints, their additional movement pays for the enlarged separation. -/
theorem opposite_endpoint_movement (l r p q s : ℝ)
    (hl : s ≤ l) (hr : s ≤ r) (hp : 0 ≤ p) (hq : 0 ≤ q) :
    2*s*(p+q)+(p+q)^2/2 ≤ (l+p)^2-l^2+(r+q)^2-r^2 := by
  nlinarith only [sq_nonneg (p-q), mul_nonneg (sub_nonneg.mpr hl) hp,
    mul_nonneg (sub_nonneg.mpr hr) hq]

/-- A projected source retains its ordinary displacement cost and pays
the squared distance from the original source to the allowed interval. -/
theorem projected_wall_movement (x s v : ℝ) (hp : 0 ≤ (s-v)*(v-x)) :
    (s-v)^2 + (x-v)^2 ≤ (s-x)^2 := by
  nlinarith only [hp]

/-- At each observation the squared error saved by disclosing a binary
label is the harmonic density weight times the squared mean separation. -/
theorem binary_label_gain (l r u v : ℝ) (h : 0 < l+r) :
    l*u^2 + r*v^2 - (l*u+r*v)^2/(l+r) = l*r/(l+r)*(v-u)^2 := by
  field_simp [ne_of_gt h]
  ring

/-- Probability inside the gap is the only possible negative
contribution to the posterior second moment about its two endpoints. -/
theorem gap_variance_floor (a b mean variance middle : ℝ)
    (h : -(b-a)^2*middle/4 ≤ variance+(mean-a)*(mean-b)) :
    (mean-a)*(b-mean) - (b-a)^2*middle/4 ≤ variance := by
  linarith only [h]

/-- A sign chosen from the disclosed label is a feasible signal change.
Solving its cost comparison lower-bounds the additional label information. -/
theorem label_shift_information (k D t e C B : ℝ)
    (ht : 0 < t) (hc : 0 < C) (hb : 0 ≤ B)
    (h : 2*k*t*D ≤ e + (k+C)*t^2 + 2*t*Real.sqrt C*Real.sqrt B) :
    (max 0 (2*k*D-e/t-(k+C)*t))^2 / (4*C) ≤ B := by
  have ha : 2*k*D-e/t-(k+C)*t ≤ 2*Real.sqrt C*Real.sqrt B := by
    have hdiv : e/t*t = e := div_mul_cancel₀ e ht.ne'
    apply (mul_le_mul_iff_left₀ ht).mp
    nlinarith only [h, hdiv]
  have hz : 0 ≤ 2*Real.sqrt C*Real.sqrt B := by positivity
  have hs := sq_le_sq' (show -(2*Real.sqrt C*Real.sqrt B) ≤
    max 0 (2*k*D-e/t-(k+C)*t) by linarith [le_max_left 0 (2*k*D-e/t-(k+C)*t)])
    (max_le hz ha)
  rw [div_le_iff₀ (by positivity)]
  calc
    _ ≤ (2*Real.sqrt C*Real.sqrt B)^2 := hs
    _ = _ := by rw [mul_pow, mul_pow, Real.sq_sqrt hc.le, Real.sq_sqrt hb]; ring

/-- Opposite endpoint score signs trap an increasing posterior on the whole
interval, including where the posterior is evaluated at a noisy observation. -/
theorem posterior_interval_risk (g : ℝ → ℝ) (hg : Monotone g) (l r y : ℝ)
    (hl : l ≤ g l) (hr : g r ≤ r) (hly : l ≤ y) (hyr : y ≤ r) :
    |(l+r)/2 - g y| ≤ (r-l)/2 := by
  have h₁ := hl.trans (hg hly)
  have h₂ := (hg hyr).trans hr
  rw [abs_le]
  constructor <;> linarith

/-- The derivative identity for two affinely aligned encoder branches,
with p and q the risk derivatives at corresponding actions. -/
theorem aligned_branch_derivative (k a b t d u p q : ℝ) (hk : 0 < k)
    (h : b*u+d+q/(2*k) = a*(u+p/(2*k))+t) :
    b*q = a*b*p + 2*k*b*(a-b)*u + 2*k*b*(t-d) := by
  field_simp [ne_of_gt hk] at h
  linear_combination b*h

/-- Optimizing the posterior subtracts the common squared covariance gain.
The remaining translation quadratic splits into the mean and the centered part. -/
theorem translation_cost_quadratic (k a t d gain : ℝ) :
    k*((1-a)*t^2 + 2*(d-t)*(1-a)*t + (d-t)^2)-gain*t^2 =
    k*(d-a*t)^2+(k*a*(1-a)-gain)*t^2 := by
  ring

/-- For a stationary affine encoder the recentered translation leaves the
encoder unchanged. Its conditional covariance term cancels the exact curvature. -/
theorem affine_translation_null (k a v : ℝ)
    (h : k*(1-a) = a/(1+a^2*v)^2) :
    k*a*(1-a) - a^2/(1+a^2*v)^2 = 0 := by
  linear_combination a*h

/-- A nonnegative score at L and monotone posterior give this upper bound
on the log density loss over a short interval to the right of y. -/
theorem tail_score_loss (w z : ℝ) (hw : 0 ≤ w) (hz : 0 ≤ z)
    (h : z ≤ 1/(1+w)) : w*z+z^2/2 ≤ 3/2 := by
  have hp : 0 < 1+w := by linarith
  have hm := (le_div_iff₀ hp).mp h
  have hz1 : z ≤ 1 := by nlinarith [mul_nonneg hw hz]
  nlinarith [mul_nonneg (sub_nonneg.mpr hz1) hz]

/-- At a threshold the two minimizing actions have the same cost; small
outer risk places the threshold at or below their midpoint up to that error. -/
theorem outer_jump_midpoint (k a b t ra rb : ℝ) (hra : 0 ≤ ra)
    (h : k*(a-t)^2+ra = k*(b-t)^2+rb) :
    k*(b-a)*((b-a)-2*(b-t)) ≤ rb := by
  nlinarith only [hra,h]

/-- Between the threshold and the outer signal, a competitor at that
signal traps every optimal action in a thin interval above it. -/
theorem outer_branch_width (k b x s risk loss : ℝ) (hk : 0 ≤ k)
    (hl : 0 ≤ loss) (h : k*(s-x)^2+loss ≤ k*(b-x)^2+risk) :
    2*k*(b-x)*(s-b) ≤ risk := by
  nlinarith only [hl,h,mul_nonneg hk (sq_nonneg (s-b))]

/-- A violated side cap of size e costs at most twice the nominal
movement distance times e. This applies to an atom or a prefix mean. -/
theorem soft_rank_cap (u e : ℝ) (hu : 0 ≤ u) :
    u^2 ≤ (max 0 (u-e))^2 + 2*u*e := by
  by_cases h : 0 ≤ u-e
  · rw [max_eq_right h]
    nlinarith [sq_nonneg e]
  · rw [max_eq_left (le_of_not_ge h)]
    nlinarith [mul_nonneg hu (show 0 ≤ e-u by linarith)]

/-- The fourth centered Hermite moment of a symmetric pair of translated Gaussians.
Here m is the squared shift and u the component variance minus one. -/
theorem symmetric_source_fourth (m u : ℝ) :
    m^2+6*m*(1+u)+3*(1+u)^2-6*(m+1+u)+3 = m^2+6*m*u+3*u^2 := by
  ring

/-- Inverting the squared error estimate in the source-mixture comparison. -/
theorem source_mixture_inverse (z d q : ℝ) (hz : 0 ≤ z) (hd : 0 ≤ d)
    (hq : 0 ≤ q) (h : q^2+2*d*q ≤ z^2+2*d*z) : q^2 ≤ z^2 := by
  by_contra! hlt
  have hqz : z < q := by nlinarith
  nlinarith [mul_nonneg hd (sub_nonneg.mpr hqz.le)]

/-- Three bounds on one path imply a quadratic lower after the deficit
of its physical source weights has been charged. -/
theorem bernstein_source_floor (t l m r a b c cost err : ℝ)
    (ht : 0 ≤ t) (ht' : t ≤ 1) (ha : l ≤ a) (hb : m ≤ b) (hc : r ≤ c)
    (hw : (1-t)^2*a+2*t*(1-t)*b+t^2*c-err ≤ cost) :
    (1-t)^2*l+2*t*(1-t)*m+t^2*r-err ≤ cost := by
  apply le_trans _ hw
  have ht1 : 0 ≤ 1-t := by linarith
  gcongr

/-- A forbidden interval of distances makes proximity an equivalence relation
on all actions meeting the same receiver-risk budget. -/
theorem low_risk_proximity {G : Set ℝ} {w d : ℝ} (hw : 0 ≤ w) (hwd : 2*w < d)
    (gap : ∀ u v : G, |(u : ℝ) - v| ≤ w ∨ d ≤ |(u : ℝ) - v|) :
    Equivalence (fun u v : G => |(u : ℝ) - v| ≤ w) := by
  constructor
  · intro u
    simpa using hw
  · intro u v huv
    simpa only [abs_sub_comm (v : ℝ) (u : ℝ)] using huv
  · intro u v z huv hvz
    rcases gap u z with h | h
    · exact h
    · have ht := abs_sub_le (u : ℝ) (v : ℝ) (z : ℝ)
      linarith

/-- On the good branch the nearest center costs at most a cluster radius
more movement. The bad branch alone pays the truncated lower bound. -/
theorem clipped_cluster_cost (p t a distance move risk : ℝ)
    (hp : 0 ≤ p) (ht : 0 ≤ t) (hm : 0 ≤ move) (hr : 0 ≤ risk)
    (branches : distance ≤ move+a ∨ p*t^2 ≤ risk) :
    p*(min t (max 0 (distance-a)))^2 ≤ p*move^2+risk := by
  have hn : 0 ≤ min t (max 0 (distance-a)) := le_min ht (le_max_left ..)
  rcases branches with h | h
  · have hu : min t (max 0 (distance-a)) ≤ move :=
      (min_le_right ..).trans (max_le hm (by linarith))
    have hs := mul_self_le_mul_self hn hu
    nlinarith [mul_nonneg hp (sub_nonneg.mpr hs)]
  · have hs := mul_self_le_mul_self hn (min_le_left t (max 0 (distance-a)))
    nlinarith [mul_nonneg hp (sub_nonneg.mpr hs), mul_nonneg hp (sq_nonneg move)]

/-- A shared binary-risk price pays for reducing the spacing budget of the
two adjoining signal classes, including when either risk is zero. -/
theorem priced_cluster_spacing (d t s a b : ℝ) (hd : 0 < d) (ht : 0 < t)
    (pair : t*(1-s/d) ≤ (a+b)/2) :
    (d*(1-a/t)+d*(1-b/t))/2 ≤ s := by
  field_simp at pair ⊢
  nlinarith

/-- For two adjacent representatives each side may spend its own directional
risk debit. The remaining aggregate cell length fits inside the gap. -/
theorem directional_cluster_budget (d s left right riskL riskR : ℝ)
    (hd : 0 ≤ d) (hl : left ≤ riskL) (hr : right ≤ riskR)
    (h : d*(1-left-right) ≤ s) : d*(1-riskL-riskR) ≤ s := by
  nlinarith [mul_nonneg hd (sub_nonneg.mpr hl), mul_nonneg hd (sub_nonneg.mpr hr)]

/-- A quadratic receiver-risk well and the movement term give a single
effective price on the distance from the source to the bottom of the well. -/
theorem risk_well_movement (p m x u c r base : ℝ) (hp : 0 < p) (hm : 0 < m)
    (well : base + m*(u-c)^2 ≤ r) :
    base + (p*m/(p+m))*(x-c)^2 ≤ p*(u-x)^2 + r := by
  have hf : p*m/(p+m)*(x-c)^2 ≤ p*(u-x)^2 + m*(u-c)^2 := by
    rw [div_mul_eq_mul_div]
    apply (div_le_iff₀ (add_pos hp hm)).2
    nlinarith [sq_nonneg (p*(u-x)+m*(u-c))]
  linarith

/-- A common uniform grid shift rounds a point to its two neighbors
with barycentric weights. The mean squared-distance debit is at most h²/4. -/
theorem barycentric_grid_debit (x a h t : ℝ) :
    (1-t)*(x-a)^2 + t*(x-(a+h))^2 ≤ (x-(a+t*h))^2 + h^2/4 := by
  nlinarith [sq_nonneg ((t-1/2)*h)]

/-- Within a strongly convex risk well, first-order optimality in the
direction of its minimum bounds the increase in risk at the chosen action. -/
theorem minimizing_well_rise (p m T x u c r base slope : ℝ) (hp : 0 ≤ p) (hm : 0 ≤ m)
    (well : r+slope*(c-u)+m*(c-u)^2 ≤ base)
    (direction : 0 ≤ (2*p*(u-x)+slope)*(c-u)) (budget : p*(u-x)^2 ≤ T) :
    m*(r-base) ≤ p*T := by
  have h : r-base ≤ 2*p*(u-x)*(c-u)-m*(c-u)^2 := by nlinarith only [well, direction]
  calc
    m*(r-base) ≤ m*(2*p*(u-x)*(c-u)-m*(c-u)^2) := mul_le_mul_of_nonneg_left h hm
    _ ≤ p*(p*(u-x)^2) := by nlinarith [sq_nonneg (p*(u-x)-m*(c-u))]
    _ ≤ p*T := mul_le_mul_of_nonneg_left budget hp

/-- Gaussian square-density overlap on the inner observation half-line.
The earlier signal is at distance h from the outer endpoint. -/
theorem inner_jump_gaussian_exponent (h gap : ℝ) (hg : 0 ≤ gap)
    (hh : gap ≤ h) :
    -h^2/2 + (h-gap)^2 - (max (h-2*gap) 0)^2/2 ≤ -gap^2/2 := by
  rcases le_total (2*gap) h with hfar | hnear
  · rw [max_eq_left (by linarith)]
    nlinarith [sq_nonneg gap]
  · rw [max_eq_right (by linarith)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hh) (show 0 ≤ 3*gap-h by linarith)]

/-- Rational margin in the large-jump lower bound for the squared
essential norm relative to the movement price, with variance 25. -/
theorem large_jump_gain_floor :
    (696/10000 : ℝ) <
      (2861/100000) / ((1-(2861/100000)/2)*50*(913/10000)^2) := by
  norm_num

/-- Numerical comparisons for the conditional left-variance test.
The CDF margin uses the rational bounds log(13/8) > .4855 and log 2 < .69315. -/
theorem jump_variance_margins :
    (623/290 : ℝ) < 13/6 ∧ (5 : ℕ)^13 * 33^6 < 3^13 * 100^6 ∧
    (35/1000 : ℝ) < (2*(4855/10000)-5/8)/(2*(69315/100000)-1)-55/64 ∧
    (30/100 : ℝ) < (35/1000)*(33/100)/(50*(913/10000)^3) := by
  norm_num

/-- Rational posterior-mass, risk and source-rank margins for a
large-jump sequence whose squared gain tends to the movement price. -/
theorem earlier_signal_risk_margins :
    let δ : ℝ := 29/1000
    let h : ℝ := 3719/100000
    (412/1000 : ℝ) < (1.8-1/(25*δ))/(1.8-δ/h) ∧
    (18/100 : ℝ) < 2*(25*δ)-1 ∧
    (18/100 : ℝ) < (1.8*(2-1.8))*(25*δ)^2 ∧
    (942/1000 : ℝ)^2 < 1-25*(1.8*h)^2 ∧
    1-25*δ^2 < (990/1000 : ℝ)^2 := by
  norm_num

/-- The endpoint cost tie gives two upper bounds on the displacement
that can supply the outer receiver loss. Here k² is the price. -/
theorem gap_receiver_displacement (gap h w k : ℝ) (tie : w^2 = gap*(2*h-gap)) :
    (gap+k*w)^2 ≤ 2*(1+k^2)*gap*h ∧
    (gap-h+k*w)^2 ≤ (1+k^2)*h^2 := by
  constructor
  · calc
      (gap+k*w)^2 ≤ (gap+k*w)^2+(w-k*gap)^2 := le_add_of_nonneg_right (sq_nonneg _)
      _ = 2*(1+k^2)*gap*h := by linear_combination (1+k^2)*tie
  · calc
      (gap-h+k*w)^2 ≤ (gap-h+k*w)^2+(w-k*(gap-h))^2 :=
        le_add_of_nonneg_right (sq_nonneg _)
      _ = (1+k^2)*h^2 := by linear_combination (1+k^2)*tie

/-- Rational margins for the essential gain and the excluded interval
of normalized jump widths, using an upper enclosure for sqrt(1.04). -/
theorem gap_receiver_margins :
    (1.04 : ℝ) < 1.019805^2 ∧
    (0.2636 : ℝ) < 1/(25*0.03719*(1+1.019805)^2) ∧
    (0.2 : ℝ)*0.03719 = 0.007438 := by
  norm_num

/-- Move the source threshold to an earlier rank, then evaluate its
old action at the original normalized threshold 1. -/
theorem earlier_threshold_cost (h w x u D L : ℝ) (hx : x ≤ 1)
    (hy : u ≤ 1+h-w) (hs : 1+h-w-u ≤ D-w) (hr : 1-x ≤ L)
    (cost : h^2 ≤ (1+h-w-x)^2 + (1-u)^2 - (x-u)^2) :
    w*(2*h-w) ≤ 2*L*(D-w) := by
  have hprod := mul_le_mul hr hs (sub_nonneg.mpr hy) (by linarith : 0 ≤ L)
  nlinarith

/-- The observed score in the middle interval leaves a negative Gaussian
exponent after integration over all observations. -/
theorem middle_score_square (c y z b : ℝ) (hc : c < 1) :
    c*y*(y-b)-(y-z)^2 ≤ c*z*(z-b)+c^2*(2*z-b)^2/(4*(1-c)) := by
  have hp : 0 < 4*(1-c) := by linarith
  have h : c*y*(y-b)-(y-z)^2-c*z*(z-b) ≤ c^2*(2*z-b)^2/(4*(1-c)) := by
    apply (le_div_iff₀ hp).2
    nlinarith only [sq_nonneg (2*(1-c)*(y-z)-c*(2*z-b))]
  linarith only [h]

/-- Exact anchor margins for the part of the kernel between neighboring
large jumps. The quadratic and linear coefficients of P are positive. -/
theorem complementary_kernel_margins :
    let c : ℝ := 0.01160
    let U : ℝ := 1.03719
    let X : ℝ := 1+0.99*0.01595
    let b : ℝ := 1.01595
    3*0.007438/(2*0.96281) < c ∧
    c*U^2/(1-c) < 1/50 ∧
    0.0000279 < (X^2-1)/50-c*(U*X)*(U*X-b)-c^2*(2*U*X-b)^2/(4*(1-c))
      -(0.2*0.03719*1.4)^2 := by
  norm_num

/-- An upper bound on the optimized source secant controls each
physical velocity. The analytic input is the bound for every step multiplier. -/
theorem source_secant_curvature (a b S : ℝ) (ha : 0 ≤ a)
    (bound : ∀ t : ℝ, 0 ≤ S + 2*t*b + t^2*a) : b^2 ≤ S*a := by
  rcases ha.eq_or_lt with hz | hp
  · subst a
    by_cases hb : b = 0
    · simp [hb]
    · have h := bound (-(S+1)/(2*b))
      have hc : 2 * (-(S+1)/(2*b)) * b = -(S+1) := by
        field_simp
      rw [hc] at h
      nlinarith
  · have h := bound (-b/a)
    field_simp [ne_of_gt hp] at h
    nlinarith

/-- The finite-change CDF comparison with observation and tail-density slack. -/
theorem measured_cdf_curvature (loss obstacle energy gain tests price : ℝ)
    (frozen : obstacle + price*energy/(1.1) - gain/(0.9) ≤ loss)
    (response : gain ≤ (0.65)*price*energy + tests) :
    obstacle + (37/198)*price*energy ≤ loss + tests/(0.9) := by
  linear_combination frozen + (10/9)*response

/-- Margins for matching two exact optimizers with comparable signal tails. -/
theorem matched_tail_margins :
    (0.007438 : ℝ) < 0.0319/4 ∧ 0.01 < (3/4 : ℝ)*0.0319-0.001 ∧
    (4/3 : ℝ)*(21/20)*0.636 < 0.9 ∧ (1/20 : ℝ) < 20/21-0.9 ∧
    (1 : ℝ)/1.1-0.81/0.9 = 1/110 := by
  norm_num

/-- The midpoint risk and the norm after projection onto contact chords. -/
theorem tail_contact_margins :
    (0.007438 : ℝ)^2 < (0.0319/2-0.001)^2/2 ∧
    (4/3 : ℝ)*0.636 < 0.85 ∧ 2*(1-(0.85 : ℝ)) = 0.30 := by
  norm_num

/-- Source, action and slope margins for the branch between two large jumps. -/
theorem consecutive_jump_margins :
    (0.033 : ℝ)^2 < ((1+0.99*0.01595)^2-1)/25 ∧
    (0.007438 : ℝ)*1.4 < 0.011 ∧ (0.01 : ℝ)*1.4 < 0.030-0.011 ∧
    (0.04 : ℝ)^2*25*(1.4^2-1) < 1 := by norm_num

/-- The receiver-risk curvature integrand on the left of the plateau. -/
theorem plateau_left_square (q d w : ℝ) (hq : q ≤ 0) (hd : 0 ≤ d)
    (hw : 0 < w^2-1) :
    -4*w^2/(w^2-1) ≤ (q^2-2*d*q)*(w^2-1)-4*q*w := by
  have hm : 0 ≤ -(2*d*q)*(w^2-1) := by
    apply mul_nonneg _ hw.le
    nlinarith [mul_nonpos_of_nonneg_of_nonpos hd hq]
  have hs : -4*w^2/(w^2-1) ≤ q^2*(w^2-1)-4*q*w := by
    apply (div_le_iff₀ hw).2
    nlinarith only [sq_nonneg (q*(w^2-1)-2*w)]
  linarith only [hm, hs]

/-- The limiting tie with the preceding outer action as decoder. -/
theorem interjump_movement (u b x : ℝ) :
    (u-x)^2/25+(u-b)^2 =
    (x-b)^2/26 + (26/25)*(u-(x+25*b)/26)^2 := by ring

/-- Removing distant observations at a first mismatched jump costs less
than the Gaussian mass sixty jumps earlier. These are scalar comparisons
only; the source and kernel estimates are separate analytic inputs. -/
theorem first_mismatch_margins :
    (0.021 : ℝ)/1.07^120 < 0.00009 ∧
    0.00009 < (0.62 : ℝ)^2*(1/(25*1.04^2)-1/(50*0.96^2)) ∧
    (0.00009 : ℝ) < 0.32^2-0.3^2/2 ∧
    (4/3 : ℝ)*0.636 < 0.85 ∧ (0.85 : ℝ) < 20/21 := by
  norm_num

/-- Transfer a lower at k = 9/40 and a central receiver lower to k = 1/5
for the same physical signal and receiver. -/
theorem central_observation_price (move risk other central : ℝ)
    (hprice : other ≤ (9/40 : ℝ)^2*move+risk) (hrisk : central ≤ risk) :
    (64/81 : ℝ)*other+(17/81 : ℝ)*central ≤ (1/25 : ℝ)*move+risk := by
  linarith only [hprice, hrisk]

/-- The cost comparison after discarding an observation tail and changing
the receiver on the retained measurements. Both error bounds are inputs. -/
theorem truncated_observation_comparison (full tail retained gain cost : ℝ)
    (htruncate : full-tail ≤ retained) (hproject : retained ≤ cost+gain) :
    full-tail-gain ≤ cost := by linarith

end Witsenhausen.Parameters
