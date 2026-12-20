import Discharge.Rounds
import Mathlib.Analysis.Complex.ExponentialBounds

/-! Certified bounds for `Real.exp` at rational points.

`exp t = (exp 1)^n * exp f` with `n = ⌊|t|⌋` and `f ∈ [0,1)`. Mathlib bounds
`exp 1` to ten digits, and the degree-11 Taylor polynomial with remainder
bounds `exp f` from both sides. The relative error is below `1e-8` for
`|t| ≤ 40`. The tactic `exp_bound` closes `L ≤ exp t`, `L < exp t`,
`exp t ≤ U` and `exp t < U` when `t`, `L` and `U` are rational expressions. -/

namespace Witsenhausen.Anchor.Discharge

open Real

/-- The Taylor polynomial of degree 12, a lower bound for `exp` on `[0, ∞)`. -/
noncomputable def taylorLower (y : ℝ) : ℝ :=
    1 + y + y^2/2 + y^3/6 + y^4/24 + y^5/120 + y^6/720 + y^7/5040 + y^8/40320 +
        y^9/362880 + y^10/3628800 + y^11/39916800 + y^12/479001600

theorem taylorLower_le_exp {y : ℝ} (h : 0 ≤ y) : taylorLower y ≤ exp y := by
    refine le_of_eq_of_le ?_ (Real.sum_le_exp_of_nonneg h 13)
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial, Nat.succ_eq_add_one,
        Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat, taylorLower]
    ring

theorem one_le_taylorLower {y : ℝ} (h : 0 ≤ y) : 1 ≤ taylorLower y := by
    unfold taylorLower
    have := pow_nonneg h
    nlinarith [this 2, this 3, this 4, this 5, this 6, this 7, this 8, this 9, this 10,
        this 11, this 12]

theorem exp_split (n : ℕ) (f : ℝ) : exp (n + f) = exp 1 ^ n * exp f := by
    rw [exp_add, ← exp_nat_mul, mul_one]

theorem exp_low {n : ℕ} {f : ℝ} (hf : 0 ≤ f) :
        2.7182818283 ^ n * taylorLower f ≤ exp (n + f) := by
    rw [exp_split]
    exact mul_le_mul (pow_le_pow_left₀ (by norm_num) exp_one_gt_d9.le n)
        (taylorLower_le_exp hf) (by linarith [one_le_taylorLower hf]) (by positivity)

theorem exp_high {n : ℕ} {f : ℝ} (hf0 : 0 ≤ f) (hf1 : f ≤ 1) :
        exp (n + f) ≤ 2.7182818286 ^ n * taylorUpper f := by
    rw [exp_split]
    exact mul_le_mul (pow_le_pow_left₀ (exp_pos 1).le exp_one_lt_d9.le n)
        (exp_le_taylor hf0 hf1) (exp_pos f).le (by positivity)

theorem le_exp_pos {t L : ℝ} (n : ℕ) (f : ℝ) (ht : t = n + f) (hf : 0 ≤ f)
        (h : L ≤ 2.7182818283 ^ n * taylorLower f) : L ≤ exp t :=
    ht ▸ h.trans (exp_low hf)

theorem lt_exp_pos {t L : ℝ} (n : ℕ) (f : ℝ) (ht : t = n + f) (hf : 0 ≤ f)
        (h : L < 2.7182818283 ^ n * taylorLower f) : L < exp t :=
    ht ▸ h.trans_le (exp_low hf)

theorem exp_le_pos {t U : ℝ} (n : ℕ) (f : ℝ) (ht : t = n + f) (hf0 : 0 ≤ f) (hf1 : f ≤ 1)
        (h : 2.7182818286 ^ n * taylorUpper f ≤ U) : exp t ≤ U :=
    ht ▸ (exp_high hf0 hf1).trans h

theorem exp_lt_pos {t U : ℝ} (n : ℕ) (f : ℝ) (ht : t = n + f) (hf0 : 0 ≤ f) (hf1 : f ≤ 1)
        (h : 2.7182818286 ^ n * taylorUpper f < U) : exp t < U :=
    ht ▸ (exp_high hf0 hf1).trans_lt h

/-- For `t = -(n+f)`: `exp t = 1/exp (n+f)`. -/
theorem exp_neg_split {t : ℝ} (n : ℕ) (f : ℝ) (ht : t = -(n + f)) : exp t * exp (n + f) = 1 := by
    rw [ht, ← exp_add, neg_add_cancel, exp_zero]

theorem le_exp_neg {t L : ℝ} (n : ℕ) (f : ℝ) (ht : t = -(n + f)) (hf0 : 0 ≤ f) (hf1 : f ≤ 1)
        (h : L * (2.7182818286 ^ n * taylorUpper f) ≤ 1) : L ≤ exp t := by
    have e := exp_neg_split n f ht
    have u := exp_high (n := n) hf0 hf1
    have p := exp_pos (n + f : ℝ)
    have q := exp_pos t
    by_contra c
    push_neg at c
    nlinarith [mul_le_mul_of_nonneg_left u (q.le.trans c.le)]

