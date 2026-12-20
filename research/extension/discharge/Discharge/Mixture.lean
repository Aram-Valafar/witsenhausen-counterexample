import Discharge.SideSound
import Discharge.Series

/-! `ShapeCells.convexity.mixture`: `0 < ∫ mixFloor d t z ∂noise` for
`5.125 ≤ d ≤ 10` and `1.57 ≤ t ≤ d − 1.208`.

A box tree (`gen_mixture.py`) covers the region with boxes `d ∈ [D0, D1]/1024`,
`t ∈ [T0, T1]/1024`. On a box the checker cuts `z ∈ [−1, 12)` into 832 cells of
width 1/64. On a cell, `fN` bounds `mixPolynomial` below, the weight
`exp(min(·, 0))` is bounded by its corner value, and the Gaussian mass by the
density at the far endpoint (positive part) or the near one (negative part).
Weight, density and a scale `e^s` share one fixed-point exponential, so nothing
underflows. Left of −1 the integrand is nonnegative; right of 12 the moment
`E z¹⁴⁴` bounds it. `gen_mixture.py` emulates the checker exactly. -/

namespace Witsenhausen.Anchor.Discharge.Mixture

open MeasureTheory Real Set Fix SideCheck

/-! ### The checker -/

/-- Division rounding up, for `d > 0`. -/
def cdz (x d : ℤ) : ℤ := -((-x) / d)

/-- `φ(0)·2⁴⁰`, rounded down and up. -/
def PL0 : ℤ := 438641676112
def PU0 : ℤ := 438641676113

/-- `64²·min z²` and `64²·max z²` on the cell `[k, k+1]/64`. -/
def kk (k : ℤ) : ℤ := min (k * k) ((k + 1) * (k + 1))
def kf (k : ℤ) : ℤ := max (k * k) ((k + 1) * (k + 1))

/-- `fN/4194304000` is below `mixPolynomial d z` on the cell, for `d ∈ [D0, D1]/1024`. -/
def fN (D0 D1 k : ℤ) : ℤ :=
    (if 4096 ≤ kk k then (kk k - 4096) * (1000 * D0 - 421888)
     else (kk k - 4096) * (1000 * D1 - 421888) - 1687552 * (4096 - kk k))
    - 16000 * ((k + 1) * (4096 + (k + 1) * (k + 1)))

/-- Exponent of a positive cell at scale 2⁴⁰: weight corner, plus `s`, minus `z_far²/2`. -/
def posA (D1 T1 s k : ℤ) : ℤ :=
    (min ((1000 * D1 + 843776) * (16 * k - T1)) 0 * 1048576
        + 1000 * (s * one - kf k * 134217728)) / 1000

def posC (D0 D1 T1 s k : ℤ) : ℤ :=
    mulDn (mulDn PL0 (D0 * fN D0 D1 k * 16 / 125)) (expDnN (posA D1 T1 s k)) / 64

/-- Exponent of a negative cell: weight corner, plus `s`, minus `z_near²/2` (exact). -/
def negA (D0 T0 s k : ℤ) : ℤ :=
    min (D0 * (16 * (k + 1) - T0)) 0 * 1048576 + s * one - kk k * 134217728

def negC (D0 D1 T0 s k : ℤ) : ℤ :=
    cdz (mulUp (mulUp PU0 (cdz ((1000 * D1 + 843776) * (-fN D0 D1 k) * 4) 15625))
        (expUpN (negA D0 T0 s k))) 64

def cellC (D0 D1 T0 T1 s k : ℤ) : ℤ :=
    if 0 ≤ fN D0 D1 k then posC D0 D1 T1 s k else -negC D0 D1 T0 s k

def sumC (D0 D1 T0 T1 s : ℤ) : ℕ → ℤ
    | 0 => 0
    | n + 1 => sumC D0 D1 T0 T1 s n + cellC D0 D1 T0 T1 s ((n : ℤ) - 64)

/-- `e^s (d₁ + 0.824)·2·E z¹⁴⁴/12¹⁴¹`, rounded up. -/
def tailC (D1 s : ℤ) : ℤ :=
    cdz ((1000 * D1 + 843776) * 2 * (dfact 143 : ℤ) * expUpN (s * one)) (1024000 * 12 ^ 141)

def boxOK (D0 D1 T0 T1 s : ℤ) : Bool :=
    decide (5248 ≤ D0) && decide (tailC D1 s < sumC D0 D1 T0 T1 s 832)

inductive Tree
    | skip
    | leaf (s : ℤ)
    | dsplit (m : ℤ) (l r : Tree)
    | tsplit (m : ℤ) (l r : Tree)

/-- Points of the region have `1024 t ≤ 1024 d − 1236.992`. -/
def clip (D1 T1 : ℤ) : ℤ := min T1 (cdz (1000 * D1 - 1236992) 1000)

def Tree.ok : Tree → ℤ → ℤ → ℤ → ℤ → Bool
    | .skip, _, D1, T0, _ => decide (1000 * D1 - 1236992 < 1000 * T0)
    | .leaf s, D0, D1, T0, T1 => boxOK D0 D1 T0 (clip D1 T1) s
    | .dsplit m l r, D0, D1, T0, T1 => l.ok D0 m T0 T1 && r.ok m D1 T0 T1
    | .tsplit m l r, D0, D1, T0, T1 => l.ok D0 D1 T0 m && r.ok D0 D1 m T1

/-! ### Pointwise bounds -/

theorem expDnN_nonneg (a : ℤ) : 0 ≤ expDnN a := by
    cases a <;> exact Int.natCast_nonneg _

