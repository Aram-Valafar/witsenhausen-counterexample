import Discharge.Normal
import Discharge.Slope
import Discharge.Series
import Discharge.QuickLeaves
import Discharge.ScalarIntegrals
import Discharge.ValueSecondWitness
import Discharge.ValueSecondSheetR

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal Interval

namespace Witsenhausen.Anchor.Discharge.ValueSecondPrice

open Witsenhausen.Anchor Witsenhausen.Anchor.Discharge Witsenhausen.Anchor.Frozen
open Witsenhausen.Anchor.Discharge.ValueSecondWitness
open Witsenhausen.Anchor.Discharge.ValueSecondSheetR
open ValueSecondGrid


set_option maxHeartbeats 12000000
set_option maxRecDepth 16000
set_option exponentiation.threshold 1024

noncomputable section

private theorem scale_lt_155 : (ScalarIntegrals.Fixed.scale : ℝ) ≤ (10 : ℝ)^155 := by
    have h : ScalarIntegrals.Fixed.scale ≤ 10^155 := by decide +kernel
    exact_mod_cast h

private theorem exp_hi_of {a b hi d : ℕ} {x : ℝ} (hb : 0 < b)
        (heq : (a : ℝ) / b = x)
        (hk : 10^d * ScalarIntegrals.Fixed.decay a b + 10^d * 10^21 ≤
            hi * ScalarIntegrals.Fixed.scale) :
        Real.exp (-x) ≤ (hi / 10^d : ℝ) := by
    have h := (ScalarIntegrals.Fixed.decay_spec a hb).2
    rw [heq, ScalarIntegrals.Fixed.value] at h
    have kr : (10 : ℝ)^d * (ScalarIntegrals.Fixed.decay a b : ℝ) + (10 : ℝ)^d * (10 : ℝ)^21 ≤
            (hi : ℝ) * (ScalarIntegrals.Fixed.scale : ℝ) := by exact_mod_cast hk
    have hs := ScalarIntegrals.Fixed.sreal
    have hsc := scale_lt_155
    generalize (ScalarIntegrals.Fixed.scale : ℝ) = sc at h kr hs hsc
    generalize (ScalarIntegrals.Fixed.decay a b : ℝ) = dec at h kr
    have h10 : (0 : ℝ) < (10 : ℝ)^d := by positivity
    have h2 : (1e-134 : ℝ) * sc ≤ (10 : ℝ)^21 := by linarith
    have hv : dec / sc + 1e-134 ≤ (hi : ℝ) / (10 : ℝ)^d := by
        rw [div_add' _ _ _ hs.ne', div_le_div_iff₀ hs h10]
        have h3 := mul_le_mul_of_nonneg_left h2 h10.le
        linarith only [kr, h3]
    linarith [(abs_le.mp h).1, hv]


def SC192 : ℕ := 2^192
def SC192Z : ℤ := (SC192 : ℤ)
def phi0_192 : ℕ := ScalarIntegrals.Fixed.Pi.constant * SC192 / 10^90

theorem phi0_approx : |phi 0 - (phi0_192 : ℝ) / (SC192 : ℝ)| ≤ 1e-56 := by
    have h := ScalarIntegrals.Fixed.Pi.density
    have h' : |(ScalarIntegrals.Fixed.Pi.constant : ℝ)/10^90 -
            (phi0_192 : ℝ)/(SC192 : ℝ)| ≤ 1e-57 := by
        norm_num [phi0_192, SC192, ScalarIntegrals.Fixed.Pi.constant]
    rw [abs_sub_comm] at h
    exact (abs_sub_le _ _ _).trans ((add_le_add h h').trans (by norm_num))

private theorem list_getD_eq {α : Type*} (l : List α) (d : α) {k : ℕ} (h : k < l.length) :
        l.getD k d = l[k] := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h, Option.getD_some]

private theorem list_getD_out {α : Type*} (l : List α) (d : α) {k : ℕ} (h : l.length ≤ k) :
        l.getD k d = d := by
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none h, Option.getD_none]

private theorem abs_int_cast (a : ℤ) : |(a : ℝ)| = (a.natAbs : ℝ) := by
    rw [← Int.cast_abs, Int.abs_eq_natAbs, Int.cast_natCast]

