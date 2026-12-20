import Discharge.ValueSecondMatrix.Band6Cert
import Discharge.ValueSecondMatrix.Band7Cert
import Discharge.ValueSecondMatrix.Intervals
import Discharge.ValueSecondMatrix.SiteEval

/-! The same lower integral estimate applies to both exterior pieces.
A phase supplies a tighter lower mass when estimating its own profile. -/

open Set MeasureTheory
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Floors

open Frozen ValueFirstMatrix.NatKernel ValueFirstMatrix.Analytic
open ValueFirstMatrix.SiteEval (natAbsDiff decayShiftDn DEN2000)
open ValueFirstMatrix.Data (OuterPart)
open Data SiteEval Geometry Intervals

private theorem mono {a b : ℕ} (h : a ≤ b) : val64 a ≤ val64 b :=
  div_le_div_of_nonneg_right (Nat.cast_le.mpr h) (Nat.cast_nonneg _)

private theorem diff (a b : ℕ) : val64 (natAbsDiff a b) = |val64 a - val64 b| := by
  unfold natAbsDiff
  split_ifs with h
  · rw [abs_of_nonneg (sub_nonneg.mpr (mono h))]
    simp only [val64, Nat.cast_sub h, sub_div]
  · have h' := (not_le.mp h).le
    rw [abs_of_nonpos (sub_nonpos.mpr (mono h')), neg_sub]
    simp only [val64, Nat.cast_sub h', sub_div]

def distance (yd yu lo hi : ℕ) : ℕ :=
  max (max (natAbsDiff yu lo) (natAbsDiff yd lo))
      (max (natAbsDiff yu hi) (natAbsDiff yd hi))

theorem distance_ge {yd yu lo hi : ℕ} {x y : ℝ}
    (hy1 : val64 yd ≤ y) (hy2 : y ≤ val64 yu) (hx1 : val64 lo ≤ x) (hx2 : x ≤ val64 hi) :
    |y - x| ≤ val64 (distance yd yu lo hi) := by
  have h1 : val64 (natAbsDiff yu lo) ≤ val64 (distance yd yu lo hi) :=
    mono ((le_max_left _ _).trans (le_max_left _ _))
  have h2 : val64 (natAbsDiff yd hi) ≤ val64 (distance yd yu lo hi) :=
    mono ((le_max_right _ _).trans (le_max_right _ _))
  rw [diff] at h1 h2
  rw [abs_le]
  constructor <;> linarith [(abs_le.mp h1).2, (abs_le.mp h2).1]

private theorem decay_le {up shift bk : ℕ} {z : ℝ} (h0 : 0 ≤ z) (hz : z ≤ val64 up) :
    val64 (decayShiftDn up shift bk) ≤
      Real.exp ((bk : ℝ) / 1000 - (shift : ℝ) / 1000 - z ^ 2 / 2) := by
  let num := 1000 * mul64Up up up + 2 * shift * SC64
  let sub := 2 * bk * SC64
  have hz2 : z ^ 2 ≤ val64 (mul64Up up up) := by
    rw [sq]
    exact (mul_le_mul hz hz h0 (val64_nonneg _)).trans (mul64Up_ge _ _)
  have harg : (shift : ℝ) / 1000 + z ^ 2 / 2 - (bk : ℝ) / 1000 ≤
      ((num : ℝ) - sub) / (DEN2000 : ℝ) := by
    unfold num sub DEN2000
    norm_num [val64, SC64] at hz2 ⊢
    linarith
  change val64 (if num ≤ sub then SC64 else decay64Dn (num - sub) DEN2000) ≤ _
  split_ifs with hle
  · rw [val64_one]
    have hs : (num : ℝ) ≤ sub := by exact_mod_cast hle
    have hn : ((num : ℝ) - sub) / (DEN2000 : ℝ) ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hs) (Nat.cast_nonneg _)
    exact Real.one_le_exp (by linarith)
  · refine (decay64Dn_le _ _ (by decide)).trans (Real.exp_le_exp.mpr ?_)
    rw [Nat.cast_sub (not_le.mp hle).le]
    linarith

private theorem weighted_bound {t z b : ℝ} {keep shift bk dp : ℕ}
    (ht : 0 ≤ t) (hz : 0 ≤ z) (hd : z ≤ val64 dp)
    (hm : t * Real.exp (-((shift : ℝ) / 1000)) * val64 keep ≤ b) :
    Real.exp (-((bk : ℝ) / 1000)) *
      (t * val64 keep * (val64 PHI0_DN * val64 (decayShiftDn dp shift bk))) ≤ b * phi z := by
  have he : Real.exp (-((bk : ℝ) / 1000)) *
      Real.exp ((bk : ℝ) / 1000 - (shift : ℝ) / 1000 - z ^ 2 / 2) =
      Real.exp (-((shift : ℝ) / 1000)) * Real.exp (-(z^2/2)) := by
    rw [← Real.exp_add, ← Real.exp_add]
    congr 1
    ring
  have he' : val64 PHI0_DN * val64 (decayShiftDn dp shift bk) ≤
      phi 0 * Real.exp ((bk : ℝ) / 1000 - (shift : ℝ) / 1000 - z ^ 2 / 2) :=
    mul_le_mul PHI0_DN_le (decay_le hz hd) (val64_nonneg _) (phi_pos 0).le
  refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left he'
    (mul_nonneg ht (val64_nonneg keep))) (Real.exp_pos _).le).trans ?_
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right hm (phi_pos z).le)
  rw [phi_exp z]
  linear_combination t * val64 keep * phi 0 * he