theorem sq_cell (k : ℤ) {z : ℝ} (h0 : (k : ℝ) / 64 ≤ z) (h1 : z ≤ ((k : ℝ) + 1) / 64) :
        ((kk k : ℤ) : ℝ) / 4096 ≤ z ^ 2 ∧ z ^ 2 ≤ ((kf k : ℤ) : ℝ) / 4096 := by
    simp only [kk, kf, Int.cast_min, Int.cast_max, Int.cast_mul, Int.cast_add, Int.cast_one]
    have a1 := min_le_left ((k : ℝ) * k) ((k + 1) * (k + 1))
    have a2 := min_le_right ((k : ℝ) * k) ((k + 1) * (k + 1))
    have b1 := le_max_left ((k : ℝ) * k) ((k + 1) * (k + 1))
    have b2 := le_max_right ((k : ℝ) * k) ((k + 1) * (k + 1))
    rcases le_or_gt 0 k with hk | hk
    · have hk' : (0 : ℝ) ≤ k := by exact_mod_cast hk
      have z0 : 0 ≤ z := le_trans (by positivity) h0
      constructor
      · nlinarith [mul_le_mul h0 h0 (by positivity) z0]
      · nlinarith [mul_le_mul h1 h1 z0 (by linarith)]
    · have hk' : (k : ℝ) + 1 ≤ 0 := by exact_mod_cast (show k + 1 ≤ 0 by omega)
      have z0 : z ≤ 0 := h1.trans (by linarith)
      constructor
      · nlinarith [mul_le_mul (neg_le_neg h1) (neg_le_neg h1) (by linarith) (by linarith)]
      · nlinarith [mul_le_mul (neg_le_neg h0) (neg_le_neg h0) (by linarith) (by linarith)]

theorem cube_mono {z w : ℝ} (h : z ≤ w) : z * (1 + z ^ 2) ≤ w * (1 + w ^ 2) := by
    have : 0 ≤ 1 + w ^ 2 + w * z + z ^ 2 := by nlinarith [sq_nonneg (w + z)]
    nlinarith [mul_nonneg (sub_nonneg.2 h) this]

/-- The real value of `fN`. -/
noncomputable def fR (D0 D1 k : ℤ) : ℝ := (fN D0 D1 k : ℝ) / 4194304000

theorem poly_lo {D0 D1 k : ℤ} {d z : ℝ} (hD : 422 ≤ D0) (hd0 : (D0 : ℝ) / 1024 ≤ d)
        (hd1 : d ≤ (D1 : ℝ) / 1024) (h0 : (k : ℝ) / 64 ≤ z) (h1 : z ≤ ((k : ℝ) + 1) / 64) :
        fR D0 D1 k ≤ mixPolynomial d z := by
    obtain ⟨q0, -⟩ := sq_cell k h0 h1
    have c3 := cube_mono h1
    have hD' : (422 : ℝ) ≤ D0 := by exact_mod_cast hD
    unfold fR fN mixPolynomial
    split_ifs with hK
    · have hK' : (4096 : ℝ) ≤ ((kk k : ℤ) : ℝ) := by exact_mod_cast hK
      have m := mul_le_mul (show ((kk k : ℤ) : ℝ) / 4096 - 1 ≤ z ^ 2 - 1 by linarith)
          (show (D0 : ℝ) / 1024 - 0.412 ≤ d - 0.412 by linarith) (by linarith) (by linarith)
      rw [max_eq_right (by linarith : 1 - z ^ 2 ≤ 0)]
      push_cast
      linarith
    · have hK' : ((kk k : ℤ) : ℝ) < 4096 := by exact_mod_cast not_le.1 hK
      have m1 := mul_le_mul_of_nonneg_right
          (show ((kk k : ℤ) : ℝ) / 4096 - 1 ≤ z ^ 2 - 1 by linarith)
          (show (0 : ℝ) ≤ d - 0.412 by linarith)
      have m2 := mul_le_mul_of_nonpos_left
          (show d - 0.412 ≤ (D1 : ℝ) / 1024 - 0.412 by linarith)
          (show ((kk k : ℤ) : ℝ) / 4096 - 1 ≤ 0 by linarith)
      have mx : max (1 - z ^ 2) 0 ≤ 1 - ((kk k : ℤ) : ℝ) / 4096 :=
          max_le (by linarith) (by linarith)
      push_cast
      linarith

/-- Lower corner of the positive-part weight. -/
theorem weight_lo {D1 T1 k : ℤ} {d t z : ℝ} (hd : 0 ≤ d) (hd1 : d ≤ (D1 : ℝ) / 1024)
        (hz : (k : ℝ) / 64 ≤ z) (ht : t ≤ (T1 : ℝ) / 1024) :
        min (((1000 * D1 + 843776) * (16 * k - T1) : ℤ) : ℝ) 0 / 1048576000 ≤
            min ((d + 0.824) * (z - t)) 0 := by
    have hX : (((1000 * D1 + 843776) * (16 * k - T1) : ℤ) : ℝ) / 1048576000 =
            ((D1 : ℝ) / 1024 + 0.824) * ((k : ℝ) / 64 - (T1 : ℝ) / 1024) := by
        push_cast; ring
    set X : ℝ := (((1000 * D1 + 843776) * (16 * k - T1) : ℤ) : ℝ)
    have a1 := min_le_left X 0
    have a2 := min_le_right X 0
    refine le_min ?_ (by linarith)
    rcases le_total 0 (z - t) with h | h
    · nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ d + 0.824) h]
    · have m1 := mul_le_mul_of_nonpos_right (show d + 0.824 ≤ (D1 : ℝ) / 1024 + 0.824 by linarith) h
      have m2 := mul_le_mul_of_nonneg_left (show (k : ℝ) / 64 - (T1 : ℝ) / 1024 ≤ z - t by linarith)
          (show (0 : ℝ) ≤ (D1 : ℝ) / 1024 + 0.824 by linarith)
      linarith

