import Discharge.Steps
import Discharge.Series
import AnchorOneBand

/-! `LateralCells.rows.one`: the seven one-band sums over 576 half-cells.

Each cell's cost is `φ(n/64)·charge/32`. Everything in `charge` is monotone in a
few atoms: the speed `s` (an exact rational in `n`), `a = 40s`, `r = 1/s`, the
level `k`, and `p = exp(−7.24a)`. The checker brackets those atoms at scale 2⁴⁰
and evaluates the charge rounding up, with lower bounds in the denominators.
It then sums the 576 cell bounds in the kernel. `gen_one.py` emulates it
exactly. -/

namespace Witsenhausen.Anchor.Discharge.One

open Real Fix Steps
open Lateral.Ribbon

/-! ### Rounded-up operations -/

def mU (a b : ℕ) : ℕ := cdiv (a * b) N1
def dU (a b : ℕ) : ℕ := cdiv (a * N1) b

theorem N1_real : ((N1 : ℕ) : ℝ) = 2 ^ 40 := by norm_num [N1]

theorem val_nat (a : ℕ) : val (a : ℤ) = (a : ℝ) / 2 ^ 40 := by simp [val]

theorem le_cdiv (x : ℕ) {d : ℕ} (hd : 0 < d) : (x : ℝ) / d ≤ (cdiv x d : ℝ) := by
    have h := le_ediv_up (x : ℤ) (show (0 : ℤ) < d by exact_mod_cast hd)
    rw [cdiv_cast x hd] at h
    push_cast at h
    exact h

theorem le_mU (a b : ℕ) : val (a : ℤ) * val (b : ℤ) ≤ val (mU a b : ℤ) := by
    have h := le_cdiv (a * b) (show 0 < N1 by norm_num [N1])
    rw [N1_real] at h
    simp only [val_nat, mU]
    push_cast at h ⊢
    calc (a : ℝ) / 2 ^ 40 * ((b : ℝ) / 2 ^ 40) = (a * b : ℝ) / 2 ^ 40 / 2 ^ 40 := by ring
        _ ≤ _ := by gcongr

theorem le_dU (a : ℕ) {b : ℕ} (hb : 0 < b) : val (a : ℤ) / val (b : ℤ) ≤ val (dU a b : ℤ) := by
    have h := le_cdiv (a * N1) hb
    simp only [val_nat, dU]
    push_cast at h ⊢
    rw [N1_real] at h
    have hb' : (0 : ℝ) < b := by exact_mod_cast hb
    calc (a : ℝ) / 2 ^ 40 / ((b : ℝ) / 2 ^ 40) = (a * 2 ^ 40 : ℝ) / b / 2 ^ 40 := by
            field_simp
        _ ≤ _ := by gcongr

theorem le_cdivN (A : ℕ) {D : ℕ} (hD : 0 < D) : val (A : ℤ) / D ≤ val (cdiv A D : ℤ) := by
    have h := le_cdiv A hD
    simp only [val_nat]
    calc (A : ℝ) / 2 ^ 40 / D = (A : ℝ) / D / 2 ^ 40 := by ring
        _ ≤ _ := by gcongr

/-- `x/d ≤ val ⌈x·2⁴⁰/d⌉`. -/
theorem le_cl (x : ℕ) {d : ℕ} (hd : 0 < d) : (x : ℝ) / d ≤ val (cdiv (x * N1) d : ℤ) := by
    have h := le_cdiv (x * N1) hd
    simp only [val_nat]
    push_cast at h
    rw [N1_real] at h
    have hd' : (0 : ℝ) < d := by exact_mod_cast hd
    calc (x : ℝ) / d = (x * 2 ^ 40 : ℝ) / d / 2 ^ 40 := by field_simp
        _ ≤ _ := by gcongr

