import Discharge.ValueFirstMatrix.EvalHelpers

/-! Fixed-point estimates for a swap between two adjacent cut intervals.
The grid size, receiver, curves and cut weights are parameters. -/

open Set
open scoped Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.CutBounds

open ValueFirstMatrix.Geometry (PHI0_DN_le PHI0_UP_ge)
open Frozen ValueFirstMatrix.NatKernel ValueFirstMatrix.SiteEval
open ValueFirstMatrix.EvalHelpers ValueFirstMatrix.Analytic ValueFirstMatrix.Data

def Safe (bk s z : ℕ) : Prop :=
  bk * SC64 - (1000 * mul64Dn z z + s * SC64) ≤ 20 * DEN2000

theorem upper_phi {bk s z : ℕ} {w : ℝ} (hz : val64 z ≤ |w|) (h : Safe bk s z) :
    Real.exp ((bk : ℝ) / 2000 - (s : ℝ) / 2000) * phi w ≤
      val64 (mul64Up PHI0_UP (decayHalfShiftUp z s bk)) := by
  rw [phi_exp w, ← sq_abs w, mul_left_comm, ← Real.exp_add, ← sub_eq_add_neg]
  exact (mul_le_mul PHI0_UP_ge (decayHalfShiftUp_ge hz h) (Real.exp_pos _).le
    (val64_nonneg _)).trans (mul64Up_ge _ _)

theorem lower_phi {bk s z : ℕ} {w : ℝ} (hz : |w| ≤ val64 z) :
    val64 (mul64Dn PHI0_DN (decayHalfShiftDn z s bk)) ≤
      Real.exp ((bk : ℝ) / 2000 - (s : ℝ) / 2000) * phi w := by
  rw [phi_exp w, ← sq_abs w, mul_left_comm, ← Real.exp_add, ← sub_eq_add_neg]
  exact (mul64Dn_le _ _).trans (mul_le_mul PHI0_DN_le
    (decayHalfShiftDn_le (abs_nonneg _) hz) (val64_nonneg _) (phi_pos 0).le)

