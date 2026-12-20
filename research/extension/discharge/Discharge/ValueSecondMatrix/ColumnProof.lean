import Discharge.ValueSecondMatrix.Exterior
import Discharge.ValueSecondMatrix.Assemble
import Discharge.ValueSecondMatrix.Cuts

/-! Construct the column for one site using a single pair of exterior phases
chosen for the whole layout. -/

open MeasureTheory Set
open scoped ENNReal

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix

open Frozen ValueSecondWitness ValueFirstMatrix.NatKernel
open ValueFirstMatrix.SiteEval (natAbsDiff bandCutLim P050_UP decayHalfShiftUp zivAbsUp EIGHT64)
open ValueFirstMatrix.EvalHelpers (val64_add sc64_pos_r)
open Data SiteEval SiteSum Columns Exterior Bracket

set_option maxHeartbeats 1400000
set_option maxRecDepth 8192

namespace Inside

def estimate (s : Sample) (i : Fin 6) : ℕ × ℕ :=
  if i.val = 0 then evalBand0 s.yd s.yu s.gd s.gu s.bk
  else evalBandPos i.val s.yd s.yu s.gd s.gu s.bk

def radius (s : Sample) (i : Fin 6) :=
  max (natAbsDiff s.yd (c0Up i.val)) (natAbsDiff s.yu (c0Dn i.val))

def amplitude (s : Sample) (i : Fin 6) :=
  if radius s i > bandCutLim i.val then
    let d := max (s.yd - c0Up i.val) (c0Dn i.val - s.yu) - P050_UP
    30000 * mul64Up PHI0_UP (decayHalfShiftUp d 0 s.bk)
  else (estimate s i).2

def total (s : Sample) :=
  (estimate s 0).1 + (estimate s 1).1 + (estimate s 2).1 +
    (estimate s 3).1 + (estimate s 4).1 + (estimate s 5).1

def denominator (s : Sample) := total s + Exterior.sixth.lowerBound s + Exterior.seventh.lowerBound s

def inv (s : Sample) := sqrt64Up (div64Up SC64 (denominator s))

def entry (s : Sample) (i : Fin 6) :=
  farOrNear s.yd s.yu s.bk (inv s) i.val (estimate s i).2

noncomputable def mass (s : Sample) (i : Fin 6) := val64 (estimate s i).1
noncomputable def value (s : Sample) (i : Fin 6) := val64 (amplitude s i) ^ 2

def Sound (X : Layout 7) (j : Exterior.Index) (i : Fin 6) : Prop :=
  let s := sample j
  let a := i.castSucc.castSucc
  ENNReal.ofReal (unscale s.bk * mass s i) ≤
    floorMass (part X.cuts large.R a) (X.box large.R a) (large.siteAt j) ∧
  (radius s i ≤ bandCutLim i.val →
    coefficient (part X.cuts large.R a) (X.box large.R a) (large.score t a)
      (large.change j a) ≤
        ENNReal.ofReal ((Real.exp (-((s.bk : ℝ) / 2000)) * val64 (estimate s i).2) ^ 2))

def Bounds : Prop :=
  ∀ X : Layout 7, wider.accepts X → ∀ j : Exterior.Index, safeSite (j.val+1) = true →
    ∀ i : Fin 6, Sound X j i

theorem shift_radius (s : Sample) (i : Fin 6) :
    zivAbsUp ((s.yd : ℤ) - (c0Up i.val : ℤ), (s.yu : ℤ) - (c0Dn i.val : ℤ)) =
      radius s i := by
  simp only [zivAbsUp, radius, natAbsDiff]
  split_ifs <;> omega

theorem zero_radius (s : Sample) (h : radius s 0 ≤ bandCutLim 0) : s.yu ≤ EIGHT64 := by
  have hh := (le_max_right _ _).trans h
  simpa only [show c0Dn (0 : Fin 6).val = 0 by rfl, natAbsDiff, ge_iff_le, Nat.zero_le,
    if_true, Nat.sub_zero] using hh

