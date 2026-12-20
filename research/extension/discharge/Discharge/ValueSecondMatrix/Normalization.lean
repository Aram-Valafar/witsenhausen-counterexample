import Discharge.ValueSecondMatrix.SiteEval

/-! The denominator used in an exterior row changes with the phase.
The same exponential factor is used for the squared profile and its mass. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Normalization

open ValueFirstMatrix.NatKernel SiteEval
open ValueFirstMatrix.Data (OuterPart)
open ValueFirstMatrix.SiteEval (natAbsDiff decayShiftDn)

private theorem val_add (a b : ℕ) : val64 (a+b) = val64 a + val64 b := by
  rw [val64, Nat.cast_add, add_div]
  rfl

private theorem val_pos {n : ℕ} (hn : 0 < n) : 0 < val64 n :=
  div_pos (Nat.cast_pos.mpr hn) (by norm_num [SC64])

theorem inverse_bound {d : ℝ} {bk den : ℕ} (hd : 0 < d) (hn : 0 < den)
    (h : Real.exp (-((bk : ℝ) / 1000)) * val64 den ≤ d) :
    Real.exp (-((bk : ℝ) / 1000)) / d ≤ val64 (sqrt64Up (div64Up SC64 den)) ^ 2 := by
  calc
    _ ≤ 1 / val64 den := by rw [div_le_div_iff₀ hd (val_pos hn), one_mul]; exact h
    _ ≤ val64 (div64Up SC64 den) := by rw [← val64_one]; exact div64Up_ge _ _ hn
    _ = Real.sqrt (val64 (div64Up SC64 den)) ^ 2 := (Real.sq_sqrt (val64_nonneg _)).symm
    _ ≤ _ := pow_le_pow_left₀ (Real.sqrt_nonneg _) (sqrt64Up_ge _) 2

theorem phase_bound {t d v : ℝ} {yd yu bk base shift most keep : ℕ}
    {farLo : Bool} {op : OuterPart}
    (ht : 0 ≤ t) (htop : t ≤ val64 most) (hv : 0 ≤ v) (hd : 0 < d)
    (hp : 0 < phaseMass yd yu bk base shift most keep farLo op) :
    let dp := max (max (natAbsDiff yu op.loP) (natAbsDiff yd op.loP))
                  (max (natAbsDiff yu op.hiP) (natAbsDiff yd op.hiP))
    let coefficient := val64 keep * val64 Data.PHI0_DN * val64 (decayShiftDn dp shift bk)
    Real.exp (-((bk : ℝ) / 1000)) * (val64 base + t * coefficient) ≤ d →
    t * Real.exp (-((bk : ℝ) / 1000)) * v / d ≤
      val64 most * v / val64 (phaseMass yd yu bk base shift most keep farLo op) := by
  intro dp coefficient h
  let e := Real.exp (-((bk : ℝ) / 1000))
  have he : 0 ≤ e := (Real.exp_pos _).le
  have hm := val64_nonneg most
  have hcoeff : 0 ≤ coefficient :=
    mul_nonneg (mul_nonneg (val64_nonneg _) (val64_nonneg _)) (val64_nonneg _)
  have hmass : val64 (phaseMass yd yu bk base shift most keep farLo op) ≤
      val64 base + val64 most * coefficient := by
    unfold phaseMass
    split
    · exact le_add_of_nonneg_right (mul_nonneg hm hcoeff)
    · rw [val_add]
      apply add_le_add_left
      refine (mul64Dn_le _ _).trans (mul_le_mul_of_nonneg_left ?_ hm)
      unfold coefficient
      rw [mul_assoc]
      exact (mul64Dn_le _ _).trans (mul_le_mul_of_nonneg_left (mul64Dn_le _ _) (val64_nonneg _))
  have hcross : t * (val64 base + val64 most * coefficient) ≤
      val64 most * (val64 base + t * coefficient) := by
    rw [mul_add, mul_add, mul_left_comm t (val64 most)]
    exact add_le_add_right (mul_le_mul_of_nonneg_right htop (val64_nonneg _)) _
  rw [div_le_div_iff₀ hd (val_pos hp)]
  calc
    _ ≤ t * e * v * (val64 base + val64 most * coefficient) :=
      mul_le_mul_of_nonneg_left hmass (mul_nonneg (mul_nonneg ht he) hv)
    _ = e * v * (t * (val64 base + val64 most * coefficient)) := by ring
    _ ≤ e * v * (val64 most * (val64 base + t * coefficient)) :=
      mul_le_mul_of_nonneg_left hcross (mul_nonneg he hv)
    _ = val64 most * v * (e * (val64 base + t * coefficient)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left h (mul_nonneg hm hv)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Normalization
