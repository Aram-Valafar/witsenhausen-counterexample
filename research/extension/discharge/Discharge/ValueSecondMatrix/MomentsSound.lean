import Discharge.ValueSecondMatrix.MomentsCore
import Discharge.ValueFirstMatrix.MomentsSound
import Discharge.ValueSecondCheb

/-! Interpret the checked quadrature enclosures as bounds on the frozen model's
interior moments. The grid, midpoint error and interval scaling lemmas are shared. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.MomentsSound

open Witsenhausen.Anchor Witsenhausen.Anchor.Frozen Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.CalLinksKernel hiding negHalfSN_eq
open CalLinksCore CalLinksEval CalLinksDriver CalLinksBands
open ValueSecondSheetR ValueSecondPrice
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel ValueFirstMatrix.Analytic
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsCore hiding runMinLoop runWoutLoop evalMinPiece evalWoutPiece
    pdfMidScaled128 checkPieceMoments cZeroIv
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.MomentsSound (checkIvScaled128InSIv_sound)
open ValueSecondMatrix.Data ValueSecondMatrix.MomentsCore

open private scale_le_155 ValidGrid validGrid_mkSGrid updateMoments_length
    updateMoments_sound isExpOk_spec isPosIv_spec intervalIntegrable_of_jet2On
    jet2On_pow negHalfSN_eq sourcePDF_shift_mid integral_change_mid_half nPanels_dvd
    from Discharge.ValueFirstMatrix.MomentsSound

set_option maxHeartbeats 3000000
set_option maxRecDepth 4096

theorem pdfMidScaled128_sound {loE hiE : ℤ} {sB : ℕ}
    (hge : 200 * sB * (10 ^ 53) ≤ (loE + hiE).natAbs ^ 2)
    (hdec : 10 ^ 21 ≤ ScalarIntegrals.Fixed.decay ((loE + hiE).natAbs * (loE + hiE).natAbs - 200 * sB * (10 ^ 53)) (200 * (10 ^ 56))) :
    let mid : ℝ := ((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 28)
    let (pDn, pUp) := pdfMidScaled128 loE hiE sB
    (pDn : ℝ) / (2 : ℝ) ^ 128 ≤ sourcePDF mid * Real.exp ((sB : ℝ) / 1000) ∧
    sourcePDF mid * Real.exp ((sB : ℝ) / 1000) ≤ (pUp : ℝ) / (2 : ℝ) ^ 128 := by
  intro mid
  dsimp only [pdfMidScaled128]
  set sumE := (loE + hiE).natAbs
  set num := sumE * sumE - 200 * sB * (10 ^ 53)
  set den := 200 * (10 ^ 56)
  set sc := ScalarIntegrals.Fixed.scale
  set dec := ScalarIntegrals.Fixed.decay num den
  have hden_pos : 0 < den := by unfold den; positivity
  have hsc_pos : (0 : ℝ) < (sc : ℝ) := ScalarIntegrals.Fixed.sreal
  have hsc_nat : 0 < sc := by
    have : (0 : ℝ) < (sc : ℝ) := hsc_pos; exact_mod_cast this
  have hdecay := (ScalarIntegrals.Fixed.decay_spec num hden_pos).2
  rw [ScalarIntegrals.Fixed.value] at hdecay
  change |(dec : ℝ) / (sc : ℝ) - Real.exp (-((num : ℝ) / (den : ℝ)))| ≤ 1e-134 at hdecay
  have h134 : (1e-134 : ℝ) * (sc : ℝ) ≤ (10 : ℝ) ^ 21 := by linarith [scale_le_155]
  have hnum_eq : (num : ℝ) / (den : ℝ) = mid ^ 2 / 50 - (sB : ℝ) / 1000 := by
    have hge' : 200 * sB * (10 ^ 53) ≤ sumE * sumE := by simpa [sq] using hge
    have hsumR : (sumE : ℝ) ^ 2 = ((loE : ℝ) + (hiE : ℝ)) ^ 2 := by
      have : ((sumE : ℤ) : ℝ) ^ 2 = ((loE + hiE : ℤ) : ℝ) ^ 2 := by
        rw [← Int.cast_pow, ← Int.cast_pow]; congr 1
        simp [sumE, sq_abs]
      simpa using this
    unfold num den mid
    rw [Nat.cast_sub hge']; push_cast
    have hsq : (sumE : ℝ) * (sumE : ℝ) = ((loE : ℝ) + (hiE : ℝ)) ^ 2 := by rw [← sq]; exact hsumR
    rw [hsq]; ring
  rw [hnum_eq] at hdecay
  have hexp_eq : sourcePDF mid * Real.exp ((sB : ℝ) / 1000) =
      (phi 0 / 5) * Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) := by
    rw [sourcePDF_eq_phi_div5, phi_exp, mul_div_right_comm, mul_assoc, ← Real.exp_add]
    congr 2; ring
  have he_lo : ((dec - 10 ^ 21 : ℕ) : ℝ) / (sc : ℝ) ≤ Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) := by
    rw [Nat.cast_sub hdec, Nat.cast_pow, Nat.cast_ofNat]
    have h1 := (abs_le.mp hdecay).2
    have h2 : (1e-134 : ℝ) ≤ (10 : ℝ) ^ 21 / (sc : ℝ) := (le_div_iff₀ hsc_pos).mpr h134
    rw [sub_div]; linarith
  have he_hi : Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) ≤ ((dec + 10 ^ 21 : ℕ) : ℝ) / (sc : ℝ) := by
    rw [Nat.cast_add, Nat.cast_pow, Nat.cast_ofNat]
    have h1 := (abs_le.mp hdecay).1
    have h2 : (1e-134 : ℝ) ≤ (10 : ℝ) ^ 21 / (sc : ℝ) := (le_div_iff₀ hsc_pos).mpr h134
    rw [add_div]; linarith
  have hpi := abs_le.mp ScalarIntegrals.Fixed.Pi.density
  have hpi_ge : 1 ≤ ScalarIntegrals.Fixed.Pi.constant := by norm_num [ScalarIntegrals.Fixed.Pi.constant]
  have hphi_lo : ((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) / 10 ^ 90 ≤ phi 0 := by
    rw [Nat.cast_sub hpi_ge]; push_cast; rw [sub_div]; linarith [hpi.2]
  have hphi_hi : phi 0 ≤ ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) / 10 ^ 90 := by
    push_cast; rw [add_div]; linarith [hpi.1]
  set denom := 5 * (10 ^ 90) * sc
  have hdenom_pos : 0 < denom := Nat.mul_pos (by norm_num) hsc_nat
  have hdenomR : (0 : ℝ) < (denom : ℝ) := Nat.cast_pos.mpr hdenom_pos
  have h2_128 : (0 : ℝ) < (2 : ℝ) ^ 128 := pow_pos two_pos 128
  rw [hexp_eq]; constructor
  · have hprod : ((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) * ((dec - 10 ^ 21 : ℕ) : ℝ) / (denom : ℝ) ≤
        (phi 0 / 5) * Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) := by
      have h1 := mul_le_mul (div_le_div_of_nonneg_right hphi_lo (by norm_num : (0 : ℝ) ≤ 5))
        he_lo (div_nonneg (Nat.cast_nonneg _) hsc_pos.le) (div_nonneg (phi_pos 0).le (by norm_num))
      refine le_trans (le_of_eq ?_) h1
      unfold denom; rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, Nat.cast_ofNat]; ring
    refine le_trans ?_ hprod
    rw [div_le_div_iff₀ h2_128 hdenomR]
    set prodM := (ScalarIntegrals.Fixed.Pi.constant - 1) * (dec - 10 ^ 21)
    have hnat : ((prodM <<< 128) / denom) * denom ≤ prodM * 2 ^ 128 := by
      rw [← Nat.shiftLeft_eq]; exact Nat.div_mul_le_self _ _
    have hR : (((prodM <<< 128) / denom : ℕ) : ℝ) * (denom : ℝ) ≤
        ((ScalarIntegrals.Fixed.Pi.constant - 1 : ℕ) : ℝ) * ((dec - 10 ^ 21 : ℕ) : ℝ) * (2 : ℝ) ^ 128 := by
      have h1 : ((((prodM <<< 128) / denom) * denom : ℕ) : ℝ) ≤ ((prodM * 2 ^ 128 : ℕ) : ℝ) :=
        Nat.cast_le (α := ℝ) |>.mpr hnat
      rw [Nat.cast_mul] at h1
      conv_rhs at h1 => rw [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
      simpa only [prodM, Nat.cast_mul] using h1
    linarith
  · have hprod : (phi 0 / 5) * Real.exp (-(mid ^ 2 / 50 - (sB : ℝ) / 1000)) ≤
        ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) * ((dec + 10 ^ 21 : ℕ) : ℝ) / (denom : ℝ) := by
      have h1 := mul_le_mul (div_le_div_of_nonneg_right hphi_hi (by norm_num : (0 : ℝ) ≤ 5))
        he_hi (Real.exp_pos _).le (div_nonneg (div_nonneg (Nat.cast_nonneg _) (by positivity)) (by norm_num))
      refine h1.trans_eq ?_
      unfold denom; rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, Nat.cast_ofNat]; ring
    refine hprod.trans ?_
    rw [div_le_div_iff₀ hdenomR h2_128]
    set prodN := (ScalarIntegrals.Fixed.Pi.constant + 1) * (dec + 10 ^ 21)
    have hnat : prodN * 2 ^ 128 ≤ (((prodN <<< 128) + denom - 1) / denom) * denom := by
      rw [← Nat.shiftLeft_eq]
      have hd := Nat.div_add_mod ((prodN <<< 128) + denom - 1) denom
      have hm := Nat.mod_lt ((prodN <<< 128) + denom - 1) hdenom_pos
      rw [mul_comm] at hd; omega
    have hR : ((ScalarIntegrals.Fixed.Pi.constant + 1 : ℕ) : ℝ) * ((dec + 10 ^ 21 : ℕ) : ℝ) * (2 : ℝ) ^ 128 ≤
        ((((prodN <<< 128) + denom - 1) / denom : ℕ) : ℝ) * (denom : ℝ) := by
      have h1 := Nat.cast_le (α := ℝ) |>.mpr hnat
      rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] at h1
      simpa only [prodN, Nat.cast_mul] using h1
    linarith