/-- Upper corner of the negative-part weight. -/
theorem weight_hi {D0 T0 k : ℤ} {d t z : ℝ} (hD : 0 < (D0 : ℝ)) (hd0 : (D0 : ℝ) / 1024 ≤ d)
        (hz : z ≤ ((k : ℝ) + 1) / 64) (ht : (T0 : ℝ) / 1024 ≤ t) :
        min (d * (z - t)) 0 ≤ min (((D0 * (16 * (k + 1) - T0)) : ℤ) : ℝ) 0 / 1048576 := by
    have hY : (((D0 * (16 * (k + 1) - T0)) : ℤ) : ℝ) / 1048576 =
            (D0 : ℝ) / 1024 * (((k : ℝ) + 1) / 64 - (T0 : ℝ) / 1024) := by
        push_cast; ring
    set Y : ℝ := (((D0 * (16 * (k + 1) - T0)) : ℤ) : ℝ)
    rcases le_total 0 Y with h | h
    · rw [min_eq_right h, zero_div]; exact min_le_right _ _
    · rw [min_eq_left h]
      have hw : ((k : ℝ) + 1) / 64 - (T0 : ℝ) / 1024 ≤ 0 := by
          by_contra c
          have : 0 < (D0 : ℝ) / 1024 * (((k : ℝ) + 1) / 64 - (T0 : ℝ) / 1024) :=
              mul_pos (by positivity) (lt_of_not_ge c)
          linarith
      have hd : 0 ≤ d := le_trans (by positivity) hd0
      have m1 := mul_le_mul_of_nonneg_left (show z - t ≤ ((k : ℝ) + 1) / 64 - (T0 : ℝ) / 1024 by linarith) hd
      have m2 := mul_le_mul_of_nonpos_right hd0 hw
      exact (min_le_left _ _).trans (by linarith)

/-! ### Masses -/

theorem mass_lo {z0 z1 Q : ℝ} (h : z0 ≤ z1) (hQ : ∀ z ∈ Icc z0 z1, z ^ 2 ≤ Q) :
        (z1 - z0) * (phi 0 * exp (-(Q / 2))) ≤ noise.real (Ico z0 z1) := by
    rw [noise_Ico h]
    have := intervalIntegral.integral_mono_on (μ := volume) (f := fun _ => phi 0 * exp (-(Q / 2))) h
        (continuous_const.intervalIntegrable _ _) (continuous_phi.intervalIntegrable z0 z1) fun z hz => by
            rw [phi_exp z]
            exact mul_le_mul_of_nonneg_left (exp_le_exp.2 (by linarith [hQ z hz])) (phi_pos 0).le
    simp only [intervalIntegral.integral_const, smul_eq_mul] at this
    linarith

theorem mass_hi {z0 z1 Y : ℝ} (h : z0 ≤ z1) (hY : ∀ z ∈ Icc z0 z1, Y ≤ z ^ 2) :
        noise.real (Ico z0 z1) ≤ (z1 - z0) * (phi 0 * exp (-(Y / 2))) := by
    rw [noise_Ico h]
    have := intervalIntegral.integral_mono_on (μ := volume) (g := fun _ => phi 0 * exp (-(Y / 2))) h
        (continuous_phi.intervalIntegrable z0 z1) (continuous_const.intervalIntegrable _ _) fun z hz => by
            rw [phi_exp z]
            exact mul_le_mul_of_nonneg_left (exp_le_exp.2 (by linarith [hY z hz])) (phi_pos 0).le
    simp only [intervalIntegral.integral_const, smul_eq_mul] at this
    linarith

theorem PL0_le : val PL0 ≤ phi 0 :=
    le_trans (by unfold val PL0; norm_num) phi_zero_gt16.le

theorem le_PU0 : phi 0 ≤ val PU0 :=
    le_trans phi_zero_lt16.le (by unfold val PU0; norm_num)

/-! ### Cells -/

