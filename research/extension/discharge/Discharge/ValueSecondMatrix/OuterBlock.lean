import Discharge.ValueSecondMatrix.CutBounds
import Discharge.ValueSecondMatrix.OuterBounds

/-! Analytic bounds for the half-angle expression used in exterior bins.
Taking account of the vertex keeps the estimate valid on both sides of
the midpoint between the observation and the receiver. -/

open Set
open scoped Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Exterior

open Frozen ValueFirstMatrix.NatKernel ValueFirstMatrix.Analytic ValueFirstMatrix.EvalHelpers
open ValueFirstMatrix.Data (OuterBlock OuterPart)
open ValueFirstMatrix.SiteEval hiding outerBlocksLoop
open SiteEval (outerBlocksLoop)

private theorem vertex_bound {yd yu gd gu : ℕ} {y g m : ℝ}
    (hy1 : val64 yd ≤ y) (hy2 : y ≤ val64 yu)
    (hg1 : val64 gd ≤ g) (hg2 : g ≤ val64 gu) :
    let z := max (natAbsDiff yu gd) (natAbsDiff yd gu)
    (y - m) * (m - g) ≤ val64 ((mul64Up z z + 3) >>> 2) := by
  intro z
  have hz : |y - g| ≤ val64 z := by
    have h1 : val64 (natAbsDiff yu gd) ≤ val64 z := val64_mono (le_max_left _ _)
    have h2 : val64 (natAbsDiff yd gu) ≤ val64 z := val64_mono (le_max_right _ _)
    rw [natAbsDiff_real] at h1 h2
    rw [abs_le]
    constructor <;> linarith [le_abs_self (val64 yu - val64 gd), neg_le_abs (val64 yd - val64 gu)]
  have hsq : (y - g) ^ 2 ≤ val64 (mul64Up z z) := by
    rw [← sq_abs (y - g), sq]
    exact (mul_le_mul hz hz (abs_nonneg _) (val64_nonneg _)).trans (mul64Up_ge _ _)
  have hceil (n : ℕ) : val64 n ≤ (4 : ℝ) * val64 ((n + 3) >>> 2) := by
    rw [← show ((4 : ℕ) : ℝ) = 4 by norm_num, ← val64_mul_nat]
    apply val64_mono
    rw [Nat.shiftRight_eq_div_pow]
    omega
  linarith [sq_nonneg (m - (y + g) / 2), hceil (mul64Up z z)]

