import Discharge.Mixture

/-! `LocationCells.kernel.cross` (`Cloud.Outer.OppositeCells`).

The data force `b ∈ [3.5, 4.875]`. The witnesses depend on `b` only:
`T = 59/32`, `L = b − 0.412`, `H = b + 0.412`, and `c − d y²` is the tangent at
`y² = 11/4` of the moment's lower envelope, so that
`moment − (c − d y²) = (y² − b²)(U − H²)/2 + (y² − 11/4)²/2`.
The sign test reduces to `exp 10 ≥ 22000`. The envelope integral is bounded
below on four boxes in `b` (`gen_cross.py`): cells `y ∈ [j, j+1]/32` for `j < 256`,
with `c(b₀) − d(b₁) y₁²` over the shoulder's largest value on positive cells and
over 1 on negative ones, and a `y²⁰` moment past 8. -/

namespace Witsenhausen.Anchor.Discharge.Cross

open MeasureTheory Real Set Fix SideCheck Cloud
open Mixture (cdz PL0 PU0 mass_lo mass_hi PL0_le le_PU0 expDnN_nonneg)

/-! ### Witnesses -/

noncomputable def cR (b : ℝ) : ℝ := b ^ 4 / 2 - 103 * b ^ 3 / 250 - 198109 * b ^ 2 / 125000 - 121 / 32
noncomputable def dR (b : ℝ) : ℝ := b ^ 2 - 103 * b / 250 - 291859 / 125000

theorem moment_gap (b y U : ℝ) :
        Cloud.moment b y U - (cR b - dR b * y ^ 2) =
            (y ^ 2 - b ^ 2) * (U - (b + 0.412) ^ 2) / 2 + (y ^ 2 - 11 / 4) ^ 2 / 2 := by
    unfold Cloud.moment cR dR; ring

theorem moment_ok {b y U : ℝ} (hb : 3.5 ≤ b) (hU : U ∈ Icc ((b - 0.412) ^ 2) ((b + 0.412) ^ 2)) :
        cR b - dR b * y ^ 2 ≤ Cloud.moment b y U := by
    have e := moment_gap b y U
    have s := sq_nonneg (y ^ 2 - 11 / 4)
    rcases le_total (y ^ 2) (b ^ 2) with h | h
    · nlinarith [mul_nonneg (sub_nonneg.2 h) (sub_nonneg.2 hU.2)]
    · have W : 0 ≤ y ^ 2 - b ^ 2 := sub_nonneg.2 h
      have m1 := mul_le_mul_of_nonneg_left (sub_le_sub_right hU.1 ((b + 0.412) ^ 2)) W
      have k : 19 / 2 ≤ b ^ 2 - 11 / 4 := by nlinarith
      nlinarith [mul_nonneg W W, mul_le_mul_of_nonneg_left k W]

theorem c_mono {a b : ℝ} (ha : 3.5 ≤ a) (h : a ≤ b) : cR a ≤ cR b := by
    unfold cR
    have hb : 3.5 ≤ b := ha.trans h
    have w : 0 ≤ b - a := sub_nonneg.2 h
    have q : 0 ≤ (b ^ 3 + b ^ 2 * a + b * a ^ 2 + a ^ 3) / 2 - 103 * (b ^ 2 + b * a + a ^ 2) / 250
            - 198109 * (b + a) / 125000 := by
        nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ a - 3.5) (by nlinarith : (0 : ℝ) ≤ a * a),
            mul_nonneg (by linarith : (0 : ℝ) ≤ b - 3.5) (by nlinarith : (0 : ℝ) ≤ b * b),
            mul_nonneg (by linarith : (0 : ℝ) ≤ a - 3.5) (by nlinarith : (0 : ℝ) ≤ b * a),
            mul_nonneg (by linarith : (0 : ℝ) ≤ b - 3.5) (by nlinarith : (0 : ℝ) ≤ b * a)]
    nlinarith [mul_nonneg w q]

theorem d_mono {a b : ℝ} (ha : 3.5 ≤ a) (h : a ≤ b) : dR a ≤ dR b := by
    unfold dR; nlinarith

theorem c_pos {b : ℝ} (hb : 3.5 ≤ b) : 0 < cR b :=
    lt_of_lt_of_le (by unfold cR; norm_num) (c_mono le_rfl hb)

theorem d_pos {b : ℝ} (hb : 3.5 ≤ b) : 0 < dR b :=
    lt_of_lt_of_le (by unfold dR; norm_num) (d_mono le_rfl hb)