theorem sum_mass (s : Sample) : (∑ i, mass s i) = val64 (total s) := by
  simp only [Fin.sum_univ_succ, mass, total, val64_add]
  ring_nf
  rfl

private theorem pack_row (s : Sample) (f : Fin 6 → ℕ × ℕ) :
    let m := (f 0).1 + (f 1).1 + (f 2).1 + (f 3).1 + (f 4).1 + (f 5).1
    let d := m + Exterior.sixth.lowerBound s + Exterior.seventh.lowerBound s
    let z := sqrt64Up (div64Up SC64 d)
    assembleRow s.yd s.yu s.gd s.gu s.bk (f 0) (f 1) (f 2) (f 3) (f 4) (f 5) =
      packedRow (fun i => farOrNear s.yd s.yu s.bk z i.val (f i).2)
        (evalCut s.yd s.yu s.gd s.gu s.bk z)
        (Exterior.sixth.entry s (m + Exterior.seventh.lowerBound s))
        (Exterior.seventh.entry s (m + Exterior.sixth.lowerBound s)) := by
  intro m d z
  rfl

private theorem raw (j : Exterior.Index) :
    let s := sample j
    evalSiteRow (j.val + 1) =
      assembleRow s.yd s.yu s.gd s.gu s.bk (estimate s 0) (estimate s 1) (estimate s 2)
        (estimate s 3) (estimate s 4) (estimate s 5) := by
  delta evalSiteRow estimate Exterior.sample
  generalize evalBand0 = central
  generalize evalBandPos = shifted
  as_aux_lemma => rfl

theorem safety (j : Exterior.Index) (hs : safeSite (j.val + 1) = true) :
    let s := sample j
    0 < denominator s ∧
    Exterior.sixth.Safe s (total s + Exterior.seventh.lowerBound s) ∧
    Exterior.seventh.Safe s (total s + Exterior.sixth.lowerBound s) := by
  have h := (Safety.site hs).2.2.2
  delta denominator total estimate Exterior.sample
  generalize evalBand0 = central at h ⊢
  generalize evalBandPos = shifted at h ⊢
  as_aux_lemma => exact h

theorem packed (j : Exterior.Index) :
    let s := sample j
    evalSiteRow (j.val + 1) = packedRow (entry s) (evalCut s.yd s.yu s.gd s.gu s.bk (inv s))
      (Exterior.sixth.entry s (total s + Exterior.seventh.lowerBound s))
      (Exterior.seventh.entry s (total s + Exterior.sixth.lowerBound s)) := by
  intro s
  exact (raw j).trans (pack_row s (estimate s))

private theorem half_square (bk : ℕ) (v : ℝ) :
    (Real.exp (-((bk : ℝ) / 2000)) * v) ^ 2 = unscale bk * v ^ 2 := by
  rw [mul_pow, ← Real.exp_nat_mul, unscale]
  congr 2
  push_cast
  ring