theorem pos_cell {D0 D1 T1 s k : ℤ} {d t : ℝ} (hD : 5248 ≤ D0) (hd0 : (D0 : ℝ) / 1024 ≤ d)
        (hd1 : d ≤ (D1 : ℝ) / 1024) (ht : t ≤ (T1 : ℝ) / 1024) (hf : 0 ≤ fN D0 D1 k) :
        Net (mixFloor d t) (Ico ((k : ℝ) / 64) (((k : ℝ) + 1) / 64))
            (val (posC D0 D1 T1 s k) * exp (-(s : ℝ))) := by
    have hD' : (5248 : ℝ) ≤ D0 := by exact_mod_cast hD
    have fR0 : 0 ≤ fR D0 D1 k := div_nonneg (by exact_mod_cast hf) (by norm_num)
    set a : ℝ := min (((1000 * D1 + 843776) * (16 * k - T1) : ℤ) : ℝ) 0 / 1048576000 with ha
    set Q : ℝ := ((kf k : ℤ) : ℝ) / 4096 with hQ
    have hpt : ∀ z ∈ Ico ((k : ℝ) / 64) (((k : ℝ) + 1) / 64),
            exp a / 2 * ((D0 : ℝ) / 1024) * fR D0 D1 k ≤ mixFloor d t z := by
        intro z hz
        have hP := poly_lo (by omega) hd0 hd1 hz.1 hz.2.le
        have hw : a ≤ min ((d + 0.824) * (z - t)) 0 := weight_lo (by linarith) hd1 hz.1 ht
        unfold mixFloor
        dsimp only
        rw [if_pos (fR0.trans hP)]
        have e1 : exp a / 2 ≤ exp (min ((d + 0.824) * (z - t)) 0) / 2 := by gcongr
        calc exp a / 2 * ((D0 : ℝ) / 1024) * fR D0 D1 k
                ≤ exp (min ((d + 0.824) * (z - t)) 0) / 2 * d * fR D0 D1 k := by gcongr
            _ ≤ _ := mul_le_mul_of_nonneg_left hP (mul_nonneg (by positivity) (by linarith))
    have net := Net.pos measurableSet_Ico (mul_nonneg (by positivity) fR0) hpt
        (mass_lo (Q := Q) (by linarith) fun z hz => (sq_cell k hz.1 hz.2).2)
    refine net.mono ?_
    -- the fixed-point chain
    have hF0 : 0 ≤ D0 * fN D0 D1 k * 16 / 125 :=
        Int.ediv_nonneg (mul_nonneg (mul_nonneg (by omega) hf) (by norm_num)) (by norm_num)
    have hF : val (D0 * fN D0 D1 k * 16 / 125) ≤ (D0 : ℝ) / 1024 / 2 * fR D0 D1 k :=
        (val_ediv_le _ (by norm_num)).trans (le_of_eq (by simp only [val, fR]; push_cast; ring))
    have hc : val (mulDn PL0 (D0 * fN D0 D1 k * 16 / 125)) ≤
            phi 0 * ((D0 : ℝ) / 1024 / 2 * fR D0 D1 k) :=
        (mulDn_le _ _).trans (mul_le_mul PL0_le hF (val_nonneg hF0) (phi_pos 0).le)
    have hA : val (posA D1 T1 s k) ≤ a + s - Q / 2 := by
        refine (val_ediv_le _ (by norm_num)).trans (le_of_eq ?_)
        simp only [val, ha, hQ]
        push_cast
        rw [one_eq]
        ring
    have hE := (expDnN_le (posA D1 T1 s k)).trans (exp_le_exp.2 hA)
    have hcE : val (mulDn (mulDn PL0 (D0 * fN D0 D1 k * 16 / 125)) (expDnN (posA D1 T1 s k))) ≤
            phi 0 * ((D0 : ℝ) / 1024 / 2 * fR D0 D1 k) * exp (a + s - Q / 2) :=
        (mulDn_le _ _).trans (mul_le_mul hc hE (val_nonneg (expDnN_nonneg _))
            (mul_nonneg (phi_pos 0).le (mul_nonneg (by positivity) fR0)))
    have hP : val (posC D0 D1 T1 s k) ≤
            phi 0 * ((D0 : ℝ) / 1024 / 2 * fR D0 D1 k) * exp (a + s - Q / 2) / 64 :=
        (val_ediv_le _ (by norm_num)).trans (by push_cast; gcongr)
    have ee : exp (a + s - Q / 2) * exp (-(s : ℝ)) = exp a * exp (-(Q / 2)) := by
        rw [← exp_add, ← exp_add]; ring_nf
    calc val (posC D0 D1 T1 s k) * exp (-(s : ℝ))
            ≤ phi 0 * ((D0 : ℝ) / 1024 / 2 * fR D0 D1 k) * exp (a + s - Q / 2) / 64 *
                exp (-(s : ℝ)) := mul_le_mul_of_nonneg_right hP (exp_pos _).le
        _ = phi 0 * ((D0 : ℝ) / 1024 / 2 * fR D0 D1 k) / 64 *
                (exp (a + s - Q / 2) * exp (-(s : ℝ))) := by ring
        _ = _ := by rw [ee]; ring