theorem qi64_sound {yDn yUp gDn gUp sC bk lo hi md mu ru : ℕ}
    {y g u mid : ℝ}
    (hy1 : val64 yDn ≤ y) (hy2 : y ≤ val64 yUp)
    (hg1 : val64 gDn ≤ g) (hg2 : g ≤ val64 gUp)
    (hu1 : val64 lo ≤ u) (hu2 : u ≤ val64 hi)
    (hm1 : val64 md ≤ mid) (hm2 : mid ≤ val64 mu)
    (hlo_m : val64 lo ≤ mid) (hm_hi : mid ≤ val64 hi)
    (hr : |u - mid| ≤ val64 ru)
    (hsm1 : bk * SC64 - (1000 * mul64Dn (max (yDn - mu) (md - yUp)) (max (yDn - mu) (md - yUp)) + sC * SC64) ≤ 20 * DEN2000)
    (hsm2 : bk * SC64 - (1000 * mul64Dn (yDn + md) (yDn + md) + sC * SC64) ≤ 20 * DEN2000)
    (hsm3 : bk * SC64 - (1000 * mul64Dn (max (yDn - hi) (lo - yUp)) (max (yDn - hi) (lo - yUp)) + sC * SC64) ≤ 20 * DEN2000)
    (hsm4 : bk * SC64 - (1000 * mul64Dn (yDn + lo) (yDn + lo) + sC * SC64) ≤ 20 * DEN2000) :
    let res := qi64 yDn yUp gDn gUp sC bk lo hi md mu ru
    zivMem res.1 (Real.exp ((bk : ℝ) / 2000 - (sC : ℝ) / 2000) * Frozen.residual y g mid) ∧
    Real.exp ((bk : ℝ) / 2000 - (sC : ℝ) / 2000) * |Frozen.residual y g u - Frozen.residual y g mid| ≤ val64 res.2 := by
  intro res
  have hy0 : 0 ≤ y := (val64_nonneg _).trans hy1
  have hg0 : 0 ≤ g := (val64_nonneg _).trans hg1
  have hm0 : 0 ≤ mid := (val64_nonneg _).trans hm1
  have hlo0 : 0 ≤ val64 lo := val64_nonneg lo
  set K := Real.exp ((bk : ℝ) / 2000 - (sC : ℝ) / 2000)
  have hK0 : 0 < K := Real.exp_pos _
  constructor
  · -- `zivMem res.1 (K * Frozen.residual y g mid)`
    set ymaDn := max (yDn - mu) (md - yUp)
    set ymaUp := max (natAbsDiff yDn mu) (natAbsDiff yUp md)
    have hym_dn : val64 ymaDn ≤ |y - mid| := dist_box_min_le hy1 hy2 hm1 hm2
    have hym_up : |y - mid| ≤ val64 ymaUp := by
      have h1 : val64 (natAbsDiff yDn mu) ≤ val64 ymaUp := val64_mono (le_max_left _ _)
      have h2 : val64 (natAbsDiff yUp md) ≤ val64 ymaUp := val64_mono (le_max_right _ _)
      rw [natAbsDiff_real] at h1 h2; rw [abs_le]
      constructor <;> linarith [le_abs_self (val64 yUp - val64 md), neg_le_abs (val64 yDn - val64 mu)]
    have he1_dn := lower_phi (bk := bk) (s := sC) hym_up
    have he1_up := upper_phi hym_dn hsm1
    have hyp_dn : val64 (yDn + md) ≤ |y + mid| := by
      rw [val64_add, abs_of_nonneg (add_nonneg hy0 hm0)]
      exact add_le_add hy1 hm1
    have hyp_up : |y + mid| ≤ val64 (yUp + mu) := by
      rw [val64_add, abs_of_nonneg (add_nonneg hy0 hm0)]
      exact add_le_add hy2 hm2
    have he2_dn := lower_phi (bk := bk) (s := sC) hyp_up
    have he2_up := upper_phi hyp_dn hsm2
    have ht1 := zivMulPos_mem (zivOfNatDiff_mem hm1 hm2 hg1 hg2) he1_dn he1_up
    have hneg_m : zivMem (-((mu + gUp : ℕ) : ℤ), -((md + gDn : ℕ) : ℤ)) (-mid - g) := by
      rw [show -mid - g = -(mid + g) by ring]
      apply zivNeg_mem (a := (((md + gDn : ℕ) : ℤ), ((mu + gUp : ℕ) : ℤ)))
      exact zivOfNat_mem (by rw [val64_add]; exact add_le_add hm1 hg1)
        (by rw [val64_add]; exact add_le_add hm2 hg2)
    have ht2 := zivMulPos_mem hneg_m he2_dn he2_up
    have hadd := zivAdd_mem ht1 ht2
    have heq : (mid - g) * (K * phi (y - mid)) + (-mid - g) * (K * phi (y + mid)) = K * Frozen.residual y g mid := by
      unfold Frozen.residual Panel.term; rw [sub_neg_eq_add]; ring
    rw [heq] at hadd
    exact hadd
  · -- `K * |Frozen.residual y g u - Frozen.residual y g mid| ≤ val64 res.2`
    set z1Min := max (yDn - hi) (lo - yUp)
    set z1Max := max (max (natAbsDiff yUp lo) (natAbsDiff yDn lo)) (max (natAbsDiff yUp hi) (natAbsDiff yDn hi))
    set ug1Max := max (max (natAbsDiff lo gDn) (natAbsDiff lo gUp)) (max (natAbsDiff hi gDn) (natAbsDiff hi gUp))
    set dp1 := mul64Up (SC64 + mul64Up ug1Max z1Max) (mul64Up PHI0_UP (decayHalfShiftUp z1Min sC bk))
    set dp2 := mul64Up (SC64 + mul64Up (hi + gUp) (yUp + hi)) (mul64Up PHI0_UP (decayHalfShiftUp (yDn + lo) sC bk))
    have hres2 : res.2 = mul64Up ru (dp1 + dp2) := rfl
    rw [hres2]
    have hderiv_bd : ∀ w ∈ [[u, mid]],
        K * |(1 + (w - g) * (y - w)) * phi (y - w) + ((w + g) * (y + w) - 1) * phi (y + w)| ≤ val64 (dp1 + dp2) := by
      intro w hw
      have hwI : w ∈ Icc (val64 lo) (val64 hi) := uIcc_subset_Icc ⟨hu1, hu2⟩ ⟨hlo_m, hm_hi⟩ hw
      have hz1_dn : val64 z1Min ≤ |y - w| := dist_box_min_le hy1 hy2 hwI.1 hwI.2
      have hz1_up : |y - w| ≤ val64 z1Max := natAbsDiff_max_ge hy1 hy2 hwI.1 hwI.2
      have hug_up : |w - g| ≤ val64 ug1Max := by
        have := natAbsDiff_max_ge hwI.1 hwI.2 hg1 hg2
        have heq_m : max (max (natAbsDiff hi gDn) (natAbsDiff lo gDn)) (max (natAbsDiff hi gUp) (natAbsDiff lo gUp)) = ug1Max := by
          unfold ug1Max; omega
        rwa [heq_m] at this
      have he1_up := upper_phi hz1_dn hsm3
      have ht1 : K * (|1 + (w - g) * (y - w)| * phi (y - w)) ≤ val64 dp1 := by
        have hc : |1 + (w - g) * (y - w)| ≤ val64 (SC64 + mul64Up ug1Max z1Max) := by
          rw [val64_add, val64_one]
          have h1 := (abs_add_le (1 : ℝ) ((w - g) * (y - w)))
          rw [abs_one, abs_mul] at h1
          linarith [(mul_le_mul hug_up hz1_up (abs_nonneg _) (val64_nonneg _)).trans (mul64Up_ge _ _)]
        have hrew : K * (|1 + (w - g) * (y - w)| * phi (y - w)) = |1 + (w - g) * (y - w)| * (K * phi (y - w)) := by ring
        rw [hrew]; exact (mul_le_mul hc he1_up (mul_nonneg hK0.le (phi_pos _).le) (val64_nonneg _)).trans (mul64Up_ge _ _)
      have hz2_dn : val64 (yDn + lo) ≤ y + w := by rw [val64_add]; linarith [hwI.1]
      have hz2_up : y + w ≤ val64 (yUp + hi) := by rw [val64_add]; linarith [hwI.2]
      have hwg_up : w + g ≤ val64 (hi + gUp) := by rw [val64_add]; linarith [hwI.2]
      have he2_up := upper_phi (hz2_dn.trans (le_abs_self _)) hsm4
      have ht2 : K * (|(w + g) * (y + w) - 1| * phi (y + w)) ≤ val64 dp2 := by
        have hc : |(w + g) * (y + w) - 1| ≤ val64 (SC64 + mul64Up (hi + gUp) (yUp + hi)) := by
          rw [val64_add, val64_one]
          have h1 := abs_sub ((w + g) * (y + w)) 1
          rw [abs_one, abs_of_nonneg (mul_nonneg (add_nonneg (hlo0.trans hwI.1) hg0)
            (add_nonneg hy0 (hlo0.trans hwI.1)))] at h1
          linarith [(mul_le_mul hwg_up hz2_up (by linarith [hwI.1]) (val64_nonneg _)).trans (mul64Up_ge _ _)]
        have hrew : K * (|(w + g) * (y + w) - 1| * phi (y + w)) = |(w + g) * (y + w) - 1| * (K * phi (y + w)) := by ring
        rw [hrew]; exact (mul_le_mul hc he2_up (mul_nonneg hK0.le (phi_pos _).le) (val64_nonneg _)).trans (mul64Up_ge _ _)
      rw [val64_add]
      have htri : |(1 + (w - g) * (y - w)) * phi (y - w) + ((w + g) * (y + w) - 1) * phi (y + w)| ≤
          |1 + (w - g) * (y - w)| * phi (y - w) + |(w + g) * (y + w) - 1| * phi (y + w) := by
        refine (abs_add_le _ _).trans ?_; rw [abs_mul, abs_mul, abs_of_pos (phi_pos _), abs_of_pos (phi_pos _)]
      exact (mul_le_mul_of_nonneg_left htri hK0.le).trans (by rw [mul_add]; exact add_le_add ht1 ht2)
    have hmvt := mvt_abs_sub_le (hasDerivAt_residual y g) (a := u) (b := mid) (B := val64 (dp1 + dp2) / K)
      fun w hw => (le_div_iff₀ hK0).mpr (by rw [mul_comm]; exact hderiv_bd w hw)
    have hmul : K * |Frozen.residual y g u - Frozen.residual y g mid| ≤ val64 (dp1 + dp2) * |u - mid| := by
      have := mul_le_mul_of_nonneg_left hmvt hK0.le
      rwa [← mul_assoc, mul_div_cancel₀ _ hK0.ne'] at this
    exact hmul.trans ((mul_le_mul_of_nonneg_left hr (val64_nonneg _)).trans (by rw [mul_comm]; exact mul64Up_ge _ _))



def distance (yd yu : ℕ) (c : CutBox) : ℕ :=
  min (max (yd - c.ah) (c.al - yu)) (max (yd - c.bh) (c.bl - yu))

def value (yd yu gd gu bk : ℕ) (c : CutBox) : ℕ :=
  let z := distance yd yu c
  if z > NINE64 then
    400 * mul64Up c.rinvSc (mul64Up PHI0_UP (decayHalfShiftUp z c.sCut bk))
  else
    let a := qi64 yd yu gd gu c.sCut bk c.al c.ah c.amD c.amU c.ar
    let b := qi64 yd yu gd gu c.sCut bk c.bl c.bh c.bmD c.bmU c.br
    mul64Up c.rinvSc (zivAbsUp (zivSub a.1 b.1) + a.2 + b.2)

theorem eval_eq (yd yu gd gu bk inv : ℕ) (c : CutBox) :
    evalCut yd yu gd gu bk inv c =
      (mul64Up (value yd yu gd gu bk c) inv + 65535) >>> 16 := by
  simp only [evalCut, value, distance]
  split_ifs <;> rfl

def Range (c : CutBox) : Prop :=
  c.al ≤ c.amD ∧ c.amU ≤ c.ah ∧ c.bl ≤ c.bmD ∧ c.bmU ≤ c.bh ∧
    c.ah ≤ 60 * SC64 ∧ c.bh ≤ 60 * SC64

def Spec (c : CutBox) (root : ℝ) : Prop :=
  val64 c.amD ≤ (val64 c.al + val64 c.ah) / 2 ∧
  (val64 c.al + val64 c.ah) / 2 ≤ val64 c.amU ∧
  (val64 c.ah - val64 c.al) / 2 ≤ val64 c.ar ∧
  val64 c.al ≤ val64 c.ah ∧
  val64 c.bmD ≤ (val64 c.bl + val64 c.bh) / 2 ∧
  (val64 c.bl + val64 c.bh) / 2 ≤ val64 c.bmU ∧
  (val64 c.bh - val64 c.bl) / 2 ≤ val64 c.br ∧
  val64 c.bl ≤ val64 c.bh ∧
  Real.exp ((c.sCut : ℝ) / 2000) / root ≤ val64 c.rinvSc

private theorem safe_mono {bk s z u : ℕ} (h : Safe bk s z) (hle : z ≤ u) :
    Safe bk s u := by
  have hm := mul64Dn_mono hle hle
  unfold Safe at *
  omega

private theorem small_residual {y g u : ℝ} {z : ℕ}
    (hy : 0 ≤ y) (hg : 0 ≤ g) (hg' : g ≤ 60) (hu : 0 ≤ u) (hu' : u ≤ 60)
    (hz : val64 z ≤ |y - u|) : |Frozen.residual y g u| ≤ 200 * phi (val64 z) := by
  have hp : phi (y - u) ≤ phi (val64 z) := by
    rw [phi_exp (y - u), phi_exp (val64 z)]
    have h := pow_le_pow_left₀ (val64_nonneg _) hz 2
    rw [sq_abs] at h
    exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by linarith)) (phi_pos 0).le
  have hm : phi (y + u) ≤ phi (y - u) := by
    rw [phi_exp (y + u), phi_exp (y - u)]
    exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by nlinarith)) (phi_pos 0).le
  have h1 : |u - g| ≤ 60 := by rw [abs_le]; constructor <;> linarith
  have h2 : |-u - g| ≤ 120 := by rw [abs_le]; constructor <;> linarith
  unfold Frozen.residual Panel.term
  rw [sub_neg_eq_add]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul, abs_of_pos (phi_pos _), abs_of_pos (phi_pos _)]
  refine (add_le_add (mul_le_mul h1 hp (phi_pos _).le (by norm_num))
    (mul_le_mul h2 (hm.trans hp) (phi_pos _).le (by norm_num))).trans ?_
  linarith [phi_pos (val64 z)]