noncomputable def phaseWeight (yd yu bk shift keep : ℕ) (op : OuterPart) :=
  val64 keep * val64 PHI0_DN * val64 (decayShiftDn (distance yd yu op.loP op.hiP) shift bk)

theorem floor_bound {a b T st en u y : ℝ} {yd yu shift bk least keep mass lo hi : ℕ}
    {op : OuterPart}
    (hT : 0 < T) (ha : T ≤ a) (hab : a < b) (hu : u ∈ Icc st en)
    (hy1 : val64 yd ≤ y) (hy2 : y ≤ val64 yu)
    (hst : val64 op.loP ≤ st) (hen : en + 25 / (T * 23) ≤ val64 op.hiP)
    (hlo : lo ≤ op.loP) (hhi : op.hiP ≤ hi)
    (hmass : val64 mass ≤ val64 least * val64 keep)
    (t : ℝ) (ht : val64 least ≤ t)
    (hk : t * Real.exp (-((shift : ℝ) / 1000)) * val64 keep ≤
      source.real (Ioo a b) * Real.exp (-((25 / (T * 23)) ^ 2))) :
    ENNReal.ofReal (Real.exp (-((bk : ℝ) / 1000)) *
      max (t * phaseWeight yd yu bk shift keep op) (val64 (lower yd yu bk lo hi mass shift))) ≤
      floorMass (Ioo a b) (fun x v => v ∈ Icc u (u + (x - a) / 23)) y := by
  refine le_trans (ENNReal.ofReal_le_ofReal ?_) (band6_floorMass_ge hT ha hab hu)
  let z := max |y - st| |y - (en + 25 / (T * 23))|
  have hz : 0 ≤ z := (abs_nonneg _).trans (le_max_left _ _)
  have hse : st ≤ en + 25 / (T * 23) := hu.1.trans (hu.2.trans (le_add_of_nonneg_right (by positivity)))
  have hdist {l r : ℕ} (hl : val64 l ≤ st) (hr : en + 25 / (T * 23) ≤ val64 r) :
      z ≤ val64 (distance yd yu l r) :=
    max_le (distance_ge hy1 hy2 hl (hse.trans hr)) (distance_ge hy1 hy2 (hl.trans hse) hr)
  have ht0 := (val64_nonneg least).trans ht
  rw [mul_max_of_nonneg _ _ (Real.exp_pos _).le]
  refine max_le ?_ ?_
  · unfold phaseWeight
    convert weighted_bound (bk := bk) ht0 hz (hdist hst hen) hk using 1
    ring
  · have hwt := hmass.trans (mul_le_mul_of_nonneg_right ht (val64_nonneg keep))
    have hmain := weighted_bound (bk := bk) ht0 hz
      (hdist ((mono hlo).trans hst) (hen.trans (mono hhi))) hk
    refine le_trans (mul_le_mul_of_nonneg_left ?_ (Real.exp_pos _).le) hmain
    exact (mul64Dn_le _ _).trans (mul_le_mul hwt (mul64Dn_le _ _) (val64_nonneg _)
      (mul_nonneg ht0 (val64_nonneg _)))