/-! ### The checker -/

def cN (B : ℤ) : ℤ := 15625 * B ^ 4 - 13184000 * B ^ 3 - 198109 * 262144 * B ^ 2 - 121 * 15625 * 2 ^ 36
def dN (B : ℤ) : ℤ := 15625 * B ^ 2 - 6592000 * B - 291859 * 131072

/-- `⌊(c(b₀) − d(b₁) y₁²)·2⁴⁰⌋` on the cell `[j, j+1]/32`. -/
def nlo (B0 B1 : ℤ) (j : ℕ) : ℤ := (cN B0 - 2048 * dN B1 * ((j : ℤ) + 1) ^ 2) / 31250

/-- At least `K(b₁)·max |y − T|` on the cell, at scale 2⁴⁰. -/
def xU (B1 : ℤ) (j : ℕ) : ℤ :=
    if j < 59 then cdz ((1000 * B1 + 421888) * (59 - (j : ℤ)) * 2 ^ 25) 1000
    else cdz ((1000 * B1 - 421888) * ((j : ℤ) + 1 - 59) * 2 ^ 25) 1000

/-- At least `cosh(xU)`. -/
def chU (B1 : ℤ) (j : ℕ) : ℤ := cdz (expUpN (xU B1 j) + expUpN (-xU B1 j)) 2

def posC (B0 B1 : ℤ) (j : ℕ) : ℤ :=
    divDn (mulDn (mulDn PL0 (nlo B0 B1 j)) (expDnN (-((j : ℤ) + 1) ^ 2 * 2 ^ 29))) (chU B1 j) / 32

def negC (B0 B1 : ℤ) (j : ℕ) : ℤ :=
    cdz (mulUp (mulUp PU0 (-nlo B0 B1 j)) (expUpN (-(j : ℤ) ^ 2 * 2 ^ 29))) 32

def cellC (B0 B1 : ℤ) (j : ℕ) : ℤ :=
    if 0 ≤ nlo B0 B1 j then posC B0 B1 j else -negC B0 B1 j

def sumC (B0 B1 : ℤ) : ℕ → ℤ
    | 0 => 0
    | n + 1 => sumC B0 B1 n + cellC B0 B1 n

/-- `d(b₁)·E y²⁰/8¹⁸`, rounded up; `19!! = 654729075`. -/
def tailC (B1 : ℤ) : ℤ := cdz (dN B1 * 654729075 * one) (15625 * 2 ^ 20 * 8 ^ 18)

def boxOK (B0 B1 : ℤ) : Bool := decide (3584 ≤ B0) && decide (tailC B1 < sumC B0 B1 256)

inductive Tree
    | leaf
    | split (m : ℤ) (l r : Tree)

def Tree.ok : Tree → ℤ → ℤ → Bool
    | .leaf, B0, B1 => boxOK B0 B1
    | .split m l r, B0, B1 => l.ok B0 m && r.ok m B1

/-! ### Cells -/

/-- The envelope with the `b`-witnesses, on `y ≥ 0`. -/
noncomputable def g (b : ℝ) : ℝ → ℝ :=
    (Ici (0 : ℝ)).indicator fun y => Cloud.envelope (59 / 32) (b - 0.412) (b + 0.412) (cR b) (dR b) y

theorem cN_real (B : ℤ) : (cN B : ℝ) / (2 ^ 41 * 15625) = cR ((B : ℝ) / 1024) := by
    unfold cN cR; push_cast; ring

theorem dN_real (B : ℤ) : (dN B : ℝ) / (2 ^ 20 * 15625) = dR ((B : ℝ) / 1024) := by
    unfold dN dR; push_cast; ring