theorem neg_cell {D0 D1 T0 s k : ℤ} {d t : ℝ} (hD : 5248 ≤ D0) (hd0 : (D0 : ℝ) / 1024 ≤ d)
        (hd1 : d ≤ (D1 : ℝ) / 1024) (ht : (T0 : ℝ) / 1024 ≤ t) (hf : fN D0 D1 k < 0) :
        Net (mixFloor d t) (Ico ((k : ℝ) / 64) (((k : ℝ) + 1) / 64))
            (-val (negC D0 D1 T0 s k) * exp (-(s : ℝ))) := by
    have hD' : (5248 : ℝ) ≤ D0 := by exact_mod_cast hD
    have fR0 : fR D0 D1 k ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by exact_mod_cast hf.le) (by norm_num)
    have hd : 0 ≤ d := by linarith
    set b : ℝ := min (((D0 * (16 * (k + 1) - T0)) : ℤ) : ℝ) 0 / 1048576 with hb
    set K : ℝ := ((kk k : ℤ) : ℝ) / 4096 with hK
    set c : ℝ := (D1 : ℝ) / 1024 + 0.824 with hc
    have c0 : 0 ≤ c := by linarith
    have hpt : ∀ z ∈ Ico ((k : ℝ) / 64) (((k : ℝ) + 1) / 64),
            exp b * c * fR D0 D1 k ≤ mixFloor d t z := by
        intro z hz
        have hv : exp b * c * fR D0 D1 k ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) fR0
        unfold mixFloor
        dsimp only
        split_ifs with hP0
        · have : 0 ≤ exp (min ((d + 0.824) * (z - t)) 0) / 2 * d * mixPolynomial d z :=
              mul_nonneg (mul_nonneg (by positivity) hd) hP0
          linarith
        · have hP := poly_lo (by omega) hd0 hd1 hz.1 hz.2.le
          have hw : min (d * (z - t)) 0 ≤ b := weight_hi (by linarith) hd0 hz.2.le ht
          have e1 := exp_le_exp.2 hw
          have m1 := mul_le_mul_of_nonneg_left hP
              (mul_nonneg (exp_pos (min (d * (z - t)) 0)).le (by linarith : (0 : ℝ) ≤ d + 0.824))
          have m2 := mul_le_mul_of_nonpos_right
              (mul_le_mul e1 (show d + 0.824 ≤ c by linarith) (by linarith) (exp_pos _).le) fR0
          linarith
    have net := Net.neg measurableSet_Ico (mul_nonpos_of_nonneg_of_nonpos (by positivity) fR0) hpt
        (mass_hi (Y := K) (by linarith) fun z hz => (sq_cell k hz.1 hz.2).1)
    refine net.mono ?_
    have hW0 : 0 ≤ (1000 * D1 + 843776) * (-fN D0 D1 k) * 4 := by
        have : (0 : ℝ) ≤ D1 := by
            have : (0 : ℝ) ≤ (D1 : ℝ) / 1024 := by linarith
            linarith
        have : 0 ≤ D1 := by exact_mod_cast this
        exact mul_nonneg (mul_nonneg (by omega) (by omega)) (by norm_num)
    have hCn : c * (-fR D0 D1 k) ≤ val (cdz ((1000 * D1 + 843776) * (-fN D0 D1 k) * 4) 15625) :=
        le_trans (le_of_eq (by simp only [val, fR, hc]; push_cast; ring)) (le_val_ediv_up _ (by norm_num))
    have hcn0 : 0 ≤ c * (-fR D0 D1 k) := mul_nonneg c0 (by linarith)
    have hcc : phi 0 * (c * (-fR D0 D1 k)) ≤
            val (mulUp PU0 (cdz ((1000 * D1 + 843776) * (-fN D0 D1 k) * 4) 15625)) :=
        (mul_le_mul le_PU0 hCn hcn0 ((phi_pos 0).le.trans le_PU0)).trans (le_mulUp _ _)
    have hA : val (negA D0 T0 s k) = b + s - K / 2 := by
        simp only [val, hb, hK, negA]
        push_cast
        rw [one_eq]
        ring
    have hE : exp (b + s - K / 2) ≤ val (expUpN (negA D0 T0 s k)) := hA ▸ le_expUpN _
    have p0 : 0 ≤ phi 0 * (c * (-fR D0 D1 k)) := mul_nonneg (phi_pos 0).le hcn0
    have hcE : phi 0 * (c * (-fR D0 D1 k)) * exp (b + s - K / 2) ≤
            val (mulUp (mulUp PU0 (cdz ((1000 * D1 + 843776) * (-fN D0 D1 k) * 4) 15625))
                (expUpN (negA D0 T0 s k))) :=
        (mul_le_mul hcc hE (exp_pos _).le (p0.trans hcc)).trans (le_mulUp _ _)
    have hN' := le_val_ediv_up (mulUp (mulUp PU0 (cdz ((1000 * D1 + 843776) * (-fN D0 D1 k) * 4) 15625))
        (expUpN (negA D0 T0 s k))) (show (0 : ℤ) < 64 by norm_num)
    push_cast at hN'
    have hN : phi 0 * (c * (-fR D0 D1 k)) * exp (b + s - K / 2) / 64 ≤ val (negC D0 D1 T0 s k) :=
        le_trans (by gcongr) hN'
    have key := mul_le_mul_of_nonneg_right hN (exp_pos (-(s : ℝ))).le
    have ee : exp (b + s - K / 2) * exp (-(s : ℝ)) = exp b * exp (-(K / 2)) := by
        rw [← exp_add, ← exp_add]; ring_nf
    have eq : phi 0 * (c * (-fR D0 D1 k)) * exp (b + s - K / 2) / 64 * exp (-(s : ℝ)) =
            -(exp b * c * fR D0 D1 k * ((((k : ℝ) + 1) / 64 - (k : ℝ) / 64) *
                (phi 0 * exp (-(K / 2))))) := by
        rw [show phi 0 * (c * (-fR D0 D1 k)) * exp (b + s - K / 2) / 64 * exp (-(s : ℝ)) =
            phi 0 * (c * (-fR D0 D1 k)) / 64 * (exp (b + s - K / 2) * exp (-(s : ℝ))) by ring, ee]
        ring
    linarith

theorem cell_net {D0 D1 T0 T1 s k : ℤ} {d t : ℝ} (hD : 5248 ≤ D0) (hd0 : (D0 : ℝ) / 1024 ≤ d)
        (hd1 : d ≤ (D1 : ℝ) / 1024) (ht0 : (T0 : ℝ) / 1024 ≤ t) (ht1 : t ≤ (T1 : ℝ) / 1024) :
        Net (mixFloor d t) (Ico ((k : ℝ) / 64) (((k : ℝ) + 1) / 64))
            (val (cellC D0 D1 T0 T1 s k) * exp (-(s : ℝ))) := by
    unfold cellC
    split_ifs with hf
    · exact pos_cell hD hd0 hd1 ht1 hf
    · rw [val_neg]; exact neg_cell hD hd0 hd1 ht0 (not_le.1 hf)

theorem sum_net {D0 D1 T0 T1 s : ℤ} {d t : ℝ} (hD : 5248 ≤ D0) (hd0 : (D0 : ℝ) / 1024 ≤ d)
        (hd1 : d ≤ (D1 : ℝ) / 1024) (ht0 : (T0 : ℝ) / 1024 ≤ t) (ht1 : t ≤ (T1 : ℝ) / 1024) :
        ∀ n : ℕ, Net (mixFloor d t) (Ico (-1) (((n : ℝ) - 64) / 64))
            (val (sumC D0 D1 T0 T1 s n) * exp (-(s : ℝ)))
    | 0 => by
        have e : (((0 : ℕ) : ℝ) - 64) / 64 = -1 := by norm_num
        rw [e, Ico_self]
        simpa [sumC, val] using (Net.empty (f := mixFloor d t))
    | n + 1 => by
        have h := sum_net (s := s) hD hd0 hd1 ht0 ht1 n
        have c := cell_net (s := s) (k := (n : ℤ) - 64) hD hd0 hd1 ht0 ht1
        push_cast at c
        have u := h.union c Ico_disjoint_Ico_same measurableSet_Ico
        rw [Ico_union_Ico_eq_Ico (by have := n.cast_nonneg (α := ℝ); linarith) (by linarith)] at u
        have ev : val (sumC D0 D1 T0 T1 s (n + 1)) * exp (-(s : ℝ)) =
                val (sumC D0 D1 T0 T1 s n) * exp (-(s : ℝ)) +
                    val (cellC D0 D1 T0 T1 s ((n : ℤ) - 64)) * exp (-(s : ℝ)) := by
            simp only [sumC, val_add]; ring
        rw [ev]
        convert u using 3
        push_cast; ring

