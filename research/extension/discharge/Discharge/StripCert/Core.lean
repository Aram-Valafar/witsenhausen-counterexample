import Discharge.NormalScaled
import AnchorStripPrice

/-! Soundness core for `CalibrationCells.strip.cells` (`∀ i : Block × Fin 1024, ∃ v p k, StripPrice.Cell i v p k`).
All 51 blocks (`B0..B50`) share this core and verify their 1,024 cells independently in parallel via
`decide +kernel` using `exp(33)`-scaled pure-`Nat`/`SN` arithmetic and `BinaryQCore.qEvalBox`. -/

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor Witsenhausen.Anchor.Cal
open Witsenhausen.Anchor.StripPrice
open Witsenhausen.Anchor.Discharge Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore Witsenhausen.Anchor.Discharge.NormalScaled

/-! ### Part 1: Certified `exp(33)`-scaled constants -/

private theorem expNeg3_bounds :
    (875863369300 : ℝ) / S ≤ Real.exp (-3) ∧ Real.exp (-3) ≤ (875863369375 : ℝ) / S := by
  have h1 := expNegDn_le (3 * S)
  have h2 := le_expNegUp (3 * S)
  have h3 : ((3 * S : ℕ) : ℝ) / S = 3 := by rw [Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']; norm_num
  rw [h3] at h1 h2
  have hdn : (875863369300 : ℕ) ≤ expNegDn (3 * S) := by decide +kernel
  have hup : expNegUp (3 * S) ≤ (875863369375 : ℕ) := by decide +kernel
  constructor
  · exact (div_le_div_of_nonneg_right (by exact_mod_cast hdn) S_pos.le).trans h1
  · exact h2.trans (div_le_div_of_nonneg_right (by exact_mod_cast hup) S_pos.le)

private theorem expNeg1_bounds :
    (6471803570680 : ℝ) / S ≤ Real.exp (-1) ∧ Real.exp (-1) ≤ (6471803571355 : ℝ) / S := by
  have h1 := expNegDn_le S
  have h2 := le_expNegUp S
  rw [div_self S_pos.ne'] at h1 h2
  have hdn : (6471803570680 : ℕ) ≤ expNegDn S := by decide +kernel
  have hup : expNegUp S ≤ (6471803571355 : ℕ) := by decide +kernel
  constructor
  · exact (div_le_div_of_nonneg_right (by exact_mod_cast hdn) S_pos.le).trans h1
  · exact h2.trans (div_le_div_of_nonneg_right (by exact_mod_cast hup) S_pos.le)

theorem expNeg33_bounds :
    (4658886143 : ℝ) / 10 ^ 24 ≤ Real.exp (-33) ∧ Real.exp (-33) ≤ (4658886148 : ℝ) / 10 ^ 24 := by
  have hpow : Real.exp (-33) = Real.exp (-3) ^ 11 := by rw [← Real.exp_nat_mul]; norm_num
  rw [hpow]
  have ⟨hlo, hhi⟩ := expNeg3_bounds
  have h1 : ((875863369300 : ℝ) / S) ^ 11 ≤ Real.exp (-3) ^ 11 :=
    pow_le_pow_left₀ (by unfold S; positivity) hlo 11
  have h2 : Real.exp (-3) ^ 11 ≤ ((875863369375 : ℝ) / S) ^ 11 :=
    pow_le_pow_left₀ (Real.exp_pos _).le hhi 11
  have h1' : (4658886143 : ℝ) / 10 ^ 24 ≤ ((875863369300 : ℝ) / S) ^ 11 := by unfold S; norm_num
  have h2' : ((875863369375 : ℝ) / S) ^ 11 ≤ (4658886148 : ℝ) / 10 ^ 24 := by unfold S; norm_num
  exact ⟨h1'.trans h1, h2.trans h2'⟩

theorem exp33_bounds :
    (214643579650000 : ℝ) ≤ Real.exp 33 ∧ Real.exp 33 ≤ (214643579900000 : ℝ) := by
  have ⟨hlo, hhi⟩ := expNeg33_bounds
  have hinv : Real.exp 33 = (Real.exp (-33))⁻¹ := by rw [Real.exp_neg, inv_inv]
  rw [hinv]
  constructor
  · rw [le_inv_comm₀ (by norm_num) (Real.exp_pos _)]
    exact hhi.trans (by norm_num)
  · rw [inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
    exact (by norm_num : (214643579900000 : ℝ)⁻¹ ≤ (4658886143 : ℝ) / 10 ^ 24).trans hlo

theorem exp13_bounds :
    (442413391700 : ℝ) / 10 ^ 6 ≤ Real.exp 13 ∧ Real.exp 13 ≤ (442413392300 : ℝ) / 10 ^ 6 := by
  have hpow : Real.exp (-13) = Real.exp (-3) ^ 4 * Real.exp (-1) := by
    rw [← Real.exp_nat_mul, ← Real.exp_add]; norm_num
  have ⟨h3lo, h3hi⟩ := expNeg3_bounds
  have ⟨h1lo, h1hi⟩ := expNeg1_bounds
  have hlo : (2260329406 : ℝ) / 10 ^ 15 ≤ Real.exp (-13) := by
    rw [hpow]
    have ha : ((875863369300 : ℝ) / S) ^ 4 ≤ Real.exp (-3) ^ 4 :=
      pow_le_pow_left₀ (by unfold S; positivity) h3lo 4
    have hb := mul_le_mul ha h1lo (by unfold S; positivity) (pow_nonneg (Real.exp_pos _).le 4)
    exact (by unfold S; norm_num : (2260329406 : ℝ) / 10 ^ 15 ≤ ((875863369300 : ℝ) / S) ^ 4 * ((6471803570680 : ℝ) / S)).trans hb
  have hhi : Real.exp (-13) ≤ (2260329408 : ℝ) / 10 ^ 15 := by
    rw [hpow]
    have ha : Real.exp (-3) ^ 4 ≤ ((875863369375 : ℝ) / S) ^ 4 :=
      pow_le_pow_left₀ (Real.exp_pos _).le h3hi 4
    have hb := mul_le_mul ha h1hi (Real.exp_pos _).le (by unfold S; positivity)
    exact hb.trans (by unfold S; norm_num)
  have hinv : Real.exp 13 = (Real.exp (-13))⁻¹ := by rw [Real.exp_neg, inv_inv]
  rw [hinv]
  constructor
  · rw [le_inv_comm₀ (by norm_num) (Real.exp_pos _)]; exact hhi.trans (by norm_num)
  · rw [inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
    exact (by norm_num : ((442413392300 : ℝ) / 10 ^ 6)⁻¹ ≤ (2260329406 : ℝ) / 10 ^ 15).trans hlo

-- Certified `exp 33 * survival 31.972098`:
def sWcutDn : ℕ := 304270916970000000
def sWcutUp : ℕ := 304270917480000000

theorem sWcut_bounds :
    (sWcutDn : ℝ) / S ≤ Real.exp 33 * survival 31.972098 ∧
    Real.exp 33 * survival 31.972098 ≤ (sWcutUp : ℝ) / S := by
  have hxlo : ((562459096246300 : ℕ) : ℝ) / S ≤ 31.972098 := by unfold S; norm_num
  have hxhi : (31.972098 : ℝ) ≤ ((562459096246301 : ℕ) : ℝ) / S := by unfold S; norm_num
  have hsDn := survScaledDn_le 20 562459096246301 (by decide) (by decide +kernel)
  have hsUp := le_survScaledUp 20 562459096246300 (by decide) (by decide +kernel) (by decide +kernel) (by decide +kernel)
  have hmono1 : survival (((562459096246301 : ℕ) : ℝ) / S) ≤ survival 31.972098 := survival_mono hxhi
  have hmono2 : survival 31.972098 ≤ survival (((562459096246300 : ℕ) : ℝ) / S) := survival_mono hxlo
  have h20dn' : (survScaledDn 20 562459096246301 : ℝ) / S ≤ Real.exp 20 * survival 31.972098 :=
    hsDn.trans (mul_le_mul_of_nonneg_left hmono1 (Real.exp_pos _).le)
  have h20up' : Real.exp 20 * survival 31.972098 ≤ (survScaledUp 20 562459096246300 : ℝ) / S :=
    (mul_le_mul_of_nonneg_left hmono2 (Real.exp_pos _).le).trans hsUp
  have hv1 : (687752501800 : ℕ) ≤ survScaledDn 20 562459096246301 := by decide +kernel
  have hv2 : survScaledUp 20 562459096246300 ≤ (687752502000 : ℕ) := by decide +kernel
  have hv1R : (687752501800 : ℝ) / S ≤ Real.exp 20 * survival 31.972098 :=
    (div_le_div_of_nonneg_right (by exact_mod_cast hv1) S_pos.le).trans h20dn'
  have hv2R : Real.exp 20 * survival 31.972098 ≤ (687752502000 : ℝ) / S :=
    h20up'.trans (div_le_div_of_nonneg_right (by exact_mod_cast hv2) S_pos.le)
  have he13 := exp13_bounds
  have he33 : Real.exp 33 * survival 31.972098 = Real.exp 13 * (Real.exp 20 * survival 31.972098) := by
    rw [← mul_assoc, ← Real.exp_add]; norm_num
  rw [he33]
  constructor
  · have hmul := mul_le_mul he13.1 hv1R (by unfold S; positivity) (Real.exp_pos _).le
    have hc : (sWcutDn : ℝ) / S ≤ (442413391700 : ℝ) / 10 ^ 6 * ((687752501800 : ℝ) / S) := by
      unfold sWcutDn S; norm_num
    exact hc.trans hmul
  · have hmul := mul_le_mul he13.2 hv2R (mul_pos (Real.exp_pos _) (survival_pos _)).le (by norm_num)
    have hc : (442413392300 : ℝ) / 10 ^ 6 * ((687752502000 : ℝ) / S) ≤ (sWcutUp : ℝ) / S := by
      unfold sWcutUp S; norm_num
    exact hmul.trans hc

-- Certified `exp 33 * survival 40.375` and `exp 33 * sourcePDF 40.375` and `exp 33 * tailPrice ... 40.375`:
def xRend : ℕ := 710284511543296 -- exact 40.375 * S

theorem xRend_eq : (xRend : ℝ) / S = 40.375 := by unfold xRend S; norm_num

def sRendDn : ℕ := survScaledDn 33 xRend
def sRendUp : ℕ := survScaledUp 33 xRend
def fRendDn : ℕ := pdfScaledDn 33 xRend
def fRendUp : ℕ := pdfScaledUp 33 xRend

theorem sRend_bounds :
    (sRendDn : ℝ) / S ≤ Real.exp 33 * survival 40.375 ∧
    Real.exp 33 * survival 40.375 ≤ (sRendUp : ℝ) / S := by
  rw [← xRend_eq]
  exact ⟨survScaledDn_le 33 xRend (by decide) (by decide +kernel),
         le_survScaledUp 33 xRend (by decide) (by decide +kernel) (by decide +kernel) (by decide +kernel)⟩

theorem fRend_bounds :
    (fRendDn : ℝ) / S ≤ Real.exp 33 * sourcePDF 40.375 ∧
    Real.exp 33 * sourcePDF 40.375 ≤ (fRendUp : ℝ) / S := by
  rw [← xRend_eq]
  exact ⟨pdfScaledDn_le 33 xRend, le_pdfScaledUp 33 xRend (by decide +kernel)⟩

-- Constants scaled by S = 2^44:
def cTailSDn : ℕ := 938331543917583 -- ≤ 1 + 36.13753387^2 / 25 + 0.101118813
def cTailSUp : ℕ := 938331543917584 -- ≥ 1 + 36.13753387^2 / 25 + 0.101118813
def cTwoBDn  : ℕ := 1271476438054849 -- ≤ 2 * 36.13753387
def cTwoBUp  : ℕ := 1271476438054850 -- ≥ 2 * 36.13753387
def cFinalSideDn : ℕ := 887775012500   -- ≤ exp 33 * finalSide
def cFinalSideUp : ℕ := 887775014000   -- ≥ exp 33 * finalSide
def cGapTotDn    : ℕ := 1777577548000  -- ≤ exp 33 * (trialCap - center)
def cGapTotUp    : ℕ := 1777577552000  -- ≥ exp 33 * (trialCap - center)
def cSqUp        : ℕ := 40979996000    -- ≥ 5e11 * exp (-33)
def cCutUp       : ℕ := 20080198050    -- ≥ 1.4^2 / (4 * 2e-12) * exp (-33)
def cSensUp      : ℕ := 4371199600     -- ≥ 0.4^2 / (4 * 7.5e-13) * exp (-33)
def cStiffUp     : ℕ := 409805         -- ≥ 1 / (4 * 5e-8) * exp (-33)
def c2StiffUp    : ℕ := 377604980000000000000 -- ≥ 2 * 5e-8 * exp 33
def c2StiffRadDn : ℕ := 877950454000000       -- ≤ 2 * 5e-8 * radius * exp 33
def cExpVarDn    : ℕ := 17591962706500        -- ≤ exp (-5.2 / (16384 * 25))
def cRefMeanUp   : ℕ := 631555177378202       -- ≥ 35.89975556
def cRefMeanDn   : ℕ := 631555177378201       -- ≤ 35.89975556
def c03845Dn     : ℕ := 676419553407          -- ≤ 0.03845
def c140Up       : ℕ := 24629060462183        -- ≥ 1.4 (not needed directly, folded into cCutUp)
def c0045Up      : ℕ := 79164837200           -- ≥ 0.0045
def c2e8Up       : ℕ := 351844                -- ≥ 2e-8
def c1e8Up       : ℕ := 175922                -- ≥ 1e-8
def c23Up        : ℕ := 40462027902157        -- ≥ 2.3
def c0625Up      : ℕ := 10995116277760        -- exact 0.625 * S!
def c52Dn        : ℕ := 91479367430963        -- ≤ 5.2
def c52Up        : ℕ := 91479367430964        -- ≥ 5.2

theorem strip_constants_sound :
    (cTailSDn : ℝ) / S ≤ 1 + (36.13753387 : ℝ) ^ 2 / 25 + 0.101118813 ∧
    1 + (36.13753387 : ℝ) ^ 2 / 25 + 0.101118813 ≤ (cTailSUp : ℝ) / S ∧
    (cTwoBDn : ℝ) / S ≤ 2 * (36.13753387 : ℝ) ∧
    2 * (36.13753387 : ℝ) ≤ (cTwoBUp : ℝ) / S ∧
    Real.exp 33 * finalSide ≤ (cFinalSideUp : ℝ) / S ∧
    (cGapTotDn : ℝ) / S ≤ Real.exp 33 * (trialCap - StripPrice.center) ∧
    Real.exp 33 * (trialCap - StripPrice.center) ≤ (cGapTotUp : ℝ) / S ∧
    5e11 * Real.exp (-33) ≤ (cSqUp : ℝ) / S ∧
    (1.4 : ℝ) ^ 2 / (4 * Terms.final.cut) * Real.exp (-33) ≤ (cCutUp : ℝ) / S ∧
    (0.4 : ℝ) ^ 2 / (4 * Terms.final.sensitivity) * Real.exp (-33) ≤ (cSensUp : ℝ) / S ∧
    1 / (4 * Terms.final.stiffness) * Real.exp (-33) ≤ (cStiffUp : ℝ) / S ∧
    2 * Terms.final.stiffness * Real.exp 33 ≤ (c2StiffUp : ℝ) / S ∧
    (c2StiffRadDn : ℝ) / S ≤ 2 * Terms.final.stiffness * StripPrice.radius * Real.exp 33 ∧
    (cExpVarDn : ℝ) / S ≤ Real.exp (-5.2 * mesh / 25) := by
  have ⟨hemLo, hemHi⟩ := expNeg33_bounds
  have ⟨heLo, heHi⟩ := exp33_bounds
  have hgap : trialCap - StripPrice.center = 73554774891 / 156250000000000000000000000 := by
    unfold StripPrice.center trialCap finalBase interactionFloor; norm_num
  have hexpv : (cExpVarDn : ℝ) / S ≤ Real.exp (-5.2 * mesh / 25) := by
    have h1 := expNegDn_le 223338300 -- ≥ 5.2 / (16384 * 25) * S
    have h2 : (5.2 : ℝ) * mesh / 25 ≤ (223338300 : ℝ) / S := by unfold mesh S; norm_num
    have h3 : (cExpVarDn : ℕ) ≤ expNegDn 223338300 := by decide +kernel
    exact (div_le_div_of_nonneg_right (by exact_mod_cast h3) S_pos.le).trans
      (h1.trans (Real.exp_le_exp.mpr (by linarith)))
  refine ⟨by unfold cTailSDn S; norm_num, by unfold cTailSUp S; norm_num,
          by unfold cTwoBDn S; norm_num, by unfold cTwoBUp S; norm_num,
          ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, hexpv⟩
  · unfold finalSide cFinalSideUp S; nlinarith
  · rw [hgap]; unfold cGapTotDn S; nlinarith
  · rw [hgap]; unfold cGapTotUp S; nlinarith
  · unfold cSqUp S; nlinarith
  · dsimp only [Terms.final]; unfold cCutUp S; nlinarith
  · dsimp only [Terms.final]; unfold cSensUp S; nlinarith
  · dsimp only [Terms.final]; unfold cStiffUp S; nlinarith
  · dsimp only [Terms.final]; unfold c2StiffUp S; nlinarith
  · dsimp only [Terms.final]; unfold StripPrice.radius c2StiffRadDn S; nlinarith

/-! ### Part 2: `RefSpec` — Certified 3-Moment `Binary.Q` Reference from `qEvalBox` -/

structure RefSpec where
  sh : ℕ
  m0 : ℕ
  d0 : ℕ
  nNeg : ℕ
  nPos : ℕ
  expM0Up : ℕ
  q0Lo : ℕ
  q0Hi : ℕ
  bLo : SN
  bHi : SN
  cLo : ℕ
  cHi : ℕ
  deriving DecidableEq

/-- Check `exp(m0 / S) ≤ expM0Up / S` via 8th power `(expPosUp (ndivUp m0 8))^8`. -/
def pow8Up (x : ℕ) : ℕ :=
  let x2 := nmulUp x x
  let x4 := nmulUp x2 x2
  nmulUp x4 x4

theorem le_pow8Up {x : ℕ} {v : ℝ} (hv0 : 0 ≤ v) (hv : v ≤ (x : ℝ) / S) :
    v ^ 8 ≤ (pow8Up x : ℝ) / S := by
  have h2 : v ^ 2 ≤ (nmulUp x x : ℝ) / S := by
    calc v ^ 2 = v * v := by ring
      _ ≤ (x : ℝ) / S * ((x : ℝ) / S) := mul_le_mul hv hv hv0 (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      _ ≤ _ := le_nmulUp x x
  have h4 : v ^ 4 ≤ (nmulUp (nmulUp x x) (nmulUp x x) : ℝ) / S := by
    calc v ^ 4 = v ^ 2 * v ^ 2 := by ring
      _ ≤ _ * _ := mul_le_mul h2 h2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      _ ≤ _ := le_nmulUp _ _
  unfold pow8Up
  calc v ^ 8 = v ^ 4 * v ^ 4 := by ring
    _ ≤ _ * _ := mul_le_mul h4 h4 (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
    _ ≤ _ := le_nmulUp _ _

def checkRefSpec (r : RefSpec) (acc : QAcc) : Bool :=
  let m8 := ndivUp r.m0 8
  let okExpM := Nat.blt 0 (expNegDn m8) && Nat.ble (pow8Up (expPosUp m8)) r.expM0Up
  let okD0 := Nat.ble 132821004635341 r.d0 && Nat.ble r.d0 (Nat.mul 10 S) -- 7.55 ≤ d0 ≤ 10
  let okAcc := acc.ok && (!acc.i0.neg) && Nat.blt acc.e0 acc.i0.mag
  let qLo := Nat.sub acc.i0.mag acc.e0
  let qHi := Nat.add acc.i0.mag acc.e0
  let okQ0 := Nat.blt 0 r.q0Lo && Nat.ble r.q0Lo qLo && Nat.ble qHi r.q0Hi
  -- Check B ∈ [bLo, bHi] via mass * bLo ≤ i1 - e1 and i1 + e1 ≤ mass * bHi:
  -- Using interval bounds: i1Lo := acc.i1 - e1, i1Hi := acc.i1 + e1
  let i1Lo := SN.sub acc.i1 (SN.pos acc.e1)
  let i1Hi := SN.add acc.i1 (SN.pos acc.e1)
  -- Since bLo/bHi may be negative or positive, check:
  -- If bLo < 0: qLo * bLo ≥ qHi * bLo, so require (bLo * qLo)_hi ≤ i1Lo? Wait: mass ∈ [q0Lo, q0Hi].
  -- Simply bound I1/mass via IV.divPos!
  let i1Iv : IV := ⟨i1Lo, i1Hi⟩
  let bIv := IV.mul i1Iv ⟨SN.pos (nsdivDn S r.q0Hi), SN.pos (nsdivUp S r.q0Lo)⟩
  let okB := SN.le r.bLo bIv.lo && SN.le bIv.hi r.bHi
  -- C = I2 / I0 ≥ 0:
  let okI2 := (!acc.i2.neg) && Nat.ble acc.e2 acc.i2.mag
  let i2Lo := Nat.sub acc.i2.mag acc.e2
  let i2Hi := Nat.add acc.i2.mag acc.e2
  let okC := Nat.ble r.cLo (nsdivDn i2Lo r.q0Hi) && Nat.ble (nsdivUp i2Hi r.q0Lo) r.cHi
  okExpM && okD0 && okAcc && okQ0 && okB && okI2 && okC

structure RefSpec.Valid (r : RefSpec) : Prop where
  expM0 : Real.exp ((r.m0 : ℝ) / S) ≤ (r.expM0Up : ℝ) / S
  d0_mem : (r.d0 : ℝ) / S ∈ Icc (7.55 : ℝ) 10
  q0_pos : 0 < r.q0Lo
  moments : ∃ massS B C : ℝ,
    0 < massS ∧
    massS = ∫ u in (-((r.nNeg : ℝ) / 8))..((r.nPos : ℝ) / 8),
      qKernelS r.sh ((r.m0 : ℝ) / S) ((r.d0 : ℝ) / S) u ∧
    massS * B = ∫ u in (-((r.nNeg : ℝ) / 8))..((r.nPos : ℝ) / 8),
      (u - (r.m0 : ℝ) / S) * qKernelS r.sh ((r.m0 : ℝ) / S) ((r.d0 : ℝ) / S) u ∧
    massS * C = ∫ u in (-((r.nNeg : ℝ) / 8))..((r.nPos : ℝ) / 8),
      (u - (r.m0 : ℝ) / S) ^ 2 * qKernelS r.sh ((r.m0 : ℝ) / S) ((r.d0 : ℝ) / S) u ∧
    (r.q0Lo : ℝ) / S ≤ massS ∧ massS ≤ (r.q0Hi : ℝ) / S ∧
    r.bLo.toReal ≤ B ∧ B ≤ r.bHi.toReal ∧
    (r.cLo : ℝ) / S ≤ C ∧ C ≤ (r.cHi : ℝ) / S

theorem RefSpec.of_qEvalBox {r : RefSpec} {acc : QAcc}
    (heq : qEvalBox r.sh (SN.pos r.m0) r.d0 r.nNeg r.nPos = acc)
    (hchk : checkRefSpec r acc = true) : r.Valid := by
  unfold checkRefSpec at hchk
  simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq, Nat.ble_eq] at hchk
  obtain ⟨⟨⟨⟨⟨⟨⟨hm8_pos, hexp8⟩, ⟨hdLo, hdHi⟩⟩, ⟨⟨hacc_ok, hi0_neg⟩, he0_lt⟩⟩,
    ⟨⟨hq0_pos, hqLo⟩, hqHi⟩⟩, ⟨hbLo, hbHi⟩⟩, ⟨hi2_neg, he2_le⟩⟩, ⟨hcLo, hcHi⟩⟩ := hchk
  have hd0_mem : (r.d0 : ℝ) / S ∈ Icc (7.55 : ℝ) 10 := by
    constructor
    · have h1 : (7.55 : ℝ) ≤ (132821004635341 : ℝ) / S := by unfold S; norm_num
      exact h1.trans (div_le_div_of_nonneg_right (by exact_mod_cast hdLo) S_pos.le)
    · have h1 : ((Nat.mul 10 S : ℕ) : ℝ) / S = 10 := by
        rw [Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']; norm_num
      rw [← h1]; exact div_le_div_of_nonneg_right (by exact_mod_cast hdHi) S_pos.le
  have hd0_pos : 0 < r.d0 := by
    have : (0 : ℝ) < (r.d0 : ℝ) / S := lt_of_lt_of_le (by norm_num) hd0_mem.1
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp this
  have hexpM0 : Real.exp ((r.m0 : ℝ) / S) ≤ (r.expM0Up : ℝ) / S := by
    have hm8 : ((r.m0 : ℝ) / S) / 8 ≤ (ndivUp r.m0 8 : ℝ) / S := le_ndivUp r.m0 (by decide : 0 < 8)
    have he1 : Real.exp (((r.m0 : ℝ) / S) / 8) ≤ (expPosUp (ndivUp r.m0 8) : ℝ) / S :=
      (Real.exp_le_exp.mpr hm8).trans (le_expPosUp _ hm8_pos)
    have hpow : Real.exp ((r.m0 : ℝ) / S) = Real.exp (((r.m0 : ℝ) / S) / 8) ^ 8 := by
      rw [← Real.exp_nat_mul]; congr 1; ring
    rw [hpow]
    exact (le_pow8Up (Real.exp_pos _).le he1).trans
      (div_le_div_of_nonneg_right (by exact_mod_cast hexp8) S_pos.le)
  have hbox := qEvalBox_sound (sh := r.sh) (m0 := SN.pos r.m0) (nNeg := r.nNeg) (nPos := r.nPos) hd0_pos
    (by rw [heq]; exact hacc_ok)
  rw [heq] at hbox
  unfold QAcc.ValidOn at hbox
  rw [SN.toReal_pos] at hbox
  set uL : ℝ := -((r.nNeg : ℝ) / 8)
  set uR : ℝ := (r.nPos : ℝ) / 8
  set I0 := ∫ u in uL..uR, qKernelS r.sh ((r.m0 : ℝ) / S) ((r.d0 : ℝ) / S) u
  set I1 := ∫ u in uL..uR, (u - (r.m0 : ℝ) / S) * qKernelS r.sh ((r.m0 : ℝ) / S) ((r.d0 : ℝ) / S) u
  set I2 := ∫ u in uL..uR, (u - (r.m0 : ℝ) / S) ^ 2 * qKernelS r.sh ((r.m0 : ℝ) / S) ((r.d0 : ℝ) / S) u
  have hi0R : acc.i0.toReal = (acc.i0.mag : ℝ) / S := by
    rw [SN.toReal, hi0_neg]; simp only [Bool.false_eq_true, if_false]
  have hI0_lo : (r.q0Lo : ℝ) / S ≤ I0 := by
    have h1 := (abs_le.mp hbox.1).1
    rw [hi0R] at h1
    have hsub : ((Nat.sub acc.i0.mag acc.e0 : ℕ) : ℝ) / S = (acc.i0.mag : ℝ) / S - (acc.e0 : ℝ) / S := by
      change ((acc.i0.mag - acc.e0 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub he0_lt.le, sub_div]
    have hle : (r.q0Lo : ℝ) / S ≤ ((Nat.sub acc.i0.mag acc.e0 : ℕ) : ℝ) / S :=
      div_le_div_of_nonneg_right (by exact_mod_cast hqLo) S_pos.le
    linarith
  have hI0_hi : I0 ≤ (r.q0Hi : ℝ) / S := by
    have h1 := (abs_le.mp hbox.1).2
    rw [hi0R] at h1
    have hadd : ((Nat.add acc.i0.mag acc.e0 : ℕ) : ℝ) / S = (acc.i0.mag : ℝ) / S + (acc.e0 : ℝ) / S := by
      rw [Nat.add_eq, Nat.cast_add, add_div]
    have hle : ((Nat.add acc.i0.mag acc.e0 : ℕ) : ℝ) / S ≤ (r.q0Hi : ℝ) / S :=
      div_le_div_of_nonneg_right (by exact_mod_cast hqHi) S_pos.le
    linarith
  have hI0_pos : 0 < I0 := lt_of_lt_of_le (div_pos (Nat.cast_pos.mpr hq0_pos) S_pos) hI0_lo
  have hq0Hi_pos : 0 < r.q0Hi := by
    have : (0 : ℝ) < (r.q0Hi : ℝ) / S := hI0_pos.trans_le hI0_hi
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp this
  refine ⟨hexpM0, hd0_mem, hq0_pos, I0, I1 / I0, I2 / I0, hI0_pos, rfl,
    mul_div_cancel₀ _ hI0_pos.ne', mul_div_cancel₀ _ hI0_pos.ne',
    hI0_lo, hI0_hi, ?_, ?_, ?_, ?_⟩
  · -- B = I1 / I0 ≥ bLo
    have hI1_mem : (IV.mk (SN.sub acc.i1 (SN.pos acc.e1)) (SN.add acc.i1 (SN.pos acc.e1))).Mem I1 := by
      constructor <;> [rw [SN.toReal_sub, SN.toReal_pos]; rw [SN.toReal_add, SN.toReal_pos]]
      · linarith [(abs_le.mp hbox.2.1).1]
      · linarith [(abs_le.mp hbox.2.1).2]
    have hInv_mem : (IV.mk (SN.pos (nsdivDn S r.q0Hi)) (SN.pos (nsdivUp S r.q0Lo))).Mem (1 / I0) := by
      constructor <;> rw [SN.toReal_pos]
      · have h1 := nsdivDn_le S hq0Hi_pos; rw [div_self S_pos.ne'] at h1
        exact h1.trans (one_div_le_one_div_of_le hI0_pos hI0_hi)
      · have h1 := le_nsdivUp S hq0_pos; rw [div_self S_pos.ne'] at h1
        exact (one_div_le_one_div_of_le (div_pos (Nat.cast_pos.mpr hq0_pos) S_pos) hI0_lo).trans h1
    have hmul := IV.mem_mul hI1_mem hInv_mem
    rw [mul_one_div] at hmul
    exact (SN.le_sound hbLo).trans hmul.1
  · -- B = I1 / I0 ≤ bHi
    have hI1_mem : (IV.mk (SN.sub acc.i1 (SN.pos acc.e1)) (SN.add acc.i1 (SN.pos acc.e1))).Mem I1 := by
      constructor <;> [rw [SN.toReal_sub, SN.toReal_pos]; rw [SN.toReal_add, SN.toReal_pos]]
      · linarith [(abs_le.mp hbox.2.1).1]
      · linarith [(abs_le.mp hbox.2.1).2]
    have hInv_mem : (IV.mk (SN.pos (nsdivDn S r.q0Hi)) (SN.pos (nsdivUp S r.q0Lo))).Mem (1 / I0) := by
      constructor <;> rw [SN.toReal_pos]
      · have h1 := nsdivDn_le S hq0Hi_pos; rw [div_self S_pos.ne'] at h1
        exact h1.trans (one_div_le_one_div_of_le hI0_pos hI0_hi)
      · have h1 := le_nsdivUp S hq0_pos; rw [div_self S_pos.ne'] at h1
        exact (one_div_le_one_div_of_le (div_pos (Nat.cast_pos.mpr hq0_pos) S_pos) hI0_lo).trans h1
    have hmul := IV.mem_mul hI1_mem hInv_mem
    rw [mul_one_div] at hmul
    exact hmul.2.trans (SN.le_sound hbHi)
  · -- C = I2 / I0 ≥ cLo
    have hi2R : acc.i2.toReal = (acc.i2.mag : ℝ) / S := by
      rw [SN.toReal, hi2_neg]; simp only [Bool.false_eq_true, if_false]
    have hI2_lo : ((Nat.sub acc.i2.mag acc.e2 : ℕ) : ℝ) / S ≤ I2 := by
      have h1 := (abs_le.mp hbox.2.2).1; rw [hi2R] at h1
      change ((acc.i2.mag - acc.e2 : ℕ) : ℝ) / S ≤ I2
      rw [Nat.cast_sub he2_le, sub_div]; linarith
    have hdiv := nsdivDn_le (Nat.sub acc.i2.mag acc.e2) hq0Hi_pos
    have hstep : ((Nat.sub acc.i2.mag acc.e2 : ℕ) : ℝ) / S / ((r.q0Hi : ℝ) / S) ≤ I2 / I0 :=
      div_le_div₀ (by linarith [div_nonneg (Nat.cast_nonneg (Nat.sub acc.i2.mag acc.e2)) S_pos.le])
        hI2_lo hI0_pos hI0_hi
    exact (div_le_div_of_nonneg_right (by exact_mod_cast hcLo) S_pos.le).trans (hdiv.trans hstep)
  · -- C = I2 / I0 ≤ cHi
    have hi2R : acc.i2.toReal = (acc.i2.mag : ℝ) / S := by
      rw [SN.toReal, hi2_neg]; simp only [Bool.false_eq_true, if_false]
    have hI2_hi : I2 ≤ ((Nat.add acc.i2.mag acc.e2 : ℕ) : ℝ) / S := by
      have h1 := (abs_le.mp hbox.2.2).2; rw [hi2R] at h1
      rw [Nat.add_eq, Nat.cast_add, add_div]; linarith
    have hdiv := le_nsdivUp (Nat.add acc.i2.mag acc.e2) hq0_pos
    have hstep : I2 / I0 ≤ ((Nat.add acc.i2.mag acc.e2 : ℕ) : ℝ) / S / ((r.q0Lo : ℝ) / S) :=
      div_le_div₀ (div_nonneg (Nat.cast_nonneg _) S_pos.le) hI2_hi
        (div_pos (Nat.cast_pos.mpr hq0_pos) S_pos) hI0_lo
    exact (hstep.trans hdiv).trans (div_le_div_of_nonneg_right (by exact_mod_cast hcHi) S_pos.le)

/-! ### Part 3: Per-Block `shortBin` Lower Bound Checker -/

def checkShortBinOne (lnMLo fullHi sbMin j : ℕ) : Bool :=
  -- start j = 6 + j/100; D = 6 + (j+1)/100
  let sDn := Nat.add (Nat.mul 6 S) (Nat.div (Nat.mul j S) 100)
  let dUp := Nat.add (Nat.mul 6 S) (ndivUp (Nat.mul (Nat.add j 1) S) 100)
  -- threshold(0.412, M, D) = D/2 - (log M - 0.412^2/8) / D ≤ dUp/2 - (lnMLo - cW) / dUp
  -- cW = ceil(0.412^2 / 8 * S) = 373271003578
  let cW : ℕ := 373271003578
  let numDn := Nat.sub lnMLo cW
  let thUp := Nat.sub (ndivUp dUp 2) (nsdivDn numDn dUp)
  let qDn := qLowerSmall14 thUp
  -- (start j - 0.412)^2 * qDn; c412Up = ceil(0.412 * S) = 7247980650300
  let dwDn := Nat.sub sDn 7247980650300
  let t1 := nmulDn (nmulDn dwDn dwDn) qDn
  -- max(start j + reference - full(base+1/16), 0)^2 / 25
  let gapDn := Nat.sub (Nat.add sDn cRefMeanDn) fullHi
  let t2 := Nat.div (nmulDn gapDn gapDn) 25
  Nat.ble sbMin (Nat.add t1 t2)

def checkShortBinsAux (lnMLo fullHi sbMin : ℕ) : ℕ → Bool
  | 0 => true
  | n + 1 => checkShortBinOne lnMLo fullHi sbMin n && checkShortBinsAux lnMLo fullHi sbMin n

def checkShortBlock (b lnMLo fullHi sbMin : ℕ) : Bool :=
  let baseX := Nat.mul (Nat.add 626 b) (Nat.div S 16)
  let rightX := Nat.add baseX (Nat.div S 16)
  -- Check exp(lnMLo / S) ≤ ideal(base b) = sWcut / sBase - 1:
  let sBaseUp := survScaledUp 33 baseX
  let okBase := Nat.blt 0 (Nat.div baseX 5) &&
    Nat.blt 0 (nmulDn (Nat.div baseX 5) (Nat.div baseX 5)) &&
    Nat.blt 0 (nmulDn (Nat.div baseX 5) (hornerDn q12Coeffs (nsdivDn S (nmulUp (Nat.div baseX 5) (Nat.div baseX 5))))) &&
    let eArg := SN.sub (SN.pos (Nat.mul 33 S)) (SN.pos (Nat.div (nmulDn (Nat.div baseX 5) (Nat.div baseX 5)) 2))
    (eArg.neg || Nat.blt 0 (expNegDn eArg.mag))
  let idealLo := Nat.sub (nsdivDn sWcutDn sBaseUp) S
  let l8 := ndivUp lnMLo 8
  let okLnM := Nat.blt 0 (expNegDn l8) && Nat.ble (pow8Up (expPosUp l8)) idealLo && Nat.ble 373271003578 lnMLo
  -- Check full(base b + 1/16) = 25 * pdf(rightX) / surv(rightX) ≤ fullHi:
  let fRUp := pdfScaledUp 33 rightX
  let sRDn := survScaledDn 33 rightX
  let okRight := Nat.ble (Nat.mul 5 S) rightX && Nat.blt 0 (nmulDn (ndivUp rightX 5) (ndivUp rightX 5)) &&
    (let eArg := SN.sub (SN.pos (Nat.mul 33 S)) (SN.pos (Nat.div (nmulDn rightX rightX) 50))
     eArg.neg || Nat.blt 0 (expNegDn eArg.mag)) &&
    Nat.blt 0 sRDn && Nat.ble (nsdivUp (Nat.mul 25 fRUp) sRDn) fullHi
  okBase && okLnM && okRight && checkShortBinsAux lnMLo fullHi sbMin 155

theorem checkShortBlock_sound {b : Block} {lnMLo fullHi sbMin : ℕ}
    (h : checkShortBlock b.val lnMLo fullHi sbMin = true) :
    ∀ j : StripPrice.Bin, (sbMin : ℝ) / S ≤ shortBin b j := by
  unfold checkShortBlock at h
  simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.blt_eq, Nat.ble_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨htB, ht2B⟩, hdenB⟩, heB⟩, ⟨⟨hl8_pos, hexpL⟩, hln_ge⟩⟩,
    ⟨⟨⟨⟨h5R, ht2R⟩, heR⟩, hsRDn_pos⟩, hfull⟩⟩, hbins⟩ := h
  set baseX := Nat.mul (Nat.add 626 b.val) (Nat.div S 16)
  set rightX := Nat.add baseX (Nat.div S 16)
  have hS16 : ((Nat.div S 16 : ℕ) : ℝ) / S = 1 / 16 := by
    have : Nat.div S 16 = 1099511627776 := by decide
    rw [this]; unfold S; norm_num
  have hbaseX : (baseX : ℝ) / S = base b := by
    unfold baseX base
    rw [Nat.mul_eq, Nat.add_eq, Nat.cast_mul, Nat.cast_add, mul_div_assoc, hS16]
    push_cast; ring
  have hrightX : (rightX : ℝ) / S = base b + 1 / 16 := by
    unfold rightX; rw [Nat.add_eq, Nat.cast_add, add_div, hbaseX, hS16]
  have hsB_up : Real.exp 33 * survival (base b) ≤ (survScaledUp 33 baseX : ℝ) / S := by
    rw [← hbaseX]
    refine le_survScaledUp 33 baseX htB ht2B hdenB fun hneg => ?_
    rcases heB with ht | hp
    · exact absurd (hneg.symm.trans ht) (by decide)
    · exact hp
  have hsB_pos : 0 < survScaledUp 33 baseX := by
    have : (0 : ℝ) < (survScaledUp 33 baseX : ℝ) / S :=
      (mul_pos (Real.exp_pos _) (survival_pos _)).trans_le hsB_up
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp this
  have hideal_ge : ((Nat.sub (nsdivDn sWcutDn (survScaledUp 33 baseX)) S : ℕ) : ℝ) / S ≤ ideal (base b) := by
    unfold ideal TerminalGrid.ratio
    have h1 : (sWcutDn : ℝ) / S / ((survScaledUp 33 baseX : ℝ) / S) ≤
        (Real.exp 33 * survival 31.972098) / (Real.exp 33 * survival (base b)) :=
      div_le_div₀ (mul_pos (Real.exp_pos _) (survival_pos _)).le sWcut_bounds.1
        (mul_pos (Real.exp_pos _) (survival_pos _)) hsB_up
    rw [mul_div_mul_left _ _ (Real.exp_pos _).ne'] at h1
    have h2 := (nsdivDn_le sWcutDn hsB_pos).trans h1
    by_cases hle : S ≤ nsdivDn sWcutDn (survScaledUp 33 baseX)
    · change ((nsdivDn sWcutDn (survScaledUp 33 baseX) - S : ℕ) : ℝ) / S ≤ _
      rw [Nat.cast_sub hle, sub_div, div_self S_pos.ne']; linarith
    · have h0 : Nat.sub (nsdivDn sWcutDn (survScaledUp 33 baseX)) S = 0 := Nat.sub_eq_zero_of_le (le_of_not_ge hle)
      rw [h0, Nat.cast_zero, zero_div]
      exact TerminalGrid.ratio_nn (by linarith [(base_range b).1])
  have hlnM_le : (lnMLo : ℝ) / S ≤ Real.log (ideal (base b)) := by
    have hpos_id : 0 < ideal (base b) := by
      have hl8_p : 0 < (pow8Up (expPosUp (ndivUp lnMLo 8)) : ℝ) / S :=
        lt_of_lt_of_le (Real.exp_pos _) (by
          have hm8 := le_ndivUp lnMLo (by decide : 0 < 8)
          have he1 := (Real.exp_le_exp.mpr hm8).trans (le_expPosUp _ hl8_pos)
          have hpow : Real.exp ((lnMLo : ℝ) / S) = Real.exp (((lnMLo : ℝ) / S) / 8) ^ 8 := by
            rw [← Real.exp_nat_mul]; congr 1; ring
          rw [hpow]; exact le_pow8Up (Real.exp_pos _).le he1)
      exact hl8_p.trans_le ((div_le_div_of_nonneg_right (by exact_mod_cast hexpL) S_pos.le).trans hideal_ge)
    rw [Real.le_log_iff_exp_le hpos_id]
    have hm8 := le_ndivUp lnMLo (by decide : 0 < 8)
    have he1 := (Real.exp_le_exp.mpr hm8).trans (le_expPosUp _ hl8_pos)
    have hpow : Real.exp ((lnMLo : ℝ) / S) = Real.exp (((lnMLo : ℝ) / S) / 8) ^ 8 := by
      rw [← Real.exp_nat_mul]; congr 1; ring
    rw [hpow]
    exact ((le_pow8Up (Real.exp_pos _).le he1).trans
      (div_le_div_of_nonneg_right (by exact_mod_cast hexpL) S_pos.le)).trans hideal_ge
  have hfull_le : full (base b + 1 / 16) ≤ (fullHi : ℝ) / S := by
    unfold full
    have hfR : Real.exp 33 * sourcePDF (base b + 1 / 16) ≤ (pdfScaledUp 33 rightX : ℝ) / S := by
      rw [← hrightX]
      refine le_pdfScaledUp 33 rightX fun hneg => ?_
      rcases heR with ht | hp
      · exact absurd (hneg.symm.trans ht) (by decide)
      · exact hp
    have hsR : (survScaledDn 33 rightX : ℝ) / S ≤ Real.exp 33 * survival (base b + 1 / 16) := by
      rw [← hrightX]; exact survScaledDn_le 33 rightX h5R ht2R
    have h25 : 25 * (Real.exp 33 * sourcePDF (base b + 1 / 16)) ≤ ((Nat.mul 25 (pdfScaledUp 33 rightX) : ℕ) : ℝ) / S := by
      rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]; push_cast; linarith
    have hstep : 25 * sourcePDF (base b + 1 / 16) / survival (base b + 1 / 16) ≤
        ((Nat.mul 25 (pdfScaledUp 33 rightX) : ℕ) : ℝ) / S / ((survScaledDn 33 rightX : ℝ) / S) := by
      have heq : 25 * sourcePDF (base b + 1 / 16) / survival (base b + 1 / 16) =
          (25 * (Real.exp 33 * sourcePDF (base b + 1 / 16))) / (Real.exp 33 * survival (base b + 1 / 16)) := by
        field_simp [(Real.exp_pos 33).ne']
      rw [heq]
      exact div_le_div₀ (div_nonneg (Nat.cast_nonneg _) S_pos.le) h25
        (div_pos (Nat.cast_pos.mpr hsRDn_pos) S_pos) hsR
    exact (hstep.trans (le_nsdivUp _ hsRDn_pos)).trans (div_le_div_of_nonneg_right (by exact_mod_cast hfull) S_pos.le)
  -- Extract individual bin j < 155 from checkShortBinsAux
  have hbin_of : ∀ n, checkShortBinsAux lnMLo fullHi sbMin n = true →
      ∀ k, k < n → checkShortBinOne lnMLo fullHi sbMin k = true := by
    intro n
    induction n with
    | zero => intro _ k hk; omega
    | succ n ih =>
      intro ha k hk
      simp only [checkShortBinsAux, Bool.and_eq_true] at ha
      rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
      · exact ih ha.2 k hlt
      · exact ha.1
  intro j
  have hj := hbin_of 155 hbins j.val j.isLt
  unfold checkShortBinOne at hj
  simp only [Nat.ble_eq] at hj
  set sDn := Nat.add (Nat.mul 6 S) (Nat.div (Nat.mul j.val S) 100)
  set dUp := Nat.add (Nat.mul 6 S) (ndivUp (Nat.mul (Nat.add j.val 1) S) 100)
  have hsDn_le : (sDn : ℝ) / S ≤ StripPrice.start j := by
    unfold sDn StripPrice.start
    rw [Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul, add_div, mul_div_cancel_right₀ _ S_pos.ne']
    have h1 : Nat.div (Nat.mul j.val S) 100 * 100 ≤ j.val * S := Nat.div_mul_le_self _ _
    have h2 : ((Nat.div (Nat.mul j.val S) 100 : ℕ) : ℝ) * 100 ≤ (j.val : ℝ) * S := by exact_mod_cast h1
    have h3 : ((Nat.div (Nat.mul j.val S) 100 : ℕ) : ℝ) / S ≤ (j.val : ℝ) / 100 := by
      rw [div_le_div_iff₀ S_pos (by norm_num)]; linarith
    push_cast; linarith
  have hdUp_ge : StripPrice.start j + 0.01 ≤ (dUp : ℝ) / S := by
    unfold dUp StripPrice.start
    rw [Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul, add_div, mul_div_cancel_right₀ _ S_pos.ne']
    have h1 := le_ndivUp (Nat.mul (Nat.add j.val 1) S) (by decide : 0 < 100)
    have h1' : (((j.val : ℝ) + 1) / 100) ≤ (ndivUp (Nat.mul (Nat.add j.val 1) S) 100 : ℝ) / S := by
      refine le_trans (le_of_eq ?_) h1
      rw [Nat.mul_eq, Nat.add_eq, Nat.cast_mul, Nat.cast_add, mul_div_cancel_right₀ _ S_pos.ne']; push_cast; ring
    push_cast; linarith
  have hdUp_pos : 0 < dUp := by
    have : (0 : ℝ) < (dUp : ℝ) / S := lt_of_lt_of_le (by unfold StripPrice.start; linarith [Nat.cast_nonneg (α := ℝ) j.val]) hdUp_ge
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp this
  have hcW : (0.412 : ℝ) ^ 2 / 8 ≤ (373271003578 : ℝ) / S := by unfold S; norm_num
  have hnumDn_le : ((Nat.sub lnMLo 373271003578 : ℕ) : ℝ) / S ≤ Real.log (ideal (base b)) - 0.412 ^ 2 / 8 := by
    change ((lnMLo - 373271003578 : ℕ) : ℝ) / S ≤ _
    rw [Nat.cast_sub hln_ge, sub_div]; linarith
  have hth_le : Binary.threshold 0.412 (ideal (base b)) (StripPrice.start j + 0.01) ≤
      ((Nat.sub (ndivUp dUp 2) (nsdivDn (Nat.sub lnMLo 373271003578) dUp) : ℕ) : ℝ) / S := by
    unfold Binary.threshold
    have hhalf : (StripPrice.start j + 0.01) / 2 ≤ (ndivUp dUp 2 : ℝ) / S :=
      (div_le_div_of_nonneg_right hdUp_ge (by norm_num)).trans (le_ndivUp dUp (by decide : 0 < 2))
    have hfrac : (nsdivDn (Nat.sub lnMLo 373271003578) dUp : ℝ) / S ≤
        (Real.log (ideal (base b)) - 0.412 ^ 2 / 8) / (StripPrice.start j + 0.01) := by
      have h1 := nsdivDn_le (Nat.sub lnMLo 373271003578) hdUp_pos
      have h2 : ((Nat.sub lnMLo 373271003578 : ℕ) : ℝ) / S / ((dUp : ℝ) / S) ≤
          (Real.log (ideal (base b)) - 0.412 ^ 2 / 8) / (StripPrice.start j + 0.01) :=
        div_le_div₀ (by linarith [div_nonneg (Nat.cast_nonneg (Nat.sub lnMLo 373271003578)) S_pos.le])
          hnumDn_le (by unfold StripPrice.start; linarith [Nat.cast_nonneg (α := ℝ) j.val]) hdUp_ge
      exact h1.trans h2
    by_cases hsub : nsdivDn (Nat.sub lnMLo 373271003578) dUp ≤ ndivUp dUp 2
    · change _ ≤ ((ndivUp dUp 2 - nsdivDn (Nat.sub lnMLo 373271003578) dUp : ℕ) : ℝ) / S
      rw [Nat.cast_sub hsub, sub_div, sub_div]
      rw [sub_div (Real.log (ideal (base b))) (0.412 ^ 2 / 8)] at hfrac
      linarith only [hhalf, hfrac]
    · change _ ≤ ((ndivUp dUp 2 - nsdivDn (Nat.sub lnMLo 373271003578) dUp : ℕ) : ℝ) / S
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hsub), Nat.cast_zero, zero_div]
      have hgt : ((ndivUp dUp 2 : ℕ) : ℝ) / S < (nsdivDn (Nat.sub lnMLo 373271003578) dUp : ℝ) / S :=
        div_lt_div_of_pos_right (by exact_mod_cast lt_of_not_ge hsub) S_pos
      linarith
  have hqDn : (qLowerSmall14 (Nat.sub (ndivUp dUp 2) (nsdivDn (Nat.sub lnMLo 373271003578) dUp)) : ℝ) / S ≤
      noise.real (Ioi (Binary.threshold 0.412 (ideal (base b)) (StripPrice.start j + 0.01))) := by
    rw [noise_Ioi]
    exact (qLowerSmall14_le _).trans (by rw [← noise_Ioi, ← noise_Ioi]; exact measureReal_mono (Ioi_subset_Ioi hth_le))
  have hdw_le : ((Nat.sub sDn 7247980650300 : ℕ) : ℝ) / S ≤ StripPrice.start j - 0.412 := by
    have h412 : (0.412 : ℝ) ≤ (7247980650300 : ℝ) / S := by unfold S; norm_num
    by_cases hs : 7247980650300 ≤ sDn
    · change ((sDn - 7247980650300 : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hs, sub_div]; linarith
    · change ((sDn - 7247980650300 : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hs), Nat.cast_zero, zero_div]
      unfold StripPrice.start; linarith [Nat.cast_nonneg (α := ℝ) j.val]
  have ht1 : (nmulDn (nmulDn (Nat.sub sDn 7247980650300) (Nat.sub sDn 7247980650300))
      (qLowerSmall14 (Nat.sub (ndivUp dUp 2) (nsdivDn (Nat.sub lnMLo 373271003578) dUp))) : ℝ) / S ≤
      (StripPrice.start j - 0.412) ^ 2 * noise.real (Ioi (Binary.threshold 0.412 (ideal (base b)) (StripPrice.start j + 0.01))) := by
    have hsq : (nmulDn (Nat.sub sDn 7247980650300) (Nat.sub sDn 7247980650300) : ℝ) / S ≤ (StripPrice.start j - 0.412) ^ 2 := by
      rw [sq]
      exact (nmulDn_le _ _).trans (mul_le_mul hdw_le hdw_le (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        (by unfold StripPrice.start; linarith [Nat.cast_nonneg (α := ℝ) j.val]))
    exact (nmulDn_le _ _).trans (mul_le_mul hsq hqDn (div_nonneg (Nat.cast_nonneg _) S_pos.le) (sq_nonneg _))
  have hgap_le : ((Nat.sub (Nat.add sDn cRefMeanDn) fullHi : ℕ) : ℝ) / S ≤
      max (StripPrice.start j + reference - full (base b + 1 / 16)) 0 := by
    have href : (cRefMeanDn : ℝ) / S ≤ reference := by unfold cRefMeanDn reference S; norm_num
    by_cases hg : fullHi ≤ Nat.add sDn cRefMeanDn
    · change ((Nat.add sDn cRefMeanDn - fullHi : ℕ) : ℝ) / S ≤ _
      rw [Nat.cast_sub hg, Nat.add_eq, Nat.cast_add, sub_div, add_div]
      exact le_trans (by linarith) (le_max_left _ _)
    · change ((Nat.add sDn cRefMeanDn - fullHi : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hg), Nat.cast_zero, zero_div]
      exact le_max_right _ _
  have ht2 : ((Nat.div (nmulDn (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)
      (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)) 25 : ℕ) : ℝ) / S ≤
      max (start j + reference - full (base b + 1 / 16)) 0 ^ 2 / 25 := by
    have hsq : (nmulDn (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)
        (Nat.sub (Nat.add sDn cRefMeanDn) fullHi) : ℝ) / S ≤
        max (start j + reference - full (base b + 1 / 16)) 0 ^ 2 := by
      rw [sq]
      exact (nmulDn_le _ _).trans (mul_le_mul hgap_le hgap_le (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        (le_max_right _ _))
    have hdiv : ((Nat.div (nmulDn (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)
        (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)) 25 : ℕ) : ℝ) * 25 ≤
        (nmulDn (Nat.sub (Nat.add sDn cRefMeanDn) fullHi) (Nat.sub (Nat.add sDn cRefMeanDn) fullHi) : ℝ) := by
      exact_mod_cast Nat.div_mul_le_self _ 25
    have hdiv2 : ((Nat.div (nmulDn (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)
        (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)) 25 : ℕ) : ℝ) / S ≤
        ((nmulDn (Nat.sub (Nat.add sDn cRefMeanDn) fullHi) (Nat.sub (Nat.add sDn cRefMeanDn) fullHi) : ℝ) / S) / 25 := by
      rw [le_div_iff₀ (by norm_num), div_mul_eq_mul_div]
      exact div_le_div_of_nonneg_right hdiv S_pos.le
    exact hdiv2.trans (div_le_div_of_nonneg_right hsq (by norm_num))
  have hsb : (sbMin : ℝ) / S ≤
      (nmulDn (nmulDn (Nat.sub sDn 7247980650300) (Nat.sub sDn 7247980650300))
        (qLowerSmall14 (Nat.sub (ndivUp dUp 2) (nsdivDn (Nat.sub lnMLo 373271003578) dUp))) : ℝ) / S +
      ((Nat.div (nmulDn (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)
        (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)) 25 : ℕ) : ℝ) / S := by
    have hadd : (sbMin : ℝ) / S ≤
        ((Nat.add (nmulDn (nmulDn (Nat.sub sDn 7247980650300) (Nat.sub sDn 7247980650300))
          (qLowerSmall14 (Nat.sub (ndivUp dUp 2) (nsdivDn (Nat.sub lnMLo 373271003578) dUp))))
          (Nat.div (nmulDn (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)
            (Nat.sub (Nat.add sDn cRefMeanDn) fullHi)) 25) : ℕ) : ℝ) / S :=
      div_le_div_of_nonneg_right (by exact_mod_cast hj) S_pos.le
    rwa [Nat.add_eq, Nat.cast_add, add_div] at hadd
  unfold shortBin; linarith

/-! ### Part 4: Pure-`Nat`/`SN` Per-Cell & Range Checker for `StripPrice.Cell` -/

private theorem convex_strip_curve {d0 B C a : ℝ}
    (hsec_nn : 0 ≤ qSecond B C a) (hsec_hi : qSecond B C a ≤ 250) :
    ConvexOn ℝ (Icc (7.55 : ℝ) 10) (qCurve d0 B C a) :=
  convex_qCurve (by norm_num : (0 : ℝ) < 7.55) hsec_nn hsec_hi
    (by norm_num : (0 : ℝ) ≤ 8.5) (by norm_num) (by norm_num)

/-- Helper: `SN` interval enclosure for `x^2` from `x : SN`. -/
def snSqIv (x : SN) : IV := IV.mul ⟨x, x⟩ ⟨x, x⟩

/-- Heuristic log-shift `a ≈ log(idealLo / expM0Up)`, certified by `expSNUp a`. -/
def cellShiftA (idealLo expM0Up : ℕ) : SN :=
  let ratioDn := nsdivDn idealLo expM0Up
  let uSN := SN.sub (SN.pos ratioDn) SN.one
  let u2 := SN.mulTrunc uSN uSN
  let u3 := SN.mulTrunc u2 uSN
  let u4 := SN.mulTrunc u3 uSN
  let u5 := SN.mulTrunc u4 uSN
  let u6 := SN.mulTrunc u5 uSN
  SN.sub (SN.sub (SN.add (SN.sub (SN.add (SN.sub uSN (SN.divNatTrunc u2 2)) (SN.divNatTrunc u3 3))
    (SN.divNatTrunc u4 4)) (SN.divNatTrunc u5 5)) (SN.divNatTrunc u6 6)) (SN.pos 4000)

/-- Side checks for `NormalScaled` survival & sourcePDF evaluators at `sh = 33`. -/
def stripNormOk (x : ℕ) : Bool :=
  let tDn := Nat.div x 5
  let tUp := ndivUp x 5
  let eS := SN.sub (SN.pos (Nat.mul 33 S)) (SN.pos (Nat.div (nmulDn tDn tDn) 2))
  let eP := SN.sub (SN.pos (Nat.mul 33 S)) (SN.pos (Nat.div (nmulDn x x) 50))
  Nat.ble (Nat.mul 5 S) x && Nat.blt 0 tDn && Nat.blt 0 (nmulDn tDn tDn) &&
  Nat.blt 0 (nmulDn tUp tUp) &&
  Nat.blt 0 (nmulDn tDn (hornerDn q12Coeffs (nsdivDn S (nmulUp tDn tDn)))) &&
  (eS.neg || Nat.blt 0 (expNegDn eS.mag)) &&
  (eP.neg || Nat.blt 0 (expNegDn eP.mag))

/-- Compute tangent `(ok, pRat, kRat)` for `Binary.Q M d` transported from `ref` to `idealLo`. -/
def stripTangentCheck (idealLo : ℕ) (ref : RefSpec) : Bool × ℕ × ℕ :=
  let a := cellShiftA idealLo ref.expM0Up
  let okExpA := (a.neg || Nat.blt 0 (expNegDn a.mag)) &&
    Nat.ble (nmulUp ref.expM0Up (expSNUp a)) idealLo
  let twoA := SN.add a a
  let ab2Iv := IV.mul ⟨twoA, twoA⟩ ⟨ref.bLo, ref.bHi⟩
  let a2Iv := snSqIv a
  let secIv := IV.add (IV.sub ⟨SN.pos ref.cLo, SN.pos ref.cHi⟩ ab2Iv) a2Iv
  let okSec := SN.le secIv.hi (SN.pos (Nat.mul 250 S))
  let d02Dn := nmulDn ref.d0 ref.d0
  let d02Up := nmulUp ref.d0 ref.d0
  let okD2 := Nat.blt 0 d02Dn
  let inv2d02 : IV := ⟨SN.pos (nsdivDn S (Nat.mul 2 d02Up)), SN.pos (nsdivUp S (Nat.mul 2 d02Dn))⟩
  let numIv := IV.sub ab2Iv a2Iv
  let fracExpIv := IV.mul numIv inv2d02
  let halfALo := SN.sub (SN.divNatTrunc a 2) (SN.pos 1)
  let expArgLo := SN.sub (SN.add halfALo fracExpIv.lo) (SN.pos (Nat.mul ref.sh S))
  let q := nmulDn (nmulDn (nmulDn phi0Dn ref.q0Lo) ref.d0) (expSNDn expArgLo)
  let invD02 : IV := ⟨SN.pos (nsdivDn S d02Up), SN.pos (nsdivUp S d02Dn)⟩
  let d02Qtr : IV := ⟨SN.pos (Nat.div d02Dn 4), SN.pos (ndivUp d02Up 4)⟩
  let rateIv := IV.sub (IV.sub d02Qtr ⟨SN.one, SN.one⟩) (IV.mul secIv invD02)
  let invD0 : IV := ⟨SN.pos (nsdivDn S ref.d0), SN.pos (nsdivUp S ref.d0)⟩
  let slopeIv := IV.mul ⟨SN.pos q, SN.pos q⟩ (IV.mul rateIv invD0)
  let pRat := slopeIv.lo.mag
  let sErr := (SN.sub slopeIv.hi slopeIv.lo).mag
  let okSlope := (!slopeIv.lo.neg) && Nat.blt 0 slopeIv.lo.mag && SN.le slopeIv.lo slopeIv.hi &&
    Nat.ble (nmulUp sErr 43100855808820) q
  let q' := Nat.sub q (nmulUp sErr 43100855808820)
  let kRat := Nat.add q' (nmulDn pRat ref.d0)
  (okExpA && okSec && okD2 && okSlope, pRat, kRat)

/-- Endpoint toll, price test, root, and retained check in `exp(33)`-scaled units. -/
def stripPriceCheck (idx xL xR sLDn sLUp sRDn sRUp fLDn v : ℕ) : Bool :=
  let ctRendDn := SN.sub (SN.pos (nmulDn cTailSDn sRendDn)) (SN.pos (nmulUp (Nat.sub cTwoBUp xRend) fRendUp))
  let ctLUp := SN.sub (SN.pos (nmulUp cTailSUp sLUp)) (SN.pos (nmulDn (Nat.sub cTwoBDn xL) fLDn))
  let tollDn := SN.sub ctRendDn ctLUp
  let dqLUp := if Nat.ble sLUp sRendDn then Nat.sub sRendUp sLDn
               else if Nat.ble sRendUp sLDn then Nat.sub sLUp sRendDn
               else Nat.max (Nat.sub sRendUp sLDn) (Nat.sub sLUp sRendDn)
  let dqRUp := if Nat.ble sRUp sRendDn then Nat.sub sRendUp sRDn
               else if Nat.ble sRendUp sRDn then Nat.sub sRUp sRendDn
               else Nat.max (Nat.sub sRendUp sRDn) (Nat.sub sRUp sRendDn)
  let swUp := Nat.max dqLUp dqRUp
  let shL := if Nat.ble xL xRend then Nat.sub xRend xL else Nat.sub xL xRend
  let shR := if Nat.ble xR xRend then Nat.sub xRend xR else Nat.sub xR xRend
  let shUp := Nat.max shL shR
  let epPen := Nat.add (Nat.add (nmulUp cSqUp (nmulUp swUp swUp)) (nmulUp (nmulUp c0045Up shUp) swUp))
    (nmulUp c2e8Up swUp)
  let epDn := SN.sub tollDn (SN.pos epPen)
  let revDn := nmulDn sRDn v
  let debUp := Nat.add (Nat.add (nmulUp c1e8Up sLUp) (nmulUp cCutUp (nmulUp sLUp sLUp)))
    (nmulUp cSensUp (nmulUp sLUp sLUp))
  let driftUp := Nat.add (nmulUp c23Up sLUp) (nmulUp c0625Up swUp)
  let stiffDeb := nmulUp cStiffUp (nmulUp driftUp driftUp)
  let minDn := SN.sub (SN.add epDn (SN.pos revDn)) (SN.pos (Nat.add debUp stiffDeb))
  let okFloor := (!minDn.neg) && Nat.ble cFinalSideUp minDn.mag
  let okRoot := Nat.ble cGapTotUp (Nat.mul 2 minDn.mag) ||
    (Nat.ble driftUp c2StiffRadDn &&
      Nat.ble (nmulUp c2StiffUp (Nat.sub cGapTotUp (Nat.mul 2 minDn.mag)))
        (nmulDn (Nat.sub c2StiffRadDn driftUp) (Nat.sub c2StiffRadDn driftUp)))
  let okRet := (Nat.ble 660477 idx && Nat.ble (Nat.add idx 1) 662428) ||
    Nat.ble cGapTotUp (Nat.add minDn.mag cFinalSideDn)
  okFloor && okRoot && okRet

/-- Pure-`Nat`/`SN` single-cell certificate check for `(b, j)`. -/
def checkStripCell (b sbMin : ℕ) (ref : RefSpec) (j : ℕ) : Bool :=
  let idx := Nat.add 641024 (Nat.add (Nat.mul 1024 b) j)
  let xL := Nat.mul idx 1073741824 -- exact left (b, j) * S
  let xR := Nat.add xL 1073741824  -- exact right (b, j) * S
  let xL52Dn := Nat.add xL c52Dn
  let xL52Up := Nat.add xL c52Up
  let okN := stripNormOk xL && stripNormOk xR && stripNormOk xL52Dn && stripNormOk xL52Up
  let sLDn := survScaledDn 33 xL;   let sLUp := survScaledUp 33 xL
  let sRDn := survScaledDn 33 xR;   let sRUp := survScaledUp 33 xR
  let fLDn := pdfScaledDn 33 xL;    let fLUp := pdfScaledUp 33 xL
  let s52Dn := survScaledDn 33 xL52Up; let s52Up := survScaledUp 33 xL52Dn
  let f52Dn := pdfScaledDn 33 xL52Up;  let f52Up := pdfScaledUp 33 xL52Dn
  let massDn := Nat.sub sLDn s52Up
  let massUp := Nat.sub sLUp s52Dn
  let okM := Nat.blt s52Up sLDn && Nat.blt 0 sLUp && Nat.blt 0 massDn && Nat.blt 0 massUp &&
    Nat.ble f52Up fLDn && Nat.ble f52Dn fLUp
  let fracDn := nsdivDn massDn sLUp
  let meanUp := nsdivUp (Nat.mul 25 (Nat.sub fLUp f52Dn)) massDn
  let travUp := Nat.sub (Nat.add meanUp 1073741824) cRefMeanDn
  let xLfL := nmulDn xL fLDn
  let x52f52 := nmulUp xL52Up f52Up
  let termVar := nsdivDn (Nat.mul 25 (Nat.sub xLfL x52f52)) massUp
  let varDn := Nat.sub (Nat.add (Nat.mul 25 S) termVar) (nmulUp meanUp meanUp)
  let variDn := nmulDn varDn cExpVarDn
  let idealLo := Nat.sub (nsdivDn sWcutDn sLUp) S
  let tan := stripTangentCheck idealLo ref
  let okTan := tan.1
  let pRat := tan.2.1
  let kRat := tan.2.2
  let midPen := Nat.add (nmulUp pRat travUp) (ndivUp (Nat.mul 25 (nmulUp pRat pRat)) 4)
  let vMid := nmulDn fracDn (Nat.sub (Nat.add kRat (nmulDn c03845Dn variDn)) midPen)
  let vFar := nmulDn fracDn (Nat.div (nmulDn (Nat.sub (Nat.mul 10 S) travUp) (Nat.sub (Nat.mul 10 S) travUp)) 25)
  let vSm := nmulDn fracDn sbMin
  let v := Nat.min vMid (Nat.min vFar vSm)
  let okV := Nat.blt 0 v && Nat.blt v S && Nat.ble travUp (Nat.mul 10 S) &&
    Nat.ble cRefMeanDn (Nat.add meanUp 1073741824)
  okN && okM && okTan && okV && stripPriceCheck idx xL xR sLDn sLUp sRDn sRUp fLDn v

/-- Pattern-matched `O(n)` range loop over `j ∈ [lo, lo + n)`. -/
def checkStripRange (b sbMin : ℕ) (ref : RefSpec) (lo : ℕ) : ℕ → Bool
  | 0 => true
  | n + 1 =>
    let ok := checkStripCell b sbMin ref (Nat.add lo n)
    if ok then checkStripRange b sbMin ref lo n else false

private theorem checkStripRange_elim {b sbMin : ℕ} {ref : RefSpec} {lo n : ℕ}
    (h : checkStripRange b sbMin ref lo n = true) :
    ∀ j, lo ≤ j → j < lo + n → checkStripCell b sbMin ref j = true := by
  induction n with
  | zero => intro j h1 h2; omega
  | succ n ih =>
    intro j h1 h2
    simp only [checkStripRange] at h
    split_ifs at h with hc
    rcases Nat.lt_succ_iff_lt_or_eq.mp (show j < (lo + n) + 1 by omega) with hlt | rfl
    · exact ih h j h1 hlt
    · exact hc

private theorem abs_sub_le_dqUp {aLo aHi bLo bHi : ℕ} {a b : ℝ}
    (ha1 : (aLo : ℝ) / S ≤ a) (ha2 : a ≤ (aHi : ℝ) / S)
    (hb1 : (bLo : ℝ) / S ≤ b) (hb2 : b ≤ (bHi : ℝ) / S) :
    |a - b| ≤ ((if Nat.ble bHi aLo then Nat.sub aHi bLo
                else if Nat.ble aHi bLo then Nat.sub bHi aLo
                else Nat.max (Nat.sub aHi bLo) (Nat.sub bHi aLo) : ℕ) : ℝ) / S := by
  have h1 : a - b ≤ ((Nat.sub aHi bLo : ℕ) : ℝ) / S := by
    by_cases hle : bLo ≤ aHi
    · change a - b ≤ ((aHi - bLo : ℕ) : ℝ) / S; rw [Nat.cast_sub hle, sub_div]; linarith
    · change a - b ≤ ((aHi - bLo : ℕ) : ℝ) / S
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
      have : (aHi : ℝ) / S < (bLo : ℝ) / S := div_lt_div_of_pos_right (by exact_mod_cast lt_of_not_ge hle) S_pos
      linarith
  have h2 : b - a ≤ ((Nat.sub bHi aLo : ℕ) : ℝ) / S := by
    by_cases hle : aLo ≤ bHi
    · change b - a ≤ ((bHi - aLo : ℕ) : ℝ) / S; rw [Nat.cast_sub hle, sub_div]; linarith
    · change b - a ≤ ((bHi - aLo : ℕ) : ℝ) / S
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
      have : (bHi : ℝ) / S < (aLo : ℝ) / S := div_lt_div_of_pos_right (by exact_mod_cast lt_of_not_ge hle) S_pos
      linarith
  split_ifs with c1 c2
  · have hle : bHi ≤ aLo := Nat.ble_eq.mp c1
    have hge : b ≤ a := by
      have : (bHi : ℝ) / S ≤ (aLo : ℝ) / S := div_le_div_of_nonneg_right (by exact_mod_cast hle) S_pos.le
      linarith
    rw [abs_of_nonneg (sub_nonneg.mpr hge)]; exact h1
  · have hle : aHi ≤ bLo := Nat.ble_eq.mp c2
    have hge : a ≤ b := by
      have : (aHi : ℝ) / S ≤ (bLo : ℝ) / S := div_le_div_of_nonneg_right (by exact_mod_cast hle) S_pos.le
      linarith
    rw [abs_of_nonpos (sub_nonpos.mpr hge), neg_sub]; exact h2
  · rw [abs_le]
    have hm1 : ((Nat.sub aHi bLo : ℕ) : ℝ) / S ≤ ((Nat.max (Nat.sub aHi bLo) (Nat.sub bHi aLo) : ℕ) : ℝ) / S :=
      div_le_div_of_nonneg_right (by exact_mod_cast Nat.le_max_left _ _) S_pos.le
    have hm2 : ((Nat.sub bHi aLo : ℕ) : ℝ) / S ≤ ((Nat.max (Nat.sub aHi bLo) (Nat.sub bHi aLo) : ℕ) : ℝ) / S :=
      div_le_div_of_nonneg_right (by exact_mod_cast Nat.le_max_right _ _) S_pos.le
    exact ⟨by linarith, h1.trans hm1⟩

private theorem abs_sub_nat_eq (x y : ℕ) :
    |(x : ℝ) / S - (y : ℝ) / S| = ((if Nat.ble x y then Nat.sub y x else Nat.sub x y : ℕ) : ℝ) / S := by
  split_ifs with h
  · have hle : x ≤ y := Nat.ble_eq.mp h
    rw [abs_of_nonpos (sub_nonpos.mpr (div_le_div_of_nonneg_right (by exact_mod_cast hle) S_pos.le)), neg_sub]
    change _ = ((y - x : ℕ) : ℝ) / S; rw [Nat.cast_sub hle, sub_div]
  · have hle : y ≤ x := by
      by_contra hlt; push_neg at hlt; exact h (Nat.ble_eq.mpr hlt.le)
    rw [abs_of_nonneg (sub_nonneg.mpr (div_le_div_of_nonneg_right (by exact_mod_cast hle) S_pos.le))]
    change _ = ((x - y : ℕ) : ℝ) / S; rw [Nat.cast_sub hle, sub_div]

private theorem norm_bounds_of_ok (x : ℕ) (hok : stripNormOk x = true) :
    (survScaledDn 33 x : ℝ) / S ≤ Real.exp 33 * survival ((x : ℝ) / S) ∧
    Real.exp 33 * survival ((x : ℝ) / S) ≤ (survScaledUp 33 x : ℝ) / S ∧
    (pdfScaledDn 33 x : ℝ) / S ≤ Real.exp 33 * sourcePDF ((x : ℝ) / S) ∧
    Real.exp 33 * sourcePDF ((x : ℝ) / S) ≤ (pdfScaledUp 33 x : ℝ) / S := by
  unfold stripNormOk at hok
  dsimp only at hok
  simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.blt_eq, Nat.ble_eq] at hok
  obtain ⟨⟨⟨⟨⟨⟨h5, ht⟩, ht2d⟩, ht2u⟩, hden⟩, heS⟩, heP⟩ := hok
  refine ⟨survScaledDn_le 33 x h5 ht2u,
    le_survScaledUp 33 x ht ht2d hden (fun hn => heS.elim (fun h => absurd (hn.symm.trans h) (by decide)) id),
    pdfScaledDn_le 33 x,
    le_pdfScaledUp 33 x (fun hn => heP.elim (fun h => absurd (hn.symm.trans h) (by decide)) id)⟩

private theorem mul_exp33_sq_div (c x : ℝ) :
    Real.exp 33 * (x ^ 2 / c) = (1 / c * Real.exp (-33)) * (Real.exp 33 * x) ^ 2 := by
  have h : Real.exp (-33) * Real.exp 33 = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  have he : Real.exp 33 * (x ^ 2 / c) = (Real.exp (-33) * Real.exp 33) * (Real.exp 33 * (x ^ 2 / c)) := by
    rw [h, one_mul]
  rw [he]; ring

private theorem mul_exp33_c_sq_div (k c x : ℝ) :
    Real.exp 33 * ((x * k) ^ 2 / c) = (k ^ 2 / c * Real.exp (-33)) * (Real.exp 33 * x) ^ 2 := by
  have h : Real.exp (-33) * Real.exp 33 = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
  have he : Real.exp 33 * ((x * k) ^ 2 / c) = (Real.exp (-33) * Real.exp 33) * (Real.exp 33 * ((x * k) ^ 2 / c)) := by
    rw [h, one_mul]
  rw [he]; ring

private theorem tangent_of_slopeIv {M : ℝ} {ref : RefSpec} {a : SN} {q : ℕ} {slopeIv : IV}
    {massS B C : ℝ}
    (hm_exp : Real.exp ((ref.m0 : ℝ) / S + a.toReal) ≤ M)
    (hd0_mem : (ref.d0 : ℝ) / S ∈ Icc (7.55 : ℝ) 10)
    (hmassS_pos : 0 < massS)
    (hI0 : massS = ∫ u in (-((ref.nNeg : ℝ) / 8))..((ref.nPos : ℝ) / 8),
      qKernelS ref.sh ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) u)
    (hI1 : massS * B = ∫ u in (-((ref.nNeg : ℝ) / 8))..((ref.nPos : ℝ) / 8),
      (u - (ref.m0 : ℝ) / S) * qKernelS ref.sh ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) u)
    (hI2 : massS * C = ∫ u in (-((ref.nNeg : ℝ) / 8))..((ref.nPos : ℝ) / 8),
      (u - (ref.m0 : ℝ) / S) ^ 2 * qKernelS ref.sh ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) u)
    (hsec_hi : qSecond B C a.toReal ≤ 250)
    (hq_le : (q : ℝ) / S ≤ phi 0 * massS * ((ref.d0 : ℝ) / S *
      Real.exp (qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((ref.d0 : ℝ) / S) - (ref.sh : ℝ))))
    (hslope_mem : slopeIv.Mem (((q : ℝ) / S) * qRate B C a.toReal ((ref.d0 : ℝ) / S) / ((ref.d0 : ℝ) / S)))
    (hsl_neg : slopeIv.lo.neg = false)
    (hq_ge_err : nmulUp (SN.sub slopeIv.hi slopeIv.lo).mag 43100855808820 ≤ q) :
    let pRat := slopeIv.lo.mag
    let sErr := (SN.sub slopeIv.hi slopeIv.lo).mag
    let q' := Nat.sub q (nmulUp sErr 43100855808820)
    let kRat := Nat.add q' (nmulDn pRat ref.d0)
    ∀ d ∈ Icc (7.55 : ℝ) 10, (kRat : ℝ) / S - (pRat : ℝ) / S * d ≤ Binary.Q M d := by
  intro pRat sErr q' kRat
  have hd0_pos : (0 : ℝ) < (ref.d0 : ℝ) / S := lt_of_lt_of_le (by norm_num) hd0_mem.1
  have hpRat_eq : slopeIv.lo.toReal = (pRat : ℝ) / S := by
    rw [SN.toReal, hsl_neg]; simp only [Bool.false_eq_true, if_false]; rfl
  have hsErr_ge : |((q : ℝ) / S) * qRate B C a.toReal ((ref.d0 : ℝ) / S) / ((ref.d0 : ℝ) / S) - (pRat : ℝ) / S| ≤
      (sErr : ℝ) / S := by
    have hdiff_nn : 0 ≤ ((q : ℝ) / S) * qRate B C a.toReal ((ref.d0 : ℝ) / S) / ((ref.d0 : ℝ) / S) - (pRat : ℝ) / S := by
      linarith [hslope_mem.1, hpRat_eq]
    rw [abs_of_nonneg hdiff_nn]
    have hhi_le : slopeIv.hi.toReal - slopeIv.lo.toReal ≤ (sErr : ℝ) / S := by
      have h1 : (SN.sub slopeIv.hi slopeIv.lo).toReal = slopeIv.hi.toReal - slopeIv.lo.toReal := SN.toReal_sub _ _
      have h2 := le_abs_self (SN.sub slopeIv.hi slopeIv.lo).toReal
      rw [SN.abs_toReal] at h2; linarith
    linarith [hslope_mem.2, hpRat_eq]
  have hmax245 : max (10 - (ref.d0 : ℝ) / S) ((ref.d0 : ℝ) / S - 7.55) ≤ (43100855808820 : ℝ) / S := by
    have h245 : (2.45 : ℝ) ≤ (43100855808820 : ℝ) / S := by unfold S; norm_num
    exact max_le (by linarith [hd0_mem.1]) (by linarith [hd0_mem.2])
  have hq'_le : (q' : ℝ) / S ≤ (q : ℝ) / S - ((sErr : ℝ) / S) * max (10 - (ref.d0 : ℝ) / S) ((ref.d0 : ℝ) / S - 7.55) := by
    have hmul : ((sErr : ℝ) / S) * max (10 - (ref.d0 : ℝ) / S) ((ref.d0 : ℝ) / S - 7.55) ≤
        (nmulUp sErr 43100855808820 : ℝ) / S :=
      (mul_le_mul_of_nonneg_left hmax245 (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    change ((q - nmulUp sErr 43100855808820 : ℕ) : ℝ) / S ≤ _
    rw [Nat.cast_sub hq_ge_err, sub_div]; linarith only [hmul]
  have huL_le_uR : -((ref.nNeg : ℝ) / 8) ≤ (ref.nPos : ℝ) / 8 := by
    linarith [div_nonneg (Nat.cast_nonneg ref.nNeg) (by norm_num : (0 : ℝ) ≤ 8),
              div_nonneg (Nat.cast_nonneg ref.nPos) (by norm_num : (0 : ℝ) ≤ 8)]
  have htan_raw := qTangent_agrees_scaled (M := M) (sh := ref.sh) (m0 := (ref.m0 : ℝ) / S)
    (d0 := (ref.d0 : ℝ) / S) (a := a.toReal) (uL := -((ref.nNeg : ℝ) / 8)) (uR := (ref.nPos : ℝ) / 8)
    (dLo := 7.55) (dHi := 10) (secHi := 250) (rMin := 8.5) (x := (ref.d0 : ℝ) / S)
    (q := (q : ℝ) / S) (q' := (q' : ℝ) / S) (sRat := (pRat : ℝ) / S) (sErr := (sErr : ℝ) / S)
    hm_exp hd0_pos huL_le_uR hmassS_pos hI0 hI1 hI2 (by norm_num) hsec_hi (by norm_num) (by norm_num)
    (by norm_num) hd0_mem (div_nonneg (Nat.cast_nonneg _) S_pos.le) hq_le hsErr_ge hq'_le
  intro d hd
  have hbase := htan_raw d hd
  have hk : (kRat : ℝ) / S ≤ (q' : ℝ) / S + (pRat : ℝ) / S * ((ref.d0 : ℝ) / S) := by
    unfold kRat; rw [Nat.add_eq, Nat.cast_add, add_div]
    linarith only [nmulDn_le pRat ref.d0]
  linarith only [hbase, hk]

set_option maxHeartbeats 600000 in
private theorem strip_price_of_bounds {i : Index} {idx xL xR sLDn sLUp sRDn sRUp fLDn v : ℕ}
    (hidxL : left i = (idx : ℝ) / 16384)
    (hxL : (xL : ℝ) / S = left i) (hxR : (xR : ℝ) / S = right i)
    (hsLDn : (sLDn : ℝ) / S ≤ Real.exp 33 * survival (left i))
    (hsLUp : Real.exp 33 * survival (left i) ≤ (sLUp : ℝ) / S)
    (hfLDn : (fLDn : ℝ) / S ≤ Real.exp 33 * sourcePDF (left i))
    (hsRDn : (sRDn : ℝ) / S ≤ Real.exp 33 * survival (right i))
    (hsRUp : Real.exp 33 * survival (right i) ≤ (sRUp : ℝ) / S)
    (hprice : stripPriceCheck idx xL xR sLDn sLUp sRDn sRUp fLDn v = true) :
    (price i ((v : ℝ) / S)).Test Terms.final StripPrice.center trialCap StripPrice.radius ∧
    (StripPrice.center + (price i ((v : ℝ) / S)).minimum Terms.final + finalSide < trialCap →
      660477 / 16384 ≤ left i ∧ right i ≤ 662428 / 16384) := by
  unfold stripPriceCheck at hprice
  dsimp only at hprice
  set ctRendDn := SN.sub (SN.pos (nmulDn cTailSDn sRendDn)) (SN.pos (nmulUp (Nat.sub cTwoBUp xRend) fRendUp))
  set ctLUp := SN.sub (SN.pos (nmulUp cTailSUp sLUp)) (SN.pos (nmulDn (Nat.sub cTwoBDn xL) fLDn))
  set tollDn := SN.sub ctRendDn ctLUp
  set dqLUp := if Nat.ble sLUp sRendDn then Nat.sub sRendUp sLDn
               else if Nat.ble sRendUp sLDn then Nat.sub sLUp sRendDn
               else Nat.max (Nat.sub sRendUp sLDn) (Nat.sub sLUp sRendDn)
  set dqRUp := if Nat.ble sRUp sRendDn then Nat.sub sRendUp sRDn
               else if Nat.ble sRendUp sRDn then Nat.sub sRUp sRendDn
               else Nat.max (Nat.sub sRendUp sRDn) (Nat.sub sRUp sRendDn)
  set swUp := Nat.max dqLUp dqRUp
  set shL := if Nat.ble xL xRend then Nat.sub xRend xL else Nat.sub xL xRend
  set shR := if Nat.ble xR xRend then Nat.sub xRend xR else Nat.sub xR xRend
  set shUp := Nat.max shL shR
  set epPen := Nat.add (Nat.add (nmulUp cSqUp (nmulUp swUp swUp)) (nmulUp (nmulUp c0045Up shUp) swUp))
    (nmulUp c2e8Up swUp)
  set epDn := SN.sub tollDn (SN.pos epPen)
  set revDn := nmulDn sRDn v
  set debUp := Nat.add (Nat.add (nmulUp c1e8Up sLUp) (nmulUp cCutUp (nmulUp sLUp sLUp)))
    (nmulUp cSensUp (nmulUp sLUp sLUp))
  set driftUp := Nat.add (nmulUp c23Up sLUp) (nmulUp c0625Up swUp)
  set stiffDeb := nmulUp cStiffUp (nmulUp driftUp driftUp)
  set minDn := SN.sub (SN.add epDn (SN.pos revDn)) (SN.pos (Nat.add debUp stiffDeb))
  have hpr1 := Bool.and_eq_true _ _ |>.mp hprice
  have hpr2 := Bool.and_eq_true _ _ |>.mp hpr1.1
  have hokFloor : (!minDn.neg) = true ∧ cFinalSideUp ≤ minDn.mag := by
    have h := hpr2.1; simp only [Bool.and_eq_true, Nat.ble_eq] at h; exact h
  have hokRoot := hpr2.2
  have hokRet := hpr1.2
  have he33p : (0 : ℝ) < Real.exp 33 := Real.exp_pos 33
  have hc := strip_constants_sound
  have hsw : Real.exp 33 * swing i ≤ (swUp : ℝ) / S := by
    unfold swing swUp
    rw [mul_max_of_nonneg _ _ he33p.le]
    have hdq : ∀ x, Real.exp 33 * |dq 40.375 x| = |Real.exp 33 * survival 40.375 - Real.exp 33 * survival x| := by
      intro x
      rw [dq, Cal.F_tail, Cal.F_tail]
      conv_lhs => rw [← abs_of_pos he33p]
      rw [← abs_mul]; congr 1; ring
    rw [hdq (left i), hdq (right i)]
    exact max_le
      ((abs_sub_le_dqUp sRend_bounds.1 sRend_bounds.2 hsLDn hsLUp).trans
        (div_le_div_of_nonneg_right (by exact_mod_cast Nat.le_max_left _ _) S_pos.le))
      ((abs_sub_le_dqUp sRend_bounds.1 sRend_bounds.2 hsRDn hsRUp).trans
        (div_le_div_of_nonneg_right (by exact_mod_cast Nat.le_max_right _ _) S_pos.le))
  have hsh : StripPrice.shift i ≤ (shUp : ℝ) / S := by
    unfold StripPrice.shift shUp
    rw [← hxL, ← hxR, ← xRend_eq, abs_sub_nat_eq, abs_sub_nat_eq]
    exact max_le
      (div_le_div_of_nonneg_right (by exact_mod_cast Nat.le_max_left _ _) S_pos.le)
      (div_le_div_of_nonneg_right (by exact_mod_cast Nat.le_max_right _ _) S_pos.le)
  have htoll : tollDn.toReal ≤ Real.exp 33 * toll 40.375 (left i) 36.13753387 0.101118813 := by
    rw [toll_tail, mul_sub]
    have hrend : ctRendDn.toReal ≤ Real.exp 33 * tailPrice 36.13753387 0.101118813 40.375 := by
      unfold tailPrice ctRendDn
      rw [SN.toReal_sub, SN.toReal_pos, SN.toReal_pos]
      have h1 : (nmulDn cTailSDn sRendDn : ℝ) / S ≤
          (1 + 36.13753387 ^ 2 / 25 + 0.101118813) * (Real.exp 33 * survival 40.375) :=
        (nmulDn_le _ _).trans (mul_le_mul hc.1 sRend_bounds.1 (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by norm_num))
      have h2 : (2 * 36.13753387 - 40.375) * (Real.exp 33 * sourcePDF 40.375) ≤
          (nmulUp (Nat.sub cTwoBUp xRend) fRendUp : ℝ) / S := by
        have hsub : 2 * (36.13753387 : ℝ) - 40.375 ≤ ((Nat.sub cTwoBUp xRend : ℕ) : ℝ) / S := by
          have hle : xRend ≤ cTwoBUp := by decide
          change _ ≤ ((cTwoBUp - xRend : ℕ) : ℝ) / S
          rw [Nat.cast_sub hle, sub_div, xRend_eq]; linarith [hc.2.2.2.1]
        exact (mul_le_mul hsub fRend_bounds.2 (mul_pos he33p (sourcePDF_pos _)).le
          (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
      linarith
    have hleft : Real.exp 33 * tailPrice 36.13753387 0.101118813 (left i) ≤ ctLUp.toReal := by
      unfold tailPrice ctLUp
      rw [SN.toReal_sub, SN.toReal_pos, SN.toReal_pos]
      have h1 : (1 + 36.13753387 ^ 2 / 25 + 0.101118813) * (Real.exp 33 * survival (left i)) ≤
          (nmulUp cTailSUp sLUp : ℝ) / S :=
        (mul_le_mul hc.2.1 hsLUp (mul_pos he33p (survival_pos _)).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
          (le_nmulUp _ _)
      have h2 : (nmulDn (Nat.sub cTwoBDn xL) fLDn : ℝ) / S ≤
          (2 * 36.13753387 - left i) * (Real.exp 33 * sourcePDF (left i)) := by
        have hxL_le : xL ≤ cTwoBDn := by
          have : (xL : ℝ) / S ≤ (cTwoBDn : ℝ) / S := by
            rw [hxL]; have := (left_range i).2; unfold cTwoBDn S at *
            linarith [show (42.3125 : ℝ) ≤ (1271476438054849 : ℝ) / 17592186044416 by norm_num]
          exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
        have hsub : ((Nat.sub cTwoBDn xL : ℕ) : ℝ) / S ≤ 2 * (36.13753387 : ℝ) - left i := by
          change ((cTwoBDn - xL : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hxL_le, sub_div, hxL]; linarith [hc.2.2.1]
        exact (nmulDn_le _ _).trans (mul_le_mul hsub hfLDn (div_nonneg (Nat.cast_nonneg _) S_pos.le)
          (by linarith [(left_range i).2]))
      linarith
    unfold tollDn; rw [SN.toReal_sub]; linarith
  have hep : epDn.toReal ≤ Real.exp 33 * endpoint i := by
    unfold endpoint epDn epPen
    rw [SN.toReal_sub, SN.toReal_pos, Nat.add_eq, Nat.add_eq, Nat.cast_add, Nat.cast_add, add_div, add_div]
    have hsw_nn : 0 ≤ Real.exp 33 * swing i := mul_nonneg he33p.le (le_trans (abs_nonneg _) (le_max_left _ _))
    have hsw2 : (Real.exp 33 * swing i) ^ 2 ≤ (nmulUp swUp swUp : ℝ) / S := by
      rw [sq]; exact (mul_le_mul hsw hsw hsw_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    have ht1 : Real.exp 33 * (5e11 * swing i ^ 2) ≤ (nmulUp cSqUp (nmulUp swUp swUp) : ℝ) / S := by
      have heq : Real.exp 33 * (5e11 * swing i ^ 2) = (5e11 * Real.exp (-33)) * (Real.exp 33 * swing i) ^ 2 := by
        rw [mul_pow, sq (Real.exp 33)]
        have h1 : Real.exp (-33) * Real.exp 33 = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
        calc Real.exp 33 * (5e11 * swing i ^ 2)
            = 5e11 * (1 * (Real.exp 33 * swing i ^ 2)) := by ring
          _ = 5e11 * ((Real.exp (-33) * Real.exp 33) * (Real.exp 33 * swing i ^ 2)) := by rw [h1]
          _ = (5e11 * Real.exp (-33)) * (Real.exp 33 * Real.exp 33 * swing i ^ 2) := by ring
      rw [heq]
      exact (mul_le_mul hc.2.2.2.2.2.2.2.1 hsw2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    have ht2 : Real.exp 33 * (0.0045 * StripPrice.shift i * swing i) ≤
        (nmulUp (nmulUp c0045Up shUp) swUp : ℝ) / S := by
      have h0045 : (0.0045 : ℝ) ≤ (c0045Up : ℝ) / S := by unfold c0045Up S; norm_num
      have hsh_nn : 0 ≤ StripPrice.shift i := le_trans (abs_nonneg _) (le_max_left _ _)
      have h1 : 0.0045 * StripPrice.shift i ≤ (nmulUp c0045Up shUp : ℝ) / S :=
        (mul_le_mul h0045 hsh hsh_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
      have heq : Real.exp 33 * (0.0045 * StripPrice.shift i * swing i) =
          (0.0045 * StripPrice.shift i) * (Real.exp 33 * swing i) := by ring
      rw [heq]
      exact (mul_le_mul h1 hsw hsw_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    have ht3 : Real.exp 33 * (2e-8 * swing i) ≤ (nmulUp c2e8Up swUp : ℝ) / S := by
      have h2e8 : (2e-8 : ℝ) ≤ (c2e8Up : ℝ) / S := by unfold c2e8Up S; norm_num
      have heq : Real.exp 33 * (2e-8 * swing i) = 2e-8 * (Real.exp 33 * swing i) := by ring
      rw [heq]
      exact (mul_le_mul h2e8 hsw hsw_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    linarith
  have hdrift : Real.exp 33 * (price i ((v : ℝ) / S)).drift ≤ (driftUp : ℝ) / S := by
    unfold StripPrice.price offer driftUp
    simp only
    rw [Nat.add_eq, Nat.cast_add, add_div, mul_add]
    have h23 : (2.3 : ℝ) ≤ (c23Up : ℝ) / S := by unfold c23Up S; norm_num
    have h0625 : (0.625 : ℝ) ≤ (c0625Up : ℝ) / S := by unfold c0625Up S; norm_num
    have h1 : Real.exp 33 * (survival (left i) * 2.3) ≤ (nmulUp c23Up sLUp : ℝ) / S := by
      rw [show Real.exp 33 * (survival (left i) * 2.3) = 2.3 * (Real.exp 33 * survival (left i)) by ring]
      exact (mul_le_mul h23 hsLUp (mul_pos he33p (survival_pos _)).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp _ _)
    have h2 : Real.exp 33 * (0.625 * swing i) ≤ (nmulUp c0625Up swUp : ℝ) / S := by
      rw [show Real.exp 33 * (0.625 * swing i) = 0.625 * (Real.exp 33 * swing i) by ring]
      exact (mul_le_mul h0625 hsw (mul_nonneg he33p.le (le_trans (abs_nonneg _) (le_max_left _ _)))
        (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    linarith
  have hmin : minDn.toReal ≤ Real.exp 33 * (price i ((v : ℝ) / S)).minimum Terms.final := by
    unfold Price.minimum StripPrice.price offer squareDebit minDn
    simp only
    rw [SN.toReal_sub, SN.toReal_add, SN.toReal_pos, SN.toReal_pos, Nat.add_eq, Nat.cast_add, add_div]
    have hrev : (revDn : ℝ) / S ≤ Real.exp 33 * (survival (right i) * ((v : ℝ) / S)) := by
      rw [← mul_assoc]
      exact (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_right hsRDn (div_nonneg (Nat.cast_nonneg _) S_pos.le))
    have hsL2 : (Real.exp 33 * survival (left i)) ^ 2 ≤ (nmulUp sLUp sLUp : ℝ) / S := by
      rw [sq]
      exact (mul_le_mul hsLUp hsLUp (mul_pos he33p (survival_pos _)).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp _ _)
    have h1e8 : Real.exp 33 * (survival (left i) * 1e-8) ≤ (nmulUp c1e8Up sLUp : ℝ) / S := by
      have hc1 : (1e-8 : ℝ) ≤ (c1e8Up : ℝ) / S := by unfold c1e8Up S; norm_num
      rw [show Real.exp 33 * (survival (left i) * 1e-8) = 1e-8 * (Real.exp 33 * survival (left i)) by ring]
      exact (mul_le_mul hc1 hsLUp (mul_pos he33p (survival_pos _)).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp _ _)
    have hcut : Real.exp 33 * ((survival (left i) * 1.4) ^ 2 / (4 * Terms.final.cut)) ≤
        (nmulUp cCutUp (nmulUp sLUp sLUp) : ℝ) / S := by
      rw [mul_exp33_c_sq_div]
      exact (mul_le_mul hc.2.2.2.2.2.2.2.2.1 hsL2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp _ _)
    have hsens : Real.exp 33 * ((survival (left i) * 0.4) ^ 2 / (4 * Terms.final.sensitivity)) ≤
        (nmulUp cSensUp (nmulUp sLUp sLUp) : ℝ) / S := by
      rw [mul_exp33_c_sq_div]
      exact (mul_le_mul hc.2.2.2.2.2.2.2.2.2.1 hsL2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp _ _)
    have hstiff : Real.exp 33 * ((survival (left i) * 2.3 + 0.625 * swing i) ^ 2 / (4 * Terms.final.stiffness)) ≤
        (stiffDeb : ℝ) / S := by
      have hdp_nn : 0 ≤ Real.exp 33 * (price i ((v : ℝ) / S)).drift := by
        unfold StripPrice.price offer; simp only
        exact mul_nonneg he33p.le (add_nonneg (mul_nonneg (survival_pos _).le (by norm_num))
          (mul_nonneg (by norm_num) (le_trans (abs_nonneg _) (le_max_left _ _))))
      have hdp2 : (Real.exp 33 * (survival (left i) * 2.3 + 0.625 * swing i)) ^ 2 ≤ (nmulUp driftUp driftUp : ℝ) / S := by
        rw [sq]
        exact (mul_le_mul hdrift hdrift hdp_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
      rw [mul_exp33_sq_div]
      exact (mul_le_mul hc.2.2.2.2.2.2.2.2.2.2.1 hdp2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp _ _)
    have hdeb : (debUp : ℝ) / S = (nmulUp c1e8Up sLUp : ℝ) / S + (nmulUp cCutUp (nmulUp sLUp sLUp) : ℝ) / S +
        (nmulUp cSensUp (nmulUp sLUp sLUp) : ℝ) / S := by
      unfold debUp; rw [Nat.add_eq, Nat.add_eq, Nat.cast_add, Nat.cast_add, add_div, add_div]
    rw [hdeb]; linarith
  simp only [Bool.not_eq_true'] at hokFloor
  have hmin_eq : minDn.toReal = (minDn.mag : ℝ) / S := by
    rw [SN.toReal, hokFloor.1]; simp only [Bool.false_eq_true, if_false]
  rw [hmin_eq] at hmin
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · change finalSide ≤ (price i ((v : ℝ) / S)).minimum Terms.final
    have h1 : Real.exp 33 * finalSide ≤ Real.exp 33 * (price i ((v : ℝ) / S)).minimum Terms.final :=
      hc.2.2.2.2.1.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hokFloor.2) S_pos.le).trans hmin)
    exact le_of_mul_le_mul_left h1 he33p
  · intro hlt
    simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.ble_eq] at hokRoot
    rcases hokRoot with hge | ⟨hdr_le, hsq_le⟩
    · exfalso
      have hgap_e : Real.exp 33 * (2 * (price i ((v : ℝ) / S)).minimum Terms.final) <
          Real.exp 33 * (trialCap - StripPrice.center) :=
        mul_lt_mul_of_pos_left (by linarith) he33p
      have h1 : (cGapTotUp : ℝ) / S ≤ ((Nat.mul 2 minDn.mag : ℕ) : ℝ) / S :=
        div_le_div_of_nonneg_right (by exact_mod_cast hge) S_pos.le
      rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc] at h1
      linarith [hc.2.2.2.2.2.2.1, hmin, h1, hgap_e]
    · have h2r : Real.exp 33 * (price i ((v : ℝ) / S)).drift ≤ 2 * Terms.final.stiffness * StripPrice.radius * Real.exp 33 :=
        hdrift.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hdr_le) S_pos.le).trans hc.2.2.2.2.2.2.2.2.2.2.2.2.1)
      refine ⟨le_of_mul_le_mul_left (by linarith : Real.exp 33 * (price i ((v : ℝ) / S)).drift ≤
          Real.exp 33 * (2 * Terms.final.stiffness * StripPrice.radius)) he33p, ?_⟩
      apply le_of_mul_le_mul_left _ (sq_pos_of_pos he33p)
      have hlhs_eq : (Real.exp 33) ^ 2 * (2 * Terms.final.stiffness * (trialCap - StripPrice.center -
          2 * (price i ((v : ℝ) / S)).minimum Terms.final)) =
          (2 * Terms.final.stiffness * Real.exp 33) *
          (Real.exp 33 * (trialCap - StripPrice.center) - 2 * (Real.exp 33 * (price i ((v : ℝ) / S)).minimum Terms.final)) := by ring
      have hrhs_eq : (Real.exp 33) ^ 2 * (2 * Terms.final.stiffness * StripPrice.radius - (price i ((v : ℝ) / S)).drift) ^ 2 =
          (2 * Terms.final.stiffness * StripPrice.radius * Real.exp 33 - Real.exp 33 * (price i ((v : ℝ) / S)).drift) ^ 2 := by ring
      rw [hlhs_eq, hrhs_eq]
      have hgap_nn : 0 ≤ Real.exp 33 * (trialCap - StripPrice.center) - 2 * (Real.exp 33 * (price i ((v : ℝ) / S)).minimum Terms.final) := by
        have hlt2 : 2 * (price i ((v : ℝ) / S)).minimum Terms.final < trialCap - StripPrice.center := by linarith only [hlt]
        have := mul_lt_mul_of_pos_left hlt2 he33p
        linarith only [this]
      have hgap_le : Real.exp 33 * (trialCap - StripPrice.center) - 2 * (Real.exp 33 * (price i ((v : ℝ) / S)).minimum Terms.final) ≤
          ((Nat.sub cGapTotUp (Nat.mul 2 minDn.mag) : ℕ) : ℝ) / S := by
        by_cases hsub : Nat.mul 2 minDn.mag ≤ cGapTotUp
        · change _ ≤ ((cGapTotUp - Nat.mul 2 minDn.mag : ℕ) : ℝ) / S
          rw [Nat.cast_sub hsub, Nat.mul_eq, Nat.cast_mul, sub_div, mul_div_assoc]
          have h2 : ((2 : ℕ) : ℝ) = 2 := by norm_num
          rw [h2]; linarith only [hc.2.2.2.2.2.2.1, hmin]
        · exfalso
          have hgt : (cGapTotUp : ℝ) / S < ((Nat.mul 2 minDn.mag : ℕ) : ℝ) / S :=
            div_lt_div_of_pos_right (by exact_mod_cast lt_of_not_ge hsub) S_pos
          rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc] at hgt
          have h2 : ((2 : ℕ) : ℝ) = 2 := by norm_num
          rw [h2] at hgt; linarith only [hc.2.2.2.2.2.2.1, hmin, hgap_nn, hgt]
      have hlhs : (2 * Terms.final.stiffness * Real.exp 33) *
          (Real.exp 33 * (trialCap - StripPrice.center) - 2 * (Real.exp 33 * (price i ((v : ℝ) / S)).minimum Terms.final)) ≤
          (nmulUp c2StiffUp (Nat.sub cGapTotUp (Nat.mul 2 minDn.mag)) : ℝ) / S :=
        (mul_le_mul hc.2.2.2.2.2.2.2.2.2.2.2.1 hgap_le hgap_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
          (le_nmulUp _ _)
      have hdiff_ge : ((Nat.sub c2StiffRadDn driftUp : ℕ) : ℝ) / S ≤
          2 * Terms.final.stiffness * StripPrice.radius * Real.exp 33 - Real.exp 33 * (price i ((v : ℝ) / S)).drift := by
        change ((c2StiffRadDn - driftUp : ℕ) : ℝ) / S ≤ _
        rw [Nat.cast_sub hdr_le, sub_div]; linarith only [hc.2.2.2.2.2.2.2.2.2.2.2.2.1, hdrift]
      have hrhs : (nmulDn (Nat.sub c2StiffRadDn driftUp) (Nat.sub c2StiffRadDn driftUp) : ℝ) / S ≤
          (2 * Terms.final.stiffness * StripPrice.radius * Real.exp 33 - Real.exp 33 * (price i ((v : ℝ) / S)).drift) ^ 2 := by
        rw [sq]
        exact (nmulDn_le _ _).trans (mul_le_mul hdiff_ge hdiff_ge (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by linarith only [h2r]))
      exact hlhs.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hsq_le) S_pos.le).trans hrhs)
  · intro hlt
    simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.ble_eq] at hokRet
    rcases hokRet with ⟨hlo, hhi⟩ | hge
    · have hr_eq : right i = ((idx + 1 : ℕ) : ℝ) / 16384 := by
        unfold right; rw [hidxL]; unfold mesh; push_cast; ring
      rw [hidxL, hr_eq]
      exact ⟨div_le_div_of_nonneg_right (by exact_mod_cast hlo) (by norm_num),
             div_le_div_of_nonneg_right (by exact_mod_cast hhi) (by norm_num)⟩
    · exfalso
      have hgap_e : Real.exp 33 * ((price i ((v : ℝ) / S)).minimum Terms.final + finalSide) <
          Real.exp 33 * (trialCap - StripPrice.center) :=
        mul_lt_mul_of_pos_left (by linarith only [hlt]) he33p
      have h1 : (cGapTotUp : ℝ) / S ≤ ((Nat.add minDn.mag cFinalSideDn : ℕ) : ℝ) / S :=
        div_le_div_of_nonneg_right (by exact_mod_cast hge) S_pos.le
      rw [Nat.add_eq, Nat.cast_add, add_div] at h1
      have hfs_dn : (cFinalSideDn : ℝ) / S ≤ Real.exp 33 * finalSide := by
        have hmul := mul_le_mul_of_nonneg_right exp33_bounds.1 (by unfold finalSide; norm_num : (0 : ℝ) ≤ finalSide)
        exact (by unfold cFinalSideDn finalSide S; norm_num : (cFinalSideDn : ℝ) / S ≤ 214643579650000 * finalSide).trans hmul
      linarith only [hc.2.2.2.2.2.2.1, hmin, h1, hfs_dn, hgap_e]

private theorem stripTangentCheck_sound {M : ℝ} {idealLo : ℕ} {ref : RefSpec}
    (href : ref.Valid) (hideal_lo : (idealLo : ℝ) / S ≤ M)
    (htanOk : (stripTangentCheck idealLo ref).1 = true) :
    0 < (stripTangentCheck idealLo ref).2.1 ∧
    ∀ d ∈ Icc (7.55 : ℝ) 10,
      ((stripTangentCheck idealLo ref).2.2 : ℝ) / S -
      ((stripTangentCheck idealLo ref).2.1 : ℝ) / S * d ≤ Binary.Q M d := by
  unfold stripTangentCheck at htanOk ⊢
  dsimp only at htanOk ⊢
  generalize ha_eq : cellShiftA idealLo ref.expM0Up = a at htanOk ⊢
  set twoA := SN.add a a
  set ab2Iv := IV.mul ⟨twoA, twoA⟩ ⟨ref.bLo, ref.bHi⟩
  set a2Iv := snSqIv a
  set secIv := IV.add (IV.sub ⟨SN.pos ref.cLo, SN.pos ref.cHi⟩ ab2Iv) a2Iv
  set d02Dn := nmulDn ref.d0 ref.d0
  set d02Up := nmulUp ref.d0 ref.d0
  set inv2d02 : IV := ⟨SN.pos (nsdivDn S (Nat.mul 2 d02Up)), SN.pos (nsdivUp S (Nat.mul 2 d02Dn))⟩
  set numIv := IV.sub ab2Iv a2Iv
  set fracExpIv := IV.mul numIv inv2d02
  set halfALo := SN.sub (SN.divNatTrunc a 2) (SN.pos 1)
  set expArgLo := SN.sub (SN.add halfALo fracExpIv.lo) (SN.pos (Nat.mul ref.sh S))
  set q := nmulDn (nmulDn (nmulDn phi0Dn ref.q0Lo) ref.d0) (expSNDn expArgLo)
  set invD02 : IV := ⟨SN.pos (nsdivDn S d02Up), SN.pos (nsdivUp S d02Dn)⟩
  set d02Qtr : IV := ⟨SN.pos (Nat.div d02Dn 4), SN.pos (ndivUp d02Up 4)⟩
  set rateIv := IV.sub (IV.sub d02Qtr ⟨SN.one, SN.one⟩) (IV.mul secIv invD02)
  set invD0 : IV := ⟨SN.pos (nsdivDn S ref.d0), SN.pos (nsdivUp S ref.d0)⟩
  set slopeIv := IV.mul ⟨SN.pos q, SN.pos q⟩ (IV.mul rateIv invD0)
  set pRat := slopeIv.lo.mag
  set sErr := (SN.sub slopeIv.hi slopeIv.lo).mag
  set q' := Nat.sub q (nmulUp sErr 43100855808820)
  set kRat := Nat.add q' (nmulDn pRat ref.d0)
  have ht1 := Bool.and_eq_true _ _ |>.mp htanOk
  have ht2 := Bool.and_eq_true _ _ |>.mp ht1.1
  have ht3 := Bool.and_eq_true _ _ |>.mp ht2.1
  have hokExpA := ht3.1
  have hokSec := ht3.2
  have hokD2 := ht2.2
  have hokSlope := ht1.2
  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', Nat.blt_eq, Nat.ble_eq] at hokExpA hokD2 hokSlope
  have hm_exp : Real.exp ((ref.m0 : ℝ) / S + a.toReal) ≤ M := by
    rw [Real.exp_add]
    have ha_up : Real.exp a.toReal ≤ (expSNUp a : ℝ) / S :=
      le_expSNUp a fun hn => hokExpA.1.elim (fun h => absurd (hn.symm.trans h) (by decide)) id
    have hmul := (mul_le_mul href.expM0 ha_up (Real.exp_pos _).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp ref.expM0Up (expSNUp a))
    exact hmul.trans ((div_le_div_of_nonneg_right (by exact_mod_cast hokExpA.2) S_pos.le).trans hideal_lo)
  obtain ⟨massS, B, C, hmassS_pos, hI0, hI1, hI2, hq0Lo, hq0Hi, hbLo, hbHi, hcLo, hcHi⟩ := href.moments
  have hd0_pos : (0 : ℝ) < (ref.d0 : ℝ) / S := lt_of_lt_of_le (by norm_num) href.d0_mem.1
  have hab2_mem : ab2Iv.Mem (2 * a.toReal * B) := by
    have h2a : (IV.mk twoA twoA).Mem (2 * a.toReal) := by
      have : twoA.toReal = 2 * a.toReal := by unfold twoA; rw [SN.toReal_add]; ring
      exact ⟨le_of_eq this, le_of_eq this.symm⟩
    exact IV.mem_mul h2a ⟨hbLo, hbHi⟩
  have ha2_mem : a2Iv.Mem (a.toReal ^ 2) := by
    rw [sq]; exact IV.mem_mul ⟨le_rfl, le_rfl⟩ ⟨le_rfl, le_rfl⟩
  have hsec_mem : secIv.Mem (qSecond B C a.toReal) := by
    unfold qSecond
    exact IV.mem_add (IV.mem_sub ⟨by rwa [SN.toReal_pos], by rwa [SN.toReal_pos]⟩ hab2_mem) ha2_mem
  have hsec_hi : qSecond B C a.toReal ≤ 250 := by
    have h1 := hsec_mem.2.trans (SN.le_sound hokSec)
    rw [SN.toReal_pos, Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne'] at h1
    exact_mod_cast h1
  have hd02Dn_le : (d02Dn : ℝ) / S ≤ ((ref.d0 : ℝ) / S) ^ 2 := by simpa [sq] using nmulDn_le ref.d0 ref.d0
  have hd02Up_ge : ((ref.d0 : ℝ) / S) ^ 2 ≤ (d02Up : ℝ) / S := by simpa [sq] using le_nmulUp ref.d0 ref.d0
  have hd02Up_pos : 0 < d02Up := by
    have : (0 : ℝ) < (d02Up : ℝ) / S := (sq_pos_of_pos hd0_pos).trans_le hd02Up_ge
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp this
  have h2d02Dn_pos : 0 < Nat.mul 2 d02Dn := Nat.mul_pos (by decide) hokD2
  have h2d02Up_pos : 0 < Nat.mul 2 d02Up := Nat.mul_pos (by decide) hd02Up_pos
  have hinv2d02_mem : inv2d02.Mem (1 / (2 * ((ref.d0 : ℝ) / S) ^ 2)) := by
    constructor <;> rw [SN.toReal_pos]
    · have h1 := nsdivDn_le S h2d02Up_pos; rw [div_self S_pos.ne'] at h1
      have h2 : 2 * ((ref.d0 : ℝ) / S) ^ 2 ≤ ((Nat.mul 2 d02Up : ℕ) : ℝ) / S := by
        rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]; push_cast; linarith
      exact h1.trans (one_div_le_one_div_of_le (mul_pos two_pos (sq_pos_of_pos hd0_pos)) h2)
    · have h1 := le_nsdivUp S h2d02Dn_pos; rw [div_self S_pos.ne'] at h1
      have h2 : ((Nat.mul 2 d02Dn : ℕ) : ℝ) / S ≤ 2 * ((ref.d0 : ℝ) / S) ^ 2 := by
        rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]; push_cast; linarith
      exact (one_div_le_one_div_of_le (div_pos (Nat.cast_pos.mpr h2d02Dn_pos) S_pos) h2).trans h1
  have hfracExp_mem : fracExpIv.Mem ((2 * a.toReal * B - a.toReal ^ 2) / (2 * ((ref.d0 : ℝ) / S) ^ 2)) := by
    rw [div_eq_mul_one_div]; exact IV.mem_mul (IV.mem_sub hab2_mem ha2_mem) hinv2d02_mem
  have hexpArg_le : expArgLo.toReal ≤ qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((ref.d0 : ℝ) / S) - (ref.sh : ℝ) := by
    have hqE : qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((ref.d0 : ℝ) / S) =
        a.toReal / 2 + (2 * a.toReal * B - a.toReal ^ 2) / (2 * ((ref.d0 : ℝ) / S) ^ 2) := by
      unfold qExponent qSecond; field_simp [hd0_pos.ne']; ring
    rw [hqE]
    have hhalf : halfALo.toReal ≤ a.toReal / 2 := by
      unfold halfALo; rw [SN.toReal_sub, SN.toReal_pos]
      have h1 := (abs_le.mp (SN.abs_divNatTrunc_sub a (by decide : 0 < 2))).1
      norm_num at h1 ⊢; linarith
    have hsh : (SN.pos (Nat.mul ref.sh S)).toReal = (ref.sh : ℝ) := by
      rw [SN.toReal_pos, Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']
    unfold expArgLo; rw [SN.toReal_sub, SN.toReal_add, hsh]; linarith [hfracExp_mem.1]
  have hq_le : (q : ℝ) / S ≤ phi 0 * massS * ((ref.d0 : ℝ) / S *
      Real.exp (qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((ref.d0 : ℝ) / S) - (ref.sh : ℝ))) := by
    have h1 : (nmulDn phi0Dn ref.q0Lo : ℝ) / S ≤ phi 0 * massS :=
      (nmulDn_le _ _).trans (mul_le_mul phi0Dn_le hq0Lo (div_nonneg (Nat.cast_nonneg _) S_pos.le) (phi_pos 0).le)
    have h2 : (nmulDn (nmulDn phi0Dn ref.q0Lo) ref.d0 : ℝ) / S ≤ phi 0 * massS * ((ref.d0 : ℝ) / S) :=
      (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_right h1 hd0_pos.le)
    have h3 : (expSNDn expArgLo : ℝ) / S ≤
        Real.exp (qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((ref.d0 : ℝ) / S) - (ref.sh : ℝ)) :=
      (expSNDn_le _).trans (Real.exp_le_exp.mpr hexpArg_le)
    have h4 := (nmulDn_le _ _).trans (mul_le_mul h2 h3 (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      (mul_pos (mul_pos (phi_pos 0) hmassS_pos) hd0_pos).le)
    linarith [show phi 0 * massS * ((ref.d0 : ℝ) / S) * Real.exp (qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((ref.d0 : ℝ) / S) - (ref.sh : ℝ)) =
      phi 0 * massS * ((ref.d0 : ℝ) / S * Real.exp (qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((ref.d0 : ℝ) / S) - (ref.sh : ℝ))) by ring]
  have hinvD02_mem : invD02.Mem (1 / ((ref.d0 : ℝ) / S) ^ 2) := by
    constructor <;> rw [SN.toReal_pos]
    · have h1 := nsdivDn_le S hd02Up_pos; rw [div_self S_pos.ne'] at h1
      exact h1.trans (one_div_le_one_div_of_le (sq_pos_of_pos hd0_pos) hd02Up_ge)
    · have h1 := le_nsdivUp S hokD2; rw [div_self S_pos.ne'] at h1
      exact (one_div_le_one_div_of_le (div_pos (Nat.cast_pos.mpr hokD2) S_pos) hd02Dn_le).trans h1
  have hd02Qtr_mem : d02Qtr.Mem (((ref.d0 : ℝ) / S) ^ 2 / 4) := by
    constructor <;> rw [SN.toReal_pos]
    · have h1 : Nat.div d02Dn 4 * 4 ≤ d02Dn := Nat.div_mul_le_self _ _
      have h2 : ((Nat.div d02Dn 4 : ℕ) : ℝ) / S ≤ ((d02Dn : ℝ) / S) / 4 := by
        rw [le_div_iff₀ (by norm_num), div_mul_eq_mul_div]
        exact div_le_div_of_nonneg_right (by exact_mod_cast h1) S_pos.le
      exact h2.trans (div_le_div_of_nonneg_right hd02Dn_le (by norm_num))
    · exact (div_le_div_of_nonneg_right hd02Up_ge (by norm_num)).trans (le_ndivUp _ (by decide : 0 < 4))
  have hrate_mem : rateIv.Mem (qRate B C a.toReal ((ref.d0 : ℝ) / S)) := by
    unfold qRate
    rw [div_eq_mul_one_div (qSecond B C a.toReal)]
    exact IV.mem_sub (IV.mem_sub hd02Qtr_mem ⟨by rw [SN.toReal_one], by rw [SN.toReal_one]⟩)
      (IV.mem_mul hsec_mem hinvD02_mem)
  have hd0_nat_pos : 0 < ref.d0 := by exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp hd0_pos
  have hinvD0_mem : invD0.Mem (1 / ((ref.d0 : ℝ) / S)) := by
    constructor <;> rw [SN.toReal_pos]
    · have h1 := nsdivDn_le S hd0_nat_pos; rwa [div_self S_pos.ne'] at h1
    · have h1 := le_nsdivUp S hd0_nat_pos; rwa [div_self S_pos.ne'] at h1
  have hslope_mem : slopeIv.Mem (((q : ℝ) / S) * qRate B C a.toReal ((ref.d0 : ℝ) / S) / ((ref.d0 : ℝ) / S)) := by
    rw [mul_div_assoc, div_eq_mul_one_div (qRate B C a.toReal ((ref.d0 : ℝ) / S))]
    exact IV.mem_mul ⟨by rw [SN.toReal_pos], by rw [SN.toReal_pos]⟩ (IV.mem_mul hrate_mem hinvD0_mem)
  obtain ⟨⟨⟨hsl_neg, hp_pos⟩, _⟩, hq_ge_err⟩ := hokSlope
  exact ⟨hp_pos,
    tangent_of_slopeIv hm_exp href.d0_mem hmassS_pos hI0 hI1 hI2 hsec_hi hq_le hslope_mem hsl_neg hq_ge_err⟩

set_option maxHeartbeats 600000 in
theorem checkStripCell_sound {b : Block} {j : Fin 1024} {sbMin : ℕ} {ref : RefSpec}
    (href : ref.Valid) (hshort : ∀ k : StripPrice.Bin, (sbMin : ℝ) / S ≤ shortBin b k)
    (hchk : checkStripCell b.val sbMin ref j.val = true) :
    ∃ v p k, StripPrice.Cell (b, j) v p k := by
  set i : Index := (b, j)
  unfold checkStripCell at hchk
  dsimp only at hchk
  set idx := Nat.add 641024 (Nat.add (Nat.mul 1024 b.val) j.val)
  set xL := Nat.mul idx 1073741824
  set xR := Nat.add xL 1073741824
  set xL52Dn := Nat.add xL c52Dn
  set xL52Up := Nat.add xL c52Up
  set sLDn := survScaledDn 33 xL;   set sLUp := survScaledUp 33 xL
  set sRDn := survScaledDn 33 xR;   set sRUp := survScaledUp 33 xR
  set fLDn := pdfScaledDn 33 xL;    set fLUp := pdfScaledUp 33 xL
  set s52Dn := survScaledDn 33 xL52Up; set s52Up := survScaledUp 33 xL52Dn
  set f52Dn := pdfScaledDn 33 xL52Up;  set f52Up := pdfScaledUp 33 xL52Dn
  set massDn := Nat.sub sLDn s52Up
  set massUp := Nat.sub sLUp s52Dn
  set fracDn := nsdivDn massDn sLUp
  set meanUp := nsdivUp (Nat.mul 25 (Nat.sub fLUp f52Dn)) massDn
  set travUp := Nat.sub (Nat.add meanUp 1073741824) cRefMeanDn
  set xLfL := nmulDn xL fLDn
  set x52f52 := nmulUp xL52Up f52Up
  set termVar := nsdivDn (Nat.mul 25 (Nat.sub xLfL x52f52)) massUp
  set varDn := Nat.sub (Nat.add (Nat.mul 25 S) termVar) (nmulUp meanUp meanUp)
  set variDn := nmulDn varDn cExpVarDn
  set idealLo := Nat.sub (nsdivDn sWcutDn sLUp) S
  set tan := stripTangentCheck idealLo ref
  set pRat := tan.2.1
  set kRat := tan.2.2
  set midPen := Nat.add (nmulUp pRat travUp) (ndivUp (Nat.mul 25 (nmulUp pRat pRat)) 4)
  set vMid := nmulDn fracDn (Nat.sub (Nat.add kRat (nmulDn c03845Dn variDn)) midPen)
  set vFar := nmulDn fracDn (Nat.div (nmulDn (Nat.sub (Nat.mul 10 S) travUp) (Nat.sub (Nat.mul 10 S) travUp)) 25)
  set vSm := nmulDn fracDn sbMin
  set v := Nat.min vMid (Nat.min vFar vSm)
  have hc1 := Bool.and_eq_true _ _ |>.mp hchk
  have hc2 := Bool.and_eq_true _ _ |>.mp hc1.1
  have hc3 := Bool.and_eq_true _ _ |>.mp hc2.1
  have hc4 := Bool.and_eq_true _ _ |>.mp hc3.1
  have hn1 := Bool.and_eq_true _ _ |>.mp hc4.1
  have hn2 := Bool.and_eq_true _ _ |>.mp hn1.1
  have hn3 := Bool.and_eq_true _ _ |>.mp hn2.1
  have hokN : ((stripNormOk xL = true ∧ stripNormOk xR = true) ∧ stripNormOk xL52Dn = true) ∧
      stripNormOk xL52Up = true := ⟨⟨hn3, hn2.2⟩, hn1.2⟩
  have hokM := hc4.2
  have hokTan := hc3.2
  have hokV := hc2.2
  have hokPrice := hc1.2
  -- 1. Coordinates xL = left i, xR = right i, xL52Dn ≤ left i + 5.2 ≤ xL52Up
  have hmesh : ((1073741824 : ℕ) : ℝ) / S = mesh := by unfold mesh S; norm_num
  have hxL : (xL : ℝ) / S = left i := by
    unfold xL idx i left base mesh
    simp only [Nat.mul_eq, Nat.add_eq, Nat.cast_mul, Nat.cast_add]
    rw [mul_div_assoc, hmesh]; unfold mesh; push_cast; ring
  have hxR : (xR : ℝ) / S = right i := by
    unfold xR right; rw [Nat.add_eq, Nat.cast_add, add_div, hxL, hmesh]
  have hxL52Dn : (xL52Dn : ℝ) / S ≤ left i + 5.2 := by
    unfold xL52Dn; rw [Nat.add_eq, Nat.cast_add, add_div, hxL]
    have : (c52Dn : ℝ) / S ≤ 5.2 := by unfold c52Dn S; norm_num
    linarith
  have hxL52Up : left i + 5.2 ≤ (xL52Up : ℝ) / S := by
    unfold xL52Up; rw [Nat.add_eq, Nat.cast_add, add_div, hxL]
    have : (5.2 : ℝ) ≤ (c52Up : ℝ) / S := by unfold c52Up S; norm_num
    linarith
  -- 2. Scaled survival & sourcePDF bounds
  have ⟨⟨⟨hsLDn, hsLUp, hfLDn, hfLUp⟩, ⟨hsRDn, hsRUp, _, _⟩⟩,
    ⟨⟨_, hs52Up', _, hf52Up'⟩, ⟨hs52Dn', _, hf52Dn', _⟩⟩⟩ :
    (((sLDn : ℝ) / S ≤ Real.exp 33 * survival (left i) ∧ Real.exp 33 * survival (left i) ≤ (sLUp : ℝ) / S ∧
      (fLDn : ℝ) / S ≤ Real.exp 33 * sourcePDF (left i) ∧ Real.exp 33 * sourcePDF (left i) ≤ (fLUp : ℝ) / S) ∧
     ((sRDn : ℝ) / S ≤ Real.exp 33 * survival (right i) ∧ Real.exp 33 * survival (right i) ≤ (sRUp : ℝ) / S ∧
      True ∧ True)) ∧
    ((True ∧ Real.exp 33 * survival (left i + 5.2) ≤ (s52Up : ℝ) / S ∧
      True ∧ Real.exp 33 * sourcePDF (left i + 5.2) ≤ (f52Up : ℝ) / S) ∧
     ((s52Dn : ℝ) / S ≤ Real.exp 33 * survival (left i + 5.2) ∧ True ∧
      (f52Dn : ℝ) / S ≤ Real.exp 33 * sourcePDF (left i + 5.2) ∧ True)) := by
    have hL := norm_bounds_of_ok xL hokN.1.1.1; rw [hxL] at hL
    have hR := norm_bounds_of_ok xR hokN.1.1.2; rw [hxR] at hR
    have hD := norm_bounds_of_ok xL52Dn hokN.1.2
    have hU := norm_bounds_of_ok xL52Up hokN.2
    have hpos52 : 0 ≤ (xL52Dn : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
    have hposL52 : 0 ≤ left i + 5.2 := by linarith [(left_range i).1]
    exact ⟨⟨hL, ⟨hR.1, hR.2.1, trivial, trivial⟩⟩,
      ⟨⟨trivial, (mul_le_mul_of_nonneg_left (survival_mono hxL52Dn) (Real.exp_pos _).le).trans hD.2.1,
        trivial, (mul_le_mul_of_nonneg_left (sourcePDF_mono hpos52 hxL52Dn) (Real.exp_pos _).le).trans hD.2.2.2⟩,
       ⟨hU.1.trans (mul_le_mul_of_nonneg_left (survival_mono hxL52Up) (Real.exp_pos _).le), trivial,
        hU.2.2.1.trans (mul_le_mul_of_nonneg_left (sourcePDF_mono hposL52 hxL52Up) (Real.exp_pos _).le), trivial⟩⟩⟩
  -- 3. Moments: mass, fraction, mean, travel, variance, variation, ideal
  simp only [Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq] at hokM hokV
  obtain ⟨⟨⟨⟨⟨hs52_lt, hsLUp_pos⟩, hmassDn_pos⟩, hmassUp_pos⟩, hf52_le1⟩, hf52_le2⟩ := hokM
  have he33p : (0 : ℝ) < Real.exp 33 := Real.exp_pos 33
  have hmass_eq : Real.exp 33 * Shape.mass (left i) (left i + 5.2) =
      Real.exp 33 * survival (left i) - Real.exp 33 * survival (left i + 5.2) := by
    rw [Cal.mass_tail (by linarith : left i ≤ left i + 5.2)]; ring
  have hmass_lo : (massDn : ℝ) / S ≤ Real.exp 33 * Shape.mass (left i) (left i + 5.2) := by
    rw [hmass_eq]; change ((sLDn - s52Up : ℕ) : ℝ) / S ≤ _
    rw [Nat.cast_sub hs52_lt.le, sub_div]; linarith
  have hmass_hi : Real.exp 33 * Shape.mass (left i) (left i + 5.2) ≤ (massUp : ℝ) / S := by
    rw [hmass_eq]
    have hle : s52Dn ≤ sLUp := by
      have : (s52Dn : ℝ) / S ≤ (sLUp : ℝ) / S :=
        hs52Dn'.trans ((mul_le_mul_of_nonneg_left (survival_mono (by norm_num)) he33p.le).trans hsLUp)
      exact_mod_cast (div_le_div_iff_of_pos_right S_pos).mp this
    change _ ≤ ((sLUp - s52Dn : ℕ) : ℝ) / S
    rw [Nat.cast_sub hle, sub_div]; linarith
  have hfrac_lo : (fracDn : ℝ) / S ≤ fraction (left i) := by
    change (nsdivDn massDn sLUp : ℝ) / S ≤ Shape.mass (left i) (left i + 5.2) / survival (left i)
    have h1 := nsdivDn_le massDn hsLUp_pos
    have h2 : (massDn : ℝ) / S / ((sLUp : ℝ) / S) ≤
        (Real.exp 33 * Shape.mass (left i) (left i + 5.2)) / (Real.exp 33 * survival (left i)) :=
      div_le_div₀ (by linarith [div_nonneg (Nat.cast_nonneg massDn) S_pos.le]) hmass_lo
        (mul_pos he33p (survival_pos _)) hsLUp
    rw [mul_div_mul_left _ _ he33p.ne'] at h2
    exact h1.trans h2
  have hmean_hi : StripPrice.mean (left i) ≤ (meanUp : ℝ) / S := by
    rw [StripPrice.mean_formula]
    have hnum : 25 * (Real.exp 33 * sourcePDF (left i) - Real.exp 33 * sourcePDF (left i + 5.2)) ≤
        ((Nat.mul 25 (Nat.sub fLUp f52Dn) : ℕ) : ℝ) / S := by
      rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]
      change _ ≤ 25 * (((fLUp - f52Dn : ℕ) : ℝ) / S)
      rw [Nat.cast_sub hf52_le2, sub_div]; linarith
    have heq : 25 * (sourcePDF (left i) - sourcePDF (left i + 5.2)) / Shape.mass (left i) (left i + 5.2) =
        (25 * (Real.exp 33 * sourcePDF (left i) - Real.exp 33 * sourcePDF (left i + 5.2))) /
        (Real.exp 33 * Shape.mass (left i) (left i + 5.2)) := by field_simp [he33p.ne']
    rw [heq]
    have hdiv := div_le_div₀ (div_nonneg (Nat.cast_nonneg _) S_pos.le) hnum
      (div_pos (Nat.cast_pos.mpr hmassDn_pos) S_pos) hmass_lo
    exact hdiv.trans (le_nsdivUp _ hmassDn_pos)
  obtain ⟨⟨⟨hv_pos, hv_lt⟩, htrav_le10⟩, href_le⟩ := hokV
  have htrav_hi : StripPrice.travel i ≤ (travUp : ℝ) / S := by
    unfold StripPrice.travel travUp
    have href_c : (cRefMeanDn : ℝ) / S ≤ reference := by unfold cRefMeanDn reference S; norm_num
    change StripPrice.mean (left i) + mesh - reference ≤ ((Nat.add meanUp 1073741824 - cRefMeanDn : ℕ) : ℝ) / S
    rw [Nat.cast_sub href_le, Nat.add_eq, Nat.cast_add, sub_div, add_div, hmesh]; linarith
  have hvar_lo : (varDn : ℝ) / S ≤ variance (left i) := by
    rw [StripPrice.variance_formula]
    have h1 : (xLfL : ℝ) / S ≤ left i * (Real.exp 33 * sourcePDF (left i)) := by
      have h1a := (nmulDn_le xL fLDn).trans (mul_le_mul_of_nonneg_left hfLDn (div_nonneg (Nat.cast_nonneg _) S_pos.le))
      rwa [hxL] at h1a
    have h2 : (left i + 5.2) * (Real.exp 33 * sourcePDF (left i + 5.2)) ≤ (x52f52 : ℝ) / S :=
      (mul_le_mul hxL52Up hf52Up' (mul_pos he33p (sourcePDF_pos _)).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp xL52Up f52Up)
    have hdiff : ((Nat.sub xLfL x52f52 : ℕ) : ℝ) / S ≤
        left i * (Real.exp 33 * sourcePDF (left i)) - (left i + 5.2) * (Real.exp 33 * sourcePDF (left i + 5.2)) := by
      by_cases hle : x52f52 ≤ xLfL
      · change ((xLfL - x52f52 : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hle, sub_div]; linarith
      · change ((xLfL - x52f52 : ℕ) : ℝ) / S ≤ _
        rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
        have hl5 : 5 ≤ left i := by linarith [(left_range i).1]
        have hdec : (left i + 5.2) * sourcePDF (left i + 5.2) ≤ left i * sourcePDF (left i) := by
          rw [sourcePDF_exp (left i + 5.2), sourcePDF_exp (left i)]
          have he : (left i + 5.2) * Real.exp (-((left i + 5.2) ^ 2 / 50)) ≤
              left i * Real.exp (-(left i ^ 2 / 50)) := by
            have hrat : (left i + 5.2) / left i ≤ Real.exp (((left i + 5.2) ^ 2 - left i ^ 2) / 50) := by
              have hlin : (left i + 5.2) / left i ≤ 1 + ((left i + 5.2) ^ 2 - left i ^ 2) / 50 := by
                rw [div_le_iff₀ (by linarith)]; nlinarith
              exact hlin.trans (by linarith [Real.add_one_le_exp (((left i + 5.2) ^ 2 - left i ^ 2) / 50)])
            rw [div_le_iff₀ (by linarith)] at hrat
            have hm := mul_le_mul_of_nonneg_right hrat (Real.exp_pos (-((left i + 5.2) ^ 2 / 50))).le
            rw [mul_right_comm, ← Real.exp_add, show ((left i + 5.2) ^ 2 - left i ^ 2) / 50 + -((left i + 5.2) ^ 2 / 50) =
                -(left i ^ 2 / 50) by ring] at hm
            linarith [hm]
          nlinarith [sourcePDF_pos 0]
        nlinarith [he33p]
    have hterm : (termVar : ℝ) / S ≤
        25 * (left i * sourcePDF (left i) - (left i + 5.2) * sourcePDF (left i + 5.2)) / Shape.mass (left i) (left i + 5.2) := by
      have heq : 25 * (left i * sourcePDF (left i) - (left i + 5.2) * sourcePDF (left i + 5.2)) / Shape.mass (left i) (left i + 5.2) =
          (25 * (left i * (Real.exp 33 * sourcePDF (left i)) - (left i + 5.2) * (Real.exp 33 * sourcePDF (left i + 5.2)))) /
          (Real.exp 33 * Shape.mass (left i) (left i + 5.2)) := by field_simp [he33p.ne']
      rw [heq]
      have hnum : ((Nat.mul 25 (Nat.sub xLfL x52f52) : ℕ) : ℝ) / S ≤
          25 * (left i * (Real.exp 33 * sourcePDF (left i)) - (left i + 5.2) * (Real.exp 33 * sourcePDF (left i + 5.2))) := by
        rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]; push_cast; linarith
      have hdiv := (nsdivDn_le (Nat.mul 25 (Nat.sub xLfL x52f52)) hmassUp_pos).trans
        (div_le_div₀ (by linarith [div_nonneg (Nat.cast_nonneg (Nat.mul 25 (Nat.sub xLfL x52f52))) S_pos.le])
          hnum (mul_pos he33p (Anchor.source_Ioo (by linarith : left i < left i + 5.2))) hmass_hi)
      exact hdiv
    have hmean_nn : 0 ≤ StripPrice.mean (left i) := by
      rw [StripPrice.mean_formula]
      exact div_nonneg (mul_nonneg (by norm_num) (sub_nonneg.mpr (sourcePDF_mono (by linarith [(left_range i).1]) (by linarith))))
        (Anchor.source_Ioo (by linarith : left i < left i + 5.2)).le
    have hmsq : StripPrice.mean (left i) ^ 2 ≤ (nmulUp meanUp meanUp : ℝ) / S := by
      rw [sq]
      exact (mul_le_mul hmean_hi hmean_hi hmean_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    by_cases hle : nmulUp meanUp meanUp ≤ Nat.add (Nat.mul 25 S) termVar
    · change ((Nat.add (Nat.mul 25 S) termVar - nmulUp meanUp meanUp : ℕ) : ℝ) / S ≤ _
      rw [Nat.cast_sub hle, Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul, sub_div, add_div,
        mul_div_cancel_right₀ _ S_pos.ne']
      push_cast; linarith
    · change ((Nat.add (Nat.mul 25 S) termVar - nmulUp meanUp meanUp : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
      rw [← StripPrice.variance_formula]; exact variance_nn (left i)
  have hvari_lo : (variDn : ℝ) / S ≤ variation i := by
    unfold variation variDn
    exact (nmulDn_le _ _).trans (mul_le_mul hvar_lo strip_constants_sound.2.2.2.2.2.2.2.2.2.2.2.2.2
      (div_nonneg (Nat.cast_nonneg _) S_pos.le) (variance_nn (left i)))
  have hideal_lo : (idealLo : ℝ) / S ≤ ideal (left i) := by
    unfold ideal TerminalGrid.ratio idealLo
    have h1 := (nsdivDn_le sWcutDn hsLUp_pos).trans
      (div_le_div₀ (mul_pos he33p (survival_pos _)).le sWcut_bounds.1 (mul_pos he33p (survival_pos _)) hsLUp)
    rw [mul_div_mul_left _ _ he33p.ne'] at h1
    by_cases hle : S ≤ nsdivDn sWcutDn sLUp
    · change ((nsdivDn sWcutDn sLUp - S : ℕ) : ℝ) / S ≤ _
      rw [Nat.cast_sub hle, sub_div, div_self S_pos.ne']; linarith
    · change ((nsdivDn sWcutDn sLUp - S : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle), Nat.cast_zero, zero_div]
      exact TerminalGrid.ratio_nn (by linarith [(left_range i).1])
  -- 4. Tangent line `(pRat/S, kRat/S)` via `stripTangentCheck_sound`!
  obtain ⟨hp_pos, htan⟩ := stripTangentCheck_sound href hideal_lo hokTan
  -- 5. Price & Retained via `strip_price_of_bounds`, Support directly
  have hidxL : left i = (idx : ℝ) / 16384 := by
    unfold i left base mesh idx; simp only [Nat.add_eq, Nat.mul_eq]; push_cast; ring
  have hpr := strip_price_of_bounds (v := v) hidxL hxL hxR hsLDn hsLUp hfLDn hsRDn hsRUp hokPrice
  refine ⟨(v : ℝ) / S, (pRat : ℝ) / S, (kRat : ℝ) / S, ?_, hpr.1, hpr.2⟩
  · -- Support
    refine ⟨⟨div_pos (Nat.cast_pos.mpr hv_pos) S_pos, (div_lt_one S_pos).mpr (by exact_mod_cast hv_lt)⟩,
      div_pos (Nat.cast_pos.mpr hp_pos) S_pos, ?_, htan, ?_, ?_, ?_⟩
    · -- reach
      have h10 : ((Nat.mul 10 S : ℕ) : ℝ) / S = 10 := by
        rw [Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']; norm_num
      exact htrav_hi.trans ((div_le_div_of_nonneg_right (by exact_mod_cast htrav_le10) S_pos.le).trans_eq h10)
    · -- small
      intro k
      have hv_sm : (v : ℝ) / S ≤ (vSm : ℝ) / S :=
        div_le_div_of_nonneg_right (by exact_mod_cast (Nat.min_le_right _ _).trans (Nat.min_le_right _ _)) S_pos.le
      exact hv_sm.trans ((nmulDn_le fracDn sbMin).trans
        (mul_le_mul hfrac_lo (hshort k) (div_nonneg (Nat.cast_nonneg _) S_pos.le) (fraction_bounds _).1.le))
    · -- middle
      have hv_mid : (v : ℝ) / S ≤ (vMid : ℝ) / S :=
        div_le_div_of_nonneg_right (by exact_mod_cast Nat.min_le_left _ _) S_pos.le
      have hmid_inner : ((Nat.sub (Nat.add kRat (nmulDn c03845Dn variDn)) midPen : ℕ) : ℝ) / S ≤
          (kRat : ℝ) / S - (pRat : ℝ) / S * StripPrice.travel i - 25 * ((pRat : ℝ) / S) ^ 2 / 4 + 0.03845 * variation i := by
        have h038 : (c03845Dn : ℝ) / S ≤ 0.03845 := by unfold c03845Dn S; norm_num
        have hvar_t : (nmulDn c03845Dn variDn : ℝ) / S ≤ 0.03845 * variation i :=
          (nmulDn_le _ _).trans (mul_le_mul h038 hvari_lo (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by norm_num))
        have htrav_t : (pRat : ℝ) / S * StripPrice.travel i ≤ (nmulUp pRat travUp : ℝ) / S := by
          by_cases ht0 : 0 ≤ StripPrice.travel i
          · exact (mul_le_mul_of_nonneg_left htrav_hi (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
          · exact (mul_nonpos_of_nonneg_of_nonpos (div_nonneg (Nat.cast_nonneg _) S_pos.le) (le_of_not_ge ht0)).trans
              (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        have h25p : 25 * ((pRat : ℝ) / S) ^ 2 / 4 ≤ (ndivUp (Nat.mul 25 (nmulUp pRat pRat)) 4 : ℝ) / S := by
          have hp2 : ((pRat : ℝ) / S) ^ 2 ≤ (nmulUp pRat pRat : ℝ) / S := by simpa [sq] using le_nmulUp pRat pRat
          have h25 : 25 * ((pRat : ℝ) / S) ^ 2 ≤ ((Nat.mul 25 (nmulUp pRat pRat) : ℕ) : ℝ) / S := by
            rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]; push_cast; linarith only [hp2]
          exact (div_le_div_of_nonneg_right h25 (by norm_num)).trans (le_ndivUp _ (by decide : 0 < 4))
        have hpen : (pRat : ℝ) / S * StripPrice.travel i + 25 * ((pRat : ℝ) / S) ^ 2 / 4 ≤ (midPen : ℝ) / S := by
          unfold midPen; rw [Nat.add_eq, Nat.cast_add, add_div]; linarith only [htrav_t, h25p]
        by_cases hle : midPen ≤ Nat.add kRat (nmulDn c03845Dn variDn)
        · change ((Nat.add kRat (nmulDn c03845Dn variDn) - midPen : ℕ) : ℝ) / S ≤ _
          rw [Nat.cast_sub hle, Nat.add_eq, Nat.cast_add, sub_div, add_div]; linarith only [hvar_t, hpen]
        · have hv0 : vMid = 0 := by
            change nmulDn fracDn (Nat.add kRat (nmulDn c03845Dn variDn) - midPen) = 0
            rw [Nat.sub_eq_zero_of_le (le_of_not_ge hle)]
            change Nat.div (Nat.mul fracDn 0) S = 0
            rw [Nat.mul_eq, Nat.mul_zero]; exact Nat.zero_div S
          have : v = 0 := Nat.eq_zero_of_le_zero ((Nat.min_le_left _ _).trans_eq hv0)
          omega
      exact hv_mid.trans ((nmulDn_le _ _).trans
        (mul_le_mul hfrac_lo hmid_inner (div_nonneg (Nat.cast_nonneg _) S_pos.le) (fraction_bounds _).1.le))
    · -- far
      have hv_far : (v : ℝ) / S ≤ (vFar : ℝ) / S :=
        div_le_div_of_nonneg_right (by exact_mod_cast (Nat.min_le_right _ _).trans (Nat.min_le_left _ _)) S_pos.le
      have h10sub : ((Nat.sub (Nat.mul 10 S) travUp : ℕ) : ℝ) / S ≤ 10 - StripPrice.travel i := by
        change ((Nat.mul 10 S - travUp : ℕ) : ℝ) / S ≤ _
        rw [Nat.cast_sub htrav_le10, Nat.mul_eq, Nat.cast_mul, sub_div, mul_div_cancel_right₀ _ S_pos.ne']
        push_cast; linarith only [htrav_hi]
      have hsq : (nmulDn (Nat.sub (Nat.mul 10 S) travUp) (Nat.sub (Nat.mul 10 S) travUp) : ℝ) / S ≤ (10 - StripPrice.travel i) ^ 2 := by
        rw [sq]
        exact (nmulDn_le _ _).trans (mul_le_mul h10sub h10sub (div_nonneg (Nat.cast_nonneg _) S_pos.le)
          (by linarith only [h10sub, div_nonneg (Nat.cast_nonneg (Nat.sub (Nat.mul 10 S) travUp)) S_pos.le]))
      have hdiv25 : ((Nat.div (nmulDn (Nat.sub (Nat.mul 10 S) travUp) (Nat.sub (Nat.mul 10 S) travUp)) 25 : ℕ) : ℝ) / S ≤
          (10 - StripPrice.travel i) ^ 2 / 25 := by
        have h1 : ((Nat.div (nmulDn (Nat.sub (Nat.mul 10 S) travUp) (Nat.sub (Nat.mul 10 S) travUp)) 25 : ℕ) : ℝ) * 25 ≤
            (nmulDn (Nat.sub (Nat.mul 10 S) travUp) (Nat.sub (Nat.mul 10 S) travUp) : ℝ) := by
          exact_mod_cast Nat.div_mul_le_self _ 25
        have h2 : ((Nat.div (nmulDn (Nat.sub (Nat.mul 10 S) travUp) (Nat.sub (Nat.mul 10 S) travUp)) 25 : ℕ) : ℝ) / S ≤
            ((nmulDn (Nat.sub (Nat.mul 10 S) travUp) (Nat.sub (Nat.mul 10 S) travUp) : ℝ) / S) / 25 := by
          rw [le_div_iff₀ (by norm_num), div_mul_eq_mul_div]; exact div_le_div_of_nonneg_right h1 S_pos.le
        exact h2.trans (div_le_div_of_nonneg_right hsq (by norm_num))
      exact hv_far.trans ((nmulDn_le _ _).trans
        (mul_le_mul hfrac_lo hdiv25 (div_nonneg (Nat.cast_nonneg _) S_pos.le) (fraction_bounds _).1.le))

theorem checkStripRange_sound {b : Block} {sbMin : ℕ} {ref : RefSpec} {lo n : ℕ}
    (href : ref.Valid) (hshort : ∀ k : StripPrice.Bin, (sbMin : ℝ) / S ≤ shortBin b k)
    (h : checkStripRange b.val sbMin ref lo n = true) :
    ∀ j : Fin 1024, lo ≤ j.val → j.val < lo + n → ∃ v p k, StripPrice.Cell (b, j) v p k :=
  fun j h1 h2 => checkStripCell_sound href hshort (checkStripRange_elim h j.val h1 h2)

end Witsenhausen.Anchor.Discharge.StripCert