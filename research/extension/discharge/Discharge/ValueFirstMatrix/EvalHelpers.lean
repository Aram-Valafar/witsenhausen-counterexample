import Discharge.ValueFirstMatrix.SiteEval
import Discharge.ValueFirstMatrix.Analytic
import Discharge.ValueFirstMatrix.Geometry
import Discharge.ValueFirstMatrix.Certificates
import Discharge.ValueFirstMatrix.Band6Cert

/-! Fixed-point interval bounds, polynomial remainder estimates, and certified
brackets for the reference receiver on the first grid. -/

open MeasureTheory ProbabilityTheory Function Filter Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.EvalHelpers

open Witsenhausen.Anchor Witsenhausen.Anchor.Frozen
open Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.ValueFirstWitness
open Witsenhausen.Anchor.Discharge.ValueFirstSheetR
open Witsenhausen.Anchor.Discharge.ValueFirstPrice
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Data
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.SiteEval
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Analytic
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Geometry
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Certificates
open Witsenhausen.Anchor.Discharge.ValueFirstMatrix.Band6Cert

set_option maxRecDepth 2048
set_option maxHeartbeats 2000000

/-! Basic `val64` & `ℤ × ℤ` Interval Soundness -/

theorem sc64_pos_r : (0 : ℝ) < (SC64 : ℝ) := by unfold SC64; norm_num
theorem sc64z_eq : (SC64Z : ℝ) = (SC64 : ℝ) := by unfold SC64Z SC64; norm_num
theorem sc64z_pos : (0 : ℤ) < SC64Z := by decide

theorem val64_mono {a b : ℕ} (h : a ≤ b) : val64 a ≤ val64 b :=
  div_le_div_of_nonneg_right (Nat.cast_le.mpr h) sc64_pos_r.le

theorem val64_add (a b : ℕ) : val64 (a + b) = val64 a + val64 b := by
  unfold val64; push_cast; ring

theorem val64_sub {a b : ℕ} (h : b ≤ a) : val64 (a - b) = val64 a - val64 b := by
  unfold val64; rw [Nat.cast_sub h, sub_div]

theorem val64_mul_nat (n a : ℕ) : val64 (n * a) = (n : ℝ) * val64 a := by
  unfold val64; push_cast; ring

theorem val64_nat_mul_sc64 (n : ℕ) : val64 (n * SC64) = (n : ℝ) := by
  rw [val64_mul_nat, val64_one, mul_one]