/-- `val ⌊x·2⁴⁰/d⌋ ≤ x/d`. -/
theorem fl_le (x d : ℕ) : val ((x * N1 / d : ℕ) : ℤ) ≤ (x : ℝ) / d := by
    simp only [val_nat]
    have h := Nat.cast_div_le (m := x * N1) (n := d) (α := ℝ)
    push_cast at h
    rw [N1_real] at h
    calc ((x * N1 / d : ℕ) : ℝ) / 2 ^ 40 ≤ (x * 2 ^ 40 : ℝ) / d / 2 ^ 40 := by gcongr
        _ = (x : ℝ) / d := by ring

theorem val_smul (K A : ℕ) : val ((K * A : ℕ) : ℤ) = K * val (A : ℤ) := by
    simp only [val_nat]; push_cast; ring

/-! ### Upper bounds -/

/-- `x` is nonnegative and at most `val A`. -/
def U (x : ℝ) (A : ℕ) : Prop := 0 ≤ x ∧ x ≤ val (A : ℤ)

variable {x y : ℝ} {A B : ℕ}

theorem U.add (h : U x A) (k : U y B) : U (x + y) (A + B) :=
    ⟨add_nonneg h.1 k.1, by rw [Nat.cast_add, val_add]; linarith [h.2, k.2]⟩

theorem U.mul (h : U x A) (k : U y B) : U (x * y) (mU A B) :=
    ⟨mul_nonneg h.1 k.1, (mul_le_mul h.2 k.2 k.1 (h.1.trans h.2)).trans (le_mU A B)⟩

theorem U.sq (h : U x A) : U (x ^ 2) (mU A A) := by rw [pow_two]; exact h.mul h

theorem U.div (h : U x A) (hB : 0 < B) (k : val (B : ℤ) ≤ y) : U (x / y) (dU A B) := by
    have vB : 0 < val (B : ℤ) := val_pos (by exact_mod_cast hB)
    have y0 : 0 < y := vB.trans_le k
    refine ⟨div_nonneg h.1 y0.le, le_trans ?_ (le_dU A hB)⟩
    calc x / y ≤ val (A : ℤ) / y := by gcongr; exact h.2
        _ ≤ val (A : ℤ) / val (B : ℤ) := by gcongr; exact h.1.trans h.2

theorem U.divN {d : ℝ} (h : U x A) {D : ℕ} (hD : 0 < D) (e : (D : ℝ) = d) :
        U (x / d) (cdiv A D) := by
    subst e
    have hD' : (0 : ℝ) < D := by exact_mod_cast hD
    exact ⟨div_nonneg h.1 hD'.le, (by gcongr; exact h.2 : x / D ≤ val (A : ℤ) / D).trans
        (le_cdivN A hD)⟩

theorem U.smul {k : ℝ} (h : U x A) (K : ℕ) (e : (K : ℝ) = k) : U (k * x) (K * A) := by
    subst e
    exact ⟨mul_nonneg (Nat.cast_nonneg _) h.1, by
        rw [val_smul]; exact mul_le_mul_of_nonneg_left h.2 (Nat.cast_nonneg _)⟩

theorem U.cst {c : ℝ} (C : ℕ) (h0 : 0 ≤ c) (h : c ≤ val (C : ℤ)) : U c C := ⟨h0, h⟩

/-- Lower bound on a product from lower bounds on its factors. -/
theorem lo_mul {x y : ℝ} {A B : ℕ} (h : val (A : ℤ) ≤ x) (k : val (B : ℤ) ≤ y) :
        val (nmul A B : ℤ) ≤ x * y :=
    (val_nmul_le A B).trans (mul_le_mul h k (val_nat_nonneg B) ((val_nat_nonneg A).trans h))

theorem lo_smul {x : ℝ} {A : ℕ} (K : ℕ) {k : ℝ} (e : (K : ℝ) = k) (h : val (A : ℤ) ≤ x) :
        val ((K * A : ℕ) : ℤ) ≤ k * x := by
    subst e; rw [val_smul]; exact mul_le_mul_of_nonneg_left h (Nat.cast_nonneg _)

/-! ### The derivative bound -/

def C004 : ℕ := 43980465112
def C2523 : ℕ := 1195121334540
def C012 : ℕ := 131941395334
def C724 : ℕ := 7960464185099
def C032 : ℕ := 351843720889
def C5242 : ℕ := 57633760700112
def C2172 : ℕ := 23881392555295

