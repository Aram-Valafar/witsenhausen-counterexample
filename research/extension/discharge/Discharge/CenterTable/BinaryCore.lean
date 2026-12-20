import Discharge.CenterTable.Data
import Discharge.CenterTable.GaussianCross

/-! Core machinery for `BinaryChecks D` (`CenterCells.table.binary`, 16/34 leaves):
1. Kernel-fast pure-`Nat` symmetric hoisted-`sqrt` `K=5` Gaussian Cauchy-Schwarz checker
   `kGaussPointFast` + soundness theorem `kGaussPointFast_sound`.
2. Certified `debitAt` checker (`checkDebitAll_true`) + `debitAt_sound` matching `Kbox` bit-for-bit.
3. Knot interpolation lemma `findKnot_spec` + master theorem `binary_of_tables` reducing
   `BinaryChecks D` to the `233 × 44` pure-`Nat` knot table checks verified in `Binary/S0..S3`. -/

open MeasureTheory ProbabilityTheory Real Set Filter
open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid
open Witsenhausen.Anchor.Discharge
open Witsenhausen.Anchor.Discharge.Fix
open Witsenhausen.Anchor.Discharge.CrossBounds

namespace Witsenhausen.Anchor.Discharge.CenterTable

/-! ### Section 1: Pure-`Nat` atom bounds with hoisted square roots -/

structure SqEntry where
  dt : ℕ
  sDn : ℕ
  sUp : ℕ

def mkSqEntry (d2 tf : ℕ) : SqEntry :=
  let dt := Nat.add 131072 (Nat.mul d2 tf)
  let sDn := nsqrtDn (Nat.div (Nat.mul dt N1) 131072)
  let sUp := nsqrtUp (cdiv (Nat.mul dt N1) 131072)
  ⟨dt, sDn, sUp⟩

/-- Hoisted `sqrt(1 + t)` table for a fixed `d32` across all 5 + 15 `tf` values. -/
structure SqTable where
  e1 : SqEntry
  e4 : SqEntry
  e12 : SqEntry
  e32 : SqEntry
  e80 : SqEntry
  e2 : SqEntry
  e5 : SqEntry
  e8 : SqEntry
  e13 : SqEntry
  e16 : SqEntry
  e24 : SqEntry
  e33 : SqEntry
  e36 : SqEntry
  e44 : SqEntry
  e64 : SqEntry
  e81 : SqEntry
  e84 : SqEntry
  e92 : SqEntry
  e112 : SqEntry
  e160 : SqEntry

def mkSqTable (d32 : ℕ) : SqTable :=
  let d2 := Nat.mul d32 d32
  { e1 := mkSqEntry d2 1, e4 := mkSqEntry d2 4, e12 := mkSqEntry d2 12,
    e32 := mkSqEntry d2 32, e80 := mkSqEntry d2 80,
    e2 := mkSqEntry d2 2, e5 := mkSqEntry d2 5, e8 := mkSqEntry d2 8,
    e13 := mkSqEntry d2 13, e16 := mkSqEntry d2 16, e24 := mkSqEntry d2 24,
    e33 := mkSqEntry d2 33, e36 := mkSqEntry d2 36, e44 := mkSqEntry d2 44,
    e64 := mkSqEntry d2 64, e81 := mkSqEntry d2 81, e84 := mkSqEntry d2 84,
    e92 := mkSqEntry d2 92, e112 := mkSqEntry d2 112, e160 := mkSqEntry d2 160 }

def atomNegDn (negNum den sUp : ℕ) : ℕ :=
  ndivDn (nexpNegDn (cdiv (Nat.mul negNum N1) den)) sUp

def atomNegUp (negNum den sDn : ℕ) : ℕ :=
  ndivUp (nexpNegUp (Nat.div (Nat.mul negNum N1) den)) sDn

def atomDiffDn (posP negP den sUp : ℕ) : ℕ :=
  if Nat.ble negP posP then
    ndivDn (nexpPosDn (Nat.div (Nat.mul (Nat.sub posP negP) N1) den)) sUp
  else
    ndivDn (nexpNegDn (cdiv (Nat.mul (Nat.sub negP posP) N1) den)) sUp

def atomDiffUp (posP negP den sDn : ℕ) : ℕ :=
  if Nat.ble negP posP then
    ndivUp (nexpPosUp (cdiv (Nat.mul (Nat.sub posP negP) N1) den)) sDn
  else
    ndivUp (nexpNegUp (Nat.div (Nat.mul (Nat.sub negP posP) N1) den)) sDn

/-- Accumulator for `A` term: `(posA, negA)` in pure `Nat` at scale `2^40`. -/
def accATerm (d2 dzA tf : ℕ) (e : SqEntry) (cShifted : ℕ) (acc : ℕ × ℕ) : ℕ × ℕ :=
  let negNumA := Nat.mul d2 (Nat.add e.dt (Nat.mul (Nat.mul 2 tf) (Nat.mul dzA dzA)))
  let denA := Nat.mul 16384 e.dt
  if Nat.ble 16384 cShifted then
    let cPos := Nat.sub cShifted 16384
    let aDn := atomNegDn negNumA denA e.sUp
    (Nat.add acc.1 (Nat.div (Nat.mul (Nat.mul cPos 1048576) aDn) N1), acc.2)
  else
    let cNeg := Nat.sub 16384 cShifted
    let aUp := atomNegUp negNumA denA e.sDn
    (acc.1, Nat.add acc.2 (cdiv (Nat.mul (Nat.mul cNeg 1048576) aUp) N1))

/-- Accumulator for symmetric `B` term (`j ≤ k`, `mult ∈ {1, 2}`): `(posB, negB)` in pure `Nat`. -/
def accBTerm (d2 rk dzY dzX tf mult : ℕ) (e : SqEntry) (c1S c2S : ℕ) (acc : ℕ × ℕ) : ℕ × ℕ :=
  let posP := Nat.mul d2 e.dt
  let den := Nat.mul 8192 e.dt
  let negPY := Nat.mul (Nat.mul d2 tf) (Nat.mul dzY dzY)
  let negPX := Nat.mul (Nat.mul d2 tf) (Nat.mul dzX dzX)
  let s1 := Nat.ble 16384 c1S
  let s2 := Nat.ble 16384 c2S
  let a1 := if s1 then Nat.sub c1S 16384 else Nat.sub 16384 c1S
  let a2 := if s2 then Nat.sub c2S 16384 else Nat.sub 16384 c2S
  let prod := Nat.mul a1 a2
  if s1 == s2 then
    let yUp := atomDiffUp posP negPY den e.sDn
    let xUp := atomDiffUp posP negPX den e.sDn
    let bUp := Nat.add (cdiv (Nat.mul rk xUp) 256) yUp
    (Nat.add acc.1 (Nat.mul mult (cdiv (Nat.mul prod bUp) N1)), acc.2)
  else
    let yDn := atomDiffDn posP negPY den e.sUp
    let xDn := atomDiffDn posP negPX den e.sUp
    let bDn := Nat.add (Nat.div (Nat.mul rk xDn) 256) yDn
    (acc.1, Nat.add acc.2 (Nat.mul mult (Nat.div (Nat.mul prod bDn) N1)))

/-- Unpack a single 120-bit witness word into `(z0, c0S, c1S, c2S, c3S, c4S)` and compute
the Fix-40 lower bound on `cross (d32 / 32) (rk / 256) 1`. -/
def kGaussPointFast (d32 rk : ℕ) (sq : SqTable) (word : ℕ) : ℕ :=
  let z0 := Nat.mod word 1024
  let r0 := Nat.shiftRight word 10
  let c0 := Nat.mod r0 4194304
  let r1 := Nat.shiftRight r0 22
  let c1 := Nat.mod r1 4194304
  let r2 := Nat.shiftRight r1 22
  let c2 := Nat.mod r2 4194304
  let r3 := Nat.shiftRight r2 22
  let c3 := Nat.mod r3 4194304
  let c4 := Nat.shiftRight r3 22
  let d2 := Nat.mul d32 d32
  let dzA := if Nat.ble d32 z0 then Nat.sub z0 d32 else Nat.sub d32 z0
  let d2x := Nat.mul 2 d32
  let dzY := if Nat.ble d2x z0 then Nat.sub z0 d2x else Nat.sub d2x z0
  let dzX := z0
  let accA := (0, 0)
  let accA := accATerm d2 dzA 1 sq.e1 c0 accA
  let accA := accATerm d2 dzA 4 sq.e4 c1 accA
  let accA := accATerm d2 dzA 12 sq.e12 c2 accA
  let accA := accATerm d2 dzA 32 sq.e32 c3 accA
  let accA := accATerm d2 dzA 80 sq.e80 c4 accA
  let accB := (0, 0)
  let accB := accBTerm d2 rk dzY dzX 2 1 sq.e2 c0 c0 accB
  let accB := accBTerm d2 rk dzY dzX 5 2 sq.e5 c0 c1 accB
  let accB := accBTerm d2 rk dzY dzX 13 2 sq.e13 c0 c2 accB
  let accB := accBTerm d2 rk dzY dzX 33 2 sq.e33 c0 c3 accB
  let accB := accBTerm d2 rk dzY dzX 81 2 sq.e81 c0 c4 accB
  let accB := accBTerm d2 rk dzY dzX 8 1 sq.e8 c1 c1 accB
  let accB := accBTerm d2 rk dzY dzX 16 2 sq.e16 c1 c2 accB
  let accB := accBTerm d2 rk dzY dzX 36 2 sq.e36 c1 c3 accB
  let accB := accBTerm d2 rk dzY dzX 84 2 sq.e84 c1 c4 accB
  let accB := accBTerm d2 rk dzY dzX 24 1 sq.e24 c2 c2 accB
  let accB := accBTerm d2 rk dzY dzX 44 2 sq.e44 c2 c3 accB
  let accB := accBTerm d2 rk dzY dzX 92 2 sq.e92 c2 c4 accB
  let accB := accBTerm d2 rk dzY dzX 64 1 sq.e64 c3 c3 accB
  let accB := accBTerm d2 rk dzY dzX 112 2 sq.e112 c3 c4 accB
  let accB := accBTerm d2 rk dzY dzX 160 1 sq.e160 c4 c4 accB
  let lhs := Nat.add (Nat.mul 2 accA.1) accB.2
  let rhs := Nat.add (Nat.mul 2 accA.2) accB.1
  if Nat.ble lhs rhs then 0
  else Nat.div (Nat.mul (Nat.mul (Nat.sub lhs rhs) d2) rk) 262144

/-- Check all 44 nonzero knots (`ki = 1..44`) for a single distance `dOff` using one hoisted `SqTable`. -/
def checkKnotRowAux (dOff d32 : ℕ) (sq : SqTable) : ℕ → List ℕ → Bool
  | _, [] => true
  | ki, w :: rest =>
    let rk := ratioKnotNat ki
    let val40 := kGaussPointFast d32 rk sq w
    Nat.ble (knotRateAt dOff ki) (Nat.shiftRight val40 15) &&
      checkKnotRowAux dOff d32 sq (Nat.add ki 1) rest

def checkKnotRow (dOff : ℕ) (words : List ℕ) : Bool :=
  Nat.beq words.length 44 && checkKnotRowAux dOff (Nat.add dOff 121) (mkSqTable (Nat.add dOff 121)) 1 words

/-! ### Section 2: Soundness of `kGaussPointFast` and `checkKnotRow` -/

private theorem nat_add_eq (a b : ℕ) : Nat.add a b = a + b := rfl
private theorem nat_mul_eq (a b : ℕ) : Nat.mul a b = a * b := rfl
private theorem nat_sub_eq (a b : ℕ) : Nat.sub a b = a - b := rfl
private theorem nat_div_eq (a b : ℕ) : Nat.div a b = a / b := rfl

private theorem val_mul_nat (m x : ℕ) : val ((m * x : ℕ) : ℤ) = (m : ℝ) * val (x : ℤ) := by
  unfold val; push_cast; ring

private theorem val_scale_20 (n : ℕ) : val ((n * 1048576 : ℕ) : ℤ) = (n : ℝ) / 2 ^ 20 := by
  unfold val; push_cast; norm_num; ring

private theorem N1_eq_real : (N1 : ℝ) = 2 ^ 40 := by
  have h : ((N1 : ℕ) : ℤ) = one := one_cast.symm
  have hr : ((N1 : ℕ) : ℝ) = (one : ℝ) := by exact_mod_cast h
  rw [hr, one_eq]

private theorem nat_div_N1_le (num den : ℕ) (hd : 0 < den) :
    val ((Nat.div (Nat.mul num N1) den : ℕ) : ℤ) ≤ (num : ℝ) / den := by
  have h := ratFloor40_le (num : ℤ) hd
  have hcast : ((Nat.div (Nat.mul num N1) den : ℕ) : ℤ) = ratFloor40 (num : ℤ) den := by
    simp only [nat_div_eq, nat_mul_eq]
    unfold ratFloor40; rw [Int.natCast_div, Nat.cast_mul, one_cast]
  rw [hcast]; simpa using h

private theorem le_nat_cdiv_N1 (num den : ℕ) (hd : 0 < den) :
    (num : ℝ) / den ≤ val ((cdiv (Nat.mul num N1) den : ℕ) : ℤ) := by
  have h := le_ratCeil40 (num : ℤ) hd
  have hcast : ((cdiv (Nat.mul num N1) den : ℕ) : ℤ) = ratCeil40 (num : ℤ) den := by
    simp only [nat_mul_eq]
    unfold ratCeil40; rw [← cdiv_cast _ hd, Nat.cast_mul, one_cast]
  rw [hcast]; simpa using h