/-! ### Outside `[−1, 12)` -/

theorem left_net {d t : ℝ} (hd : 0.412 ≤ d) : Net (mixFloor d t) (Iio (-1)) 0 := by
    have hpt : ∀ z ∈ Iio (-1 : ℝ), 0 ≤ mixFloor d t z := by
        intro z hz
        have hz : z < -1 := hz
        have hP : 0 ≤ mixPolynomial d z := by
            unfold mixPolynomial
            rw [max_eq_right (by nlinarith)]
            nlinarith [mul_nonneg (show 0 ≤ z ^ 2 - 1 by nlinarith) (show 0 ≤ d - 0.412 by linarith),
                mul_nonneg (show 0 ≤ -z by linarith) (show 0 ≤ 1 + z ^ 2 by positivity)]
        unfold mixFloor
        dsimp only
        rw [if_pos hP]
        exact mul_nonneg (mul_nonneg (by positivity) (by linarith)) hP
    simpa using Net.pos (m := 0) measurableSet_Iio le_rfl hpt measureReal_nonneg

theorem tail_net {D1 s : ℤ} {d t : ℝ} (hd : 0.412 ≤ d) (hd1 : d ≤ (D1 : ℝ) / 1024) :
        Net (mixFloor d t) (Ici 12) (-(val (tailC D1 s) * exp (-(s : ℝ)))) := by
    set c : ℝ := (D1 : ℝ) / 1024 + 0.824 with hc
    have c0 : 0 ≤ c := by linarith
    have hq : ∀ z : ℝ, 0 ≤ c * 2 * z ^ 144 / 12 ^ 141 := fun z => by
        have : 0 ≤ z ^ 144 := by positivity
        positivity
    have hi : Integrable (fun z : ℝ => c * 2 * z ^ 144 / 12 ^ 141) noise :=
        ((noise_integrable_pow 144).const_mul (c * 2)).div_const _
    have hpt : ∀ z ∈ Ici (12 : ℝ), -mixFloor d t z ≤ c * 2 * z ^ 144 / 12 ^ 141 := by
        intro z hz
        have hz : (12 : ℝ) ≤ z := hz
        have h1 : -mixFloor d t z ≤ c * (z * (1 + z ^ 2)) := by
            have s0 : 0 ≤ z * (1 + z ^ 2) := mul_nonneg (by linarith) (by positivity)
            unfold mixFloor
            dsimp only
            split_ifs with hP0
            · have : 0 ≤ exp (min ((d + 0.824) * (z - t)) 0) / 2 * d * mixPolynomial d z :=
                  mul_nonneg (mul_nonneg (by positivity) (by linarith)) hP0
              nlinarith [mul_nonneg c0 s0]
            · have e1 : exp (min (d * (z - t)) 0) ≤ 1 := exp_le_one_iff.2 (min_le_right _ _)
              have hP' : -mixPolynomial d z ≤ z * (1 + z ^ 2) := by
                  unfold mixPolynomial
                  rw [max_eq_right (by nlinarith)]
                  nlinarith [mul_nonneg (show 0 ≤ z ^ 2 - 1 by nlinarith) (show 0 ≤ d - 0.412 by linarith)]
              have m1 := mul_le_mul_of_nonneg_right
                  (mul_le_mul_of_nonneg_right e1 (by linarith : (0 : ℝ) ≤ d + 0.824))
                  (by linarith : 0 ≤ -mixPolynomial d z)
              have m2 := mul_le_mul_of_nonneg_left hP' (by linarith : (0 : ℝ) ≤ d + 0.824)
              have m3 := mul_le_mul_of_nonneg_right (show d + 0.824 ≤ c by linarith) s0
              nlinarith
        have h2 : z * (1 + z ^ 2) ≤ 2 * z ^ 144 / 12 ^ 141 := by
            have p : (12 : ℝ) ^ 141 ≤ z ^ 141 := pow_le_pow_left₀ (by norm_num) hz 141
            have z3 : 0 ≤ z ^ 3 := by positivity
            rw [le_div_iff₀ (by positivity)]
            have e : z ^ 144 = z ^ 3 * z ^ 141 := by ring
            nlinarith [mul_le_mul_of_nonneg_left p z3]
        calc -mixFloor d t z ≤ c * (z * (1 + z ^ 2)) := h1
            _ ≤ c * (2 * z ^ 144 / 12 ^ 141) := mul_le_mul_of_nonneg_left h2 c0
            _ = _ := by ring
    refine (Net.dom measurableSet_Ici hq hi hpt).mono ?_
    have I : ∫ z, c * 2 * z ^ 144 / 12 ^ 141 ∂noise = c * 2 * (dfact 143 : ℝ) / 12 ^ 141 := by
        have g := gm_dfact 71
        norm_num at g
        rw [integral_div, MeasureTheory.integral_const_mul, noise_moment, g]
    rw [I, neg_le_neg_iff]
    have hs : val (s * one) = s := by simp only [val]; push_cast; rw [one_eq]; field_simp
    have hE : exp (s : ℝ) ≤ val (expUpN (s * one)) := hs ▸ le_expUpN _
    have hT := le_val_ediv_up ((1000 * D1 + 843776) * 2 * (dfact 143 : ℤ) * expUpN (s * one))
        (show (0 : ℤ) < 1024000 * 12 ^ 141 by norm_num)
    have hv : val ((1000 * D1 + 843776) * 2 * (dfact 143 : ℤ) * expUpN (s * one)) /
            ((1024000 * 12 ^ 141 : ℤ) : ℝ) =
            c * 2 * (dfact 143 : ℝ) / 12 ^ 141 * val (expUpN (s * one)) := by
        simp only [val, hc]; push_cast; ring
    rw [hv] at hT
    have hT' : c * 2 * (dfact 143 : ℝ) / 12 ^ 141 * exp (s : ℝ) ≤ val (tailC D1 s) :=
        le_trans (mul_le_mul_of_nonneg_left hE (by positivity)) hT
    have fin := mul_le_mul_of_nonneg_right hT' (exp_pos (-(s : ℝ))).le
    rw [mul_assoc, ← exp_add, add_neg_cancel, exp_zero, mul_one] at fin
    linarith