private theorem runMinLoop_length (cZ : Fin 26 → Iv) (halfIv twoMid alpIv betIv : Iv)
    (gs : List SN) (ok : Bool) (acc : List Iv) :
    (runMinLoop cZ halfIv twoMid alpIv betIv gs (ok, acc)).2.length = acc.length := by
  induction gs generalizing ok acc with
  | nil => rfl
  | cons s0 rest ih =>
    cases rest with
    | nil => rfl
    | cons s1 rest' =>
      unfold runMinLoop
      rw [ih, updateMoments_length]

private theorem runWoutLoop_length (cZ : Fin 26 → Iv) (kc : List (Bool × ℕ))
    (halfIv twoMid alpIv betIv : Iv) (gs : List SN) (ok : Bool) (acc : List Iv) :
    (runWoutLoop cZ kc halfIv twoMid alpIv betIv gs (ok, acc)).2.length = acc.length := by
  induction gs generalizing ok acc with
  | nil => rfl
  | cons s0 rest ih =>
    cases rest with
    | nil => rfl
    | cons s1 rest' =>
      unfold runWoutLoop
      rw [ih, updateMoments_length]

private theorem runMinLoop_sound {cZ : Fin 26 → Iv} {c : Fin 26 → ℝ}
    {halfIv twoMid alpIv betIv : Iv} {half mid alp bet : ℝ}
    (hc : ∀ k : Fin 26, (cZ k).Has (c k))
    (hhalf : halfIv.Has half) (htwoMid : twoMid.Has (2 * mid))
    (halp : alpIv.Has alp) (hbet : betIv.Has bet) :
    ∀ (gs : List SN) {a b : ℝ} (hg : ValidGrid gs a b) (ok : Bool) (acc : List Iv) (prev : ℕ → ℝ),
      (∀ i (hi : i < acc.length), (acc[i]).Has (prev i)) →
      (runMinLoop cZ halfIv twoMid alpIv betIv gs (ok, acc)).1 = true →
      let dFun (s : ℝ) := ∑ k : Fin 26, c k * Reference.mode (alp + bet * s) k.val
      let base (s : ℝ) := Real.exp (-(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s))) *
          Real.exp (-(1 / 2 : ℝ) * (dFun s) ^ 2)
      let res := (runMinLoop cZ halfIv twoMid alpIv betIv gs (ok, acc)).2
      ∀ i (hi : i < res.length),
        (res[i]).Has (prev i + ∫ s in a..b, base s * (8 * dFun s) ^ i) := by
  intro gs
  induction gs with
  | nil => intro _ _ hg; exact False.elim hg
  | cons s0 rest ih =>
    cases rest with
    | nil =>
      intro a b hg ok acc prev hacc _ dFun base res i hi
      obtain ⟨ha, hb⟩ := hg
      have hab : a = b := ha.symm.trans hb
      subst hab
      simp only [intervalIntegral.integral_same, add_zero]
      exact hacc i hi
    | cons s1 rest' =>
      intro a b hg ok acc prev hacc hok dFun base res i hi
      obtain ⟨ha, hle, hdy, hrest⟩ := hg
      subst ha
      unfold runMinLoop at hok
      dsimp only [res, runMinLoop] at hok hi ⊢
      set smIv := (Iv.add (Iv.pt s0) (Iv.pt s1)).divNat 2
      set sIv : Iv := ⟨s0, s1⟩
      set um := alpIv.add (betIv.mul smIv)
      set dm := chebEvalIv 26 cZ um
      set d8m := eightIv.mul dm
      set hsm := halfIv.mul smIv
      set wArgM := negInv50Iv.mul (hsm.mul (twoMid.add hsm))
      set wm := wArgM.exp
      set eArgM := (Iv.pt negHalfSN).mul dm.sq
      set wem := wm.mul eArgM.exp
      set sJ := Jet2.var sIv
      set uJ := (Jet2.const alpIv).add ((Jet2.const betIv).mul sJ)
      set dJ := chebEvalJet2 26 cZ uJ
      set d8J := (Jet2.const eightIv).mul dJ
      set hsJ := (Jet2.const halfIv).mul sJ
      set wArgJ := (Jet2.const negInv50Iv).mul (hsJ.mul ((Jet2.const twoMid).add hsJ))
      set wJ := wArgJ.exp
      set eArgJ := (Jet2.const (Iv.pt negHalfSN)).mul dJ.sq
      set weJ := wJ.mul eArgJ.exp
      have hok_step : (ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v) = true := by
        by_contra hf
        have hfalse : (ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v) = false :=
          Bool.eq_false_iff.mpr hf
        have hkeep : ∀ (l : List SN) (as : List Iv),
            (runMinLoop cZ halfIv twoMid alpIv betIv l (false, as)).1 = false := by
          intro l; induction l with
          | nil => intro _; rfl
          | cons _ r ih' => cases r with
            | nil => intro _; rfl
            | cons _ _ => intro _; unfold runMinLoop; simp [ih']
        rw [hfalse, hkeep] at hok; exact Bool.false_ne_true hok
      simp only [Bool.and_eq_true] at hok_step
      obtain ⟨⟨⟨⟨_, he1⟩, he2⟩, he3⟩, he4⟩ := hok_step
      set sm : ℝ := (s0.toReal + s1.toReal) / 2
      have hsm_has : smIv.Has sm := by
        have h1 := (Iv.Has.pt (a := s0)).add (Iv.Has.pt (a := s1))
        simpa only [sm, Nat.cast_ofNat] using h1.divNat (k := 2) (by norm_num)
      have hum_has : um.Has (alp + bet * sm) := halp.add (hbet.mul hsm_has)
      have hdm_has : dm.Has (dFun sm) := chebEvalIv_sound (by norm_num) hc hum_has
      have hd8m_has : d8m.Has (8 * dFun sm) := eightIv_sound.mul hdm_has
      have hhsm_has : hsm.Has (half * sm) := hhalf.mul hsm_has
      have hwArgM_has : wArgM.Has (-(1 / 50 : ℝ) * ((half * sm) * (2 * mid + half * sm))) :=
        negInv50Iv_sound.mul (hhsm_has.mul (htwoMid.add hhsm_has))
      have hwm_has : wm.Has (Real.exp (-(1 / 50 : ℝ) * ((half * sm) * (2 * mid + half * sm)))) :=
        hwArgM_has.exp (isExpOk_spec he1)
      have heArgM_has : eArgM.Has (-(1 / 2 : ℝ) * (dFun sm) ^ 2) :=
        (negHalfSN_eq ▸ Iv.Has.pt).mul hdm_has.sq
      have hwem_has : wem.Has (base sm) := hwm_has.mul (heArgM_has.exp (isExpOk_spec he2))
      have hsJ_has : sJ.Has id s0.toReal s1.toReal := Jet2.Has.var (fun s hs => hs)
      have huJ_has : uJ.Has (fun s => alp + bet * s) s0.toReal s1.toReal :=
        (Jet2.Has.const halp).add ((Jet2.Has.const hbet).mul hsJ_has)
      have hdJ_has : dJ.Has dFun s0.toReal s1.toReal := chebEvalJet2_has (by norm_num) hc huJ_has
      have hd8J_has : d8J.Has (fun s => 8 * dFun s) s0.toReal s1.toReal :=
        (Jet2.Has.const eightIv_sound).mul hdJ_has
      have hhsJ_has : hsJ.Has (fun s => half * s) s0.toReal s1.toReal :=
        (Jet2.Has.const hhalf).mul hsJ_has
      have hwArgJ_has : wArgJ.Has (fun s => -(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s))) s0.toReal s1.toReal :=
        (Jet2.Has.const negInv50Iv_sound).mul (hhsJ_has.mul ((Jet2.Has.const htwoMid).add hhsJ_has))
      have hwJ_has : wJ.Has (fun s => Real.exp (-(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s)))) s0.toReal s1.toReal :=
        hwArgJ_has.exp (isExpOk_spec he3)
      have heArgJ_has : eArgJ.Has (fun s => -(1 / 2 : ℝ) * (dFun s) ^ 2) s0.toReal s1.toReal :=
        (Jet2.Has.const (negHalfSN_eq ▸ Iv.Has.pt)).mul hdJ_has.sq
      have hweJ_has : weJ.Has base s0.toReal s1.toReal :=
        hwJ_has.mul (heArgJ_has.exp (isExpOk_spec he4))
      have hupd := updateMoments_sound hle hdy hd8m_has (Jet2On.of_has hd8J_has) 0 acc prev
        (by simpa using hacc) (by simpa using hwem_has) (by simpa using Jet2On.of_has hweJ_has)
      have hnext := ih hrest _ (updateMoments (SN.sub s1 s0).mag d8m d8J acc wem weJ)
        (fun k => prev k + ∫ s in s0.toReal..s1.toReal, base s * (8 * dFun s) ^ k)
        (by simpa using hupd) hok i hi
      -- Combine ∫_{s0}^{s1} + ∫_{s1}^{b} = ∫_{s0}^{b} via continuity of `base s * (8 * dFun s) ^ i`
      have hcont_all : Continuous (fun s => base s * (8 * dFun s) ^ i) := by
        have hd_cont : Continuous dFun := by
          have : Continuous (fun u => ∑ k : Fin 26, c k * Reference.mode u k.val) := by
            have h1 := (chebEvalJet2_has (by norm_num) hc (Jet2.Has.var (a := 0) (b := 0) (I := Iv.zero)
              (fun _ h => by have hx0 : _ = (0 : ℝ) := le_antisymm h.2 h.1; rw [hx0]; exact Iv.Has.zero))).1
            exact continuous_iff_continuousAt.mpr fun x => (h1 x).continuousAt
          exact this.comp (by fun_prop)
        have hb_cont : Continuous base := by
          unfold base; exact (Real.continuous_exp.comp (by fun_prop)).mul (Real.continuous_exp.comp (by fun_prop))
        exact hb_cont.mul ((continuous_const.mul hd_cont).pow i)
      have hadj := intervalIntegral.integral_add_adjacent_intervals
        (hcont_all.intervalIntegrable (μ := volume) s0.toReal s1.toReal)
        (hcont_all.intervalIntegrable (μ := volume) s1.toReal b)
      have heq : prev i + (∫ s in s0.toReal..s1.toReal, base s * (8 * dFun s) ^ i) +
          (∫ s in s1.toReal..b, base s * (8 * dFun s) ^ i) =
          prev i + ∫ s in s0.toReal..b, base s * (8 * dFun s) ^ i := by
        rw [add_assoc, hadj]
      exact heq ▸ hnext

