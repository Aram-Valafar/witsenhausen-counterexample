import Mathlib.Tactic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

namespace Witsenhausen.Contact

/-- A supporting action lies below the chord between any other two actions. -/
theorem below_chord (F : ℝ → ℝ) (a b v slope θ : ℝ)
    (hθ : 0 ≤ θ) (hθ' : θ ≤ 1) (hv : v = (1-θ)*a + θ*b)
    (hs : ∀ u, F v + slope*(u-v) ≤ F u) :
    F v ≤ (1-θ)*F a + θ*F b := by
  have h := add_le_add (mul_le_mul_of_nonneg_left (hs a) (sub_nonneg.mpr hθ'))
    (mul_le_mul_of_nonneg_left (hs b) hθ)
  calc
    F v = (1-θ)*(F v+slope*(a-v)) + θ*(F v+slope*(b-v)) := by rw [hv]; ring
    _ ≤ _ := h

/-- Semiconvexity in supporting-line form loses at most half the curvature
constant times the variance under centered finite perturbations. -/
theorem averaged_minorant {ι : Type*} [Fintype ι] (p x : ι → ℝ)
    (K : ℝ → ℝ) (μ slope C : ℝ)
    (hp : ∀ i, 0 ≤ p i) (hone : ∑ i, p i = 1)
    (hmean : ∑ i, p i * (x i-μ) = 0)
    (hs : ∀ i, K μ + slope*(x i-μ) - C/2*(x i-μ)^2 ≤ K (x i)) :
    K μ - C/2*(∑ i, p i*(x i-μ)^2) ≤ ∑ i, p i*K (x i) := by
  have h := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ ↦ mul_le_mul_of_nonneg_left (hs i) (hp i))
  calc
    _ = (∑ i, p i)*K μ + slope*(∑ i, p i*(x i-μ))
        - C/2*(∑ i, p i*(x i-μ)^2) := by rw [hone, hmean]; ring
    _ = ∑ i, p i*(K μ + slope*(x i-μ) - C/2*(x i-μ)^2) := by
      rw [Finset.sum_mul, Finset.mul_sum, Finset.mul_sum,
        ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ ≤ _ := h

/-- Mean movement of a source pair dominates the squared gap mismatch. -/
theorem paired_movement (x y a b k : ℝ) :
    k^2*((b-a)-(y-x))^2/4 ≤ (k^2*(a-x)^2+k^2*(b-y)^2)/2 := by
  nlinarith [sq_nonneg (k*((a-x)+(b-y)))]

/-- A shared receiver pays the weighted three-point variance on each
observation panel, even when some of the lower weights vanish. -/
theorem three_point_variance (A B C x y z g : ℝ) (hs : 0 < A+B+C) :
    (A*B*(x-y)^2+B*C*(y-z)^2+A*C*(x-z)^2)/(A+B+C) ≤
      A*(x-g)^2+B*(y-g)^2+C*(z-g)^2 := by
  apply (div_le_iff₀ hs).2
  nlinarith only [sq_nonneg (A*(x-g)+B*(y-g)+C*(z-g))]

/-- Removing the free common translation in a source triple leaves three
pairwise movement mismatches. The inputs are its three signed movements. -/
theorem triple_movement (a b c k : ℝ) :
    k^2*((a-b)^2+(b-c)^2+(a-c)^2)/9 ≤ k^2*(a^2+b^2+c^2)/3 := by
  nlinarith only [sq_nonneg (k*(a+b+c))]

/-- A threshold tie gives a quantitative penalty on its wrong side. -/
theorem threshold_regret (r : ℝ → ℝ) (w t x a u : ℝ)
    (ha : w*(a-t)^2+r a ≤ w*(u-t)^2+r u) :
    2*w*(t-x)*(u-a) ≤ (w*(u-x)^2+r u)-(w*(a-x)^2+r a) := by
  linarith only [show (w*(u-x)^2+r u)-(w*(a-x)^2+r a) =
    (w*(u-t)^2+r u)-(w*(a-t)^2+r a)+2*w*(t-x)*(u-a) by ring, ha]

/-- Exact receiver gain on an observation fiber when two laws are mixed.
The weights include the mixing probabilities and observation densities. -/
theorem mixture_receiver_excess (A B g h : ℝ) (hp : 0 < A+B) :
    A*g^2+B*h^2-(A*g+B*h)^2/(A+B) = A*B*(g-h)^2/(A+B) := by
  field_simp [ne_of_gt hp]
  ring

/-- The quadratic perspective remainder is the squared posterior change
times the new density. Here m and n are unnormalized first moments. -/
theorem posterior_remainder (p q m n : ℝ) (hp : 0 < p) (hq : 0 < q) :
    n^2/q-m^2/p-2*(m/p)*(n-m)+(m/p)^2*(q-p) = (n-(m/p)*q)^2/q := by
  field_simp [ne_of_gt hp, ne_of_gt hq]
  ring

/-- Two tilted minimizers cannot reverse order if the tilts differ by
more than the Lipschitz variation of their potentials on those actions. -/
theorem ordered_tilt_minimizers (F G : ℝ → ℝ) (a b p q δ : ℝ)
    (ha : F a-q*a ≤ F b-q*b) (hb : G b-p*b ≤ G a-p*a)
    (hlip : |(G a-F a)-(G b-F b)| ≤ δ*|a-b|) (hgap : δ < p-q) :
    a ≤ b := by
  by_contra! h
  rw [abs_of_pos (sub_pos.mpr h)] at hlip
  have h₁ := (le_abs_self ((G a-F a)-(G b-F b))).trans hlip
  have h₂ := mul_lt_mul_of_pos_right hgap (sub_pos.mpr h)
  linarith only [ha, hb, h₁, h₂]

/-- The mixed increment in posterior variance from including both
endpoints. x and y are the two distances from the middle posterior mean. -/
theorem endpoint_interaction (b m c x y : ℝ) (hb : 0 < b) (hm : 0 < m)
    (hc : 0 < c) :
    (b*m*x^2+m*c*y^2+b*c*(x+y)^2)/(m+b+c)
        - b*m*x^2/(m+b) - m*c*y^2/(m+c)
    = b*c/(m+b+c)*(2*x*y+b/(m+b)*x^2+c/(m+c)*y^2) := by
  have h₁ : m+b ≠ 0 := ne_of_gt (by positivity)
  have h₂ : m+c ≠ 0 := ne_of_gt (by positivity)
  have h₃ : m+b+c ≠ 0 := ne_of_gt (by positivity)
  field_simp [h₁, h₂, h₃]
  ring

/-- A global cost floor bounds the slope of every quadratic upper model. -/
theorem slope_from_cost_floor (V f p B : ℝ) (hB : 0 < B)
    (h : ∀ t : ℝ, V ≤ f+p*t+B*t^2) : p^2 ≤ 4*B*(f-V) := by
  have he : f+p*(-p/(2*B))+B*(-p/(2*B))^2 = f-p^2/(4*B) := by
    field_simp [ne_of_gt hB]
    ring
  have h₁ := h (-p/(2*B))
  rw [he] at h₁
  have h₂ : p^2/(4*B) ≤ f-V := by linarith
  simpa only [mul_comm (f-V)] using (div_le_iff₀ (by positivity : 0 < 4*B)).mp h₂

/-- Fiberwise square completion for the conditional-risk curvature.
The tilt makes the quadratic coefficient positive for every noise draw. -/
theorem risk_curvature_minorant (e z t : ℝ) (ht : 1/2 < t) :
    -(z^2/(t+(z^2-1)/2)) ≤ 2*e*z+(t+(z^2-1)/2)*e^2 := by
  have hc : 0 < t+(z^2-1)/2 := by nlinarith [sq_nonneg z]
  have h : z^2/(t+(z^2-1)/2) ≥ -(2*e*z+(t+(z^2-1)/2)*e^2) := by
    apply (le_div_iff₀ hc).2
    nlinarith only [sq_nonneg ((t+(z^2-1)/2)*e+z)]
  linarith

/-- Adding the observation densities of two bands bounds their pooled
posterior change by the sum of the two separate squared numerators. -/
theorem pooled_posterior_gain (p q a b : ℝ) (hp : 0 < p) (hq : 0 < q) :
    (a+b)^2/(p+q) ≤ a^2/p+b^2/q := by
  have hs : 0 < p+q := add_pos hp hq
  field_simp
  nlinarith only [sq_nonneg (q*a-p*b)]

/-- Absorb the part of the receiver gain proportional to the transport norm. -/
theorem gain_absorption (a b t : ℝ) (hb : b^2 < 1) :
    (a+b*t)^2-t^2 ≤ a^2/(1-b^2) := by
  apply (le_div_iff₀ (sub_pos.mpr hb)).2
  nlinarith only [sq_nonneg ((1-b^2)*t-a*b)]

/-- The squared root-probability penalty has an exact supporting-line
remainder. Here r and s are the square roots of the two masses. -/
theorem hellinger_dual_remainder (b z r s : ℝ) (hz : z < b) :
    b*(r-s)^2-(z*r^2-b*s^2*z/(b-z)) = ((b-z)*r-b*s)^2/(b-z) := by
  field_simp [ne_of_gt (sub_pos.mpr hz)]
  ring

/-- Weighted Cauchy-Schwarz on an observation fiber, allowing zero weights. -/
theorem weighted_square {ι : Type*} (I : Finset ι) (p f g : ι → ℝ)
    (hp : ∀ i, 0 ≤ p i) :
    (∑ i ∈ I, p i*f i*g i)^2 ≤ (∑ i ∈ I, p i*(f i)^2)*∑ i ∈ I, p i*(g i)^2 := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq I (fun i ↦ Real.sqrt (p i)*f i)
    (fun i ↦ Real.sqrt (p i)*g i)
  have prod (i : ι) :
      Real.sqrt (p i)*f i*(Real.sqrt (p i)*g i) = p i*f i*g i := by
    calc
      _ = (Real.sqrt (p i))^2*f i*g i := by ring
      _ = _ := by rw [Real.sq_sqrt (hp i)]
  simpa only [prod, mul_pow, Real.sq_sqrt (hp _)] using h

/-- A square-root likelihood ratio v changes the posterior mean. This
bound charges only differences of v between distinct mixture components. -/
theorem posterior_graph {ι : Type*} [Fintype ι] [DecidableEq ι]
    (p v g : ι → ℝ) (hp : ∀ i, 0 ≤ p i) (hone : ∑ i, p i = 1) :
    (∑ i, p i*v i*∑ j, p j*((g i-g j)*(v i-v j)))^2 ≤
      (∑ i, p i*(v i)^2)*∑ i, p i*((1-p i)*
        ∑ j, p j*((g i-g j)*(v i-v j))^2) := by
  apply (weighted_square Finset.univ p v _ hp).trans
  apply mul_le_mul_of_nonneg_left _ (Finset.sum_nonneg fun i _ ↦
    mul_nonneg (hp i) (sq_nonneg _))
  apply Finset.sum_le_sum
  intro i _
  apply mul_le_mul_of_nonneg_left _ (hp i)
  let K := fun j ↦ (g i-g j)*(v i-v j)
  have hk : K i = 0 := by simp [K]
  have he (f : ι → ℝ) := Finset.sum_erase_add Finset.univ f (Finset.mem_univ i)
  have h0 : ∑ j ∈ Finset.univ.erase i, p j = 1-p i := by linarith only [he p, hone]
  have h1 : ∑ j ∈ Finset.univ.erase i, p j*K j = ∑ j, p j*K j := by
    simpa only [hk, mul_zero, add_zero] using he (fun j ↦ p j*K j)
  have h2 : ∑ j ∈ Finset.univ.erase i, p j*(K j)^2 = ∑ j, p j*(K j)^2 := by
    simp [Finset.sum_erase_eq_sub, hk]
  have h := weighted_square (Finset.univ.erase i) p (fun _ ↦ 1) K hp
  simpa only [one_pow, mul_one, h0, h1, h2, K] using h

/-- The numerator in the graph estimate is the covariance of v² and g. -/
theorem posterior_graph_numerator {ι : Type*} [Fintype ι]
    (p v g : ι → ℝ) (hone : ∑ i, p i = 1) :
    (∑ i, p i*v i*∑ j, p j*((g i-g j)*(v i-v j))) =
      (∑ i, p i*(v i)^2*g i)-(∑ i, p i*(v i)^2)*∑ j, p j*g j := by
  have row (i : ι) : (∑ j, p j*((g i-g j)*(v i-v j))) =
      g i*v i - g i*(∑ j, p j*v j) - v i*(∑ j, p j*g j) + ∑ j, p j*v j*g j := by
    calc
      _ = ∑ j, ((g i*v i)*p j - g i*(p j*v j) - v i*(p j*g j) + p j*v j*g j) := by
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ = _ := by simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib,
        ← Finset.mul_sum, hone, mul_one]
  simp_rw [row]
  calc
    _ = ∑ i, (p i*(v i)^2*g i - (p i*v i*g i)*(∑ j, p j*v j) -
        (p i*(v i)^2)*(∑ j, p j*g j) + (p i*v i)*(∑ j, p j*v j*g j)) := by
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = _ := by simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul]; ring

/-- The receiver can use independent gap and within-band transport prices.
Their squared coefficients add in the absorption condition. -/
theorem two_price_absorption (a b c x y : ℝ) (h : b^2+c^2 < 1) :
    (a+b*x+c*y)^2-(x^2+y^2) ≤ a^2/(1-b^2-c^2) := by
  have hp : 0 < 1-b^2-c^2 := by linarith
  apply (le_div_iff₀ hp).2
  nlinarith only [sq_nonneg (a*b-(1-b^2-c^2)*x), sq_nonneg (a*c-(1-b^2-c^2)*y),
    mul_nonneg hp.le (sq_nonneg (b*y-c*x))]

/-- A short part of a displacement has length at most k, and the whole
displacement at most d. This allows a separate charge for its far part. -/
theorem near_far_distance (n f k d : ℝ) (hn : 0 ≤ n) (hf : 0 ≤ f)
    (hk : n ≤ k) (hd : n+f ≤ d) :
    (n+f)^2 ≤ k*n+(d+k)*f := by
  nlinarith only [mul_nonneg (sub_nonneg.mpr hk) hn,
    mul_nonneg (sub_nonneg.mpr (add_le_add hd hk)) hf]

/-- If all reference-pair distances avoid (width, gap), moving each
point by less than r still cannot realize an intermediate separation. -/
theorem band_distance_obstruction (x y a b width gap r : ℝ)
    (h : |a-b| ≤ width ∨ gap ≤ |a-b|) (lo : width+2*r ≤ |x-y|)
    (hi : |x-y| ≤ gap-2*r) :
    r ≤ |x-a| ∨ r ≤ |y-b| := by
  by_contra! hn
  have one : |x-y| ≤ |x-a|+|a-b|+|y-b| := by
    calc
      |x-y| = |(x-a+(a-b))+(b-y)| := by ring_nf
      _ ≤ |x-a+(a-b)|+|b-y| := abs_add_le _ _
      _ ≤ |x-a|+|a-b|+|y-b| := by
        rw [abs_sub_comm b y]
        linarith only [abs_add_le (x-a) (a-b)]
  have two : |a-b| ≤ |x-a|+|x-y|+|y-b| := by
    calc
      |a-b| = |(a-x+(x-y))+(y-b)| := by ring_nf
      _ ≤ |a-x+(x-y)|+|y-b| := abs_add_le _ _
      _ ≤ |x-a|+|x-y|+|y-b| := by
        have t := abs_add_le (a-x) (x-y)
        rw [abs_sub_comm a x] at t
        linarith only [t]
  rcases h with h | h <;> linarith only [hn.1, hn.2, one, two, lo, hi, h]

/-- The squared-distance price leaves a transformed source. A polar
residual q contributes a constant whenever its pairing with s is nonpositive. -/
theorem tilted_movement_identity (s x a q t : ℝ) :
    (1+t)*(s-x)^2-t*(s-a)^2 =
      (s-((1+t)*x-t*a-q))^2 + 2*q*((1+t)*x-t*a)-q^2-2*q*s
        -t*(1+t)*(x-a)^2 := by ring

/-- A branch-independent cap bounds the cost lost when interpolating
source weights. Negative deficits can be discarded. -/
theorem capped_weight_deficit (w v cost cap : ℝ) (hc : 0 ≤ cost)
    (hb : cost ≤ cap) : v*cost - w*cost ≤ max (v-w) 0 * cap := by
  rw [← sub_mul]
  calc
    (v-w)*cost ≤ max (v-w) 0 * cost := mul_le_mul_of_nonneg_right (le_max_left _ _) hc
    _ ≤ _ := mul_le_mul_of_nonneg_left hb (le_max_right _ _)

/-- At a fixed radius and observation, separate uncertainty in the sign
from squared error about the conditional signed mean. -/
theorem radial_sign_variance (p n a g : ℝ) (h : p+n ≠ 0) :
    p*(a-g)^2+n*(-a-g)^2 =
      4*p*n*a^2/(p+n)+(p+n)*(a*(p-n)/(p+n)-g)^2 := by
  field_simp
  ring

/-- A cost floor for symmetric laws transfers to the squared error of
the best odd decoder once rearrangement and projection are supplied. -/
theorem folded_receiver_penalty (floor symmetric actual gain : ℝ)
    (hfloor : floor < symmetric) (hproject : symmetric ≤ actual+gain) :
    floor-actual < gain := by linarith

/-- A common fixed decoder cannot join two low-cost laws across a folded
observation barrier without paying receiver error on the opposite law. -/
theorem folded_mixture_penalty (floor cap left right mix gain t : ℝ)
    (ht : 0 ≤ t) (hu : t ≤ 1) (hl : left ≤ cap) (hr : right ≤ cap)
    (hf : floor < mix) (hm : mix ≤ (1-t)*left+t*(right+gain)) :
    floor-cap < t*gain := by
  nlinarith only [hf, hm, mul_le_mul_of_nonneg_left hl (sub_nonneg.mpr hu),
    mul_le_mul_of_nonneg_left hr ht]

open Filter Topology in
/-- The compact-limit step of the minimax argument. The path comparison
supplies the two converging energy sequences at the minimax level. -/
theorem compact_descent_fixed_point {X : Type*} [MetricSpace X]
    (K : Set X) (T : X → X) (F : X → ℝ) (c : ℝ)
    (hK : IsCompact K) (hT : Continuous T) (hF : Continuous F)
    (hstrict : ∀ x ∈ K, F (T x) = F x → T x = x)
    (x : ℕ → X) (hx : ∀ n, x n ∈ K)
    (hbefore : Tendsto (F ∘ x) atTop (𝓝 c))
    (hafter : Tendsto ((F ∘ T) ∘ x) atTop (𝓝 c)) :
    ∃ z ∈ K, T z = z ∧ F z = c := by
  obtain ⟨z, hz, φ, hφ, hlim⟩ := hK.tendsto_subseq hx
  have hb : F z = c := tendsto_nhds_unique
    ((hF.tendsto z).comp hlim) (hbefore.comp hφ.tendsto_atTop)
  have ha : F (T z) = c := tendsto_nhds_unique
    (((hF.comp hT).tendsto z).comp hlim) (hafter.comp hφ.tendsto_atTop)
  exact ⟨z, hz, hstrict z hz (ha.trans hb.symm), hb⟩

/-- Movement after replacing the first source radius by an origin contact. -/
theorem origin_contact_movement (x₁ x₂ u₁ u₂ : ℝ) (hx : 0 ≤ x₁) (hu : u₁ ≤ u₂) :
    (u₂-x₁-x₂)^2-2*x₁*x₂ ≤ x₁^2-2*x₁*u₁+(u₂-x₂)^2 := by
  nlinarith only [mul_nonneg hx (sub_nonneg.mpr hu)]

/-- Squared error at a nonzero central action strictly exceeds the value
at zero under the displayed Gaussian mean and even-square comparisons. -/
theorem central_action_excess (a u square base c : ℝ) (ha : 0 < a)
    (hmean : u ≤ a*c) (hsq : base ≤ square) (hc : c < 3/8) :
    base < (1+1/25 : ℝ)*a^2-2*a*u+square := by
  nlinarith only [hsq, mul_nonneg ha.le (sub_nonneg.mpr hmean),
    mul_pos (sq_pos_of_pos ha) (sub_pos.mpr hc), sq_pos_of_pos ha]

/-- Reflection gives distinct minimizers on a fixed observation level when
its fixed laws all exceed the certified path ceiling. Attainment, the
Gaussian reflection identities and the numerical barrier are hypotheses. -/
theorem reflected_fiber_minimizers {X : Type*} (R : X → X) (F H : X → ℝ)
    (h cap : ℝ) (hinv : ∀ x, H (R x) = H x) (hcost : ∀ x, F (R x) = F x)
    (hbar : ∀ x, H x = h → R x = x → cap < F x)
    (w x : X) (hw : H w = h) (hcheap : F w ≤ cap) (hx : H x = h)
    (hmin : ∀ y, H y = h → F x ≤ F y) :
    R x ≠ x ∧ H (R x) = h ∧ ∀ y, H y = h → F (R x) ≤ F y := by
  refine ⟨fun heq => ?_, (hinv x).trans hx, fun y hy => ?_⟩
  · exact (not_lt_of_ge ((hmin w hw).trans hcheap)) (hbar x hx heq)
  · rw [hcost x]
    exact hmin y hy

/-- Project each conditional mean onto a common decoder half-line. The
projection loss and the residual folded variance can both be charged. -/
theorem receiver_floor_projection (g m b : ℝ) (hb : b ≤ g) :
    (max (b-m) 0)^2 + (g-max m b)^2 ≤ (g-m)^2 := by
  rcases le_total m b with h | h
  · rw [max_eq_right h, max_eq_left (sub_nonneg.mpr h)]
    nlinarith only [mul_nonneg (sub_nonneg.mpr hb) (sub_nonneg.mpr h)]
  · rw [max_eq_left h, max_eq_right (sub_nonpos.mpr h)]
    simp

/-- A positive folded Gaussian transform whose curvature dominates that
of a binary transform also dominates its logarithmic slope on the half line. -/
theorem binary_log_slope (M V A : ℝ → ℝ) (r y : ℝ)
    (hM : ∀ t, HasDerivAt M (V t) t) (hV : ∀ t, HasDerivAt V (A t) t)
    (hzero : V 0 = 0) (hpos : 0 < M y)
    (hbound : ∀ t ≥ 0, r^2*M t ≤ A t) (hy : 0 ≤ y) :
    r*Real.tanh (r*y) ≤ V y / M y := by
  let W := fun t => V t * Real.cosh (r*t) - r * M t * Real.sinh (r*t)
  have hW (t : ℝ) :
      HasDerivAt W ((A t-r^2*M t)*Real.cosh (r*t)) t := by
    have hlin : HasDerivAt (fun x : ℝ => r*x) r t := by
      simpa using (hasDerivAt_id t).const_mul r
    convert ((hV t).mul ((Real.hasDerivAt_cosh _).comp t hlin)).sub
      (((hM t).const_mul r).mul ((Real.hasDerivAt_sinh _).comp t hlin)) using 1
    simp only [Function.comp_apply]
    ring
  have hm : MonotoneOn W (Set.Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici _)
    · exact fun t _ => (hW t).continuousAt.continuousWithinAt
    · exact fun t _ => (hW t).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [(hW t).deriv]
      exact mul_nonneg (sub_nonneg.mpr (hbound t (interior_subset ht)))
        (Real.cosh_pos _).le
  have hw := hm (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr hy) hy
  simp [W, hzero] at hw
  rw [Real.tanh_eq_sinh_div_cosh, ← mul_div_assoc]
  apply (div_le_div_iff₀ (Real.cosh_pos _) hpos).mpr
  linarith only [hw]

/-- In a mixture of a law and its reflection, pairing opposite observations
retains at least this fraction of the extra variance from hiding the label. -/
theorem reflection_variance_weight (z v : ℝ) (hz : 0 ≤ z) (hz' : z ≤ 1)
    (hv : 0 ≤ v) (hv' : v < 1) :
    1-z ≤ (1-z)/(1-z*v) := by
  have hp : z*v < 1 := (mul_le_of_le_one_left hv hz').trans_lt hv'
  apply (le_div_iff₀ (sub_pos.mpr hp)).mpr
  nlinarith only [mul_nonneg (sub_nonneg.mpr hz') (mul_nonneg hz hv)]

/-- Two price certificates can be combined after partial reflection when
their coefficients reproduce the original movement price and discounted risk. -/
theorem reflection_price_floor (m d e p v a b z B L : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hB : B ≤ p*m+d) (hL : L ≤ v*m+d)
    (hp : a*p+b*v=p) (hd : a+b=1-z) :
    a*B+b*L+z*e ≤ p*m+(1-z)*d+z*e := by
  calc
    _ ≤ a*(p*m+d)+b*(v*m+d)+z*e := by gcongr
    _ = (a*p+b*v)*m+(a+b)*d+z*e := by ring
    _ = _ := by rw [hp, hd]

private theorem oscillator_wronskian_deriv (F V A w v : ℝ → ℝ) (b C t : ℝ)
    (hF : HasDerivAt F (V t) t) (hV : HasDerivAt V (A t) t)
    (hw : HasDerivAt w (v t) t) (hv : HasDerivAt v (-b*w t) t) :
    HasDerivAt (fun s => V s*w s-(F s-C)*v s) ((A t+b*(F t-C))*w t) t := by
  convert (hV.mul hw).sub ((hF.sub_const C).mul hv) using 1
  ring

/-- Propagate both risk and its derivative from an arbitrary action. -/
theorem oscillator_comparison (F V A w v : ℝ → ℝ) (l r b C : ℝ)
    (hlr : l ≤ r) (hF : ∀ t, HasDerivAt F (V t) t) (hV : ∀ t, HasDerivAt V (A t) t)
    (hw : ∀ t, HasDerivAt w (v t) t) (hv : ∀ t, HasDerivAt v (-b*w t) t)
    (hpos : ∀ t ∈ Set.Icc l r, 0 ≤ w t)
    (hforce : ∀ t ∈ Set.Icc l r, 0 ≤ A t+b*(F t-C)) :
    V l*w l-(F l-C)*v l ≤ V r*w r-(F r-C)*v r := by
  let W := fun t => V t*w t-(F t-C)*v t
  have hd (t : ℝ) : HasDerivAt W ((A t+b*(F t-C))*w t) t :=
    oscillator_wronskian_deriv F V A w v b C t (hF t) (hV t) (hw t) (hv t)
  have hm : MonotoneOn W (Set.Icc l r) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
    · exact fun t _ => (hd t).continuousAt.continuousWithinAt
    · exact fun t _ => (hd t).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [(hd t).deriv]
      exact mul_nonneg (hforce t (interior_subset ht)) (hpos t (interior_subset ht))
  exact hm (Set.left_mem_Icc.mpr hlr) (Set.right_mem_Icc.mpr hlr) hlr

/-- At a stationary action the term from the initial slope vanishes. -/
theorem stationary_oscillator_comparison (F V A w v : ℝ → ℝ) (l r b C : ℝ)
    (hlr : l ≤ r) (hF : ∀ t, HasDerivAt F (V t) t) (hV : ∀ t, HasDerivAt V (A t) t)
    (hw : ∀ t, HasDerivAt w (v t) t) (hv : ∀ t, HasDerivAt v (-b*w t) t)
    (hpos : ∀ t ∈ Set.Icc l r, 0 ≤ w t)
    (hforce : ∀ t ∈ Set.Icc l r, 0 ≤ A t+b*(F t-C)) (hVl : V l = 0) :
    -(F l-C)*v l ≤ V r*w r-(F r-C)*v r := by
  simpa only [hVl, zero_mul, zero_sub, neg_mul] using
    oscillator_comparison F V A w v l r b C hlr hF hV hw hv hpos hforce

/-- With the cosine test centered between two low risks, the risk slope
must increase. Equal source inputs would require it to decrease. -/
theorem low_risk_slope_order (F V A w v : ℝ → ℝ) (l r b C : ℝ)
    (hlr : l < r) (hF : ∀ t, HasDerivAt F (V t) t) (hV : ∀ t, HasDerivAt V (A t) t)
    (hw : ∀ t, HasDerivAt w (v t) t) (hv : ∀ t, HasDerivAt v (-b*w t) t)
    (hpos : ∀ t ∈ Set.Icc l r, 0 ≤ w t)
    (hforce : ∀ t ∈ Set.Icc l r, 0 ≤ A t+b*(F t-C))
    (hcos : w r = w l) (hsin : v r = -v l) (hs : 0 < v l)
    (hl : F l < C) (hr : F r < C) : V l < V r := by
  have h := oscillator_comparison F V A w v l r b C hlr.le hF hV hw hv hpos hforce
  rw [hcos, hsin] at h
  by_contra! hrev
  have hmul := mul_le_mul_of_nonneg_right hrev (hpos l (Set.left_mem_Icc.mpr hlr.le))
  nlinarith [mul_pos (sub_pos.mpr hl) hs, mul_pos (sub_pos.mpr hr) hs]

/-- Two equal stationary values cannot enclose a positive oscillator test
when the shifted cost has strictly positive forcing throughout the interval. -/
theorem oscillator_excludes_tie (F V A w v : ℝ → ℝ) (l r b C : ℝ)
    (hlr : l < r) (hF : ∀ t, HasDerivAt F (V t) t) (hV : ∀ t, HasDerivAt V (A t) t)
    (hw : ∀ t, HasDerivAt w (v t) t) (hv : ∀ t, HasDerivAt v (-b*w t) t)
    (hpos : ∀ t ∈ Set.Ioo l r, 0 < w t)
    (hforce : ∀ t ∈ Set.Ioo l r, 0 < A t+b*(F t-C))
    (hl : F l = C) (hr : F r = C) (hVl : V l = 0) (hVr : V r = 0) : False := by
  let W := fun t => V t*w t-(F t-C)*v t
  have hd (t : ℝ) : HasDerivAt W ((A t+b*(F t-C))*w t) t :=
    oscillator_wronskian_deriv F V A w v b C t (hF t) (hV t) (hw t) (hv t)
  have hm : StrictMonoOn W (Set.Icc l r) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _)
    · exact fun t _ => (hd t).continuousAt.continuousWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      rw [(hd t).deriv]
      exact mul_pos (hforce t ht) (hpos t ht)
  have bad := hm (Set.left_mem_Icc.mpr hlr.le) (Set.right_mem_Icc.mpr hlr.le) hlr
  simp [W, hl, hr, hVl, hVr] at bad

/-- Opposite strict endpoint orderings force an interior equality of phase values. -/
theorem phase_value_crossing (f g : ℝ → ℝ) (l r : ℝ) (hlr : l < r)
    (hf : ContinuousOn f (Set.Icc l r)) (hg : ContinuousOn g (Set.Icc l r))
    (hl : f l < g l) (hr : g r < f r) : ∃ t ∈ Set.Ioo l r, f t = g t := by
  have hz : (0 : ℝ) ∈ Set.Icc ((f-g) l) ((f-g) r) :=
    ⟨sub_nonpos.mpr hl.le, sub_nonneg.mpr hr.le⟩
  obtain ⟨t, ht, he⟩ := intermediate_value_Icc hlr.le (hf.sub hg) hz
  change f t-g t = 0 at he
  have eq := sub_eq_zero.mp he
  exact ⟨t, ⟨lt_of_le_of_ne ht.1 (by rintro rfl; exact hl.ne eq),
    lt_of_le_of_ne ht.2 (by rintro rfl; exact hr.ne eq.symm)⟩, eq⟩

/-- If the fixed laws have two distinct minimizers of equal value, a global
minimizer either yields a distinct reflected partner or both fixed laws win. -/
theorem multiplicity_at_phase_crossing {X : Type*} (R : X → X) (F : X → ℝ)
    (a b x : X) (h : a ≠ b) (hab : F a = F b) (hinv : ∀ u, F (R u) = F u)
    (hfixed : ∀ u, R u = u → F a ≤ F u) (hx : ∀ u, F x ≤ F u) :
    ∃ u v : X, u ≠ v ∧ (∀ z, F u ≤ F z) ∧ ∀ z, F v ≤ F z := by
  by_cases he : R x = x
  · have ha := (hfixed x he).antisymm (hx a)
    exact ⟨a, b, h, fun z => ha.trans_le (hx z), fun z => (hab.symm.trans ha).trans_le (hx z)⟩
  · exact ⟨R x, x, he, fun z => (hinv x).trans_le (hx z), hx⟩

/-- A symmetric phase difference whose zeros are all crossed downwards cannot
recover from a negative value to a positive value. Only the left signs at
zeros are needed for this part of the argument. -/
theorem no_upward_phase_crossing (f : ℝ → ℝ) (u v : ℝ) (huv : u < v)
    (hf : Continuous f) (hu : f u < 0) (hv : 0 < f v)
    (hleft : ∀ z ∈ Set.Ioo u v, f z = 0 →
      ∃ x ∈ Set.Ioo u z, 0 < f x) : False := by
  let S := Set.Icc u v ∩ f ⁻¹' ({0} : Set ℝ)
  have hc : IsCompact S := isCompact_Icc.inter_right (isClosed_singleton.preimage hf)
  obtain ⟨a, ha, haz⟩ := intermediate_value_Icc huv.le hf.continuousOn
    (show 0 ∈ Set.Icc (f u) (f v) from ⟨hu.le, hv.le⟩)
  obtain ⟨z, hz, hmin⟩ := hc.exists_isLeast (show S.Nonempty from ⟨a, ha, haz⟩)
  have hzero : f z = 0 := hz.2
  have hinner : z ∈ Set.Ioo u v := by
    refine ⟨lt_of_le_of_ne hz.1.1 ?_, lt_of_le_of_ne hz.1.2 ?_⟩
    · rintro rfl
      exact hu.ne hzero
    · rintro rfl
      exact hv.ne' hzero
  obtain ⟨x, hx, hpos⟩ := hleft z hinner hzero
  obtain ⟨w, hw, he⟩ := intermediate_value_Icc hx.1.le hf.continuousOn
    (show 0 ∈ Set.Icc (f u) (f x) from ⟨hu.le, hpos.le⟩)
  exact (not_lt_of_ge (hmin (show w ∈ S from ⟨⟨hw.1, hw.2.trans
    (hx.2.le.trans hinner.2.le)⟩, he⟩))) (hw.2.trans_lt hx.2)

/-- Subtracting the quadratic movement from the drifted oscillator costs
at most λ / B for either unit drift. The analytic risk bound is an input. -/
theorem gap_edge_square (price B v r r₁ r₂ A C : ℝ) (hp : 0 ≤ price)
    (hB : 0 < B) (h : A ≤ r₂ - r₁ + B*r) :
    A + 2*price - price/B - B*C ≤
      (r₂+2*price) - (r₁+2*price*v) + B*(r+price*v^2-C) := by
  have hs := mul_nonneg (div_nonneg hp hB.le) (sq_nonneg (B*v-1))
  field_simp [ne_of_gt hB] at hs ⊢
  nlinarith [mul_nonneg (sub_nonneg.mpr h) hB.le]

/-- Testing a semiconcave upper tangent at its vertex bounds its slope
by the excess above a constant obstacle. -/
theorem slope_sq_le_obstacle (A e b : ℝ) (hA : 0 < A)
    (h : ∀ d : ℝ, 0 ≤ e+b*d+A*d^2) : b^2 ≤ 4*A*e := by
  have hv := h (-b/(2*A))
  field_simp [ne_of_gt hA] at hv
  nlinarith

/-- The two tangent tests at a downward slope jump give the height
of the squared tent at its vertex, including equality. -/
theorem jump_obstacle_height (A e b c r : ℝ) (hA : 0 < A) (hr : 0 ≤ r)
    (hb : ∀ d : ℝ, 0 ≤ e+b*d+A*d^2) (hc : ∀ d : ℝ, 0 ≤ e+c*d+A*d^2)
    (hj : 4*A*r ≤ b-c) : A*r^2 ≤ e := by
  have h₁ := slope_sq_le_obstacle A e b hA hb
  have h₂ := slope_sq_le_obstacle A e c hA hc
  have h₃ : (4*A*r)^2 ≤ (b-c)^2 :=
    pow_le_pow_left₀ (by positivity) hj 2
  have h₄ : 4*A*(A*r^2) ≤ 4*A*e := by
    nlinarith [sq_nonneg (b+c)]
  nlinarith [mul_pos hA (show (0:ℝ) < 4 by norm_num)]

/-- Reoptimization at a higher price can only reduce the quantity priced. -/
theorem pooling_loss_mono (f₀ f₁ k₀ k₁ a b : ℝ) (hab : a < b)
    (ha : f₀+a*k₀ ≤ f₁+a*k₁) (hb : f₁+b*k₁ ≤ f₀+b*k₀) : k₁ ≤ k₀ := by
  by_contra! hn
  nlinarith [mul_pos (sub_pos.mpr hab) (sub_pos.mpr hn)]

/-- If each phase wins one of two loss tests by a fixed margin, sharing
an encoder at a tie has a first-order cost even after reoptimization. -/
theorem pooling_shared_encoder_margin (a b ma mb d : ℝ)
    (ha : ma ≤ a) (hb : mb ≤ b) (h : ma+d ≤ a ∨ mb+d ≤ b) :
    (ma+mb+d)/2 ≤ (a+b)/2 := by
  rcases h with h | h <;> linarith

/-- Equality between joint and separately attained minima forces the same
state to minimize each loss. The compactness step is external. -/
theorem pooling_common_minimizer {X : Type*} (A B : X → ℝ) (a b : ℝ) (x : X)
    (ha : ∀ z, a ≤ A z) (hb : ∀ z, b ≤ B z)
    (he : A x+B x = a+b) : A x = a ∧ B x = b := by
  constructor <;> linarith [ha x, hb x]

/-- Three posterior values cancel the term linear in the signal when
recovering its law from the conditional channel response. -/
theorem three_reading_reconstruction (s a b c : ℝ) :
    (b-a)*((c-s)^2-(a-s)^2) - (c-a)*((b-s)^2-(a-s)^2)
    = (b-a)*(c-a)*(c-b) := by
  ring

/-- Testing the minimizers with the smallest and largest first variation
on opposite sides gives an upper bound on their spread at finite price. -/
theorem two_sided_response_spread (v vp vm t small large : ℝ)
    (hp : vp ≤ v+t*small) (hm : vm ≤ v-t*large) :
    t*(large-small) ≤ 2*v-vp-vm := by
  linarith

/-- Two distinct nonzero values determine the quadratic coefficient in
the recovery of a Gaussian optimizer up to reflection. -/
theorem even_response_scale (c d x y : ℝ) (hx : x ≠ 0) (hy : y ≠ 0)
    (hne : x ≠ y) (h₁ : c*x+d*x^2 = 0) (h₂ : c*y+d*y^2 = 0) : d = 0 := by
  have h₃ : x*(c+d*x) = 0 := by linarith only [h₁]
  have h₄ : y*(c+d*y) = 0 := by linarith only [h₂]
  have h₅ := (mul_eq_zero.mp h₃).resolve_left hx
  have h₆ := (mul_eq_zero.mp h₄).resolve_left hy
  have h₇ : d*(x-y) = 0 := by linarith only [h₅, h₆]
  exact (mul_eq_zero.mp h₇).resolve_right (sub_ne_zero.mpr hne)

/-- Revealing a binary signal label removes its between-label posterior variance.
The weights here are unnormalized observation densities. -/
theorem binary_label_variance (a b u v : ℝ) (h : a+b ≠ 0) :
    a*u^2+b*v^2-(a*u+b*v)^2/(a+b) = a*b/(a+b)*(u-v)^2 := by
  field_simp
  ring

/-- A comparison encoder can keep an arbitrary tail policy if its conditional
core saving exceeds the cost of hiding the core label. -/
theorem shared_tail_saving (old new core trial tail cost d : ℝ)
    (ho : core+tail ≤ old) (hn : new ≤ trial+tail+cost)
    (hs : d ≤ core-trial-cost) : d ≤ old-new := by
  linarith

/-- Uniform quadrature errors survive minimization over the receiver. -/
theorem profiled_quadrature_error {X : Type*} (F G : X → ℝ) (f g : X) (e : ℝ)
    (hf : ∀ x, F f ≤ F x) (hg : ∀ x, G g ≤ G x)
    (h : ∀ x, |F x-G x| ≤ e) : |F f-G g| ≤ e := by
  obtain ⟨lf, uf⟩ := abs_le.mp (h f)
  obtain ⟨lg, ug⟩ := abs_le.mp (h g)
  exact abs_le.mpr ⟨by linarith [hg f], by linarith [hf g]⟩

/-- The row-sum identity from common translation turns the Gaussian Hessian
into a form testing only differences of velocities. This finite algebra does
not assume a sign for the cross-band kernel. -/
theorem velocity_pair_form {ι : Type*} [Fintype ι] (K : ι → ι → ℝ) (v : ι → ℝ)
    (hs : ∀ i j, K i j = K j i) :
    ∑ i, ∑ j, K i j * (v i-v j)^2 =
      2*((∑ i, ∑ j, K i j*(v i)^2)-(∑ i, ∑ j, K i j*v i*v j)) := by
  have swap : (∑ i, ∑ j, K i j*(v j)^2) = ∑ i, ∑ j, K i j*(v i)^2 := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by rw [hs j i]
  calc
    _ = ∑ i, ∑ j, (K i j*(v i)^2+K i j*(v j)^2-2*(K i j*v i*v j)) := by
      exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
    _ = _ := by
      simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum]
      rw [swap]
      ring

/-- A Hilbert-space gradient norm and quadratic growth certify the global
value on a convex section once the functional estimate is supplied. -/
theorem section_gradient_floor (F G c d v : ℝ) (hc : 0 < c)
    (h : F-G*d+c*d^2 ≤ v) : F-G^2/(4*c) ≤ v := by
  have bound : G*d-c*d^2 ≤ G^2/(4*c) := by
    apply (le_div_iff₀ (show 0 < 4*c by positivity)).2
    nlinarith [sq_nonneg (2*c*d-G)]
  linarith

/-- Relative control of both Gaussian tail probabilities controls the value of
any nonnegative concave density profile on the probability interval. -/
theorem concave_quantile_ratio (J : ℝ → ℝ) (a b c : ℝ)
    (ha : a ∈ Set.Icc (0 : ℝ) 1) (hc : 0 ≤ c) (hlt : c < 1)
    (hleft : c*a ≤ b) (hright : c*(1-a) ≤ 1-b)
    (hn : ∀ x ∈ Set.Icc (0 : ℝ) 1, 0 ≤ J x)
    (hj : ConcaveOn ℝ (Set.Icc (0 : ℝ) 1) J) : c*J a ≤ J b := by
  let x := (b-c*a)/(1-c)
  have hd : 0 < 1-c := by linarith
  have hx : x ∈ Set.Icc (0 : ℝ) 1 := by
    constructor
    · exact div_nonneg (by linarith) hd.le
    · apply (div_le_iff₀ hd).2
      linarith
  have he : c*a+(1-c)*x = b := by
    dsimp [x]
    field_simp
    ring
  have h := hj.2 ha hx hc hd.le (show c+(1-c) = 1 by ring)
  simp only [smul_eq_mul, he] at h
  linarith [mul_nonneg hd.le (hn x hx)]

/-- Eliminating one transverse coordinate retains a lower bound depending
only on the remaining coordinates, for any sign of the remaining form. -/
theorem switch_schur_floor (p x z r : ℝ) (hp : 0 < p) :
    r-z^2/p ≤ p*x^2+2*x*z+r := by
  have h : 0 ≤ (p*x+z)^2/p := div_nonneg (sq_nonneg _) hp.le
  have he : (p*x+z)^2/p = p*x^2+2*x*z+z^2/p := by
    field_simp
    ring
  linarith [he]

open scoped InnerProductSpace in
/-- A trial shape response certifies a lower bound after arbitrary Hilbert
space shape variations. Only the squared residual is charged. -/
theorem shape_response_residual {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (H : E →ₗ[ℝ] E) (c : ℝ) (hc : 0 < c)
    (hs : ∀ a b, ⟪H a,b⟫_ℝ = ⟪a,H b⟫_ℝ)
    (hp : ∀ d, c*‖d‖^2 ≤ ⟪H d,d⟫_ℝ) (v w x : E) :
    ⟪H w,w⟫_ℝ-2*⟪v,w⟫_ℝ-‖v-H w‖^2/c ≤ ⟪H x,x⟫_ℝ-2*⟪v,x⟫_ℝ := by
  let d := x-w
  have hx : x = w+d := by dsimp [d]; abel
  have hcross := real_inner_le_norm (v-H w) d
  rw [inner_sub_left] at hcross
  have hsym : ⟪H d,w⟫_ℝ = ⟪H w,d⟫_ℝ := (hs d w).trans (real_inner_comm _ _)
  have h := section_gradient_floor (⟪H w,w⟫_ℝ-2*⟪v,w⟫_ℝ) (2*‖v-H w‖) c ‖d‖
      (⟪H x,x⟫_ℝ-2*⟪v,x⟫_ℝ) hc (by
    rw [hx, map_add]
    simp only [inner_add_left, inner_add_right]
    linarith [hp d])
  convert h using 1
  ring

/-- With the same uniform random number for two barycentric roundings, the
difference of their indicator terms takes these three values (up to sign,
translation and exchange of the sites). Its range has diameter at most H. -/
theorem common_round_difference_span (a b H x y : ℝ)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (haH : a ≤ H) (hbH : b ≤ H)
    (hx : x = 0 ∨ x = a ∨ x = a-b) (hy : y = 0 ∨ y = a ∨ y = a-b) :
    |x-y| ≤ H := by
  rcases hx with (rfl | rfl | rfl) <;> rcases hy with (rfl | rfl | rfl) <;>
    rw [abs_le] <;> constructor <;> linarith

/-- On the middle observation interval the posterior variance prices the
high-slope part. Middle signals decoded outside cost at least the squared
half-gap. The two loss charges concern disjoint observations. -/
theorem middle_low_slope_mass (c v inside outside low mass D : ℝ)
    (hc : 0 < c) (hv : c ≤ v) (ho : 0 ≤ outside)
    (hm : mass ≤ low + inside + outside)
    (hD : c*inside + v*outside ≤ D) : mass - D/c ≤ low := by
  have bound : (mass-low)*c ≤ D := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hv) ho,
      mul_nonneg (sub_nonneg.mpr hm) hc.le]
  linarith [(le_div_iff₀ hc).2 bound]

/-- Four actions at two input thresholds. Removing the common source
translation leaves two within-threshold variances and the squared
difference of the two weighted displacements. -/
theorem two_tie_movement_identity (p q l r z s x : ℝ) :
    (p*(-l-x)^2 + (1-p)*x^2 + (1-q)*(z-x-s)^2 + q*(z+r-x-s)^2)/2 =
    (p*(1-p)*l^2+q*(1-q)*r^2)/2 + (z+p*l+q*r-s)^2/4 +
      (x-(-p*l+z+q*r-s)/2)^2 := by ring

/-- Different relative mass tolerances charge their own squared radii. -/
theorem priced_mass_intervals {ι : Type*} [Fintype ι] (p a r : ι → ℝ)
    (Q D F V : ℝ) (hp : ∀ i, 0 ≤ p i) (ha : ∀ i, (a i)^2 ≤ (r i)^2)
    (hq : 0 ≤ Q + ∑ i, p i*(a i)^2) (hf : F-D+Q ≤ V) :
    F-D-(∑ i, p i*(r i)^2) ≤ V := by
  have bound : (∑ i, p i*(a i)^2) ≤ ∑ i, p i*(r i)^2 :=
    Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (ha i) (hp i)
  linarith

/-- A positive quadratic form after a weighted mass penalty gives a uniform
lower bound on a whole box of relative mass changes. -/
theorem weighted_mass_box_floor {ι : Type*} [Fintype ι] (w a : ι → ℝ)
    (ρ η Q D F V : ℝ) (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1)
    (ha : ∀ i, (a i)^2 ≤ η^2) (hr : 0 ≤ ρ)
    (hq : 0 ≤ Q + ρ*(∑ i, w i*(a i)^2)) (hf : F-D+Q ≤ V) :
    F-D-ρ*η^2 ≤ V := by
  have bound : (∑ i, w i*(a i)^2) ≤ η^2 := by
    calc
      _ ≤ ∑ i, w i*η^2 := Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (ha i) (hw i)
      _ = η^2 := by rw [← Finset.sum_mul, hs, one_mul]
  linarith [mul_le_mul_of_nonneg_left bound hr]

/-- The inverse-rank term for two oppositely translated signal laws
loses exactly the shift charge which is restored by the relative
stationarity residual. The remaining contact obstacles are positive. -/
theorem translated_contact_bounds (price b rank obstacle gain residual : ℝ)
    (ho : 0 ≤ obstacle) (hg : 0 ≤ gain)
    (hr : gain = obstacle + 2*price*(rank-b^2))
    (hs : residual = gain + 2*price*b^2) :
    2*price*rank ≤ residual ∧ 2*price*b^2 ≤ residual := by
  constructor <;> nlinarith

/-- Two finite price queries enclose a local reading at every optimum.
Here scale is twice the movement price times the positive query step. -/
theorem two_price_reading (scale m lowNeg lowPos value upper : ℝ)
    (h : 0 < scale) (hu : value ≤ upper)
    (hn : lowNeg ≤ value + scale*m) (hp : lowPos ≤ value - scale*m) :
    (lowNeg-upper)/scale ≤ m ∧ m ≤ (upper-lowPos)/scale := by
  constructor
  · apply (div_le_iff₀ h).2
    linarith [mul_comm m scale]
  · apply (le_div_iff₀ h).2
    linarith [mul_comm m scale]

/-- The finite movement change for a symmetric outward shift on two
equiprobable tails. The means are outward signed displacements before the shift. -/
theorem symmetric_tail_shift_gain (price mass step right left change : ℝ)
    (hp : 0 < price) (hm : 0 < mass) (hs : 0 < step)
    (hcut : step < right + left)
    (hc : change = price * mass * (step^2 - step * (right + left))) :
    change < 0 := by
  have hn : price * mass * step * (right + left - step) > 0 :=
    mul_pos (mul_pos (mul_pos hp hm) hs) (sub_pos.mpr hcut)
  linarith [show change = -(price * mass * step * (right + left - step)) by
    rw [hc]; ring]

/-- Correcting an outward source perturbation back to its old variance
strengthens a positive displacement pairing when the signal-source
covariance is strictly below the source variance. -/
theorem normalized_rank_pairing (force scale cov variance : ℝ)
    (hf : 0 < force) (hs : 0 < scale) (hc : cov < variance) :
    0 < force - scale * (cov - variance) := by
  nlinarith [mul_pos hs (sub_pos.mpr hc)]

/-- A nearby trial center and a uniform conditional cost ceiling bound the
risk at an occupied action for every source rank simultaneously. -/
theorem near_action_risk_cap (p H C b d x r : ℝ) (hp : 0 ≤ p) (hd : 0 ≤ d)
    (hb : d ≤ b) (hC : C = H + p*b^2) (hc : r + p*(x-d)^2 ≤ C)
    (ht : r + p*(x-d)^2 ≤ H + p*x^2) : r ≤ C - p*(b-d)^2 := by
  by_cases hx : x ≤ b
  · nlinarith [mul_nonneg (mul_nonneg hp hd) (sub_nonneg.mpr hx)]
  · have hxb : 0 ≤ x-b := by linarith
    have hsum : 0 ≤ x+b-2*d := by linarith
    nlinarith [mul_nonneg (mul_nonneg hp hxb) hsum]

/-- Testing the outer action and its trial center on one observation half-line
turns that half of the center risk into a debit in source-distance units. -/
theorem half_line_contact_distance (p d x h risk overlap β e : ℝ)
    (hp : 0 < p) (hd : 0 < d)
    (htrial : risk + p*(x-d)^2 ≤ h + p*x^2)
    (htest : overlap ≤ risk + 2*p*d*β*e) :
    d/2 + (overlap-h)/(2*p*d) ≤ x + β*e := by
  have hpos : 0 < 2*p*d := by positivity
  have bound : (overlap-h)/(2*p*d) ≤ x+β*e-d/2 := by
    apply (div_le_iff₀ hpos).2
    nlinarith [htrial, htest]
  linarith

/-- Under the score bound the quadratic cost is minimized at the largest
admissible mean derivative. Here q is the reciprocal information factor. -/
theorem derivative_budget_quadratic (p q a L : ℝ) (hp : 0 ≤ p) (hq : 0 ≤ q)
    (ha : a ≤ L) (hL : q*L ≤ p*(1-L)) :
    p*(1-L)^2 + q*L^2 ≤ p*(1-a)^2 + q*a^2 := by
  nlinarith [mul_nonneg (add_nonneg hp hq) (sq_nonneg (L-a)),
    mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hL)]

/-- Crossing an obstacle of height h squared with inverse speed v costs
at least twice h, with equality exactly at the optimal speed. -/
theorem inverse_speed_excess (h v : ℝ) (hv : 0 < v) :
    v*h^2 + 1/v - 2*h = (v*h-1)^2/v := by
  field_simp [ne_of_gt hv]
  ring

/-- Matching first moments f across distances a,b pays the binary prior
variance times the pair mass, including for unequal source weights. -/
theorem binary_barycenter_weight (f a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    (f/a + f/b) * (a/(a+b)) * (b/(a+b)) = f/(a+b) := by
  have hab : a+b ≠ 0 := ne_of_gt (by positivity)
  field_simp [ne_of_gt ha, ne_of_gt hb, hab]
  ring

/-- The movement decrease when an affine function of centered source
replaces the submitted signal in a cell while preserving its mean. -/
theorem within_cell_movement_gain (price t vx vs cov bias : ℝ) :
    price*(bias^2 + vx + vs - 2*cov) - price*(bias^2 + (1-t)^2*vx) =
    price*((2*t-t^2)*vx+vs-2*cov) := by ring

/-- Pricing one observation with a density secant has two explicit squared
errors. Here v is the exact positive quadratic coefficient. -/
theorem interface_price_error (a p lo hi v d t : ℝ) (ha : a ≠ 0) (hv : v ≠ 0)
    (h : v = p + p^2/a) :
    d^2/v - (2*t*d - t^2*(p+((lo+hi)*p-lo*hi)/a)) =
    (d-v*t)^2/v + t^2*(p-lo)*(hi-p)/a := by
  have hs : p+((lo+hi)*p-lo*hi)/a = v+(p-lo)*(hi-p)/a := by
    rw [h]
    field_simp [ha]
    ring
  rw [hs]
  field_simp [ha, hv]
  ring

/-- The excess over the optimal common translation for two quadratic
movement charges is again a square. This retains a prescribed mean gap. -/
theorem two_band_translation (m q i o x y : ℝ) (h : m + q ≠ 0) :
    m*(i-x)^2 + q*(o-y)^2 - m*q/(m+q)*((o-i)-(y-x))^2 =
    (m*(i-x)+q*(o-y))^2/(m+q) := by
  field_simp [h]
  ring

/-- A signal selected at some source input obeys the parabolic upper
chord of receiver risk between any two trial signals surrounding it. -/
theorem occupied_risk_chord (p a b x t ra rb r : ℝ) (ht : 0 ≤ t) (hu : t ≤ 1)
    (ha : p*((1-t)*a+t*b-x)^2+r ≤ p*(a-x)^2+ra)
    (hb : p*((1-t)*a+t*b-x)^2+r ≤ p*(b-x)^2+rb) :
    r ≤ (1-t)*ra+t*rb+p*t*(1-t)*(b-a)^2 := by
  have h := add_le_add (mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr hu))
    (mul_le_mul_of_nonneg_left hb ht)
  linarith only [h]

/-- A linear lower price at a rank cut and a fraction of tail mean
movement can be combined even when the transmitted centroid varies. -/
theorem rank_label_mean_price (a b d e H : ℝ) (ha : 0 < a)
    (h : b*(d-e) ≤ H) :
    b*d - b^2/(4*a) ≤ H + a*e^2 := by
  have hs : 0 ≤ (2*a*e-b)^2/(4*a) := by positivity
  have he : (2*a*e-b)^2/(4*a) = a*e^2-b*e+b^2/(4*a) := by
    field_simp [ne_of_gt ha]
    ring
  rw [he] at hs
  linarith only [hs,h]

/-- A measured Gaussian value at a midpoint generates a positive Gram kernel. -/
theorem gaussian_sample_gram (u a b : ℝ) :
    Real.exp (-(((a-b)/2)^2)) * Real.exp (-((u-(a+b)/2)^2)) =
    Real.exp (-((u-a)^2)/2) * Real.exp (-((u-b)^2)/2) := by
  rw [← Real.exp_add, ← Real.exp_add]
  congr 1
  ring

/-- A signed price on a measurement with common unknown scale.
Summing the bounds prices a whole relative measurement box. -/
theorem gaussian_sample_price (p v c r e : ℝ) (hv : |v-c*r| ≤ e*c*r) :
    p*v ≤ c*r*(p+e*|p|) := by
  have h : p*(v-c*r) ≤ |p| * (e*c*r) := calc
    p*(v-c*r) ≤ |p*(v-c*r)| := le_abs_self _
    _ = |p| * |v-c*r| := abs_mul _ _
    _ ≤ |p| * (e*c*r) := mul_le_mul_of_nonneg_left hv (abs_nonneg _)
  linarith only [h]

/-- Subtracting the Gaussian movements of two fixed signal laws cancels
the source variance, leaving a margin affine in each parameter separately. -/
theorem radial_price_rectangle (l₀ l₁ s₀ s₁ a b q c d : ℝ) :
    let margin := fun (l s : ℝ) => l*(q-2*s*c)+d
    margin ((1-a)*l₀+a*l₁) ((1-b)*s₀+b*s₁) =
      (1-a)*(1-b)*margin l₀ s₀ + a*(1-b)*margin l₁ s₀ +
      (1-a)*b*margin l₀ s₁ + a*b*margin l₁ s₁ := by
  dsimp
  ring

/-- A feasible policy with known signed observation bias forces a bias
in every minimizer at a positive observation price. -/
theorem radial_trial_price (v lower upper j t h trial : ℝ)
    (ht : 0 < t) (hl : lower ≤ v) (hv : v ≤ j)
    (hc : j-t*h ≤ upper-t*trial) :
    trial-(upper-lower)/t ≤ h := by
  rw [sub_le_iff_le_add, ← sub_le_iff_le_add']
  apply (le_div_iff₀ ht).2
  linarith only [hl,hv,hc]

/-- Distinct optimizers strictly beating each other at their respective
prices have strictly ordered measured biases. -/
theorem strict_price_bias_order (l r a b j k : ℝ) (hlr : l < r)
    (hl : j-l*a < k-l*b) (hr : k-r*b < j-r*a) : a < b := by
  have hp : 0 < (r-l)*(b-a) := by linarith only [hl,hr]
  exact sub_pos.mp ((mul_pos_iff_of_pos_left (sub_pos.mpr hlr)).mp hp)

/-- Inserting a block with likelihood b into one with likelihood a.
Discounting the whole incoming risk leaves a nonnegative multiple of
its conditional variance. -/
theorem sign_insertion_credit (a b v d : ℝ) (ha : 0 < a) (hb : 0 ≤ b)
    (hv : 0 ≤ v) :
    a/(a+b)*b*(v+d^2) ≤ b*v + a*b/(a+b)*d^2 := by
  have hp : 0 < a+b := by linarith
  field_simp [hp]
  nlinarith only [mul_nonneg (sq_nonneg b) hv]

/-- Once a heavy shell's mass has a verified minimum, all nonnegative
prices on the other edits can be kept as an independent cost credit. -/
theorem sign_heavy_lower (j ref loss credit price moved minimum : ℝ)
    (hj : ref-loss+credit+price*moved ≤ j) (hp : 0 ≤ price)
    (hb : minimum ≤ moved) : ref-loss+credit+price*minimum ≤ j := by
  linarith only [hj, mul_le_mul_of_nonneg_left hb hp]

/-- Pooling two posterior residuals with positive output densities
keeps their squared sum divided by their combined density. -/
theorem pooled_receiver_residual (p q a b : ℝ) (hp : 0 < p) (hq : 0 < q) :
    a^2/p + b^2/q - (a+b)^2/(p+q) = (q*a-p*b)^2/(p*q*(p+q)) := by
  have hs : 0 < p+q := add_pos hp hq
  field_simp [ne_of_gt hp, ne_of_gt hq, ne_of_gt hs]
  ring

/-- The area bonus from pooling curvature atoms at nearby shift centers. -/
theorem pooled_switch_area (r s d : ℝ) (h : r+s ≠ 0) :
    2*(r+s)^3/3 - 2*r*s*d^2/(r+s) - (2*r^3/3+2*s^3/3) =
      2*r*s*((r+s)^2-d^2)/(r+s) := by
  field_simp [h]
  ring

/-- A bound on the wrongly signed mass encloses the contribution to a
signed posterior moment at any observation threshold. -/
theorem oriented_posterior_moment (q e w d b : ℝ) (hw : 0 ≤ w) (he : w ≤ e) :
    (q-e)*d + e*min d b ≤ (q-w)*d + w*b ∧
    (q-w)*d + w*b ≤ (q-e)*d + e*max d b := by
  constructor
  · nlinarith only [mul_nonneg (sub_nonneg.mpr he) (sub_nonneg.mpr (min_le_left d b)),
      mul_nonneg hw (sub_nonneg.mpr (min_le_right d b))]
  · nlinarith only [mul_nonneg (sub_nonneg.mpr he) (sub_nonneg.mpr (le_max_left d b)),
      mul_nonneg hw (sub_nonneg.mpr (le_max_right d b))]

/-- Three ordered outputs pay the sum of both adjacent binary risks
even though the middle likelihood is used in each. -/
theorem adjacent_binary_risks (a b c u v : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    a*b*u^2/(a+b) + b*c*v^2/(b+c) ≤
      (a*b*u^2+b*c*v^2+a*c*(u+v)^2)/(a+b+c) := by
  have h : (a*b*u^2+b*c*v^2+a*c*(u+v)^2)/(a+b+c) -
      (a*b*u^2/(a+b)+b*c*v^2/(b+c)) =
      a^2*c*u^2/((a+b)*(a+b+c)) + a*c^2*v^2/((b+c)*(a+b+c)) +
      2*a*c*u*v/(a+b+c) := by
    field_simp [ne_of_gt (add_pos ha hb), ne_of_gt (add_pos hb hc),
      ne_of_gt (add_pos (add_pos ha hb) hc)]
    ring
  apply sub_nonneg.mp
  rw [h]
  positivity

/-- Only the two endpoint populations can contribute a positive remainder
after subtracting both overlapping two-population risks. -/
theorem adjacent_binary_remainder_upper (a b c u v : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) :
    (a*b*u^2+b*c*v^2+a*c*(u+v)^2)/(a+b+c) -
      a*b*u^2/(a+b) - b*c*v^2/(b+c) ≤ a*c*(u+v)^2/(a+b+c) := by
  have h₁ : a*b*u^2/(a+b+c) ≤ a*b*u^2/(a+b) :=
    div_le_div_of_nonneg_left (by positivity) (by positivity) (by linarith)
  have h₂ : b*c*v^2/(a+b+c) ≤ b*c*v^2/(b+c) :=
    div_le_div_of_nonneg_left (by positivity) (by positivity) (by linarith)
  rw [add_div, add_div]
  linarith

/-- An ordered source reassignment with equal transferred first moments
costs at most the span of its two signal groups times that moment. -/
theorem cut_chord_moment (u v hi lo m : ℝ)
    (hu : lo*m ≤ u) (hv : v ≤ hi*m) : v-u ≤ (hi-lo)*m := by
  rw [sub_mul]
  linarith

/-- Complete the movement square in the Gaussian signal perturbation. -/
theorem tilted_movement_price (μ η s x : ℝ) (hμ : μ ≠ 0) :
    μ*(s-x)^2 - η*x*(s-x) =
      μ*(s-(1+η/(2*μ))*x)^2 - η^2*x^2/(4*μ) := by
  field_simp [hμ]
  ring

/-- A lower on the rank-perturbed comparison gives true excess using
only an upper on the unrestricted value. -/
theorem rank_perturbation_excess (J V U gain slope : ℝ) (h : 0 ≤ slope)
    (hU : V ≤ U) (hJ : V + gain ≤ (1+slope)*J) :
    (gain-slope*U)/(1+slope) ≤ J-V := by
  apply (div_le_iff₀ (by linarith : 0 < 1+slope)).2
  nlinarith [mul_le_mul_of_nonneg_left hU h]

/-- Scaling the price preserves a certified excess when the gain has a
price-independent nonpositive intercept and the value upper scales by q. -/
theorem rank_price_transfer (gain slope U V J q penalty δ : ℝ)
    (hs : 0 ≤ slope) (hq : 1 ≤ q) (hp : 0 ≤ penalty)
    (h0 : (1+slope)*δ ≤ gain-slope*U) (hU : V ≤ q*U)
    (hJ : V+q*gain+(q-1)*penalty ≤ (1+slope)*J) :
    q*δ ≤ J-V := by
  have hq0 : 0 ≤ q := by linarith
  have hmul := mul_le_mul_of_nonneg_left h0 hq0
  have hupper := mul_le_mul_of_nonneg_left hU hs
  have hpen := mul_nonneg (sub_nonneg.mpr hq) hp
  have hprod : (1+slope)*(q*δ) ≤ (1+slope)*(J-V) := by
    nlinarith
  exact (mul_le_mul_iff_right₀ (by linarith : 0 < 1+slope)).mp hprod

/-- A finite receiver minimum W is within d of the unrestricted section V.
    A strict lower for W transfers with precisely that allowance. -/
theorem matched_receiver_exclusion (W V U d : ℝ)
    (h : W ≤ V+d) (hW : U+d < W) : U < V := by
  linarith

/-- Posterior projection and two successive receiver comparisons price a
    whole class around a reference receiver. The form uses RMS errors. -/
theorem matched_receiver_neighborhood (C H regret a b : ℝ)
    (hr : 0 ≤ regret) (hb : regret ≤ a+b) (h : H ≤ C+regret^2) :
    H-(a+b)^2 ≤ C := by
  have hsq := mul_self_le_mul_self hr hb
  nlinarith

/-- Tilting a Gaussian likelihood shifts the observation by t. The
    remaining factor is independent of the signal and cancels in Bayes' rule. -/
theorem gaussian_signal_tilt (s y t : ℝ) :
    t*s-(y-s)^2/2 = -(y+t-s)^2/2+t*y+t^2/2 := by
  ring

/-- A finite upper on the single-receiver minimum and a finite lower
    on the paired minimum bound the true optimizer diameter squared. -/
theorem paired_receiver_diameter (V W P L δ τ D : ℝ)
    (hτ : 0 < τ) (hV : V ≤ W) (hp : P ≤ V-τ*D^2) (hl : L ≤ P+δ) :
    D^2 ≤ (W-L+δ)/τ := by
  apply (le_div_iff₀ hτ).2
  nlinarith

/-- The relative action can be priced before the source is observed in
    the paired frozen objective. -/
theorem paired_receiver_quadratic (price τ x m q : ℝ) :
    price*((m+q-x)^2+(m-q-x)^2)/2 - τ*((m+q)-(m-q))^2 =
      price*(m-x)^2 + (price-4*τ)*q^2 := by
  ring

/-- The first coefficient inequality for the iid posterior difference. -/
theorem iid_fourth_ratio (variance fourth : ℝ) (h : variance^2 ≤ fourth) :
    2*(2*variance)^2 ≤ 2*fourth + 6*variance^2 := by
  nlinarith

/-- Symmetrizing the unequal binary likelihood denominators gives a harmonic weight. -/
theorem harmonic_weight_numerator (p q K L : ℝ) :
    ((p*K+q*L)+(p*L+q*K)) * ((p+q)*(K+L)) - 4*(p*K+q*L)*(p*L+q*K)
    = ((p-q)*(K-L))^2 := by
  ring

/-- A separation lower price and ordinary optimality can be interpolated. -/
theorem priced_pair_secant (V J B D τ β : ℝ)
    (hb : 0 < β) (ht : 0 ≤ τ) (hs : τ ≤ β)
    (hv : V ≤ J) (hp : B+β*D ≤ J) :
    V-τ*(V-B)/β ≤ J-τ*D := by
  have ha := mul_le_mul_of_nonneg_left hv (sub_nonneg.mpr hs)
  have hc := mul_le_mul_of_nonneg_left hp ht
  field_simp [ne_of_gt hb]
  nlinarith

/-- Two actions pay their binary price from errors pointing toward each other.
The two complementary errors can still be used in outward comparisons. -/
theorem inward_binary_price (a b y p q : ℝ) (hab : a ≤ b) (hp : 0 < p) (hq : 0 < q) :
    p*q*(b-a)^2/(p+q) ≤ p*(max (y-a) 0)^2 + q*(max (b-y) 0)^2 := by
  let u := max (y-a) 0
  let v := max (b-y) 0
  have h : b-a ≤ u+v := by
    dsimp [u, v]
    linarith [le_max_left (y-a) 0, le_max_left (b-y) 0]
  have hs := pow_le_pow_left₀ (sub_nonneg.mpr hab) h 2
  apply (div_le_iff₀ (add_pos hp hq)).2
  change p*q*(b-a)^2 ≤ (p*u^2+q*v^2)*(p+q)
  nlinarith [mul_le_mul_of_nonneg_left hs (mul_pos hp hq).le, sq_nonneg (p*u-q*v)]

/-- The difference of the two risks at a tie is fixed by its midpoint. -/
theorem tie_risk_difference (a b p L R : ℝ) (h : L+p*a^2 = R+p*b^2) :
    L-R = p*(a+b)*(b-a) := by
  linarith

/-- Perturbing the full posterior beside a fixed middle conditional mean.
The diagonal risk test is quadratic in the change of estimate. -/
theorem middle_risk_difference (z l d : ℝ) :
    (1-2*z*(l+d)+(z^2-1)*(l+d)^2/2) - (1-2*z*l+(z^2-1)*l^2/2) =
    d*((z^2-1)*(l+d/2)-2*z) := by
  ring

/-- Midpoint factorization for the two score factors of the receiver kernel. -/
theorem middle_kernel_product (a y g : ℝ) :
    (1+(-a-g)*(y+a))*(1+(a-g)*(y-a)) =
    (1-a^2-g*y)^2 - a^2*(y+g)^2 := by
  ring

/-- Row left over after charging the middle population's own receiver response. -/
theorem middle_exterior_row (z l v w d : ℝ) :
    -2*z*d+(z^2-1)*d*(l+d/2)
    -(1-z*(l+d))*(1-w)*(1-d*(z-l)-v)+(1-z*l)*(1-v) =
    w*(1-v)*(1-z*l) +
    d*(-2*w*z-(1-w)*z*v+w*z^2*l-(2-w)*l+(1-w)*z*l^2) +
    d^2*((w-1/2)*z^2-1/2+(1-w)*z*l) := by
  ring

/-- Product rule for the exterior mass times the change of posterior mean. -/
theorem middle_weight_derivative (w d v b : ℝ) (hw : 0 < w) :
    ((1-w)*d)*d+w*(w*(b-v)+(1-w)*d^2/w) =
      2*(1-w)*d^2+w^2*(b-v) := by
  field_simp [ne_of_gt hw]
  ring

/-- The Gaussian integration by parts on the exterior region produces a
positive second-moment coefficient even with an unbounded outer law. -/
theorem middle_exterior_adjustment (z l v w d b : ℝ) :
    w*(1-v)*(1-z*l) +
    d*(-2*w*z-(1-w)*z*v+w*z^2*l-(2-w)*l+(1-w)*z*l^2) +
    d^2*((w-1/2)*z^2-1/2+(1-w)*z*l) +
    ((2*z-l-z*v-z^2*(z-l))*w*d+z*(z-l)*(2*(1-w)*d^2+w^2*(b-v)))/2 =
    w*(1-v)*(1-z*l)+d*(-z*v-2*l+z*l^2) +
    w*d*(-z+z*v/2+l/2+3*z^2*l/2-z*l^2-z^3/2) +
    (z^2-1)*d^2/2+z*(z-l)*w^2*(b-v)/2 := by
  ring

/-- The conditional Hessian gives a certificate for a trial shape by
completing the squares separately for translation and centered changes. -/
theorem middle_residual_bound (F J m r a b p q : ℝ)
    (hm : 0 < m) (hr : 0 < r)
    (h : F+2*(a*p+b*q)+m*p^2+r*q^2 ≤ J) :
    F-a^2/m-b^2/r ≤ J := by
  have hs (x y k : ℝ) (hk : 0 < k) : -(x^2/k) ≤ 2*x*y+k*y^2 := by
    rw [neg_le, le_div_iff₀ hk]
    nlinarith [sq_nonneg (x+k*y)]
  linarith [hs a p m hm, hs b q r hr]

/-- The two integrations by parts under the reciprocal likelihood and
Jensen's bound on the squared product price a pair from different bands. -/
theorem paired_kernel_moments (a q U b c d : ℝ)
    (hb : b = 1-q) (hc : 2*c = U-b) (hd : b^2 ≤ d) :
    a^2*(a^2-3/2-U/2-3*q/2)+q^2 ≤
      1-2*a^2+a^4-2*b+d-a^2*(q+c) := by
  calc
    _ = 1-2*a^2+a^4-2*b+b^2-a^2*(q+c) := by
      rw [show U = 2*c+b by linarith, hb]
      ring
    _ ≤ _ := by linarith

/-- The endpoint score, integrated by parts with the shifted Gaussian.
The extra boundary product is -(z-l)*w*d/2 and the tilt is z+e. -/
theorem paired_endpoint_adjustment (z l e w d v b : ℝ) :
    (l+e+d)*(w*(1-v)+(1-w)*(z-l)*d)+v*d-(z+e)*((l+e)*d+d^2/2) -
      ((1-v-(z+e)*(z-l))*w*d+(z-l)*(2*(1-w)*d^2+w^2*(b-v)))/2 =
    (l+e)*w*(1-v)+d*(v-(l+e)^2)+w*d*(1-v+(z-l)*(z-2*l-e))/2 -
      (z+e)*d^2/2-(z-l)*w^2*(b-v)/2 := by
  ring

/-- The tilted posterior moment gives an upper on the negative part
of the score for an exterior translation. -/
theorem paired_exterior_score (w z l r b v : ℝ)
    (hw : 0 ≤ w) (h : v+r^2 ≤ b) :
    w*(v-1+(1-w)*(z+r-l)*r) ≤
      w*(b-1-w*r^2+(1-w)*(z-l)*r) := by
  apply mul_le_mul_of_nonneg_left _ hw
  linarith

/-- At a stationary split, the mean and the centered shape velocities
are charged separately. This implication accepts any real cut velocity. -/
theorem paired_cut_lower (Q t f b d κ m β L V p q : ℝ)
    (hm : 0 < m) (hk : 0 < κ) (hb : 0 ≤ β)
    (h : (f*b-f^2*L)*t^2-2*f*t*((b+d)*p+V*q)+κ*m*p^2+(κ+β)*q^2 ≤ Q) :
    (f*b-f^2*(L+(b+d)^2/(κ*m)+V^2/(κ+β)))*t^2 ≤ Q := by
  have hp := mul_pos hk hm
  have hq := add_pos_of_pos_of_nonneg hk hb
  have h' := middle_residual_bound ((f*b-f^2*L)*t^2) Q (κ*m) (κ+β)
    (-(f*t*(b+d))) (-(f*t*V)) p q hp hq (by linarith)
  convert h' using 1
  ring

/-- The quadratic over a positive linear denominator is convex. Testing
the ends of each affine interval suffices in the scalar cut bound. -/
theorem paired_perspective (u v x y t : ℝ)
    (hx : 0 < x) (hy : 0 < y) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    ((1-t)*u+t*v)^2/((1-t)*x+t*y) ≤ (1-t)*(u^2/x)+t*(v^2/y) := by
  have hp : 0 < (1-t)*x+t*y := by
    rcases eq_or_lt_of_le ht with h|h
    · simpa [← h] using hx
    · exact add_pos_of_nonneg_of_pos (mul_nonneg (by linarith) hx.le) (mul_pos h hy)
  apply (div_le_iff₀ hp).2
  field_simp
  nlinarith [mul_nonneg (mul_nonneg ht (sub_nonneg.mpr ht')) (sq_nonneg (x*v-y*u))]

/-- A lower density bound on the retained population suffices to charge
the old receiver for its error after the tail is removed. -/
theorem tail_prefix_charge (p P q a b d g : ℝ) (hP : 0 < P) (hp : P ≤ p)
    (hq : 0 < q) (hd : 0 ≤ d) (hd' : d ≤ b-a) :
    P*q/(P+q)*d^2-q*(b-g)^2 ≤ p*(g-a)^2 := by
  have hw := div_pos (mul_pos hP hq) (add_pos hP hq)
  have h₁ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hd hd' 2) hw.le
  have h₂ : P*q/(P+q)*(b-a)^2 ≤ P*(g-a)^2+q*(b-g)^2 := by
    rw [div_mul_eq_mul_div, div_le_iff₀ (add_pos hP hq)]
    nlinarith [sq_nonneg (P*(g-a)-q*(b-g))]
  linarith [mul_le_mul_of_nonneg_right hp (sq_nonneg (g-a))]

/-- Adding a new atom to two retained populations costs at most the
sum of the two binary increments, even with different posterior means. -/
theorem tail_insert_two_groups (p r q a b v : ℝ) (hp : 0 < p) (hr : 0 < r)
    (hq : 0 < q) :
    (p+r)*q/(p+r+q)*(v-(p*a+r*b)/(p+r))^2 ≤
      p*q/(p+q)*(v-a)^2+r*q/(r+q)*(v-b)^2 := by
  have h : (p+r)*(v-(p*a+r*b)/(p+r))^2 ≤ p*(v-a)^2+r*(v-b)^2 := by
    have he : p*(v-a)^2+r*(v-b)^2-(p+r)*(v-(p*a+r*b)/(p+r))^2 =
        p*r/(p+r)*(a-b)^2 := by
      field_simp
      ring
    linarith [show 0 ≤ p*r/(p+r)*(a-b)^2 by positivity]
  have h₁ := mul_le_mul_of_nonneg_left h (show 0 ≤ q/(p+r+q) by positivity)
  have h₂ := div_le_div_of_nonneg_left hq.le (add_pos hp hq)
    (show p+q ≤ p+r+q by linarith)
  have h₃ := div_le_div_of_nonneg_left hq.le (add_pos hr hq)
    (show r+q ≤ p+r+q by linarith)
  rw [mul_div_assoc, mul_div_assoc p, mul_div_assoc r]
  linarith [mul_le_mul_of_nonneg_right h₂ (show 0 ≤ p*(v-a)^2 by positivity),
    mul_le_mul_of_nonneg_right h₃ (show 0 ≤ r*(v-b)^2 by positivity)]

/-- Grouping observation cells increases the upper on overlap. -/
theorem tail_group_cells (a b c d : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (hd : 0 < d) :
    a*b/(a+b)+c*d/(c+d) ≤ (a+c)*(b+d)/(a+c+(b+d)) := by
  field_simp
  nlinarith [sq_nonneg (a*d-b*c)]

/-- A shared retained cost cancels. All remaining bounds are per unit
mass of the two tails, with a single reoptimized receiver. -/
theorem tail_replacement (old new common q mass gain tail trial : ℝ)
    (h : old ≤ new) (hq : 0 < q)
    (hl : common+2*q*(tail+mass*gain) ≤ old)
    (hu : new ≤ common+2*q*trial) :
    tail+mass*gain ≤ trial := by
  apply le_of_mul_le_mul_left _ (show 0 < 2*q by positivity)
  linarith

/-- A per-rank posterior numerator cap survives shifting probability
toward lower signal caps. These are adjacent increments in summation by parts. -/
theorem rank_numerator_bound (a b p q : ℝ) (hab : a ≤ b) (hpq : p ≤ q) :
    (1-p)*a+p*b ≤ (1-q)*a+q*b := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hpq) (sub_nonneg.mpr hab)]

/-- The first derivative at an offset test signal is charged against
the known risk at the first signal of its branch. -/
theorem rank_derivative_identity (t d h w α : ℝ) :
    t*(h-d)^2-2*(h-d)+α*w*h^2 =
    t*d^2+2*d+(t+α*w)*h^2-2*(1+t*d)*h := by ring

/-- Truncate the unconstrained maximizer using a certified upper on the
posterior mean in the derivative comparison. -/
theorem rank_cap_quadratic (a b c h : ℝ) (ha : 0 < a) (hh : h ≤ c) :
    let u := min c (b/a)
    2*b*h-a*h^2 ≤ u*(2*b-a*u) := by
  dsimp
  rcases le_total c (b/a) with h₁|h₁
  · rw [min_eq_left h₁]
    have h₂ := (le_div_iff₀ ha).mp h₁
    nlinarith [mul_nonneg (sub_nonneg.mpr hh)
      (show 0 ≤ 2*b-a*(c+h) by nlinarith [mul_le_mul_of_nonneg_left hh ha.le])]
  · rw [min_eq_right h₁]
    field_simp
    nlinarith [sq_nonneg (b-a*h)]

/-- A larger posterior cap at the upper observation endpoint yields
a risk floor throughout a full displacement cell. -/
theorem rank_cell_risk (a d g c : ℝ) (ha : a ≤ d) (hg : g ≤ c) :
    (max 0 (a-c))^2 ≤ (d-g)^2 := by
  rcases le_total 0 (a-c) with h|h
  · rw [max_eq_right h]
    exact pow_le_pow_left₀ h (by linarith) 2
  · rw [max_eq_left h, zero_pow (by decide : (2 : ℕ) ≠ 0)]
    exact sq_nonneg _

/-- Integration by parts converts the kernel product to an expression
linear in the first two even moments of the translated posterior. -/
theorem ordered_kernel_identity (b q y4 g2 yg y2g2 u y2u : ℝ)
    (h₁ : yg = 1-q) (h₂ : 2*g2 = u-1+q)
    (h₃ : 2*y2g2 = y2u+2-5*q+y4) :
    (1-b^2)^2-2*(1-b^2)*yg+y2g2-b^2*(q+2*yg+g2) =
      b^4-3/2*b^2*(1+q)+(y4-q)/2+(y2u-b^2*u)/2 := by
  rw [h₁]
  linear_combination h₃ / 2 - b^2 / 2 * h₂

/-- The two-band test retains a quadratic in the observation. -/
theorem ordered_kernel_minorant (x b u l h : ℝ)
    (hl : l ≤ u) (hh : u ≤ h) (hw : h-l ≤ 4*(b-3/2)) :
    b*(b-3/2-h/2)-9/8-(3*b-2-h)*x/2 ≤
      b^2-3/2*b*(1+x)+(x^2-x)/2+(x-b)*u/2 := by
  rcases le_total x b with hx | hx
  · nlinarith [sq_nonneg (x-3/2),mul_nonneg (sub_nonneg.mpr hx) (sub_nonneg.mpr hh)]
  · have h₁ : u-h ≥ -4*(b-3/2) := by linarith
    nlinarith [sq_nonneg (x-2*b+3/2),
      mul_le_mul_of_nonneg_left h₁ (sub_nonneg.mpr hx)]

/-- Completing the square for a remote signal and two adjacent signals.
All signal coordinates here are relative to the reference action. -/
theorem ordered_three_likelihoods (y e x z : ℝ) :
    -((y-e)^2+(y-x)^2+(y+z)^2-2*y^2)/2 =
      -(y-(e+x-z))^2/2-x*z+e*(x-z) := by ring

/-- A small negative kernel row leaves a positive half-Hessian. -/
theorem ordered_curvature (a d r : ℝ) (hr : r ≤ a/500)
    (hd : -2*r ≤ d) : 9/250*a ≤ a/25+d := by linarith

/-- Endpoint weight in the second derivative of a transported rank. -/
theorem rank_sag_weight (f g p t : ℝ) (hf : 0 < f) (hg : 0 < g)
    (ht : 0 ≤ t) (ht' : t ≤ 1) (hp : (1-t)*f+t*g ≤ p) :
    t^2/p ≤ t/g := by
  have h : t*g ≤ p := by linarith [mul_nonneg (sub_nonneg.mpr ht') hf.le]
  have h₁ : 0 < p := by
    rcases eq_or_lt_of_le ht with h₂|h₂
    · simpa [← h₂] using lt_of_lt_of_le
        (show 0 < (1-t)*f+t*g by simpa [← h₂] using hf) hp
    · exact lt_of_lt_of_le (mul_pos h₂ hg) h
  rw [div_le_div_iff₀ h₁ hg]
  nlinarith [mul_le_mul_of_nonneg_left h ht]

/-- Iterating a scalar chord lower adds one worst sag per coordinate. -/
theorem rank_chord_step (z a b t l d e : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (ha : l-d ≤ a) (hb : l-d ≤ b) (hz : (1-t)*a+t*b-e ≤ z) :
    l-(d+e) ≤ z := by
  nlinarith [mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr ht'),
    mul_le_mul_of_nonneg_left hb ht]

/-- Norm estimate for the continuous Bayes receiver via a uniformly
accurate discrete source rule tested on both optimizing decoders. -/
theorem rank_receiver_transfer (a b c d δ : ℝ)
    (ha : a ≤ c+δ) (hb : d ≤ b+δ) (hc : c ≤ d) :
    a-b ≤ 2*δ := by linarith

/-- The known derivative at the incident fixed point can enter the
test derivative with a separate signed multiplier. -/
theorem incident_dual (z d h p a b : ℝ) :
    z*(h-d)^2-2*(h-d)+a*p*h^2-b*p*((z+d)*h^2-2*h) =
      z*d^2+2*d+(z+(a-b*(z+d))*p)*h^2-2*(1+d*z-b*p)*h := by ring

/-- Complete the square before taking observation averages. -/
theorem incident_dual_floor (a l h : ℝ) (ha : 0 < a) :
    -(l^2/a) ≤ a*h^2-2*l*h := by
  rw [neg_le, le_div_iff₀ ha]
  nlinarith [sq_nonneg (a*h-l)]

/-- The derivative exclusion implies the secant bound in source coordinates. -/
theorem incident_secant (d y p : ℝ) (h : p = 2/25*(y-d))
    (ht : 2/25*(22/3*d) ≤ p) : d ≤ 3/25*y := by linarith

/-- The even part of the likelihood tilt applied to a centered signal.
The bound uses the support on the negative side only. -/
theorem incident_even_tilt (x u e : ℝ) (hu : 0 ≤ u) (hx : -u ≤ x)
    (he : e ≤ 1) (hl : 1-x^2/2 ≤ e) : x*e ≤ x + u*x^2/2 := by
  rcases le_total 0 x with h|h
  · nlinarith [mul_le_mul_of_nonneg_left he h, mul_nonneg hu (sq_nonneg x)]
  · nlinarith [mul_le_mul_of_nonpos_left hl h,
      mul_le_mul_of_nonneg_right hx (sq_nonneg x)]

/-- A second tail atom earns precisely this movement saving on reassigned inputs. -/
theorem incident_second_insertion (y d t : ℝ) :
    (y-d)^2/25 - (y-(d+t))^2/25 = 2*t*(y-d-t/2)/25 := by ring

/-- Blend the derivative at a candidate contact with its squared risk.
The first signal supplies a distinct risk budget with weight a. -/
theorem mixed_contact_identity (t d h a p u : ℝ) :
    u*(t*(h-d)^2-2*(h-d))+(1-u)*(h-d)^2+a*p*h^2 =
      2*u*d+(u*t+1-u)*d^2+(u*t+1-u+a*p)*h^2-2*(u+(u*t+1-u)*d)*h := by ring

/-- The support and the mean give a second variance bound, including
when the support is a one-sided interval. -/
theorem support_product_bound (x a b : ℝ) (ha : -a ≤ x) (hb : x ≤ b) :
    x^2 ≤ (b-a)*x+a*b := by
  nlinarith [mul_nonneg (show 0 ≤ x+a by linarith) (sub_nonneg.mpr hb)]

/-- A lower on the source distance already spent combines with a
positive lower on the incremental distance per unit of signal. -/
theorem inverse_slope_step (a b r s t v : ℝ) (hr : 0 < r)
    (h : s+r*(b-a) ≤ t) (ht : t ≤ v) : b ≤ a+(v-s)/r := by
  rw [← sub_le_iff_le_add', le_div_iff₀ hr]
  linarith

/-- The part of the movement cost left after minimizing the centered
signal jointly with a lower bound on its conditional estimation loss. -/
theorem centered_movement (a x b : ℝ) (hb : 0 ≤ b) :
    b/(1+25*b)*x^2 ≤ (a-x)^2/25 + b*a^2 := by
  have h : 0 < 1+25*b := by positivity
  rw [div_mul_eq_mul_div, div_le_iff₀ h]
  nlinarith [sq_nonneg ((1+25*b)*a-x)]

/-- A common price at each gap cancels exactly, also with unequal masses. -/
theorem band_price_cancel (n : ℕ) (a p : ℕ → ℝ)
    (hl : p 0 = 0) (hr : p n = 0) :
    ∑ i ∈ Finset.range n, ((p (i+1)-p i)*a i+p (i+1)*(a (i+1)-a i)) = 0 := by
  calc
    _ = ∑ i ∈ Finset.range n, (p (i+1)*a (i+1) - p i*a i) := by
      apply Finset.sum_congr rfl
      intros
      ring
    _ = p n*a n - p 0*a 0 := Finset.sum_range_sub (fun i => p i*a i) n
    _ = 0 := by rw [hr, hl]; ring

/-- Eliminating an unrestricted signal mean after adding the difference
of the two neighboring prices. -/
theorem band_price_floor (a x p m : ℝ) (hm : 0 < m) :
    p*x-25*p^2/(4*m) ≤ m*(a-x)^2/25+p*a := by
  rw [sub_le_comm, le_div_iff₀ (by positivity : 0 < 4*m)]
  nlinarith [sq_nonneg (2*m*(a-x)+25*p)]

/-- The numerator controlling second derivatives of the binary price. -/
theorem binary_price_curvature (x d : ℝ) (hx : 0 ≤ x) (hd : 0 ≤ d) :
    (1-d+x)^2-1-d-3*x ≤ x^2+d^2 := by
  nlinarith [mul_nonneg hx hd]

/-- Linear interpolation between two lower bounds pays at most a quarter
of the coefficient of the quadratic deviation. -/
theorem band_price_interpolation (a b c k t : ℝ)
    (hk : 0 ≤ k) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (h : (1-t)*a+t*b-k*t*(1-t) ≤ c) : min a b - k/4 ≤ c := by
  have h1 := mul_le_mul_of_nonneg_left (min_le_left a b) (sub_nonneg.mpr ht')
  have h2 := mul_le_mul_of_nonneg_left (min_le_right a b) ht
  nlinarith [mul_nonneg hk (sq_nonneg (t-1/2))]

/-- The change of the kernel inside one band when a neighboring band is
included, in terms of its posterior weight. -/
theorem neighbor_kernel_change (h P c u v : ℝ) :
    (1-h)*(P+c*((1-h)*u+h*v))-(P+c*u) =
      -h*(P+c*u)+h*(1-h)*c*(v-u) := by ring

/-- A lower on cumulative integrals transfers through a decreasing
nonnegative weight by this induction step for summation by parts. -/
theorem prefix_price_step (a b x y l : ℝ)
    (ha : 0 ≤ a) (hb : a ≤ b) (hx : l ≤ x) (hy : l ≤ y) :
    b*l ≤ a*x+(b-a)*y := by
  nlinarith [mul_le_mul_of_nonneg_left hx ha,
    mul_le_mul_of_nonneg_left hy (sub_nonneg.mpr hb)]

/-- Charge one rank of an arbitrary shape after supporting the adjacent
cost at a trial.  The residual square controls every omitted shape direction. -/
theorem rank_shape_bound (g h u e : ℝ) :
    u^2/8+e*u-(h^2/8+e*h+2*(g-h/4-e)^2) ≤
    g*(u-h)+(u-h)^2/4 := by
  nlinarith [sq_nonneg (u-h+4*(g-h/4-e))]

/-- Break the charge into the term stored with the trial, the priced
inner product and the squared rank price. -/
theorem rank_shape_vector (l h e : ℝ) :
    h^2/8 + e*h + 2*(l-e)^2 = h^2/8 + 2*l^2 + e*(h-4*l+2*e) := by ring

/-- A band can have completely different prices at its left and right ends. -/
theorem rank_shape_eliminate (x u e k : ℝ) (hk : 0 < k) :
    x^2/25-(2*x/25-e)^2/(4*k) ≤
      (x-u)^2/25+(k-1/25)*u^2+e*u := by
  rw [sub_le_comm, le_div_iff₀ (by positivity : 0 < 4*k)]
  nlinarith [sq_nonneg (2*k*u+e-2*x/25)]

/-- The component proportions at two neighboring share knots recover both masses. -/
theorem rank_share_decomposition (a b m n : ℝ) (h : a < b) :
    let x := (b*(m+n)-m)/(b-a)
    let y := (m-a*(m+n))/(b-a)
    x*a+y*b = m ∧ x*(1-a)+y*(1-b) = n := by
  have hu : b-a ≠ 0 := ne_of_gt (sub_pos.mpr h)
  dsimp
  constructor <;> field_simp <;> ring

/-- Any blend of two affine lower lines is valid at an unknown mean
distance in the certified interval. -/
theorem rank_price_chord (c d a b v t J : ℝ)
    (hc : c+a*v ≤ J) (hd : d+b*v ≤ J)
    (hv : 5 ≤ v) (hv' : v ≤ 10) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    (1-t)*c+t*d+min (5*((1-t)*a+t*b)) (10*((1-t)*a+t*b)) ≤ J := by
  have h := add_le_add (mul_le_mul_of_nonneg_left hc (sub_nonneg.mpr ht'))
    (mul_le_mul_of_nonneg_left hd ht)
  have hs : min (5*((1-t)*a+t*b)) (10*((1-t)*a+t*b)) ≤ v*((1-t)*a+t*b) := by
    rcases le_total 0 ((1-t)*a+t*b) with hs|hs
    · exact le_trans (min_le_left _ _) (mul_le_mul_of_nonneg_right hv hs)
    · exact le_trans (min_le_right _ _) (mul_le_mul_of_nonpos_right hv' hs)
  linarith

/-- At the intersection of a forward and backward path, the band
charged by both partial sums must be subtracted once. -/
theorem two_cut_join (a b c x y : ℝ) (hl : x ≤ a+b) (hr : y ≤ b+c) :
    x+y-b ≤ a+b+c := by linarith

/-- The increase in the one-population error under a mean preserving
spread, once the revealed receiver has the stated curvature. -/
theorem bin_projection_risk {ι : Type*} [Fintype ι] (p x : ι → ℝ)
    (μ slope : ℝ) (risk : ℝ → ℝ)
    (hp : ∀ i, 0 ≤ p i) (hone : ∑ i, p i = 1)
    (hmean : ∑ i, p i * (x i-μ) = 0)
    (hs : ∀ i, risk μ + slope*(x i-μ) + 97/100*(x i-μ)^2 ≤ risk (x i)) :
    risk μ + 97/100*(∑ i, p i*(x i-μ)^2) ≤ ∑ i, p i*risk (x i) := by
  have h := averaged_minorant p x risk μ slope (-97/50) hp hone hmean (by
    intro i
    linarith [hs i])
  linarith

/-- A symmetric pair of quantiles has average inverse density at least
the midpoint inverse density when the density in CDF coordinates is concave. -/
theorem bin_inverse_density (a b c : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hc : a+b ≤ 2*c) : 2/c ≤ 1/a+1/b := by
  have pc : 0 < c := by linarith
  field_simp
  nlinarith [mul_le_mul_of_nonneg_right hc (by linarith : 0 ≤ a+b),
    sq_nonneg (a-b)]

/-- Use covariance with the uniform rank to lower bound a source variance. -/
theorem bin_variance (m f v c : ℝ) (hm : 0 ≤ m) (hf : 0 < f)
    (hc : m/(12*f) ≤ c) (hcs : c^2 ≤ v/12) :
    m^3/(12*f^2) ≤ m*v := by
  have h : (m/(12*f))^2 ≤ c^2 := by
    exact pow_le_pow_left₀ (by positivity) hc 2
  have hv := h.trans hcs
  field_simp at hv ⊢
  nlinarith [mul_le_mul_of_nonneg_left hv hm]

/-- The unused mean square in a band is an error bound on the optimal mean. -/
theorem band_mean_remainder (m a x p : ℝ) (hm : 0 < m) :
    m*(a-x)^2/25+p*a =
      p*x-25*p^2/(4*m) + m*(a-(x-25*p/(2*m)))^2/25 := by
  field_simp
  ring

/-- Within one rank bin the price is constant, hence only the bin mean
sees it. The second square has the stronger revealed curvature. -/
theorem bin_shape_remainder (x a e z w k : ℝ) (hk : 0 < k) :
    ((x-a)^2+(z-w)^2)/25+(k-1/25)*a^2+e*a+97/100*w^2 =
      (x^2+z^2)/25-((2*x/25-e)^2+(2*z/25)^2)/(4*k) +
      (1/k-100/101)*z^2/625 +
      k*(a-(2*x/25-e)/(2*k))^2+101/100*(w-4*z/101)^2 := by
  field_simp
  ring

/-- The two partial products give the same signed floor as a single
unbounded integer multiply-add. -/
theorem split_price_product (a b x y : ℤ) :
    (a / 65536 * x + b / 65536 * y +
     (a % 65536 * x + b % 65536 * y) / 65536) / 8192 =
    (a*x + b*y) / 536870912 := by
  have h : a*x+b*y = 65536*(a/65536*x+b/65536*y) +
      (a%65536*x+b%65536*y) := by
    linear_combination -x * Int.emod_add_mul_ediv a 65536 - y * Int.emod_add_mul_ediv b 65536
  rw [h]
  omega

/-- A shared receiver pays the average separate prices plus its
deviation from each individually optimal estimate. -/
theorem terminal_shared_price (p q a b u : ℝ) (h : 0 < p+q) :
    p*(u-a)^2 + q*(u-b)^2 =
    p*q/(p+q)*(a-b)^2 + (p+q)*(u-(p*a+q*b)/(p+q))^2 := by
  field_simp
  ring

/-- A linear support of the estimation charge becomes a price on
the source after eliminating the remaining signal. -/
theorem terminal_input_price (A B p x u a : ℝ) (h : A ≤ B+p*(u-a)) :
    A-p*(x-a)-25*p^2/4 ≤ B+(u-x)^2/25 := by
  nlinarith [sq_nonneg (2*(u-x)-25*p)]

/-- Each side can take half the common midpoint curvature regardless
of the other side's terminal cell. -/
theorem terminal_phase_price (C B K x : ℝ) (h : 0 < K) :
    C-B^2/(2*K) ≤ C-B*x+K*x^2/2 := by
  rw [sub_le_iff_le_add, ← sub_le_iff_le_add', le_div_iff₀ (by positivity : 0 < 2*K)]
  nlinarith [sq_nonneg (K*x-B)]

/-- The whole later population contributes no more to this posterior
test than one signal at its lower endpoint. -/
theorem tail_endpoint_test (v t z : ℝ) (hv : 0 ≤ v) (ht : 0 ≤ t)
    (h : 1 ≤ z*v) : (v+t)*Real.exp (-z*t-t^2/2) ≤ v := by
  rw [show -z*t-t^2/2 = -(z*t+t^2/2) by ring, Real.exp_neg, ← div_eq_mul_inv,
    div_le_iff₀ (Real.exp_pos _)]
  nlinarith [mul_le_mul_of_nonneg_left (Real.add_one_le_exp (z*t+t^2/2)) hv,
    mul_le_mul_of_nonneg_right h ht, mul_nonneg hv (sq_nonneg t)]

/-- The preceding group neutralizes every possible later contribution. -/
theorem tail_posterior_test (u v h n m : ℝ) (hh : 0 ≤ h) (hn : 0 ≤ n)
    (hm : n*h ≤ m) (hu : 0 ≤ u) (hp : v ≤ u*h/(1+h)) :
    n*v ≤ m*(u-v) := by
  rw [le_div_iff₀ (by positivity : 0 < 1+h)] at hp
  have huv : 0 ≤ u-v := by
    by_contra! h
    nlinarith [mul_nonneg hh (show 0 ≤ v-u by linarith)]
  nlinarith [mul_le_mul_of_nonneg_right hm huv, mul_le_mul_of_nonneg_left hp hn]

/-- A lower bound on outgoing risk and the earlier signal's trial
cost imply a lower bound on the location of the next switch. -/
theorem tail_switch_location (d x r c : ℝ) (hd : 0 < d)
    (h : r + (d-x)^2/25 ≤ c + x^2/25) :
    d/2+25*(r-c)/(2*d) ≤ x := by
  rw [add_comm, ← le_sub_iff_add_le, div_le_iff₀ (by positivity : 0 < 2*d)]
  nlinarith

open scoped InnerProductSpace in
/-- Testing the response against the freely moving tangent recovers
the component that was removed in the projected equation. -/
theorem response_phase {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (J : E →ₗ[ℝ] E) (e v w : E) (β : ℝ)
    (hs : ∀ x y, ⟪x, J y⟫_ℝ = ⟪J x, y⟫_ℝ) (hv : J v = β • e) :
    ⟪v, J w⟫_ℝ = β * ⟪e, w⟫_ℝ := by
  rw [hs, hv, real_inner_smul_left]

/-- Reflection kills the quadratic phase term even in the comparison
between configurations with two different, nonzero midpoints. -/
theorem reflected_secant {E : Type*} [AddCommGroup E] [Module ℝ E]
    (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (R : E → E) (v z w : E) (a b : ℝ)
    (hv : R v = -v) (hr : ∀ x y, B (R x) (R y) = -B x y) :
    B (z + a • v) (w + b • v) = B z (w + b • v) + a * B v w := by
  have h := hr v v
  simp only [hv, map_neg, LinearMap.neg_apply, neg_neg] at h
  have h0 : B v v = 0 := by linarith
  simp [map_add, map_smul, h0, smul_eq_mul]
  ring

/-- A strictly positive comparison vector bounds all the interior
coordinates by the one external distance, including distance zero. -/
theorem core_supersolution {ι : Type*} [Fintype ι] [Nonempty ι]
    (T : (ι → ℝ) → ℝ → ι → ℝ) (d w : ι → ℝ) (r : ℝ)
    (hw : ∀ i, 0 < w i) (hr : 0 ≤ r)
    (hm : ∀ x y s t, x ≤ y → s ≤ t → T x s ≤ T y t)
    (hh : ∀ c : ℝ, 0 < c → T (c • w) c = c • T w 1)
    (hc : ∀ i, T w 1 i < w i) (hd : d ≤ T d r) :
    d ≤ r • w := by
  obtain ⟨i, _, hi⟩ := Finset.exists_max_image Finset.univ
    (fun j ↦ d j / w j) Finset.univ_nonempty
  let c := d i / w i
  have h : d ≤ c • w := fun j ↦ (div_le_iff₀ (hw j)).mp (hi j (Finset.mem_univ j))
  by_cases le : c ≤ r
  · exact fun j ↦ (h j).trans (mul_le_mul_of_nonneg_right le (hw j).le)
  have pos : 0 < c := hr.trans_lt (lt_of_not_ge le)
  have h' := (hd i).trans (hm d (c • w) r c h (le_of_not_ge le) i)
  rw [hh c pos, Pi.smul_apply, smul_eq_mul] at h'
  have he : c * w i = d i := div_mul_cancel₀ _ (hw i).ne'
  exact False.elim ((not_lt_of_ge h') (he ▸ mul_lt_mul_of_pos_left (hc i) pos))

/-- Upper mass fraction for the last unit after weighting the two
parts by the reciprocal diagonal of the linearized operator. -/
theorem final_fraction (A B L H : ℝ) (hA : 0 < A) (hB : 0 ≤ B)
    (hL : 0 < L) (ha : L ≤ A) (hb : B ≤ H) :
    B / (A+B) ≤ H / (L+H) := by
  have hH := hB.trans hb
  rw [div_le_div_iff₀ (by positivity : 0 < A+B) (by positivity : 0 < L+H)]
  nlinarith only [mul_le_mul hb ha hL.le hH]

/-- The main and final unit of a profile may have very different
residuals. A bound on the final weight suffices for averaging them. -/
theorem split_profile_integral (A B a b q : ℝ) (h : 0 < A+B)
    (hB : 0 ≤ B) (hq : B / (A+B) ≤ q) :
    A*a + B*b ≤ (A+B) * (a + q * max (b-a) 0) := by
  rw [div_le_iff₀ h] at hq
  have m := mul_le_mul (le_max_left (b-a) 0) hq hB (le_max_right _ _)
  linarith only [m]

/-- This average bound is monotone in both regional suprema. -/
theorem split_profile_mono (a b a' b' q : ℝ) (ha : a ≤ a') (hb : b ≤ b')
    (hl : 0 ≤ q) (hu : q ≤ 1) :
    a + q * max (b-a) 0 ≤ a' + q * max (b'-a') 0 := by
  have hs := mul_le_mul_of_nonneg_left (le_max_left (b'-a') 0) hl
  have ht := mul_le_mul_of_nonneg_left (le_max_right (b'-a') 0) hl
  rcases le_total (b-a) 0 with h | h
  · rw [max_eq_right h]
    linarith only [ha, ht]
  rw [max_eq_left h]
  linarith only [hs, mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr hu),
    mul_le_mul_of_nonneg_left hb hl]

/-- A profile with direct coefficient d and full diagonal bound M
retains monotonicity after restoring the unaveraged direct term. -/
theorem split_profile_diagonal (d M c c' x x' : ℝ) (hd : 0 ≤ d) (hm : d ≤ M)
    (hc : c ≤ c') (hx : x ≤ x') :
    M*c + d * max (x-c) 0 ≤ M*c' + d * max (x'-c') 0 := by
  have hs := mul_le_mul_of_nonneg_left (le_max_left (x'-c') 0) hd
  have ht := mul_le_mul_of_nonneg_left (le_max_right (x'-c') 0) hd
  rcases le_total (x-c) 0 with h | h
  · rw [max_eq_right h]
    linarith only [ht, mul_le_mul_of_nonneg_left hc (hd.trans hm)]
  rw [max_eq_left h]
  linarith only [hs, mul_le_mul_of_nonneg_left hx hd,
    mul_le_mul_of_nonneg_left hc (sub_nonneg.mpr hm)]

/-- On the observation lattice, a positive row certificate for the Gram
matrix controls every simultaneous displacement. The physical lengths
of the displacements are w i * t i. The index set includes moving cuts. -/
theorem receiver_gram {ι Y : Type*} [Fintype ι] [Fintype Y]
    (Z : Y → ι → ℝ) (w t c : ι → ℝ) (D : Y → ℝ)
    (hz : ∀ y i, 0 ≤ Z y i) (hw : ∀ i, 0 < w i)
    (hd : ∀ y, |D y| ≤ ∑ i, Z y i * (w i * t i))
    (hr : ∀ i, ∑ j, (∑ y, Z y i * Z y j) * w j ≤ c i * w i) :
    ∑ y, D y ^ 2 ≤ ∑ i, c i * (w i * t i)^2 := by
  have step (y : Y) : D y ^ 2 ≤
      ∑ i, (∑ j, Z y i * Z y j * w j) * (w i * t i ^ 2) := by
    have hs := weighted_square Finset.univ (fun i ↦ Z y i * w i)
      (fun _ ↦ 1) t (fun i ↦ mul_nonneg (hz y i) (hw i).le)
    simp only [one_pow, mul_one, mul_assoc] at hs
    apply le_trans (sq_le_sq.mpr ((hd y).trans (le_abs_self _)))
    apply hs.trans
    rw [Finset.mul_sum]
    apply le_of_eq
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_mul, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    ring
  apply le_trans (Finset.sum_le_sum fun y _ ↦ step y)
  rw [Finset.sum_comm]
  apply Finset.sum_le_sum
  intro i _
  rw [← Finset.sum_mul, Finset.sum_comm]
  simp_rw [← Finset.sum_mul]
  have h := mul_le_mul_of_nonneg_right (hr i) (mul_nonneg (hw i).le (sq_nonneg (t i)))
  exact h.trans_eq (by ring)

/-- Residual action and cut errors consume only their squared norms
divided by the unused fractions of the fixed-receiver energy. -/
theorem receiver_remainder {ι : Type*} [Fintype ι] (c r v : ι → ℝ)
    (hc : ∀ i, c i < 1) :
    -(∑ i, r i ^ 2 / (1 - c i)) ≤
      (∑ i, (v i ^ 2 - 2 * r i * v i)) - ∑ i, c i * v i ^ 2 := by
  rw [← Finset.sum_neg_distrib, ← Finset.sum_sub_distrib]
  apply Finset.sum_le_sum
  intro i _
  rw [neg_le, le_div_iff₀ (sub_pos.mpr (hc i))]
  nlinarith only [sq_nonneg ((1-c i) * v i - r i)]

/-- The full row certificate yields both a cost bound and a positive
sum that controls the individual action and cut displacements. -/
theorem receiver_energy {ι Y : Type*} [Fintype ι] [Fintype Y]
    (Z : Y → ι → ℝ) (w t c r : ι → ℝ) (D : Y → ℝ) (J base err : ℝ)
    (hz : ∀ y i, 0 ≤ Z y i) (hw : ∀ i, 0 < w i) (hc : ∀ i, c i < 1)
    (hd : ∀ y, |D y| ≤ ∑ i, Z y i * (w i * t i))
    (hr : ∀ i, ∑ j, (∑ y, Z y i * Z y j) * w j ≤ c i * w i)
    (hk : (∑ i, ((w i * t i)^2 - 2 * r i * (w i * t i))) -
      ∑ y, D y ^ 2 ≤ (J - base + err) / 2) :
    ∑ i, (1 - c i) * (w i * t i - r i / (1 - c i))^2 ≤
      (J - base + err) / 2 + ∑ i, r i ^ 2 / (1 - c i) := by
  have gram := receiver_gram Z w t c D hz hw hd hr
  apply le_trans _ (add_le_add hk le_rfl)
  apply le_trans _ (add_le_add (sub_le_sub_left gram _) le_rfl)
  rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  apply le_of_eq
  apply Finset.sum_congr rfl
  intro i _
  have h := (sub_pos.mpr (hc i)).ne'
  field_simp
  ring

/-- The upper bound on a sum of squares can be used separately for
each coordinate, with a different choice of certificate weights. -/
theorem receiver_coordinate {ι : Type*} [Fintype ι] (v r L : ι → ℝ) (b : ℝ)
    (hL : ∀ i, 0 < L i)
    (h : ∑ i, L i * (v i - r i / L i)^2 ≤ b) (i : ι) :
    v i ≤ r i / L i + Real.sqrt (b / L i) := by
  have h' : L i * (v i - r i / L i)^2 ≤ b :=
    le_trans (Finset.single_le_sum (f := fun j ↦ L j * (v j - r j / L j)^2)
      (fun j _ ↦ mul_nonneg (hL j).le (sq_nonneg _)) (Finset.mem_univ i)) h
  rw [add_comm, ← sub_le_iff_le_add]
  apply le_trans (le_abs_self _)
  rw [← Real.sqrt_sq_eq_abs]
  apply Real.sqrt_le_sqrt
  rw [le_div_iff₀ (hL i), mul_comm]
  exact h'

/-- The posterior variance lower bound on an empty interval controls
the integrand after changing variables from observation to posterior. -/
theorem gap_deficit (L d q v : ℝ) (hd : 0 ≤ d) (hl : 2*d ≤ L)
    (hv : q*(L-q) ≤ v) : L * (d^2 - (q-d)^2) ≤ 2*d*v := by
  nlinarith [mul_le_mul_of_nonneg_right hl (sq_nonneg q),
    mul_le_mul_of_nonneg_left hv hd]

/-- Changing the first-stage price and input exactly realizes a
negative quadratic penalty, up to an action-independent constant. -/
theorem penalty_movement (p t x a u : ℝ) (ht : t < p) :
    p*(u-x)^2-t*(u-a)^2 =
      (p-t)*(u-(p*x-t*a)/(p-t))^2 - p*t*(x-a)^2/(p-t) := by
  have h := (sub_pos.mpr ht).ne'
  field_simp
  ring

/-- A uniform bound on the displacement of a penalized minimizer
yields a global fourth-power bound in the original norm. The two
witnesses may depend on the penalty size. -/
theorem fourth_power_penalty {E : Type*} [NormedAddCommGroup E]
    (J : E → ℝ) (s : E) (C T b : ℝ) (hb : 0 < b)
    (hT : b ≤ T) (hC : 4*C*b ≤ 1) (hs : ∀ u, J s ≤ J u)
    (penalty : ∀ t : ℝ, 0 < t → t ≤ T →
      ∃ a w : E, ‖s-a‖^2 + ‖w-a‖^2 ≤ C*t ∧
        ∀ u, J w-t*‖w-a‖^2 ≤ J u-t*‖u-a‖^2) (u : E) :
    b/4 * min (‖u-s‖^4) (‖u-s‖^2) ≤ J u-J s := by
  let e := ‖u-s‖^2
  have he : 0 ≤ e := sq_nonneg _
  rcases he.eq_or_lt with hz|hp
  · have hz' : ‖u-s‖^2 = 0 := hz.symm
    have hz'' : ‖u-s‖^4 = 0 := by rw [show 4 = 2*2 by rfl, pow_mul, hz']; norm_num
    rw [hz'', hz']
    simpa using sub_nonneg.mpr (hs u)
  let t := b * min e 1
  have ht : 0 < t := mul_pos hb (lt_min hp one_pos)
  have ht' : t ≤ b := mul_le_of_le_one_right hb.le (min_le_right _ _)
  obtain ⟨a, w, ha, hw⟩ := penalty t ht (ht'.trans hT)
  have htriangle : e ≤ 2 * (‖u-a‖^2 + ‖s-a‖^2) := by
    have h := dist_triangle u a s
    simp only [dist_eq_norm, norm_sub_rev a s] at h
    exact (pow_le_pow_left₀ (norm_nonneg _) h 2).trans
      (by nlinarith [sq_nonneg (‖u-a‖-‖s-a‖)])
  have hsmall : 4*C*t ≤ e := by
    calc
      4*C*t = 4*C*b * min e 1 := by unfold t; ring
      _ ≤ 1 * min e 1 := mul_le_mul_of_nonneg_right hC (le_min he zero_le_one)
      _ ≤ e := by simp
  have hgain : t*e/4 ≤ J u-J s := by
    linarith [hw u, hs w, mul_le_mul_of_nonneg_left htriangle ht.le,
      mul_le_mul_of_nonneg_left ha ht.le, mul_le_mul_of_nonneg_left hsmall ht.le]
  have hmin : min (‖u-s‖^4) (‖u-s‖^2) = min e 1 * e := by
    rw [show ‖u-s‖^4 = e*e by unfold e; ring]
    change min (e*e) e = min e 1 * e
    rcases le_total e 1 with h|h
    · rw [min_eq_left h, min_eq_left (mul_le_of_le_one_left he h)]
    · rw [min_eq_right h, one_mul, min_eq_right (le_mul_of_one_le_left he h)]
  rw [hmin]
  unfold t at hgain
  linarith

/-- A signal below the required separation cannot win the tie even
if all the later probability could help it decode. -/
theorem short_jump_impossible (d l : ℝ) (hd : 0.01 ≤ d) (hl : l ≤ 0.06) :
    l^2 < (d-l)^2+25*d^2 := by
  nlinarith [mul_le_mul_of_nonneg_right hl (show 0 ≤ d by linarith)]

/-- A feasible replacement and a lower bound on separation identify
the limiting spacing and force the scaled receiver loss to vanish. -/
theorem limiting_cost_tie (k d l r : ℝ)
    (hk : l < k) (hd : k ≤ d) (hr : 0 ≤ r)
    (hu : (d-l)^2+25*r ≤ (k-l)^2) : d = k ∧ r = 0 := by
  have h : d = k := by
    by_contra h
    have h' := lt_of_le_of_ne hd (Ne.symm h)
    nlinarith [sq_lt_sq₀ (sub_nonneg.mpr hk.le) (by linarith : 0 ≤ d-l) |>.mpr
      (by linarith : k-l < d-l)]
  rw [h] at hu
  exact ⟨h, by linarith⟩

/-- Invariant strict ratios for the remote continuation. The variables
p,t,d are the limiting old height, input spacing and outgoing action
spacing, all divided by the preceding input threshold. -/
theorem limiting_jump (p t d : ℝ) (p₁ : 0.030 ≤ p) (p₂ : p ≤ 0.057)
    (t₁ : 0.035 ≤ t) (t₂ : t ≤ 0.117)
    (hd : 0 ≤ d) (hk : 25*d^2 = t*(2+t))
    (hl : 2*(t-p)-t/23 ≤ d) (hu : d ≤ 2*(t-p)) :
    0.067 < t ∧ t < 0.107 ∧ 0.074 < d ∧ d < 0.095 ∧
    0.89*d < t ∧ t < 1.13*d ∧ 4*d < 1+t ∧ 1+t < 15*d ∧
    0.28*d < p ∧ p < 0.65*d ∧
    0.41*d < d-(t-p) ∧ d-(t-p) < 0.55*d ∧
    0.030*(1+t) < d-(t-p) ∧ d-(t-p) < 0.057*(1+t) ∧
    0.06*(1+t) < d-t/23 := by
  have ta : 0.067 < t := by
    by_contra! h
    have a : d ≤ 2*(t-0.030) := by linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr t₁) (sub_nonneg.mpr h),
      pow_le_pow_left₀ hd a 2]
  have tb : t < 0.107 := by
    by_contra! h
    have a : 2*(t-0.057)-t/23 ≤ d := by linarith
    nlinarith [sq_nonneg (t-0.107 : ℝ),
      pow_le_pow_left₀ (show 0 ≤ 2*(t-0.057)-t/23 by linarith) a 2]
  have da : 0.074 < d := by nlinarith
  have db : d < 0.095 := by nlinarith
  have va : 0.89*d < t := by
    have a : 0.89^2*(2+t) < 25*t := by linarith
    nlinarith [mul_lt_mul_of_pos_right a (show 0 < t by linarith)]
  have vb : t < 1.13*d := by
    have b : 25*t < 1.13^2*(2+t) := by linarith
    nlinarith [mul_lt_mul_of_pos_right b (show 0 < t by linarith)]
  refine ⟨ta, tb, da, db, va, vb, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

open scoped InnerProductSpace in
/-- Test a residual against another exact response. The hypothesis on
the scalar pairing can include different errors on each input band. -/
theorem response_pairing {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (A : E →ₗ[ℝ] E) (sym : ∀ x y, ⟪A x, y⟫_ℝ = ⟪x, A y⟫_ℝ)
    (f g u v w : E) (hu : A u = f) (hv : A v = g) (r : ℝ)
    (hr : |⟪u, g - A w⟫_ℝ| ≤ r) :
    |(-2)*⟪f, v⟫_ℝ-(-2)*⟪f, w⟫_ℝ| ≤ 2*r := by
  rw [← hu, sym, sym, hv, ← mul_sub, ← inner_sub_right, abs_mul]
  rw [abs_neg, abs_of_pos (by norm_num : (0:ℝ) < 2)]
  exact mul_le_mul_of_nonneg_left hr (by norm_num)

/-- Strict concavity test for the Hessian in price and source spread. -/
theorem joint_curvature (a b c x y : ℝ) (ha : a < 0) (hd : 0 < a*c-b^2)
    (hn : x ≠ 0 ∨ y ≠ 0) : a*x^2 + 2*b*x*y + c*y^2 < 0 := by
  have hp : 0 < (a*x+b*y)^2+(a*c-b^2)*y^2 := by
    by_cases h : y = 0
    · have h' : x ≠ 0 := hn.resolve_right (not_not.mpr h)
      simpa [h] using sq_pos_of_ne_zero (mul_ne_zero ha.ne h')
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (mul_pos hd (sq_pos_of_ne_zero h))
  by_contra! h
  have := mul_nonpos_of_nonpos_of_nonneg ha.le h
  nlinarith

/-- Dilation adds the third column to the second with a common
coefficient. A nonsingular three-cut derivative detects every change. -/
theorem three_cut_kernel (a b c d e f g h i s x y z : ℝ)
    (hd : a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g) ≠ 0)
    (p : a*x+(b+s*c)*y+c*z = 0)
    (q : d*x+(e+s*f)*y+f*z = 0)
    (r : g*x+(h+s*i)*y+i*z = 0) : x = 0 ∧ y = 0 ∧ z = 0 := by
  let D := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)
  change D ≠ 0 at hd
  have hx : D*x = 0 := by
    unfold D
    linear_combination (e*i-f*h)*p + (c*h-b*i)*q + (b*f-c*e)*r
  have hy : D*y = 0 := by
    unfold D
    linear_combination (f*g-d*i)*p + (a*i-c*g)*q + (c*d-a*f)*r
  have hz : D*(z+s*y) = 0 := by
    unfold D
    linear_combination (d*h-e*g)*p + (b*g-a*h)*q + (a*e-b*d)*r
  have y0 := (mul_eq_zero.mp hy).resolve_left hd
  exact ⟨(mul_eq_zero.mp hx).resolve_left hd, y0,
    by simpa [y0] using (mul_eq_zero.mp hz).resolve_left hd⟩

/-- Sorting the union and the intersection of two upper level sets
charges exactly the excess of the squared half-disagreement over the
squared difference of the two signed half-shifts, at leading order. -/
theorem level_disagreement (m e p : ℝ) :
    ((m-p)^2+(m+p)^2-(m+e)^2-(m-e)^2)/2 = p^2-e^2 := by
  ring

/-- Two exchanged pieces of lengths a and b at a jump, in units
of local input width. -/
theorem exchange_debit (a b c : ℝ) :
    2*c*a*b = c/2*((a+b)^2-(a-b)^2) := by
  ring

/-- The constrained optimizer of the scalar switch problem. -/
theorem switch_primal (b c d q : ℝ) (hc : 0 < c) (hq : |d| ≤ q) :
    2*b*q-c/2*(q^2-d^2) ≤
      2*b*max |d| (2*b/c)-c/2*((max |d| (2*b/c))^2-d^2) := by
  rcases le_total |d| (2*b/c) with h | h
  · rw [max_eq_right h]
    have ha : 2*b/c*c = 2*b := div_mul_cancel₀ _ hc.ne'
    nlinarith [mul_nonneg hc.le (sq_nonneg (q-2*b/c)),
      congrArg (fun x => x*q) ha, congrArg (fun x => x*(2*b/c)) ha]
  · rw [max_eq_left h]
    have ha : 2*b ≤ |d| * c := (div_le_iff₀ hc).mp h
    nlinarith [mul_nonneg (sub_nonneg.mpr hq) (sub_nonneg.mpr ha),
      mul_nonneg hc.le (sq_nonneg (q-|d|))]

/-- For the sharp radius, opposite switches at the same jump are
allowed. The scalar problem has a dual variable in the height box. -/
theorem switch_dual (b c d q z : ℝ) (hc : 0 < c)
    (hq : q = max |d| (2*b/c)) (hz : |z| ≤ b) :
    2*z*d + 2/c*(b^2-z^2) ≤ 2*b*q-c/2*(q^2-d^2) := by
  subst q
  apply (mul_le_mul_iff_right₀ hc).mp
  rcases le_total |d| (2*b/c) with h | h
  · rw [max_eq_right h]
    field_simp
    nlinarith [sq_nonneg (c*d-2*z)]
  · rw [max_eq_left h, sq_abs, sub_self, mul_zero, sub_zero]
    have hd : 2*b ≤ |d| * c := (div_le_iff₀ hc).mp h
    have hm : z*d ≤ |z| * |d| := by
      rw [← abs_mul]
      exact le_abs_self _
    have hp := mul_nonneg (sub_nonneg.mpr hz) (sub_nonneg.mpr hd)
    have he : c*(2/c*(b^2-z^2)) = 2*(b^2-z^2) := by field_simp
    nlinarith [mul_le_mul_of_nonneg_left hm hc.le, sq_nonneg (b-|z|), sq_abs z]

/-- The midpoint-constrained minimizer and a coercive estimate at zero
midpoint give a lower bound on the entire velocity space. -/
theorem midpoint_gap {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
    (Q : H → ℝ) (x y v : H) (g k t : ℝ)
    (hg : 0 < g) (hk : 0 < k)
    (hx : x = y + t • v) (hy : g * ‖y‖^2 ≤ Q y)
    (hsplit : Q x = Q y + k * t^2) :
    g*k/(k+g*‖v‖^2) * ‖x‖^2 ≤ Q x := by
  have d : 0 < k+g*‖v‖^2 := by positivity
  have bound : ‖x‖ ≤ ‖y‖ + |t| * ‖v‖ := by
    rw [hx, ← Real.norm_eq_abs, ← norm_smul]
    exact norm_add_le _ _
  rw [div_mul_eq_mul_div, div_le_iff₀ d, hsplit]
  have leg := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg x) bound 2)
    (mul_pos hg hk).le
  calc
    _ ≤ g*k*(‖y‖ + |t| * ‖v‖)^2 := leg
    _ ≤ (g*‖y‖^2+k*t^2)*(k+g*‖v‖^2) := by
      have h := sq_nonneg (g*‖y‖*‖v‖-k*|t|)
      nlinarith only [h, congrArg (fun r : ℝ => (k^2+g*k*‖v‖^2)*r) (sq_abs t)]
    _ ≤ _ := mul_le_mul_of_nonneg_right (add_le_add_right hy _) d.le

/-- The residual from eliminating the overlap size in the compressed
eigenvalue equations vanishes at the start of each profile. -/
theorem spectral_profile (H H₀ G U W V e F R T K : ℝ)
    (hstart : T = 0.08*(U-W)+F-e*(H₀*U-0.08*W))
    (hprofile : (1-e)*H*(U+V) =
      (1-e)*0.08*W + R - F + T*G + K + (H-0.08)*U) :
    (1-e)*H*V = R + (0.08*(U-W)+F)*(G-1) + K +
      e*((H-G*H₀)*U - 0.08*(1-G)*W) := by
  rw [hstart] at hprofile
  linarith only [hprofile]

/-- A common load in the two central tie equations decides the sign
of the whole shifted quadratic form once the midpoint is held fixed. -/
theorem midpoint_test {H : Type*} [AddCommGroup H] [Module ℝ H]
    (B : H →ₗ[ℝ] H →ₗ[ℝ] ℝ) (C : H →ₗ[ℝ] ℝ) (v : H) (k : ℝ)
    (sym : ∀ x y, B x y = B y x)
    (hy : ∀ y, C y = 0 → 0 ≤ B y y)
    (hv : C v = 1) (row : ∀ x, B v x = k*C x) :
    (∀ x, 0 ≤ B x x) ↔ 0 ≤ k := by
  constructor
  · intro h
    simpa [row, hv] using h v
  intro hk x
  have zero : C (x - C x • v) = 0 := by simp [hv]
  have hr := hy _ zero
  simp only [map_sub, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
    smul_eq_mul, sym x v, row, hv] at hr
  nlinarith only [hr, mul_nonneg hk (sq_nonneg (C x))]

open scoped InnerProductSpace in
/-- A signal chosen at the displaced input tests every competing signal
on the original probability space, even if the input map is many-to-one. -/
theorem displaced_signal {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]
    (x u v h : H) (k Du Dv V ε : ℝ)
    (lower : V ≤ k * ‖v - x‖ ^ 2 + Dv)
    (upper : k * ‖u - x‖ ^ 2 + Du ≤ V + ε)
    (perturbed : k * ‖v - (x + h)‖ ^ 2 + Dv ≤ k * ‖u - (x + h)‖ ^ 2 + Du) :
    2 * k * ⟪u - v, h⟫_ℝ ≤ ε := by
  rw [← sub_sub, ← sub_sub, norm_sub_sq_real (v - x) h, norm_sub_sq_real (u - x) h,
    inner_sub_left, inner_sub_left] at perturbed
  rw [inner_sub_left]
  linarith only [lower, upper, perturbed]

/-- The sign outside an interval selects a separating direction.
Inside the interval this test vanishes. -/
theorem interval_separation (l r u v : ℝ) (hl : l ≤ v) (hr : v ≤ r) :
    max (l-u) (max (u-r) 0) ≤ (u-v) * (if u < l then -1 else if r < u then 1 else 0) := by
  split_ifs <;> simp only [max_le_iff] <;> constructor
    <;> first | linarith | constructor <;> linarith

/-- After clipping, the direction used for the displacement has
square norm at most its pairing with the original difference. -/
theorem clipped_test (d a : ℝ) (ha : 0 ≤ a) :
    (max (-a) (min a d)) ^ 2 ≤ d * max (-a) (min a d) := by
  rcases le_total a d with h | h
  · rw [min_eq_left h, max_eq_right (by linarith : -a ≤ a), pow_two]
    exact mul_le_mul_of_nonneg_right h ha
  rw [min_eq_right h]
  rcases le_total d (-a) with hd | hd
  · rw [max_eq_left hd, pow_two]
    exact mul_le_mul_of_nonpos_right hd (neg_nonpos.mpr ha)
  rw [max_eq_right hd, pow_two]

/-- A bound for the norm of the clipped difference after one or
two displaced comparisons. -/
theorem clipped_radius (z r e : ℝ) (h : z ^ 2 ≤ r*z + e) :
    z ≤ (r + Real.sqrt (r^2 + 4*e))/2 := by
  have hsq : (2*z-r)^2 ≤ r^2 + 4*e := by nlinarith only [h]
  have hroot := Real.sqrt_le_sqrt hsq
  rw [Real.sqrt_sq_eq_abs] at hroot
  linarith only [hroot, le_abs_self (2*z-r)]

/-- An action strictly above the chord of two lifted risks incurs
at least the chord deficit at every input, including at either tie. -/
theorem action_chord (a b x z r₁ r₂ r k t e : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 1)
    (hz : z = (1-t)*a + t*b)
    (hr : (1-t)*r₁ + t*r₂ + k*t*(1-t)*(a-b)^2 + e ≤ r) :
    min (r₁ + k*(a-x)^2) (r₂ + k*(b-x)^2) + e ≤ r + k*(z-x)^2 := by
  let m := min (r₁ + k*(a-x)^2) (r₂ + k*(b-x)^2)
  have h1 : m ≤ r₁ + k*(a-x)^2 := min_le_left _ _
  have h2 : m ≤ r₂ + k*(b-x)^2 := min_le_right _ _
  change m + e ≤ _
  rw [hz]
  linarith only [hr, mul_le_mul_of_nonneg_left h1 (sub_nonneg.mpr ht'),
    mul_le_mul_of_nonneg_left h2 ht]

/-- A clipped displacement can compare the whole graph at once.
The extra term is small if the tested point is near either endpoint
of a long interval or if the interval itself is short. -/
theorem simultaneous_displacement (a b u v M e : ℝ) (ha : a ≤ v) (hb : v ≤ b)
    (hw : b-a ≤ M) (he : 0 ≤ e) (h : |u-v| ≤ M+e) :
    (u-v)^2 ≤ max (-M) (min M (2*u-a-b)) * (u-v) +
      max 0 ((u-a)*(b-u)) + (M+e)*e := by
  have h0 : 0 ≤ M := by linarith
  have hp := le_max_left (0 : ℝ) ((u-a)*(b-u))
  have ht := mul_nonneg (add_nonneg h0 he) he
  obtain ⟨hl, hu⟩ := abs_le.mp h
  rcases le_total M (2*u-a-b) with h1 | h1
  · rw [min_eq_left h1, max_eq_right (by linarith : -M ≤ M)]
    have hd : 0 ≤ u-v := by linarith
    nlinarith only [mul_le_mul_of_nonneg_right hu hd, mul_le_mul_of_nonneg_left hu he, hp]
  rw [min_eq_right h1]
  rcases le_total (2*u-a-b) (-M) with h2 | h2
  · rw [max_eq_left h2]
    have hd : 0 ≤ v-u := by linarith
    have h3 : v-u ≤ M+e := by linarith
    nlinarith only [mul_le_mul_of_nonneg_right h3 hd, mul_le_mul_of_nonneg_left h3 he, hp]
  rw [max_eq_right h2]
  nlinarith only [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb),
    le_max_right (0 : ℝ) ((u-a)*(b-u)), ht]

/-- On the remote part before the previous cut, the input and
observation exponents together leave a strict margin. -/
theorem remote_exponent (r z : ℝ) (ha : 119/1000 ≤ z)
    (hb : 1026/1000 - 106/100*r ≤ z) :
    216/10000 ≤ 199/10000*r^2 + z^2/2 := by
  nlinarith only [ha, hb, sq_nonneg (r-907/1060), sq_nonneg (z-119/1000)]

/-- Both cut variables and both parts of the normalized profile
are strictly improved at a divergent maximizing index. The extra
hundredth in each row covers errors tending to zero. -/
theorem escaping_comparison (u w a b : ℝ) (hu : u ≤ 1) (hw : w ≤ 1)
    (hc : u ≤ 60/100*w + (1+60/100)/24 + 1/100)
    (ht : 946/1000*w ≤ 55/100*u + 147/1000 + 1/100)
    (ha : 184/100*(4/100)*a ≤ 91/1000/23 + 1/100)
    (hb : 184/100*(32/100)*b ≤ 16/100 + 91/1000/(182/100) + 1/100) :
    max u (max w (max a b)) ≤ 4/5 := by
  simp only [max_le_iff]
  exact ⟨by linarith only [hw, hc], by linarith only [hu, ht],
    by linarith only [ha], by linarith only [hb]⟩

/-- The linear minorant can be placed at any admissible moment bound.
x and b are squared observation and squared half-distance here. -/
theorem kernel_support (x b u l h q : ℝ)
    (hl : l ≤ u) (hh : u ≤ h) (hw : h-l ≤ 4*(b-q)) :
    b*(b-(3+h)/2) - (3*b+1-h)*x/2 + q*x - q^2/2 ≤
      b^2-3/2*b*(1+x)+(x^2-x)/2+(x-b)*u/2 := by
  rcases le_total x b with hx | hx
  · nlinarith only [sq_nonneg (x-q),mul_nonneg (sub_nonneg.mpr hx) (sub_nonneg.mpr hh)]
  · have h₁ : u-h ≥ -4*(b-q) := by linarith
    nlinarith only [sq_nonneg (x-2*b+q),
      mul_le_mul_of_nonneg_left h₁ (sub_nonneg.mpr hx)]

/-- A four-term exponential bracket on the folded hyperbolic secant. -/
theorem kernel_secant (z : ℝ) (ha : 0 ≤ z) (hb : z ≤ 1) :
    let p := (160*z - 144*z^3 + 96*z^5 - 32*z^7)/81
    80/81*(2*z/(1+z^2)) ≤ p ∧ p ≤ 2*z/(1+z^2) := by
  dsimp
  have h₁ : (1-2*z^2)^2 ≤ 1 := by
    have hz : z^2 ≤ 1 := by nlinarith
    nlinarith only [mul_nonneg (sq_nonneg z) (sub_nonneg.mpr hz)]
  have h₂ : (1-2*z^2)^4 ≤ 1 := by
    nlinarith only [h₁, mul_self_le_mul_self (sq_nonneg (1-2*z^2)) h₁]
  rw [← mul_div_assoc, div_le_iff₀ (by positivity : 0 < 1+z^2),
    le_div_iff₀ (by positivity : 0 < 1+z^2)]
  constructor
  · nlinarith only [mul_le_mul_of_nonneg_left h₂ ha]
  · nlinarith only [mul_nonneg ha (show 0 ≤ (1-2*z^2)^4 by positivity)]

/-- Charging a signed tail to a decreasing likelihood ratio only
requires its nonnegative excess above the paired boundary term. -/
theorem kernel_tail_charge (c d u v : ℝ)
    (hu : u ≤ v) (hv : v ≤ 1) (hp : 0 ≤ v) (hc : 0 ≤ c) :
    c*u-d*v ≤ max (c-d) 0 := by
  have h := mul_le_mul_of_nonneg_left hu hc
  have h' := mul_le_mul (le_max_left (c-d) 0) hv hp (le_max_right _ _)
  linarith only [h,h']

/-- In the binary test, adding the derivative of the Gaussian boundary
term leaves the difference of raw moments and a single posterior shift. -/
theorem mixture_score_identity (y g l gp lp h d M : ℝ)
    (hm : g-l = h*d) (hu : g^2+gp-(l^2+lp) = h*d*M) :
    (y^2-1)*(g^2-l^2) - 4*y*(g-l) +
      ((3*y-y^3)*(g-l) + (y^2-1)*(gp-lp)) =
      h*d*((y^2-1)*M - y*(1+y^2)) := by
  linear_combination (y^2-1)*hu - y*(1+y^2)*hm

/-- Reciprocal crossing coordinates keep both tails on a bounded
parameter rectangle, including as the gap tends to infinity. -/
theorem mixture_rescale (t r w y : ℝ) (ht : t ≠ 0) (hr : r ≠ 0) :
    ((y^2-1)*(t+r-w)-y*(1+y^2))/(t^2*r) =
      ((y/t)^2-(1/t)^2)*(1-(w+(y-t))/r) - 2*(1/t)*(1/r)*(y/t) := by
  field_simp
  ring

/-- Separate multipliers suffice for the positive and negative parts
of a signed ray integrand with a bounded additional debit. -/
theorem mixture_signed_ray (F R d p q : ℝ) (hr : 0 ≤ R)
    (hp : p ≤ d) (hq : d ≤ q) :
    p * max F 0 + q * (min F 0 - R) ≤ d*(F-R) := by
  have a := mul_le_mul_of_nonneg_right hp (le_max_right F 0)
  have b := mul_le_mul_of_nonpos_right hq
    (sub_nonpos.mpr ((min_le_right F 0).trans hr))
  have e := congrArg (fun x : ℝ ↦ d*x) (max_add_min F 0)
  dsimp at e
  linarith only [a,b,e]

/-- A single directed posterior displacement after pairing the linear
terms. The second case uses only the sign of the excess factor. -/
theorem directional_price (h w H q l : ℝ)
    (hl : -w ≤ h) (hu : h ≤ H) (hq : 0 ≤ q) :
    q*h^2 - 4*l*h ≤ q*w^2 - 4*l*min h w +
      max ((H-w)*(q*(H+w)-4*l)) 0 := by
  rcases le_total h w with hw | hw
  · rw [min_eq_left hw]
    have hh : h^2 ≤ w^2 := by nlinarith
    linarith only [mul_le_mul_of_nonneg_left hh hq,
      le_max_right ((H-w)*(q*(H+w)-4*l)) 0]
  · rw [min_eq_right hw]
    have hh := sub_nonneg.mpr hw
    by_cases hz : q*(h+w)-4*l ≤ 0
    · nlinarith only [mul_nonpos_of_nonneg_of_nonpos hh hz,
        le_max_right ((H-w)*(q*(H+w)-4*l)) 0]
    · have hn := mul_le_mul_of_nonneg_left hu hq
      have hm := mul_le_mul (sub_le_sub_right hu w)
        (show q*(h+w)-4*l ≤ q*(H+w)-4*l by linarith only [hn])
        (le_of_not_ge hz) (show 0 ≤ H-w by linarith)
      nlinarith only [hm, le_max_left ((H-w)*(q*(H+w)-4*l)) 0]

/-- The paired linear term remains nonpositive after capping the
two directed displacements above at the same width. -/
theorem paired_displacements (a b w : ℝ) (hw : 0 ≤ w)
    (ha : -w ≤ a) (hb : -w ≤ b) (hs : 0 ≤ a+b) :
    0 ≤ min a w + min b w := by
  rcases le_total a w with h | h <;> rcases le_total b w with k | k <;>
    simp only [min_eq_left, min_eq_right, h, k] <;> linarith

/-- One row of the projected gradient comparison before clipping.
k is the mass of the whole kernel row, b the integrated change.
The exterior change vanishes. -/
theorem profile_row (k b d R : ℝ) (hk : k ≤ 46/25)
    (hd : 0 ≤ d) (he : d ≤ R) (hb : 0 ≤ b) (hc : b ≤ k*R) :
    0 ≤ d-((1/25+k)*d-b)/(47/25) ∧
    d-((1/25+k)*d-b)/(47/25) ≤ (46/47)*R := by
  constructor
  · nlinarith only [mul_nonneg (sub_nonneg.mpr hk) hd,hb]
  · nlinarith only [mul_nonneg (sub_nonneg.mpr hk) (sub_nonneg.mpr he),hc]

/-- Scalar projection to a closed interval is monotone and
one-Lipschitz, including moves across both endpoints. -/
theorem profile_projection (l r a b : ℝ) (hab : a ≤ b) :
    0 ≤ min r (max l b) - min r (max l a) ∧
    min r (max l b) - min r (max l a) ≤ b-a := by
  have hm := max_le_max (le_refl l) hab
  have hp : max l b - max l a ≤ b-a := by
    rw [sub_le_iff_le_add]
    exact max_le (by linarith [le_max_left l a]) (by linarith [le_max_right l a])
  refine ⟨sub_nonneg.mpr (min_le_min (le_refl r) hm), ?_⟩
  rcases le_total r (max l a) with h | h
  · rw [min_eq_left h, min_eq_left (h.trans hm)]
    linarith
  · rw [min_eq_right h]
    linarith only [hp, min_le_right r (max l b)]

/-- The constrained response inequality tested against the old
action yields the same uniform contraction as the explicit step. -/
theorem profile_response (k b d R : ℝ)
    (hk : 0 ≤ k) (hl : k ≤ 46/25) (hr : 0 ≤ R)
    (hb : b ≤ k*R) (hs : (1/25+k)*d ≤ b) :
    d ≤ 46/47*R := by
  by_contra! h
  nlinarith only [mul_pos (show 0 < 1/25+k by linarith) (sub_pos.mpr h),
    mul_nonneg (sub_nonneg.mpr hl) hr, hb, hs]

/-- Rearranging two signals by pointwise order preserves their
combined squares and saves exactly the cost of mismatched targets. -/
theorem ordered_movement (s t x y : ℝ) (ht : t ≤ s) (hx : x ≤ y) :
    (t-x)^2+(s-y)^2 ≤ (s-x)^2+(t-y)^2 := by
  nlinarith only [mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr hx)]

end Witsenhausen.Contact