open Outer6 Band6Cert in
theorem floor6 (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (p : Fin 4)
    (hp : X.outgoing 6 ∈ Icc (outerSt p.val) (outerEn p.val))
    {yd yu bk : ℕ} {y : ℝ} (hy1 : val64 yd ≤ y) (hy2 : y ≤ val64 yu) :
    let op := outerParts.getD p.val ⟨0, 0, []⟩
    let t := source.real (Ioi (X.cuts 5)) * Real.exp 34.5
    let k := phaseWeight yd yu bk 34500 KEEP_DN op
    let l := lower yd yu bk OUTER_ALL_LO_DN OUTER_ALL_HI_UP LEAST_KEEP_SC_DN 34500
    0 ≤ t ∧ t ≤ val64 MOST_T_SC_UP ∧
    ENNReal.ofReal (Real.exp (-((bk : ℝ) / 1000)) * max (t * k) (val64 l)) ≤
      floorMass (part X.cuts large.R 6) (X.box large.R 6) y := by
  intro op t k l
  have ha : X.cuts 5 ∈ Icc (40.36884 : ℝ) 40.37449 := hX.1 5
  have hb : (49.353 : ℝ) ≤ X.cuts 6 := (hX.1 6).1
  have htail := tail_bounds ha hb (by norm_num) most_t_sc_up_ge least_t_sc_dn_le keep_dn_le
  have ht : val64 LEAST_T_SC_DN ≤ t := htail.1
  have hop := outerParts_spec ok stat hX p hp
  refine ⟨(val64_nonneg _).trans ht, htail.2.1, ?_⟩
  refine floor_bound (shift := 34500) (bk := bk) (op := op)
    (by norm_num : (0 : ℝ) < 40.36884) ha.1
    (by linarith [ha.2] : X.cuts 5 < X.cuts 6) hp hy1 hy2
    hop.2.1 hop.2.2.1 hop.2.2.2.1 hop.2.2.2.2.1 band6_misc_bounds.1 t ht ?_
  rw [show ((34500 : ℕ) : ℝ) / 1000 = 34.5 by norm_num]
  exact htail.2.2

open Outer7 Band7Cert in
theorem floor7 (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (p : Fin 24)
    (hp : X.outgoing 7 ∈ Icc (outerSt p.val) (outerEn p.val))
    {yd yu bk : ℕ} {y : ℝ} (hy1 : val64 yd ≤ y) (hy2 : y ≤ val64 yu) :
    let op := outerParts.getD p.val ⟨0, 0, []⟩
    let t := source.real (Ioi (X.cuts 6)) * Real.exp 51.5
    let k := phaseWeight yd yu bk 51500 KEEP_DN op
    let l := lower yd yu bk OUTER_ALL_LO_DN OUTER_ALL_HI_UP LEAST_KEEP_SC_DN 51500
    0 ≤ t ∧ t ≤ val64 MOST_T_SC_UP ∧
    ENNReal.ofReal (Real.exp (-((bk : ℝ) / 1000)) * max (t * k) (val64 l)) ≤
      floorMass (part X.cuts large.R 7) (X.box large.R 7) y := by
  intro op t k l
  have ha : X.cuts 6 ∈ Icc (49.353 : ℝ) 49.534 := hX.1 6
  have hb : (57.55 : ℝ) ≤ 57.55 := le_rfl
  have htail := tail_bounds ha hb (by norm_num) most_t_sc_up_ge least_t_sc_dn_le keep_dn_le
  have ht : val64 LEAST_T_SC_DN ≤ t := htail.1
  have hop := outerParts_spec ok stat hX p hp
  refine ⟨(val64_nonneg _).trans ht, htail.2.1, ?_⟩
  refine floor_bound (shift := 51500) (bk := bk) (op := op)
    (by norm_num : (0 : ℝ) < 49.353) ha.1
    (by linarith [ha.2] : X.cuts 6 < 57.55) hp hy1 hy2
    hop.2.1 hop.2.2.1 hop.2.2.2.1 hop.2.2.2.2.1 band7_misc_bounds.1 t ht ?_
  rw [show ((51500 : ℕ) : ℝ) / 1000 = 51.5 by norm_num]
  exact htail.2.2

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Floors