/-- An upper bound on `motion .here a r p k 1 0 25`. -/
def GU (aL aU rU kU pU omL : ℕ) : ℕ :=
    let A2 := mU aU aU
    mU C004 rU + mU (mU (mU C2523 rU) aU) pU
    + cdiv (mU (mU kU rU) (mU C012 rU + mU (mU (mU C2523 rU) (mU C724 A2 + 2 * aU)) pU)) 23
    + dU (mU C032 rU + mU (mU (mU C2523 rU) (mU C5242 (mU A2 aU) + mU C2172 A2 + 3 * aU)) pU)
        (529 * nmul aL aL)
    + dU (2 * rU) (575 * aL)
    + dU (mU (mU (181 * rU) A2) pU) (23 * omL)

theorem motion_eq (a r p k : ℝ) : Decay.motion .here a r p k 1 0 25 =
        0.04 * r + 25 / 23 * r * a * p
        + k * r * (0.12 * r + 25 / 23 * r * (7.24 * (a * a) + 2 * a) * p) / 23
        + (0.32 * r + 25 / 23 * r * (52.4176 * (a * a * a) + 21.72 * (a * a) + 3 * a) * p)
            / (529 * (a * a))
        + 2 * r / (575 * a)
        + 181 * r * (a * a) * p / (23 * (1 - p)) := by
    simp only [Decay.motion, Decay.profile, Decay.cost₀, Decay.cost₁, Decay.cost₂, Decay.base,
        Decay.slope, Decay.edge]
    ring

theorem G_le {a r k p : ℝ} {aL aU rU kU pU omL : ℕ}
        (ha : U a aU) (haL : val (aL : ℤ) ≤ a) (hsq : 0 < nmul aL aL)
        (hr : U r rU) (hk : U k kU) (hp : U p pU)
        (hom : val (omL : ℤ) ≤ 1 - p) (hom0 : 0 < omL) :
        U (Decay.motion .here a r p k 1 0 25) (GU aL aU rU kU pU omL) := by
    have haL0 : 0 < aL := Nat.pos_of_ne_zero (fun h => by rw [h] at hsq; exact absurd hsq (by decide))
    have A2 := ha.mul ha
    have c := fun (C : ℕ) {c : ℝ} (h0 : 0 ≤ c) (h : c ≤ val (C : ℤ)) => U.cst C h0 h
    rw [motion_eq]
    unfold GU
    refine ((((((c C004 (by norm_num) (by norm_num [val, C004])).mul hr).add
        ((((c C2523 (by norm_num) (by norm_num [val, C2523])).mul hr).mul ha).mul hp)).add
        (((hk.mul hr).mul
            (((c C012 (by norm_num) (by norm_num [val, C012])).mul hr).add
            ((((c C2523 (by norm_num) (by norm_num [val, C2523])).mul hr).mul
                (((c C724 (by norm_num) (by norm_num [val, C724])).mul A2).add
                (ha.smul 2 (by norm_num)))).mul hp))).divN (by norm_num) (by norm_num))).add
        ((((c C032 (by norm_num) (by norm_num [val, C032])).mul hr).add
            ((((c C2523 (by norm_num) (by norm_num [val, C2523])).mul hr).mul
                ((((c C5242 (by norm_num) (by norm_num [val, C5242])).mul (A2.mul ha)).add
                ((c C2172 (by norm_num) (by norm_num [val, C2172])).mul A2)).add
                (ha.smul 3 (by norm_num)))).mul hp)).div (by positivity)
            (lo_smul 529 (by norm_num) (lo_mul haL haL)))).add
        ((hr.smul 2 (by norm_num)).div (by positivity) (lo_smul 575 (by norm_num) haL))).add
        ((((hr.smul 181 (by norm_num)).mul A2).mul hp).div (by positivity)
            (lo_smul 23 (by norm_num) hom))

/-! ### Atoms of a cell -/