theorem panel (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    {X : Layout 7} (hX : wider.accepts X) (hv : valid X.cuts large.R)
    {j : Exterior.Index} (hsafe : safeSite (j.val + 1) = true)
    {d : ℝ} (hn : 0 < denominator (sample j)) (hd : val64 (denominator (sample j)) ≤ d)
    (i : Fin 6) (hs : Sound X j i) :
    let s := sample j
    Panel large t X j i.castSucc.castSucc s.bk (mass s i) (value s i) d (entry s i) := by
  intro s
  refine ⟨sq_nonneg _, hs.1, ?_, normalized_inner (sv := amplitude s i) hn hd rfl⟩
  rw [value, ← half_square]
  unfold amplitude
  split
  · exact Far.inner ok stat hX hv i j hsafe
  · rename_i h
    exact hs.2 (le_of_not_gt h)

end Inside

open Inside

theorem columns (ok : ValueSecondSheetR.Checked) (stat : ValueSecondPrice.Stationary)
    (hinner : Inside.Bounds) : ColumnBounds := by
  intro X hX hv
  obtain ⟨p, hp⟩ := Band6Cert.exists_outer_part hX
  obtain ⟨q, hq⟩ := Band7Cert.exists_outer_part hX
  have he6 := Profile.sixth_enclosure ok stat hX p hp
  have he7 := Profile.seventh_enclosure ok stat hX q hq
  refine ⟨(p, q), ?_⟩
  intro j hsafe
  let s := sample j
  obtain ⟨hn, h6, h7⟩ := safety j hsafe
  have hy := site_y_g_bracket ok.grid j
  have hfloor6 := Floors.floor6 ok stat hX p hp (bk := s.bk) hy.2.1 hy.2.2.1
  have hfloor7 := Floors.floor7 ok stat hX q hq (bk := s.bk) hy.2.1 hy.2.2.1
  have hm6 : Exterior.sixth.scaledMass X = source.real (Ioi (X.cuts 5)) * Real.exp 34.5 := by
    change _ * Real.exp (((34500 : ℕ) : ℝ) / 1000) = _
    norm_num
    rfl
  have hm7 : Exterior.seventh.scaledMass X = source.real (Ioi (X.cuts 6)) * Real.exp 51.5 := by
    change _ * Real.exp (((51500 : ℕ) : ℝ) / 1000) = _
    norm_num
    rfl
  rw [← hm6] at hfloor6
  rw [← hm7] at hfloor7
  let m6 := Exterior.sixth.mass s X p.val
  let m7 := Exterior.seventh.mass s X q.val
  let d := (∑ i, mass s i) + m6 + m7
  have hl6 : val64 (Exterior.sixth.lowerBound s) ≤ m6 := le_max_right _ _
  have hl7 : val64 (Exterior.seventh.lowerBound s) ≤ m7 := le_max_right _ _
  have hw6 : Exterior.sixth.scaledMass X * Exterior.sixth.weight s p.val ≤ m6 := le_max_left _ _
  have hw7 : Exterior.seventh.scaledMass X * Exterior.seventh.weight s q.val ≤ m7 := le_max_left _ _
  have hlo : val64 (denominator s) ≤ d := by
    unfold d denominator
    rw [val64_add, val64_add, sum_mass]
    exact add_le_add (add_le_add le_rfl hl6) hl7
  have hd : 0 < d := (div_pos (Nat.cast_pos.mpr hn) sc64_pos_r).trans_le hlo
  rw [packed]
  refine of_packed (j := j) (bk := s.bk) (X := X) (p, q) (entry s)
    (evalCut s.yd s.yu s.gd s.gu s.bk (inv s))
    (Exterior.sixth.entry s (total s + Exterior.seventh.lowerBound s))
    (Exterior.seventh.entry s (total s + Exterior.sixth.lowerBound s))
    (mass s) (Inside.value s) m6 m7 (Exterior.sixth.value s X p.val) (Exterior.seventh.value s X q.val) hd
    (fun i => Inside.panel ok stat hX hv hsafe hn hlo i (hinner X hX j hsafe i)) ?_ ?_ ?_
  · refine Profile.panel ok stat hX hv j he6 h6 hfloor6.1 hfloor6.2.1 hfloor6.2.2 hd ?_
    rw [val64_add, sum_mass]
    linarith only [hl7, hw6]
  · refine Profile.panel ok stat hX hv j he7 h7 hfloor7.1 hfloor7.2.1 hfloor7.2.2 hd ?_
    rw [val64_add, sum_mass]
    exact add_le_add (add_le_add le_rfl hl6) hw7
  · intro i
    have hscale : 0 < unscale s.bk := Real.exp_pos _
    exact Cuts.sweep ok.grid hX i j hsafe (Normalization.inverse_bound
      (mul_pos hscale hd) hn (mul_le_mul_of_nonneg_left hlo hscale.le))

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix
