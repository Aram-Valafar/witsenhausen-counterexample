import TailComparison

/-!
Algebraic interfaces used in SOLUTION A–H. All costs and coordinates
in this file are real. No certificate output is introduced as an axiom.
-/

namespace Witsenhausen.Audit

/-- E, TAIL_CHAIN (5) to (6). Allow a negative incoming displacement
and use the mean of the removed tail, including the zero-mean face. -/
theorem insertion_cap (l v d e η B Ω : ℝ)
    (hB : 0 ≤ B) (hη : η ≤ e) (hgap : v + 2 * e < d)
    (hprev : l - v ≤ Ω)
    (hcost : max (Ω - η) 0 ^ 2 ≤ (d - l - η)^2 + B) :
    l ≤ (d + v)/2 + B / (2 * (d - v - 2 * e)) := by
    have pos : 0 < 2 * (d - v - 2 * e) := by linarith
    rw [← sub_le_iff_le_add', le_div_iff₀ pos]
    by_cases h : 2 * l ≤ d + v
    · exact le_trans (mul_nonpos_of_nonpos_of_nonneg (by linarith) pos.le) hB
    have h₁ : 0 ≤ l - v - η := by linarith
    have h₂ : l - v - η ≤ max (Ω - η) 0 :=
        le_trans (by linarith : l - v - η ≤ Ω - η) (le_max_left _ _)
    have hs := (sq_le_sq₀ h₁ (h₁.trans h₂)).mpr h₂
    have h₃ := mul_nonneg (show 0 ≤ 2 * l - d - v by linarith)
        (sub_nonneg.mpr hη)
    nlinarith only [hs, hcost, h₃]

/-- E, the moving upper bound at the crossing. Covers the full interval
including a negative lower endpoint and a split outside the interval. -/
theorem cost_split (l j x d e B s a r g Ω : ℝ)
    (hl : l ≤ x) (hj : x ≤ j) (hc : j + e < d)
    (hfirst : Ω^2 ≤ x^2 + r)
    (hsecond : max (Ω - e) 0 ^ 2 ≤ (d - x - e)^2 + B)
    (ha : -l ≤ a) (hb : min s j ≤ a)
    (hg : 0 ≤ g) (hp : a^2 + r ≤ g^2)
    (hq : s ≤ j → e ≤ g ∧ (d - s - e)^2 + B ≤ (g - e)^2) : Ω ≤ g := by
    rcases le_total x s with h | h
    · have ht : x ≤ a := le_trans (le_min h hj) hb
      have hx : x^2 ≤ a^2 := by
          nlinarith only [mul_nonneg (sub_nonneg.mpr ht) (show 0 ≤ a+x by linarith)]
      nlinarith only [hfirst, hx, hp, hg]
    · obtain ⟨ge, upper⟩ := hq (h.trans hj)
      have hh : (d - x - e)^2 ≤ (d - s - e)^2 :=
          (sq_le_sq₀ (by linarith) (by linarith)).mpr (by linarith)
      by_cases he : Ω ≤ e
      · exact he.trans ge
      rw [max_eq_left (by linarith : 0 ≤ Ω - e)] at hsecond
      nlinarith only [hsecond, hh, upper, ge]

/-- E, a box touching the reciprocal origin. Only the true finite q
appears in the denominator. The lower endpoint of the box may vanish. -/
theorem odds_on_edge (q Q N : ℝ) (hq : 0 < q) (hQ : q ≤ Q)
    (hN : 40 * Q^2 ≤ N) : 40 ≤ N / q^2 := by
    rw [le_div_iff₀ (by positivity : 0 < q^2)]
    exact le_trans (mul_le_mul_of_nonneg_left
        ((sq_le_sq₀ hq.le (hq.le.trans hQ)).mpr hQ) (by norm_num)) hN

/-- E. The posterior shortfall is truncated before squaring. Even when
the lower displacement is negative an increase in the estimated odds
cannot invalidate the resulting nonnegative lower bound. -/
theorem shortfall (D d f F w W : ℝ)
    (hd : d ≤ D) (hf : 0 ≤ f) (hF : f ≤ F) (h1 : F ≤ 1)
    (hw : 0 ≤ w) (hW : w ≤ W) :
    max (d*f - W*(1-f)) 0 ^ 2 ≤ max (D*F - w*(1-F)) 0 ^ 2 := by
    apply (sq_le_sq₀ (le_max_right _ _) (le_max_right _ _)).mpr
    by_cases h : d < 0
    · have hh := mul_nonpos_of_nonpos_of_nonneg h.le hf
      have hj := mul_nonneg (hw.trans hW) (sub_nonneg.mpr (hF.trans h1))
      exact max_le (le_trans (by linarith : d*f - W*(1-f) ≤ 0) (le_max_right _ _))
          (le_max_right _ _)
    · have hu := mul_le_mul hd hF hf ((le_of_not_gt h).trans hd)
      have hv := mul_le_mul hW (sub_le_sub_left hF 1) (sub_nonneg.mpr h1) (hw.trans hW)
      exact max_le_max (sub_le_sub hu hv) le_rfl

/-- E. Both scalar insertion triggers use this inequality. In particular
the lower endpoint a may be zero and z-k need not be positive. -/
theorem trigger (q a m D z k : ℝ) (hq : 0 < q) (ha : a ≤ q)
    (hd : 0 ≤ D) (hk : 0 ≤ k) (h : D*(D/2-k*a) < m) :
    D*(z-k)/q < (m-D*(D/2-q*z))/q^2 := by
    rw [div_lt_div_iff₀ hq (by positivity : 0 < q^2)]
    have hm := mul_nonneg (mul_nonneg hd hk) (sub_nonneg.mpr ha)
    have hn : D*(z-k)*q < m-D*(D/2-q*z) := by nlinarith only [hm, h]
    nlinarith only [mul_lt_mul_of_pos_right hn hq]

/-- E. The new gap and new risk follow from the large-displacement
test. Distances are divided by T, and risk by T squared. -/
theorem outgoing (D v q a r g : ℝ)
    (ha : a ≤ v) (hQ : 6*q < D-v) (hsize : 5*v < D-v)
    (hr : 25*r ≤ g^2) (hg : g^2 < 1.05*(D-v)^2) (hv : 0 ≤ v) :
    6*q < D-a ∧ 5*a < D-a ∧ r < 0.042*(D-a)^2 := by
    have hs : (D-v)^2 ≤ (D-a)^2 := by
        exact (sq_le_sq₀ (by linarith) (by linarith)).mpr (by linarith)
    refine ⟨by linarith, by linarith, ?_⟩
    linarith


/-- F. Moving an endpoint contributes to the posterior quotient in
addition to the translated measure difference and the core derivative.
The formula is written without denominators to retain the sign of e. -/
theorem exterior_quotient (p q dp dq dn dm g e dg de : ℝ)
    (core : dn = p*dg + g*dp)
    (full : dn+dm = (p+q)*(dg+de) + (g+e)*(dp+dq)) :
    (p+q)*de = dm - (g+e)*dq - q*dg - e*dp := by
    linarith

/-- F. Exact difference between two translated action equations at
a tie, after removing the common quadratic movement term. -/
theorem tie_movement (x y u v a b : ℝ) :
    (x+a)*(u+b) - (y+a)*(v+b) = x*u - y*v + b*(x-y) + a*(u-v) := by
    ring

/-- F. Removing the phase at the midpoint of a secant works without
equal phases or a symmetry condition on either argument. -/
theorem averaged_phase {E : Type*} [AddCommGroup E] [Module ℝ E]
    (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (R : E → E) (V z w : E) (a b : ℝ)
    (hv : R V = -V) (odd : ∀ u v, B (R u) (R v) = -B u v) :
    let x := z + a • V
    let y := w + b • V
    B ((1/2:ℝ) • (x + y)) (x - y) =
        B ((1/2:ℝ) • (z + w)) (x - y) + (a+b)/2 * B V (z-w) := by
    have eq := odd V V
    simp only [hv, map_neg, LinearMap.neg_apply, neg_neg] at eq
    have vanish : B V V = 0 := by linarith
    dsimp
    simp [map_add, map_sub, map_smul, vanish, smul_eq_mul]
    ring

/-- F. The outer input is independent of the row maximum. It is
controlled by the constant bounded Lipschitz test, even for d = 0. -/
theorem core_with_endpoint {ι : Type*} [Fintype ι] [Nonempty ι]
    (T : (ι → ℝ) → ℝ → ℝ → ι → ℝ) (p x : ι → ℝ) (e d : ℝ)
    (hp : ∀ i, 0 < p i) (hd : 0 ≤ d) (he : e ≤ 0.742*d)
    (compare : x ≤ T x e d)
    (mono : ∀ y z a b r s, y ≤ z → a ≤ b → r ≤ s → T y a r ≤ T z b s)
    (scale : ∀ c : ℝ, 0 < c → T (c • p) (0.743*c) c = c • T p 0.743 1)
    (test : ∀ i, T p 0.743 1 i ≤ 0.889*p i) :
    ∀ i, x i ≤ d*p i := by
    obtain ⟨i, _, hi⟩ := Finset.exists_max_image Finset.univ
        (fun j ↦ x j / p j) Finset.univ_nonempty
    let c := x i / p i
    have bound : x ≤ c • p := fun j ↦
        (div_le_iff₀ (hp j)).mp (hi j (Finset.mem_univ j))
    rcases le_or_gt c d with h | h
    · exact fun j ↦ (bound j).trans (mul_le_mul_of_nonneg_right h (hp j).le)
    have hc : 0 < c := hd.trans_lt h
    have he' : e ≤ 0.743*c := by linarith
    have le := (compare i).trans
        (mono x (c • p) e (0.743*c) d c bound he' h.le i)
    rw [scale c hc, Pi.smul_apply, smul_eq_mul] at le
    have k : T p 0.743 1 i < p i := by linarith [test i, hp i]
    have strict := le.trans_lt (mul_lt_mul_of_pos_left k hc)
    have eq : c * p i = x i := div_mul_cancel₀ _ (hp i).ne'
    exact False.elim ((ne_of_lt strict) eq.symm)


open Witsenhausen.Tail

/-- G. d is the smaller gap, D and P the logarithmic means, C the
signed crossing displacement. The term eD already includes the
D⁻¹ weight. Both signs of the force remainder are allowed. -/
theorem log_to_row (u w v F d D P c C ec eD em : ℝ)
    (hd : 8.4 ≤ d) (hD : d ≤ D) (hP : 0 < P)
    (hlog : (0.08*(u-w) + F)/P =
        2*(u-v)/D - c*C + ec*C + eD*(u-v)/D + em)
    (hm : |em| ≤ 6.1 * (0.75 + 0.07*|C|)/d^2) :
    |(c-ec)*(d*C) - d/D*((2+eD)*(u-v) - (0.08*D/P)*(u-w+F/0.08))| ≤
        6.1 * profiles (d*C) / 8.4 := by
    have h : 0 < d := by linarith
    have h' : 0 < D := h.trans_le hD
    have eq : (c-ec)*(d*C) - d/D*((2+eD)*(u-v) - (0.08*D/P)*(u-w+F/0.08))
            = d * em := by
        field_simp at hlog ⊢
        linear_combination hlog
    rw [eq, abs_mul, abs_of_pos h]
    refine (mul_le_mul_of_nonneg_left hm h.le).trans ?_
    rw [show d*(6.1*(0.75+0.07*|C|)/d^2) = 6.1*(0.75+0.07*|C|)/d by field_simp]
    unfold profiles
    rw [abs_mul, abs_of_pos h]
    have fac := mul_le_mul_of_nonneg_right hd (abs_nonneg C)
    refine (div_le_div_of_nonneg_left (by positivity) (by norm_num) hd).trans ?_
    norm_num at fac ⊢
    linarith only [fac]

/-- G. The physical threshold secant and the integrated posterior
risk have opposite signs in the remainder. D is the arithmetic
mean gap here. The scalar test is uniform in either orientation. -/
theorem risk_to_row (u w p e χ D P F A E ω dω r x : ℝ)
    (hD : 8.4 ≤ D) (hP : |P| ≤ 0.04417*D) (hω : |ω| ≤ 0.44)
    (hχ : ω = D*χ) (hF : |F| ≤ 0.07302)
    (hA : |A| ≤ 0.0017) (hE : |E| ≤ 0.004)
    (hchange : |dω| ≤ 0.17*|x|/8.4 + 0.19*(25/24)/8.4 +
        4.4*profiles x/8.4^2)
    (hr : r = A + E + P*dω + ω*(0.08*(u-w)+F))
    (htie : |D*((1-e)*w-p*u) - r/0.08| ≤ 0.147*D) :
    |(1-e+χ)*w-(p+χ)*u| ≤ price x := by
    have h : 0 < D := by linarith
    have ha := (abs_add_le A E).trans (add_le_add hA hE)
    have hb := mul_le_mul hω hF (abs_nonneg F) (by norm_num)
    have hc := mul_le_mul hP hchange (abs_nonneg dω) (by positivity)
    rw [← abs_mul] at hb hc
    have low := mul_le_mul_of_nonneg_right hD
        (show 0 ≤ (0.0017 + 0.004 + 0.44 * 0.07302 : ℝ) / (0.08 * 8.4)
            from by norm_num)
    apply (mul_le_mul_iff_right₀ h).mp
    rw [← abs_of_pos h, ← abs_mul, abs_of_pos h]
    have eq : D*((1-e+χ)*w-(p+χ)*u) =
        D*((1-e)*w-p*u) - r/0.08 + ((A+E) + ω*F + P*dω)/0.08 := by
        rw [hr, hχ]
        ring
    rw [eq]
    have total := (abs_add_le ..).trans
        (add_le_add ((abs_add_le ..).trans (add_le_add ha hb)) hc)
    have debit := div_le_div_of_nonneg_right total (by norm_num : (0:ℝ) ≤ 0.08)
    rw [← abs_of_pos (by norm_num : (0:ℝ) < 0.08), ← abs_div] at debit
    refine (abs_add_le ..).trans ((add_le_add htie debit).trans ?_)
    unfold price
    norm_num at low hD ⊢
    linarith only [low, hD]

/-- G. Both end constraints are averaged with weights proportional
to D. Includes τ=0.118 on the line where the two tests are used. -/
theorem mean_crossing (c₁ c₂ t₁ t₂ d₁ d₂ : ℝ)
    (hd : 0 < d₁ + d₂) (ht : 0 ≤ t₁ + t₂)
    (a₁ : t₁ ≤ 0.60 * (d₁ - c₁)) (a₂ : t₂ ≤ 0.60 * (d₂ - c₂))
    (b₁ : t₁ ≤ 0.684 * d₁ - 1.315 * c₁)
    (b₂ : t₂ ≤ 0.684 * d₂ - 1.315 * c₂) :
    let t := (t₁+t₂)/(d₁+d₂)
    let τ := (c₁+c₂)/(d₁+d₂)
    0 ≤ t ∧ t ≤ 0.60*(1-τ) ∧ t ≤ 0.684-1.315*τ := by
    dsimp
    refine ⟨div_nonneg ht hd.le, ?_, ?_⟩ <;> field_simp <;> linarith

/-- G. Both ranges in (3) of TAIL_COMPARISON at any common positive
relative input y. No derivative of the smaller displacement z is taken.
The signed crossing change x includes the smaller gap. -/
theorem shape_to_row (x u w y z a b P Q K S : ℝ)
    (hy : 0 < y) (hz : z ≤ y/23)
    (ha : y ≤ 8 → a ≤ 0.151*z ∧ b ≤ 0.30*z ∧ Q ≤ 0.24*y ∧ K ≤ strength x*z)
    (hb : 8 ≤ y → a+b ≤ 0.10+0.20+0.073 ∧ Q ≤ 1 ∧ K ≤ 0.21*strength x)
    (hP : P ≤ 0.08*|u-w| + 0.073) (hQ : 0 ≤ Q)
    (hshape : 1.85*S ≤ a + b + P*Q + K) :
    1.85*0.04*(S/(0.04 * min y 8)) ≤
      max (0.0021 + (0.151 + 0.30 + strength x) / 23 + 0.24 * (0.08 * |u-w| + 0.07302))
         ((0.001 + 0.10 + 0.20 + 0.07302 + (0.08 * |u-w| + 0.07302) + 0.21 * strength x) / 8)
        := by
    have pos : 0 ≤ 0.08*|u-w| + 0.073 := by positivity
    rcases le_total y 8 with short | long
    · refine le_trans ?_ (le_max_left ..)
      rw [min_eq_left short, ← mul_div_assoc, div_le_iff₀ (by positivity)]
      obtain ⟨h₁, h₂, h₃, h₄⟩ := ha short
      have h₅ := mul_le_mul hP h₃ hQ pos
      have hk : 0 ≤ strength x := by unfold strength profiles; positivity
      have h₆ := mul_le_mul_of_nonneg_left hz hk
      norm_num at *
      linarith only [hshape, hz, hy, h₁, h₂, h₄, h₅, h₆]
    · refine le_trans ?_ (le_max_right ..)
      rw [min_eq_right long]
      obtain ⟨h₁, h₂, h₃⟩ := hb long
      have h₄ := mul_le_mul hP h₂ hQ pos
      norm_num at *
      linarith only [hshape, h₁, h₃, h₄]

/-- G. Assemble a comparison row from the actual secants. D, P are
logarithmic means, Δ, Pavg are arithmetic means, and d is the smaller
gap. The signed C is shared by the force and crossing equations. -/
theorem row_of_secants
    (u w prev C d D P Δ Pavg c₁ c₂ t₁ t₂ d₁ d₂ ec eD em F ω dω r A E p e : ℝ)
    (y z a b Q K S : ℝ)
    (hu : 0 ≤ u ∧ u ≤ 1) (hw : |w| ≤ 1) (hv : |prev| ≤ 1/24)
    (hd : 8.4 ≤ d) (hD : d ≤ D) (hΔ : d ≤ Δ)
    (hc : 2.54 ≤ (c₁+c₂)/2) (hmean : d₁+d₂ = 2*Δ)
    (ht : 0 ≤ t₁+t₂)
    (a₁ : t₁ ≤ 0.60*(d₁-c₁)) (a₂ : t₂ ≤ 0.60*(d₂-c₂))
    (b₁ : t₁ ≤ 0.684*d₁-1.315*c₁) (b₂ : t₂ ≤ 0.684*d₂-1.315*c₂)
    (hcross : |(1-(c₁+c₂)/(d₁+d₂))*u-(t₁+t₂)/(d₁+d₂)*w-C| ≤ 0.089+0.006*|C|)
    (hP : (0.08*0.41-0.058/8.4)*D ≤ P ∧ P ≤ (0.08*0.55+0.0014/8.4)*D)
    (hPavg : |Pavg| ≤ (0.08*0.55+0.0014/8.4)*Δ)
    (hc' : ec ≤ 0.03) (hD' : -0.01 ≤ eD ∧ eD ≤ 0.47)
    (hF : |F| ≤ 0.073)
    (hlog : (0.08*(u-w)+F)/P = 2*(u-prev)/D-(c₁+c₂)/2*C+ec*C+eD*(u-prev)/D+em)
    (hm : |em| ≤ 6.1*(0.75+0.07*|C|)/d^2)
    (hω : -0.004 ≤ ω ∧ ω ≤ 0.44)
    (hchange : |dω| ≤ 0.17*|d*C|/8.4 + 0.19*(25/24)/8.4 +
        4.4*profiles (d*C)/8.4^2)
    (hA : |A| ≤ 0.0017) (hE : |E| ≤ 0.004)
    (hr : r = A + E + Pavg*dω + ω*(0.08*(u-w)+F))
    (hp : 0.41 ≤ p ∧ p ≤ 0.55) (he : 0 ≤ e ∧ e ≤ 0.054)
    (htie : |Δ*((1-e)*w-p*u) - r/0.08| ≤ 0.147*Δ)
    (hy : 0 < y) (hz : z ≤ y/23) (hQ : 0 ≤ Q)
    (ha : y ≤ 8 → a ≤ 0.151*z ∧ b ≤ 0.30*z ∧ Q ≤ 0.24*y ∧ K ≤ strength (d*C)*z)
    (hb : 8 ≤ y → a+b ≤ 0.10+0.20+0.073 ∧ Q ≤ 1 ∧ K ≤ 0.21*strength (d*C))
    (hshape : 1.85*S ≤ a+b+|0.08*(u-w)+F| * Q+K) :
    Nonempty (Row u w (S/(0.04*min y 8))) := by
    have hd₀ : 0 < d := by linarith only [hd]
    have hD₀ := hd₀.trans_le hD
    have hΔ₀ := hd₀.trans_le hΔ
    have hP₀ : 0 < P := by linarith only [hP.1,hD₀]
    have hsum : 0 < d₁+d₂ := by linarith only [hmean,hΔ₀]
    have hχ : ω = Δ*(ω/Δ) := by field_simp
    have hω' : |ω| ≤ 0.44 := abs_le.mpr ⟨by linarith only [hω.1], hω.2⟩
    have hPavg' : |Pavg| ≤ 0.04417*Δ := by linarith only [hPavg,hΔ₀]
    have hF' : |F| ≤ 0.07302 := by linarith only [hF]
    have hforce : |0.08*(u-w)+F| ≤ 0.08*|u-w|+0.073 := by
        refine (abs_add_le ..).trans (add_le_add ?_ hF)
        rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 0.08)]
    refine ⟨{
        x := d*C, gap := d, beta := 0.08*D/P, factor := 2+eD, mass := d/D
        c := (c₁+c₂)/2-ec, tau := (c₁+c₂)/(d₁+d₂), t := (t₁+t₂)/(d₁+d₂)
        prev := prev, force := F/0.08, e := e, chi := ω/Δ, p := p
        hu := hu, hw := hw, gap_min := hd
        beta_range := ?_, factor_range := ?_, mass_range := ?_, crossing_lower := ?_
        t_range := mean_crossing _ _ _ _ _ _ hsum ht a₁ a₂ b₁ b₂
        earlier := hv, forcing := ?_, end_width := he, risk_coeff := ?_, shift := hp
        log_secant := log_to_row _ _ _ _ _ _ _ _ _ _ _ _ hd hD hP₀ hlog hm
        tie := risk_to_row _ _ _ _ _ _ _ _ _ _ _ _ _ _ (hd.trans hΔ)
            hPavg' hω' hχ hF' hA hE hchange hr htie
        crossing := ?_
        profile := shape_to_row _ _ _ _ _ _ _ _ _ _ _ hy hz ha hb hforce hQ hshape
    }⟩
    · rw [le_div_iff₀ hP₀, div_le_iff₀ hP₀]
      constructor <;> linarith only [hP.1,hP.2,hD₀]
    · constructor <;> linarith only [hD'.1,hD'.2]
    · exact ⟨div_nonneg hd₀.le hD₀.le, (div_le_one hD₀).mpr hD⟩
    · linarith only [hc,hc']
    · rw [abs_div, abs_of_pos (by norm_num : (0:ℝ) < 0.08)]
      exact div_le_div_of_nonneg_right hF' (by norm_num)
    · constructor
      · rw [le_div_iff₀ hΔ₀]
        linarith only [hd,hΔ,hω.1]
      · rw [div_le_iff₀ hΔ₀]
        linarith only [hd,hΔ,hω.2]
    · rw [mul_div_cancel_left₀ C hd₀.ne',abs_mul,abs_of_pos hd₀]
      refine hcross.trans (add_le_add (by norm_num) ?_)
      rw [le_div_iff₀ (by norm_num : (0:ℝ) < 8.4)]
      rw [mul_assoc, mul_comm |C|]
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right hd (abs_nonneg C))
          (by norm_num)

#print axioms insertion_cap
#print axioms cost_split
#print axioms odds_on_edge
#print axioms shortfall
#print axioms trigger
#print axioms outgoing
#print axioms exterior_quotient
#print axioms tie_movement
#print axioms averaged_phase
#print axioms core_with_endpoint
#print axioms log_to_row
#print axioms risk_to_row
#print axioms mean_crossing
#print axioms shape_to_row
#print axioms row_of_secants
#print axioms Row.improve
#print axioms no_positive_supremum
#print axioms unique_of_rows

end Witsenhausen.Audit