private theorem int_ediv_err (x d : ℤ) (hd : 0 < d) :
        |((x / d : ℤ) : ℝ) - (x : ℝ) / (d : ℝ)| ≤ 1 := by
    have hmod := Int.mul_ediv_add_emod x d
    have hr0 : 0 ≤ x % d := Int.emod_nonneg x (by omega)
    have hr1 : x % d < d := Int.emod_lt_of_pos x hd
    have hd_r : (0 : ℝ) < (d : ℝ) := by exact_mod_cast hd
    have hmod_r : (d : ℝ) * ((x / d : ℤ) : ℝ) + ((x % d : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
    have hr0_r : (0 : ℝ) ≤ ((x % d : ℤ) : ℝ) := by exact_mod_cast hr0
    have hr1_r : ((x % d : ℤ) : ℝ) ≤ (d : ℝ) := by exact_mod_cast hr1.le
    have heq : ((x / d : ℤ) : ℝ) - (x : ℝ) / (d : ℝ) = -(((x % d : ℤ) : ℝ) / (d : ℝ)) := by
        field_simp [hd_r.ne']; linarith
    rw [heq, abs_neg, abs_of_nonneg (div_nonneg hr0_r hd_r.le)]
    exact (div_le_one hd_r).mpr hr1_r

private theorem ceil_div_nat (a b : ℕ) (hb : 0 < b) :
        a ≤ b * ((a + b - 1) / b) := by
    have h1 := Nat.div_add_mod (a + b - 1) b
    have h2 := Nat.mod_lt (a + b - 1) hb
    omega

theorem large_coeff_eq_e28 (i : Fin 8) (j : Fin 26) :
        large.coeff i j = (coefficients i j : ℝ) / (E28N : ℝ) := by
    unfold large E28N; norm_num

def evalRawL : List ℤ → ℝ → ℝ
    | [], _ => 0
    | a :: as, z => (a : ℝ) + z * evalRawL as z

def evalPowL (cs : List ℤ) (z : ℝ) : ℝ :=
    evalRawL cs z / (SC192 : ℝ)

def addL : List ℤ → List ℤ → List ℤ
    | [], ys => ys
    | xs, [] => xs
    | x :: xs, y :: ys => (x + y) :: addL xs ys

def scaleL (s : ℤ) : List ℤ → List ℤ
    | [] => []
    | x :: xs => (s * x) :: scaleL s xs

def mulRawL : List ℤ → List ℤ → List ℤ
    | [], _ => []
    | a :: as, bs => addL (scaleL a bs) (0 :: mulRawL as bs)

def divSC192L : List ℤ → List ℤ
    | [] => []
    | a :: as => (a / SC192Z) :: divSC192L as

def mulPowL (a b : List ℤ) : List ℤ := divSC192L (mulRawL a b)

private theorem evalRawL_add (xs ys : List ℤ) (z : ℝ) :
        evalRawL (addL xs ys) z = evalRawL xs z + evalRawL ys z := by
    induction xs generalizing ys with
    | nil => cases ys <;> simp [addL, evalRawL]
    | cons x xs ih =>
        cases ys with
        | nil => simp [addL, evalRawL]
        | cons y ys => simp only [addL, evalRawL, ih ys, Int.cast_add]; ring

private theorem evalRawL_scale (s : ℤ) (xs : List ℤ) (z : ℝ) :
        evalRawL (scaleL s xs) z = (s : ℝ) * evalRawL xs z := by
    induction xs with
    | nil => simp [scaleL, evalRawL]
    | cons x xs ih => simp only [scaleL, evalRawL, ih, Int.cast_mul]; ring

private theorem evalRawL_mul (xs ys : List ℤ) (z : ℝ) :
        evalRawL (mulRawL xs ys) z = evalRawL xs z * evalRawL ys z := by
    induction xs with
    | nil => simp [mulRawL, evalRawL]
    | cons x xs ih =>
        simp only [mulRawL, evalRawL_add, evalRawL_scale, evalRawL, ih, Int.cast_zero, zero_add]
        ring

private theorem evalPowL_divSC192_err (xs : List ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |evalPowL (divSC192L xs) z - evalRawL xs z / ((SC192 : ℝ) * (SC192 : ℝ))| ≤
            (xs.length : ℝ) / (SC192 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
    induction xs with
    | nil => simp [divSC192L, evalPowL, evalRawL]
    | cons x xs ih =>
        have hdiv : |((x / SC192Z : ℤ) : ℝ) - (x : ℝ) / (SC192 : ℝ)| ≤ 1 := by
            have hmod := Int.mul_ediv_add_emod x SC192Z
            have hrem0 : 0 ≤ x % SC192Z := Int.emod_nonneg x (by unfold SC192Z SC192; decide)
            have hrem1 : x % SC192Z < SC192Z := Int.emod_lt_of_pos x (by unfold SC192Z SC192; decide)
            have hmod_r : (SC192 : ℝ) * ((x / SC192Z : ℤ) : ℝ) + ((x % SC192Z : ℤ) : ℝ) = (x : ℝ) := by
                have : ((SC192Z * (x / SC192Z) + x % SC192Z : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                simpa [SC192Z] using this
            have hr0 : (0 : ℝ) ≤ ((x % SC192Z : ℤ) : ℝ) := by exact_mod_cast hrem0
            have hr1 : ((x % SC192Z : ℤ) : ℝ) ≤ (SC192 : ℝ) := by
                have : x % SC192Z ≤ SC192Z := hrem1.le
                simpa [SC192Z] using (Int.cast_le (R := ℝ)).mpr this
            have heq : ((x / SC192Z : ℤ) : ℝ) - (x : ℝ) / (SC192 : ℝ) =
                    -(((x % SC192Z : ℤ) : ℝ) / (SC192 : ℝ)) := by
                field_simp [hsc_pos.ne']; linarith
            rw [heq, abs_neg, abs_of_nonneg (div_nonneg hr0 hsc_pos.le)]
            exact (div_le_one hsc_pos).mpr hr1
        have hstep : evalPowL (divSC192L (x :: xs)) z -
                evalRawL (x :: xs) z / ((SC192 : ℝ) * (SC192 : ℝ)) =
                (((x / SC192Z : ℤ) : ℝ) - (x : ℝ) / (SC192 : ℝ)) / (SC192 : ℝ) +
                z * (evalPowL (divSC192L xs) z - evalRawL xs z / ((SC192 : ℝ) * (SC192 : ℝ))) := by
            simp only [divSC192L, evalPowL, evalRawL]; field_simp [hsc_pos.ne']; ring
        rw [hstep]
        have h1 : |(((x / SC192Z : ℤ) : ℝ) - (x : ℝ) / (SC192 : ℝ)) / (SC192 : ℝ)| ≤ 1 / (SC192 : ℝ) := by
            rw [abs_div, abs_of_pos hsc_pos]; exact div_le_div_of_nonneg_right hdiv hsc_pos.le
        have h2 : |z * (evalPowL (divSC192L xs) z - evalRawL xs z / ((SC192 : ℝ) * (SC192 : ℝ)))| ≤
                (xs.length : ℝ) / (SC192 : ℝ) := by
            rw [abs_mul]
            calc |z| * |evalPowL (divSC192L xs) z - evalRawL xs z / ((SC192 : ℝ) * (SC192 : ℝ))|
                ≤ 1 * ((xs.length : ℝ) / (SC192 : ℝ)) := mul_le_mul hz ih (abs_nonneg _) (by norm_num)
              _ = (xs.length : ℝ) / (SC192 : ℝ) := one_mul _
        simp only [List.length_cons, Nat.cast_add, Nat.cast_one]
        calc |(((x / SC192Z : ℤ) : ℝ) - (x : ℝ) / (SC192 : ℝ)) / (SC192 : ℝ) +
                z * (evalPowL (divSC192L xs) z - evalRawL xs z / ((SC192 : ℝ) * (SC192 : ℝ)))|
            ≤ |(((x / SC192Z : ℤ) : ℝ) - (x : ℝ) / (SC192 : ℝ)) / (SC192 : ℝ)| +
                |z * (evalPowL (divSC192L xs) z - evalRawL xs z / ((SC192 : ℝ) * (SC192 : ℝ)))| := abs_add_le _ _
          _ ≤ 1 / (SC192 : ℝ) + (xs.length : ℝ) / (SC192 : ℝ) := add_le_add h1 h2
          _ = ((xs.length : ℝ) + 1) / (SC192 : ℝ) := by ring

private theorem evalPowL_mulPowL_err (xs ys : List ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |evalPowL (mulPowL xs ys) z - evalPowL xs z * evalPowL ys z| ≤
            ((mulRawL xs ys).length : ℝ) / (SC192 : ℝ) := by
    have h1 := evalPowL_divSC192_err (mulRawL xs ys) hz
    rw [evalRawL_mul] at h1
    have heq : evalRawL xs z * evalRawL ys z / ((SC192 : ℝ) * (SC192 : ℝ)) =
            evalPowL xs z * evalPowL ys z := by unfold evalPowL; ring
    rwa [heq] at h1

private theorem evalRawL_eq_sum (xs : List ℤ) (z : ℝ) :
        evalRawL xs z = ∑ k ∈ Finset.range xs.length, (xs.getD k 0 : ℝ) * z ^ k := by
    induction xs with
    | nil => simp [evalRawL]
    | cons x xs ih =>
        simp only [evalRawL, List.length_cons, Finset.sum_range_succ', pow_zero, mul_one,
            List.getD_cons_zero, List.getD_cons_succ, ih, Finset.mul_sum]
        rw [add_comm]
        congr 1
        refine Finset.sum_congr rfl fun k _ => by rw [pow_succ']; ring


private def eCoeff (k : ℕ) :=
    ((-1 : ℤ)^k * SC192Z) / ((2^k * k.factorial : ℕ) : ℤ)

private def eTerms : ℕ → List ℤ
    | 0 => []
    | n + 1 => eTerms n ++ [eCoeff n, 0]

def eNegZ := eTerms 20

private theorem eTerms_eval (z : ℝ) (n : ℕ) :
        evalPowL (eTerms n) z = ∑ k ∈ Finset.range n,
            (eCoeff k : ℝ) / (SC192 : ℝ) * z^(2*k) := by
    have append (a b : List ℤ) : evalRawL (a ++ b) z =
            evalRawL a z + z^a.length * evalRawL b z := by
        induction a with
        | nil => simp [evalRawL]
        | cons hd tl ih =>
            simp only [List.cons_append, evalRawL, ih, List.length_cons, pow_succ]
            ring
    have len (k : ℕ) : (eTerms k).length = 2*k := by
        induction k with
        | zero => rfl
        | succ k ih => simp [eTerms, ih]; omega
    induction n with
    | zero => simp [evalPowL, eTerms, evalRawL]
    | succ n ih =>
        rw [Finset.sum_range_succ, ← ih, eTerms]
        unfold evalPowL
        rw [append, len]
        simp only [evalRawL, Int.cast_zero, mul_zero, add_zero]
        ring

private theorem eNegZ_spec {z : ℝ} (hz : |z| ≤ 0.4) :
        |Real.exp (-(z^2 / 2)) - evalPowL eNegZ z| ≤
            (z^2 / 2)^20 / (Nat.factorial 20 : ℝ) * Real.exp (z^2 / 2) + 20 / (SC192 : ℝ) := by
    have ht := Witsenhausen.Anchor.Discharge.ValueFirstSheetR.exp_taylor_tail (-(z^2 / 2)) 20
    rw [abs_neg, abs_of_nonneg (by positivity : 0 ≤ z^2/2)] at ht
    refine (abs_sub_le _ _ _).trans (add_le_add ht ?_)
    rw [eNegZ, eTerms_eval, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    calc
        _ ≤ ∑ _k ∈ Finset.range 20, (1 : ℝ)/SC192 := by
            refine Finset.sum_le_sum fun k _ => ?_
            have h := int_ediv_err ((-1 : ℤ)^k * SC192Z) ↑(2^k * k.factorial : ℕ)
                (by positivity)
            have e : |(eCoeff k : ℝ) - (-1 : ℝ)^k * (SC192 : ℝ) /
                    (2^k * k.factorial)| ≤ 1 := by
                simpa only [eCoeff, SC192Z, Int.cast_mul, Int.cast_natCast, Int.cast_pow,
                    Int.cast_neg, Int.cast_one, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] using h
            have hs : (0:ℝ) < SC192 := by norm_num [SC192]
            have he : (-(z^2/2))^k / (k.factorial : ℝ) -
                    (eCoeff k : ℝ) / SC192 * z^(2*k) =
                    -((eCoeff k : ℝ) - (-1 : ℝ)^k * (SC192 : ℝ) /
                    (2^k * k.factorial)) * z^(2*k) / SC192 := by
                rw [← neg_one_mul (z^2 / 2), mul_pow, div_pow, pow_mul]
                field_simp
                ring
            rw [he, abs_div, abs_of_pos hs, abs_mul, abs_neg, abs_pow]
            exact div_le_div_of_nonneg_right (mul_le_one₀ e (by positivity)
                (pow_le_one₀ (abs_nonneg _) (by linarith))) hs.le
        _ = 20 / (SC192 : ℝ) := by simp; ring

private theorem eNegZ_spec_40 {z : ℝ} (hz : |z| ≤ 0.4) :
        |Real.exp (-(z^2 / 2)) - evalPowL eNegZ z| ≤ 1e-38 := by
    have h := eNegZ_spec hz
    have hz2 : z^2 / 2 ≤ 0.08 := by
        have := sq_abs z; nlinarith [abs_nonneg z, (abs_le.mp hz).1, (abs_le.mp hz).2]
    have hexp : Real.exp (z^2 / 2) ≤ 2 := by
        have h1 : Real.exp (z^2 / 2) ≤ Real.exp (1 / 2) := Real.exp_le_exp.mpr (by linarith)
        have h2 : Real.exp (1 / 2) ≤ 2 := by
            have h5 : Real.exp (1/2 : ℝ) * Real.exp (-(1/2 : ℝ)) = 1 := by rw [← Real.exp_add]; norm_num
            have h6 : (1/2 : ℝ) ≤ Real.exp (-(1/2 : ℝ)) := by
                have := Real.add_one_le_exp (-(1/2 : ℝ)); linarith
            nlinarith [Real.exp_pos (1/2 : ℝ)]
        linarith
    have hpow : (z^2 / 2)^20 ≤ (0.08 : ℝ)^20 := pow_le_pow_left₀ (by positivity) hz2 20
    have hsc : 20 / (SC192 : ℝ) ≤ 1e-54 := by unfold SC192; norm_num
    have hnum : (0.08 : ℝ)^20 / (Nat.factorial 20 : ℝ) * 2 ≤ 5e-39 := by norm_num [Nat.factorial]
    have hterm : (z^2 / 2)^20 / (Nat.factorial 20 : ℝ) * Real.exp (z^2 / 2) ≤
            (0.08 : ℝ)^20 / (Nat.factorial 20 : ℝ) * 2 := by
        apply mul_le_mul (div_le_div_of_nonneg_right hpow (by positivity)) hexp (Real.exp_pos _).le (by positivity)
    linarith

private def qNum (i : Fin 8) (k : Fin 77) : ℤ :=
    let b := bandState sheetRFinal i
    let tA : ℤ := if h : k.val < 75 then (sheetRInt b ⟨k.val, h⟩).1 * (16 : ℤ) ^ k.val else 0
    let tB : ℤ := if h : 1 ≤ k.val ∧ k.val ≤ 75 then
        2 * (sheetRInt b ⟨k.val - 1, by omega⟩).2.1 * (16 : ℤ) ^ (k.val - 1) * (k.val : ℤ) else 0
    let tC : ℤ := if h : 2 ≤ k.val then
        (sheetRInt b ⟨k.val - 2, by omega⟩).2.2 * (16 : ℤ) ^ (k.val - 2) * (k.val : ℤ) * ((k.val - 1 : ℕ) : ℤ) else 0
    tA + tB + tC

private def qDen (k : ℕ) : ℕ := 608 * Nat.factorial k * (sc192 * sc192)


open Lean Elab Command in
run_cmd do
    let mut rows := #[]
    for i in List.finRange 8 do
        let row := (List.finRange 77).map fun k => (phi0_192 : ℤ) * qNum i k / (qDen k : ℤ)
        let terms : Array (TSyntax `term) ← row.toArray.mapM fun a => do
            let v : TSyntax `term := quote a.natAbs
            if a < 0 then `(-$v) else pure v
        rows := rows.push (← `([$[$terms],*]))
    elabCommand (← `(def $(mkIdent `qList) : Fin 8 → List ℤ := ![$[$rows],*]))

private def qExactReal (i : Fin 8) (k : Fin 77) : ℝ :=
    phi 0 * ((qNum i k : ℝ) / (qDen k.val : ℝ))

private theorem Qpoly_eq_sum_qExact (i : Fin 8) (z : ℝ) :
        Qpoly i z = ∑ k : Fin 77, qExactReal i k * z ^ k.val := by
    unfold Qpoly
    set b := bandState sheetRFinal i
    have hsplit : (∑ m : Fin 75,
            let t := sheetRInt b m
            ((t.1 : ℝ) + 2 * (t.2.1 : ℝ) * z + (t.2.2 : ℝ) * z^2) * modeScale m.val * z ^ m.val) =
            (∑ m : Fin 75, ((sheetRInt b m).1 : ℝ) * modeScale m.val * z ^ m.val) +
            (∑ m : Fin 75, (2 * ((sheetRInt b m).2.1 : ℝ)) * modeScale m.val * z ^ (m.val + 1)) +
            (∑ m : Fin 75, ((sheetRInt b m).2.2 : ℝ) * modeScale m.val * z ^ (m.val + 2)) := by
        rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun m _ => by simp only []; rw [pow_succ, pow_succ]; ring
    dsimp only
    rw [hsplit, mul_add, mul_add, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
    -- Rewrite each of the 3 sums as a sum over Fin 77 with indicator
    have hA : (∑ m : Fin 75, (phi 0 / 608) * (((sheetRInt b m).1 : ℝ) * modeScale m.val * z ^ m.val)) =
            ∑ k : Fin 77, (if h : k.val < 75 then
                phi 0 * (((sheetRInt b ⟨k.val, h⟩).1 * (16 : ℤ) ^ k.val : ℤ) : ℝ) / (qDen k.val : ℝ) else 0) * z ^ k.val := by
        rw [Fin.sum_univ_eq_sum_range (fun k => (if h : k < 75 then
                phi 0 * (((sheetRInt b ⟨k, h⟩).1 * (16 : ℤ) ^ k : ℤ) : ℝ) / (qDen k : ℝ) else 0) * z ^ k),
            show (77 : ℕ) = 75 + 2 by rfl, Finset.sum_range_add]
        have htail : (∑ x ∈ Finset.range 2, (if h : 75 + x < 75 then
                phi 0 * (((sheetRInt b ⟨75 + x, h⟩).1 * (16 : ℤ) ^ (75 + x) : ℤ) : ℝ) / (qDen (75 + x) : ℝ) else 0) * z ^ (75 + x)) = 0 :=
            Finset.sum_eq_zero fun x _ => by rw [dif_neg (by omega), zero_mul]
        rw [htail, add_zero]
        have hl : (∑ m : Fin 75, (phi 0 / 608) * (((sheetRInt b m).1 : ℝ) * modeScale m.val * z ^ m.val)) =
                ∑ k ∈ Finset.range 75, if h : k < 75 then (phi 0 / 608) * (((sheetRInt b ⟨k, h⟩).1 : ℝ) * modeScale k * z ^ k) else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun m _ => by rw [dif_pos m.isLt]
        rw [hl]
        refine Finset.sum_congr rfl fun k hk => ?_
        have hk31 : k < 75 := Finset.mem_range.mp hk
        rw [dif_pos hk31, dif_pos hk31]
        unfold modeScale qDen; push_cast; ring
    have hB : (∑ m : Fin 75, (phi 0 / 608) * ((2 * ((sheetRInt b m).2.1 : ℝ)) * modeScale m.val * z ^ (m.val + 1))) =
            ∑ k : Fin 77, (if h : 1 ≤ k.val ∧ k.val ≤ 75 then
                phi 0 * ((2 * (sheetRInt b ⟨k.val - 1, by omega⟩).2.1 * (16 : ℤ) ^ (k.val - 1) * (k.val : ℤ) : ℤ) : ℝ) / (qDen k.val : ℝ) else 0) * z ^ k.val := by
        rw [Fin.sum_univ_eq_sum_range (fun k => (if h : 1 ≤ k ∧ k ≤ 75 then
                phi 0 * ((2 * (sheetRInt b ⟨k - 1, by omega⟩).2.1 * (16 : ℤ) ^ (k - 1) * (k : ℤ) : ℤ) : ℝ) / (qDen k : ℝ) else 0) * z ^ k),
            Finset.sum_range_succ, dif_neg (by omega), zero_mul, add_zero,
            Finset.sum_range_succ', dif_neg (by omega), zero_mul, add_zero]
        have hl : (∑ m : Fin 75, (phi 0 / 608) * ((2 * ((sheetRInt b m).2.1 : ℝ)) * modeScale m.val * z ^ (m.val + 1))) =
                ∑ k ∈ Finset.range 75, if h : k < 75 then (phi 0 / 608) * ((2 * ((sheetRInt b ⟨k, h⟩).2.1 : ℝ)) * modeScale k * z ^ (k + 1)) else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun m _ => by rw [dif_pos m.isLt]
        rw [hl]
        refine Finset.sum_congr rfl fun m hm => ?_
        have hm31 : m < 75 := Finset.mem_range.mp hm
        rw [dif_pos hm31, dif_pos (by omega)]
        simp only [Nat.add_sub_cancel]
        have hfac : ((Nat.factorial (m + 1) : ℕ) : ℝ) = ((m + 1 : ℕ) : ℝ) * (Nat.factorial m : ℝ) := by
            rw [Nat.factorial_succ]; push_cast; ring
        have hmpos : ((m + 1 : ℕ) : ℝ) ≠ 0 := by positivity
        unfold modeScale qDen; push_cast; rw [hfac]; field_simp [hmpos]; push_cast; ring
    have hC : (∑ m : Fin 75, (phi 0 / 608) * (((sheetRInt b m).2.2 : ℝ) * modeScale m.val * z ^ (m.val + 2))) =
            ∑ k : Fin 77, (if h : 2 ≤ k.val then
                phi 0 * (((sheetRInt b ⟨k.val - 2, by omega⟩).2.2 * (16 : ℤ) ^ (k.val - 2) * (k.val : ℤ) * ((k.val - 1 : ℕ) : ℤ) : ℤ) : ℝ) / (qDen k.val : ℝ) else 0) * z ^ k.val := by
        have hrhs : (∑ k : Fin 77, (if h : 2 ≤ k.val then
                phi 0 * (((sheetRInt b ⟨k.val - 2, by omega⟩).2.2 * (16 : ℤ) ^ (k.val - 2) * (k.val : ℤ) * ((k.val - 1 : ℕ) : ℤ) : ℤ) : ℝ) / (qDen k.val : ℝ) else 0) * z ^ k.val) =
                ∑ k ∈ Finset.range 77, (if h : 2 ≤ k ∧ k < 77 then
                phi 0 * (((sheetRInt b ⟨k - 2, by omega⟩).2.2 * (16 : ℤ) ^ (k - 2) * (k : ℤ) * ((k - 1 : ℕ) : ℤ) : ℤ) : ℝ) / (qDen k : ℝ) else 0) * z ^ k := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun k _ => by by_cases hk : 2 ≤ k.val <;> simp [hk, k.isLt]
        rw [hrhs,
            Finset.sum_range_succ', dif_neg (by omega), zero_mul, add_zero,
            Finset.sum_range_succ', dif_neg (by omega), zero_mul, add_zero]
        have hl : (∑ m : Fin 75, (phi 0 / 608) * (((sheetRInt b m).2.2 : ℝ) * modeScale m.val * z ^ (m.val + 2))) =
                ∑ k ∈ Finset.range 75, if h : k < 75 then (phi 0 / 608) * (((sheetRInt b ⟨k, h⟩).2.2 : ℝ) * modeScale k * z ^ (k + 2)) else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun m _ => by rw [dif_pos m.isLt]
        rw [hl]
        refine Finset.sum_congr rfl fun m hm => ?_
        have hm31 : m < 75 := Finset.mem_range.mp hm
        rw [dif_pos hm31, dif_pos (by omega)]
        have hs1 : m + 1 + 1 - 2 = m := by omega
        have hs2 : m + 1 + 1 - 1 = m + 1 := by omega
        have hfac : ((Nat.factorial (m + 1 + 1) : ℕ) : ℝ) =
                ((m + 1 + 1 : ℕ) : ℝ) * ((m + 1 : ℕ) : ℝ) * (Nat.factorial m : ℝ) := by
            rw [Nat.factorial_succ, Nat.factorial_succ]; push_cast; ring
        have hm1 : ((m + 1 : ℕ) : ℝ) ≠ 0 := by positivity
        have hm2 : ((m + 1 + 1 : ℕ) : ℝ) ≠ 0 := by positivity
        unfold modeScale qDen
        simp only [hs1, hs2]
        push_cast; rw [hfac]; field_simp [hm1, hm2]; push_cast; ring
    rw [hA, hB, hC, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    unfold qExactReal qNum
    simp only [b, Int.cast_add, add_div, mul_add, add_mul]
    congr 1; congr 1
    · split_ifs <;> ring
    · split_ifs <;> ring
    · split_ifs <;> ring

private theorem Qpoly1_eq_sum_qExact (i : Fin 8) (z : ℝ) :
        Qpoly1 i z = ∑ k : Fin 76, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * z ^ k.val := by
    have h1 := hasDerivAt_Qpoly i z
    have h2 : HasDerivAt (fun x => ∑ k : Fin 77, qExactReal i k * x ^ k.val)
            (∑ k : Fin 77, qExactReal i k * ((k.val : ℝ) * z ^ (k.val - 1))) z := by
        refine HasDerivAt.fun_sum fun k _ => ?_
        simpa using ((hasDerivAt_id z).pow k.val).const_mul (qExactReal i k)
    have hfun : Qpoly i = fun x => ∑ k : Fin 77, qExactReal i k * x ^ k.val :=
        funext (Qpoly_eq_sum_qExact i)
    rw [hfun] at h1
    have heq := h1.unique h2
    rw [heq, Fin.sum_univ_succ]
    simp only [Fin.val_zero, Nat.cast_zero, zero_mul, mul_zero, zero_add, Fin.val_succ, Nat.add_sub_cancel]
    refine Finset.sum_congr rfl fun k _ => by
        have hfin : k.succ = ⟨k.val + 1, by omega⟩ := rfl
        rw [hfin]; push_cast; ring

private theorem Qpoly2_eq_sum_qExact (i : Fin 8) (z : ℝ) :
        Qpoly2 i z = ∑ k : Fin 75, ((k.val + 2 : ℕ) : ℝ) * ((k.val + 1 : ℕ) : ℝ) *
            qExactReal i ⟨k.val + 2, by omega⟩ * z ^ k.val := by
    have h1 := hasDerivAt_Qpoly1 i z
    have h2 : HasDerivAt (fun x => ∑ k : Fin 76, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * x ^ k.val)
            (∑ k : Fin 76, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * ((k.val : ℝ) * z ^ (k.val - 1))) z := by
        refine HasDerivAt.fun_sum fun k _ => ?_
        simpa using ((hasDerivAt_id z).pow k.val).const_mul _
    have hfun : Qpoly1 i = fun x => ∑ k : Fin 76, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * x ^ k.val :=
        funext (Qpoly1_eq_sum_qExact i)
    rw [hfun] at h1
    have heq := h1.unique h2
    rw [heq, Fin.sum_univ_succ]
    simp only [Fin.val_zero, Nat.cast_zero, zero_mul, mul_zero, zero_add, Fin.val_succ, Nat.add_sub_cancel]
    refine Finset.sum_congr rfl fun k _ => by
        have : (k.val + 1 + 1 : ℕ) = k.val + 2 := by omega
        simp only [this]; push_cast; ring


set_option maxHeartbeats 10000000 in
private theorem check_qList_cert : ∀ (i : Fin 8) (k : Fin 77),
    |(phi0_192 : ℤ) * qNum i k - (qList i).getD k.val 0 * (qDen k.val : ℤ)| ≤ (qDen k.val : ℤ) ∧
    |qNum i k| ≤ 5 * (qDen k.val : ℤ) := by
    decide +kernel


private theorem qList_len (i : Fin 8) : (qList i).length = 77 := by
    fin_cases i <;> rfl

private theorem qExact_approx (i : Fin 8) (k : Fin 77) :
        |qExactReal i k - ((qList i).getD k.val 0 : ℝ) / (SC192 : ℝ)| ≤ 6e-56 := by
    have hcert := check_qList_cert i k
    have hden_pos : (0 : ℝ) < (qDen k.val : ℝ) := by
        unfold qDen sc192; positivity
    have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
    have h1 : |((phi0_192 : ℝ) / (SC192 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) -
            ((qList i).getD k.val 0 : ℝ) / (SC192 : ℝ)| ≤ 1 / (SC192 : ℝ) := by
        have hr : |((phi0_192 : ℝ) * (qNum i k : ℝ) - ((qList i).getD k.val 0 : ℝ) * (qDen k.val : ℝ))| ≤ (qDen k.val : ℝ) := by
            exact_mod_cast hcert.1
        have heq : ((phi0_192 : ℝ) / (SC192 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) -
                ((qList i).getD k.val 0 : ℝ) / (SC192 : ℝ) =
                ((phi0_192 : ℝ) * (qNum i k : ℝ) - ((qList i).getD k.val 0 : ℝ) * (qDen k.val : ℝ)) /
                ((SC192 : ℝ) * (qDen k.val : ℝ)) := by field_simp [hsc_pos.ne', hden_pos.ne']
        rw [heq, abs_div, abs_of_pos (mul_pos hsc_pos hden_pos),
            div_le_div_iff₀ (mul_pos hsc_pos hden_pos) hsc_pos]
        nlinarith
    have hmag : |(qNum i k : ℝ) / (qDen k.val : ℝ)| ≤ 5 := by
        rw [abs_div, abs_of_pos hden_pos, div_le_iff₀ hden_pos]
        exact_mod_cast hcert.2
    have h2 : |(phi 0 - (phi0_192 : ℝ) / (SC192 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ))| ≤ 5e-56 := by
        rw [abs_mul]
        calc _ ≤ 1e-56 * 5 := mul_le_mul phi0_approx hmag (abs_nonneg _) (by norm_num)
          _ = 5e-56 := by norm_num
    have hsc1 : 1 / (SC192 : ℝ) ≤ 1e-57 := by unfold SC192; norm_num
    have heq : qExactReal i k - ((qList i).getD k.val 0 : ℝ) / (SC192 : ℝ) =
            (phi 0 - (phi0_192 : ℝ) / (SC192 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) +
            (((phi0_192 : ℝ) / (SC192 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) -
             ((qList i).getD k.val 0 : ℝ) / (SC192 : ℝ)) := by unfold qExactReal; ring
    rw [heq]
    linarith [abs_add_le
        ((phi 0 - (phi0_192 : ℝ) / (SC192 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)))
        (((phi0_192 : ℝ) / (SC192 : ℝ)) * ((qNum i k : ℝ) / (qDen k.val : ℝ)) -
         ((qList i).getD k.val 0 : ℝ) / (SC192 : ℝ))]


def derivL : List ℤ → List ℤ
    | [] => []
    | _ :: xs => (xs.zipIdx 1).map fun (a, k) => (k : ℤ) * a

private def dQList (i : Fin 8) : List ℤ :=
    addL (derivL (qList i)) (0 :: scaleL (-1) (qList i))

def ddQList (i : Fin 8) : List ℤ :=
    addL (addL (derivL (derivL (qList i))) (0 :: scaleL (-2) (derivL (qList i))))
         (addL (0 :: 0 :: qList i) (scaleL (-1) (qList i)))

private def rList (i : Fin 8) : List ℤ := mulPowL eNegZ (qList i)
private def dRList (i : Fin 8) : List ℤ := mulPowL eNegZ (dQList i)
def ddRList (i : Fin 8) : List ℤ := mulPowL eNegZ (ddQList i)

private theorem evalRawL_derivL (xs : List ℤ) (z : ℝ) :
        evalRawL (derivL xs) z =
            ∑ k ∈ Finset.range (xs.length - 1), ((k + 1 : ℕ) : ℝ) * (xs.getD (k + 1) 0 : ℝ) * z ^ k := by
    cases xs with
    | nil => simp [derivL, evalRawL]
    | cons x xs =>
        rw [evalRawL_eq_sum]
        simp only [derivL, List.length_cons, Nat.add_sub_cancel, List.length_map, List.length_zipIdx]
        refine Finset.sum_congr rfl fun k hk => ?_
        have hkl : k < xs.length := Finset.mem_range.mp hk
        have hget : ((xs.zipIdx 1).map (fun (a, n) => (n : ℤ) * a)).getD k 0 =
                ((k + 1 : ℕ) : ℤ) * xs.getD k 0 := by
            have h1 : k < ((xs.zipIdx 1).map (fun (a, n) => (n : ℤ) * a)).length := by simpa using hkl
            rw [list_getD_eq _ _ h1, List.getElem_map, List.getElem_zipIdx]
            have h2 : xs[k] = xs.getD k 0 := (list_getD_eq _ _ hkl).symm
            rw [h2]; push_cast; ring
        rw [hget, List.getD_cons_succ]; push_cast; ring

private theorem Qpoly_list_err (i : Fin 8) {z : ℝ} (hz : |z| ≤ 0.4) :
        |Qpoly i z - evalPowL (qList i) z| ≤ (6e-56 : ℝ) * (1 / (1 - |z|)) := by
    rw [Qpoly_eq_sum_qExact, evalPowL, evalRawL_eq_sum, qList_len]
    have hlhs : (∑ k : Fin 77, qExactReal i k * z ^ k.val) =
            ∑ k ∈ Finset.range 77, (if h : k < 77 then qExactReal i ⟨k, h⟩ * z ^ k else 0) := by
        rw [← Fin.sum_univ_eq_sum_range]
        exact Finset.sum_congr rfl fun k _ => by rw [dif_pos k.isLt]
    rw [hlhs]
    have hrhs : (∑ k ∈ Finset.range 77, (((qList i).getD k 0 : ℝ) * z ^ k)) / (SC192 : ℝ) =
            ∑ k ∈ Finset.range 77, (((qList i).getD k 0 : ℝ) / (SC192 : ℝ)) * z ^ k := by
        rw [Finset.sum_div]; refine Finset.sum_congr rfl fun k _ => by ring
    rw [hrhs, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have hterm : ∀ k ∈ Finset.range 77,
            |(if h : k < 77 then qExactReal i ⟨k, h⟩ * z ^ k else 0) -
                ((qList i).getD k 0 : ℝ) / (SC192 : ℝ) * z ^ k| ≤ (6e-56 : ℝ) * |z| ^ k := by
        intro k hk
        have hk33 : k < 77 := Finset.mem_range.mp hk
        rw [dif_pos hk33, ← sub_mul, abs_mul, abs_pow]
        exact mul_le_mul_of_nonneg_right (qExact_approx i ⟨k, hk33⟩) (pow_nonneg (abs_nonneg _) _)
    refine (Finset.sum_le_sum hterm).trans ?_
    rw [← Finset.mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
    have hlt : |z| < 1 := by linarith
    have hgeom := geom_sum_eq (ne_of_lt hlt) 77
    have h1 : 0 ≤ 1 - |z| := by linarith
    have h2 : (|z| ^ 77 - 1) / (|z| - 1) = (1 - |z| ^ 77) / (1 - |z|) := by
        field_simp [(sub_ne_zero.mpr (ne_of_lt hlt)), (sub_ne_zero.mpr (ne_of_gt hlt))]; ring
    rw [hgeom, h2]
    exact div_le_div_of_nonneg_right (by linarith [pow_nonneg (abs_nonneg z) 77]) h1

private theorem Qpoly1_list_err (i : Fin 8) {z : ℝ} (hz : |z| ≤ 0.4) :
        |Qpoly1 i z - evalPowL (derivL (qList i)) z| ≤ (6e-56 : ℝ) * (1 / (1 - |z|)^2) := by
    rw [Qpoly1_eq_sum_qExact, evalPowL, evalRawL_derivL, qList_len]
    have h32 : 77 - 1 = 76 := rfl
    rw [h32, Finset.sum_div]
    have hlhs : (∑ k : Fin 76, ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 1, by omega⟩ * z ^ k.val) =
            ∑ k ∈ Finset.range 76, (if h : k < 76 then ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 1, by omega⟩ * z ^ k else 0) := by
        rw [← Fin.sum_univ_eq_sum_range]
        exact Finset.sum_congr rfl fun k _ => by rw [dif_pos k.isLt]
    rw [hlhs]
    rw [← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have hterm : ∀ k ∈ Finset.range 76,
            |(if h : k < 76 then ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 1, by omega⟩ * z ^ k else 0) -
                ((k + 1 : ℕ) : ℝ) * ((qList i).getD (k + 1) 0 : ℝ) * z ^ k / (SC192 : ℝ)| ≤
            (6e-56 : ℝ) * (((k + 1 : ℕ) : ℝ) * |z| ^ k) := by
        intro k hk
        have hk32 : k < 76 := Finset.mem_range.mp hk
        rw [dif_pos hk32]
        have heq : ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 1, by omega⟩ * z ^ k -
                ((k + 1 : ℕ) : ℝ) * ((qList i).getD (k + 1) 0 : ℝ) * z ^ k / (SC192 : ℝ) =
                (qExactReal i ⟨k + 1, by omega⟩ - ((qList i).getD (k + 1) 0 : ℝ) / (SC192 : ℝ)) *
                (((k + 1 : ℕ) : ℝ) * z ^ k) := by ring
        have hk1 : |((k + 1 : ℕ) : ℝ)| = ((k + 1 : ℕ) : ℝ) := abs_of_nonneg (Nat.cast_nonneg _)
        rw [heq, abs_mul, abs_mul, abs_pow, hk1]
        exact mul_le_mul_of_nonneg_right (qExact_approx i ⟨k + 1, by omega⟩) (mul_nonneg (Nat.cast_nonneg _) (pow_nonneg (abs_nonneg _) _))
    refine (Finset.sum_le_sum hterm).trans ?_
    rw [← Finset.mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
    -- ∑_{k=0}^{75} (k+1) * r^k <= 1 / (1 - r)^2 for 0 <= r < 1
    set r := |z|
    have hr0 : 0 ≤ r := abs_nonneg z
    have hr1 : 0 < 1 - r := by linarith
    have hsq : (1 - r)^2 * ∑ k ∈ Finset.range 76, ((k + 1 : ℕ) : ℝ) * r ^ k ≤ 1 := by
        have hmul : ∀ n : ℕ, (1 - r) * ∑ k ∈ Finset.range n, ((k + 1 : ℕ) : ℝ) * r ^ k =
                (∑ k ∈ Finset.range n, r ^ k) - (n : ℝ) * r ^ n := by
            intro n; induction n with
            | zero => simp
            | succ n ih =>
                rw [Finset.sum_range_succ, mul_add, ih, Finset.sum_range_succ, pow_succ]
                push_cast; ring
        rw [sq, mul_assoc, hmul 76, mul_sub]
        have hgeom : (1 - r) * ∑ k ∈ Finset.range 76, r ^ k = 1 - r ^ 76 := by
            have := geom_sum_eq (ne_of_lt (show r < 1 by linarith)) 76
            rw [this]; field_simp [hr1.ne', (show r - 1 ≠ 0 by linarith)]; ring
        rw [hgeom]
        have hnn : 0 ≤ r ^ 76 + (1 - r) * ((76 : ℝ) * r ^ 76) := by positivity
        push_cast; linarith only [hnn]
    exact (le_div_iff₀ (sq_pos_of_pos hr1)).mpr (by rw [mul_comm]; exact hsq)

private theorem Qpoly2_list_err (i : Fin 8) {z : ℝ} (hz : |z| ≤ 0.4) :
        |Qpoly2 i z - evalPowL (derivL (derivL (qList i))) z| ≤ (6e-56 : ℝ) * 100 := by
    rw [Qpoly2_eq_sum_qExact, evalPowL, evalRawL_derivL]
    have hlen : (derivL (qList i)).length = 76 := by
        have h := qList_len i
        cases hq : qList i with
        | nil => rw [hq] at h; simp at h
        | cons a as => rw [hq] at h; simp [derivL] at h ⊢; omega
    rw [hlen]
    have h31 : 76 - 1 = 75 := rfl
    rw [h31, Finset.sum_div]
    have hlhs : (∑ k : Fin 75, ((k.val + 2 : ℕ) : ℝ) * ((k.val + 1 : ℕ) : ℝ) * qExactReal i ⟨k.val + 2, by omega⟩ * z ^ k.val) =
            ∑ k ∈ Finset.range 75, (if h : k < 75 then ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 2, by omega⟩ * z ^ k else 0) := by
        rw [← Fin.sum_univ_eq_sum_range]
        exact Finset.sum_congr rfl fun k _ => by rw [dif_pos k.isLt]
    rw [hlhs, ← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    have hget_d (k : ℕ) (hk : k < 75) : (derivL (qList i)).getD (k + 1) 0 =
            ((k + 2 : ℕ) : ℤ) * (qList i).getD (k + 2) 0 := by
        have hql := qList_len i
        cases hq : qList i with
        | nil => rw [hq] at hql; simp at hql
        | cons a as =>
            rw [hq] at hql; simp only [List.length_cons] at hql
            have hk1 : k + 1 < as.length := by omega
            have h1 : k + 1 < ((as.zipIdx 1).map (fun (x, n) => (n : ℤ) * x)).length := by simpa using hk1
            simp only [derivL]
            rw [list_getD_eq _ _ h1, List.getElem_map, List.getElem_zipIdx]
            have h2 : as[k + 1] = as.getD (k + 1) 0 := (list_getD_eq _ _ hk1).symm
            rw [h2, List.getD_cons_succ]; push_cast; ring
    have hterm : ∀ k ∈ Finset.range 75,
            |(if h : k < 75 then ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 2, by omega⟩ * z ^ k else 0) -
                ((k + 1 : ℕ) : ℝ) * (((derivL (qList i)).getD (k + 1) 0 : ℝ)) * z ^ k / (SC192 : ℝ)| ≤
            (6e-56 : ℝ) * (((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * (0.4 : ℝ) ^ k) := by
        intro k hk
        have hk31 : k < 75 := Finset.mem_range.mp hk
        rw [dif_pos hk31, hget_d k hk31]
        have heq : ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * qExactReal i ⟨k + 2, by omega⟩ * z ^ k -
                ((k + 1 : ℕ) : ℝ) * ((((k + 2 : ℕ) : ℤ) * (qList i).getD (k + 2) 0 : ℤ) : ℝ) * z ^ k / (SC192 : ℝ) =
                (qExactReal i ⟨k + 2, by omega⟩ - ((qList i).getD (k + 2) 0 : ℝ) / (SC192 : ℝ)) *
                (((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * z ^ k) := by push_cast; ring
        have hk2 : |((k + 2 : ℕ) : ℝ)| = ((k + 2 : ℕ) : ℝ) := abs_of_nonneg (Nat.cast_nonneg _)
        have hk1 : |((k + 1 : ℕ) : ℝ)| = ((k + 1 : ℕ) : ℝ) := abs_of_nonneg (Nat.cast_nonneg _)
        rw [heq, abs_mul, abs_mul, abs_mul, abs_pow, hk2, hk1]
        have hp : |z| ^ k ≤ (0.4 : ℝ) ^ k := pow_le_pow_left₀ (abs_nonneg _) hz k
        have hnn1 : 0 ≤ ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) := mul_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _)
        exact mul_le_mul (qExact_approx i ⟨k + 2, by omega⟩)
            (mul_le_mul_of_nonneg_left hp hnn1) (mul_nonneg hnn1 (pow_nonneg (abs_nonneg _) _)) (by norm_num)
    refine (Finset.sum_le_sum hterm).trans ?_
    rw [← Finset.mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
    -- ∑_{k=0}^{74} (k+2)*(k+1)*0.4^k <= 2 / (1 - 0.4)^3 < 8 <= 100
    have h1 : ∀ k ∈ Finset.range 75, ((k + 2 : ℕ) : ℝ) * ((k + 1 : ℕ) : ℝ) * (0.4 : ℝ) ^ k ≤
            3 * (0.85 : ℝ) ^ k := by
        intro k _
        have hpoly_all : ∀ n : ℕ, ((n + 2 : ℕ) : ℝ) * ((n + 1 : ℕ) : ℝ) * (0.4 / 0.85 : ℝ) ^ n ≤ 3 := by
            intro n; induction n with
            | zero => norm_num
            | succ k ih =>
                cases k with
                | zero => norm_num
                | succ m =>
                    have hrat : ((m + 2 + 2 : ℕ) : ℝ) * (0.4 / 0.85 : ℝ) ≤ ((m + 2 : ℕ) : ℝ) := by
                        have hm : (0 : ℝ) ≤ (m : ℝ) := Nat.cast_nonneg m
                        push_cast; linarith
                    have hstep := mul_le_mul_of_nonneg_right hrat
                        (show 0 ≤ ((m + 1 + 2 : ℕ) : ℝ) * (0.4 / 0.85 : ℝ) ^ (m + 1) by positivity)
                    have hr : ((m + 1 + 1 + 2 : ℕ) : ℝ) * ((m + 1 + 1 + 1 : ℕ) : ℝ) * (0.4 / 0.85 : ℝ) ^ (m + 1 + 1) ≤
                            ((m + 1 + 2 : ℕ) : ℝ) * ((m + 1 + 1 : ℕ) : ℝ) * (0.4 / 0.85 : ℝ) ^ (m + 1) := by
                        rw [pow_succ]
                        have hL : ((m + 1 + 1 + 2 : ℕ) : ℝ) * ((m + 1 + 1 + 1 : ℕ) : ℝ) * ((0.4 / 0.85 : ℝ) ^ (m + 1) * (0.4 / 0.85)) =
                                ((m + 2 + 2 : ℕ) : ℝ) * (0.4 / 0.85) * (((m + 1 + 2 : ℕ) : ℝ) * (0.4 / 0.85 : ℝ) ^ (m + 1)) := by
                            push_cast; ring
                        have hR : ((m + 2 : ℕ) : ℝ) * (((m + 1 + 2 : ℕ) : ℝ) * (0.4 / 0.85 : ℝ) ^ (m + 1)) =
                                ((m + 1 + 2 : ℕ) : ℝ) * ((m + 1 + 1 : ℕ) : ℝ) * (0.4 / 0.85 : ℝ) ^ (m + 1) := by
                            push_cast; ring
                        linarith only [hstep, hL, hR]
                    linarith only [hr, ih]
        have hpoly := hpoly_all k
        have hpos : (0 : ℝ) < (0.85 : ℝ) ^ k := by positivity
        have := mul_le_mul_of_nonneg_right hpoly hpos.le
        rwa [mul_assoc, ← mul_pow, div_mul_cancel₀ _ (by norm_num : (0.85 : ℝ) ≠ 0)] at this
    refine (Finset.sum_le_sum h1).trans ?_
    rw [← Finset.mul_sum]
    have hgeom : (∑ k ∈ Finset.range 75, (0.85 : ℝ) ^ k) ≤ 1 / (1 - 0.85) := by
        rw [geom_sum_eq (by norm_num : (0.85 : ℝ) ≠ 1)]
        have hp : 0 ≤ (0.85 : ℝ) ^ 75 := by positivity
        linarith
    linarith


private def absSumL : List ℤ → ℕ
    | [] => 0
    | a :: as => a.natAbs + absSumL as

private theorem abs_evalPowL_le (xs : List ℤ) {z : ℝ} (hz : |z| ≤ 1) :
        |evalPowL xs z| ≤ (absSumL xs : ℝ) / (SC192 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
    unfold evalPowL
    rw [abs_div, abs_of_pos hsc_pos]
    refine div_le_div_of_nonneg_right ?_ hsc_pos.le
    induction xs with
    | nil => simp [evalRawL, absSumL]
    | cons a as ih =>
        simp only [evalRawL, absSumL, Nat.cast_add]
        have h1 : |(a : ℝ)| = (a.natAbs : ℝ) := abs_int_cast a
        have h2 : |z * evalRawL as z| ≤ (absSumL as : ℝ) := by
            rw [abs_mul]
            calc |z| * |evalRawL as z| ≤ 1 * (absSumL as : ℝ) := mul_le_mul hz ih (abs_nonneg _) (by norm_num)
              _ = (absSumL as : ℝ) := one_mul _
        linarith [abs_add_le (a : ℝ) (z * evalRawL as z)]

private theorem check_Q_l1 : ∀ i : Fin 8,
        absSumL (qList i) ≤ 20 * SC192 ∧
        absSumL (dQList i) ≤ 200 * SC192 ∧
        absSumL (ddQList i) ≤ 5000 * SC192 ∧
        (mulRawL eNegZ (qList i)).length ≤ 128 ∧
        (mulRawL eNegZ (dQList i)).length ≤ 128 ∧
        (mulRawL eNegZ (ddQList i)).length ≤ 128 := by
    decide +kernel

private theorem Rfun_rList_15 (ok : ValueSecondSheetR.Checked) (i : Fin 8) {z : ℝ} (hz : |z| ≤ 0.15) :
        |Rfun (large.coeff i (0 : Fin 26) + z) - evalPowL (rList i) z| ≤ 1e-29 := by
    have hspec := (sheetR_final_spec_40 ok i z (by linarith)).1
    have hq := Qpoly_list_err i (by linarith : |z| ≤ 0.4)
    have he := eNegZ_spec_40 (by linarith : |z| ≤ 0.4)
    have hmul := evalPowL_mulPowL_err eNegZ (qList i) (by linarith : |z| ≤ 1)
    have hq_b : |evalPowL (qList i) z| ≤ 20 := by
        have h1 := abs_evalPowL_le (qList i) (by linarith : |z| ≤ 1)
        have h2 : (absSumL (qList i) : ℝ) ≤ 20 * (SC192 : ℝ) := by exact_mod_cast (check_Q_l1 i).1
        have hsc : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
        linarith [(div_le_iff₀ hsc).mpr h2]
    have hexp_le : Real.exp (-(z^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg z])
    have hexp_nn : 0 ≤ Real.exp (-(z^2 / 2)) := (Real.exp_pos _).le
    have hlen : ((mulRawL eNegZ (qList i)).length : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by
        have h1 : ((mulRawL eNegZ (qList i)).length : ℝ) ≤ 128 := by exact_mod_cast (check_Q_l1 i).2.2.2.1
        have h2 : (128 : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by unfold SC192; norm_num
        linarith [div_le_div_of_nonneg_right h1 (show (0 : ℝ) ≤ SC192 by norm_num [SC192])]
    have hdenom : 1 / (1 - |z|) ≤ 1.2 := by
        rw [div_le_iff₀ (by linarith : 0 < 1 - |z|)]; linarith
    have hq_num : |Qpoly i z - evalPowL (qList i) z| ≤ 2e-50 := by nlinarith
    have hRpoly_err : |Rpoly i z - evalPowL (rList i) z| ≤ 3e-36 := by
        have heq : Rpoly i z - evalPowL (rList i) z =
                Real.exp (-(z^2 / 2)) * (Qpoly i z - evalPowL (qList i) z) +
                (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (qList i) z -
                (evalPowL (rList i) z - evalPowL eNegZ z * evalPowL (qList i) z) := by
            unfold Rpoly; ring
        rw [heq]
        have t1 : |Real.exp (-(z^2 / 2)) * (Qpoly i z - evalPowL (qList i) z)| ≤ 2e-50 := by
            rw [abs_mul, abs_of_nonneg hexp_nn]; nlinarith [abs_nonneg (Qpoly i z - evalPowL (qList i) z)]
        have t2 : |(Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (qList i) z| ≤ 2e-37 := by
            rw [abs_mul]
            calc _ ≤ 1e-38 * 20 := mul_le_mul he hq_b (abs_nonneg _) (by norm_num)
              _ = 2e-37 := by norm_num
        unfold rList at hmul ⊢
        linarith [abs_sub (Real.exp (-(z^2 / 2)) * (Qpoly i z - evalPowL (qList i) z) +
            (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (qList i) z)
            (evalPowL (mulPowL eNegZ (qList i)) z - evalPowL eNegZ z * evalPowL (qList i) z),
            abs_add_le (Real.exp (-(z^2 / 2)) * (Qpoly i z - evalPowL (qList i) z))
            ((Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (qList i) z)]
    have htri := abs_add_le (Rfun (large.coeff i (0 : Fin 26) + z) - Rpoly i z) (Rpoly i z - evalPowL (rList i) z)
    rw [sub_add_sub_cancel] at htri
    linarith

private theorem dQList_eval (i : Fin 8) (z : ℝ) :
        evalPowL (dQList i) z = evalPowL (derivL (qList i)) z - z * evalPowL (qList i) z := by
    unfold dQList evalPowL
    rw [evalRawL_add, evalRawL, evalRawL_scale]
    simp only [Int.cast_zero, zero_add, Int.cast_neg, Int.cast_one]; ring

private theorem ddQList_eval (i : Fin 8) (z : ℝ) :
        evalPowL (ddQList i) z = evalPowL (derivL (derivL (qList i))) z -
            2 * z * evalPowL (derivL (qList i)) z + (z^2 - 1) * evalPowL (qList i) z := by
    unfold ddQList evalPowL
    rw [evalRawL_add, evalRawL_add, evalRawL_add, evalRawL, evalRawL_scale,
        evalRawL, evalRawL, evalRawL_scale]
    simp only [Int.cast_zero, zero_add, Int.cast_neg, Int.cast_ofNat, Int.cast_one]; ring

private theorem Rfun1_dRList_40 (ok : ValueSecondSheetR.Checked) (i : Fin 8) {z : ℝ} (hz : |z| ≤ 0.4) :
        |Rfun1 (large.coeff i (0 : Fin 26) + z) - evalPowL (dRList i) z| ≤ 4e-29 := by
    have hspec := (sheetR_final_spec_40 ok i z hz).2.1
    have hq0 := Qpoly_list_err i hz
    have hq1 := Qpoly1_list_err i hz
    have he := eNegZ_spec_40 hz
    have hmul := evalPowL_mulPowL_err eNegZ (dQList i) (by linarith : |z| ≤ 1)
    have hdq_b : |evalPowL (dQList i) z| ≤ 200 := by
        have h1 := abs_evalPowL_le (dQList i) (by linarith : |z| ≤ 1)
        have h2 : (absSumL (dQList i) : ℝ) ≤ 200 * (SC192 : ℝ) := by exact_mod_cast (check_Q_l1 i).2.1
        have hsc : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
        linarith [(div_le_iff₀ hsc).mpr h2]
    have hexp_le : Real.exp (-(z^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg z])
    have hexp_nn : 0 ≤ Real.exp (-(z^2 / 2)) := (Real.exp_pos _).le
    have hlen : ((mulRawL eNegZ (dQList i)).length : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by
        have h1 : ((mulRawL eNegZ (dQList i)).length : ℝ) ≤ 128 := by exact_mod_cast (check_Q_l1 i).2.2.2.2.1
        have h2 : (128 : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by unfold SC192; norm_num
        linarith [div_le_div_of_nonneg_right h1 (show (0 : ℝ) ≤ SC192 by norm_num [SC192])]
    have hd1 : 1 / (1 - |z|) ≤ 2 := by rw [div_le_iff₀ (by linarith : 0 < 1 - |z|)]; linarith
    have hd2 : 1 / (1 - |z|)^2 ≤ 3 := by rw [div_le_iff₀ (by nlinarith : 0 < (1 - |z|)^2)]; nlinarith
    have hdq_err : |(Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z| ≤ 1e-49 := by
        rw [dQList_eval]
        have heq : (Qpoly1 i z - z * Qpoly i z) - (evalPowL (derivL (qList i)) z - z * evalPowL (qList i) z) =
                (Qpoly1 i z - evalPowL (derivL (qList i)) z) - z * (Qpoly i z - evalPowL (qList i) z) := by ring
        rw [heq]
        have tz : |z * (Qpoly i z - evalPowL (qList i) z)| ≤ 0.4 * ((6e-56 : ℝ) * 2) := by
            rw [abs_mul]; exact mul_le_mul hz (by nlinarith) (abs_nonneg _) (by norm_num)
        linarith [abs_sub (Qpoly1 i z - evalPowL (derivL (qList i)) z) (z * (Qpoly i z - evalPowL (qList i) z))]
    have hR1_err : |Rpoly1 i z - evalPowL (dRList i) z| ≤ 1e-35 := by
        have heq : Rpoly1 i z - evalPowL (dRList i) z =
                Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z) +
                (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z -
                (evalPowL (dRList i) z - evalPowL eNegZ z * evalPowL (dQList i) z) := by
            unfold Rpoly1; ring
        rw [heq]
        have t1 : |Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z)| ≤ 1e-49 := by
            rw [abs_mul, abs_of_nonneg hexp_nn]; nlinarith [abs_nonneg ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z)]
        have t2 : |(Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z| ≤ 2e-36 := by
            rw [abs_mul]
            calc _ ≤ 1e-38 * 200 := mul_le_mul he hdq_b (abs_nonneg _) (by norm_num)
              _ = 2e-36 := by norm_num
        unfold dRList at hmul ⊢
        linarith [abs_sub (Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z) +
            (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z)
            (evalPowL (mulPowL eNegZ (dQList i)) z - evalPowL eNegZ z * evalPowL (dQList i) z),
            abs_add_le (Real.exp (-(z^2 / 2)) * ((Qpoly1 i z - z * Qpoly i z) - evalPowL (dQList i) z))
            ((Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (dQList i) z)]
    have htri := abs_add_le (Rfun1 (large.coeff i (0 : Fin 26) + z) - Rpoly1 i z) (Rpoly1 i z - evalPowL (dRList i) z)
    rw [sub_add_sub_cancel] at htri
    linarith

theorem Rfun2_ddRList_40 (ok : ValueSecondSheetR.Checked) (i : Fin 8) {z : ℝ} (hz : |z| ≤ 0.4) :
        |Rfun2 (large.coeff i (0 : Fin 26) + z) - evalPowL (ddRList i) z| ≤ 1e-10 := by
    have hspec := (sheetR_final_spec_40 ok i z hz).2.2
    have hq0 := Qpoly_list_err i hz
    have hq1 := Qpoly1_list_err i hz
    have hq2 := Qpoly2_list_err i hz
    have he := eNegZ_spec_40 hz
    have hmul := evalPowL_mulPowL_err eNegZ (ddQList i) (by linarith : |z| ≤ 1)
    have hddq_b : |evalPowL (ddQList i) z| ≤ 5000 := by
        have h1 := abs_evalPowL_le (ddQList i) (by linarith : |z| ≤ 1)
        have h2 : (absSumL (ddQList i) : ℝ) ≤ 5000 * (SC192 : ℝ) := by exact_mod_cast (check_Q_l1 i).2.2.1
        have hsc : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
        linarith [(div_le_iff₀ hsc).mpr h2]
    have hexp_le : Real.exp (-(z^2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg z])
    have hexp_nn : 0 ≤ Real.exp (-(z^2 / 2)) := (Real.exp_pos _).le
    have hlen : ((mulRawL eNegZ (ddQList i)).length : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by
        have h1 : ((mulRawL eNegZ (ddQList i)).length : ℝ) ≤ 128 := by exact_mod_cast (check_Q_l1 i).2.2.2.2.2
        have h2 : (128 : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by unfold SC192; norm_num
        linarith [div_le_div_of_nonneg_right h1 (show (0 : ℝ) ≤ SC192 by norm_num [SC192])]
    have hd1 : 1 / (1 - |z|) ≤ 2 := by rw [div_le_iff₀ (by linarith : 0 < 1 - |z|)]; linarith
    have hd2 : 1 / (1 - |z|)^2 ≤ 3 := by rw [div_le_iff₀ (by nlinarith : 0 < (1 - |z|)^2)]; nlinarith
    have hddq_err : |(Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z| ≤ 1e-47 := by
        rw [ddQList_eval]
        have heq : (Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) -
                (evalPowL (derivL (derivL (qList i))) z - 2 * z * evalPowL (derivL (qList i)) z + (z^2 - 1) * evalPowL (qList i) z) =
                (Qpoly2 i z - evalPowL (derivL (derivL (qList i))) z) -
                2 * z * (Qpoly1 i z - evalPowL (derivL (qList i)) z) +
                (z^2 - 1) * (Qpoly i z - evalPowL (qList i) z) := by ring
        rw [heq]
        have t1 : |2 * z * (Qpoly1 i z - evalPowL (derivL (qList i)) z)| ≤ 1 * ((6e-56 : ℝ) * 3) := by
            rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
            exact mul_le_mul (by linarith) (by nlinarith) (abs_nonneg _) (by norm_num)
        have hz21 : |z^2 - 1| ≤ 1 := by
            rw [abs_le]; constructor <;> nlinarith [sq_abs z, (abs_le.mp hz).1, (abs_le.mp hz).2]
        have t2 : |(z^2 - 1) * (Qpoly i z - evalPowL (qList i) z)| ≤ 1 * ((6e-56 : ℝ) * 2) := by
            rw [abs_mul]; exact mul_le_mul hz21 (by nlinarith) (abs_nonneg _) (by norm_num)
        have htri1 := abs_add_le ((Qpoly2 i z - evalPowL (derivL (derivL (qList i))) z) -
            2 * z * (Qpoly1 i z - evalPowL (derivL (qList i)) z))
            ((z^2 - 1) * (Qpoly i z - evalPowL (qList i) z))
        have htri2 := abs_sub (Qpoly2 i z - evalPowL (derivL (derivL (qList i))) z)
            (2 * z * (Qpoly1 i z - evalPowL (derivL (qList i)) z))
        linarith only [htri1, htri2, hq2, t1, t2]
    have hR2_err : |Rpoly2 i z - evalPowL (ddRList i) z| ≤ 1e-34 := by
        have heq : Rpoly2 i z - evalPowL (ddRList i) z =
                Real.exp (-(z^2 / 2)) * ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z) +
                (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (ddQList i) z -
                (evalPowL (ddRList i) z - evalPowL eNegZ z * evalPowL (ddQList i) z) := by
            unfold Rpoly2; ring
        rw [heq]
        have t1 : |Real.exp (-(z^2 / 2)) * ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z)| ≤ 1e-47 := by
            rw [abs_mul, abs_of_nonneg hexp_nn]; nlinarith [abs_nonneg ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z)]
        have t2 : |(Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (ddQList i) z| ≤ 5e-35 := by
            rw [abs_mul]
            calc _ ≤ 1e-38 * 5000 := mul_le_mul he hddq_b (abs_nonneg _) (by norm_num)
              _ = 5e-35 := by norm_num
        unfold ddRList at hmul ⊢
        have htA := abs_sub (Real.exp (-(z^2 / 2)) * ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z) +
            (Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (ddQList i) z)
            (evalPowL (mulPowL eNegZ (ddQList i)) z - evalPowL eNegZ z * evalPowL (ddQList i) z)
        have htB := abs_add_le (Real.exp (-(z^2 / 2)) * ((Qpoly2 i z - 2 * z * Qpoly1 i z + (z^2 - 1) * Qpoly i z) - evalPowL (ddQList i) z))
            ((Real.exp (-(z^2 / 2)) - evalPowL eNegZ z) * evalPowL (ddQList i) z)
        linarith only [htA, htB, t1, t2, hmul, hlen]
    have htri := abs_add_le (Rfun2 (large.coeff i (0 : Fin 26) + z) - Rpoly2 i z) (Rpoly2 i z - evalPowL (ddRList i) z)
    rw [sub_add_sub_cancel] at htri
    linarith only [htri, hspec, hR2_err]

private def evalPowAtE28 (cs : List ℤ) (zInt : ℤ) : ℤ :=
    match cs with
    | [] => 0
    | a :: as => a + (zInt * evalPowAtE28 as zInt) / (E28N : ℤ)

private theorem evalPowAtE28_spec (cs : List ℤ) (zInt : ℤ) (hz : |zInt| ≤ (E28N : ℤ)) :
        |(evalPowAtE28 cs zInt : ℝ) / (SC192 : ℝ) - evalPowL cs ((zInt : ℝ) / (E28N : ℝ))| ≤
            (cs.length : ℝ) / (SC192 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
    have hE_pos : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
    have hz_le : |(zInt : ℝ) / (E28N : ℝ)| ≤ 1 := by
        rw [abs_div, abs_of_pos hE_pos, div_le_one hE_pos]; exact_mod_cast hz
    unfold evalPowL
    induction cs with
    | nil => simp [evalPowAtE28, evalRawL]
    | cons a as ih =>
        set q := evalPowAtE28 as zInt
        have hdiv : |(((zInt * q) / (E28N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E28N : ℝ)) * (q : ℝ)| ≤ 1 := by
            have hmod := Int.mul_ediv_add_emod (zInt * q) (E28N : ℤ)
            have hrem0 : 0 ≤ (zInt * q) % (E28N : ℤ) := Int.emod_nonneg _ (by unfold E28N; decide)
            have hrem1 : (zInt * q) % (E28N : ℤ) < (E28N : ℤ) := Int.emod_lt_of_pos _ (by unfold E28N; decide)
            have hmod_r : (E28N : ℝ) * (((zInt * q) / (E28N : ℤ) : ℤ) : ℝ) +
                    (((zInt * q) % (E28N : ℤ) : ℤ) : ℝ) = (zInt : ℝ) * (q : ℝ) := by
                have : (((E28N : ℤ) * ((zInt * q) / (E28N : ℤ)) + (zInt * q) % (E28N : ℤ) : ℤ) : ℝ) =
                    ((zInt * q : ℤ) : ℝ) := by exact_mod_cast hmod
                simpa using this
            have hr0 : (0 : ℝ) ≤ (((zInt * q) % (E28N : ℤ) : ℤ) : ℝ) := by exact_mod_cast hrem0
            have hr1 : (((zInt * q) % (E28N : ℤ) : ℤ) : ℝ) ≤ (E28N : ℝ) := by exact_mod_cast hrem1.le
            have heq : (((zInt * q) / (E28N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E28N : ℝ)) * (q : ℝ) =
                    -((((zInt * q) % (E28N : ℤ) : ℤ) : ℝ) / (E28N : ℝ)) := by
                field_simp [hE_pos.ne']; linarith
            rw [heq, abs_neg, abs_of_nonneg (div_nonneg hr0 hE_pos.le)]
            exact (div_le_one hE_pos).mpr hr1
        have hstep : (evalPowAtE28 (a :: as) zInt : ℝ) / (SC192 : ℝ) -
                evalRawL (a :: as) ((zInt : ℝ) / (E28N : ℝ)) / (SC192 : ℝ) =
                ((((zInt * q) / (E28N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E28N : ℝ)) * (q : ℝ)) / (SC192 : ℝ) +
                ((zInt : ℝ) / (E28N : ℝ)) * ((q : ℝ) / (SC192 : ℝ) - evalRawL as ((zInt : ℝ) / (E28N : ℝ)) / (SC192 : ℝ)) := by
            simp only [evalPowAtE28, evalRawL, Int.cast_add, q]; ring
        rw [hstep]
        have h1 : |((((zInt * q) / (E28N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E28N : ℝ)) * (q : ℝ)) / (SC192 : ℝ)| ≤
                1 / (SC192 : ℝ) := by
            rw [abs_div, abs_of_pos hsc_pos]; exact div_le_div_of_nonneg_right hdiv hsc_pos.le
        have h2 : |((zInt : ℝ) / (E28N : ℝ)) * ((q : ℝ) / (SC192 : ℝ) -
                evalRawL as ((zInt : ℝ) / (E28N : ℝ)) / (SC192 : ℝ))| ≤ (as.length : ℝ) / (SC192 : ℝ) := by
            rw [abs_mul]
            calc _ ≤ 1 * ((as.length : ℝ) / (SC192 : ℝ)) := mul_le_mul hz_le ih (abs_nonneg _) (by norm_num)
              _ = (as.length : ℝ) / (SC192 : ℝ) := one_mul _
        simp only [List.length_cons, Nat.cast_add, Nat.cast_one, add_div]
        have htri := abs_add_le
            (((((zInt * q) / (E28N : ℤ) : ℤ) : ℝ) - ((zInt : ℝ) / (E28N : ℝ)) * (q : ℝ)) / (SC192 : ℝ))
            (((zInt : ℝ) / (E28N : ℝ)) * ((q : ℝ) / (SC192 : ℝ) - evalRawL as ((zInt : ℝ) / (E28N : ℝ)) / (SC192 : ℝ)))
        linarith only [htri, h1, h2]

private theorem mode_one (n : ℕ) : Reference.mode 1 n = 1 := by
    have h := refMode_cos 0 n
    simpa [Real.cos_zero] using h

private theorem mode_neg_one (n : ℕ) : Reference.mode (-1) n = (-1 : ℝ) ^ n := by
    have h := refMode_cos Real.pi n
    rw [Real.cos_pi] at h; rw [h]; clear h
    induction n with
    | zero => simp
    | succ n ih => rw [Nat.cast_succ, add_mul, one_mul, Real.cos_add_pi, ih, pow_succ]; ring


private def cutE28 (k : Fin 7) : ℤ := match k.val with
    | 0 => 32946246235182816645415760748
    | 1 => 99636103054499198934723907767
    | 2 => 168723171208054127648972387173
    | 3 => 241688412390318356513284141148
    | 4 => 319720968907385478925999073126
    | 5 => 403716631109235662545275115222
    | _ => 494400840507420157937557022706

private theorem large_first_eq :
        large.first = (-32946246235182816645415760748 : ℝ) / (E28N : ℝ) := by
    norm_num [large, knots, E28N]

private theorem large_last_eq :
        large.last = (575500000000000000000000000000 : ℝ) / (E28N : ℝ) := by
    norm_num [large, E28N]

private theorem large_cuts_eq_e28 (k : Fin 7) :
        large.cuts k = (cutE28 k : ℝ) / (E28N : ℝ) := by
    change (knots k : ℝ) / 10^28 = _
    have e : knots k = cutE28 k := by revert k; decide +kernel
    rw [e]
    norm_num [E28N]

private def tieZL (k : Fin 7) : ℤ :=
    ∑ j : Fin 25, coefficients k.castSucc j.succ

private def tieZR (k : Fin 7) : ℤ :=
    ∑ j : Fin 25, (-1 : ℤ) ^ (j.val + 1) * coefficients k.succ j.succ

private theorem large_arg_cut_left (k : Fin 7) : large.arg k.castSucc (large.cuts k) = 1 := by
    have hlt : Fin.cons (α := fun _ => ℝ) large.first large.cuts k.castSucc < stop large.cuts large.last k.castSucc := by
        have hs : stop large.cuts large.last k.castSucc = large.cuts k := Fin.snoc_castSucc _ _ _
        rw [hs, large_cuts_eq_e28 k]
        rcases k with ⟨k, hk⟩
        match k, hk with
        | 0, _ => change large.first < _; rw [large_first_eq]; norm_num [cutE28, knots, E28N, Matrix.cons_val]
        | 1, _ => change large.cuts 0 < _; rw [large_cuts_eq_e28]; norm_num [cutE28, knots, E28N, Matrix.cons_val]
        | 2, _ => change large.cuts 1 < _; rw [large_cuts_eq_e28]; norm_num [cutE28, knots, E28N, Matrix.cons_val]
        | 3, _ => change large.cuts 2 < _; rw [large_cuts_eq_e28]; norm_num [cutE28, knots, E28N, Matrix.cons_val]
        | 4, _ => change large.cuts 3 < _; rw [large_cuts_eq_e28]; norm_num [cutE28, knots, E28N, Matrix.cons_val]
        | 5, _ => change large.cuts 4 < _; rw [large_cuts_eq_e28]; norm_num [cutE28, knots, E28N, Matrix.cons_val]
        | 6, _ => change large.cuts 5 < _; rw [large_cuts_eq_e28]; norm_num [cutE28, knots, E28N, Matrix.cons_val]
    have hstop : stop large.cuts large.last k.castSucc = large.cuts k := by
        unfold stop; exact Fin.snoc_castSucc _ _ _
    unfold Model.arg
    rw [hstop]
    have hd : large.cuts k - Fin.cons (α := fun _ => ℝ) large.first large.cuts k.castSucc ≠ 0 := by linarith
    field_simp [hd]; ring

private theorem large_arg_cut_right (k : Fin 7) : large.arg k.succ (large.cuts k) = -1 := by
    have hstart : Fin.cons (α := fun _ => ℝ) large.first large.cuts k.succ = large.cuts k := by
        exact Fin.cons_succ _ _ _
    unfold Model.arg; dsimp only
    rw [hstart, sub_self, mul_zero, zero_div, zero_sub]

private theorem large_curve_cut_left (k : Fin 7) :
        large.curve k.castSucc (large.cuts k) =
            large.coeff k.castSucc (0 : Fin 26) + (tieZL k : ℝ) / (E28N : ℝ) := by
    change (∑ j : Fin 26, large.coeff k.castSucc j * Reference.mode (large.arg k.castSucc (large.cuts k)) j) = _
    rw [large_arg_cut_left, Fin.sum_univ_succ]
    simp only [mode_one, mul_one, tieZL, large_coeff_eq_e28]
    push_cast; rw [Finset.sum_div]


private theorem large_curve_cut_right (k : Fin 7) :
        large.curve k.succ (large.cuts k) =
            large.coeff k.succ (0 : Fin 26) + (tieZR k : ℝ) / (E28N : ℝ) := by
    change (∑ j : Fin 26, large.coeff k.succ j * Reference.mode (large.arg k.succ (large.cuts k)) j) = _
    rw [large_arg_cut_right, Fin.sum_univ_succ]
    simp only [mode_neg_one, tieZR, large_coeff_eq_e28]
    push_cast; rw [Finset.sum_div]
    simp only [Fin.val_zero, pow_zero, mul_one]
    congr 1; exact Finset.sum_congr rfl fun j _ => by
        simp only [Fin.val_succ]; ring


private def resCutN : Fin 7 → ℕ := ![350,150,25,2,1,1,1]
private def rootE5 : Fin 7 → ℕ :=
    ![198637,487513,3190350,65798200,5450500000,2460500000000,8100000000000000]
private def gE30Val : Fin 8 → ℕ := ![1400,1400,1400,2000,3000,3000,3000,3000]
private def errE30Val (_ : Fin 8) : ℕ := 40

private theorem rG_eq_e30 (i : Fin 8) : t.G i = (gE30Val i : ℝ) / (10^30 : ℝ) := by
    fin_cases i <;> (unfold t gE30Val; dsimp only; norm_num)
private theorem rG_nonneg (i : Fin 8) : 0 ≤ t.G i := by rw [rG_eq_e30]; positivity
private theorem rc_eq_rootE5 (k : Fin 7) : t.c k = ((rootE5 k : ℝ) / 10^5)^2 := by
    fin_cases k <;> (unfold t root rootE5; dsimp only; norm_num)

private theorem rH_eq (k : Fin 7) :
        2 * t.H k = (2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) / (10^35 : ℝ) := by
    change 2 * (ValueSecondWitness.residual (cutIndex k) * root k) = _
    have hc : cutIndex k = ⟨8 + k.val, by omega⟩ := by fin_cases k <;> decide
    rw [hc]
    rcases k with ⟨k, hk⟩
    match k, hk with
    | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ | 6, _ =>
        norm_num [ValueSecondWitness.residual, root, resCutN, rootE5, Matrix.cons_val]

private def check_ties_cert : Bool :=
    (List.finRange 7).all fun k =>
        let zL := tieZL k
        let zR := tieZR k
        let sL := coefficients k.castSucc 0 + zL
        let sR := coefficients k.succ 0 + zR
        let x := cutE28 k
        let dMove := (sL - x)^2 - (sR - x)^2  -- scaled by 1 / (25 * 10^56)
        let rL := evalPowAtE28 (rList k.castSucc) zL
        let rR := evalPowAtE28 (rList k.succ) zR
        let diffZ := dMove * SC192Z + (rL - rR) * (25 * (10^56 : ℤ))
        -- |diffZ| / (25 * 10^56 * SC192) + 3e-29 <= 2 * resCutN k * rootE5 k / 10^35
        let rhsZ := ((2 * (resCutN k : ℤ) * (rootE5 k : ℤ)) * (25 * (10^21 : ℤ)) - 75 * (10^27 : ℤ)) * SC192Z
        decide (|zL| ≤ 15 * 10^26 ∧ |zR| ≤ 15 * 10^26 ∧ |diffZ| ≤ rhsZ)

set_option maxHeartbeats 4000000 in
private theorem check_ties_ok : check_ties_cert = true := by decide +kernel

theorem ties (ok : ValueSecondSheetR.Checked) : ∀ k : Fin 7, |large.fee k (large.cuts k)| ≤ 2 * t.H k := by
    intro k
    have hcert := (List.all_eq_true.mp check_ties_ok) k (List.mem_finRange k)
    simp only [decide_eq_true_eq] at hcert
    obtain ⟨hzL_i, hzR_i, hdiff_i⟩ := hcert
    have hzL : |(tieZL k : ℝ) / (E28N : ℝ)| ≤ 0.15 := by
        rw [abs_div, abs_of_pos (by norm_num [E28N] : (0 : ℝ) < E28N), div_le_iff₀ (by norm_num [E28N])]
        have : |(tieZL k : ℝ)| ≤ (15 * 10^26 : ℝ) := by exact_mod_cast hzL_i
        unfold E28N; push_cast; linarith
    have hzR : |(tieZR k : ℝ) / (E28N : ℝ)| ≤ 0.15 := by
        rw [abs_div, abs_of_pos (by norm_num [E28N] : (0 : ℝ) < E28N), div_le_iff₀ (by norm_num [E28N])]
        have : |(tieZR k : ℝ)| ≤ (15 * 10^26 : ℝ) := by exact_mod_cast hzR_i
        unfold E28N; push_cast; linarith
    have hRL := Rfun_rList_15 ok k.castSucc hzL
    have hRR := Rfun_rList_15 ok k.succ hzR
    have heL := evalPowAtE28_spec (rList k.castSucc) (tieZL k) (by unfold E28N; omega)
    have heR := evalPowAtE28_spec (rList k.succ) (tieZR k) (by unfold E28N; omega)
    have hlenL : ((rList k.castSucc).length : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by
        have h1 : (rList k.castSucc).length ≤ 128 := by
            have := (check_Q_l1 k.castSucc).2.2.2.1
            unfold rList mulPowL
            have hdl (xs : List ℤ) : (divSC192L xs).length = xs.length := by
                induction xs with | nil => rfl | cons _ _ ih => simp [divSC192L, ih]
            simpa [hdl] using this
        have h1r : ((rList k.castSucc).length : ℝ) ≤ 128 := by exact_mod_cast h1
        have h2 : (128 : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by unfold SC192; norm_num
        linarith [div_le_div_of_nonneg_right h1r (show (0 : ℝ) ≤ SC192 by norm_num [SC192])]
    have hlenR : ((rList k.succ).length : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by
        have h1 : (rList k.succ).length ≤ 128 := by
            have := (check_Q_l1 k.succ).2.2.2.1
            unfold rList mulPowL
            have hdl (xs : List ℤ) : (divSC192L xs).length = xs.length := by
                induction xs with | nil => rfl | cons _ _ ih => simp [divSC192L, ih]
            simpa [hdl] using this
        have h1r : ((rList k.succ).length : ℝ) ≤ 128 := by exact_mod_cast h1
        have h2 : (128 : ℝ) / (SC192 : ℝ) ≤ 1e-53 := by unfold SC192; norm_num
        linarith [div_le_div_of_nonneg_right h1r (show (0 : ℝ) ≤ SC192 by norm_num [SC192])]
    have hfee_eq : large.fee k (large.cuts k) =
            (((coefficients k.castSucc 0 + tieZL k - cutE28 k : ℤ) : ℝ)^2 -
             ((coefficients k.succ 0 + tieZR k - cutE28 k : ℤ) : ℝ)^2) / (25 * (10^56 : ℝ)) +
            (Rfun (large.coeff k.castSucc (0 : Fin 26) + (tieZL k : ℝ) / (E28N : ℝ)) -
             Rfun (large.coeff k.succ (0 : Fin 26) + (tieZR k : ℝ) / (E28N : ℝ))) := by
        unfold Model.fee Model.bill
        rw [price_eq_move_add_Rfun, price_eq_move_add_Rfun, large_curve_cut_left, large_curve_cut_right]
        unfold Frozen.move
        rw [large_cuts_eq_e28 k]
        have hcL : large.coeff k.castSucc (0 : Fin 26) = (coefficients k.castSucc 0 : ℝ) / (E28N : ℝ) := large_coeff_eq_e28 k.castSucc 0
        have hcR : large.coeff k.succ (0 : Fin 26) = (coefficients k.succ 0 : ℝ) / (E28N : ℝ) := by
            exact large_coeff_eq_e28 k.succ 0
        rw [hcL, hcR]; unfold E28N; push_cast; ring
    rw [hfee_eq, rH_eq k]
    set rL := evalPowAtE28 (rList k.castSucc) (tieZL k)
    set rR := evalPowAtE28 (rList k.succ) (tieZR k)
    have hmain : |(((coefficients k.castSucc 0 + tieZL k - cutE28 k : ℤ) : ℝ)^2 -
            ((coefficients k.succ 0 + tieZR k - cutE28 k : ℤ) : ℝ)^2) / (25 * (10^56 : ℝ)) +
            ((rL : ℝ) / (SC192 : ℝ) - (rR : ℝ) / (SC192 : ℝ))| ≤
            (2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) / (10^35 : ℝ) - 3e-29 := by
        have hpos : (0 : ℝ) < 25 * (10^56 : ℝ) * (SC192 : ℝ) := by unfold SC192; positivity
        have hr : |((((coefficients k.castSucc 0 + tieZL k - cutE28 k : ℤ) : ℝ)^2 -
                ((coefficients k.succ 0 + tieZR k - cutE28 k : ℤ) : ℝ)^2) * (SC192 : ℝ) +
                ((rL : ℝ) - (rR : ℝ)) * (25 * (10^56 : ℝ)))| ≤
                ((2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) * (25 * (10^21 : ℝ)) - 75 * (10^27 : ℝ)) * (SC192 : ℝ) := by
            have h1 := (Int.cast_le (R := ℝ)).mpr hdiff_i
            simp only [Int.cast_abs, Int.cast_add, Int.cast_sub, Int.cast_mul, Int.cast_pow,
                Int.cast_ofNat, Int.cast_natCast, SC192Z] at h1
            push_cast; exact h1
        have hdiv := div_le_div_of_nonneg_right hr hpos.le
        rw [← abs_of_pos hpos, ← abs_div] at hdiv
        have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
        have hsc_ne : (SC192 : ℝ) ≠ 0 := hsc_pos.ne'
        have hl : ((((coefficients k.castSucc 0 + tieZL k - cutE28 k : ℤ) : ℝ)^2 -
                ((coefficients k.succ 0 + tieZR k - cutE28 k : ℤ) : ℝ)^2) * (SC192 : ℝ) +
                ((rL : ℝ) - (rR : ℝ)) * (25 * (10^56 : ℝ))) / (25 * (10^56 : ℝ) * (SC192 : ℝ)) =
                (((coefficients k.castSucc 0 + tieZL k - cutE28 k : ℤ) : ℝ)^2 -
                ((coefficients k.succ 0 + tieZR k - cutE28 k : ℤ) : ℝ)^2) / (25 * (10^56 : ℝ)) +
                ((rL : ℝ) / (SC192 : ℝ) - (rR : ℝ) / (SC192 : ℝ)) := by
            field_simp [hpos.ne', hsc_ne]
        have hr2 : (((2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) * (25 * (10^21 : ℝ)) - 75 * (10^27 : ℝ)) * (SC192 : ℝ)) /
                (25 * (10^56 : ℝ) * (SC192 : ℝ)) =
                (2 * (resCutN k : ℝ) * (rootE5 k : ℝ)) / (10^35 : ℝ) - 3e-29 := by
            field_simp [hpos.ne', hsc_ne]; ring
        rw [abs_of_pos hpos] at hdiv
        calc _ = _ := congrArg (|·|) hl.symm
          _ ≤ _ := hdiv
          _ = _ := hr2
    have herrL : |Rfun (large.coeff k.castSucc (0 : Fin 26) + (tieZL k : ℝ) / (E28N : ℝ)) - (rL : ℝ) / (SC192 : ℝ)| ≤ 1.1e-29 := by
        have := abs_sub (Rfun (large.coeff k.castSucc (0 : Fin 26) + (tieZL k : ℝ) / (E28N : ℝ)) - evalPowL (rList k.castSucc) ((tieZL k : ℝ) / (E28N : ℝ)))
            ((rL : ℝ) / (SC192 : ℝ) - evalPowL (rList k.castSucc) ((tieZL k : ℝ) / (E28N : ℝ)))
        rw [sub_sub_sub_cancel_right] at this; linarith
    have herrR : |Rfun (large.coeff k.succ (0 : Fin 26) + (tieZR k : ℝ) / (E28N : ℝ)) - (rR : ℝ) / (SC192 : ℝ)| ≤ 1.1e-29 := by
        have := abs_sub (Rfun (large.coeff k.succ (0 : Fin 26) + (tieZR k : ℝ) / (E28N : ℝ)) - evalPowL (rList k.succ) ((tieZR k : ℝ) / (E28N : ℝ)))
            ((rR : ℝ) / (SC192 : ℝ) - evalPowL (rList k.succ) ((tieZR k : ℝ) / (E28N : ℝ)))
        rw [sub_sub_sub_cancel_right] at this; linarith
    have htot : (((coefficients k.castSucc 0 + tieZL k - cutE28 k : ℤ) : ℝ)^2 -
            ((coefficients k.succ 0 + tieZR k - cutE28 k : ℤ) : ℝ)^2) / (25 * (10^56 : ℝ)) +
            (Rfun (large.coeff k.castSucc (0 : Fin 26) + (tieZL k : ℝ) / (E28N : ℝ)) -
             Rfun (large.coeff k.succ (0 : Fin 26) + (tieZR k : ℝ) / (E28N : ℝ))) =
            ((((coefficients k.castSucc 0 + tieZL k - cutE28 k : ℤ) : ℝ)^2 -
              ((coefficients k.succ 0 + tieZR k - cutE28 k : ℤ) : ℝ)^2) / (25 * (10^56 : ℝ)) +
             ((rL : ℝ) / (SC192 : ℝ) - (rR : ℝ) / (SC192 : ℝ))) +
            ((Rfun (large.coeff k.castSucc (0 : Fin 26) + (tieZL k : ℝ) / (E28N : ℝ)) - (rL : ℝ) / (SC192 : ℝ)) -
             (Rfun (large.coeff k.succ (0 : Fin 26) + (tieZR k : ℝ) / (E28N : ℝ)) - (rR : ℝ) / (SC192 : ℝ))) := by ring
    rw [htot]
    linarith [abs_add_le
        ((((coefficients k.castSucc 0 + tieZL k - cutE28 k : ℤ) : ℝ)^2 -
          ((coefficients k.succ 0 + tieZR k - cutE28 k : ℤ) : ℝ)^2) / (25 * (10^56 : ℝ)) +
         ((rL : ℝ) / (SC192 : ℝ) - (rR : ℝ) / (SC192 : ℝ)))
        ((Rfun (large.coeff k.castSucc (0 : Fin 26) + (tieZL k : ℝ) / (E28N : ℝ)) - (rL : ℝ) / (SC192 : ℝ)) -
         (Rfun (large.coeff k.succ (0 : Fin 26) + (tieZR k : ℝ) / (E28N : ℝ)) - (rR : ℝ) / (SC192 : ℝ))),
        abs_sub
        (Rfun (large.coeff k.castSucc (0 : Fin 26) + (tieZL k : ℝ) / (E28N : ℝ)) - (rL : ℝ) / (SC192 : ℝ))
        (Rfun (large.coeff k.succ (0 : Fin 26) + (tieZR k : ℝ) / (E28N : ℝ)) - (rR : ℝ) / (SC192 : ℝ))]

private theorem mode_mul (w : ℝ) (hw : |w| ≤ 1) (a b : ℕ) :
        Reference.mode w a * Reference.mode w b =
            (Reference.mode w (a + b) + Reference.mode w (Int.natAbs ((a : ℤ) - (b : ℤ)))) / 2 := by
    obtain ⟨hw1, hw2⟩ := abs_le.mp hw
    set θ := Real.arccos w
    have hcos : Real.cos θ = w := Real.cos_arccos hw1 hw2
    rw [← hcos, refMode_cos, refMode_cos, refMode_cos, refMode_cos]
    have hab : Real.cos (((Int.natAbs ((a : ℤ) - (b : ℤ)) : ℕ) : ℝ) * θ) =
            Real.cos (((a : ℝ) - (b : ℝ)) * θ) := by
        rcases le_total b a with h | h
        · have : ((Int.natAbs ((a : ℤ) - (b : ℤ)) : ℕ) : ℝ) = (a : ℝ) - (b : ℝ) := by
              have h1 : Int.natAbs ((a : ℤ) - (b : ℤ)) = a - b := by omega
              rw [h1, Nat.cast_sub h]
          rw [this]
        · have : ((Int.natAbs ((a : ℤ) - (b : ℤ)) : ℕ) : ℝ) = -((a : ℝ) - (b : ℝ)) := by
              have h1 : Int.natAbs ((a : ℤ) - (b : ℤ)) = b - a := by omega
              rw [h1, Nat.cast_sub h]; ring
          rw [this, neg_mul, Real.cos_neg]
    rw [hab]
    have h1 := Real.cos_add ((a : ℝ) * θ) ((b : ℝ) * θ)
    have h2 := Real.cos_sub ((a : ℝ) * θ) ((b : ℝ) * θ)
    have heq1 : (((a + b : ℕ) : ℝ) * θ) = (a : ℝ) * θ + (b : ℝ) * θ := by push_cast; ring
    have heq2 : ((a : ℝ) - (b : ℝ)) * θ = (a : ℝ) * θ - (b : ℝ) * θ := by ring
    rw [heq1, heq2, h1, h2]; ring

private theorem mode_deriv_bound (m : ℕ) {w : ℝ} (hw : |w| ≤ 1) :
        |deriv (fun x => Reference.mode x m) w| ≤ (m : ℝ) ^ 2 := by
    have hcont : Continuous (deriv (fun x => Reference.mode x m)) :=
        (Cal.mode_smooth m).continuous_deriv (by simp)
    have hopen : ∀ u ∈ Ioo (-1 : ℝ) 1, |deriv (fun x => Reference.mode x m) u| ≤ (m : ℝ) ^ 2 := by
        intro u hu
        set θ := Real.arccos u
        have hcos : Real.cos θ = u := Real.cos_arccos hu.1.le hu.2.le
        have hθ_pos : 0 < θ := Real.arccos_pos.mpr hu.2
        have hθ_lt : θ < Real.pi := lt_of_le_of_ne (Real.arccos_le_pi u) fun heq => by
            have := congrArg Real.cos heq
            rw [hcos, Real.cos_pi] at this; linarith [hu.1]
        have hsin_pos : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi hθ_pos hθ_lt
        have h1 : HasDerivAt (fun t => Reference.mode (Real.cos t) m)
                (deriv (fun x => Reference.mode x m) (Real.cos θ) * (-Real.sin θ)) θ :=
            (((Cal.mode_smooth m).differentiable (by simp)) (Real.cos θ)).hasDerivAt.comp θ (Real.hasDerivAt_cos θ)
        have h2 : HasDerivAt (fun t => Real.cos ((m : ℝ) * t)) (-Real.sin ((m : ℝ) * θ) * (m : ℝ)) θ := by
            have hc := ((hasDerivAt_id θ).const_mul (m : ℝ))
            simpa using (Real.hasDerivAt_cos ((m : ℝ) * θ)).comp θ hc
        have hfun : (fun t => Reference.mode (Real.cos t) m) = (fun t => Real.cos ((m : ℝ) * t)) :=
            funext fun t => refMode_cos t m
        rw [hfun] at h1
        have heq := h1.unique h2
        have hd : deriv (fun x => Reference.mode x m) u = (m : ℝ) * Real.sin ((m : ℝ) * θ) / Real.sin θ := by
            rw [← hcos]; field_simp [hsin_pos.ne']; linarith
        rw [hd, abs_div, abs_mul, abs_of_nonneg (Nat.cast_nonneg m), abs_of_pos hsin_pos, div_le_iff₀ hsin_pos]
        have hsin_m : ∀ k : ℕ, |Real.sin ((k : ℝ) * θ)| ≤ (k : ℝ) * Real.sin θ := by
            intro k; induction k with
            | zero => simp
            | succ k ih =>
                rw [Nat.cast_succ, add_mul, one_mul, Real.sin_add]
                have h1 := abs_add_le (Real.sin ((k : ℝ) * θ) * Real.cos θ) (Real.cos ((k : ℝ) * θ) * Real.sin θ)
                have h2 : |Real.sin ((k : ℝ) * θ) * Real.cos θ| ≤ |Real.sin ((k : ℝ) * θ)| := by
                    rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one θ)
                have h3 : |Real.cos ((k : ℝ) * θ) * Real.sin θ| ≤ Real.sin θ := by
                    rw [abs_mul, abs_of_pos hsin_pos]
                    exact mul_le_of_le_one_left hsin_pos.le (Real.abs_cos_le_one _)
                linarith
        have := mul_le_mul_of_nonneg_left (hsin_m m) (Nat.cast_nonneg m)
        linarith [show (m : ℝ) * ((m : ℝ) * Real.sin θ) = (m : ℝ) ^ 2 * Real.sin θ by ring]
    have hcl : Icc (-1 : ℝ) 1 ⊆ closure (Ioo (-1 : ℝ) 1) := by
        rw [closure_Ioo (by norm_num : (-1 : ℝ) ≠ 1)]
    have hclosed : IsClosed {u : ℝ | |deriv (fun x => Reference.mode x m) u| ≤ (m : ℝ) ^ 2} :=
        isClosed_le hcont.abs continuous_const
    exact hclosed.closure_subset_iff.mpr hopen (hcl (abs_le.mp hw))

def radNum (i : Fin 8) : ℕ := match i.val with
    | 0 => 15 | 1 => 15 | 2 => 15 | 3 => 15 | 4 => 15 | 5 => 15 | 6 => 30 | _ => 40

private def absPowAtRad (cs : List ℤ) (rNum : ℕ) : ℕ :=
    match cs with
    | [] => 0
    | a :: as => a.natAbs + (rNum * absPowAtRad as rNum + 99) / 100

private theorem abs_evalPowL_tail_le (cs : List ℤ) (rNum : ℕ) {z : ℝ} (hz : |z| ≤ (rNum : ℝ) / 100) :
        |evalPowL cs z| ≤ (absPowAtRad cs rNum : ℝ) / (SC192 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
    unfold evalPowL
    rw [abs_div, abs_of_pos hsc_pos]
    refine div_le_div_of_nonneg_right ?_ hsc_pos.le
    induction cs with
    | nil => simp [evalRawL, absPowAtRad]
    | cons a as ih =>
        simp only [evalRawL, absPowAtRad, Nat.cast_add]
        have h1 : |(a : ℝ)| = (a.natAbs : ℝ) := abs_int_cast a
        have h2 : |z * evalRawL as z| ≤ ((rNum : ℝ) / 100) * (absPowAtRad as rNum : ℝ) := by
            rw [abs_mul]; exact mul_le_mul hz ih (abs_nonneg _) (by positivity)
        have hceil : ((rNum : ℝ) / 100) * (absPowAtRad as rNum : ℝ) ≤
                (((rNum * absPowAtRad as rNum + 99) / 100 : ℕ) : ℝ) := by
            have hdiv : rNum * absPowAtRad as rNum ≤ 100 * ((rNum * absPowAtRad as rNum + 99) / 100) := by omega
            have hr : (rNum : ℝ) * (absPowAtRad as rNum : ℝ) ≤
                    100 * (((rNum * absPowAtRad as rNum + 99) / 100 : ℕ) : ℝ) := by exact_mod_cast hdiv
            linarith
        linarith [abs_add_le (a : ℝ) (z * evalRawL as z)]


/-- Keep the first three terms together. The discriminant gives a lower
bound on their sum over the whole real line. Only the cubic remainder
needs an absolute coefficient bound. -/
private def curvatureCheck (r : ℕ) : List ℤ → Bool
    | a :: b :: c :: cs =>
        let tail : ℕ := (r^3 * absPowAtRad cs r + 10^6 - 1) / 10^6
        decide (0 < c ∧ b^2 ≤ 4*c*(a - (tail:ℤ) - 2*SC192Z))
    | _ => false

private theorem check_conv_ok : ∀ i : Fin 8, curvatureCheck (radNum i) (ddRList i) = true := by
    decide +kernel

private theorem curvatureLower {r : ℕ} {p : List ℤ} (hp : curvatureCheck r p = true)
        {z : ℝ} (hz : |z| ≤ (r : ℝ) / 100) : 2 ≤ evalPowL p z := by
    match p with
    | [] | [_] | [_, _] => simp [curvatureCheck] at hp
    | a :: b :: c :: cs =>
        simp only [curvatureCheck, decide_eq_true_eq] at hp
        let T : ℕ := (r^3 * absPowAtRad cs r + 10^6 - 1) / 10^6
        have hc : (0:ℝ) < c := by exact_mod_cast hp.1
        have hd : (b:ℝ)^2 ≤ 4 * (c:ℝ) * ((a:ℝ) - (T:ℝ) - 2 * (SC192:ℝ)) := by
            have h := (Int.cast_le (R := ℝ)).mpr hp.2
            simpa only [Int.cast_pow, Int.cast_mul, Int.cast_sub, Int.cast_ofNat,
                Int.cast_natCast, SC192Z] using h
        have hq : 2 * (SC192:ℝ) + T ≤ (a:ℝ) + z*((b:ℝ) + z*(c:ℝ)) := by
            apply le_of_mul_le_mul_left _ hc
            linarith only [hd, sq_nonneg ((b:ℝ) + 2*(c:ℝ)*z)]
        have hs : (0:ℝ) < SC192 := by norm_num [SC192]
        have htail := abs_evalPowL_tail_le cs r hz
        rw [evalPowL, abs_div, abs_of_pos hs, div_le_div_iff_of_pos_right hs] at htail
        have hcub : |z^3 * evalRawL cs z| ≤ (T:ℝ) := by
            rw [abs_mul, abs_pow]
            refine (mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) hz 3) htail
                (abs_nonneg _) (by positivity)).trans ?_
            have h : (r:ℝ)^3 * (absPowAtRad cs r : ℝ) ≤ 10^6 * (T:ℝ) := by
                exact_mod_cast ceil_div_nat (r^3 * absPowAtRad cs r) (10^6) (by decide)
            linarith only [h]
        rw [evalPowL, le_div_iff₀ hs, evalRawL, evalRawL, evalRawL]
        linarith only [hq, (abs_le.mp hcub).1]

private theorem convexity_band (ok : ValueSecondSheetR.Checked)
        (i : Fin 8) {z : ℝ} (hz : |z| ≤ (radNum i : ℝ) / 100) :
        2 ≤ (2 / 25 : ℝ) + Rfun2 (large.coeff i (0 : Fin 26) + z) := by
    have hrad : (radNum i : ℝ) / 100 ≤ 0.4 := by fin_cases i <;> norm_num [radNum]
    have h := Rfun2_ddRList_40 ok i (hz.trans hrad)
    linarith only [(abs_le.mp h).1, curvatureLower (check_conv_ok i) hz]


private def evalChebZ (cs : List ℤ) (w : ℝ) : ℝ :=
    (∑ m ∈ Finset.range cs.length, (cs.getD m 0 : ℝ) * Reference.mode w m) / (SC192 : ℝ)

private def chebAddZ (a b : List ℤ) : List ℤ := addL a b

private def chebSubZ (a b : List ℤ) : List ℤ := addL a (scaleL (-1) b)

private def chebMulRaw (a b : List ℤ) : List ℤ :=
    let len := a.length + b.length
    (List.range len).map fun k =>
        (a.zipIdx 0).foldl (fun acc (ai, i) =>
            let t1 := if i ≤ k then ai * b.getD (k - i) 0 else 0
            let t2 := ai * b.getD (i + k) 0
            let t3 := if 0 < k && k ≤ i then ai * b.getD (i - k) 0 else 0
            acc + t1 + t2 + t3) 0

private def chebMulTruncZ (a b : List ℤ) (maxDeg : ℕ) : List ℤ × ℕ :=
    let raw := chebMulRaw a b
    let kept := (raw.take (maxDeg + 1)).map fun x => x / (2 * SC192Z)
    let tail := (raw.drop (maxDeg + 1)).foldl (fun acc x => acc + (x.natAbs + 2 * SC192 - 1) / (2 * SC192)) 0
    (kept, tail + kept.length)

private theorem evalChebZ_add (a b : List ℤ) (w : ℝ) :
        evalChebZ (chebAddZ a b) w = evalChebZ a w + evalChebZ b w := by
    unfold evalChebZ chebAddZ
    rw [← add_div]; congr 1
    set N := max a.length b.length
    have hlen : (addL a b).length = max a.length b.length := by
        induction a generalizing b with
        | nil => cases b <;> simp [addL]
        | cons x xs ih => cases b with | nil => simp [addL] | cons y ys => simp [addL, ih ys]
    have hget : ∀ (xs ys : List ℤ) (k : ℕ), (addL xs ys).getD k 0 = xs.getD k 0 + ys.getD k 0 := by
        intro xs; induction xs with
        | nil => intro ys k; cases ys <;> simp [addL]
        | cons x xs ih =>
            intro ys k
            cases ys with
            | nil => simp [addL]
            | cons y ys =>
                cases k with
                | zero => simp [addL]
                | succ k => simp only [addL, List.getD_cons_succ]; exact ih ys k
    have hext (xs : List ℤ) (h : xs.length ≤ N) :
            (∑ m ∈ Finset.range xs.length, (xs.getD m 0 : ℝ) * Reference.mode w m) =
            ∑ m ∈ Finset.range N, (xs.getD m 0 : ℝ) * Reference.mode w m := by
        rw [show N = xs.length + (N - xs.length) by omega, Finset.sum_range_add]
        have hz : (∑ x ∈ Finset.range (N - xs.length), (xs.getD (xs.length + x) 0 : ℝ) * Reference.mode w (xs.length + x)) = 0 :=
            Finset.sum_eq_zero fun x _ => by rw [list_getD_out _ _ (by omega)]; simp
        rw [hz, add_zero]
    rw [hlen, hext a (le_max_left _ _), hext b (le_max_right _ _), ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun m _ => by rw [hget a b m]; push_cast; ring

private theorem evalChebZ_sub (a b : List ℤ) (w : ℝ) :
        evalChebZ (chebSubZ a b) w = evalChebZ a w - evalChebZ b w := by
    unfold chebSubZ
    change evalChebZ (chebAddZ a (scaleL (-1) b)) w = _
    rw [evalChebZ_add]
    have hneg : evalChebZ (scaleL (-1) b) w = -evalChebZ b w := by
        unfold evalChebZ
        have hlen : (scaleL (-1) b).length = b.length := by
            induction b with | nil => rfl | cons _ _ ih => simp [scaleL, ih]
        have hget : ∀ (xs : List ℤ) (k : ℕ), (scaleL (-1) xs).getD k 0 = -(xs.getD k 0) := by
            intro xs; induction xs with
            | nil => intro k; simp [scaleL]
            | cons x xs ih =>
                intro k; cases k with
                | zero => simp [scaleL]
                | succ k => simp only [scaleL, List.getD_cons_succ]; exact ih k
        rw [hlen, ← neg_div, ← Finset.sum_neg_distrib]
        congr 1; refine Finset.sum_congr rfl fun m _ => by rw [hget b m]; push_cast; ring
    rw [hneg]; ring

private theorem foldl_add_eq_sum {α : Type*} (l : List α) (f : α → ℤ) (init : ℤ) :
        l.foldl (fun acc x => acc + f x) init = init + (l.map f).sum := by
    induction l generalizing init with
    | nil => simp
    | cons x xs ih => simp [ih (init + f x), add_assoc]

private theorem zipIdx_sum_eq {α : Type*} (l : List α) (f : α → ℕ → ℤ) (start : ℕ) :
        ((l.zipIdx start).map fun (a, i) => f a i).sum =
            ∑ i ∈ Finset.range l.length, if h : i < l.length then f l[i] (start + i) else 0 := by
    induction l generalizing start with
    | nil => simp
    | cons x xs ih =>
        simp only [List.zipIdx_cons, List.map_cons, List.sum_cons, List.length_cons,
            Finset.sum_range_succ', Nat.zero_lt_succ, ↓reduceDIte, List.getElem_cons_zero,
            Nat.add_zero, ih (start + 1)]
        rw [add_comm]
        congr 1; refine Finset.sum_congr rfl fun i hi => ?_
        have h1 : i < xs.length := Finset.mem_range.mp hi
        have h2 : i + 1 < xs.length + 1 := by omega
        rw [dif_pos h1, dif_pos h2, List.getElem_cons_succ, show start + 1 + i = start + (i + 1) by omega]

private theorem evalChebRaw_mul (a b : List ℤ) {w : ℝ} (hw : |w| ≤ 1) :
        (∑ k ∈ Finset.range (chebMulRaw a b).length,
            ((chebMulRaw a b).getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC192 : ℝ) * (SC192 : ℝ)) =
        evalChebZ a w * evalChebZ b w := by
    have hlen : (chebMulRaw a b).length = a.length + b.length := by simp [chebMulRaw]
    rw [hlen]
    have hget : ∀ k ∈ Finset.range (a.length + b.length),
            ((chebMulRaw a b).getD k 0 : ℝ) =
            ∑ i ∈ Finset.range a.length, ∑ j ∈ Finset.range b.length,
                ((a.getD i 0 : ℝ) * (b.getD j 0 : ℝ)) *
                ((if i + j = k then (1 : ℝ) else 0) + (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (1 : ℝ) else 0)) := by
        intro k hk
        have hk' : k < a.length + b.length := Finset.mem_range.mp hk
        have h1 : k < (chebMulRaw a b).length := by simpa [hlen] using hk'
        rw [list_getD_eq _ _ h1]
        simp only [chebMulRaw, List.getElem_map, List.getElem_range]
        have hfold := foldl_add_eq_sum (a.zipIdx 0) (fun p =>
            (if p.2 ≤ k then p.1 * b.getD (k - p.2) 0 else 0) +
            p.1 * b.getD (p.2 + k) 0 +
            (if 0 < k && k ≤ p.2 then p.1 * b.getD (p.2 - k) 0 else 0)) 0
        have hfold' : (a.zipIdx 0).foldl (fun acc (ai, i) =>
                let t1 := if i ≤ k then ai * b.getD (k - i) 0 else 0
                let t2 := ai * b.getD (i + k) 0
                let t3 := if 0 < k && k ≤ i then ai * b.getD (i - k) 0 else 0
                acc + t1 + t2 + t3) 0 =
                ((a.zipIdx 0).map fun p =>
                    (if p.2 ≤ k then p.1 * b.getD (k - p.2) 0 else 0) +
                    p.1 * b.getD (p.2 + k) 0 +
                    (if 0 < k && k ≤ p.2 then p.1 * b.getD (p.2 - k) 0 else 0)).sum := by
            simpa only [zero_add, add_assoc] using hfold
        rw [hfold', zipIdx_sum_eq a (fun ai i =>
            (if i ≤ k then ai * b.getD (k - i) 0 else 0) +
            ai * b.getD (i + k) 0 +
            (if 0 < k && k ≤ i then ai * b.getD (i - k) 0 else 0)) 0]
        push_cast
        refine Finset.sum_congr rfl fun i hi => ?_
        have hi' : i < a.length := Finset.mem_range.mp hi
        rw [dif_pos hi', Nat.zero_add, list_getD_eq a 0 hi']
        have hsum_split : (∑ j ∈ Finset.range b.length,
                ((a[i] : ℝ) * (b.getD j 0 : ℝ)) *
                ((if i + j = k then (1 : ℝ) else 0) + (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (1 : ℝ) else 0))) =
                (∑ j ∈ Finset.range b.length, if i + j = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) +
                (∑ j ∈ Finset.range b.length, if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) := by
            rw [← Finset.sum_add_distrib]
            refine Finset.sum_congr rfl fun j _ => by split_ifs <;> ring
        rw [hsum_split]
        have hS1 : (∑ j ∈ Finset.range b.length, if i + j = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                if i ≤ k then (a[i] : ℝ) * (b.getD (k - i) 0 : ℝ) else 0 := by
            by_cases hik : i ≤ k
            · rw [if_pos hik]
              have hc : ∀ j ∈ Finset.range b.length,
                      (if i + j = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                      (if k - i = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) :=
                  fun j _ => by congr 1; exact propext (by omega)
              rw [Finset.sum_congr rfl hc, Finset.sum_ite_eq]
              by_cases hmem : k - i < b.length
              · rw [if_pos (Finset.mem_range.mpr hmem)]
              · rw [if_neg (by simp [Finset.mem_range, hmem]), list_getD_out b 0 (by omega)]; simp
            · rw [if_neg hik]
              exact Finset.sum_eq_zero fun j _ => if_neg (by omega)
        have hS2 : (∑ j ∈ Finset.range b.length, if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                (a[i] : ℝ) * (b.getD (i + k) 0 : ℝ) +
                (if 0 < k ∧ k ≤ i then (a[i] : ℝ) * (b.getD (i - k) 0 : ℝ) else 0) := by
            by_cases hk0 : k = 0
            · subst hk0
              simp only [lt_self_iff_false, false_and, ↓reduceIte, add_zero]
              have hc : ∀ j ∈ Finset.range b.length,
                      (if Int.natAbs ((i : ℤ) - (j : ℤ)) = 0 then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                      (if i = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) :=
                  fun j _ => by congr 1; exact propext (by omega)
              rw [Finset.sum_congr rfl hc, Finset.sum_ite_eq]
              by_cases hmem : i < b.length
              · rw [if_pos (Finset.mem_range.mpr hmem)]
              · rw [if_neg (by simp [Finset.mem_range, hmem]), list_getD_out b 0 (by omega)]; simp
            · have hkpos : 0 < k := by omega
              have hc : ∀ j ∈ Finset.range b.length,
                      (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                      (if i + k = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) +
                      (if k ≤ i ∧ i - k = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) := by
                  intro j _
                  by_cases h1 : i + k = j
                  · rw [if_pos (by omega), if_pos h1, if_neg (by omega), add_zero]
                  · by_cases h2 : k ≤ i ∧ i - k = j
                    · rw [if_pos (by omega), if_neg h1, if_pos h2, zero_add]
                    · rw [if_neg (by omega), if_neg h1, if_neg h2, add_zero]
              rw [Finset.sum_congr rfl hc, Finset.sum_add_distrib, Finset.sum_ite_eq]
              have hA : (if i + k ∈ Finset.range b.length then (a[i] : ℝ) * (b.getD (i + k) 0 : ℝ) else 0) =
                      (a[i] : ℝ) * (b.getD (i + k) 0 : ℝ) := by
                  by_cases hmem : i + k < b.length
                  · rw [if_pos (Finset.mem_range.mpr hmem)]
                  · rw [if_neg (by simp [Finset.mem_range, hmem]), list_getD_out b 0 (by omega)]; simp
              have hB : (∑ j ∈ Finset.range b.length, if k ≤ i ∧ i - k = j then (a[i] : ℝ) * (b.getD j 0 : ℝ) else 0) =
                      if 0 < k ∧ k ≤ i then (a[i] : ℝ) * (b.getD (i - k) 0 : ℝ) else 0 := by
                  by_cases hki : k ≤ i
                  · simp only [hkpos, hki, and_self, true_and, ↓reduceIte, Finset.sum_ite_eq]
                    by_cases hmem : i - k < b.length
                    · rw [if_pos (Finset.mem_range.mpr hmem)]
                    · rw [if_neg (by simp [Finset.mem_range, hmem]), list_getD_out b 0 (by omega)]; simp
                  · simp [hki]
              rw [hA, hB]
        rw [hS1, hS2]
        simp only [Bool.and_eq_true, decide_eq_true_eq]
        split_ifs <;> push_cast <;> ring
    have hsum : (∑ k ∈ Finset.range (a.length + b.length),
            ((chebMulRaw a b).getD k 0 : ℝ) * Reference.mode w k) =
            2 * (∑ i ∈ Finset.range a.length, (a.getD i 0 : ℝ) * Reference.mode w i) *
                (∑ j ∈ Finset.range b.length, (b.getD j 0 : ℝ) * Reference.mode w j) := by
        calc (∑ k ∈ Finset.range (a.length + b.length), ((chebMulRaw a b).getD k 0 : ℝ) * Reference.mode w k)
            = ∑ k ∈ Finset.range (a.length + b.length),
                ∑ i ∈ Finset.range a.length, ∑ j ∈ Finset.range b.length,
                ((a.getD i 0 : ℝ) * (b.getD j 0 : ℝ)) *
                ((if i + j = k then Reference.mode w k else 0) +
                 (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then Reference.mode w k else 0)) := by
                refine Finset.sum_congr rfl fun k hk => ?_
                rw [hget k hk, Finset.sum_mul]
                refine Finset.sum_congr rfl fun i _ => ?_
                rw [Finset.sum_mul]
                refine Finset.sum_congr rfl fun j _ => ?_
                split_ifs <;> ring
          _ = ∑ i ∈ Finset.range a.length, ∑ j ∈ Finset.range b.length,
                ∑ k ∈ Finset.range (a.length + b.length),
                ((a.getD i 0 : ℝ) * (b.getD j 0 : ℝ)) *
                ((if i + j = k then Reference.mode w k else 0) +
                 (if Int.natAbs ((i : ℤ) - (j : ℤ)) = k then Reference.mode w k else 0)) := by
                rw [Finset.sum_comm]; refine Finset.sum_congr rfl fun i _ => Finset.sum_comm
          _ = ∑ i ∈ Finset.range a.length, ∑ j ∈ Finset.range b.length,
                ((a.getD i 0 : ℝ) * (b.getD j 0 : ℝ)) *
                (Reference.mode w (i + j) + Reference.mode w (Int.natAbs ((i : ℤ) - (j : ℤ)))) := by
                refine Finset.sum_congr rfl fun i hi => Finset.sum_congr rfl fun j hj => ?_
                have hi' : i < a.length := Finset.mem_range.mp hi
                have hj' : j < b.length := Finset.mem_range.mp hj
                rw [← Finset.mul_sum, Finset.sum_add_distrib]
                congr 1
                rw [Finset.sum_ite_eq, if_pos (Finset.mem_range.mpr (by omega)),
                    Finset.sum_ite_eq, if_pos (Finset.mem_range.mpr (by omega))]
          _ = 2 * (∑ i ∈ Finset.range a.length, (a.getD i 0 : ℝ) * Reference.mode w i) *
                (∑ j ∈ Finset.range b.length, (b.getD j 0 : ℝ) * Reference.mode w j) := by
                rw [mul_assoc, Finset.sum_mul_sum, Finset.mul_sum]
                refine Finset.sum_congr rfl fun i _ => ?_
                rw [Finset.mul_sum]
                refine Finset.sum_congr rfl fun j _ => ?_
                have hm := mode_mul w hw i j
                have h2m : 2 * (Reference.mode w i * Reference.mode w j) =
                        Reference.mode w (i + j) + Reference.mode w (Int.natAbs ((i : ℤ) - (j : ℤ))) := by linarith
                calc (a.getD i 0 : ℝ) * (b.getD j 0 : ℝ) *
                        (Reference.mode w (i + j) + Reference.mode w (Int.natAbs ((i : ℤ) - (j : ℤ))))
                    = (a.getD i 0 : ℝ) * (b.getD j 0 : ℝ) * (2 * (Reference.mode w i * Reference.mode w j)) := by rw [← h2m]
                  _ = 2 * ((a.getD i 0 : ℝ) * Reference.mode w i * ((b.getD j 0 : ℝ) * Reference.mode w j)) := by ring
    rw [hsum]; unfold evalChebZ; ring

private theorem chebMulTruncZ_spec (a b : List ℤ) (maxDeg : ℕ) {w : ℝ} (hw : |w| ≤ 1) :
        |evalChebZ (chebMulTruncZ a b maxDeg).1 w - evalChebZ a w * evalChebZ b w| ≤
            ((chebMulTruncZ a b maxDeg).2 : ℝ) / (SC192 : ℝ) := by
    rw [← evalChebRaw_mul a b hw]
    set raw := chebMulRaw a b
    set K := min (maxDeg + 1) raw.length
    have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
    have h2sc_pos : (0 : ℝ) < 2 * (SC192 : ℝ) := by positivity
    have hlen_kept : (chebMulTruncZ a b maxDeg).1.length = K := by
        simp [chebMulTruncZ, K, raw]
    have hsplit : (∑ k ∈ Finset.range raw.length, (raw.getD k 0 : ℝ) * Reference.mode w k) =
            (∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) +
            (∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) := by
        rw [← Finset.sum_range_add, show K + (raw.length - K) = raw.length by omega]
    unfold evalChebZ
    rw [hlen_kept, hsplit, add_div]
    have hkept_err : |(∑ m ∈ Finset.range K, (((chebMulTruncZ a b maxDeg).1.getD m 0 : ℝ) * Reference.mode w m)) / (SC192 : ℝ) -
            (∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC192 : ℝ) * (SC192 : ℝ))| ≤
            (K : ℝ) / (SC192 : ℝ) := by
        rw [Finset.sum_div, Finset.sum_div, ← Finset.sum_sub_distrib]
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        have hterm : ∀ k ∈ Finset.range K,
                |((chebMulTruncZ a b maxDeg).1.getD k 0 : ℝ) * Reference.mode w k / (SC192 : ℝ) -
                    (raw.getD k 0 : ℝ) * Reference.mode w k / (2 * (SC192 : ℝ) * (SC192 : ℝ))| ≤
                1 / (SC192 : ℝ) := by
            intro k hk
            have hkK : k < K := Finset.mem_range.mp hk
            have hk1 : k < (chebMulTruncZ a b maxDeg).1.length := by omega
            have hk2 : k < raw.length := by omega
            have hget : (chebMulTruncZ a b maxDeg).1.getD k 0 = raw.getD k 0 / (2 * SC192Z) := by
                rw [list_getD_eq _ _ hk1, list_getD_eq _ _ hk2]
                simp [chebMulTruncZ, raw]
            rw [hget]
            set x := raw.getD k 0
            have hmod := Int.mul_ediv_add_emod x (2 * SC192Z)
            have hrem0 : 0 ≤ x % (2 * SC192Z) := Int.emod_nonneg x (by unfold SC192Z SC192; decide)
            have hrem1 : x % (2 * SC192Z) < 2 * SC192Z := Int.emod_lt_of_pos x (by unfold SC192Z SC192; decide)
            have hmod_r : (2 * (SC192 : ℝ)) * ((x / (2 * SC192Z) : ℤ) : ℝ) + ((x % (2 * SC192Z) : ℤ) : ℝ) = (x : ℝ) := by
                have : ((2 * SC192Z * (x / (2 * SC192Z)) + x % (2 * SC192Z) : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                simpa [SC192Z] using this
            have hr0 : (0 : ℝ) ≤ ((x % (2 * SC192Z) : ℤ) : ℝ) := by exact_mod_cast hrem0
            have hr1 : ((x % (2 * SC192Z) : ℤ) : ℝ) ≤ 2 * (SC192 : ℝ) := by
                have : x % (2 * SC192Z) ≤ 2 * SC192Z := hrem1.le
                simpa [SC192Z] using (Int.cast_le (R := ℝ)).mpr this
            have heq : ((x / (2 * SC192Z) : ℤ) : ℝ) * Reference.mode w k / (SC192 : ℝ) -
                    (x : ℝ) * Reference.mode w k / (2 * (SC192 : ℝ) * (SC192 : ℝ)) =
                    -((((x % (2 * SC192Z) : ℤ) : ℝ) / (2 * (SC192 : ℝ))) * Reference.mode w k / (SC192 : ℝ)) := by
                have h2sc_ne : (2 * (SC192 : ℝ)) ≠ 0 := h2sc_pos.ne'
                field_simp [hsc_pos.ne', h2sc_ne]
                have hmul := congrArg (· * Reference.mode w k) hmod_r
                linarith
            rw [heq, abs_neg, abs_div, abs_of_pos hsc_pos, abs_mul,
                abs_of_nonneg (div_nonneg hr0 h2sc_pos.le)]
            refine div_le_div_of_nonneg_right ?_ hsc_pos.le
            calc _ ≤ 1 * 1 := mul_le_mul ((div_le_one h2sc_pos).mpr hr1) (abs_mode_le hw k) (abs_nonneg _) (by norm_num)
              _ = 1 := one_mul 1
        refine (Finset.sum_le_sum hterm).trans ?_
        rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, ← mul_div_assoc, mul_one]
    have htail_err : |(∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) /
            (2 * (SC192 : ℝ) * (SC192 : ℝ))| ≤
            (((raw.drop (maxDeg + 1)).foldl (fun acc x => acc + (x.natAbs + 2 * SC192 - 1) / (2 * SC192)) 0 : ℕ) : ℝ) / (SC192 : ℝ) := by
        have hdrop_sum : ∀ (l : List ℤ) (init : ℕ),
                l.foldl (fun acc x => acc + (x.natAbs + 2 * SC192 - 1) / (2 * SC192)) init =
                init + ∑ j ∈ Finset.range l.length, ((l.getD j 0).natAbs + 2 * SC192 - 1) / (2 * SC192) := by
            intro l; induction l with
            | nil => intro init; simp
            | cons x xs ih =>
                intro init
                simp only [List.foldl_cons, List.length_cons, Finset.sum_range_succ',
                    List.getD_cons_zero, List.getD_cons_succ, ih]
                omega
        rw [hdrop_sum, Nat.zero_add, List.length_drop, show raw.length - (maxDeg + 1) = raw.length - K by omega]
        have hd_pos : (0 : ℝ) < 2 * (SC192 : ℝ) * (SC192 : ℝ) := by positivity
        rw [abs_div, abs_of_pos hd_pos]
        refine (div_le_div_of_nonneg_right (Finset.abs_sum_le_sum_abs _ _) hd_pos.le).trans ?_
        rw [Finset.sum_div, Nat.cast_sum, Finset.sum_div]
        refine Finset.sum_le_sum fun k hk => ?_
        have hk' : k < raw.length - K := Finset.mem_range.mp hk
        have hget_drop : (raw.drop (maxDeg + 1)).getD k 0 = raw.getD (K + k) 0 := by
            have h1 : k < (raw.drop (maxDeg + 1)).length := by simp; omega
            have h2 : K + k < raw.length := by omega
            have hKeq : maxDeg + 1 = K := by omega
            rw [list_getD_eq _ _ h1, list_getD_eq _ _ h2, List.getElem_drop]
            congr 1; omega
        rw [hget_drop, abs_mul]
        set x := raw.getD (K + k) 0
        have hx1 : |(x : ℝ) * Reference.mode w (K + k)| ≤ (x.natAbs : ℝ) := by
            rw [abs_mul, abs_int_cast x]
            exact mul_le_of_le_one_right (Nat.cast_nonneg _) (abs_mode_le hw _)
        have hceil : x.natAbs ≤ (2 * SC192) * ((x.natAbs + 2 * SC192 - 1) / (2 * SC192)) :=
            ceil_div_nat x.natAbs (2 * SC192) (by unfold SC192; positivity)
        have hcr : (x.natAbs : ℝ) ≤ (2 * (SC192 : ℝ)) * (((x.natAbs + 2 * SC192 - 1) / (2 * SC192) : ℕ) : ℝ) := by
            exact_mod_cast hceil
        calc |(x : ℝ)| * |Reference.mode w (K + k)| / (2 * (SC192 : ℝ) * (SC192 : ℝ))
            = |(x : ℝ) * Reference.mode w (K + k)| / (2 * (SC192 : ℝ) * (SC192 : ℝ)) := by rw [abs_mul]
          _ ≤ (x.natAbs : ℝ) / (2 * (SC192 : ℝ) * (SC192 : ℝ)) := div_le_div_of_nonneg_right hx1 (by positivity)
          _ ≤ ((2 * (SC192 : ℝ)) * (((x.natAbs + 2 * SC192 - 1) / (2 * SC192) : ℕ) : ℝ)) /
                (2 * (SC192 : ℝ) * (SC192 : ℝ)) := div_le_div_of_nonneg_right hcr (by positivity)
          _ = (((x.natAbs + 2 * SC192 - 1) / (2 * SC192) : ℕ) : ℝ) / (SC192 : ℝ) := by
                field_simp [hsc_pos.ne']
    have h2eq : ((chebMulTruncZ a b maxDeg).2 : ℝ) / (SC192 : ℝ) =
            (((raw.drop (maxDeg + 1)).foldl (fun acc x => acc + (x.natAbs + 2 * SC192 - 1) / (2 * SC192)) 0 : ℕ) : ℝ) / (SC192 : ℝ) +
            (K : ℝ) / (SC192 : ℝ) := by
        simp only [chebMulTruncZ, raw, List.length_map, List.length_take, K, Nat.cast_add, add_div]
    rw [h2eq]
    have hsub : (∑ m ∈ Finset.range K, (((chebMulTruncZ a b maxDeg).1.getD m 0 : ℝ) * Reference.mode w m)) / (SC192 : ℝ) -
            ((∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC192 : ℝ) * (SC192 : ℝ)) +
             (∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) / (2 * (SC192 : ℝ) * (SC192 : ℝ))) =
            ((∑ m ∈ Finset.range K, (((chebMulTruncZ a b maxDeg).1.getD m 0 : ℝ) * Reference.mode w m)) / (SC192 : ℝ) -
             (∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC192 : ℝ) * (SC192 : ℝ))) -
            (∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) / (2 * (SC192 : ℝ) * (SC192 : ℝ)) := by ring
    rw [hsub]
    linarith [abs_sub
        ((∑ m ∈ Finset.range K, (((chebMulTruncZ a b maxDeg).1.getD m 0 : ℝ) * Reference.mode w m)) / (SC192 : ℝ) -
         (∑ k ∈ Finset.range K, (raw.getD k 0 : ℝ) * Reference.mode w k) / (2 * (SC192 : ℝ) * (SC192 : ℝ)))
        ((∑ k ∈ Finset.range (raw.length - K), (raw.getD (K + k) 0 : ℝ) * Reference.mode w (K + k)) / (2 * (SC192 : ℝ) * (SC192 : ℝ)))]


def bandLE28 (i : Fin 8) : ℤ := match i.val with
    | 0 => -32946247235182830000000000000
    | 1 => 32946245235182830000000000000
    | 2 => 99636102054499270000000000000
    | 3 => 168723170208056440000000000000
    | 4 => 241688411390962520000000000000
    | 5 => 319720571922356280000000000000
    | 6 => 403688400000000000000000000000
    | _ => 493530000000000000000000000000

def bandRE28 (i : Fin 8) : ℤ := match i.val with
    | 0 => 32946247235182830000000000000
    | 1 => 99636104054499270000000000000
    | 2 => 168723172208056440000000000000
    | 3 => 241688413390962520000000000000
    | 4 => 319721371922356280000000000000
    | 5 => 403744900000000000000000000000
    | 6 => 495340000000000000000000000000
    | _ => 575500000000000000000000000000

def lRefE28 (i : Fin 8) : ℤ := match i.val with
    | 0 => -32946246235182816645415760748
    | 1 => 32946246235182816645415760748
    | 2 => 99636103054499198934723907767
    | 3 => 168723171208054127648972387173
    | 4 => 241688412390318356513284141148
    | 5 => 319720968907385478925999073126
    | 6 => 403716631109235662545275115222
    | _ => 494400840507420157937557022706

def rRefE28 (i : Fin 8) : ℤ := match i.val with
    | 0 => 32946246235182816645415760748
    | 1 => 99636103054499198934723907767
    | 2 => 168723171208054127648972387173
    | 3 => 241688412390318356513284141148
    | 4 => 319720968907385478925999073126
    | 5 => 403716631109235662545275115222
    | 6 => 494400840507420157937557022706
    | _ => 575500000000000000000000000000

private def bandMidR (i : Fin 8) : ℝ := ((bandLE28 i + bandRE28 i : ℤ) : ℝ) / (2 * (E28N : ℝ))
private def bandHalfR (i : Fin 8) : ℝ := ((bandRE28 i - bandLE28 i : ℤ) : ℝ) / (2 * (E28N : ℝ))
private def alphaInt (i : Fin 8) : ℤ :=
    (((bandLE28 i + bandRE28 i) - (lRefE28 i + rRefE28 i)) * SC192Z) / (rRefE28 i - lRefE28 i)
private def betaInt (i : Fin 8) : ℤ :=
    ((bandRE28 i - bandLE28 i) * SC192Z) / (rRefE28 i - lRefE28 i)

private def chebBuildLoop (i : Fin 8) (aI bI : ℤ) :
        ℕ → ℕ → List ℤ → List ℤ → ℕ → ℕ → List ℤ → ℕ → List ℤ × ℕ
    | 0, _, _, _, _, _, acc, eAcc => (acc, eAcc)
    | fuel + 1, j, tPrev, tCurr, ePrev, eCurr, acc, eAcc =>
        if h : j < 26 then
            let cj := coefficients i ⟨j, h⟩
            let scaled := tCurr.map fun x => (cj * x) / (E28N : ℤ)
            let tL1 := absSumL tCurr
            let eStep := (cj.natAbs * eCurr + E28N - 1) / E28N + scaled.length
            let acc' := chebAddZ acc scaled
            let eAcc' := eAcc + eStep
            if fuel == 0 then (acc', eAcc')
            else
                let (prod, eMul) := chebMulTruncZ [2 * aI, 2 * bI] tCurr 26
                let tNext := chebSubZ prod tPrev
                let eNext := ePrev + 3 * eCurr + eMul + 4 * ((tL1 + SC192 - 1) / SC192)
                chebBuildLoop i aI bI fuel (j + 1) tCurr tNext eCurr eNext acc' eAcc'
        else (acc, eAcc)

private def chebBuildBand (i : Fin 8) : List ℤ × ℕ :=
    chebBuildLoop i (alphaInt i) (betaInt i) 25 1 [SC192Z] [alphaInt i, betaInt i] 0 2 [] 0

private theorem chebBuildBand_def (i : Fin 8) :
        chebBuildBand i =
        chebBuildLoop i (alphaInt i) (betaInt i) 25 1 [SC192Z] [alphaInt i, betaInt i] 0 2 [] 0 := rfl

private def chebForceLoop (uC : List ℤ) (uL1 : ℕ) (dR : List ℤ) (D_C : ℕ) :
        ℕ → ℕ → List ℤ → ℕ → List ℤ → ℕ → List ℤ × ℕ
    | 0, _, _, _, acc, eAcc => (acc, eAcc)
    | fuel + 1, k, pw, ePw, acc, eAcc =>
        let dk := dR.getD k 0
        let term := pw.map fun x => (dk * x) / SC192Z
        let eTerm := (dk.natAbs * ePw + SC192 - 1) / SC192 + term.length
        let acc' := chebAddZ acc term
        let eAcc' := eAcc + eTerm
        if fuel == 0 then (acc', eAcc')
        else
            let (pw', eMul) := chebMulTruncZ pw uC D_C
            let ePw' := (ePw * uL1 + SC192 - 1) / SC192 + eMul
            chebForceLoop uC uL1 dR D_C fuel (k + 1) pw' ePw' acc' eAcc'

private def chebForceBandGen (i : Fin 8) (uC : List ℤ) (eU : ℕ) : List ℤ × ℕ :=
    let uL1 := absSumL uC
    let dR := dRList i
    let K_DR := 24
    let D_C := 24
    let c0 := coefficients i 0
    let mid2 := bandLE28 i + bandRE28 i
    let half2 := bandRE28 i - bandLE28 i
    let f0 := ((2 * c0 - mid2) * SC192Z) / (25 * (E28N : ℤ))
    let f1 := (-half2 * SC192Z) / (25 * (E28N : ℤ))
    let baseF := chebAddZ [f0, f1] (uC.map fun x => (2 * x) / 25)
    let eBase := 2 + uC.length + (2 * eU + 24) / 25
    let lp := chebForceLoop uC uL1 dR D_C (K_DR + 1) 0 [SC192Z] 0 baseF eBase
    let rBound := (uL1 + eU) * 100 / SC192 + 1
    let tailErr := (dR.drop (K_DR + 1)).zipIdx (K_DR + 1) |>.foldl (fun acc (dk, k) =>
        acc + (dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) 0
    let lipErr := 50 * eU
    (lp.1, lp.2 + tailErr + lipErr)

private def chebForceBand (i : Fin 8) : List ℤ × ℕ :=
    chebForceBandGen i (chebBuildBand i).1 (chebBuildBand i).2

private theorem chebForceBandGen_eq (i : Fin 8) (uC : List ℤ) (eU : ℕ) :
        let uL1 := absSumL uC
        let dR := dRList i
        let K_DR := 24
        let c0 := coefficients i 0
        let mid2 := bandLE28 i + bandRE28 i
        let half2 := bandRE28 i - bandLE28 i
        let f0 := ((2 * c0 - mid2) * SC192Z) / (25 * (E28N : ℤ))
        let f1 := (-half2 * SC192Z) / (25 * (E28N : ℤ))
        let baseF := chebAddZ [f0, f1] (uC.map fun x => (2 * x) / 25)
        let eBase := 2 + uC.length + (2 * eU + 24) / 25
        let lp := chebForceLoop uC uL1 dR 24 (K_DR + 1) 0 [SC192Z] 0 baseF eBase
        let rBound := (uL1 + eU) * 100 / SC192 + 1
        let tailErr := (dR.drop (K_DR + 1)).zipIdx (K_DR + 1) |>.foldl (fun acc (dk, k) =>
            acc + (dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) 0
        chebForceBandGen i uC eU = (lp.1, lp.2 + tailErr + 50 * eU) := rfl


private def check_stat_band_gen (i : Fin 8) (cb fb : List ℤ × ℕ) : Bool :=
    let radLim := radNum i * SC192 / 100
    decide (absSumL cb.1 + cb.2 ≤ radLim ∧
        2 * ((alphaInt i).natAbs + (betaInt i).natAbs + 2) ≤ 3 * SC192 ∧
        (absSumL fb.1 + fb.2) * 10^30 + errE30Val i * SC192 ≤ 2 * gE30Val i * SC192)

private theorem check_stat_band_gen_sound (i : Fin 8) (cb fb : List ℤ × ℕ)
        (h : check_stat_band_gen i cb fb = true) :
        absSumL cb.1 + cb.2 ≤ (radNum i * SC192 / 100) ∧
        2 * ((alphaInt i).natAbs + (betaInt i).natAbs + 2) ≤ 3 * SC192 ∧
        (absSumL fb.1 + fb.2) * 10^30 + errE30Val i * SC192 ≤
            2 * gE30Val i * SC192 :=
    of_decide_eq_true h

def check_stat_band (i : Fin 8) : Bool :=
    check_stat_band_gen i (chebBuildBand i) (chebForceBand i)


def Stationary : Prop := ∀ i, check_stat_band i = true

private theorem large_arg_reparam (i : Fin 8) (w : ℝ) :
        large.arg i (bandMidR i + bandHalfR i * w) =
            (((bandLE28 i + bandRE28 i) - (lRefE28 i + rRefE28 i) : ℤ) : ℝ) / ((rRefE28 i - lRefE28 i : ℤ) : ℝ) +
            ((bandRE28 i - bandLE28 i : ℤ) : ℝ) / ((rRefE28 i - lRefE28 i : ℤ) : ℝ) * w := by
    have hl : Fin.cons (α := fun _ => ℝ) large.first large.cuts i = (lRefE28 i : ℝ) / (E28N : ℝ) := by
        rcases i with ⟨i, hi⟩
        match i, hi with
        | 0, _ => change large.first = _; rw [large_first_eq]; norm_num [lRefE28, E28N, Matrix.cons_val]
        | 1, _ => change large.cuts 0 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 2, _ => change large.cuts 1 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 3, _ => change large.cuts 2 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 4, _ => change large.cuts 3 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 5, _ => change large.cuts 4 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 6, _ => change large.cuts 5 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 7, _ => change large.cuts 6 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
    have hr : stop large.cuts large.last i = (rRefE28 i : ℝ) / (E28N : ℝ) := by
        rcases i with ⟨i, hi⟩
        match i, hi with
        | 0, _ => change large.cuts 0 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 1, _ => change large.cuts 1 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 2, _ => change large.cuts 2 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 3, _ => change large.cuts 3 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 4, _ => change large.cuts 4 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 5, _ => change large.cuts 5 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 6, _ => change large.cuts 6 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 7, _ => change large.last = _; rw [large_last_eq]; norm_num [rRefE28, E28N, Matrix.cons_val]
    have hden : ((rRefE28 i - lRefE28 i : ℤ) : ℝ) ≠ 0 := by
        fin_cases i <;> norm_num [rRefE28, lRefE28, Matrix.cons_val]
    have hE : (E28N : ℝ) ≠ 0 := by norm_num [E28N]
    unfold Model.arg bandMidR bandHalfR; dsimp only
    rw [hl, hr]
    push_cast at hden ⊢
    field_simp [hden, hE]; ring

private theorem chebBuildBand_spec (stat : Stationary) (i : Fin 8) {w : ℝ} (hw : |w| ≤ 1) :
        |large.curve i (bandMidR i + bandHalfR i * w) - large.coeff i (0 : Fin 26) -
            evalChebZ (chebBuildBand i).1 w| ≤ ((chebBuildBand i).2 : ℝ) / (SC192 : ℝ) := by
    have hab : 2 * ((alphaInt i).natAbs + (betaInt i).natAbs + 2) ≤ 3 * SC192 :=
        (check_stat_band_gen_sound i (chebBuildBand i) (chebForceBand i) (stat i)).2.1
    have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
    have hE_pos : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
    set aR : ℝ := (((bandLE28 i + bandRE28 i) - (lRefE28 i + rRefE28 i) : ℤ) : ℝ) / ((rRefE28 i - lRefE28 i : ℤ) : ℝ)
    set bR : ℝ := ((bandRE28 i - bandLE28 i : ℤ) : ℝ) / ((rRefE28 i - lRefE28 i : ℤ) : ℝ)
    set u := aR + bR * w
    have harg : large.arg i (bandMidR i + bandHalfR i * w) = u := large_arg_reparam i w
    have ha_err : |(alphaInt i : ℝ) / (SC192 : ℝ) - aR| ≤ 1 / (SC192 : ℝ) := by
        have hdp : 0 < rRefE28 i - lRefE28 i := by fin_cases i <;> decide
        have h1 := int_ediv_err (((bandLE28 i + bandRE28 i) - (lRefE28 i + rRefE28 i)) * SC192Z) (rRefE28 i - lRefE28 i) hdp
        have hdp_ne : ((rRefE28 i - lRefE28 i : ℤ) : ℝ) ≠ 0 := by
            have : (0 : ℝ) < ((rRefE28 i - lRefE28 i : ℤ) : ℝ) := by exact_mod_cast hdp
            exact this.ne'
        have heq : (alphaInt i : ℝ) / (SC192 : ℝ) - aR =
                (((alphaInt i : ℝ) - (((((bandLE28 i + bandRE28 i) - (lRefE28 i + rRefE28 i)) * SC192Z : ℤ) : ℝ) /
                  ((rRefE28 i - lRefE28 i : ℤ) : ℝ))) / (SC192 : ℝ)) := by
            unfold aR SC192Z; push_cast; field_simp [hsc_pos.ne', hdp_ne]
        rw [heq, abs_div, abs_of_pos hsc_pos]
        exact div_le_div_of_nonneg_right (by simpa [alphaInt] using h1) hsc_pos.le
    have hb_err : |(betaInt i : ℝ) / (SC192 : ℝ) - bR| ≤ 1 / (SC192 : ℝ) := by
        have hdp : 0 < rRefE28 i - lRefE28 i := by fin_cases i <;> decide
        have h1 := int_ediv_err ((bandRE28 i - bandLE28 i) * SC192Z) (rRefE28 i - lRefE28 i) hdp
        have hdp_ne : ((rRefE28 i - lRefE28 i : ℤ) : ℝ) ≠ 0 := by
            have : (0 : ℝ) < ((rRefE28 i - lRefE28 i : ℤ) : ℝ) := by exact_mod_cast hdp
            exact this.ne'
        have heq : (betaInt i : ℝ) / (SC192 : ℝ) - bR =
                (((betaInt i : ℝ) - ((((bandRE28 i - bandLE28 i) * SC192Z : ℤ) : ℝ) /
                  ((rRefE28 i - lRefE28 i : ℤ) : ℝ))) / (SC192 : ℝ)) := by
            unfold bR SC192Z; push_cast; field_simp [hsc_pos.ne', hdp_ne]
        rw [heq, abs_div, abs_of_pos hsc_pos]
        exact div_le_div_of_nonneg_right (by simpa [betaInt] using h1) hsc_pos.le
    have h2u_le : |2 * u| ≤ 3 := by
        have hab_r : 2 * (((alphaInt i).natAbs : ℝ) + ((betaInt i).natAbs : ℝ) + 2) ≤ 3 * (SC192 : ℝ) := by
            exact_mod_cast hab
        have ha_abs : |aR| ≤ (((alphaInt i).natAbs : ℝ) + 1) / (SC192 : ℝ) := by
            have h1 : |(alphaInt i : ℝ) / (SC192 : ℝ)| = ((alphaInt i).natAbs : ℝ) / (SC192 : ℝ) := by
                rw [abs_div, abs_of_pos hsc_pos, abs_int_cast (alphaInt i)]
            have h2 := abs_sub_abs_le_abs_sub aR ((alphaInt i : ℝ) / (SC192 : ℝ)); rw [abs_sub_comm] at h2; rw [add_div]; linarith only [h1, h2, ha_err]
        have hb_abs : |bR| ≤ (((betaInt i).natAbs : ℝ) + 1) / (SC192 : ℝ) := by
            have h1 : |(betaInt i : ℝ) / (SC192 : ℝ)| = ((betaInt i).natAbs : ℝ) / (SC192 : ℝ) := by
                rw [abs_div, abs_of_pos hsc_pos, abs_int_cast (betaInt i)]
            have h2 := abs_sub_abs_le_abs_sub bR ((betaInt i : ℝ) / (SC192 : ℝ)); rw [abs_sub_comm] at h2; rw [add_div]; linarith only [h1, h2, hb_err]
        have hu_le : |u| ≤ |aR| + |bR| := by
            have hbw : |bR * w| ≤ |bR| := by rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) hw
            linarith [abs_add_le aR (bR * w)]
        rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
        have : 2 * (|aR| + |bR|) ≤ 3 := by
            rw [← mul_le_mul_iff_left₀ hsc_pos]
            have : (SC192 : ℝ) * (2 * ((((alphaInt i).natAbs : ℝ) + 1) / (SC192 : ℝ) + (((betaInt i).natAbs : ℝ) + 1) / (SC192 : ℝ))) =
                2 * (((alphaInt i).natAbs : ℝ) + ((betaInt i).natAbs : ℝ) + 2) := by field_simp [hsc_pos.ne']; ring
            nlinarith only [hab_r, ha_abs, hb_abs, hsc_pos, this]
        linarith only [hu_le, this]
    have hcurve : large.curve i (bandMidR i + bandHalfR i * w) - large.coeff i (0 : Fin 26) =
            ∑ j ∈ Finset.Ico 1 26, if h : j < 26 then large.coeff i (⟨j, h⟩ : Fin 26) * Reference.mode u j else 0 := by
        change (∑ j : Fin 26, large.coeff i j * Reference.mode (large.arg i (bandMidR i + bandHalfR i * w)) j) - large.coeff i (0 : Fin 26) = _
        rw [harg, Fin.sum_univ_succ]
        simp only [Reference.mode, mul_one, add_sub_cancel_left]
        have h1 : (∑ x : Fin 25, large.coeff i x.succ * Reference.mode u x.succ) =
                ∑ j ∈ Finset.range 25, if h : j < 25 then large.coeff i (⟨j + 1, by omega⟩ : Fin 26) * Reference.mode u (j + 1) else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun x _ => by rw [dif_pos x.isLt]; rfl
        rw [h1]
        have hico : Finset.Ico 1 26 = (Finset.range 25).map ⟨(· + 1), fun _ _ h => by dsimp only at h; omega⟩ := by
            ext x; simp only [Finset.mem_Ico, Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk]
            constructor
            · intro ⟨h1, h2⟩; exact ⟨x - 1, by omega, by omega⟩
            · rintro ⟨a, ha, rfl⟩; omega
        rw [hico, Finset.sum_map]
        refine Finset.sum_congr rfl fun j hj => ?_
        have hj15 : j < 25 := Finset.mem_range.mp hj
        simp only [Function.Embedding.coeFn_mk, dif_pos hj15, dif_pos (show j + 1 < 26 by omega)]
    have hloop : ∀ (fuel j : ℕ), fuel + j = 26 → 1 ≤ j →
            ∀ (tPrev tCurr : List ℤ) (ePrev eCurr : ℕ) (acc : List ℤ) (eAcc : ℕ),
            |evalChebZ tPrev w - Reference.mode u (j - 1)| ≤ (ePrev : ℝ) / (SC192 : ℝ) →
            |evalChebZ tCurr w - Reference.mode u j| ≤ (eCurr : ℝ) / (SC192 : ℝ) →
            |evalChebZ acc w - ∑ m ∈ Finset.Ico 1 j, if h : m < 26 then large.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤ (eAcc : ℝ) / (SC192 : ℝ) →
            |evalChebZ (chebBuildLoop i (alphaInt i) (betaInt i) fuel j tPrev tCurr ePrev eCurr acc eAcc).1 w -
                ∑ m ∈ Finset.Ico 1 26, if h : m < 26 then large.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤
                ((chebBuildLoop i (alphaInt i) (betaInt i) fuel j tPrev tCurr ePrev eCurr acc eAcc).2 : ℝ) / (SC192 : ℝ) := by
        intro fuel
        induction fuel with
        | zero =>
            intro j hfj _ tPrev tCurr ePrev eCurr acc eAcc _ _ hacc
            have hj_eq : j = 26 := by omega
            subst hj_eq; simpa [chebBuildLoop] using hacc
        | succ d ih =>
            intro j hfj hj1 tPrev tCurr ePrev eCurr acc eAcc hP hC hacc
            have hjlt : j < 26 := by omega
            unfold chebBuildLoop
            rw [dif_pos hjlt]
            dsimp only
            set cj := coefficients i ⟨j, hjlt⟩
            set scaled := tCurr.map fun x => (cj * x) / (E28N : ℤ)
            set eStep := (cj.natAbs * eCurr + E28N - 1) / E28N + scaled.length
            have hsc_err : |evalChebZ scaled w - large.coeff i ⟨j, hjlt⟩ * Reference.mode u j| ≤ (eStep : ℝ) / (SC192 : ℝ) := by
                have hscaled_diff : |evalChebZ scaled w - (cj : ℝ) / (E28N : ℝ) * evalChebZ tCurr w| ≤
                        (scaled.length : ℝ) / (SC192 : ℝ) := by
                    unfold evalChebZ
                    have hlen_s : scaled.length = tCurr.length := by simp [scaled]
                    rw [hlen_s, mul_div_assoc', ← sub_div, Finset.mul_sum, ← Finset.sum_sub_distrib]
                    rw [abs_div, abs_of_pos hsc_pos]
                    refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
                    have hterm : ∀ k ∈ Finset.range tCurr.length,
                            |(scaled.getD k 0 : ℝ) * Reference.mode w k -
                                (cj : ℝ) / (E28N : ℝ) * ((tCurr.getD k 0 : ℝ) * Reference.mode w k)| ≤ 1 := by
                        intro k hk
                        have hk' : k < tCurr.length := Finset.mem_range.mp hk
                        have hgs : scaled.getD k 0 = (cj * tCurr.getD k 0) / (E28N : ℤ) := by
                            rw [list_getD_eq _ _ (by omega), list_getD_eq _ _ hk']
                            simp [scaled]
                        rw [hgs]
                        set x := cj * tCurr.getD k 0
                        have hmod := Int.mul_ediv_add_emod x (E28N : ℤ)
                        have hr0 : 0 ≤ x % (E28N : ℤ) := Int.emod_nonneg x (by unfold E28N; decide)
                        have hr1 : x % (E28N : ℤ) < (E28N : ℤ) := Int.emod_lt_of_pos x (by unfold E28N; decide)
                        have hmod_r : (E28N : ℝ) * ((x / (E28N : ℤ) : ℤ) : ℝ) + ((x % (E28N : ℤ) : ℤ) : ℝ) = (x : ℝ) := by
                            have : (((E28N : ℤ) * (x / (E28N : ℤ)) + x % (E28N : ℤ) : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                            simpa using this
                        have heq : ((x / (E28N : ℤ) : ℤ) : ℝ) * Reference.mode w k -
                                (cj : ℝ) / (E28N : ℝ) * ((tCurr.getD k 0 : ℝ) * Reference.mode w k) =
                                -(((x % (E28N : ℤ) : ℤ) : ℝ) / (E28N : ℝ)) * Reference.mode w k := by
                            have hx : (x : ℝ) = (cj : ℝ) * (tCurr.getD k 0 : ℝ) := by simp [x]
                            have hlin : (E28N : ℝ) * ((x / (E28N : ℤ) : ℤ) : ℝ) - (cj : ℝ) * (tCurr.getD k 0 : ℝ) =
                                    -((x % (E28N : ℤ) : ℤ) : ℝ) := by linarith only [hmod_r, hx]
                            field_simp [hE_pos.ne']; linear_combination (Reference.mode w k) * hlin
                        rw [heq, abs_mul, abs_neg, abs_of_nonneg (div_nonneg (by exact_mod_cast hr0) hE_pos.le)]
                        have hq1 : ((x % (E28N : ℤ) : ℤ) : ℝ) / (E28N : ℝ) ≤ 1 :=
                            (div_le_one hE_pos).mpr (by exact_mod_cast hr1.le)
                        calc _ ≤ 1 * 1 := mul_le_mul hq1 (abs_mode_le hw k) (abs_nonneg _) (by norm_num)
                          _ = 1 := one_mul 1
                    refine (Finset.sum_le_sum hterm).trans ?_
                    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
                have hc_eq : large.coeff i ⟨j, hjlt⟩ = (cj : ℝ) / (E28N : ℝ) := large_coeff_eq_e28 i ⟨j, hjlt⟩
                rw [hc_eq]
                have h2 : |(cj : ℝ) / (E28N : ℝ) * (evalChebZ tCurr w - Reference.mode u j)| ≤
                        (((cj.natAbs * eCurr + E28N - 1) / E28N : ℕ) : ℝ) / (SC192 : ℝ) := by
                    rw [abs_mul, abs_div, abs_of_pos hE_pos,
                        abs_int_cast cj]
                    have h1 := mul_le_mul_of_nonneg_left hC (div_nonneg (Nat.cast_nonneg cj.natAbs) hE_pos.le)
                    have hceil : cj.natAbs * eCurr ≤ E28N * ((cj.natAbs * eCurr + E28N - 1) / E28N) :=
                        ceil_div_nat (cj.natAbs * eCurr) E28N (by unfold E28N; positivity)
                    have hcr : (cj.natAbs : ℝ) * (eCurr : ℝ) ≤ (E28N : ℝ) * (((cj.natAbs * eCurr + E28N - 1) / E28N : ℕ) : ℝ) := by
                        exact_mod_cast hceil
                    calc _ ≤ (cj.natAbs : ℝ) / (E28N : ℝ) * ((eCurr : ℝ) / (SC192 : ℝ)) := h1
                      _ = ((cj.natAbs : ℝ) * (eCurr : ℝ)) / ((E28N : ℝ) * (SC192 : ℝ)) := by ring
                      _ ≤ ((E28N : ℝ) * (((cj.natAbs * eCurr + E28N - 1) / E28N : ℕ) : ℝ)) / ((E28N : ℝ) * (SC192 : ℝ)) :=
                            div_le_div_of_nonneg_right hcr (by positivity)
                      _ = (((cj.natAbs * eCurr + E28N - 1) / E28N : ℕ) : ℝ) / (SC192 : ℝ) := by
                            field_simp [hE_pos.ne']
                have htri := abs_add_le (evalChebZ scaled w - (cj : ℝ) / (E28N : ℝ) * evalChebZ tCurr w)
                    ((cj : ℝ) / (E28N : ℝ) * (evalChebZ tCurr w - Reference.mode u j))
                have heq : (evalChebZ scaled w - (cj : ℝ) / (E28N : ℝ) * evalChebZ tCurr w) +
                        (cj : ℝ) / (E28N : ℝ) * (evalChebZ tCurr w - Reference.mode u j) =
                        evalChebZ scaled w - (cj : ℝ) / (E28N : ℝ) * Reference.mode u j := by ring
                rw [heq] at htri
                simp only [eStep, Nat.cast_add, add_div]; linarith
            have hacc' : |evalChebZ (chebAddZ acc scaled) w -
                    ∑ m ∈ Finset.Ico 1 (j + 1), if h : m < 26 then large.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤
                    ((eAcc + eStep : ℕ) : ℝ) / (SC192 : ℝ) := by
                rw [evalChebZ_add, Finset.sum_Ico_succ_top hj1, dif_pos hjlt]
                have heq : (evalChebZ acc w + evalChebZ scaled w) -
                        ((∑ m ∈ Finset.Ico 1 j, if h : m < 26 then large.coeff i ⟨m, h⟩ * Reference.mode u m else 0) +
                         large.coeff i ⟨j, hjlt⟩ * Reference.mode u j) =
                        (evalChebZ acc w - ∑ m ∈ Finset.Ico 1 j, if h : m < 26 then large.coeff i ⟨m, h⟩ * Reference.mode u m else 0) +
                        (evalChebZ scaled w - large.coeff i ⟨j, hjlt⟩ * Reference.mode u j) := by ring
                rw [heq, Nat.cast_add, add_div]
                have htri := abs_add_le
                    (evalChebZ acc w - ∑ m ∈ Finset.Ico 1 j, if h : m < 26 then large.coeff i ⟨m, h⟩ * Reference.mode u m else 0)
                    (evalChebZ scaled w - large.coeff i ⟨j, hjlt⟩ * Reference.mode u j)
                linarith only [htri, hacc, hsc_err]
            by_cases hd0 : d = 0
            · subst hd0
              have hj15 : j = 25 := by omega
              subst hj15
              simp only [beq_self_eq_true, ↓reduceIte]; exact hacc'
            · have hbeq : (d == 0) = false := beq_false_of_ne hd0
              rw [if_neg (by simp [hbeq])]
              refine ih (j + 1) (by omega) (by omega) tCurr _ eCurr _ _ _ hC ?_ hacc'
              -- Show |evalChebZ tNext w - Reference.mode u (j + 1)| <= eNext / SC192
              set pM := chebMulTruncZ [2 * alphaInt i, 2 * betaInt i] tCurr 26
              have hmul := chebMulTruncZ_spec [2 * alphaInt i, 2 * betaInt i] tCurr 26 hw
              have h2ab : evalChebZ [2 * alphaInt i, 2 * betaInt i] w =
                      2 * ((alphaInt i : ℝ) / (SC192 : ℝ) + (betaInt i : ℝ) / (SC192 : ℝ) * w) := by
                  unfold evalChebZ
                  simp only [List.length_cons, List.length_nil, Finset.sum_range_succ, Finset.sum_range_zero,
                      List.getD_cons_zero, List.getD_cons_succ, Reference.mode, mul_one, zero_add]
                  push_cast; ring
              have h2ab_err : |evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u| ≤ 4 / (SC192 : ℝ) := by
                  rw [h2ab]
                  have heq : 2 * ((alphaInt i : ℝ) / (SC192 : ℝ) + (betaInt i : ℝ) / (SC192 : ℝ) * w) - 2 * u =
                          2 * ((alphaInt i : ℝ) / (SC192 : ℝ) - aR) + 2 * (((betaInt i : ℝ) / (SC192 : ℝ) - bR) * w) := by
                      unfold u; ring
                  rw [heq]
                  have ht1 : |2 * ((alphaInt i : ℝ) / (SC192 : ℝ) - aR)| ≤ 2 / (SC192 : ℝ) := by
                      rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
                      linarith only [ha_err, show 2 * ((1 : ℝ) / (SC192 : ℝ)) = 2 / (SC192 : ℝ) by ring]
                  have ht2 : |2 * (((betaInt i : ℝ) / (SC192 : ℝ) - bR) * w)| ≤ 2 / (SC192 : ℝ) := by
                      rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2), abs_mul]
                      have hmul := mul_le_mul hb_err hw (abs_nonneg _) (by positivity)
                      linarith only [hmul, show 2 * ((1 : ℝ) / (SC192 : ℝ) * 1) = 2 / (SC192 : ℝ) by ring]
                  have htri := abs_add_le (2 * ((alphaInt i : ℝ) / (SC192 : ℝ) - aR))
                      (2 * (((betaInt i : ℝ) / (SC192 : ℝ) - bR) * w))
                  linarith only [htri, ht1, ht2, show (2 : ℝ) / (SC192 : ℝ) + 2 / (SC192 : ℝ) = 4 / (SC192 : ℝ) by ring]
              have htL1 : |evalChebZ tCurr w| ≤ ((absSumL tCurr + SC192 - 1) / SC192 : ℕ) := by
                  have h1 : |evalChebZ tCurr w| ≤ (absSumL tCurr : ℝ) / (SC192 : ℝ) := by
                      unfold evalChebZ; rw [abs_div, abs_of_pos hsc_pos]
                      refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
                      have hsum_l1 : ∀ (l : List ℤ),
                              (∑ m ∈ Finset.range l.length, |(l.getD m 0 : ℝ) * Reference.mode w m|) ≤ (absSumL l : ℝ) := by
                          intro l; induction l with
                          | nil => simp [absSumL]
                          | cons x xs ih =>
                              simp only [List.length_cons, Finset.sum_range_succ', List.getD_cons_zero,
                                  List.getD_cons_succ, absSumL, Nat.cast_add]
                              have hx : |(x : ℝ) * Reference.mode w 0| ≤ (x.natAbs : ℝ) := by
                                  rw [abs_mul, abs_int_cast x]
                                  exact mul_le_of_le_one_right (Nat.cast_nonneg _) (abs_mode_le hw 0)
                              have hshift : (∑ k ∈ Finset.range xs.length, |(xs.getD k 0 : ℝ) * Reference.mode w (k + 1)|) ≤
                                      (absSumL xs : ℝ) := by
                                  have hstep (k : ℕ) : |(xs.getD k 0 : ℝ) * Reference.mode w (k + 1)| ≤ ((xs.getD k 0).natAbs : ℝ) := by
                                      rw [abs_mul, abs_int_cast (xs.getD k 0)]
                                      exact mul_le_of_le_one_right (Nat.cast_nonneg _) (abs_mode_le hw _)
                                  have hsum_abs (ys : List ℤ) : (∑ k ∈ Finset.range ys.length, ((ys.getD k 0).natAbs : ℝ)) = (absSumL ys : ℝ) := by
                                      induction ys with
                                      | nil => simp [absSumL]
                                      | cons a as iha =>
                                          simp only [List.length_cons, Finset.sum_range_succ', List.getD_cons_zero,
                                              List.getD_cons_succ, absSumL, Nat.cast_add, iha]; ring
                                  exact (Finset.sum_le_sum fun k _ => hstep k).trans_eq (hsum_abs xs)
                              linarith
                      exact hsum_l1 tCurr
                  have hceil : absSumL tCurr ≤ SC192 * ((absSumL tCurr + SC192 - 1) / SC192) :=
                      ceil_div_nat (absSumL tCurr) SC192 (by unfold SC192; positivity)
                  have hcr : (absSumL tCurr : ℝ) ≤ (SC192 : ℝ) * (((absSumL tCurr + SC192 - 1) / SC192 : ℕ) : ℝ) := by
                      exact_mod_cast hceil
                  exact h1.trans ((div_le_iff₀ hsc_pos).mpr (by linarith))
              have hrec : Reference.mode u (j + 1) = 2 * u * Reference.mode u j - Reference.mode u (j - 1) := by
                  cases j with
                  | zero => omega
                  | succ k => simp [Reference.mode]
              rw [evalChebZ_sub, hrec]
              have heq : (evalChebZ pM.1 w - evalChebZ tPrev w) - (2 * u * Reference.mode u j - Reference.mode u (j - 1)) =
                      (evalChebZ pM.1 w - evalChebZ [2 * alphaInt i, 2 * betaInt i] w * evalChebZ tCurr w) +
                      (evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w +
                      (2 * u) * (evalChebZ tCurr w - Reference.mode u j) -
                      (evalChebZ tPrev w - Reference.mode u (j - 1)) := by ring
              rw [heq]
              have t1 : |(evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w| ≤
                      (4 * (((absSumL tCurr + SC192 - 1) / SC192 : ℕ) : ℝ)) / (SC192 : ℝ) := by
                  rw [abs_mul]
                  calc _ ≤ (4 / (SC192 : ℝ)) * (((absSumL tCurr + SC192 - 1) / SC192 : ℕ) : ℝ) :=
                          mul_le_mul h2ab_err htL1 (abs_nonneg _) (by positivity)
                    _ = (4 * (((absSumL tCurr + SC192 - 1) / SC192 : ℕ) : ℝ)) / (SC192 : ℝ) := by ring
              have t2 : |(2 * u) * (evalChebZ tCurr w - Reference.mode u j)| ≤ (3 * (eCurr : ℝ)) / (SC192 : ℝ) := by
                  rw [abs_mul]
                  calc _ ≤ 3 * ((eCurr : ℝ) / (SC192 : ℝ)) := mul_le_mul h2u_le hC (abs_nonneg _) (by norm_num)
                    _ = (3 * (eCurr : ℝ)) / (SC192 : ℝ) := by ring
              simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, add_div]
              have htri1 := abs_sub
                  ((evalChebZ pM.1 w - evalChebZ [2 * alphaInt i, 2 * betaInt i] w * evalChebZ tCurr w) +
                   (evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w +
                   (2 * u) * (evalChebZ tCurr w - Reference.mode u j))
                  (evalChebZ tPrev w - Reference.mode u (j - 1))
              have htri2 := abs_add_le
                  ((evalChebZ pM.1 w - evalChebZ [2 * alphaInt i, 2 * betaInt i] w * evalChebZ tCurr w) +
                   (evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w)
                  ((2 * u) * (evalChebZ tCurr w - Reference.mode u j))
              have htri3 := abs_add_le
                  (evalChebZ pM.1 w - evalChebZ [2 * alphaInt i, 2 * betaInt i] w * evalChebZ tCurr w)
                  ((evalChebZ [2 * alphaInt i, 2 * betaInt i] w - 2 * u) * evalChebZ tCurr w)
              linarith only [htri1, htri2, htri3, hmul, t1, t2, hP]
    have h0 : |evalChebZ [SC192Z] w - Reference.mode u 0| ≤ ((0 : ℕ) : ℝ) / (SC192 : ℝ) := by
        unfold evalChebZ; simp [Reference.mode, SC192Z, hsc_pos.ne']
    have h1 : |evalChebZ [alphaInt i, betaInt i] w - Reference.mode u 1| ≤ ((2 : ℕ) : ℝ) / (SC192 : ℝ) := by
        have heq : evalChebZ [alphaInt i, betaInt i] w - Reference.mode u 1 =
                ((alphaInt i : ℝ) / (SC192 : ℝ) - aR) + ((betaInt i : ℝ) / (SC192 : ℝ) - bR) * w := by
            unfold evalChebZ u
            simp only [List.length_cons, List.length_nil, Finset.sum_range_succ, Finset.sum_range_zero,
                List.getD_cons_zero, List.getD_cons_succ, Reference.mode, mul_one, zero_add]; ring
        rw [heq]
        have ht2 : |((betaInt i : ℝ) / (SC192 : ℝ) - bR) * w| ≤ 1 / (SC192 : ℝ) := by
            rw [abs_mul]
            have hmul := mul_le_mul hb_err hw (abs_nonneg _) (by positivity)
            linarith only [hmul, show (1 : ℝ) / (SC192 : ℝ) * 1 = 1 / (SC192 : ℝ) by ring]
        have htri := abs_add_le ((alphaInt i : ℝ) / (SC192 : ℝ) - aR) (((betaInt i : ℝ) / (SC192 : ℝ) - bR) * w)
        push_cast
        linarith only [htri, ha_err, ht2, show (1 : ℝ) / (SC192 : ℝ) + 1 / (SC192 : ℝ) = 2 / (SC192 : ℝ) by ring]
    have hacc0 : |evalChebZ [] w - ∑ m ∈ Finset.Ico 1 1, if h : m < 26 then large.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤ ((0 : ℕ) : ℝ) / (SC192 : ℝ) := by
        unfold evalChebZ; simp
    have hgen : ∀ (n : ℕ), n = 25 →
            |evalChebZ (chebBuildLoop i (alphaInt i) (betaInt i) n 1 [SC192Z] [alphaInt i, betaInt i] 0 2 [] 0).1 w -
                ∑ m ∈ Finset.Ico 1 26, if h : m < 26 then large.coeff i ⟨m, h⟩ * Reference.mode u m else 0| ≤
                ((chebBuildLoop i (alphaInt i) (betaInt i) n 1 [SC192Z] [alphaInt i, betaInt i] 0 2 [] 0).2 : ℝ) / (SC192 : ℝ) := by
        intro n hn
        exact hloop n 1 (by omega) le_rfl [SC192Z] [alphaInt i, betaInt i] 0 2 [] 0 h0 h1 hacc0
    rw [hcurve, abs_sub_comm, chebBuildBand_def]
    exact hgen 25 rfl


private theorem abs_evalChebZ_le (cs : List ℤ) {w : ℝ} (hw : |w| ≤ 1) :
        |evalChebZ cs w| ≤ (absSumL cs : ℝ) / (SC192 : ℝ) := by
    have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
    unfold evalChebZ; rw [abs_div, abs_of_pos hsc_pos]
    refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
    have hsum_abs (ys : List ℤ) : (∑ k ∈ Finset.range ys.length, ((ys.getD k 0).natAbs : ℝ)) = (absSumL ys : ℝ) := by
        induction ys with
        | nil => simp [absSumL]
        | cons a as iha =>
            simp only [List.length_cons, Finset.sum_range_succ', List.getD_cons_zero,
                List.getD_cons_succ, absSumL, Nat.cast_add, iha]; ring
    refine (Finset.sum_le_sum fun k _ => ?_).trans_eq (hsum_abs cs)
    rw [abs_mul, abs_int_cast (cs.getD k 0)]
    exact mul_le_of_le_one_right (Nat.cast_nonneg _) (abs_mode_le hw _)

private theorem check_dR_lip : ∀ i : Fin 8,
        let rN := radNum i
        absPowAtRad (derivL (dRList i)) rN ≤ 50 * SC192 := by
    decide +kernel

private theorem dR_lip (i : Fin 8) {z1 z2 : ℝ}
        (h1 : |z1| ≤ (radNum i : ℝ) / 100) (h2 : |z2| ≤ (radNum i : ℝ) / 100) :
        |evalPowL (dRList i) z1 - evalPowL (dRList i) z2| ≤ 50 * |z1 - z2| := by
    have hderiv (x : ℝ) : HasDerivAt (evalPowL (dRList i)) (evalPowL (derivL (dRList i)) x) x := by
        unfold evalPowL
        have heq1 : (fun t => evalRawL (dRList i) t / (SC192 : ℝ)) =
                (fun t => (∑ k ∈ Finset.range (dRList i).length, ((dRList i).getD k 0 : ℝ) * t ^ k) / (SC192 : ℝ)) :=
            funext fun t => by rw [evalRawL_eq_sum]
        rw [heq1, evalRawL_derivL]
        have hd : HasDerivAt (fun t => ∑ k ∈ Finset.range (dRList i).length, ((dRList i).getD k 0 : ℝ) * t ^ k)
                (∑ k ∈ Finset.range ((dRList i).length - 1),
                    ((k + 1 : ℕ) : ℝ) * ((dRList i).getD (k + 1) 0 : ℝ) * x ^ k) x := by
            have hsum := HasDerivAt.fun_sum (u := Finset.range (dRList i).length)
                (fun k _ => ((hasDerivAt_id x).pow k).const_mul ((dRList i).getD k 0 : ℝ))
            refine hsum.congr_deriv ?_
            cases hlen : (dRList i).length with
            | zero => simp
            | succ n =>
                rw [Finset.sum_range_succ']
                simp only [Nat.cast_zero, zero_mul, mul_zero, add_zero, Nat.add_sub_cancel, id_eq, mul_one]
                refine Finset.sum_congr rfl fun k _ => by push_cast; ring
        exact hd.div_const _
    by_cases heq : z1 = z2
    · subst heq; simp
    ·
      have hbound (a b : ℝ) (hab : a < b) (ha : |a| ≤ (radNum i : ℝ) / 100) (hb : |b| ≤ (radNum i : ℝ) / 100) :
              |evalPowL (dRList i) b - evalPowL (dRList i) a| ≤ 50 * (b - a) := by
          obtain ⟨c, hc, hslope⟩ := exists_hasDerivAt_eq_slope (evalPowL (dRList i)) (evalPowL (derivL (dRList i)))
              hab (fun x _ => (hderiv x).continuousAt.continuousWithinAt) (fun x _ => hderiv x)
          have hc_abs : |c| ≤ (radNum i : ℝ) / 100 := by
              rw [abs_le]; constructor <;> linarith [hc.1, hc.2, (abs_le.mp ha).1, (abs_le.mp hb).2]
          have hd_le : |evalPowL (derivL (dRList i)) c| ≤ 50 := by
              have h1 := abs_evalPowL_tail_le (derivL (dRList i)) (radNum i) hc_abs
              have h2 : absPowAtRad (derivL (dRList i)) (radNum i) ≤ 50 * SC192 := by
                  have hc := check_dR_lip i
                  exact hc
              have h2r : (absPowAtRad (derivL (dRList i)) (radNum i) : ℝ) ≤ 50 * (SC192 : ℝ) := by exact_mod_cast h2
              have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
              linarith [(div_le_iff₀ hsc_pos).mpr h2r]
          have heq_sub : evalPowL (dRList i) b - evalPowL (dRList i) a = evalPowL (derivL (dRList i)) c * (b - a) := by
              have hne : b - a ≠ 0 := by linarith
              field_simp [hne] at hslope; linarith
          rw [heq_sub, abs_mul, abs_of_pos (sub_pos.mpr hab)]
          exact mul_le_mul_of_nonneg_right hd_le (sub_pos.mpr hab).le
      rcases lt_or_gt_of_ne heq with h | h
      · rw [abs_sub_comm z1 z2, abs_of_pos (sub_pos.mpr h), abs_sub_comm]; exact hbound z1 z2 h h1 h2
      · rw [abs_of_pos (sub_pos.mpr h)]; exact hbound z2 z1 h h2 h1

private theorem radNum_le40 (i : Fin 8) : (radNum i : ℝ) / 100 ≤ 0.4 := by
    fin_cases i <;> norm_num [radNum]

private theorem radNum_bound_ok (i : Fin 8) :
        (radNum i * SC192 / 100) * 100 ≤ radNum i * SC192 := by
    fin_cases i <;> decide +kernel

private theorem dRList_len_ge (i : Fin 8) :
        (24) + 1 ≤ (dRList i).length := by
    fin_cases i <;> decide +kernel


private theorem errE30_eq (i : Fin 8) :
        (4e-29 : ℝ) = (errE30Val i : ℝ) / (10^30 : ℝ) := by
    norm_num [errE30Val]

theorem stationarity_band (ok : ValueSecondSheetR.Checked)
        (stat : Stationary) (i : Fin 8) {x : ℝ}
        (hx : x ∈ Icc ((bandLE28 i : ℝ) / (E28N : ℝ)) ((bandRE28 i : ℝ) / (E28N : ℝ))) :
        |large.curve i x - large.coeff i (0 : Fin 26)| ≤ (radNum i : ℝ) / 100 ∧
        |(2 / 25 : ℝ) * (large.curve i x - x) + Rfun1 (large.curve i x)| ≤ 2 * t.G i := by
    have hstat_all := check_stat_band_gen_sound i (chebBuildBand i) (chebForceBand i) (stat i)
    have hstat_u : absSumL (chebBuildBand i).1 + (chebBuildBand i).2 ≤
            radNum i * SC192 / 100 := hstat_all.1
    have hstat_f : (absSumL (chebForceBand i).1 + (chebForceBand i).2) * 10^30 +
            errE30Val i * SC192 ≤
            2 * gE30Val i * SC192 := hstat_all.2.2
    have hsc_pos : (0 : ℝ) < (SC192 : ℝ) := by norm_num [SC192]
    have hE_pos : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
    have hhalf_pos : 0 < bandHalfR i := by
        unfold bandHalfR
        have : 0 < bandRE28 i - bandLE28 i := by fin_cases i <;> decide
        have hr : (0 : ℝ) < ((bandRE28 i - bandLE28 i : ℤ) : ℝ) := by exact_mod_cast this
        positivity
    set w := (x - bandMidR i) / bandHalfR i
    have hx_eq : x = bandMidR i + bandHalfR i * w := by
        unfold w; field_simp [hhalf_pos.ne']; ring
    have hw : |w| ≤ 1 := by
        unfold w bandMidR bandHalfR
        rw [abs_le]
        have hpos : (0 : ℝ) < ((bandRE28 i - bandLE28 i : ℤ) : ℝ) / (2 * (E28N : ℝ)) := hhalf_pos
        rw [le_div_iff₀ hpos, div_le_iff₀ hpos]
        have hL := hx.1; have hR := hx.2
        have heq1 : ((bandLE28 i + bandRE28 i : ℤ) : ℝ) / (2 * (E28N : ℝ)) -
                ((bandRE28 i - bandLE28 i : ℤ) : ℝ) / (2 * (E28N : ℝ)) = (bandLE28 i : ℝ) / (E28N : ℝ) := by
            push_cast; ring
        have heq2 : ((bandLE28 i + bandRE28 i : ℤ) : ℝ) / (2 * (E28N : ℝ)) +
                ((bandRE28 i - bandLE28 i : ℤ) : ℝ) / (2 * (E28N : ℝ)) = (bandRE28 i : ℝ) / (E28N : ℝ) := by
            push_cast; ring
        constructor <;> linarith only [hL, hR, heq1, heq2]
    rw [hx_eq]
    have hu_err := chebBuildBand_spec stat i hw
    change (absSumL (chebBuildBand i).1 + (chebBuildBand i).2) ≤ _ at hstat_u
    change (absSumL (chebForceBandGen i (chebBuildBand i).1 (chebBuildBand i).2).1 +
            (chebForceBandGen i (chebBuildBand i).1 (chebBuildBand i).2).2) * 10^30 + _ ≤ _ at hstat_f
    generalize (chebBuildBand i).1 = uC at hu_err hstat_u hstat_f
    generalize (chebBuildBand i).2 = eU at hu_err hstat_u hstat_f
    have hu_abs : |evalChebZ uC w| ≤ (absSumL uC : ℝ) / (SC192 : ℝ) := abs_evalChebZ_le uC hw
    set z_ex := large.curve i (bandMidR i + bandHalfR i * w) - large.coeff i (0 : Fin 26)
    have hz_ex_le : |z_ex| ≤ ((absSumL uC + eU : ℕ) : ℝ) / (SC192 : ℝ) := by
        have htri := abs_add_le (z_ex - evalChebZ uC w) (evalChebZ uC w)
        rw [sub_add_cancel] at htri
        push_cast; rw [add_div]; linarith
    have hradLim : ((absSumL uC + eU : ℕ) : ℝ) / (SC192 : ℝ) ≤ (radNum i : ℝ) / 100 := by
        have h3 : (absSumL uC + eU) * 100 ≤ radNum i * SC192 := (Nat.mul_le_mul_right 100 hstat_u).trans (radNum_bound_ok i)
        have h3r : ((absSumL uC + eU : ℕ) : ℝ) * 100 ≤ (radNum i : ℝ) * (SC192 : ℝ) := by exact_mod_cast h3
        rw [div_le_div_iff₀ hsc_pos (by norm_num : (0 : ℝ) < 100)]; linarith only [h3r]
    have hz_rad : |z_ex| ≤ (radNum i : ℝ) / 100 := hz_ex_le.trans hradLim
    have hu_rad : |evalChebZ uC w| ≤ (radNum i : ℝ) / 100 := by
        have h1 : (absSumL uC : ℝ) ≤ ((absSumL uC + eU : ℕ) : ℝ) := by exact_mod_cast Nat.le_add_right _ _
        have h2 := div_le_div_of_nonneg_right h1 hsc_pos.le
        linarith only [hu_abs, h2, hradLim]
    refine ⟨hz_rad, ?_⟩
    -- Now bound |2/25*(s - x) + Rfun1 s| using chebForceBand i!
    have hs_eq : large.curve i (bandMidR i + bandHalfR i * w) = large.coeff i (0 : Fin 26) + z_ex := by
        unfold z_ex; ring
    rw [hs_eq]
    have hR1_err : |Rfun1 (large.coeff i (0 : Fin 26) + z_ex) - evalPowL (dRList i) z_ex| ≤
            4e-29 := Rfun1_dRList_40 ok i (hz_rad.trans (radNum_le40 i))
    have hlip : |evalPowL (dRList i) z_ex - evalPowL (dRList i) (evalChebZ uC w)| ≤
            ((50 * eU : ℕ) : ℝ) / (SC192 : ℝ) := by
        calc |evalPowL (dRList i) z_ex - evalPowL (dRList i) (evalChebZ uC w)|
            ≤ 50 * |z_ex - evalChebZ uC w| := dR_lip i hz_rad hu_rad
          _ ≤ 50 * ((eU : ℝ) / (SC192 : ℝ)) := mul_le_mul_of_nonneg_left hu_err (by norm_num)
          _ = ((50 * eU : ℕ) : ℝ) / (SC192 : ℝ) := by push_cast; ring
    -- Now prove chebForceBand loop tracks 2/25*(c0 + uC - (mid + half*w)) + evalPowL (dRList i) uC!
    set uVal := evalChebZ uC w
    set K_DR := 24
    set uL1 := absSumL uC
    set c0 := coefficients i 0
    set mid2 := bandLE28 i + bandRE28 i
    set half2 := bandRE28 i - bandLE28 i
    set f0 := ((2 * c0 - mid2) * SC192Z) / (25 * (E28N : ℤ))
    set f1 := (-half2 * SC192Z) / (25 * (E28N : ℤ))
    set baseF := chebAddZ [f0, f1] (uC.map fun x => (2 * x) / 25)
    set eBase := 2 + uC.length + (2 * eU + 24) / 25
    have hbase_err : |evalChebZ baseF w - (2 / 25 : ℝ) * (large.coeff i (0 : Fin 26) + z_ex - (bandMidR i + bandHalfR i * w))| ≤
            (eBase : ℝ) / (SC192 : ℝ) := by
        -- 2/25 * (c0 - mid - half * w) = (2*c0 - mid2) / (25*E28N) + (-half2) / (25*E28N) * w
        have hlin_eq : (2 / 25 : ℝ) * (large.coeff i (0 : Fin 26) - (bandMidR i + bandHalfR i * w)) =
                ((2 * c0 - mid2 : ℤ) : ℝ) / (25 * (E28N : ℝ)) + ((-half2 : ℤ) : ℝ) / (25 * (E28N : ℝ)) * w := by
            have hc0 : large.coeff i (0 : Fin 26) = (c0 : ℝ) / (E28N : ℝ) := large_coeff_eq_e28 i 0
            rw [hc0]; unfold bandMidR bandHalfR mid2 half2; push_cast; ring
        have hdiv25 (n : ℤ) : |(((n * SC192Z) / (25 * (E28N : ℤ)) : ℤ) : ℝ) / (SC192 : ℝ) - (n : ℝ) / (25 * (E28N : ℝ))| ≤
                1 / (SC192 : ℝ) := by
            have hd_pos : 0 < 25 * (E28N : ℤ) := by unfold E28N; decide
            have hd_r : (0 : ℝ) < 25 * (E28N : ℝ) := by positivity
            have hmod := Int.mul_ediv_add_emod (n * SC192Z) (25 * (E28N : ℤ))
            have hr0 : 0 ≤ (n * SC192Z) % (25 * (E28N : ℤ)) := Int.emod_nonneg _ (by omega)
            have hr1 : (n * SC192Z) % (25 * (E28N : ℤ)) < 25 * (E28N : ℤ) := Int.emod_lt_of_pos _ hd_pos
            have hmod_r : (25 * (E28N : ℝ)) * (((n * SC192Z) / (25 * (E28N : ℤ)) : ℤ) : ℝ) +
                    (((n * SC192Z) % (25 * (E28N : ℤ)) : ℤ) : ℝ) = (n : ℝ) * (SC192 : ℝ) := by
                have : (((25 * (E28N : ℤ)) * ((n * SC192Z) / (25 * (E28N : ℤ))) +
                    (n * SC192Z) % (25 * (E28N : ℤ)) : ℤ) : ℝ) = ((n * SC192Z : ℤ) : ℝ) := by exact_mod_cast hmod
                simpa [SC192Z] using this
            have heq : (((n * SC192Z) / (25 * (E28N : ℤ)) : ℤ) : ℝ) / (SC192 : ℝ) - (n : ℝ) / (25 * (E28N : ℝ)) =
                    -((((n * SC192Z) % (25 * (E28N : ℤ)) : ℤ) : ℝ) / ((25 * (E28N : ℝ)) * (SC192 : ℝ))) := by
                field_simp [hsc_pos.ne', hd_r.ne']; linarith only [hmod_r]
            rw [heq, abs_neg, abs_of_nonneg (div_nonneg (by exact_mod_cast hr0) (by positivity)),
                div_le_div_iff₀ (by positivity) hsc_pos]
            have hr1_r : (((n * SC192Z) % (25 * (E28N : ℤ)) : ℤ) : ℝ) ≤ 25 * (E28N : ℝ) := by exact_mod_cast hr1.le
            nlinarith only [hr1_r, hsc_pos]
        have hf01 : |evalChebZ [f0, f1] w - (2 / 25 : ℝ) * (large.coeff i (0 : Fin 26) - (bandMidR i + bandHalfR i * w))| ≤
                2 / (SC192 : ℝ) := by
            rw [hlin_eq]
            have hev : evalChebZ [f0, f1] w = (f0 : ℝ) / (SC192 : ℝ) + ((f1 : ℝ) / (SC192 : ℝ)) * w := by
                unfold evalChebZ
                simp only [List.length_cons, List.length_nil, Finset.sum_range_succ, Finset.sum_range_zero,
                    List.getD_cons_zero, List.getD_cons_succ, Reference.mode, mul_one, zero_add]; ring
            rw [hev]
            have heq : ((f0 : ℝ) / (SC192 : ℝ) + (f1 : ℝ) / (SC192 : ℝ) * w) -
                    (((2 * c0 - mid2 : ℤ) : ℝ) / (25 * (E28N : ℝ)) + ((-half2 : ℤ) : ℝ) / (25 * (E28N : ℝ)) * w) =
                    ((f0 : ℝ) / (SC192 : ℝ) - ((2 * c0 - mid2 : ℤ) : ℝ) / (25 * (E28N : ℝ))) +
                    (((f1 : ℝ) / (SC192 : ℝ) - ((-half2 : ℤ) : ℝ) / (25 * (E28N : ℝ))) * w) := by ring
            rw [heq]
            have t1 := hdiv25 (2 * c0 - mid2)
            have t2 : |(((f1 : ℝ) / (SC192 : ℝ) - ((-half2 : ℤ) : ℝ) / (25 * (E28N : ℝ))) * w)| ≤ 1 / (SC192 : ℝ) := by
                rw [abs_mul]
                have := hdiv25 (-half2)
                calc _ ≤ (1 / (SC192 : ℝ)) * 1 := mul_le_mul (by simpa [f1] using this) hw (abs_nonneg _) (by positivity)
                  _ = 1 / (SC192 : ℝ) := mul_one _
            have htri := abs_add_le ((f0 : ℝ) / (SC192 : ℝ) - ((2 * c0 - mid2 : ℤ) : ℝ) / (25 * (E28N : ℝ)))
                (((f1 : ℝ) / (SC192 : ℝ) - ((-half2 : ℤ) : ℝ) / (25 * (E28N : ℝ))) * w)
            linarith only [htri, t1, t2, show (1 : ℝ) / (SC192 : ℝ) + 1 / (SC192 : ℝ) = 2 / (SC192 : ℝ) by ring]
        have hu25 : |evalChebZ (uC.map fun x => (2 * x) / 25) w - (2 / 25 : ℝ) * uVal| ≤ (uC.length : ℝ) / (SC192 : ℝ) := by
            unfold uVal; unfold evalChebZ
            have hlen : (uC.map fun x => (2 * x) / 25).length = uC.length := by simp
            rw [hlen, mul_div_assoc', ← sub_div, Finset.mul_sum, ← Finset.sum_sub_distrib,
                abs_div, abs_of_pos hsc_pos]
            refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
            have hterm : ∀ k ∈ Finset.range uC.length,
                    |((((uC.map fun x => (2 * x) / 25).getD k 0 : ℤ) : ℝ) * Reference.mode w k) -
                        (2 / 25 : ℝ) * ((uC.getD k 0 : ℝ) * Reference.mode w k)| ≤ 1 := by
                intro k hk
                have hk' : k < uC.length := Finset.mem_range.mp hk
                have hget : (uC.map fun x => (2 * x) / 25).getD k 0 = (2 * uC.getD k 0) / 25 := by
                    rw [list_getD_eq _ _ (by omega), list_getD_eq _ _ hk']; simp
                rw [hget]
                set x := 2 * uC.getD k 0
                have hmod := Int.mul_ediv_add_emod x 25
                have hr0 : 0 ≤ x % 25 := Int.emod_nonneg x (by decide)
                have hr1 : x % 25 < 25 := Int.emod_lt_of_pos x (by decide)
                have hmod_r : (25 : ℝ) * ((x / 25 : ℤ) : ℝ) + ((x % 25 : ℤ) : ℝ) = (x : ℝ) := by
                    have : ((25 * (x / 25) + x % 25 : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                    simpa using this
                have heq : ((x / 25 : ℤ) : ℝ) * Reference.mode w k - (2 / 25 : ℝ) * ((uC.getD k 0 : ℝ) * Reference.mode w k) =
                        -(((x % 25 : ℤ) : ℝ) / 25) * Reference.mode w k := by
                    have hx : (x : ℝ) = 2 * (uC.getD k 0 : ℝ) := by simp [x]
                    have hx1 : ((x / 25 : ℤ) : ℝ) = (2 * (uC.getD k 0 : ℝ) - ((x % 25 : ℤ) : ℝ)) / 25 := by linarith only [hmod_r, hx]
                    rw [hx1]; ring
                rw [heq, abs_mul, abs_neg, abs_of_nonneg (div_nonneg (by exact_mod_cast hr0) (by norm_num))]
                have hq1 : ((x % 25 : ℤ) : ℝ) / 25 ≤ 1 := by
                    have hle : ((x % 25 : ℤ) : ℝ) ≤ 25 := by exact_mod_cast hr1.le
                    linarith only [hle]
                calc _ ≤ 1 * 1 := mul_le_mul hq1 (abs_mode_le hw k) (abs_nonneg _) (by norm_num)
                  _ = 1 := one_mul 1
            refine (Finset.sum_le_sum hterm).trans ?_
            rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
        have hu_z : |(2 / 25 : ℝ) * (uVal - z_ex)| ≤ (((2 * eU + 24) / 25 : ℕ) : ℝ) / (SC192 : ℝ) := by
            rw [abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2 / 25), abs_sub_comm]
            have hceil : 2 * eU ≤ 25 * ((2 * eU + 24) / 25) := by omega
            have hcr : 2 * (eU : ℝ) ≤ 25 * (((2 * eU + 24) / 25 : ℕ) : ℝ) := by exact_mod_cast hceil
            calc (2 / 25 : ℝ) * |z_ex - uVal| ≤ (2 / 25 : ℝ) * ((eU : ℝ) / (SC192 : ℝ)) :=
                    mul_le_mul_of_nonneg_left hu_err (by norm_num)
              _ ≤ (((2 * eU + 24) / 25 : ℕ) : ℝ) / (SC192 : ℝ) := by
                    rw [div_mul_div_comm, div_le_div_iff₀ (mul_pos (by norm_num) hsc_pos) hsc_pos]; nlinarith only [hcr, hsc_pos]
        unfold baseF; rw [evalChebZ_add]
        have heq : (evalChebZ [f0, f1] w + evalChebZ (uC.map fun x => (2 * x) / 25) w) -
                (2 / 25 : ℝ) * (large.coeff i (0 : Fin 26) + z_ex - (bandMidR i + bandHalfR i * w)) =
                (evalChebZ [f0, f1] w - (2 / 25 : ℝ) * (large.coeff i (0 : Fin 26) - (bandMidR i + bandHalfR i * w))) +
                (evalChebZ (uC.map fun x => (2 * x) / 25) w - (2 / 25 : ℝ) * uVal) +
                (2 / 25 : ℝ) * (uVal - z_ex) := by ring
        rw [heq]; simp only [eBase, Nat.cast_add, Nat.cast_ofNat, add_div]
        have htri1 := abs_add_le
            ((evalChebZ [f0, f1] w - (2 / 25 : ℝ) * (large.coeff i (0 : Fin 26) - (bandMidR i + bandHalfR i * w))) +
             (evalChebZ (uC.map fun x => (2 * x) / 25) w - (2 / 25 : ℝ) * uVal))
            ((2 / 25 : ℝ) * (uVal - z_ex))
        have htri2 := abs_add_le
            (evalChebZ [f0, f1] w - (2 / 25 : ℝ) * (large.coeff i (0 : Fin 26) - (bandMidR i + bandHalfR i * w)))
            (evalChebZ (uC.map fun x => (2 * x) / 25) w - (2 / 25 : ℝ) * uVal)
        linarith only [htri1, htri2, hf01, hu25, hu_z]
    -- Loop invariant for chebForceBand.loop!
    set linTarget := (2 / 25 : ℝ) * (large.coeff i (0 : Fin 26) + z_ex - (bandMidR i + bandHalfR i * w))
    have hfloop : ∀ (fuel k : ℕ), fuel + k = K_DR + 1 →
            ∀ (pw : List ℤ) (ePw : ℕ) (acc : List ℤ) (eAcc : ℕ),
            |evalChebZ pw w - uVal ^ k| ≤ (ePw : ℝ) / (SC192 : ℝ) →
            |evalChebZ acc w - (linTarget + ∑ j ∈ Finset.range k, (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j)| ≤
                (eAcc : ℝ) / (SC192 : ℝ) →
            let res := chebForceLoop uC uL1 (dRList i) 24 fuel k pw ePw acc eAcc
            |evalChebZ res.1 w - (linTarget + ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j)| ≤
                (res.2 : ℝ) / (SC192 : ℝ) := by
        intro fuel
        induction fuel with
        | zero =>
            intro k hfk pw ePw acc eAcc _ hacc
            have hkeq : k = K_DR + 1 := by omega
            subst hkeq; simpa [chebForceLoop] using hacc
        | succ d ih =>
            intro k hfk pw ePw acc eAcc hpw hacc
            unfold chebForceLoop; dsimp only
            set dk := (dRList i).getD k 0
            set term := pw.map fun x => (dk * x) / SC192Z
            set eTerm := (dk.natAbs * ePw + SC192 - 1) / SC192 + term.length
            have ht_err : |evalChebZ term w - ((dk : ℝ) / (SC192 : ℝ)) * uVal ^ k| ≤ (eTerm : ℝ) / (SC192 : ℝ) := by
                have h1 : |evalChebZ term w - ((dk : ℝ) / (SC192 : ℝ)) * evalChebZ pw w| ≤ (term.length : ℝ) / (SC192 : ℝ) := by
                    unfold evalChebZ
                    have hlen : term.length = pw.length := by simp [term]
                    rw [hlen, mul_div_assoc', ← sub_div, Finset.mul_sum, ← Finset.sum_sub_distrib,
                        abs_div, abs_of_pos hsc_pos]
                    refine div_le_div_of_nonneg_right ((Finset.abs_sum_le_sum_abs _ _).trans ?_) hsc_pos.le
                    have hterm : ∀ m ∈ Finset.range pw.length,
                            |(term.getD m 0 : ℝ) * Reference.mode w m -
                                (dk : ℝ) / (SC192 : ℝ) * ((pw.getD m 0 : ℝ) * Reference.mode w m)| ≤ 1 := by
                        intro m hm
                        have hm' : m < pw.length := Finset.mem_range.mp hm
                        have hget : term.getD m 0 = (dk * pw.getD m 0) / SC192Z := by
                            rw [list_getD_eq _ _ (by omega), list_getD_eq _ _ hm']; simp [term]
                        rw [hget]
                        set x := dk * pw.getD m 0
                        have hmod := Int.mul_ediv_add_emod x SC192Z
                        have hr0 : 0 ≤ x % SC192Z := Int.emod_nonneg x (by unfold SC192Z SC192; decide)
                        have hr1 : x % SC192Z < SC192Z := Int.emod_lt_of_pos x (by unfold SC192Z SC192; decide)
                        have hmod_r : (SC192 : ℝ) * ((x / SC192Z : ℤ) : ℝ) + ((x % SC192Z : ℤ) : ℝ) = (x : ℝ) := by
                            have : ((SC192Z * (x / SC192Z) + x % SC192Z : ℤ) : ℝ) = (x : ℝ) := by exact_mod_cast hmod
                            simpa [SC192Z] using this
                        have heq : ((x / SC192Z : ℤ) : ℝ) * Reference.mode w m -
                                (dk : ℝ) / (SC192 : ℝ) * ((pw.getD m 0 : ℝ) * Reference.mode w m) =
                                -(((x % SC192Z : ℤ) : ℝ) / (SC192 : ℝ)) * Reference.mode w m := by
                            have hx : (x : ℝ) = (dk : ℝ) * (pw.getD m 0 : ℝ) := by simp [x]
                            have hlin : (SC192 : ℝ) * ((x / SC192Z : ℤ) : ℝ) - (dk : ℝ) * (pw.getD m 0 : ℝ) =
                                    -((x % SC192Z : ℤ) : ℝ) := by linarith only [hmod_r, hx]
                            field_simp [hsc_pos.ne']; linear_combination (Reference.mode w m) * hlin
                        rw [heq, abs_mul, abs_neg, abs_of_nonneg (div_nonneg (by exact_mod_cast hr0) hsc_pos.le)]
                        have hq1 : ((x % SC192Z : ℤ) : ℝ) / (SC192 : ℝ) ≤ 1 := by
                            have : ((x % SC192Z : ℤ) : ℝ) ≤ (SC192 : ℝ) := by
                                simpa [SC192Z] using (Int.cast_le (R := ℝ)).mpr hr1.le
                            exact (div_le_one hsc_pos).mpr this
                        calc _ ≤ 1 * 1 := mul_le_mul hq1 (abs_mode_le hw m) (abs_nonneg _) (by norm_num)
                          _ = 1 := one_mul 1
                    refine (Finset.sum_le_sum hterm).trans ?_
                    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one]
                have h2 : |((dk : ℝ) / (SC192 : ℝ)) * (evalChebZ pw w - uVal ^ k)| ≤
                        (((dk.natAbs * ePw + SC192 - 1) / SC192 : ℕ) : ℝ) / (SC192 : ℝ) := by
                    rw [abs_mul, abs_div, abs_of_pos hsc_pos,
                        abs_int_cast dk]
                    have hceil : dk.natAbs * ePw ≤ SC192 * ((dk.natAbs * ePw + SC192 - 1) / SC192) :=
                        ceil_div_nat (dk.natAbs * ePw) SC192 (by unfold SC192; positivity)
                    have hcr : (dk.natAbs : ℝ) * (ePw : ℝ) ≤ (SC192 : ℝ) * (((dk.natAbs * ePw + SC192 - 1) / SC192 : ℕ) : ℝ) := by
                        exact_mod_cast hceil
                    calc _ ≤ ((dk.natAbs : ℝ) / (SC192 : ℝ)) * ((ePw : ℝ) / (SC192 : ℝ)) :=
                            mul_le_mul_of_nonneg_left hpw (div_nonneg (Nat.cast_nonneg _) hsc_pos.le)
                      _ = ((dk.natAbs : ℝ) * (ePw : ℝ)) / ((SC192 : ℝ) * (SC192 : ℝ)) := by ring
                      _ ≤ ((SC192 : ℝ) * (((dk.natAbs * ePw + SC192 - 1) / SC192 : ℕ) : ℝ)) / ((SC192 : ℝ) * (SC192 : ℝ)) :=
                            div_le_div_of_nonneg_right hcr (mul_pos hsc_pos hsc_pos).le
                      _ = (((dk.natAbs * ePw + SC192 - 1) / SC192 : ℕ) : ℝ) / (SC192 : ℝ) := by
                            field_simp [hsc_pos.ne']
                have heq : evalChebZ term w - ((dk : ℝ) / (SC192 : ℝ)) * uVal ^ k =
                        (evalChebZ term w - ((dk : ℝ) / (SC192 : ℝ)) * evalChebZ pw w) +
                        ((dk : ℝ) / (SC192 : ℝ)) * (evalChebZ pw w - uVal ^ k) := by ring
                rw [heq]; simp only [eTerm, Nat.cast_add, add_div]
                have htri := abs_add_le (evalChebZ term w - ((dk : ℝ) / (SC192 : ℝ)) * evalChebZ pw w)
                    (((dk : ℝ) / (SC192 : ℝ)) * (evalChebZ pw w - uVal ^ k))
                linarith only [htri, h1, h2]
            have hacc' : |evalChebZ (chebAddZ acc term) w -
                    (linTarget + ∑ j ∈ Finset.range (k + 1), (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j)| ≤
                    ((eAcc + eTerm : ℕ) : ℝ) / (SC192 : ℝ) := by
                rw [evalChebZ_add, Finset.sum_range_succ]
                have heq : (evalChebZ acc w + evalChebZ term w) -
                        (linTarget + ((∑ j ∈ Finset.range k, (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j) +
                         (((dRList i).getD k 0 : ℝ) / (SC192 : ℝ)) * uVal ^ k)) =
                        (evalChebZ acc w - (linTarget + ∑ j ∈ Finset.range k, (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j)) +
                        (evalChebZ term w - ((dk : ℝ) / (SC192 : ℝ)) * uVal ^ k) := by ring
                rw [heq, Nat.cast_add, add_div]
                have htri := abs_add_le
                    (evalChebZ acc w - (linTarget + ∑ j ∈ Finset.range k, (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j))
                    (evalChebZ term w - ((dk : ℝ) / (SC192 : ℝ)) * uVal ^ k)
                linarith only [htri, hacc, ht_err]
            by_cases hd0 : d = 0
            · subst hd0
              have hk_eq : k + 1 = K_DR + 1 := by omega
              simp only [beq_self_eq_true, ↓reduceIte]; rwa [hk_eq] at hacc'
            · have hbeq : (d == 0) = false := beq_false_of_ne hd0
              rw [if_neg (by simp [hbeq])]
              refine ih (k + 1) (by omega) _ _ _ _ ?_ hacc'
              have hmul := chebMulTruncZ_spec pw uC 24 hw
              have hstep : |(evalChebZ pw w - uVal ^ k) * uVal| ≤ (((ePw * uL1 + SC192 - 1) / SC192 : ℕ) : ℝ) / (SC192 : ℝ) := by
                  rw [abs_mul]
                  have hceil : ePw * uL1 ≤ SC192 * ((ePw * uL1 + SC192 - 1) / SC192) :=
                      ceil_div_nat (ePw * uL1) SC192 (by unfold SC192; positivity)
                  have hcr : (ePw : ℝ) * (uL1 : ℝ) ≤ (SC192 : ℝ) * (((ePw * uL1 + SC192 - 1) / SC192 : ℕ) : ℝ) := by
                      exact_mod_cast hceil
                  calc |evalChebZ pw w - uVal ^ k| * |uVal|
                      ≤ ((ePw : ℝ) / (SC192 : ℝ)) * ((uL1 : ℝ) / (SC192 : ℝ)) :=
                          mul_le_mul hpw hu_abs (abs_nonneg _) (div_nonneg (Nat.cast_nonneg _) hsc_pos.le)
                    _ = ((ePw : ℝ) * (uL1 : ℝ)) / ((SC192 : ℝ) * (SC192 : ℝ)) := by ring
                    _ ≤ ((SC192 : ℝ) * (((ePw * uL1 + SC192 - 1) / SC192 : ℕ) : ℝ)) / ((SC192 : ℝ) * (SC192 : ℝ)) :=
                          div_le_div_of_nonneg_right hcr (mul_pos hsc_pos hsc_pos).le
                    _ = (((ePw * uL1 + SC192 - 1) / SC192 : ℕ) : ℝ) / (SC192 : ℝ) := by
                          field_simp [hsc_pos.ne']
              have heq : evalChebZ (chebMulTruncZ pw uC 24).1 w - uVal ^ (k + 1) =
                      (evalChebZ (chebMulTruncZ pw uC 24).1 w - evalChebZ pw w * uVal) +
                      (evalChebZ pw w - uVal ^ k) * uVal := by rw [pow_succ]; ring
              rw [heq, Nat.cast_add, add_div]
              have htri := abs_add_le
                  (evalChebZ (chebMulTruncZ pw uC 24).1 w - evalChebZ pw w * uVal)
                  ((evalChebZ pw w - uVal ^ k) * uVal)
              linarith only [htri, hmul, hstep]
    have hpw0 : |evalChebZ [SC192Z] w - uVal ^ 0| ≤ ((0 : ℕ) : ℝ) / (SC192 : ℝ) := by
        unfold evalChebZ; simp [Reference.mode, SC192Z, hsc_pos.ne']
    have hacc0 : |evalChebZ baseF w - (linTarget + ∑ j ∈ Finset.range 0, (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j)| ≤
            (eBase : ℝ) / (SC192 : ℝ) := by
        simpa [Finset.sum_range_zero, add_zero] using hbase_err
    have hloop_fin := hfloop (K_DR + 1) 0 (by omega) [SC192Z] 0 baseF eBase hpw0 hacc0
    -- Tail of evalPowL (dRList i) uVal beyond K_DR!
    set rBound := (uL1 + eU) * 100 / SC192 + 1
    have huVal_rB : |uVal| ≤ (rBound : ℝ) / 100 := by
        have hlt : (uL1 + eU) * 100 < rBound * SC192 := by
            have hsc : 0 < SC192 := by unfold SC192; positivity
            have h1 := Nat.div_add_mod ((uL1 + eU) * 100) SC192
            have h2 := Nat.mod_lt ((uL1 + eU) * 100) hsc
            have h3 : rBound * SC192 = SC192 * ((uL1 + eU) * 100 / SC192) + SC192 := by unfold rBound; ring
            omega
        have h1 : (uL1 : ℝ) * 100 ≤ (rBound : ℝ) * (SC192 : ℝ) := by
            have : uL1 * 100 ≤ rBound * SC192 := by omega
            exact_mod_cast this
        calc |uVal| ≤ (uL1 : ℝ) / (SC192 : ℝ) := hu_abs
          _ ≤ (rBound : ℝ) / 100 := by rw [div_le_div_iff₀ hsc_pos (by norm_num : (0 : ℝ) < 100)]; linarith only [h1]
    set tailErr := ((dRList i).drop (K_DR + 1)).zipIdx (K_DR + 1) |>.foldl (fun acc (dk, k) =>
        acc + (dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) 0
    have htail_dR : |evalPowL (dRList i) uVal -
            ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j| ≤
            (tailErr : ℝ) / (SC192 : ℝ) := by
        unfold evalPowL; rw [evalRawL_eq_sum, Finset.sum_div]
        have hlen_ge : K_DR + 1 ≤ (dRList i).length := dRList_len_ge i
        rw [show (dRList i).length = (K_DR + 1) + ((dRList i).length - (K_DR + 1)) by omega,
            Finset.sum_range_add]
        have hcancel : (∑ x ∈ Finset.range (K_DR + 1), (((dRList i).getD x 0 : ℝ) * uVal ^ x) / (SC192 : ℝ)) =
                ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j :=
            Finset.sum_congr rfl fun j _ => by ring
        rw [hcancel, add_sub_cancel_left]
        have hfold_tail : ∀ (l : List (ℤ × ℕ)) (init : ℕ),
                l.foldl (fun acc (dk, k) => acc + (dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) init =
                init + ∑ m ∈ Finset.range l.length,
                    ((l.getD m (0, 0)).1.natAbs * (rBound ^ (l.getD m (0, 0)).2) + 100 ^ (l.getD m (0, 0)).2 - 1) /
                    (100 ^ (l.getD m (0, 0)).2) := by
            intro l; induction l with
            | nil => intro init; simp
            | cons x xs ih =>
                intro init
                simp only [List.foldl_cons, List.length_cons, Finset.sum_range_succ',
                    List.getD_cons_zero, List.getD_cons_succ, ih]; omega
        have htail_eq : tailErr = ∑ m ∈ Finset.range ((dRList i).length - (K_DR + 1)),
                (((dRList i).getD (K_DR + 1 + m) 0).natAbs * (rBound ^ (K_DR + 1 + m)) + 100 ^ (K_DR + 1 + m) - 1) /
                (100 ^ (K_DR + 1 + m)) := by
            unfold tailErr
            rw [hfold_tail, Nat.zero_add, List.length_zipIdx, List.length_drop]
            refine Finset.sum_congr rfl fun m hm => ?_
            have hm' : m < (dRList i).length - (K_DR + 1) := Finset.mem_range.mp hm
            have h1 : m < (((dRList i).drop (K_DR + 1)).zipIdx (K_DR + 1)).length := by simp; omega
            have h2 : m < ((dRList i).drop (K_DR + 1)).length := by simp; omega
            have h3 : K_DR + 1 + m < (dRList i).length := by omega
            have hget : (((dRList i).drop (K_DR + 1)).zipIdx (K_DR + 1)).getD m (0, 0) =
                    ((dRList i).getD (K_DR + 1 + m) 0, K_DR + 1 + m) := by
                rw [list_getD_eq _ _ h1, List.getElem_zipIdx, List.getElem_drop,
                    list_getD_eq _ _ h3]
            rw [hget]
        rw [htail_eq, Nat.cast_sum, Finset.sum_div]
        refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun m _ => ?_)
        set k := K_DR + 1 + m
        set dk := (dRList i).getD k 0
        rw [abs_div, abs_of_pos hsc_pos, abs_mul, abs_pow,
            abs_int_cast dk]
        refine div_le_div_of_nonneg_right ?_ hsc_pos.le
        have hp : |uVal| ^ k ≤ ((rBound : ℝ) / 100) ^ k := pow_le_pow_left₀ (abs_nonneg _) huVal_rB k
        have hceil : dk.natAbs * (rBound ^ k) ≤ 100 ^ k * ((dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k)) :=
            ceil_div_nat (dk.natAbs * (rBound ^ k)) (100 ^ k) (by positivity)
        have hcr : (dk.natAbs : ℝ) * (rBound : ℝ) ^ k ≤
                (100 : ℝ) ^ k * (((dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k) : ℕ) : ℝ) := by
            exact_mod_cast hceil
        calc (dk.natAbs : ℝ) * |uVal| ^ k
            ≤ (dk.natAbs : ℝ) * ((rBound : ℝ) / 100) ^ k := mul_le_mul_of_nonneg_left hp (Nat.cast_nonneg _)
          _ = ((dk.natAbs : ℝ) * (rBound : ℝ) ^ k) / (100 : ℝ) ^ k := by rw [div_pow]; ring
          _ ≤ ((100 : ℝ) ^ k * (((dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k) : ℕ) : ℝ)) / (100 : ℝ) ^ k :=
                div_le_div_of_nonneg_right hcr (by positivity)
          _ = (((dk.natAbs * (rBound ^ k) + 100 ^ k - 1) / (100 ^ k) : ℕ) : ℝ) := by
                field_simp [(show (100 : ℝ) ^ k ≠ 0 by positivity)]
    -- Assemble final triangle inequality for chebForceBandGen i uC eU!
    set fC := (chebForceBandGen i uC eU).1
    set eF := (chebForceBandGen i uC eU).2
    have hforce_eval : |evalChebZ fC w| ≤ (absSumL fC : ℝ) / (SC192 : ℝ) := abs_evalChebZ_le fC hw
    have hforce_diff : |(linTarget + evalPowL (dRList i) z_ex) - evalChebZ fC w| ≤ (eF : ℝ) / (SC192 : ℝ) := by
        have hfC_eq : fC = (chebForceLoop uC uL1 (dRList i) 24 (K_DR + 1) 0 [SC192Z] 0 baseF eBase).1 := by
            show (chebForceBandGen i uC eU).1 = _
            rw [chebForceBandGen_eq]
        have heF_eq : eF = (chebForceLoop uC uL1 (dRList i) 24 (K_DR + 1) 0 [SC192Z] 0 baseF eBase).2 + tailErr + 50 * eU := by
            show (chebForceBandGen i uC eU).2 = _
            rw [chebForceBandGen_eq]
        rw [hfC_eq, heF_eq]; simp only [Nat.cast_add, add_div]
        have heq : (linTarget + evalPowL (dRList i) z_ex) -
                evalChebZ (chebForceLoop uC uL1 (dRList i) 24 (K_DR + 1) 0 [SC192Z] 0 baseF eBase).1 w =
                (evalPowL (dRList i) z_ex - evalPowL (dRList i) uVal) +
                (evalPowL (dRList i) uVal - ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j) -
                (evalChebZ (chebForceLoop uC uL1 (dRList i) 24 (K_DR + 1) 0 [SC192Z] 0 baseF eBase).1 w -
                 (linTarget + ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j)) := by ring
        rw [heq]
        have htri1 := abs_sub
            ((evalPowL (dRList i) z_ex - evalPowL (dRList i) uVal) +
             (evalPowL (dRList i) uVal - ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j))
            (evalChebZ (chebForceLoop uC uL1 (dRList i) 24 (K_DR + 1) 0 [SC192Z] 0 baseF eBase).1 w -
             (linTarget + ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j))
        have htri2 := abs_add_le
            (evalPowL (dRList i) z_ex - evalPowL (dRList i) uVal)
            (evalPowL (dRList i) uVal - ∑ j ∈ Finset.range (K_DR + 1), (((dRList i).getD j 0 : ℝ) / (SC192 : ℝ)) * uVal ^ j)
        linarith only [htri1, htri2, hlip, htail_dR, hloop_fin]
    have hcert_le : ((absSumL fC + eF : ℕ) : ℝ) / (SC192 : ℝ) + (4e-29) ≤ 2 * t.G i := by
        have hle := hstat_f
        have hg_eq : 2 * t.G i = (2 * (gE30Val i : ℝ)) / (10^30 : ℝ) := by
            rw [rG_eq_e30 i]; ring
        rw [hg_eq, errE30_eq i]
        have hr : ((absSumL fC + eF : ℕ) : ℝ) * (10^30 : ℝ) +
                (errE30Val i : ℝ) * (SC192 : ℝ) ≤
                2 * (gE30Val i : ℝ) * (SC192 : ℝ) := by
            have hle' : (absSumL fC + eF) * 10^30 + errE30Val i * SC192 ≤ 2 * gE30Val i * SC192 := by
                exact hle
            exact_mod_cast hle'
        rw [div_add_div _ _ hsc_pos.ne' (by norm_num : (10^30 : ℝ) ≠ 0),
            div_le_div_iff₀ (by positivity) (by norm_num : (0 : ℝ) < 10^30)]
        nlinarith only [hr]
    have hfin_eq : (2 / 25 : ℝ) * (large.coeff i (0 : Fin 26) + z_ex - (bandMidR i + bandHalfR i * w)) +
            Rfun1 (large.coeff i (0 : Fin 26) + z_ex) =
            evalChebZ fC w +
            ((linTarget + evalPowL (dRList i) z_ex) - evalChebZ fC w) +
            (Rfun1 (large.coeff i (0 : Fin 26) + z_ex) - evalPowL (dRList i) z_ex) := by
        unfold linTarget; ring
    rw [hfin_eq]
    have htri1 := abs_add_le
        (evalChebZ fC w + ((linTarget + evalPowL (dRList i) z_ex) - evalChebZ fC w))
        (Rfun1 (large.coeff i (0 : Fin 26) + z_ex) - evalPowL (dRList i) z_ex)
    have htri2 := abs_add_le (evalChebZ fC w) ((linTarget + evalPowL (dRList i) z_ex) - evalChebZ fC w)
    push_cast at hcert_le; rw [add_div] at hcert_le
    linarith only [htri1, htri2, hforce_eval, hforce_diff, hR1_err, hcert_le]


theorem twice_integrated_taylor_K {f f' f'' : ℝ → ℝ} {s u G K : ℝ}
        (hfs : f s = 0)
        (hd1 : ∀ t, HasDerivAt f (f' t) t)
        (hd2 : ∀ t, HasDerivAt f' (f'' t) t)
        (hstat : |f' s| ≤ 2 * G)
        (hconv : ∀ t ∈ [[s, u]], 2 * K ≤ f'' t) :
        K * (u - s)^2 ≤ f u + 2 * G * |u - s| := by
    let h (t : ℝ) := f t - f' s * (t - s) - K * (t - s)^2
    let h' (t : ℝ) := f' t - f' s - 2 * K * (t - s)
    have hh1 (t : ℝ) : HasDerivAt h (h' t) t := by
        have h1 : HasDerivAt (fun x => f' s * (x - s)) (f' s) t := by
            have := ((hasDerivAt_id t).sub_const s).const_mul (f' s); simpa using this
        have h2 : HasDerivAt (fun x => K * (x - s)^2) (2 * K * (t - s)) t := by
            have := (((hasDerivAt_id t).sub_const s).pow 2).const_mul K
            exact this.congr_deriv (by simp [pow_one]; ring)
        exact ((hd1 t).sub h1).sub h2
    have hh2 (t : ℝ) : HasDerivAt h' (f'' t - 2 * K) t := by
        have h1 : HasDerivAt (fun x => 2 * K * (x - s)) (2 * K) t := by
            have := ((hasDerivAt_id t).sub_const s).const_mul (2 * K); simpa using this
        exact ((hd2 t).sub_const (f' s)).sub h1
    have hhs : h s = 0 := by simp [h, hfs]
    have hh's : h' s = 0 := by simp [h']
    have hhu : 0 ≤ h u := by
        rcases le_total s u with hsu | hus
        · have hmono' : MonotoneOn h' (Icc s u) := monotoneOn_of_deriv_nonneg (convex_Icc s u)
              (fun x _ => (hh2 x).continuousAt.continuousWithinAt)
              (fun x _ => (hh2 x).differentiableAt.differentiableWithinAt)
              (fun x hx => by
                  rw [interior_Icc] at hx
                  rw [(hh2 x).deriv]
                  have hx' : x ∈ [[s, u]] := by rw [uIcc_of_le hsu]; exact Ioo_subset_Icc_self hx
                  linarith only [hconv x hx'])
          have hmono : MonotoneOn h (Icc s u) := monotoneOn_of_deriv_nonneg (convex_Icc s u)
              (fun x _ => (hh1 x).continuousAt.continuousWithinAt)
              (fun x _ => (hh1 x).differentiableAt.differentiableWithinAt)
              (fun x hx => by
                  rw [interior_Icc] at hx
                  rw [(hh1 x).deriv, ← hh's]
                  exact hmono' ⟨le_rfl, hsu⟩ (Ioo_subset_Icc_self hx) hx.1.le)
          rw [← hhs]; exact hmono ⟨le_rfl, hsu⟩ ⟨hsu, le_rfl⟩ hsu
        · have hmono' : MonotoneOn h' (Icc u s) := monotoneOn_of_deriv_nonneg (convex_Icc u s)
              (fun x _ => (hh2 x).continuousAt.continuousWithinAt)
              (fun x _ => (hh2 x).differentiableAt.differentiableWithinAt)
              (fun x hx => by
                  rw [interior_Icc] at hx
                  rw [(hh2 x).deriv]
                  have hx' : x ∈ [[s, u]] := by rw [uIcc_of_ge hus]; exact Ioo_subset_Icc_self hx
                  linarith only [hconv x hx'])
          have hanti : AntitoneOn h (Icc u s) := antitoneOn_of_deriv_nonpos (convex_Icc u s)
              (fun x _ => (hh1 x).continuousAt.continuousWithinAt)
              (fun x _ => (hh1 x).differentiableAt.differentiableWithinAt)
              (fun x hx => by
                  rw [interior_Icc] at hx
                  rw [(hh1 x).deriv, ← hh's]
                  exact hmono' (Ioo_subset_Icc_self hx) ⟨hus, le_rfl⟩ hx.2.le)
          rw [← hhs]; exact hanti ⟨le_rfl, hus⟩ ⟨hus, le_rfl⟩ hus
    have hprod : -(2 * G * |u - s|) ≤ f' s * (u - s) := by
        have h1 : |f' s * (u - s)| ≤ 2 * G * |u - s| := by
            rw [abs_mul]; exact mul_le_mul_of_nonneg_right hstat (abs_nonneg _)
        exact (abs_le.mp h1).1
    unfold h at hhu; linarith


private theorem reference_bounds (k : Reference.Index) :
        |(Reference.curves k 0 0 - Reference.curves k 0 2 + Reference.curves k 0 4) * 10^13 -
            coefficients k.castSucc.castSucc 0| ≤ 10^25 ∧
        (∑ j : Fin 15, |Reference.curves k j.succ 0 - Reference.curves k j.succ 2 +
            Reference.curves k j.succ 4|) ≤ 140000000000000 := by
    revert k
    decide +kernel

theorem wider_part_subset {X : Layout 7} (hX : wider.accepts X) (i : Fin 8) {x : ℝ}
        (hx : x ∈ part X.cuts large.R i) :
        x ∈ Icc ((bandLE28 i : ℝ) / (E28N : ℝ)) ((bandRE28 i : ℝ) / (E28N : ℝ)) := by
    have h0 : X.cuts 0 ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
    have h1 : X.cuts 1 ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
    have h2 : X.cuts 2 ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
    have h3 : X.cuts 3 ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
    have h4 : X.cuts 4 ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
    have h5 : X.cuts 5 ∈ Icc (40.36884 : ℝ) 40.37449 := hX.1 5
    have h6 : X.cuts 6 ∈ Icc (49.353 : ℝ) 49.534 := hX.1 6
    fin_cases i
    · change x ∈ Ioo 0 (X.cuts 0) at hx
      unfold bandLE28 bandRE28 E28N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h0.2]
    · change x ∈ Ioo (X.cuts 0) (X.cuts 1) at hx
      unfold bandLE28 bandRE28 E28N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h0.1, h1.2]
    · change x ∈ Ioo (X.cuts 1) (X.cuts 2) at hx
      unfold bandLE28 bandRE28 E28N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h1.1, h2.2]
    · change x ∈ Ioo (X.cuts 2) (X.cuts 3) at hx
      unfold bandLE28 bandRE28 E28N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h2.1, h3.2]
    · change x ∈ Ioo (X.cuts 3) (X.cuts 4) at hx
      unfold bandLE28 bandRE28 E28N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h3.1, h4.2]
    · change x ∈ Ioo (X.cuts 4) (X.cuts 5) at hx
      unfold bandLE28 bandRE28 E28N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h4.1, h5.2]
    · change x ∈ Ioo (X.cuts 5) (X.cuts 6) at hx
      unfold bandLE28 bandRE28 E28N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h5.1, h6.2]
    · change x ∈ Ioo (X.cuts 6) 57.55 at hx
      unfold bandLE28 bandRE28 E28N; norm_num [Matrix.cons_val]; constructor <;> linarith [hx.1, hx.2, h6.1]

theorem wider_box_rad {X : Layout 7} (hX : wider.accepts X) (i : Fin 8) {x u : ℝ}
        (hx : x ∈ part X.cuts large.R i) (hu : X.box large.R i x u) :
        |u - large.coeff i (0 : Fin 26)| ≤ (radNum i : ℝ) / 100 := by
    by_cases hi : i.val < 6
    · set k : Reference.Index := ⟨i.val, hi⟩
      set v := stop X.cuts large.R i
      set a := if i.val = 0 then -v else start X.cuts i
      have hbox : |u - Reference.signal k 0 (nominal k a v x)| ≤
              profileRadius k (nominal k a v x) := by
          simpa [Layout.box, hi, k, a, v] using hu
      have hpr : profileRadius k (nominal k a v x) ≤ 0.0034 := by
          unfold profileRadius; split_ifs <;> norm_num
      have h0 : X.cuts 0 ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
      have h1 : X.cuts 1 ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
      have h2 : X.cuts 2 ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
      have h3 : X.cuts 3 ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
      have h4 : X.cuts 4 ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
      have h5 : X.cuts 5 ∈ Icc (40.36884 : ℝ) 40.37449 := hX.1 5
      have hxa : x ∈ Icc a v := by
          by_cases h0i : i.val = 0
          · have hi0 : i = 0 := Fin.ext h0i
            have hs : start X.cuts i = 0 := by simp [hi0, start]
            have hv0 : 0 < v := by linarith [hx.1, hx.2, hs]
            simp only [a, h0i, if_true]; exact ⟨by linarith [hx.1, hs], hx.2.le⟩
          · simp only [a, h0i, if_false]; exact ⟨hx.1.le, hx.2.le⟩
      have hlo : Reference.prev k 0 < Reference.base k := by
          have hgen : ∀ m : Reference.Index, Reference.prev m 0 < Reference.base m := by
              intro m; fin_cases m <;> simp [Reference.prev, Reference.cut_zero, Reference.base] <;> norm_num
          exact hgen k
      have huv_span : a < v ∧ Reference.base k - Reference.prev k 0 - 1 < v - a := by
          have hv_eq : v = X.cuts k.castSucc := by
              have hk_cs : k.castSucc.castSucc = i := Fin.ext rfl
              unfold v stop; rw [← hk_cs]; exact Fin.snoc_castSucc _ _ _
          have ha_eq : a = if k.val = 0 then -X.cuts 0 else X.cuts ⟨k.val - 1, by omega⟩ := by
              unfold a
              by_cases h0k : k.val = 0
              · have hi0 : i.val = 0 := h0k
                have hk0 : k = 0 := Fin.ext h0k
                rw [if_pos hi0, if_pos h0k, hv_eq, hk0, Fin.castSucc_zero]
              · have hi0 : i.val ≠ 0 := h0k
                rw [if_neg hi0, if_neg h0k]
                have his : i = (⟨k.val - 1, by omega⟩ : Fin 7).succ := Fin.ext (by simp [k]; omega)
                conv_lhs => rw [his]
                unfold start; exact Fin.cons_succ _ _ _
          rw [hv_eq, ha_eq]
          have hk_gen : ∀ m : Reference.Index,
                  (if m.val = 0 then -X.cuts 0 else X.cuts ⟨m.val - 1, by omega⟩) < X.cuts m.castSucc ∧
                  Reference.base m - Reference.prev m 0 - 1 <
                  X.cuts m.castSucc - (if m.val = 0 then -X.cuts 0 else X.cuts ⟨m.val - 1, by omega⟩) := by
              rintro ⟨mv, hmv⟩
              match mv, hmv with
              | 0, _ =>
                  change -X.cuts 0 < X.cuts 0 ∧ Reference.base 0 - Reference.prev 0 0 - 1 < X.cuts 0 - -X.cuts 0
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h0.1, h0.2]
              | 1, _ =>
                  change X.cuts 0 < X.cuts 1 ∧ Reference.base 1 - Reference.prev 1 0 - 1 < X.cuts 1 - X.cuts 0
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h0.1, h0.2, h1.1, h1.2]
              | 2, _ =>
                  change X.cuts 1 < X.cuts 2 ∧ Reference.base 2 - Reference.prev 2 0 - 1 < X.cuts 2 - X.cuts 1
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
              | 3, _ =>
                  change X.cuts 2 < X.cuts 3 ∧ Reference.base 3 - Reference.prev 3 0 - 1 < X.cuts 3 - X.cuts 2
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h2.1, h2.2, h3.1, h3.2]
              | 4, _ =>
                  change X.cuts 3 < X.cuts 4 ∧ Reference.base 4 - Reference.prev 4 0 - 1 < X.cuts 4 - X.cuts 3
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h3.1, h3.2, h4.1, h4.2]
              | 5, _ =>
                  change X.cuts 4 < X.cuts 5 ∧ Reference.base 5 - Reference.prev 5 0 - 1 < X.cuts 5 - X.cuts 4
                  simp [Reference.prev, Reference.cut_zero, Reference.base]
                  norm_num; constructor <;> linarith [h4.1, h4.2, h5.1, h5.2]
          exact hk_gen k
      have hz_mem : nominal k a v x ∈ Icc (Reference.prev k 0) (Reference.base k) := by
          unfold nominal; dsimp only
          by_cases hk0 : k = 0
          · rw [if_pos hk0]
            have hd : 0 < v - a := sub_pos.mpr huv_span.1
            have q0 : 0 ≤ (x - a) / (v - a) := div_nonneg (sub_nonneg.mpr hxa.1) hd.le
            have q1 : (x - a) / (v - a) ≤ 1 := (div_le_one hd).mpr (sub_le_sub_right hxa.2 _)
            have hba : 0 < Reference.base k - Reference.prev k 0 := sub_pos.mpr hlo
            rw [mul_div_right_comm]; constructor <;> nlinarith
          · rw [if_neg hk0]
            set w := a + (Reference.base k - Reference.prev k 0 - 1)
            have hwv : 0 < v - w := by unfold w; linarith [huv_span.2]
            split
            · next hxw => constructor <;> linarith [hxa.1, hxw]
            · next hxw =>
                have h1' : (v - x) / (v - w) ≤ 1 := (div_le_one hwv).mpr (by linarith)
                have h0' : 0 ≤ (v - x) / (v - w) := div_nonneg (sub_nonneg.mpr hxa.2) hwv.le
                have hba1 : (1 : ℝ) ≤ Reference.base k - Reference.prev k 0 := by
                    have hgen : ∀ m : Reference.Index, (1 : ℝ) ≤ Reference.base m - Reference.prev m 0 := by
                        intro m; fin_cases m <;> simp [Reference.prev, Reference.cut_zero, Reference.base] <;> norm_num
                    exact hgen k
                constructor <;> linarith
      set z := nominal k a v x
      have hw1 : |2 * (z - Reference.prev k 0) / (Reference.cut k 0 - Reference.prev k 0) - 1| ≤ 1 := by
          rw [Reference.cut_zero]
          have hd : 0 < Reference.base k - Reference.prev k 0 := sub_pos.mpr hlo
          have q0 : 0 ≤ (z - Reference.prev k 0) / (Reference.base k - Reference.prev k 0) :=
              div_nonneg (sub_nonneg.mpr hz_mem.1) hd.le
          have q1 : (z - Reference.prev k 0) / (Reference.base k - Reference.prev k 0) ≤ 1 :=
              (div_le_one hd).mpr (sub_le_sub_right hz_mem.2 _)
          rw [mul_div_assoc, abs_le]; constructor <;> linarith
      have hsig_diff : |Reference.signal k 0 z - large.coeff i (0 : Fin 26)| ≤ 0.141 := by
          have hph (c : Fin 6 → ℤ) : Reference.phasePoly c 0 = ((c 0 - c 2 + c 4 : ℤ) : ℝ) / 10^15 := by
              unfold Reference.phasePoly; push_cast; ring
          unfold Reference.signal; dsimp only
          rw [Fin.sum_univ_succ]
          simp only [Reference.mode, mul_one]

          have hc0 : large.coeff i (0 : Fin 26) =
                  (coefficients k.castSucc.castSucc 0 : ℝ) / 10^28 := rfl
          rw [hc0, add_sub_right_comm]
          refine (abs_add_le _ _).trans ?_
          have hterm0 : |Reference.phasePoly (Reference.curves k 0) 0 -
                  (coefficients k.castSucc.castSucc 0 : ℝ) / 10^28| ≤ 0.001 := by
              rw [hph, abs_le]
              have h := (Int.cast_le (R := ℝ)).mpr (reference_bounds k).1
              push_cast at h ⊢
              constructor <;> linarith only [(abs_le.mp h).1, (abs_le.mp h).2]
          have hrest : |∑ j : Fin 15, Reference.phasePoly (Reference.curves k j.succ) 0 *
                  Reference.mode (2 * (z - Reference.prev k 0) / (Reference.cut k 0 - Reference.prev k 0) - 1) j.succ| ≤
                  ((∑ j : Fin 15, |Reference.curves k j.succ 0 - Reference.curves k j.succ 2 +
                      Reference.curves k j.succ 4| : ℤ) : ℝ) / (10^15 : ℝ) := by
              refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
              have hle : (∑ j : Fin 15, |Reference.phasePoly (Reference.curves k j.succ) 0 *
                      Reference.mode _ j.succ|) ≤ ∑ j : Fin 15, |Reference.phasePoly (Reference.curves k j.succ) 0| :=
                  Finset.sum_le_sum fun j _ => by
                      rw [abs_mul]; exact mul_le_of_le_one_right (abs_nonneg _) (abs_mode_le hw1 _)
              refine hle.trans_eq ?_
              simp only [hph, abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 10^15), ← Finset.sum_div]
              push_cast; rfl

          have hcert := (Int.cast_le (R := ℝ)).mpr (reference_bounds k).2
          push_cast at hcert hrest
          linarith only [hterm0, hrest, hcert]
      have hrad15 : (radNum i : ℝ) / 100 = 0.15 := by
          rcases i with ⟨iv, hiv⟩; dsimp only at hi
          match iv, hi with | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ => norm_num [radNum]
      rw [hrad15]
      have htri := abs_add_le (u - Reference.signal k 0 z) (Reference.signal k 0 z - large.coeff i (0 : Fin 26))
      rw [sub_add_sub_cancel] at htri; linarith

    · have cases : i = 6 ∨ i = 7 := by
          have a : i.val = 6 ∨ i.val = 7 := by omega
          exact a.imp (fun h => Fin.ext h) (fun h => Fin.ext h)
      rcases cases with h | h <;> subst i
      · have hbox : u ∈ Icc (X.outgoing 6) (X.outgoing 6 + (x - X.cuts 5) / 23) := by
            simpa [Layout.box, start] using hu
        have hout : X.outgoing 6 ∈ Icc (44.57489 : ℝ) 44.60836 := hX.2 6
        have hc : X.cuts 5 ∈ Icc (40.36884 : ℝ) 40.37449 := hX.1 5
        have hx' : x ∈ Ioo (X.cuts 5) (X.cuts 6) := hx
        have h6 : X.cuts 6 ∈ Icc (49.353 : ℝ) 49.534 := hX.1 6
        have he : coefficients 6 0 = 447257919574348988205615322336 := by decide +kernel
        rw [large_coeff_eq_e28, he, abs_le]
        norm_num [radNum, E28N]
        constructor <;> linarith [hbox.1, hbox.2, hout.1, hout.2, hc.1, hx'.2, h6.2]
      · have hbox : u ∈ Icc (X.outgoing 7) (X.outgoing 7 + (x - X.cuts 6) / 23) := by
            simpa [Layout.box, start] using hu
        have hout : X.outgoing 7 ∈ Icc (53.867 : ℝ) 54.144 := hX.2 7
        have hc : X.cuts 6 ∈ Icc (49.353 : ℝ) 49.534 := hX.1 6
        have hx' : x ∈ Ioo (X.cuts 6) 57.55 := hx
        have he : coefficients 7 0 = 541218426318845736607520166114 := by decide +kernel
        rw [large_coeff_eq_e28, he, abs_le]
        norm_num [radNum, E28N]
        constructor <;> linarith [hbox.1, hbox.2, hout.1, hout.2, hc.1, hx'.2]

theorem score_lower_of_dd (ok : ValueSecondSheetR.Checked)
        (stat : Stationary) {X : Layout 7} (hX : wider.accepts X) (i : Fin 8) {x u K : ℝ}
        (hx : x ∈ part X.cuts large.R i)
        (hK : ∀ t ∈ [[large.curve i x, u]], 2 * K ≤ (2 / 25 : ℝ) + Rfun2 t) :
        K * (u - large.curve i x)^2 ≤ large.score t i x u := by
    have hx_band := wider_part_subset hX i hx
    have ⟨_, hstat⟩ := stationarity_band ok stat i hx_band
    unfold Model.score
    let f (t : ℝ) := large.priceDiff i x t
    let f' (t : ℝ) := (2 / 25 : ℝ) * (t - x) + Rfun1 t
    let f'' (t : ℝ) := (2 / 25 : ℝ) + Rfun2 t
    have hfs : f (large.curve i x) = 0 := by unfold f Model.priceDiff Model.bill; ring
    have hd1 (t : ℝ) : HasDerivAt f (f' t) t := by
        unfold f f' Model.priceDiff
        have heq : (fun y => price large.h large.g x y - large.bill i x) =
                (fun y => (y - x)^2 / 25 + Rfun y - large.bill i x) :=
            funext fun y => by rw [price_eq_move_add_Rfun]; unfold Frozen.move; ring
        rw [heq]
        have h1 : HasDerivAt (fun y => (y - x)^2 / 25) ((2 / 25 : ℝ) * (t - x)) t := by
            have := (((hasDerivAt_id t).sub_const x).pow 2).div_const 25
            exact this.congr_deriv (by simp [pow_one]; ring)
        exact ((h1.add (hasDerivAt_Rfun t)).sub_const _).congr_deriv (by ring)
    have hd2 (t : ℝ) : HasDerivAt f' (f'' t) t := by
        unfold f' f''
        have h1 : HasDerivAt (fun y => (2 / 25 : ℝ) * (y - x)) (2 / 25 : ℝ) t := by
            have := ((hasDerivAt_id t).sub_const x).const_mul (2 / 25 : ℝ); simpa using this
        exact h1.add (hasDerivAt_Rfun1 t)
    exact twice_integrated_taylor_K hfs hd1 hd2 hstat hK

theorem quadratic (ok : ValueSecondSheetR.Checked)
        (stat : Stationary) {X : Layout 7} (hX : wider.accepts X) (_ : valid X.cuts large.R) :
        ∀ i x, x ∈ part X.cuts large.R i → ∀ u, X.box large.R i x u →
            (u - large.curve i x)^2 ≤ large.score t i x u := by
    intro i x hx u hu
    have hx_band := wider_part_subset hX i hx
    have ⟨hs_rad, _⟩ := stationarity_band ok stat i hx_band
    have hu_rad := wider_box_rad hX i hx hu

    suffices 1 * (u - large.curve i x)^2 ≤ large.score t i x u by simpa using this
    refine score_lower_of_dd ok stat hX i hx ?_
    intro t ht
    have ht_rad : |t - large.coeff i (0 : Fin 26)| ≤ (radNum i : ℝ) / 100 := by
        have hmin : min (large.curve i x) u ≤ t := ht.1
        have hmax : t ≤ max (large.curve i x) u := ht.2
        rw [abs_le]
        constructor
        · have : min (large.curve i x) u - large.coeff i (0 : Fin 26) ≥ -((radNum i : ℝ) / 100) := by
              rcases min_cases (large.curve i x) u with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h]
              · exact (abs_le.mp hs_rad).1
              · exact (abs_le.mp hu_rad).1
          linarith
        · have : max (large.curve i x) u - large.coeff i (0 : Fin 26) ≤ (radNum i : ℝ) / 100 := by
              rcases max_cases (large.curve i x) u with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h]
              · exact (abs_le.mp hs_rad).2
              · exact (abs_le.mp hu_rad).2
          linarith
    have h := convexity_band ok i ht_rad
    rw [add_sub_cancel] at h
    simpa using h
private theorem mode_cosh (t : ℝ) (n : ℕ) : Reference.mode (Real.cosh t) n = Real.cosh ((n : ℝ) * t) := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
        match n with
        | 0 => simp [Reference.mode]
        | 1 => simp [Reference.mode]
        | k + 2 =>
            simp only [Reference.mode, ih (k + 1) (by omega), ih k (by omega)]
            push_cast
            have h1 := Real.cosh_add ((k : ℝ) * t + t) t
            have h2 := Real.cosh_sub ((k : ℝ) * t + t) t
            have heq1 : ((k : ℝ) + 2) * t = ((k : ℝ) * t + t) + t := by ring
            have heq2 : (k : ℝ) * t = ((k : ℝ) * t + t) - t := by ring
            have heq3 : ((k : ℝ) + 1) * t = (k : ℝ) * t + t := by ring
            rw [heq1, heq3, h1]; rw [heq2, h2]; ring

private theorem mode_neg_symm (x : ℝ) (n : ℕ) : Reference.mode (-x) n = (-1 : ℝ) ^ n * Reference.mode x n := by
    induction n using Nat.strong_induction_on with
    | h n ih =>
        match n with
        | 0 => simp [Reference.mode]
        | 1 => simp [Reference.mode]
        | k + 2 =>
            simp only [Reference.mode, ih (k + 1) (by omega), ih k (by omega)]
            rw [pow_succ, pow_succ]; ring

private theorem mode_deriv_ext_bound (m : ℕ) {w : ℝ} (hw : |w| ≤ 1.022) :
        |deriv (fun x => Reference.mode x m) w| ≤ (m : ℝ) ^ 2 * (5 / 4 : ℝ) ^ m := by
    by_cases hw1 : |w| ≤ 1
    · have h1 := mode_deriv_bound m hw1
      have hpow : (1 : ℝ) ≤ (5 / 4 : ℝ) ^ m := one_le_pow₀ (by norm_num)
      nlinarith [sq_nonneg (m : ℝ)]
    · push_neg at hw1
      have hneg_deriv (x : ℝ) : deriv (fun u => Reference.mode u m) (-x) =
              -((-1 : ℝ) ^ m) * deriv (fun u => Reference.mode u m) x := by
          have h1 : HasDerivAt (fun u => Reference.mode (-u) m)
                  (deriv (fun u => Reference.mode u m) (-x) * (-1)) x :=
              (((Cal.mode_smooth m).differentiable (by simp)) (-x)).hasDerivAt.comp x (hasDerivAt_id x).neg
          have h2 : HasDerivAt (fun u => (-1 : ℝ) ^ m * Reference.mode u m)
                  ((-1 : ℝ) ^ m * deriv (fun u => Reference.mode u m) x) x :=
              (((Cal.mode_smooth m).differentiable (by simp)) x).hasDerivAt.const_mul _
          have hfun : (fun u => Reference.mode (-u) m) = (fun u => (-1 : ℝ) ^ m * Reference.mode u m) :=
              funext fun u => mode_neg_symm u m
          rw [hfun] at h1
          linarith [h1.unique h2]
      have hpos_case : ∀ x : ℝ, 1 < x → x ≤ 1.022 →
              |deriv (fun u => Reference.mode u m) x| ≤ (m : ℝ) ^ 2 * (5 / 4 : ℝ) ^ m := by
          intro x hx1 hx2
          set t := Real.log (x + Real.sqrt (x^2 - 1))
          have hx2_pos : 0 < x^2 - 1 := by nlinarith
          have hsq_pos : 0 < Real.sqrt (x^2 - 1) := Real.sqrt_pos.mpr hx2_pos
          have hsum_pos : 0 < x + Real.sqrt (x^2 - 1) := by linarith
          have hprod : (x + Real.sqrt (x^2 - 1)) * (x - Real.sqrt (x^2 - 1)) = 1 := by
              have := Real.sq_sqrt hx2_pos.le; nlinarith
          have hexp_t : Real.exp t = x + Real.sqrt (x^2 - 1) := Real.exp_log hsum_pos
          have hexp_nt : Real.exp (-t) = x - Real.sqrt (x^2 - 1) := by
              rw [Real.exp_neg, hexp_t]; exact inv_eq_of_mul_eq_one_right hprod
          have hcosh : Real.cosh t = x := by rw [Real.cosh_eq, hexp_t, hexp_nt]; ring
          have hsinh : Real.sinh t = Real.sqrt (x^2 - 1) := by rw [Real.sinh_eq, hexp_t, hexp_nt]; ring
          have ht_pos : 0 < t := by
              rw [← Real.exp_lt_exp, Real.exp_zero, hexp_t]; linarith
          have hexp_le : Real.exp t ≤ 5 / 4 := by
              rw [hexp_t]
              have hsq : Real.sqrt (x^2 - 1) ≤ 0.22 := by
                  rw [Real.sqrt_le_left (by norm_num)]; nlinarith
              linarith
          have h1 : HasDerivAt (fun s => Reference.mode (Real.cosh s) m)
                  (deriv (fun u => Reference.mode u m) (Real.cosh t) * Real.sinh t) t :=
              (((Cal.mode_smooth m).differentiable (by simp)) (Real.cosh t)).hasDerivAt.comp t (Real.hasDerivAt_cosh t)
          have h2 : HasDerivAt (fun s => Real.cosh ((m : ℝ) * s)) (Real.sinh ((m : ℝ) * t) * (m : ℝ)) t := by
              have hc := ((hasDerivAt_id t).const_mul (m : ℝ))
              simpa using (Real.hasDerivAt_cosh ((m : ℝ) * t)).comp t hc
          have hfun : (fun s => Reference.mode (Real.cosh s) m) = (fun s => Real.cosh ((m : ℝ) * s)) :=
              funext fun s => mode_cosh s m
          rw [hfun] at h1
          have heq := h1.unique h2
          have hsh_pos : 0 < Real.sinh t := by rw [hsinh]; exact hsq_pos
          have hd : deriv (fun u => Reference.mode u m) x = (m : ℝ) * Real.sinh ((m : ℝ) * t) / Real.sinh t := by
              rw [← hcosh]; field_simp [hsh_pos.ne']; linarith
          rw [hd, abs_div, abs_mul, abs_of_nonneg (Nat.cast_nonneg m), abs_of_pos hsh_pos, div_le_iff₀ hsh_pos]
          have hsh_k : ∀ k : ℕ, 0 ≤ Real.sinh ((k : ℝ) * t) ∧
                  Real.sinh ((k : ℝ) * t) ≤ (k : ℝ) * (5 / 4 : ℝ) ^ k * Real.sinh t := by
              intro k; induction k with
              | zero => simp
              | succ k ih =>
                  have hch_k : Real.cosh ((k : ℝ) * t) ≤ (5 / 4 : ℝ) ^ k := by
                      rw [Real.cosh_eq]
                      have h1 : Real.exp ((k : ℝ) * t) ≤ (5 / 4 : ℝ) ^ k := by
                          rw [Real.exp_nat_mul]
                          exact pow_le_pow_left₀ (Real.exp_pos t).le hexp_le k
                      have h2 : Real.exp (-((k : ℝ) * t)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith)
                      have h3 : (1 : ℝ) ≤ (5 / 4 : ℝ) ^ k := one_le_pow₀ (by norm_num)
                      linarith
                  have hch_t : Real.cosh t ≤ 5 / 4 := by rw [hcosh]; linarith
                  rw [Nat.cast_succ, add_mul, one_mul, Real.sinh_add]
                  have hch_nn : 0 ≤ Real.cosh ((k : ℝ) * t) := (Real.cosh_pos _).le
                  have hcht_nn : 0 ≤ Real.cosh t := (Real.cosh_pos _).le
                  constructor
                  · exact add_nonneg (mul_nonneg ih.1 hcht_nn) (mul_nonneg hch_nn hsh_pos.le)
                  · have t1 : Real.sinh ((k : ℝ) * t) * Real.cosh t ≤
                            ((k : ℝ) * (5 / 4 : ℝ) ^ k * Real.sinh t) * (5 / 4) :=
                        mul_le_mul ih.2 hch_t hcht_nn (by positivity)
                    have t2 : Real.cosh ((k : ℝ) * t) * Real.sinh t ≤ (5 / 4 : ℝ) ^ k * Real.sinh t :=
                        mul_le_mul_of_nonneg_right hch_k hsh_pos.le
                    have h3 : (5 / 4 : ℝ) ^ k ≤ (5 / 4 : ℝ) ^ (k + 1) := by
                        rw [pow_succ]; nlinarith [pow_nonneg (by norm_num : (0 : ℝ) ≤ 5 / 4) k]
                    rw [pow_succ] at *
                    nlinarith [hsh_pos]
          rw [abs_of_nonneg (hsh_k m).1]
          have := mul_le_mul_of_nonneg_left (hsh_k m).2 (Nat.cast_nonneg m)
          linarith [show (m : ℝ) * ((m : ℝ) * (5 / 4 : ℝ) ^ m * Real.sinh t) =
              (m : ℝ) ^ 2 * (5 / 4 : ℝ) ^ m * Real.sinh t by ring]
      rcases le_or_gt 0 w with hw0 | hw0
      · rw [abs_of_nonneg hw0] at hw1 hw
        exact hpos_case w hw1 hw
      · rw [abs_of_neg hw0] at hw1 hw
        have h1 := hpos_case (-w) hw1 hw
        have h2 := hneg_deriv (-w)
        rw [neg_neg] at h2
        rw [h2, abs_mul, abs_neg, abs_pow, abs_neg, abs_one, one_pow, one_mul]
        exact h1

private def curveDerivTerm (i : Fin 8) (m : ℕ) : ℕ :=
    if hm : m < 25 then
        let j := m + 1
        let cj := (coefficients i ⟨j, by omega⟩).natAbs
        cj * j * j * (5 ^ j) * (4 ^ (25 - j))
    else 0

private def curveDerivCheck : Bool :=
    (List.finRange 8).all fun i =>
        let span := (rRefE28 i - lRefE28 i).natAbs
        let sumN := (List.range 25).foldl (fun acc m => acc + curveDerivTerm i m) 0
        decide (2 * 200 * sumN ≤ 9 * span * (4 ^ 25))

set_option maxHeartbeats 4000000 in
private theorem check_curveDeriv_ok : curveDerivCheck = true := by decide +kernel

private theorem large_curve_deriv_bound (i : Fin 8) {x : ℝ}
        (hx : x ∈ Icc ((bandLE28 i : ℝ) / (E28N : ℝ)) ((bandRE28 i : ℝ) / (E28N : ℝ))) :
        |deriv (large.curve i) x| ≤ 0.045 := by
    have hcert := (List.all_eq_true.mp check_curveDeriv_ok) i (List.mem_finRange i)
    simp only [decide_eq_true_eq] at hcert
    have hl : Fin.cons (α := fun _ => ℝ) large.first large.cuts i = (lRefE28 i : ℝ) / (E28N : ℝ) := by
        rcases i with ⟨i, hi⟩
        match i, hi with
        | 0, _ => change large.first = _; rw [large_first_eq]; norm_num [lRefE28, E28N, Matrix.cons_val]
        | 1, _ => change large.cuts 0 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 2, _ => change large.cuts 1 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 3, _ => change large.cuts 2 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 4, _ => change large.cuts 3 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 5, _ => change large.cuts 4 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 6, _ => change large.cuts 5 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
        | 7, _ => change large.cuts 6 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, lRefE28, E28N, Matrix.cons_val]
    have hr : stop large.cuts large.last i = (rRefE28 i : ℝ) / (E28N : ℝ) := by
        rcases i with ⟨i, hi⟩
        match i, hi with
        | 0, _ => change large.cuts 0 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 1, _ => change large.cuts 1 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 2, _ => change large.cuts 2 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 3, _ => change large.cuts 3 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 4, _ => change large.cuts 4 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 5, _ => change large.cuts 5 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 6, _ => change large.cuts 6 = _; rw [large_cuts_eq_e28]; norm_num [cutE28, rRefE28, E28N, Matrix.cons_val]
        | 7, _ => change large.last = _; rw [large_last_eq]; norm_num [rRefE28, E28N, Matrix.cons_val]
    have harg_le : |large.arg i x| ≤ 1.022 := by
        unfold Model.arg; dsimp only; rw [hl, hr]
        rcases i with ⟨iv, hiv⟩
        match iv, hiv with
        | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ | 6, _ | 7, _ =>
            unfold bandLE28 bandRE28 E28N at hx
            unfold lRefE28 rRefE28 E28N
            norm_num at hx ⊢
            rw [abs_le]; constructor <;> linarith [hx.1, hx.2]
    have hspan_pos : (0 : ℝ) < ((rRefE28 i - lRefE28 i : ℤ) : ℝ) / (E28N : ℝ) := by
        have : 0 < rRefE28 i - lRefE28 i := by fin_cases i <;> decide
        have hrp : (0 : ℝ) < ((rRefE28 i - lRefE28 i : ℤ) : ℝ) := by exact_mod_cast this
        have hE : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
        positivity
    have harg_deriv : HasDerivAt (large.arg i) (2 / (((rRefE28 i - lRefE28 i : ℤ) : ℝ) / (E28N : ℝ))) x := by
        have hfun : large.arg i = fun t => 2 * (t - (lRefE28 i : ℝ) / (E28N : ℝ)) /
                (((rRefE28 i - lRefE28 i : ℤ) : ℝ) / (E28N : ℝ)) - 1 := by
            funext t; unfold Model.arg; dsimp only; rw [hl, hr]
            have hden : (rRefE28 i : ℝ) / (E28N : ℝ) - (lRefE28 i : ℝ) / (E28N : ℝ) =
                    ((rRefE28 i - lRefE28 i : ℤ) : ℝ) / (E28N : ℝ) := by push_cast; ring
            rw [hden]
        rw [hfun]
        have h1 := (((hasDerivAt_id x).sub_const ((lRefE28 i : ℝ) / (E28N : ℝ))).const_mul 2).div_const (((rRefE28 i - lRefE28 i : ℤ) : ℝ) / (E28N : ℝ))
        exact (h1.sub_const 1).congr_deriv (by simp)
    have hcurve_d : HasDerivAt (large.curve i)
            ((2 / (((rRefE28 i - lRefE28 i : ℤ) : ℝ) / (E28N : ℝ))) *
             ∑ j : Fin 25, large.coeff i j.succ * deriv (fun u => Reference.mode u j.succ) (large.arg i x)) x := by
        have hfun : large.curve i = fun t => ∑ j : Fin 26, large.coeff i j * Reference.mode (large.arg i t) j := rfl
        rw [hfun]
        have hsum : HasDerivAt (fun t => ∑ j : Fin 26, large.coeff i j * Reference.mode (large.arg i t) j)
                (∑ j : Fin 26, large.coeff i j * (deriv (fun u => Reference.mode u j) (large.arg i x) *
                    (2 / (((rRefE28 i - lRefE28 i : ℤ) : ℝ) / (E28N : ℝ))))) x := by
            refine HasDerivAt.fun_sum fun j _ => ?_
            have hm := (((Cal.mode_smooth j.val).differentiable (by simp)) (large.arg i x)).hasDerivAt.comp x harg_deriv
            exact hm.const_mul _
        refine hsum.congr_deriv ?_
        rw [Fin.sum_univ_succ]
        have hd0 : deriv (fun u => Reference.mode u 0) (large.arg i x) = 0 := by
            have : (fun u => Reference.mode u 0) = fun _ => (1 : ℝ) := funext fun _ => rfl
            rw [this, deriv_const]
        rw [Fin.val_zero, hd0, zero_mul, mul_zero, zero_add, Finset.mul_sum]
        refine Finset.sum_congr rfl fun j _ => by ring
    rw [hcurve_d.deriv, abs_mul, abs_of_pos (div_pos (by norm_num) hspan_pos)]
    have hsum_le : |∑ j : Fin 25, large.coeff i j.succ * deriv (fun u => Reference.mode u j.succ) (large.arg i x)| ≤
            ∑ m ∈ Finset.range 25, (if hm : m < 25 then
                ((coefficients i ⟨m + 1, by omega⟩).natAbs : ℝ) / (E28N : ℝ) *
                (((m + 1 : ℕ) : ℝ)^2 * (5 / 4 : ℝ) ^ (m + 1)) else 0) := by
        refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
        have h1 : (∑ j : Fin 25, |large.coeff i j.succ * deriv (fun u => Reference.mode u j.succ) (large.arg i x)|) =
                ∑ m ∈ Finset.range 25, if hm : m < 25 then
                    |large.coeff i (⟨m + 1, by omega⟩ : Fin 26) * deriv (fun u => Reference.mode u (m + 1)) (large.arg i x)| else 0 := by
            rw [← Fin.sum_univ_eq_sum_range]
            exact Finset.sum_congr rfl fun j _ => by rw [dif_pos j.isLt]; rfl
        rw [h1]
        refine Finset.sum_le_sum fun m hm => ?_
        have hm15 : m < 25 := Finset.mem_range.mp hm
        rw [dif_pos hm15, dif_pos hm15, abs_mul]
        have hc : |large.coeff i (⟨m + 1, by omega⟩ : Fin 26)| =
                ((coefficients i ⟨m + 1, by omega⟩).natAbs : ℝ) / (E28N : ℝ) := by
            rw [large_coeff_eq_e28, abs_div, abs_of_pos (by norm_num [E28N] : (0 : ℝ) < E28N), abs_int_cast]
        rw [hc]
        exact mul_le_mul_of_nonneg_left (mode_deriv_ext_bound (m + 1) harg_le) (by positivity)
    have hfold_eq : ∀ (n : ℕ),
            ((List.range n).foldl (fun acc m => acc + curveDerivTerm i m) 0 : ℕ) =
            ∑ m ∈ Finset.range n, curveDerivTerm i m := by
        intro n; induction n with
        | zero => simp
        | succ n ih =>
            rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil, ih, Finset.sum_range_succ]
    have hsum_cast : (∑ m ∈ Finset.range 25, (if hm : m < 25 then
                ((coefficients i ⟨m + 1, by omega⟩).natAbs : ℝ) / (E28N : ℝ) *
                (((m + 1 : ℕ) : ℝ)^2 * (5 / 4 : ℝ) ^ (m + 1)) else 0)) =
            (((List.range 25).foldl (fun acc m => acc + curveDerivTerm i m) 0 : ℕ) : ℝ) / ((E28N : ℝ) * (4 ^ 25 : ℝ)) := by
        rw [hfold_eq 25, Nat.cast_sum, Finset.sum_div]
        refine Finset.sum_congr rfl fun m hm => ?_
        have hm15 : m < 25 := Finset.mem_range.mp hm
        rw [dif_pos hm15]
        unfold curveDerivTerm; rw [dif_pos hm15]; dsimp only
        have h4 : (4 : ℝ) ^ (m + 1) * (4 : ℝ) ^ (25 - (m + 1)) = (4 : ℝ) ^ 25 := by
            rw [← pow_add, show m + 1 + (25 - (m + 1)) = 25 by omega]
        simp only [Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat, div_pow]
        rw [← h4]; field_simp [(show (E28N : ℝ) ≠ 0 by norm_num [E28N])]
    have hspan_nat : ((rRefE28 i - lRefE28 i).natAbs : ℝ) = ((rRefE28 i - lRefE28 i : ℤ) : ℝ) := by
        have hpos : 0 ≤ rRefE28 i - lRefE28 i := by fin_cases i <;> decide
        have h1 : ((rRefE28 i - lRefE28 i).natAbs : ℤ) = rRefE28 i - lRefE28 i := Int.natAbs_of_nonneg hpos
        rw [← Int.cast_natCast, h1]
    have hcert_r : 2 * 200 * (((List.range 25).foldl (fun acc m => acc + curveDerivTerm i m) 0 : ℕ) : ℝ) ≤
            9 * ((rRefE28 i - lRefE28 i : ℤ) : ℝ) * (4 ^ 25 : ℝ) := by
        rw [← hspan_nat]; exact_mod_cast hcert
    have h1 := mul_le_mul_of_nonneg_left (hsum_le.trans_eq hsum_cast) (div_pos (by norm_num : (0 : ℝ) < 2) hspan_pos).le
    refine h1.trans ?_
    have hE_pos : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
    have hden_pos : (0 : ℝ) < ((rRefE28 i - lRefE28 i : ℤ) : ℝ) := by
        have : 0 < rRefE28 i - lRefE28 i := by fin_cases i <;> decide
        exact_mod_cast this
    field_simp [hE_pos.ne', hden_pos.ne']
    linarith

private def cutLoE28 (k : Fin 7) : ℕ := match k.val with
    | 0 => 32946245235182830000000000000
    | 1 => 99636102054499270000000000000
    | 2 => 168723170208056440000000000000
    | 3 => 241688411390962520000000000000
    | 4 => 319720571922356280000000000000
    | 5 => 403688400000000000000000000000
    | _ => 493530000000000000000000000000

private def cutHiE28 (k : Fin 7) : ℕ := match k.val with
    | 0 => 32946247235182830000000000000
    | 1 => 99636104054499270000000000000
    | 2 => 168723172208056440000000000000
    | 3 => 241688413390962520000000000000
    | 4 => 319721371922356280000000000000
    | 5 => 403744900000000000000000000000
    | _ => 495340000000000000000000000000

private def expLoCutsHi36 (k : Fin 7) : ℕ := match k.val with
    | 0 => 804856711922072181679567630703241245
    | 1 => 137315982606957887373188042212214764
    | 2 => 3367779570235165155466462377306254
    | 3 => 8438908012456275606869507592737
    | 4 => 1321829834447198936858984823
    | 5 => 7000009708610336330974
    | _ => 697616867657322

private def gE30Arr (i : Fin 8) : ℕ := gE30Val i

set_option maxHeartbeats 10000000 in
private theorem check_exp_cut_lo : ∀ k : Fin 7,
        10^36 * ScalarIntegrals.Fixed.decay (cutLoE28 k * cutLoE28 k) (50 * 10^56) + 10^36 * 10^21 ≤
            expLoCutsHi36 k * ScalarIntegrals.Fixed.scale := by
    decide +kernel

private theorem phi0_le_d16 : phi 0 ≤ (3989422804014327 : ℝ) / 10^16 := by
    have h1 := (abs_le.mp phi0_approx).2
    have h2 : (phi0_192 : ℝ) / (SC192 : ℝ) + 1e-20 ≤ (3989422804014327 : ℝ) / 10^16 := by
        norm_num [phi0_192, SC192, ScalarIntegrals.Fixed.Pi.constant]
    linarith

private theorem sourcePDF_cutLo_le (k : Fin 7) :
        sourcePDF ((cutLoE28 k : ℝ) / (E28N : ℝ)) ≤
            ((3989422804014327 : ℝ) / (5 * 10^16)) * ((expLoCutsHi36 k : ℝ) / (10^36 : ℝ)) := by
    have hpdf : sourcePDF ((cutLoE28 k : ℝ) / (E28N : ℝ)) =
            (phi 0 / 5) * Real.exp (-((((cutLoE28 k : ℝ) / (E28N : ℝ))^2) / 50)) := by
        unfold sourcePDF phi gaussianPDFReal
        simp only [sub_zero, NNReal.coe_ofNat, NNReal.coe_one, mul_one, zero_pow (by norm_num : 2 ≠ 0),
            zero_div, neg_zero, Real.exp_zero, mul_one]
        have hsq : Real.sqrt (2 * Real.pi * 25) = 5 * Real.sqrt (2 * Real.pi) := by
            rw [Real.sqrt_mul (by positivity), show (25 : ℝ) = 5^2 by norm_num, Real.sqrt_sq (by norm_num)]; ring
        rw [hsq]; ring
    rw [hpdf]
    have hexp : Real.exp (-((((cutLoE28 k : ℝ) / (E28N : ℝ))^2) / 50)) ≤ (expLoCutsHi36 k : ℝ) / (10^36 : ℝ) := by
        refine exp_hi_of (a := cutLoE28 k * cutLoE28 k) (b := 50 * 10^56) (hi := expLoCutsHi36 k) (d := 36)
            (by positivity) ?_ (check_exp_cut_lo k)
        unfold E28N; push_cast; ring
    have hphi5 : phi 0 / 5 ≤ (3989422804014327 : ℝ) / (5 * 10^16) := by
        have := phi0_le_d16; linarith
    exact mul_le_mul hphi5 hexp (Real.exp_pos _).le (by norm_num)

private def check_steep_cert : Bool :=
    (List.finRange 7).all fun k =>
        let sL0 := coefficients k.castSucc 0 + tieZL k
        let sR0 := coefficients k.succ 0 + tieZR k
        let radK := max (cutE28 k - (cutLoE28 k : ℤ)).natAbs ((cutHiE28 k : ℤ) - cutE28 k).natAbs
        let gap30 : ℤ := 100 * (sR0 - sL0) - 9 * (radK : ℤ)
        let lhs62 : ℤ := 2 * ((rootE5 k : ℤ) ^ 2) * 3989422804014327 * (expLoCutsHi36 k : ℤ)
        let rhs62 : ℤ := 5 * (10^30 : ℤ) * (8 * gap30 - 9 * ((gE30Arr k.castSucc + gE30Arr k.succ : ℕ) : ℤ))
        decide (lhs62 ≤ rhs62)

set_option maxHeartbeats 4000000 in
private theorem check_steep_ok : check_steep_cert = true := by decide +kernel

private theorem hasDerivAt_bill (i : Fin 8) (z : ℝ) :
        HasDerivAt (large.bill i)
            (((2 / 25 : ℝ) * (large.curve i z - z) + Rfun1 (large.curve i z)) * deriv (large.curve i) z -
             (2 / 25 : ℝ) * (large.curve i z - z)) z := by
    have heq : large.bill i = fun x => (large.curve i x - x)^2 / 25 + Rfun (large.curve i x) :=
        funext fun x => by unfold Model.bill; rw [price_eq_move_add_Rfun]; unfold Frozen.move; ring
    rw [heq]
    have hs := (large.smooth i z).hasDerivAt
    have h1 : HasDerivAt (fun x => (large.curve i x - x)^2 / 25)
            ((2 / 25 : ℝ) * (large.curve i z - z) * (deriv (large.curve i) z - 1)) z := by
        have := ((hs.sub (hasDerivAt_id z)).pow 2).div_const 25
        exact this.congr_deriv (by simp only [Pi.sub_apply, id_eq, Nat.cast_ofNat, Nat.reduceSub, pow_one]; ring)
    have h2 : HasDerivAt (fun x => Rfun (large.curve i x))
            (Rfun1 (large.curve i z) * deriv (large.curve i) z) z :=
        (hasDerivAt_Rfun (large.curve i z)).comp z hs
    exact (h1.add h2).congr_deriv (by ring)

theorem steep (ok : ValueSecondSheetR.Checked)
        (stat : Stationary) {X : Layout 7} (hX : wider.accepts X) (_ : valid X.cuts large.R) :
        ∀ k z, z ∈ [[large.cuts k, X.cuts k]] →
            2 * t.c k * sourcePDF z ≤ deriv (large.fee k) z := by
    intro k z hz
    have hcert := (List.all_eq_true.mp check_steep_ok) k (List.mem_finRange k)
    simp only [decide_eq_true_eq] at hcert
    have hcut_in : X.cuts k ∈ Icc ((cutLoE28 k : ℝ) / (E28N : ℝ)) ((cutHiE28 k : ℝ) / (E28N : ℝ)) := by
        have h0 : X.cuts 0 ∈ Icc (3.294624623518283 - 1e-7 : ℝ) (3.294624623518283 + 1e-7) := hX.1 0
        have h1 : X.cuts 1 ∈ Icc (9.963610305449927 - 1e-7 : ℝ) (9.963610305449927 + 1e-7) := hX.1 1
        have h2 : X.cuts 2 ∈ Icc (16.872317120805644 - 1e-7 : ℝ) (16.872317120805644 + 1e-7) := hX.1 2
        have h3 : X.cuts 3 ∈ Icc (24.168841239096252 - 1e-7 : ℝ) (24.168841239096252 + 1e-7) := hX.1 3
        have h4 : X.cuts 4 ∈ Icc (31.972097192235628 - 0.00004 : ℝ) (31.972097192235628 + 0.00004) := hX.1 4
        have h5 : X.cuts 5 ∈ Icc (40.36884 : ℝ) 40.37449 := hX.1 5
        have h6 : X.cuts 6 ∈ Icc (49.353 : ℝ) 49.534 := hX.1 6
        rcases k with ⟨kv, hkv⟩
        match kv, hkv with
        | 0, _ => unfold cutLoE28 cutHiE28 E28N; norm_num [Matrix.cons_val]; exact ⟨by linarith [h0.1], by linarith [h0.2]⟩
        | 1, _ => unfold cutLoE28 cutHiE28 E28N; norm_num [Matrix.cons_val]; exact ⟨by linarith [h1.1], by linarith [h1.2]⟩
        | 2, _ => change X.cuts 2 ∈ _; unfold cutLoE28 cutHiE28 E28N; norm_num; exact ⟨by linarith [h2.1], by linarith [h2.2]⟩
        | 3, _ => change X.cuts 3 ∈ _; unfold cutLoE28 cutHiE28 E28N; norm_num; exact ⟨by linarith [h3.1], by linarith [h3.2]⟩
        | 4, _ => change X.cuts 4 ∈ _; unfold cutLoE28 cutHiE28 E28N; norm_num; exact ⟨by linarith [h4.1], by linarith [h4.2]⟩
        | 5, _ => change X.cuts 5 ∈ _; unfold cutLoE28 cutHiE28 E28N; norm_num; exact ⟨by linarith [h5.1], by linarith [h5.2]⟩
        | 6, _ => change X.cuts 6 ∈ _; unfold cutLoE28 cutHiE28 E28N; norm_num; exact ⟨by linarith [h6.1], by linarith [h6.2]⟩
    have hsc_in : large.cuts k ∈ Icc ((cutLoE28 k : ℝ) / (E28N : ℝ)) ((cutHiE28 k : ℝ) / (E28N : ℝ)) := by
        rw [large_cuts_eq_e28 k]
        rcases k with ⟨kv, hkv⟩
        match kv, hkv with
        | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ | 6, _ =>
            norm_num [cutE28, cutLoE28, cutHiE28, E28N, Matrix.cons_val]
    have hz_in : z ∈ Icc ((cutLoE28 k : ℝ) / (E28N : ℝ)) ((cutHiE28 k : ℝ) / (E28N : ℝ)) :=
        uIcc_subset_Icc hsc_in hcut_in hz
    have hsubL : Icc ((cutLoE28 k : ℝ) / (E28N : ℝ)) ((cutHiE28 k : ℝ) / (E28N : ℝ)) ⊆
            Icc ((bandLE28 k.castSucc : ℝ) / (E28N : ℝ)) ((bandRE28 k.castSucc : ℝ) / (E28N : ℝ)) := by
        intro t ht
        rcases k with ⟨kv, hkv⟩
        match kv, hkv with
        | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ | 6, _ =>
            unfold cutLoE28 cutHiE28 E28N at ht; unfold bandLE28 bandRE28 E28N
            norm_num [Matrix.cons_val] at ht ⊢; constructor <;> linarith [ht.1, ht.2]
    have hsubR : Icc ((cutLoE28 k : ℝ) / (E28N : ℝ)) ((cutHiE28 k : ℝ) / (E28N : ℝ)) ⊆
            Icc ((bandLE28 k.succ : ℝ) / (E28N : ℝ)) ((bandRE28 k.succ : ℝ) / (E28N : ℝ)) := by
        intro t ht
        rcases k with ⟨kv, hkv⟩
        match kv, hkv with
        | 0, _ | 1, _ | 2, _ | 3, _ | 4, _ | 5, _ | 6, _ =>
            unfold cutLoE28 cutHiE28 E28N at ht; unfold bandLE28 bandRE28 E28N
            norm_num [Matrix.cons_val] at ht ⊢; constructor <;> linarith [ht.1, ht.2]
    have hstatL := (stationarity_band ok stat k.castSucc (hsubL hz_in)).2
    have hstatR := (stationarity_band ok stat k.succ (hsubR hz_in)).2
    have hdL := large_curve_deriv_bound k.castSucc (hsubL hz_in)
    have hdR := large_curve_deriv_bound k.succ (hsubR hz_in)
    have hmvt (i : Fin 8) (hsub : Icc ((cutLoE28 k : ℝ) / (E28N : ℝ)) ((cutHiE28 k : ℝ) / (E28N : ℝ)) ⊆
            Icc ((bandLE28 i : ℝ) / (E28N : ℝ)) ((bandRE28 i : ℝ) / (E28N : ℝ))) :
            |large.curve i z - large.curve i (large.cuts k)| ≤ 0.045 * |z - large.cuts k| := by
        by_cases hzeq : z = large.cuts k
        · subst hzeq; simp
        · have hbound (a b : ℝ) (hab : a < b)
                  (ha : a ∈ Icc ((cutLoE28 k : ℝ) / (E28N : ℝ)) ((cutHiE28 k : ℝ) / (E28N : ℝ)))
                  (hb : b ∈ Icc ((cutLoE28 k : ℝ) / (E28N : ℝ)) ((cutHiE28 k : ℝ) / (E28N : ℝ))) :
                  |large.curve i b - large.curve i a| ≤ 0.045 * (b - a) := by
              obtain ⟨c, hc, hslope⟩ := exists_hasDerivAt_eq_slope (large.curve i) (deriv (large.curve i)) hab
                  (fun t _ => (large.cont i).continuousAt.continuousWithinAt)
                  (fun t _ => (large.smooth i t).hasDerivAt)
              have hc_in : c ∈ Icc ((cutLoE28 k : ℝ) / (E28N : ℝ)) ((cutHiE28 k : ℝ) / (E28N : ℝ)) :=
                  ⟨ha.1.trans hc.1.le, hc.2.le.trans hb.2⟩
              have hdc := large_curve_deriv_bound i (hsub hc_in)
              have heq_s : large.curve i b - large.curve i a = deriv (large.curve i) c * (b - a) := by
                  have hne : b - a ≠ 0 := by linarith
                  field_simp [hne] at hslope; linarith
              rw [heq_s, abs_mul, abs_of_pos (sub_pos.mpr hab)]
              exact mul_le_mul_of_nonneg_right hdc (sub_pos.mpr hab).le
          rcases lt_or_gt_of_ne hzeq with h | h
          · rw [abs_sub_comm z _, abs_of_pos (sub_pos.mpr h), abs_sub_comm]
            exact hbound z (large.cuts k) h hz_in hsc_in
          · rw [abs_of_pos (sub_pos.mpr h)]
            exact hbound (large.cuts k) z h hsc_in hz_in
    have hmvL := hmvt k.castSucc hsubL
    have hmvR := hmvt k.succ hsubR
    set radK := max (cutE28 k - (cutLoE28 k : ℤ)).natAbs ((cutHiE28 k : ℤ) - cutE28 k).natAbs
    have hz_dist : |z - large.cuts k| ≤ (radK : ℝ) / (E28N : ℝ) := by
        rw [large_cuts_eq_e28 k, abs_le]
        have hlo_d : (cutE28 k - (cutLoE28 k : ℤ)) ≤ (radK : ℤ) := by
            have : (cutE28 k - (cutLoE28 k : ℤ)).natAbs ≤ radK := le_max_left _ _
            omega
        have hhi_d : ((cutHiE28 k : ℤ) - cutE28 k) ≤ (radK : ℤ) := by
            have : ((cutHiE28 k : ℤ) - cutE28 k).natAbs ≤ radK := le_max_right _ _
            omega
        have hlo_r : ((cutE28 k : ℝ) - (cutLoE28 k : ℝ)) ≤ (radK : ℝ) := by exact_mod_cast hlo_d
        have hhi_r : ((cutHiE28 k : ℝ) - (cutE28 k : ℝ)) ≤ (radK : ℝ) := by exact_mod_cast hhi_d
        have hE : (0 : ℝ) < (E28N : ℝ) := by norm_num [E28N]
        constructor
        · have h1 := div_le_div_of_nonneg_right hlo_r hE.le
          rw [sub_div] at h1; linarith only [hz_in.1, h1]
        · have h2 := div_le_div_of_nonneg_right hhi_r hE.le
          rw [sub_div] at h2; linarith only [hz_in.2, h2]
    have hfee_d : deriv (large.fee k) z =
            (2 / 25 : ℝ) * (large.curve k.succ z - large.curve k.castSucc z) +
            ((2 / 25 : ℝ) * (large.curve k.castSucc z - z) + Rfun1 (large.curve k.castSucc z)) * deriv (large.curve k.castSucc) z -
            ((2 / 25 : ℝ) * (large.curve k.succ z - z) + Rfun1 (large.curve k.succ z)) * deriv (large.curve k.succ) z := by
        have h := (hasDerivAt_bill k.castSucc z).sub (hasDerivAt_bill k.succ z)
        have hfun : large.fee k = large.bill k.castSucc - large.bill k.succ := rfl
        rw [hfun, h.deriv]; ring
    rw [hfee_d]
    have hpdf_mono : sourcePDF z ≤ sourcePDF ((cutLoE28 k : ℝ) / (E28N : ℝ)) := by
        have hnn : 0 ≤ (cutLoE28 k : ℝ) / (E28N : ℝ) := by positivity
        exact sourcePDF_mono hnn hz_in.1
    have hpdf_hi := hpdf_mono.trans (sourcePDF_cutLo_le k)
    have hrc_eq : t.c k = ((rootE5 k : ℝ) / 10^5)^2 := rc_eq_rootE5 k
    have hlhs_le : 2 * t.c k * sourcePDF z ≤
            (2 * ((rootE5 k : ℝ)^2) * 3989422804014327 * (expLoCutsHi36 k : ℝ)) / (5 * (10^62 : ℝ)) := by
        rw [hrc_eq]
        refine (mul_le_mul_of_nonneg_left hpdf_hi (by positivity)).trans_eq ?_; ring
    set gap30 : ℤ := 100 * ((coefficients k.succ 0 + tieZR k) -
            (coefficients k.castSucc 0 + tieZL k)) - 9 * (radK : ℤ)
    have hgap_ge : (gap30 : ℝ) / (10^30 : ℝ) ≤ large.curve k.succ z - large.curve k.castSucc z := by
        have hL0 := large_curve_cut_left k
        have hR0 := large_curve_cut_right k
        have hcL : large.coeff k.castSucc (0 : Fin 26) = (coefficients k.castSucc 0 : ℝ) / (E28N : ℝ) := large_coeff_eq_e28 k.castSucc 0
        have hcR : large.coeff k.succ (0 : Fin 26) = (coefficients k.succ 0 : ℝ) / (E28N : ℝ) := by
            exact large_coeff_eq_e28 k.succ 0
        have hmvL' : large.curve k.castSucc z - large.curve k.castSucc (large.cuts k) ≤ 0.045 * ((radK : ℝ) / (E28N : ℝ)) := by
            linarith [(abs_le.mp hmvL).2]
        have hmvR' : -(0.045 * ((radK : ℝ) / (E28N : ℝ))) ≤ large.curve k.succ z - large.curve k.succ (large.cuts k) := by
            linarith [(abs_le.mp hmvR).1]
        rw [hL0, hcL] at hmvL'; rw [hR0, hcR] at hmvR'
        unfold gap30; unfold E28N at hmvL' hmvR'; push_cast; linarith
    have hfL_err : |((2 / 25 : ℝ) * (large.curve k.castSucc z - z) + Rfun1 (large.curve k.castSucc z)) *
            deriv (large.curve k.castSucc) z| ≤ 0.09 * t.G k.castSucc := by
        rw [abs_mul]
        calc _ ≤ (2 * t.G k.castSucc) * 0.045 := mul_le_mul hstatL hdL (abs_nonneg _) (by linarith only [rG_nonneg k.castSucc])
          _ = 0.09 * t.G k.castSucc := by ring
    have hfR_err : |((2 / 25 : ℝ) * (large.curve k.succ z - z) + Rfun1 (large.curve k.succ z)) *
            deriv (large.curve k.succ) z| ≤ 0.09 * t.G k.succ := by
        rw [abs_mul]
        calc _ ≤ (2 * t.G k.succ) * 0.045 := mul_le_mul hstatR hdR (abs_nonneg _) (by linarith only [rG_nonneg k.succ])
          _ = 0.09 * t.G k.succ := by ring
    have hg_eq : 0.09 * t.G k.castSucc + 0.09 * t.G k.succ =
            9 * ((gE30Arr k.castSucc + gE30Arr k.succ : ℕ) : ℝ) / (10^32 : ℝ) := by
        rw [rG_eq_e30 k.castSucc, rG_eq_e30 k.succ]; unfold gE30Arr; push_cast; ring
    have hcert_r : (2 * ((rootE5 k : ℝ)^2) * 3989422804014327 * (expLoCutsHi36 k : ℝ)) / (5 * (10^62 : ℝ)) ≤
            (2 / 25 : ℝ) * ((gap30 : ℝ) / (10^30 : ℝ)) - 9 * ((gE30Arr k.castSucc + gE30Arr k.succ : ℕ) : ℝ) / (10^32 : ℝ) := by
        have hr : 2 * ((rootE5 k : ℝ)^2) * 3989422804014327 * (expLoCutsHi36 k : ℝ) ≤
                5 * (10^30 : ℝ) * (8 * (gap30 : ℝ) - 9 * ((gE30Arr k.castSucc + gE30Arr k.succ : ℕ) : ℝ)) := by
            exact_mod_cast hcert
        linarith
    linarith only [hlhs_le, hgap_ge, (abs_le.mp hfL_err).1, (abs_le.mp hfR_err).2, hg_eq, hcert_r]



end
end Witsenhausen.Anchor.Discharge.ValueSecondPrice
