import AnchorTwoEnergies
import Discharge.ValueSecondReceiver
import Discharge.ValueFirstMatrix.NatKernel

/-! Bracket the posterior on the sampled grid. Above 64 the uniform bound
suffices, since all bands and cuts are outside their active windows. -/

open MeasureTheory Set Real

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Bracket

open Frozen ValueSecondGrid ValueFirstMatrix.NatKernel

set_option maxHeartbeats 1200000

theorem large_g_nonneg (j : Fin (72 * 608)) : 0 ≤ large.g j := by
  let y := large.siteAt j
  have hy : 0 ≤ y := by unfold y Model.siteAt site large; positivity
  have hptw (t : ℝ) : 0 ≤ Frozen.residual y 0 t := by
    rw [show Frozen.residual y 0 t = t * (phi (y - t) - phi (y + t)) by
      unfold Frozen.residual Panel.term; ring_nf]
    rw [phi_exp (y + t), phi_exp (y - t)]
    rcases le_total 0 t with ht | ht
    · exact mul_nonneg ht (sub_nonneg.mpr (mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.mpr (by nlinarith)) (phi_pos 0).le))
    · exact mul_nonneg_of_nonpos_of_nonpos ht (sub_nonpos.mpr (mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.mpr (by nlinarith)) (phi_pos 0).le))
  have hn : 0 ≤ large.num y := by
    unfold Model.num Model.referenceSum
    exact Finset.sum_nonneg fun i _ => setIntegral_nonneg measurableSet_Ioo fun x _ =>
      hptw (large.curve i x)
  exact div_nonneg hn (Model.den_pos large_ordered y).le

theorem large_g_bounds (verified : Verified) (j : Fin (72 * 608)) :
    0 ≤ large.g j ∧ large.g j ≤ 60 := by
  let k := j.val + 1
  have hk : k ≤ 43776 := j.isLt
  have hy : large.siteAt j = (k : ℝ) / 608 := by
    unfold Model.siteAt site large k
    push_cast
    ring_nf
  refine ⟨large_g_nonneg j, ?_⟩
  unfold Model.g
  rw [hy]
  exact (le_abs_self _).trans (evalG192_spec verified k hk (x := 72) (by
    have : (k : ℝ) ≤ 43776 := by exact_mod_cast hk
    rw [abs_of_pos (by norm_num : (0 : ℝ) < 72)]
    linarith)).1

private theorem shift48 (n : ℕ) :
    ((n >>> 144 : ℕ) : ℝ) / (2 : ℝ) ^ 48 ≤ val192 n ∧
    val192 n ≤ (((n >>> 144 : ℕ) : ℝ) + 1) / (2 : ℝ) ^ 48 := by
  have hg48_lo : ((n >>> 144 : ℕ) : ℝ) / (2 : ℝ) ^ 48 ≤ val192 n := by
    unfold val192 sc192
    have h1 : (n >>> 144) * 2 ^ 144 ≤ n := by
      rw [Nat.shiftRight_eq_div_pow]; exact Nat.div_mul_le_self _ _
    have hR : ((n >>> 144 : ℕ) : ℝ) * (2 : ℝ) ^ 144 ≤ (n : ℝ) := by exact_mod_cast h1
    have h192 : ((2 ^ 192 : ℕ) : ℝ) = (2 : ℝ) ^ 48 * (2 : ℝ) ^ 144 := by norm_num
    rw [h192, div_le_div_iff₀ (by positivity) (by positivity)]
    norm_num at hR ⊢
    linarith only [hR]
  have hg48_hi : val192 n ≤ (((n >>> 144 : ℕ) : ℝ) + 1) / (2 : ℝ) ^ 48 := by
    unfold val192 sc192
    have h1 : n ≤ (n >>> 144 + 1) * 2 ^ 144 := by
      rw [Nat.shiftRight_eq_div_pow]
      have hd := Nat.div_add_mod (n) (2 ^ 144)
      have hm := Nat.mod_lt (n) (by positivity : 0 < 2 ^ 144)
      rw [mul_comm] at hd; omega
    have hR : (n : ℝ) ≤ (((n >>> 144 : ℕ) : ℝ) + 1) * (2 : ℝ) ^ 144 := by exact_mod_cast h1
    have h192 : ((2 ^ 192 : ℕ) : ℝ) = (2 : ℝ) ^ 48 * (2 : ℝ) ^ 144 := by norm_num
    rw [h192, div_le_div_iff₀ (by positivity) (by positivity)]
    norm_num at hR ⊢
    linarith only [hR]
  exact ⟨hg48_lo, hg48_hi⟩

