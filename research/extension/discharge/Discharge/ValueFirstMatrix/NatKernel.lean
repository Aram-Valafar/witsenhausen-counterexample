import Discharge.ValueFirstSheetR

/-! 100% pure-`Nat` 64-bit fixed-point arithmetic (`SC64 = 2^64`), outward-rounded
`decay64Dn`/`decay64Up`/`expPos64Up`/`cosh64Up`/`sinhc64Up`, `sqrt64Up` (pure-`Nat` Newton),
and pure-`Nat` signed intervals (`SNat`/`SIv`) for blazingly fast Lean kernel verification
of `ValueCells.first.matrix`. Zero `Int`, zero `Nat.log2`, zero `Nat.sqrt`. -/

open Real

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel

def SC64 : ℕ := 18446744073709551616
def SC64_M1 : ℕ := 18446744073709551615

noncomputable def val64 (n : ℕ) : ℝ := (n : ℝ) / (SC64 : ℝ)

private theorem sc64_eq_pow : SC64 = 2 ^ 64 := by norm_num [SC64]
private theorem sc64_pos_nat : 0 < SC64 := by norm_num [SC64]
private theorem sc64_pos : (0 : ℝ) < (SC64 : ℝ) := Nat.cast_pos.mpr sc64_pos_nat

theorem val64_nonneg (n : ℕ) : 0 ≤ val64 n := div_nonneg (Nat.cast_nonneg _) sc64_pos.le
theorem val64_zero : val64 0 = 0 := by simp [val64]
theorem val64_one : val64 SC64 = 1 := div_self sc64_pos.ne'

def mul64Dn (a b : ℕ) : ℕ := (a * b) >>> 64
def mul64Up (a b : ℕ) : ℕ := (a * b + SC64_M1) >>> 64
def div64Dn (a b : ℕ) : ℕ := if b == 0 then 0 else (a <<< 64) / b
def div64Up (a b : ℕ) : ℕ := if b == 0 then 0 else ((a <<< 64) + b - 1) / b

private def newtonDn (n : ℕ) : ℕ → ℕ → ℕ
  | 0, x => x
  | fuel + 1, x =>
    if x == 0 then 0 else
    let x' := (x + n / x) >>> 1
    if x' < x then newtonDn n fuel x' else x

private def sqrt64X0 (n : ℕ) : ℕ :=
  if n < (1 <<< 64) then (1 <<< 32)
  else if n < (1 <<< 80) then (1 <<< 40)
  else if n < (1 <<< 96) then (1 <<< 48)
  else if n < (1 <<< 112) then (1 <<< 56)
  else if n < (1 <<< 128) then (1 <<< 64)
  else if n < (1 <<< 144) then (1 <<< 72)
  else if n < (1 <<< 160) then (1 <<< 80)
  else if n < (1 <<< 192) then (1 <<< 96)
  else if n < (1 <<< 224) then (1 <<< 112)
  else n + 1

/-- Pure-`Nat` exact ceiling square root of `a * 2^64` (zero `Nat.log2`, zero `Nat.sqrt`). -/
def sqrt64Up (a : ℕ) : ℕ :=
  if a == 0 then 0
  else
    let n := a <<< 64
    let x0 := sqrt64X0 n
    let s := newtonDn n 16 x0
    if s * s < n then
      let s1 := s + 1
      if s1 * s1 < n then x0 else s1
    else s