private theorem runWoutLoop_sound {cZ : Fin 26 → Iv} {c : Fin 26 → ℝ}
    {kc : List (Bool × ℕ)} {halfIv twoMid alpIv betIv : Iv} {half mid alp bet : ℝ}
    (hc : ∀ k : Fin 26, (cZ k).Has (c k))
    (hhalf : halfIv.Has half) (htwoMid : twoMid.Has (2 * mid))
    (halp : alpIv.Has alp) (hbet : betIv.Has bet) :
    ∀ (gs : List SN) {a b : ℝ} (hg : ValidGrid gs a b) (ok : Bool) (acc : List Iv) (prev : ℕ → ℝ),
      (∀ i (hi : i < acc.length), (acc[i]).Has (prev i)) →
      (runWoutLoop cZ kc halfIv twoMid alpIv betIv gs (ok, acc)).1 = true →
      let dFun (s : ℝ) := ∑ k : Fin 26, c k * Reference.mode (alp + bet * s) k.val
      let base (s : ℝ) := Real.exp (-(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s))) *
          Real.exp (-((dFun s) ^ 2)) / evalPolySN kc (dFun s)
      let res := (runWoutLoop cZ kc halfIv twoMid alpIv betIv gs (ok, acc)).2
      ∀ i (hi : i < res.length),
        IntervalIntegrable (fun s => base s * (8 * dFun s) ^ i) volume a b ∧
        (res[i]).Has (prev i + ∫ s in a..b, base s * (8 * dFun s) ^ i) := by
  intro gs
  induction gs with
  | nil => intro _ _ hg; exact False.elim hg
  | cons s0 rest ih =>
    cases rest with
    | nil =>
      intro a b hg ok acc prev hacc _ dFun base res i hi
      obtain ⟨ha, hb⟩ := hg
      have hab : a = b := ha.symm.trans hb
      subst hab
      exact ⟨IntervalIntegrable.refl, by simp only [intervalIntegral.integral_same, add_zero]; exact hacc i hi⟩
    | cons s1 rest' =>
      intro a b hg ok acc prev hacc hok dFun base res i hi
      obtain ⟨ha, hle, hdy, hrest⟩ := hg
      subst ha
      unfold runWoutLoop at hok
      dsimp only [res, runWoutLoop] at hok hi ⊢
      set smIv := (Iv.add (Iv.pt s0) (Iv.pt s1)).divNat 2
      set sIv : Iv := ⟨s0, s1⟩
      set um := alpIv.add (betIv.mul smIv)
      set dm := chebEvalIv 26 cZ um
      set d8m := eightIv.mul dm
      set km := polyEvalIv kc dm
      set hsm := halfIv.mul smIv
      set wArgM := negInv50Iv.mul (hsm.mul (twoMid.add hsm))
      set wm := wArgM.exp
      set eArgM := dm.sq.neg
      set wem := (wm.mul eArgM.exp).divPos km
      set sJ := Jet2.var sIv
      set uJ := (Jet2.const alpIv).add ((Jet2.const betIv).mul sJ)
      set dJ := chebEvalJet2 26 cZ uJ
      set d8J := (Jet2.const eightIv).mul dJ
      set kJ := polyEvalJet2 kc dJ
      set hsJ := (Jet2.const halfIv).mul sJ
      set wArgJ := (Jet2.const negInv50Iv).mul (hsJ.mul ((Jet2.const twoMid).add hsJ))
      set wJ := wArgJ.exp
      set eArgJ := dJ.sq.neg
      set weJ := (wJ.mul eArgJ.exp).divPos kJ
      have hok_step : (ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v &&
          isPosIv km && isPosIv kJ.v && isPosIv kJ.v.sq) = true := by
        by_contra hf
        have hfalse : (ok && isExpOk wArgM && isExpOk eArgM && isExpOk wArgJ.v && isExpOk eArgJ.v &&
            isPosIv km && isPosIv kJ.v && isPosIv kJ.v.sq) = false := Bool.eq_false_iff.mpr hf
        have hkeep : ∀ (l : List SN) (as : List Iv),
            (runWoutLoop cZ kc halfIv twoMid alpIv betIv l (false, as)).1 = false := by
          intro l; induction l with
          | nil => intro _; rfl
          | cons _ r ih' => cases r with
            | nil => intro _; rfl
            | cons _ _ => intro _; unfold runWoutLoop; simp [ih']
        rw [hfalse, hkeep] at hok; exact Bool.false_ne_true hok
      simp only [Bool.and_eq_true] at hok_step
      obtain ⟨⟨⟨⟨⟨⟨⟨_, he1⟩, he2⟩, he3⟩, he4⟩, hp1⟩, hp2⟩, hp3⟩ := hok_step
      set sm : ℝ := (s0.toReal + s1.toReal) / 2
      have hsm_has : smIv.Has sm := by
        have h1 := (Iv.Has.pt (a := s0)).add (Iv.Has.pt (a := s1))
        simpa only [sm, Nat.cast_ofNat] using h1.divNat (k := 2) (by norm_num)
      have hum_has : um.Has (alp + bet * sm) := halp.add (hbet.mul hsm_has)
      have hdm_has : dm.Has (dFun sm) := chebEvalIv_sound (by norm_num) hc hum_has
      have hd8m_has : d8m.Has (8 * dFun sm) := eightIv_sound.mul hdm_has
      have hkm_has : km.Has (evalPolySN kc (dFun sm)) := polyEvalIv_sound kc hdm_has
      have hhsm_has : hsm.Has (half * sm) := hhalf.mul hsm_has
      have hwArgM_has : wArgM.Has (-(1 / 50 : ℝ) * ((half * sm) * (2 * mid + half * sm))) :=
        negInv50Iv_sound.mul (hhsm_has.mul (htwoMid.add hhsm_has))
      have hwm_has : wm.Has (Real.exp (-(1 / 50 : ℝ) * ((half * sm) * (2 * mid + half * sm)))) :=
        hwArgM_has.exp (isExpOk_spec he1)
      have heArgM_has : eArgM.Has (-((dFun sm) ^ 2)) := hdm_has.sq.neg
      have hwem_has : wem.Has (base sm) :=
        (hwm_has.mul (heArgM_has.exp (isExpOk_spec he2))).divPos hkm_has (isPosIv_spec hp1)
      have hsJ_has : sJ.Has id s0.toReal s1.toReal := Jet2.Has.var (fun s hs => hs)
      have huJ_has : uJ.Has (fun s => alp + bet * s) s0.toReal s1.toReal :=
        (Jet2.Has.const halp).add ((Jet2.Has.const hbet).mul hsJ_has)
      have hdJ_has : dJ.Has dFun s0.toReal s1.toReal := chebEvalJet2_has (by norm_num) hc huJ_has
      have hd8J_has : d8J.Has (fun s => 8 * dFun s) s0.toReal s1.toReal :=
        (Jet2.Has.const eightIv_sound).mul hdJ_has
      have hkJ_has : kJ.Has (fun s => evalPolySN kc (dFun s)) s0.toReal s1.toReal :=
        polyEvalJet2_sound kc hdJ_has
      have hhsJ_has : hsJ.Has (fun s => half * s) s0.toReal s1.toReal :=
        (Jet2.Has.const hhalf).mul hsJ_has
      have hwArgJ_has : wArgJ.Has (fun s => -(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s))) s0.toReal s1.toReal :=
        (Jet2.Has.const negInv50Iv_sound).mul (hhsJ_has.mul ((Jet2.Has.const htwoMid).add hhsJ_has))
      have hwJ_has : wJ.Has (fun s => Real.exp (-(1 / 50 : ℝ) * ((half * s) * (2 * mid + half * s)))) s0.toReal s1.toReal :=
        hwArgJ_has.exp (isExpOk_spec he3)
      have heArgJ_has : eArgJ.Has (fun s => -((dFun s) ^ 2)) s0.toReal s1.toReal := hdJ_has.sq.neg
      have hweJ_on : Jet2On weJ base s0.toReal s1.toReal :=
        (Jet2On.of_has (hwJ_has.mul (heArgJ_has.exp (isExpOk_spec he4)))).divPos
          (Jet2On.of_has hkJ_has) (isPosIv_spec hp2) (isPosIv_spec hp3)
      have hupd := updateMoments_sound hle hdy hd8m_has (Jet2On.of_has hd8J_has) 0 acc prev
        (by simpa using hacc) (by simpa using hwem_has) (by simpa using hweJ_on)
      have hnext := ih hrest _ (updateMoments (SN.sub s1 s0).mag d8m d8J acc wem weJ)
        (fun k => prev k + ∫ s in s0.toReal..s1.toReal, base s * (8 * dFun s) ^ k)
        (by simpa using hupd) hok i hi
      obtain ⟨Kp, hKp⟩ := jet2On_pow (Jet2On.of_has hd8J_has) i
      have hint_seg : IntervalIntegrable (fun s => base s * (8 * dFun s) ^ i) volume s0.toReal s1.toReal :=
        intervalIntegrable_of_jet2On (hweJ_on.mul hKp) hle
      have hint_all : IntervalIntegrable (fun s => base s * (8 * dFun s) ^ i) volume s0.toReal b :=
        hint_seg.trans hnext.1
      have hadj := intervalIntegral.integral_add_adjacent_intervals hint_seg hnext.1
      have heq : prev i + (∫ s in s0.toReal..s1.toReal, base s * (8 * dFun s) ^ i) +
          (∫ s in s1.toReal..b, base s * (8 * dFun s) ^ i) =
          prev i + ∫ s in s0.toReal..b, base s * (8 * dFun s) ^ i := by
        rw [add_assoc, hadj]
      exact ⟨hint_all, heq ▸ hnext.2⟩

