import Discharge.Ceiling
import Discharge.Phi

/-! The `Guard` half of every `Screen.check`. Its hypotheses bound the slice
linearly, so `width`, `start` and `gap` are linear, and `light`, `debit` and
`heavy` are monotone in their free variables: each needs one inequality at
the worst corner. The ratio `S(b)/(S(a)-S(b))` is bounded on pieces of `a`. -/

namespace Witsenhausen.Anchor.Discharge

open MeasureTheory ProbabilityTheory Real Set Cloud

theorem Q_nonneg (t : ℝ) : 0 ≤ Q t :=
    setIntegral_nonneg measurableSet_Ioi fun x _ => (phi_pos x).le

theorem Q_anti {a b : ℝ} (h : a ≤ b) : Q b ≤ Q a := by
    have e := integral_phi h
    have := intervalIntegral.integral_nonneg (μ := volume) h fun x _ => (phi_pos x).le
    linarith

theorem phi_anti {x y : ℝ} (h0 : 0 ≤ x) (h : x ≤ y) : phi y ≤ phi x :=
    phi_antitoneOn (b := y) h0 ⟨le_rfl, h⟩ ⟨h, le_rfl⟩ h

/-- On `a ∈ [a₀, a₁]` with `b ≥ a + L`, the tail ratio is at most `R`, given
`Q s ≤ U` below `(a₀+L)/5` and `D ≤ Q t` above `a₁/5`. -/
theorem ratio_piece {a b a₀ a₁ L s t U D R : ℝ} (ha : a ∈ Icc a₀ a₁) (hL : L ≤ b - a)
        (hs : s ≤ (a₀ + L)/5) (hU : Q s ≤ U) (ht : a₁/5 ≤ t) (hD : D ≤ Q t)
        (hDU : U < D) (hR : U ≤ R * (D - U)) :
        Q (b/5) / (Q (a/5) - Q (b/5)) ≤ R := by
    have qb : Q (b/5) ≤ U := (Q_anti (by linarith [ha.1])).trans hU
    have qa : D ≤ Q (a/5) := hD.trans (Q_anti (by linarith [ha.2]))
    have q0 := Q_nonneg (b/5)
    have R0 : 0 ≤ R := by
        by_contra! h
        nlinarith [mul_neg_of_neg_of_pos h (sub_pos.2 hDU)]
    rw [div_le_iff₀ (by linarith)]
    nlinarith [mul_le_mul_of_nonneg_left qa R0, mul_le_mul_of_nonneg_left qb R0]

/-- `lowerMean x G G s` increases in `x` and `s`. -/
theorem lowerMean_ge {x s W G : ℝ} (hG : 0 ≤ G) (hx : -W ≤ x) (hxG : x ≤ G) (hs : 0.2 ≤ s) :
        lowerMean (-W) G G 0.2 ≤ lowerMean x G G s := by
    unfold lowerMean
    rw [div_eq_mul_inv, div_eq_mul_inv]
    set c := (1 + exp (-(G*s)))⁻¹
    set c₀ := (1 + exp (-(G*0.2)))⁻¹
    have hc : c₀ ≤ c := inv_anti₀ (by positivity) (by gcongr)
    have c1 : c ≤ 1 := inv_le_one_of_one_le₀ (by linarith [exp_pos (-(G*s))])
    nlinarith [mul_nonneg (by linarith : 0 ≤ x + W) (sub_nonneg.2 c1),
        mul_nonneg (by linarith : 0 ≤ G + W) (sub_nonneg.2 hc)]

theorem le_exp_of {L x y : ℝ} (h : x = y) (hL : L ≤ exp x) : L ≤ exp y := h ▸ hL

theorem exp_le_of {U x y : ℝ} (h : x = y) (hU : exp x ≤ U) : exp y ≤ U := h ▸ hU