private theorem quadratic_range {y g m : ℝ} {lo hi td tu yd yu gd gu : ℕ}
    (hy1 : val64 yd ≤ y) (hy2 : y ≤ val64 yu)
    (hg1 : val64 gd ≤ g) (hg2 : g ≤ val64 gu)
    (ht1 : val64 td ≤ (y + g) / 2) (ht2 : (y + g) / 2 ≤ val64 tu)
    (hm1 : val64 lo ≤ m) (hm2 : m ≤ val64 hi) :
    let a := zivMul ((yd : ℤ) - (lo : ℤ), (yu : ℤ) - (lo : ℤ))
      ((lo : ℤ) - (gu : ℤ), (lo : ℤ) - (gd : ℤ))
    let b := zivMul ((yd : ℤ) - (hi : ℤ), (yu : ℤ) - (hi : ℤ))
      ((hi : ℤ) - (gu : ℤ), (hi : ℤ) - (gd : ℤ))
    let z := max (natAbsDiff yu gd) (natAbsDiff yd gu)
    let top := max a.2 b.2
    let qh := if lo ≤ tu && td ≤ hi then max top (((mul64Up z z + 3) >>> 2 : ℕ) : ℤ) else top
    zivMem (min a.1 b.1, qh) ((y - m) * (m - g)) := by
  intro a b z top qh
  have endpoint (l : ℕ) :=
    zivMul_mem (zivOfNatDiff_mem hy1 hy2 (le_refl (val64 l)) (le_refl (val64 l)))
      (zivOfNatDiff_mem (le_refl (val64 l)) (le_refl (val64 l)) hg1 hg2)
  have ha : zivMem a ((y - val64 lo) * (val64 lo - g)) := endpoint lo
  have hb : zivMem b ((y - val64 hi) * (val64 hi - g)) := endpoint hi
  have increasing {x w : ℝ} (h : x ≤ w) (h' : w ≤ (y + g) / 2) :
      (y - x) * (x - g) ≤ (y - w) * (w - g) := by
    linarith only [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ y + g - w - x by linarith)]
  have decreasing {x w : ℝ} (h : x ≤ w) (h' : (y + g) / 2 ≤ x) :
      (y - w) * (w - g) ≤ (y - x) * (x - g) := by
    linarith only [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ w + x - (y + g) by linarith)]
  constructor
  · change ((min a.1 b.1 : ℤ) : ℝ) / (SC64 : ℝ) ≤ _
    rcases le_total m ((y + g) / 2) with h | h
    · exact (div_le_div_of_nonneg_right (Int.cast_le.mpr (min_le_left _ _))
        sc64_pos_r.le).trans (ha.1.trans (increasing hm1 h))
    · exact (div_le_div_of_nonneg_right (Int.cast_le.mpr (min_le_right _ _))
        sc64_pos_r.le).trans (hb.1.trans (decreasing hm2 h))
  · change _ ≤ (qh : ℝ) / (SC64 : ℝ)
    unfold qh
    split
    · refine (vertex_bound (m := m) hy1 hy2 hg1 hg2).trans ?_
      unfold val64
      rw [← Int.cast_natCast]
      exact div_le_div_of_nonneg_right (Int.cast_le.mpr (le_max_right _ _)) sc64_pos_r.le
    · rename_i h
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      rcases not_and_or.mp h with hx | hx
      · exact (decreasing hm1 (ht2.trans (val64_mono (le_of_not_ge hx)))).trans
          (ha.2.trans (div_le_div_of_nonneg_right (Int.cast_le.mpr (le_max_left _ _))
            sc64_pos_r.le))
      · exact (increasing hm2 ((val64_mono (le_of_not_ge hx)).trans ht1)).trans
          (hb.2.trans (div_le_div_of_nonneg_right (Int.cast_le.mpr (le_max_right _ _))
            sc64_pos_r.le))

private noncomputable def sinhc (x : ℝ) :=
  if x = 0 then (1 : ℝ) else Real.sinh x / x

private theorem sinhc_neg (x : ℝ) : sinhc (-x) = sinhc x := by
  unfold sinhc
  simp only [neg_eq_zero, Real.sinh_neg, neg_div_neg_eq]