theorem shift16_ceil_ge (m : ℕ) :
    val64 m ≤ (((m + 65535) >>> 16 : ℕ) : ℝ) / (2 : ℝ) ^ 48 := by
  unfold val64
  have h1 : m ≤ ((m + 65535) >>> 16) * 2 ^ 16 := by
    rw [Nat.shiftRight_eq_div_pow]
    have hd := Nat.div_add_mod (m + 65535) (2 ^ 16)
    have hm := Nat.mod_lt (m + 65535) (by norm_num : 0 < 2 ^ 16)
    rw [mul_comm] at hd; omega
  have hR : (m : ℝ) ≤ (((m + 65535) >>> 16 : ℕ) : ℝ) * (2 : ℝ) ^ 16 := by exact_mod_cast h1
  have hsc : (SC64 : ℝ) = (2 : ℝ) ^ 48 * (2 : ℝ) ^ 16 := by unfold SC64; norm_num
  rw [hsc, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [show (0 : ℝ) < (2 : ℝ) ^ 48 by positivity]

theorem natAbsDiff_real (a b : ℕ) : val64 (natAbsDiff a b) = |val64 a - val64 b| := by
  unfold natAbsDiff
  split_ifs with h
  · rw [val64_sub h, abs_of_nonneg (sub_nonneg.mpr (val64_mono h))]
  · have hle : a ≤ b := by omega
    rw [val64_sub hle, abs_of_nonpos (sub_nonpos.mpr (val64_mono hle)), neg_sub]

theorem natAbsDiff_max_ge {aLo aHi bLo bHi : ℕ} {x y : ℝ}
    (hx1 : val64 aLo ≤ x) (hx2 : x ≤ val64 aHi)
    (hy1 : val64 bLo ≤ y) (hy2 : y ≤ val64 bHi) :
    |x - y| ≤ val64 (max (max (natAbsDiff aHi bLo) (natAbsDiff aLo bLo))
                         (max (natAbsDiff aHi bHi) (natAbsDiff aLo bHi))) := by
  have h1 : val64 (natAbsDiff aHi bLo) ≤ val64 (max (max (natAbsDiff aHi bLo) (natAbsDiff aLo bLo))
      (max (natAbsDiff aHi bHi) (natAbsDiff aLo bHi))) :=
    val64_mono ((le_max_left _ _).trans (le_max_left _ _))
  have h2 : val64 (natAbsDiff aLo bHi) ≤ val64 (max (max (natAbsDiff aHi bLo) (natAbsDiff aLo bLo))
      (max (natAbsDiff aHi bHi) (natAbsDiff aLo bHi))) :=
    val64_mono ((le_max_right _ _).trans (le_max_right _ _))
  rw [natAbsDiff_real] at h1 h2
  rw [abs_le]; constructor <;> linarith [le_abs_self (val64 aHi - val64 bLo), neg_le_abs (val64 aLo - val64 bHi)]

theorem dist_box_min_le {aLo aHi bLo bHi : ℕ} {x y : ℝ}
    (hx1 : val64 aLo ≤ x) (hx2 : x ≤ val64 aHi)
    (hy1 : val64 bLo ≤ y) (hy2 : y ≤ val64 bHi) :
    val64 (max (aLo - bHi) (bLo - aHi)) ≤ |x - y| := by
  have h1 : val64 (aLo - bHi) ≤ |x - y| := by
    by_cases h : bHi ≤ aLo
    · rw [val64_sub h]; exact le_trans (by linarith) (le_abs_self (x - y))
    · rw [Nat.sub_eq_zero_of_le (by omega), val64_zero]; exact abs_nonneg _
  have h2 : val64 (bLo - aHi) ≤ |x - y| := by
    by_cases h : aHi ≤ bLo
    · rw [val64_sub h]; exact le_trans (by linarith) (neg_le_abs (x - y))
    · rw [Nat.sub_eq_zero_of_le (by omega), val64_zero]; exact abs_nonneg _
  rcases max_choice (aLo - bHi) (bLo - aHi) with hm | hm <;> rw [hm]
  · exact h1
  · exact h2

def zivMem (a : ℤ × ℤ) (x : ℝ) : Prop :=
  (a.1 : ℝ) / (SC64 : ℝ) ≤ x ∧ x ≤ (a.2 : ℝ) / (SC64 : ℝ)

theorem snatToZ_real (s : SNat) : (snatToZ s : ℝ) / (SC64 : ℝ) = s.toReal := by
  unfold snatToZ SNat.toReal val64
  cases s.isNeg <;> simp [neg_div]

theorem sivToZiv_mem {a : SIv} {x : ℝ} (h : a.mem x) : zivMem (sivToZiv a) x := by
  unfold zivMem sivToZiv; rw [snatToZ_real, snatToZ_real]; exact h

theorem zivZero_mem : zivMem zivZero 0 := by simp [zivMem, zivZero]

theorem zivOne_mem : zivMem zivOne 1 := by
  simp only [zivMem, zivOne, sc64z_eq, div_self sc64_pos_r.ne', le_refl, and_self]

theorem zivOfNat_mem {lo hi : ℕ} {x : ℝ} (h1 : val64 lo ≤ x) (h2 : x ≤ val64 hi) :
    zivMem ((lo : ℤ), (hi : ℤ)) x := by
  simpa [zivMem, val64] using And.intro h1 h2

theorem zivOfNatDiff_mem {aLo aHi bLo bHi : ℕ} {x y : ℝ}
    (hx1 : val64 aLo ≤ x) (hx2 : x ≤ val64 aHi)
    (hy1 : val64 bLo ≤ y) (hy2 : y ≤ val64 bHi) :
    zivMem ((aLo : ℤ) - (bHi : ℤ), (aHi : ℤ) - (bLo : ℤ)) (x - y) := by
  unfold zivMem; unfold val64 at hx1 hx2 hy1 hy2
  push_cast; rw [sub_div, sub_div]; exact ⟨by linarith, by linarith⟩

theorem zivAdd_mem {a b : ℤ × ℤ} {x y : ℝ} (hx : zivMem a x) (hy : zivMem b y) :
    zivMem (zivAdd a b) (x + y) := by
  unfold zivMem zivAdd at *; push_cast; rw [add_div, add_div]; exact ⟨by linarith, by linarith⟩

theorem zivSub_mem {a b : ℤ × ℤ} {x y : ℝ} (hx : zivMem a x) (hy : zivMem b y) :
    zivMem (zivSub a b) (x - y) := by
  unfold zivMem zivSub at *; push_cast; rw [sub_div, sub_div]; exact ⟨by linarith, by linarith⟩

theorem zivNeg_mem {a : ℤ × ℤ} {x : ℝ} (hx : zivMem a x) :
    zivMem (zivNeg a) (-x) := by
  unfold zivMem zivNeg at *; push_cast; rw [neg_div, neg_div]; exact ⟨by linarith, by linarith⟩

theorem zivScale2_mem {a : ℤ × ℤ} {x : ℝ} (hx : zivMem a x) :
    zivMem (zivScale2 a) (2 * x) := by
  unfold zivMem zivScale2 at *; push_cast; rw [mul_div_assoc, mul_div_assoc]; exact ⟨by linarith, by linarith⟩

private theorem int_ediv_le_div (a d : ℤ) (hd : 0 < d) :
    ((a / d : ℤ) : ℝ) ≤ (a : ℝ) / (d : ℝ) := by
  have h1 := Int.mul_ediv_add_emod a d
  have h2 : 0 ≤ a % d := Int.emod_nonneg a (by omega)
  have hR1 : (d : ℝ) * ((a / d : ℤ) : ℝ) + ((a % d : ℤ) : ℝ) = (a : ℝ) := by exact_mod_cast h1
  have hR2 : (0 : ℝ) ≤ ((a % d : ℤ) : ℝ) := by exact_mod_cast h2
  have hdR : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  rw [le_div_iff₀ hdR]; linarith

private theorem div_le_int_ediv_ceil (a d : ℤ) (hd : 0 < d) :
    (a : ℝ) / (d : ℝ) ≤ (((a + d - 1) / d : ℤ) : ℝ) := by
  have h1 := Int.mul_ediv_add_emod (a + d - 1) d
  have h2 : (a + d - 1) % d < d := Int.emod_lt_of_pos _ hd
  have hR1 : (d : ℝ) * (((a + d - 1) / d : ℤ) : ℝ) + (((a + d - 1) % d : ℤ) : ℝ) = (a : ℝ) + (d : ℝ) - 1 := by
    exact_mod_cast h1
  have hR2 : (((a + d - 1) % d : ℤ) : ℝ) ≤ (d : ℝ) - 1 := by
    have : (a + d - 1) % d ≤ d - 1 := by omega
    exact_mod_cast this
  have hdR : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
  rw [div_le_iff₀ hdR]; linarith

theorem zivDiv2_mem {a : ℤ × ℤ} {x : ℝ} (hx : zivMem a x) :
    zivMem (zivDiv2 a) (x / 2) := by
  unfold zivMem zivDiv2 at *
  constructor
  · have h1 := int_ediv_le_div a.1 2 (by decide)
    have h2 := div_le_div_of_nonneg_right h1 sc64_pos_r.le
    rw [div_right_comm] at h2; linarith
  · have h1 := div_le_int_ediv_ceil a.2 2 (by decide)
    have h2 : (((a.2 + 2 - 1) / 2 : ℤ) : ℝ) = (((a.2 + 1) / 2 : ℤ) : ℝ) := by congr 2; omega
    rw [h2] at h1
    have h3 := div_le_div_of_nonneg_right h1 sc64_pos_r.le
    rw [div_right_comm] at h3; linarith

theorem zivWiden_mem {a : ℤ × ℤ} {r : ℕ} {x y : ℝ}
    (hx : zivMem a x) (hxy : |y - x| ≤ val64 r) : zivMem (zivWiden a r) y := by
  unfold zivMem zivWiden at *; unfold val64 at hxy
  push_cast; rw [sub_div, add_div]
  exact ⟨by linarith [(abs_le.mp hxy).1], by linarith [(abs_le.mp hxy).2]⟩

theorem zivAbsUp_ge {a : ℤ × ℤ} {x : ℝ} (hx : zivMem a x) : |x| ≤ val64 (zivAbsUp a) := by
  unfold zivAbsUp val64; rw [abs_le]
  have h1 : (a.1.natAbs : ℝ) ≤ ((max a.1.natAbs a.2.natAbs : ℕ) : ℝ) := by exact_mod_cast le_max_left _ _
  have h2 : (a.2.natAbs : ℝ) ≤ ((max a.1.natAbs a.2.natAbs : ℕ) : ℝ) := by exact_mod_cast le_max_right _ _
  have ha1 : -(a.1.natAbs : ℝ) ≤ (a.1 : ℝ) := by
    have h := Int.cast_le (R := ℝ) |>.mpr (show -(a.1.natAbs : ℤ) ≤ a.1 by omega)
    simpa using h
  have ha2 : (a.2 : ℝ) ≤ (a.2.natAbs : ℝ) := by
    have h := Int.cast_le (R := ℝ) |>.mpr (show a.2 ≤ (a.2.natAbs : ℤ) by omega)
    simpa using h
  have hd1 := div_le_div_of_nonneg_right (by linarith : -((max a.1.natAbs a.2.natAbs : ℕ) : ℝ) ≤ (a.1 : ℝ)) sc64_pos_r.le
  have hd2 := div_le_div_of_nonneg_right (by linarith : (a.2 : ℝ) ≤ ((max a.1.natAbs a.2.natAbs : ℕ) : ℝ)) sc64_pos_r.le
  rw [neg_div] at hd1; exact ⟨hd1.trans hx.1, hx.2.trans hd2⟩

theorem zivPosDn_le {a : ℤ × ℤ} {x : ℝ} (hx : zivMem a x) : val64 (zivPosDn a) ≤ max x 0 := by
  unfold zivPosDn; split_ifs with h
  · unfold val64
    have h1 : ((a.1.toNat : ℕ) : ℝ) = (a.1 : ℝ) := by exact_mod_cast Int.toNat_of_nonneg h
    rw [h1]; exact hx.1.trans (le_max_left _ _)
  · rw [val64_zero]; exact le_max_right _ _

theorem zivPosUp_ge {a : ℤ × ℤ} {x : ℝ} (hx : zivMem a x) : max x 0 ≤ val64 (zivPosUp a) := by
  unfold zivPosUp; split_ifs with h
  · unfold val64
    have h1 : ((a.2.toNat : ℕ) : ℝ) = (a.2 : ℝ) := by exact_mod_cast Int.toNat_of_nonneg h
    rw [h1]; exact max_le hx.2 (div_nonneg (by exact_mod_cast h) sc64_pos_r.le)
  · rw [val64_zero]
    have hle : (a.2 : ℝ) ≤ 0 := by exact_mod_cast (show a.2 ≤ 0 by omega)
    exact max_le (hx.2.trans (div_nonpos_of_nonpos_of_nonneg hle sc64_pos_r.le)) le_rfl

private theorem ziv_floor_mul {u : ℤ} {v : ℝ} (h : (u : ℝ) / ((SC64 : ℝ) * (SC64 : ℝ)) ≤ v) :
    ((u / SC64Z : ℤ) : ℝ) / (SC64 : ℝ) ≤ v := by
  have h1 := int_ediv_le_div u SC64Z sc64z_pos
  rw [sc64z_eq] at h1
  have h2 := div_le_div_of_nonneg_right h1 sc64_pos_r.le
  rw [div_div] at h2; exact h2.trans h

private theorem ziv_ceil_mul {u : ℤ} {v : ℝ} (h : v ≤ (u : ℝ) / ((SC64 : ℝ) * (SC64 : ℝ))) :
    v ≤ (((u + SC64Z_M1) / SC64Z : ℤ) : ℝ) / (SC64 : ℝ) := by
  have h1 := div_le_int_ediv_ceil u SC64Z sc64z_pos
  have heq : u + SC64Z - 1 = u + SC64Z_M1 := by unfold SC64Z SC64Z_M1; omega
  rw [heq, sc64z_eq] at h1
  have h2 := div_le_div_of_nonneg_right h1 sc64_pos_r.le
  rw [div_div] at h2; exact h.trans h2

theorem zivMul_mem {a b : ℤ × ℤ} {x y : ℝ} (hx : zivMem a x) (hy : zivMem b y) :
    zivMem (zivMul a b) (x * y) := by
  have hsc : (0 : ℝ) < (SC64 : ℝ) := sc64_pos_r
  have hsc2 : (0 : ℝ) < (SC64 : ℝ) * (SC64 : ℝ) := mul_pos hsc hsc
  have hax1 : (a.1 : ℝ) ≤ x * (SC64 : ℝ) := (div_le_iff₀ hsc).mp hx.1
  have hax2 : x * (SC64 : ℝ) ≤ (a.2 : ℝ) := (le_div_iff₀ hsc).mp hx.2
  have hby1 : (b.1 : ℝ) ≤ y * (SC64 : ℝ) := (div_le_iff₀ hsc).mp hy.1
  have hby2 : y * (SC64 : ℝ) ≤ (b.2 : ℝ) := (le_div_iff₀ hsc).mp hy.2
  have hxy_eq : x * y = (x * (SC64 : ℝ)) * (y * (SC64 : ℝ)) / ((SC64 : ℝ) * (SC64 : ℝ)) := by
    field_simp [hsc.ne']
  unfold zivMul zivMem; dsimp only
  by_cases hbl : 0 ≤ b.1
  · rw [if_pos hbl]; dsimp only
    have hblR : (0 : ℝ) ≤ (b.1 : ℝ) := by exact_mod_cast hbl
    have hy0 : 0 ≤ y * (SC64 : ℝ) := hblR.trans hby1
    constructor
    · refine ziv_floor_mul ?_; rw [hxy_eq]; refine div_le_div_of_nonneg_right ?_ hsc2.le
      by_cases hal : 0 ≤ a.1
      · rw [if_pos hal]; have halR : (0 : ℝ) ≤ (a.1 : ℝ) := by exact_mod_cast hal
        push_cast; nlinarith
      · rw [if_neg hal]; have halR : (a.1 : ℝ) ≤ 0 := by exact_mod_cast (show a.1 ≤ 0 by omega)
        push_cast; nlinarith
    · refine ziv_ceil_mul ?_; rw [hxy_eq]; refine div_le_div_of_nonneg_right ?_ hsc2.le
      by_cases hah : 0 ≤ a.2
      · rw [if_pos hah]; have hahR : (0 : ℝ) ≤ (a.2 : ℝ) := by exact_mod_cast hah
        push_cast; nlinarith
      · rw [if_neg hah]; have hahR : (a.2 : ℝ) ≤ 0 := by exact_mod_cast (show a.2 ≤ 0 by omega)
        push_cast; nlinarith
  · rw [if_neg hbl]
    by_cases hbh : b.2 ≤ 0
    · rw [if_pos hbh]; dsimp only
      have hbhR : (b.2 : ℝ) ≤ 0 := by exact_mod_cast hbh
      have hy0 : y * (SC64 : ℝ) ≤ 0 := hby2.trans hbhR
      constructor
      · refine ziv_floor_mul ?_; rw [hxy_eq]; refine div_le_div_of_nonneg_right ?_ hsc2.le
        by_cases hah : 0 ≤ a.2
        · rw [if_pos hah]; have hahR : (0 : ℝ) ≤ (a.2 : ℝ) := by exact_mod_cast hah
          push_cast; nlinarith
        · rw [if_neg hah]; have hahR : (a.2 : ℝ) ≤ 0 := by exact_mod_cast (show a.2 ≤ 0 by omega)
          push_cast; nlinarith
      · refine ziv_ceil_mul ?_; rw [hxy_eq]; refine div_le_div_of_nonneg_right ?_ hsc2.le
        by_cases hal : 0 ≤ a.1
        · rw [if_pos hal]; have halR : (0 : ℝ) ≤ (a.1 : ℝ) := by exact_mod_cast hal
          push_cast; nlinarith
        · rw [if_neg hal]; have halR : (a.1 : ℝ) ≤ 0 := by exact_mod_cast (show a.1 ≤ 0 by omega)
          push_cast; nlinarith
    · rw [if_neg hbh]; dsimp only
      constructor
      · refine ziv_floor_mul ?_; rw [hxy_eq]; refine div_le_div_of_nonneg_right ?_ hsc2.le
        rw [Int.cast_min, Int.cast_min, Int.cast_min]; push_cast
        have hmin : min (min ((a.1 : ℝ) * (b.1 : ℝ)) ((a.1 : ℝ) * (b.2 : ℝ)))
                        (min ((a.2 : ℝ) * (b.1 : ℝ)) ((a.2 : ℝ) * (b.2 : ℝ))) ≤
                    (x * (SC64 : ℝ)) * (y * (SC64 : ℝ)) := by
          rcases le_total 0 (y * (SC64 : ℝ)) with hy0 | hy0
          · have h1 : (a.1 : ℝ) * (y * (SC64 : ℝ)) ≤ (x * (SC64 : ℝ)) * (y * (SC64 : ℝ)) := by nlinarith
            rcases le_total 0 (a.1 : ℝ) with ha0 | ha0
            · exact (min_le_left _ _).trans ((min_le_left _ _).trans (by nlinarith))
            · exact (min_le_left _ _).trans ((min_le_right _ _).trans (by nlinarith))
          · have h1 : (a.2 : ℝ) * (y * (SC64 : ℝ)) ≤ (x * (SC64 : ℝ)) * (y * (SC64 : ℝ)) := by nlinarith
            rcases le_total 0 (a.2 : ℝ) with ha0 | ha0
            · exact (min_le_right _ _).trans ((min_le_left _ _).trans (by nlinarith))
            · exact (min_le_right _ _).trans ((min_le_right _ _).trans (by nlinarith))
        exact hmin
      · refine ziv_ceil_mul ?_; rw [hxy_eq]; refine div_le_div_of_nonneg_right ?_ hsc2.le
        rw [Int.cast_max, Int.cast_max, Int.cast_max]; push_cast
        rcases le_total 0 (y * (SC64 : ℝ)) with hy0 | hy0
        · have h1 : (x * (SC64 : ℝ)) * (y * (SC64 : ℝ)) ≤ (a.2 : ℝ) * (y * (SC64 : ℝ)) := by nlinarith
          rcases le_total 0 (a.2 : ℝ) with ha0 | ha0
          · exact (by nlinarith : _ ≤ (a.2 : ℝ) * (b.2 : ℝ)).trans ((le_max_right _ _).trans (le_max_right _ _))
          · exact (by nlinarith : _ ≤ (a.2 : ℝ) * (b.1 : ℝ)).trans ((le_max_left _ _).trans (le_max_right _ _))
        · have h1 : (x * (SC64 : ℝ)) * (y * (SC64 : ℝ)) ≤ (a.1 : ℝ) * (y * (SC64 : ℝ)) := by nlinarith
          rcases le_total 0 (a.1 : ℝ) with ha0 | ha0
          · exact (by nlinarith : _ ≤ (a.1 : ℝ) * (b.2 : ℝ)).trans ((le_max_right _ _).trans (le_max_left _ _))
          · exact (by nlinarith : _ ≤ (a.1 : ℝ) * (b.1 : ℝ)).trans ((le_max_left _ _).trans (le_max_left _ _))

theorem zivMulPos_mem {a : ℤ × ℤ} {lo hi : ℕ} {x y : ℝ}
    (hx : zivMem a x) (hy1 : val64 lo ≤ y) (hy2 : y ≤ val64 hi) :
    zivMem (zivMulPos a lo hi) (x * y) := by
  have heq : zivMulPos a lo hi = zivMul a ((lo : ℤ), (hi : ℤ)) := by
    unfold zivMulPos zivMul; simp
  rw [heq]; exact zivMul_mem hx (zivOfNat_mem hy1 hy2)

/-! `expPoly6`, `expSmallUpZ`, and `coshSinhcFast` Soundness -/

private theorem hdiv_up_sc64 (n d : ℕ) (hd : 0 < d) :
    val64 n / (d : ℝ) ≤ val64 ((n + d - 1) / d) := by
  unfold val64; rw [div_right_comm]
  refine div_le_div_of_nonneg_right ?_ sc64_pos_r.le
  have hceil : n ≤ ((n + d - 1) / d) * d := by
    have h1 := Nat.div_add_mod (n + d - 1) d; have h2 := Nat.mod_lt (n + d - 1) hd
    rw [mul_comm] at h1; omega
  have hR : (n : ℝ) ≤ (((n + d - 1) / d : ℕ) : ℝ) * (d : ℝ) := by exact_mod_cast hceil
  exact (div_le_iff₀ (Nat.cast_pos.mpr hd)).mpr hR

private theorem expPoly6_aux {x a1 a2 a3 a4 a5 a6 : ℝ}
    (hx0 : 0 ≤ x) (hx1 : x ≤ 1)
    (h1 : x ≤ a1) (h2 : x ^ 2 ≤ a2) (h3 : x ^ 3 ≤ a3)
    (h4 : x ^ 4 ≤ a4) (h5 : x ^ 5 ≤ a5) (h6 : x ^ 6 ≤ a6) :
    Real.exp x ≤ 1 + a1 + a2 / 2 + a3 / 6 + a4 / 24 + a5 / 120 + a6 / 300 := by
  have hb := (abs_le.mp (Real.exp_bound (x := x) (n := 6) (by rw [abs_of_nonneg hx0]; exact hx1) (by norm_num))).2
  rw [abs_of_nonneg hx0] at hb
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, zero_add] at hb
  norm_num at hb
  have hx6 : (7 : ℝ) / 4320 * x ^ 6 ≤ x ^ 6 / 300 := by linarith [pow_nonneg hx0 6]
  linarith

theorem expPoly6_ge {u : ℕ} {x : ℝ} (hx0 : 0 ≤ x) (hxu : x ≤ val64 u) (hu1 : u ≤ SC64) :
    Real.exp x ≤ val64 (expPoly6 u) := by
  have huR : val64 u ≤ 1 := by unfold val64; rw [div_le_one sc64_pos_r]; exact_mod_cast hu1
  have hx1 : x ≤ 1 := hxu.trans huR
  have hx2 : x ^ 2 ≤ val64 (mul64Up u u) := by
    rw [sq]; exact (mul_le_mul hxu hxu hx0 (val64_nonneg u)).trans (mul64Up_ge u u)
  have hx3 : x ^ 3 ≤ val64 (mul64Up (mul64Up u u) u) := by
    rw [pow_succ]; exact (mul_le_mul hx2 hxu hx0 (val64_nonneg _)).trans (mul64Up_ge _ _)
  have hx4 : x ^ 4 ≤ val64 (mul64Up (mul64Up u u) (mul64Up u u)) := by
    rw [show x ^ 4 = x ^ 2 * x ^ 2 by ring]
    exact (mul_le_mul hx2 hx2 (sq_nonneg x) (val64_nonneg _)).trans (mul64Up_ge _ _)
  have hx5 : x ^ 5 ≤ val64 (mul64Up (mul64Up (mul64Up u u) (mul64Up u u)) u) := by
    rw [pow_succ]; exact (mul_le_mul hx4 hxu hx0 (val64_nonneg _)).trans (mul64Up_ge _ _)
  have hx6 : x ^ 6 ≤ val64 (mul64Up (mul64Up (mul64Up u u) (mul64Up u u)) (mul64Up u u)) := by
    rw [show x ^ 6 = x ^ 4 * x ^ 2 by ring]
    exact (mul_le_mul hx4 hx2 (sq_nonneg x) (val64_nonneg _)).trans (mul64Up_ge _ _)
  have hmain := expPoly6_aux hx0 hx1 hxu hx2 hx3 hx4 hx5 hx6
  have hdiv : ∀ (u2 u3 u4 u5 u6 : ℕ),
      1 + val64 u + val64 u2 / 2 + val64 u3 / 6 + val64 u4 / 24 + val64 u5 / 120 + val64 u6 / 300 ≤
      val64 (SC64 + u + (u2 + 1) / 2 + (u3 + 5) / 6 + (u4 + 23) / 24 + (u5 + 119) / 120 + (u6 + 299) / 300) := by
    intro u2 u3 u4 u5 u6
    simp only [val64_add, val64_one]
    have d2 : val64 u2 / 2 ≤ val64 ((u2 + 1) / 2) := by simpa using hdiv_up_sc64 u2 2 (by norm_num)
    have d3 : val64 u3 / 6 ≤ val64 ((u3 + 5) / 6) := by simpa using hdiv_up_sc64 u3 6 (by norm_num)
    have d4 : val64 u4 / 24 ≤ val64 ((u4 + 23) / 24) := by simpa using hdiv_up_sc64 u4 24 (by norm_num)
    have d5 : val64 u5 / 120 ≤ val64 ((u5 + 119) / 120) := by simpa using hdiv_up_sc64 u5 120 (by norm_num)
    have d6 : val64 u6 / 300 ≤ val64 ((u6 + 299) / 300) := by simpa using hdiv_up_sc64 u6 300 (by norm_num)
    linarith
  exact hmain.trans (hdiv _ _ _ _ _)

theorem expSmallUpZ_ge {u : ℤ} {x : ℝ} (hxu : x ≤ (u : ℝ) / (SC64 : ℝ)) (hu2 : u ≤ 2 * SC64Z) :
    Real.exp x ≤ val64 (expSmallUpZ u) := by
  unfold expSmallUpZ
  by_cases h0 : 0 ≤ u
  · rw [if_pos h0]; dsimp only
    have huR : (u : ℝ) / (SC64 : ℝ) = val64 u.toNat := by
      unfold val64; congr 1; exact_mod_cast (Int.toNat_of_nonneg h0).symm
    by_cases h1 : u.toNat ≤ SC64
    · rw [if_pos h1]
      rcases le_total 0 x with hx0 | hx0
      · exact expPoly6_ge hx0 (hxu.trans_eq huR) h1
      · have hge1 : (1 : ℝ) ≤ val64 (expPoly6 u.toNat) := by
          unfold expPoly6; simp only [val64_add, val64_one]
          linarith [val64_nonneg u.toNat, val64_nonneg ((mul64Up u.toNat u.toNat + 1) / 2), val64_nonneg ((mul64Up (mul64Up u.toNat u.toNat) u.toNat + 5) / 6), val64_nonneg ((mul64Up (mul64Up u.toNat u.toNat) (mul64Up u.toNat u.toNat) + 23) / 24), val64_nonneg ((mul64Up (mul64Up (mul64Up u.toNat u.toNat) (mul64Up u.toNat u.toNat)) u.toNat + 119) / 120), val64_nonneg ((mul64Up (mul64Up (mul64Up u.toNat u.toNat) (mul64Up u.toNat u.toNat)) (mul64Up u.toNat u.toNat) + 299) / 300)]
        exact (Real.exp_le_one_iff.mpr hx0).trans hge1
    · rw [if_neg h1]
      have hun2 : u.toNat ≤ 2 * SC64 := by unfold SC64Z at hu2; unfold SC64 at *; omega
      have hh1 : (u.toNat + 1) >>> 1 ≤ SC64 := by rw [Nat.shiftRight_eq_div_pow]; omega
      have hh_ge : val64 u.toNat / 2 ≤ val64 ((u.toNat + 1) >>> 1) := by
        rw [Nat.shiftRight_eq_div_pow]; simpa using hdiv_up_sc64 u.toNat 2 (by norm_num)
      rcases le_total 0 x with hx0 | hx0
      · have he := expPoly6_ge (by linarith : 0 ≤ x / 2) (by linarith [hxu.trans_eq huR]) hh1
        rw [show x = x / 2 + x / 2 by ring, Real.exp_add]
        exact (mul_le_mul he he (Real.exp_pos _).le (val64_nonneg _)).trans (mul64Up_ge _ _)
      · have he : (1 : ℝ) ≤ val64 (expPoly6 ((u.toNat + 1) >>> 1)) := by
          rw [← val64_one]; exact val64_mono (by unfold expPoly6; dsimp only; omega)
        have h1_le : (1 : ℝ) ≤ val64 (mul64Up (expPoly6 ((u.toNat + 1) >>> 1)) (expPoly6 ((u.toNat + 1) >>> 1))) :=
          (by nlinarith : (1 : ℝ) ≤ val64 (expPoly6 ((u.toNat + 1) >>> 1)) * val64 (expPoly6 ((u.toNat + 1) >>> 1))).trans (mul64Up_ge _ _)
        exact (Real.exp_le_one_iff.mpr hx0).trans h1_le
  · rw [if_neg h0]; dsimp only
    set v := (-u).toNat
    have hv_eq : -val64 v = (u : ℝ) / (SC64 : ℝ) := by
      unfold val64 v
      have hpos : 0 ≤ -u := by omega
      have h1 : (((-u).toNat : ℕ) : ℝ) = -(u : ℝ) := by exact_mod_cast Int.toNat_of_nonneg hpos
      rw [h1, neg_div, neg_neg]
    have hxv : val64 v ≤ -x := by linarith
    have hv0 : 0 ≤ val64 v := val64_nonneg v
    have hsum := Real.sum_le_exp_of_nonneg hv0 5
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, zero_add] at hsum
    have hv2 : val64 (mul64Dn v v) ≤ val64 v ^ 2 := by rw [sq]; exact mul64Dn_le v v
    have hv3 : val64 (mul64Dn (mul64Dn v v) v) ≤ val64 v ^ 3 := by
      rw [pow_succ]; exact (mul64Dn_le _ _).trans (mul_le_mul_of_nonneg_right hv2 hv0)
    have hv4 : val64 (mul64Dn (mul64Dn v v) (mul64Dn v v)) ≤ val64 v ^ 4 := by
      rw [show val64 v ^ 4 = val64 v ^ 2 * val64 v ^ 2 by ring]
      exact (mul64Dn_le _ _).trans (mul_le_mul hv2 hv2 (val64_nonneg _) (sq_nonneg _))
    have hfl (n d : ℕ) (hd : 0 < d) : val64 (n / d) ≤ val64 n / (d : ℝ) := by
      unfold val64; rw [div_right_comm]
      refine div_le_div_of_nonneg_right ?_ sc64_pos_r.le
      have hnat : (n / d) * d ≤ n := Nat.div_mul_le_self n d
      have hR : ((n / d : ℕ) : ℝ) * (d : ℝ) ≤ (n : ℝ) := by exact_mod_cast hnat
      exact (le_div_iff₀ (Nat.cast_pos.mpr hd)).mpr hR
    set den := SC64 + v + (mul64Dn v v >>> 1) + mul64Dn (mul64Dn v v) v / 6 + mul64Dn (mul64Dn v v) (mul64Dn v v) / 24
    have hden_pos : 0 < den := by unfold den SC64; omega
    have hden_le : val64 den ≤ Real.exp (val64 v) := by
      unfold den; simp only [val64_add, val64_one]
      have d2 : val64 (mul64Dn v v >>> 1) ≤ val64 (mul64Dn v v) / 2 := by
        rw [Nat.shiftRight_eq_div_pow]; simpa using hfl (mul64Dn v v) 2 (by norm_num)
      have d3 := hfl (mul64Dn (mul64Dn v v) v) 6 (by norm_num)
      have d4 := hfl (mul64Dn (mul64Dn v v) (mul64Dn v v)) 24 (by norm_num)
      norm_num at hsum; linarith
    have hexp_le : Real.exp x ≤ 1 / val64 den := by
      have h1 : Real.exp x ≤ Real.exp (-val64 v) := Real.exp_le_exp.mpr (by linarith)
      rw [Real.exp_neg, ← one_div] at h1
      exact h1.trans (one_div_le_one_div_of_le (div_pos (Nat.cast_pos.mpr hden_pos) sc64_pos_r) hden_le)
    exact hexp_le.trans (by rw [← val64_one]; exact div64Up_ge SC64 den hden_pos)

theorem coshSinhcFast_ge {a : ℕ} {x : ℝ} (hx0 : 0 ≤ x) (hxa : x ≤ val64 a) (ha2 : a ≤ 2 * SC64) :
    Real.cosh x ≤ val64 (coshSinhcFast a).1 ∧
    (if x = 0 then (1 : ℝ) else Real.sinh x / x) ≤ val64 (coshSinhcFast a).2 := by
  unfold coshSinhcFast
  by_cases h1 : a ≤ SC64
  · rw [if_pos h1]
    have hc := coshSinhc64Up_ge hx0 hxa (fun hlt => by omega)
    unfold coshSinhc64Up at hc; rwa [if_pos h1] at hc
  · rw [if_neg h1]
    set h := (a + 1) >>> 1
    have hh1 : h ≤ SC64 := by unfold h; rw [Nat.shiftRight_eq_div_pow]; omega
    have hh_ge : x / 2 ≤ val64 h := by
      have hdiv : val64 a / 2 ≤ val64 h := by
        unfold h; rw [Nat.shiftRight_eq_div_pow]; simpa using hdiv_up_sc64 a 2 (by norm_num)
      linarith
    have hc2 := coshSinhc64Up_ge (a := h) (x := x / 2) (by linarith) hh_ge (fun hlt => by omega)
    unfold coshSinhc64Up at hc2; rw [if_pos hh1] at hc2
    set ch2 := SC64 + (mul64Up h h + 1) / 2 + (mul64Up (mul64Up h h) (mul64Up h h) + 19) / 20
    set sh2 := SC64 + (mul64Up h h + 5) / 6 + (mul64Up (mul64Up h h) (mul64Up h h) + 99) / 100
    dsimp only at hc2 ⊢
    constructor
    · have hch_id : Real.cosh x = 2 * (Real.cosh (x / 2)) ^ 2 - 1 := by
        rw [Real.cosh_eq, Real.cosh_eq]
        have e1 : Real.exp x = Real.exp (x / 2) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; ring
        have e2 : Real.exp (-x) = Real.exp (-(x / 2)) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; ring
        have e3 : Real.exp (x / 2) * Real.exp (-(x / 2)) = 1 := by rw [← Real.exp_add]; simp
        rw [e1, e2]; nlinarith [e3]
      have hsq : (Real.cosh (x / 2)) ^ 2 ≤ val64 (mul64Up ch2 ch2) := by
        rw [sq]; exact (mul_le_mul hc2.1 hc2.1 (Real.cosh_pos _).le (val64_nonneg _)).trans (mul64Up_ge _ _)
      have hge1 : SC64 ≤ 2 * mul64Up ch2 ch2 := by
        have hch1 : SC64 ≤ ch2 := by unfold ch2; omega
        have hm1 : SC64 ≤ mul64Up ch2 ch2 := by
          have : SC64 = mul64Up SC64 SC64 := by decide
          rw [this]; unfold mul64Up; simp only [Nat.shiftRight_eq_div_pow]
          exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul hch1 hch1) _)
        omega
      rw [hch_id, val64_sub hge1, val64_mul_nat, val64_one, Nat.cast_ofNat]
      linarith
    · by_cases hx0' : x = 0
      · subst hx0'; simp only [↓reduceIte]
        have h1_le : (1 : ℝ) ≤ val64 sh2 * val64 ch2 := by
          have hch1 : (1 : ℝ) ≤ val64 ch2 := (Real.one_le_cosh _).trans hc2.1
          have hsh1 : (1 : ℝ) ≤ val64 sh2 := by simpa using hc2.2
          nlinarith
        exact h1_le.trans (mul64Up_ge sh2 ch2)
      · rw [if_neg hx0']
        have hx2ne : x / 2 ≠ 0 := div_ne_zero hx0' (by norm_num)
        rw [if_neg hx2ne] at hc2
        have hsh_id : Real.sinh x / x = (Real.sinh (x / 2) / (x / 2)) * Real.cosh (x / 2) := by
          have := Real.sinh_two_mul (x / 2); rw [show 2 * (x / 2) = x by ring] at this
          rw [this]; field_simp [hx0']
        rw [hsh_id]
        have hsh_nn : 0 ≤ Real.sinh (x / 2) / (x / 2) :=
          div_nonneg (Real.sinh_nonneg_iff.mpr (by linarith)) (by linarith)
        exact (mul_le_mul hc2.2 hc2.1 (Real.cosh_pos _).le (val64_nonneg _)).trans (mul64Up_ge sh2 ch2)

/-! Strict Lower Bound `SC64 / 10^10 ≤ decay64Dn a b` for `a ≤ 20 * b` -/

private def mySqr64Dn (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n + 1 => let s := mySqr64Dn x n; (s * s) >>> 64

private def myTaylor8 (a d : ℕ) : ℕ :=
  let r := a + 8 * d
  let r := a * r + 56 * d * d
  let r := a * r + 336 * d * d * d
  let r := a * r + 1680 * d * d * d * d
  let r := a * r + 6720 * d * d * d * d * d
  let r := a * r + 20160 * d * d * d * d * d * d
  let r := a * r + 40320 * d * d * d * d * d * d * d
  a * r + 40320 * d * d * d * d * d * d * d * d

private def myDecay64Dn (a b : ℕ) : ℕ :=
  if a == 0 then SC64
  else if 50 * b ≤ a then 0
  else
    let d := b <<< 10
    let a2 := a * a
    let a4 := a2 * a2
    let a9 := a4 * a4 * a
    let extra := (2 * a9 + 9 * d - 1) / (9 * d)
    let t8 := myTaylor8 a d + extra
    let d2 := d * d; let d4 := d2 * d2; let d8 := d4 * d4
    mySqr64Dn ((SC64 * (40320 * d8)) / t8) 10

private theorem decay64Dn_eq_my (a b : ℕ) : decay64Dn a b = myDecay64Dn a b := rfl

private theorem mySqr64Dn_mono {x y : ℕ} (h : x ≤ y) (n : ℕ) :
    mySqr64Dn x n ≤ mySqr64Dn y n := by
  induction n with
  | zero => exact h
  | succ k ih =>
    simp only [mySqr64Dn, Nat.shiftRight_eq_div_pow]
    exact Nat.div_le_div_right (Nat.mul_le_mul ih ih)

private theorem mySqr64Dn_base_ok :
    SC64 / 10 ^ 10 ≤ mySqr64Dn 18085043209519168250 10 := by decide +kernel

private theorem myTaylor8_bound {a d : ℕ} (hd : 1024 ≤ d) (had : 51 * a ≤ d) :
    50 * (myTaylor8 a d + (2 * (a * a * (a * a) * (a * a * (a * a)) * a) + 9 * d - 1) / (9 * d)) ≤
      51 * (40320 * (d * d * (d * d) * (d * d * (d * d)))) := by
  have hdpos : (0 : ℝ) < (d : ℝ) := by exact_mod_cast (show 0 < d by omega)
  have hd1024 : (1024 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd
  have ha0 : (0 : ℝ) ≤ (a : ℝ) := Nat.cast_nonneg a
  set t : ℝ := (a : ℝ) / (d : ℝ)
  have ht0 : 0 ≤ t := div_nonneg ha0 hdpos.le
  have ht51 : t ≤ 1 / 51 := by
    unfold t; rw [div_le_iff₀ hdpos]
    have hR : (51 : ℝ) * (a : ℝ) ≤ (d : ℝ) := by exact_mod_cast had
    linarith
  have htpow (k : ℕ) : t ^ k ≤ (1 / 51 : ℝ) ^ k := pow_le_pow_left₀ ht0 ht51 k
  have h1 : (myTaylor8 a d : ℝ) / (40320 * (d : ℝ) ^ 8) =
      1 + t + t ^ 2 / 2 + t ^ 3 / 6 + t ^ 4 / 24 + t ^ 5 / 120 +
      t ^ 6 / 720 + t ^ 7 / 5040 + t ^ 8 / 40320 := by
    unfold myTaylor8 t; push_cast; field_simp [hdpos.ne']; ring
  have h2 : (myTaylor8 a d : ℝ) / (40320 * (d : ℝ) ^ 8) ≤ 10199 / 10000 := by
    rw [h1]
    have p1 := htpow 1; have p2 := htpow 2; have p3 := htpow 3; have p4 := htpow 4
    have p5 := htpow 5; have p6 := htpow 6; have p7 := htpow 7; have p8 := htpow 8
    norm_num at p1 p2 p3 p4 p5 p6 p7 p8; linarith
  set a9 := a * a * (a * a) * (a * a * (a * a)) * a
  have ha9 : (a9 : ℝ) = (a : ℝ) ^ 9 := by unfold a9; push_cast; ring
  have hex : (((2 * a9 + 9 * d - 1) / (9 * d) : ℕ) : ℝ) ≤ 2 * (a : ℝ) ^ 9 / (9 * (d : ℝ)) + 1 := by
    have hnat : ((2 * a9 + 9 * d - 1) / (9 * d)) * (9 * d) ≤ 2 * a9 + 9 * d := by
      have := Nat.div_mul_le_self (2 * a9 + 9 * d - 1) (9 * d); omega
    have hR : (((2 * a9 + 9 * d - 1) / (9 * d) : ℕ) : ℝ) * (9 * (d : ℝ)) ≤ 2 * (a : ℝ) ^ 9 + 9 * (d : ℝ) := by
      have h' : (((2 * a9 + 9 * d - 1) / (9 * d) : ℕ) : ℝ) * (9 * (d : ℝ)) ≤ 2 * (a9 : ℝ) + 9 * (d : ℝ) := by
        exact_mod_cast hnat
      rwa [ha9] at h'
    have h9dR : (0 : ℝ) < 9 * (d : ℝ) := by positivity
    rw [show 2 * (a : ℝ) ^ 9 / (9 * (d : ℝ)) + 1 = (2 * (a : ℝ) ^ 9 + 9 * (d : ℝ)) / (9 * (d : ℝ)) by
      field_simp [h9dR.ne'] ]
    exact (le_div_iff₀ h9dR).mpr hR
  have hex_div : (((2 * a9 + 9 * d - 1) / (9 * d) : ℕ) : ℝ) / (40320 * (d : ℝ) ^ 8) ≤ 1 / 10000 := by
    have hdiv := div_le_div_of_nonneg_right hex (by positivity : (0 : ℝ) ≤ 40320 * (d : ℝ) ^ 8)
    have hterm1 : (2 * (a : ℝ) ^ 9 / (9 * (d : ℝ))) / (40320 * (d : ℝ) ^ 8) = 2 * t ^ 9 / 362880 := by
      unfold t; field_simp [hdpos.ne']; ring
    have hterm2 : (1 : ℝ) / (40320 * (d : ℝ) ^ 8) ≤ 1 / (40320 * (1024 : ℝ) ^ 8) :=
      one_div_le_one_div_of_le (by positivity) (by gcongr)
    have hterm2_num : (1 : ℝ) / (40320 * (1024 : ℝ) ^ 8) ≤ 1 / 100000 := by norm_num
    have p9 : t ^ 9 ≤ 1 / 100000 := (htpow 9).trans (by norm_num)
    rw [add_div, hterm1] at hdiv; linarith
  have hsum : ((myTaylor8 a d : ℝ) + (((2 * a9 + 9 * d - 1) / (9 * d) : ℕ) : ℝ)) / (40320 * (d : ℝ) ^ 8) ≤
      51 / 50 := by rw [add_div]; linarith
  have hR : 50 * ((myTaylor8 a d : ℝ) + (((2 * a9 + 9 * d - 1) / (9 * d) : ℕ) : ℝ)) ≤
      51 * (40320 * (d : ℝ) ^ 8) := by
    rw [div_le_iff₀ (by positivity : (0 : ℝ) < 40320 * (d : ℝ) ^ 8)] at hsum; linarith
  have hd8 : (d * d * (d * d) * (d * d * (d * d)) : ℕ) = d ^ 8 := by ring
  rw [hd8]; exact_mod_cast hR

theorem decay64Dn_ge_1e10 {a b : ℕ} (hb : 0 < b) (hab : a ≤ 20 * b) :
    SC64 / 10 ^ 10 ≤ decay64Dn a b := by
  rw [decay64Dn_eq_my]; unfold myDecay64Dn
  by_cases ha : a = 0
  · simp [ha, SC64]
  · simp only [beq_iff_eq, ha, ↓reduceIte]
    rw [if_neg (by omega : ¬(50 * b ≤ a))]
    set d := b <<< 10
    have hd_eq : d = 1024 * b := by unfold d; rw [Nat.shiftLeft_eq]; ring
    have htb := myTaylor8_bound (by omega : 1024 ≤ d) (by omega : 51 * a ≤ d)
    set d8 := d * d * (d * d) * (d * d * (d * d))
    set t8 := myTaylor8 a d + (2 * (a * a * (a * a) * (a * a * (a * a)) * a) + 9 * d - 1) / (9 * d)
    have ht8_pos : 0 < t8 := by
      have hd_pos : 0 < d := by omega
      have hd8_pos : 0 < d8 := Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hd_pos hd_pos) (Nat.mul_pos hd_pos hd_pos))
        (Nat.mul_pos (Nat.mul_pos hd_pos hd_pos) (Nat.mul_pos hd_pos hd_pos))
      have hle : 40320 * d8 ≤ t8 := by
        have h1 : 40320 * d * d * d * d * d * d * d * d ≤ myTaylor8 a d := by
          unfold myTaylor8; dsimp only; exact Nat.le_add_left _ _
        have h2 : 40320 * d8 = 40320 * d * d * d * d * d * d * d * d := by unfold d8; ring
        rw [h2]; exact h1.trans (Nat.le_add_right _ _)
      omega
    have hq_ge : 18085043209519168250 ≤ (SC64 * (40320 * d8)) / t8 := by
      rw [Nat.le_div_iff_mul_le ht8_pos]
      have hsc51 : 18085043209519168250 * 51 ≤ SC64 * 50 := by decide +kernel
      have h3 : 50 * (18085043209519168250 * t8) ≤ 50 * (SC64 * (40320 * d8)) := by
        calc 50 * (18085043209519168250 * t8) = 18085043209519168250 * (50 * t8) := by ring
          _ ≤ 18085043209519168250 * (51 * (40320 * d8)) := Nat.mul_le_mul_left _ htb
          _ = (18085043209519168250 * 51) * (40320 * d8) := by ring
          _ ≤ (SC64 * 50) * (40320 * d8) := Nat.mul_le_mul_right _ hsc51
          _ = 50 * (SC64 * (40320 * d8)) := by ring
      exact Nat.le_of_mul_le_mul_left h3 (by norm_num)
    have hfin : SC64 / 10 ^ 10 ≤ mySqr64Dn ((SC64 * (40320 * d8)) / t8) 10 :=
      mySqr64Dn_base_ok.trans (mySqr64Dn_mono hq_ge 10)
    exact hfin

theorem decay64Dn_pos_of_le {a b : ℕ} (hb : 0 < b) (hab : a ≤ 20 * b) :
    0 < decay64Dn a b :=
  lt_of_lt_of_le (by decide : 0 < SC64 / 10 ^ 10) (decay64Dn_ge_1e10 hb hab)

/-! `decayShiftDn`, `decayHalfShiftUp`, `decayHalfShiftDn` Soundness -/

theorem den2000_pos : 0 < DEN2000 := by unfold DEN2000 SC64; norm_num

theorem decayShiftDn_le {zUp sB bk : ℕ} {z : ℝ} (hz0 : 0 ≤ z) (hz : z ≤ val64 zUp) :
    val64 (decayShiftDn zUp sB bk) ≤
      Real.exp ((bk : ℝ) / 1000 - (sB : ℝ) / 1000 - z ^ 2 / 2) := by
  unfold decayShiftDn
  set num := 1000 * mul64Up zUp zUp + 2 * sB * SC64
  set sub := 2 * bk * SC64
  have hz2 : z ^ 2 ≤ val64 (mul64Up zUp zUp) := by
    rw [sq]; exact (mul_le_mul hz hz hz0 (val64_nonneg zUp)).trans (mul64Up_ge zUp zUp)
  have hexp_le : (sB : ℝ) / 1000 + z ^ 2 / 2 - (bk : ℝ) / 1000 ≤
      ((num : ℝ) - (sub : ℝ)) / (DEN2000 : ℝ) := by
    unfold num sub DEN2000; push_cast
    have h1 : (1000 * (mul64Up zUp zUp : ℝ) + 2 * (sB : ℝ) * (SC64 : ℝ) - 2 * (bk : ℝ) * (SC64 : ℝ)) /
        (2000 * (SC64 : ℝ)) =
        val64 (mul64Up zUp zUp) / 2 + (sB : ℝ) / 1000 - (bk : ℝ) / 1000 := by
      unfold val64; field_simp [sc64_pos_r.ne']; ring
    rw [h1]; linarith
  dsimp only
  split_ifs with hle
  · rw [val64_one]
    have hns : (num : ℝ) ≤ (sub : ℝ) := by exact_mod_cast hle
    have : ((num : ℝ) - (sub : ℝ)) / (DEN2000 : ℝ) ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (by linarith) (Nat.cast_nonneg _)
    exact Real.one_le_exp (by linarith)
  · have hlt : sub ≤ num := by omega
    refine (decay64Dn_le (num - sub) DEN2000 den2000_pos).trans (Real.exp_le_exp.mpr ?_)
    rw [Nat.cast_sub hlt]; linarith

theorem decayHalfShiftUp_ge {zDn sB bk : ℕ} {z : ℝ} (hz : val64 zDn ≤ z)
    (hsmall : bk * SC64 - (1000 * mul64Dn zDn zDn + sB * SC64) ≤ 20 * DEN2000) :
    Real.exp ((bk : ℝ) / 2000 - (sB : ℝ) / 2000 - z ^ 2 / 2) ≤
      val64 (decayHalfShiftUp zDn sB bk) := by
  unfold decayHalfShiftUp
  set num := 1000 * mul64Dn zDn zDn + sB * SC64
  set sub := bk * SC64
  have hz0 : 0 ≤ val64 zDn := val64_nonneg zDn
  have hz2 : val64 (mul64Dn zDn zDn) ≤ z ^ 2 := by
    rw [sq]; exact (mul64Dn_le zDn zDn).trans (mul_le_mul hz hz hz0 (hz0.trans hz))
  have hexp_le : (bk : ℝ) / 2000 - (sB : ℝ) / 2000 - z ^ 2 / 2 ≤
      ((sub : ℝ) - (num : ℝ)) / (DEN2000 : ℝ) := by
    unfold num sub DEN2000; push_cast
    have h1 : ((bk : ℝ) * (SC64 : ℝ) - (1000 * (mul64Dn zDn zDn : ℝ) + (sB : ℝ) * (SC64 : ℝ))) /
        (2000 * (SC64 : ℝ)) =
        (bk : ℝ) / 2000 - (sB : ℝ) / 2000 - val64 (mul64Dn zDn zDn) / 2 := by
      unfold val64; field_simp [sc64_pos_r.ne']; ring
    rw [h1]; linarith
  dsimp only
  split_ifs with hge
  · refine (Real.exp_le_exp.mpr ?_).trans (decay64Up_ge (num - sub) DEN2000 den2000_pos)
    rw [Nat.cast_sub hge, ← neg_div, neg_sub]; exact hexp_le
  · have hlt : num ≤ sub := by omega
    refine (Real.exp_le_exp.mpr ?_).trans (expPos64Up_ge den2000_pos (decay64Dn_pos_of_le den2000_pos hsmall))
    rw [Nat.cast_sub hlt]; linarith

theorem decayHalfShiftDn_le {zUp sB bk : ℕ} {z : ℝ} (hz0 : 0 ≤ z) (hz : z ≤ val64 zUp) :
    val64 (decayHalfShiftDn zUp sB bk) ≤
      Real.exp ((bk : ℝ) / 2000 - (sB : ℝ) / 2000 - z ^ 2 / 2) := by
  unfold decayHalfShiftDn
  set num := 1000 * mul64Up zUp zUp + sB * SC64
  set sub := bk * SC64
  have hz2 : z ^ 2 ≤ val64 (mul64Up zUp zUp) := by
    rw [sq]; exact (mul_le_mul hz hz hz0 (val64_nonneg zUp)).trans (mul64Up_ge zUp zUp)
  have hexp_ge : ((sub : ℝ) - (num : ℝ)) / (DEN2000 : ℝ) ≤
      (bk : ℝ) / 2000 - (sB : ℝ) / 2000 - z ^ 2 / 2 := by
    unfold num sub DEN2000; push_cast
    have h1 : ((bk : ℝ) * (SC64 : ℝ) - (1000 * (mul64Up zUp zUp : ℝ) + (sB : ℝ) * (SC64 : ℝ))) /
        (2000 * (SC64 : ℝ)) =
        (bk : ℝ) / 2000 - (sB : ℝ) / 2000 - val64 (mul64Up zUp zUp) / 2 := by
      unfold val64; field_simp [sc64_pos_r.ne']; ring
    rw [h1]; linarith
  dsimp only
  split_ifs with hge
  · refine (decay64Dn_le (num - sub) DEN2000 den2000_pos).trans (Real.exp_le_exp.mpr ?_)
    rw [Nat.cast_sub hge, ← neg_div, neg_sub]; exact hexp_ge
  · have hlt : num ≤ sub := by omega
    by_cases hd0 : decay64Up (sub - num) DEN2000 = 0
    · simp only [div64Dn, hd0, beq_self_eq_true, ↓reduceIte, val64_zero]; exact (Real.exp_pos _).le
    · have hdpos : 0 < decay64Up (sub - num) DEN2000 := Nat.pos_of_ne_zero hd0
      refine (div64Dn_le SC64 _ hdpos).trans ?_
      rw [val64_one]
      have h1 : 1 / val64 (decay64Up (sub - num) DEN2000) ≤
          1 / Real.exp (-(((sub - num : ℕ) : ℝ) / (DEN2000 : ℝ))) :=
        one_div_le_one_div_of_le (Real.exp_pos _) (decay64Up_ge (sub - num) DEN2000 den2000_pos)
      refine h1.trans ?_
      rw [one_div, ← Real.exp_neg, neg_neg, Nat.cast_sub hlt]
      exact Real.exp_le_exp.mpr hexp_ge

/-! Loop Soundness (`band0PSumLoop`, `bandPSumLoop`, `band0CSLoop`, `bandIrLoop`) -/

theorem band0PSumLoop_le {ysqDn : ℕ} {ysq : ℝ} (hy : val64 ysqDn ≤ ysq) :
    ∀ (ms : List ℕ) (y2p acc : ℕ) (ysqp accR : ℝ) (f : ℕ → ℝ),
      val64 y2p ≤ ysqp →
      val64 acc ≤ accR →
      (∀ i (hi : i < ms.length), val64 (ms[i]) ≤ f i) →
      (∀ i, 0 ≤ f i) →
      0 ≤ ysqp →
      val64 (band0PSumLoop ysqDn ms y2p acc) ≤
        accR + ∑ i ∈ Finset.range ms.length, f i * (ysqp * ysq ^ i) := by
  intro ms
  induction ms with
  | nil => intro _ _ _ _ _ _ hacc _ _ _; simpa [band0PSumLoop] using hacc
  | cons m ms ih =>
    intro y2p acc ysqp accR f hy2p hacc hms hf hysqp
    simp only [band0PSumLoop, List.length_cons, Finset.sum_range_succ', pow_zero, mul_one]
    have hysq0 : 0 ≤ ysq := (val64_nonneg ysqDn).trans hy
    have hstep_y : val64 (mul64Dn y2p ysqDn) ≤ ysqp * ysq :=
      (mul64Dn_le y2p ysqDn).trans (mul_le_mul hy2p hy (val64_nonneg ysqDn) hysqp)
    have hstep_m : val64 (acc + mul64Dn m y2p) ≤ accR + f 0 * ysqp := by
      rw [val64_add]
      have hmul : val64 (mul64Dn m y2p) ≤ f 0 * ysqp :=
        (mul64Dn_le m y2p).trans (mul_le_mul (hms 0 (by simp)) hy2p (val64_nonneg y2p) (hf 0))
      linarith
    have hrec := ih (mul64Dn y2p ysqDn) (acc + mul64Dn m y2p) (ysqp * ysq) (accR + f 0 * ysqp)
      (fun i => f (i + 1)) hstep_y hstep_m
      (fun i hi => by simpa using hms (i + 1) (Nat.succ_lt_succ hi))
      (fun i => hf (i + 1)) (mul_nonneg hysqp hysq0)
    refine hrec.trans_eq ?_
    have hsum : (∑ i ∈ Finset.range ms.length, f (i + 1) * (ysqp * ysq * ysq ^ i)) =
        ∑ i ∈ Finset.range ms.length, f (i + 1) * (ysqp * ysq ^ (i + 1)) :=
      Finset.sum_congr rfl fun i _ => by rw [pow_succ']; ring
    rw [hsum]; ring

theorem bandPSumLoop_mem {tIv : ℤ × ℤ} {t : ℝ} (ht : zivMem tIv t) :
    ∀ (ms : List SIv) (tp acc : ℤ × ℤ) (tpow accR : ℝ) (f : ℕ → ℝ),
      zivMem tp tpow →
      zivMem acc accR →
      (∀ i (hi : i < ms.length), (ms[i]).mem (f i)) →
      zivMem (bandPSumLoop tIv ms tp acc) (accR + ∑ i ∈ Finset.range ms.length, f i * (tpow * t ^ i)) := by
  intro ms
  induction ms with
  | nil => intro _ _ _ _ _ _ hacc _; simpa [bandPSumLoop] using hacc
  | cons m ms ih =>
    intro tp acc tpow accR f htp hacc hms
    simp only [bandPSumLoop, List.length_cons, Finset.sum_range_succ', pow_zero, mul_one]
    have hm0 := sivToZiv_mem (hms 0 (by simp))
    have hrec := ih (zivMul tp tIv) (zivAdd acc (zivMul (sivToZiv m) tp)) (tpow * t) (accR + f 0 * tpow)
      (fun i => f (i + 1)) (zivMul_mem htp ht) (zivAdd_mem hacc (zivMul_mem hm0 htp))
      (fun i hi => by simpa using hms (i + 1) (Nat.succ_lt_succ hi))
    refine (by
      have hsum : (∑ i ∈ Finset.range ms.length, f (i + 1) * (tpow * t * t ^ i)) =
          ∑ i ∈ Finset.range ms.length, f (i + 1) * (tpow * t ^ (i + 1)) :=
        Finset.sum_congr rfl fun i _ => by rw [pow_succ']; ring
      rw [hsum]; ring : accR + f 0 * tpow + ∑ i ∈ Finset.range ms.length, f (i + 1) * (tpow * t * t ^ i) =
        accR + ((∑ i ∈ Finset.range ms.length, f (i + 1) * (tpow * t ^ (i + 1))) + f 0 * tpow)) ▸ hrec

def mem5Z (a : (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ)) (v : Fin 5 → ℝ) : Prop :=
  zivMem a.1 (v 0) ∧ zivMem a.2.1 (v 1) ∧ zivMem a.2.2.1 (v 2) ∧ zivMem a.2.2.2.1 (v 3) ∧ zivMem a.2.2.2.2 (v 4)

theorem band0CSLoop_mem {y2Dn y2Up : ℕ} {y2 : ℝ}
    (hy1 : val64 y2Dn ≤ y2) (hy2 : y2 ≤ val64 y2Up) :
    ∀ (fs : List (ℕ × ℕ)) (ws : List SIv) (isEven : Bool) (ypd ypu : ℕ)
      (ypow : ℝ)
      (c0 c1 c2 c3 c4 s0 s1 s2 s3 s4 : ℤ × ℤ)
      (vc vs : Fin 5 → ℝ) (w : ℕ → ℝ) (f : ℕ → ℝ),
      fs.length + 4 ≤ ws.length →
      val64 ypd ≤ ypow → ypow ≤ val64 ypu →
      mem5Z (c0, c1, c2, c3, c4) vc → mem5Z (s0, s1, s2, s3, s4) vs →
      (∀ i (hi : i < ws.length), (ws[i]).mem (w i)) →
      (∀ i (hi : i < fs.length), val64 (fs[i]).1 ≤ f i ∧ f i ≤ val64 (fs[i]).2) →
      let res := band0CSLoop y2Dn y2Up ws fs isEven ypd ypu c0 c1 c2 c3 c4 s0 s1 s2 s3 s4
      mem5Z res.1 (fun r => vc r + ∑ m ∈ Finset.range fs.length,
          if (m % 2 == 0) == isEven then w (m + r.val) * (ypow * y2 ^ m * f m) else 0) ∧
      mem5Z res.2 (fun r => vs r + ∑ m ∈ Finset.range fs.length,
          if (m % 2 == 0) == isEven then 0 else w (m + r.val) * (ypow * y2 ^ m * f m)) := by
  intro fs
  induction fs with
  | nil =>
    intro ws isEven ypd ypu ypow c0 c1 c2 c3 c4 s0 s1 s2 s3 s4 vc vs w f _ _ _ hic his _ _
    cases ws <;> simp [band0CSLoop, hic, his]
  | cons fp fs ih =>
    intro ws isEven ypd ypu ypow c0 c1 c2 c3 c4 s0 s1 s2 s3 s4 vc vs w f hlen hyp1 hyp2 hic his hws hfs
    rcases ws with _ | ⟨w0, ws1⟩; · simp at hlen
    rcases ws1 with _ | ⟨w1, ws2⟩; · simp at hlen
    rcases ws2 with _ | ⟨w2, ws3⟩; · simp at hlen
    rcases ws3 with _ | ⟨w3, ws4⟩; · simp at hlen
    rcases ws4 with _ | ⟨w4, ws'⟩; · simp at hlen
    rcases fp with ⟨fd, fu⟩
    simp only [band0CSLoop]
    have hpow0 : 0 ≤ ypow := (val64_nonneg ypd).trans hyp1
    have hy0 : 0 ≤ y2 := (val64_nonneg y2Dn).trans hy1
    have hf0 := hfs 0 (by simp)
    have hcd : val64 (mul64Dn ypd fd) ≤ ypow * f 0 :=
      (mul64Dn_le ypd fd).trans (mul_le_mul hyp1 hf0.1 (val64_nonneg fd) hpow0)
    have hcu : ypow * f 0 ≤ val64 (mul64Up ypu fu) :=
      (mul_le_mul hyp2 hf0.2 ((val64_nonneg fd).trans hf0.1) (val64_nonneg ypu)).trans (mul64Up_ge ypu fu)
    have hyp1' : val64 (mul64Dn ypd y2Dn) ≤ ypow * y2 :=
      (mul64Dn_le ypd y2Dn).trans (mul_le_mul hyp1 hy1 (val64_nonneg y2Dn) hpow0)
    have hyp2' : ypow * y2 ≤ val64 (mul64Up ypu y2Up) :=
      (mul_le_mul hyp2 hy2 hy0 (val64_nonneg ypu)).trans (mul64Up_ge ypu y2Up)
    have hlen' : fs.length + 4 ≤ (w1 :: w2 :: w3 :: w4 :: ws').length := by simp at hlen ⊢; omega
    have hws' : ∀ i (hi : i < (w1 :: w2 :: w3 :: w4 :: ws').length),
        ((w1 :: w2 :: w3 :: w4 :: ws')[i]).mem (w (i + 1)) := fun i hi => by
      simpa using hws (i + 1) (Nat.succ_lt_succ hi)
    have hfs' : ∀ i (hi : i < fs.length), val64 (fs[i]).1 ≤ f (i + 1) ∧ f (i + 1) ≤ val64 (fs[i]).2 :=
      fun i hi => by simpa using hfs (i + 1) (Nat.succ_lt_succ hi)
    have hw0 := sivToZiv_mem (hws 0 (by simp)); have hw1 := sivToZiv_mem (hws 1 (by simp))
    have hw2 := sivToZiv_mem (hws 2 (by simp)); have hw3 := sivToZiv_mem (hws 3 (by simp))
    have hw4 := sivToZiv_mem (hws 4 (by simp))
    have haddC : mem5Z (zivAdd c0 (zivMulPos (sivToZiv w0) (mul64Dn ypd fd) (mul64Up ypu fu)),
        zivAdd c1 (zivMulPos (sivToZiv w1) (mul64Dn ypd fd) (mul64Up ypu fu)),
        zivAdd c2 (zivMulPos (sivToZiv w2) (mul64Dn ypd fd) (mul64Up ypu fu)),
        zivAdd c3 (zivMulPos (sivToZiv w3) (mul64Dn ypd fd) (mul64Up ypu fu)),
        zivAdd c4 (zivMulPos (sivToZiv w4) (mul64Dn ypd fd) (mul64Up ypu fu)))
        (fun r => vc r + w r.val * (ypow * f 0)) :=
      ⟨zivAdd_mem hic.1 (zivMulPos_mem hw0 hcd hcu), zivAdd_mem hic.2.1 (zivMulPos_mem hw1 hcd hcu),
       zivAdd_mem hic.2.2.1 (zivMulPos_mem hw2 hcd hcu), zivAdd_mem hic.2.2.2.1 (zivMulPos_mem hw3 hcd hcu),
       zivAdd_mem hic.2.2.2.2 (zivMulPos_mem hw4 hcd hcu)⟩
    have haddS : mem5Z (zivAdd s0 (zivMulPos (sivToZiv w0) (mul64Dn ypd fd) (mul64Up ypu fu)),
        zivAdd s1 (zivMulPos (sivToZiv w1) (mul64Dn ypd fd) (mul64Up ypu fu)),
        zivAdd s2 (zivMulPos (sivToZiv w2) (mul64Dn ypd fd) (mul64Up ypu fu)),
        zivAdd s3 (zivMulPos (sivToZiv w3) (mul64Dn ypd fd) (mul64Up ypu fu)),
        zivAdd s4 (zivMulPos (sivToZiv w4) (mul64Dn ypd fd) (mul64Up ypu fu)))
        (fun r => vs r + w r.val * (ypow * f 0)) :=
      ⟨zivAdd_mem his.1 (zivMulPos_mem hw0 hcd hcu), zivAdd_mem his.2.1 (zivMulPos_mem hw1 hcd hcu),
       zivAdd_mem his.2.2.1 (zivMulPos_mem hw2 hcd hcu), zivAdd_mem his.2.2.2.1 (zivMulPos_mem hw3 hcd hcu),
       zivAdd_mem his.2.2.2.2 (zivMulPos_mem hw4 hcd hcu)⟩
    have heqSum (ev : Bool) (u : Fin 5 → ℝ) (flag : Bool) :
        (fun r : Fin 5 => (if flag then u r + w r.val * (ypow * f 0) else u r) +
          ∑ m ∈ Finset.range fs.length,
            if (m % 2 == 0) == !ev then (if flag == ev then w (m + r.val + 1) * (ypow * y2 * y2 ^ m * f (m + 1)) else 0)
            else (if flag == ev then 0 else w (m + r.val + 1) * (ypow * y2 * y2 ^ m * f (m + 1)))) =
        (fun r : Fin 5 => u r + ∑ m ∈ Finset.range (fs.length + 1),
          if (m % 2 == 0) == ev then (if flag == ev then w (m + r.val) * (ypow * y2 ^ m * f m) else 0)
          else (if flag == ev then 0 else w (m + r.val) * (ypow * y2 ^ m * f m))) := by
      funext r; rw [Finset.sum_range_succ']
      simp only [Nat.zero_mod, beq_self_eq_true, Bool.true_beq, zero_add, pow_zero, mul_one]
      have hsc : (∑ m ∈ Finset.range fs.length,
          if ((m + 1) % 2 == 0) == ev then (if flag == ev then w (m + 1 + r.val) * (ypow * y2 ^ (m + 1) * f (m + 1)) else 0)
          else (if flag == ev then 0 else w (m + 1 + r.val) * (ypow * y2 ^ (m + 1) * f (m + 1)))) =
          ∑ m ∈ Finset.range fs.length,
          if (m % 2 == 0) == !ev then (if flag == ev then w (m + r.val + 1) * (ypow * y2 * y2 ^ m * f (m + 1)) else 0)
          else (if flag == ev then 0 else w (m + r.val + 1) * (ypow * y2 * y2 ^ m * f (m + 1))) := by
        refine Finset.sum_congr rfl fun m _ => ?_
        have hb : (((m + 1) % 2 == 0) == ev) = ((m % 2 == 0) == !ev) := by
          have hmod : (m + 1) % 2 = 1 - m % 2 := by omega
          rw [hmod]
          cases ev <;> rcases Nat.mod_two_eq_zero_or_one m with h | h <;> simp [h]
        rw [hb, show m + 1 + r.val = m + r.val + 1 by omega, pow_succ']
        rw [← mul_assoc ypow y2]
      rw [hsc]; cases ev <;> cases flag <;> simp <;> try ring
    cases isEven
    · simp only [Bool.false_eq_true, ↓reduceIte]
      have hrec := ih (w1 :: w2 :: w3 :: w4 :: ws') true (mul64Dn ypd y2Dn) (mul64Up ypu y2Up) (ypow * y2)
        c0 c1 c2 c3 c4 _ _ _ _ _ vc (fun r => vs r + w r.val * (ypow * f 0))
        (fun i => w (i + 1)) (fun i => f (i + 1)) hlen' hyp1' hyp2' hic haddS hws' hfs'
      have e1 := heqSum false vc false; have e2 := heqSum false vs true
      simp only [Bool.false_eq_true, Bool.not_false, beq_self_eq_true, ↓reduceIte] at e1 e2
      simp only [List.length_cons]
      exact ⟨by convert hrec.1 using 1; exact e1.symm, by convert hrec.2 using 1; exact e2.symm⟩
    · simp only [↓reduceIte]
      have hrec := ih (w1 :: w2 :: w3 :: w4 :: ws') false (mul64Dn ypd y2Dn) (mul64Up ypu y2Up) (ypow * y2)
        _ _ _ _ _ s0 s1 s2 s3 s4 (fun r => vc r + w r.val * (ypow * f 0)) vs
        (fun i => w (i + 1)) (fun i => f (i + 1)) hlen' hyp1' hyp2' haddC his hws' hfs'
      have e1 := heqSum true vc true; have e2 := heqSum true vs false
      simp only [Bool.false_eq_true, Bool.not_true, beq_self_eq_true, ↓reduceIte] at e1 e2
      simp only [List.length_cons]
      exact ⟨by convert hrec.1 using 1; exact e1.symm, by convert hrec.2 using 1; exact e2.symm⟩

theorem bandIrLoop_mem {t2 : ℤ × ℤ} {t2R : ℝ} (ht : zivMem t2 t2R) :
    ∀ (fs : List (ℕ × ℕ)) (ws : List SIv) (tp2 : ℤ × ℤ) (tpow : ℝ)
      (r0 r1 r2 r3 r4 : ℤ × ℤ) (vr : Fin 5 → ℝ) (w : ℕ → ℝ) (f : ℕ → ℝ),
      fs.length + 4 ≤ ws.length →
      zivMem tp2 tpow →
      mem5Z (r0, r1, r2, r3, r4) vr →
      (∀ i (hi : i < ws.length), (ws[i]).mem (w i)) →
      (∀ i (hi : i < fs.length), val64 (fs[i]).1 ≤ f i ∧ f i ≤ val64 (fs[i]).2) →
      mem5Z (bandIrLoop t2 ws fs tp2 r0 r1 r2 r3 r4)
        (fun r => vr r + ∑ m ∈ Finset.range fs.length, w (m + r.val) * (tpow * t2R ^ m * f m)) := by
  intro fs
  induction fs with
  | nil =>
    intro ws tp2 tpow r0 r1 r2 r3 r4 vr w f _ _ hir _ _
    cases ws <;> simp [bandIrLoop, hir]
  | cons fp fs ih =>
    intro ws tp2 tpow r0 r1 r2 r3 r4 vr w f hlen htp hir hws hfs
    rcases ws with _ | ⟨w0, ws1⟩; · simp at hlen
    rcases ws1 with _ | ⟨w1, ws2⟩; · simp at hlen
    rcases ws2 with _ | ⟨w2, ws3⟩; · simp at hlen
    rcases ws3 with _ | ⟨w3, ws4⟩; · simp at hlen
    rcases ws4 with _ | ⟨w4, ws'⟩; · simp at hlen
    rcases fp with ⟨fd, fu⟩
    simp only [bandIrLoop]
    have hf0 := hfs 0 (by simp)
    have hcf := zivMulPos_mem htp hf0.1 hf0.2
    have hlen' : fs.length + 4 ≤ (w1 :: w2 :: w3 :: w4 :: ws').length := by simp at hlen ⊢; omega
    have hws' : ∀ i (hi : i < (w1 :: w2 :: w3 :: w4 :: ws').length),
        ((w1 :: w2 :: w3 :: w4 :: ws')[i]).mem (w (i + 1)) := fun i hi => by
      simpa using hws (i + 1) (Nat.succ_lt_succ hi)
    have hfs' : ∀ i (hi : i < fs.length), val64 (fs[i]).1 ≤ f (i + 1) ∧ f (i + 1) ≤ val64 (fs[i]).2 :=
      fun i hi => by simpa using hfs (i + 1) (Nat.succ_lt_succ hi)
    have hadd : mem5Z (zivAdd r0 (zivMul (sivToZiv w0) (zivMulPos tp2 fd fu)),
        zivAdd r1 (zivMul (sivToZiv w1) (zivMulPos tp2 fd fu)),
        zivAdd r2 (zivMul (sivToZiv w2) (zivMulPos tp2 fd fu)),
        zivAdd r3 (zivMul (sivToZiv w3) (zivMulPos tp2 fd fu)),
        zivAdd r4 (zivMul (sivToZiv w4) (zivMulPos tp2 fd fu)))
        (fun r => vr r + w r.val * (tpow * f 0)) :=
      ⟨zivAdd_mem hir.1 (zivMul_mem (sivToZiv_mem (hws 0 (by simp))) hcf),
       zivAdd_mem hir.2.1 (zivMul_mem (sivToZiv_mem (hws 1 (by simp))) hcf),
       zivAdd_mem hir.2.2.1 (zivMul_mem (sivToZiv_mem (hws 2 (by simp))) hcf),
       zivAdd_mem hir.2.2.2.1 (zivMul_mem (sivToZiv_mem (hws 3 (by simp))) hcf),
       zivAdd_mem hir.2.2.2.2 (zivMul_mem (sivToZiv_mem (hws 4 (by simp))) hcf)⟩
    have hrec := ih (w1 :: w2 :: w3 :: w4 :: ws') (zivMul tp2 t2) (tpow * t2R) _ _ _ _ _ _
      (fun i => w (i + 1)) (fun i => f (i + 1)) hlen' (zivMul_mem htp ht) hadd hws' hfs'
    have heq : (fun r : Fin 5 => (vr r + w r.val * (tpow * f 0)) +
        ∑ m ∈ Finset.range fs.length, w (m + r.val + 1) * (tpow * t2R * t2R ^ m * f (m + 1))) =
        (fun r : Fin 5 => vr r + ∑ m ∈ Finset.range (fs.length + 1), w (m + r.val) * (tpow * t2R ^ m * f m)) := by
      funext r; rw [Finset.sum_range_succ']
      simp only [zero_add, pow_zero, mul_one]
      have hsc : (∑ m ∈ Finset.range fs.length, w (m + 1 + r.val) * (tpow * t2R ^ (m + 1) * f (m + 1))) =
          ∑ m ∈ Finset.range fs.length, w (m + r.val + 1) * (tpow * t2R * t2R ^ m * f (m + 1)) :=
        Finset.sum_congr rfl fun m _ => by rw [show m + 1 + r.val = m + r.val + 1 by omega, pow_succ']; ring
      rw [hsc]; ring
    simpa only [List.length_cons] using (heq ▸ hrec)

/-! 19-Term & 23-Term Exponential / Cosh / Sinh Taylor Remainders -/

private theorem exp_rem_le_integral (n : ℕ) (x : ℝ) :
    |Real.exp x - ∑ m ∈ Finset.range n, x ^ m / (m.factorial : ℝ)| ≤
      Real.exp |x| * |x| ^ n / (n.factorial : ℝ) := by
  induction n generalizing x with
  | zero =>
    simp only [Finset.range_zero, Finset.sum_empty, sub_zero, pow_zero, mul_one,
      Nat.factorial_zero, Nat.cast_one, div_one, abs_of_pos (Real.exp_pos x)]
    exact Real.exp_le_exp.mpr (le_abs_self x)
  | succ k ih =>
    let f (t : ℝ) := Real.exp t - ∑ m ∈ Finset.range (k + 1), t ^ m / (m.factorial : ℝ)
    let f' (t : ℝ) := Real.exp t - ∑ m ∈ Finset.range k, t ^ m / (m.factorial : ℝ)
    have hderiv_sum (t : ℝ) :
        HasDerivAt (fun u => ∑ m ∈ Finset.range (k + 1), u ^ m / (m.factorial : ℝ))
          (∑ m ∈ Finset.range k, t ^ m / (m.factorial : ℝ)) t := by
      rw [show (fun u : ℝ => ∑ m ∈ Finset.range (k + 1), u ^ m / (m.factorial : ℝ)) =
          fun u => (1 : ℝ) + ∑ m ∈ Finset.range k, u ^ (m + 1) / ((m + 1).factorial : ℝ) by
            ext u; rw [Finset.sum_range_succ', add_comm]; simp]
      refine ((hasDerivAt_const t (1 : ℝ)).add ?_).congr_deriv (by ring)
      refine HasDerivAt.fun_sum (u := Finset.range k) fun m _ => ?_
      have h1 := (hasDerivAt_pow (m + 1) t).div_const ((m + 1).factorial : ℝ)
      refine h1.congr_deriv ?_
      rw [Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.add_sub_cancel]
      field_simp [(show (m : ℝ) + 1 ≠ 0 by positivity)]
    have hf (t : ℝ) : HasDerivAt f (f' t) t := (Real.hasDerivAt_exp t).sub (hderiv_sum t)
    have hf0 : f 0 = 0 := by unfold f; rw [Finset.sum_range_succ', Real.exp_zero]; simp
    have hftc : f x = ∫ t in (0 : ℝ)..x, f' t := by
      have hc : Continuous f' := Real.continuous_exp.sub
        (continuous_finset_sum _ fun m _ => (continuous_pow m).div_const _)
      have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun t _ => hf t) (hc.intervalIntegrable 0 x)
      rw [hf0, sub_zero] at h; exact h.symm
    change |f x| ≤ _; rw [hftc]
    have hbd (t : ℝ) (ht : t ∈ uIcc 0 x) : |f' t| ≤ Real.exp |x| * |t| ^ k / (k.factorial : ℝ) := by
      have hab : |t| ≤ |x| := by
        rcases le_total 0 x with hx | hx
        · rw [uIcc_of_le hx] at ht; rw [abs_of_nonneg ht.1, abs_of_nonneg hx]; exact ht.2
        · rw [uIcc_of_ge hx] at ht; rw [abs_of_nonpos ht.2, abs_of_nonpos hx]; linarith [ht.1]
      exact (ih t).trans (div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_right (Real.exp_le_exp.mpr hab) (pow_nonneg (abs_nonneg t) k))
        (Nat.cast_nonneg _))
    have hnorm : |∫ t in (0 : ℝ)..x, f' t| ≤
        ∫ t in (0 : ℝ)..|x|, Real.exp |x| * t ^ k / (k.factorial : ℝ) := by
      have hint : IntervalIntegrable (fun t => Real.exp |x| * t ^ k / (k.factorial : ℝ)) volume 0 |x| :=
        ((continuous_const.mul (continuous_pow k)).div_const _).intervalIntegrable _ _
      rcases le_total 0 x with hx | hx
      · rw [abs_of_nonneg hx, ← Real.norm_eq_abs]
        refine intervalIntegral.norm_integral_le_of_norm_le hx ?_
          (((continuous_const.mul (continuous_pow k)).div_const _).intervalIntegrable 0 x)
        filter_upwards with t ht
        rw [Real.norm_eq_abs]
        have h1 := hbd t (by rw [uIcc_of_le hx]; exact ⟨ht.1.le, ht.2⟩)
        rwa [abs_of_nonneg hx, abs_of_nonneg ht.1.le] at h1
      · rw [intervalIntegral.integral_symm, abs_neg, abs_of_nonpos hx, ← Real.norm_eq_abs]
        have hcomp : ∫ t in (0 : ℝ)..(-x), Real.exp (-x) * t ^ k / (k.factorial : ℝ) =
            ∫ t in x..(0 : ℝ), Real.exp (-x) * (-t) ^ k / (k.factorial : ℝ) := by
          have := intervalIntegral.integral_comp_neg (a := x) (b := 0)
            (f := fun t => Real.exp (-x) * t ^ k / (k.factorial : ℝ))
          simpa using this.symm
        rw [hcomp]
        refine intervalIntegral.norm_integral_le_of_norm_le hx ?_
          (((continuous_const.mul ((continuous_neg).pow k)).div_const _).intervalIntegrable x 0)
        filter_upwards with t ht
        rw [Real.norm_eq_abs]
        have h1 := hbd t (by rw [uIcc_of_ge hx]; exact ⟨ht.1.le, ht.2⟩)
        rwa [abs_of_nonpos hx, abs_of_nonpos ht.2] at h1
    refine hnorm.trans_eq ?_
    rw [intervalIntegral.integral_div, intervalIntegral.integral_const_mul, integral_pow,
        zero_pow (Nat.succ_ne_zero k), sub_zero, Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one]
    field_simp [Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero k), (show (k : ℝ) + 1 ≠ 0 by positivity)]

private theorem exp_336_le : Real.exp (336 / 100 : ℝ) ≤ 29 := by
  have h1 : Real.exp (336 / 100 : ℝ) = (Real.exp (336 / 800 : ℝ)) ^ 8 := by
    rw [← Real.exp_nat_mul]; congr 1; norm_num
  rw [h1]
  have hb := (abs_le.mp (Real.exp_bound (x := (336 / 800 : ℝ)) (n := 6) (by norm_num) (by norm_num))).2
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, zero_add] at hb
  have h2 : Real.exp (336 / 800 : ℝ) ≤ 1522 / 1000 := by norm_num at hb; linarith
  exact (pow_le_pow_left₀ (Real.exp_pos _).le h2 8).trans (by norm_num)

theorem taylor23_exp_err {x : ℝ} (hx : |x| ≤ 336 / 100) :
    |Real.exp x - ∑ m ∈ Finset.range 23, x ^ m / (m.factorial : ℝ)| ≤ 2 / 10 ^ 9 := by
  refine (exp_rem_le_integral 23 x).trans ?_
  have h2 : Real.exp |x| * |x| ^ 23 / (Nat.factorial 23 : ℝ) ≤
      29 * (336 / 100 : ℝ) ^ 23 / (Nat.factorial 23 : ℝ) := by
    refine div_le_div_of_nonneg_right ?_ (Nat.cast_nonneg _)
    exact mul_le_mul ((Real.exp_le_exp.mpr hx).trans exp_336_le)
      (pow_le_pow_left₀ (abs_nonneg x) hx 23) (pow_nonneg (abs_nonneg x) 23) (by norm_num)
  exact h2.trans (by norm_num [Nat.factorial])

theorem taylor19_exp_err {x : ℝ} (hx : |x| ≤ 224 / 100) :
    |Real.exp x - ∑ m ∈ Finset.range 19, x ^ m / (m.factorial : ℝ)| ≤ 2 / 10 ^ 9 := by
  refine (exp_rem_le_integral 19 x).trans ?_
  have h2 : Real.exp |x| * |x| ^ 19 / (Nat.factorial 19 : ℝ) ≤
      29 * (224 / 100 : ℝ) ^ 19 / (Nat.factorial 19 : ℝ) := by
    refine div_le_div_of_nonneg_right ?_ (Nat.cast_nonneg _)
    exact mul_le_mul ((Real.exp_le_exp.mpr (hx.trans (by norm_num))).trans exp_336_le)
      (pow_le_pow_left₀ (abs_nonneg x) hx 19) (pow_nonneg (abs_nonneg x) 19) (by norm_num)
  exact h2.trans (by norm_num [Nat.factorial])

theorem taylor19_cosh_err {x : ℝ} (hx : |x| ≤ 224 / 100) :
    |Real.cosh x - ∑ m ∈ Finset.range 19, if (m % 2 == 0) == true then x ^ m / (m.factorial : ℝ) else 0| ≤
      2 / 10 ^ 9 := by
  have h1 := taylor19_exp_err hx
  have h2 := taylor19_exp_err (x := -x) (by rwa [abs_neg])
  have hsum : ((∑ m ∈ Finset.range 19, x ^ m / (m.factorial : ℝ)) +
      (∑ m ∈ Finset.range 19, (-x) ^ m / (m.factorial : ℝ))) / 2 =
      ∑ m ∈ Finset.range 19, if (m % 2 == 0) == true then x ^ m / (m.factorial : ℝ) else 0 := by
    rw [← Finset.sum_add_distrib, Finset.sum_div]
    refine Finset.sum_congr rfl fun m _ => ?_
    rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · have he : (-x) ^ (k + k) = x ^ (k + k) := by rw [← two_mul, pow_mul, neg_sq, ← pow_mul]
      rw [he, if_pos (by simp [show (k + k) % 2 = 0 by omega])]; ring
    · have ho : (-x) ^ (2 * k + 1) = -(x ^ (2 * k + 1)) := by rw [pow_succ, pow_mul, neg_sq, ← pow_mul]; ring
      rw [ho, if_neg (by simp [show (2 * k + 1) % 2 = 1 by omega])]; ring
  rw [← hsum, Real.cosh_eq]
  rw [show (Real.exp x + Real.exp (-x)) / 2 -
      ((∑ m ∈ Finset.range 19, x ^ m / (m.factorial : ℝ)) +
       ∑ m ∈ Finset.range 19, (-x) ^ m / (m.factorial : ℝ)) / 2 =
      ((Real.exp x - ∑ m ∈ Finset.range 19, x ^ m / (m.factorial : ℝ)) +
       (Real.exp (-x) - ∑ m ∈ Finset.range 19, (-x) ^ m / (m.factorial : ℝ))) / 2 by ring]
  rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  have htri := abs_add_le (Real.exp x - ∑ m ∈ Finset.range 19, x ^ m / (m.factorial : ℝ))
    (Real.exp (-x) - ∑ m ∈ Finset.range 19, (-x) ^ m / (m.factorial : ℝ))
  linarith

theorem taylor19_sinh_err {x : ℝ} (hx : |x| ≤ 224 / 100) :
    |Real.sinh x - ∑ m ∈ Finset.range 19, if (m % 2 == 0) == true then 0 else x ^ m / (m.factorial : ℝ)| ≤
      2 / 10 ^ 9 := by
  have h1 := taylor19_exp_err hx
  have h2 := taylor19_exp_err (x := -x) (by rwa [abs_neg])
  have hsum : ((∑ m ∈ Finset.range 19, x ^ m / (m.factorial : ℝ)) -
      (∑ m ∈ Finset.range 19, (-x) ^ m / (m.factorial : ℝ))) / 2 =
      ∑ m ∈ Finset.range 19, if (m % 2 == 0) == true then 0 else x ^ m / (m.factorial : ℝ) := by
    rw [← Finset.sum_sub_distrib, Finset.sum_div]
    refine Finset.sum_congr rfl fun m _ => ?_
    rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · have he : (-x) ^ (k + k) = x ^ (k + k) := by rw [← two_mul, pow_mul, neg_sq, ← pow_mul]
      rw [he, if_pos (by simp [show (k + k) % 2 = 0 by omega])]; ring
    · have ho : (-x) ^ (2 * k + 1) = -(x ^ (2 * k + 1)) := by rw [pow_succ, pow_mul, neg_sq, ← pow_mul]; ring
      rw [ho, if_neg (by simp [show (2 * k + 1) % 2 = 1 by omega])]; ring
  rw [← hsum, Real.sinh_eq]
  rw [show (Real.exp x - Real.exp (-x)) / 2 -
      ((∑ m ∈ Finset.range 19, x ^ m / (m.factorial : ℝ)) -
       ∑ m ∈ Finset.range 19, (-x) ^ m / (m.factorial : ℝ)) / 2 =
      ((Real.exp x - ∑ m ∈ Finset.range 19, x ^ m / (m.factorial : ℝ)) -
       (Real.exp (-x) - ∑ m ∈ Finset.range 19, (-x) ^ m / (m.factorial : ℝ))) / 2 by ring]
  rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
  have htri := abs_sub (Real.exp x - ∑ m ∈ Finset.range 19, x ^ m / (m.factorial : ℝ))
    (Real.exp (-x) - ∑ m ∈ Finset.range 19, (-x) ^ m / (m.factorial : ℝ))
  linarith

/-! `small.siteAt`, `small.g` Bounds (`0 ≤ g ≤ 46` and `evalG144` Bracket) -/

private def refBoxLoE15 : Fin 7 → ℤ
  | ⟨0, _⟩ => 0 | ⟨1, _⟩ => 3294624623518282 | ⟨2, _⟩ => 9963610305449920
  | ⟨3, _⟩ => 16872317120805412 | ⟨4, _⟩ => 24168841239031836 | ⟨5, _⟩ => 31972096890738512
  | ⟨6, _⟩ => 40371663097874120

private def refBoxHiE15 : Fin 7 → ℤ
  | ⟨0, _⟩ => 3294624623518282 | ⟨1, _⟩ => 9963610305449920 | ⟨2, _⟩ => 16872317120805412
  | ⟨3, _⟩ => 24168841239031836 | ⟨4, _⟩ => 31972096890738512 | ⟨5, _⟩ => 40371663097874120
  | ⟨6, _⟩ => 47550000000000000

private theorem checkAllRefCurves_0_46 :
    (List.finRange 7).all (fun i => chebBoxCheck i (refBoxLoE15 i) (refBoxHiE15 i) 0 (46 * SC64)) = true := by
  decide +kernel

private theorem small_start_stop (i : Fin 7) :
    start small.cuts i = (refBoxLoE15 i : ℝ) / (E15N : ℝ) ∧
    stop small.cuts small.R i = (refBoxHiE15 i : ℝ) / (E15N : ℝ) := by
  fin_cases i
  · constructor
    · change start small.cuts 0 = _; simp only [start, Fin.cons_zero, refBoxLoE15, E15N]; norm_num
    · change stop small.cuts small.R (Fin.castSucc 0) = _
      simp only [stop, small, Trial.edge, Trial.edges, Fin.snoc_castSucc, Matrix.cons_val, refBoxHiE15, E15N]; norm_num
  · constructor
    · change start small.cuts (Fin.succ 0) = _
      simp only [start, small, Trial.edge, Trial.edges, Fin.cons_succ, Matrix.cons_val, refBoxLoE15, E15N]; norm_num
    · change stop small.cuts small.R (Fin.castSucc 1) = _
      simp only [stop, small, Trial.edge, Trial.edges, Fin.snoc_castSucc, Matrix.cons_val, refBoxHiE15, E15N]; norm_num
  · constructor
    · change start small.cuts (Fin.succ 1) = _
      simp only [start, small, Trial.edge, Trial.edges, Fin.cons_succ, Matrix.cons_val, refBoxLoE15, E15N]; norm_num
    · change stop small.cuts small.R (Fin.castSucc 2) = _
      simp only [stop, small, Trial.edge, Trial.edges, Fin.snoc_castSucc, Matrix.cons_val, refBoxHiE15, E15N]; norm_num
  · constructor
    · change start small.cuts (Fin.succ 2) = _
      simp only [start, small, Trial.edge, Trial.edges, Fin.cons_succ, Matrix.cons_val, refBoxLoE15, E15N]; norm_num
    · change stop small.cuts small.R (Fin.castSucc 3) = _
      simp only [stop, small, Trial.edge, Trial.edges, Fin.snoc_castSucc, Matrix.cons_val, refBoxHiE15, E15N]; norm_num
  · constructor
    · change start small.cuts (Fin.succ 3) = _
      simp only [start, small, Trial.edge, Trial.edges, Fin.cons_succ, Matrix.cons_val, refBoxLoE15, E15N]; norm_num
    · change stop small.cuts small.R (Fin.castSucc 4) = _
      simp only [stop, small, Trial.edge, Trial.edges, Fin.snoc_castSucc, Matrix.cons_val, refBoxHiE15, E15N]; norm_num
  · constructor
    · change start small.cuts (Fin.succ 4) = _
      simp only [start, small, Trial.edge, Trial.edges, Fin.cons_succ, Matrix.cons_val, refBoxLoE15, E15N]; norm_num
    · change stop small.cuts small.R (Fin.castSucc 5) = _
      simp only [stop, small, Trial.edge, Trial.edges, Fin.snoc_castSucc, Matrix.cons_val, refBoxHiE15, E15N]; norm_num
  · constructor
    · change start small.cuts (Fin.succ 5) = _
      simp only [start, small, Trial.edge, Trial.edges, Fin.cons_succ, Matrix.cons_val, refBoxLoE15, E15N]; norm_num
    · change stop small.cuts small.R (Fin.last 6) = _
      simp only [stop, small, Fin.snoc_last, refBoxHiE15, E15N]; norm_num

theorem small_curve_bounds_on_ref (i : Fin 7) {x : ℝ} (hx : x ∈ part small.cuts small.R i) :
    0 ≤ small.curve i x ∧ small.curve i x ≤ 46 := by
  have hx_in : x ∈ Icc ((refBoxLoE15 i : ℝ) / (E15N : ℝ)) ((refBoxHiE15 i : ℝ) / (E15N : ℝ)) := by
    have hss := small_start_stop i
    exact ⟨hss.1 ▸ hx.1.le, hss.2 ▸ hx.2.le⟩
  have hchk := (List.all_eq_true.mp checkAllRefCurves_0_46) i (List.mem_finRange i)
  have hle : refBoxLoE15 i ≤ refBoxHiE15 i := by fin_cases i <;> decide
  have hsubL : bandLE15 i ≤ refBoxLoE15 i := by fin_cases i <;> decide
  have hsubR : refBoxHiE15 i ≤ bandRE15 i := by fin_cases i <;> decide
  have hcb := chebBoxCheck_sound hchk hle hsubL hsubR hx_in
  rw [val64_zero, val64_nat_mul_sc64] at hcb
  exact hcb

theorem small_valid_cuts : valid small.cuts small.R := by
  intro i
  have hss := small_start_stop i
  rw [hss.1, hss.2]
  have hlt : refBoxLoE15 i < refBoxHiE15 i := by fin_cases i <;> decide
  exact div_lt_div_of_pos_right (by exact_mod_cast hlt) (by unfold E15N; positivity)

theorem small_g_bounds (j : Fin (60 * 384)) :
    0 ≤ small.g j ∧ small.g j ≤ 46 := by
  set y := small.siteAt j
  have hy : 0 ≤ y := by unfold y Model.siteAt site small; positivity
  have hden_pos : 0 < small.den y := Model.den_pos small_valid_cuts y
  have hptw (i : Fin 7) {x : ℝ} (hx : x ∈ part small.cuts small.R i) :
      0 ≤ Frozen.residual y 0 (small.curve i x) ∧
      Frozen.residual y 0 (small.curve i x) ≤ 46 * both y (small.curve i x) := by
    have hc := small_curve_bounds_on_ref i hx
    set t := small.curve i x
    have hres : Frozen.residual y 0 t = t * (phi (y - t) - phi (y + t)) := by
      unfold Frozen.residual Panel.term; ring
    have hphi_le : phi (y + t) ≤ phi (y - t) := by
      rw [phi_exp (y + t), phi_exp (y - t)]
      exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by nlinarith [hy, hc.1])) (phi_pos 0).le
    rw [hres]
    refine ⟨mul_nonneg hc.1 (sub_nonneg.mpr hphi_le), ?_⟩
    unfold both
    have hdiff : phi (y - t) - phi (y + t) ≤ phi (y - t) + phi (y + t) := by linarith [phi_pos (y + t)]
    exact (mul_le_mul_of_nonneg_right hc.2 (sub_nonneg.mpr hphi_le)).trans
      (mul_le_mul_of_nonneg_left hdiff (by norm_num))
  have hnum_ge : 0 ≤ small.num y := by
    unfold Model.num Model.referenceSum
    exact Finset.sum_nonneg fun i _ => setIntegral_nonneg measurableSet_Ioo fun x hx => (hptw i hx).1
  have hnum_le : small.num y ≤ 46 * small.den y := by
    unfold Model.num Model.den Model.referenceSum; rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => ?_
    rw [← integral_const_mul]
    have hcont1 : Continuous (fun x => Frozen.residual y 0 (small.curve i x)) := by
      have := small.cont i; unfold Frozen.residual Panel.term; fun_prop
    have hcont2 : Continuous (fun x => 46 * both y (small.curve i x)) := by
      have := small.cont i; unfold both; fun_prop
    exact setIntegral_mono_on (local_int hcont1 _ _ _) (local_int hcont2 _ _ _)
      measurableSet_Ioo fun x hx => (hptw i hx).2
  unfold Model.g
  exact ⟨div_nonneg hnum_ge hden_pos.le, (div_le_iff₀ hden_pos).mpr hnum_le⟩

theorem site_y_g_bracket (j : Fin (60 * 384)) :
    let k := j.val + 1
    let yDn := (k * SC64) / 384
    let yUp := (k * SC64 + 383) / 384
    let g48 := (evalG144 k) >>> 96
    let gDn := (g48 - 1) <<< 16
    let gUp := (g48 + 2) <<< 16
    small.siteAt j = (k : ℝ) / 384 ∧
    val64 yDn ≤ small.siteAt j ∧ small.siteAt j ≤ val64 yUp ∧
    val64 gDn ≤ small.g j ∧ small.g j ≤ val64 gUp := by
  intro k yDn yUp g48 gDn gUp
  have hy_eq : small.siteAt j = (k : ℝ) / 384 := by unfold Model.siteAt site small k; push_cast; ring
  have hk1 : 1 ≤ k := Nat.succ_le_succ (Nat.zero_le _)
  have hk2 : k ≤ 23040 := j.isLt
  have hsc := sc64_pos_r
  have hyDn : val64 yDn ≤ (k : ℝ) / 384 := by
    unfold val64 yDn
    have hnat : ((k * SC64) / 384) * 384 ≤ k * SC64 := Nat.div_mul_le_self _ _
    have hR : (((k * SC64) / 384 : ℕ) : ℝ) * 384 ≤ (k : ℝ) * (SC64 : ℝ) := by exact_mod_cast hnat
    rw [div_le_div_iff₀ hsc (by norm_num)]; linarith
  have hyUp : (k : ℝ) / 384 ≤ val64 yUp := by
    unfold val64 yUp
    have hnat : k * SC64 ≤ ((k * SC64 + 383) / 384) * 384 := by
      have hd := Nat.div_add_mod (k * SC64 + 383) 384
      have hm := Nat.mod_lt (k * SC64 + 383) (by norm_num : 0 < 384)
      rw [mul_comm] at hd; omega
    have hR : (k : ℝ) * (SC64 : ℝ) ≤ (((k * SC64 + 383) / 384 : ℕ) : ℝ) * 384 := by exact_mod_cast hnat
    rw [div_le_div_iff₀ (by norm_num) hsc]; linarith
  have hspec := evalG144_spec k hk1 hk2
  dsimp only at hspec
  have hg_eq : small.g j = small.num ((k : ℝ) / 384) / small.den ((k : ℝ) / 384) := by unfold Model.g; rw [hy_eq]
  rw [← hg_eq] at hspec
  have hg48_lo : (g48 : ℝ) / (2 : ℝ) ^ 48 ≤ val144 (evalG144 k) := by
    unfold val144 sc144 g48
    have h1 : (evalG144 k >>> 96) * 2 ^ 96 ≤ evalG144 k := by
      rw [Nat.shiftRight_eq_div_pow]; exact Nat.div_mul_le_self _ _
    have hR : ((evalG144 k >>> 96 : ℕ) : ℝ) * (2 : ℝ) ^ 96 ≤ (evalG144 k : ℝ) := by exact_mod_cast h1
    have h144 : ((2 ^ 144 : ℕ) : ℝ) = (2 : ℝ) ^ 48 * (2 : ℝ) ^ 96 := by norm_num
    rw [h144, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [show (0 : ℝ) < (2 : ℝ) ^ 48 by positivity]
  have hg48_hi : val144 (evalG144 k) ≤ ((g48 : ℝ) + 1) / (2 : ℝ) ^ 48 := by
    unfold val144 sc144 g48
    have h1 : evalG144 k ≤ (evalG144 k >>> 96 + 1) * 2 ^ 96 := by
      rw [Nat.shiftRight_eq_div_pow]
      have hd := Nat.div_add_mod (evalG144 k) (2 ^ 96)
      have hm := Nat.mod_lt (evalG144 k) (by positivity : 0 < 2 ^ 96)
      rw [mul_comm] at hd; omega
    have hR : (evalG144 k : ℝ) ≤ (((evalG144 k >>> 96 : ℕ) : ℝ) + 1) * (2 : ℝ) ^ 96 := by exact_mod_cast h1
    have h144 : ((2 ^ 144 : ℕ) : ℝ) = (2 : ℝ) ^ 48 * (2 : ℝ) ^ 96 := by norm_num
    rw [h144, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [show (0 : ℝ) < (2 : ℝ) ^ 48 by positivity]
  have hsh (n : ℕ) : val64 (n <<< 16) = (n : ℝ) / (2 : ℝ) ^ 48 := by
    unfold val64 SC64; rw [Nat.shiftLeft_eq, Nat.cast_mul]; norm_num; ring
  have herr : (9e-22 : ℝ) ≤ 1 / (2 : ℝ) ^ 48 := by norm_num
  refine ⟨hy_eq, hy_eq ▸ hyDn, hy_eq ▸ hyUp, ?_, ?_⟩
  · by_cases h0 : g48 = 0
    · simp only [gDn, h0, Nat.zero_sub, Nat.zero_shiftLeft, val64_zero]; exact (small_g_bounds j).1
    · have h1 : 1 ≤ g48 := Nat.pos_of_ne_zero h0
      rw [show val64 gDn = ((g48 - 1 : ℕ) : ℝ) / (2 : ℝ) ^ 48 from hsh (g48 - 1),
          Nat.cast_sub h1, Nat.cast_one, sub_div]
      linarith [(abs_le.mp hspec).1]
  · rw [show val64 gUp = ((g48 + 2 : ℕ) : ℝ) / (2 : ℝ) ^ 48 from hsh (g48 + 2)]
    push_cast; rw [add_div]
    have : ((g48 : ℝ) + 1) / (2 : ℝ) ^ 48 + 1 / (2 : ℝ) ^ 48 = (g48 : ℝ) / (2 : ℝ) ^ 48 + 2 / (2 : ℝ) ^ 48 := by ring
    linarith [(abs_le.mp hspec).2]

/-! Monotonicity of directed products. -/

theorem mul64Dn_mono {a1 a2 b1 b2 : ℕ} (ha : a1 ≤ a2) (hb : b1 ≤ b2) :
    mul64Dn a1 b1 ≤ mul64Dn a2 b2 := by
  unfold mul64Dn; simp only [Nat.shiftRight_eq_div_pow]
  exact Nat.div_le_div_right (Nat.mul_le_mul ha hb)

theorem mul64Up_mono {a1 a2 b1 b2 : ℕ} (ha : a1 ≤ a2) (hb : b1 ≤ b2) :
    mul64Up a1 b1 ≤ mul64Up a2 b2 := by
  unfold mul64Up; simp only [Nat.shiftRight_eq_div_pow]
  exact Nat.div_le_div_right (Nat.add_le_add_right (Nat.mul_le_mul ha hb) _)

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.EvalHelpers