/-- The speed is `(Ns − Ks·(n+1))/Ds`, and `QU` bounds the reach. -/
structure Sp where
    Ns : ℕ
    Ks : ℕ
    Ds : ℕ
    QU : ℕ

def QU1 : ℕ := 17812088370

def sp0 : Sp := ⟨11776, 5, 294400, 0⟩
def sp1 : Sp := ⟨289216, 125, 7360000, QU1⟩

namespace Sp

variable (S : Sp) (n : ℕ)

def den : ℕ := S.Ns - S.Ks * (n + 1)
def aL : ℕ := 40 * (S.den n * N1 / S.Ds)
def aU : ℕ := 40 * cdiv (S.den n * N1) S.Ds
def rU : ℕ := cdiv (S.Ds * N1) (S.den n)
def kU : ℕ := S.QU + cdiv ((n + 1) * N1) 2560
def pU : ℕ := expNegUp (S.aL n * 181 / 25)
def omL : ℕ := N1 - S.pU n
def MU : ℕ := cdiv (S.rU n) 23
def G : ℕ := GU (S.aL n) (S.aU n) (S.rU n) (S.kU n) (S.pU n) (S.omL n)

/-- The positivity facts the kernel checks for each cell. -/
def ok : Bool := decide (0 < nmul (S.aL n) (S.aL n) ∧ S.pU n < N1)

end Sp

theorem atoms (S : Sp) (q : ℝ) (n : ℕ) (hs : Single.speed q (Single.Test.edge (n + 1)) =
            (S.den n : ℝ) / S.Ds)
        (hden : 0 < S.den n) (hDs : 0 < S.Ds) (hq0 : 0 ≤ q) (hq : q ≤ val (S.QU : ℤ))
        (hok : S.ok n = true) :
        U (Single.derivative q (Single.Test.edge (n + 1))) (S.G n) ∧
        U (Single.maximum q (Single.Test.edge (n + 1))) (S.MU n) := by
    simp only [Sp.ok, decide_eq_true_eq] at hok
    obtain ⟨hsq, hpN⟩ := hok
    set s := Single.speed q (Single.Test.edge (n + 1)) with hsdef
    have hden' : (0 : ℝ) < S.den n := by exact_mod_cast hden
    have hDs' : (0 : ℝ) < S.Ds := by exact_mod_cast hDs
    have s0 : 0 < s := by rw [hs]; positivity
    -- a = 40 s
    have ha : U (40 * s) (S.aU n) := by
        refine ⟨by positivity, ?_⟩
        unfold Sp.aU
        rw [val_smul, hs]
        push_cast
        exact mul_le_mul_of_nonneg_left (le_cl _ hDs) (by norm_num)
    have haL : val (S.aL n : ℤ) ≤ 40 * s := by
        unfold Sp.aL
        rw [val_smul, hs]
        push_cast
        exact mul_le_mul_of_nonneg_left (fl_le _ _) (by norm_num)
    -- r = 1/s
    have hr : U (1 / s) (S.rU n) := by
        refine ⟨by positivity, ?_⟩
        rw [hs, one_div_div]
        exact le_cl _ hden
    -- k = level
    have hk : U (Single.level q (Single.Test.edge (n + 1))) (S.kU n) := by
        refine ⟨by unfold Single.level Single.Test.edge; positivity, ?_⟩
        unfold Single.level Single.Test.edge Sp.kU
        have e : val (((S.QU + cdiv ((n + 1) * N1) 2560 : ℕ)) : ℤ) =
                val (S.QU : ℤ) + val ((cdiv ((n + 1) * N1) 2560 : ℕ) : ℤ) := by
            rw [Nat.cast_add, val_add]
        rw [e]
        have := le_cl (n + 1) (show 0 < 2560 by norm_num)
        push_cast at this ⊢
        have e2 : ((n : ℝ) + 1) / 64 / 40 = ((n : ℝ) + 1) / 2560 := by ring
        linarith
    -- p = exp(−7.24 a)
    have hp : U (Decay.weight (40 * s) 7.24) (S.pU n) := by
        refine ⟨(Real.exp_pos _).le, ?_⟩
        refine le_trans ?_ (exp_le_expNegUp _)
        unfold Decay.weight
        apply Real.exp_le_exp.mpr
        have h1 := fl_le (S.aL n) 25
        have h2 : val (((S.aL n * 181 / 25 : ℕ)) : ℤ) ≤ val (S.aL n : ℤ) * 181 / 25 := by
            simp only [val_nat]
            have := Nat.cast_div_le (m := S.aL n * 181) (n := 25) (α := ℝ)
            push_cast at this
            calc ((S.aL n * 181 / 25 : ℕ) : ℝ) / 2 ^ 40 ≤ (S.aL n * 181 : ℝ) / 25 / 2 ^ 40 := by
                    gcongr
                _ = _ := by ring
        nlinarith
    have hom : val (S.omL n : ℤ) ≤ 1 - Decay.weight (40 * s) 7.24 := by
        have e : ((S.omL n : ℕ) : ℤ) = (N1 : ℤ) - (S.pU n : ℤ) := by unfold Sp.omL; omega
        rw [e, val_sub, val_N1]
        linarith [hp.2]
    have hom0 : 0 < S.omL n := by unfold Sp.omL; omega
    refine ⟨G_le ha haL hsq hr hk hp hom hom0, ?_⟩
    unfold Single.maximum
    exact hr.divN (by norm_num) (by norm_num)

