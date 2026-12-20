import Discharge.ValueSecondMatrix.OuterIntegral
import Discharge.ValueSecondMatrix.Far

/-! The last two profiles differ in their cut range, anchor offset, and
phase table. They share the same proof of the normalized column bound. -/

open MeasureTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Exterior

open Frozen ValueSecondWitness ValueFirstMatrix.NatKernel
open ValueFirstMatrix.Data (OuterPart PHI0_UP)
open ValueFirstMatrix.SiteEval (NINE64 decayHalfShiftUp MREF0 MREF1 MREF2 MREF3 MREF4
  MREF5 MREF6 MREF7 MREF8)
open ValueSecondGrid Bracket Geometry Floors Columns SiteEval

set_option maxHeartbeats 1200000
set_option maxRecDepth 8192

abbrev Index := Fin (72 * 608)

structure Sample where
  yd : ℕ
  yu : ℕ
  gd : ℕ
  gu : ℕ
  bk : ℕ

def sample (j : Index) : Sample :=
  let k := j.val + 1
  let yd := k * SC64 / 608
  let yu := (k * SC64 + 607) / 608
  let g48 := evalG192 k >>> 144
  let gd := if k ≤ 38912 then (g48 - 1) <<< 16 else 0
  let gu := if k ≤ 38912 then (g48 + 2) <<< 16 else 60 * SC64
  ⟨yd, yu, gd, gu, computeBk yd yu⟩

structure Profile where
  i : Fin 8
  shift : ℕ
  offset : ℕ
  most : ℕ
  root : ℕ
  keep : ℕ
  floor : ℕ
  ceil : ℕ
  parts : List OuterPart
  low : ℕ
  high : ℕ
  least : ℕ

open Outer6 in
def sixth : Profile :=
  ⟨6, 34500, 0, MOST_T_SC_UP, MOST_T_SQRT_UP, KEEP_DN, 44 * SC64, 46 * SC64, outerParts,
    OUTER_ALL_LO_DN, OUTER_ALL_HI_UP, LEAST_KEEP_SC_DN⟩

open Outer7 in
def seventh : Profile :=
  ⟨7, 51500, offset7, MOST_T_SC_UP, MOST_T_SQRT_UP, KEEP_DN, 53 * SC64, 55 * SC64, outerParts,
    OUTER_ALL_LO_DN, OUTER_ALL_HI_UP, LEAST_KEEP_SC_DN⟩

namespace Profile

variable (p : Profile) (s : Sample)

def farLo := decide (s.yu ≤ p.floor - NINE64)
def farHi := decide (p.ceil + NINE64 ≤ s.yd)

def farNum :=
  if s.yu ≤ p.floor - NINE64 then
    30000 * mul64Up PHI0_UP (decayHalfShiftUp (p.floor - s.yu) p.shift s.bk)
  else if p.ceil + NINE64 ≤ s.yd then
    30000 * mul64Up PHI0_UP (decayHalfShiftUp (s.yd - p.ceil) p.shift s.bk)
  else 0

def frame : Frame :=
  let f := active p.offset s.yd s.yu s.gd s.gu s.bk p.shift p.floor
  { f with
    other := if p.farLo s || p.farHi s then 0 else f.other
    anchor := fun m => if p.farLo s || p.farHi s then 0 else f.anchor m }

def entry (base : ℕ) : OuterPart → ℕ :=
  let f := p.frame s
  evalOuterPart p.shift p.offset p.most p.root p.keep s.yd s.yu s.gd s.gu s.bk base
    (p.farLo s) (p.farHi s) (p.farNum s) f.other f.tmDn f.tmUp
    (f.anchor MREF0) (f.anchor MREF1) (f.anchor MREF2) (f.anchor MREF3) (f.anchor MREF4)
    (f.anchor MREF5) (f.anchor MREF6) (f.anchor MREF7) (f.anchor MREF8)

theorem entries (base : ℕ) :
    evalOuter s.yd s.yu s.gd s.gu s.bk base p.shift p.offset p.most p.root p.keep
      p.floor p.ceil p.parts = p.parts.map (p.entry s base) := rfl

def lowerBound := lower s.yd s.yu s.bk p.low p.high p.least p.shift

def phase (n : ℕ) : OuterPart := p.parts.getD n ⟨0, 0, []⟩

noncomputable def scaledMass (X : Layout 7) :=
  source.real (Ioi (start X.cuts p.i)) * Real.exp ((p.shift : ℝ) / 1000)

noncomputable def weight (n : ℕ) :=
  phaseWeight s.yd s.yu s.bk p.shift p.keep (p.phase n)