theorem bound {y g a b root : ℝ} {yd yu gd gu bk : ℕ} {c : CutBox}
    (hy1 : val64 yd ≤ y) (hy2 : y ≤ val64 yu)
    (hg1 : val64 gd ≤ g) (hg2 : g ≤ val64 gu) (hg60 : g ≤ 60)
    (hc : Range c) (hs : Spec c root)
    (h : Safe bk c.sCut (distance yd yu c))
    (hab : val64 c.al ≤ a ∧ a ≤ val64 c.ah ∧ val64 c.bl ≤ b ∧ b ≤ val64 c.bh) :
    |Frozen.residual y g a - Frozen.residual y g b| / root ≤
      Real.exp (-((bk : ℝ) / 2000)) * val64 (value yd yu gd gu bk c) := by
  let K := Real.exp ((bk : ℝ) / 2000 - (c.sCut : ℝ) / 2000)
  let D := |Frozen.residual y g a - Frozen.residual y g b|
  have hk : 0 < K := Real.exp_pos _
  obtain ⟨hal, hah, hbl, hbh, ha60, hb60⟩ := hc
  obtain ⟨ha, ha', hb, hb'⟩ := hab
  obtain ⟨ham, ham', har, hla, hbm, hbm', hbr, hlb, hinv⟩ := hs
  suffices hsum : val64 c.rinvSc * (K * D) ≤ val64 (value yd yu gd gu bk c) by
    have hx := (mul_le_mul_of_nonneg_right hinv (mul_nonneg hk.le
      (show 0 ≤ D from abs_nonneg _))).trans hsum
    have he : Real.exp (-((bk : ℝ) / 2000)) * Real.exp ((c.sCut : ℝ) / 2000) * K = 1 := by
      unfold K
      rw [← Real.exp_add, ← Real.exp_add, show -((bk : ℝ) / 2000) +
        (c.sCut : ℝ) / 2000 + ((bk : ℝ) / 2000 - (c.sCut : ℝ) / 2000) = 0 by ring,
        Real.exp_zero]
    refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left hx (Real.exp_pos _).le)
    change D / root = _
    calc
      _ = 1 * (D / root) := (one_mul _).symm
      _ = _ := by rw [← he]; ring
  simp only [value]
  split_ifs
  · have hh : val64 (60 * SC64) = 60 := by rw [val64_nat_mul_sc64]; norm_num
    have h1 := small_residual ((val64_nonneg _).trans hy1) ((val64_nonneg _).trans hg1) hg60 ((val64_nonneg _).trans ha) (ha'.trans ((val64_mono ha60).trans_eq hh))
      ((val64_mono (min_le_left _ _)).trans (dist_box_min_le hy1 hy2 ha ha') :
        val64 (distance yd yu c) ≤ |y - a|)
    have h2 := small_residual ((val64_nonneg _).trans hy1) ((val64_nonneg _).trans hg1) hg60 ((val64_nonneg _).trans hb) (hb'.trans ((val64_mono hb60).trans_eq hh))
      ((val64_mono (min_le_right _ _)).trans (dist_box_min_le hy1 hy2 hb hb') :
        val64 (distance yd yu c) ≤ |y - b|)
    have hd : D ≤ 400 * phi (val64 (distance yd yu c)) :=
      (abs_sub _ _).trans (by unfold distance; linarith only [h1, h2])
    have hp := upper_phi (w := val64 (distance yd yu c)) (le_abs_self _) h
    rw [val64_mul_nat, Nat.cast_ofNat]
    refine (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hd hk.le)
      (val64_nonneg _)).trans ?_
    rw [mul_left_comm K, mul_left_comm]
    exact mul_le_mul_of_nonneg_left ((mul_le_mul_of_nonneg_left hp
      (val64_nonneg _)).trans (mul64Up_ge _ _)) (by norm_num)
  · have hd := fun {u : ℕ} (hu : distance yd yu c ≤ u) => safe_mono h hu
    have qa := qi64_sound (ru := c.ar) (bk := bk) (sC := c.sCut) hy1 hy2 hg1 hg2 ha ha' ham ham'
      (by linarith only [hla]) (by linarith only [hla])
      (by rw [abs_le]; constructor <;> linarith only [ha, ha', har])
      (hd (by unfold distance; omega)) (hd (by unfold distance; omega))
      (hd (min_le_left _ _)) (hd (by unfold distance; omega))
    have qb := qi64_sound (ru := c.br) (bk := bk) (sC := c.sCut) hy1 hy2 hg1 hg2 hb hb' hbm hbm'
      (by linarith only [hlb]) (by linarith only [hlb])
      (by rw [abs_le]; constructor <;> linarith only [hb, hb', hbr])
      (hd (by unfold distance; omega)) (hd (by unfold distance; omega))
      (hd (min_le_right _ _)) (hd (by unfold distance; omega))
    have hmid := zivAbsUp_ge (zivSub_mem qa.1 qb.1)
    rw [← mul_sub, abs_mul, abs_of_pos (Real.exp_pos _)] at hmid
    refine le_trans (mul_le_mul_of_nonneg_left ?_ (val64_nonneg _)) (mul64Up_ge _ _)
    rw [val64_add, val64_add]
    have htri (a b c d : ℝ) : |a - b| ≤ |c - d| + |a - c| + |b - d| := by
      rw [show a - b = (c - d + (a - c)) - (b - d) by ring]
      exact (abs_sub _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
    refine le_trans ?_ (add_le_add (add_le_add hmid qa.2) qb.2)
    rw [← mul_add, ← mul_add]
    exact mul_le_mul_of_nonneg_left (htri _ _ _ _) hk.le

theorem normalized {n den root : ℝ} {bk v inv : ℕ}
    (hn : 0 < n) (hr : 0 < root)
    (hi : Real.exp (-((bk : ℝ) / 1000)) / den ≤ val64 inv ^ 2) :
    Real.sqrt (1 / n / den) *
        (root * (Real.exp (-((bk : ℝ) / 2000)) * val64 v) / root) ≤
      (((mul64Up v inv + 65535) >>> 16 : ℕ) : ℝ) / (Real.sqrt n * (2 : ℝ)^48) := by
  rw [mul_div_cancel_left₀ _ hr.ne']
  have hs : Real.sqrt (1 / n / den) * Real.exp (-((bk : ℝ) / 2000)) =
      Real.sqrt (Real.exp (-((bk : ℝ) / 1000)) / den) / Real.sqrt n := by
    have he : Real.sqrt (Real.exp (-((bk : ℝ) / 1000))) =
        Real.exp (-((bk : ℝ) / 2000)) := by
      rw [← Real.sqrt_sq (Real.exp_pos (-((bk : ℝ) / 2000))).le, ← Real.exp_nat_mul]
      congr 2
      push_cast
      ring
    rw [Real.sqrt_div (by positivity), Real.sqrt_div (by positivity), Real.sqrt_one,
      Real.sqrt_div (Real.exp_pos _).le, he]
    ring
  rw [← mul_assoc, hs, div_mul_eq_mul_div, mul_comm _ (val64 v),
    mul_comm (Real.sqrt n), ← div_div]
  refine div_le_div_of_nonneg_right ?_ (Real.sqrt_nonneg _)
  exact (mul_le_mul_of_nonneg_left ((Real.sqrt_le_left (val64_nonneg inv)).mpr hi)
    (val64_nonneg _)).trans ((mul64Up_ge _ _).trans (shift16_ceil_ge _))

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.CutBounds