theorem phi_le_phi_div {α β a b : ℝ} (hβ : 0 < β) (h : α / β ≤ exp ((a^2 - b^2)/2)) :
        α * phi a ≤ β * phi b := by
    have := mul_le_mul_of_nonneg_left (phi_le_phi h) hβ.le
    rwa [← mul_assoc, mul_div_cancel₀ _ hβ.ne'] at this

/-- Both `heavy` facts at the corner, from `exp (-0.2 G) ≤ E` and `Ql ≤ Q 2.1`. -/
theorem heavy_of {W G E M Ql H : ℝ} (hGW : 0 ≤ G + W) (hE : exp (-(G*0.2)) ≤ E)
        (hM : M ≤ -W + (G + W)/(1 + E) - 0.0001) (hM0 : 0 ≤ M) (hQ : Ql ≤ Q 2.1)
        (hH : H < Ql * M^2) :
        0 ≤ lowerMean (-W) G G 0.2 ∧ H < Q 2.1 * lowerMean (-W) G G 0.2 ^ 2 := by
    have lm : M ≤ lowerMean (-W) G G 0.2 := by
        unfold lowerMean
        rw [sub_neg_eq_add]
        have := div_le_div_of_nonneg_left hGW (by positivity) (by linarith : 1 + exp (-(G*0.2)) ≤ 1 + E)
        linarith
    exact ⟨hM0.trans lm, hH.trans_le
        (mul_le_mul hQ (pow_le_pow_left₀ hM0 lm 2) (sq_nonneg _) (Q_nonneg _))⟩

/-- The Guard half of `Screen.check`, from scalar facts at the worst corner. -/
theorem screen_guard {j : Level} {depth : Depth} {L W d R : ℝ}
        (hW : W ≤ 1.9) (hstart : 1.9 ≤ d - W) (hG : 0 ≤ j.gap)
        (hR : ∀ a b : ℝ, a ∈ Icc j.minimum j.maximum → L ≤ b - a →
            Q (b/5) / (Q (a/5) - Q (b/5)) ≤ R) (hR0 : 0 ≤ R)
        (hlight : R * phi (d - W - 1.9) ≤ phi (1.9 + W))
        (hdebit : R * (j.gap + d) * phi (2.1 + d) ≤ 0.0001 * phi (2.1 + W))
        (hm : 0 ≤ lowerMean (-W) j.gap j.gap 0.2)
        (hheavy : j.risk < Q 2.1 * lowerMean (-W) j.gap j.gap 0.2 ^ 2)
        (q : Slice) (p : Option (ℝ × ℝ)) (_ : depth.fits q.a q.l p)
        (ha : q.a ∈ Icc j.minimum j.maximum) (hL : L ≤ q.b - q.a) (hab : 0 < q.b - q.a)
        (hgap : j.gap ≤ q.l - q.prev) (hw : q.r - q.l ∈ Icc 0 W) (hd : d ≤ q.u - q.l) :
        Guard q.l q.r q.u q.prev q.ratio j.gap j.risk := by
    obtain ⟨w0, wW⟩ := hw
    have ratio : q.ratio ≤ R := by
        unfold Slice.ratio
        rw [source_Ioi, source_Ioo (by linarith)]
        exact hR _ _ ha hL
    refine ⟨by linarith, by linarith, ?_, ?_, ⟨hG, hgap⟩, ?_⟩
    · intro v hv
      calc q.ratio * phi (q.u - v - 1.9) ≤ R * phi (d - W - 1.9) :=
              mul_le_mul ratio (phi_anti (by linarith) (by linarith [hv.2])) (phi_pos _).le hR0
          _ ≤ phi (1.9 + W) := hlight
          _ ≤ phi (1.9 - (q.l - v)) := phi_anti (by linarith [hv.1]) (by linarith [hv.2])
    · intro z hz u hu
      have hud : d ≤ u := hd.trans hu
      have Gd : 1 ≤ (j.gap + d) * (z + d) := by nlinarith
      have hGd : j.gap + d ≠ 0 := by linarith
      -- (G+u) φ(z+u) ≤ (G+d) φ(z+d): 1 + x ≤ eˣ against the Gaussian decay.
      have step : (j.gap + u) * phi (z + u) ≤ (j.gap + d) * phi (z + d) := by
          have e1 := add_one_le_exp ((u - d)/(j.gap + d))
          have e2 : (u - d)/(j.gap + d) + ((z + d)^2 - (z + u)^2)/2 ≤ 0 := by
              have : (u - d)/(j.gap + d) ≤ (u - d)*(z + d) := by
                  rw [div_le_iff₀ (by linarith)]
                  nlinarith [mul_le_mul_of_nonneg_left Gd (sub_nonneg.2 hud)]
              nlinarith
          have gu : j.gap + u ≤ (j.gap + d) * exp ((u - d)/(j.gap + d)) := by
              have : j.gap + u = (j.gap + d) * ((u - d)/(j.gap + d) + 1) := by
                  field_simp; ring
              rw [this]
              exact mul_le_mul_of_nonneg_left e1 (by linarith)
          rw [phi_shift (z + u) (z + d)]
          calc (j.gap + u) * (phi (z + d) * exp (((z + d)^2 - (z + u)^2)/2))
                  ≤ (j.gap + d) * exp ((u - d)/(j.gap + d))
                      * (phi (z + d) * exp (((z + d)^2 - (z + u)^2)/2)) := by
                  gcongr
                  exact mul_nonneg (phi_pos _).le (exp_pos _).le
              _ = (j.gap + d) * phi (z + d)
                      * exp ((u - d)/(j.gap + d) + ((z + d)^2 - (z + u)^2)/2) := by
                  rw [exp_add]; ring
              _ ≤ (j.gap + d) * phi (z + d) :=
                  mul_le_of_le_one_right (mul_nonneg (by linarith) (phi_pos _).le)
                      (exp_le_one_iff.2 e2)
      -- In z the ratio φ(z+d)/φ(z+W) is largest at z = 2.1.
      have e3 : exp (((2.1 + d)^2 - (z + d)^2)/2) ≤ exp (((2.1 + W)^2 - (z + W)^2)/2) :=
          exp_le_exp.2 (by nlinarith)
      have hP := phi_shift (z + d) (2.1 + d)
      have hP' := phi_shift (z + W) (2.1 + W)
      calc q.ratio * (j.gap + u) * phi (z + u) ≤ R * ((j.gap + d) * phi (z + d)) := by
              rw [mul_assoc]
              exact mul_le_mul ratio step (mul_nonneg (by linarith) (phi_pos _).le) hR0
          _ = R * (j.gap + d) * phi (2.1 + d) * exp (((2.1 + d)^2 - (z + d)^2)/2) := by
              rw [hP]; ring
          _ ≤ 0.0001 * phi (2.1 + W) * exp (((2.1 + W)^2 - (z + W)^2)/2) :=
              mul_le_mul hdebit e3 (exp_pos _).le (mul_nonneg (by norm_num) (phi_pos _).le)
          _ = 0.0001 * phi (z + W) := by rw [hP']; ring
          _ ≤ 0.0001 * phi (z - (q.l - q.r)) :=
              mul_le_mul_of_nonneg_left (phi_anti (by linarith) (by linarith)) (by norm_num)
    · intro x hx s hs
      have m := lowerMean_ge (x := x) (s := s) (W := W) hG (by linarith [hx.1]) (by linarith [hx.2]) hs
      refine ⟨hm.trans m, ?_⟩
      rw [noise_Ioi]
      calc j.risk < Q 2.1 * lowerMean (-W) j.gap j.gap 0.2 ^ 2 := hheavy
          _ ≤ Q 2.1 * lowerMean x j.gap j.gap s ^ 2 :=
              mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hm m 2) (Q_nonneg _)

/-- A `Screen` from its Guard half and its payments half. -/
theorem screen_of {j : Level} {L W d X δ : ℝ} {depth : Depth}
        (g : ∀ (q : Slice) (p : Option (ℝ × ℝ)), depth.fits q.a q.l p →
            q.a ∈ Icc j.minimum j.maximum → L ≤ q.b - q.a → 0 < q.b - q.a →
            j.gap ≤ q.l - q.prev → q.r - q.l ∈ Icc 0 W → d ≤ q.u - q.l →
            Guard q.l q.r q.u q.prev q.ratio j.gap j.risk)
        (s : ∀ (q : Slice) (p : Option (ℝ × ℝ)), depth.fits q.a q.l p →
            q.a ∈ Icc j.minimum j.maximum → L ≤ q.b - q.a → 0 < q.b - q.a →
            j.gap ≤ q.l - q.prev → q.r - q.l ∈ Icc 0 W → d ≤ q.u - q.l →
            ∀ v ∈ Icc q.l q.r, v - q.l ≤ X → q.Payments p v δ) :
        Screen j L W d X δ depth :=
    ⟨fun q p f a l b g' w d' => ⟨g q p f a l b g' w d', s q p f a l b g' w d'⟩⟩

end Witsenhausen.Anchor.Discharge
