import AnchorSwitch
import Discharge.Incident

/-! `CenterCells.pairs.radius`. Either the offer is already ≤ 0, or y - d < 3.85,
so 2d ≥ 3/2 and cos(2d) ≤ cos(3/2) < 0.086; then k = 2 gives at least
0.3093·(1 - 0.086) > 0.1675 ≥ 0.59 - (13/4)²/25. -/

namespace Witsenhausen.Anchor.Discharge

open Set

theorem pairs_radius : ∀ h ∈ Icc (0:ℝ) 0.14, ∀ d ∈ Icc (0:ℝ) (11/8),
        ∀ y : ℝ, 37/8 ≤ y → Offer d h (0.59 - (y-d)^2 / 25) := by
    intro h ⟨h0, h1⟩ d ⟨d0, d1⟩ y hy
    by_cases z : 0.59 - (y-d)^2/25 ≤ 0
    · exact Or.inl z
    right; left
    push_neg at z
    have far : (13/4:ℝ) ≤ y - d := by linarith
    have sq : (13/4:ℝ)^2 ≤ (y-d)^2 := pow_le_pow_left₀ (by norm_num) far 2
    have yd : y - d < 3.85 := by nlinarith
    have hpi := Real.pi_gt_three
    refine ⟨2, by norm_num, by linarith, ?_⟩
    have c := crest_two
    have cq := cos_le_quartic (x := 3/2) (by norm_num)
    simp only [pe] at cq
    have mono : Real.cos (2*d) ≤ Real.cos (3/2) :=
        Real.cos_le_cos_of_nonneg_of_le_pi (by norm_num) (by linarith) (by linarith)
    nlinarith [mul_le_mul_of_nonneg_left (mono.trans cq) (by linarith : (0:ℝ) ≤ crest 2 - h)]

end Witsenhausen.Anchor.Discharge