private def sqr64Dn (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n + 1 => let s := sqr64Dn x n; (s * s) >>> 64

private def sqr64Up (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n + 1 => let s := sqr64Up x n; (s * s + SC64_M1) >>> 64

private def taylor8 (a d : ℕ) : ℕ :=
  let r := a + 8 * d
  let r := a * r + 56 * d * d
  let r := a * r + 336 * d * d * d
  let r := a * r + 1680 * d * d * d * d
  let r := a * r + 6720 * d * d * d * d * d
  let r := a * r + 20160 * d * d * d * d * d * d
  let r := a * r + 40320 * d * d * d * d * d * d * d
  a * r + 40320 * d * d * d * d * d * d * d * d

/-- Strict lower bound on `exp(-a/b) * 2^64` for `a ≥ 0, b > 0`. -/
def decay64Dn (a b : ℕ) : ℕ :=
  if a == 0 then SC64
  else if 50 * b ≤ a then 0
  else
    let d := b <<< 10
    let a2 := a * a
    let a4 := a2 * a2
    let a9 := a4 * a4 * a
    let extra := (2 * a9 + 9 * d - 1) / (9 * d)
    let t8 := taylor8 a d + extra
    let d2 := d * d; let d4 := d2 * d2; let d8 := d4 * d4
    sqr64Dn ((SC64 * (40320 * d8)) / t8) 10

/-- Strict upper bound on `exp(-a/b) * 2^64` for `a ≥ 0, b > 0`. -/
def decay64Up (a b : ℕ) : ℕ :=
  if a == 0 then SC64
  else
    let aC := min a (50 * b)
    let d := b <<< 10
    let t8 := taylor8 aC d
    let d2 := d * d; let d4 := d2 * d2; let d8 := d4 * d4
    sqr64Up ((SC64 * (40320 * d8) + t8 - 1) / t8) 10

/-- Strict upper bound on `exp(+a/b) * 2^64`. -/
def expPos64Up (a b : ℕ) : ℕ := div64Up SC64 (decay64Dn a b)

/-- Strict upper bounds on `(cosh(a/2^64), sinhc(a/2^64)) * 2^64`. -/
def coshSinhc64Up (a : ℕ) : ℕ × ℕ :=
  if a ≤ SC64 then
    let a2 := mul64Up a a
    let a4 := mul64Up a2 a2
    (SC64 + (a2 + 1) / 2 + (a4 + 19) / 20,
     SC64 + (a2 + 5) / 6 + (a4 + 99) / 100)
  else
    let ch := (expPos64Up a SC64 + decay64Up a SC64 + 1) / 2
    (ch, ch)

/-! ### Soundness Proofs for `NatKernel` -/

theorem mul64Dn_le (a b : ℕ) : val64 (mul64Dn a b) ≤ val64 a * val64 b := by
  unfold val64 mul64Dn
  rw [div_mul_div_comm, div_le_div_iff₀ sc64_pos (mul_pos sc64_pos sc64_pos)]
  have h1 : ((a * b) >>> 64) * SC64 ≤ a * b := by
    rw [sc64_eq_pow, Nat.shiftRight_eq_div_pow]; exact Nat.div_mul_le_self _ _
  have hR : (((a * b) >>> 64 : ℕ) : ℝ) * (SC64 : ℝ) ≤ ((a * b : ℕ) : ℝ) := by exact_mod_cast h1
  push_cast at hR
  have hmul := mul_le_mul_of_nonneg_right hR sc64_pos.le
  linarith

theorem mul64Up_ge (a b : ℕ) : val64 a * val64 b ≤ val64 (mul64Up a b) := by
  unfold val64 mul64Up
  rw [div_mul_div_comm, div_le_div_iff₀ (mul_pos sc64_pos sc64_pos) sc64_pos]
  have hpos : 0 < SC64 := sc64_pos_nat
  have h1 : a * b ≤ ((a * b + SC64_M1) >>> 64) * SC64 := by
    rw [sc64_eq_pow, Nat.shiftRight_eq_div_pow]
    have hpos2 : 0 < 2 ^ 64 := by positivity
    have hdiv := Nat.div_add_mod (a * b + SC64_M1) (2 ^ 64)
    have hmod := Nat.mod_lt (a * b + SC64_M1) hpos2
    have hm1 : SC64_M1 + 1 = 2 ^ 64 := by norm_num [SC64_M1]
    rw [mul_comm] at hdiv; omega
  have hR : ((a * b : ℕ) : ℝ) ≤ (((a * b + SC64_M1) >>> 64 : ℕ) : ℝ) * (SC64 : ℝ) := by exact_mod_cast h1
  push_cast at hR
  have hmul := mul_le_mul_of_nonneg_right hR sc64_pos.le
  linarith

theorem div64Dn_le (a b : ℕ) (hb : 0 < b) : val64 (div64Dn a b) ≤ val64 a / val64 b := by
  unfold val64 div64Dn
  have hne : b ≠ 0 := Nat.ne_of_gt hb
  simp only [beq_iff_eq, hne, ↓reduceIte]
  rw [div_div_div_cancel_right₀ sc64_pos.ne']
  have hbR : (0 : ℝ) < (b : ℝ) := Nat.cast_pos.mpr hb
  rw [div_le_div_iff₀ sc64_pos hbR]
  have h1 : ((a <<< 64) / b) * b ≤ a * SC64 := by
    have : a <<< 64 = a * SC64 := by rw [sc64_eq_pow, Nat.shiftLeft_eq]
    rw [← this]; exact Nat.div_mul_le_self _ _
  have hR : (((a <<< 64) / b : ℕ) : ℝ) * (b : ℝ) ≤ (a : ℝ) * (SC64 : ℝ) := by exact_mod_cast h1
  linarith

theorem div64Up_ge (a b : ℕ) (hb : 0 < b) : val64 a / val64 b ≤ val64 (div64Up a b) := by
  unfold val64 div64Up
  have hne : b ≠ 0 := Nat.ne_of_gt hb
  simp only [beq_iff_eq, hne, ↓reduceIte]
  rw [div_div_div_cancel_right₀ sc64_pos.ne']
  have hbR : (0 : ℝ) < (b : ℝ) := Nat.cast_pos.mpr hb
  rw [div_le_div_iff₀ hbR sc64_pos]
  have h1 : a * SC64 ≤ (((a <<< 64) + b - 1) / b) * b := by
    have hshift : a <<< 64 = a * SC64 := by rw [sc64_eq_pow, Nat.shiftLeft_eq]
    rw [← hshift]
    have hdiv := Nat.div_add_mod ((a <<< 64) + b - 1) b
    have hmod := Nat.mod_lt ((a <<< 64) + b - 1) hb
    rw [mul_comm] at hdiv; omega
  have hR : (a : ℝ) * (SC64 : ℝ) ≤ ((((a <<< 64) + b - 1) / b : ℕ) : ℝ) * (b : ℝ) := by exact_mod_cast h1
  linarith

private theorem sqrt64_branch (n s x0 : ℕ) (hx : n ≤ x0 * x0) :
    n ≤ (if s * s < n then if (s + 1) * (s + 1) < n then x0 else s + 1 else s) *
        (if s * s < n then if (s + 1) * (s + 1) < n then x0 else s + 1 else s) := by
  split_ifs <;> first | exact hx | omega

private theorem sqrt64X0_sq (n : ℕ) : n ≤ sqrt64X0 n * sqrt64X0 n := by
  have hsh (k : ℕ) : (1 <<< k) * (1 <<< k) = (1 <<< (2 * k)) := by
    simp only [Nat.shiftLeft_eq, one_mul, two_mul, Nat.pow_add]
  unfold sqrt64X0
  split_ifs
  · have := hsh 32; omega
  · have := hsh 40; omega
  · have := hsh 48; omega
  · have := hsh 56; omega
  · have := hsh 64; omega
  · have := hsh 72; omega
  · have := hsh 80; omega
  · have := hsh 96; omega
  · have := hsh 112; omega
  · nlinarith

theorem sqrt64Up_ge (a : ℕ) : Real.sqrt (val64 a) ≤ val64 (sqrt64Up a) := by
  unfold sqrt64Up
  by_cases ha : a = 0
  · simp [ha, val64]
  · simp only [beq_iff_eq, ha, ↓reduceIte]
    have hsq := sqrt64_branch (a <<< 64) (newtonDn (a <<< 64) 16 (sqrt64X0 (a <<< 64)))
      (sqrt64X0 (a <<< 64)) (sqrt64X0_sq (a <<< 64))
    generalize (if newtonDn (a <<< 64) 16 (sqrt64X0 (a <<< 64)) * newtonDn (a <<< 64) 16 (sqrt64X0 (a <<< 64)) < a <<< 64
      then if (newtonDn (a <<< 64) 16 (sqrt64X0 (a <<< 64)) + 1) * (newtonDn (a <<< 64) 16 (sqrt64X0 (a <<< 64)) + 1) < a <<< 64
           then sqrt64X0 (a <<< 64) else newtonDn (a <<< 64) 16 (sqrt64X0 (a <<< 64)) + 1
      else newtonDn (a <<< 64) 16 (sqrt64X0 (a <<< 64))) = r at hsq ⊢
    rw [Real.sqrt_le_iff]
    refine ⟨val64_nonneg r, ?_⟩
    unfold val64
    rw [div_pow, div_le_div_iff₀ sc64_pos (sq_pos_of_pos sc64_pos)]
    have hn : a <<< 64 = a * SC64 := by rw [sc64_eq_pow, Nat.shiftLeft_eq]
    have h1 : a * SC64 ≤ r * r := hn ▸ hsq
    have hR : (a : ℝ) * (SC64 : ℝ) ≤ (r : ℝ) * (r : ℝ) := by exact_mod_cast h1
    have hmul := mul_le_mul_of_nonneg_right hR sc64_pos.le
    rw [sq, sq]; linarith

private theorem sqr64Dn_le (x : ℕ) (n : ℕ) : val64 (sqr64Dn x n) ≤ (val64 x) ^ (2 ^ n) := by
  induction n with
  | zero => simp [sqr64Dn]
  | succ k ih =>
    simp only [sqr64Dn, pow_succ, pow_mul]
    have h1 : val64 (((sqr64Dn x k) * (sqr64Dn x k)) >>> 64) ≤ val64 (sqr64Dn x k) * val64 (sqr64Dn x k) :=
      mul64Dn_le _ _
    have h2 : val64 (sqr64Dn x k) * val64 (sqr64Dn x k) ≤ (val64 x ^ 2 ^ k) ^ 2 := by
      rw [sq]; exact mul_le_mul ih ih (val64_nonneg _) (pow_nonneg (val64_nonneg x) _)
    exact h1.trans h2

private theorem sqr64Up_ge (x : ℕ) (n : ℕ) : (val64 x) ^ (2 ^ n) ≤ val64 (sqr64Up x n) := by
  induction n with
  | zero => simp [sqr64Up]
  | succ k ih =>
    simp only [sqr64Up, pow_succ, pow_mul]
    have h1 : (val64 x ^ 2 ^ k) ^ 2 ≤ val64 (sqr64Up x k) * val64 (sqr64Up x k) := by
      rw [sq]; exact mul_le_mul ih ih (pow_nonneg (val64_nonneg x) _) (val64_nonneg _)
    exact h1.trans (mul64Up_ge _ _)

private theorem taylor8_real (a d : ℕ) (hd : 0 < d) :
    (taylor8 a d : ℝ) / (40320 * (d : ℝ) ^ 8) =
      ∑ k ∈ Finset.range 9, ((a : ℝ) / (d : ℝ)) ^ k / (k.factorial : ℝ) := by
  have hdR : (d : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hd)
  unfold taylor8
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, zero_add]
  push_cast
  field_simp [hdR]
  ring

private theorem exp_ge_sum9 {t : ℝ} (ht : 0 ≤ t) :
    (∑ k ∈ Finset.range 9, t ^ k / (k.factorial : ℝ)) ≤ Real.exp t :=
  Real.sum_le_exp_of_nonneg ht 9

private theorem exp_le_sum9_rem {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1 / 2) :
    Real.exp t ≤ (∑ k ∈ Finset.range 9, t ^ k / (k.factorial : ℝ)) + 2 * t ^ 9 / (Nat.factorial 9 : ℝ) := by
  have h := Real.exp_bound (x := t) (n := 9) (by rw [abs_of_nonneg ht0]; linarith) (by norm_num)
  have h1 := (abs_le.mp h).2
  rw [abs_of_nonneg ht0] at h1
  have hc : ((9 : ℕ) + 1 : ℝ) / ((Nat.factorial 9 : ℝ) * (9 : ℝ)) ≤ 2 / (Nat.factorial 9 : ℝ) := by
    norm_num [Nat.factorial]
  have hmul : t ^ 9 * (((9 : ℕ) + 1 : ℝ) / ((Nat.factorial 9 : ℝ) * (9 : ℝ))) ≤
      t ^ 9 * (2 / (Nat.factorial 9 : ℝ)) := mul_le_mul_of_nonneg_left hc (pow_nonneg ht0 9)
  linarith

theorem decay64Dn_le (a b : ℕ) (hb : 0 < b) :
    val64 (decay64Dn a b) ≤ Real.exp (-((a : ℝ) / (b : ℝ))) := by
  unfold decay64Dn
  by_cases ha : a = 0
  · simp [ha, val64_one]
  · simp only [beq_iff_eq, ha, ↓reduceIte]
    by_cases hbig : 50 * b ≤ a
    · rw [if_pos hbig, val64_zero]; exact (Real.exp_pos _).le
    · rw [if_neg hbig]
      set d := b <<< 10
      have hd_eq : d = 1024 * b := by unfold d; rw [Nat.shiftLeft_eq]; ring
      have hd_pos : 0 < d := by rw [hd_eq]; omega
      have hdR : (0 : ℝ) < (d : ℝ) := Nat.cast_pos.mpr hd_pos
      set t : ℝ := (a : ℝ) / (d : ℝ)
      have ht0 : 0 ≤ t := div_nonneg (Nat.cast_nonneg _) hdR.le
      have ht1 : t ≤ 1 / 2 := by
        unfold t; rw [div_le_iff₀ hdR]
        have : (a : ℝ) < 50 * (b : ℝ) := by exact_mod_cast Nat.lt_of_not_ge hbig
        have hdR_eq : (d : ℝ) = 1024 * (b : ℝ) := by exact_mod_cast hd_eq
        linarith
      set a2 := a * a; set a4 := a2 * a2; set a9 := a4 * a4 * a
      set extra := (2 * a9 + 9 * d - 1) / (9 * d)
      set t8 := taylor8 a d + extra
      set d2 := d * d; set d4 := d2 * d2; set d8 := d4 * d4
      have hd8 : d8 = d ^ 8 := by unfold d8 d4 d2; ring
      have ha9 : a9 = a ^ 9 := by unfold a9 a4 a2; ring
      have hextra : 2 * t ^ 9 / (Nat.factorial 9 : ℝ) ≤ (extra : ℝ) / (40320 * (d : ℝ) ^ 8) := by
        have h9d : 0 < 9 * d := by omega
        have hceil : 2 * a9 ≤ extra * (9 * d) := by
          have hdiv := Nat.div_add_mod (2 * a9 + 9 * d - 1) (9 * d)
          have hmod := Nat.mod_lt (2 * a9 + 9 * d - 1) h9d
          unfold extra; rw [mul_comm] at hdiv; omega
        have hR : (2 : ℝ) * (a : ℝ) ^ 9 ≤ (extra : ℝ) * (9 * (d : ℝ)) := by
          have h' : ((2 * a9 : ℕ) : ℝ) ≤ ((extra * (9 * d) : ℕ) : ℝ) := by exact_mod_cast hceil
          rw [ha9] at h'; push_cast at h'; linarith
        unfold t
        rw [div_pow, show (Nat.factorial 9 : ℝ) = 9 * 40320 by norm_num [Nat.factorial]]
        have hd8_pos : (0 : ℝ) < (d : ℝ) ^ 8 := pow_pos hdR 8
        have hd9_pos : (0 : ℝ) < (d : ℝ) ^ 9 := pow_pos hdR 9
        rw [div_le_div_iff₀ (by positivity) (by positivity)]
        have hmul := mul_le_mul_of_nonneg_right hR hd8_pos.le
        have hsimp : 2 * ((a : ℝ) ^ 9 / (d : ℝ) ^ 9) * (40320 * (d : ℝ) ^ 8) =
            (2 * (a : ℝ) ^ 9 * 40320) / (d : ℝ) := by
          have : (d : ℝ) ^ 9 = (d : ℝ) * (d : ℝ) ^ 8 := by ring
          rw [this]; field_simp [hdR.ne', hd8_pos.ne']
        rw [hsimp, div_le_iff₀ hdR]
        linarith
      have ht8_ge : Real.exp t ≤ (t8 : ℝ) / (40320 * (d : ℝ) ^ 8) := by
        have hsum := exp_le_sum9_rem ht0 ht1
        have ht8_eq : (t8 : ℝ) / (40320 * (d : ℝ) ^ 8) =
            (taylor8 a d : ℝ) / (40320 * (d : ℝ) ^ 8) + (extra : ℝ) / (40320 * (d : ℝ) ^ 8) := by
          unfold t8; push_cast; ring
        rw [ht8_eq, taylor8_real a d hd_pos]; linarith
      have ht8_pos : (0 : ℝ) < (t8 : ℝ) := by
        have h1 : 0 < (t8 : ℝ) / (40320 * (d : ℝ) ^ 8) := lt_of_lt_of_le (Real.exp_pos t) ht8_ge
        exact (div_pos_iff_of_pos_right (by positivity)).mp h1
      have hq_le : val64 ((SC64 * (40320 * d8)) / t8) ≤ Real.exp (-t) := by
        unfold val64
        have h1 : ((SC64 * (40320 * d8)) / t8) * t8 ≤ SC64 * (40320 * d8) := Nat.div_mul_le_self _ _
        have hd8R : (d8 : ℝ) = (d : ℝ) ^ 8 := by exact_mod_cast hd8
        have hR : (((SC64 * (40320 * d8)) / t8 : ℕ) : ℝ) * (t8 : ℝ) ≤ (SC64 : ℝ) * (40320 * (d : ℝ) ^ 8) := by
          have h' : (((SC64 * (40320 * d8)) / t8 : ℕ) : ℝ) * (t8 : ℝ) ≤ (SC64 : ℝ) * (40320 * (d8 : ℝ)) := by
            exact_mod_cast h1
          linarith [congrArg (fun u : ℝ => (SC64 : ℝ) * (40320 * u)) hd8R]
        have hdiv : (((SC64 * (40320 * d8)) / t8 : ℕ) : ℝ) / (SC64 : ℝ) ≤ (40320 * (d : ℝ) ^ 8) / (t8 : ℝ) := by
          rw [div_le_div_iff₀ sc64_pos ht8_pos]; linarith
        refine hdiv.trans ?_
        rw [Real.exp_neg, ← one_div]
        have hinv : (40320 * (d : ℝ) ^ 8) / (t8 : ℝ) = 1 / ((t8 : ℝ) / (40320 * (d : ℝ) ^ 8)) := by
          field_simp [ht8_pos.ne']
        rw [hinv]
        exact one_div_le_one_div_of_le (Real.exp_pos t) ht8_ge
      generalize ((SC64 * (40320 * d8)) / t8) = q at hq_le ⊢
      have hpow : (val64 q) ^ (2 ^ 10) ≤ (Real.exp (-t)) ^ (2 ^ 10) :=
        pow_le_pow_left₀ (val64_nonneg q) hq_le (2 ^ 10)
      have hexp_eq : (Real.exp (-t)) ^ (2 ^ 10) = Real.exp (-((a : ℝ) / (b : ℝ))) := by
        rw [← Real.exp_nat_mul]; congr 1
        unfold t
        have hdR_eq : (d : ℝ) = 1024 * (b : ℝ) := by exact_mod_cast hd_eq
        have hbR : (b : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hb)
        rw [hdR_eq]; norm_num; field_simp [hbR]
      exact (sqr64Dn_le q 10).trans (hpow.trans_eq hexp_eq)

theorem decay64Up_ge (a b : ℕ) (hb : 0 < b) :
    Real.exp (-((a : ℝ) / (b : ℝ))) ≤ val64 (decay64Up a b) := by
  unfold decay64Up
  by_cases ha : a = 0
  · simp [ha, val64_one]
  · simp only [beq_iff_eq, ha, ↓reduceIte]
    set aC := min a (50 * b)
    set d := b <<< 10
    have hd_eq : d = 1024 * b := by unfold d; rw [Nat.shiftLeft_eq]; ring
    have hd_pos : 0 < d := by rw [hd_eq]; omega
    have hdR : (0 : ℝ) < (d : ℝ) := Nat.cast_pos.mpr hd_pos
    set t : ℝ := (aC : ℝ) / (d : ℝ)
    have ht0 : 0 ≤ t := div_nonneg (Nat.cast_nonneg _) hdR.le
    set t8 := taylor8 aC d
    set d2 := d * d; set d4 := d2 * d2; set d8 := d4 * d4
    have hd8 : d8 = d ^ 8 := by unfold d8 d4 d2; ring
    have ht8_le : (t8 : ℝ) / (40320 * (d : ℝ) ^ 8) ≤ Real.exp t := by
      unfold t8; rw [taylor8_real aC d hd_pos]; exact exp_ge_sum9 ht0
    have ht8_pos_nat : 0 < t8 := by
      unfold t8 taylor8; positivity
    have ht8_pos : (0 : ℝ) < (t8 : ℝ) := Nat.cast_pos.mpr ht8_pos_nat
    have hq_ge : Real.exp (-t) ≤ val64 ((SC64 * (40320 * d8) + t8 - 1) / t8) := by
      unfold val64
      have hceil : SC64 * (40320 * d8) ≤ ((SC64 * (40320 * d8) + t8 - 1) / t8) * t8 := by
        have hdiv := Nat.div_add_mod (SC64 * (40320 * d8) + t8 - 1) t8
        have hmod := Nat.mod_lt (SC64 * (40320 * d8) + t8 - 1) ht8_pos_nat
        rw [mul_comm] at hdiv; omega
      have hd8R : (d8 : ℝ) = (d : ℝ) ^ 8 := by exact_mod_cast hd8
      have hR : (SC64 : ℝ) * (40320 * (d : ℝ) ^ 8) ≤
          (((SC64 * (40320 * d8) + t8 - 1) / t8 : ℕ) : ℝ) * (t8 : ℝ) := by
        have h' : (SC64 : ℝ) * (40320 * (d8 : ℝ)) ≤
            (((SC64 * (40320 * d8) + t8 - 1) / t8 : ℕ) : ℝ) * (t8 : ℝ) := by exact_mod_cast hceil
        linarith [congrArg (fun u : ℝ => (SC64 : ℝ) * (40320 * u)) hd8R]
      have hdiv : (40320 * (d : ℝ) ^ 8) / (t8 : ℝ) ≤
          (((SC64 * (40320 * d8) + t8 - 1) / t8 : ℕ) : ℝ) / (SC64 : ℝ) := by
        rw [div_le_div_iff₀ ht8_pos sc64_pos]; linarith
      refine le_trans ?_ hdiv
      rw [Real.exp_neg, ← one_div]
      have hinv : (40320 * (d : ℝ) ^ 8) / (t8 : ℝ) = 1 / ((t8 : ℝ) / (40320 * (d : ℝ) ^ 8)) := by
        field_simp [ht8_pos.ne']
      rw [hinv]
      exact one_div_le_one_div_of_le (by positivity) ht8_le
    generalize ((SC64 * (40320 * d8) + t8 - 1) / t8) = q at hq_ge ⊢
    have hpow : (Real.exp (-t)) ^ (2 ^ 10) ≤ (val64 q) ^ (2 ^ 10) :=
      pow_le_pow_left₀ (Real.exp_pos _).le hq_ge (2 ^ 10)
    have hexp_eq : (Real.exp (-t)) ^ (2 ^ 10) = Real.exp (-((aC : ℝ) / (b : ℝ))) := by
      rw [← Real.exp_nat_mul]; congr 1
      unfold t
      have hdR_eq : (d : ℝ) = 1024 * (b : ℝ) := by exact_mod_cast hd_eq
      have hbR : (b : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hb)
      rw [hdR_eq]; norm_num; field_simp [hbR]
    have hmono : Real.exp (-((a : ℝ) / (b : ℝ))) ≤ Real.exp (-((aC : ℝ) / (b : ℝ))) := by
      refine Real.exp_le_exp.mpr ?_
      have hle : (aC : ℝ) ≤ (a : ℝ) := by exact_mod_cast Nat.min_le_left a (50 * b)
      have hdiv := div_le_div_of_nonneg_right hle (Nat.cast_nonneg b)
      linarith
    exact hmono.trans (hexp_eq.symm.trans_le (hpow.trans (sqr64Up_ge q 10)))

theorem expPos64Up_ge {a b : ℕ} (hb : 0 < b) (hdn : 0 < decay64Dn a b) :
    Real.exp ((a : ℝ) / (b : ℝ)) ≤ val64 (expPos64Up a b) := by
  unfold expPos64Up
  have h1 : Real.exp ((a : ℝ) / (b : ℝ)) = 1 / Real.exp (-((a : ℝ) / (b : ℝ))) := by
    rw [Real.exp_neg, one_div, inv_inv]
  rw [h1]
  have hdn_pos : 0 < val64 (decay64Dn a b) := div_pos (Nat.cast_pos.mpr hdn) sc64_pos
  have h2 : 1 / Real.exp (-((a : ℝ) / (b : ℝ))) ≤ val64 SC64 / val64 (decay64Dn a b) := by
    rw [val64_one]; exact one_div_le_one_div_of_le hdn_pos (decay64Dn_le a b hb)
  exact h2.trans (div64Up_ge SC64 (decay64Dn a b) hdn)

private theorem sinh_le_mul_cosh {x : ℝ} (hx : 0 ≤ x) : Real.sinh x ≤ x * Real.cosh x := by
  let f (t : ℝ) := t * Real.cosh t - Real.sinh t
  have hd : ∀ t, HasDerivAt f (t * Real.sinh t) t := fun t => by
    have h1 := (hasDerivAt_id t).mul (Real.hasDerivAt_cosh t)
    exact (h1.sub (Real.hasDerivAt_sinh t)).congr_deriv (by simp)
  have hdiff : Differentiable ℝ f := fun t => (hd t).differentiableAt
  have hmono : MonotoneOn f (Set.Icc 0 x) :=
    monotoneOn_of_deriv_nonneg (convex_Icc 0 x) hdiff.continuous.continuousOn hdiff.differentiableOn fun t ht => by
      have ht0 := (interior_subset ht).1
      rw [(hd t).deriv]; exact mul_nonneg ht0 (Real.sinh_nonneg_iff.mpr ht0)
  have hge := hmono ⟨le_rfl, hx⟩ ⟨hx, le_rfl⟩ hx
  simp only [f, zero_mul, Real.sinh_zero, sub_zero] at hge; linarith

private theorem cosh_le_poly4 {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    Real.cosh x ≤ 1 + x ^ 2 / 2 + x ^ 4 / 20 := by
  have h1 := Real.exp_bound (x := x) (n := 6) (by rw [abs_of_nonneg hx0]; linarith) (by norm_num)
  have h2 := Real.exp_bound (x := -x) (n := 6) (by rw [abs_neg, abs_of_nonneg hx0]; linarith) (by norm_num)
  have hb1 := (abs_le.mp h1).2
  have hb2 := (abs_le.mp h2).2
  rw [abs_of_nonneg hx0] at hb1; rw [abs_neg, abs_of_nonneg hx0] at hb2
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, zero_add] at hb1 hb2
  rw [Real.cosh_eq]
  have hx6 : x ^ 6 ≤ x ^ 4 := by
    have : x ^ 2 ≤ 1 := by nlinarith
    nlinarith [pow_nonneg hx0 4]
  norm_num at hb1 hb2 ⊢
  nlinarith [pow_nonneg hx0 4, sq_nonneg x]

private theorem sinhc_le_poly4 {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) :
    (if x = 0 then (1 : ℝ) else Real.sinh x / x) ≤ 1 + x ^ 2 / 6 + x ^ 4 / 100 := by
  by_cases h0 : x = 0
  · subst h0; simp
  · rw [if_neg h0]
    have hxpos : 0 < x := lt_of_le_of_ne hx0 (Ne.symm h0)
    rw [div_le_iff₀ hxpos]
    have h1 := Real.exp_bound (x := x) (n := 7) (by rw [abs_of_nonneg hx0]; linarith) (by norm_num)
    have h2 := Real.exp_bound (x := -x) (n := 7) (by rw [abs_neg, abs_of_nonneg hx0]; linarith) (by norm_num)
    have hb1 := (abs_le.mp h1).2
    have hb2 := (abs_le.mp h2).1
    rw [abs_of_nonneg hx0] at hb1; rw [abs_neg, abs_of_nonneg hx0] at hb2
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, zero_add] at hb1 hb2
    rw [Real.sinh_eq]
    have hx7 : x ^ 7 ≤ x ^ 5 := by
      have : x ^ 2 ≤ 1 := by nlinarith
      nlinarith [pow_nonneg hx0 5]
    norm_num at hb1 hb2 ⊢
    nlinarith [pow_nonneg hx0 5, pow_nonneg hx0 3]

private theorem hdiv_up_real (n d : ℕ) (hd : 0 < d) :
    (n : ℝ) / (d : ℝ) ≤ (((n + d - 1) / d : ℕ) : ℝ) := by
  have hceil : n ≤ ((n + d - 1) / d) * d := by
    have h1 := Nat.div_add_mod (n + d - 1) d; have h2 := Nat.mod_lt (n + d - 1) hd
    rw [mul_comm] at h1; omega
  have hR : (n : ℝ) ≤ (((n + d - 1) / d : ℕ) : ℝ) * (d : ℝ) := by exact_mod_cast hceil
  exact (div_le_iff₀ (Nat.cast_pos.mpr hd)).mpr hR

private theorem coshSinhc_small_aux {x : ℝ} {a2 a4 : ℕ}
    (hx0 : 0 ≤ x) (hx1 : x ≤ 1) (ha2 : x ^ 2 ≤ val64 a2) (ha4 : x ^ 4 ≤ val64 a4) :
    Real.cosh x ≤ val64 (SC64 + (a2 + 1) / 2 + (a4 + 19) / 20) ∧
    (if x = 0 then (1 : ℝ) else Real.sinh x / x) ≤ val64 (SC64 + (a2 + 5) / 6 + (a4 + 99) / 100) := by
  have hdiv_sc (n d : ℕ) (hd : 0 < d) : val64 n / (d : ℝ) ≤ val64 ((n + d - 1) / d) := by
    unfold val64; rw [div_right_comm]
    exact div_le_div_of_nonneg_right (hdiv_up_real n d hd) sc64_pos.le
  have hadd3 (u v w : ℕ) : val64 (u + v + w) = val64 u + val64 v + val64 w := by
    unfold val64; push_cast; ring
  constructor
  · rw [hadd3, val64_one]
    have h2 : x ^ 2 / 2 ≤ val64 ((a2 + 1) / 2) :=
      (div_le_div_of_nonneg_right ha2 (by norm_num)).trans (by simpa using hdiv_sc a2 2 (by norm_num))
    have h20 : x ^ 4 / 20 ≤ val64 ((a4 + 19) / 20) :=
      (div_le_div_of_nonneg_right ha4 (by norm_num)).trans (by simpa using hdiv_sc a4 20 (by norm_num))
    linarith [cosh_le_poly4 hx0 hx1]
  · rw [hadd3, val64_one]
    have h6 : x ^ 2 / 6 ≤ val64 ((a2 + 5) / 6) :=
      (div_le_div_of_nonneg_right ha2 (by norm_num)).trans (by simpa using hdiv_sc a2 6 (by norm_num))
    have h100 : x ^ 4 / 100 ≤ val64 ((a4 + 99) / 100) :=
      (div_le_div_of_nonneg_right ha4 (by norm_num)).trans (by simpa using hdiv_sc a4 100 (by norm_num))
    linarith [sinhc_le_poly4 hx0 hx1]

private theorem coshSinhc_large_aux {x y : ℝ} {ep dm : ℕ}
    (hx0 : 0 ≤ x) (hxy : x ≤ y) (hep : Real.exp y ≤ val64 ep) (hem : Real.exp (-y) ≤ val64 dm) :
    Real.cosh x ≤ val64 ((ep + dm + 1) / 2) ∧
    (if x = 0 then (1 : ℝ) else Real.sinh x / x) ≤ val64 ((ep + dm + 1) / 2) := by
  have hch_y : Real.cosh y ≤ val64 ((ep + dm + 1) / 2) := by
    rw [Real.cosh_eq]
    have h1 : (val64 ep + val64 dm) / 2 = val64 (ep + dm) / 2 := by unfold val64; push_cast; ring
    have h3 : (Real.exp y + Real.exp (-y)) / 2 ≤ (val64 ep + val64 dm) / 2 := by linarith
    have h2 : (val64 ep + val64 dm) / 2 ≤ val64 ((ep + dm + 1) / 2) := by
      rw [h1]
      have h' : val64 (ep + dm) / ((2 : ℕ) : ℝ) ≤ val64 ((ep + dm + 2 - 1) / 2) := by
        unfold val64; rw [div_right_comm]
        exact div_le_div_of_nonneg_right (hdiv_up_real (ep + dm) 2 (by norm_num)) sc64_pos.le
      simpa using h'
    exact h3.trans h2
  have hcosh_x : Real.cosh x ≤ Real.cosh y := by
    have hcm : MonotoneOn Real.cosh (Set.Icc 0 y) :=
      monotoneOn_of_deriv_nonneg (convex_Icc 0 y) Real.continuous_cosh.continuousOn
        Real.differentiable_cosh.differentiableOn fun v hv => by
          rw [(Real.hasDerivAt_cosh v).deriv]; exact Real.sinh_nonneg_iff.mpr (interior_subset hv).1
    exact hcm ⟨hx0, hxy⟩ ⟨hx0.trans hxy, le_rfl⟩ hxy
  have hch : Real.cosh x ≤ val64 ((ep + dm + 1) / 2) := hcosh_x.trans hch_y
  refine ⟨hch, ?_⟩
  by_cases hx0' : x = 0
  · rw [if_pos hx0']; subst hx0'
    have : (1 : ℝ) ≤ Real.cosh 0 := by simp
    exact this.trans hch
  · rw [if_neg hx0']
    have hxpos : 0 < x := lt_of_le_of_ne hx0 (Ne.symm hx0')
    exact ((div_le_iff₀ hxpos).mpr (by rw [mul_comm]; exact sinh_le_mul_cosh hx0)).trans hch

theorem coshSinhc64Up_ge {a : ℕ} {x : ℝ} (hx0 : 0 ≤ x) (hxa : x ≤ val64 a)
    (hdn : SC64 < a → 0 < decay64Dn a SC64) :
    Real.cosh x ≤ val64 (coshSinhc64Up a).1 ∧
    (if x = 0 then (1 : ℝ) else Real.sinh x / x) ≤ val64 (coshSinhc64Up a).2 := by
  unfold coshSinhc64Up
  by_cases hle : a ≤ SC64
  · rw [if_pos hle]
    have ha1 : val64 a ≤ 1 := by
      unfold val64; rw [div_le_one sc64_pos]; exact_mod_cast hle
    have ha2 : x ^ 2 ≤ val64 (mul64Up a a) := by
      rw [sq]; exact (mul_le_mul hxa hxa hx0 (val64_nonneg a)).trans (mul64Up_ge a a)
    have ha4 : x ^ 4 ≤ val64 (mul64Up (mul64Up a a) (mul64Up a a)) := by
      have : x ^ 4 = x ^ 2 * x ^ 2 := by ring
      rw [this]; exact (mul_le_mul ha2 ha2 (sq_nonneg x) (val64_nonneg _)).trans (mul64Up_ge _ _)
    exact coshSinhc_small_aux hx0 (hxa.trans ha1) ha2 ha4
  · rw [if_neg hle]
    have hgt : SC64 < a := Nat.lt_of_not_ge hle
    have hep : Real.exp (val64 a) ≤ val64 (expPos64Up a SC64) :=
      expPos64Up_ge sc64_pos_nat (hdn hgt)
    have hem : Real.exp (-(val64 a)) ≤ val64 (decay64Up a SC64) :=
      decay64Up_ge a SC64 sc64_pos_nat
    exact coshSinhc_large_aux hx0 hxa hep hem

/-! ### Pure-`Nat` Signed Fixed-Point (`SNat`) and Intervals (`SIv`) -/

structure SNat where
  isNeg : Bool
  mag : ℕ
deriving Repr, DecidableEq

namespace SNat

def zero : SNat := ⟨false, 0⟩
def pos (m : ℕ) : SNat := ⟨false, m⟩
def negOf (m : ℕ) : SNat := ⟨true, m⟩

noncomputable def toReal (s : SNat) : ℝ :=
  if s.isNeg then -val64 s.mag else val64 s.mag

def neg (s : SNat) : SNat :=
  if s.mag == 0 then zero else ⟨!s.isNeg, s.mag⟩

def add (a b : SNat) : SNat :=
  if a.isNeg == b.isNeg then ⟨a.isNeg, a.mag + b.mag⟩
  else
    let (p, q) := if a.isNeg then (b.mag, a.mag) else (a.mag, b.mag)
    if q ≤ p then ⟨false, p - q⟩ else ⟨true, q - p⟩

def leB (a b : SNat) : Bool :=
  if a.isNeg && !b.isNeg then true
  else if !a.isNeg && b.isNeg then a.mag == 0 && b.mag == 0
  else if a.isNeg then b.mag ≤ a.mag
  else a.mag ≤ b.mag

def snMin (a b : SNat) : SNat := if leB a b then a else b
def snMax (a b : SNat) : SNat := if leB a b then b else a

def mulDn (a b : SNat) : SNat :=
  if a.mag == 0 || b.mag == 0 then zero
  else if a.isNeg != b.isNeg then ⟨true, mul64Up a.mag b.mag⟩
  else ⟨false, mul64Dn a.mag b.mag⟩

def mulUp (a b : SNat) : SNat :=
  if a.mag == 0 || b.mag == 0 then zero
  else if a.isNeg != b.isNeg then ⟨true, mul64Dn a.mag b.mag⟩
  else ⟨false, mul64Up a.mag b.mag⟩

theorem toReal_zero : zero.toReal = 0 := by simp [zero, toReal, val64_zero]

theorem toReal_neg (s : SNat) : (neg s).toReal = -s.toReal := by
  unfold neg toReal
  by_cases h : s.mag = 0
  · simp [h, val64_zero, zero]
  · simp only [beq_iff_eq, h, ↓reduceIte]; cases s.isNeg <;> simp

theorem toReal_add (a b : SNat) : (add a b).toReal = a.toReal + b.toReal := by
  unfold add toReal
  cases ha : a.isNeg <;> cases hb : b.isNeg <;>
    simp only [beq_self_eq_true, Bool.false_beq, Bool.true_beq, Bool.not_true,
      ↓reduceIte, Bool.false_eq_true, val64]
  · push_cast; ring
  · by_cases h : b.mag ≤ a.mag
    · simp only [h, ↓reduceIte, Bool.false_eq_true]; rw [Nat.cast_sub h]; ring
    · simp only [h, ↓reduceIte]; rw [Nat.cast_sub (by omega)]; ring
  · by_cases h : a.mag ≤ b.mag
    · simp only [h, ↓reduceIte, Bool.false_eq_true]; rw [Nat.cast_sub h]; ring
    · simp only [h, ↓reduceIte]; rw [Nat.cast_sub (by omega)]; ring
  · push_cast; ring

theorem leB_iff (a b : SNat) : leB a b = true ↔ a.toReal ≤ b.toReal := by
  unfold leB toReal
  cases ha : a.isNeg <;> cases hb : b.isNeg <;> simp [val64]
  · rw [div_le_div_iff_of_pos_right sc64_pos]; exact (Nat.cast_le (α := ℝ)).symm
  · constructor
    · rintro ⟨h1, h2⟩; simp [h1, h2]
    · intro h
      have ha0 : (0 : ℝ) ≤ (a.mag : ℝ) / (SC64 : ℝ) := div_nonneg (Nat.cast_nonneg _) sc64_pos.le
      have hb0 : (0 : ℝ) ≤ (b.mag : ℝ) / (SC64 : ℝ) := div_nonneg (Nat.cast_nonneg _) sc64_pos.le
      have hae : (a.mag : ℝ) / (SC64 : ℝ) = 0 := by linarith
      have hbe : (b.mag : ℝ) / (SC64 : ℝ) = 0 := by linarith
      exact ⟨by simpa [div_eq_zero_iff, sc64_pos.ne'] using hae,
             by simpa [div_eq_zero_iff, sc64_pos.ne'] using hbe⟩
  · have ha0 : (0 : ℝ) ≤ (a.mag : ℝ) / (SC64 : ℝ) := div_nonneg (Nat.cast_nonneg _) sc64_pos.le
    have hb0 : (0 : ℝ) ≤ (b.mag : ℝ) / (SC64 : ℝ) := div_nonneg (Nat.cast_nonneg _) sc64_pos.le
    linarith
  · rw [div_le_div_iff_of_pos_right sc64_pos]; exact (Nat.cast_le (α := ℝ)).symm

theorem snMin_le_left (a b : SNat) : (snMin a b).toReal ≤ a.toReal := by
  unfold snMin; split_ifs with h
  · exact le_rfl
  · by_contra hlt; push_neg at hlt; exact h ((leB_iff a b).mpr hlt.le)

theorem snMin_le_right (a b : SNat) : (snMin a b).toReal ≤ b.toReal := by
  unfold snMin; split_ifs with h
  · exact (leB_iff a b).mp h
  · exact le_rfl

theorem snMax_ge_left (a b : SNat) : a.toReal ≤ (snMax a b).toReal := by
  unfold snMax; split_ifs with h
  · exact (leB_iff a b).mp h
  · exact le_rfl

theorem snMax_ge_right (a b : SNat) : b.toReal ≤ (snMax a b).toReal := by
  unfold snMax; split_ifs with h
  · exact le_rfl
  · by_contra hlt; push_neg at hlt; exact h ((leB_iff a b).mpr hlt.le)

theorem mulDn_le (a b : SNat) : (mulDn a b).toReal ≤ a.toReal * b.toReal := by
  unfold mulDn
  by_cases ha : a.mag = 0
  · simp [ha, toReal, val64_zero, zero]
  · by_cases hb : b.mag = 0
    · simp [hb, toReal, val64_zero, zero]
    · have hc : (a.mag == 0 || b.mag == 0) = false := by simp [ha, hb]
      rw [hc, if_neg (by decide)]
      cases han : a.isNeg <;> cases hbn : b.isNeg <;> simp [han, hbn, toReal]
      · exact mul64Dn_le a.mag b.mag
      · linarith [mul64Up_ge a.mag b.mag]
      · linarith [mul64Up_ge a.mag b.mag]
      · exact mul64Dn_le a.mag b.mag

theorem mulUp_ge (a b : SNat) : a.toReal * b.toReal ≤ (mulUp a b).toReal := by
  unfold mulUp
  by_cases ha : a.mag = 0
  · simp [ha, toReal, val64_zero, zero]
  · by_cases hb : b.mag = 0
    · simp [hb, toReal, val64_zero, zero]
    · have hc : (a.mag == 0 || b.mag == 0) = false := by simp [ha, hb]
      rw [hc, if_neg (by decide)]
      cases han : a.isNeg <;> cases hbn : b.isNeg <;> simp [han, hbn, toReal]
      · exact mul64Up_ge a.mag b.mag
      · linarith [mul64Dn_le a.mag b.mag]
      · linarith [mul64Dn_le a.mag b.mag]
      · exact mul64Up_ge a.mag b.mag

end SNat

structure SIv where
  lo : SNat
  hi : SNat
deriving Repr, DecidableEq

namespace SIv

def zero : SIv := ⟨SNat.zero, SNat.zero⟩
def one : SIv := ⟨SNat.pos SC64, SNat.pos SC64⟩
def ofPos (lo hi : ℕ) : SIv := ⟨SNat.pos lo, SNat.pos hi⟩
def ofNatDiff (aLo aHi bLo bHi : ℕ) : SIv :=
  ⟨if bHi ≤ aLo then SNat.pos (aLo - bHi) else SNat.negOf (bHi - aLo),
   if bLo ≤ aHi then SNat.pos (aHi - bLo) else SNat.negOf (bLo - aHi)⟩

def mem (I : SIv) (x : ℝ) : Prop := I.lo.toReal ≤ x ∧ x ≤ I.hi.toReal

def add (a b : SIv) : SIv := ⟨SNat.add a.lo b.lo, SNat.add a.hi b.hi⟩
def neg (a : SIv) : SIv := ⟨SNat.neg a.hi, SNat.neg a.lo⟩
def sub (a b : SIv) : SIv := add a (neg b)

def mul (a b : SIv) : SIv :=
  let c1 := SNat.mulDn a.lo b.lo; let c2 := SNat.mulDn a.lo b.hi
  let c3 := SNat.mulDn a.hi b.lo; let c4 := SNat.mulDn a.hi b.hi
  let u1 := SNat.mulUp a.lo b.lo; let u2 := SNat.mulUp a.lo b.hi
  let u3 := SNat.mulUp a.hi b.lo; let u4 := SNat.mulUp a.hi b.hi
  ⟨SNat.snMin (SNat.snMin c1 c2) (SNat.snMin c3 c4),
   SNat.snMax (SNat.snMax u1 u2) (SNat.snMax u3 u4)⟩

def mulPos (a : SIv) (pDn pUp : ℕ) : SIv :=
  ⟨if a.lo.isNeg then ⟨true, mul64Up a.lo.mag pUp⟩ else ⟨false, mul64Dn a.lo.mag pDn⟩,
   if a.hi.isNeg then ⟨true, mul64Dn a.hi.mag pDn⟩ else ⟨false, mul64Up a.hi.mag pUp⟩⟩

def mulSignedPos (a : SIv) (sNeg : Bool) (pDn pUp : ℕ) : SIv :=
  if sNeg then mulPos (neg a) pDn pUp else mulPos a pDn pUp

def absUp (a : SIv) : ℕ := max a.lo.mag a.hi.mag
def absDn (a : SIv) : ℕ := if a.lo.isNeg && !a.hi.isNeg then 0 else min a.lo.mag a.hi.mag
def posDn (a : SIv) : ℕ := if a.lo.isNeg then 0 else a.lo.mag
def posUp (a : SIv) : ℕ := if a.hi.isNeg then 0 else a.hi.mag

theorem add_mem {a b : SIv} {x y : ℝ} (hx : a.mem x) (hy : b.mem y) : (add a b).mem (x + y) := by
  unfold mem add; rw [SNat.toReal_add, SNat.toReal_add]; exact ⟨add_le_add hx.1 hy.1, add_le_add hx.2 hy.2⟩

theorem neg_mem {a : SIv} {x : ℝ} (hx : a.mem x) : (neg a).mem (-x) := by
  unfold mem neg; rw [SNat.toReal_neg, SNat.toReal_neg]; exact ⟨by linarith [hx.2], by linarith [hx.1]⟩

theorem sub_mem {a b : SIv} {x y : ℝ} (hx : a.mem x) (hy : b.mem y) : (sub a b).mem (x - y) := by
  rw [sub_eq_add_neg]; exact add_mem hx (neg_mem hy)

theorem ofNatDiff_mem {aLo aHi bLo bHi : ℕ} {x y : ℝ}
    (hx1 : val64 aLo ≤ x) (hx2 : x ≤ val64 aHi) (hy1 : val64 bLo ≤ y) (hy2 : y ≤ val64 bHi) :
    (ofNatDiff aLo aHi bLo bHi).mem (x - y) := by
  unfold mem ofNatDiff; dsimp only; constructor
  · split_ifs with h
    · simp only [SNat.pos, SNat.toReal, Bool.false_eq_true, ↓reduceIte, val64] at *
      rw [Nat.cast_sub h, sub_div]; linarith
    · simp only [SNat.negOf, SNat.toReal, ↓reduceIte, val64] at *
      rw [Nat.cast_sub (by omega), sub_div]; linarith
  · split_ifs with h
    · simp only [SNat.pos, SNat.toReal, Bool.false_eq_true, ↓reduceIte, val64] at *
      rw [Nat.cast_sub h, sub_div]; linarith
    · simp only [SNat.negOf, SNat.toReal, ↓reduceIte, val64] at *
      rw [Nat.cast_sub (by omega), sub_div]; linarith

theorem mul_mem {a b : SIv} {x y : ℝ} (hx : a.mem x) (hy : b.mem y) : (mul a b).mem (x * y) := by
  have hb : min (min (a.lo.toReal * b.lo.toReal) (a.lo.toReal * b.hi.toReal))
                (min (a.hi.toReal * b.lo.toReal) (a.hi.toReal * b.hi.toReal)) ≤ x * y ∧
            x * y ≤ max (max (a.lo.toReal * b.lo.toReal) (a.lo.toReal * b.hi.toReal))
                (max (a.hi.toReal * b.lo.toReal) (a.hi.toReal * b.hi.toReal)) := by
    have hlo : min (x * b.lo.toReal) (x * b.hi.toReal) ≤ x * y ∧ x * y ≤ max (x * b.lo.toReal) (x * b.hi.toReal) := by
      by_cases h0 : 0 ≤ x
      · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_left hy.1 h0),
               (mul_le_mul_of_nonneg_left hy.2 h0).trans (le_max_right _ _)⟩
      · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_left hy.2 (le_of_not_ge h0)),
               (mul_le_mul_of_nonpos_left hy.1 (le_of_not_ge h0)).trans (le_max_left _ _)⟩
    have h1 : min (a.lo.toReal * b.lo.toReal) (a.hi.toReal * b.lo.toReal) ≤ x * b.lo.toReal ∧
              x * b.lo.toReal ≤ max (a.lo.toReal * b.lo.toReal) (a.hi.toReal * b.lo.toReal) := by
      by_cases h0 : 0 ≤ b.lo.toReal
      · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_right hx.1 h0),
               (mul_le_mul_of_nonneg_right hx.2 h0).trans (le_max_right _ _)⟩
      · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_right hx.2 (le_of_not_ge h0)),
               (mul_le_mul_of_nonpos_right hx.1 (le_of_not_ge h0)).trans (le_max_left _ _)⟩
    have h2 : min (a.lo.toReal * b.hi.toReal) (a.hi.toReal * b.hi.toReal) ≤ x * b.hi.toReal ∧
              x * b.hi.toReal ≤ max (a.lo.toReal * b.hi.toReal) (a.hi.toReal * b.hi.toReal) := by
      by_cases h0 : 0 ≤ b.hi.toReal
      · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_right hx.1 h0),
               (mul_le_mul_of_nonneg_right hx.2 h0).trans (le_max_right _ _)⟩
      · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_right hx.2 (le_of_not_ge h0)),
               (mul_le_mul_of_nonpos_right hx.1 (le_of_not_ge h0)).trans (le_max_left _ _)⟩
    exact ⟨le_trans (by simp only [le_min_iff]; exact ⟨⟨min_le_of_left_le (min_le_left _ _), min_le_of_right_le (min_le_left _ _)⟩,
            ⟨min_le_of_left_le (min_le_right _ _), min_le_of_right_le (min_le_right _ _)⟩⟩) ((min_le_min h1.1 h2.1).trans hlo.1),
           le_trans (hlo.2.trans (max_le_max h1.2 h2.2)) (by simp only [max_le_iff]; exact ⟨⟨le_max_of_le_left (le_max_left _ _), le_max_of_le_right (le_max_left _ _)⟩,
            ⟨le_max_of_le_left (le_max_right _ _), le_max_of_le_right (le_max_right _ _)⟩⟩)⟩
  unfold mem mul; dsimp only; constructor
  · refine le_trans ?_ hb.1; simp only [le_min_iff]
    exact ⟨⟨(SNat.snMin_le_left _ _).trans ((SNat.snMin_le_left _ _).trans (SNat.mulDn_le _ _)),
            (SNat.snMin_le_left _ _).trans ((SNat.snMin_le_right _ _).trans (SNat.mulDn_le _ _))⟩,
           ⟨(SNat.snMin_le_right _ _).trans ((SNat.snMin_le_left _ _).trans (SNat.mulDn_le _ _)),
            (SNat.snMin_le_right _ _).trans ((SNat.snMin_le_right _ _).trans (SNat.mulDn_le _ _))⟩⟩
  · refine hb.2.trans ?_; simp only [max_le_iff]
    exact ⟨⟨(SNat.mulUp_ge _ _).trans ((SNat.snMax_ge_left _ _).trans (SNat.snMax_ge_left _ _)),
            (SNat.mulUp_ge _ _).trans ((SNat.snMax_ge_right _ _).trans (SNat.snMax_ge_left _ _))⟩,
           ⟨(SNat.mulUp_ge _ _).trans ((SNat.snMax_ge_left _ _).trans (SNat.snMax_ge_right _ _)),
            (SNat.mulUp_ge _ _).trans ((SNat.snMax_ge_right _ _).trans (SNat.snMax_ge_right _ _))⟩⟩

theorem mulPos_mem {a : SIv} {pDn pUp : ℕ} {x p : ℝ}
    (hx : a.mem x) (hp1 : val64 pDn ≤ p) (hp2 : p ≤ val64 pUp) :
    (mulPos a pDn pUp).mem (x * p) := by
  have hp0 : 0 ≤ p := (val64_nonneg pDn).trans hp1
  unfold mem mulPos; dsimp only; constructor
  · cases h : a.lo.isNeg
    · simp only [Bool.false_eq_true, ↓reduceIte, SNat.toReal]
      have hlo : val64 a.lo.mag ≤ x := by simpa [SNat.toReal, h] using hx.1
      exact (mul64Dn_le _ _).trans (mul_le_mul hlo hp1 (val64_nonneg _) ((val64_nonneg _).trans hlo))
    · simp only [↓reduceIte, SNat.toReal]
      have hlo : -val64 a.lo.mag ≤ x := by simpa [SNat.toReal, h] using hx.1
      have h1 : val64 a.lo.mag * p ≤ val64 (mul64Up a.lo.mag pUp) :=
        (mul_le_mul_of_nonneg_left hp2 (val64_nonneg _)).trans (mul64Up_ge _ _)
      nlinarith
  · cases h : a.hi.isNeg
    · simp only [Bool.false_eq_true, ↓reduceIte, SNat.toReal]
      have hhi : x ≤ val64 a.hi.mag := by simpa [SNat.toReal, h] using hx.2
      exact (mul_le_mul hhi hp2 hp0 (val64_nonneg _)).trans (mul64Up_ge _ _)
    · simp only [↓reduceIte, SNat.toReal]
      have hhi : x ≤ -val64 a.hi.mag := by simpa [SNat.toReal, h] using hx.2
      have h1 : val64 (mul64Dn a.hi.mag pDn) ≤ val64 a.hi.mag * p :=
        (mul64Dn_le _ _).trans (mul_le_mul_of_nonneg_left hp1 (val64_nonneg _))
      nlinarith

theorem absUp_ge {a : SIv} {x : ℝ} (hx : a.mem x) : |x| ≤ val64 (absUp a) := by
  unfold absUp; rw [abs_le]
  have h1 : val64 a.lo.mag ≤ val64 (max a.lo.mag a.hi.mag) := by
    unfold val64; exact div_le_div_of_nonneg_right (by exact_mod_cast le_max_left _ _) sc64_pos.le
  have h2 : val64 a.hi.mag ≤ val64 (max a.lo.mag a.hi.mag) := by
    unfold val64; exact div_le_div_of_nonneg_right (by exact_mod_cast le_max_right _ _) sc64_pos.le
  have hlo : -val64 a.lo.mag ≤ a.lo.toReal := by
    unfold SNat.toReal; cases a.lo.isNeg <;> simp [val64_nonneg]
  have hhi : a.hi.toReal ≤ val64 a.hi.mag := by
    unfold SNat.toReal; cases a.hi.isNeg <;> simp [val64_nonneg]
  exact ⟨by linarith [hx.1], by linarith [hx.2]⟩

theorem absDn_le {a : SIv} {x : ℝ} (hx : a.mem x) : val64 (absDn a) ≤ |x| := by
  unfold absDn
  cases hlo : a.lo.isNeg <;> cases hhi : a.hi.isNeg <;> simp
  · have hxlo : val64 a.lo.mag ≤ x := by simpa [SNat.toReal, hlo] using hx.1
    rw [abs_of_nonneg ((val64_nonneg _).trans hxlo)]
    have : val64 (min a.lo.mag a.hi.mag) ≤ val64 a.lo.mag := by
      unfold val64; exact div_le_div_of_nonneg_right (by exact_mod_cast min_le_left _ _) sc64_pos.le
    exact this.trans hxlo
  · have hxhi : x ≤ -val64 a.hi.mag := by simpa [SNat.toReal, hhi] using hx.2
    rw [abs_of_nonpos (hxhi.trans (by linarith [val64_nonneg a.hi.mag]))]
    have : val64 (min a.lo.mag a.hi.mag) ≤ val64 a.hi.mag := by
      unfold val64; exact div_le_div_of_nonneg_right (by exact_mod_cast min_le_right _ _) sc64_pos.le
    linarith
  · rw [val64_zero]; exact abs_nonneg x
  · have hxhi : x ≤ -val64 a.hi.mag := by simpa [SNat.toReal, hhi] using hx.2
    rw [abs_of_nonpos (hxhi.trans (by linarith [val64_nonneg a.hi.mag]))]
    have : val64 (min a.lo.mag a.hi.mag) ≤ val64 a.hi.mag := by
      unfold val64; exact div_le_div_of_nonneg_right (by exact_mod_cast min_le_right _ _) sc64_pos.le
    linarith

theorem posDn_le {a : SIv} {x : ℝ} (hx : a.mem x) : val64 (posDn a) ≤ max x 0 := by
  unfold posDn; cases h : a.lo.isNeg
  · simp only [Bool.false_eq_true, ↓reduceIte]
    exact (by simpa [SNat.toReal, h] using hx.1 : val64 a.lo.mag ≤ x).trans (le_max_left _ _)
  · simp only [↓reduceIte, val64_zero]; exact le_max_right _ _

theorem posUp_ge {a : SIv} {x : ℝ} (hx : a.mem x) : max x 0 ≤ val64 (posUp a) := by
  unfold posUp; cases h : a.hi.isNeg
  · simp only [Bool.false_eq_true, ↓reduceIte]
    exact max_le (by simpa [SNat.toReal, h] using hx.2) (val64_nonneg _)
  · simp only [↓reduceIte, val64_zero]
    have hhi : x ≤ -val64 a.hi.mag := by simpa [SNat.toReal, h] using hx.2
    exact max_le (hhi.trans (by linarith [val64_nonneg a.hi.mag])) le_rfl

end SIv

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.NatKernel