theorem site_y_g_bracket (verified : Verified) (j : Fin (72 * 608)) :
    let k := j.val + 1
    let yDn := (k * SC64) / 608
    let yUp := (k * SC64 + 607) / 608
    let g48 := (evalG192 k) >>> 144
    let gDn := if k ≤ 38912 then (g48 - 1) <<< 16 else 0
    let gUp := if k ≤ 38912 then (g48 + 2) <<< 16 else 60 * SC64
    large.siteAt j = (k : ℝ) / 608 ∧
    val64 yDn ≤ large.siteAt j ∧ large.siteAt j ≤ val64 yUp ∧
    val64 gDn ≤ large.g j ∧ large.g j ≤ val64 gUp := by
  intro k yDn yUp g48 gDn gUp
  have hy_eq : large.siteAt j = (k : ℝ) / 608 := by unfold Model.siteAt site large k; push_cast; ring_nf
  have hk2 : k ≤ 43776 := j.isLt
  have hsc : (0 : ℝ) < (SC64 : ℝ) := by norm_num [SC64]
  have hyDn : val64 yDn ≤ (k : ℝ) / 608 := by
    unfold val64 yDn
    have hnat : ((k * SC64) / 608) * 608 ≤ k * SC64 := Nat.div_mul_le_self _ _
    have hR : (((k * SC64) / 608 : ℕ) : ℝ) * 608 ≤ (k : ℝ) * (SC64 : ℝ) := by exact_mod_cast hnat
    rw [div_le_div_iff₀ hsc (by norm_num)]; linarith
  have hyUp : (k : ℝ) / 608 ≤ val64 yUp := by
    unfold val64 yUp
    have hnat : k * SC64 ≤ ((k * SC64 + 607) / 608) * 608 := by
      have hd := Nat.div_add_mod (k * SC64 + 607) 608
      have hm := Nat.mod_lt (k * SC64 + 607) (by norm_num : 0 < 608)
      rw [mul_comm] at hd; omega
    have hR : (k : ℝ) * (SC64 : ℝ) ≤ (((k * SC64 + 607) / 608 : ℕ) : ℝ) * 608 := by exact_mod_cast hnat
    rw [div_le_div_iff₀ (by norm_num) hsc]; linarith
  have hg_eq : large.g j = large.num ((k : ℝ) / 608) / large.den ((k : ℝ) / 608) := by
    unfold Model.g
    rw [hy_eq]
  have hgn := large_g_nonneg j
  refine ⟨hy_eq, hy_eq ▸ hyDn, hy_eq ▸ hyUp, ?_⟩
  unfold gDn gUp
  by_cases hk : k ≤ 38912
  case neg =>
    rw [if_neg hk, if_neg hk, val64_zero]
    rw [show val64 (60 * SC64) = 60 by norm_num [val64, SC64]]
    exact large_g_bounds verified j
  rw [if_pos hk, if_pos hk]
  have hspec : |val192 (evalG192 k) - large.g j| ≤ 1 / (2 : ℝ) ^ 48 := by
    have hb := (evalG192_spec verified k hk2 (x := 9.8) (by
      have : (k : ℝ) ≤ 38912 := by exact_mod_cast hk
      rw [abs_of_pos (by norm_num : (0 : ℝ) < 9.8)]
      linarith)).2.2
    rw [← hg_eq, Real.exp_neg, inv_mul_eq_div] at hb
    have he : Real.exp (9.8 ^ 2 / 2) ≤ 2.72 ^ 49 := by
      have h1 : Real.exp 1 ≤ 2.72 := by have := Real.exp_one_lt_d9; linarith
      calc Real.exp (9.8 ^ 2 / 2) ≤ Real.exp 49 := Real.exp_le_exp.mpr (by norm_num)
        _ = (Real.exp 1) ^ 49 := by rw [← Real.exp_nat_mul]; norm_num
        _ ≤ 2.72 ^ 49 := pow_le_pow_left₀ (Real.exp_pos _).le h1 49
    exact ((div_le_iff₀ (Real.exp_pos _)).mp hb).trans
      ((mul_le_mul_of_nonneg_left he (by norm_num : (0 : ℝ) ≤ 1e-37)).trans (by norm_num))
  obtain ⟨hg48_lo, hg48_hi⟩ := shift48 (evalG192 k)
  change (g48 : ℝ) / (2 : ℝ) ^ 48 ≤ _ at hg48_lo
  change _ ≤ ((g48 : ℝ) + 1) / (2 : ℝ) ^ 48 at hg48_hi
  have herr := abs_le.mp hspec
  have hsh (n : ℕ) : val64 (n <<< 16) = (n : ℝ) / (2 : ℝ) ^ 48 := by
    unfold val64 SC64; rw [Nat.shiftLeft_eq, Nat.cast_mul]; norm_num; ring_nf
  constructor
  · by_cases h0 : g48 = 0
    · simp only [h0, Nat.zero_sub, Nat.zero_shiftLeft, val64_zero]; exact hgn
    · have h1 : 1 ≤ g48 := Nat.pos_of_ne_zero h0
      rw [show val64 ((g48 - 1) <<< 16) = ((g48 - 1 : ℕ) : ℝ) / (2 : ℝ) ^ 48 from hsh (g48 - 1),
          Nat.cast_sub h1, Nat.cast_one, sub_div]
      linarith only [hg48_lo, herr.2]
  · rw [show val64 ((g48 + 2) <<< 16) = ((g48 + 2 : ℕ) : ℝ) / (2 : ℝ) ^ 48 from hsh (g48 + 2)]
    push_cast; rw [add_div]
    have : ((g48 : ℝ) + 1) / (2 : ℝ) ^ 48 + 1 / (2 : ℝ) ^ 48 = (g48 : ℝ) / (2 : ℝ) ^ 48 + 2 / (2 : ℝ) ^ 48 := by ring_nf
    linarith only [hg48_hi, herr.1, this]

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Bracket