private theorem cZeroIv_sound (bi : Fin 6) (j : Fin 26) :
    (cZeroIv bi j).Has (if j.val = 0 then 0 else large.coeff bi.castSucc.castSucc j) := by
  unfold cZeroIv
  split_ifs with h0
  · exact Iv.Has.zero
  · rw [large_coeff_eq_e28]
    have hE : (E28N : ℝ) = (10 : ℝ) ^ 28 := by norm_num [E28N]
    rw [hE]
    exact intDiv28Iv_sound _

private theorem curve_sub_c0_eq (bi : Fin 6) (x : ℝ) :
    large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26) =
      ∑ j : Fin 26, (if j.val = 0 then 0 else large.coeff bi.castSucc.castSucc j) *
        Reference.mode (large.arg bi.castSucc.castSucc x) j.val := by
  unfold Model.curve
  change (∑ j : Fin 26, large.coeff bi.castSucc.castSucc j * Reference.mode (large.arg bi.castSucc.castSucc x) j.val) -
      large.coeff bi.castSucc.castSucc (0 : Fin 26) = _
  have h0 : ∑ j : Fin 26, (if j.val = 0 then large.coeff bi.castSucc.castSucc j else 0) *
      Reference.mode (large.arg bi.castSucc.castSucc x) j.val = large.coeff bi.castSucc.castSucc (0 : Fin 26) := by
    rw [Finset.sum_eq_single (0 : Fin 26)]
    · simp [Reference.mode]
    · intro b _ hb; have : b.val ≠ 0 := fun h => hb (Fin.ext h); simp [this]
    · intro h; exact False.elim (h (Finset.mem_univ _))
  rw [← h0, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  by_cases hj : j.val = 0 <;> simp [hj]

private theorem lRef_eq (bi : Fin 6) : MomentsCore.lRefE28 bi = ValueSecondPrice.lRefE28 bi.castSucc.castSucc := by
  fin_cases bi <;> rfl

private theorem rRef_eq (bi : Fin 6) : MomentsCore.rRefE28 bi = ValueSecondPrice.rRefE28 bi.castSucc.castSucc := by
  fin_cases bi <;> rfl

open private large_first_eq large_last_eq large_cuts_eq_e28 cutE28 from Discharge.ValueSecondCheb in
theorem large_arg_eq (i : Fin 8) (x : ℝ) :
    large.arg i x = 2 * (x - (ValueSecondPrice.lRefE28 i : ℝ) / (E28N : ℝ)) /
      (((ValueSecondPrice.rRefE28 i : ℝ) - (ValueSecondPrice.lRefE28 i : ℝ)) / (E28N : ℝ)) - 1 := by
  have hl : Fin.cons (α := fun _ => ℝ) large.first large.cuts i = (ValueSecondPrice.lRefE28 i : ℝ) / (E28N : ℝ) := by
      rcases i with ⟨i, hi⟩
      match i, hi with
      | 0, _ => change large.first = _; rw [large_first_eq]; norm_num [ValueSecondPrice.lRefE28, E28N, Matrix.cons_val]
      | 1, _ => change large.cuts 0 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.lRefE28, E28N, Matrix.cons_val]
      | 2, _ => change large.cuts 1 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.lRefE28, E28N, Matrix.cons_val]
      | 3, _ => change large.cuts 2 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.lRefE28, E28N, Matrix.cons_val]
      | 4, _ => change large.cuts 3 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.lRefE28, E28N, Matrix.cons_val]
      | 5, _ => change large.cuts 4 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.lRefE28, E28N, Matrix.cons_val]
      | 6, _ => change large.cuts 5 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.lRefE28, E28N, Matrix.cons_val]
      | 7, _ => change large.cuts 6 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.lRefE28, E28N, Matrix.cons_val]
  have hr : stop large.cuts large.last i = (ValueSecondPrice.rRefE28 i : ℝ) / (E28N : ℝ) := by
      rcases i with ⟨i, hi⟩
      match i, hi with
      | 0, _ => change large.cuts 0 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.rRefE28, E28N, Matrix.cons_val]
      | 1, _ => change large.cuts 1 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.rRefE28, E28N, Matrix.cons_val]
      | 2, _ => change large.cuts 2 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.rRefE28, E28N, Matrix.cons_val]
      | 3, _ => change large.cuts 3 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.rRefE28, E28N, Matrix.cons_val]
      | 4, _ => change large.cuts 4 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.rRefE28, E28N, Matrix.cons_val]
      | 5, _ => change large.cuts 5 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.rRefE28, E28N, Matrix.cons_val]
      | 6, _ => change large.cuts 6 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, ValueSecondPrice.rRefE28, E28N, Matrix.cons_val]
      | 7, _ => change large.last = _; rw [large_last_eq]; norm_num [ValueSecondPrice.rRefE28, E28N, Matrix.cons_val]
  unfold Model.arg
  dsimp only
  rw [hl, hr, sub_div]