private theorem sinhc_ge (x : ℝ) : 1 ≤ sinhc x := by
  have hpos (t : ℝ) (ht : 0 < t) : 1 ≤ sinhc t := by
    rw [sinhc, if_neg ht.ne', one_le_div ht]
    have hm : Monotone (fun u => Real.sinh u - u) := monotone_of_deriv_nonneg
      (fun u => ((Real.hasDerivAt_sinh u).sub (hasDerivAt_id u)).differentiableAt)
      (fun u => by
        change 0 ≤ deriv (Real.sinh - id) u
        rw [((Real.hasDerivAt_sinh u).sub (hasDerivAt_id u)).deriv]
        exact sub_nonneg.mpr (Real.one_le_cosh u))
    simpa using hm ht.le
  rcases lt_trichotomy x 0 with h | h | h
  · rw [← sinhc_neg]
    exact hpos _ (neg_pos.mpr h)
  · simp [h, sinhc]
  · exact hpos x h

private theorem factor {q x : ℝ} {lo hi : ℤ} {a : ℕ}
    (hq : zivMem (lo, hi) q) (hx : |x| ≤ val64 a) (ha : a ≤ 2 * SC64) :
    let ch := (coshSinhcFast a).1
    let sh := (coshSinhcFast a).2
    let upV : ℤ := (ch : ℤ) + (if 0 ≤ hi then (mul64Up hi.toNat sh : ℤ) else hi)
    let loV : ℤ := SC64Z + (if lo < 0 then -((mul64Up (-lo).toNat sh : ℕ) : ℤ) else lo)
    |Real.cosh x + q * sinhc x| ≤ val64 (max upV.natAbs loV.natAbs) := by
  intro ch sh upV loV
  have hs : Real.cosh x ≤ val64 ch ∧ sinhc x ≤ val64 sh := by
    have h : Real.cosh |x| ≤ val64 ch ∧ sinhc |x| ≤ val64 sh :=
      coshSinhcFast_ge (abs_nonneg _) hx ha
    rcases le_total 0 x with h0 | h0
    · rwa [abs_of_nonneg h0] at h
    · rwa [abs_of_nonpos h0, Real.cosh_neg, sinhc_neg] at h
  rw [max_comm]
  apply zivAbsUp_ge (a := (loV, upV))
  have h0 := sinhc_ge x
  have hp : 0 ≤ sinhc x := zero_le_one.trans h0
  have h1 : (lo : ℝ) / (SC64 : ℝ) ≤ q := hq.1
  have h2 : q ≤ (hi : ℝ) / (SC64 : ℝ) := hq.2
  constructor
  · change (loV : ℝ) / (SC64 : ℝ) ≤ _
    unfold loV
    rw [Int.cast_add, add_div, sc64z_eq, div_self sc64_pos_r.ne']
    refine add_le_add (Real.one_le_cosh _) ?_
    split
    · rename_i hl
      rw [Int.cast_neg, Int.cast_natCast, neg_div]
      have he : (((-lo).toNat : ℕ) : ℝ) = -(lo : ℝ) := by
        exact_mod_cast Int.toNat_of_nonneg (show 0 ≤ -lo by omega)
      have hl' : -q ≤ val64 (-lo).toNat := by
        unfold val64
        rw [he, neg_div]
        exact neg_le_neg h1
      have h := (mul_le_mul hl' hs.2 hp (val64_nonneg _)).trans (mul64Up_ge _ _)
      rw [neg_mul] at h
      exact neg_le.mp h
    · rename_i hl
      have hq0 : 0 ≤ q := (div_nonneg (Int.cast_nonneg.mpr (le_of_not_gt hl)) sc64_pos_r.le).trans h1
      exact h1.trans (le_mul_of_one_le_right hq0 h0)
  · change _ ≤ (upV : ℝ) / (SC64 : ℝ)
    unfold upV
    rw [Int.cast_add, add_div, Int.cast_natCast]
    refine add_le_add hs.1 ?_
    split
    · rename_i hh
      rw [Int.cast_natCast]
      have hh' : q ≤ val64 hi.toNat := by
        unfold val64
        rw [show (hi.toNat : ℝ) = (hi : ℝ) by exact_mod_cast Int.toNat_of_nonneg hh]
        exact h2
      exact (mul_le_mul hh' hs.2 hp (val64_nonneg _)).trans (mul64Up_ge _ _)
    · rename_i hh
      have hq0 : q ≤ 0 := h2.trans (div_nonpos_of_nonpos_of_nonneg
        (Int.cast_nonpos.mpr (le_of_not_ge hh)) sc64_pos_r.le)
      refine le_trans ?_ h2
      simpa using mul_le_mul_of_nonpos_left h0 hq0


structure Frame where
  offset : ℕ
  yDn : ℕ
  yUp : ℕ
  gDn : ℕ
  gUp : ℕ
  tmDn : ℕ
  tmUp : ℕ
  other : ℕ
  anchor : ℕ → ℕ

private def Frame.hyperbolic (f : Frame) (blk : OuterBlock) : ℕ × ℕ :=
  let zMax := max (max (natAbsDiff f.yUp blk.mLo) (natAbsDiff f.yDn blk.mLo))
                  (max (natAbsDiff f.yUp blk.mHi) (natAbsDiff f.yDn blk.mHi))
  coshSinhcFast (mul64Up zMax blk.rMax)

private def Frame.distanceWith (f : Frame) (blk : OuterBlock) (ch sh : ℕ) : ℕ :=
  let mm := ((blk.mLo + blk.mHi) >>> 1) - f.offset
  let mr := mrefOfMid mm + f.offset
  let eRef := erefOfMid mm (f.anchor MREF0) (f.anchor MREF1) (f.anchor MREF2)
    (f.anchor MREF3) (f.anchor MREF4) (f.anchor MREF5)
    (f.anchor MREF6) (f.anchor MREF7) (f.anchor MREF8)
  let uUp := (zivMul ((f.yDn : ℤ) - (mr : ℤ), (f.yUp : ℤ) - (mr : ℤ))
                     ((blk.mLo : ℤ) - (mr : ℤ), (blk.mHi : ℤ) - (mr : ℤ))).2
  let phUp := mul64Up eRef (expSmallUpZ uUp)
  let qa := zivMul ((f.yDn : ℤ) - (blk.mLo : ℤ), (f.yUp : ℤ) - (blk.mLo : ℤ))
                     ((blk.mLo : ℤ) - (f.gUp : ℤ), (blk.mLo : ℤ) - (f.gDn : ℤ))
  let qb := zivMul ((f.yDn : ℤ) - (blk.mHi : ℤ), (f.yUp : ℤ) - (blk.mHi : ℤ))
                     ((blk.mHi : ℤ) - (f.gUp : ℤ), (blk.mHi : ℤ) - (f.gDn : ℤ))
  let qLo := min qa.1 qb.1
  let qHi0 := max qa.2 qb.2
  let qHi := if blk.mLo ≤ f.tmUp && f.tmDn ≤ blk.mHi then
               let yg := max (natAbsDiff f.yUp f.gDn) (natAbsDiff f.yDn f.gUp)
               max qHi0 (((mul64Up yg yg + 3) >>> 2 : ℕ) : ℤ)
               else qHi0
  let upV : ℤ := (ch : ℤ) + (if 0 ≤ qHi then (mul64Up qHi.toNat sh : ℤ) else qHi)
  let loV : ℤ := SC64Z + (if qLo < 0 then -((mul64Up (-qLo).toNat sh : ℕ) : ℤ) else qLo)
  let fac := max upV.natAbs loV.natAbs
  mul64Up phUp fac + f.other

def Frame.distance (f : Frame) (blk : OuterBlock) : ℕ :=
  f.distanceWith blk (f.hyperbolic blk).1 (f.hyperbolic blk).2

def Frame.term (f : Frame) (blk : OuterBlock) : ℕ :=
  mul64Up blk.wUp (mul64Up (f.distance blk) (f.distance blk))

def Frame.total (f : Frame) (bs : List OuterBlock) :=
  ∑ i ∈ Finset.range bs.length, f.term (bs.getD i ⟨0, 0, 0, 0⟩)

set_option maxRecDepth 8192
set_option maxHeartbeats 1500000

theorem selected_anchor (e : ℕ → ℕ) (m : ℕ) :
    erefOfMid m (e MREF0) (e MREF1) (e MREF2) (e MREF3) (e MREF4) (e MREF5)
        (e MREF6) (e MREF7) (e MREF8) = e (mrefOfMid m) := by
  unfold erefOfMid mrefOfMid
  split_ifs <;> rfl

private theorem reflected {y g u v lo K : ℝ} {other : ℕ}
    (hy0 : 0 ≤ y) (hy : y ≤ 72) (hg0 : 0 ≤ g) (hg : g ≤ 60)
    (hlo : 0 ≤ lo) (hu : u ∈ Icc lo 55) (hv : v ∈ Icc lo 55) (hk : 0 ≤ K)
    (hother : K * (15000 * phi (y + lo)) ≤ val64 other) :
    K * |(-u - g) * phi (y + u) - (-v - g) * phi (y + v)| ≤ val64 other * |u - v| := by
  have hmvt : |(-u - g) * phi (y + u) - (-v - g) * phi (y + v)| ≤
      15000 * phi (y + lo) * |u - v| := by
    refine mvt_abs_sub_le (hasDerivAt_q2 y g) fun w hw => ?_
    obtain ⟨hw1, hw2⟩ := uIcc_subset_Icc hu hv hw
    have hw0 := hlo.trans hw1
    have hc : |(w + g) * (y + w) - 1| ≤ 15000 := by
      have h1 := mul_nonneg (add_nonneg hw0 hg0) (add_nonneg hy0 hw0)
      have h2 := mul_le_mul (show w + g ≤ 115 by linarith)
        (show y + w ≤ 127 by linarith) (add_nonneg hy0 hw0) (by norm_num)
      rw [abs_le]
      constructor <;> linarith only [h1, h2]
    have hp : phi (y + w) ≤ phi (y + lo) := by
      rw [phi_exp (y + w), phi_exp (y + lo)]
      exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by
        linarith only [pow_le_pow_left₀ (add_nonneg hy0 hlo) (add_le_add le_rfl hw1) 2]))
        (phi_pos 0).le
    rw [abs_mul, abs_of_pos (phi_pos _)]
    exact mul_le_mul hc hp (phi_pos _).le (by norm_num)
  refine (mul_le_mul_of_nonneg_left hmvt hk).trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right hother (abs_nonneg _)


private theorem direct {K y g u v : ℝ} {ph fac : ℕ} (hk : 0 ≤ K)
    (hph : K * phi (y - (u + v) / 2) ≤ val64 ph)
    (hfac : let m := (u + v) / 2
            let x := (y - m) * ((u - v) / 2)
            |Real.cosh x + (y - m) * (m - g) * sinhc x| ≤ val64 fac) :
    K * |(u - g) * phi (y - u) - (v - g) * phi (y - v)| ≤
      val64 (mul64Up ph fac) * |u - v| := by
  let m := (u + v) / 2
  let x := (y - m) * ((u - v) / 2)
  let b := Real.cosh x + (y - m) * (m - g) * sinhc x
  let w := Real.exp (-(((u - v) / 2) ^ 2 / 2))
  have hw : w ≤ 1 := Real.exp_le_one_iff.mpr (neg_nonpos.mpr (by positivity))
  rw [band6_q1_diff_eq, abs_mul, abs_mul, abs_mul,
    abs_of_pos (phi_pos _), abs_of_pos (Real.exp_pos _)]
  have hb : |b| ≤ val64 fac := hfac
  have hh := (mul_le_mul hph hb (abs_nonneg _) (val64_nonneg _)).trans (mul64Up_ge _ _)
  calc
    K * (|u - v| * phi (y - m) * w * |b|) =
        K * phi (y - m) * |b| * |u - v| * w := by ring
    _ ≤ K * phi (y - m) * |b| * |u - v| :=
      mul_le_of_le_one_right (by have := (phi_pos (y - m)).le; positivity) hw
    _ ≤ _ := mul_le_mul_of_nonneg_right hh (abs_nonneg _)

structure Frame.Valid (f : Frame) (y g lo K : ℝ) : Prop where
  y1 : val64 f.yDn ≤ y
  y2 : y ≤ val64 f.yUp
  g1 : val64 f.gDn ≤ g
  g2 : g ≤ val64 f.gUp
  t1 : val64 f.tmDn ≤ (y + g) / 2
  t2 : (y + g) / 2 ≤ val64 f.tmUp
  ymax : y ≤ 72
  gmax : g ≤ 60
  lo0 : 0 ≤ lo
  nonneg : 0 ≤ K
  other : K * (15000 * phi (y + lo)) ≤ val64 f.other
  reference : ∀ m, K * phi (y - val64 (mrefOfMid m + f.offset)) ≤
    val64 (f.anchor (mrefOfMid m))

def Frame.Check (f : Frame) (a b : ℕ) (blk : OuterBlock) : Prop :=
  OuterBounds.check a b (mrefOfMid (((blk.mLo + blk.mHi) >>> 1) - f.offset) + f.offset)
    blk = true

private theorem anchored (y m r : ℝ) : phi (y - m) = phi (y - r) *
    Real.exp ((y - r) * (m - r) - (m - r)^2 / 2) := by
  rw [phi_exp (y - m), phi_exp (y - r), mul_assoc, ← Real.exp_add]
  congr 2
  ring

theorem Frame.step {f : Frame} {y g lo K u v : ℝ} {a b : ℕ} {blk : OuterBlock}
    (hf : f.Valid y g lo K) (ha : a ≤ f.yDn) (hb : f.yUp ≤ b) (hc : f.Check a b blk)
    (hu : u ∈ Icc lo 55) (hv : v ∈ Icc lo 55)
    (hm1 : val64 blk.mLo ≤ (u + v) / 2) (hm2 : (u + v) / 2 ≤ val64 blk.mHi)
    (hr : |u - v| / 2 ≤ val64 blk.rMax) :
    K * |Frozen.residual y g u - Frozen.residual y g v| ≤ val64 (f.distance blk) * |u - v| := by
  let m := (u + v) / 2
  let mm := ((blk.mLo + blk.mHi) >>> 1) - f.offset
  let mr := mrefOfMid mm + f.offset
  let uUp := (zivMul ((f.yDn : ℤ) - (mr : ℤ), (f.yUp : ℤ) - (mr : ℤ))
    ((blk.mLo : ℤ) - (mr : ℤ), (blk.mHi : ℤ) - (mr : ℤ))).2
  let z := max (max (natAbsDiff f.yUp blk.mLo) (natAbsDiff f.yDn blk.mLo))
    (max (natAbsDiff f.yUp blk.mHi) (natAbsDiff f.yDn blk.mHi))
  have hy : f.yDn ≤ f.yUp := by
    have h := hf.y1.trans hf.y2
    unfold val64 at h
    exact_mod_cast (div_le_div_iff_of_pos_right sc64_pos_r).mp h
  obtain ⟨hu2, hz2⟩ := OuterBounds.check_sound ha hy hb (mr := mr) (blk := blk) hc
  have hph : K * phi (y - m) ≤
      val64 (mul64Up (f.anchor (mrefOfMid mm)) (expSmallUpZ uUp)) := by
    have hmem := zivMul_mem (zivOfNatDiff_mem hf.y1 hf.y2 (le_refl (val64 mr))
      (le_refl (val64 mr))) (zivOfNatDiff_mem hm1 hm2 (le_refl (val64 mr)) (le_refl (val64 mr)))
    have hex : Real.exp ((y - val64 mr) * (m - val64 mr) - (m - val64 mr)^2 / 2) ≤
        val64 (expSmallUpZ uUp) :=
      expSmallUpZ_ge ((sub_le_self _ (by positivity)).trans hmem.2) hu2
    rw [anchored y m (val64 mr), ← mul_assoc]
    exact (mul_le_mul (hf.reference mm) hex (Real.exp_pos _).le
      (val64_nonneg _)).trans (mul64Up_ge _ _)
  have hx : |(y - m) * ((u - v) / 2)| ≤ val64 (mul64Up z blk.rMax) := by
    rw [abs_mul, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    exact (mul_le_mul (natAbsDiff_max_ge hf.y1 hf.y2 hm1 hm2) hr
      (by positivity) (val64_nonneg _)).trans (mul64Up_ge _ _)
  have hq := quadratic_range hf.y1 hf.y2 hf.g1 hf.g2 hf.t1 hf.t2 hm1 hm2
  have hmain := direct (u := u) (v := v) (g := g) hf.nonneg hph (factor hq hx hz2)
  have hneg := reflected ((val64_nonneg _).trans hf.y1) hf.ymax
    ((val64_nonneg _).trans hf.g1) hf.gmax hf.lo0 hu hv hf.nonneg hf.other
  have he : Frozen.residual y g u - Frozen.residual y g v =
      ((u - g) * phi (y - u) - (v - g) * phi (y - v)) +
      ((-u - g) * phi (y + u) - (-v - g) * phi (y + v)) := by
    unfold Frozen.residual Panel.term
    rw [sub_neg_eq_add, sub_neg_eq_add]
    ring
  rw [he]
  refine (mul_le_mul_of_nonneg_left (abs_add_le _ _) hf.nonneg).trans ?_
  simp only [Frame.distance, Frame.distanceWith, selected_anchor, val64_add]
  rw [add_mul, mul_add]
  exact add_le_add hmain hneg

def Frame.loop (f : Frame) :=
  outerBlocksLoop f.offset f.yDn f.yUp f.gDn f.gUp f.tmDn f.tmUp f.other
    (f.anchor MREF0) (f.anchor MREF1) (f.anchor MREF2) (f.anchor MREF3) (f.anchor MREF4)
    (f.anchor MREF5) (f.anchor MREF6) (f.anchor MREF7) (f.anchor MREF8)

/-- The evaluator threads an accumulator through the blocks. Separating the
two numerical functions makes the list identity independent of any fixed-point
calculation. -/
private def foldBins (h : OuterBlock → ℕ × ℕ) (g : OuterBlock → ℕ → ℕ → ℕ) :
    List OuterBlock → ℕ → ℕ
  | [], acc => acc
  | blk :: blks, acc =>
    match h blk with
    | (ch, sh) => foldBins h g blks (acc + g blk ch sh)

private theorem fold_sum (h : OuterBlock → ℕ × ℕ) (g : OuterBlock → ℕ → ℕ → ℕ)
    (bs : List OuterBlock) (acc : ℕ) :
    foldBins h g bs acc = acc + ∑ i ∈ Finset.range bs.length,
      let b := bs.getD i ⟨0, 0, 0, 0⟩
      g b (h b).1 (h b).2 := by
  induction bs generalizing acc with
  | nil => simp [foldBins]
  | cons b bs ih =>
    rw [foldBins, List.length_cons, Finset.sum_range_succ']
    simp only [List.getD_cons_zero, List.getD_cons_succ]
    cases h b
    rw [ih]
    simp only [add_assoc, add_comm]

private def Frame.weighted (f : Frame) (blk : OuterBlock) (ch sh : ℕ) :=
  let d := Frame.distanceWith f blk ch sh
  mul64Up blk.wUp (mul64Up d d)

/- Compare the recursion bodies before reducing any of the arithmetic.
The auxiliary lemmas keep the kernel from normalizing the nested fixed-point
operations when checking congruence of the two list recursors. -/
private theorem Frame.fold_eq (f : Frame) : f.loop = foldBins (Frame.hyperbolic f) f.weighted := by
  delta Frame.loop outerBlocksLoop Frame.hyperbolic Frame.weighted Frame.distanceWith
  generalize mul64Up = up
  generalize zivMul = imul
  generalize expSmallUpZ = expU
  generalize coshSinhcFast = hyp
  delta foldBins
  as_aux_lemma =>
    funext l n
    apply congrFun
    generalize List.brecOn (motive := fun _ => ℕ → ℕ) l = recursor
    apply congrArg
    as_aux_lemma =>
      funext bs r k
      cases bs with
      | nil => rfl
      | cons b bs =>
        as_aux_lemma =>
          delta ValueSecondMatrix.SiteEval.outerBlocksLoop.match_3 foldBins.match_3
          delta ValueSecondMatrix.SiteEval.outerBlocksLoop.match_1 foldBins.match_1
          dsimp only

private theorem first_fold (yd yu gd gu td tu other : ℕ) (e : ℕ → ℕ) :
    ValueFirstMatrix.SiteEval.outerBlocksLoop yd yu gd gu td tu other
      (e MREF0) (e MREF1) (e MREF2) (e MREF3) (e MREF4) (e MREF5)
      (e MREF6) (e MREF7) (e MREF8) =
    foldBins (Frame.hyperbolic ⟨0, yd, yu, gd, gu, td, tu, other, e⟩)
      (Frame.weighted ⟨0, yd, yu, gd, gu, td, tu, other, e⟩) := by
  delta ValueFirstMatrix.SiteEval.outerBlocksLoop Frame.hyperbolic Frame.weighted Frame.distanceWith
  generalize mul64Up = up
  generalize zivMul = imul
  generalize expSmallUpZ = expU
  generalize coshSinhcFast = hyp
  delta foldBins
  as_aux_lemma =>
    funext l n
    apply congrFun
    generalize List.brecOn (motive := fun _ => ℕ → ℕ) l = recursor
    apply congrArg
    as_aux_lemma =>
      funext bs r k
      cases bs with
      | nil => rfl
      | cons b bs =>
        as_aux_lemma =>
          delta ValueFirstMatrix.SiteEval.outerBlocksLoop.match_3 foldBins.match_3
          delta ValueFirstMatrix.SiteEval.outerBlocksLoop.match_1 foldBins.match_1
          simp only [Nat.sub_zero, Nat.add_zero]

theorem Frame.loop_sum (f : Frame) (bs : List OuterBlock) (acc : ℕ) :
    f.loop bs acc = acc + f.total bs := by
  rw [Frame.fold_eq]
  exact fold_sum (Frame.hyperbolic f) f.weighted bs acc

theorem first_loop (yd yu gd gu td tu other : ℕ) (e : ℕ → ℕ) (bs : List OuterBlock) (acc : ℕ) :
    ValueFirstMatrix.SiteEval.outerBlocksLoop yd yu gd gu td tu other
      (e MREF0) (e MREF1) (e MREF2) (e MREF3) (e MREF4) (e MREF5)
      (e MREF6) (e MREF7) (e MREF8) bs acc =
      acc + Frame.total ⟨0, yd, yu, gd, gu, td, tu, other, e⟩ bs := by
  rw [first_fold]
  exact fold_sum _ _ bs acc


end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.Exterior
