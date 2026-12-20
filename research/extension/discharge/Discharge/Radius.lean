import Discharge.Incident

/-! The four `level.l.radius` fields of ExteriorCells (second, third, early,
late), as `enter_radius`: k(11/8 − D) ≤ π/2 caps k, crest k is bounded below
by a minorant, sin(kD) ≥ cubic, cos(kD) ≤ quartic, and the inequality follows
by squaring since z² ≤ 25(P − h). -/

namespace Witsenhausen.Anchor.Discharge

open Real

set_option maxHeartbeats 4000000 in
/-- The k = 87/50 minorant of `late_local_rate` (`gen_crest.py`). -/
theorem crest_late : (167467/500000:ℝ) ≤ crest (87/50) := by
    have h := crest_ge (k := (87/50:ℝ)) (p := [(59397035063766069141022500/121310880524499532291899721:ℝ), (0:ℝ), (-26695776935687696006250000/121310880524499532291899721:ℝ), (0:ℝ), (8399315149192875000000000/121310880524499532291899721:ℝ), (0:ℝ), (-1484110936562500000000000/121310880524499532291899721:ℝ), (0:ℝ), (125107812500000000000000/121310880524499532291899721:ℝ), (0:ℝ), (-3906250000000000000000/121310880524499532291899721:ℝ)]) (by norm_num)
        (minorant (A := (87/50:ℝ)^2 - 1) (Wa := (121310880524499532291899721/3906250000000000000000:ℝ)) (W := fun z => (z^2 - (19/50:ℝ))^2 * (z^2 - (3569/1000:ℝ))^2 * (z^2 - (11051/1000:ℝ))^2)
            (by norm_num) (by norm_num) (fun z => by positivity)
            (fun z => by simp only [pe]; ring))
    have v : (167467/500000:ℝ) ≤ (4 * ((87/50:ℝ)^2 - 1) * momL [(59397035063766069141022500/121310880524499532291899721:ℝ), (0:ℝ), (-26695776935687696006250000/121310880524499532291899721:ℝ), (0:ℝ), (8399315149192875000000000/121310880524499532291899721:ℝ), (0:ℝ), (-1484110936562500000000000/121310880524499532291899721:ℝ), (0:ℝ), (125107812500000000000000/121310880524499532291899721:ℝ), (0:ℝ), (-3906250000000000000000/121310880524499532291899721:ℝ)] 0 - 2) / (87/50:ℝ)^2 := by norm_num [momL, gm]
    linarith

theorem radius_of {H P D k c : ℝ} (hk : 1 < k) (hD : 0 ≤ D) (h1 : k*D ≤ π/2)
        (h2 : k*(11/8-D) ≤ π/2) (hc : c ≤ crest k) (hH : H < c)
        (key : ∀ h, 0 ≤ h → h ≤ H → 0.16*(P-h)*pe [1, 0, -1/2, 0, 1/24] (k*D)^2 <
            ((c-h)*k*pe [0, 1, 0, -1/6] (k*D))^2)
        (s0 : 0 < pe [0, 1, 0, -1/6] (k*D)) :
        ∀ h z : ℝ, 0 ≤ h → h ≤ H → 0 < z → z^2/25+h ≤ P →
        ∃ k : ℝ, 1 < k ∧ k*D ≤ π/2 ∧ k*(11/8-D) ≤ π/2 ∧ H < crest k ∧
            0 < -0.08*z*cos (k*D) + (crest k-h)*k*sin (k*D) := by
    intro h z h0 hh hz hP
    refine ⟨k, hk, h1, h2, by linarith, ?_⟩
    have x0 : 0 ≤ k*D := mul_nonneg (by linarith) hD
    have cb := cos_le_quartic x0
    have sb := sin_ge_cubic x0
    have cn : 0 ≤ cos (k*D) := cos_nonneg_of_neg_pi_div_two_le_of_le
        (by linarith [pi_pos]) h1
    set C0 := pe [1, 0, -1/2, 0, 1/24] (k*D)
    set S0 := pe [0, 1, 0, -1/6] (k*D)
    have X0 : (c-h)*k*S0 ≤ (crest k-h)*k*sin (k*D) :=
        mul_le_mul (by nlinarith) sb s0.le (by nlinarith)
    have Y0 : 0.08*z*cos (k*D) ≤ 0.08*z*C0 := mul_le_mul_of_nonneg_left cb (by positivity)
    have sq : (0.08*z*C0)^2 < ((c-h)*k*S0)^2 := by
        have := key h h0 hh
        have : z^2 ≤ 25*(P-h) := by linarith
        nlinarith [sq_nonneg C0]
    have lt := lt_of_pow_lt_pow_left₀ 2
        (mul_nonneg (mul_nonneg (by linarith) (by linarith)) s0.le) sq
    linarith