private theorem mkSqEntry_valid (d2 tf : ℕ) :
    let e := mkSqEntry d2 tf
    e.dt = 131072 + d2 * tf ∧ 0 < e.sDn ∧ 0 < e.sUp ∧
    val (e.sDn : ℤ) ≤ Real.sqrt (1 + (d2 * tf : ℝ) / 131072) ∧
    Real.sqrt (1 + (d2 * tf : ℝ) / 131072) ≤ val (e.sUp : ℤ) := by
  dsimp only [mkSqEntry]
  set dt := Nat.add 131072 (Nat.mul d2 tf)
  have hdt : dt = 131072 + d2 * tf := rfl
  have h1t : (1 : ℝ) + (d2 * tf : ℝ) / 131072 = (dt : ℝ) / 131072 := by
    rw [hdt]; push_cast; ring
  have hopDn_pos : 1 ≤ Nat.div (Nat.mul dt N1) 131072 := by
    simp only [nat_div_eq, nat_mul_eq]
    have hge : 131072 ≤ dt := by rw [hdt]; omega
    have hN1 : 1 ≤ N1 := by decide
    have hmul : 131072 * 1 ≤ dt * N1 := by nlinarith
    exact (Nat.le_div_iff_mul_le (by norm_num)).mpr (by linarith)
  have hopUp_pos : 1 ≤ cdiv (Nat.mul dt N1) 131072 := by
    have h1 := hopDn_pos
    simp only [nat_div_eq, nat_mul_eq] at h1
    unfold cdiv
    simp only [nat_div_eq, nat_add_eq, nat_sub_eq, nat_mul_eq]
    exact h1.trans (Nat.div_le_div_right (Nat.le_add_right _ _))
  refine ⟨hdt, nsqrtDn_pos hopDn_pos, nsqrtUp_pos hopUp_pos, ?_, ?_⟩
  · rw [h1t]
    exact (nsqrtDn_le hopDn_pos).trans (Real.sqrt_le_sqrt (nat_div_N1_le dt 131072 (by norm_num)))
  · rw [h1t]
    exact (Real.sqrt_le_sqrt (le_nat_cdiv_N1 dt 131072 (by norm_num))).trans (le_nsqrtUp _)

private theorem atomNegDn_le {negNum den sUp : ℕ} {sq : ℝ}
    (hd : 0 < den) (hsUp : 0 < sUp) (hsq0 : 0 < sq) (hsq : sq ≤ val (sUp : ℤ)) :
    val (atomNegDn negNum den sUp : ℤ) ≤ Real.exp (-((negNum : ℝ) / den)) / sq := by
  unfold atomNegDn
  refine (ndivDn_le _ hsUp).trans ?_
  have he : val (nexpNegDn (cdiv (Nat.mul negNum N1) den) : ℤ) ≤ Real.exp (-((negNum : ℝ) / den)) :=
    (nexpNegDn_le _).trans (Real.exp_le_exp.mpr (neg_le_neg (le_nat_cdiv_N1 negNum den hd)))
  exact div_le_div₀ (Real.exp_pos _).le he hsq0 hsq

private theorem le_atomNegUp {negNum den sDn : ℕ} {sq : ℝ}
    (hd : 0 < den) (hsDn : 0 < sDn) (hsq : val (sDn : ℤ) ≤ sq) :
    Real.exp (-((negNum : ℝ) / den)) / sq ≤ val (atomNegUp negNum den sDn : ℤ) := by
  unfold atomNegUp
  refine le_trans ?_ (le_ndivUp _ hsDn)
  have he : Real.exp (-((negNum : ℝ) / den)) ≤ val (nexpNegUp (Nat.div (Nat.mul negNum N1) den) : ℤ) :=
    (Real.exp_le_exp.mpr (neg_le_neg (nat_div_N1_le negNum den hd))).trans (le_nexpNegUp _)
  exact div_le_div₀ (val_nat_nonneg _) he (val_pos (by exact_mod_cast hsDn)) hsq

