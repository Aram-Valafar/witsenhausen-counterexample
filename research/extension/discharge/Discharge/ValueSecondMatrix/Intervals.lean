import Discharge.ValueSecondMatrix.Certificates
import Discharge.ValueFirstMatrix.Band6Cert

/-! The inner quadrature intervals are common to every accepted layout.
The outer quadrature intervals contain every such piece. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Intervals

open Frozen ValueFirstMatrix.NatKernel ValueFirstMatrix.Analytic ValueSecondSheetR
open ValueFirstMatrix.MomentsCore (evalPolySN)
open Data MomentsCore MomentsSound Geometry Certificates
open private wider_v_in vLoE28 vHiE28 from Discharge.ValueSecondMatrix.Geometry
open private Q_pos from Discharge.ValueFirstMatrix.Analytic

set_option maxHeartbeats 1300000

private theorem right_bounds {X : Layout 7} (hX : wider.accepts X) (k : Fin 6) :
    stop X.cuts large.R k.castSucc.castSucc ∈
      Icc ((hiInE28 k : ℝ) / E28N) ((hiOutE28 k : ℝ) / E28N) := by
  have h := wider_v_in hX k
  rw [show vLoE28 k = hiInE28 k by fin_cases k <;> rfl,
      show vHiE28 k = hiOutE28 k by fin_cases k <;> rfl] at h
  rwa [stop, Fin.snoc_castSucc]

private theorem left_bounds {X : Layout 7} (hX : wider.accepts X) (k : Fin 6) :
    start X.cuts k.castSucc.castSucc ∈
      Icc ((loOutE28 k : ℝ) / E28N) ((loInE28 k : ℝ) / E28N) := by
  cases k using Fin.cases with
  | zero => norm_num [start, loOutE28, loInE28]
  | succ j =>
    have h := wider_v_in hX j.castSucc
    rw [show vLoE28 j.castSucc = loOutE28 j.succ by fin_cases j <;> rfl,
        show vHiE28 j.castSucc = loInE28 j.succ by fin_cases j <;> rfl] at h
    rw [show j.succ.castSucc.castSucc = j.castSucc.castSucc.succ by rfl, start, Fin.cons_succ]
    exact h

theorem in_subset_part {X : Layout 7} (hX : wider.accepts X) (k : Fin 6) :
    Ioo ((loInE28 k : ℝ) / E28N) ((hiInE28 k : ℝ) / E28N) ⊆
      part X.cuts large.R k.castSucc.castSucc :=
  Ioo_subset_Ioo (left_bounds hX k).2 (right_bounds hX k).1

theorem part_subset_out {X : Layout 7} (hX : wider.accepts X) (k : Fin 6) :
    part X.cuts large.R k.castSucc.castSucc ⊆
      Ioo ((loOutE28 k : ℝ) / E28N) ((hiOutE28 k : ℝ) / E28N) :=
  Ioo_subset_Ioo (left_bounds hX k).1 (right_bounds hX k).2

theorem loIn_lt_hiIn (bi : Fin 6) :
    ((loInE28 bi : ℝ) / (E28N : ℝ)) < ((hiInE28 bi : ℝ) / (E28N : ℝ)) := by
  fin_cases bi <;> norm_num [loInE28, hiInE28, E28N]

theorem loOut_lt_hiOut (bi : Fin 6) :
    ((loOutE28 bi : ℝ) / (E28N : ℝ)) < ((hiOutE28 bi : ℝ) / (E28N : ℝ)) := by
  fin_cases bi <;> norm_num [loOutE28, hiOutE28, E28N]

theorem out_curve_diff_le_014 (bi : Fin 6) {x : ℝ}
    (hx : x ∈ Icc ((loOutE28 bi : ℝ) / (E28N : ℝ)) ((hiOutE28 bi : ℝ) / (E28N : ℝ))) :
    |large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)| ≤ 14 / 100 := by
  have harg : large.arg bi.castSucc.castSucc x ∈ Icc (-(66 / 64 : ℝ)) (66 / 64) := by
    rw [large_arg_eq]
    fin_cases bi <;> (
      unfold loOutE28 hiOutE28 E28N at hx
      unfold ValueSecondPrice.lRefE28 ValueSecondPrice.rRefE28 E28N
      norm_num at hx ⊢; constructor <;> linarith [hx.1, hx.2])
  exact (large_cheb_props bi.castSucc.castSucc harg).2 bi.isLt |>.2

theorem out_kLo_pos (bi : Fin 6) {x : ℝ}
    (hx : x ∈ Icc ((loOutE28 bi : ℝ) / (E28N : ℝ)) ((hiOutE28 bi : ℝ) / (E28N : ℝ))) :
    0 < evalPolySN (kLoSNData bi) (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) :=
  kLo_pos bi ((out_curve_diff_le_014 bi hx).trans (by norm_num))