/-! ### Integrability and the whole line -/

theorem Net.le_integral {f : ℝ → ℝ} {r : ℝ} (h : Net f univ r) (hi : Integrable f noise) :
        r ≤ ∫ z, f z ∂noise := by
    obtain ⟨P, N, p, n, e, hp, hn⟩ := h
    rw [Measure.restrict_univ] at hp hn
    rw [integral_eq_lintegral_pos_part_sub_lintegral_neg_part hi]
    have h1 : P ≤ (∫⁻ z, ENNReal.ofReal (f z) ∂noise).toReal :=
        (ENNReal.ofReal_le_iff_le_toReal hi.lintegral_lt_top.ne).1 hp
    have h2 : (∫⁻ z, ENNReal.ofReal (-f z) ∂noise).toReal ≤ N := ENNReal.toReal_le_of_le_ofReal n hn
    linarith

theorem poly_abs {d z : ℝ} (hd : 0.412 ≤ d) :
        |mixPolynomial d z| ≤ (d + 3) * (1 + (z ^ 2 + z ^ 4)) := by
    unfold mixPolynomial
    have m0 : 0 ≤ max (1 - z ^ 2) 0 := le_max_right _ _
    have m1 : max (1 - z ^ 2) 0 ≤ 1 := max_le (by nlinarith) (by norm_num)
    have q1 := mul_nonneg (show 0 ≤ z ^ 2 + 1 by positivity) (sq_nonneg (z + 1))
    have q2 := mul_nonneg (show 0 ≤ z ^ 2 + 1 by positivity) (sq_nonneg (z - 1))
    have z2 := sq_nonneg z
    have z4 : 0 ≤ z ^ 4 := by positivity
    rw [abs_le]
    constructor
    · nlinarith [mul_nonneg z2 (by linarith : (0 : ℝ) ≤ d - 0.412)]
    · nlinarith [mul_nonneg z2 (by linarith : (0 : ℝ) ≤ d - 0.412)]

theorem mixFloor_integrable {d t : ℝ} (hd : 0.412 ≤ d) : Integrable (mixFloor d t) noise := by
    have hp : Continuous (mixPolynomial d) := by unfold mixPolynomial; fun_prop
    have hm : Measurable (mixFloor d t) := by
        show Measurable fun z => if 0 ≤ mixPolynomial d z
            then exp (min ((d + 0.824) * (z - t)) 0) / 2 * d * mixPolynomial d z
            else exp (min (d * (z - t)) 0) * (d + 0.824) * mixPolynomial d z
        exact Measurable.ite (measurableSet_le measurable_const hp.measurable)
            (by fun_prop) (by fun_prop)
    have hg := ((integrable_const (1 : ℝ)).add ((noise_integrable_pow 2).add
        (noise_integrable_pow 4))).const_mul ((d + 1) * (d + 3))
    refine hg.mono' hm.aestronglyMeasurable (ae_of_all _ fun z => ?_)
    have B := poly_abs (z := z) hd
    have W : |mixFloor d t z| ≤ (d + 1) * |mixPolynomial d z| := by
        unfold mixFloor
        dsimp only
        split_ifs with hP0
        · have e1 : exp (min ((d + 0.824) * (z - t)) 0) ≤ 1 := exp_le_one_iff.2 (min_le_right _ _)
          rw [abs_of_nonneg hP0, abs_of_nonneg (mul_nonneg (mul_nonneg (by positivity) (by linarith)) hP0)]
          have := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
              (show exp (min ((d + 0.824) * (z - t)) 0) / 2 ≤ 1 by linarith) (by linarith : 0 ≤ d)) hP0
          nlinarith
        · have e1 : exp (min (d * (z - t)) 0) ≤ 1 := exp_le_one_iff.2 (min_le_right _ _)
          have hn : mixPolynomial d z < 0 := lt_of_not_ge hP0
          rw [abs_of_neg hn, abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos
              (mul_nonneg (exp_pos _).le (by linarith)) hn.le)]
          have := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right e1
              (by linarith : (0 : ℝ) ≤ d + 0.824)) (by linarith : 0 ≤ -mixPolynomial d z)
          nlinarith
    rw [Real.norm_eq_abs]
    calc |mixFloor d t z| ≤ (d + 1) * |mixPolynomial d z| := W
        _ ≤ (d + 1) * ((d + 3) * (1 + (z ^ 2 + z ^ 4))) := mul_le_mul_of_nonneg_left B (by linarith)
        _ = _ := by simp only [Pi.add_apply]; ring