private theorem arg_affine_eq (bi : Fin 6) (loE hiE : ℤ) (s : ℝ) :
    let lo : ℝ := (loE : ℝ) / (E28N : ℝ)
    let hi : ℝ := (hiE : ℝ) / (E28N : ℝ)
    let mid : ℝ := (lo + hi) / 2
    let half : ℝ := (hi - lo) / 2
    let alp : ℝ := ((loE + hiE - MomentsCore.lRefE28 bi - MomentsCore.rRefE28 bi : ℤ) : ℝ) / (E28N : ℝ) / (((MomentsCore.rRefE28 bi - MomentsCore.lRefE28 bi : ℤ) : ℝ) / (E28N : ℝ))
    let bet : ℝ := ((hiE - loE : ℤ) : ℝ) / (E28N : ℝ) / (((MomentsCore.rRefE28 bi - MomentsCore.lRefE28 bi : ℤ) : ℝ) / (E28N : ℝ))
    large.arg bi.castSucc.castSucc (mid + half * s) = alp + bet * s := by
  intro lo hi mid half alp bet
  rw [large_arg_eq, ← lRef_eq, ← rRef_eq]
  have hE : (E28N : ℝ) ≠ 0 := by unfold E28N; norm_num
  have hRL : ((MomentsCore.rRefE28 bi : ℝ) - (MomentsCore.lRefE28 bi : ℝ)) ≠ 0 := by
    fin_cases bi <;> (unfold MomentsCore.rRefE28 MomentsCore.lRefE28; norm_num)
  unfold alp bet mid half lo hi
  push_cast
  field_simp [hE, hRL]; ring

