import AnchorStageH

/-! Lower bounds on `Past.J (d+v) + Past.K d` for `d` in a piece, used by the
`affordable` exclusions (`ConcentrationCells.left/right`, `WideCells.exceptional`).
`J` increases on [0, ∞) and decreases on (−∞, 0]; `K` is even, and on
|d| ∈ [d₀, d₁] it is at least 0.37·d₀²·e^(−d₁²/8)/√(1+d₁²/4). -/

namespace Witsenhausen.Anchor.Discharge

open Real Set

theorem J_mono {s t : ℝ} (hs : 0 ≤ s) (h : s ≤ t) : Past.J s ≤ Past.J t := by
    unfold Past.J Past.remainder
    have e : Real.exp (-s/2) - Real.exp (-t/2) ≤ (t-s)/2 := by
        have a := Real.add_one_le_exp (-(t-s)/2)
        have b : Real.exp (-t/2) = Real.exp (-s/2) * Real.exp (-(t-s)/2) := by
            rw [← Real.exp_add]; ring_nf
        have c : Real.exp (-s/2) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
        rw [b]
        nlinarith [Real.exp_pos (-s/2), Real.exp_pos (-(t-s)/2)]
    nlinarith

theorem J_anti {s t : ℝ} (hs : s ≤ 0) (h : t ≤ s) : Past.J s ≤ Past.J t := by
    unfold Past.J Past.remainder
    have e : (s-t)/2 ≤ Real.exp (-t/2) - Real.exp (-s/2) := by
        have a := Real.add_one_le_exp ((s-t)/2)
        have b : Real.exp (-t/2) = Real.exp (-s/2) * Real.exp ((s-t)/2) := by
            rw [← Real.exp_add]; ring_nf
        have c : 1 ≤ Real.exp (-s/2) := Real.one_le_exp (by linarith)
        rw [b]
        nlinarith [Real.exp_pos (-s/2), Real.exp_pos ((s-t)/2)]
    nlinarith

theorem K_low {d d0 d1 E S : ℝ} (h0 : 0 ≤ d0) (hd : |d| ∈ Icc d0 d1)
        (hE : E ≤ Real.exp (-(d1^2)/8)) (hE0 : 0 ≤ E) (hS : 1 + d1^2/4 ≤ S^2) (hS0 : 0 < S) :
        0.37*d0^2*E/S ≤ Past.K d := by
    unfold Past.K
    have sq : d0^2 ≤ d^2 := by have := pow_le_pow_left₀ h0 hd.1 2; rwa [sq_abs] at this
    have sq1 : d^2 ≤ d1^2 := by
        have := pow_le_pow_left₀ (abs_nonneg d) hd.2 2; rwa [sq_abs] at this
    have ex : E ≤ Real.exp (-(d^2)/8) := hE.trans (Real.exp_le_exp.mpr (by linarith))
    have sr : Real.sqrt (1+d^2/4) ≤ S :=
        Real.sqrt_le_iff.mpr ⟨hS0.le, by nlinarith⟩
    have sp : 0 < Real.sqrt (1+d^2/4) := Real.sqrt_pos.mpr (by positivity)
    rw [div_le_div_iff₀ hS0 sp]
    have := mul_le_mul (mul_le_mul_of_nonneg_left sq (by norm_num : (0:ℝ) ≤ 0.37)) ex hE0
        (by positivity)
    nlinarith [mul_le_mul_of_nonneg_left sr (by positivity : 0 ≤ 0.37*d0^2*E)]

/-- Piece bound for `d ∈ [d₀, d₁]`, `d₀ ≥ 0.173`: `J` at `d₀ − 0.173` plus `K`. -/
theorem afford_pos {d0 d1 E1 E2 S d v : ℝ} (h1 : 0.173 ≤ d0) (hd : d ∈ Icc d0 d1)
        (hv : |v| < 0.173) (hE1 : E1 ≤ Real.exp (-(d0-0.173)/2)) (hE2 : E2 ≤ Real.exp (-(d1^2)/8))
        (hE20 : 0 ≤ E2) (hS : 1 + d1^2/4 ≤ S^2) (hS0 : 0 < S) :
        (d0-0.173)^2/25 + 0.2*((d0-0.173) + 2*(E1-1)) + 0.37*d0^2*E2/S ≤
            Past.J (d+v) + Past.K d := by
    have j := J_mono (by linarith : 0 ≤ d0-0.173)
        (by linarith [(abs_lt.mp hv).1, hd.1] : d0-0.173 ≤ d+v)
    have k := K_low (d := d) (d0 := d0) (by linarith)
        (by rw [abs_of_nonneg (by linarith [hd.1])]; exact hd) hE2 hE20 hS hS0
    unfold Past.J Past.remainder at j ⊢
    linarith

/-- Piece bound for `d ∈ [−d₁, −d₀]`, `d₀ ≥ 0.173`. -/
theorem afford_neg {d0 d1 E1 E2 S d v : ℝ} (h1 : 0.173 ≤ d0) (hd : d ∈ Icc (-d1) (-d0))
        (hv : |v| < 0.173) (hE1 : E1 ≤ Real.exp ((d0-0.173)/2)) (hE2 : E2 ≤ Real.exp (-(d1^2)/8))
        (hE20 : 0 ≤ E2) (hS : 1 + d1^2/4 ≤ S^2) (hS0 : 0 < S) :
        (d0-0.173)^2/25 + 0.2*(-(d0-0.173) + 2*(E1-1)) + 0.37*d0^2*E2/S ≤
            Past.J (d+v) + Past.K d := by
    have j := J_anti (by linarith : -(d0-0.173) ≤ 0)
        (by linarith [(abs_lt.mp hv).2, hd.2] : d+v ≤ -(d0-0.173))
    have k := K_low (d := d) (d0 := d0) (by linarith)
        (by rw [abs_of_nonpos (by linarith [hd.2])]; exact ⟨by linarith [hd.2], by linarith [hd.1]⟩)
        hE2 hE20 hS hS0
    unfold Past.J Past.remainder at j ⊢
    have q : -(-(d0-0.173))/2 = (d0-0.173)/2 := by ring
    rw [q] at j
    nlinarith

end Witsenhausen.Anchor.Discharge