theorem boxOK_sound {D0 D1 T0 T1 s : ℤ} (h : boxOK D0 D1 T0 T1 s = true) {d t : ℝ}
        (hd0 : (D0 : ℝ) / 1024 ≤ d) (hd1 : d ≤ (D1 : ℝ) / 1024)
        (ht0 : (T0 : ℝ) / 1024 ≤ t) (ht1 : t ≤ (T1 : ℝ) / 1024) :
        0 < ∫ z, mixFloor d t z ∂noise := by
    simp only [boxOK, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨hD, hS⟩ := h
    have hD' : (5248 : ℝ) ≤ D0 := by exact_mod_cast hD
    have hd : (0.412 : ℝ) ≤ d := by linarith
    have mid := sum_net (s := s) hD hd0 hd1 ht0 ht1 832
    have e : (((832 : ℕ) : ℝ) - 64) / 64 = 12 := by norm_num
    rw [e] at mid
    have u := (left_net (t := t) hd).union mid
        (Set.disjoint_left.2 fun z h1 h2 => by
            simp only [mem_Iio, mem_Ico] at h1 h2; linarith) measurableSet_Ico
    rw [Iio_union_Ico_eq_Iio (by norm_num)] at u
    have w := u.union (tail_net (s := s) (t := t) hd hd1)
        (Set.disjoint_left.2 fun z h1 h2 => by
            simp only [mem_Iio, mem_Ici] at h1 h2; linarith) measurableSet_Ici
    rw [Iio_union_Ici] at w
    refine lt_of_lt_of_le ?_ (Net.le_integral w (mixFloor_integrable hd))
    have h1 : val (tailC D1 s) < val (sumC D0 D1 T0 T1 s 832) := val_lt hS
    have h2 := exp_pos (-(s : ℝ))
    nlinarith [mul_lt_mul_of_pos_right h1 h2]

theorem Tree.ok_sound : ∀ (tr : Tree) {D0 D1 T0 T1 : ℤ}, tr.ok D0 D1 T0 T1 = true →
        ∀ {d t : ℝ}, (D0 : ℝ) / 1024 ≤ d → d ≤ (D1 : ℝ) / 1024 → (T0 : ℝ) / 1024 ≤ t →
            t ≤ (T1 : ℝ) / 1024 → t ≤ d + 0.362 - 1.57 → 0 < ∫ z, mixFloor d t z ∂noise
    | .skip, D0, D1, T0, T1, h, d, t, hd0, hd1, ht0, ht1, hr => by
        simp only [Tree.ok, decide_eq_true_eq] at h
        have : ((1000 * D1 - 1236992 : ℤ) : ℝ) < ((1000 * T0 : ℤ) : ℝ) := by exact_mod_cast h
        push_cast at this
        linarith
    | .leaf s, D0, D1, T0, T1, h, d, t, hd0, hd1, ht0, ht1, hr => by
        simp only [Tree.ok] at h
        refine boxOK_sound h hd0 hd1 ht0 ?_
        have hc := le_ediv_up (1000 * D1 - 1236992) (show (0 : ℤ) < 1000 by norm_num)
        unfold clip cdz
        rw [Int.cast_min, ← min_div_div_right (by norm_num : (0 : ℝ) ≤ 1024)]
        refine le_min ht1 ?_
        push_cast at hc ⊢
        linarith
    | .dsplit m l r, D0, D1, T0, T1, h, d, t, hd0, hd1, ht0, ht1, hr => by
        simp only [Tree.ok, Bool.and_eq_true] at h
        rcases le_total d ((m : ℝ) / 1024) with hm | hm
        · exact l.ok_sound h.1 hd0 hm ht0 ht1 hr
        · exact r.ok_sound h.2 hm hd1 ht0 ht1 hr
    | .tsplit m l r, D0, D1, T0, T1, h, d, t, hd0, hd1, ht0, ht1, hr => by
        simp only [Tree.ok, Bool.and_eq_true] at h
        rcases le_total t ((m : ℝ) / 1024) with hm | hm
        · exact l.ok_sound h.1 hd0 hd1 ht0 hm hr
        · exact r.ok_sound h.2 hd0 hd1 hm ht1 hr

/-! ### The certificate -/

/-- Generated by `gen_mixture.py`. -/
def tree : Tree :=
    (.dsplit 7744 (.tsplit 4057 (.dsplit 6496 (.tsplit 2832 (.dsplit 5872 (.tsplit 2219 (.leaf 1) (.leaf 2)) (.leaf 1)) (.dsplit 5872 (.tsplit 3444 (.leaf 3) (.leaf 5)) (.leaf 3))) (.tsplit 2832 (.leaf 1) (.leaf 3))) (.dsplit 6496 (.dsplit 5872 (.dsplit 5560 (.dsplit 5404 (.leaf 7) (.leaf 7)) (.tsplit 4346 (.leaf 7) (.dsplit 5716 (.leaf 9) (.leaf 9)))) (.tsplit 4658 (.leaf 7) (.dsplit 6184 (.leaf 10) (.leaf 10)))) (.tsplit 5282 (.leaf 7) (.dsplit 7120 (.dsplit 6808 (.leaf 13) (.leaf 13)) (.tsplit 5895 (.leaf 13) (.dsplit 7432 (.leaf 16) (.leaf 16))))))) (.tsplit 5305 (.dsplit 8992 (.tsplit 3456 (.leaf 1) (.leaf 5)) (.tsplit 3456 (.leaf 1) (.leaf 5))) (.dsplit 8992 (.tsplit 6530 (.leaf 13) (.dsplit 8368 (.dsplit 8056 (.leaf 20) (.leaf 20)) (.tsplit 7143 (.leaf 20) (.dsplit 8680 (.leaf 24) (.leaf 24))))) (.tsplit 7154 (.leaf 13) (.dsplit 9616 (.tsplit 7767 (.leaf 24) (.dsplit 9304 (.leaf 28) (.leaf 28))) (.leaf 24))))))

theorem tree_ok : tree.ok 5248 10240 1607 9216 = true := by decide +kernel

theorem mixture_cells : MixtureCells := by
    intro d hd t ht
    refine Tree.ok_sound tree tree_ok ?_ ?_ ?_ ?_ ht.2
    · norm_num; linarith [hd.1]
    · norm_num; linarith [hd.2]
    · norm_num; linarith [ht.1]
    · norm_num; linarith [ht.2, hd.2]

end Witsenhausen.Anchor.Discharge.Mixture