private theorem evalMinPiece_sound (bi : Fin 6) (hok : (evalMinPiece bi).1 = true) :
    (evalMinPiece bi).2.length = 20 ∧
    ∀ m : Fin 20,
      ((evalMinPiece bi).2.getD m.val Iv.zero).Has
        (∫ x in ((loInE28 bi : ℝ) / (E28N : ℝ))..((hiInE28 bi : ℝ) / (E28N : ℝ)),
          (sourcePDF x / sourcePDF (((loInE28 bi : ℝ) + (hiInE28 bi : ℝ)) / (2 * 10 ^ 28))) *
            Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2) / 2) *
            (8 * (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val) := by
  unfold evalMinPiece at hok ⊢
  dsimp only at hok ⊢
  set loE := loInE28 bi; set hiE := hiInE28 bi
  set lR := MomentsCore.lRefE28 bi; set rR := MomentsCore.rRefE28 bi
  set midIv := (intDiv28Iv loE |>.add (intDiv28Iv hiE)).divNat 2
  set halfIv := (intDiv28Iv hiE |>.sub (intDiv28Iv loE)).divNat 2
  set twoMid := midIv.add midIv
  set denR := intDiv28Iv (rR - lR)
  set alpIv := (intDiv28Iv (loE + hiE - lR - rR)).divPos denR
  set betIv := (intDiv28Iv (hiE - loE)).divPos denR
  have hdenPos : isPosIv denR = true := by
    by_contra hf
    have hfalse : isPosIv denR = false := Bool.eq_false_iff.mpr hf
    have hkeep : ∀ (l : List SN) (as : List Iv),
        (runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv l (false, as)).1 = false := by
      intro l; induction l with
      | nil => intro _; rfl
      | cons _ r ih' => cases r with
        | nil => intro _; rfl
        | cons _ _ => intro _; unfold runMinLoop; simp [ih']
    rw [hfalse, hkeep] at hok; exact Bool.false_ne_true hok
  have hE28 : (E28N : ℝ) = (10 : ℝ) ^ 28 := by unfold E28N; norm_num
  set lo : ℝ := (loE : ℝ) / (E28N : ℝ)
  set hi : ℝ := (hiE : ℝ) / (E28N : ℝ)
  set mid : ℝ := (lo + hi) / 2
  set half : ℝ := (hi - lo) / 2
  set alp : ℝ := ((loE + hiE - lR - rR : ℤ) : ℝ) / (E28N : ℝ) / (((rR - lR : ℤ) : ℝ) / (E28N : ℝ))
  set bet : ℝ := ((hiE - loE : ℤ) : ℝ) / (E28N : ℝ) / (((rR - lR : ℤ) : ℝ) / (E28N : ℝ))
  have hlo : (intDiv28Iv loE).Has lo := by unfold lo; rw [hE28]; exact intDiv28Iv_sound loE
  have hhi : (intDiv28Iv hiE).Has hi := by unfold hi; rw [hE28]; exact intDiv28Iv_sound hiE
  have hmid : midIv.Has mid := by simpa [mid, Nat.cast_ofNat] using (hlo.add hhi).divNat (k := 2) (by norm_num)
  have hhalf : halfIv.Has half := by simpa [half, Nat.cast_ofNat] using (hhi.sub hlo).divNat (k := 2) (by norm_num)
  have htwoMid : twoMid.Has (2 * mid) := by simpa [two_mul] using hmid.add hmid
  have hdenR : denR.Has (((rR - lR : ℤ) : ℝ) / (E28N : ℝ)) := by rw [hE28]; exact intDiv28Iv_sound (rR - lR)
  have hnumA : (intDiv28Iv (loE + hiE - lR - rR)).Has (((loE + hiE - lR - rR : ℤ) : ℝ) / (E28N : ℝ)) := by
    rw [hE28]; exact intDiv28Iv_sound _
  have hnumB : (intDiv28Iv (hiE - loE)).Has (((hiE - loE : ℤ) : ℝ) / (E28N : ℝ)) := by
    rw [hE28]; exact intDiv28Iv_sound _
  have halp : alpIv.Has alp := hnumA.divPos hdenR (isPosIv_spec hdenPos)
  have hbet : betIv.Has bet := hnumB.divPos hdenR (isPosIv_spec hdenPos)
  have hlen : (runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv (ValueFirstMatrix.MomentsCore.mkSGrid (nPanelsHalf bi))
      (isPosIv denR, List.replicate 20 Iv.zero)).2.length = 20 := by
    rw [runMinLoop_length, List.length_replicate]
  refine ⟨by rw [List.length_map, hlen], fun m => ?_⟩
  have hloop := runMinLoop_sound (cZeroIv_sound bi) hhalf htwoMid halp hbet
    (ValueFirstMatrix.MomentsCore.mkSGrid (nPanelsHalf bi)) (validGrid_mkSGrid (nPanelsHalf bi) (nPanels_dvd bi))
    (isPosIv denR) (List.replicate 20 Iv.zero) (fun _ => 0)
    (fun i hi' => by simp only [List.getElem_replicate]; exact Iv.Has.zero) hok m.val (by rw [hlen]; exact m.isLt)
  have hm_lt : m.val < ((runMinLoop (cZeroIv bi) halfIv twoMid alpIv betIv (ValueFirstMatrix.MomentsCore.mkSGrid (nPanelsHalf bi))
      (isPosIv denR, List.replicate 20 Iv.zero)).2.map (halfIv.mul ·)).length := by
    rw [List.length_map, hlen]; exact m.isLt
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hm_lt, Option.getD_some, List.getElem_map]
  have hmul := hhalf.mul hloop
  simp only [zero_add] at hmul
  have hlo_lt_hi : lo < hi := by
    unfold lo hi loE hiE E28N; fin_cases bi <;> (unfold loInE28 hiInE28; norm_num)
  have hmid_eq : mid = ((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 28) := by
    unfold mid lo hi E28N; ring
  have hchg := integral_change_mid_half hlo_lt_hi (fun x =>
    (sourcePDF x / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 28))) *
      Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2) / 2) *
      (8 * (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val)
  have hintegrand : ∀ s : ℝ,
      Real.exp (-(1 / 50 : ℝ) * (half * s * (2 * mid + half * s))) *
          Real.exp (-(1 / 2 : ℝ) * (∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
            Reference.mode (alp + bet * s) k.val) ^ 2) *
          (8 * ∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
            Reference.mode (alp + bet * s) k.val) ^ m.val =
      (sourcePDF (mid + half * s) / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 28))) *
        Real.exp (-((large.curve bi.castSucc.castSucc (mid + half * s) - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2) / 2) *
        (8 * (large.curve bi.castSucc.castSucc (mid + half * s) - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val := fun s => by
    rw [← hmid_eq, sourcePDF_shift_mid mid (half * s), mul_div_cancel_left₀ _ (sourcePDF_pos mid).ne']
    rw [curve_sub_c0_eq bi (mid + half * s), arg_affine_eq bi loE hiE s]
    congr 2; congr 1; ring
  have heq : half * (∫ s in (-1 : ℝ)..1,
      Real.exp (-(1 / 50 : ℝ) * (half * s * (2 * mid + half * s))) *
        Real.exp (-(1 / 2 : ℝ) * (∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
          Reference.mode (alp + bet * s) k.val) ^ 2) *
        (8 * ∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
          Reference.mode (alp + bet * s) k.val) ^ m.val) =
      ∫ x in lo..hi,
        (sourcePDF x / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 28))) *
          Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2) / 2) *
          (8 * (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val := by
    rw [← hchg]; congr 1; exact intervalIntegral.integral_congr fun s _ => hintegrand s
  exact heq ▸ hmul

private theorem evalWoutPiece_sound (bi : Fin 6) (hok : (evalWoutPiece bi).1 = true) :
    (evalWoutPiece bi).2.length = 27 ∧
    ∀ m : Fin 27,
      ((evalWoutPiece bi).2.getD m.val Iv.zero).Has
        (∫ x in ((loOutE28 bi : ℝ) / (E28N : ℝ))..((hiOutE28 bi : ℝ) / (E28N : ℝ)),
          (sourcePDF x / sourcePDF (((loOutE28 bi : ℝ) + (hiOutE28 bi : ℝ)) / (2 * 10 ^ 28))) *
            Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2)) /
            evalPolySN (kLoSNData bi) (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) *
            (8 * (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val) := by
  unfold evalWoutPiece at hok ⊢
  dsimp only at hok ⊢
  set loE := loOutE28 bi; set hiE := hiOutE28 bi
  set lR := MomentsCore.lRefE28 bi; set rR := MomentsCore.rRefE28 bi
  set midIv := (intDiv28Iv loE |>.add (intDiv28Iv hiE)).divNat 2
  set halfIv := (intDiv28Iv hiE |>.sub (intDiv28Iv loE)).divNat 2
  set twoMid := midIv.add midIv
  set denR := intDiv28Iv (rR - lR)
  set alpIv := (intDiv28Iv (loE + hiE - lR - rR)).divPos denR
  set betIv := (intDiv28Iv (hiE - loE)).divPos denR
  have hdenPos : isPosIv denR = true := by
    by_contra hf
    have hfalse : isPosIv denR = false := Bool.eq_false_iff.mpr hf
    have hkeep : ∀ (l : List SN) (as : List Iv),
        (runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv l (false, as)).1 = false := by
      intro l; induction l with
      | nil => intro _; rfl
      | cons _ r ih' => cases r with
        | nil => intro _; rfl
        | cons _ _ => intro _; unfold runWoutLoop; simp [ih']
    rw [hfalse, hkeep] at hok; exact Bool.false_ne_true hok
  have hE28 : (E28N : ℝ) = (10 : ℝ) ^ 28 := by unfold E28N; norm_num
  set lo : ℝ := (loE : ℝ) / (E28N : ℝ)
  set hi : ℝ := (hiE : ℝ) / (E28N : ℝ)
  set mid : ℝ := (lo + hi) / 2
  set half : ℝ := (hi - lo) / 2
  set alp : ℝ := ((loE + hiE - lR - rR : ℤ) : ℝ) / (E28N : ℝ) / (((rR - lR : ℤ) : ℝ) / (E28N : ℝ))
  set bet : ℝ := ((hiE - loE : ℤ) : ℝ) / (E28N : ℝ) / (((rR - lR : ℤ) : ℝ) / (E28N : ℝ))
  have hlo : (intDiv28Iv loE).Has lo := by unfold lo; rw [hE28]; exact intDiv28Iv_sound loE
  have hhi : (intDiv28Iv hiE).Has hi := by unfold hi; rw [hE28]; exact intDiv28Iv_sound hiE
  have hmid : midIv.Has mid := by simpa [mid, Nat.cast_ofNat] using (hlo.add hhi).divNat (k := 2) (by norm_num)
  have hhalf : halfIv.Has half := by simpa [half, Nat.cast_ofNat] using (hhi.sub hlo).divNat (k := 2) (by norm_num)
  have htwoMid : twoMid.Has (2 * mid) := by simpa [two_mul] using hmid.add hmid
  have hdenR : denR.Has (((rR - lR : ℤ) : ℝ) / (E28N : ℝ)) := by rw [hE28]; exact intDiv28Iv_sound (rR - lR)
  have hnumA : (intDiv28Iv (loE + hiE - lR - rR)).Has (((loE + hiE - lR - rR : ℤ) : ℝ) / (E28N : ℝ)) := by
    rw [hE28]; exact intDiv28Iv_sound _
  have hnumB : (intDiv28Iv (hiE - loE)).Has (((hiE - loE : ℤ) : ℝ) / (E28N : ℝ)) := by
    rw [hE28]; exact intDiv28Iv_sound _
  have halp : alpIv.Has alp := hnumA.divPos hdenR (isPosIv_spec hdenPos)
  have hbet : betIv.Has bet := hnumB.divPos hdenR (isPosIv_spec hdenPos)
  have hlen : (runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv (ValueFirstMatrix.MomentsCore.mkSGrid (nPanelsHalf bi))
      (isPosIv denR, List.replicate 27 Iv.zero)).2.length = 27 := by
    rw [runWoutLoop_length, List.length_replicate]
  refine ⟨by rw [List.length_map, hlen], fun m => ?_⟩
  have hloop := (runWoutLoop_sound (cZeroIv_sound bi) hhalf htwoMid halp hbet
    (ValueFirstMatrix.MomentsCore.mkSGrid (nPanelsHalf bi)) (validGrid_mkSGrid (nPanelsHalf bi) (nPanels_dvd bi))
    (isPosIv denR) (List.replicate 27 Iv.zero) (fun _ => 0)
    (fun i hi' => by simp only [List.getElem_replicate]; exact Iv.Has.zero) hok m.val (by rw [hlen]; exact m.isLt)).2
  have hm_lt : m.val < ((runWoutLoop (cZeroIv bi) (kLoSNData bi) halfIv twoMid alpIv betIv (ValueFirstMatrix.MomentsCore.mkSGrid (nPanelsHalf bi))
      (isPosIv denR, List.replicate 27 Iv.zero)).2.map (halfIv.mul ·)).length := by
    rw [List.length_map, hlen]; exact m.isLt
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hm_lt, Option.getD_some, List.getElem_map]
  have hmul := hhalf.mul hloop
  simp only [zero_add] at hmul
  have hlo_lt_hi : lo < hi := by
    unfold lo hi loE hiE E28N; fin_cases bi <;> (unfold loOutE28 hiOutE28; norm_num)
  have hmid_eq : mid = ((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 28) := by
    unfold mid lo hi E28N; ring
  have hchg := integral_change_mid_half hlo_lt_hi (fun x =>
    (sourcePDF x / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 28))) *
      Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2)) /
      evalPolySN (kLoSNData bi) (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) *
      (8 * (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val)
  have hintegrand : ∀ s : ℝ,
      Real.exp (-(1 / 50 : ℝ) * (half * s * (2 * mid + half * s))) *
          Real.exp (-((∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
            Reference.mode (alp + bet * s) k.val) ^ 2)) /
          evalPolySN (kLoSNData bi) (∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
            Reference.mode (alp + bet * s) k.val) *
          (8 * ∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
            Reference.mode (alp + bet * s) k.val) ^ m.val =
      (sourcePDF (mid + half * s) / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 28))) *
        Real.exp (-((large.curve bi.castSucc.castSucc (mid + half * s) - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2)) /
        evalPolySN (kLoSNData bi) (large.curve bi.castSucc.castSucc (mid + half * s) - large.coeff bi.castSucc.castSucc (0 : Fin 26)) *
        (8 * (large.curve bi.castSucc.castSucc (mid + half * s) - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val := fun s => by
    rw [← hmid_eq, sourcePDF_shift_mid mid (half * s), mul_div_cancel_left₀ _ (sourcePDF_pos mid).ne']
    rw [curve_sub_c0_eq bi (mid + half * s), arg_affine_eq bi loE hiE s]
  have heq : half * (∫ s in (-1 : ℝ)..1,
      Real.exp (-(1 / 50 : ℝ) * (half * s * (2 * mid + half * s))) *
        Real.exp (-((∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
          Reference.mode (alp + bet * s) k.val) ^ 2)) /
        evalPolySN (kLoSNData bi) (∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
          Reference.mode (alp + bet * s) k.val) *
        (8 * ∑ k : Fin 26, (if k.val = 0 then 0 else large.coeff bi.castSucc.castSucc k) *
          Reference.mode (alp + bet * s) k.val) ^ m.val) =
      ∫ x in lo..hi,
        (sourcePDF x / sourcePDF (((loE : ℝ) + (hiE : ℝ)) / (2 * 10 ^ 28))) *
          Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2)) /
          evalPolySN (kLoSNData bi) (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) *
          (8 * (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val := by
    rw [← hchg]; congr 1; exact intervalIntegral.integral_congr fun s _ => hintegrand s
  exact heq ▸ hmul

private theorem pdfIn_precond (bi : Fin 6) :
    200 * sBand bi.val * (10 ^ 53) ≤ (loInE28 bi + hiInE28 bi).natAbs ^ 2 ∧
    10 ^ 21 ≤ ScalarIntegrals.Fixed.decay
      ((loInE28 bi + hiInE28 bi).natAbs * (loInE28 bi + hiInE28 bi).natAbs - 200 * sBand bi.val * (10 ^ 53))
      (200 * (10 ^ 56)) := by
  fin_cases bi <;> decide +kernel

private theorem pdfOut_precond (bi : Fin 6) :
    200 * sBand bi.val * (10 ^ 53) ≤ (loOutE28 bi + hiOutE28 bi).natAbs ^ 2 ∧
    10 ^ 21 ≤ ScalarIntegrals.Fixed.decay
      ((loOutE28 bi + hiOutE28 bi).natAbs * (loOutE28 bi + hiOutE28 bi).natAbs - 200 * sBand bi.val * (10 ^ 53))
      (200 * (10 ^ 56)) := by
  fin_cases bi <;> decide +kernel

private theorem checkList_entry {pDn pUp : ℕ} {fact : Bool} {start : ℕ}
    {xs : List Iv} {ys : List SIv}
    (h : checkListScaled128 pDn pUp fact start (8 ^ start) xs ys = true)
    {i : ℕ} (hi : i < xs.length) :
    checkIvScaled128InSIv (xs.getD i Iv.zero) pDn pUp
      (if fact then 8 ^ (start + i) * (start + i).factorial else 8 ^ (start + i))
      (ys.getD i ⟨SNat.zero, SNat.zero⟩) = true := by
  induction xs generalizing start i ys with
  | nil => simp at hi
  | cons x xs ih =>
    cases ys with
    | nil => simp [checkListScaled128] at h
    | cons y ys =>
      rw [checkListScaled128, Bool.and_eq_true] at h
      cases i with
      | zero => simpa [List.getD] using h.1
      | succ i =>
        have tail := h.2
        rw [← pow_succ] at tail
        have hi' : i < xs.length := by simpa using hi
        have recStep := ih tail hi'
        rw [Nat.succ_add] at recStep
        exact recStep

private theorem checkPieceMoments_extract_in (bi : Fin 6) (hchk : checkPieceMoments bi = true) :
    let (pDn, pUp) := pdfMidScaled128 (loInE28 bi) (hiInE28 bi) (sBand bi.val)
    let (okIn, minIvs) := evalMinPiece bi
    okIn = true ∧
    ∀ m : Fin 20, checkIvScaled128InSIv (minIvs.getD m.val Iv.zero) pDn pUp
      (8 ^ m.val * m.val.factorial) ((mInZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩) = true := by
  unfold checkPieceMoments at hchk
  dsimp only at hchk
  set pIn := pdfMidScaled128 (loInE28 bi) (hiInE28 bi) (sBand bi.val)
  set evIn := evalMinPiece bi
  have hlenI : evIn.2.length = 20 := by
    unfold evIn evalMinPiece; dsimp only; rw [List.length_map, runMinLoop_length, List.length_replicate]
  simp only [Bool.and_eq_true] at hchk
  refine ⟨hchk.1.1.1, ?_⟩
  intro m
  have hi : m.val < evIn.2.length := by rw [hlenI]; exact m.isLt
  have entry := checkList_entry (start := 0) hchk.1.2 hi
  simp only [Nat.zero_add] at entry
  exact entry

private theorem checkPieceMoments_extract_out (bi : Fin 6) (hchk : checkPieceMoments bi = true) :
    let (pDn, pUp) := pdfMidScaled128 (loOutE28 bi) (hiOutE28 bi) (sBand bi.val)
    let (okOut, woutIvs) := evalWoutPiece bi
    okOut = true ∧
    ∀ m : Fin 27, checkIvScaled128InSIv (woutIvs.getD m.val Iv.zero) pDn pUp
      (8 ^ m.val) ((wOutZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩) = true := by
  unfold checkPieceMoments at hchk
  dsimp only at hchk
  set pOut := pdfMidScaled128 (loOutE28 bi) (hiOutE28 bi) (sBand bi.val)
  set evOut := evalWoutPiece bi
  have hlenI : evOut.2.length = 27 := by
    unfold evOut evalWoutPiece; dsimp only; rw [List.length_map, runWoutLoop_length, List.length_replicate]
  simp only [Bool.and_eq_true] at hchk
  refine ⟨hchk.1.1.2, ?_⟩
  intro m
  have hi : m.val < evOut.2.length := by rw [hlenI]; exact m.isLt
  have entry := checkList_entry (start := 0) hchk.2 hi
  simp only [Nat.zero_add] at entry
  exact entry

theorem mInZ_sound_of_check (bi : Fin 6) (hchk : checkPieceMoments bi = true) :
    ∀ m : Fin 20,
      ((mInZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩).mem
        (Real.exp ((sBand bi.val : ℝ) / 1000) *
          ∫ x in ((loInE28 bi : ℝ) / (E28N : ℝ))..((hiInE28 bi : ℝ) / (E28N : ℝ)),
            sourcePDF x * Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2) / 2) *
              (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ m.val / (m.val.factorial : ℝ)) := by
  obtain ⟨hokIn, hAll⟩ := checkPieceMoments_extract_in bi hchk
  have hev := (evalMinPiece_sound bi hokIn).2
  have hpdf := pdfMidScaled128_sound (pdfIn_precond bi).1 (pdfIn_precond bi).2
  intro m
  have hsd : 0 < 8 ^ m.val * m.val.factorial := Nat.mul_pos (pow_pos (by norm_num) _) (Nat.factorial_pos _)
  have hmem := checkIvScaled128InSIv_sound (hAll m) (hev m) hpdf.1 hpdf.2 hsd
  set pmid := sourcePDF (((loInE28 bi : ℝ) + (hiInE28 bi : ℝ)) / (2 * 10 ^ 28))
  have hpmid_pos : pmid ≠ 0 := (sourcePDF_pos _).ne'
  have hfact_ne : (m.val.factorial : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  have h8_ne : (8 : ℝ) ^ m.val ≠ 0 := pow_ne_zero _ (by norm_num)
  have heq : (∫ x in ((loInE28 bi : ℝ) / (E28N : ℝ))..((hiInE28 bi : ℝ) / (E28N : ℝ)),
        (sourcePDF x / pmid) * Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2) / 2) *
          (8 * (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val) *
      (pmid * Real.exp ((sBand bi.val : ℝ) / 1000)) / ((8 ^ m.val * m.val.factorial : ℕ) : ℝ) =
      Real.exp ((sBand bi.val : ℝ) / 1000) *
        ∫ x in ((loInE28 bi : ℝ) / (E28N : ℝ))..((hiInE28 bi : ℝ) / (E28N : ℝ)),
          sourcePDF x * Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2) / 2) *
            (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ m.val / (m.val.factorial : ℝ) := by
    rw [mul_div_assoc, ← intervalIntegral.integral_mul_const, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun x _ => ?_
    rw [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, mul_pow]
    field_simp [hpmid_pos, hfact_ne, h8_ne]
  exact heq ▸ hmem

theorem wOutZ_sound_of_check (bi : Fin 6) (hchk : checkPieceMoments bi = true) :
    ∀ m : Fin 27,
      ((wOutZ bi.val).getD m.val ⟨SNat.zero, SNat.zero⟩).mem
        (Real.exp ((sBand bi.val : ℝ) / 1000) *
          ∫ x in ((loOutE28 bi : ℝ) / (E28N : ℝ))..((hiOutE28 bi : ℝ) / (E28N : ℝ)),
            sourcePDF x * Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2)) /
              evalPolySN (kLoSNData bi) (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) *
              (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ m.val) := by
  obtain ⟨hokOut, hAll⟩ := checkPieceMoments_extract_out bi hchk
  have hev := (evalWoutPiece_sound bi hokOut).2
  have hpdf := pdfMidScaled128_sound (pdfOut_precond bi).1 (pdfOut_precond bi).2
  intro m
  have hsd : 0 < 8 ^ m.val := pow_pos (by norm_num) _
  have hmem := checkIvScaled128InSIv_sound (hAll m) (hev m) hpdf.1 hpdf.2 hsd
  set pmid := sourcePDF (((loOutE28 bi : ℝ) + (hiOutE28 bi : ℝ)) / (2 * 10 ^ 28))
  have hpmid_pos : pmid ≠ 0 := (sourcePDF_pos _).ne'
  have h8_ne : (8 : ℝ) ^ m.val ≠ 0 := pow_ne_zero _ (by norm_num)
  have heq : (∫ x in ((loOutE28 bi : ℝ) / (E28N : ℝ))..((hiOutE28 bi : ℝ) / (E28N : ℝ)),
        (sourcePDF x / pmid) * Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2)) /
          evalPolySN (kLoSNData bi) (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) *
          (8 * (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26))) ^ m.val) *
      (pmid * Real.exp ((sBand bi.val : ℝ) / 1000)) / ((8 ^ m.val : ℕ) : ℝ) =
      Real.exp ((sBand bi.val : ℝ) / 1000) *
        ∫ x in ((loOutE28 bi : ℝ) / (E28N : ℝ))..((hiOutE28 bi : ℝ) / (E28N : ℝ)),
          sourcePDF x * Real.exp (-((large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ 2)) /
            evalPolySN (kLoSNData bi) (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) *
            (large.curve bi.castSucc.castSucc x - large.coeff bi.castSucc.castSucc (0 : Fin 26)) ^ m.val := by
    rw [mul_div_assoc, ← intervalIntegral.integral_mul_const, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun x _ => ?_
    rw [Nat.cast_pow, Nat.cast_ofNat, mul_pow]
    field_simp [hpmid_pos, h8_ne]
  exact heq ▸ hmem

theorem mIn0Even_sound_of_check (hchk : checkPieceMoments 0 = true) :
    ∀ k : Fin 10,
      val64 (mIn0Even.getD k.val 0) ≤
        ∫ x in (0 : ℝ)..((hiInE28 0 : ℝ) / (E28N : ℝ)),
          sourcePDF x * Real.exp (-((large.curve 0 x - large.coeff 0 (0 : Fin 26)) ^ 2) / 2) *
            (large.curve 0 x - large.coeff 0 (0 : Fin 26)) ^ (2 * k.val) / ((2 * k.val).factorial : ℝ) := by
  have hm := mInZ_sound_of_check 0 hchk
  intro k
  have hmem := (hm ⟨2 * k.val, by omega⟩).1
  simp only [Fin.val_zero, Fin.castSucc_zero, sBand, loInE28, Nat.cast_zero, Int.cast_zero, zero_div,
    Real.exp_zero, one_mul] at hmem
  have hmatch : val64 (mIn0Even.getD k.val 0) ≤
      ((mInZ 0).getD (2 * k.val) ⟨SNat.zero, SNat.zero⟩).lo.toReal := by
    have hchkM : (List.finRange 10).all (fun j : Fin 10 =>
        let lo := ((mInZ 0).getD (2 * j.val) ⟨SNat.zero, SNat.zero⟩).lo
        !lo.isNeg && decide (mIn0Even.getD j.val 0 ≤ lo.mag)) = true := by decide
    have hk := (List.all_eq_true.mp hchkM) k (List.mem_finRange k)
    simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hk
    simp only [SNat.toReal, hk.1, Bool.false_eq_true, ↓reduceIte, val64]
    exact div_le_div_of_nonneg_right (Nat.cast_le.mpr hk.2) (by unfold SC64; norm_num)
  exact hmatch.trans hmem

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.MomentsSound
