import Discharge.BinaryQCore
import Discharge.NormalScaled
import AnchorTerminalCells
import AnchorCalTolls
import AnchorCalWeights

/-! Pure-`Nat`/`SN` certificate core for all 4 open leaves of `LocationCells.prices`:
  1. `rows.close.r`: 16-bin box lower bound via `NormalScaled.qLowerSmall14` on `[43/8, 6]`
  2. `rows.lines`: `BinaryQCore.qEvalBox` + 3-piece universal convexity on `[6, 9.5]`
     (`qSecond ≤ 110`) for 72 master knots + 1-line `Binary.chord` concavity lift to all 289 knots
  3. `rows.far`: direct `v ≤ 9.5 * slope j` + linearity lift
  4. `cells`: shared `h = 1/64` fixed-grid `nominal` lower bound (526 points) + exact
     concave-in-`s(R)` endpoint reduction on `[tick i, tick i + 1/2048]` (zero subdivision!). -/

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore
open Witsenhausen.Anchor.Discharge.NormalScaled
open Witsenhausen.Anchor.TerminalGrid
open Witsenhausen.Anchor.Cal

/-! ### Part 1: Certified `exp(20)`-scaled Constants & `NormalScaled` Helpers -/

theorem expNeg1_bounds :
    (6471803570680 : ℝ) / S ≤ Real.exp (-1) ∧ Real.exp (-1) ≤ (6471803571355 : ℝ) / S := by
  have h1 : (expNegDn S : ℝ) / S ≤ Real.exp (-1) := by
    have := expNegDn_le S; rwa [div_self S_pos.ne'] at this
  have h2 : Real.exp (-1) ≤ (expNegUp S : ℝ) / S := by
    have := le_expNegUp S; rwa [div_self S_pos.ne'] at this
  have hv1 : (6471803570680 : ℕ) ≤ expNegDn S := by decide +kernel
  have hv2 : expNegUp S ≤ (6471803571355 : ℕ) := by decide +kernel
  exact ⟨(div_le_div_of_nonneg_right (by exact_mod_cast hv1) S_pos.le).trans h1,
         h2.trans (div_le_div_of_nonneg_right (by exact_mod_cast hv2) S_pos.le)⟩

theorem expNeg5_bounds :
    (118535217140 : ℝ) / S ≤ Real.exp (-5) ∧ Real.exp (-5) ≤ (118535217190 : ℝ) / S := by
  have h1 : (expNegDn (Nat.mul 5 S) : ℝ) / S ≤ Real.exp (-5) := by
    have := expNegDn_le (Nat.mul 5 S)
    rwa [Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne'] at this
  have h2 : Real.exp (-5) ≤ (expNegUp (Nat.mul 5 S) : ℝ) / S := by
    have := le_expNegUp (Nat.mul 5 S)
    rwa [Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne'] at this
  have hv1 : (118535217140 : ℕ) ≤ expNegDn (Nat.mul 5 S) := by decide +kernel
  have hv2 : expNegUp (Nat.mul 5 S) ≤ (118535217190 : ℕ) := by decide +kernel
  exact ⟨(div_le_div_of_nonneg_right (by exact_mod_cast hv1) S_pos.le).trans h1,
         h2.trans (div_le_div_of_nonneg_right (by exact_mod_cast hv2) S_pos.le)⟩

theorem expNeg20_bounds :
    (2061153620 : ℝ) / 10 ^ 18 ≤ Real.exp (-20) ∧ Real.exp (-20) ≤ (2061153625 : ℝ) / 10 ^ 18 := by
  have hpow : Real.exp (-20) = Real.exp (-5) ^ 4 := by rw [← Real.exp_nat_mul]; norm_num
  have ⟨hlo, hhi⟩ := expNeg5_bounds
  rw [hpow]
  constructor
  · have ha : ((118535217140 : ℝ) / S) ^ 4 ≤ Real.exp (-5) ^ 4 :=
      pow_le_pow_left₀ (by unfold S; norm_num) hlo 4
    exact (by unfold S; norm_num : (2061153620 : ℝ) / 10 ^ 18 ≤ ((118535217140 : ℝ) / S) ^ 4).trans ha
  · have ha : Real.exp (-5) ^ 4 ≤ ((118535217190 : ℝ) / S) ^ 4 :=
      pow_le_pow_left₀ (Real.exp_pos _).le hhi 4
    exact ha.trans (by unfold S; norm_num)

theorem exp20_bounds :
    (4851651948 : ℝ) / 10 ≤ Real.exp 20 ∧ Real.exp 20 ≤ (4851651960 : ℝ) / 10 := by
  have ⟨hlo, hhi⟩ := expNeg20_bounds
  have hinv : Real.exp 20 = (Real.exp (-20))⁻¹ := by rw [Real.exp_neg, inv_inv]
  rw [hinv]
  constructor
  · rw [le_inv_comm₀ (by norm_num) (Real.exp_pos _)]; exact hhi.trans (by norm_num)
  · rw [inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
    exact (by norm_num : ((4851651960 : ℝ) / 10)⁻¹ ≤ (2061153620 : ℝ) / 10 ^ 18).trans hlo

/-- Side checks for `NormalScaled` survival & sourcePDF evaluators at `sh = 20`. -/
def termNormOk (x : ℕ) : Bool :=
  let tDn := Nat.div x 5
  let tUp := ndivUp x 5
  let eS := SN.sub (SN.pos (Nat.mul 20 S)) (SN.pos (Nat.div (nmulDn tDn tDn) 2))
  let eP := SN.sub (SN.pos (Nat.mul 20 S)) (SN.pos (Nat.div (nmulDn x x) 50))
  Nat.ble (Nat.mul 5 S) x && Nat.blt 0 tDn && Nat.blt 0 (nmulDn tDn tDn) &&
  Nat.blt 0 (nmulDn tUp tUp) &&
  Nat.blt 0 (nmulDn tDn (hornerDn q12Coeffs (nsdivDn S (nmulUp tDn tDn)))) &&
  (eS.neg || Nat.blt 0 (expNegDn eS.mag)) &&
  (eP.neg || Nat.blt 0 (expNegDn eP.mag))

theorem termNormOk_sound (x : ℕ) (hok : termNormOk x = true) :
    (survScaledDn 20 x : ℝ) / S ≤ Real.exp 20 * survival ((x : ℝ) / S) ∧
    Real.exp 20 * survival ((x : ℝ) / S) ≤ (survScaledUp 20 x : ℝ) / S ∧
    (pdfScaledDn 20 x : ℝ) / S ≤ Real.exp 20 * sourcePDF ((x : ℝ) / S) ∧
    Real.exp 20 * sourcePDF ((x : ℝ) / S) ≤ (pdfScaledUp 20 x : ℝ) / S := by
  unfold termNormOk at hok; dsimp only at hok
  simp only [Bool.and_eq_true, Bool.or_eq_true, Nat.blt_eq, Nat.ble_eq] at hok
  obtain ⟨⟨⟨⟨⟨⟨h5, ht⟩, ht2d⟩, ht2u⟩, hden⟩, heS⟩, heP⟩ := hok
  refine ⟨survScaledDn_le 20 x h5 ht2u,
    le_survScaledUp 20 x ht ht2d hden (fun hn => heS.elim (fun h => absurd (hn.symm.trans h) (by decide)) id),
    pdfScaledDn_le 20 x,
    le_pdfScaledUp 20 x (fun hn => heP.elim (fun h => absurd (hn.symm.trans h) (by decide)) id)⟩

-- Certified endpoints at origin = 24.168835, stop = 24.453125, H_X = 31.625 in exp(20) units:
def xOrigDn : ℕ := 425182641796792  -- ≤ 24.168835 * S
def xOrigUp : ℕ := 425182641796793  -- ≥ 24.168835 * S
def xStop   : ℕ := 430183924367360  -- exact 24.453125 * S
def xHx     : ℕ := 556352883654656  -- exact 31.625 * S

theorem orig_x_bounds : (xOrigDn : ℝ) / S ≤ origin ∧ origin ≤ (xOrigUp : ℝ) / S :=
  ⟨by unfold xOrigDn origin S; norm_num, by unfold xOrigUp origin S; norm_num⟩

def sOrigDn : ℕ := survScaledDn 20 xOrigUp
def sOrigUp : ℕ := survScaledUp 20 xOrigDn
def fOrigUp : ℕ := pdfScaledUp 20 xOrigDn
def sStopDn : ℕ := survScaledDn 20 xStop
def sStopUp : ℕ := survScaledUp 20 xStop
def sHxDn   : ℕ := survScaledDn 20 xHx
def sHxUp   : ℕ := survScaledUp 20 xHx
def fHxUp   : ℕ := pdfScaledUp 20 xHx

theorem orig_stop_hx_bounds :
    (sOrigDn : ℝ) / S ≤ Real.exp 20 * survival origin ∧
    Real.exp 20 * survival origin ≤ (sOrigUp : ℝ) / S ∧
    Real.exp 20 * sourcePDF origin ≤ (fOrigUp : ℝ) / S ∧
    (sStopDn : ℝ) / S ≤ Real.exp 20 * survival stop ∧
    Real.exp 20 * survival stop ≤ (sStopUp : ℝ) / S ∧
    (sHxDn : ℝ) / S ≤ Real.exp 20 * survival 31.625 ∧
    Real.exp 20 * survival 31.625 ≤ (sHxUp : ℝ) / S ∧
    Real.exp 20 * sourcePDF 31.625 ≤ (fHxUp : ℝ) / S := by
  have ho1 : (xOrigDn : ℝ) / S ≤ origin := orig_x_bounds.1
  have ho2 : origin ≤ (xOrigUp : ℝ) / S := orig_x_bounds.2
  have hsE : (xStop : ℝ) / S = stop := by unfold xStop stop S; norm_num
  have hhE : (xHx : ℝ) / S = 31.625 := by unfold xHx S; norm_num
  have hOD := termNormOk_sound xOrigDn (by decide +kernel)
  have hOU := termNormOk_sound xOrigUp (by decide +kernel)
  have hSt := termNormOk_sound xStop (by decide +kernel); rw [hsE] at hSt
  have hHx := termNormOk_sound xHx (by decide +kernel); rw [hhE] at hHx
  have he20p : (0 : ℝ) < Real.exp 20 := Real.exp_pos 20
  refine ⟨hOU.1.trans (mul_le_mul_of_nonneg_left (survival_mono ho2) he20p.le),
    (mul_le_mul_of_nonneg_left (survival_mono ho1) he20p.le).trans hOD.2.1,
    (mul_le_mul_of_nonneg_left (sourcePDF_mono (div_nonneg (Nat.cast_nonneg _) S_pos.le) ho1) he20p.le).trans hOD.2.2.2,
    hSt.1, hSt.2.1, hHx.1, hHx.2.1, hHx.2.2.2⟩

-- Scaled constants at S = 2^44, exp(20) units:
def cTailSDn      : ℕ := 572100913227006  -- ≤ 1 + 28.03320904^2/25 + 0.085739478
def cTailSUp      : ℕ := 572100913227007  -- ≥ 1 + 28.03320904^2/25 + 0.085739478
def cTwoBDn       : ℕ := 986330857707368  -- ≤ 2 * 28.03320904
def cTwoBUp       : ℕ := 986330857707369  -- ≥ 2 * 28.03320904
def cEarlySideDn  : ℕ := 641881827600     -- ≤ exp 20 * earlySide
def cEarlySideUp  : ℕ := 641881829300     -- ≥ exp 20 * earlySide
def cGapProvUp    : ℕ := 1294200167000    -- ≥ exp 20 * (provisional - earlyFloor)
def cHsqUp        : ℕ := 1885530305000    -- ≥ 5.2e7 * exp (-20)
def cCutUp        : ℕ := 906504952000     -- ≥ 1 / (4 * 1e-8) * exp (-20)
def cSensUp       : ℕ := 2266262380000    -- ≥ 1 / (4 * 4e-9) * exp (-20)
def cStiffUp      : ℕ := 171362000000     -- ≥ 1 / (4 * (1.058e-7 / 2)) * exp (-20)
def c2StiffUp     : ℕ := 903015325000000  -- ≥ 2 * (1.058e-7 / 2) * exp 20
def c2StiffRadDn  : ℕ := 3654502967000    -- ≤ 2 * (1.058e-7 / 2) * 0.004047 * exp 20
def c2e8Up        : ℕ := 351844           -- ≥ 2e-8
def cHshapeUp     : ℕ := 105553116267     -- ≥ 0.006
def cHdriftUp     : ℕ := 7916483719988    -- ≥ 0.45
def c119Up        : ℕ := 20934701392856   -- ≥ 1.19
def c115Up        : ℕ := 20231013951079   -- ≥ 1.15
def cMeanDn       : ℕ := 489515509229602  -- ≤ 27.82573513
def cMeanUp       : ℕ := 489515509229603  -- ≥ 27.82573513
def cGam0Up       : ℕ := 7009386627072    -- exact 204/512 * S
def cGam1Up       : ℕ := 8091982691344    -- ≥ (204/512 + 2/32.5)
def cHbDn         : ℕ := 493165428853684  -- ≤ 28.03320904
def cHrUp         : ℕ := 1508344848328    -- ≥ 0.085739478
def cTopRhsDn     : ℕ := 12819837628054   -- ≤ (32.5 - 27.82573513 - 0.406)^2 / 25

theorem terminal_constants_sound :
    (cTailSDn : ℝ) / S ≤ 1 + (28.03320904 : ℝ) ^ 2 / 25 + 0.085739478 ∧
    1 + (28.03320904 : ℝ) ^ 2 / 25 + 0.085739478 ≤ (cTailSUp : ℝ) / S ∧
    (cTwoBDn : ℝ) / S ≤ 2 * (28.03320904 : ℝ) ∧
    2 * (28.03320904 : ℝ) ≤ (cTwoBUp : ℝ) / S ∧
    (cEarlySideDn : ℝ) / S ≤ Real.exp 20 * earlySide ∧
    Real.exp 20 * earlySide ≤ (cEarlySideUp : ℝ) / S ∧
    Real.exp 20 * (provisional - earlyFloor) ≤ (cGapProvUp : ℝ) / S ∧
    5.2e7 * Real.exp (-20) ≤ (cHsqUp : ℝ) / S ∧
    1 / (4 * Terms.early.cut) * Real.exp (-20) ≤ (cCutUp : ℝ) / S ∧
    1 / (4 * Terms.early.sensitivity) * Real.exp (-20) ≤ (cSensUp : ℝ) / S ∧
    1 / (4 * Terms.early.stiffness) * Real.exp (-20) ≤ (cStiffUp : ℝ) / S ∧
    2 * Terms.early.stiffness * Real.exp 20 ≤ (c2StiffUp : ℝ) / S ∧
    (c2StiffRadDn : ℝ) / S ≤ 2 * Terms.early.stiffness * 0.004047 * Real.exp 20 := by
  have ⟨heLo, heHi⟩ := exp20_bounds
  have ⟨_, hemHi⟩ := expNeg20_bounds
  refine ⟨by unfold cTailSDn S; norm_num, by unfold cTailSUp S; norm_num,
    by unfold cTwoBDn S; norm_num, by unfold cTwoBUp S; norm_num,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · have h := mul_le_mul_of_nonneg_right heLo (by unfold earlySide; norm_num : (0 : ℝ) ≤ earlySide)
    exact (by unfold cEarlySideDn earlySide S; norm_num : (cEarlySideDn : ℝ) / S ≤ _).trans h
  · have h := mul_le_mul_of_nonneg_right heHi (by unfold earlySide; norm_num : (0 : ℝ) ≤ earlySide)
    exact h.trans (by unfold cEarlySideUp earlySide S; norm_num)
  · have h := mul_le_mul_of_nonneg_right heHi
      (by unfold provisional earlyFloor; norm_num : (0 : ℝ) ≤ provisional - earlyFloor)
    exact h.trans (by unfold cGapProvUp provisional earlyFloor S; norm_num)
  · have h := mul_le_mul_of_nonneg_left hemHi (by norm_num : (0 : ℝ) ≤ 5.2e7)
    exact h.trans (by unfold cHsqUp S; norm_num)
  · have h := mul_le_mul_of_nonneg_left hemHi (by unfold Terms.early; norm_num : (0 : ℝ) ≤ 1 / (4 * Terms.early.cut))
    exact h.trans (by unfold cCutUp Terms.early S; norm_num)
  · have h := mul_le_mul_of_nonneg_left hemHi (by unfold Terms.early; norm_num : (0 : ℝ) ≤ 1 / (4 * Terms.early.sensitivity))
    exact h.trans (by unfold cSensUp Terms.early S; norm_num)
  · have h := mul_le_mul_of_nonneg_left hemHi (by unfold Terms.early; norm_num : (0 : ℝ) ≤ 1 / (4 * Terms.early.stiffness))
    exact h.trans (by unfold cStiffUp Terms.early S; norm_num)
  · have h := mul_le_mul_of_nonneg_left heHi (by unfold Terms.early; norm_num : (0 : ℝ) ≤ 2 * Terms.early.stiffness)
    exact h.trans (by unfold c2StiffUp Terms.early S; norm_num)
  · have h := mul_le_mul_of_nonneg_left heLo (by unfold Terms.early; norm_num : (0 : ℝ) ≤ 2 * Terms.early.stiffness * 0.004047)
    exact (by unfold c2StiffRadDn Terms.early S; norm_num : (c2StiffRadDn : ℝ) / S ≤ _).trans h

/-! ### Part 2: `TRefSpec`, 3-Piece Convexity on `[6, 9.5]`, and Master-Row Certification -/

structure TRefSpec where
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

def pow8Up (x : ℕ) : ℕ :=
  let x2 := nmulUp x x
  let x4 := nmulUp x2 x2
  nmulUp x4 x4

theorem le_pow8Up {x : ℕ} {v : ℝ} (hv0 : 0 ≤ v) (hv : v ≤ (x : ℝ) / S) :
    v ^ 8 ≤ (pow8Up x : ℝ) / S := by
  have h2 : v ^ 2 ≤ (nmulUp x x : ℝ) / S := by
    rw [sq]; exact (mul_le_mul hv hv hv0 (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  have h4 : v ^ 4 ≤ (nmulUp (nmulUp x x) (nmulUp x x) : ℝ) / S := by
    rw [show v ^ 4 = v ^ 2 * v ^ 2 by ring]
    exact (mul_le_mul h2 h2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
  unfold pow8Up
  rw [show v ^ 8 = v ^ 4 * v ^ 4 by ring]
  exact (mul_le_mul h4 h4 (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)

def checkTRefSpec (r : TRefSpec) (acc : QAcc) : Bool :=
  let m8 := ndivUp r.m0 8
  let okExpM := Nat.blt 0 (expNegDn m8) && Nat.ble (pow8Up (expPosUp m8)) r.expM0Up
  let okD0 := Nat.ble (Nat.mul 6 S) r.d0 && Nat.ble r.d0 (Nat.div (Nat.mul 19 S) 2) -- 6 ≤ d0 ≤ 9.5
  let okAcc := acc.ok && (!acc.i0.neg) && Nat.blt acc.e0 acc.i0.mag
  let qLo := Nat.sub acc.i0.mag acc.e0
  let qHi := Nat.add acc.i0.mag acc.e0
  let okQ0 := Nat.blt 0 r.q0Lo && Nat.ble r.q0Lo qLo && Nat.ble qHi r.q0Hi
  let i1Lo := SN.sub acc.i1 (SN.pos acc.e1)
  let i1Hi := SN.add acc.i1 (SN.pos acc.e1)
  let bIv := IV.mul ⟨i1Lo, i1Hi⟩ ⟨SN.pos (nsdivDn S r.q0Hi), SN.pos (nsdivUp S r.q0Lo)⟩
  let okB := SN.le r.bLo bIv.lo && SN.le bIv.hi r.bHi
  let okI2 := (!acc.i2.neg) && Nat.ble acc.e2 acc.i2.mag
  let i2Lo := Nat.sub acc.i2.mag acc.e2
  let i2Hi := Nat.add acc.i2.mag acc.e2
  let okC := Nat.ble r.cLo (nsdivDn i2Lo r.q0Hi) && Nat.ble (nsdivUp i2Hi r.q0Lo) r.cHi
  okExpM && okD0 && okAcc && okQ0 && okB && okI2 && okC

structure TRefSpec.Valid (r : TRefSpec) : Prop where
  expM0 : Real.exp ((r.m0 : ℝ) / S) ≤ (r.expM0Up : ℝ) / S
  d0_mem : (r.d0 : ℝ) / S ∈ Icc (6 : ℝ) 9.5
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

theorem TRefSpec.of_qEvalBox {r : TRefSpec} {acc : QAcc}
    (heq : qEvalBox r.sh (SN.pos r.m0) r.d0 r.nNeg r.nPos = acc)
    (hchk : checkTRefSpec r acc = true) : r.Valid := by
  unfold checkTRefSpec at hchk
  simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq, Nat.ble_eq] at hchk
  obtain ⟨⟨⟨⟨⟨⟨⟨hm8_pos, hexp8⟩, ⟨hdLo, hdHi⟩⟩, ⟨⟨hacc_ok, hi0_neg⟩, he0_lt⟩⟩,
    ⟨⟨hq0_pos, hqLo⟩, hqHi⟩⟩, ⟨hbLo, hbHi⟩⟩, ⟨hi2_neg, he2_le⟩⟩, ⟨hcLo, hcHi⟩⟩ := hchk
  have hd0_mem : (r.d0 : ℝ) / S ∈ Icc (6 : ℝ) 9.5 := by
    constructor
    · have h1 : ((Nat.mul 6 S : ℕ) : ℝ) / S = 6 := by
        rw [Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']; norm_num
      rw [← h1]; exact div_le_div_of_nonneg_right (by exact_mod_cast hdLo) S_pos.le
    · have h1 : ((Nat.div (Nat.mul 19 S) 2 : ℕ) : ℝ) / S = 9.5 := by
        have hd : Nat.div (Nat.mul 19 S) 2 = 167125767421952 := by decide
        rw [hd]; unfold S; norm_num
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
  rw [heq] at hbox; unfold QAcc.ValidOn at hbox; rw [SN.toReal_pos] at hbox
  set uL : ℝ := -((r.nNeg : ℝ) / 8); set uR : ℝ := (r.nPos : ℝ) / 8
  set I0 := ∫ u in uL..uR, qKernelS r.sh ((r.m0 : ℝ) / S) ((r.d0 : ℝ) / S) u
  set I1 := ∫ u in uL..uR, (u - (r.m0 : ℝ) / S) * qKernelS r.sh ((r.m0 : ℝ) / S) ((r.d0 : ℝ) / S) u
  set I2 := ∫ u in uL..uR, (u - (r.m0 : ℝ) / S) ^ 2 * qKernelS r.sh ((r.m0 : ℝ) / S) ((r.d0 : ℝ) / S) u
  have hi0R : acc.i0.toReal = (acc.i0.mag : ℝ) / S := by
    rw [SN.toReal, hi0_neg]; simp only [Bool.false_eq_true, if_false]
  have hI0_lo : (r.q0Lo : ℝ) / S ≤ I0 := by
    have h1 := (abs_le.mp hbox.1).1; rw [hi0R] at h1
    have hsub : ((Nat.sub acc.i0.mag acc.e0 : ℕ) : ℝ) / S = (acc.i0.mag : ℝ) / S - (acc.e0 : ℝ) / S := by
      change ((acc.i0.mag - acc.e0 : ℕ) : ℝ) / S = _; rw [Nat.cast_sub he0_lt.le, sub_div]
    have hle : (r.q0Lo : ℝ) / S ≤ ((Nat.sub acc.i0.mag acc.e0 : ℕ) : ℝ) / S :=
      div_le_div_of_nonneg_right (by exact_mod_cast hqLo) S_pos.le
    linarith
  have hI0_hi : I0 ≤ (r.q0Hi : ℝ) / S := by
    have h1 := (abs_le.mp hbox.1).2; rw [hi0R] at h1
    have hadd : ((Nat.add acc.i0.mag acc.e0 : ℕ) : ℝ) / S = (acc.i0.mag : ℝ) / S + (acc.e0 : ℝ) / S := by
      rw [Nat.add_eq, Nat.cast_add, add_div]
    have hle : ((Nat.add acc.i0.mag acc.e0 : ℕ) : ℝ) / S ≤ (r.q0Hi : ℝ) / S :=
      div_le_div_of_nonneg_right (by exact_mod_cast hqHi) S_pos.le
    linarith
  have hI0_pos : 0 < I0 := lt_of_lt_of_le (div_pos (Nat.cast_pos.mpr hq0_pos) S_pos) hI0_lo
  have hq0Hi_pos : 0 < r.q0Hi := by
    have : (0 : ℝ) < (r.q0Hi : ℝ) / S := hI0_pos.trans_le hI0_hi
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp this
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
  have hmulB := IV.mem_mul hI1_mem hInv_mem; rw [mul_one_div] at hmulB
  have hi2R : acc.i2.toReal = (acc.i2.mag : ℝ) / S := by
    rw [SN.toReal, hi2_neg]; simp only [Bool.false_eq_true, if_false]
  have hI2_lo : ((Nat.sub acc.i2.mag acc.e2 : ℕ) : ℝ) / S ≤ I2 := by
    have h1 := (abs_le.mp hbox.2.2).1; rw [hi2R] at h1
    change ((acc.i2.mag - acc.e2 : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub he2_le, sub_div]; linarith
  have hI2_hi : I2 ≤ ((Nat.add acc.i2.mag acc.e2 : ℕ) : ℝ) / S := by
    have h1 := (abs_le.mp hbox.2.2).2; rw [hi2R] at h1
    rw [Nat.add_eq, Nat.cast_add, add_div]; linarith
  refine ⟨hexpM0, hd0_mem, hq0_pos, I0, I1 / I0, I2 / I0, hI0_pos, rfl,
    mul_div_cancel₀ _ hI0_pos.ne', mul_div_cancel₀ _ hI0_pos.ne',
    hI0_lo, hI0_hi, (SN.le_sound hbLo).trans hmulB.1, hmulB.2.trans (SN.le_sound hbHi), ?_, ?_⟩
  · have h1 : (r.cLo : ℝ) / S ≤ (nsdivDn (Nat.sub acc.i2.mag acc.e2) r.q0Hi : ℝ) / S :=
      div_le_div_of_nonneg_right (by exact_mod_cast hcLo) S_pos.le
    have hI2_nn : 0 ≤ I2 := (div_nonneg (Nat.cast_nonneg _) S_pos.le).trans hI2_lo
    exact (h1.trans (nsdivDn_le _ hq0Hi_pos)).trans
      (div_le_div₀ hI2_nn hI2_lo hI0_pos hI0_hi)
  · have hI2_nn : 0 ≤ I2 := (div_nonneg (Nat.cast_nonneg _) S_pos.le).trans hI2_lo
    have h1 : I2 / I0 ≤ ((Nat.add acc.i2.mag acc.e2 : ℕ) : ℝ) / S / ((r.q0Lo : ℝ) / S) :=
      div_le_div₀ (hI2_nn.trans hI2_hi) hI2_hi (div_pos (Nat.cast_pos.mpr hq0_pos) S_pos) hI0_lo
    exact h1.trans ((le_nsdivUp _ hq0_pos).trans (div_le_div_of_nonneg_right (by exact_mod_cast hcHi) S_pos.le))

/-- 3-piece universal convexity of `qCurve` on `[6, 9.5]` whenever `0 ≤ qSecond B C a ≤ 110`. -/
theorem convex_terminal_curve {d0 B C a : ℝ}
    (hsec_nn : 0 ≤ qSecond B C a) (hsec_hi : qSecond B C a ≤ 110) :
    ConvexOn ℝ (Icc (6 : ℝ) 9.5) (qCurve d0 B C a) := by
  have h1 : ConvexOn ℝ (Icc (6 : ℝ) 6.6) (qCurve d0 B C a) :=
    convex_qCurve (dLo := 6) (dHi := 6.6) (secHi := 110) (rMin := 4.94)
      (by norm_num) hsec_nn hsec_hi (by norm_num) (by norm_num) (by norm_num)
  have h2 : ConvexOn ℝ (Icc (6.6 : ℝ) 7.5) (qCurve d0 B C a) :=
    convex_qCurve (dLo := 6.6) (dHi := 7.5) (secHi := 110) (rMin := 7.36)
      (by norm_num) hsec_nn hsec_hi (by norm_num) (by norm_num) (by norm_num)
  have h3 : ConvexOn ℝ (Icc (7.5 : ℝ) 9.5) (qCurve d0 B C a) :=
    convex_qCurve (dLo := 7.5) (dHi := 9.5) (secHi := 110) (rMin := 11.1)
      (by norm_num) hsec_nn hsec_hi (by norm_num) (by norm_num) (by norm_num)
  have hgrad_mono : MonotoneOn (qGrad d0 B C a) (Icc (6 : ℝ) 9.5) := by
    have hm : ∀ {a₁ b₁ : ℝ}, 0 < a₁ → ConvexOn ℝ (Icc a₁ b₁) (qCurve d0 B C a) →
        MonotoneOn (qGrad d0 B C a) (Icc a₁ b₁) := by
      intro a₁ b₁ ha₁ hc x hx y hy hxy
      rcases eq_or_lt_of_le hxy with rfl | hlt
      · exact le_rfl
      · have s1 := hc.le_slope_of_hasDerivAt hx hy hlt (qCurve_deriv d0 B C a (ha₁.trans_le hx.1))
        have s2 := hc.slope_le_of_hasDerivAt hx hy hlt (qCurve_deriv d0 B C a (ha₁.trans_le hy.1))
        exact s1.trans s2
    have m1 := hm (by norm_num) h1
    have m2 := hm (by norm_num) h2
    have m3 := hm (by norm_num) h3
    intro x hx y hy hxy
    rcases le_or_gt x 6.6 with hx1 | hx1
    · rcases le_or_gt y 6.6 with hy1 | hy1
      · exact m1 ⟨hx.1, hx1⟩ ⟨hy.1, hy1⟩ hxy
      · rcases le_or_gt y 7.5 with hy2 | hy2
        · exact (m1 ⟨hx.1, hx1⟩ ⟨by norm_num, le_rfl⟩ hx1).trans (m2 ⟨le_rfl, by norm_num⟩ ⟨hy1.le, hy2⟩ hy1.le)
        · exact ((m1 ⟨hx.1, hx1⟩ ⟨by norm_num, le_rfl⟩ hx1).trans
            (m2 ⟨le_rfl, by norm_num⟩ ⟨by norm_num, le_rfl⟩ (by norm_num))).trans
            (m3 ⟨le_rfl, by norm_num⟩ ⟨hy2.le, hy.2⟩ hy2.le)
    · rcases le_or_gt x 7.5 with hx2 | hx2
      · rcases le_or_gt y 7.5 with hy2 | hy2
        · exact m2 ⟨hx1.le, hx2⟩ ⟨hx1.le.trans hxy, hy2⟩ hxy
        · exact (m2 ⟨hx1.le, hx2⟩ ⟨by norm_num, le_rfl⟩ hx2).trans (m3 ⟨le_rfl, by norm_num⟩ ⟨hy2.le, hy.2⟩ hy2.le)
      · exact m3 ⟨hx2.le, hx.2⟩ ⟨hx2.le.trans hxy, hy.2⟩ hxy
  refine MonotoneOn.convexOn_of_deriv (convex_Icc _ _)
    (fun d hd => (qCurve_deriv d0 B C a (lt_of_lt_of_le (by norm_num) hd.1)).continuousAt.continuousWithinAt)
    (fun d hd => (qCurve_deriv d0 B C a (lt_of_lt_of_le (by norm_num) (interior_subset hd).1)).differentiableAt.differentiableWithinAt) ?_
  intro x hx y hy hxy
  rw [(qCurve_deriv d0 B C a (lt_of_lt_of_le (by norm_num) (interior_subset hx).1)).deriv,
      (qCurve_deriv d0 B C a (lt_of_lt_of_le (by norm_num) (interior_subset hy).1)).deriv]
  exact hgrad_mono (interior_subset hx) (interior_subset hy) hxy

def snSqIv (a : SN) : IV := IV.mul ⟨a, a⟩ ⟨a, a⟩

/-- Tangent line `(pRat/S, kRat/S)` at `xNat/S ∈ [6, 9.5]` transported from `ref` to `knotDn`. -/
def evalTerminalLine (knotDn : ℕ) (ref : TRefSpec) (xNat : ℕ) (a : SN) : Bool × ℕ × ℕ :=
  let okX := Nat.ble (Nat.mul 6 S) xNat && Nat.ble xNat (Nat.div (Nat.mul 19 S) 2)
  let okExpA := (a.neg || Nat.blt 0 (expNegDn a.mag)) &&
    Nat.ble (nmulUp ref.expM0Up (expSNUp a)) knotDn
  let twoA := SN.add a a
  let ab2Iv := IV.mul ⟨twoA, twoA⟩ ⟨ref.bLo, ref.bHi⟩
  let a2Iv := snSqIv a
  let secIv := IV.add (IV.sub ⟨SN.pos ref.cLo, SN.pos ref.cHi⟩ ab2Iv) a2Iv
  let okSec := SN.le secIv.hi (SN.pos (Nat.mul 110 S))
  let d02Dn := nmulDn ref.d0 ref.d0; let d02Up := nmulUp ref.d0 ref.d0
  let x2Dn := nmulDn xNat xNat; let x2Up := nmulUp xNat xNat
  let okD2 := Nat.blt 0 d02Dn && Nat.blt 0 x2Dn
  let t1Lo := SN.sub (SN.divNatTrunc (SN.sub (SN.pos d02Dn) (SN.pos x2Up)) 8) (SN.pos 1)
  let t2Lo := SN.sub (SN.divNatTrunc a 2) (SN.pos 1)
  let t3Lo := SN.pos (nsdivDn ref.cLo (Nat.mul 2 d02Up))
  let t4Lo := if secIv.hi.neg then SN.zero else SN.negOf (nsdivUp secIv.hi.mag (Nat.mul 2 x2Dn))
  let expArgLo := SN.sub (SN.add (SN.add (SN.add t1Lo t2Lo) t3Lo) t4Lo) (SN.pos (Nat.mul ref.sh S))
  let q := nmulDn (nmulDn (nmulDn phi0Dn ref.q0Lo) xNat) (expSNDn expArgLo)
  let invX2 : IV := ⟨SN.pos (nsdivDn S x2Up), SN.pos (nsdivUp S x2Dn)⟩
  let x2Qtr : IV := ⟨SN.pos (Nat.div x2Dn 4), SN.pos (ndivUp x2Up 4)⟩
  let rateIv := IV.sub (IV.sub x2Qtr ⟨SN.one, SN.one⟩) (IV.mul secIv invX2)
  let invX : IV := ⟨SN.pos (nsdivDn S xNat), SN.pos (nsdivUp S xNat)⟩
  let slopeIv := IV.mul ⟨SN.pos q, SN.pos q⟩ (IV.mul rateIv invX)
  let pRat := slopeIv.lo.mag
  let sErr := (SN.sub slopeIv.hi slopeIv.lo).mag
  let errH := nmulUp sErr (Nat.div (Nat.mul 7 S) 2) -- 3.5 * sErr
  let okSlope := (!slopeIv.lo.neg) && SN.le slopeIv.lo slopeIv.hi && Nat.ble errH q
  let q' := Nat.sub q errH
  let kRat := Nat.add q' (nmulDn pRat xNat)
  (okX && okExpA && okSec && okD2 && okSlope, pRat, kRat)

private theorem terminal_tangent_of_slopeIv {M : ℝ} {ref : TRefSpec} {a : SN} {xNat q : ℕ} {slopeIv : IV}
    {massS B C : ℝ}
    (hm_exp : Real.exp ((ref.m0 : ℝ) / S + a.toReal) ≤ M)
    (hd0_mem : (ref.d0 : ℝ) / S ∈ Icc (6 : ℝ) 9.5)
    (hx_mem : (xNat : ℝ) / S ∈ Icc (6 : ℝ) 9.5)
    (hmassS_pos : 0 < massS)
    (hI0 : massS = ∫ u in (-((ref.nNeg : ℝ) / 8))..((ref.nPos : ℝ) / 8),
      qKernelS ref.sh ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) u)
    (hI1 : massS * B = ∫ u in (-((ref.nNeg : ℝ) / 8))..((ref.nPos : ℝ) / 8),
      (u - (ref.m0 : ℝ) / S) * qKernelS ref.sh ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) u)
    (hI2 : massS * C = ∫ u in (-((ref.nNeg : ℝ) / 8))..((ref.nPos : ℝ) / 8),
      (u - (ref.m0 : ℝ) / S) ^ 2 * qKernelS ref.sh ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) u)
    (hsec_hi : qSecond B C a.toReal ≤ 110)
    (hq_le : (q : ℝ) / S ≤ phi 0 * massS * ((xNat : ℝ) / S *
      Real.exp (qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((xNat : ℝ) / S) - (ref.sh : ℝ))))
    (hslope_mem : slopeIv.Mem (((q : ℝ) / S) * qRate B C a.toReal ((xNat : ℝ) / S) / ((xNat : ℝ) / S)))
    (hsl_neg : slopeIv.lo.neg = false)
    (hq_ge_err : nmulUp (SN.sub slopeIv.hi slopeIv.lo).mag (Nat.div (Nat.mul 7 S) 2) ≤ q) :
    let pRat := slopeIv.lo.mag
    let q' := Nat.sub q (nmulUp (SN.sub slopeIv.hi slopeIv.lo).mag (Nat.div (Nat.mul 7 S) 2))
    let kRat := Nat.add q' (nmulDn pRat xNat)
    Line.agrees ⟨(pRat : ℝ) / S, (kRat : ℝ) / S⟩ M := by
  intro pRat q' kRat d hd
  have hd0_pos : (0 : ℝ) < (ref.d0 : ℝ) / S := lt_of_lt_of_le (by norm_num) hd0_mem.1
  have hx_pos : (0 : ℝ) < (xNat : ℝ) / S := lt_of_lt_of_le (by norm_num) hx_mem.1
  have hd_pos : (0 : ℝ) < d := lt_of_lt_of_le (by norm_num) hd.1
  have hu : -((ref.nNeg : ℝ) / 8) ≤ (ref.nPos : ℝ) / 8 := by
    have h1 : (0 : ℝ) ≤ (ref.nNeg : ℝ) / 8 := div_nonneg (Nat.cast_nonneg _) (by norm_num)
    have h2 : (0 : ℝ) ≤ (ref.nPos : ℝ) / 8 := div_nonneg (Nat.cast_nonneg _) (by norm_num)
    linarith
  have hker_un : ∀ u, Real.exp (-(ref.sh : ℝ)) * qKernelS ref.sh ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) u =
      qKernel ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) 0 u := by
    intro u; unfold qKernelS qKernel; rw [← mul_div_assoc, ← Real.exp_add]; congr 2; ring
  have hm0_eq : Real.exp (-(ref.sh : ℝ)) * massS =
      ∫ u in (-((ref.nNeg : ℝ) / 8))..((ref.nPos : ℝ) / 8), qKernel ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) 0 u := by
    rw [hI0, ← intervalIntegral.integral_const_mul]; congr 1; ext u; exact hker_un u
  have hI1_u : (Real.exp (-(ref.sh : ℝ)) * massS) * B =
      ∫ u in (-((ref.nNeg : ℝ) / 8))..((ref.nPos : ℝ) / 8),
        (u - (ref.m0 : ℝ) / S) * qKernel ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) 0 u := by
    rw [mul_assoc, hI1, ← intervalIntegral.integral_const_mul]
    congr 1; ext u; rw [mul_left_comm, hker_un u]
  have hI2_u : (Real.exp (-(ref.sh : ℝ)) * massS) * C =
      ∫ u in (-((ref.nNeg : ℝ) / 8))..((ref.nPos : ℝ) / 8),
        (u - (ref.m0 : ℝ) / S) ^ 2 * qKernel ((ref.m0 : ℝ) / S) ((ref.d0 : ℝ) / S) 0 u := by
    rw [mul_assoc, hI2, ← intervalIntegral.integral_const_mul]
    congr 1; ext u; rw [mul_left_comm, hker_un u]
  have hsec_nn := qSecond_nonneg_of_int hu (mul_pos (Real.exp_pos _) hmassS_pos) hm0_eq hI1_u hI2_u a.toReal
  have hcvx := convex_terminal_curve (d0 := (ref.d0 : ℝ) / S) hsec_nn hsec_hi
  have htan_c : qCurve ((ref.d0 : ℝ) / S) B C a.toReal ((xNat : ℝ) / S) +
      qGrad ((ref.d0 : ℝ) / S) B C a.toReal ((xNat : ℝ) / S) * (d - (xNat : ℝ) / S) ≤
      qCurve ((ref.d0 : ℝ) / S) B C a.toReal d := by
    rcases lt_trichotomy ((xNat : ℝ) / S) d with w | w | w
    · have u := hcvx.le_slope_of_hasDerivAt hx_mem hd w (qCurve_deriv _ B C a.toReal hx_pos)
      rw [slope_def_field] at u; linarith only [(le_div_iff₀ (sub_pos.mpr w)).mp u]
    · rw [w, sub_self, mul_zero, add_zero]
    · have u := hcvx.slope_le_of_hasDerivAt hd hx_mem w (qCurve_deriv _ B C a.toReal hx_pos)
      rw [slope_def_field] at u; linarith only [(div_le_iff₀ (sub_pos.mpr w)).mp u]
  have hq_unscaled : (q : ℝ) / S ≤ phi 0 * (Real.exp (-(ref.sh : ℝ)) * massS) *
      qCurve ((ref.d0 : ℝ) / S) B C a.toReal ((xNat : ℝ) / S) := by
    refine hq_le.trans_eq ?_
    unfold qCurve; rw [sub_eq_add_neg, Real.exp_add]; ring
  set sTrue := ((q : ℝ) / S) * qRate B C a.toReal ((xNat : ℝ) / S) / ((xNat : ℝ) / S)
  have hq_tan : (q : ℝ) / S + sTrue * ((xNat : ℝ) / S - d) ≤ Binary.Q M d := by
    refine le_trans ?_ (jet_minorant hm_exp hd0_pos hd_pos hu (mul_pos (Real.exp_pos _) hmassS_pos) hm0_eq hI1_u hI2_u)
    have hrw : (q : ℝ) / S + sTrue * ((xNat : ℝ) / S - d) =
        ((q : ℝ) / S) * (1 - qRate B C a.toReal ((xNat : ℝ) / S) / ((xNat : ℝ) / S) * (d - (xNat : ℝ) / S)) := by
      unfold sTrue; ring
    rw [hrw]
    by_cases hb : 0 ≤ 1 - qRate B C a.toReal ((xNat : ℝ) / S) / ((xNat : ℝ) / S) * (d - (xNat : ℝ) / S)
    · refine (mul_le_mul_of_nonneg_right hq_unscaled hb).trans ?_
      rw [mul_assoc]
      apply mul_le_mul_of_nonneg_left _ (mul_pos (phi_pos 0) (mul_pos (Real.exp_pos _) hmassS_pos)).le
      refine le_trans (le_of_eq ?_) htan_c
      unfold qCurve qGrad
      set xR : ℝ := (xNat : ℝ) / S
      have hxR : xR ≠ 0 := hx_pos.ne'
      field_simp [hxR]; ring
    · exact (mul_nonpos_of_nonneg_of_nonpos (div_nonneg (Nat.cast_nonneg _) S_pos.le) (le_of_not_ge hb)).trans
        (mul_nonneg (mul_pos (phi_pos 0) (mul_pos (Real.exp_pos _) hmassS_pos)).le
          (mul_pos hd_pos (Real.exp_pos _)).le)
  have hp_eq : slopeIv.lo.toReal = (pRat : ℝ) / S := by
    unfold pRat; rw [SN.toReal, hsl_neg]; simp only [Bool.false_eq_true, if_false]
  have hs_lo : (pRat : ℝ) / S ≤ sTrue := hp_eq ▸ hslope_mem.1
  have hs_diff : sTrue - (pRat : ℝ) / S ≤ ((SN.sub slopeIv.hi slopeIv.lo).mag : ℝ) / S := by
    have h1 : sTrue - (pRat : ℝ) / S ≤ (SN.sub slopeIv.hi slopeIv.lo).toReal := by
      rw [SN.toReal_sub, hp_eq]; linarith only [hslope_mem.2]
    exact h1.trans (by rw [← SN.abs_toReal]; exact le_abs_self _)
  have hdist : |d - (xNat : ℝ) / S| ≤ ((Nat.div (Nat.mul 7 S) 2 : ℕ) : ℝ) / S := by
    have h35 : ((Nat.div (Nat.mul 7 S) 2 : ℕ) : ℝ) / S = 3.5 := by
      have hd7 : Nat.div (Nat.mul 7 S) 2 = 61572651155456 := by decide
      rw [hd7]; unfold S; norm_num
    rw [h35, abs_le]; constructor <;> linarith only [hd.1, hd.2, hx_mem.1, hx_mem.2]
  have herr : (sTrue - (pRat : ℝ) / S) * (d - (xNat : ℝ) / S) ≤
      (nmulUp (SN.sub slopeIv.hi slopeIv.lo).mag (Nat.div (Nat.mul 7 S) 2) : ℝ) / S := by
    have h1 : (sTrue - (pRat : ℝ) / S) * (d - (xNat : ℝ) / S) ≤ (sTrue - (pRat : ℝ) / S) * |d - (xNat : ℝ) / S| :=
      mul_le_mul_of_nonneg_left (le_abs_self _) (sub_nonneg.mpr hs_lo)
    exact (h1.trans (mul_le_mul hs_diff hdist (abs_nonneg _)
      (div_nonneg (Nat.cast_nonneg _) S_pos.le))).trans (le_nmulUp _ _)
  have hq'_le : (q' : ℝ) / S ≤ (q : ℝ) / S - (sTrue - (pRat : ℝ) / S) * (d - (xNat : ℝ) / S) := by
    unfold q'; change ((q - nmulUp (SN.sub slopeIv.hi slopeIv.lo).mag (Nat.div (Nat.mul 7 S) 2) : ℕ) : ℝ) / S ≤ _
    rw [Nat.cast_sub hq_ge_err, sub_div]; linarith only [herr]
  have hk_le : (kRat : ℝ) / S ≤ (q' : ℝ) / S + ((pRat : ℝ) / S) * ((xNat : ℝ) / S) := by
    unfold kRat; rw [Nat.add_eq, Nat.cast_add, add_div]; linarith only [nmulDn_le pRat xNat]
  change (kRat : ℝ) / S ≤ Binary.Q M d + (pRat : ℝ) / S * d
  linarith only [hq_tan, hq'_le, hk_le]

theorem evalTerminalLine_sound {M : ℝ} {knotDn : ℕ} {ref : TRefSpec} {xNat : ℕ} {a : SN}
    (href : ref.Valid) (hM : (knotDn : ℝ) / S ≤ M)
    (hok : (evalTerminalLine knotDn ref xNat a).1 = true) :
    Line.agrees ⟨((evalTerminalLine knotDn ref xNat a).2.1 : ℝ) / S,
                 ((evalTerminalLine knotDn ref xNat a).2.2 : ℝ) / S⟩ M := by
  unfold evalTerminalLine at hok ⊢; dsimp only at hok ⊢
  set twoA := SN.add a a
  set ab2Iv := IV.mul ⟨twoA, twoA⟩ ⟨ref.bLo, ref.bHi⟩
  set a2Iv := snSqIv a
  set secIv := IV.add (IV.sub ⟨SN.pos ref.cLo, SN.pos ref.cHi⟩ ab2Iv) a2Iv
  set d02Dn := nmulDn ref.d0 ref.d0; set d02Up := nmulUp ref.d0 ref.d0
  set x2Dn := nmulDn xNat xNat; set x2Up := nmulUp xNat xNat
  set t1Lo := SN.sub (SN.divNatTrunc (SN.sub (SN.pos d02Dn) (SN.pos x2Up)) 8) (SN.pos 1)
  set t2Lo := SN.sub (SN.divNatTrunc a 2) (SN.pos 1)
  set t3Lo := SN.pos (nsdivDn ref.cLo (Nat.mul 2 d02Up))
  set t4Lo := if secIv.hi.neg then SN.zero else SN.negOf (nsdivUp secIv.hi.mag (Nat.mul 2 x2Dn))
  set expArgLo := SN.sub (SN.add (SN.add (SN.add t1Lo t2Lo) t3Lo) t4Lo) (SN.pos (Nat.mul ref.sh S))
  set q := nmulDn (nmulDn (nmulDn phi0Dn ref.q0Lo) xNat) (expSNDn expArgLo)
  set invX2 : IV := ⟨SN.pos (nsdivDn S x2Up), SN.pos (nsdivUp S x2Dn)⟩
  set x2Qtr : IV := ⟨SN.pos (Nat.div x2Dn 4), SN.pos (ndivUp x2Up 4)⟩
  set rateIv := IV.sub (IV.sub x2Qtr ⟨SN.one, SN.one⟩) (IV.mul secIv invX2)
  set invX : IV := ⟨SN.pos (nsdivDn S xNat), SN.pos (nsdivUp S xNat)⟩
  set slopeIv := IV.mul ⟨SN.pos q, SN.pos q⟩ (IV.mul rateIv invX)
  have h1 := Bool.and_eq_true _ _ |>.mp hok
  have h2 := Bool.and_eq_true _ _ |>.mp h1.1
  have h3 := Bool.and_eq_true _ _ |>.mp h2.1
  have h4 := Bool.and_eq_true _ _ |>.mp h3.1
  have hokX := h4.1; have hokExpA := h4.2; have hokSec := h3.2; have hokD2 := h2.2; have hokSlope := h1.2
  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true', Nat.blt_eq, Nat.ble_eq] at hokX hokExpA hokD2 hokSlope
  have hx_mem : (xNat : ℝ) / S ∈ Icc (6 : ℝ) 9.5 := by
    constructor
    · have h := div_le_div_of_nonneg_right (by exact_mod_cast hokX.1 : ((Nat.mul 6 S : ℕ) : ℝ) ≤ xNat) S_pos.le
      rwa [Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne'] at h
    · have h := div_le_div_of_nonneg_right (by exact_mod_cast hokX.2 : (xNat : ℝ) ≤ (Nat.div (Nat.mul 19 S) 2 : ℕ)) S_pos.le
      have hd19 : Nat.div (Nat.mul 19 S) 2 = 167125767421952 := by decide
      exact h.trans_eq (by rw [hd19]; unfold S; norm_num)
  have hm_exp : Real.exp ((ref.m0 : ℝ) / S + a.toReal) ≤ M := by
    rw [Real.exp_add]
    have ha_up : Real.exp a.toReal ≤ (expSNUp a : ℝ) / S :=
      le_expSNUp a fun hn => hokExpA.1.elim (fun h => absurd (hn.symm.trans h) (by decide)) id
    exact ((mul_le_mul href.expM0 ha_up (Real.exp_pos _).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp ref.expM0Up (expSNUp a))).trans
      ((div_le_div_of_nonneg_right (by exact_mod_cast hokExpA.2) S_pos.le).trans hM)
  obtain ⟨massS, B, C, hmassS_pos, hI0, hI1, hI2, hq0Lo, _, hbLo, hbHi, hcLo, hcHi⟩ := href.moments
  have hd0_pos : (0 : ℝ) < (ref.d0 : ℝ) / S := lt_of_lt_of_le (by norm_num) href.d0_mem.1
  have hx_pos : (0 : ℝ) < (xNat : ℝ) / S := lt_of_lt_of_le (by norm_num) hx_mem.1
  have hx_nat_pos : 0 < xNat := by exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp hx_pos
  have hab2_mem : ab2Iv.Mem (2 * a.toReal * B) := by
    have h2a : (IV.mk twoA twoA).Mem (2 * a.toReal) := by
      have : twoA.toReal = 2 * a.toReal := by unfold twoA; rw [SN.toReal_add]; ring
      exact ⟨le_of_eq this, le_of_eq this.symm⟩
    exact IV.mem_mul h2a ⟨hbLo, hbHi⟩
  have ha2_mem : a2Iv.Mem (a.toReal ^ 2) := by
    rw [sq]; exact IV.mem_mul (A := ⟨a, a⟩) (B := ⟨a, a⟩) ⟨le_rfl, le_rfl⟩ ⟨le_rfl, le_rfl⟩
  have hsec_mem : secIv.Mem (qSecond B C a.toReal) := by
    unfold qSecond; exact IV.mem_add (IV.mem_sub ⟨by rwa [SN.toReal_pos], by rwa [SN.toReal_pos]⟩ hab2_mem) ha2_mem
  have hsec_hi : qSecond B C a.toReal ≤ 110 := by
    have h := hsec_mem.2.trans (SN.le_sound hokSec)
    rw [SN.toReal_pos, Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne'] at h; exact_mod_cast h
  have hd02Dn_le : (d02Dn : ℝ) / S ≤ ((ref.d0 : ℝ) / S) ^ 2 := by simpa [sq] using nmulDn_le ref.d0 ref.d0
  have hd02Up_ge : ((ref.d0 : ℝ) / S) ^ 2 ≤ (d02Up : ℝ) / S := by simpa [sq] using le_nmulUp ref.d0 ref.d0
  have hx2Dn_le : (x2Dn : ℝ) / S ≤ ((xNat : ℝ) / S) ^ 2 := by simpa [sq] using nmulDn_le xNat xNat
  have hx2Up_ge : ((xNat : ℝ) / S) ^ 2 ≤ (x2Up : ℝ) / S := by simpa [sq] using le_nmulUp xNat xNat
  have hd02Up_pos : 0 < d02Up := by
    have : (0 : ℝ) < (d02Up : ℝ) / S := (sq_pos_of_pos hd0_pos).trans_le hd02Up_ge
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp this
  have hx2Up_pos : 0 < x2Up := by
    have : (0 : ℝ) < (x2Up : ℝ) / S := (sq_pos_of_pos hx_pos).trans_le hx2Up_ge
    exact_mod_cast (div_pos_iff_of_pos_right S_pos).mp this
  have hexpArg_le : expArgLo.toReal ≤ qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((xNat : ℝ) / S) - (ref.sh : ℝ) := by
    unfold qExponent
    have ht1 : t1Lo.toReal ≤ (((ref.d0 : ℝ) / S) ^ 2 - ((xNat : ℝ) / S) ^ 2) / 8 := by
      unfold t1Lo; rw [SN.toReal_sub, SN.toReal_pos]
      have h1 := (abs_le.mp (SN.abs_divNatTrunc_sub (SN.sub (SN.pos d02Dn) (SN.pos x2Up)) (by decide : 0 < 8))).1
      rw [SN.toReal_sub, SN.toReal_pos, SN.toReal_pos] at h1
      norm_num at h1 ⊢; linarith
    have ht2 : t2Lo.toReal ≤ a.toReal / 2 := by
      unfold t2Lo; rw [SN.toReal_sub, SN.toReal_pos]
      have h1 := (abs_le.mp (SN.abs_divNatTrunc_sub a (by decide : 0 < 2))).1
      norm_num at h1 ⊢; linarith
    have ht3 : t3Lo.toReal ≤ C / (2 * ((ref.d0 : ℝ) / S) ^ 2) := by
      unfold t3Lo; rw [SN.toReal_pos]
      have h2d : 2 * ((ref.d0 : ℝ) / S) ^ 2 ≤ ((Nat.mul 2 d02Up : ℕ) : ℝ) / S := by
        rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]; push_cast; linarith
      exact (nsdivDn_le ref.cLo (Nat.mul_pos (by decide) hd02Up_pos)).trans
        (div_le_div₀ ((div_nonneg (Nat.cast_nonneg _) S_pos.le).trans hcLo) hcLo
          (mul_pos two_pos (sq_pos_of_pos hd0_pos)) h2d)
    have ht4 : t4Lo.toReal ≤ -(qSecond B C a.toReal / (2 * ((xNat : ℝ) / S) ^ 2)) := by
      unfold t4Lo; split_ifs with hn
      · rw [SN.toReal_zero]
        have hle0 : secIv.hi.toReal ≤ 0 := by
          rw [SN.toReal, hn]; simp only [if_true]; linarith [div_nonneg (Nat.cast_nonneg secIv.hi.mag) S_pos.le]
        have hq0 : qSecond B C a.toReal ≤ 0 := hsec_mem.2.trans hle0
        have := div_nonpos_of_nonpos_of_nonneg hq0 (mul_pos two_pos (sq_pos_of_pos hx_pos)).le
        linarith
      · rw [SN.toReal_negOf]
        have hhi : secIv.hi.toReal = (secIv.hi.mag : ℝ) / S := by
          rw [SN.toReal]; simp [hn]
        have h2x : ((Nat.mul 2 x2Dn : ℕ) : ℝ) / S ≤ 2 * ((xNat : ℝ) / S) ^ 2 := by
          rw [Nat.mul_eq, Nat.cast_mul, mul_div_assoc]; push_cast; linarith
        have h2x_pos : 0 < Nat.mul 2 x2Dn := Nat.mul_pos (by decide) hokD2.2
        have hu := (div_le_div₀ (by linarith [hsec_mem.2, hhi, div_nonneg (Nat.cast_nonneg secIv.hi.mag) S_pos.le] :
            0 ≤ (secIv.hi.mag : ℝ) / S)
          (hsec_mem.2.trans_eq hhi) (div_pos (Nat.cast_pos.mpr h2x_pos) S_pos) h2x).trans (le_nsdivUp _ h2x_pos)
        linarith
    have hsh : (SN.pos (Nat.mul ref.sh S)).toReal = (ref.sh : ℝ) := by
      rw [SN.toReal_pos, Nat.mul_eq, Nat.cast_mul, mul_div_cancel_right₀ _ S_pos.ne']
    unfold expArgLo; rw [SN.toReal_sub, SN.toReal_add, SN.toReal_add, SN.toReal_add, hsh]
    linarith only [ht1, ht2, ht3, ht4]
  have hq_le : (q : ℝ) / S ≤ phi 0 * massS * ((xNat : ℝ) / S *
      Real.exp (qExponent ((ref.d0 : ℝ) / S) B C a.toReal ((xNat : ℝ) / S) - (ref.sh : ℝ))) := by
    have h1 := (nmulDn_le phi0Dn ref.q0Lo).trans
      (mul_le_mul phi0Dn_le hq0Lo (div_nonneg (Nat.cast_nonneg _) S_pos.le) (phi_pos 0).le)
    have h2 := (nmulDn_le _ xNat).trans (mul_le_mul_of_nonneg_right h1 hx_pos.le)
    have h3 := (expSNDn_le expArgLo).trans (Real.exp_le_exp.mpr hexpArg_le)
    have h4 := (nmulDn_le _ _).trans (mul_le_mul h2 h3 (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      (mul_pos (mul_pos (phi_pos 0) hmassS_pos) hx_pos).le)
    exact h4.trans_eq (by ring)
  have hinvX2_mem : invX2.Mem (1 / ((xNat : ℝ) / S) ^ 2) := by
    constructor <;> rw [SN.toReal_pos]
    · have h := nsdivDn_le S hx2Up_pos; rw [div_self S_pos.ne'] at h
      exact h.trans (one_div_le_one_div_of_le (sq_pos_of_pos hx_pos) hx2Up_ge)
    · have h := le_nsdivUp S hokD2.2; rw [div_self S_pos.ne'] at h
      exact (one_div_le_one_div_of_le (div_pos (Nat.cast_pos.mpr hokD2.2) S_pos) hx2Dn_le).trans h
  have hx2Qtr_mem : x2Qtr.Mem (((xNat : ℝ) / S) ^ 2 / 4) := by
    constructor <;> rw [SN.toReal_pos]
    · have h1 : ((Nat.div x2Dn 4 : ℕ) : ℝ) / S ≤ ((x2Dn : ℝ) / S) / 4 := by
        rw [le_div_iff₀ (by norm_num), div_mul_eq_mul_div]
        exact div_le_div_of_nonneg_right (by exact_mod_cast Nat.div_mul_le_self x2Dn 4) S_pos.le
      exact h1.trans (div_le_div_of_nonneg_right hx2Dn_le (by norm_num))
    · exact (div_le_div_of_nonneg_right hx2Up_ge (by norm_num)).trans (le_ndivUp _ (by decide : 0 < 4))
  have hrate_mem : rateIv.Mem (qRate B C a.toReal ((xNat : ℝ) / S)) := by
    unfold qRate; rw [div_eq_mul_one_div (qSecond B C a.toReal)]
    exact IV.mem_sub (IV.mem_sub hx2Qtr_mem ⟨by rw [SN.toReal_one], by rw [SN.toReal_one]⟩)
      (IV.mem_mul hsec_mem hinvX2_mem)
  have hinvX_mem : invX.Mem (1 / ((xNat : ℝ) / S)) := by
    constructor <;> rw [SN.toReal_pos]
    · have h := nsdivDn_le S hx_nat_pos; rwa [div_self S_pos.ne'] at h
    · have h := le_nsdivUp S hx_nat_pos; rwa [div_self S_pos.ne'] at h
  have hslope_mem : slopeIv.Mem (((q : ℝ) / S) * qRate B C a.toReal ((xNat : ℝ) / S) / ((xNat : ℝ) / S)) := by
    rw [mul_div_assoc, div_eq_mul_one_div (qRate B C a.toReal ((xNat : ℝ) / S))]
    exact IV.mem_mul ⟨by rw [SN.toReal_pos], by rw [SN.toReal_pos]⟩ (IV.mem_mul hrate_mem hinvX_mem)
  exact terminal_tangent_of_slopeIv hm_exp href.d0_mem hx_mem hmassS_pos hI0 hI1 hI2
    hsec_hi hq_le hslope_mem hokSlope.1.1 hokSlope.2

theorem line_zero_agrees (M : ℝ) (hM : 0 ≤ M) : Line.agrees ⟨0, 0⟩ M := by
  intro d _; simp only [zero_mul, add_zero]
  have h := Binary.B_nn (Binary.point zero_lt_one 0) hM d
  simpa only [Binary.atomic, sub_zero] using h

theorem line_shift_agrees {L : Line} {M dr : ℝ} (hL : L.agrees M) (hdr : 0 ≤ dr) :
    Line.agrees ⟨L.rate + dr, L.height + 6 * dr⟩ M := by
  intro d hd
  have h1 := hL d hd
  have h2 := mul_le_mul_of_nonneg_left hd.1 hdr
  dsimp only; linarith only [h1, h2]

/-! ### Part 3: Concavity Lift (`Binary.chord`) from Master Knots to All 289 Knots -/

theorem row_lines_of_single {M : ℝ} {v : Prices}
    (h : ∀ j : Fin 205, ∃ L : Line, L.agrees M ∧ L.rate = slope j ∧ v j ≤ L.height) :
    ∀ j : Fin 205, ∃ S₁ S₂ : Line, S₁.agrees M ∧ S₂.agrees M ∧
      ∃ t ∈ Icc (0 : ℝ) 1, slope j = (1 - t) * S₁.rate + t * S₂.rate ∧
        v j ≤ (1 - t) * S₁.height + t * S₂.height := by
  intro j; obtain ⟨L, hA, hR, hH⟩ := h j
  exact ⟨L, L, hA, hA, 0, ⟨le_rfl, zero_le_one⟩, by linarith, by linarith⟩

theorem line_convex_comb {M : ℝ} {S₁ S₂ : Line} {t : ℝ}
    (h1 : S₁.agrees M) (h2 : S₂.agrees M) (ht : t ∈ Icc (0 : ℝ) 1) :
    Line.agrees ⟨(1 - t) * S₁.rate + t * S₂.rate, (1 - t) * S₁.height + t * S₂.height⟩ M := by
  intro d hd
  have a := mul_le_mul_of_nonneg_left (h1 d hd) (sub_nonneg.mpr ht.2)
  have b := mul_le_mul_of_nonneg_left (h2 d hd) ht.1
  dsimp only; linarith only [a, b]

theorem row_lines_chord {M0 M1 t : ℝ} {v0 v1 : Prices}
    (hM0 : 0 ≤ M0) (hM1 : 0 ≤ M1) (ht : t ∈ Icc (0 : ℝ) 1)
    (h0 : ∀ j : Fin 205, ∃ S₁ S₂ : Line, S₁.agrees M0 ∧ S₂.agrees M0 ∧
      ∃ s ∈ Icc (0 : ℝ) 1, slope j = (1 - s) * S₁.rate + s * S₂.rate ∧
        v0 j ≤ (1 - s) * S₁.height + s * S₂.height)
    (h1 : ∀ j : Fin 205, ∃ S₁ S₂ : Line, S₁.agrees M1 ∧ S₂.agrees M1 ∧
      ∃ s ∈ Icc (0 : ℝ) 1, slope j = (1 - s) * S₁.rate + s * S₂.rate ∧
        v1 j ≤ (1 - s) * S₁.height + s * S₂.height) :
    ∀ j : Fin 205, ∃ S₁ S₂ : Line,
      S₁.agrees ((1 - t) * M0 + t * M1) ∧ S₂.agrees ((1 - t) * M0 + t * M1) ∧
      ∃ s ∈ Icc (0 : ℝ) 1, slope j = (1 - s) * S₁.rate + s * S₂.rate ∧
        (1 - t) * v0 j + t * v1 j ≤ (1 - s) * S₁.height + s * S₂.height := by
  apply row_lines_of_single
  intro j
  obtain ⟨A0, B0, hA0, hB0, s0, hs0, hr0, hv0⟩ := h0 j
  obtain ⟨A1, B1, hA1, hB1, s1, hs1, hr1, hv1⟩ := h1 j
  set L0 : Line := ⟨(1 - s0) * A0.rate + s0 * B0.rate, (1 - s0) * A0.height + s0 * B0.height⟩
  set L1 : Line := ⟨(1 - s1) * A1.rate + s1 * B1.rate, (1 - s1) * A1.height + s1 * B1.height⟩
  have hL0 := line_convex_comb hA0 hB0 hs0
  have hL1 := line_convex_comb hA1 hB1 hs1
  refine ⟨⟨slope j, (1 - t) * L0.height + t * L1.height⟩, ?_, rfl, ?_⟩
  · intro d hd
    have c0 := hL0 d hd; have c1 := hL1 d hd
    have hch := Binary.chord (Binary.point zero_lt_one 0) hM0 hM1 d (sub_nonneg.mpr ht.2) ht.1 (by ring)
    simp only [Binary.atomic, sub_zero] at hch
    dsimp only [L0, L1] at c0 c1 ⊢
    rw [← hr0] at c0; rw [← hr1] at c1
    linarith only [hch, mul_le_mul_of_nonneg_left c0 (sub_nonneg.mpr ht.2),
      mul_le_mul_of_nonneg_left c1 ht.1]
  · linarith only [mul_le_mul_of_nonneg_left hv0 (sub_nonneg.mpr ht.2),
      mul_le_mul_of_nonneg_left hv1 ht.1]

theorem row_far_chord {t : ℝ} {v0 v1 : Prices} (ht : t ∈ Icc (0 : ℝ) 1)
    (h0 : ∀ j, v0 j ≤ 9.5 * slope j) (h1 : ∀ j, v1 j ≤ 9.5 * slope j) :
    ∀ j, (1 - t) * v0 j + t * v1 j ≤ 9.5 * slope j := fun j => by
  linarith only [mul_le_mul_of_nonneg_left (h0 j) (sub_nonneg.mpr ht.2),
    mul_le_mul_of_nonneg_left (h1 j) ht.1]

/-- Pure-`Nat` verifier for one master knot's `Row.lines` and `Row.far`.
Each line in `specs` is `(refIdx, xNat, a)` where `refIdx = 0` means the zero line `(0, 0)`,
`refIdx = idx + 1` means `evalTerminalLine` from `refs[idx]`, and `shiftFlag` allows shifting
rate up to `204/512` via `line_shift_agrees`. -/
structure LineSpec where
  kind : ℕ     -- 0 = zero line; 1 = evalTerminalLine; 2 = shifted evalTerminalLine to 204/512
  refIdx : ℕ
  xNat : ℕ
  a : SN
  deriving DecidableEq

def evalLineSpec (knotDn : ℕ) (refs : Array TRefSpec) (ls : LineSpec) : Bool × ℕ × ℕ :=
  if ls.kind == 0 then (true, 0, 0)
  else
    let r := refs.getD ls.refIdx ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
    let res := evalTerminalLine knotDn r ls.xNat ls.a
    if ls.kind == 1 then res
    else
      let topSlope := Nat.div (Nat.mul 204 S) 512
      let okSh := res.1 && Nat.ble res.2.1 topSlope
      let dr := Nat.sub topSlope res.2.1
      (okSh, topSlope, Nat.add res.2.2 (Nat.mul 6 dr))

theorem evalLineSpec_sound {M : ℝ} {knotDn : ℕ} {refs : Array TRefSpec} {ls : LineSpec}
    (hM0 : 0 ≤ M) (hM : (knotDn : ℝ) / S ≤ M)
    (hrefs : ∀ k, k < refs.size → (refs.getD k ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid)
    (hidx : ls.kind = 0 ∨ ls.refIdx < refs.size)
    (hok : (evalLineSpec knotDn refs ls).1 = true) :
    Line.agrees ⟨((evalLineSpec knotDn refs ls).2.1 : ℝ) / S,
                 ((evalLineSpec knotDn refs ls).2.2 : ℝ) / S⟩ M := by
  unfold evalLineSpec at hok ⊢
  split_ifs at hok ⊢ with h0 h1
  · simpa only [Nat.cast_zero, zero_div] using line_zero_agrees M hM0
  · have hlt : ls.refIdx < refs.size := hidx.elim (fun hc => by simp [hc] at h0) id
    exact evalTerminalLine_sound (hrefs ls.refIdx hlt) hM hok
  · have hlt : ls.refIdx < refs.size := hidx.elim (fun hc => by simp [hc] at h0) id
    dsimp only at hok ⊢
    simp only [Bool.and_eq_true, Nat.ble_eq] at hok
    have hbase := evalTerminalLine_sound (hrefs ls.refIdx hlt) hM hok.1
    set topS := Nat.div (Nat.mul 204 S) 512
    set pR := (evalTerminalLine knotDn (refs.getD ls.refIdx _) ls.xNat ls.a).2.1
    set kR := (evalTerminalLine knotDn (refs.getD ls.refIdx _) ls.xNat ls.a).2.2
    have hdr_nn : (0 : ℝ) ≤ ((Nat.sub topS pR : ℕ) : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
    have hsh := line_shift_agrees hbase hdr_nn
    have hr_eq : (pR : ℝ) / S + ((Nat.sub topS pR : ℕ) : ℝ) / S = (topS : ℝ) / S := by
      change (pR : ℝ) / S + ((topS - pR : ℕ) : ℝ) / S = _; rw [Nat.cast_sub hok.2, sub_div]; ring
    have hh_eq : (kR : ℝ) / S + 6 * (((Nat.sub topS pR : ℕ) : ℝ) / S) =
        ((Nat.add kR (Nat.mul 6 (Nat.sub topS pR)) : ℕ) : ℝ) / S := by
      rw [Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul, add_div, mul_div_assoc]; norm_num
    rw [hr_eq, hh_eq] at hsh
    exact hsh

def checkMasterSlope (knotDn : ℕ) (refs : Array TRefSpec) (row : Array ℕ)
    (specs : Array LineSpec) (pair : ℕ × ℕ) (j : ℕ) : Bool :=
  let sj := Nat.div (Nat.mul j S) 512
  let vj := row.getD j 0
  let okFar := Nat.ble vj (Nat.div (Nat.mul 19 sj) 2)
  let ls1 := specs.getD pair.1 ⟨0, 0, 0, SN.zero⟩
  let ls2 := specs.getD pair.2 ⟨0, 0, 0, SN.zero⟩
  let okIdx := (ls1.kind == 0 || Nat.blt ls1.refIdx refs.size) &&
               (ls2.kind == 0 || Nat.blt ls2.refIdx refs.size)
  let e1 := evalLineSpec knotDn refs ls1
  let e2 := evalLineSpec knotDn refs ls2
  let r1 := e1.2.1; let h1 := e1.2.2
  let r2 := e2.2.1; let h2 := e2.2.2
  let okBr := if r1 == r2 then (r1 == sj && Nat.ble vj h1)
              else (Nat.ble r1 sj && Nat.ble sj r2 &&
                    Nat.ble (Nat.mul vj (Nat.sub r2 r1))
                            (Nat.add (Nat.mul h1 (Nat.sub r2 sj)) (Nat.mul h2 (Nat.sub sj r1))))
  okFar && okIdx && e1.1 && e2.1 && okBr

def checkMasterRowAux (knotDn : ℕ) (refs : Array TRefSpec) (row : Array ℕ)
    (specs : Array LineSpec) (pairs : Array (ℕ × ℕ)) : ℕ → Bool
  | 0 => true
  | j + 1 =>
    let ok := checkMasterSlope knotDn refs row specs (pairs.getD j (0, 0)) j
    if ok then checkMasterRowAux knotDn refs row specs pairs j else false

theorem checkMasterRow_sound {M : ℝ} {knotDn : ℕ} {refs : Array TRefSpec} {row : Array ℕ}
    {specs : Array LineSpec} {pairs : Array (ℕ × ℕ)}
    (hM0 : 0 ≤ M) (hM : (knotDn : ℝ) / S ≤ M)
    (hrefs : ∀ k, k < refs.size → (refs.getD k ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid)
    (hchk : checkMasterRowAux knotDn refs row specs pairs 205 = true) :
    let v : Prices := fun j => (row.getD j.val 0 : ℝ) / S
    (∀ j : Fin 205, ∃ S₁ S₂ : Line, S₁.agrees M ∧ S₂.agrees M ∧
      ∃ t ∈ Icc (0 : ℝ) 1, slope j = (1 - t) * S₁.rate + t * S₂.rate ∧
        v j ≤ (1 - t) * S₁.height + t * S₂.height) ∧
    (∀ j : Fin 205, v j ≤ 9.5 * slope j) := by
  have helim : ∀ n, checkMasterRowAux knotDn refs row specs pairs n = true →
      ∀ j < n, checkMasterSlope knotDn refs row specs (pairs.getD j (0, 0)) j = true := by
    intro n; induction n with
    | zero => intro _ j hj; omega
    | succ n ih =>
      intro h j hj; simp only [checkMasterRowAux] at h; split_ifs at h with hc
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
      · exact ih h j hlt
      · exact hc
  have hS512 : ∀ j : Fin 205, ((Nat.div (Nat.mul j.val S) 512 : ℕ) : ℝ) / S = TerminalGrid.slope j := by
    intro j; unfold TerminalGrid.slope
    have hdiv : Nat.div (Nat.mul j.val S) 512 * 512 = Nat.mul j.val S := by
      have : S = 512 * 34359738368 := by decide
      change (j.val * S) / 512 * 512 = j.val * S
      rw [this, ← Nat.mul_assoc, Nat.mul_comm j.val 512, Nat.mul_assoc,
          Nat.mul_div_cancel_left _ (by decide : 0 < 512)]; ring
    have hcast : ((Nat.div (Nat.mul j.val S) 512 : ℕ) : ℝ) * 512 = (j.val : ℝ) * S := by
      exact_mod_cast hdiv
    have hS : (S : ℝ) ≠ 0 := S_pos.ne'
    field_simp; linarith
  have h19 : ∀ j : Fin 205, ((Nat.div (Nat.mul 19 (Nat.div (Nat.mul j.val S) 512)) 2 : ℕ) : ℝ) / S ≤ 9.5 * TerminalGrid.slope j := by
    intro j
    have hle : ((Nat.div (Nat.mul 19 (Nat.div (Nat.mul j.val S) 512)) 2 : ℕ) : ℝ) * 2 ≤
        19 * ((Nat.div (Nat.mul j.val S) 512 : ℕ) : ℝ) := by
      exact_mod_cast Nat.div_mul_le_self (Nat.mul 19 (Nat.div (Nat.mul j.val S) 512)) 2
    rw [← hS512 j]
    have hdiv := div_le_div_of_nonneg_right hle S_pos.le
    rw [mul_div_right_comm, mul_div_assoc] at hdiv
    linarith only [hdiv]
  intro v; constructor
  · intro j
    have hj := helim 205 hchk j.val j.isLt
    unfold checkMasterSlope at hj; dsimp only at hj
    have hc1 := Bool.and_eq_true _ _ |>.mp hj
    have hc2 := Bool.and_eq_true _ _ |>.mp hc1.1
    have hc3 := Bool.and_eq_true _ _ |>.mp hc2.1
    have hc4 := Bool.and_eq_true _ _ |>.mp hc3.1
    have hokIdx := hc4.2; have he1 := hc3.2; have he2 := hc2.2; have hokBr := hc1.2
    simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, Nat.blt_eq] at hokIdx
    set ls1 := specs.getD (pairs.getD j.val (0, 0)).1 ⟨0, 0, 0, SN.zero⟩
    set ls2 := specs.getD (pairs.getD j.val (0, 0)).2 ⟨0, 0, 0, SN.zero⟩
    have hA1 := evalLineSpec_sound hM0 hM hrefs hokIdx.1 he1
    have hA2 := evalLineSpec_sound hM0 hM hrefs hokIdx.2 he2
    set e1 := evalLineSpec knotDn refs ls1; set e2 := evalLineSpec knotDn refs ls2
    refine ⟨⟨(e1.2.1 : ℝ) / S, (e1.2.2 : ℝ) / S⟩, ⟨(e2.2.1 : ℝ) / S, (e2.2.2 : ℝ) / S⟩, hA1, hA2, ?_⟩
    split_ifs at hokBr with heq
    · simp only [Bool.and_eq_true, beq_iff_eq, Nat.ble_eq] at hokBr
      refine ⟨0, ⟨le_rfl, zero_le_one⟩, ?_, ?_⟩
      · dsimp only; rw [← hS512 j, ← hokBr.1]; ring
      · dsimp only; unfold v; linarith [div_le_div_of_nonneg_right (by exact_mod_cast hokBr.2 : (row.getD j.val 0 : ℝ) ≤ e1.2.2) S_pos.le]
    · simp only [Bool.and_eq_true, Nat.ble_eq] at hokBr
      obtain ⟨⟨hr1, hr2⟩, hmul⟩ := hokBr
      have hne : e1.2.1 ≠ e2.2.1 := by intro h; exact heq (beq_iff_eq.mpr h)
      have hlt : e1.2.1 < e2.2.1 := lt_of_le_of_ne (hr1.trans hr2) hne
      set sj := Nat.div (Nat.mul j.val S) 512
      set den : ℝ := ((e2.2.1 - e1.2.1 : ℕ) : ℝ)
      have hden_pos : 0 < den := Nat.cast_pos.mpr (Nat.sub_pos_of_lt hlt)
      set t : ℝ := ((sj - e1.2.1 : ℕ) : ℝ) / den
      have hden_eq : den = (e2.2.1 : ℝ) - (e1.2.1 : ℝ) := by
        unfold den; rw [Nat.cast_sub (hr1.trans hr2)]
      have h1mt : 1 - t = ((e2.2.1 - sj : ℕ) : ℝ) / den := by
        unfold t; rw [one_sub_div hden_pos.ne', hden_eq, Nat.cast_sub hr1, Nat.cast_sub hr2]; ring
      refine ⟨t, ⟨div_nonneg (Nat.cast_nonneg _) hden_pos.le,
        (div_le_one hden_pos).mpr (Nat.cast_le.mpr (Nat.sub_le_sub_right hr2 e1.2.1))⟩, ?_, ?_⟩
      · dsimp only; rw [← hS512 j, h1mt]; unfold t
        rw [Nat.cast_sub hr1, Nat.cast_sub hr2]
        have hdp : den ≠ 0 := hden_pos.ne'
        field_simp [hdp]; rw [hden_eq]; ring
      · dsimp only; unfold v; rw [h1mt]; unfold t
        have hcast : (row.getD j.val 0 : ℝ) * den ≤
            (e1.2.2 : ℝ) * ((e2.2.1 - sj : ℕ) : ℝ) + (e2.2.2 : ℝ) * ((sj - e1.2.1 : ℕ) : ℝ) := by
          unfold den; exact_mod_cast hmul
        have hdiv := div_le_div_of_nonneg_right (div_le_div_of_nonneg_right hcast hden_pos.le) S_pos.le
        rw [mul_div_cancel_right₀ _ hden_pos.ne'] at hdiv
        exact hdiv.trans_eq (by field_simp [hden_pos.ne', S_pos.ne'])
  · intro j
    have hj := helim 205 hchk j.val j.isLt
    unfold checkMasterSlope at hj; dsimp only at hj
    have hc1 := Bool.and_eq_true _ _ |>.mp hj
    have hc2 := Bool.and_eq_true _ _ |>.mp hc1.1
    have hc3 := Bool.and_eq_true _ _ |>.mp hc2.1
    have hc4 := Bool.and_eq_true _ _ |>.mp hc3.1
    have hfar := Nat.ble_eq.mp hc4.1
    exact (div_le_div_of_nonneg_right (by exact_mod_cast hfar) S_pos.le).trans (h19 j)

/-! ### Part 4: `rows.close.r` Checker (16 Bins on `[43/8, 6]` via `qLowerSmall14`) -/

def checkCloseBin (lnMLo : ℕ) (rowUp : Array ℕ) (bIdx : ℕ) : Bool :=
  -- Bin bIdx ∈ [0, 16) covers d ∈ [43/8 + 5*bIdx/128, 43/8 + 5*(bIdx+1)/128]
  let dLo := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 5 bIdx)) S) 128
  let dHi := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 5 (Nat.add bIdx 1))) S) 128
  let c362Up := 288169083842 -- ≥ 0.362^2 / 8 * S
  let okLn := Nat.ble c362Up lnMLo && Nat.blt 0 dHi
  let thUp := Nat.sub (ndivUp dHi 2) (nsdivDn (Nat.sub lnMLo c362Up) dHi)
  let qDn := qLowerSmall14 thUp
  let dw := Nat.sub dLo 6368371348079 -- ≥ 0.362 * S
  let shortDn := nmulDn (nmulDn dw dw) qDn
  let rec loop : ℕ → Bool
    | 0 => true
    | j + 1 =>
      let sj := Nat.div (Nat.mul j S) 512
      if Nat.ble (rowUp.getD j 0) (Nat.add shortDn (nmulDn sj dLo)) then loop j else false
  okLn && loop 205

def checkCloseRow (knotDn lnMLo : ℕ) (rowUp : Array ℕ) : Bool :=
  let l8 := ndivUp lnMLo 8
  let okExp := Nat.blt 0 (expNegDn l8) && Nat.ble (pow8Up (expPosUp l8)) knotDn
  let rec bins : ℕ → Bool
    | 0 => true
    | b + 1 => if checkCloseBin lnMLo rowUp b then bins b else false
  okExp && bins 16

theorem checkCloseRow_sound {M : ℝ} {v : Prices} {knotDn lnMLo : ℕ} {rowUp : Array ℕ}
    (hM : (knotDn : ℝ) / S ≤ M)
    (hv : ∀ j : Fin 205, v j ≤ (rowUp.getD j.val 0 : ℝ) / S)
    (hchk : checkCloseRow knotDn lnMLo rowUp = true) :
    ∀ d ∈ Icc (43 / 8 : ℝ) 6, ∀ j : Fin 205, v j ≤ Binary.short 0.362 M d + slope j * d := by
  unfold checkCloseRow at hchk; dsimp only at hchk
  have h1 := Bool.and_eq_true _ _ |>.mp hchk
  have hExp := h1.1; simp only [Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq] at hExp
  have hposM : 0 < M := by
    have hpos8 : 0 < (pow8Up (expPosUp (ndivUp lnMLo 8)) : ℝ) / S :=
      lt_of_lt_of_le (Real.exp_pos _) (by
        have he := (Real.exp_le_exp.mpr (le_ndivUp lnMLo (by decide : 0 < 8))).trans (le_expPosUp _ hExp.1)
        have hpow : Real.exp ((lnMLo : ℝ) / S) = Real.exp (((lnMLo : ℝ) / S) / 8) ^ 8 := by
          rw [← Real.exp_nat_mul]; congr 1; ring
        rw [hpow]; exact le_pow8Up (Real.exp_pos _).le he)
    exact hpos8.trans_le ((div_le_div_of_nonneg_right (by exact_mod_cast hExp.2) S_pos.le).trans hM)
  have hlnM_le : (lnMLo : ℝ) / S ≤ Real.log M := by
    rw [Real.le_log_iff_exp_le hposM]
    have he := (Real.exp_le_exp.mpr (le_ndivUp lnMLo (by decide : 0 < 8))).trans (le_expPosUp _ hExp.1)
    have hpow : Real.exp ((lnMLo : ℝ) / S) = Real.exp (((lnMLo : ℝ) / S) / 8) ^ 8 := by
      rw [← Real.exp_nat_mul]; congr 1; ring
    rw [hpow]
    exact ((le_pow8Up (Real.exp_pos _).le he).trans
      (div_le_div_of_nonneg_right (by exact_mod_cast hExp.2) S_pos.le)).trans hM
  have hbins : ∀ b < 16, checkCloseBin lnMLo rowUp b = true := by
    have aux : ∀ n, checkCloseRow.bins lnMLo rowUp n = true → ∀ b < n, checkCloseBin lnMLo rowUp b = true := by
      intro n; induction n with
      | zero => intro _ b hb; omega
      | succ n ih =>
        intro h b hb; simp only [checkCloseRow.bins] at h; split_ifs at h with hc
        rcases Nat.lt_succ_iff_lt_or_eq.mp hb with hlt | rfl
        · exact ih h b hlt
        · exact hc
    exact aux 16 h1.2
  intro d hd j
  -- Pick bin b ∈ [0, 16) containing d ∈ [43/8, 6]:
  have hb_ex : ∃ b : ℕ, b < 16 ∧ (688 + 5 * (b : ℝ)) / 128 ≤ d ∧ d ≤ (688 + 5 * ((b + 1 : ℕ) : ℝ)) / 128 := by
    rcases eq_or_lt_of_le hd.2 with rfl | hlt
    · exact ⟨15, by decide, by norm_num, by norm_num⟩
    · set t := (d - 43 / 8) * (128 / 5)
      have ht0 : 0 ≤ t := by unfold t; linarith [hd.1]
      have ht16 : t < 16 := by unfold t; linarith
      refine ⟨⌊t⌋₊, (Nat.floor_lt ht0).mpr ht16, ?_, ?_⟩
      · have := Nat.floor_le ht0; unfold t at this; linarith
      · have := Nat.lt_floor_add_one t; unfold t at this; push_cast; linarith
  obtain ⟨b, hb_lt, hd_lo, hd_hi⟩ := hb_ex
  have hb := hbins b hb_lt
  unfold checkCloseBin at hb; dsimp only at hb
  have hb1 := Bool.and_eq_true _ _ |>.mp hb
  have hokLn := hb1.1; simp only [Bool.and_eq_true, Nat.ble_eq, Nat.blt_eq] at hokLn
  set dLo := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 5 b)) S) 128
  set dHi := Nat.div (Nat.mul (Nat.add 688 (Nat.mul 5 (Nat.add b 1))) S) 128
  have hS128 : ∀ m : ℕ, ((Nat.div (Nat.mul m S) 128 : ℕ) : ℝ) / S = (m : ℝ) / 128 := by
    intro m
    have hdiv : Nat.div (Nat.mul m S) 128 * 128 = Nat.mul m S := by
      have : S = 128 * 137438953472 := by decide
      change (m * S) / 128 * 128 = m * S
      rw [this, ← Nat.mul_assoc, Nat.mul_comm m 128, Nat.mul_assoc,
          Nat.mul_div_cancel_left _ (by decide : 0 < 128)]; ring
    have hcast : ((Nat.div (Nat.mul m S) 128 : ℕ) : ℝ) * 128 = (m : ℝ) * S := by exact_mod_cast hdiv
    have hS : (S : ℝ) ≠ 0 := S_pos.ne'
    field_simp; linarith
  have hdLo_le : (dLo : ℝ) / S ≤ d := by
    unfold dLo; rw [hS128]; simp only [Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul]; push_cast; exact hd_lo
  have hdHi_ge : d ≤ (dHi : ℝ) / S := by
    unfold dHi; rw [hS128]; simp only [Nat.add_eq, Nat.mul_eq, Nat.cast_add, Nat.cast_mul]
    exact hd_hi.trans_eq (by push_cast; ring)
  have hc362 : (0.362 : ℝ) ^ 2 / 8 ≤ (288169083842 : ℝ) / S := by unfold S; norm_num
  have hth_le : Binary.threshold 0.362 M d ≤
      ((Nat.sub (ndivUp dHi 2) (nsdivDn (Nat.sub lnMLo 288169083842) dHi) : ℕ) : ℝ) / S := by
    unfold Binary.threshold
    have hhalf : d / 2 ≤ (ndivUp dHi 2 : ℝ) / S :=
      (div_le_div_of_nonneg_right hdHi_ge (by norm_num)).trans (le_ndivUp dHi (by decide : 0 < 2))
    have hnum : ((Nat.sub lnMLo 288169083842 : ℕ) : ℝ) / S ≤ Real.log M - 0.362 ^ 2 / 8 := by
      change ((lnMLo - 288169083842 : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hokLn.1, sub_div]; linarith
    have hfrac : (nsdivDn (Nat.sub lnMLo 288169083842) dHi : ℝ) / S ≤ (Real.log M - 0.362 ^ 2 / 8) / d :=
      (nsdivDn_le _ hokLn.2).trans (div_le_div₀ ((div_nonneg (Nat.cast_nonneg _) S_pos.le).trans hnum)
        hnum (by linarith [hd.1]) hdHi_ge)
    by_cases hsub : nsdivDn (Nat.sub lnMLo 288169083842) dHi ≤ ndivUp dHi 2
    · change _ ≤ ((ndivUp dHi 2 - nsdivDn (Nat.sub lnMLo 288169083842) dHi : ℕ) : ℝ) / S
      rw [Nat.cast_sub hsub, sub_div, sub_div]; rw [sub_div] at hfrac; linarith only [hhalf, hfrac]
    · change _ ≤ ((ndivUp dHi 2 - nsdivDn (Nat.sub lnMLo 288169083842) dHi : ℕ) : ℝ) / S
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hsub), Nat.cast_zero, zero_div]
      have hgt : (ndivUp dHi 2 : ℝ) / S < (nsdivDn (Nat.sub lnMLo 288169083842) dHi : ℝ) / S :=
        div_lt_div_of_pos_right (by exact_mod_cast lt_of_not_ge hsub) S_pos
      linarith
  have hqDn : (qLowerSmall14 (Nat.sub (ndivUp dHi 2) (nsdivDn (Nat.sub lnMLo 288169083842) dHi)) : ℝ) / S ≤
      noise.real (Ioi (Binary.threshold 0.362 M d)) := by
    rw [noise_Ioi]
    exact (qLowerSmall14_le _).trans (by rw [← noise_Ioi, ← noise_Ioi]; exact measureReal_mono (Ioi_subset_Ioi hth_le))
  have hdw : ((Nat.sub dLo 6368371348079 : ℕ) : ℝ) / S ≤ d - 0.362 := by
    have h362 : (0.362 : ℝ) ≤ (6368371348079 : ℝ) / S := by unfold S; norm_num
    by_cases hs : 6368371348079 ≤ dLo
    · change ((dLo - 6368371348079 : ℕ) : ℝ) / S ≤ _; rw [Nat.cast_sub hs, sub_div]; linarith
    · change ((dLo - 6368371348079 : ℕ) : ℝ) / S ≤ _
      rw [Nat.sub_eq_zero_of_le (le_of_not_ge hs), Nat.cast_zero, zero_div]; linarith [hd.1]
  set dw := Nat.sub dLo 6368371348079
  set shortDn := nmulDn (nmulDn dw dw) (qLowerSmall14 (Nat.sub (ndivUp dHi 2) (nsdivDn (Nat.sub lnMLo 288169083842) dHi)))
  have hsh : (shortDn : ℝ) / S ≤ Binary.short 0.362 M d := by
    unfold Binary.short shortDn
    have hsq : (nmulDn dw dw : ℝ) / S ≤ (d - 0.362) ^ 2 := by
      rw [sq]; exact (nmulDn_le dw dw).trans
        (mul_le_mul hdw hdw (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by linarith [hd.1]))
    exact (nmulDn_le _ _).trans (mul_le_mul hsq hqDn (div_nonneg (Nat.cast_nonneg _) S_pos.le) (sq_nonneg _))
  have hloop : ∀ n, checkCloseBin.loop rowUp dLo shortDn n = true →
      ∀ k < n, rowUp.getD k 0 ≤ Nat.add shortDn (nmulDn (Nat.div (Nat.mul k S) 512) dLo) := by
    intro n; induction n with
    | zero => intro _ k hk; omega
    | succ n ih =>
      intro h k hk; simp only [checkCloseBin.loop] at h; split_ifs at h with hc
      rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
      · exact ih h k hlt
      · exact Nat.ble_eq.mp hc
  have hj := hloop 205 hb1.2 j.val j.isLt
  have hS512 : ((Nat.div (Nat.mul j.val S) 512 : ℕ) : ℝ) / S = TerminalGrid.slope j := by
    unfold TerminalGrid.slope
    have hdiv : Nat.div (Nat.mul j.val S) 512 * 512 = Nat.mul j.val S := by
      have : S = 512 * 34359738368 := by decide
      change (j.val * S) / 512 * 512 = j.val * S
      rw [this, ← Nat.mul_assoc, Nat.mul_comm j.val 512, Nat.mul_assoc,
          Nat.mul_div_cancel_left _ (by decide : 0 < 512)]; ring
    have hcast : ((Nat.div (Nat.mul j.val S) 512 : ℕ) : ℝ) * 512 = (j.val : ℝ) * S := by exact_mod_cast hdiv
    have hS : (S : ℝ) ≠ 0 := S_pos.ne'
    field_simp; linarith
  have hterm : (nmulDn (Nat.div (Nat.mul j.val S) 512) dLo : ℝ) / S ≤ TerminalGrid.slope j * d := by
    rw [← hS512]
    exact (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_left hdLo_le (div_nonneg (Nat.cast_nonneg _) S_pos.le))
  have hadd : (rowUp.getD j.val 0 : ℝ) / S ≤ (shortDn : ℝ) / S + (nmulDn (Nat.div (Nat.mul j.val S) 512) dLo : ℝ) / S := by
    have hleR : (rowUp.getD j.val 0 : ℝ) ≤ ((Nat.add shortDn (nmulDn (Nat.div (Nat.mul j.val S) 512) dLo) : ℕ) : ℝ) :=
      Nat.cast_le.mpr hj
    have h := div_le_div_of_nonneg_right hleR S_pos.le
    rwa [Nat.add_eq, Nat.cast_add, add_div] at h
  exact (hv j).trans (hadd.trans (add_le_add hsh hterm))

/-! ### Part 5: Shared Fixed Grid (`h = 1/64`), Concave Endpoint Lemma, & `TerminalGrid.Check` -/

/-- Entry `(sDn, sUp, fDn, fUp)` at grid point `Z_k = (1906 + k) / 64` in `exp(20)` units. -/
structure GridPt where
  sDn : ℕ
  sUp : ℕ
  fDn : ℕ
  fUp : ℕ
  deriving DecidableEq

def gridCoord (k : ℕ) : ℕ := Nat.mul (Nat.add 1906 k) (Nat.div S 64)

def evalGridPt (k : ℕ) : GridPt :=
  let x := gridCoord k
  ⟨survScaledDn 20 x, survScaledUp 20 x, pdfScaledDn 20 x, pdfScaledUp 20 x⟩

def checkGridRange (lo : ℕ) : ℕ → Bool
  | 0 => true
  | n + 1 => if termNormOk (gridCoord (Nat.add lo n)) then checkGridRange lo n else false

theorem checkGridRange_sound {lo n : ℕ} (h : checkGridRange lo n = true) :
    ∀ k, lo ≤ k → k < lo + n →
      let z : ℝ := ((1906 + k : ℕ) : ℝ) / 64
      ((evalGridPt k).sDn : ℝ) / S ≤ Real.exp 20 * survival z ∧
      Real.exp 20 * survival z ≤ ((evalGridPt k).sUp : ℝ) / S ∧
      ((evalGridPt k).fDn : ℝ) / S ≤ Real.exp 20 * sourcePDF z ∧
      Real.exp 20 * sourcePDF z ≤ ((evalGridPt k).fUp : ℝ) / S := by
  have helim : ∀ m, checkGridRange lo m = true → ∀ k, lo ≤ k → k < lo + m → termNormOk (gridCoord k) = true := by
    intro m; induction m with
    | zero => intro _ k h1 h2; omega
    | succ m ih =>
      intro hm k h1 h2; simp only [checkGridRange] at hm; split_ifs at hm with hc
      rcases Nat.lt_succ_iff_lt_or_eq.mp (show k < (lo + m) + 1 by omega) with hlt | rfl
      · exact ih hm k h1 hlt
      · exact hc
  intro k h1 h2
  have hok := termNormOk_sound (gridCoord k) (helim n h k h1 h2)
  have hz : (gridCoord k : ℝ) / S = ((1906 + k : ℕ) : ℝ) / 64 := by
    unfold gridCoord
    have h64 : ((Nat.div S 64 : ℕ) : ℝ) / S = 1 / 64 := by
      have hd : Nat.div S 64 = 274877906944 := by decide
      rw [hd]; unfold S; norm_num
    rw [Nat.mul_eq, Nat.add_eq, Nat.cast_mul, mul_div_assoc, h64]; ring
  rw [hz] at hok; exact hok

private theorem source_setIntegral_Ioc {a b : ℝ} {f : ℝ → ℝ} (hab : a ≤ b) :
    ∫ x in Ioc a b, f x ∂source = ∫ x in a..b, f x * sourcePDF x := by
  rw [← integral_indicator measurableSet_Ioc, source,
    integral_gaussianReal_eq_integral_smul (by norm_num : (25 : ℝ≥0) ≠ 0),
    intervalIntegral.integral_of_le hab, ← integral_indicator measurableSet_Ioc]
  congr 1; ext x; unfold sourcePDF
  by_cases hx : x ∈ Ioc a b <;> simp [hx, smul_eq_mul, mul_comm]

private theorem source_real_Ioc {a b : ℝ} (hab : a ≤ b) :
    source.real (Ioc a b) = survival a - survival b := by
  have h1 : source.real (Ioc a b) = ∫ _ in Ioc a b, (1 : ℝ) ∂source := by
    rw [setIntegral_const, smul_eq_mul, mul_one]
  rw [h1, source_setIntegral_Ioc hab]
  simp only [one_mul]
  have hprim := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := Shape.F) (f' := sourcePDF)
    (fun x _ => Cal.F_deriv x)
    (sourcePDF_cont.intervalIntegrable a b)
  rw [hprim, Cal.F_tail, Cal.F_tail]; ring

theorem cell_integrableOn_Ioi (C : Cell) (R : ℝ) : IntegrableOn C.price (Ioi R) source := by
  have hi := C.integrable R
  unfold Excess.law at hi
  have hpos : (0 : ℝ≥0∞) < source (Ioi R) := by
    by_contra h0; push_neg at h0
    have heq0 : source (Ioi R) = 0 := le_antisymm h0 (zero_le _)
    have hs0 : survival R = 0 := by unfold survival; rw [measureReal_def, heq0]; simp
    have hsp : 0 < survival R := Anchor.source_Ioi R
    linarith only [hs0, hsp]
  have hne : source (Ioi R) ≠ ⊤ := measure_ne_top source _
  exact (integrable_smul_measure (c := (source (Ioi R))⁻¹)
    (ENNReal.inv_ne_zero.mpr hne) (ENNReal.inv_ne_top.mpr hpos.ne')).mp hi

/-- Integral of `C.line j x` over `Ioc a b` lower-bounds `∫ x in Ioc a b, C.price x ∂source`. -/
theorem nominal_bin_le (C : Cell) (j : Fin 205) {a b : ℝ} (hab : a ≤ b) :
    (C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4) * (survival a - survival b) -
    TerminalGrid.slope j * (25 * (sourcePDF a - sourcePDF b)) ≤
    ∫ x in Ioc a b, C.price x ∂source := by
  have hint_p : IntegrableOn C.price (Ioc a b) source :=
    (cell_integrableOn_Ioi C a).mono_set Ioc_subset_Ioi_self
  have hline_le : ∀ x, C.line j x ≤ C.price x := fun x =>
    Finset.le_sup' (fun k => C.line k x) (Finset.mem_univ j)
  have h1 : ∫ _ in Ioc a b, (1 : ℝ) ∂source = survival a - survival b := by
    rw [setIntegral_const, smul_eq_mul, mul_one]; exact source_real_Ioc hab
  have h2 : ∫ x in Ioc a b, x ∂source = 25 * (sourcePDF a - sourcePDF b) := by
    rw [source_setIntegral_Ioc hab]
    have hprim := intervalIntegral.integral_eq_sub_of_hasDerivAt
      (f := Cal.L) (f' := fun x => x * sourcePDF x)
      (fun x _ => Cal.L_deriv x)
      ((by fun_prop : Continuous fun x => x * sourcePDF x).intervalIntegrable a b)
    unfold Cal.L at hprim; linarith only [hprim]
  have hint1 : IntegrableOn (fun _ : ℝ => (1 : ℝ)) (Ioc a b) source := integrableOn_const
  have hintx : IntegrableOn (fun x : ℝ => x) (Ioc a b) source :=
    continuous_id.continuousOn.integrableOn_compact isCompact_Icc |>.mono_set Ioc_subset_Icc_self
  set A : ℝ := C.ref j + TerminalGrid.slope j * mean - 25 * TerminalGrid.slope j ^ 2 / 4
  set B : ℝ := TerminalGrid.slope j
  have hline_eq : ∀ x, C.line j x = A * 1 - B * x := by intro x; unfold Cell.line A B; ring
  have hline_int : ∫ x in Ioc a b, C.line j x ∂source =
      A * (survival a - survival b) - B * (25 * (sourcePDF a - sourcePDF b)) := by
    simp_rw [hline_eq]
    rw [integral_sub (hint1.const_mul A) (hintx.const_mul B),
      integral_const_mul, integral_const_mul, h1, h2]
  have hint_line : IntegrableOn (C.line j) (Ioc a b) source := by
    have heq : C.line j = fun x => A * 1 - B * x := funext hline_eq
    rw [heq]; exact (hint1.const_mul A).sub (hintx.const_mul B)
  rw [← hline_int]
  exact setIntegral_mono_on hint_line hint_p measurableSet_Ioc fun x _ => hline_le x

/-- Concave quadratic `-a * s^2 + b * s + c` (`a ≥ 0`) achieves its minimum on `[s1, s0]` at an endpoint. -/
theorem concave_quad_min {a b c s1 s0 s : ℝ} (ha : 0 ≤ a) (hs : s ∈ Icc s1 s0) :
    min (c + b * s1 - a * s1 ^ 2) (c + b * s0 - a * s0 ^ 2) ≤ c + b * s - a * s ^ 2 := by
  rcases eq_or_lt_of_le (hs.1.trans hs.2) with heq | hlt
  · have : s = s1 := le_antisymm (hs.2.trans_eq heq.symm) hs.1
    subst this; exact min_le_left _ _
  · set t := (s - s1) / (s0 - s1)
    have ht0 : 0 ≤ t := div_nonneg (sub_nonneg.mpr hs.1) (sub_pos.mpr hlt).le
    have ht1 : t ≤ 1 := (div_le_one (sub_pos.mpr hlt)).mpr (sub_le_sub_right hs.2 s1)
    have hs_eq : s = (1 - t) * s1 + t * s0 := by unfold t; field_simp [(sub_pos.mpr hlt).ne']; ring
    have hident : c + b * s - a * s ^ 2 =
        (1 - t) * (c + b * s1 - a * s1 ^ 2) + t * (c + b * s0 - a * s0 ^ 2) +
        a * t * (1 - t) * (s0 - s1) ^ 2 := by rw [hs_eq]; ring
    have hrem : 0 ≤ a * t * (1 - t) * (s0 - s1) ^ 2 :=
      mul_nonneg (mul_nonneg (mul_nonneg ha ht0) (sub_nonneg.mpr ht1)) (sq_nonneg _)
    have hm1 := mul_le_mul_of_nonneg_left (min_le_left (c + b * s1 - a * s1 ^ 2) (c + b * s0 - a * s0 ^ 2)) (sub_nonneg.mpr ht1)
    have hm2 := mul_le_mul_of_nonneg_left (min_le_right (c + b * s1 - a * s1 ^ 2) (c + b * s0 - a * s0 ^ 2)) ht0
    linarith only [hident, hrem, hm1, hm2]

/-- Slope lower bound for `toll 31.625 R + TerminalGrid.nominal C R` on `[y0, y1]` (since `C.price` is antitone
and `(x - 28.03320904)^2/25 + 0.085739478` is increasing for `x ≥ 29.78125`). -/
theorem toll_nominal_slope_bound (C : Cell) {y0 y1 R : ℝ}
    (hy0 : 29.78125 ≤ y0) (hR : R ∈ Icc y0 y1) :
    toll 31.625 y1 28.03320904 0.085739478 + TerminalGrid.nominal C y1 +
      (C.price y1 - ((y1 - 28.03320904) ^ 2 / 25 + 0.085739478)) * (survival R - survival y1) ≤
    toll 31.625 R 28.03320904 0.085739478 + TerminalGrid.nominal C R := by
  have hR_le : R ≤ y1 := hR.2
  have hsplit_nom : TerminalGrid.nominal C R = (∫ x in Ioc R y1, C.price x ∂source) + TerminalGrid.nominal C y1 := by
    unfold TerminalGrid.nominal
    have hunion : Ioi R = Ioc R y1 ∪ Ioi y1 := (Ioc_union_Ioi_eq_Ioi hR_le).symm
    have hdisj : Disjoint (Ioc R y1) (Ioi y1) := Set.disjoint_left.mpr fun x h1 h2 => not_lt.mpr h1.2 h2
    have hint_R : IntegrableOn C.price (Ioi R) source := cell_integrableOn_Ioi C R
    rw [hunion, setIntegral_union hdisj measurableSet_Ioi
      (hint_R.mono_set (by rw [hunion]; exact subset_union_left))
      (hint_R.mono_set (by rw [hunion]; exact subset_union_right))]
  have hsplit_toll : toll 31.625 R 28.03320904 0.085739478 =
      toll 31.625 y1 28.03320904 0.085739478 -
      ∫ x in Ioc R y1, ((x - 28.03320904) ^ 2 / 25 + 0.085739478) ∂source := by
    rw [toll_tail, toll_tail]
    have ht := toll_integral (x := R) (y := y1) (b := 28.03320904) (r := 0.085739478)
    rw [toll_tail] at ht
    rw [source_setIntegral_Ioc hR_le]; linarith only [ht]
  have hnom_ge : C.price y1 * (survival R - survival y1) ≤ ∫ x in Ioc R y1, C.price x ∂source := by
    have h1 : C.price y1 * (survival R - survival y1) = ∫ _ in Ioc R y1, C.price y1 ∂source := by
      rw [setIntegral_const, smul_eq_mul, mul_comm]; congr 1
      exact (source_real_Ioc hR_le).symm
    rw [h1]
    have hint_p : IntegrableOn C.price (Ioc R y1) source :=
      (cell_integrableOn_Ioi C R).mono_set Ioc_subset_Ioi_self
    exact setIntegral_mono_on integrableOn_const hint_p measurableSet_Ioc fun x hx => C.decreasing hx.2
  have htoll_le : (∫ x in Ioc R y1, ((x - 28.03320904) ^ 2 / 25 + 0.085739478) ∂source) ≤
      ((y1 - 28.03320904) ^ 2 / 25 + 0.085739478) * (survival R - survival y1) := by
    have h1 : ((y1 - 28.03320904) ^ 2 / 25 + 0.085739478) * (survival R - survival y1) =
        ∫ _ in Ioc R y1, ((y1 - 28.03320904) ^ 2 / 25 + 0.085739478) ∂source := by
      rw [setIntegral_const, smul_eq_mul, mul_comm]; congr 1
      exact (source_real_Ioc hR_le).symm
    rw [h1]
    have hcont : Continuous (fun x : ℝ => (x - 28.03320904) ^ 2 / 25 + 0.085739478) := by fun_prop
    have hint_q : IntegrableOn (fun x : ℝ => (x - 28.03320904) ^ 2 / 25 + 0.085739478) (Ioc R y1) source :=
      hcont.continuousOn.integrableOn_compact isCompact_Icc |>.mono_set Ioc_subset_Icc_self
    exact setIntegral_mono_on hint_q integrableOn_const measurableSet_Ioc fun x hx => by
      have hx_ge : 28.03320904 ≤ x := by linarith [hy0, hR.1, hx.1]
      have hsq : (x - 28.03320904) ^ 2 ≤ (y1 - 28.03320904) ^ 2 :=
        pow_le_pow_left₀ (by linarith) (by linarith [hx.2]) 2
      linarith
  rw [hsplit_nom, hsplit_toll]; linarith only [hnom_ge, htoll_le]

end Witsenhausen.Anchor.Discharge.TerminalPrices
