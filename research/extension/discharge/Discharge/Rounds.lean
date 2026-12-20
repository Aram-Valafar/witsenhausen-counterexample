import AnchorBand

/-! The slope iteration behind every `Rounds` premise.

`nextSlope 1 L e` is positive and monotone on nonnegative slopes when
`e ≤ 0.3`. So a chain of rational upper bounds, one per step, bounds the
true iterate. Each step needs only an upper bound for one exponential and
one square root at rational points. -/

namespace Witsenhausen.Anchor.Discharge

/-- Taylor polynomial of degree 11 plus Mathlib's remainder bound for `n = 12`. -/
noncomputable def taylorUpper (y : ℝ) : ℝ :=
    1 + y + y^2/2 + y^3/6 + y^4/24 + y^5/120 + y^6/720 + y^7/5040 + y^8/40320 +
        y^9/362880 + y^10/3628800 + y^11/39916800 + y^12*13/(479001600*12)

theorem exp_le_taylor {y : ℝ} (h0 : 0 ≤ y) (h1 : y ≤ 1) : Real.exp y ≤ taylorUpper y := by
    have h := Real.exp_bound' h0 h1 (n := 12) (by norm_num)
    refine h.trans (le_of_eq ?_)
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, Nat.succ_eq_add_one,
        Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat, taylorUpper]
    ring

/-- `exp x ≤ E` for `0 ≤ x ≤ 2` from the Taylor bound at `x/2`, squared. -/
theorem exp_le_cert {x E : ℝ} (h0 : 0 ≤ x) (h2 : x ≤ 2) (h : taylorUpper (x/2) ^ 2 ≤ E) :
        Real.exp x ≤ E := by
    have e : Real.exp x = Real.exp (x/2) ^ 2 := by
        rw [sq, ← Real.exp_add]
        ring_nf
    rw [e]
    exact (pow_le_pow_left₀ (Real.exp_pos _).le
        (exp_le_taylor (by linarith) (by linarith)) 2).trans h

theorem coarse_le {w : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) : coarse w ≤ 0.7 := by
    unfold coarse
    have a : w^2 ≤ 1 := by nlinarith
    have b : (2 + 0.8*w) * w^2 ≤ 2.8 * 1 :=
        mul_le_mul (by linarith) a (sq_nonneg w) (by norm_num)
    linarith

