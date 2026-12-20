import Discharge.ValueSecondMatrix.MomentsSound

/-! Uniform derivative bounds for all eight curves and the displacement of each
interior curve from its reference profile on the accepted layout. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Geometry

open Witsenhausen.Anchor Witsenhausen.Anchor.Frozen Witsenhausen.Anchor.Discharge
open CalLinksKernel CalLinksBands ValueSecondWitness ValueSecondSheetR ValueSecondPrice
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel ValueFirstMatrix.Analytic
open ValueSecondMatrix.Data ValueSecondMatrix.MomentsCore ValueSecondMatrix.MomentsSound

set_option maxHeartbeats 3500000
set_option maxRecDepth 2400

theorem PHI0_DN_le : val64 PHI0_DN ≤ phi 0 := by
  have h := (abs_le.mp ScalarIntegrals.Fixed.Pi.density).2
  unfold val64 PHI0_DN SC64
  have hc : (ScalarIntegrals.Fixed.Pi.constant : ℝ) =
      398942280401432677939946059934381868475858631164934657665925829670657925899301838501252333 := by
    norm_num [ScalarIntegrals.Fixed.Pi.constant]
  rw [hc] at h; linarith

theorem PHI0_UP_ge : phi 0 ≤ val64 PHI0_UP := by
  have h := (abs_le.mp ScalarIntegrals.Fixed.Pi.density).1
  unfold val64 PHI0_UP SC64
  have hc : (ScalarIntegrals.Fixed.Pi.constant : ℝ) =
      398942280401432677939946059934381868475858631164934657665925829670657925899301838501252333 := by
    norm_num [ScalarIntegrals.Fixed.Pi.constant]
  rw [hc] at h; linarith

theorem c0_bounds (i : Fin 8) :
    val64 (c0Dn i.val) ≤ large.coeff i (0 : Fin 26) ∧
    large.coeff i (0 : Fin 26) ≤ val64 (c0Up i.val) := by
  rw [large_coeff_eq_e28]
  fin_cases i <;>
    (unfold val64 c0Dn c0Up SC64 E28N; norm_num [coefficients, Matrix.cons_val])

def largeCoeffIv (i : Fin 8) : Fin 26 → Iv := fun j =>
  intDiv28Iv (coefficients i j)

theorem largeCoeffIv_sound (i : Fin 8) (j : Fin 26) :
    (largeCoeffIv i j).Has (large.coeff i j) := by
  rw [large_coeff_eq_e28, show (E28N : ℝ) = (10 : ℝ) ^ 28 by norm_num [E28N] ]
  exact intDiv28Iv_sound (coefficients i j)

def maxDwDNum : Fin 6 → ℕ
  | ⟨0, _⟩ => 118 | ⟨1, _⟩ => 119 | ⟨2, _⟩ => 121
  | ⟨3, _⟩ => 125 | ⟨4, _⟩ => 131 | ⟨5, _⟩ => 138

private def subGrid8 : List (SN × SN) :=
  let h := (66 * S) / 256
  [(SN.negOf (4 * h), SN.negOf (3 * h)),
   (SN.negOf (3 * h), SN.negOf (2 * h)),
   (SN.negOf (2 * h), SN.negOf h),
   (SN.negOf h, SN.zero),
   (SN.zero, SN.pos h),
   (SN.pos h, SN.pos (2 * h)),
   (SN.pos (2 * h), SN.pos (3 * h)),
   (SN.pos (3 * h), SN.pos (4 * h))]

private def checkCurveBands : Bool :=
  (List.finRange 8).all fun i =>
    let cAll := largeCoeffIv i
    subGrid8.all fun (w0, w1) =>
      let j2 := chebEvalJet2 26 cAll (Jet2.var ⟨w0, w1⟩)
      let posD1 := !j2.d1.lo.neg && Nat.blt 0 j2.d1.lo.mag
      if hi : i.val < 6 then
        let k : Fin 6 := ⟨i.val, hi⟩
        let d1Max := (maxDwDNum k * S) / 1000
        let d1Ok := !j2.d1.hi.neg && j2.d1.hi.mag ≤ d1Max
        let cZ := cZeroIv k
        let j2z := chebEvalJet2 26 cZ (Jet2.var ⟨w0, w1⟩)
        let dMax := (14 * S) / 100
        let dOk := j2z.v.maxAbs ≤ dMax
        posD1 && d1Ok && dOk
      else posD1

set_option maxHeartbeats 2000000 in
private theorem checkCurveBands_ok : checkCurveBands = true := by decide +kernel

private theorem subGrid8_cover {w : ℝ} (hw : w ∈ Icc (-(66 / 64 : ℝ)) (66 / 64)) :
    ∃ p ∈ subGrid8, w ∈ Icc p.1.toReal p.2.toReal := by
  have hh : ((66 * S / 256 : ℕ) : ℝ) / (S : ℝ) = 66 / 256 := by unfold S; norm_num
  rcases le_total w 0 with hneg | hpos
  · rcases le_total w (-(132 / 256 : ℝ)) with h2 | h2
    · rcases le_total w (-(198 / 256 : ℝ)) with h3 | h3
      · refine ⟨(SN.negOf (4 * ((66 * S) / 256)), SN.negOf (3 * ((66 * S) / 256))), by simp [subGrid8], ?_⟩
        simp only [SN.toReal_negOf, Nat.cast_mul, mul_div_assoc, hh]; constructor <;> linarith [hw.1]
      · refine ⟨(SN.negOf (3 * ((66 * S) / 256)), SN.negOf (2 * ((66 * S) / 256))), by simp [subGrid8], ?_⟩
        simp only [SN.toReal_negOf, Nat.cast_mul, mul_div_assoc, hh]; constructor <;> linarith
    · rcases le_total w (-(66 / 256 : ℝ)) with h3 | h3
      · refine ⟨(SN.negOf (2 * ((66 * S) / 256)), SN.negOf ((66 * S) / 256)), by simp [subGrid8], ?_⟩
        simp only [SN.toReal_negOf, Nat.cast_mul, mul_div_assoc, hh]; constructor <;> linarith
      · refine ⟨(SN.negOf ((66 * S) / 256), SN.zero), by simp [subGrid8], ?_⟩
        simp only [SN.toReal_negOf, SN.toReal_zero, hh]; constructor <;> linarith
  · rcases le_total w (132 / 256 : ℝ) with h2 | h2
    · rcases le_total w (66 / 256 : ℝ) with h3 | h3
      · refine ⟨(SN.zero, SN.pos ((66 * S) / 256)), by simp [subGrid8], ?_⟩
        simp only [SN.toReal_zero, SN.toReal_pos, hh]; constructor <;> linarith
      · refine ⟨(SN.pos ((66 * S) / 256), SN.pos (2 * ((66 * S) / 256))), by simp [subGrid8], ?_⟩
        simp only [SN.toReal_pos, Nat.cast_mul, mul_div_assoc, hh]; constructor <;> linarith
    · rcases le_total w (198 / 256 : ℝ) with h3 | h3
      · refine ⟨(SN.pos (2 * ((66 * S) / 256)), SN.pos (3 * ((66 * S) / 256))), by simp [subGrid8], ?_⟩
        simp only [SN.toReal_pos, Nat.cast_mul, mul_div_assoc, hh]; constructor <;> linarith
      · refine ⟨(SN.pos (3 * ((66 * S) / 256)), SN.pos (4 * ((66 * S) / 256))), by simp [subGrid8], ?_⟩
        simp only [SN.toReal_pos, Nat.cast_mul, mul_div_assoc, hh]; constructor <;> linarith [hw.2]