noncomputable def mass (X : Layout 7) (n : ℕ) :=
  max (p.scaledMass X * p.weight s n) (val64 (p.lowerBound s))

noncomputable def value (X : Layout 7) (n : ℕ) :=
  p.scaledMass X * (if p.farLo s || p.farHi s then val64 (p.farNum s) ^ 2
    else val64 ((p.frame s).loop (p.phase n).blocks 0))

def Safe (base : ℕ) :=
  safeOuter s.yd s.yu s.bk base p.shift p.most p.keep p.floor p.ceil p.parts = true

structure Enclosure (X : Layout 7) (n : ℕ) : Prop where
  window : Far.TailWindow p.i p.floor p.ceil
  refs : p.floor ≤ MREF0 + p.offset ∧ MREF8 + p.offset ≤ p.ceil
  root : Real.sqrt (val64 p.most) ≤ val64 p.root
  index : n < p.parts.length
  length : (p.phase n).blocks.length = 32
  checks : OuterBounds.checkPhase (p.floor - NINE64) (p.ceil + NINE64)
    p.offset p.parts n = true
  bins : ∃ (T U : ℝ) (x : ℕ → ℝ),
    start X.cuts p.i ∈ Icc T U ∧ 0 < T ∧ x 0 = 0 ∧
    stop X.cuts large.R p.i ≤ start X.cuts p.i + x 32 ∧
    (∀ j, j < 32 → 0 ≤ x j ∧ x j < x (j+1)) ∧
    ∀ j : Fin 32, BinSpec ((p.phase n).blocks.getD j.val ⟨0, 0, 0, 0⟩)
      T U (start X.cuts p.i) (stop X.cuts large.R p.i) (x j.val) (x (j.val+1))
      (X.box large.R p.i) (large.curve p.i) (large.score t p.i)

variable {p s} {X : Layout 7} {n : ℕ}