theorem lt_exp_neg {t L : ℝ} (n : ℕ) (f : ℝ) (ht : t = -(n + f)) (hf0 : 0 ≤ f) (hf1 : f ≤ 1)
        (h : L * (2.7182818286 ^ n * taylorUpper f) < 1) : L < exp t := by
    have e := exp_neg_split n f ht
    have u := exp_high (n := n) hf0 hf1
    have p := exp_pos (n + f : ℝ)
    have q := exp_pos t
    by_contra c
    push_neg at c
    nlinarith [mul_le_mul_of_nonneg_left u (q.le.trans c)]

theorem exp_le_neg {t U : ℝ} (n : ℕ) (f : ℝ) (ht : t = -(n + f)) (hf : 0 ≤ f)
        (h : 1 ≤ U * (2.7182818283 ^ n * taylorLower f)) : exp t ≤ U := by
    have e := exp_neg_split n f ht
    have l := exp_low (n := n) hf
    have p := exp_pos (n + f : ℝ)
    have q := exp_pos t
    have w : 0 < 2.7182818283 ^ n * taylorLower f := by
        have := one_le_taylorLower hf
        positivity
    by_contra c
    push_neg at c
    nlinarith [mul_le_mul_of_nonneg_left l q.le, mul_lt_mul_of_pos_right c w]

theorem exp_lt_neg {t U : ℝ} (n : ℕ) (f : ℝ) (ht : t = -(n + f)) (hf : 0 ≤ f)
        (h : 1 < U * (2.7182818283 ^ n * taylorLower f)) : exp t < U := by
    have e := exp_neg_split n f ht
    have l := exp_low (n := n) hf
    have p := exp_pos (n + f : ℝ)
    have q := exp_pos t
    have w : 0 < 2.7182818283 ^ n * taylorLower f := by
        have := one_le_taylorLower hf
        positivity
    by_contra c
    push_neg at c
    nlinarith [mul_le_mul_of_nonneg_left l q.le, mul_le_mul_of_nonneg_right c w.le]

open Lean Meta Elab Tactic Mathlib.Meta.NormNum in
/-- The rational value of a closed real expression, by `norm_num`. -/
def ratValue (e : Expr) : MetaM ℚ := do
    let some q := (← derive (u := Lean.levelZero) (α := mkConst ``Real) e).toRat
        | throwError "exp_bound: {e} is not a rational expression"
    pure q

open Lean Meta Elab Tactic in
/-- A real-number literal for a rational. -/
def ratSyntax (q : ℚ) : MetaM Term := do
    let n : Term := quote q.num.natAbs
    let d : Term := quote q.den
    let base ← `(($n : ℝ) / ($d : ℝ))
    if q.num < 0 then `(-$base) else pure base

open Lean Meta Elab Tactic in
/-- Closes `L ≤ exp t`, `L < exp t`, `exp t ≤ U` or `exp t < U` for rational `t`,
`L` and `U`, by splitting `t` into whole and fractional parts. -/
elab "exp_bound" : tactic => withMainContext do
    let goal ← whnfR (← getMainTarget)
    let some (rel, lhs, rhs) := (match goal.getAppFnArgs with
        | (``LE.le, #[_, _, a, b]) => some (true, a, b)
        | (``LT.lt, #[_, _, a, b]) => some (false, a, b)
        | _ => none) | throwError "exp_bound: goal is not ≤ or <"
    let isExp (e : Expr) := e.isAppOfArity ``Real.exp 1
    let (upper, t) ← if isExp rhs then pure (false, rhs.appArg!)
        else if isExp lhs then pure (true, lhs.appArg!)
        else throwError "exp_bound: neither side is exp"
    let q ← ratValue t
    let a := if q < 0 then -q else q
    let n := a.floor.toNat
    let f ← ratSyntax (a - n)
    let nn : Term := quote n
    let side := if q < 0 then "neg" else "pos"
    let name := (if upper then (if rel then "exp_le_" else "exp_lt_")
        else (if rel then "le_exp_" else "lt_exp_")) ++ side
    let lem := mkIdent (Name.mkStr `Witsenhausen.Anchor.Discharge name)
    let tac ← if upper == (q < 0) then
            -- lower bound of `exp (n+f)` is used: no `f ≤ 1` hypothesis
            `(tactic| refine $lem $nn $f (by norm_num) (by norm_num) (by norm_num [taylorLower, taylorUpper]))
        else
            `(tactic| refine $lem $nn $f (by norm_num) (by norm_num) (by norm_num) (by norm_num [taylorLower, taylorUpper]))
    evalTactic tac

example : (20:ℝ) ≤ exp 3 := by exp_bound
example : exp (-(25.3:ℝ)) < 1.03e-11 := by exp_bound
example : (0.5209:ℝ) ≤ exp (-0.6521375) := by exp_bound
example : exp (0.6521375:ℝ) < 1.92 := by exp_bound

end Witsenhausen.Anchor.Discharge