theorem large_cheb_props (i : Fin 8) {w : ℝ} (hw : w ∈ Icc (-(66 / 64 : ℝ)) (66 / 64)) :
    0 < deriv (fun u => ∑ j : Fin 26, large.coeff i j * Reference.mode u j.val) w ∧
    (∀ (hi : i.val < 6),
      deriv (fun u => ∑ j : Fin 26, large.coeff i j * Reference.mode u j.val) w ≤
        (maxDwDNum ⟨i.val, hi⟩ : ℝ) / 1000 ∧
      |(∑ j : Fin 26, large.coeff i j * Reference.mode w j.val) - large.coeff i (0 : Fin 26)| ≤ 14 / 100) := by
  obtain ⟨⟨w0, w1⟩, hmem, hwI⟩ := subGrid8_cover hw
  have hall := (List.all_eq_true.mp ((List.all_eq_true.mp checkCurveBands_ok) i (List.mem_finRange i)))
    (w0, w1) hmem
  dsimp only at hall
  have hj2 := chebEvalJet2_sound (N := 26) (by decide) (largeCoeffIv_sound i)
    (s0 := w0.toReal) (s1 := w1.toReal) (sIv := ⟨w0, w1⟩) (fun s hs => hs)
  have hd1_has := hj2.2.2.2.1 w hwI
  constructor
  · have hpos : (!((chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.lo.neg) &&
        Nat.blt 0 (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.lo.mag) = true := by
      split_ifs at hall with hi
      · exact (Bool.and_eq_true _ _ |>.mp ((Bool.and_eq_true _ _ |>.mp hall).1)).1
      · exact hall
    have hneg : (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.lo.neg = false := by
      revert hpos; cases (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.lo.neg <;> simp
    have hmag : 0 < (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.lo.mag := by
      have : Nat.blt 0 (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.lo.mag = true := by
        revert hpos; cases (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.lo.neg <;> simp_all
      exact Nat.blt_eq.mp this
    have hlo_pos : 0 < (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.lo.toReal := by
      simp only [SN.toReal, hneg, Bool.false_eq_true, ↓reduceIte]
      exact div_pos (Nat.cast_pos.mpr hmag) S_pos
    exact lt_of_lt_of_le hlo_pos hd1_has.1
  · intro hi
    simp only [hi, ↓reduceDIte, Bool.and_eq_true] at hall
    set k : Fin 6 := ⟨i.val, hi⟩
    have hd1_ok := hall.1.2
    have hd_ok := hall.2
    constructor
    · have hhi_neg : (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.hi.neg = false := by
        revert hd1_ok; cases (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.hi.neg <;> simp
      have hhi_le : (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.hi.mag ≤ (maxDwDNum k * S) / 1000 :=
        decide_eq_true_eq.mp hd1_ok.2
      have hhi_real : (chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.hi.toReal ≤ (maxDwDNum k : ℝ) / 1000 := by
        simp only [SN.toReal, hhi_neg, Bool.false_eq_true, ↓reduceIte]
        have hnat : ((chebEvalJet2 26 (largeCoeffIv i) (Jet2.var ⟨w0, w1⟩)).d1.hi.mag : ℝ) ≤
            ((maxDwDNum k * S / 1000 : ℕ) : ℝ) := by exact_mod_cast hhi_le
        have hdiv : (((maxDwDNum k * S) / 1000 : ℕ) : ℝ) ≤ (maxDwDNum k : ℝ) * (S : ℝ) / 1000 := by
          have : 1000 * ((maxDwDNum k * S) / 1000) ≤ maxDwDNum k * S := Nat.mul_div_le _ _
          have hr : (1000 : ℝ) * (((maxDwDNum k * S) / 1000 : ℕ) : ℝ) ≤ (maxDwDNum k : ℝ) * (S : ℝ) := by exact_mod_cast this
          linarith
        rw [div_le_div_iff₀ S_pos (by norm_num)]
        nlinarith [S_pos]
      exact hd1_has.2.trans hhi_real
    · have hcZ : ∀ j : Fin 26, (cZeroIv k j).Has (if j.val = 0 then (0 : ℝ) else large.coeff i j) := fun j => by
        unfold cZeroIv; split_ifs with hj
        · exact Iv.Has.zero
        · rw [large_coeff_eq_e28, show (E28N : ℝ) = (10 : ℝ) ^ 28 by norm_num [E28N] ]
          exact intDiv28Iv_sound (coefficients k.castSucc.castSucc j)
      have hj2z := chebEvalJet2_sound (N := 26) (by decide) hcZ
        (s0 := w0.toReal) (s1 := w1.toReal) (sIv := ⟨w0, w1⟩) (fun s hs => hs)
      have hv_has := hj2z.2.2.1 w hwI
      dsimp only at hv_has
      have hsum_eq : (∑ j : Fin 26, (if j.val = 0 then (0 : ℝ) else large.coeff i j) * Reference.mode w j.val) =
          (∑ j : Fin 26, large.coeff i j * Reference.mode w j.val) - large.coeff i (0 : Fin 26) := by
        rw [Fin.sum_univ_succ]; conv_rhs => rw [Fin.sum_univ_succ]
        simp only [Fin.val_zero, ↓reduceIte, zero_add, Fin.val_succ, Nat.succ_ne_zero,
          Reference.mode, mul_one]; ring
      rw [hsum_eq] at hv_has
      have habs := hv_has.abs_le_maxAbs
      have hle_nat : (chebEvalJet2 26 (cZeroIv k) (Jet2.var ⟨w0, w1⟩)).v.maxAbs ≤ (14 * S) / 100 :=
        decide_eq_true_eq.mp hd_ok
      have hle_r : ((chebEvalJet2 26 (cZeroIv k) (Jet2.var ⟨w0, w1⟩)).v.maxAbs : ℝ) / (S : ℝ) ≤ 14 / 100 := by
        have h1 : (((14 * S) / 100 : ℕ) : ℝ) ≤ 14 * (S : ℝ) / 100 := by
          have : 100 * ((14 * S) / 100) ≤ 14 * S := Nat.mul_div_le _ _
          have hr : (100 : ℝ) * (((14 * S) / 100 : ℕ) : ℝ) ≤ 14 * (S : ℝ) := by exact_mod_cast this
          linarith
        have h2 : ((chebEvalJet2 26 (cZeroIv k) (Jet2.var ⟨w0, w1⟩)).v.maxAbs : ℝ) ≤ (((14 * S) / 100 : ℕ) : ℝ) := by
          exact_mod_cast hle_nat
        rw [div_le_div_iff₀ S_pos (by norm_num)]; linarith only [h1, h2]
      exact habs.trans hle_r

theorem large_curve_strictMono_band (i : Fin 8) :
    StrictMonoOn (large.curve i) (Icc ((bandLE28 i : ℝ) / (E28N : ℝ)) ((bandRE28 i : ℝ) / (E28N : ℝ))) := by
  have harg_in : ∀ x ∈ Icc ((bandLE28 i : ℝ) / (E28N : ℝ)) ((bandRE28 i : ℝ) / (E28N : ℝ)),
      large.arg i x ∈ Icc (-(66 / 64 : ℝ)) (66 / 64) := by
    intro x hx
    rw [large_arg_eq]
    fin_cases i <;> (
      unfold bandLE28 bandRE28 at hx
      unfold ValueSecondPrice.lRefE28 ValueSecondPrice.rRefE28
      unfold E28N at hx ⊢
      norm_num at hx ⊢
      constructor <;> linarith [hx.1, hx.2])
  have hden_pos : (0 : ℝ) < ((ValueSecondPrice.rRefE28 i : ℝ) - (ValueSecondPrice.lRefE28 i : ℝ)) / (E28N : ℝ) := by
    fin_cases i <;> norm_num [ValueSecondPrice.lRefE28, ValueSecondPrice.rRefE28, E28N]
  have hderiv_pos : ∀ x ∈ Icc ((bandLE28 i : ℝ) / (E28N : ℝ)) ((bandRE28 i : ℝ) / (E28N : ℝ)),
      0 < deriv (large.curve i) x := by
    intro x hx
    set g : ℝ → ℝ := fun u => ∑ j : Fin 26, large.coeff i j * Reference.mode u j.val
    have hcomp : large.curve i = g ∘ large.arg i := funext fun t => rfl
    have hg_diff : DifferentiableAt ℝ g (large.arg i x) := by
      unfold g
      exact DifferentiableAt.fun_sum fun j _ =>
        ((Cal.mode_smooth j.val).differentiable le_rfl (large.arg i x)).const_mul _
    have ha_deriv : HasDerivAt (large.arg i)
        (2 / (((ValueSecondPrice.rRefE28 i : ℝ) - (ValueSecondPrice.lRefE28 i : ℝ)) / (E28N : ℝ))) x := by
      have heq : large.arg i = fun t =>
          2 * (t - (ValueSecondPrice.lRefE28 i : ℝ) / (E28N : ℝ)) /
            (((ValueSecondPrice.rRefE28 i : ℝ) - (ValueSecondPrice.lRefE28 i : ℝ)) / (E28N : ℝ)) - 1 :=
        funext (large_arg_eq i)
      rw [heq]
      have h1 := (((hasDerivAt_id x).sub_const ((ValueSecondPrice.lRefE28 i : ℝ) / (E28N : ℝ))).const_mul 2).div_const
          (((ValueSecondPrice.rRefE28 i : ℝ) - (ValueSecondPrice.lRefE28 i : ℝ)) / (E28N : ℝ)) |>.sub_const 1
      exact h1.congr_deriv (by ring)
    have hd := (hg_diff.hasDerivAt.comp x ha_deriv).deriv
    rw [← hcomp] at hd; rw [hd]
    exact mul_pos (large_cheb_props i (harg_in x hx)).1 (div_pos (by norm_num) hden_pos)
  exact strictMonoOn_of_deriv_pos (convex_Icc _ _)
    (fun x _ => (large.cont i).continuousAt.continuousWithinAt)
    fun x hx => hderiv_pos x (interior_subset hx)

private def refCoeff (k : Fin 6) (j : Fin 26) : ℤ :=
  if h : j.val < 16 then
    let c := Reference.curves k ⟨j.val, h⟩
    (c 0 - c 2 + c 4) * 10 ^ 13
  else 0

private def refCurveDiffSum (k : Fin 6) : ℕ :=
  ((List.finRange 26).map fun j =>
    (refCoeff k j - coefficients k.castSucc.castSucc j).natAbs).sum

private theorem ref_signal_eq (k : Fin 6) (z w : ℝ)
    (hw : w = 2 * (z - Reference.prev k 0) / (Reference.cut k 0 - Reference.prev k 0) - 1) :
    Reference.signal k 0 z =
      ∑ j : Fin 26, (refCoeff k j : ℝ) / (E28N : ℝ) * Reference.mode w j.val := by
  let e : Fin 16 → Fin 26 := fun j => ⟨j.val, by omega⟩
  have he : Function.Injective e := fun _ _ h => Fin.ext (congrArg (fun y : Fin 26 => y.val) h)
  change (∑ j : Fin 16, Reference.phasePoly (Reference.curves k j) 0 *
      Reference.mode (2 * (z - Reference.prev k 0) /
        (Reference.cut k 0 - Reference.prev k 0) - 1) j.val) = _
  rw [← hw]
  refine Fintype.sum_of_injective e he _ _ ?_ ?_
  · intro j hj
    have ht : ¬ j.val < 16 := fun h => hj ⟨⟨j.val, h⟩, rfl⟩
    simp [refCoeff, ht]
  · intro j
    have hp : refCoeff k (e j) =
        (Reference.curves k j 0 - Reference.curves k j 2 + Reference.curves k j 4) * 10 ^ 13 := by
      simp [refCoeff, e]
    rw [hp]
    simp only [e, Reference.phasePoly, E28N]
    push_cast
    ring

private def prevE28Ref : Fin 6 → ℤ
  | ⟨0, _⟩ => -32946246235182830000000000000 | ⟨1, _⟩ => 32946246235182830000000000000 | ⟨2, _⟩ => 99636103054499270000000000000
  | ⟨3, _⟩ => 168723171208056440000000000000 | ⟨4, _⟩ => 241688412390962520000000000000 | ⟨5, _⟩ => 319720971922356280000000000000

private def baseE28Ref : Fin 6 → ℤ
  | ⟨0, _⟩ => 32946246235182830000000000000 | ⟨1, _⟩ => 99636103054499270000000000000 | ⟨2, _⟩ => 168723171208056440000000000000
  | ⟨3, _⟩ => 241688412390962520000000000000 | ⟨4, _⟩ => 319720971922356280000000000000 | ⟨5, _⟩ => 403750000000000000000000000000

private def profRadE9 : Fin 6 → ℕ
  | ⟨0, _⟩ => 100 | ⟨1, _⟩ => 100 | ⟨2, _⟩ => 100 | ⟨3, _⟩ => 100 | ⟨4, _⟩ => 2000 | ⟨5, _⟩ => 3400000

private def aLoE28 : Fin 6 → ℤ
  | ⟨0, _⟩ => -(32946246235182830000000000000 + 1000000000000000000000)
  | ⟨1, _⟩ => 32946246235182830000000000000 - 1000000000000000000000
  | ⟨2, _⟩ => 99636103054499270000000000000 - 1000000000000000000000
  | ⟨3, _⟩ => 168723171208056440000000000000 - 1000000000000000000000
  | ⟨4, _⟩ => 241688412390962520000000000000 - 1000000000000000000000
  | ⟨5, _⟩ => 319720971922356280000000000000 - 400000000000000000000000

private def aHiE28 : Fin 6 → ℤ
  | ⟨0, _⟩ => -(32946246235182830000000000000 - 1000000000000000000000)
  | ⟨1, _⟩ => 32946246235182830000000000000 + 1000000000000000000000
  | ⟨2, _⟩ => 99636103054499270000000000000 + 1000000000000000000000
  | ⟨3, _⟩ => 168723171208056440000000000000 + 1000000000000000000000
  | ⟨4, _⟩ => 241688412390962520000000000000 + 1000000000000000000000
  | ⟨5, _⟩ => 319720971922356280000000000000 + 400000000000000000000000

private def vLoE28 : Fin 6 → ℤ
  | ⟨0, _⟩ => 32946246235182830000000000000 - 1000000000000000000000
  | ⟨1, _⟩ => 99636103054499270000000000000 - 1000000000000000000000
  | ⟨2, _⟩ => 168723171208056440000000000000 - 1000000000000000000000
  | ⟨3, _⟩ => 241688412390962520000000000000 - 1000000000000000000000
  | ⟨4, _⟩ => 319720971922356280000000000000 - 400000000000000000000000
  | ⟨5, _⟩ => 403688400000000000000000000000

private def vHiE28 : Fin 6 → ℤ
  | ⟨0, _⟩ => 32946246235182830000000000000 + 1000000000000000000000
  | ⟨1, _⟩ => 99636103054499270000000000000 + 1000000000000000000000
  | ⟨2, _⟩ => 168723171208056440000000000000 + 1000000000000000000000
  | ⟨3, _⟩ => 241688412390962520000000000000 + 1000000000000000000000
  | ⟨4, _⟩ => 319720971922356280000000000000 + 400000000000000000000000
  | ⟨5, _⟩ => 403744900000000000000000000000

private def maxErrE28 (k : Fin 6) : ℕ :=
  let lR := ValueSecondPrice.lRefE28 k.castSucc.castSucc
  let rR := ValueSecondPrice.rRefE28 k.castSucc.castSucc
  let pE := prevE28Ref k; let bE := baseE28Ref k
  let eA := max (aLoE28 k - lR).natAbs (aHiE28 k - lR).natAbs
  let eV := max (vLoE28 k - rR).natAbs (vHiE28 k - rR).natAbs
  let eW := max (pE - lR).natAbs (bE - rR).natAbs + max (aLoE28 k - pE).natAbs (aHiE28 k - pE).natAbs
  max eA (max eV eW)

private def checkBoxRadCert : Bool :=
  (List.finRange 6).all fun k =>
    let lR := ValueSecondPrice.lRefE28 k.castSucc.castSucc
    let rR := ValueSecondPrice.rRefE28 k.castSucc.castSucc
    let den : ℕ := (rR - lR).natAbs
    let lhs : ℕ := (profRadE9 k * 10 ^ 22 * den + refCurveDiffSum k * 1000 * den +
                    maxDwDNum k * (2 * maxErrE28 k) * 10 ^ 28) * SC64
    let rhs : ℕ := radUp k.val * (10 ^ 31 * den)
    decide (lhs ≤ rhs)

private theorem checkBoxRadCert_ok : checkBoxRadCert = true := by decide +kernel

private theorem prev_eq_e28 (k : Fin 6) : Reference.prev k 0 = (prevE28Ref k : ℝ) / (E28N : ℝ) := by
  fin_cases k <;> simp [Reference.prev, Reference.cut_zero, Reference.base, prevE28Ref, E28N] <;> norm_num

private theorem base_eq_e28 (k : Fin 6) : Reference.base k = (baseE28Ref k : ℝ) / (E28N : ℝ) := by
  fin_cases k <;> simp [Reference.base, baseE28Ref, E28N] <;> norm_num

private theorem abs_sub_le_max_e28 {t : ℝ} {lo hi c : ℤ}
    (hlo : (lo : ℝ) / (E28N : ℝ) ≤ t) (hhi : t ≤ (hi : ℝ) / (E28N : ℝ)) :
    |t - (c : ℝ) / (E28N : ℝ)| ≤ ((max (lo - c).natAbs (hi - c).natAbs : ℕ) : ℝ) / (E28N : ℝ) := by
  have hE : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
  have h1 : |(lo : ℝ) - (c : ℝ)| ≤ ((max (lo - c).natAbs (hi - c).natAbs : ℕ) : ℝ) := by
    rw [← Int.cast_sub, ← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]
    exact_mod_cast le_max_left (lo - c).natAbs (hi - c).natAbs
  have h2 : |(hi : ℝ) - (c : ℝ)| ≤ ((max (lo - c).natAbs (hi - c).natAbs : ℕ) : ℝ) := by
    rw [← Int.cast_sub, ← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]
    exact_mod_cast le_max_right (lo - c).natAbs (hi - c).natAbs
  rw [abs_le] at h1 h2 ⊢
  constructor
  · have := div_le_div_of_nonneg_right h1.1 hE.le
    rw [neg_div, sub_div] at this; linarith
  · have := div_le_div_of_nonneg_right h2.2 hE.le
    rw [sub_div] at this; linarith

private theorem abs_convex_le {θ u v M : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ 1) (hu : |u| ≤ M) (hv : |v| ≤ M) :
    |(1 - θ) * u + θ * v| ≤ M := by
  calc |(1 - θ) * u + θ * v|
      ≤ |(1 - θ) * u| + |θ * v| := abs_add_le _ _
    _ = (1 - θ) * |u| + θ * |v| := by rw [abs_mul, abs_mul, abs_of_nonneg (by linarith), abs_of_nonneg h0]
    _ ≤ (1 - θ) * M + θ * M := add_le_add (mul_le_mul_of_nonneg_left hu (by linarith)) (mul_le_mul_of_nonneg_left hv h0)
    _ = M := by ring

private theorem profileRadius_le_e9 (k : Fin 6) (z : ℝ) :
    profileRadius k z ≤ (profRadE9 k : ℝ) / 10 ^ 9 := by
  rcases k with ⟨kv, hkv⟩; interval_cases kv <;>
    (simp only [profileRadius, profRadE9, Fin.lt_def, Fin.ext_iff]; norm_num; try (split_ifs <;> norm_num))

private theorem wider_a_in {X : Layout 7} (hX : wider.accepts X) (k : Fin 6) :
    (if k.val = 0 then -X.cuts 0 else X.cuts ⟨k.val - 1, by omega⟩) ∈
      Icc ((aLoE28 k : ℝ) / (E28N : ℝ)) ((aHiE28 k : ℝ) / (E28N : ℝ)) := by
  rcases k with ⟨kv, hkv⟩; interval_cases kv
  · have hc : X.cuts 0 ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
    simp only [↓reduceIte, aLoE28, aHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts 0 ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
    simp only [Nat.one_ne_zero, ↓reduceIte, aLoE28, aHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts 1 ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
    simp only [OfNat.ofNat_ne_zero, ↓reduceIte, aLoE28, aHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts ⟨2, by omega⟩ ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
    simp only [OfNat.ofNat_ne_zero, ↓reduceIte, aLoE28, aHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts ⟨3, by omega⟩ ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
    simp only [OfNat.ofNat_ne_zero, ↓reduceIte, aLoE28, aHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts ⟨4, by omega⟩ ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
    simp only [OfNat.ofNat_ne_zero, ↓reduceIte, aLoE28, aHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]

private theorem wider_v_in {X : Layout 7} (hX : wider.accepts X) (k : Fin 6) :
    X.cuts k.castSucc ∈ Icc ((vLoE28 k : ℝ) / (E28N : ℝ)) ((vHiE28 k : ℝ) / (E28N : ℝ)) := by
  rcases k with ⟨kv, hkv⟩; interval_cases kv
  · have hc : X.cuts ⟨0, by omega⟩ ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
    simp only [vLoE28, vHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts ⟨1, by omega⟩ ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
    simp only [vLoE28, vHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts ⟨2, by omega⟩ ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
    simp only [vLoE28, vHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts ⟨3, by omega⟩ ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
    simp only [vLoE28, vHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts ⟨4, by omega⟩ ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
    simp only [vLoE28, vHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]
  · have hc : X.cuts ⟨5, by omega⟩ ∈ Icc (40.36884 : ℝ) 40.37449 := hX.1 5
    simp only [vLoE28, vHiE28, E28N]; norm_num at hc ⊢; constructor <;> linarith [hc.1, hc.2]

private theorem mode_cos (θ : ℝ) : ∀ n : ℕ, Reference.mode (Real.cos θ) n = Real.cos (n * θ)
  | 0 => by simp [Reference.mode]
  | 1 => by simp [Reference.mode]
  | n + 2 => by
    simp only [Reference.mode, mode_cos θ (n + 1), mode_cos θ n]
    have h1 := Real.cos_add ((n + 1 : ℕ) * θ) θ
    have h2 := Real.cos_sub ((n + 1 : ℕ) * θ) θ
    have ha : ((n + 1 : ℕ) : ℝ) * θ + θ = ((n + 2 : ℕ) : ℝ) * θ := by push_cast; ring
    have hs : ((n + 1 : ℕ) : ℝ) * θ - θ = (n : ℝ) * θ := by push_cast; ring
    rw [ha] at h1; rw [hs] at h2; linarith

private theorem abs_mode_le (n : ℕ) {w : ℝ} (hw : |w| ≤ 1) : |Reference.mode w n| ≤ 1 := by
  have hcos : Real.cos (Real.arccos w) = w := Real.cos_arccos (abs_le.mp hw).1 (abs_le.mp hw).2
  rw [← hcos, mode_cos]; exact Real.abs_cos_le_one _

private theorem wider_span {k : Fin 6} {a v : ℝ}
    (ha : a ∈ Icc ((aLoE28 k : ℝ) / (E28N : ℝ)) ((aHiE28 k : ℝ) / (E28N : ℝ)))
    (hv : v ∈ Icc ((vLoE28 k : ℝ) / (E28N : ℝ)) ((vHiE28 k : ℝ) / (E28N : ℝ))) :
    a < v ∧ Reference.base k - Reference.prev k 0 - 1 < v - a ∧
      (1 : ℝ) ≤ Reference.base k - Reference.prev k 0 := by
  rw [prev_eq_e28, base_eq_e28]
  rcases k with ⟨kv, hkv⟩; interval_cases kv <;> (
    unfold prevE28Ref baseE28Ref E28N
    unfold aLoE28 aHiE28 E28N at ha
    unfold vLoE28 vHiE28 E28N at hv
    norm_num at ha hv ⊢
    exact ⟨by linarith [ha.2, hv.1], by linarith [ha.2, hv.1]⟩)

set_option maxHeartbeats 2000000 in
theorem box_curve_diff_le {X : Layout 7} (hX : wider.accepts X) (k : Fin 6) {x u : ℝ}
    (hx : x ∈ part X.cuts large.R k.castSucc.castSucc) (hu : X.box large.R k.castSucc.castSucc x u) :
    |u - large.curve k.castSucc.castSucc x| ≤ val64 (radUp k.val) := by
  have hi : k.castSucc.castSucc.val < 6 := k.isLt
  set v := stop X.cuts large.R k.castSucc.castSucc
  set a := if k.castSucc.castSucc.val = 0 then -v else start X.cuts k.castSucc.castSucc
  set z := nominal k a v x
  have hbox : |u - Reference.signal k 0 z| ≤ profileRadius k z := by
    simpa [Layout.box, hi, a, v, z] using hu
  have hpr : profileRadius k z ≤ (profRadE9 k : ℝ) / 10 ^ 9 := profileRadius_le_e9 k z
  have hxa : x ∈ Icc a v := by
    by_cases h0k : k.val = 0
    · have hk0 : k.castSucc.castSucc = 0 := Fin.ext h0k
      have hs : start X.cuts k.castSucc.castSucc = 0 := by simp [hk0, start]
      have h0cs : k.castSucc.castSucc.val = 0 := h0k
      simp only [a, h0cs, ↓reduceIte]
      exact ⟨by linarith [hx.1, hx.2, hs], hx.2.le⟩
    · have h0cs : k.castSucc.castSucc.val ≠ 0 := h0k
      simp only [a, h0cs, ↓reduceIte]; exact ⟨hx.1.le, hx.2.le⟩
  have hv_eq : v = X.cuts k.castSucc := Fin.snoc_castSucc _ _ _
  have ha_eq : a = if k.val = 0 then -X.cuts 0 else X.cuts ⟨k.val - 1, by omega⟩ := by
    unfold a; change (if k.val = 0 then -v else start X.cuts k.castSucc.castSucc) = _
    split_ifs with h0k
    · have hk0 : k = 0 := Fin.ext h0k; rw [hv_eq, hk0, Fin.castSucc_zero]
    · have his : k.castSucc.castSucc = (⟨k.val - 1, by omega⟩ : Fin 7).succ := Fin.ext (by simp; omega)
      conv_lhs => rw [his]; unfold start; exact Fin.cons_succ _ _ _
  have ha_in : a ∈ Icc ((aLoE28 k : ℝ) / (E28N : ℝ)) ((aHiE28 k : ℝ) / (E28N : ℝ)) :=
    ha_eq ▸ wider_a_in hX k
  have hv_in : v ∈ Icc ((vLoE28 k : ℝ) / (E28N : ℝ)) ((vHiE28 k : ℝ) / (E28N : ℝ)) :=
    hv_eq ▸ wider_v_in hX k
  have hspan := wider_span ha_in hv_in
  set den : ℕ := (ValueSecondPrice.rRefE28 k.castSucc.castSucc - ValueSecondPrice.lRefE28 k.castSucc.castSucc).natAbs
  have hden_pos : (0 : ℝ) < (den : ℝ) := by
    unfold den; fin_cases k <;> norm_num [ValueSecondPrice.lRefE28, ValueSecondPrice.rRefE28]
  have hden_eq : (ValueSecondPrice.rRefE28 k.castSucc.castSucc : ℝ) - (ValueSecondPrice.lRefE28 k.castSucc.castSucc : ℝ) = (den : ℝ) := by
    unfold den; fin_cases k <;> norm_num [ValueSecondPrice.lRefE28, ValueSecondPrice.rRefE28]
  have hE_pos : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
  set wRef := 2 * (z - Reference.prev k 0) / (Reference.cut k 0 - Reference.prev k 0) - 1
  set wSm := large.arg k.castSucc.castSucc x
  -- Prove z ∈ [prev, base] and |wRef - wSm| ≤ (2 * maxErrE28 k) / den directly by affine convexity!
  have hzw : z ∈ Icc (Reference.prev k 0) (Reference.base k) ∧
      |wRef - wSm| ≤ ((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ) := by
    set lR := ValueSecondPrice.lRefE28 k.castSucc.castSucc
    set rR := ValueSecondPrice.rRefE28 k.castSucc.castSucc
    have hw_at_a : |(-1 : ℝ) - large.arg k.castSucc.castSucc a| ≤ ((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ) := by
      rw [large_arg_eq, hden_eq]
      have heq : (-1 : ℝ) - (2 * (a - (lR : ℝ) / (E28N : ℝ)) / ((den : ℝ) / (E28N : ℝ)) - 1) =
          -(2 * (E28N : ℝ) / (den : ℝ)) * (a - (lR : ℝ) / (E28N : ℝ)) := by field_simp [hden_pos.ne', hE_pos.ne']; ring
      rw [heq, abs_mul, abs_neg, abs_of_pos (by positivity)]
      have ha_d := abs_sub_le_max_e28 ha_in.1 ha_in.2 (c := lR)
      calc (2 * (E28N : ℝ) / (den : ℝ)) * |a - (lR : ℝ) / (E28N : ℝ)|
          ≤ (2 * (E28N : ℝ) / (den : ℝ)) * (((max (aLoE28 k - lR).natAbs (aHiE28 k - lR).natAbs : ℕ) : ℝ) / (E28N : ℝ)) :=
            mul_le_mul_of_nonneg_left ha_d (by positivity)
        _ = (2 * ((max (aLoE28 k - lR).natAbs (aHiE28 k - lR).natAbs : ℕ) : ℝ)) / (den : ℝ) := by
            field_simp [hE_pos.ne', hden_pos.ne']
        _ ≤ ((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ) := by
            refine div_le_div_of_nonneg_right ?_ hden_pos.le
            push_cast; gcongr; exact_mod_cast le_max_left _ _
    have hw_at_v : |(1 : ℝ) - large.arg k.castSucc.castSucc v| ≤ ((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ) := by
      rw [large_arg_eq, hden_eq]
      have heq : (1 : ℝ) - (2 * (v - (lR : ℝ) / (E28N : ℝ)) / ((den : ℝ) / (E28N : ℝ)) - 1) =
          -(2 * (E28N : ℝ) / (den : ℝ)) * (v - (rR : ℝ) / (E28N : ℝ)) := by
        have : (den : ℝ) = (rR : ℝ) - (lR : ℝ) := hden_eq.symm
        field_simp [hden_pos.ne', hE_pos.ne']; rw [this]; ring
      rw [heq, abs_mul, abs_neg, abs_of_pos (by positivity)]
      have hv_d := abs_sub_le_max_e28 hv_in.1 hv_in.2 (c := rR)
      calc (2 * (E28N : ℝ) / (den : ℝ)) * |v - (rR : ℝ) / (E28N : ℝ)|
          ≤ (2 * (E28N : ℝ) / (den : ℝ)) * (((max (vLoE28 k - rR).natAbs (vHiE28 k - rR).natAbs : ℕ) : ℝ) / (E28N : ℝ)) :=
            mul_le_mul_of_nonneg_left hv_d (by positivity)
        _ = (2 * ((max (vLoE28 k - rR).natAbs (vHiE28 k - rR).natAbs : ℕ) : ℝ)) / (den : ℝ) := by
            field_simp [hE_pos.ne', hden_pos.ne']
        _ ≤ ((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ) := by
            refine div_le_div_of_nonneg_right ?_ hden_pos.le
            push_cast; gcongr; exact_mod_cast (le_max_left _ _).trans (le_max_right _ _)
    have hbp : 0 < Reference.base k - Reference.prev k 0 := by linarith [hspan.2.2]
    have hsm_aff : ∀ {t0 t1 θ : ℝ},
        large.arg k.castSucc.castSucc ((1 - θ) * t0 + θ * t1) = (1 - θ) * large.arg k.castSucc.castSucc t0 + θ * large.arg k.castSucc.castSucc t1 := by
      intro t0 t1 θ; simp only [large_arg_eq]; rw [hden_eq]; field_simp [hden_pos.ne', hE_pos.ne']; ring
    by_cases hk0 : k = 0
    · set θ := (x - a) / (v - a)
      have hd : 0 < v - a := sub_pos.mpr hspan.1
      have hθ0 : 0 ≤ θ := div_nonneg (sub_nonneg.mpr hxa.1) hd.le
      have hθ1 : θ ≤ 1 := (div_le_one hd).mpr (sub_le_sub_right hxa.2 _)
      have hx_rep : x = (1 - θ) * a + θ * v := by unfold θ; field_simp [hd.ne']; ring
      have hz_eq : z = (1 - θ) * Reference.prev k 0 + θ * Reference.base k := by
        unfold z nominal; rw [if_pos hk0]; unfold θ; field_simp [hd.ne']; ring
      have hwR_eq : wRef = (1 - θ) * (-1) + θ * 1 := by
        unfold wRef; rw [hz_eq, Reference.cut_zero]; field_simp [hbp.ne']; ring
      refine ⟨by rw [hz_eq]; constructor <;> nlinarith [hspan.2.2], ?_⟩
      have hdiff : wRef - wSm = (1 - θ) * ((-1) - large.arg k.castSucc.castSucc a) + θ * (1 - large.arg k.castSucc.castSucc v) := by
        unfold wSm; rw [hwR_eq, hx_rep, hsm_aff]; ring
      rw [hdiff]; exact abs_convex_le hθ0 hθ1 hw_at_a hw_at_v
    · set w := a + (Reference.base k - Reference.prev k 0 - 1)
      have hwv : 0 < v - w := by unfold w; linarith [hspan.2.1]
      set wRefW := 2 * ((Reference.base k - 1) - Reference.prev k 0) / (Reference.base k - Reference.prev k 0) - 1
      have hw_at_w : |wRefW - large.arg k.castSucc.castSucc w| ≤ ((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ) := by
        -- Split at (base k - 1): |wRef(base-1) - wSm(base-1)| + |wSm(base-1) - wSm(w)|
        set θb := ((Reference.base k - 1) - Reference.prev k 0) / (Reference.base k - Reference.prev k 0)
        have hθb0 : 0 ≤ θb := div_nonneg (by linarith [hspan.2.2]) hbp.le
        have hθb1 : θb ≤ 1 := (div_le_one hbp).mpr (by linarith)
        have hb1_rep : Reference.base k - 1 = (1 - θb) * Reference.prev k 0 + θb * Reference.base k := by
          unfold θb; field_simp [hbp.ne']; ring
        have hwW_rep : wRefW = (1 - θb) * (-1) + θb * 1 := by
          unfold wRefW θb; field_simp [hbp.ne']; ring
        have h1 : |wRefW - large.arg k.castSucc.castSucc (Reference.base k - 1)| ≤
            ((2 * max (prevE28Ref k - lR).natAbs (baseE28Ref k - rR).natAbs : ℕ) : ℝ) / (den : ℝ) := by
          rw [hwW_rep, hb1_rep, hsm_aff]
          have hlin : (1 - θb) * (-1) + θb * 1 - ((1 - θb) * large.arg k.castSucc.castSucc (Reference.prev k 0) +
              θb * large.arg k.castSucc.castSucc (Reference.base k)) =
              (1 - θb) * ((-1) - large.arg k.castSucc.castSucc (Reference.prev k 0)) +
              θb * (1 - large.arg k.castSucc.castSucc (Reference.base k)) := by ring
          rw [hlin]
          refine abs_convex_le hθb0 hθb1 ?_ ?_
          · rw [large_arg_eq, prev_eq_e28, hden_eq]
            have heq : (-1 : ℝ) - (2 * ((prevE28Ref k : ℝ) / (E28N : ℝ) - (lR : ℝ) / (E28N : ℝ)) / ((den : ℝ) / (E28N : ℝ)) - 1) =
                -2 * ((prevE28Ref k : ℝ) - (lR : ℝ)) / (den : ℝ) := by field_simp [hden_pos.ne', hE_pos.ne']; ring
            rw [heq, abs_div, abs_of_pos hden_pos, abs_mul, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 2),
                ← Int.cast_sub, ← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]
            refine div_le_div_of_nonneg_right ?_ hden_pos.le
            push_cast; gcongr; exact_mod_cast le_max_left _ _
          · rw [large_arg_eq, base_eq_e28, hden_eq]
            have heq : (1 : ℝ) - (2 * ((baseE28Ref k : ℝ) / (E28N : ℝ) - (lR : ℝ) / (E28N : ℝ)) / ((den : ℝ) / (E28N : ℝ)) - 1) =
                -2 * ((baseE28Ref k : ℝ) - (rR : ℝ)) / (den : ℝ) := by
              have : (den : ℝ) = (rR : ℝ) - (lR : ℝ) := hden_eq.symm
              field_simp [hden_pos.ne', hE_pos.ne']; rw [this]; ring
            rw [heq, abs_div, abs_of_pos hden_pos, abs_mul, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 2),
                ← Int.cast_sub, ← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]
            refine div_le_div_of_nonneg_right ?_ hden_pos.le
            push_cast; gcongr; exact_mod_cast le_max_right _ _
        have h2 : |large.arg k.castSucc.castSucc (Reference.base k - 1) - large.arg k.castSucc.castSucc w| ≤
            ((2 * max (aLoE28 k - prevE28Ref k).natAbs (aHiE28 k - prevE28Ref k).natAbs : ℕ) : ℝ) / (den : ℝ) := by
          rw [large_arg_eq, large_arg_eq, hden_eq]
          have heq : (2 * ((Reference.base k - 1) - (lR : ℝ) / (E28N : ℝ)) / ((den : ℝ) / (E28N : ℝ)) - 1) -
              (2 * (w - (lR : ℝ) / (E28N : ℝ)) / ((den : ℝ) / (E28N : ℝ)) - 1) =
              -(2 * (E28N : ℝ) / (den : ℝ)) * (a - (prevE28Ref k : ℝ) / (E28N : ℝ)) := by
            unfold w; rw [prev_eq_e28]; field_simp [hden_pos.ne', hE_pos.ne']; ring
          rw [heq, abs_mul, abs_neg, abs_of_pos (by positivity)]
          have hap := abs_sub_le_max_e28 ha_in.1 ha_in.2 (c := prevE28Ref k)
          calc (2 * (E28N : ℝ) / (den : ℝ)) * |a - (prevE28Ref k : ℝ) / (E28N : ℝ)|
              ≤ (2 * (E28N : ℝ) / (den : ℝ)) *
                (((max (aLoE28 k - prevE28Ref k).natAbs (aHiE28 k - prevE28Ref k).natAbs : ℕ) : ℝ) / (E28N : ℝ)) :=
                mul_le_mul_of_nonneg_left hap (by positivity)
            _ = ((2 * max (aLoE28 k - prevE28Ref k).natAbs (aHiE28 k - prevE28Ref k).natAbs : ℕ) : ℝ) / (den : ℝ) := by
                push_cast; field_simp [hE_pos.ne', hden_pos.ne']
        have htri := abs_add_le (wRefW - large.arg k.castSucc.castSucc (Reference.base k - 1))
          (large.arg k.castSucc.castSucc (Reference.base k - 1) - large.arg k.castSucc.castSucc w)
        rw [sub_add_sub_cancel] at htri
        have hcomb : ((2 * max (prevE28Ref k - lR).natAbs (baseE28Ref k - rR).natAbs : ℕ) : ℝ) / (den : ℝ) +
            ((2 * max (aLoE28 k - prevE28Ref k).natAbs (aHiE28 k - prevE28Ref k).natAbs : ℕ) : ℝ) / (den : ℝ) ≤
            ((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ) := by
          rw [← add_div]; refine div_le_div_of_nonneg_right ?_ hden_pos.le
          have hnat : 2 * max (prevE28Ref k - lR).natAbs (baseE28Ref k - rR).natAbs +
              2 * max (aLoE28 k - prevE28Ref k).natAbs (aHiE28 k - prevE28Ref k).natAbs ≤ 2 * maxErrE28 k := by
            have : max (prevE28Ref k - lR).natAbs (baseE28Ref k - rR).natAbs +
                max (aLoE28 k - prevE28Ref k).natAbs (aHiE28 k - prevE28Ref k).natAbs ≤ maxErrE28 k :=
              (le_max_right _ _).trans (le_max_right _ _)
            omega
          exact_mod_cast hnat
        linarith
      by_cases hxw : x ≤ w
      · have hz_eq : z = Reference.prev k 0 + (x - a) := by
          unfold z nominal; rw [if_neg hk0, if_pos hxw]
        refine ⟨⟨by linarith [hxa.1], by unfold w at hxw; linarith⟩, ?_⟩
        by_cases hwa : w = a
        · have hxa_eq : x = a := by linarith [hxa.1]
          have hwR_eq : wRef = -1 := by unfold wRef; rw [hz_eq, hxa_eq]; ring
          unfold wSm; rw [hwR_eq, hxa_eq]; exact hw_at_a
        · have hwa_pos : 0 < w - a := by exact sub_pos.mpr (lt_of_le_of_ne (by unfold w; linarith only [hspan.2.2]) (Ne.symm hwa))
          set θ := (x - a) / (w - a)
          have hθ0 : 0 ≤ θ := div_nonneg (sub_nonneg.mpr hxa.1) hwa_pos.le
          have hθ1 : θ ≤ 1 := (div_le_one hwa_pos).mpr (sub_le_sub_right hxw _)
          have hx_rep : x = (1 - θ) * a + θ * w := by unfold θ; field_simp [hwa_pos.ne']; ring
          have hwR_eq : wRef = (1 - θ) * (-1) + θ * wRefW := by
            unfold wRef wRefW θ; rw [hz_eq, Reference.cut_zero]
            have hwa_eq : w - a = Reference.base k - 1 - Reference.prev k 0 := by unfold w; ring
            have hne : Reference.base k - 1 - Reference.prev k 0 ≠ 0 := by linarith [hwa_pos, hwa_eq]
            rw [hwa_eq]; field_simp [hbp.ne', hne]; ring
          have hdiff : wRef - wSm = (1 - θ) * ((-1) - large.arg k.castSucc.castSucc a) + θ * (wRefW - large.arg k.castSucc.castSucc w) := by
            unfold wSm; rw [hwR_eq, hx_rep, hsm_aff]; ring
          rw [hdiff]; exact abs_convex_le hθ0 hθ1 hw_at_a hw_at_w
      · have hz_eq : z = Reference.base k - (v - x) / (v - w) := by
          unfold z nominal; rw [if_neg hk0, if_neg hxw]
        set θ := (x - w) / (v - w)
        have hθ0 : 0 ≤ θ := div_nonneg (by linarith) hwv.le
        have hθ1 : θ ≤ 1 := (div_le_one hwv).mpr (sub_le_sub_right hxa.2 _)
        have hx_rep : x = (1 - θ) * w + θ * v := by unfold θ; field_simp [hwv.ne']; ring
        have hz_rep : z = (1 - θ) * (Reference.base k - 1) + θ * Reference.base k := by
          rw [hz_eq]; unfold θ; field_simp [hwv.ne']; ring
        have hwR_eq : wRef = (1 - θ) * wRefW + θ * 1 := by
          unfold wRef wRefW; rw [hz_rep, Reference.cut_zero]; field_simp [hbp.ne']; ring
        refine ⟨by rw [hz_rep]; constructor <;> nlinarith [hspan.2.2], ?_⟩
        have hdiff : wRef - wSm = (1 - θ) * (wRefW - large.arg k.castSucc.castSucc w) + θ * (1 - large.arg k.castSucc.castSucc v) := by
          unfold wSm; rw [hwR_eq, hx_rep, hsm_aff]; ring
        rw [hdiff]; exact abs_convex_le hθ0 hθ1 hw_at_w hw_at_v
  -- Now bound |Reference.signal k 0 z - large.curve k.castSucc.castSucc x| via c_diff + maxDwD * |wRef - wSm|!
  have hwRef1 : |wRef| ≤ 1 := by
    unfold wRef; rw [Reference.cut_zero]
    have hd : 0 < Reference.base k - Reference.prev k 0 := by linarith [hspan.2.2]
    have q0 : 0 ≤ (z - Reference.prev k 0) / (Reference.base k - Reference.prev k 0) :=
      div_nonneg (sub_nonneg.mpr hzw.1.1) hd.le
    have q1 : (z - Reference.prev k 0) / (Reference.base k - Reference.prev k 0) ≤ 1 :=
      (div_le_one hd).mpr (sub_le_sub_right hzw.1.2 _)
    rw [mul_div_assoc, abs_le]; constructor <;> linarith
  have hwSm_in : wSm ∈ Icc (-(66 / 64 : ℝ)) (66 / 64) := by
    have hxb := wider_part_subset hX k.castSucc.castSucc hx
    unfold wSm; rw [large_arg_eq]
    fin_cases k <;> (
      unfold bandLE28 bandRE28 at hxb
      unfold ValueSecondPrice.lRefE28 ValueSecondPrice.rRefE28
      unfold E28N at hxb ⊢
      norm_num at hxb ⊢; constructor <;> linarith only [hxb.1, hxb.2])
  set gSm : ℝ → ℝ := fun w => ∑ j : Fin 26, large.coeff k.castSucc.castSucc j * Reference.mode w j.val
  have hcdiff : |Reference.signal k 0 z - gSm wRef| ≤ (refCurveDiffSum k : ℝ) / (E28N : ℝ) := by
    rw [ref_signal_eq k z wRef rfl]
    unfold gSm
    rw [← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have hterm : (∑ j : Fin 26, |(refCoeff k j : ℝ) / (E28N : ℝ) * Reference.mode wRef j.val -
          large.coeff k.castSucc.castSucc j * Reference.mode wRef j.val|) ≤
        ∑ j : Fin 26, (((refCoeff k j - coefficients k.castSucc.castSucc j).natAbs : ℕ) : ℝ) /
          (E28N : ℝ) := by
      refine Finset.sum_le_sum fun j _ => ?_
      rw [← sub_mul, abs_mul]
      refine (mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le j.val hwRef1)).trans_eq ?_
      rw [large_coeff_eq_e28, ← sub_div, abs_div, abs_of_pos hE_pos]
      congr 1
      rw [← Int.cast_sub, ← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]
    refine hterm.trans_eq ?_
    rw [← Finset.sum_div]
    congr 1
    unfold refCurveDiffSum
    rw [Fin.sum_univ_def, Nat.cast_list_sum, List.map_map]
    rfl
  have hmvt : |gSm wRef - gSm wSm| ≤ ((maxDwDNum k : ℝ) / 1000) * |wRef - wSm| := by
    have hgd : ∀ w, HasDerivAt gSm (deriv gSm w) w := fun w =>
      (DifferentiableAt.fun_sum fun j _ =>
        ((Cal.mode_smooth j.val).differentiable le_rfl w).const_mul _).hasDerivAt
    refine mvt_abs_sub_le hgd fun w hw => ?_
    have hw_in : w ∈ Icc (-(66 / 64 : ℝ)) (66 / 64) :=
      uIcc_subset_Icc ⟨by linarith only [(abs_le.mp hwRef1).1], by linarith only [(abs_le.mp hwRef1).2]⟩ hwSm_in hw
    have hp := large_cheb_props k.castSucc.castSucc hw_in
    rw [abs_of_pos hp.1]
    exact (hp.2 k.isLt).1
  have hcert := (List.all_eq_true.mp checkBoxRadCert_ok) k (List.mem_finRange k)
  simp only [decide_eq_true_eq] at hcert
  have hcertR : (((profRadE9 k * 10 ^ 22 * den + refCurveDiffSum k * 1000 * den +
      maxDwDNum k * (2 * maxErrE28 k) * 10 ^ 28) * SC64 : ℕ) : ℝ) ≤
      ((radUp k.val * (10 ^ 31 * den) : ℕ) : ℝ) := by
    exact_mod_cast hcert
  have hsc : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
  have hcomb : (profRadE9 k : ℝ) / 10 ^ 9 + (refCurveDiffSum k : ℝ) / (E28N : ℝ) +
      ((maxDwDNum k : ℝ) / 1000) * (((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ)) ≤
      val64 (radUp k.val) := by
    unfold val64 E28N
    rw [show (profRadE9 k : ℝ) / 10 ^ 9 + (refCurveDiffSum k : ℝ) / (10 ^ 28 : ℕ) +
        (maxDwDNum k : ℝ) / 1000 * (((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ)) =
        (((profRadE9 k * 10 ^ 22 * den + refCurveDiffSum k * 1000 * den +
          maxDwDNum k * (2 * maxErrE28 k) * 10 ^ 28 : ℕ) : ℝ)) / (10 ^ 31 * (den : ℝ)) by
          push_cast; field_simp [hden_pos.ne']; ring]
    rw [div_le_div_iff₀ (by positivity) hsc]
    push_cast at hcertR ⊢; linarith only [hcertR]
  have htri1 := abs_add_le (u - Reference.signal k 0 z) (Reference.signal k 0 z - gSm wRef)
  have htri2 := abs_add_le (u - gSm wRef) (gSm wRef - gSm wSm)
  rw [sub_add_sub_cancel] at htri1 htri2
  change |u - gSm wSm| ≤ val64 (radUp k.val)
  have hmvt2 : |gSm wRef - gSm wSm| ≤ ((maxDwDNum k : ℝ) / 1000) * (((2 * maxErrE28 k : ℕ) : ℝ) / (den : ℝ)) :=
    hmvt.trans (mul_le_mul_of_nonneg_left hzw.2 (div_nonneg (Nat.cast_nonneg _) (by norm_num)))
  exact htri2.trans ((add_le_add (htri1.trans (add_le_add (hbox.trans hpr) hcdiff)) hmvt2).trans hcomb)

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Geometry