/-! ### The two reaches -/

theorem speed0 (n : ℕ) (hn : n < 576) :
        Single.speed 0 (Single.Test.edge (n + 1)) = (sp0.den n : ℝ) / sp0.Ds := by
    simp only [Single.speed, Single.level, Single.Test.edge, Sp.den, sp0]
    rw [Nat.cast_sub (by omega)]
    push_cast
    ring

theorem speed1 (n : ℕ) (hn : n < 576) :
        Single.speed 0.0162 (Single.Test.edge (n + 1)) = (sp1.den n : ℝ) / sp1.Ds := by
    simp only [Single.speed, Single.level, Single.Test.edge, Sp.den, sp1]
    rw [Nat.cast_sub (by omega)]
    push_cast
    ring

theorem den0 (n : ℕ) (hn : n < 576) : 0 < sp0.den n := by simp only [Sp.den, sp0]; omega
theorem den1 (n : ℕ) (hn : n < 576) : 0 < sp1.den n := by simp only [Sp.den, sp1]; omega

/-! ### Cell atoms that do not depend on the reach -/

def ad (m : ℕ) : ℕ := if m * m ≤ 4096 then 4096 - m * m else m * m - 4096
def WN (n : ℕ) : ℕ := max (ad n) (ad (n + 1)) * 268435456
def XN (n : ℕ) : ℕ := (n + 1) * 17179869184
def PU0 : ℕ := 438641676113
def phiU (n : ℕ) : ℕ := mU PU0 (expNegUp (n * n * 134217728))

theorem abs_ad (m : ℕ) : |1 - Single.Test.edge m ^ 2| ≤ val ((ad m * 268435456 : ℕ) : ℤ) := by
    unfold Single.Test.edge ad
    rw [val_nat]
    split_ifs with h
    · have h' : (m : ℝ) * m ≤ 4096 := by exact_mod_cast h
      rw [Nat.cast_mul, Nat.cast_sub h]
      push_cast
      rw [abs_le]
      constructor <;> nlinarith
    · have h' : (4096 : ℝ) < m * m := by exact_mod_cast (not_le.mp h)
      rw [Nat.cast_mul, Nat.cast_sub (not_le.mp h).le]
      push_cast
      rw [abs_le]
      constructor <;> nlinarith

theorem hW (n : ℕ) : U (Single.Test.delta n) (WN n) := by
    have m1 : ad n * 268435456 ≤ WN n := Nat.mul_le_mul_right 268435456 (le_max_left _ _)
    have m2 : ad (n + 1) * 268435456 ≤ WN n := Nat.mul_le_mul_right 268435456 (le_max_right _ _)
    refine ⟨(abs_nonneg _).trans (le_max_left _ _), max_le ?_ ?_⟩
    · exact (abs_ad n).trans (val_le (by exact_mod_cast m1))
    · exact (abs_ad (n + 1)).trans (val_le (by exact_mod_cast m2))