private theorem atomDiffDn_le {posP negP den sUp : ℕ} {sq : ℝ}
    (hd : 0 < den) (hsUp : 0 < sUp) (hsq0 : 0 < sq) (hsq : sq ≤ val (sUp : ℤ)) :
    val (atomDiffDn posP negP den sUp : ℤ) ≤
      Real.exp (((posP : ℝ) - negP) / den) / sq := by
  unfold atomDiffDn
  split_ifs with hle
  · have hle' : negP ≤ posP := Nat.ble_eq.mp hle
    refine (ndivDn_le _ hsUp).trans ?_
    have heq : (((posP - negP : ℕ) : ℝ) / den) = ((posP : ℝ) - negP) / den := by
      rw [Nat.cast_sub hle']
    have he : val (nexpPosDn (Nat.div (Nat.mul (Nat.sub posP negP) N1) den) : ℤ) ≤
        Real.exp (((posP : ℝ) - negP) / den) := by
      rw [← heq]
      exact (nexpPosDn_le _).trans (Real.exp_le_exp.mpr (nat_div_N1_le (posP - negP) den hd))
    exact div_le_div₀ (Real.exp_pos _).le he hsq0 hsq
  · have hlt : posP < negP := by
      have : ¬(negP ≤ posP) := by simpa [Nat.ble_eq] using hle
      omega
    refine (ndivDn_le _ hsUp).trans ?_
    have heq : -(((negP - posP : ℕ) : ℝ) / den) = ((posP : ℝ) - negP) / den := by
      rw [Nat.cast_sub hlt.le]; ring
    have he : val (nexpNegDn (cdiv (Nat.mul (Nat.sub negP posP) N1) den) : ℤ) ≤
        Real.exp (((posP : ℝ) - negP) / den) := by
      rw [← heq]
      exact (nexpNegDn_le _).trans (Real.exp_le_exp.mpr (neg_le_neg (le_nat_cdiv_N1 (negP - posP) den hd)))
    exact div_le_div₀ (Real.exp_pos _).le he hsq0 hsq

private theorem le_atomDiffUp {posP negP den sDn : ℕ} {sq : ℝ}
    (hd : 0 < den) (hsDn : 0 < sDn) (hsq : val (sDn : ℤ) ≤ sq) :
    Real.exp (((posP : ℝ) - negP) / den) / sq ≤
      val (atomDiffUp posP negP den sDn : ℤ) := by
  unfold atomDiffUp
  split_ifs with hle
  · have hle' : negP ≤ posP := Nat.ble_eq.mp hle
    refine le_trans ?_ (le_ndivUp _ hsDn)
    have heq : (((posP - negP : ℕ) : ℝ) / den) = ((posP : ℝ) - negP) / den := by
      rw [Nat.cast_sub hle']
    have he : Real.exp (((posP : ℝ) - negP) / den) ≤
        val (nexpPosUp (cdiv (Nat.mul (Nat.sub posP negP) N1) den) : ℤ) := by
      rw [← heq]
      exact (Real.exp_le_exp.mpr (le_nat_cdiv_N1 (posP - negP) den hd)).trans (le_nexpPosUp _)
    exact div_le_div₀ (val_nat_nonneg _) he (val_pos (by exact_mod_cast hsDn)) hsq
  · have hlt : posP < negP := by
      have : ¬(negP ≤ posP) := by simpa [Nat.ble_eq] using hle
      omega
    refine le_trans ?_ (le_ndivUp _ hsDn)
    have heq : -(((negP - posP : ℕ) : ℝ) / den) = ((posP : ℝ) - negP) / den := by
      rw [Nat.cast_sub hlt.le]; ring
    have he : Real.exp (((posP : ℝ) - negP) / den) ≤
        val (nexpNegUp (Nat.div (Nat.mul (Nat.sub negP posP) N1) den) : ℤ) := by
      rw [← heq]
      exact (Real.exp_le_exp.mpr (neg_le_neg (nat_div_N1_le (negP - posP) den hd))).trans (le_nexpNegUp _)
    exact div_le_div₀ (val_nat_nonneg _) he (val_pos (by exact_mod_cast hsDn)) hsq

private noncomputable def cReal (cS : ℕ) : ℝ := ((cS : ℝ) - 16384) / 2 ^ 20

private noncomputable def gBasis (d z0 : ℝ) (tf : ℕ) (z : ℝ) : ℝ :=
  let t : ℝ := d ^ 2 * (tf : ℝ) / 128
  gAtom t (t * z0 + d / 2) (-t * z0 ^ 2 / 2 - 3 * d ^ 2 / 16) z

private theorem gBasis_mean (d32 z0 tf : ℕ) :
    let d : ℝ := (d32 : ℝ) / 32
    let z0r : ℝ := (z0 : ℝ) / 64
    let dzA : ℕ := if Nat.ble d32 z0 then Nat.sub z0 d32 else Nat.sub d32 z0
    let dt : ℕ := 131072 + d32 * d32 * tf
    ∫ z, gBasis d z0r tf z ∂noise =
      Real.exp (-((d32 * d32 * (dt + 2 * tf * (dzA * dzA)) : ℕ) : ℝ) / ((16384 * dt : ℕ) : ℝ)) /
        Real.sqrt (1 + (d32 * d32 * tf : ℝ) / 131072) := by
  intro d z0r dzA dt
  unfold gBasis
  rw [gAtom_mean (by positivity)]
  have ht_eq : d ^ 2 * (tf : ℝ) / 128 = (d32 * d32 * tf : ℝ) / 131072 := by
    unfold d; ring
  have hdz : ((dzA : ℝ)) ^ 2 = ((z0 : ℝ) - d32) ^ 2 := by
    unfold dzA
    simp only [nat_sub_eq]
    split_ifs with h
    · have hle : d32 ≤ z0 := Nat.ble_eq.mp h
      rw [Nat.cast_sub hle]
    · have hlt : z0 < d32 := by
        have hnot : ¬(d32 ≤ z0) := by simpa [Nat.ble_eq] using h
        omega
      rw [Nat.cast_sub hlt.le]; ring
  have hdt_pos : (0 : ℝ) < dt := by unfold dt; positivity
  congr 1
  · congr 1
    rw [ht_eq]
    unfold d z0r dt
    push_cast
    rw [show (dzA : ℝ) * dzA = ((z0 : ℝ) - d32) ^ 2 by rw [← sq, hdz]]
    have h1 : (0 : ℝ) < 131072 + (d32 : ℝ) * d32 * tf := by positivity
    field_simp [h1.ne']
    ring
  · rw [ht_eq]

private theorem gBasis_mul_mean (d32 z0 tf1 tf2 : ℕ) :
    let d : ℝ := (d32 : ℝ) / 32
    let z0r : ℝ := (z0 : ℝ) / 64
    let dzY : ℕ := if Nat.ble (2 * d32) z0 then Nat.sub z0 (2 * d32) else Nat.sub (2 * d32) z0
    let tf : ℕ := tf1 + tf2
    let dt : ℕ := 131072 + d32 * d32 * tf
    ∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z ∂noise =
      Real.exp ((((d32 * d32 * dt : ℕ) : ℝ) - ((d32 * d32 * tf * (dzY * dzY) : ℕ) : ℝ)) /
          ((8192 * dt : ℕ) : ℝ)) /
        Real.sqrt (1 + (d32 * d32 * tf : ℝ) / 131072) := by
  intro d z0r dzY tf dt
  have hmul : (fun z => gBasis d z0r tf1 z * gBasis d z0r tf2 z) =
      gAtom (d ^ 2 * (tf : ℝ) / 128) ((d ^ 2 * (tf : ℝ) / 128) * z0r + d)
            (-(d ^ 2 * (tf : ℝ) / 128) * z0r ^ 2 / 2 - 3 * d ^ 2 / 8) := by
    funext z; unfold gBasis gAtom tf; rw [← Real.exp_add]; congr 1; push_cast; ring
  rw [hmul, gAtom_mean (by positivity)]
  have ht_eq : d ^ 2 * (tf : ℝ) / 128 = (d32 * d32 * tf : ℝ) / 131072 := by unfold d; ring
  have hdz : ((dzY : ℝ)) ^ 2 = ((z0 : ℝ) - 2 * d32) ^ 2 := by
    unfold dzY
    simp only [nat_sub_eq]
    split_ifs with h
    · have hle : 2 * d32 ≤ z0 := Nat.ble_eq.mp h
      rw [Nat.cast_sub hle]; push_cast; ring
    · have hlt : z0 < 2 * d32 := by
        have hnot : ¬(2 * d32 ≤ z0) := by simpa [Nat.ble_eq] using h
        omega
      rw [Nat.cast_sub hlt.le]; push_cast; ring
  congr 1
  · congr 1
    rw [ht_eq]
    unfold d z0r dt
    push_cast
    rw [show (dzY : ℝ) * dzY = ((z0 : ℝ) - 2 * d32) ^ 2 by rw [← sq, hdz]]
    have h1 : (0 : ℝ) < 131072 + (d32 : ℝ) * d32 * tf := by positivity
    field_simp [h1.ne']
    ring
  · rw [ht_eq]

private theorem gBasis_mul_tilt_mean (d32 z0 tf1 tf2 : ℕ) :
    let d : ℝ := (d32 : ℝ) / 32
    let z0r : ℝ := (z0 : ℝ) / 64
    let tf : ℕ := tf1 + tf2
    let dt : ℕ := 131072 + d32 * d32 * tf
    ∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z * (tilt d z)⁻¹ ∂noise =
      Real.exp ((((d32 * d32 * dt : ℕ) : ℝ) - ((d32 * d32 * tf * (z0 * z0) : ℕ) : ℝ)) /
          ((8192 * dt : ℕ) : ℝ)) /
        Real.sqrt (1 + (d32 * d32 * tf : ℝ) / 131072) := by
  intro d z0r tf dt
  have hmul : (fun z => gBasis d z0r tf1 z * gBasis d z0r tf2 z * (tilt d z)⁻¹) =
      gAtom (d ^ 2 * (tf : ℝ) / 128) ((d ^ 2 * (tf : ℝ) / 128) * z0r)
            (-(d ^ 2 * (tf : ℝ) / 128) * z0r ^ 2 / 2 + d ^ 2 / 8) := by
    funext z; unfold gBasis gAtom tilt tf
    rw [← Real.exp_neg, ← Real.exp_add, ← Real.exp_add]; congr 1; push_cast; ring
  rw [hmul, gAtom_mean (by positivity)]
  have ht_eq : d ^ 2 * (tf : ℝ) / 128 = (d32 * d32 * tf : ℝ) / 131072 := by unfold d; ring
  congr 1
  · congr 1
    rw [ht_eq]
    unfold d z0r dt
    push_cast
    have h1 : (0 : ℝ) < 131072 + (d32 : ℝ) * d32 * tf := by positivity
    field_simp [h1.ne']
    ring
  · rw [ht_eq]

private theorem accATerm_step (d32 z0 tf cS : ℕ) (acc : ℕ × ℕ) :
    let d2 := d32 * d32
    let dzA := if Nat.ble d32 z0 then Nat.sub z0 d32 else Nat.sub d32 z0
    let e := mkSqEntry d2 tf
    let res := accATerm d2 dzA tf e cS acc
    val (res.1 : ℤ) - val (res.2 : ℤ) ≤
      (val (acc.1 : ℤ) - val (acc.2 : ℤ)) +
        cReal cS * ∫ z, gBasis ((d32 : ℝ) / 32) ((z0 : ℝ) / 64) tf z ∂noise := by
  intro d2 dzA e res
  have hv := mkSqEntry_valid d2 tf
  dsimp only at hv
  have hmean : ∫ z, gBasis ((d32 : ℝ) / 32) ((z0 : ℝ) / 64) tf z ∂noise =
      Real.exp (-(((d2 * (e.dt + 2 * tf * (dzA * dzA)) : ℕ) : ℝ) / ((16384 * e.dt : ℕ) : ℝ))) /
        Real.sqrt (1 + (d32 * d32 * tf : ℝ) / 131072) := by
    rw [gBasis_mean d32 z0 tf, hv.1, neg_div]
  rw [hmean]
  unfold res accATerm
  dsimp only
  have hdt_pos : 0 < 16384 * e.dt := by rw [hv.1]; positivity
  have hd2_r : (d2 : ℝ) * tf = (d32 : ℝ) * d32 * tf := by unfold d2; push_cast; ring
  have hsq_pos : 0 < Real.sqrt (1 + (d32 * d32 * tf : ℝ) / 131072) := Real.sqrt_pos.mpr (by positivity)
  have hsq_dn : val (e.sDn : ℤ) ≤ Real.sqrt (1 + (d32 * d32 * tf : ℝ) / 131072) := by
    rw [← hd2_r]; exact hv.2.2.2.1
  have hsq_up : Real.sqrt (1 + (d32 * d32 * tf : ℝ) / 131072) ≤ val (e.sUp : ℤ) := by
    rw [← hd2_r]; exact hv.2.2.2.2
  by_cases hc : Nat.ble 16384 cS = true
  · rw [if_pos hc]
    have hge : 16384 ≤ cS := Nat.ble_eq.mp hc
    have hcr : cReal cS = ((cS - 16384 : ℕ) : ℝ) / 2 ^ 20 := by
      unfold cReal; rw [Nat.cast_sub hge]; push_cast; rfl
    set an := atomNegDn (Nat.mul d2 (Nat.add e.dt (Nat.mul (Nat.mul 2 tf) (Nat.mul dzA dzA)))) (Nat.mul 16384 e.dt) e.sUp
    have ha : val (an : ℤ) ≤
        Real.exp (-(((d2 * (e.dt + 2 * tf * (dzA * dzA)) : ℕ) : ℝ) / ((16384 * e.dt : ℕ) : ℝ))) /
          Real.sqrt (1 + (d32 * d32 * tf : ℝ) / 131072) :=
      atomNegDn_le (negNum := d2 * (e.dt + 2 * tf * (dzA * dzA)))
        (den := 16384 * e.dt) (sUp := e.sUp) hdt_pos hv.2.2.1 hsq_pos hsq_up
    have hcoeff : val (((cS - 16384) * 1048576 : ℕ) : ℤ) = cReal cS := by
      rw [hcr]; exact val_scale_20 _
    have hmul : val (nmulDn ((cS - 16384) * 1048576) an : ℤ) ≤ cReal cS * val (an : ℤ) := by
      rw [← hcoeff]; exact nmulDn_le _ _
    have hstep := mul_le_mul_of_nonneg_left (a := cReal cS) ha
      (by rw [hcr]; exact div_nonneg (Nat.cast_nonneg _) (by norm_num))
    change val ((acc.1 + nmulDn ((cS - 16384) * 1048576) an : ℕ) : ℤ) - val (acc.2 : ℤ) ≤ _
    rw [Nat.cast_add acc.1, val_add]
    linarith
  · rw [if_neg hc]
    have hlt : cS < 16384 := by
      have hnot : ¬(16384 ≤ cS) := by simpa [Nat.ble_eq] using hc
      omega
    have hcr : -cReal cS = ((16384 - cS : ℕ) : ℝ) / 2 ^ 20 := by
      unfold cReal; rw [Nat.cast_sub hlt.le]; push_cast; ring
    set an := atomNegUp (Nat.mul d2 (Nat.add e.dt (Nat.mul (Nat.mul 2 tf) (Nat.mul dzA dzA)))) (Nat.mul 16384 e.dt) e.sDn
    have ha : Real.exp (-(((d2 * (e.dt + 2 * tf * (dzA * dzA)) : ℕ) : ℝ) / ((16384 * e.dt : ℕ) : ℝ))) /
          Real.sqrt (1 + (d32 * d32 * tf : ℝ) / 131072) ≤ val (an : ℤ) :=
      le_atomNegUp (negNum := d2 * (e.dt + 2 * tf * (dzA * dzA)))
        (den := 16384 * e.dt) (sDn := e.sDn) hdt_pos hv.2.1 hsq_dn
    have hcoeff : val (((16384 - cS) * 1048576 : ℕ) : ℤ) = -cReal cS := by
      rw [hcr]; exact val_scale_20 _
    have hmul : (-cReal cS) * val (an : ℤ) ≤ val (nmulUp ((16384 - cS) * 1048576) an : ℤ) := by
      rw [← hcoeff]; exact le_nmulUp _ _
    have hstep := mul_le_mul_of_nonneg_left (a := -cReal cS) ha
      (by rw [hcr]; exact div_nonneg (Nat.cast_nonneg _) (by norm_num))
    change val (acc.1 : ℤ) - val ((acc.2 + nmulUp ((16384 - cS) * 1048576) an : ℕ) : ℤ) ≤ _
    rw [Nat.cast_add acc.2, val_add]
    linarith

private theorem accBTerm_step (d32 rk z0 tf1 tf2 mult c1S c2S : ℕ) (acc : ℕ × ℕ) :
    let d2 := d32 * d32
    let d : ℝ := (d32 : ℝ) / 32
    let z0r : ℝ := (z0 : ℝ) / 64
    let dzY := if Nat.ble (2 * d32) z0 then Nat.sub z0 (2 * d32) else Nat.sub (2 * d32) z0
    let e := mkSqEntry d2 (tf1 + tf2)
    let res := accBTerm d2 rk dzY z0 (tf1 + tf2) mult e c1S c2S acc
    (val (acc.1 : ℤ) - val (acc.2 : ℤ)) +
      (mult : ℝ) * (cReal c1S * cReal c2S *
        (((rk : ℝ) / 256) * (∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z * (tilt d z)⁻¹ ∂noise) +
         ∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z ∂noise)) ≤
      val (res.1 : ℤ) - val (res.2 : ℤ) := by
  intro d2 d z0r dzY e res
  have hv := mkSqEntry_valid d2 (tf1 + tf2)
  dsimp only at hv
  set posP := Nat.mul d2 e.dt
  set den := Nat.mul 8192 e.dt
  set negPY := Nat.mul (Nat.mul d2 (tf1 + tf2)) (Nat.mul dzY dzY)
  set negPX := Nat.mul (Nat.mul d2 (tf1 + tf2)) (Nat.mul z0 z0)
  have hmeanY : ∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z ∂noise =
      Real.exp (((posP : ℝ) - (negPY : ℝ)) / (den : ℝ)) /
        Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072) := by
    rw [gBasis_mul_mean d32 z0 tf1 tf2]
    change Real.exp ((((d32 * d32 * (131072 + d32 * d32 * (tf1 + tf2)) : ℕ) : ℝ) -
        ((d32 * d32 * (tf1 + tf2) * (dzY * dzY) : ℕ) : ℝ)) /
        ((8192 * (131072 + d32 * d32 * (tf1 + tf2)) : ℕ) : ℝ)) /
      Real.sqrt (1 + (d32 * d32 * ((tf1 + tf2 : ℕ) : ℝ)) / 131072) = _
    rw [show ((tf1 + tf2 : ℕ) : ℝ) = (tf1 : ℝ) + tf2 by push_cast; rfl]
    have hpos : posP = d32 * d32 * (131072 + d32 * d32 * (tf1 + tf2)) := by
      show d2 * e.dt = _; rw [hv.1]
    have hden : den = 8192 * (131072 + d32 * d32 * (tf1 + tf2)) := by
      show 8192 * e.dt = _; rw [hv.1]
    have hneg : negPY = d32 * d32 * (tf1 + tf2) * (dzY * dzY) := rfl
    rw [hpos, hden, hneg]
  have hmeanX : ∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z * (tilt d z)⁻¹ ∂noise =
      Real.exp (((posP : ℝ) - (negPX : ℝ)) / (den : ℝ)) /
        Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072) := by
    rw [gBasis_mul_tilt_mean d32 z0 tf1 tf2]
    rw [show ((tf1 + tf2 : ℕ) : ℝ) = (tf1 : ℝ) + tf2 by push_cast; rfl]
    have hpos : posP = d32 * d32 * (131072 + d32 * d32 * (tf1 + tf2)) := by
      show d2 * e.dt = _; rw [hv.1]
    have hden : den = 8192 * (131072 + d32 * d32 * (tf1 + tf2)) := by
      show 8192 * e.dt = _; rw [hv.1]
    have hneg : negPX = d32 * d32 * (tf1 + tf2) * (z0 * z0) := rfl
    rw [hpos, hden, hneg]
  rw [hmeanY, hmeanX]
  unfold res accBTerm
  dsimp only
  have hdt_pos : 0 < den := by change 0 < 8192 * e.dt; rw [hv.1]; positivity
  have hd2_r : (d2 : ℝ) * ((tf1 + tf2 : ℕ) : ℝ) = (d32 : ℝ) * d32 * ((tf1 : ℝ) + tf2) := by
    unfold d2; push_cast; ring
  have hsq_pos : 0 < Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072) :=
    Real.sqrt_pos.mpr (by positivity)
  have hsq_dn : val (e.sDn : ℤ) ≤ Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072) := by
    rw [← hd2_r]; exact hv.2.2.2.1
  have hsq_up : Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072) ≤ val (e.sUp : ℤ) := by
    rw [← hd2_r]; exact hv.2.2.2.2
  set s1 := Nat.ble 16384 c1S
  set s2 := Nat.ble 16384 c2S
  set a1 := if s1 then Nat.sub c1S 16384 else Nat.sub 16384 c1S
  set a2 := if s2 then Nat.sub c2S 16384 else Nat.sub 16384 c2S
  have hc1_abs : |cReal c1S| = (a1 : ℝ) / 2 ^ 20 := by
    unfold a1 cReal s1
    simp only [nat_sub_eq]
    split_ifs with h
    · have hge : 16384 ≤ c1S := Nat.ble_eq.mp h
      have hger : (16384 : ℝ) ≤ c1S := by exact_mod_cast hge
      rw [Nat.cast_sub hge, abs_of_nonneg (by linarith)]
      push_cast; rfl
    · have hlt : c1S < 16384 := by
        have hnot : ¬(16384 ≤ c1S) := by simpa [Nat.ble_eq] using h
        omega
      have hltr : (c1S : ℝ) < 16384 := by exact_mod_cast hlt
      rw [Nat.cast_sub hlt.le, abs_of_neg (by linarith)]
      push_cast; ring
  have hc2_abs : |cReal c2S| = (a2 : ℝ) / 2 ^ 20 := by
    unfold a2 cReal s2
    simp only [nat_sub_eq]
    split_ifs with h
    · have hge : 16384 ≤ c2S := Nat.ble_eq.mp h
      have hger : (16384 : ℝ) ≤ c2S := by exact_mod_cast hge
      rw [Nat.cast_sub hge, abs_of_nonneg (by linarith)]
      push_cast; rfl
    · have hlt : c2S < 16384 := by
        have hnot : ¬(16384 ≤ c2S) := by simpa [Nat.ble_eq] using h
        omega
      have hltr : (c2S : ℝ) < 16384 := by exact_mod_cast hlt
      rw [Nat.cast_sub hlt.le, abs_of_neg (by linarith)]
      push_cast; ring
  by_cases hsame : (s1 == s2) = true
  · rw [if_pos hsame]
    have hprod_eq : cReal c1S * cReal c2S = ((a1 * a2 : ℕ) : ℝ) / 2 ^ 40 := by
      have heq : s1 = s2 := by simpa using hsame
      have hnn : 0 ≤ cReal c1S * cReal c2S := by
        cases hs : s1 <;> rw [hs] at heq
        · have h1 : c1S < 16384 := Nat.not_le.mp (by rw [← Nat.ble_eq]; change s1 ≠ true; rw [hs]; decide)
          have h2 : c2S < 16384 := Nat.not_le.mp (by rw [← Nat.ble_eq]; change s2 ≠ true; rw [← heq]; decide)
          unfold cReal
          have h1r : (c1S : ℝ) < 16384 := by exact_mod_cast h1
          have h2r : (c2S : ℝ) < 16384 := by exact_mod_cast h2
          exact mul_nonneg_of_nonpos_of_nonpos (by linarith) (by linarith)
        · have h1 : 16384 ≤ c1S := Nat.ble_eq.mp hs
          have h2 : 16384 ≤ c2S := Nat.ble_eq.mp heq.symm
          unfold cReal
          have h1r : (16384 : ℝ) ≤ c1S := by exact_mod_cast h1
          have h2r : (16384 : ℝ) ≤ c2S := by exact_mod_cast h2
          exact mul_nonneg (by linarith) (by linarith)
      rw [← abs_of_nonneg hnn, abs_mul, hc1_abs, hc2_abs]; push_cast; ring
    have hy := le_atomDiffUp (posP := posP) (negP := negPY) (den := den) (sDn := e.sDn) hdt_pos hv.2.1 hsq_dn
    have hx := le_atomDiffUp (posP := posP) (negP := negPX) (den := den) (sDn := e.sDn) hdt_pos hv.2.1 hsq_dn
    set yUp := atomDiffUp posP negPY den e.sDn
    set xUp := atomDiffUp posP negPX den e.sDn
    have hbUp : ((rk : ℝ) / 256) * val (xUp : ℤ) + val (yUp : ℤ) ≤
        val ((cdiv (rk * xUp) 256 + yUp : ℕ) : ℤ) := by
      rw [Nat.cast_add, val_add]
      refine add_le_add ?_ le_rfl
      have h1 : val ((rk * xUp : ℕ) : ℤ) / 256 ≤ val ((cdiv (rk * xUp) 256 : ℕ) : ℤ) := by
        rw [← cdiv_cast _ (by norm_num)]
        exact le_val_ediv_up _ (by norm_num)
      refine le_trans (le_of_eq ?_) h1
      unfold val; push_cast; ring
    have hB_le : ((rk : ℝ) / 256) *
        (Real.exp (((posP : ℝ) - (negPX : ℝ)) / (den : ℝ)) /
          Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072)) +
        Real.exp (((posP : ℝ) - (negPY : ℝ)) / (den : ℝ)) /
          Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072) ≤
        val ((cdiv (rk * xUp) 256 + yUp : ℕ) : ℤ) :=
      (add_le_add (mul_le_mul_of_nonneg_left hx (by positivity)) hy).trans hbUp
    set bUp := Nat.add (cdiv (Nat.mul rk xUp) 256) yUp
    have hbUp' : ((rk : ℝ) / 256) * val (xUp : ℤ) + val (yUp : ℤ) ≤ val (bUp : ℤ) := hbUp
    have hB_le' : ((rk : ℝ) / 256) *
        (Real.exp (((posP : ℝ) - (negPX : ℝ)) / (den : ℝ)) /
          Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072)) +
        Real.exp (((posP : ℝ) - (negPY : ℝ)) / (den : ℝ)) /
          Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072) ≤ val (bUp : ℤ) := hB_le
    have hprod_val : val ((a1 * a2 : ℕ) : ℤ) = cReal c1S * cReal c2S := by
      rw [hprod_eq]; unfold val; push_cast; rfl
    have hprod_le : cReal c1S * cReal c2S * val (bUp : ℤ) ≤ val (nmulUp (a1 * a2) bUp : ℤ) := by
      rw [← hprod_val]; exact le_nmulUp _ _
    have hmult_val : val ((mult * nmulUp (a1 * a2) bUp : ℕ) : ℤ) =
        (mult : ℝ) * val (nmulUp (a1 * a2) bUp : ℤ) := val_mul_nat mult _
    have hstep1 := mul_le_mul_of_nonneg_left (a := cReal c1S * cReal c2S) hB_le'
      (by rw [hprod_eq]; exact div_nonneg (Nat.cast_nonneg _) (by norm_num))
    have hstep2 := mul_le_mul_of_nonneg_left (hstep1.trans hprod_le) (Nat.cast_nonneg mult)
    change _ ≤ val ((acc.1 + mult * nmulUp (a1 * a2) bUp : ℕ) : ℤ) - val (acc.2 : ℤ)
    rw [Nat.cast_add acc.1, val_add, hmult_val]
    linarith
  · rw [if_neg hsame]
    have hprod_eq : -(cReal c1S * cReal c2S) = ((a1 * a2 : ℕ) : ℝ) / 2 ^ 40 := by
      have hne : s1 ≠ s2 := by simpa using hsame
      have hnp : cReal c1S * cReal c2S ≤ 0 := by
        cases hs1 : s1 <;> cases hs2 : s2 <;> simp [hs1, hs2] at hne
        · have h1 : c1S < 16384 := Nat.not_le.mp (by rw [← Nat.ble_eq]; change s1 ≠ true; rw [hs1]; decide)
          have h2 : 16384 ≤ c2S := Nat.ble_eq.mp hs2
          unfold cReal
          have h1r : (c1S : ℝ) < 16384 := by exact_mod_cast h1
          have h2r : (16384 : ℝ) ≤ c2S := by exact_mod_cast h2
          exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
        · have h1 : 16384 ≤ c1S := Nat.ble_eq.mp hs1
          have h2 : c2S < 16384 := Nat.not_le.mp (by rw [← Nat.ble_eq]; change s2 ≠ true; rw [hs2]; decide)
          unfold cReal
          have h1r : (16384 : ℝ) ≤ c1S := by exact_mod_cast h1
          have h2r : (c2S : ℝ) < 16384 := by exact_mod_cast h2
          exact mul_nonpos_of_nonneg_of_nonpos (by linarith) (by linarith)
      rw [← abs_of_nonpos hnp, abs_mul, hc1_abs, hc2_abs]; push_cast; ring
    have hy := atomDiffDn_le (posP := posP) (negP := negPY) (den := den) (sUp := e.sUp) hdt_pos hv.2.2.1 hsq_pos hsq_up
    have hx := atomDiffDn_le (posP := posP) (negP := negPX) (den := den) (sUp := e.sUp) hdt_pos hv.2.2.1 hsq_pos hsq_up
    set yDn := atomDiffDn posP negPY den e.sUp
    set xDn := atomDiffDn posP negPX den e.sUp
    have hbDn : val ((rk * xDn / 256 + yDn : ℕ) : ℤ) ≤
        ((rk : ℝ) / 256) * val (xDn : ℤ) + val (yDn : ℤ) := by
      rw [Nat.cast_add, val_add]
      refine add_le_add ?_ le_rfl
      have h1 : val ((rk * xDn / 256 : ℕ) : ℤ) ≤ val ((rk * xDn : ℕ) : ℤ) / 256 := by
        rw [Int.natCast_div]; exact val_ediv_le _ (by norm_num)
      refine h1.trans (le_of_eq ?_)
      unfold val; push_cast; ring
    have hB_ge : val ((rk * xDn / 256 + yDn : ℕ) : ℤ) ≤
        ((rk : ℝ) / 256) *
        (Real.exp (((posP : ℝ) - (negPX : ℝ)) / (den : ℝ)) /
          Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072)) +
        Real.exp (((posP : ℝ) - (negPY : ℝ)) / (den : ℝ)) /
          Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072) :=
      hbDn.trans (add_le_add (mul_le_mul_of_nonneg_left hx (by positivity)) hy)
    set bDn := Nat.add (Nat.div (Nat.mul rk xDn) 256) yDn
    have hB_ge' : val (bDn : ℤ) ≤
        ((rk : ℝ) / 256) *
        (Real.exp (((posP : ℝ) - (negPX : ℝ)) / (den : ℝ)) /
          Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072)) +
        Real.exp (((posP : ℝ) - (negPY : ℝ)) / (den : ℝ)) /
          Real.sqrt (1 + (d32 * d32 * ((tf1 : ℝ) + tf2)) / 131072) := hB_ge
    have hprod_val : val ((a1 * a2 : ℕ) : ℤ) = -(cReal c1S * cReal c2S) := by
      rw [hprod_eq]; unfold val; push_cast; rfl
    have hprod_ge : val (nmulDn (a1 * a2) bDn : ℤ) ≤ (-(cReal c1S * cReal c2S)) * val (bDn : ℤ) := by
      rw [← hprod_val]; exact nmulDn_le _ _
    have hmult_val : val ((mult * nmulDn (a1 * a2) bDn : ℕ) : ℤ) =
        (mult : ℝ) * val (nmulDn (a1 * a2) bDn : ℤ) := val_mul_nat mult _
    have hstep1 := mul_le_mul_of_nonneg_left (a := -(cReal c1S * cReal c2S)) hB_ge'
      (by rw [hprod_eq]; exact div_nonneg (Nat.cast_nonneg _) (by norm_num))
    have hstep2 := mul_le_mul_of_nonneg_left (hprod_ge.trans hstep1) (Nat.cast_nonneg mult)
    change _ ≤ val (acc.1 : ℤ) - val ((acc.2 + mult * nmulDn (a1 * a2) bDn : ℕ) : ℤ)
    rw [Nat.cast_add acc.2, val_add, hmult_val]
    linarith