theorem nlo_le {B0 B1 : ℤ} {b y : ℝ} (j : ℕ) (hB : 3584 ≤ B0) (hb0 : (B0 : ℝ) / 1024 ≤ b)
        (hb1 : b ≤ (B1 : ℝ) / 1024) (hy0 : 0 ≤ y) (hy1 : y ≤ ((j : ℝ) + 1) / 32) :
        val (nlo B0 B1 j) ≤ cR b - dR b * y ^ 2 := by
    have hB' : (3.5 : ℝ) ≤ (B0 : ℝ) / 1024 := by
        have : (3584 : ℝ) ≤ B0 := by exact_mod_cast hB
        linarith
    have v : val (nlo B0 B1 j) ≤ cR ((B0 : ℝ) / 1024) - dR ((B1 : ℝ) / 1024) * (((j : ℝ) + 1) / 32) ^ 2 := by
        refine (val_ediv_le _ (by norm_num)).trans (le_of_eq ?_)
        rw [← cN_real, ← dN_real]
        simp only [val]; push_cast; ring
    have c1 := c_mono hB' hb0
    have d1 := d_mono (hB'.trans hb0) hb1
    have d0 := (d_pos (hB'.trans hb0)).le
    have y2 : y ^ 2 ≤ (((j : ℝ) + 1) / 32) ^ 2 := pow_le_pow_left₀ hy0 hy1 2
    nlinarith [mul_le_mul_of_nonneg_left y2 (d0.trans d1), mul_le_mul_of_nonneg_right d1 (sq_nonneg y)]

theorem shoulder_le {B1 : ℤ} {b y : ℝ} (j : ℕ) (hb : 3.5 ≤ b) (hb1 : b ≤ (B1 : ℝ) / 1024)
        (hy0 : (j : ℝ) / 32 ≤ y) (hy1 : y ≤ ((j : ℝ) + 1) / 32) :
        shoulder (59 / 32) (b - 0.412) (b + 0.412) y ≤ val (chU B1 j) := by
    -- the cosh argument is at most `val (xU B1 j)`
    have hx : ∃ K : ℝ, shoulder (59 / 32) (b - 0.412) (b + 0.412) y = cosh (K * (y - 59 / 32)) ∧
            |K * (y - 59 / 32)| ≤ val (xU B1 j) := by
        unfold xU
        split_ifs with hj
        · have hj' : (j : ℝ) + 1 ≤ 59 := by exact_mod_cast hj
          refine ⟨b + 0.412, by unfold shoulder; rw [if_pos (by linarith)], ?_⟩
          refine le_trans ?_ (le_val_ediv_up _ (by norm_num))
          rw [abs_of_nonpos (mul_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith))]
          simp only [val]; push_cast
          nlinarith [mul_le_mul (show b + 0.412 ≤ (B1 : ℝ) / 1024 + 0.412 by linarith)
              (show 59 / 32 - y ≤ 59 / 32 - (j : ℝ) / 32 by linarith) (by linarith) (by linarith)]
        · have hj' : (59 : ℝ) ≤ j := by exact_mod_cast not_lt.1 hj
          refine ⟨b - 0.412, ?_, ?_⟩
          · unfold shoulder
            split_ifs with h
            · have : y = 59 / 32 := le_antisymm h (by linarith)
              subst this; simp
            · rfl
          refine le_trans ?_ (le_val_ediv_up _ (by norm_num))
          rw [abs_of_nonneg (mul_nonneg (by linarith) (by linarith))]
          simp only [val]; push_cast
          nlinarith [mul_le_mul (show b - 0.412 ≤ (B1 : ℝ) / 1024 - 0.412 by linarith)
              (show y - 59 / 32 ≤ ((j : ℝ) + 1) / 32 - 59 / 32 by linarith) (by linarith) (by linarith)]
    obtain ⟨K, e, hK⟩ := hx
    rw [e]
    have hv : 0 ≤ val (xU B1 j) := (abs_nonneg _).trans hK
    calc cosh (K * (y - 59 / 32)) ≤ cosh (val (xU B1 j)) :=
            Real.cosh_le_cosh.2 (by rwa [abs_of_nonneg hv])
        _ = (exp (val (xU B1 j)) + exp (-val (xU B1 j))) / 2 := Real.cosh_eq _
        _ ≤ (val (expUpN (xU B1 j)) + val (expUpN (-xU B1 j))) / 2 := by
            have a1 := le_expUpN (xU B1 j)
            have a2 := le_expUpN (-xU B1 j)
            rw [val_neg] at a2
            linarith
        _ ≤ val (chU B1 j) := by
            have := le_val_ediv_up (expUpN (xU B1 j) + expUpN (-xU B1 j)) (show (0 : ℤ) < 2 by norm_num)
            rw [val_add] at this
            push_cast at this
            exact this

theorem one_le_shoulder (T L H y : ℝ) : 1 ≤ shoulder T L H y := by
    unfold shoulder; split_ifs <;> exact Real.one_le_cosh _

theorem cell_net {B0 B1 : ℤ} {b : ℝ} (j : ℕ) (hB : 3584 ≤ B0) (hb0 : (B0 : ℝ) / 1024 ≤ b)
        (hb1 : b ≤ (B1 : ℝ) / 1024) :
        Net (g b) (Ico ((j : ℝ) / 32) (((j : ℝ) + 1) / 32)) (val (cellC B0 B1 j)) := by
    have hb : (3.5 : ℝ) ≤ b := by
        have : (3584 : ℝ) ≤ B0 := by exact_mod_cast hB
        linarith
    have j0 : (0 : ℝ) ≤ (j : ℝ) / 32 := by positivity
    have gy : ∀ y ∈ Ico ((j : ℝ) / 32) (((j : ℝ) + 1) / 32),
            g b y = (cR b - dR b * y ^ 2) / shoulder (59 / 32) (b - 0.412) (b + 0.412) y := by
        intro y hy
        simp only [g, indicator_of_mem (show y ∈ Ici (0 : ℝ) from j0.trans hy.1), Cloud.envelope]
    unfold cellC
    split_ifs with hn
    · -- positive cell
      have ch0 : 0 < chU B1 j := by
          have := le_val_ediv_up (expUpN (xU B1 j) + expUpN (-xU B1 j)) (show (0 : ℤ) < 2 by norm_num)
          rw [val_add] at this
          exact pos_of_val (lt_of_lt_of_le (by
              have := val_pos (expUpN_pos (xU B1 j)); have := val_pos (expUpN_pos (-xU B1 j))
              push_cast; linarith) this)
      have vc0 := val_pos ch0
      have vn0 := val_nonneg hn
      set Q : ℝ := (((j : ℝ) + 1) / 32) ^ 2 with hQ
      have hpt : ∀ y ∈ Ico ((j : ℝ) / 32) (((j : ℝ) + 1) / 32),
              val (nlo B0 B1 j) / val (chU B1 j) ≤ g b y := by
          intro y hy
          rw [gy y hy]
          have N := nlo_le j hB hb0 hb1 (j0.trans hy.1) hy.2.le
          have S := shoulder_le j hb hb1 hy.1 hy.2.le
          have S0 := shoulder_pos (59 / 32) (b - 0.412) (b + 0.412) y
          calc val (nlo B0 B1 j) / val (chU B1 j)
                  ≤ val (nlo B0 B1 j) / shoulder (59 / 32) (b - 0.412) (b + 0.412) y :=
                div_le_div_of_nonneg_left vn0 S0 S
              _ ≤ _ := div_le_div_of_nonneg_right N S0.le
      have net := Net.pos measurableSet_Ico (div_nonneg vn0 vc0.le) hpt
          (mass_lo (Q := Q) (by linarith) fun z hz => pow_le_pow_left₀ (j0.trans hz.1) hz.2 2)
      refine net.mono ?_
      have hE : val (expDnN (-((j : ℤ) + 1) ^ 2 * 2 ^ 29)) ≤ exp (-(Q / 2)) := by
          refine (expDnN_le _).trans (exp_le_exp.2 (le_of_eq ?_))
          simp only [val, hQ]; push_cast; ring
      have h1 : val (mulDn PL0 (nlo B0 B1 j)) ≤ phi 0 * val (nlo B0 B1 j) :=
          (mulDn_le _ _).trans (mul_le_mul_of_nonneg_right PL0_le vn0)
      have h2 : val (mulDn (mulDn PL0 (nlo B0 B1 j)) (expDnN (-((j : ℤ) + 1) ^ 2 * 2 ^ 29))) ≤
              phi 0 * val (nlo B0 B1 j) * exp (-(Q / 2)) :=
          (mulDn_le _ _).trans (mul_le_mul h1 hE (val_nonneg (expDnN_nonneg _))
              (mul_nonneg (phi_pos 0).le vn0))
      have h3 := (divDn_le (mulDn (mulDn PL0 (nlo B0 B1 j)) (expDnN (-((j : ℤ) + 1) ^ 2 * 2 ^ 29))) ch0).trans
          (div_le_div_of_nonneg_right h2 vc0.le)
      unfold posC
      calc val (divDn (mulDn (mulDn PL0 (nlo B0 B1 j)) (expDnN (-((j : ℤ) + 1) ^ 2 * 2 ^ 29)))
                (chU B1 j) / 32)
              ≤ val (divDn (mulDn (mulDn PL0 (nlo B0 B1 j)) (expDnN (-((j : ℤ) + 1) ^ 2 * 2 ^ 29)))
                (chU B1 j)) / 32 := by
                have := val_ediv_le (divDn (mulDn (mulDn PL0 (nlo B0 B1 j))
                    (expDnN (-((j : ℤ) + 1) ^ 2 * 2 ^ 29))) (chU B1 j)) (show (0 : ℤ) < 32 by norm_num)
                simpa only [Int.cast_ofNat] using this
          _ ≤ phi 0 * val (nlo B0 B1 j) * exp (-(Q / 2)) / val (chU B1 j) / 32 := by gcongr
          _ = _ := by field_simp; ring
    · -- negative cell
      have hn' : nlo B0 B1 j < 0 := lt_of_not_ge hn
      have vn0 : val (nlo B0 B1 j) ≤ 0 := (val_lt hn').le.trans (by simp [val])
      set Y : ℝ := ((j : ℝ) / 32) ^ 2 with hY
      have hpt : ∀ y ∈ Ico ((j : ℝ) / 32) (((j : ℝ) + 1) / 32), val (nlo B0 B1 j) ≤ g b y := by
          intro y hy
          rw [gy y hy]
          have N := nlo_le j hB hb0 hb1 (j0.trans hy.1) hy.2.le
          have S1 := one_le_shoulder (59 / 32) (b - 0.412) (b + 0.412) y
          have S0 : 0 < shoulder (59 / 32) (b - 0.412) (b + 0.412) y := by linarith
          rcases le_total 0 (cR b - dR b * y ^ 2) with h | h
          · exact vn0.trans (div_nonneg h S0.le)
          · rw [le_div_iff₀ S0]
            nlinarith [mul_le_mul_of_nonpos_left S1 vn0]
      have net := Net.neg measurableSet_Ico vn0 hpt
          (mass_hi (Y := Y) (by linarith) fun z hz => pow_le_pow_left₀ j0 hz.1 2)
      refine net.mono ?_
      have hE : exp (-(Y / 2)) ≤ val (expUpN (-(j : ℤ) ^ 2 * 2 ^ 29)) := by
          refine le_trans (exp_le_exp.2 (le_of_eq ?_)) (le_expUpN _)
          simp only [val, hY]; push_cast; ring
      have h1 : phi 0 * (-val (nlo B0 B1 j)) ≤ val (mulUp PU0 (-nlo B0 B1 j)) := by
          rw [← val_neg]
          exact (mul_le_mul_of_nonneg_right le_PU0 (by rw [val_neg]; linarith)).trans (le_mulUp _ _)
      have p0 : 0 ≤ phi 0 * (-val (nlo B0 B1 j)) := mul_nonneg (phi_pos 0).le (by linarith)
      have h2 : phi 0 * (-val (nlo B0 B1 j)) * exp (-(Y / 2)) ≤
              val (mulUp (mulUp PU0 (-nlo B0 B1 j)) (expUpN (-(j : ℤ) ^ 2 * 2 ^ 29))) :=
          (mul_le_mul h1 hE (exp_pos _).le (p0.trans h1)).trans (le_mulUp _ _)
      have h3 : val (mulUp (mulUp PU0 (-nlo B0 B1 j)) (expUpN (-(j : ℤ) ^ 2 * 2 ^ 29))) / 32 ≤
              val (negC B0 B1 j) := by
          have := le_val_ediv_up (mulUp (mulUp PU0 (-nlo B0 B1 j)) (expUpN (-(j : ℤ) ^ 2 * 2 ^ 29)))
              (show (0 : ℤ) < 32 by norm_num)
          simpa only [Int.cast_ofNat] using this
      have h4 : phi 0 * (-val (nlo B0 B1 j)) * exp (-(Y / 2)) / 32 ≤ val (negC B0 B1 j) :=
          le_trans (by gcongr) h3
      rw [val_neg]
      have e : val (nlo B0 B1 j) * ((((j : ℝ) + 1) / 32 - (j : ℝ) / 32) * (phi 0 * exp (-(Y / 2)))) =
          -(phi 0 * (-val (nlo B0 B1 j)) * exp (-(Y / 2)) / 32) := by ring
      linarith

theorem sum_net {B0 B1 : ℤ} {b : ℝ} (hB : 3584 ≤ B0) (hb0 : (B0 : ℝ) / 1024 ≤ b)
        (hb1 : b ≤ (B1 : ℝ) / 1024) :
        ∀ n : ℕ, Net (g b) (Ico 0 ((n : ℝ) / 32)) (val (sumC B0 B1 n))
    | 0 => by
        simpa [sumC, val] using (Net.empty (f := g b))
    | n + 1 => by
        have h := sum_net hB hb0 hb1 n
        have c := cell_net n hB hb0 hb1
        have u := h.union c Ico_disjoint_Ico_same measurableSet_Ico
        rw [Ico_union_Ico_eq_Ico (by positivity) (by linarith)] at u
        have ev : val (sumC B0 B1 (n + 1)) = val (sumC B0 B1 n) + val (cellC B0 B1 n) := by
            simp only [sumC, val_add]
        rw [ev]
        convert u using 3
        push_cast; ring

/-! ### Outside `[0, 8)` -/

theorem left_net (b : ℝ) : Net (g b) (Iio 0) 0 := by
    have hpt : ∀ y ∈ Iio (0 : ℝ), (0 : ℝ) ≤ g b y := fun y hy => by
        simp [g, indicator_of_notMem (show y ∉ Ici (0 : ℝ) from fun h => absurd (mem_Ici.1 h) (not_le.2 hy))]
    simpa using Net.pos (m := 0) measurableSet_Iio le_rfl hpt measureReal_nonneg

theorem tail_net {B1 : ℤ} {b : ℝ} (hb : 3.5 ≤ b) (hb1 : b ≤ (B1 : ℝ) / 1024) :
        Net (g b) (Ici 8) (-val (tailC B1)) := by
    set D : ℝ := dR ((B1 : ℝ) / 1024) with hD
    have D0 : 0 ≤ D := (d_pos (hb.trans hb1)).le
    have hq : ∀ y : ℝ, 0 ≤ D * y ^ 20 / 8 ^ 18 := fun y => by
        have : 0 ≤ y ^ 20 := by positivity
        positivity
    have hi : Integrable (fun y : ℝ => D * y ^ 20 / 8 ^ 18) noise :=
        ((noise_integrable_pow 20).const_mul D).div_const _
    have hpt : ∀ y ∈ Ici (8 : ℝ), -g b y ≤ D * y ^ 20 / 8 ^ 18 := by
        intro y hy
        have hy : (8 : ℝ) ≤ y := hy
        simp only [g, indicator_of_mem (show y ∈ Ici (0 : ℝ) from mem_Ici.2 (by linarith)), Cloud.envelope]
        have S1 := one_le_shoulder (59 / 32) (b - 0.412) (b + 0.412) y
        have S0 : 0 < shoulder (59 / 32) (b - 0.412) (b + 0.412) y := by linarith
        have c0 := (c_pos hb).le
        have d1 := d_mono hb hb1
        have y2 : y ^ 2 ≤ y ^ 20 / 8 ^ 18 := by
            have p : (8 : ℝ) ^ 18 ≤ y ^ 18 := pow_le_pow_left₀ (by norm_num) hy 18
            rw [le_div_iff₀ (by positivity)]
            have e : y ^ 20 = y ^ 2 * y ^ 18 := by ring
            nlinarith [mul_le_mul_of_nonneg_left p (sq_nonneg y)]
        have m1 := mul_le_mul_of_nonneg_right d1 (sq_nonneg y)
        have m2 := mul_le_mul_of_nonneg_left y2 D0
        rcases le_total 0 (cR b - dR b * y ^ 2) with h | h
        · have := div_nonneg h S0.le
          nlinarith [hq y]
        · have : -((cR b - dR b * y ^ 2) / shoulder (59 / 32) (b - 0.412) (b + 0.412) y) ≤
                -(cR b - dR b * y ^ 2) := by
              rw [neg_le_neg_iff, le_div_iff₀ S0]
              nlinarith [mul_le_mul_of_nonpos_left S1 h]
          have e : D * y ^ 20 / 8 ^ 18 = D * (y ^ 20 / 8 ^ 18) := by ring
          rw [e]
          linarith
    refine (Net.dom measurableSet_Ici hq hi hpt).mono ?_
    have I : ∫ y, D * y ^ 20 / 8 ^ 18 ∂noise = D * 654729075 / 8 ^ 18 := by
        have g9 := gm_dfact 9
        norm_num [dfact] at g9
        rw [integral_div, MeasureTheory.integral_const_mul, noise_moment, g9]
    rw [I, neg_le_neg_iff]
    have hT := le_val_ediv_up (dN B1 * 654729075 * one) (show (0 : ℤ) < 15625 * 2 ^ 20 * 8 ^ 18 by norm_num)
    have hv : val (dN B1 * 654729075 * one) / ((15625 * 2 ^ 20 * 8 ^ 18 : ℤ) : ℝ) = D * 654729075 / 8 ^ 18 := by
        rw [hD, ← dN_real]; simp only [val]; push_cast; rw [one_eq]; field_simp; ring
    rw [hv] at hT
    exact hT

/-! ### Integrability and boxes -/

theorem g_integrable (b : ℝ) : Integrable (g b) noise := by
    have hs : Measurable fun y => shoulder (59 / 32) (b - 0.412) (b + 0.412) y := by
        unfold shoulder
        exact Measurable.ite measurableSet_Iic (by fun_prop) (by fun_prop)
    have hm : Measurable fun y => Cloud.envelope (59 / 32) (b - 0.412) (b + 0.412) (cR b) (dR b) y := by
        unfold Cloud.envelope; exact (by fun_prop : Measurable fun y : ℝ => cR b - dR b * y ^ 2).div hs
    have hg := ((integrable_const |cR b|).add ((noise_integrable_pow 2).const_mul |dR b|))
    refine (hg.mono' hm.aestronglyMeasurable (ae_of_all _ fun y => ?_)).indicator measurableSet_Ici
    have S1 := one_le_shoulder (59 / 32) (b - 0.412) (b + 0.412) y
    rw [Real.norm_eq_abs, Cloud.envelope, abs_div, abs_of_pos (by linarith : (0 : ℝ) < shoulder _ _ _ y)]
    refine (div_le_self (abs_nonneg _) S1).trans ?_
    simp only [Pi.add_apply]
    calc |cR b - dR b * y ^ 2| ≤ |cR b| + |dR b * y ^ 2| := abs_sub _ _
        _ = |cR b| + |dR b| * y ^ 2 := by rw [abs_mul, abs_of_nonneg (sq_nonneg y)]

theorem boxOK_sound {B0 B1 : ℤ} (h : boxOK B0 B1 = true) {b : ℝ}
        (hb0 : (B0 : ℝ) / 1024 ≤ b) (hb1 : b ≤ (B1 : ℝ) / 1024) :
        0 < ∫ y in Ici (0 : ℝ), Cloud.envelope (59 / 32) (b - 0.412) (b + 0.412) (cR b) (dR b) y ∂noise := by
    simp only [boxOK, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨hB, hS⟩ := h
    have hb : (3.5 : ℝ) ≤ b := by
        have : (3584 : ℝ) ≤ B0 := by exact_mod_cast hB
        linarith
    have mid := sum_net hB hb0 hb1 256
    have e : ((256 : ℕ) : ℝ) / 32 = 8 := by norm_num
    rw [e] at mid
    have u := (left_net b).union mid
        (Set.disjoint_left.2 fun z h1 h2 => by simp only [mem_Iio, mem_Ico] at h1 h2; linarith)
        measurableSet_Ico
    rw [Iio_union_Ico_eq_Iio (by norm_num)] at u
    have w := u.union (tail_net hb hb1)
        (Set.disjoint_left.2 fun z h1 h2 => by simp only [mem_Iio, mem_Ici] at h1 h2; linarith)
        measurableSet_Ici
    rw [Iio_union_Ici] at w
    rw [← integral_indicator measurableSet_Ici]
    refine lt_of_lt_of_le ?_ (Mixture.Net.le_integral w (g_integrable b))
    have := val_lt hS
    linarith

theorem Tree.ok_sound : ∀ (tr : Tree) {B0 B1 : ℤ}, tr.ok B0 B1 = true → ∀ {b : ℝ},
        (B0 : ℝ) / 1024 ≤ b → b ≤ (B1 : ℝ) / 1024 →
        0 < ∫ y in Ici (0 : ℝ), Cloud.envelope (59 / 32) (b - 0.412) (b + 0.412) (cR b) (dR b) y ∂noise
    | .leaf, _, _, h, _, hb0, hb1 => boxOK_sound h hb0 hb1
    | .split m l r, _, _, h, b, hb0, hb1 => by
        simp only [Tree.ok, Bool.and_eq_true] at h
        rcases le_total b ((m : ℝ) / 1024) with hm | hm
        · exact l.ok_sound h.1 hb0 hm
        · exact r.ok_sound h.2 hm hb1

/-- Generated by `gen_cross.py`. -/
def tree : Tree := (.split 4288 (.split 3936 (.split 3760 .leaf .leaf) .leaf) .leaf)

theorem tree_ok : tree.ok 3584 4992 = true := by decide +kernel

/-! ### The existential -/

theorem exp_ten : (22000 : ℝ) ≤ exp 10 := by
    have h := Real.exp_one_gt_d9
    have : (2.7182818283 : ℝ) ^ 10 ≤ exp 1 ^ 10 := pow_le_pow_left₀ (by norm_num) h.le 10
    rw [← Real.exp_nat_mul] at this
    norm_num at this ⊢
    linarith

theorem cross_cells : Outer.OppositeCells := by
    intro m n l r u v b hm hn hbox hl hu
    have hb0 : 3.5 ≤ b := by linarith [hbox.gap, hl.2, hu.1]
    have hb1 : b ≤ 4.875 := by linarith [hbox.span, hl.1, hu.2]
    refine ⟨59 / 32, b - 0.412, b + 0.412, cR b, dR b, c_pos hb0, d_pos hb0, ?_, ?_,
        fun y U hU => moment_ok hb0 hU, ?_⟩
    · -- the sign test
      intro x hx z hz
      have hxz : 7 ≤ z - x := by linarith [hbox.gap, hx.2, hz.1]
      have hs : x + z ≤ 0.824 := by linarith [hbox.left, hbox.right, hl.1, hu.1, hx.2, hz.2]
      have xl : -b - 0.412 ≤ x := by linarith [hbox.left, hl.2, hx.1]
      have x0 : x < 0 := by linarith [hbox.left, hl.1, hx.2]
      have zl : b - 0.412 ≤ z := by linarith [hbox.right, hu.2, hz.1]
      have e := phi_shift (59 / 32 - x) (59 / 32 - z)
      have E : ((59 / 32 - z) ^ 2 - (59 / 32 - x) ^ 2) / 2 ≤ -10 := by
          nlinarith [mul_le_mul hxz (show 59 / 16 - 0.824 ≤ 59 / 16 - x - z by linarith)
              (by norm_num) (by linarith)]
      have ex : exp (((59 / 32 - z) ^ 2 - (59 / 32 - x) ^ 2) / 2) ≤ 1 / 22000 := by
          refine (exp_le_exp.2 E).trans ?_
          rw [exp_neg, inv_eq_one_div]
          exact one_div_le_one_div_of_le (by norm_num) exp_ten
      have p := phi_pos (59 / 32 - z)
      set q := exp (((59 / 32 - z) ^ 2 - (59 / 32 - x) ^ 2) / 2)
      have q0 : 0 < q := exp_pos _
      rw [e]
      have k1 : x / 22000 ≤ x * q := by nlinarith
      have k2 : m * (x / 22000) ≥ m * ((-b - 0.412) / 22000) :=
          mul_le_mul_of_nonneg_left (by linarith) hm.le
      have k3 : m * (b + 0.412) ≤ 15000 * n * (b + 0.412) :=
          mul_le_mul_of_nonneg_right hbox.small (by linarith)
      have k4 : n * (b - 0.412) ≤ n * z := mul_le_mul_of_nonneg_left zl hn.le
      have k5 : 0 ≤ m * (x * q) + n * z := by nlinarith [mul_le_mul_of_nonneg_left k1 hm.le]
      have : m * (x * (phi (59 / 32 - z) * q)) + n * (z * phi (59 / 32 - z)) =
          phi (59 / 32 - z) * (m * (x * q) + n * z) := by ring
      rw [this]
      exact mul_nonneg p.le k5
    · -- supports
      intro x hx
      rcases hx with hx | hx
      · have xl : -b - 0.412 ≤ x := by linarith [hbox.left, hl.2, hx.1]
        have xr : x ≤ -b + 0.412 := by linarith [hbox.left, hl.1, hx.2]
        constructor <;> nlinarith
      · have zl : b - 0.412 ≤ x := by linarith [hbox.right, hu.2, hx.1]
        have zr : x ≤ b + 0.412 := by linarith [hbox.right, hu.1, hx.2]
        constructor <;> nlinarith
    · exact Tree.ok_sound tree tree_ok (by norm_num; linarith) (by norm_num; linarith)

end Witsenhausen.Anchor.Discharge.Cross