theorem hX (n : ℕ) : U (Single.Test.edge (n + 1)) (XN n) := by
    refine ⟨by unfold Single.Test.edge; positivity, le_of_eq ?_⟩
    unfold Single.Test.edge XN
    rw [val_nat]
    push_cast
    ring

theorem hphi (n : ℕ) : U (phi (Single.Test.edge n)) (phiU n) := by
    have e : phi (Single.Test.edge n) = phi 0 * exp (-val ((n * n * 134217728 : ℕ) : ℤ)) := by
        rw [phi_shift (Single.Test.edge n) 0]
        congr 1
        unfold Single.Test.edge
        rw [val_nat]
        push_cast
        ring_nf
    have p0 : U (phi 0) PU0 := U.cst PU0 (lt_trans (by norm_num) phi_zero_gt16).le
        (phi_zero_lt16.le.trans (by norm_num [val, PU0]))
    rw [e]
    exact p0.mul ⟨(exp_pos _).le, exp_le_expNegUp _⟩

/-! ### The seven charges -/

def C40 : ℕ := 27487790695

def chU : Single.Test → ℕ → ℕ
    | .hi, n => cdiv (2 * sp0.MU n) 40 +
        cdiv (mU (XN n) (mU (cdiv (sp0.MU n) 40) (cdiv (sp0.MU n) 40))) 2
    | .lo, n => cdiv (mU (XN n) (mU (cdiv (sp0.MU n) 40) (cdiv (sp0.MU n) 40))) 2
    | .risk, n => cdiv (mU (2 * sp0.MU n) (sp0.G n)) 1600
    | .initial, n => mU (2 * sp0.G n) (C40 + mU (XN n) (0 + cdiv (sp0.MU n) 1600))
    | .force, n => mU (2 * sp1.G n) (C40 + mU (XN n) (QU1 + cdiv (sp1.MU n) 1600))
    | .move, n => mU (2 * sp1.G n) (mU (WN n) (QU1 + cdiv (sp1.MU n) 1600) + cdiv (2 * XN n) 40)
    | .curve, n => mU (WN n) (mU (cdiv (sp1.MU n) 40) (cdiv (sp1.MU n) 40) +
        mU (2 * QU1) (sp1.MU n)) + cdiv (mU (4 * XN n) (sp1.MU n)) 40

def costU (c : Single.Test) (n : ℕ) : ℕ := cdiv (mU (phiU n) (chU c n)) 32