theorem coarse_mono {w w' : ℝ} (h0 : 0 ≤ w) (h : w ≤ w') : coarse w ≤ coarse w' := by
    unfold coarse
    have a : (2 + 0.8*w) * w^2 ≤ (2 + 0.8*w') * w'^2 :=
        mul_le_mul (by linarith) (pow_le_pow_left₀ h0 h 2) (sq_nonneg w) (by linarith)
    linarith

theorem rate_pos {w V e : ℝ} (h0 : 0 ≤ w) (h1 : w ≤ 1) (he : e ≤ 0.3) : 0 < rate w V e := by
    unfold rate
    have := min_le_left (coarse w) (refined w V)
    have := coarse_le h0 h1
    linarith

theorem rate_anti {w w' V V' e : ℝ} (h0 : 0 ≤ w) (hw : w ≤ w') (hV0 : 0 ≤ V) (hV : V ≤ V') :
        rate w' V' e ≤ rate w V e := by
    unfold rate
    have := min_le_min (coarse_mono h0 hw) (refined_mono h0 hV0 hw hV)
    linarith

theorem nextSlope_eq (L e k : ℝ) : nextSlope 1 L e k =
        (rate (min 1 (k*L)) (min ((min 1 (k*L))^2/4) ((k*L)^2/12)) e)⁻¹ := rfl

theorem nextSlope_pos {L e k : ℝ} (hk : 0 ≤ k) (hL : 0 ≤ L) (he : e ≤ 0.3) :
        0 < nextSlope 1 L e k := by
    rw [nextSlope_eq]
    exact inv_pos.mpr (rate_pos (le_min zero_le_one (mul_nonneg hk hL)) (min_le_left _ _) he)

theorem nextSlope_mono {L e k k' : ℝ} (hk : 0 ≤ k) (hkk : k ≤ k') (hL : 0 ≤ L) (he : e ≤ 0.3) :
        nextSlope 1 L e k ≤ nextSlope 1 L e k' := by
    rw [nextSlope_eq, nextSlope_eq]
    have a0 : 0 ≤ k*L := mul_nonneg hk hL
    have a : k*L ≤ k'*L := mul_le_mul_of_nonneg_right hkk hL
    have w0 : 0 ≤ min 1 (k*L) := le_min zero_le_one a0
    have w : min 1 (k*L) ≤ min 1 (k'*L) := min_le_min_left 1 a
    have w1 : min 1 (k'*L) ≤ 1 := min_le_left _ _
    have V0 : 0 ≤ min ((min 1 (k*L))^2/4) ((k*L)^2/12) := le_min (by positivity) (by positivity)
    have V : min ((min 1 (k*L))^2/4) ((k*L)^2/12) ≤ min ((min 1 (k'*L))^2/4) ((k'*L)^2/12) :=
        min_le_min (by gcongr) (by gcongr)
    exact inv_anti₀ (rate_pos (w0.trans w) w1 he) (rate_anti w0 w V0 V)

theorem slopeAfter_succ (L e k : ℝ) (n : ℕ) :
        slopeAfter 1 L e k (n+1) = nextSlope 1 L e (slopeAfter 1 L e k n) :=
    Function.iterate_succ_apply' _ _ _

theorem slopeAfter_pos {L e k : ℝ} (hL : 0 ≤ L) (he : e ≤ 0.3) (hk : 0 < k) :
        ∀ n, 0 < slopeAfter 1 L e k n
    | 0 => hk
    | n+1 => by
        rw [slopeAfter_succ]
        exact nextSlope_pos (slopeAfter_pos hL he hk n).le hL he

/-- One rational step: `nextSlope` at slope `u` is at most `u'`. The caller
supplies `w`, `V`, an upper `E` for the exponential and `S` for the root. -/
theorem nextSlope_le_of {u L e w V x E S c u' : ℝ}
        (hw : min 1 (u*L) = w) (hV : min (w^2/4) ((u*L)^2/12) = V) (hx : V/2 + w^2 ≤ x)
        (hE : Real.exp x ≤ E) (hS0 : 0 ≤ S) (hS : 1 + w^2 ≤ S^2)
        (hc : min (coarse w) (V*E*(2 + w*S)) ≤ c) (hw0 : 0 ≤ w)
        (hr : 0 < 1 + 25*(1 - c - e)) (hu : (1 + 25*(1 - c - e))⁻¹ ≤ u') :
        nextSlope 1 L e u ≤ u' := by
    rw [nextSlope_eq, hw, hV]
    have hV0 : 0 ≤ V := by
        rw [← hV]
        exact le_min (by positivity) (by positivity)
    have hsq : Real.sqrt (1 + w^2) ≤ S := (Real.sqrt_le_left hS0).mpr hS
    have hexp : Real.exp (V/2 + w^2) ≤ E := (Real.exp_le_exp.mpr hx).trans hE
    have h3 : 0 ≤ 2 + w*Real.sqrt (1 + w^2) :=
        add_nonneg (by norm_num) (mul_nonneg hw0 (Real.sqrt_nonneg _))
    have h2 : 2 + w*Real.sqrt (1 + w^2) ≤ 2 + w*S := by
        have := mul_le_mul_of_nonneg_left hsq hw0
        linarith
    have href : refined w V ≤ V*E*(2 + w*S) := by
        unfold refined
        calc V * Real.exp (V/2 + w^2) * (2 + w*Real.sqrt (1 + w^2))
                ≤ V * E * (2 + w*Real.sqrt (1 + w^2)) :=
                    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hexp hV0) h3
            _ ≤ V * E * (2 + w*S) :=
                    mul_le_mul_of_nonneg_left h2 (mul_nonneg hV0 ((Real.exp_pos _).le.trans hexp))
    have hmin : min (coarse w) (refined w V) ≤ c := (min_le_min_left _ href).trans hc
    have hrate : 1 + 25*(1 - c - e) ≤ rate w V e := by
        unfold rate
        linarith
    exact (inv_anti₀ hr hrate).trans hu

/-- Six rational steps give a `Rounds` premise. -/
theorem rounds_of_six {L e k K u₁ u₂ u₃ u₄ u₅ u₆ : ℝ} (hL : 0 ≤ L) (he : e ≤ 0.3) (hk : 0 < k)
        (s₁ : nextSlope 1 L e k ≤ u₁) (s₂ : nextSlope 1 L e u₁ ≤ u₂)
        (s₃ : nextSlope 1 L e u₂ ≤ u₃) (s₄ : nextSlope 1 L e u₃ ≤ u₄)
        (s₅ : nextSlope 1 L e u₄ ≤ u₅) (s₆ : nextSlope 1 L e u₅ ≤ u₆)
        (hK : u₆ < K) : Rounds 1 L e k K := by
    have pos := slopeAfter_pos hL he hk
    have adv : ∀ n v v', slopeAfter 1 L e k n ≤ v → nextSlope 1 L e v ≤ v' →
            slopeAfter 1 L e k (n+1) ≤ v' := fun n v v' h s => by
        rw [slopeAfter_succ]
        exact (nextSlope_mono (pos n).le h hL he).trans s
    have a0 : slopeAfter 1 L e k 0 ≤ k := le_refl k
    have a6 := adv 5 _ _ (adv 4 _ _ (adv 3 _ _ (adv 2 _ _ (adv 1 _ _ (adv 0 _ _ a0 s₁)
        s₂) s₃) s₄) s₅) s₆
    exact ⟨fun i _ => pos i, a6.trans_lt hK⟩

end Witsenhausen.Anchor.Discharge