theorem integral (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    (hX : wider.accepts X) (hv : valid X.cuts large.R) (j : Index)
    (hp : p.Enclosure X n) {base : ℕ} (hs : p.Safe (sample j) base) :
    coefficient (part X.cuts large.R p.i) (X.box large.R p.i) (large.score t p.i)
      (large.change j p.i) ≤ ENNReal.ofReal (unscale (sample j).bk * p.value (sample j) X n) := by
  let s := sample j
  have h0 := site_y_g_bracket ok.grid j
  have hy1 : val64 s.yd ≤ large.siteAt j := h0.2.1
  have hy2 : large.siteAt j ≤ val64 s.yu := h0.2.2.1
  have he : safeExp s.bk p.shift (max (s.yd - p.ceil) (p.floor - s.yu)) = true :=
    by
      simp only [Safe, safeOuter, Bool.and_eq_true] at hs
      exact hs.1
  by_cases hfar : (p.farLo s || p.farHi s) = true
  · simp only [value, show (p.farLo (sample j) || p.farHi (sample j)) = true from hfar,
      if_true]
    simp only [Bool.or_eq_true, farLo, farHi, decide_eq_true_eq] at hfar
    exact Far.outer ok stat hX hv hp.window hy1 hy2 he hfar
  change _ ≤ ENNReal.ofReal (unscale s.bk * p.value s X n)
  have hframe : p.frame s = active p.offset s.yd s.yu s.gd s.gu s.bk p.shift p.floor := by
    simp only [frame, if_neg hfar]
  have hy : large.siteAt j ≤ 72 := by
    have hk : ((j.val + 1 : ℕ) : ℝ) ≤ 43776 := by exact_mod_cast j.isLt
    rw [h0.1]
    linarith
  have hf : (p.frame s).Valid (large.siteAt j) (large.g j) (val64 p.floor)
      (Real.exp ((s.bk : ℝ) / 2000 - (p.shift : ℝ) / 2000)) := by
    rw [hframe]
    exact active_valid hy1 hy2 h0.2.2.2.1 h0.2.2.2.2 hy (large_g_bounds ok.grid j).2
      (Safety.exp_bound he le_rfl) hp.refs
  rw [value, if_neg hfar, Frame.loop_sum, zero_add, scaledMass, unscale, ← rescale]
  have hnear := hfar
  simp only [farLo, farHi, Bool.or_eq_true, decide_eq_true_eq, not_or] at hnear
  have hgap : s.yu ≤ s.yd + 1 := by unfold s sample; dsimp only; omega
  have ha : p.floor - NINE64 ≤ (p.frame s).yDn := by change _ ≤ s.yd; omega
  have hb : (p.frame s).yUp ≤ p.ceil + NINE64 := by change s.yu ≤ _; omega
  obtain ⟨T, U, x, ht, hT, hx, hR, hinc, hbns⟩ := hp.bins
  refine Frame.integral (v := large.curve p.i) (op := p.phase n) x hf (Real.exp_pos _)
    ha hb hp.length ht hT hx hR hinc ?_ ?_ hbns
  · intro z hz u hu
    have hcurve := (ValueSecondPrice.stationarity_band ok stat p.i
      (ValueSecondPrice.wider_part_subset hX p.i hz)).1
    have hu' := ValueSecondPrice.wider_box_rad hX p.i hz hu
    obtain ⟨hl, hh, h55, _⟩ := hp.window
    obtain ⟨hc, hc'⟩ := c0_bounds p.i
    have bounds {r : ℝ} (hr : |r - large.coeff p.i (0 : Fin 26)| ≤
        (ValueSecondPrice.radNum p.i : ℝ) / 100) : r ∈ Icc (val64 p.floor) 55 := by
      constructor <;> linarith only [hl, hh, h55, hc, hc', (abs_le.mp hr).1, (abs_le.mp hr).2]
    exact ⟨bounds hu', bounds hcurve, rfl⟩
  · intro i
    exact (List.all_eq_true.mp hp.checks) i (List.mem_finRange i)

theorem panel (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    (hX : wider.accepts X) (hv : valid X.cuts large.R) (j : Index)
    (hp : p.Enclosure X n) {base : ℕ} (hs : p.Safe (sample j) base)
    (ht : 0 ≤ p.scaledMass X) (hm : p.scaledMass X ≤ val64 p.most)
    (hf : ENNReal.ofReal (unscale (sample j).bk * p.mass (sample j) X n) ≤
      floorMass (part X.cuts large.R p.i) (X.box large.R p.i) (large.siteAt j))
    {d : ℝ} (hd : 0 < d) (hb : val64 base + p.scaledMass X * p.weight (sample j) n ≤ d) :
    Panel large t X j p.i (sample j).bk (p.mass (sample j) X n)
      (p.value (sample j) X n) d (p.entry (sample j) base (p.phase n)) := by
  have hop : p.phase n ∈ p.parts := by
    rw [phase, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hp.index]
    exact List.getElem_mem hp.index
  have hpos := Safety.phase_positive hs hop
  refine ⟨mul_nonneg ht ?_, hf, integral ok stat hX hv j hp hs, ?_⟩
  · split <;> first | exact sq_nonneg _ | exact val64_nonneg _
  · exact normalized_outer ht hm hp.root hd hpos hb


open Outer6 Band6Cert in
theorem sixth_enclosure (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    (hX : wider.accepts X) (r : Fin 4)
    (hp : X.outgoing 6 ∈ Icc (outerSt r.val) (outerEn r.val)) : sixth.Enclosure X r.val := by
  have hb := outerParts_spec ok stat hX r hp
  refine ⟨Far.window6, by unfold sixth; decide +kernel, band6_misc_bounds.2.1,
    r.isLt, hb.1, OuterBounds.phase6 r,
    40.36884, 40.37449, outerXa, hX.1 5, by norm_num, by norm_num [outerXa], ?_, ?_,
    hb.2.2.2.2.2⟩
  · change X.cuts 6 ≤ X.cuts 5 + outerXa 32
    have h5 : (40.36884 : ℝ) ≤ X.cuts 5 := (hX.1 5).1
    have h6 : X.cuts 6 ≤ (49.534 : ℝ) := (hX.1 6).2
    norm_num [outerXa]
    linarith
  · intro i _
    unfold outerXa
    push_cast
    exact ⟨by positivity, by nlinarith [(Nat.cast_nonneg (α := ℝ) i)]⟩

open Outer7 Band7Cert in
theorem seventh_enclosure (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    (hX : wider.accepts X) (r : Fin 24)
    (hp : X.outgoing 7 ∈ Icc (outerSt r.val) (outerEn r.val)) : seventh.Enclosure X r.val := by
  have hb := outerParts_spec ok stat hX r hp
  refine ⟨Far.window7, by unfold seventh; decide +kernel, band7_misc_bounds.2.1,
    r.isLt, hb.1, OuterBounds.phase7 r,
    49.353, 49.534, outerXa, hX.1 6, by norm_num, by norm_num [outerXa], ?_, ?_,
    hb.2.2.2.2.2⟩
  · change (57.55 : ℝ) ≤ X.cuts 6 + outerXa 32
    have h6 : (49.353 : ℝ) ≤ X.cuts 6 := (hX.1 6).1
    norm_num [outerXa]
    linarith
  · intro i _
    unfold outerXa
    push_cast
    exact ⟨by positivity, by nlinarith [(Nat.cast_nonneg (α := ℝ) i)]⟩

end Profile

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Exterior