theorem cell (c : Single.Test) (n : ℕ) (hn : n < 576) (h0 : sp0.ok n = true)
        (h1 : sp1.ok n = true) : Single.Test.cost c n ≤ val (costU c n : ℤ) := by
    obtain ⟨G0, M0⟩ := atoms sp0 0 n (speed0 n hn) (den0 n hn) (by norm_num [sp0]) le_rfl
        (by simp [sp0, val]) h0
    obtain ⟨G1, M1⟩ := atoms sp1 0.0162 n (speed1 n hn) (den1 n hn) (by norm_num [sp1])
        (by norm_num) (by norm_num [sp1, QU1, val]) h1
    have X := hX n
    have W := hW n
    have P := hphi n
    have c40 : U (1 / 40) C40 := U.cst C40 (by norm_num) (by norm_num [val, C40])
    have r1 : U 0.0162 QU1 := U.cst QU1 (by norm_num) (by norm_num [val, QU1])
    have r0 : U 0 0 := U.cst 0 le_rfl (by simp [val])
    simp only [Single.Test.cost, costU]
    cases c <;> simp only [Single.Test.charge, Single.Test.reach, chU]
    · exact ((P.mul (((M0.smul 2 (by norm_num)).divN (D := 40) (by norm_num) (by norm_num)).add
          ((X.mul ((M0.divN (D := 40) (by norm_num) (by norm_num)).sq)).divN (D := 2)
            (by norm_num) (by norm_num)))).divN (D := 32) (by norm_num) (by norm_num)).2
    · exact ((P.mul ((X.mul ((M0.divN (D := 40) (by norm_num) (by norm_num)).sq)).divN (D := 2)
            (by norm_num) (by norm_num))).divN (D := 32) (by norm_num) (by norm_num)).2
    · exact ((P.mul (((M0.smul 2 (by norm_num)).mul G0).divN (D := 1600) (by norm_num)
            (by norm_num))).divN (D := 32) (by norm_num) (by norm_num)).2
    · exact ((P.mul ((G0.smul 2 (by norm_num)).mul (c40.add (X.mul (r0.add
            (M0.divN (D := 1600) (by norm_num) (by norm_num))))))).divN (D := 32)
            (by norm_num) (by norm_num)).2
    · exact ((P.mul ((G1.smul 2 (by norm_num)).mul (c40.add (X.mul (r1.add
            (M1.divN (D := 1600) (by norm_num) (by norm_num))))))).divN (D := 32)
            (by norm_num) (by norm_num)).2
    · exact ((P.mul ((G1.smul 2 (by norm_num)).mul ((W.mul (r1.add
            (M1.divN (D := 1600) (by norm_num) (by norm_num)))).add
            ((X.smul 2 (by norm_num)).divN (D := 40) (by norm_num) (by norm_num))))).divN
            (D := 32) (by norm_num) (by norm_num)).2
    · exact ((P.mul ((W.mul ((M1.divN (D := 40) (by norm_num) (by norm_num)).sq.add
            ((r1.smul 2 (by norm_num)).mul M1))).add (((X.smul 4 (by norm_num)).mul M1).divN
            (D := 40) (by norm_num) (by norm_num)))).divN (D := 32) (by norm_num) (by norm_num)).2

/-! ### The sums -/

def sumU (c : Single.Test) : ℕ → ℕ
    | 0 => 0
    | m + 1 => sumU c m + costU c m

def allOk : Bool := (List.range 576).all (fun n => sp0.ok n && sp1.ok n)

theorem allOk_true : allOk = true := by decide +kernel

theorem ok_of (n : ℕ) (hn : n < 576) : sp0.ok n = true ∧ sp1.ok n = true := by
    have h := allOk_true
    unfold allOk at h
    rw [List.all_eq_true] at h
    simpa only [Bool.and_eq_true] using h n (List.mem_range.mpr hn)

theorem sum_le (c : Single.Test) : ∀ m, m ≤ 576 →
        ∑ n ∈ Finset.range m, Single.Test.cost c n ≤ val (sumU c m : ℤ)
    | 0, _ => by simp [sumU, val]
    | m + 1, h => by
        rw [Finset.sum_range_succ, sumU, Nat.cast_add, val_add]
        obtain ⟨a, b⟩ := ok_of m (by omega)
        exact add_le_add (sum_le c m (by omega)) (cell c m (by omega) a b)

def CL : Single.Test → ℕ
    | .hi => 62672162783
    | .lo => 439804651
    | .risk => 1869169767
    | .initial => 67070209294
    | .force => 109951162777
    | .move => 166026255794
    | .curve => 153931627888

def E8 : ℕ := 10996

theorem sums_ok (c : Single.Test) : sumU c 576 + E8 ≤ CL c := by
    cases c <;> decide +kernel

theorem one_cells : OneCells := by
    intro c
    unfold Single.Test.Cells
    have h1 := sum_le c 576 le_rfl
    have h3 : (0.00000001 : ℝ) ≤ val (E8 : ℤ) := by norm_num [val, E8]
    have h4 : val (CL c : ℤ) ≤ c.ceiling := by
        cases c <;> norm_num [CL, val, Single.Test.ceiling]
    have h5 : val ((sumU c 576 + E8 : ℕ) : ℤ) ≤ val (CL c : ℤ) :=
        val_le (by exact_mod_cast sums_ok c)
    rw [Nat.cast_add, val_add] at h5
    linarith

end Witsenhausen.Anchor.Discharge.One