theorem second_radius : ∀ h z : ℝ, 0 ≤ h → h ≤ Level.second.risk → 0 < z →
        z^2/25+h ≤ Level.second.cost →
        ∃ k : ℝ, 1 < k ∧ k*Level.second.radius ≤ π/2 ∧ k*(11/8-Level.second.radius) ≤ π/2 ∧
            Level.second.risk < crest k ∧
            0 < -0.08*z*cos (k*Level.second.radius) + (crest k-h)*k*sin (k*Level.second.radius) := by
    have hpi := pi_gt_d2
    refine radius_of (k := 87/50) (c := 167467/500000) (by norm_num) (by norm_num [Level.second])
        (by norm_num [Level.second]; linarith) (by norm_num [Level.second]; linarith) crest_late
        (by norm_num [Level.second]) (fun h h0 hh => ?_) (by norm_num [Level.second, pe])
    simp only [Level.second, pe] at hh ⊢
    norm_num at hh ⊢
    nlinarith [mul_nonneg h0 (sub_nonneg.2 hh)]

theorem third_radius : ∀ h z : ℝ, 0 ≤ h → h ≤ Level.third.risk → 0 < z →
        z^2/25+h ≤ Level.third.cost →
        ∃ k : ℝ, 1 < k ∧ k*Level.third.radius ≤ π/2 ∧ k*(11/8-Level.third.radius) ≤ π/2 ∧
            Level.third.risk < crest k ∧
            0 < -0.08*z*cos (k*Level.third.radius) + (crest k-h)*k*sin (k*Level.third.radius) := by
    have hpi := pi_gt_d2
    refine radius_of (k := 37/20) (c := 82743/250000) (by norm_num) (by norm_num [Level.third])
        (by norm_num [Level.third]; linarith) (by norm_num [Level.third]; linarith) crest_backward
        (by norm_num [Level.third]) (fun h h0 hh => ?_) (by norm_num [Level.third, pe])
    simp only [Level.third, pe] at hh ⊢
    norm_num at hh ⊢
    nlinarith [mul_nonneg h0 (sub_nonneg.2 hh)]

theorem early_radius : ∀ h z : ℝ, 0 ≤ h → h ≤ Level.early.risk → 0 < z →
        z^2/25+h ≤ Level.early.cost →
        ∃ k : ℝ, 1 < k ∧ k*Level.early.radius ≤ π/2 ∧ k*(11/8-Level.early.radius) ≤ π/2 ∧
            Level.early.risk < crest k ∧
            0 < -0.08*z*cos (k*Level.early.radius) + (crest k-h)*k*sin (k*Level.early.radius) := by
    have hpi := pi_gt_d2
    refine radius_of (k := 37/20) (c := 82743/250000) (by norm_num) (by norm_num [Level.early])
        (by norm_num [Level.early]; linarith) (by norm_num [Level.early]; linarith) crest_backward
        (by norm_num [Level.early]) (fun h h0 hh => ?_) (by norm_num [Level.early, pe])
    simp only [Level.early, pe] at hh ⊢
    norm_num at hh ⊢
    nlinarith [mul_nonneg h0 (sub_nonneg.2 hh)]

theorem late_radius : ∀ h z : ℝ, 0 ≤ h → h ≤ Level.late.risk → 0 < z →
        z^2/25+h ≤ Level.late.cost →
        ∃ k : ℝ, 1 < k ∧ k*Level.late.radius ≤ π/2 ∧ k*(11/8-Level.late.radius) ≤ π/2 ∧
            Level.late.risk < crest k ∧
            0 < -0.08*z*cos (k*Level.late.radius) + (crest k-h)*k*sin (k*Level.late.radius) := by
    have hpi := pi_gt_d2
    refine radius_of (k := 37/20) (c := 82743/250000) (by norm_num) (by norm_num [Level.late])
        (by norm_num [Level.late]; linarith) (by norm_num [Level.late]; linarith) crest_backward
        (by norm_num [Level.late]) (fun h h0 hh => ?_) (by norm_num [Level.late, pe])
    simp only [Level.late, pe] at hh ⊢
    norm_num at hh ⊢
    nlinarith [mul_nonneg h0 (sub_nonneg.2 hh)]

end Witsenhausen.Anchor.Discharge