theorem source_setIntegral_Ioo_eq {a b : ℝ} (hab : a ≤ b) (f : ℝ → ℝ) :
    (∫ x in Ioo a b, f x ∂source) = ∫ x in a..b, f x * sourcePDF x := by
  haveI : NoAtoms source := noAtoms_gaussianReal (μ := 0) (v := 25) (by norm_num)
  rw [intervalIntegral.integral_of_le hab, ← integral_Ioc_eq_integral_Ioo,
      ← integral_indicator measurableSet_Ioc, ← integral_indicator measurableSet_Ioc]
  unfold source
  rw [integral_gaussianReal_eq_integral_smul (by norm_num : (25 : NNReal) ≠ 0)]
  congr 1; ext x
  by_cases hx : x ∈ Ioc a b
  · simp [Set.indicator, hx, sourcePDF, smul_eq_mul, mul_comm]
  · simp [Set.indicator, hx]

private theorem Q_antitone : Antitone Q := fun a b hab => by
  unfold Q
  exact setIntegral_mono_set phi_integrable.integrableOn
    (ae_of_all _ fun x => (phi_pos x).le) (Eventually.of_forall (Ioi_subset_Ioi hab))


private theorem source_interval {a b : ℝ} (hab : a < b) :
    source.real (Ioo a b) = Q (a / 5) - Q (b / 5) := by
  haveI : NoAtoms source := noAtoms_gaussianReal (μ := 0) (v := 25) (by norm_num)
  have hdisj : Disjoint (Ioo a b) (Ici b) :=
    Set.disjoint_left.mpr fun _ hx hy => not_lt.mpr hy hx.2
  have hclosed : source.real (Ici b) = source.real (Ioi b) := by
    unfold Measure.real
    rw [← measure_congr Ioi_ae_eq_Ici]
  have hadd : source.real (Ioi a) = source.real (Ioo a b) + source.real (Ici b) := by
    rw [← Ioo_union_Ici_eq_Ioi hab, measureReal_union hdisj measurableSet_Ici]
  rw [hclosed, source_Ioi, source_Ioi] at hadd
  exact (eq_sub_iff_add_eq.mpr hadd.symm)

theorem tail_bounds {a b T U E shift : ℝ} {least most keep : ℕ}
    (ha : a ∈ Icc T U) (hb : E ≤ b) (hUE : U < E)
    (hm : Q (T / 5) * Real.exp shift ≤ val64 most)
    (hl : val64 least ≤ Q (U / 5) * Real.exp shift)
    (hk : val64 keep ≤ (1 - Q (E / 5) / Q (U / 5)) * Real.exp (-((25 / (T * 23)) ^ 2))) :
    let mass := source.real (Ioi a) * Real.exp shift
    val64 least ≤ mass ∧ mass ≤ val64 most ∧
    mass * Real.exp (-shift) * val64 keep ≤
      source.real (Ioo a b) * Real.exp (-((25 / (T * 23)) ^ 2)) := by
  dsimp only
  rw [source_Ioi, source_interval ((ha.2.trans_lt hUE).trans_le hb)]
  have lo : Q (U / 5) ≤ Q (a / 5) := Q_antitone (by linarith [ha.2])
  have hi : Q (a / 5) ≤ Q (T / 5) := Q_antitone (by linarith [ha.1])
  have end_le : Q (b / 5) ≤ Q (E / 5) := Q_antitone (by linarith)
  refine ⟨hl.trans (mul_le_mul_of_nonneg_right lo (Real.exp_pos _).le),
    (mul_le_mul_of_nonneg_right hi (Real.exp_pos _).le).trans hm, ?_⟩
  have hrat : Q (b / 5) / Q (a / 5) ≤ Q (E / 5) / Q (U / 5) :=
    (div_le_div_of_nonneg_right end_le (Q_pos _).le).trans
      (div_le_div_of_nonneg_left (Q_pos _).le (Q_pos _) lo)
  have hsub : Q (a / 5) * (1 - Q (E / 5) / Q (U / 5)) ≤ Q (a / 5) - Q (b / 5) := by
    refine (mul_le_mul_of_nonneg_left (sub_le_sub_left hrat 1) (Q_pos _).le).trans_eq ?_
    field_simp [(Q_pos (a / 5)).ne']
  rw [mul_assoc (Q _) (Real.exp shift), ← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one]
  refine (mul_le_mul_of_nonneg_left hk (Q_pos _).le).trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right hsub (Real.exp_pos _).le

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Intervals