set_option maxHeartbeats 800000 in
theorem kGaussPointFast_sound (d32 rk word : ℕ) :
    val (kGaussPointFast d32 rk (mkSqTable d32) word : ℤ) ≤
      cross ((d32 : ℝ) / 32) ((rk : ℝ) / 256) 1 := by
  unfold kGaussPointFast
  dsimp only [mkSqTable]
  set z0 := Nat.mod word 1024
  set r0 := Nat.shiftRight word 10
  set c0 := Nat.mod r0 4194304
  set r1 := Nat.shiftRight r0 22
  set c1 := Nat.mod r1 4194304
  set r2 := Nat.shiftRight r1 22
  set c2 := Nat.mod r2 4194304
  set r3 := Nat.shiftRight r2 22
  set c3 := Nat.mod r3 4194304
  set c4 := Nat.shiftRight r3 22
  set d2 := Nat.mul d32 d32
  set dzA := if Nat.ble d32 z0 then Nat.sub z0 d32 else Nat.sub d32 z0
  set dzY := if Nat.ble (Nat.mul 2 d32) z0 then Nat.sub z0 (Nat.mul 2 d32) else Nat.sub (Nat.mul 2 d32) z0
  set accA1 := accATerm d2 dzA 1 (mkSqEntry d2 1) c0 (0, 0)
  set accA2 := accATerm d2 dzA 4 (mkSqEntry d2 4) c1 accA1
  set accA3 := accATerm d2 dzA 12 (mkSqEntry d2 12) c2 accA2
  set accA4 := accATerm d2 dzA 32 (mkSqEntry d2 32) c3 accA3
  set accA5 := accATerm d2 dzA 80 (mkSqEntry d2 80) c4 accA4
  set accB1 := accBTerm d2 rk dzY z0 2 1 (mkSqEntry d2 2) c0 c0 (0, 0)
  set accB2 := accBTerm d2 rk dzY z0 5 2 (mkSqEntry d2 5) c0 c1 accB1
  set accB3 := accBTerm d2 rk dzY z0 13 2 (mkSqEntry d2 13) c0 c2 accB2
  set accB4 := accBTerm d2 rk dzY z0 33 2 (mkSqEntry d2 33) c0 c3 accB3
  set accB5 := accBTerm d2 rk dzY z0 81 2 (mkSqEntry d2 81) c0 c4 accB4
  set accB6 := accBTerm d2 rk dzY z0 8 1 (mkSqEntry d2 8) c1 c1 accB5
  set accB7 := accBTerm d2 rk dzY z0 16 2 (mkSqEntry d2 16) c1 c2 accB6
  set accB8 := accBTerm d2 rk dzY z0 36 2 (mkSqEntry d2 36) c1 c3 accB7
  set accB9 := accBTerm d2 rk dzY z0 84 2 (mkSqEntry d2 84) c1 c4 accB8
  set accB10 := accBTerm d2 rk dzY z0 24 1 (mkSqEntry d2 24) c2 c2 accB9
  set accB11 := accBTerm d2 rk dzY z0 44 2 (mkSqEntry d2 44) c2 c3 accB10
  set accB12 := accBTerm d2 rk dzY z0 92 2 (mkSqEntry d2 92) c2 c4 accB11
  set accB13 := accBTerm d2 rk dzY z0 64 1 (mkSqEntry d2 64) c3 c3 accB12
  set accB14 := accBTerm d2 rk dzY z0 112 2 (mkSqEntry d2 112) c3 c4 accB13
  set accB15 := accBTerm d2 rk dzY z0 160 1 (mkSqEntry d2 160) c4 c4 accB14
  set lhs := Nat.add (Nat.mul 2 accA5.1) accB15.2
  set rhs := Nat.add (Nat.mul 2 accA5.2) accB15.1
  by_cases hle : Nat.ble lhs rhs = true
  · rw [if_pos hle]
    simp only [Nat.cast_zero, val, Int.cast_zero, zero_div]
    exact cross_nonneg _ _ _ (by positivity) zero_le_one
  · rw [if_neg hle]
    simp only [nat_mul_eq, nat_sub_eq, nat_div_eq]
    have hlt : rhs < lhs := by
      have hnot : ¬(lhs ≤ rhs) := by simpa [Nat.ble_eq] using hle
      omega
    set d : ℝ := (d32 : ℝ) / 32
    set w : ℝ := (rk : ℝ) / 256
    set z0r : ℝ := (z0 : ℝ) / 64
    let f0 := gBasis d z0r 1
    let f1 := gBasis d z0r 4
    let f2 := gBasis d z0r 12
    let f3 := gBasis d z0r 32
    let f4 := gBasis d z0r 80
    let G : ℝ → ℝ := fun z =>
      cReal c0 * f0 z + cReal c1 * f1 z + cReal c2 * f2 z + cReal c3 * f3 z + cReal c4 * f4 z
    have hif : ∀ tf : ℕ, Integrable (gBasis d z0r tf) noise := fun tf =>
      integrable_gAtom (by positivity) _ _
    have hifm : ∀ tf1 tf2 : ℕ, Integrable (fun z => gBasis d z0r tf1 z * gBasis d z0r tf2 z) noise := by
      intro tf1 tf2
      have h : (fun z => gBasis d z0r tf1 z * gBasis d z0r tf2 z) =
          gAtom (d ^ 2 * ((tf1 + tf2 : ℕ) : ℝ) / 128)
                ((d ^ 2 * ((tf1 + tf2 : ℕ) : ℝ) / 128) * z0r + d)
                (-(d ^ 2 * ((tf1 + tf2 : ℕ) : ℝ) / 128) * z0r ^ 2 / 2 - 3 * d ^ 2 / 8) := by
        funext z; unfold gBasis gAtom; rw [← Real.exp_add]; congr 1; push_cast; ring
      rw [h]; exact integrable_gAtom (by positivity) _ _
    have hift : ∀ tf1 tf2 : ℕ,
        Integrable (fun z => gBasis d z0r tf1 z * gBasis d z0r tf2 z * (tilt d z)⁻¹) noise := by
      intro tf1 tf2
      have h : (fun z => gBasis d z0r tf1 z * gBasis d z0r tf2 z * (tilt d z)⁻¹) =
          gAtom (d ^ 2 * ((tf1 + tf2 : ℕ) : ℝ) / 128)
                ((d ^ 2 * ((tf1 + tf2 : ℕ) : ℝ) / 128) * z0r)
                (-(d ^ 2 * ((tf1 + tf2 : ℕ) : ℝ) / 128) * z0r ^ 2 / 2 + d ^ 2 / 8) := by
        funext z; unfold gBasis gAtom tilt
        rw [← Real.exp_neg, ← Real.exp_add, ← Real.exp_add]; congr 1; push_cast; ring
      rw [h]; exact integrable_gAtom (by positivity) _ _
    let tfs : Fin 5 → ℕ := ![1, 4, 12, 32, 80]
    let cs : Fin 5 → ℝ := ![cReal c0, cReal c1, cReal c2, cReal c3, cReal c4]
    have hG_eq : ∀ z, G z = ∑ j : Fin 5, cs j * gBasis d z0r (tfs j) z := by
      intro z; simp [G, Fin.sum_univ_five, cs, tfs, f0, f1, f2, f3, f4]
    have iG : Integrable G noise := by
      rw [show G = fun z => ∑ j : Fin 5, cs j * gBasis d z0r (tfs j) z from funext hG_eq]
      exact integrable_finset_sum _ fun j _ => (hif (tfs j)).const_mul _
    have iY : Integrable (fun z => G z ^ 2) noise := by
      have h : (fun z => G z ^ 2) = fun z => ∑ j : Fin 5, ∑ k : Fin 5,
          (cs j * cs k) * (gBasis d z0r (tfs j) z * gBasis d z0r (tfs k) z) := by
        funext z; rw [hG_eq, sq, Finset.sum_mul]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun k _ => by ring
      rw [h]
      exact integrable_finset_sum _ fun j _ => integrable_finset_sum _ fun k _ =>
        (hifm (tfs j) (tfs k)).const_mul _
    have iX : Integrable (fun z => G z ^ 2 * (tilt d z)⁻¹) noise := by
      have h : (fun z => G z ^ 2 * (tilt d z)⁻¹) = fun z => ∑ j : Fin 5, ∑ k : Fin 5,
          (cs j * cs k) * (gBasis d z0r (tfs j) z * gBasis d z0r (tfs k) z * (tilt d z)⁻¹) := by
        funext z; rw [hG_eq, sq, Finset.sum_mul, Finset.sum_mul]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [Finset.mul_sum, Finset.sum_mul]; refine Finset.sum_congr rfl fun k _ => by ring
      rw [h]
      exact integrable_finset_sum _ fun j _ => integrable_finset_sum _ fun k _ =>
        (hift (tfs j) (tfs k)).const_mul _
    have hbt := binary_test_one d w (by positivity) G (fun z => G z ^ 2 * (tilt d z)⁻¹)
      (fun z => G z ^ 2) iG iX iY
      (fun z => by rw [mul_assoc, inv_mul_cancel₀ (tilt_pos d z).ne', mul_one])
      (fun _ => rfl)
    have hIntG : ∫ z, G z ∂noise =
        cReal c0 * (∫ z, f0 z ∂noise) + cReal c1 * (∫ z, f1 z ∂noise) +
        cReal c2 * (∫ z, f2 z ∂noise) + cReal c3 * (∫ z, f3 z ∂noise) +
        cReal c4 * (∫ z, f4 z ∂noise) := by
      have h1 : (fun z => G z) = fun z => ∑ j : Fin 5, cs j * gBasis d z0r (tfs j) z :=
        funext hG_eq
      rw [h1, integral_finset_sum _ fun j _ => (hif (tfs j)).const_mul _]
      simp only [integral_const_mul, Fin.sum_univ_five, Fin.isValue, cs, tfs, f0, f1, f2, f3, f4,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    have hIntB : w * (∫ z, G z ^ 2 * (tilt d z)⁻¹ ∂noise) + ∫ z, G z ^ 2 ∂noise =
        ∑ j : Fin 5, ∑ k : Fin 5, (cs j * cs k) *
          (w * (∫ z, gBasis d z0r (tfs j) z * gBasis d z0r (tfs k) z * (tilt d z)⁻¹ ∂noise) +
           ∫ z, gBasis d z0r (tfs j) z * gBasis d z0r (tfs k) z ∂noise) := by
      have h1 : (fun z => G z ^ 2 * (tilt d z)⁻¹) = fun z => ∑ j : Fin 5, ∑ k : Fin 5,
          (cs j * cs k) * (gBasis d z0r (tfs j) z * gBasis d z0r (tfs k) z * (tilt d z)⁻¹) := by
        funext z; rw [hG_eq, sq, Finset.sum_mul, Finset.sum_mul]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [Finset.mul_sum, Finset.sum_mul]; refine Finset.sum_congr rfl fun k _ => by ring
      have h2 : (fun z => G z ^ 2) = fun z => ∑ j : Fin 5, ∑ k : Fin 5,
          (cs j * cs k) * (gBasis d z0r (tfs j) z * gBasis d z0r (tfs k) z) := by
        funext z; rw [hG_eq, sq, Finset.sum_mul]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun k _ => by ring
      rw [h1, h2,
          integral_finset_sum _ fun j _ => integrable_finset_sum _ fun k _ => (hift _ _).const_mul _,
          integral_finset_sum _ fun j _ => integrable_finset_sum _ fun k _ => (hifm _ _).const_mul _,
          Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [integral_finset_sum _ fun k _ => (hift _ _).const_mul _,
          integral_finset_sum _ fun k _ => (hifm _ _).const_mul _,
          Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [integral_const_mul, integral_const_mul]; ring
    have hA_bound : val (accA5.1 : ℤ) - val (accA5.2 : ℤ) ≤ ∫ z, G z ∂noise := by
      have s1 : val (accA1.1 : ℤ) - val (accA1.2 : ℤ) ≤
          (val ((0 : ℕ) : ℤ) - val ((0 : ℕ) : ℤ)) + cReal c0 * ∫ z, f0 z ∂noise := accATerm_step d32 z0 1 c0 (0, 0)
      have s2 : val (accA2.1 : ℤ) - val (accA2.2 : ℤ) ≤
          (val (accA1.1 : ℤ) - val (accA1.2 : ℤ)) + cReal c1 * ∫ z, f1 z ∂noise := accATerm_step d32 z0 4 c1 accA1
      have s3 : val (accA3.1 : ℤ) - val (accA3.2 : ℤ) ≤
          (val (accA2.1 : ℤ) - val (accA2.2 : ℤ)) + cReal c2 * ∫ z, f2 z ∂noise := accATerm_step d32 z0 12 c2 accA2
      have s4 : val (accA4.1 : ℤ) - val (accA4.2 : ℤ) ≤
          (val (accA3.1 : ℤ) - val (accA3.2 : ℤ)) + cReal c3 * ∫ z, f3 z ∂noise := accATerm_step d32 z0 32 c3 accA3
      have s5 : val (accA5.1 : ℤ) - val (accA5.2 : ℤ) ≤
          (val (accA4.1 : ℤ) - val (accA4.2 : ℤ)) + cReal c4 * ∫ z, f4 z ∂noise := accATerm_step d32 z0 80 c4 accA4
      simp only [sub_self, zero_add] at s1
      rw [hIntG]
      linarith only [s1, s2, s3, s4, s5]
    -- Symmetry of B(j, k) = B(k, j):
    have hBsym : ∀ tf1 tf2 : ℕ,
        (w * (∫ z, gBasis d z0r tf2 z * gBasis d z0r tf1 z * (tilt d z)⁻¹ ∂noise) +
         ∫ z, gBasis d z0r tf2 z * gBasis d z0r tf1 z ∂noise) =
        (w * (∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z * (tilt d z)⁻¹ ∂noise) +
         ∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z ∂noise) := by
      intro tf1 tf2
      have e1 : (fun z => gBasis d z0r tf2 z * gBasis d z0r tf1 z * (tilt d z)⁻¹) =
          fun z => gBasis d z0r tf1 z * gBasis d z0r tf2 z * (tilt d z)⁻¹ := by funext z; ring
      have e2 : (fun z => gBasis d z0r tf2 z * gBasis d z0r tf1 z) =
          fun z => gBasis d z0r tf1 z * gBasis d z0r tf2 z := by funext z; ring
      rw [e1, e2]
    have hB_bound : w * (∫ z, G z ^ 2 * (tilt d z)⁻¹ ∂noise) + ∫ z, G z ^ 2 ∂noise ≤
        val (accB15.1 : ℤ) - val (accB15.2 : ℤ) := by
      let B : ℕ → ℕ → ℝ := fun tf1 tf2 =>
        w * (∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z * (tilt d z)⁻¹ ∂noise) +
        ∫ z, gBasis d z0r tf1 z * gBasis d z0r tf2 z ∂noise
      have b1 : (val ((0 : ℕ) : ℤ) - val ((0 : ℕ) : ℤ)) + ((1 : ℕ) : ℝ) * (cReal c0 * cReal c0 * B 1 1) ≤ val (accB1.1 : ℤ) - val (accB1.2 : ℤ) := accBTerm_step d32 rk z0 1 1 1 c0 c0 (0, 0)
      have b2 : (val (accB1.1 : ℤ) - val (accB1.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c0 * cReal c1 * B 1 4) ≤ val (accB2.1 : ℤ) - val (accB2.2 : ℤ) := accBTerm_step d32 rk z0 1 4 2 c0 c1 accB1
      have b3 : (val (accB2.1 : ℤ) - val (accB2.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c0 * cReal c2 * B 1 12) ≤ val (accB3.1 : ℤ) - val (accB3.2 : ℤ) := accBTerm_step d32 rk z0 1 12 2 c0 c2 accB2
      have b4 : (val (accB3.1 : ℤ) - val (accB3.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c0 * cReal c3 * B 1 32) ≤ val (accB4.1 : ℤ) - val (accB4.2 : ℤ) := accBTerm_step d32 rk z0 1 32 2 c0 c3 accB3
      have b5 : (val (accB4.1 : ℤ) - val (accB4.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c0 * cReal c4 * B 1 80) ≤ val (accB5.1 : ℤ) - val (accB5.2 : ℤ) := accBTerm_step d32 rk z0 1 80 2 c0 c4 accB4
      have b6 : (val (accB5.1 : ℤ) - val (accB5.2 : ℤ)) + ((1 : ℕ) : ℝ) * (cReal c1 * cReal c1 * B 4 4) ≤ val (accB6.1 : ℤ) - val (accB6.2 : ℤ) := accBTerm_step d32 rk z0 4 4 1 c1 c1 accB5
      have b7 : (val (accB6.1 : ℤ) - val (accB6.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c1 * cReal c2 * B 4 12) ≤ val (accB7.1 : ℤ) - val (accB7.2 : ℤ) := accBTerm_step d32 rk z0 4 12 2 c1 c2 accB6
      have b8 : (val (accB7.1 : ℤ) - val (accB7.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c1 * cReal c3 * B 4 32) ≤ val (accB8.1 : ℤ) - val (accB8.2 : ℤ) := accBTerm_step d32 rk z0 4 32 2 c1 c3 accB7
      have b9 : (val (accB8.1 : ℤ) - val (accB8.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c1 * cReal c4 * B 4 80) ≤ val (accB9.1 : ℤ) - val (accB9.2 : ℤ) := accBTerm_step d32 rk z0 4 80 2 c1 c4 accB8
      have b10 : (val (accB9.1 : ℤ) - val (accB9.2 : ℤ)) + ((1 : ℕ) : ℝ) * (cReal c2 * cReal c2 * B 12 12) ≤ val (accB10.1 : ℤ) - val (accB10.2 : ℤ) := accBTerm_step d32 rk z0 12 12 1 c2 c2 accB9
      have b11 : (val (accB10.1 : ℤ) - val (accB10.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c2 * cReal c3 * B 12 32) ≤ val (accB11.1 : ℤ) - val (accB11.2 : ℤ) := accBTerm_step d32 rk z0 12 32 2 c2 c3 accB10
      have b12 : (val (accB11.1 : ℤ) - val (accB11.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c2 * cReal c4 * B 12 80) ≤ val (accB12.1 : ℤ) - val (accB12.2 : ℤ) := accBTerm_step d32 rk z0 12 80 2 c2 c4 accB11
      have b13 : (val (accB12.1 : ℤ) - val (accB12.2 : ℤ)) + ((1 : ℕ) : ℝ) * (cReal c3 * cReal c3 * B 32 32) ≤ val (accB13.1 : ℤ) - val (accB13.2 : ℤ) := accBTerm_step d32 rk z0 32 32 1 c3 c3 accB12
      have b14 : (val (accB13.1 : ℤ) - val (accB13.2 : ℤ)) + ((2 : ℕ) : ℝ) * (cReal c3 * cReal c4 * B 32 80) ≤ val (accB14.1 : ℤ) - val (accB14.2 : ℤ) := accBTerm_step d32 rk z0 32 80 2 c3 c4 accB13
      have b15 : (val (accB14.1 : ℤ) - val (accB14.2 : ℤ)) + ((1 : ℕ) : ℝ) * (cReal c4 * cReal c4 * B 80 80) ≤ val (accB15.1 : ℤ) - val (accB15.2 : ℤ) := accBTerm_step d32 rk z0 80 80 1 c4 c4 accB14
      simp only [sub_self, zero_add, Nat.cast_one, Nat.cast_ofNat] at b1 b2 b3 b4 b5 b6 b7 b8 b9 b10 b11 b12 b13 b14 b15
      rw [hIntB]
      change ∑ j : Fin 5, ∑ k : Fin 5, cs j * cs k * B (tfs j) (tfs k) ≤ _
      simp only [Fin.sum_univ_five, Fin.isValue, cs, tfs,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
      have hBsym' : ∀ a b, B b a = B a b := hBsym
      rw [hBsym' 1 4, hBsym' 1 12, hBsym' 1 32, hBsym' 1 80,
          hBsym' 4 12, hBsym' 4 32, hBsym' 4 80, hBsym' 12 32, hBsym' 12 80, hBsym' 32 80]
      have hcomm : ∀ x y z : ℝ, y * x * z = x * y * z := fun x y z => by ring
      simp only [hcomm (cReal c0) (cReal c1), hcomm (cReal c0) (cReal c2),
        hcomm (cReal c0) (cReal c3), hcomm (cReal c0) (cReal c4),
        hcomm (cReal c1) (cReal c2), hcomm (cReal c1) (cReal c3),
        hcomm (cReal c1) (cReal c4), hcomm (cReal c2) (cReal c3),
        hcomm (cReal c2) (cReal c4), hcomm (cReal c3) (cReal c4)]
      linarith only [b1, b2, b3, b4, b5, b6, b7, b8, b9, b10, b11, b12, b13, b14, b15]
    have hinner : val ((lhs - rhs : ℕ) : ℤ) ≤
        2 * (∫ z, G z ∂noise) - (w * (∫ z, G z ^ 2 * (tilt d z)⁻¹ ∂noise) + ∫ z, G z ^ 2 ∂noise) := by
      have heq : val ((lhs - rhs : ℕ) : ℤ) =
          2 * (val (accA5.1 : ℤ) - val (accA5.2 : ℤ)) - (val (accB15.1 : ℤ) - val (accB15.2 : ℤ)) := by
        unfold val
        rw [Int.cast_natCast, Nat.cast_sub hlt.le]
        unfold lhs rhs
        simp only [nat_add_eq, nat_mul_eq]
        push_cast; ring
      linarith only [heq, hA_bound, hB_bound]
    have hdiv : val (((lhs - rhs) * d2 * rk / 262144 : ℕ) : ℤ) ≤
        val ((lhs - rhs : ℕ) : ℤ) * (d ^ 2 * w) := by
      have h1 : val (((lhs - rhs) * d2 * rk / 262144 : ℕ) : ℤ) ≤
          val (((lhs - rhs) * d2 * rk : ℕ) : ℤ) / 262144 := by
        rw [Int.natCast_div]; exact val_ediv_le _ (by norm_num)
      refine h1.trans (le_of_eq ?_)
      unfold val d2 d w
      simp only [nat_mul_eq]
      push_cast; ring
    have hmul := mul_le_mul_of_nonneg_right hinner (show 0 ≤ d ^ 2 * w by positivity)
    linarith only [hdiv, hmul, hbt]

theorem checkKnotRow_sound {dOff : ℕ} {words : List ℕ}
    (hok : checkKnotRow dOff words = true) :
    ∀ ki : ℕ, 1 ≤ ki → ki < 45 →
      (knotRateAt dOff ki : ℝ) / 2 ^ 25 ≤
        cross (((dOff + 121 : ℕ) : ℝ) / 32) ((ratioKnotNat ki : ℝ) / 256) 1 := by
  unfold checkKnotRow at hok
  simp only [Bool.and_eq_true, Nat.beq_eq] at hok
  rcases hok with ⟨hlen, haux⟩
  suffices ∀ (k0 : ℕ) (ws : List ℕ),
      checkKnotRowAux dOff (dOff + 121) (mkSqTable (dOff + 121)) k0 ws = true →
      ∀ ki, k0 ≤ ki → ki < k0 + ws.length →
        (knotRateAt dOff ki : ℝ) / 2 ^ 25 ≤
          cross (((dOff + 121 : ℕ) : ℝ) / 32) ((ratioKnotNat ki : ℝ) / 256) 1 by
    intro ki hki1 hki45
    exact this 1 words haux ki hki1 (by omega)
  intro k0 ws
  induction ws generalizing k0 with
  | nil => intro _ ki h1 h2; simp at h2; omega
  | cons w rest ih =>
    intro h ki h1 h2
    simp only [checkKnotRowAux, Bool.and_eq_true, Nat.ble_eq] at h
    rcases eq_or_lt_of_le h1 with rfl | hlt
    · have hle : knotRateAt dOff k0 ≤ Nat.shiftRight (kGaussPointFast (dOff + 121) (ratioKnotNat k0) (mkSqTable (dOff + 121)) w) 15 := h.1
      have hsh : Nat.shiftRight (kGaussPointFast (dOff + 121) (ratioKnotNat k0) (mkSqTable (dOff + 121)) w) 15 * 2 ^ 15 ≤
          kGaussPointFast (dOff + 121) (ratioKnotNat k0) (mkSqTable (dOff + 121)) w := by
        change ((kGaussPointFast (dOff + 121) (ratioKnotNat k0) (mkSqTable (dOff + 121)) w) >>> 15) * 2 ^ 15 ≤ _
        rw [Nat.shiftRight_eq_div_pow]
        exact Nat.div_mul_le_self _ _
      have hle2 : knotRateAt dOff k0 * 2 ^ 15 ≤
          kGaussPointFast (dOff + 121) (ratioKnotNat k0) (mkSqTable (dOff + 121)) w :=
        (Nat.mul_le_mul_right _ hle).trans hsh
      have hle2r : (knotRateAt dOff k0 : ℝ) / 2 ^ 25 ≤
          val (kGaussPointFast (dOff + 121) (ratioKnotNat k0) (mkSqTable (dOff + 121)) w : ℤ) := by
        unfold val
        have hcast : ((knotRateAt dOff k0 : ℝ) * 2 ^ 15) ≤
            (kGaussPointFast (dOff + 121) (ratioKnotNat k0) (mkSqTable (dOff + 121)) w : ℝ) := by
          exact_mod_cast hle2
        rw [Int.cast_natCast]
        have : (knotRateAt dOff k0 : ℝ) / 2 ^ 25 = (knotRateAt dOff k0 : ℝ) * 2 ^ 15 / 2 ^ 40 := by ring
        rw [this]
        exact div_le_div_of_nonneg_right hcast (by positivity)
      exact hle2r.trans (kGaussPointFast_sound (dOff + 121) (ratioKnotNat k0) w)
    · exact ih (k0 + 1) h.2 ki (by omega) (by simp at h2; omega)

def checkRangeAux (lo : ℕ) : List (List ℕ) → Bool
  | [] => true
  | ws :: rest => checkKnotRow lo ws && checkRangeAux (Nat.add lo 1) rest

theorem checkRangeAux_sound {lo : ℕ} {rows : List (List ℕ)}
    (hok : checkRangeAux lo rows = true) :
    ∀ dOff, lo ≤ dOff → dOff < lo + rows.length →
      ∀ ki, 1 ≤ ki → ki < 45 →
        (knotRateAt dOff ki : ℝ) / 2 ^ 25 ≤
          cross (((dOff + 121 : ℕ) : ℝ) / 32) ((ratioKnotNat ki : ℝ) / 256) 1 := by
  induction rows generalizing lo with
  | nil => intro dOff h1 h2; simp at h2; omega
  | cons ws rest ih =>
    simp only [checkRangeAux, Bool.and_eq_true, nat_add_eq] at hok
    intro dOff h1 h2 ki hk1 hk45
    rcases eq_or_lt_of_le h1 with rfl | hlt
    · exact checkKnotRow_sound hok.1 ki hk1 hk45
    · exact ih hok.2 dOff (by omega) (by simp at h2; omega) ki hk1 hk45

/-! ### Section 3: Exact `debitAt` checker and `debitAt_sound` -/

def checkDebitOne (dOff : ℕ) : Bool :=
  let d32 := Nat.add dOff 121
  let d1 := Nat.add d32 2
  let eUp := nexpNegUp (Nat.div (Nat.mul (Nat.mul d32 d32) N1) 8192)
  let aRaw : ℤ := 33554432 - 20480 * (d32 : ℤ) * d32 + (d1 : ℤ) * d1 * d1 * d1
  let aNum : ℕ := if 0 ≤ aRaw then aRaw.toNat else 0
  let pNum : ℕ := Nat.add (Nat.add (Nat.mul aNum (Nat.mul d32 d32))
      (Nat.mul (Nat.mul (Nat.mul 8192 d32) d1) (Nat.sub (Nat.mul d1 d1) 8192)))
      (Nat.mul 33554432 (Nat.mul d1 d1))
  let pDen : ℕ := Nat.mul 262144 (Nat.mul (Nat.mul d32 d32) d32)
  Nat.ble (Nat.mul eUp pNum) (Nat.mul (Nat.mul (Nat.mul (debitAt dOff) 5) pDen) 67108864)

def binCheckDebitAll : Bool :=
  (List.range 231).all checkDebitOne

theorem binCheckDebitAll_true : binCheckDebitAll = true := by decide +kernel

theorem debitAt_sound (dOff : ℕ) (hd : dOff < 231) :
    Kbox (((dOff + 121 : ℕ) : ℝ) / 32) (((dOff + 123 : ℕ) : ℝ) / 32) / 4096 ≤
      (debitAt dOff : ℝ) / 2 ^ 25 := by
  have hok := List.all_eq_true.mp binCheckDebitAll_true dOff (List.mem_range.mpr hd)
  set d32 := dOff + 121
  set d1 := d32 + 2
  have hd32_ge : 121 ≤ d32 := by omega
  have hd1_sq : 8192 ≤ d1 * d1 := by nlinarith [hd32_ge, show d1 = d32 + 2 from rfl]
  set eUp := nexpNegUp (Nat.div (Nat.mul (Nat.mul d32 d32) N1) 8192)
  set aRaw : ℤ := 33554432 - 20480 * (d32 : ℤ) * d32 + (d1 : ℤ) * d1 * d1 * d1
  set aNum : ℕ := if 0 ≤ aRaw then aRaw.toNat else 0
  set pNum : ℕ := aNum * (d32 * d32) + 8192 * d32 * d1 * (d1 * d1 - 8192) + 33554432 * (d1 * d1)
  set pDen : ℕ := 262144 * (d32 * d32 * d32)
  have hok' : Nat.ble (Nat.mul eUp pNum) (Nat.mul (Nat.mul (Nat.mul (debitAt dOff) 5) pDen) 67108864) = true := hok
  have hble : eUp * pNum ≤ debitAt dOff * 5 * pDen * 67108864 := Nat.ble_eq.mp hok'
  have he : Real.exp (-((((d32 : ℝ) / 32) ^ 2) / 8)) ≤ val (eUp : ℤ) := by
    have h1 : val ((Nat.div (Nat.mul (Nat.mul d32 d32) N1) 8192 : ℕ) : ℤ) ≤
        ((d32 : ℝ) / 32) ^ 2 / 8 := by
      have h := nat_div_N1_le (d32 * d32) 8192 (by norm_num)
      refine h.trans (le_of_eq ?_); push_cast; ring
    exact (Real.exp_le_exp.mpr (neg_le_neg h1)).trans (le_nexpNegUp _)
  have ha_eq : max (0 : ℝ) (2 - 5 * ((d32 : ℝ) / 32) ^ 2 / 4 + ((d1 : ℝ) / 32) ^ 4 / 16) =
      (aNum : ℝ) / 16777216 := by
    have hraw : 2 - 5 * ((d32 : ℝ) / 32) ^ 2 / 4 + ((d1 : ℝ) / 32) ^ 4 / 16 =
        (aRaw : ℝ) / 16777216 := by show _ = ((33554432 - 20480 * (d32 : ℤ) * d32 + (d1 : ℤ) * d1 * d1 * d1 : ℤ) : ℝ) / 16777216; push_cast; ring
    rw [hraw]
    change max _ _ = ((if 0 ≤ aRaw then aRaw.toNat else 0 : ℕ) : ℝ) / 16777216
    split_ifs with h0
    · have h0r : (0 : ℝ) ≤ (aRaw : ℝ) / 16777216 :=
        div_nonneg (by exact_mod_cast h0) (by norm_num)
      rw [max_eq_right h0r]
      have : (aRaw.toNat : ℤ) = aRaw := Int.toNat_of_nonneg h0
      have hr : (aRaw.toNat : ℝ) = (aRaw : ℝ) := by exact_mod_cast this
      rw [hr]
    · push_neg at h0
      have h0r : (aRaw : ℝ) / 16777216 ≤ 0 := by
        have : (aRaw : ℝ) ≤ 0 := by exact_mod_cast h0.le
        linarith
      rw [max_eq_left h0r]; simp
  have hp_eq : (2 / ((d32 : ℝ) / 32)) *
        max (0 : ℝ) (2 - 5 * ((d32 : ℝ) / 32) ^ 2 / 4 + ((d1 : ℝ) / 32) ^ 4 / 16) +
      ((d1 : ℝ) / 32) * (((d1 : ℝ) / 32) ^ 2 - 8) / ((d32 : ℝ) / 32) ^ 2 +
      4 * ((d1 : ℝ) / 32) ^ 2 / ((d32 : ℝ) / 32) ^ 3 = (pNum : ℝ) / pDen := by
    rw [ha_eq]
    have hd32_pos : (0 : ℝ) < d32 := by exact_mod_cast (show 0 < d32 by omega)
    change _ = ((aNum * (d32 * d32) + 8192 * d32 * d1 * (d1 * d1 - 8192) + 33554432 * (d1 * d1) : ℕ) : ℝ) /
      ((262144 * (d32 * d32 * d32) : ℕ) : ℝ)
    push_cast
    rw [Nat.cast_sub hd1_sq]
    push_cast
    field_simp [hd32_pos.ne']
    ring
  have hd1_eq : ((dOff + 123 : ℕ) : ℝ) / 32 = (d1 : ℝ) / 32 := by
    have : dOff + 123 = d1 := by omega
    rw [this]
  rw [hd1_eq]
  unfold Kbox
  rw [hp_eq]
  have hp_nn : 0 ≤ (pNum : ℝ) / pDen := div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
  have h1 : (2 / 5 : ℝ) * Real.exp (-(((d32 : ℝ) / 32) ^ 2 / 8)) * ((pNum : ℝ) / pDen) / 4096 ≤
      (2 / 5 : ℝ) * val (eUp : ℤ) * ((pNum : ℝ) / pDen) / 4096 := by
    have hmul := mul_le_mul_of_nonneg_left he (by norm_num : (0 : ℝ) ≤ 2 / 5)
    have hmul2 := mul_le_mul_of_nonneg_right hmul hp_nn
    exact div_le_div_of_nonneg_right hmul2 (by norm_num)
  refine h1.trans ?_
  have hbler : (eUp : ℝ) * pNum ≤ (debitAt dOff : ℝ) * 5 * pDen * 67108864 := by exact_mod_cast hble
  have hpden_pos : (0 : ℝ) < pDen := by
    have hd32_pos : 0 < d32 := by omega
    have : 0 < pDen := by show 0 < 262144 * (d32 * d32 * d32); positivity
    exact_mod_cast this
  unfold val
  rw [Int.cast_natCast]
  rw [show (2 / 5 : ℝ) * ((eUp : ℝ) / 2 ^ 40) * ((pNum : ℝ) / pDen) / 4096 =
      ((eUp : ℝ) * pNum) / (5 * pDen * 67108864 * 2 ^ 25) by ring]
  have hd_pos1 : (0 : ℝ) < 5 * pDen * 67108864 * 2 ^ 25 := by linarith
  have hd_pos2 : (0 : ℝ) < (2 : ℝ) ^ 25 := by norm_num
  rw [div_le_div_iff₀ hd_pos1 hd_pos2]
  nlinarith only [hbler, hpden_pos]

/-! ### Section 4: `findKnot` specification and master `binary_of_tables` theorem -/

private theorem ratioKnotNat_strictMono : ∀ k < 44, ratioKnotNat k < ratioKnotNat (k + 1) := by
  have h : (List.range 44).all (fun k => Nat.blt (ratioKnotNat k) (ratioKnotNat (k + 1))) = true := by
    decide +kernel
  intro k hk
  have h1 := List.all_eq_true.mp h k (List.mem_range.mpr hk)
  exact Nat.blt_eq.mp h1

private theorem ratioKnotNat_zero : ratioKnotNat 0 = 0 := rfl
private theorem ratioKnotNat_last : ratioKnotNat 44 = 256 := rfl

private theorem findKnotAux_spec (w b : ℕ) :
    ∀ n ≤ 43, w ≤ ratioKnotNat (n + 1) * b →
      let k := findKnotAux w b n
      k ≤ n ∧ ratioKnotNat k * b ≤ w ∧ w ≤ ratioKnotNat (k + 1) * b := by
  intro n
  induction n with
  | zero =>
    intro _ hw
    refine ⟨le_rfl, ?_, hw⟩
    simp [findKnotAux, ratioKnotNat_zero]
  | succ m ih =>
    intro hle hw
    unfold findKnotAux
    split_ifs with h
    · exact ⟨le_rfl, Nat.ble_eq.mp h, hw⟩
    · have hgt : w < ratioKnotNat (m + 1) * b := by
        have : ¬(ratioKnotNat (m + 1) * b ≤ w) := by simpa [Nat.ble_eq] using h
        omega
      have r := ih (by omega) hgt.le
      exact ⟨Nat.le_succ_of_le r.1, r.2.1, r.2.2⟩

theorem findKnot_spec {a b : ℕ} (hab : a ≤ b) :
    let k := findKnot (256 * a) b
    k < 44 ∧ ratioKnotNat k * b ≤ 256 * a ∧ 256 * a ≤ ratioKnotNat (k + 1) * b ∧
      ratioKnotNat k < ratioKnotNat (k + 1) := by
  have h := findKnotAux_spec (256 * a) b 43 le_rfl (by rw [ratioKnotNat_last]; nlinarith)
  have hlt : findKnot (256 * a) b < 44 := Nat.lt_succ_of_le h.1
  exact ⟨hlt, h.2.1, h.2.2, ratioKnotNat_strictMono _ hlt⟩

set_option maxHeartbeats 800000 in
theorem binary_of_tables
    (hknots : ∀ dOff < 233, ∀ ki : ℕ, 1 ≤ ki → ki < 45 →
      (knotRateAt dOff ki : ℝ) / 2 ^ 25 ≤
        cross (((dOff + 121 : ℕ) : ℝ) / 32) ((ratioKnotNat ki : ℝ) / 256) 1) :
    BinaryChecks D := by
  intro i j hfol p q d hd
  have hknots0 : ∀ dOff < 233, ∀ ki < 45,
      (knotRateAt dOff ki : ℝ) / 2 ^ 25 ≤
        cross (((dOff + 121 : ℕ) : ℝ) / 32) ((ratioKnotNat ki : ℝ) / 256) 1 := by
    intro dOff hdOff ki hki
    rcases eq_or_lt_of_le (Nat.zero_le ki) with rfl | hpos
    · have hz : knotRateAt dOff 0 = 0 := by
        have hall : (List.range 233).all (fun d => Nat.beq (knotRateAt d 0) 0) = true := by
          decide +kernel
        exact Nat.beq_eq.mp (List.all_eq_true.mp hall dOff (List.mem_range.mpr hdOff))
      rw [hz]; simp only [Nat.cast_zero, zero_div]
      exact cross_nonneg _ _ _ (by positivity) zero_le_one
    · exact hknots dOff hdOff ki hpos hki
  -- Check whether chargeAt is identically 0 across all corners for this (i, j, p, q)
  set delta := j.i.val - i.i.val
  set pi := rateAt i.i p
  set pj := rateAt j.i q
  set a := min pi pj
  set b := max pi pj
  by_cases hrange : i.i.val + 122 ≤ j.i.val ∧ delta ≤ 352 ∧ 0 < a
  · rcases hrange with ⟨h122, h352, ha_pos⟩
    have hb_pos : 0 < b := lt_of_lt_of_le ha_pos (min_le_max)
    have hpi_pos : 0 < pi := lt_of_lt_of_le ha_pos (min_le_left _ _)
    have hpj_pos : 0 < pj := lt_of_lt_of_le ha_pos (min_le_right _ _)
    set baseOff := delta - 122
    have hbaseOff : baseOff < 231 := by omega
    set k := findKnot (256 * a) b
    set r0 := ratioKnotNat k
    set r1 := ratioKnotNat (k + 1)
    have hk : k < 44 ∧ r0 * b ≤ 256 * a ∧ 256 * a ≤ r1 * b ∧ r0 < r1 :=
      findKnot_spec (show a ≤ b from min_le_max)
    set c0 := r1 * b - 256 * a
    set c1 := 256 * a - r0 * b
    set dr := r1 - r0
    have hdr_pos : 0 < dr := Nat.sub_pos_of_lt hk.2.2.2
    set amt0 := (knotRateAt baseOff k * c0 + knotRateAt baseOff (k + 1) * c1) / dr
    set amt1 := (knotRateAt (baseOff + 1) k * c0 + knotRateAt (baseOff + 1) (k + 1) * c1) / dr
    set amt2 := (knotRateAt (baseOff + 2) k * c0 + knotRateAt (baseOff + 2) (k + 1) * c1) / dr
    set deb := (pi + pj) * debitAt baseOff
    by_cases hall_ok : deb ≤ amt0 ∧ deb ≤ amt1 ∧ deb ≤ amt2
    · -- Active non-clamped branch!
      set s0 : ℝ := ((baseOff + 121 : ℕ) : ℝ) / 32
      set s1 : ℝ := ((baseOff + 123 : ℕ) : ℝ) / 32
      have hs0_eq : s0 = j.left - i.right := by
        have h1 : (baseOff + 121 : ℕ) + 1 + i.i.val = j.i.val := by omega
        have h1r : ((baseOff + 121 : ℕ) : ℝ) + 1 + i.i.val = j.i.val := by
          have := congrArg (Nat.cast (R := ℝ)) h1
          simpa only [Nat.cast_add, Nat.cast_one] using this
        show ((baseOff + 121 : ℕ) : ℝ) / 32 = _
        unfold Cell.right Cell.left; push_cast at h1r ⊢; linarith
      have hs1_eq : s1 = j.right - i.left := by
        have h1 : (baseOff + 123 : ℕ) + i.i.val = j.i.val + 1 := by omega
        have h1r : ((baseOff + 123 : ℕ) : ℝ) + i.i.val = j.i.val + 1 := by
          have := congrArg (Nat.cast (R := ℝ)) h1
          simpa only [Nat.cast_add, Nat.cast_one] using this
        show ((baseOff + 123 : ℕ) : ℝ) / 32 = _
        unfold Cell.right Cell.left; push_cast at h1r ⊢; linarith
      have hs0_ge : 3 ≤ s0 := by
        show 3 ≤ ((baseOff + 121 : ℕ) : ℝ) / 32
        have : (96 : ℝ) ≤ (baseOff + 121 : ℕ) := by exact_mod_cast (show 96 ≤ baseOff + 121 by omega)
        linarith
      have hs01 : s0 ≤ s1 := by
        show ((baseOff + 121 : ℕ) : ℝ) / 32 ≤ ((baseOff + 123 : ℕ) : ℝ) / 32
        have : ((baseOff + 121 : ℕ) : ℝ) ≤ (baseOff + 123 : ℕ) := by
          exact_mod_cast (show baseOff + 121 ≤ baseOff + 123 by omega)
        linarith
      have hd' : d ∈ Icc s0 s1 := by rwa [hs0_eq, hs1_eq]
      have hDp_pos : 0 < D.p i p := by
        unfold Table.p D; change 0 < (pi : ℝ) / 2 ^ 18
        have : (0 : ℝ) < pi := by exact_mod_cast hpi_pos
        positivity
      have hDq_pos : 0 < D.p j q := by
        unfold Table.p D; change 0 < (pj : ℝ) / 2 ^ 18
        have : (0 : ℝ) < pj := by exact_mod_cast hpj_pos
        positivity
      obtain ⟨l, hl⟩ := cross_taylor_upper hs0_ge hs01 hd' hDp_pos hDq_pos
      have hK_nn : 0 ≤ (D.p i p + D.p j q) * Kbox s0 s1 := by
        have hs0_pos : 0 < s0 := by linarith
        have hs1_pos : 0 < s1 := by linarith
        have hkb : 0 ≤ Kbox s0 s1 := by
          unfold Kbox
          have h1 : 0 ≤ max (0 : ℝ) (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16) := le_max_left _ _
          have h2 : 0 ≤ s1 * (s1 ^ 2 - 8) / s0 ^ 2 := by
            have : 0 ≤ s1 ^ 2 - 8 := by nlinarith only [hs0_ge, hs01]
            exact div_nonneg (mul_nonneg hs1_pos.le this) (sq_nonneg s0)
          have h3 : 0 ≤ 4 * s1 ^ 2 / s0 ^ 3 :=
            div_nonneg (mul_nonneg (by norm_num) (sq_nonneg s1)) (pow_nonneg hs0_pos.le 3)
          have h4 : 0 ≤ 2 / s0 * max 0 (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16) :=
            mul_nonneg (div_nonneg (by norm_num) hs0_pos.le) h1
          have hsum : 0 ≤ 2 / s0 * max 0 (2 - 5 * s0 ^ 2 / 4 + s1 ^ 4 / 16) +
              s1 * (s1 ^ 2 - 8) / s0 ^ 2 + 4 * s1 ^ 2 / s0 ^ 3 := by linarith
          exact mul_nonneg (mul_nonneg (by norm_num) (Real.exp_pos _).le) hsum
        exact mul_nonneg (by linarith) hkb
      refine ⟨(D.p i p + D.p j q) * Kbox s0 s1, l, hK_nn, fun x y => ?_⟩
      set z := 1 + cornerPos y - cornerPos x
      have hz_le : z ≤ 2 := by
        show 1 + cornerPos y - cornerPos x ≤ 2
        fin_cases x <;> fin_cases y <;> decide
      have ht_eq : j.pos y - i.pos x = ((baseOff + z + 121 : ℕ) : ℝ) / 32 := by
        have hpos_i : i.pos x = i.left + (cornerPos x : ℝ) / 32 := by
          fin_cases x <;> dsimp [Cell.pos, Cell.right, cornerPos] <;> simp only [nat_div_eq] <;> norm_num
        have hpos_j : j.pos y = j.left + (cornerPos y : ℝ) / 32 := by
          fin_cases y <;> dsimp [Cell.pos, Cell.right, cornerPos] <;> simp only [nat_div_eq] <;> norm_num
        rw [hpos_i, hpos_j]
        unfold Cell.left
        have hcpx : cornerPos x ≤ 1 := by fin_cases x <;> decide
        have hcpy : cornerPos y ≤ 1 := by fin_cases y <;> decide
        have h1 : (baseOff + z + 121 : ℕ) + cornerPos x + i.i.val = j.i.val + cornerPos y := by omega
        have h1r : ((baseOff + z + 121 : ℕ) : ℝ) + cornerPos x + i.i.val = j.i.val + cornerPos y := by
          exact_mod_cast h1
        linarith
      have ht_mem : j.pos y - i.pos x ∈ Icc s0 s1 := by
        rw [ht_eq]
        show ((baseOff + z + 121 : ℕ) : ℝ) / 32 ∈ Icc (((baseOff + 121 : ℕ) : ℝ) / 32) (((baseOff + 123 : ℕ) : ℝ) / 32)
        constructor
        · have : ((baseOff + 121 : ℕ) : ℝ) ≤ (baseOff + z + 121 : ℕ) := by
            exact_mod_cast (show baseOff + 121 ≤ baseOff + z + 121 by omega)
          linarith
        · have : ((baseOff + z + 121 : ℕ) : ℝ) ≤ (baseOff + 123 : ℕ) := by
            exact_mod_cast (show baseOff + z + 121 ≤ baseOff + 123 by omega)
          linarith
      set amtZ := (knotRateAt (baseOff + z) k * c0 + knotRateAt (baseOff + z) (k + 1) * c1) / dr
      have hdeb_le_amtZ : deb ≤ amtZ := by
        have hz012 : z = 0 ∨ z = 1 ∨ z = 2 := by omega
        show deb ≤ (knotRateAt (baseOff + z) k * c0 + knotRateAt (baseOff + z) (k + 1) * c1) / dr
        rcases hz012 with hz | hz | hz
        · rw [hz, Nat.add_zero]; exact hall_ok.1
        · rw [hz]; exact hall_ok.2.1
        · rw [hz]; exact hall_ok.2.2
      have hQ_eq : D.Q i j p q x y = ((amtZ - deb : ℕ) : ℝ) / 2 ^ 43 := by
        unfold Table.Q D chargeAt
        dsimp only
        have hcond1 : (Nat.ble (Nat.add i.i.val 122) j.i.val &&
            Nat.ble (Nat.sub j.i.val i.i.val) 352) = true := by
          rw [Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq]; exact ⟨h122, h352⟩
        have hcond2 : Nat.beq a 0 = false := by
          rw [Bool.eq_false_iff]; intro h; have := Nat.beq_eq.mp h; omega
        have hcond3 : (Nat.ble deb amt0 && Nat.ble deb amt1 && Nat.ble deb amt2) = true := by
          rw [Bool.and_eq_true, Bool.and_eq_true, Nat.ble_eq, Nat.ble_eq, Nat.ble_eq]
          exact ⟨⟨hall_ok.1, hall_ok.2.1⟩, hall_ok.2.2⟩
        change ((if (Nat.ble (Nat.add i.i.val 122) j.i.val && Nat.ble (Nat.sub j.i.val i.i.val) 352) = true then
            if Nat.beq a 0 = true then (0 : ℤ)
            else if (Nat.ble deb amt0 && Nat.ble deb amt1 && Nat.ble deb amt2) = true then
              Int.ofNat (Nat.sub (if Nat.beq z 0 then amt0 else if Nat.beq z 1 then amt1 else amt2) deb)
            else 0 else 0 : ℤ) : ℝ) / 2 ^ 43 = _
        rw [hcond1, hcond2, hcond3]
        simp only [↓reduceIte, Bool.false_eq_true, Int.ofNat_eq_coe, Int.cast_natCast]
        have hz_eq : (if Nat.beq z 0 then amt0 else if Nat.beq z 1 then amt1 else amt2) = amtZ := by
          have hz012 : z = 0 ∨ z = 1 ∨ z = 2 := by omega
          show (if Nat.beq z 0 then amt0 else if Nat.beq z 1 then amt1 else amt2) =
            (knotRateAt (baseOff + z) k * c0 + knotRateAt (baseOff + z) (k + 1) * c1) / dr
          rcases hz012 with hz | hz | hz
          · rw [hz, Nat.add_zero]; rfl
          · rw [hz]; rfl
          · rw [hz]; rfl
        rw [hz_eq]; rfl
      have hdeb_bound : (D.p i p + D.p j q) * Kbox s0 s1 * (1 / 32) ^ 2 / 4 ≤ (deb : ℝ) / 2 ^ 43 := by
        have hd_snd := debitAt_sound baseOff hbaseOff
        have hmul := mul_le_mul_of_nonneg_left hd_snd (show 0 ≤ D.p i p + D.p j q by linarith)
        have hlhs : (D.p i p + D.p j q) * Kbox s0 s1 * (1 / 32) ^ 2 / 4 =
            (D.p i p + D.p j q) * (Kbox s0 s1 / 4096) := by ring
        have hrhs : (D.p i p + D.p j q) * ((debitAt baseOff : ℝ) / 2 ^ 25) = (deb : ℝ) / 2 ^ 43 := by
          unfold Table.p D; change ((pi : ℝ) / 2 ^ 18 + (pj : ℝ) / 2 ^ 18) * ((debitAt baseOff : ℝ) / 2 ^ 25) =
            (((pi + pj) * debitAt baseOff : ℕ) : ℝ) / 2 ^ 43
          push_cast; ring
        rw [hlhs, ← hrhs]; exact hmul
      have hamt_le_cross : (amtZ : ℝ) / 2 ^ 43 ≤ cross (j.pos y - i.pos x) (D.p i p) (D.p j q) := by
        have hdiv_le : (amtZ : ℝ) ≤
            ((knotRateAt (baseOff + z) k : ℝ) * c0 + (knotRateAt (baseOff + z) (k + 1) : ℝ) * c1) / dr := by
          have h1 := Nat.div_mul_le_self (knotRateAt (baseOff + z) k * c0 + knotRateAt (baseOff + z) (k + 1) * c1) dr
          have h1r : (amtZ : ℝ) * dr ≤
              (knotRateAt (baseOff + z) k : ℝ) * c0 + (knotRateAt (baseOff + z) (k + 1) : ℝ) * c1 := by
            exact_mod_cast h1
          exact (le_div_iff₀ (by exact_mod_cast hdr_pos)).mpr h1r
        have hbr : (0 : ℝ) < b := by exact_mod_cast hb_pos
        have hdrr : (0 : ℝ) < dr := by exact_mod_cast hdr_pos
        set lam0 : ℝ := (c0 : ℝ) / ((dr : ℝ) * b)
        set lam1 : ℝ := (c1 : ℝ) / ((dr : ℝ) * b)
        have hlam0 : 0 ≤ lam0 := div_nonneg (Nat.cast_nonneg c0) (mul_nonneg hdrr.le hbr.le)
        have hlam1 : 0 ≤ lam1 := div_nonneg (Nat.cast_nonneg c1) (mul_nonneg hdrr.le hbr.le)
        have hc0r : (c0 : ℝ) = (r1 : ℝ) * b - 256 * a := by
          show ((r1 * b - 256 * a : ℕ) : ℝ) = _; rw [Nat.cast_sub hk.2.2.1]; push_cast; ring
        have hc1r : (c1 : ℝ) = 256 * a - (r0 : ℝ) * b := by
          show ((256 * a - r0 * b : ℕ) : ℝ) = _; rw [Nat.cast_sub hk.2.1]; push_cast; ring
        have hdrr_eq : (dr : ℝ) = (r1 : ℝ) - r0 := by
          show ((r1 - r0 : ℕ) : ℝ) = _; rw [Nat.cast_sub hk.2.2.2.le]
        have hr10 : (r1 : ℝ) - r0 ≠ 0 := by linarith [hdrr, hdrr_eq]
        have hlam_sum : lam0 + lam1 = 1 := by
          show (c0 : ℝ) / ((dr : ℝ) * b) + (c1 : ℝ) / ((dr : ℝ) * b) = 1
          rw [hc0r, hc1r, hdrr_eq]; field_simp [hr10, hbr.ne']; ring
        have hlam_comb : lam0 * ((r0 : ℝ) / 256) + lam1 * ((r1 : ℝ) / 256) = (a : ℝ) / b := by
          show (c0 : ℝ) / ((dr : ℝ) * b) * ((r0 : ℝ) / 256) + (c1 : ℝ) / ((dr : ℝ) * b) * ((r1 : ℝ) / 256) = (a : ℝ) / b
          rw [hc0r, hc1r, hdrr_eq]; field_simp [hr10, hbr.ne']; ring
        have hboz : baseOff + z < 233 :=
          Nat.lt_of_le_of_lt (Nat.add_le_add_left hz_le baseOff) (Nat.add_lt_add_right hbaseOff 2)
        have hk45 : k < 45 := Nat.lt_succ_of_lt hk.1
        have hk1_45 : k + 1 < 45 := Nat.succ_lt_succ hk.1
        have hk0 := hknots0 (baseOff + z) hboz k hk45
        have hk1 := hknots0 (baseOff + z) hboz (k + 1) hk1_45
        have hconc := (cross_concave_left (j.pos y - i.pos x) 1 one_pos).2
          (show (0 : ℝ) ≤ (r0 : ℝ) / 256 from div_nonneg (Nat.cast_nonneg r0) (by norm_num))
          (show (0 : ℝ) ≤ (r1 : ℝ) / 256 from div_nonneg (Nat.cast_nonneg r1) (by norm_num))
          hlam0 hlam1 hlam_sum
        simp only [smul_eq_mul] at hconc
        rw [hlam_comb] at hconc
        rw [← ht_eq] at hk0 hk1
        have hlin : lam0 * ((knotRateAt (baseOff + z) k : ℝ) / 2 ^ 25) +
            lam1 * ((knotRateAt (baseOff + z) (k + 1) : ℝ) / 2 ^ 25) ≤
            cross (j.pos y - i.pos x) ((a : ℝ) / b) 1 := by
          have h1 := mul_le_mul_of_nonneg_left hk0 hlam0
          have h2 := mul_le_mul_of_nonneg_left hk1 hlam1
          exact (add_le_add h1 h2).trans hconc
        have hsc : ((b : ℝ) / 2 ^ 18) * cross (j.pos y - i.pos x) ((a : ℝ) / b) 1 =
            cross (j.pos y - i.pos x) (D.p i p) (D.p j q) := by
          rw [← cross_scale _ ((b : ℝ) / 2 ^ 18) _ _ (by positivity)]
          have hab_eq : ((b : ℝ) / 2 ^ 18) * ((a : ℝ) / b) = (a : ℝ) / 2 ^ 18 := by field_simp [hbr.ne']
          rw [hab_eq, mul_one]
          unfold Table.p D
          change cross _ ((a : ℝ) / 2 ^ 18) ((b : ℝ) / 2 ^ 18) = cross _ ((pi : ℝ) / 2 ^ 18) ((pj : ℝ) / 2 ^ 18)
          rcases le_total pi pj with hle | hle
          · have ha_eq : a = pi := min_eq_left hle
            have hb_eq : b = pj := max_eq_right hle
            rw [ha_eq, hb_eq]
          · have ha_eq : a = pj := min_eq_right hle
            have hb_eq : b = pi := max_eq_left hle
            rw [ha_eq, hb_eq]
            exact cross_symm _ _ _ (div_pos (by exact_mod_cast hpj_pos) (by positivity))
              (div_pos (by exact_mod_cast hpi_pos) (by positivity))
        have hscaled := mul_le_mul_of_nonneg_left hlin (show 0 ≤ (b : ℝ) / 2 ^ 18 by positivity)
        rw [hsc] at hscaled
        have hlhs_eq : (((knotRateAt (baseOff + z) k : ℝ) * c0 +
            (knotRateAt (baseOff + z) (k + 1) : ℝ) * c1) / dr) / 2 ^ 43 =
            ((b : ℝ) / 2 ^ 18) * (lam0 * ((knotRateAt (baseOff + z) k : ℝ) / 2 ^ 25) +
              lam1 * ((knotRateAt (baseOff + z) (k + 1) : ℝ) / 2 ^ 25)) := by
          unfold lam0 lam1; field_simp [hbr.ne', hdrr.ne']
        have hdiv_43 : (amtZ : ℝ) / 2 ^ 43 ≤
            (((knotRateAt (baseOff + z) k : ℝ) * c0 +
              (knotRateAt (baseOff + z) (k + 1) : ℝ) * c1) / dr) / 2 ^ 43 :=
          div_le_div_of_nonneg_right hdiv_le (by positivity)
        rw [hlhs_eq] at hdiv_43
        exact hdiv_43.trans hscaled
      have hQ_plus : D.Q i j p q x y + (D.p i p + D.p j q) * Kbox s0 s1 * (1 / 32) ^ 2 / 4 ≤
          (amtZ : ℝ) / 2 ^ 43 := by
        rw [hQ_eq, Nat.cast_sub hdeb_le_amtZ]
        linarith
      exact hQ_plus.trans (hamt_le_cross.trans (hl (j.pos y - i.pos x) ht_mem))
    · -- Clamped to 0 across all corners!
      refine ⟨0, 0, le_rfl, fun x y => ?_⟩
      have hQ0 : D.Q i j p q x y = 0 := by
        unfold Table.Q D chargeAt
        dsimp only
        have hcond3 : (Nat.ble deb amt0 && Nat.ble deb amt1 && Nat.ble deb amt2) = false := by
          cases h : (Nat.ble deb amt0 && Nat.ble deb amt1 && Nat.ble deb amt2)
          · rfl
          · exfalso; simp only [Bool.and_eq_true, Nat.ble_eq] at h; exact hall_ok ⟨h.1.1, h.1.2, h.2⟩
        change ((if (Nat.ble (Nat.add i.i.val 122) j.i.val && Nat.ble (Nat.sub j.i.val i.i.val) 352) = true then
            if Nat.beq a 0 = true then (0 : ℤ)
            else if (Nat.ble deb amt0 && Nat.ble deb amt1 && Nat.ble deb amt2) = true then
              Int.ofNat (Nat.sub (if Nat.beq (Nat.sub (Nat.add 1 (cornerPos y)) (cornerPos x)) 0 then amt0
                else if Nat.beq (Nat.sub (Nat.add 1 (cornerPos y)) (cornerPos x)) 1 then amt1 else amt2) deb)
            else 0 else 0 : ℤ) : ℝ) / 2 ^ 43 = 0
        rw [hcond3]; simp
      rw [hQ0]; simp only [zero_mul, zero_div, add_zero]
      exact cross_nonneg d (D.p i p) (D.p j q) (D.p_nn i p) (D.p_nn j q)
  · -- Out of range or a = 0 -> chargeAt = 0 across all corners!
    refine ⟨0, 0, le_rfl, fun x y => ?_⟩
    have hQ0 : D.Q i j p q x y = 0 := by
      unfold Table.Q D chargeAt
      dsimp only
      by_cases hr1 : (Nat.ble (Nat.add i.i.val 122) j.i.val && Nat.ble (Nat.sub j.i.val i.i.val) 352) = true
      · have hr1' := hr1
        simp only [Bool.and_eq_true, Nat.ble_eq] at hr1'
        have ha0 : a = 0 := by
          by_contra hne
          exact hrange ⟨hr1'.1, hr1'.2, Nat.pos_of_ne_zero hne⟩
        have hbeq : Nat.beq a 0 = true := Nat.beq_eq.mpr ha0
        change ((if (Nat.ble (Nat.add i.i.val 122) j.i.val && Nat.ble (Nat.sub j.i.val i.i.val) 352) = true then
          if Nat.beq a 0 = true then (0 : ℤ) else _ else 0 : ℤ) : ℝ) / 2 ^ 43 = 0
        rw [hr1, hbeq]; simp
      · change ((if (Nat.ble (Nat.add i.i.val 122) j.i.val && Nat.ble (Nat.sub j.i.val i.i.val) 352) = true then _ else (0 : ℤ) : ℤ) : ℝ) / 2 ^ 43 = 0
        rw [if_neg hr1]; simp
    rw [hQ0]; simp only [zero_mul, zero_div, add_zero]
    exact cross_nonneg d (D.p i p) (D.p j q) (D.p_nn i p) (D.p_nn j q)

end Witsenhausen.Anchor.Discharge.CenterTable
