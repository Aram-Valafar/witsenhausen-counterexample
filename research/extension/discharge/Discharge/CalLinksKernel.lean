import Discharge.CalLinksCore
import Mathlib.Analysis.Real.Pi.Bounds

/-! Pure-`Nat` / `SN` (`Bool × ℕ`) `2^40` fixed-point interval & `Jet2` kernel engine
for all 15 `Cal.Link.Test` leaves (`FINAL`, `FIXED`, `EARLY`).

Key kernel performance invariants (empirically verified on Lean 4.24.0):
1. Zero `Int` operations: signed fixed-point numbers use `SN := Bool × ℕ` with direct
   `Nat.add`/`Nat.sub`/`Nat.mul`/`Nat.div`/`Nat.ble` (no typeclasses).
2. Scale `S = 2^40 = 1099511627776` (same GMP speed as `2^30`, `10^-9` accuracy).
3. Big constants always on the LEFT of `Nat.mul` (`Nat.mul S a`).
4. Plain `let` chains inside straight-line formulas; `bindN`/`bindSN` ONLY on
   recursive loop accumulators.
5. `expNegDn`/`expNegUp` via `x / 128` degree-7/8 alternating Taylor + 7 squarings
   (only one `exp` proof needed; positive `exp` for small/moderate `x` uses `1 / exp(-x)`).
-/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.CalLinksKernel

open Witsenhausen.Anchor.Cal Witsenhausen.Anchor.Shape
open Witsenhausen.Anchor.Discharge.CalLinksCore

/-! ### Part 1: Pure-`Nat` / `SN` `2^40` Fixed-Point Arithmetic -/

def S : ℕ := 1099511627776
def S1 : ℕ := 1099511627775
def S32 : ℕ := 35184372088832 -- 32 * S

theorem S_eq : S = 2 ^ 40 := by decide
theorem S_pos : (0 : ℝ) < (S : ℝ) := by unfold S; norm_num
theorem S1_eq : S1 + 1 = S := by decide
theorem S32_eq : S32 = 32 * S := by decide

/-- Strict forcing helper for recursive `Nat` loop accumulators ONLY. -/
def bindN {α : Type} (n : ℕ) (f : ℕ → α) : α :=
  match n with
  | 0 => f 0
  | k + 1 => f (k + 1)

theorem bindN_eq {α : Type} (n : ℕ) (f : ℕ → α) : bindN n f = f n := by
  cases n <;> rfl

/-- Signed fixed-point number at scale `S = 2^40`: `neg = true` means `-(mag / S)`. -/
structure SN where
  neg : Bool
  mag : ℕ
  deriving DecidableEq, Repr

def bindSN {α : Type} (a : SN) (f : SN → α) : α :=
  match a with
  | ⟨false, 0⟩ => f ⟨false, 0⟩
  | ⟨false, k + 1⟩ => f ⟨false, k + 1⟩
  | ⟨true, 0⟩ => f ⟨true, 0⟩
  | ⟨true, k + 1⟩ => f ⟨true, k + 1⟩

theorem bindSN_eq {α : Type} (a : SN) (f : SN → α) : bindSN a f = f a := by
  rcases a with ⟨_ | _, _ | k⟩ <;> rfl

namespace SN

def zero : SN := ⟨false, 0⟩
def one : SN := ⟨false, S⟩
def pos (n : ℕ) : SN := ⟨false, n⟩
def negOf (n : ℕ) : SN := ⟨true, n⟩

noncomputable def toReal (a : SN) : ℝ :=
  if a.neg then -((a.mag : ℝ) / (S : ℝ)) else (a.mag : ℝ) / (S : ℝ)

theorem toReal_zero : zero.toReal = 0 := by simp [zero, toReal]
theorem toReal_one : one.toReal = 1 := by simp [one, toReal, div_self S_pos.ne']
theorem toReal_pos (n : ℕ) : (pos n).toReal = (n : ℝ) / (S : ℝ) := rfl
theorem toReal_negOf (n : ℕ) : (negOf n).toReal = -((n : ℝ) / (S : ℝ)) := rfl

def opp (a : SN) : SN := ⟨!a.neg, a.mag⟩

theorem toReal_opp (a : SN) : (opp a).toReal = -a.toReal := by
  rcases a with ⟨_ | _, m⟩ <;> simp [opp, toReal]

def add (a b : SN) : SN :=
  if a.neg == b.neg then ⟨a.neg, Nat.add a.mag b.mag⟩
  else if Nat.ble b.mag a.mag then ⟨a.neg, Nat.sub a.mag b.mag⟩
  else ⟨b.neg, Nat.sub b.mag a.mag⟩

theorem toReal_add (a b : SN) : (add a b).toReal = a.toReal + b.toReal := by
  rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩
  · simp only [add, toReal, beq_self_eq_true, Bool.false_eq_true, if_true, if_false, Nat.add_eq]
    push_cast; ring
  · unfold add
    simp only [show (false == true) = false from rfl, Bool.false_eq_true, if_false]
    by_cases h : Nat.ble bm am = true
    · simp only [h, if_true, toReal, Bool.false_eq_true, if_false, Nat.sub_eq]
      have hle : bm ≤ am := Nat.le_of_ble_eq_true h
      rw [Nat.cast_sub hle]; ring
    · simp only [h, if_false, toReal, Bool.false_eq_true, if_true, Nat.sub_eq]
      have hle : am ≤ bm := le_of_lt (Nat.lt_of_not_ge (fun hc => h (Nat.ble_eq_true_of_le hc)))
      rw [Nat.cast_sub hle]; ring
  · unfold add
    simp only [show (true == false) = false from rfl, Bool.false_eq_true, if_false]
    by_cases h : Nat.ble bm am = true
    · simp only [h, if_true, toReal, Bool.false_eq_true, if_false, Nat.sub_eq]
      have hle : bm ≤ am := Nat.le_of_ble_eq_true h
      rw [Nat.cast_sub hle]; ring
    · simp only [h, if_false, toReal, Bool.false_eq_true, if_true, Nat.sub_eq]
      have hle : am ≤ bm := le_of_lt (Nat.lt_of_not_ge (fun hc => h (Nat.ble_eq_true_of_le hc)))
      rw [Nat.cast_sub hle]; ring
  · simp only [add, toReal, beq_self_eq_true, if_true, Nat.add_eq]
    push_cast; ring

def sub (a b : SN) : SN := add a (opp b)

theorem toReal_sub (a b : SN) : (sub a b).toReal = a.toReal - b.toReal := by
  rw [sub, toReal_add, toReal_opp]; ring

def leB (a b : SN) : Bool :=
  if a.neg then
    if b.neg then Nat.ble b.mag a.mag else true
  else
    if b.neg then (Nat.beq a.mag 0 && Nat.beq b.mag 0) else Nat.ble a.mag b.mag

theorem leB_iff (a b : SN) : leB a b = true ↔ a.toReal ≤ b.toReal := by
  have hS : (0 : ℝ) < S := S_pos
  rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩ <;>
    simp only [leB, toReal, Bool.false_eq_true, if_true, if_false]
  · rw [div_le_div_iff_of_pos_right hS, Nat.cast_le, Nat.ble_eq]
  · constructor
    · intro h
      simp only [Bool.and_eq_true, Nat.beq_eq] at h
      rw [h.1, h.2]; simp
    · intro h
      have ha : (0 : ℝ) ≤ (am : ℝ) / S := by positivity
      have hb : (0 : ℝ) ≤ (bm : ℝ) / S := by positivity
      have ha0 : (am : ℝ) = 0 := by
        have : (am : ℝ) / S = 0 := by linarith
        exact (div_eq_zero_iff.mp this).resolve_right hS.ne'
      have hb0 : (bm : ℝ) = 0 := by
        have : (bm : ℝ) / S = 0 := by linarith
        exact (div_eq_zero_iff.mp this).resolve_right hS.ne'
      simp [Nat.cast_eq_zero.mp ha0, Nat.cast_eq_zero.mp hb0]
  · constructor
    · intro _
      have ha : (0 : ℝ) ≤ (am : ℝ) / S := by positivity
      have hb : (0 : ℝ) ≤ (bm : ℝ) / S := by positivity
      linarith
    · intro _; trivial
  · rw [neg_le_neg_iff, div_le_div_iff_of_pos_right hS, Nat.cast_le, Nat.ble_eq]

def min (a b : SN) : SN := if leB a b then a else b
def max (a b : SN) : SN := if leB a b then b else a

theorem toReal_min (a b : SN) : (min a b).toReal = Min.min a.toReal b.toReal := by
  unfold min; split_ifs with h
  · exact (min_eq_left ((leB_iff a b).mp h)).symm
  · have hlt : b.toReal < a.toReal := not_le.mp (fun hc => h ((leB_iff a b).mpr hc))
    exact (min_eq_right hlt.le).symm

theorem toReal_max (a b : SN) : (max a b).toReal = Max.max a.toReal b.toReal := by
  unfold max; split_ifs with h
  · exact (max_eq_right ((leB_iff a b).mp h)).symm
  · have hlt : b.toReal < a.toReal := not_le.mp (fun hc => h ((leB_iff a b).mpr hc))
    exact (max_eq_left hlt.le).symm

/-- Exact `Nat` floor/ceil division lemmas at scale `S`. -/
theorem nat_div_S_le (p : ℕ) : ((Nat.div p S : ℕ) : ℝ) / (S : ℝ) ≤ (p : ℝ) / ((S : ℝ) * (S : ℝ)) := by
  have hS : (0 : ℝ) < S := S_pos
  have h1 : (Nat.div p S) * S ≤ p := Nat.div_mul_le_self p S
  have h2 : ((Nat.div p S : ℕ) : ℝ) * (S : ℝ) ≤ (p : ℝ) := by exact_mod_cast h1
  rw [div_le_div_iff₀ hS (mul_pos hS hS)]
  nlinarith

theorem le_nat_div_S_up (p : ℕ) : (p : ℝ) / ((S : ℝ) * (S : ℝ)) ≤ ((Nat.div (Nat.add S1 p) S : ℕ) : ℝ) / (S : ℝ) := by
  have hS : (0 : ℝ) < S := S_pos
  have hS_nat : 0 < S := by unfold S; omega
  have h1 : p ≤ Nat.div (Nat.add S1 p) S * S := by
    change p ≤ (S1 + p) / S * S
    have hlt : S1 + p < (S1 + p) / S * S + S := Nat.lt_div_mul_add hS_nat
    have hS1 : S1 + 1 = S := S1_eq
    omega
  have h2 : (p : ℝ) ≤ ((Nat.div (Nat.add S1 p) S : ℕ) : ℝ) * (S : ℝ) := by exact_mod_cast h1
  rw [div_le_div_iff₀ (mul_pos hS hS) hS]
  nlinarith

theorem nat_div_le_real (p d : ℕ) (hd : 0 < d) : ((Nat.div p d : ℕ) : ℝ) ≤ (p : ℝ) / (d : ℝ) := by
  have hdR : (0 : ℝ) < d := Nat.cast_pos.mpr hd
  rw [le_div_iff₀ hdR]
  exact_mod_cast Nat.div_mul_le_self p d

theorem real_le_nat_div_up (p d : ℕ) (hd : 0 < d) :
    (p : ℝ) / (d : ℝ) ≤ ((Nat.div (Nat.add p (Nat.sub d 1)) d : ℕ) : ℝ) := by
  have hdR : (0 : ℝ) < d := Nat.cast_pos.mpr hd
  rw [div_le_iff₀ hdR]
  have h1 : p ≤ Nat.div (Nat.add p (Nat.sub d 1)) d * d := by
    change p ≤ (p + (d - 1)) / d * d
    have hlt : p + (d - 1) < (p + (d - 1)) / d * d + d := Nat.lt_div_mul_add hd
    omega
  exact_mod_cast h1

def mulDn (a b : SN) : SN :=
  let p := Nat.mul a.mag b.mag
  if a.neg == b.neg then ⟨false, Nat.div p S⟩
  else ⟨true, Nat.div (Nat.add S1 p) S⟩

def mulUp (a b : SN) : SN :=
  let p := Nat.mul a.mag b.mag
  if a.neg == b.neg then ⟨false, Nat.div (Nat.add S1 p) S⟩
  else ⟨true, Nat.div p S⟩

theorem mulDn_le (a b : SN) : (mulDn a b).toReal ≤ a.toReal * b.toReal := by
  rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩ <;>
    simp only [mulDn, toReal, beq_self_eq_true, show (false == true) = false from rfl,
      show (true == false) = false from rfl, Bool.false_eq_true, if_true, if_false, Nat.mul_eq]
  · simpa [div_mul_div_comm] using nat_div_S_le (am * bm)
  · have := le_nat_div_S_up (am * bm)
    push_cast at this; rw [mul_neg, div_mul_div_comm]; linarith
  · have := le_nat_div_S_up (am * bm)
    push_cast at this; rw [neg_mul, div_mul_div_comm]; linarith
  · rw [neg_mul_neg, div_mul_div_comm]; simpa using nat_div_S_le (am * bm)

theorem le_mulUp (a b : SN) : a.toReal * b.toReal ≤ (mulUp a b).toReal := by
  rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩ <;>
    simp only [mulUp, toReal, beq_self_eq_true, show (false == true) = false from rfl,
      show (true == false) = false from rfl, Bool.false_eq_true, if_true, if_false, Nat.mul_eq]
  · simpa [div_mul_div_comm] using le_nat_div_S_up (am * bm)
  · have := nat_div_S_le (am * bm)
    push_cast at this; rw [mul_neg, div_mul_div_comm]; linarith
  · have := nat_div_S_le (am * bm)
    push_cast at this; rw [neg_mul, div_mul_div_comm]; linarith
  · rw [neg_mul_neg, div_mul_div_comm]; simpa using le_nat_div_S_up (am * bm)

/-- Divide `a` by positive `d / S` (`d > 0`), rounded down/up. Big `S` on LEFT of `Nat.mul`! -/
def divPosDn (a : SN) (d : ℕ) : SN :=
  let p := Nat.mul S a.mag
  if a.neg then ⟨true, Nat.div (Nat.add p (Nat.sub d 1)) d⟩
  else ⟨false, Nat.div p d⟩

def divPosUp (a : SN) (d : ℕ) : SN :=
  let p := Nat.mul S a.mag
  if a.neg then ⟨true, Nat.div p d⟩
  else ⟨false, Nat.div (Nat.add p (Nat.sub d 1)) d⟩

theorem divPosDn_le (a : SN) {d : ℕ} (hd : 0 < d) :
    (divPosDn a d).toReal ≤ a.toReal / ((d : ℝ) / (S : ℝ)) := by
  have hS : (0 : ℝ) < S := S_pos
  have hdR : (0 : ℝ) < d := Nat.cast_pos.mpr hd
  rcases a with ⟨_ | _, am⟩ <;> simp only [divPosDn, toReal, Bool.false_eq_true, if_true, if_false]
  · have h := nat_div_le_real (Nat.mul S am) d hd
    have h1 := div_le_div_of_nonneg_right h hS.le
    refine h1.trans_eq ?_
    simp only [Nat.mul_eq, Nat.cast_mul]; field_simp
  · have h := real_le_nat_div_up (Nat.mul S am) d hd
    have h1 := div_le_div_of_nonneg_right h hS.le
    rw [neg_div, neg_le_neg_iff]
    refine le_trans ?_ h1
    simp only [Nat.mul_eq, Nat.cast_mul]; field_simp; rfl

theorem le_divPosUp (a : SN) {d : ℕ} (hd : 0 < d) :
    a.toReal / ((d : ℝ) / (S : ℝ)) ≤ (divPosUp a d).toReal := by
  have hS : (0 : ℝ) < S := S_pos
  have hdR : (0 : ℝ) < d := Nat.cast_pos.mpr hd
  rcases a with ⟨_ | _, am⟩ <;> simp only [divPosUp, toReal, Bool.false_eq_true, if_true, if_false]
  · have h := real_le_nat_div_up (Nat.mul S am) d hd
    have h1 := div_le_div_of_nonneg_right h hS.le
    refine le_trans ?_ h1
    simp only [Nat.mul_eq, Nat.cast_mul]; field_simp; rfl
  · have h := nat_div_le_real (Nat.mul S am) d hd
    have h1 := div_le_div_of_nonneg_right h hS.le
    rw [neg_div, neg_le_neg_iff]
    refine h1.trans_eq ?_
    simp only [Nat.mul_eq, Nat.cast_mul]; field_simp

end SN

/-! ### Part 2: Fast Pure-`Nat` `expNegDn` / `expNegUp` (`x/128`, deg-7/8, 7 squarings) -/

def nmulDn (a b : ℕ) : ℕ := Nat.div (Nat.mul a b) S
def nmulUp (a b : ℕ) : ℕ := Nat.div (Nat.add S1 (Nat.mul a b)) S
def ndivDn (a d : ℕ) : ℕ := Nat.div a d
def ndivUp (a d : ℕ) : ℕ := Nat.div (Nat.add a (Nat.sub d 1)) d

theorem nmulDn_le (a b : ℕ) :
    ((nmulDn a b : ℕ) : ℝ) / S ≤ ((a : ℝ) / S) * ((b : ℝ) / S) := by
  simpa [nmulDn, div_mul_div_comm, Nat.mul_eq] using SN.nat_div_S_le (a * b)

theorem le_nmulUp (a b : ℕ) :
    ((a : ℝ) / S) * ((b : ℝ) / S) ≤ ((nmulUp a b : ℕ) : ℝ) / S := by
  simpa [nmulUp, div_mul_div_comm, Nat.mul_eq] using SN.le_nat_div_S_up (a * b)

theorem ndivDn_le (a : ℕ) {d : ℕ} (hd : 0 < d) :
    ((ndivDn a d : ℕ) : ℝ) / S ≤ ((a : ℝ) / S) / (d : ℝ) := by
  have h := SN.nat_div_le_real a d hd
  have h1 := div_le_div_of_nonneg_right h S_pos.le
  simpa [ndivDn, div_div, mul_comm] using h1

theorem le_ndivUp (a : ℕ) {d : ℕ} (hd : 0 < d) :
    ((a : ℝ) / S) / (d : ℝ) ≤ ((ndivUp a d : ℕ) : ℝ) / S := by
  have h := SN.real_le_nat_div_up a d hd
  have h1 := div_le_div_of_nonneg_right h S_pos.le
  simpa [ndivUp, div_div, mul_comm] using h1

/-- Alternating Taylor bounds for `exp(-u)` on `u ≥ 0`: degree 7 lower bound, degree 8 upper bound. -/
theorem exp_neg_taylor_7_8 {u : ℝ} (hu : 0 ≤ u) :
    1 - u + u ^ 2 / 2 - u ^ 3 / 6 + u ^ 4 / 24 - u ^ 5 / 120 + u ^ 6 / 720 - u ^ 7 / 5040 ≤
      Real.exp (-u) ∧
    Real.exp (-u) ≤
      1 - u + u ^ 2 / 2 - u ^ 3 / 6 + u ^ 4 / 24 - u ^ 5 / 120 + u ^ 6 / 720 - u ^ 7 / 5040 +
        u ^ 8 / 40320 := by
  -- Helper: if f 0 = 0 and f' ≥ 0 on [0, u] then f u ≥ 0
  have step_ge : ∀ (f f' : ℝ → ℝ), f 0 = 0 → (∀ t, HasDerivAt f (f' t) t) →
      (∀ t ≥ 0, 0 ≤ f' t) → ∀ t ≥ 0, 0 ≤ f t := fun f f' h0 hd hp t ht => by
    have hm : MonotoneOn f (Ici 0) := monotoneOn_of_deriv_nonneg (convex_Ici 0)
      (fun x _ => (hd x).continuousAt.continuousWithinAt)
      (fun x _ => (hd x).differentiableAt.differentiableWithinAt)
      (fun x hx => by rw [(hd x).deriv]; exact hp x (le_of_lt (by simpa using hx)))
    rw [← h0]; exact hm left_mem_Ici ht ht
  have h0 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) := fun t _ => (Real.exp_pos _).le
  have h1 : ∀ t ≥ (0 : ℝ), 0 ≤ 1 - Real.exp (-t) :=
    step_ge (fun t => 1 - Real.exp (-t)) (fun t => Real.exp (-t)) (by simp)
      (fun t => by convert (hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_neg t).exp using 1; ring) h0
  have h2 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) - (1 - t) :=
    step_ge (fun t => Real.exp (-t) - (1 - t)) (fun t => 1 - Real.exp (-t)) (by simp)
      (fun t => by convert (hasDerivAt_neg t).exp.sub ((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)) using 1; ring) h1
  have h3 : ∀ t ≥ (0 : ℝ), 0 ≤ (1 - t + t ^ 2 / 2) - Real.exp (-t) :=
    step_ge (fun t => (1 - t + t ^ 2 / 2) - Real.exp (-t)) (fun t => Real.exp (-t) - (1 - t)) (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2) (-1 + t) t := by
          convert ((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            (((hasDerivAt_pow 2 t).div_const 2)) using 1; ring
        convert hp.sub (hasDerivAt_neg t).exp using 1; ring) h2
  have h4 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6) :=
    step_ge (fun t => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6))
      (fun t => (1 - t + t ^ 2 / 2) - Real.exp (-t)) (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6) (-1 + t - t ^ 2 / 2) t := by
          convert (((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6) using 1; ring
        convert (hasDerivAt_neg t).exp.sub hp using 1; ring) h3
  have h5 : ∀ t ≥ (0 : ℝ), 0 ≤ (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24) - Real.exp (-t) :=
    step_ge (fun t => (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24) - Real.exp (-t))
      (fun t => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6)) (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24)
            (-1 + t - t ^ 2 / 2 + t ^ 3 / 6) t := by
          convert ((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6)).add
            ((hasDerivAt_pow 4 t).div_const 24) using 1; ring
        convert hp.sub (hasDerivAt_neg t).exp using 1; ring) h4
  have h6 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120) :=
    step_ge (fun t => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120))
      (fun t => (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24) - Real.exp (-t)) (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120)
            (-1 + t - t ^ 2 / 2 + t ^ 3 / 6 - t ^ 4 / 24) t := by
          convert (((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6)).add
            ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 5 t).div_const 120) using 1; ring
        convert (hasDerivAt_neg t).exp.sub hp using 1; ring) h5
  have h7 : ∀ t ≥ (0 : ℝ), 0 ≤ (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720) - Real.exp (-t) :=
    step_ge (fun t => (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720) - Real.exp (-t))
      (fun t => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120)) (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120 + x ^ 6 / 720)
            (-1 + t - t ^ 2 / 2 + t ^ 3 / 6 - t ^ 4 / 24 + t ^ 5 / 120) t := by
          convert ((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6)).add
            ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 5 t).div_const 120)).add
            ((hasDerivAt_pow 6 t).div_const 720) using 1; ring
        convert hp.sub (hasDerivAt_neg t).exp using 1; ring) h6
  have h8 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040) :=
    step_ge (fun t => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040))
      (fun t => (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720) - Real.exp (-t)) (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120 + x ^ 6 / 720 - x ^ 7 / 5040)
            (-1 + t - t ^ 2 / 2 + t ^ 3 / 6 - t ^ 4 / 24 + t ^ 5 / 120 - t ^ 6 / 720) t := by
          convert (((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6)).add
            ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 5 t).div_const 120)).add
            ((hasDerivAt_pow 6 t).div_const 720)).sub ((hasDerivAt_pow 7 t).div_const 5040) using 1; ring
        convert (hasDerivAt_neg t).exp.sub hp using 1; ring) h7
  have h9 : ∀ t ≥ (0 : ℝ), 0 ≤ (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040 + t ^ 8 / 40320) - Real.exp (-t) :=
    step_ge (fun t => (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040 + t ^ 8 / 40320) - Real.exp (-t))
      (fun t => Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040)) (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120 + x ^ 6 / 720 - x ^ 7 / 5040 + x ^ 8 / 40320)
            (-1 + t - t ^ 2 / 2 + t ^ 3 / 6 - t ^ 4 / 24 + t ^ 5 / 120 - t ^ 6 / 720 + t ^ 7 / 5040) t := by
          convert ((((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6)).add
            ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 5 t).div_const 120)).add
            ((hasDerivAt_pow 6 t).div_const 720)).sub ((hasDerivAt_pow 7 t).div_const 5040)).add
            ((hasDerivAt_pow 8 t).div_const 40320) using 1; ring
        convert hp.sub (hasDerivAt_neg t).exp using 1; ring) h8
  exact ⟨sub_nonneg.mp (h8 u hu), sub_nonneg.mp (h9 u hu)⟩

/-- Plain-`let` `exp(-n/S)` lower bound (`exp7sqLet`). -/
def expNegDn (n : ℕ) : ℕ :=
  if Nat.ble S32 n then 0
  else
    let u := ndivUp n 128
    let u2d := nmulDn u u
    let u2u := nmulUp u u
    let u3u := nmulUp u2u u
    let u4d := nmulDn u2d u2d
    let u4u := nmulUp u2u u2u
    let u5u := nmulUp u4u u
    let u6d := nmulDn u4d u2d
    let u6u := nmulUp u4u u2u
    let u7u := nmulUp u6u u
    let pos := Nat.add (Nat.add (Nat.add S (ndivDn u2d 2)) (ndivDn u4d 24)) (ndivDn u6d 720)
    let neg := Nat.add (Nat.add (Nat.add u (ndivUp u3u 6)) (ndivUp u5u 120)) (ndivUp u7u 5040)
    let t0 := Nat.sub pos neg
    let t1 := nmulDn t0 t0
    let t2 := nmulDn t1 t1
    let t3 := nmulDn t2 t2
    let t4 := nmulDn t3 t3
    let t5 := nmulDn t4 t4
    let t6 := nmulDn t5 t5
    nmulDn t6 t6

/-- Plain-`let` `exp(-n/S)` upper bound (`exp7sqLet`). -/
def expNegUp (n : ℕ) : ℕ :=
  if Nat.ble S32 n then 1
  else
    let u := ndivDn n 128
    let u2d := nmulDn u u
    let u2u := nmulUp u u
    let u3d := nmulDn u2d u
    let u4d := nmulDn u2d u2d
    let u4u := nmulUp u2u u2u
    let u5d := nmulDn u4d u
    let u6d := nmulDn u4d u2d
    let u6u := nmulUp u4u u2u
    let u7d := nmulDn u6d u
    let u8u := nmulUp u4u u4u
    let pos := Nat.add (Nat.add (Nat.add (Nat.add S (ndivUp u2u 2)) (ndivUp u4u 24)) (ndivUp u6u 720)) (ndivUp u8u 40320)
    let neg := Nat.add (Nat.add (Nat.add u (ndivDn u3d 6)) (ndivDn u5d 120)) (ndivDn u7d 5040)
    let t0 := Nat.sub pos neg
    let t1 := nmulUp t0 t0
    let t2 := nmulUp t1 t1
    let t3 := nmulUp t2 t2
    let t4 := nmulUp t3 t3
    let t5 := nmulUp t4 t4
    let t6 := nmulUp t5 t5
    nmulUp t6 t6

theorem exp_neg_32_le : Real.exp (-32) ≤ 1 / (S : ℝ) := by
  have h4 : (103 / 3 : ℝ) ≤ Real.exp 4 := by
    have h := Real.sum_le_exp_of_nonneg (x := (4 : ℝ)) (by norm_num) 5
    norm_num [Finset.sum_range_succ, Nat.factorial] at h
    linarith
  have h32 : (103 / 3 : ℝ) ^ 8 ≤ Real.exp 32 := by
    have : Real.exp 32 = (Real.exp 4) ^ 8 := by rw [← Real.exp_nat_mul]; norm_num
    rw [this]; exact pow_le_pow_left₀ (by norm_num) h4 8
  have hS : (S : ℝ) ≤ (103 / 3 : ℝ) ^ 8 := by unfold S; norm_num
  rw [Real.exp_neg, inv_eq_one_div]
  exact one_div_le_one_div_of_le S_pos (hS.trans h32)

private theorem sq7_dn {a : ℕ} {x : ℝ} (h0 : 0 ≤ x) (h : ((a : ℝ) / S) ≤ x) :
    ((nmulDn (nmulDn (nmulDn (nmulDn (nmulDn (nmulDn (nmulDn a a) (nmulDn a a))
      (nmulDn (nmulDn a a) (nmulDn a a)))
      (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a))))
      (nmulDn (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))
        (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))))
      (nmulDn (nmulDn (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))
        (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a))))
        (nmulDn (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))
          (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a))))))
      (nmulDn (nmulDn (nmulDn (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))
        (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a))))
        (nmulDn (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))
          (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))))
        (nmulDn (nmulDn (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))
          (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a))))
          (nmulDn (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))
            (nmulDn (nmulDn (nmulDn a a) (nmulDn a a)) (nmulDn (nmulDn a a) (nmulDn a a)))))) : ℕ) : ℝ) / S ≤ x ^ 128 := by
  have step : ∀ {k : ℕ} {y : ℝ}, 0 ≤ y → (k : ℝ) / S ≤ y → ((nmulDn k k : ℕ) : ℝ) / S ≤ y ^ 2 :=
    fun {k y} hy hk => (nmulDn_le k k).trans (by rw [sq]; exact mul_le_mul hk hk (by positivity) hy)
  have h1 := step h0 h
  have h2 := step (by positivity) h1
  have h3 := step (by positivity) h2
  have h4 := step (by positivity) h3
  have h5 := step (by positivity) h4
  have h6 := step (by positivity) h5
  have h7 := step (by positivity) h6
  refine h7.trans_eq (by ring)

theorem expNegDn_le (n : ℕ) : ((expNegDn n : ℕ) : ℝ) / S ≤ Real.exp (-((n : ℝ) / S)) := by
  unfold expNegDn
  split_ifs with h
  · simp; exact (Real.exp_pos _).le
  · dsimp only
    let u := ndivUp n 128
    have hu_ge : ((n : ℝ) / S) / 128 ≤ (u : ℝ) / S := le_ndivUp n (by norm_num)
    have huR_nn : 0 ≤ (u : ℝ) / S := by positivity
    let uR : ℝ := (u : ℝ) / S
    have h2d : ((nmulDn u u : ℕ) : ℝ) / S ≤ uR ^ 2 := by rw [sq]; exact nmulDn_le u u
    have h2u : uR ^ 2 ≤ ((nmulUp u u : ℕ) : ℝ) / S := by rw [sq]; exact le_nmulUp u u
    have h3u : uR ^ 3 ≤ ((nmulUp (nmulUp u u) u : ℕ) : ℝ) / S := by
      calc uR ^ 3 = uR ^ 2 * uR := by ring
        _ ≤ (((nmulUp u u : ℕ) : ℝ) / S) * uR := mul_le_mul_of_nonneg_right h2u huR_nn
        _ ≤ _ := le_nmulUp _ _
    have h4d : ((nmulDn (nmulDn u u) (nmulDn u u) : ℕ) : ℝ) / S ≤ uR ^ 4 := by
      calc _ ≤ (((nmulDn u u : ℕ) : ℝ) / S) * (((nmulDn u u : ℕ) : ℝ) / S) := nmulDn_le _ _
        _ ≤ uR ^ 2 * uR ^ 2 := mul_le_mul h2d h2d (by positivity) (by positivity)
        _ = uR ^ 4 := by ring
    have h4u : uR ^ 4 ≤ ((nmulUp (nmulUp u u) (nmulUp u u) : ℕ) : ℝ) / S := by
      calc uR ^ 4 = uR ^ 2 * uR ^ 2 := by ring
        _ ≤ (((nmulUp u u : ℕ) : ℝ) / S) * (((nmulUp u u : ℕ) : ℝ) / S) :=
            mul_le_mul h2u h2u (by positivity) (by positivity)
        _ ≤ _ := le_nmulUp _ _
    have h5u : uR ^ 5 ≤ ((nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) u : ℕ) : ℝ) / S := by
      calc uR ^ 5 = uR ^ 4 * uR := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right h4u huR_nn
        _ ≤ _ := le_nmulUp _ _
    have h6d : ((nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u) : ℕ) : ℝ) / S ≤ uR ^ 6 := by
      calc _ ≤ (((nmulDn (nmulDn u u) (nmulDn u u) : ℕ) : ℝ) / S) * (((nmulDn u u : ℕ) : ℝ) / S) := nmulDn_le _ _
        _ ≤ uR ^ 4 * uR ^ 2 := mul_le_mul h4d h2d (by positivity) (by positivity)
        _ = uR ^ 6 := by ring
    have h6u : uR ^ 6 ≤ ((nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u) : ℕ) : ℝ) / S := by
      calc uR ^ 6 = uR ^ 4 * uR ^ 2 := by ring
        _ ≤ _ := mul_le_mul h4u h2u (by positivity) (by positivity)
        _ ≤ _ := le_nmulUp _ _
    have h7u : uR ^ 7 ≤ ((nmulUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u)) u : ℕ) : ℝ) / S := by
      calc uR ^ 7 = uR ^ 6 * uR := by ring
        _ ≤ _ := mul_le_mul_of_nonneg_right h6u huR_nn
        _ ≤ _ := le_nmulUp _ _
    let pos := Nat.add (Nat.add (Nat.add S (ndivDn (nmulDn u u) 2))
      (ndivDn (nmulDn (nmulDn u u) (nmulDn u u)) 24))
      (ndivDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u)) 720)
    let neg := Nat.add (Nat.add (Nat.add u (ndivUp (nmulUp (nmulUp u u) u) 6))
      (ndivUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) u) 120))
      (ndivUp (nmulUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u)) u) 5040)
    have ht0 : ((Nat.sub pos neg : ℕ) : ℝ) / S ≤ Real.exp (-uR) := by
      by_cases hpn : neg ≤ pos
      · have hsub : ((Nat.sub pos neg : ℕ) : ℝ) / S = (pos : ℝ) / S - (neg : ℝ) / S := by
          simp only [Nat.sub_eq, Nat.cast_sub hpn, sub_div]
        rw [hsub]
        have hpos_le : (pos : ℝ) / S ≤ 1 + uR ^ 2 / 2 + uR ^ 4 / 24 + uR ^ 6 / 720 := by
          simp only [pos, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
          have a2 := (ndivDn_le _ (by omega : 0 < 2)).trans (div_le_div_of_nonneg_right h2d (by norm_num))
          have a4 := (ndivDn_le _ (by omega : 0 < 24)).trans (div_le_div_of_nonneg_right h4d (by norm_num))
          have a6 := (ndivDn_le _ (by omega : 0 < 720)).trans (div_le_div_of_nonneg_right h6d (by norm_num))
          norm_num at a2 a4 a6; linarith
        have hneg_ge : uR + uR ^ 3 / 6 + uR ^ 5 / 120 + uR ^ 7 / 5040 ≤ (neg : ℝ) / S := by
          simp only [neg, Nat.add_eq, Nat.cast_add, add_div]
          have b3 := (div_le_div_of_nonneg_right h3u (by norm_num : (0 : ℝ) ≤ 6)).trans (by simpa using le_ndivUp _ (by omega : 0 < 6))
          have b5 := (div_le_div_of_nonneg_right h5u (by norm_num : (0 : ℝ) ≤ 120)).trans (by simpa using le_ndivUp _ (by omega : 0 < 120))
          have b7 := (div_le_div_of_nonneg_right h7u (by norm_num : (0 : ℝ) ≤ 5040)).trans (by simpa using le_ndivUp _ (by omega : 0 < 5040))
          linarith
        linarith [(exp_neg_taylor_7_8 huR_nn).1]
      · have h0 : Nat.sub pos neg = 0 := Nat.sub_eq_zero_of_le (le_of_not_ge hpn)
        rw [h0]; simp; exact (Real.exp_pos _).le
    have hsq := sq7_dn (Real.exp_pos _).le ht0
    refine hsq.trans ?_
    rw [← Real.exp_nat_mul]
    apply Real.exp_le_exp.mpr
    linarith

theorem le_expNegUp (n : ℕ) : Real.exp (-((n : ℝ) / S)) ≤ ((expNegUp n : ℕ) : ℝ) / S := by
  unfold expNegUp
  split_ifs with h
  · have hle : S32 ≤ n := Nat.le_of_ble_eq_true h
    have hn : (32 : ℝ) ≤ (n : ℝ) / S := by
      rw [le_div_iff₀ S_pos]
      have : (32 * S : ℕ) ≤ n := S32_eq ▸ hle
      exact_mod_cast this
    simpa using (Real.exp_le_exp.mpr (neg_le_neg hn)).trans exp_neg_32_le
  · dsimp only
    let u := ndivDn n 128
    have hu_le : (u : ℝ) / S ≤ ((n : ℝ) / S) / 128 := ndivDn_le n (by omega)
    have huR_nn : 0 ≤ (u : ℝ) / S := by positivity
    let uR : ℝ := (u : ℝ) / S
    have h2d : ((nmulDn u u : ℕ) : ℝ) / S ≤ uR ^ 2 := by rw [sq]; exact nmulDn_le u u
    have h2u : uR ^ 2 ≤ ((nmulUp u u : ℕ) : ℝ) / S := by rw [sq]; exact le_nmulUp u u
    have h3d : ((nmulDn (nmulDn u u) u : ℕ) : ℝ) / S ≤ uR ^ 3 := by
      calc _ ≤ (((nmulDn u u : ℕ) : ℝ) / S) * uR := nmulDn_le _ _
        _ ≤ uR ^ 2 * uR := mul_le_mul_of_nonneg_right h2d huR_nn
        _ = uR ^ 3 := by ring
    have h4d : ((nmulDn (nmulDn u u) (nmulDn u u) : ℕ) : ℝ) / S ≤ uR ^ 4 := by
      calc _ ≤ (((nmulDn u u : ℕ) : ℝ) / S) * (((nmulDn u u : ℕ) : ℝ) / S) := nmulDn_le _ _
        _ ≤ uR ^ 2 * uR ^ 2 := mul_le_mul h2d h2d (by positivity) (by positivity)
        _ = uR ^ 4 := by ring
    have h4u : uR ^ 4 ≤ ((nmulUp (nmulUp u u) (nmulUp u u) : ℕ) : ℝ) / S := by
      calc uR ^ 4 = uR ^ 2 * uR ^ 2 := by ring
        _ ≤ _ := mul_le_mul h2u h2u (by positivity) (by positivity)
        _ ≤ _ := le_nmulUp _ _
    have h5d : ((nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) u : ℕ) : ℝ) / S ≤ uR ^ 5 := by
      calc _ ≤ (((nmulDn (nmulDn u u) (nmulDn u u) : ℕ) : ℝ) / S) * uR := nmulDn_le _ _
        _ ≤ uR ^ 4 * uR := mul_le_mul_of_nonneg_right h4d huR_nn
        _ = uR ^ 5 := by ring
    have h6d : ((nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u) : ℕ) : ℝ) / S ≤ uR ^ 6 := by
      calc _ ≤ (((nmulDn (nmulDn u u) (nmulDn u u) : ℕ) : ℝ) / S) * (((nmulDn u u : ℕ) : ℝ) / S) := nmulDn_le _ _
        _ ≤ uR ^ 4 * uR ^ 2 := mul_le_mul h4d h2d (by positivity) (by positivity)
        _ = uR ^ 6 := by ring
    have h6u : uR ^ 6 ≤ ((nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u) : ℕ) : ℝ) / S := by
      calc uR ^ 6 = uR ^ 4 * uR ^ 2 := by ring
        _ ≤ _ := mul_le_mul h4u h2u (by positivity) (by positivity)
        _ ≤ _ := le_nmulUp _ _
    have h7d : ((nmulDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u)) u : ℕ) : ℝ) / S ≤ uR ^ 7 := by
      calc _ ≤ (((nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u) : ℕ) : ℝ) / S) * uR := nmulDn_le _ _
        _ ≤ uR ^ 6 * uR := mul_le_mul_of_nonneg_right h6d huR_nn
        _ = uR ^ 7 := by ring
    have h8u : uR ^ 8 ≤ ((nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp (nmulUp u u) (nmulUp u u)) : ℕ) : ℝ) / S := by
      calc uR ^ 8 = uR ^ 4 * uR ^ 4 := by ring
        _ ≤ _ := mul_le_mul h4u h4u (by positivity) (by positivity)
        _ ≤ _ := le_nmulUp _ _
    let pos := Nat.add (Nat.add (Nat.add (Nat.add S (ndivUp (nmulUp u u) 2))
      (ndivUp (nmulUp (nmulUp u u) (nmulUp u u)) 24))
      (ndivUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u)) 720))
      (ndivUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp (nmulUp u u) (nmulUp u u))) 40320)
    let neg := Nat.add (Nat.add (Nat.add u (ndivDn (nmulDn (nmulDn u u) u) 6))
      (ndivDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) u) 120))
      (ndivDn (nmulDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u)) u) 5040)
    have hpos_ge : 1 + uR ^ 2 / 2 + uR ^ 4 / 24 + uR ^ 6 / 720 + uR ^ 8 / 40320 ≤ (pos : ℝ) / S := by
      simp only [pos, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
      have a2 := (div_le_div_of_nonneg_right h2u (by norm_num : (0 : ℝ) ≤ 2)).trans (by simpa using le_ndivUp _ (by omega : 0 < 2))
      have a4 := (div_le_div_of_nonneg_right h4u (by norm_num : (0 : ℝ) ≤ 24)).trans (by simpa using le_ndivUp _ (by omega : 0 < 24))
      have a6 := (div_le_div_of_nonneg_right h6u (by norm_num : (0 : ℝ) ≤ 720)).trans (by simpa using le_ndivUp _ (by omega : 0 < 720))
      have a8 := (div_le_div_of_nonneg_right h8u (by norm_num : (0 : ℝ) ≤ 40320)).trans (by simpa using le_ndivUp _ (by omega : 0 < 40320))
      linarith
    have hneg_le : (neg : ℝ) / S ≤ uR + uR ^ 3 / 6 + uR ^ 5 / 120 + uR ^ 7 / 5040 := by
      simp only [neg, Nat.add_eq, Nat.cast_add, add_div]
      have b3 := (ndivDn_le _ (by omega : 0 < 6)).trans (div_le_div_of_nonneg_right h3d (by norm_num))
      have b5 := (ndivDn_le _ (by omega : 0 < 120)).trans (div_le_div_of_nonneg_right h5d (by norm_num))
      have b7 := (ndivDn_le _ (by omega : 0 < 5040)).trans (div_le_div_of_nonneg_right h7d (by norm_num))
      norm_num at b3 b5 b7; linarith
    have hge : Real.exp (-uR) ≤ (pos : ℝ) / S - (neg : ℝ) / S := by
      linarith [(exp_neg_taylor_7_8 huR_nn).2]
    have hpn : neg ≤ pos := by
      have : (0 : ℝ) < (pos : ℝ) / S - (neg : ℝ) / S := (Real.exp_pos _).trans_le hge
      have hlt : (neg : ℝ) < (pos : ℝ) := by
        rw [← sub_div, div_pos_iff_of_pos_right S_pos] at this; linarith
      exact le_of_lt (Nat.cast_lt.mp hlt)
    have ht0 : Real.exp (-uR) ≤ ((Nat.sub pos neg : ℕ) : ℝ) / S := by
      simpa only [Nat.sub_eq, Nat.cast_sub hpn, sub_div] using hge
    have step : ∀ {k : ℕ} {y : ℝ}, 0 ≤ y → y ≤ (k : ℝ) / S → y ^ 2 ≤ ((nmulUp k k : ℕ) : ℝ) / S :=
      fun {k y} hy hk => (show y ^ 2 ≤ ((k : ℝ) / S) * ((k : ℝ) / S) by
        rw [sq]; exact mul_le_mul hk hk hy (by positivity)).trans (le_nmulUp k k)
    have h1 := step (Real.exp_pos _).le ht0
    have h2 := step (by positivity) h1
    have h3 := step (by positivity) h2
    have h4 := step (by positivity) h3
    have h5 := step (by positivity) h4
    have h6 := step (by positivity) h5
    have h7 := step (by positivity) h6
    have hexp : Real.exp (-((n : ℝ) / S)) ≤ (Real.exp (-uR)) ^ 128 := by
      rw [← Real.exp_nat_mul]
      apply Real.exp_le_exp.mpr; linarith
    exact hexp.trans (by convert h7 using 1; ring)

/-! ### Part 3: Intervals `Iv` & 2nd-Order Taylor Jets `Jet2` over `SN` -/

structure Iv where
  lo : SN
  hi : SN
  deriving DecidableEq, Repr

def Iv.Has (I : Iv) (x : ℝ) : Prop := I.lo.toReal ≤ x ∧ x ≤ I.hi.toReal

namespace Iv

def pt (a : SN) : Iv := ⟨a, a⟩
def zero : Iv := ⟨SN.zero, SN.zero⟩
def one : Iv := ⟨SN.one, SN.one⟩
def symm (m : ℕ) : Iv := ⟨SN.negOf m, SN.pos m⟩

theorem Has.pt {a : SN} : (pt a).Has a.toReal := ⟨le_rfl, le_rfl⟩
theorem Has.zero : zero.Has 0 := by simp [Iv.zero, Has, SN.toReal_zero]
theorem Has.one : one.Has 1 := by simp [Iv.one, Has, SN.toReal_one]

def add (a b : Iv) : Iv := ⟨SN.add a.lo b.lo, SN.add a.hi b.hi⟩
def neg (a : Iv) : Iv := ⟨SN.opp a.hi, SN.opp a.lo⟩
def sub (a b : Iv) : Iv := ⟨SN.sub a.lo b.hi, SN.sub a.hi b.lo⟩

theorem Has.add {a b : Iv} {x y : ℝ} (hx : a.Has x) (hy : b.Has y) : (a.add b).Has (x + y) :=
  ⟨by rw [Iv.add, SN.toReal_add]; linarith [hx.1, hy.1],
   by rw [Iv.add, SN.toReal_add]; linarith [hx.2, hy.2]⟩

theorem Has.neg {a : Iv} {x : ℝ} (hx : a.Has x) : a.neg.Has (-x) :=
  ⟨by rw [Iv.neg, SN.toReal_opp]; linarith [hx.2],
   by rw [Iv.neg, SN.toReal_opp]; linarith [hx.1]⟩

theorem Has.sub {a b : Iv} {x y : ℝ} (hx : a.Has x) (hy : b.Has y) : (a.sub b).Has (x - y) :=
  ⟨by rw [Iv.sub, SN.toReal_sub]; linarith [hx.1, hy.2],
   by rw [Iv.sub, SN.toReal_sub]; linarith [hx.2, hy.1]⟩

def mul (a b : Iv) : Iv :=
  if !a.lo.neg && !b.lo.neg then ⟨SN.mulDn a.lo b.lo, SN.mulUp a.hi b.hi⟩
  else if a.hi.neg && b.hi.neg then ⟨SN.mulDn a.hi b.hi, SN.mulUp a.lo b.lo⟩
  else if !a.lo.neg && b.hi.neg then ⟨SN.mulDn a.hi b.lo, SN.mulUp a.lo b.hi⟩
  else if a.hi.neg && !b.lo.neg then ⟨SN.mulDn a.lo b.hi, SN.mulUp a.hi b.lo⟩
  else
    let p1 := SN.mulDn a.lo b.lo
    let p2 := SN.mulDn a.lo b.hi
    let p3 := SN.mulDn a.hi b.lo
    let p4 := SN.mulDn a.hi b.hi
    let q1 := SN.mulUp a.lo b.lo
    let q2 := SN.mulUp a.lo b.hi
    let q3 := SN.mulUp a.hi b.lo
    let q4 := SN.mulUp a.hi b.hi
    ⟨SN.min (SN.min p1 p2) (SN.min p3 p4), SN.max (SN.max q1 q2) (SN.max q3 q4)⟩

private theorem corners_mul {l r u v x y : ℝ} (hx : l ≤ x ∧ x ≤ r) (hy : u ≤ y ∧ y ≤ v) :
    Min.min (Min.min (l * u) (l * v)) (Min.min (r * u) (r * v)) ≤ x * y ∧
    x * y ≤ Max.max (Max.max (l * u) (l * v)) (Max.max (r * u) (r * v)) := by
  have aux (c : ℝ) : Min.min (c * u) (c * v) ≤ c * y ∧ c * y ≤ Max.max (c * u) (c * v) := by
    rcases le_total 0 c with hc | hc
    · exact ⟨min_le_of_left_le (mul_le_mul_of_nonneg_left hy.1 hc),
             le_max_of_le_right (mul_le_mul_of_nonneg_left hy.2 hc)⟩
    · exact ⟨min_le_of_right_le (mul_le_mul_of_nonpos_left hy.2 hc),
             le_max_of_le_left (mul_le_mul_of_nonpos_left hy.1 hc)⟩
  rcases le_total 0 y with hy0 | hy0
  · exact ⟨min_le_of_left_le ((aux l).1.trans (mul_le_mul_of_nonneg_right hx.1 hy0)),
           le_max_of_le_right ((mul_le_mul_of_nonneg_right hx.2 hy0).trans (aux r).2)⟩
  · exact ⟨min_le_of_right_le ((aux r).1.trans (mul_le_mul_of_nonpos_right hx.2 hy0)),
           le_max_of_le_left ((mul_le_mul_of_nonpos_right hx.1 hy0).trans (aux l).2)⟩

private theorem sn_nonneg_of_neg_false {s : SN} (h : s.neg = false) : 0 ≤ s.toReal := by
  simp only [SN.toReal, h, Bool.false_eq_true, ↓reduceIte]; positivity

private theorem sn_nonpos_of_neg_true {s : SN} (h : s.neg = true) : s.toReal ≤ 0 := by
  simp only [SN.toReal, h, ↓reduceIte]; exact neg_nonpos.mpr (by positivity)

theorem Has.mul {a b : Iv} {x y : ℝ} (hx : a.Has x) (hy : b.Has y) : (a.mul b).Has (x * y) := by
  unfold Iv.mul Has
  split_ifs with h1 h2 h3 h4
  · simp only [Bool.and_eq_true, Bool.not_eq_true'] at h1
    have ha0 := sn_nonneg_of_neg_false h1.1
    have hb0 := sn_nonneg_of_neg_false h1.2
    exact ⟨(SN.mulDn_le _ _).trans (by nlinarith [hx.1, hx.2, hy.1, hy.2]),
           le_trans (by nlinarith [hx.1, hx.2, hy.1, hy.2]) (SN.le_mulUp _ _)⟩
  · simp only [Bool.and_eq_true] at h2
    have ha0 := sn_nonpos_of_neg_true h2.1
    have hb0 := sn_nonpos_of_neg_true h2.2
    exact ⟨(SN.mulDn_le _ _).trans (by nlinarith [hx.1, hx.2, hy.1, hy.2]),
           le_trans (by nlinarith [hx.1, hx.2, hy.1, hy.2]) (SN.le_mulUp _ _)⟩
  · simp only [Bool.and_eq_true, Bool.not_eq_true'] at h3
    have ha0 := sn_nonneg_of_neg_false h3.1
    have hb0 := sn_nonpos_of_neg_true h3.2
    exact ⟨(SN.mulDn_le _ _).trans (by nlinarith [hx.1, hx.2, hy.1, hy.2]),
           le_trans (by nlinarith [hx.1, hx.2, hy.1, hy.2]) (SN.le_mulUp _ _)⟩
  · simp only [Bool.and_eq_true, Bool.not_eq_true'] at h4
    have ha0 := sn_nonpos_of_neg_true h4.1
    have hb0 := sn_nonneg_of_neg_false h4.2
    exact ⟨(SN.mulDn_le _ _).trans (by nlinarith [hx.1, hx.2, hy.1, hy.2]),
           le_trans (by nlinarith [hx.1, hx.2, hy.1, hy.2]) (SN.le_mulUp _ _)⟩
  · have hc := corners_mul hx hy
    dsimp only
    simp only [SN.toReal_min, SN.toReal_max]
    constructor
    · exact le_trans (min_le_min (min_le_min (SN.mulDn_le _ _) (SN.mulDn_le _ _))
        (min_le_min (SN.mulDn_le _ _) (SN.mulDn_le _ _))) hc.1
    · exact le_trans hc.2 (max_le_max (max_le_max (SN.le_mulUp _ _) (SN.le_mulUp _ _))
        (max_le_max (SN.le_mulUp _ _) (SN.le_mulUp _ _)))

def sq (a : Iv) : Iv :=
  let m1 := a.lo.mag
  let m2 := a.hi.mag
  if a.lo.neg == a.hi.neg then
    if Nat.ble m1 m2 then ⟨⟨false, nmulDn m1 m1⟩, ⟨false, nmulUp m2 m2⟩⟩
    else ⟨⟨false, nmulDn m2 m2⟩, ⟨false, nmulUp m1 m1⟩⟩
  else
    let mx := if Nat.ble m1 m2 then m2 else m1
    ⟨SN.zero, ⟨false, nmulUp mx mx⟩⟩

theorem Has.sq {a : Iv} {x : ℝ} (hx : a.Has x) : a.sq.Has (x ^ 2) := by
  have habs : |x| ≤ ((if Nat.ble a.lo.mag a.hi.mag then a.hi.mag else a.lo.mag : ℕ) : ℝ) / S := by
    have h1 : |x| ≤ Max.max |a.lo.toReal| |a.hi.toReal| := by
      rw [abs_le]
      exact ⟨by linarith [hx.1, neg_abs_le a.lo.toReal, le_max_left |a.lo.toReal| |a.hi.toReal|],
             by linarith [hx.2, le_abs_self a.hi.toReal, le_max_right |a.lo.toReal| |a.hi.toReal|]⟩
    have halo : |a.lo.toReal| = (a.lo.mag : ℝ) / S := by
      rcases a.lo with ⟨_ | _, m⟩ <;> simp [SN.toReal, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (m : ℝ) / S)]
    have hahi : |a.hi.toReal| = (a.hi.mag : ℝ) / S := by
      rcases a.hi with ⟨_ | _, m⟩ <;> simp [SN.toReal, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (m : ℝ) / S)]
    rw [halo, hahi] at h1
    split_ifs with h
    · have hle : a.lo.mag ≤ a.hi.mag := Nat.le_of_ble_eq_true h
      have : (a.lo.mag : ℝ) / S ≤ (a.hi.mag : ℝ) / S := div_le_div_of_nonneg_right (Nat.cast_le.mpr hle) S_pos.le
      rwa [max_eq_right this] at h1
    · have hle : a.hi.mag ≤ a.lo.mag := le_of_lt (Nat.lt_of_not_ge (fun hc => h (Nat.ble_eq_true_of_le hc)))
      have : (a.hi.mag : ℝ) / S ≤ (a.lo.mag : ℝ) / S := div_le_div_of_nonneg_right (Nat.cast_le.mpr hle) S_pos.le
      rwa [max_eq_left this] at h1
  unfold Iv.sq Has; dsimp only
  by_cases hsame : (a.lo.neg == a.hi.neg) = true
  · simp only [hsame, if_true]
    by_cases hle : Nat.ble a.lo.mag a.hi.mag = true
    · simp only [hle, if_true, SN.toReal, Bool.false_eq_true, if_false]
      have hlo : ((nmulDn a.lo.mag a.lo.mag : ℕ) : ℝ) / S ≤ x ^ 2 := by
        refine (nmulDn_le _ _).trans ?_
        rw [← _root_.sq]
        rcases a with ⟨⟨_ | _, m1⟩, ⟨_ | _, m2⟩⟩
        · simp only [Has, SN.toReal, Bool.false_eq_true, if_false] at hx
          exact pow_le_pow_left₀ (by positivity) hx.1 2
        · simp at hsame
        · simp at hsame
        · have h12 : (m1 : ℝ) / S ≤ (m2 : ℝ) / S := div_le_div_of_nonneg_right (Nat.cast_le.mpr (Nat.le_of_ble_eq_true hle)) S_pos.le
          simp only [Has, SN.toReal, if_true] at hx
          have hx0 : x = -((m1 : ℝ) / S) := by linarith [hx.1, hx.2, h12]
          rw [hx0, neg_sq]
      have hhi : x ^ 2 ≤ ((nmulUp a.hi.mag a.hi.mag : ℕ) : ℝ) / S := by
        rw [← sq_abs]
        have hmx : |x| ≤ (a.hi.mag : ℝ) / S := by simpa [hle] using habs
        exact (pow_le_pow_left₀ (abs_nonneg x) hmx 2).trans (by rw [_root_.sq]; exact le_nmulUp _ _)
      exact ⟨hlo, hhi⟩
    · simp only [hle, if_false, SN.toReal, Bool.false_eq_true]
      have hgt : a.hi.mag ≤ a.lo.mag := le_of_lt (Nat.lt_of_not_ge (fun hc => hle (Nat.ble_eq_true_of_le hc)))
      have hlo : ((nmulDn a.hi.mag a.hi.mag : ℕ) : ℝ) / S ≤ x ^ 2 := by
        refine (nmulDn_le _ _).trans ?_
        rw [← _root_.sq]
        rcases a with ⟨⟨_ | _, m1⟩, ⟨_ | _, m2⟩⟩
        · have h21 : (m2 : ℝ) / S ≤ (m1 : ℝ) / S := div_le_div_of_nonneg_right (Nat.cast_le.mpr hgt) S_pos.le
          simp only [Has, SN.toReal, Bool.false_eq_true, if_false] at hx
          have hx0 : x = (m2 : ℝ) / S := by linarith [hx.1, hx.2, h21]
          rw [hx0]
        · simp at hsame
        · simp at hsame
        · simp only [Has, SN.toReal, if_true] at hx
          have hpos2 : (0 : ℝ) ≤ (m2 : ℝ) / S := by positivity
          have hneg2 : (m2 : ℝ) / S ≤ -x := by linarith [hx.2]
          simpa [neg_sq] using pow_le_pow_left₀ hpos2 hneg2 2
      have hhi : x ^ 2 ≤ ((nmulUp a.lo.mag a.lo.mag : ℕ) : ℝ) / S := by
        rw [← sq_abs]
        have hmx : |x| ≤ (a.lo.mag : ℝ) / S := by simpa [hle] using habs
        exact (pow_le_pow_left₀ (abs_nonneg x) hmx 2).trans (by rw [_root_.sq]; exact le_nmulUp _ _)
      exact ⟨hlo, hhi⟩
  · simp only [hsame, Bool.false_eq_true, if_false]
    by_cases hle : Nat.ble a.lo.mag a.hi.mag = true
    · simp only [hle, if_true]
      refine ⟨by rw [SN.toReal_zero]; exact sq_nonneg x, ?_⟩
      simp only [SN.toReal, Bool.false_eq_true, if_false]
      rw [← sq_abs]
      have hmx : |x| ≤ (a.hi.mag : ℝ) / S := by simpa [hle] using habs
      exact (pow_le_pow_left₀ (abs_nonneg x) hmx 2).trans (by rw [_root_.sq]; exact le_nmulUp _ _)
    · simp only [hle, Bool.false_eq_true, if_false]
      refine ⟨by rw [SN.toReal_zero]; exact sq_nonneg x, ?_⟩
      simp only [SN.toReal, Bool.false_eq_true, if_false]
      rw [← sq_abs]
      have hmx : |x| ≤ (a.lo.mag : ℝ) / S := by simpa [hle] using habs
      exact (pow_le_pow_left₀ (abs_nonneg x) hmx 2).trans (by rw [_root_.sq]; exact le_nmulUp _ _)

/-- Divide interval `a` by strictly positive interval `b` (`!b.lo.neg && b.lo.mag > 0`).
Returns wide fallback if `b` is not strictly positive (checked at call sites). -/
def divPos (a b : Iv) : Iv :=
  if !b.lo.neg && Nat.blt 0 b.lo.mag && !b.hi.neg && Nat.blt 0 b.hi.mag then
    let dlo := b.lo.mag
    let dhi := b.hi.mag
    let lo := if a.lo.neg then SN.divPosDn a.lo dlo else SN.divPosDn a.lo dhi
    let hi := if a.hi.neg then SN.divPosUp a.hi dhi else SN.divPosUp a.hi dlo
    ⟨lo, hi⟩
  else ⟨SN.zero, SN.zero⟩

theorem Has.divPos {a b : Iv} {x y : ℝ} (hx : a.Has x) (hy : b.Has y)
    (hpos : (!b.lo.neg && Nat.blt 0 b.lo.mag && !b.hi.neg && Nat.blt 0 b.hi.mag) = true) :
    (a.divPos b).Has (x / y) := by
  simp only [Bool.and_eq_true, Bool.not_eq_true', Nat.blt_eq] at hpos
  obtain ⟨⟨⟨hbl_n, hbl_p⟩, hbh_n⟩, hbh_p⟩ := hpos
  have hblo_eq : b.lo.toReal = (b.lo.mag : ℝ) / S := by simp [SN.toReal, hbl_n]
  have hbhi_eq : b.hi.toReal = (b.hi.mag : ℝ) / S := by simp [SN.toReal, hbh_n]
  have hblo_pos : 0 < (b.lo.mag : ℝ) / S := div_pos (Nat.cast_pos.mpr hbl_p) S_pos
  have hbhi_pos : 0 < (b.hi.mag : ℝ) / S := div_pos (Nat.cast_pos.mpr hbh_p) S_pos
  have hy_pos : 0 < y := lt_of_lt_of_le hblo_pos (hblo_eq ▸ hy.1)
  have hy_lo : (b.lo.mag : ℝ) / S ≤ y := hblo_eq ▸ hy.1
  have hy_hi : y ≤ (b.hi.mag : ℝ) / S := hbhi_eq ▸ hy.2
  unfold Iv.divPos Has
  simp only [hbl_n, Bool.not_false, Nat.blt_eq.mpr hbl_p, hbh_n, Nat.blt_eq.mpr hbh_p,
    Bool.and_self, if_true]
  constructor
  · split_ifs with hal
    · refine (SN.divPosDn_le a.lo hbl_p).trans ?_
      have halo_np : a.lo.toReal ≤ 0 := by simp [SN.toReal, hal]; positivity
      have h1 : a.lo.toReal / ((b.lo.mag : ℝ) / S) ≤ a.lo.toReal / y := by
        rw [div_le_div_iff₀ hblo_pos hy_pos]
        exact mul_le_mul_of_nonpos_left hy_lo halo_np
      exact h1.trans (div_le_div_of_nonneg_right hx.1 hy_pos.le)
    · refine (SN.divPosDn_le a.lo hbh_p).trans ?_
      have halo_nn : 0 ≤ a.lo.toReal := by
        have : a.lo.neg = false := Bool.eq_false_iff.mpr hal
        simp [SN.toReal, this]; positivity
      have h1 : a.lo.toReal / ((b.hi.mag : ℝ) / S) ≤ a.lo.toReal / y := by
        rw [div_le_div_iff₀ hbhi_pos hy_pos]
        exact mul_le_mul_of_nonneg_left hy_hi halo_nn
      exact h1.trans (div_le_div_of_nonneg_right hx.1 hy_pos.le)
  · split_ifs with hah
    · refine le_trans ?_ (SN.le_divPosUp a.hi hbh_p)
      have hahi_np : a.hi.toReal ≤ 0 := by simp [SN.toReal, hah]; positivity
      have h1 : x / y ≤ a.hi.toReal / y := div_le_div_of_nonneg_right hx.2 hy_pos.le
      exact h1.trans (by rw [div_le_div_iff₀ hy_pos hbhi_pos]; exact mul_le_mul_of_nonpos_left hy_hi hahi_np)
    · refine le_trans ?_ (SN.le_divPosUp a.hi hbl_p)
      have hahi_nn : 0 ≤ a.hi.toReal := by
        have : a.hi.neg = false := Bool.eq_false_iff.mpr hah
        simp [SN.toReal, this]; positivity
      have h1 : x / y ≤ a.hi.toReal / y := div_le_div_of_nonneg_right hx.2 hy_pos.le
      exact h1.trans (by rw [div_le_div_iff₀ hy_pos hblo_pos]; exact mul_le_mul_of_nonneg_left hy_lo hahi_nn)

/-- Exponential of any `SN` (`exp(a)`), via `expNegDn/Up` for `a ≤ 0` and `1 / expNeg` for `a > 0`. -/
def expDnSN (a : SN) : SN :=
  if a.neg then ⟨false, expNegDn a.mag⟩
  else
    let d := expNegUp a.mag
    if Nat.blt 0 d then SN.divPosDn SN.one d else SN.zero

def expUpSN (a : SN) : SN :=
  if a.neg then ⟨false, expNegUp a.mag⟩
  else
    let d := expNegDn a.mag
    if Nat.blt 0 d then SN.divPosUp SN.one d else ⟨false, Nat.mul S 1000000000⟩

theorem expDnSN_le (a : SN) : (expDnSN a).toReal ≤ Real.exp a.toReal := by
  rcases a with ⟨_ | _, m⟩
  · unfold expDnSN
    simp only [Bool.false_eq_true, if_false]
    split_ifs with hd
    · have hdp : 0 < expNegUp m := Nat.blt_eq.mp hd
      refine (SN.divPosDn_le SN.one hdp).trans ?_
      rw [SN.toReal_one]
      simp only [SN.toReal, Bool.false_eq_true, if_false]
      have h1 := one_div_le_one_div_of_le (Real.exp_pos (-((m : ℝ) / S))) (le_expNegUp m)
      rw [Real.exp_neg, div_inv_eq_mul, one_mul] at h1
      exact h1
    · rw [SN.toReal_zero]; exact (Real.exp_pos _).le
  · simp only [expDnSN, SN.toReal, if_true, Bool.false_eq_true, if_false]
    exact expNegDn_le m

theorem le_expUpSN (a : SN) (hok : a.neg = true ∨ 0 < expNegDn a.mag) :
    Real.exp a.toReal ≤ (expUpSN a).toReal := by
  rcases a with ⟨_ | _, m⟩
  · have hdp : 0 < expNegDn m := hok.resolve_left (by simp)
    unfold expUpSN
    simp only [Bool.false_eq_true, if_false, Nat.blt_eq.mpr hdp, if_true]
    refine le_trans ?_ (SN.le_divPosUp SN.one hdp)
    rw [SN.toReal_one]
    simp only [SN.toReal, Bool.false_eq_true, if_false]
    have hpos : 0 < ((expNegDn m : ℕ) : ℝ) / S := div_pos (Nat.cast_pos.mpr hdp) S_pos
    have h1 := one_div_le_one_div_of_le hpos (expNegDn_le m)
    rw [Real.exp_neg, one_div, inv_inv] at h1
    simpa [one_div] using h1
  · simp only [expUpSN, SN.toReal, if_true, Bool.false_eq_true, if_false]
    exact le_expNegUp m

def exp (a : Iv) : Iv := ⟨expDnSN a.lo, expUpSN a.hi⟩

theorem Has.exp {a : Iv} {x : ℝ} (hx : a.Has x)
    (hok : a.hi.neg = true ∨ 0 < expNegDn a.hi.mag) : a.exp.Has (Real.exp x) :=
  ⟨(expDnSN_le a.lo).trans (Real.exp_le_exp.mpr hx.1),
   (Real.exp_le_exp.mpr hx.2).trans (le_expUpSN a.hi hok)⟩

def inter (a b : Iv) : Iv := ⟨SN.max a.lo b.lo, SN.min a.hi b.hi⟩

theorem Has.inter {a b : Iv} {x : ℝ} (ha : a.Has x) (hb : b.Has x) : (a.inter b).Has x := by
  simp only [Iv.inter, Has, SN.toReal_max, SN.toReal_min]
  exact ⟨max_le ha.1 hb.1, le_min ha.2 hb.2⟩

def maxAbs (a : Iv) : ℕ := if Nat.ble a.lo.mag a.hi.mag then a.hi.mag else a.lo.mag

theorem Has.abs_le_maxAbs {a : Iv} {x : ℝ} (ha : a.Has x) : |x| ≤ (a.maxAbs : ℝ) / S := by
  have h1 : |x| ≤ Max.max |a.lo.toReal| |a.hi.toReal| := by
    rw [abs_le]
    exact ⟨by linarith [ha.1, neg_abs_le a.lo.toReal, le_max_left |a.lo.toReal| |a.hi.toReal|],
           by linarith [ha.2, le_abs_self a.hi.toReal, le_max_right |a.lo.toReal| |a.hi.toReal|]⟩
  have halo : |a.lo.toReal| = (a.lo.mag : ℝ) / S := by
    rcases a.lo with ⟨_ | _, m⟩ <;> simp [SN.toReal, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (m : ℝ) / S)]
  have hahi : |a.hi.toReal| = (a.hi.mag : ℝ) / S := by
    rcases a.hi with ⟨_ | _, m⟩ <;> simp [SN.toReal, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (m : ℝ) / S)]
  rw [halo, hahi] at h1
  unfold maxAbs; split_ifs with h
  · have : (a.lo.mag : ℝ) / S ≤ (a.hi.mag : ℝ) / S :=
      div_le_div_of_nonneg_right (Nat.cast_le.mpr (Nat.le_of_ble_eq_true h)) S_pos.le
    rwa [max_eq_right this] at h1
  · have hle : a.hi.mag ≤ a.lo.mag := le_of_lt (Nat.lt_of_not_ge (fun hc => h (Nat.ble_eq_true_of_le hc)))
    have : (a.hi.mag : ℝ) / S ≤ (a.lo.mag : ℝ) / S :=
      div_le_div_of_nonneg_right (Nat.cast_le.mpr hle) S_pos.le
    rwa [max_eq_left this] at h1

/-- Clamp nonneg interval below at 0. -/
def clampNN (a : Iv) : Iv :=
  ⟨if a.lo.neg then SN.zero else a.lo, if a.hi.neg then SN.zero else a.hi⟩

theorem Has.clampNN {a : Iv} {x : ℝ} (ha : a.Has x) (hx : 0 ≤ x) : a.clampNN.Has x := by
  unfold Iv.clampNN Has; dsimp only
  constructor
  · split_ifs with h
    · simpa [SN.toReal_zero] using hx
    · exact ha.1
  · split_ifs with h
    · have : a.hi.toReal ≤ 0 := by simp [SN.toReal, h]; positivity
      simp [SN.toReal_zero]; linarith [ha.2]
    · exact ha.2

end Iv

/-- 2nd-order Taylor Jet (`v`, `d1`, `d2`) over `Iv`. -/
structure Jet2 where
  v : Iv
  d1 : Iv
  d2 : Iv
  deriving DecidableEq, Repr

/-- `J.Has f a b` means `f` is twice differentiable on `ℝ` and on `[a, b]` its value, 1st,
and 2nd derivatives lie in `J.v`, `J.d1`, `J.d2`. Using global `deriv` makes `inter` trivial! -/
def Jet2.Has (J : Jet2) (f : ℝ → ℝ) (a b : ℝ) : Prop :=
  (∀ x : ℝ, DifferentiableAt ℝ f x) ∧
  (∀ x : ℝ, DifferentiableAt ℝ (deriv f) x) ∧
  (∀ x ∈ Icc a b, J.v.Has (f x)) ∧
  (∀ x ∈ Icc a b, J.d1.Has (deriv f x)) ∧
  (∀ x ∈ Icc a b, J.d2.Has (deriv (deriv f) x))

namespace Jet2

def const (I : Iv) : Jet2 := ⟨I, Iv.zero, Iv.zero⟩
def var (I : Iv) : Jet2 := ⟨I, Iv.one, Iv.zero⟩

theorem Has.const {I : Iv} {c a b : ℝ} (hc : I.Has c) : (const I).Has (fun _ => c) a b := by
  have hd1 : deriv (fun _ : ℝ => c) = fun _ => 0 := funext fun x => deriv_const x c
  have hd2 : deriv (deriv (fun _ : ℝ => c)) = fun _ => 0 := by rw [hd1]; exact funext fun x => deriv_const x 0
  refine ⟨fun _ => differentiableAt_const c, by rw [hd1]; exact fun _ => differentiableAt_const 0,
    fun _ _ => hc, fun _ _ => by rw [hd1]; exact Iv.Has.zero, fun _ _ => by rw [hd2]; exact Iv.Has.zero⟩

theorem Has.var {I : Iv} {a b : ℝ} (hI : ∀ x ∈ Icc a b, I.Has x) : (var I).Has id a b := by
  have hd1 : deriv (id : ℝ → ℝ) = fun _ => 1 := funext fun x => (hasDerivAt_id x).deriv
  have hd2 : deriv (deriv (id : ℝ → ℝ)) = fun _ => 0 := by rw [hd1]; exact funext fun _ => deriv_const _ _
  exact ⟨fun _ => differentiableAt_id, by rw [hd1]; exact fun _ => differentiableAt_const 1,
    hI, fun x _ => by rw [hd1]; exact Iv.Has.one, fun x _ => by rw [hd2]; exact Iv.Has.zero⟩

def add (A B : Jet2) : Jet2 := ⟨A.v.add B.v, A.d1.add B.d1, A.d2.add B.d2⟩
def neg (A : Jet2) : Jet2 := ⟨A.v.neg, A.d1.neg, A.d2.neg⟩
def sub (A B : Jet2) : Jet2 := ⟨A.v.sub B.v, A.d1.sub B.d1, A.d2.sub B.d2⟩

theorem Has.add {A B : Jet2} {f g : ℝ → ℝ} {a b : ℝ}
    (hf : A.Has f a b) (hg : B.Has g a b) : (A.add B).Has (fun x => f x + g x) a b := by
  obtain ⟨hf1, hf2, hfv, hfd1, hfd2⟩ := hf
  obtain ⟨hg1, hg2, hgv, hgd1, hgd2⟩ := hg
  have hd1 : deriv (fun x => f x + g x) = fun x => deriv f x + deriv g x :=
    funext fun x => deriv_add (hf1 x) (hg1 x)
  have hd2 : deriv (deriv (fun x => f x + g x)) = fun x => deriv (deriv f) x + deriv (deriv g) x := by
    rw [hd1]; exact funext fun x => deriv_add (hf2 x) (hg2 x)
  exact ⟨fun x => (hf1 x).add (hg1 x), by rw [hd1]; exact fun x => (hf2 x).add (hg2 x),
    fun x hx => (hfv x hx).add (hgv x hx),
    fun x hx => by rw [hd1]; exact (hfd1 x hx).add (hgd1 x hx),
    fun x hx => by rw [hd2]; exact (hfd2 x hx).add (hgd2 x hx)⟩

theorem Has.neg {A : Jet2} {f : ℝ → ℝ} {a b : ℝ} (hf : A.Has f a b) :
    A.neg.Has (fun x => -f x) a b := by
  obtain ⟨hf1, hf2, hfv, hfd1, hfd2⟩ := hf
  have hd1 : deriv (fun x => -f x) = fun x => -deriv f x := funext fun x => deriv.neg
  have hd2 : deriv (deriv (fun x => -f x)) = fun x => -deriv (deriv f) x := by
    rw [hd1]; exact funext fun x => deriv.neg
  exact ⟨fun x => (hf1 x).neg, by rw [hd1]; exact fun x => (hf2 x).neg,
    fun x hx => (hfv x hx).neg,
    fun x hx => by rw [hd1]; exact (hfd1 x hx).neg,
    fun x hx => by rw [hd2]; exact (hfd2 x hx).neg⟩

theorem Has.sub {A B : Jet2} {f g : ℝ → ℝ} {a b : ℝ}
    (hf : A.Has f a b) (hg : B.Has g a b) : (A.sub B).Has (fun x => f x - g x) a b := by
  obtain ⟨hf1, hf2, hfv, hfd1, hfd2⟩ := hf
  obtain ⟨hg1, hg2, hgv, hgd1, hgd2⟩ := hg
  have hd1 : deriv (fun x => f x - g x) = fun x => deriv f x - deriv g x :=
    funext fun x => deriv_sub (hf1 x) (hg1 x)
  have hd2 : deriv (deriv (fun x => f x - g x)) = fun x => deriv (deriv f) x - deriv (deriv g) x := by
    rw [hd1]; exact funext fun x => deriv_sub (hf2 x) (hg2 x)
  exact ⟨fun x => (hf1 x).sub (hg1 x), by rw [hd1]; exact fun x => (hf2 x).sub (hg2 x),
    fun x hx => (hfv x hx).sub (hgv x hx),
    fun x hx => by rw [hd1]; exact (hfd1 x hx).sub (hgd1 x hx),
    fun x hx => by rw [hd2]; exact (hfd2 x hx).sub (hgd2 x hx)⟩

def mul (A B : Jet2) : Jet2 :=
  let v := A.v.mul B.v
  let d1 := (A.d1.mul B.v).add (A.v.mul B.d1)
  let c := A.d1.mul B.d1
  let d2 := ((A.d2.mul B.v).add (c.add c)).add (A.v.mul B.d2)
  ⟨v, d1, d2⟩

theorem Has.mul {A B : Jet2} {f g : ℝ → ℝ} {a b : ℝ}
    (hf : A.Has f a b) (hg : B.Has g a b) : (A.mul B).Has (fun x => f x * g x) a b := by
  obtain ⟨hf1, hf2, hfv, hfd1, hfd2⟩ := hf
  obtain ⟨hg1, hg2, hgv, hgd1, hgd2⟩ := hg
  have hd1 : deriv (fun x => f x * g x) = fun x => deriv f x * g x + f x * deriv g x :=
    funext fun x => deriv_mul (hf1 x) (hg1 x)
  have hd2 : deriv (deriv (fun x => f x * g x)) =
      fun x => deriv (deriv f) x * g x + (deriv f x * deriv g x + deriv f x * deriv g x) + f x * deriv (deriv g) x := by
    rw [hd1]; ext x
    have h : HasDerivAt (fun t => deriv f t * g t + f t * deriv g t)
        ((deriv (deriv f) x * g x + deriv f x * deriv g x) + (deriv f x * deriv g x + f x * deriv (deriv g) x)) x :=
      ((hf2 x).hasDerivAt.mul (hg1 x).hasDerivAt).add ((hf1 x).hasDerivAt.mul (hg2 x).hasDerivAt)
    rw [h.deriv]; ring
  exact ⟨fun x => (hf1 x).mul (hg1 x),
    by rw [hd1]; exact fun x => ((hf2 x).mul (hg1 x)).add ((hf1 x).mul (hg2 x)),
    fun x hx => (hfv x hx).mul (hgv x hx),
    fun x hx => by rw [hd1]; exact ((hfd1 x hx).mul (hgv x hx)).add ((hfv x hx).mul (hgd1 x hx)),
    fun x hx => by
      rw [hd2]
      exact (((hfd2 x hx).mul (hgv x hx)).add
        (((hfd1 x hx).mul (hgd1 x hx)).add ((hfd1 x hx).mul (hgd1 x hx)))).add
        ((hfv x hx).mul (hgd2 x hx))⟩

def sq (A : Jet2) : Jet2 :=
  let v := A.v.sq
  let p := A.v.mul A.d1
  let d1 := p.add p
  let q := (A.d1.sq).add (A.v.mul A.d2)
  let d2 := q.add q
  ⟨v, d1, d2⟩

theorem Has.sq {A : Jet2} {f : ℝ → ℝ} {a b : ℝ} (hf : A.Has f a b) :
    A.sq.Has (fun x => (f x) ^ 2) a b := by
  obtain ⟨hf1, hf2, hfv, hfd1, hfd2⟩ := hf
  have hd1 : deriv (fun x => (f x) ^ 2) = fun x => f x * deriv f x + f x * deriv f x := by
    ext x
    have h : HasDerivAt (fun t => (f t) ^ 2) (2 * (f x) ^ (2 - 1) * deriv f x) x := (hf1 x).hasDerivAt.pow 2
    rw [h.deriv]; ring
  have hd2 : deriv (deriv (fun x => (f x) ^ 2)) =
      fun x => ((deriv f x) ^ 2 + f x * deriv (deriv f) x) + ((deriv f x) ^ 2 + f x * deriv (deriv f) x) := by
    rw [hd1]; ext x
    have h : HasDerivAt (fun t => f t * deriv f t + f t * deriv f t)
        ((deriv f x * deriv f x + f x * deriv (deriv f) x) + (deriv f x * deriv f x + f x * deriv (deriv f) x)) x :=
      ((hf1 x).hasDerivAt.mul (hf2 x).hasDerivAt).add ((hf1 x).hasDerivAt.mul (hf2 x).hasDerivAt)
    rw [h.deriv]; ring
  exact ⟨fun x => (hf1 x).pow 2,
    by rw [hd1]; exact fun x => ((hf1 x).mul (hf2 x)).add ((hf1 x).mul (hf2 x)),
    fun x hx => (hfv x hx).sq,
    fun x hx => by rw [hd1]; exact ((hfv x hx).mul (hfd1 x hx)).add ((hfv x hx).mul (hfd1 x hx)),
    fun x hx => by
      rw [hd2]
      exact (((hfd1 x hx).sq).add ((hfv x hx).mul (hfd2 x hx))).add
        (((hfd1 x hx).sq).add ((hfv x hx).mul (hfd2 x hx)))⟩

def exp (A : Jet2) : Jet2 :=
  let ev := A.v.exp
  let d1 := ev.mul A.d1
  let d2 := ev.mul (A.d2.add A.d1.sq)
  ⟨ev, d1, d2⟩

theorem Has.exp {A : Jet2} {f : ℝ → ℝ} {a b : ℝ} (hf : A.Has f a b)
    (hok : A.v.hi.neg = true ∨ 0 < expNegDn A.v.hi.mag) :
    A.exp.Has (fun x => Real.exp (f x)) a b := by
  obtain ⟨hf1, hf2, hfv, hfd1, hfd2⟩ := hf
  have hd1 : deriv (fun x => Real.exp (f x)) = fun x => Real.exp (f x) * deriv f x :=
    funext fun x => (hf1 x).hasDerivAt.exp.deriv
  have hd2 : deriv (deriv (fun x => Real.exp (f x))) =
      fun x => Real.exp (f x) * (deriv (deriv f) x + (deriv f x) ^ 2) := by
    rw [hd1]; ext x
    have h : HasDerivAt (fun t => Real.exp (f t) * deriv f t)
        ((Real.exp (f x) * deriv f x) * deriv f x + Real.exp (f x) * deriv (deriv f) x) x :=
      (hf1 x).hasDerivAt.exp.mul (hf2 x).hasDerivAt
    rw [h.deriv]; ring
  exact ⟨fun x => (hf1 x).exp,
    by rw [hd1]; exact fun x => (hf1 x).exp.mul (hf2 x),
    fun x hx => (hfv x hx).exp hok,
    fun x hx => by rw [hd1]; exact ((hfv x hx).exp hok).mul (hfd1 x hx),
    fun x hx => by rw [hd2]; exact ((hfv x hx).exp hok).mul ((hfd2 x hx).add (hfd1 x hx).sq)⟩

def divPos (A B : Jet2) : Jet2 :=
  let v := A.v.divPos B.v
  let b2 := B.v.sq
  let d1 := ((A.d1.mul B.v).sub (A.v.mul B.d1)).divPos b2
  let c := d1.mul B.d1
  let d2 := ((A.d2.sub (c.add c)).sub (v.mul B.d2)).divPos B.v
  ⟨v, d1, d2⟩

theorem Has.divPos {A B : Jet2} {f g : ℝ → ℝ} {a b : ℝ}
    (hf : A.Has f a b) (hg : B.Has g a b) (hg_ne : ∀ x : ℝ, g x ≠ 0)
    (hpos : (!B.v.lo.neg && Nat.blt 0 B.v.lo.mag && !B.v.hi.neg && Nat.blt 0 B.v.hi.mag) = true)
    (hpos2 : (!B.v.sq.lo.neg && Nat.blt 0 B.v.sq.lo.mag && !B.v.sq.hi.neg && Nat.blt 0 B.v.sq.hi.mag) = true) :
    (A.divPos B).Has (fun x => f x / g x) a b := by
  obtain ⟨hf1, hf2, hfv, hfd1, hfd2⟩ := hf
  obtain ⟨hg1, hg2, hgv, hgd1, hgd2⟩ := hg
  have hd1 : deriv (fun x => f x / g x) = fun x => (deriv f x * g x - f x * deriv g x) / (g x) ^ 2 :=
    funext fun x => deriv_div (hf1 x) (hg1 x) (hg_ne x)
  have hd2_eq : ∀ x, HasDerivAt (fun t => (deriv f t * g t - f t * deriv g t) / (g t) ^ 2)
      ((deriv (deriv f) x - (deriv (fun t => f t / g t) x * deriv g x + deriv (fun t => f t / g t) x * deriv g x) -
        (f x / g x) * deriv (deriv g) x) / g x) x := fun x => by
    have hnum : HasDerivAt (fun t => deriv f t * g t - f t * deriv g t)
        ((deriv (deriv f) x * g x + deriv f x * deriv g x) - (deriv f x * deriv g x + f x * deriv (deriv g) x)) x :=
      ((hf2 x).hasDerivAt.mul (hg1 x).hasDerivAt).sub ((hf1 x).hasDerivAt.mul (hg2 x).hasDerivAt)
    have hden : HasDerivAt (fun t => (g t) ^ 2) (2 * (g x) ^ (2 - 1) * deriv g x) x := (hg1 x).hasDerivAt.pow 2
    have hq := hnum.div hden (pow_ne_zero 2 (hg_ne x))
    convert hq using 1
    rw [hd1]; dsimp only
    have hg0 := hg_ne x
    field_simp; ring
  have hd2 : deriv (deriv (fun x => f x / g x)) = fun x =>
      (deriv (deriv f) x - (deriv (fun t => f t / g t) x * deriv g x + deriv (fun t => f t / g t) x * deriv g x) -
        (f x / g x) * deriv (deriv g) x) / g x := by
    ext x
    have := (hd2_eq x).deriv
    rwa [hd1] at this ⊢
  have hdv : ∀ x ∈ Icc a b, (A.v.divPos B.v).Has (f x / g x) := fun x hx =>
    (hfv x hx).divPos (hgv x hx) hpos
  have hdd1 : ∀ x ∈ Icc a b, (((A.d1.mul B.v).sub (A.v.mul B.d1)).divPos B.v.sq).Has (deriv (fun t => f t / g t) x) :=
    fun x hx => by
      rw [hd1]
      exact (((hfd1 x hx).mul (hgv x hx)).sub ((hfv x hx).mul (hgd1 x hx))).divPos (hgv x hx).sq hpos2
  exact ⟨fun x => (hf1 x).div (hg1 x) (hg_ne x),
    by rw [hd1]; exact fun x => (hd2_eq x).differentiableAt,
    hdv, hdd1, fun x hx => by
      rw [hd2]
      exact (((hfd2 x hx).sub (((hdd1 x hx).mul (hgd1 x hx)).add ((hdd1 x hx).mul (hgd1 x hx)))).sub
        ((hdv x hx).mul (hgd2 x hx))).divPos (hgv x hx) hpos⟩

def inter (A B : Jet2) : Jet2 := ⟨A.v.inter B.v, A.d1.inter B.d1, A.d2.inter B.d2⟩

theorem Has.inter {A B : Jet2} {f : ℝ → ℝ} {a b : ℝ}
    (hA : A.Has f a b) (hB : B.Has f a b) : (A.inter B).Has f a b :=
  ⟨hA.1, hA.2.1,
   fun x hx => (hA.2.2.1 x hx).inter (hB.2.2.1 x hx),
   fun x hx => (hA.2.2.2.1 x hx).inter (hB.2.2.2.1 x hx),
   fun x hx => (hA.2.2.2.2 x hx).inter (hB.2.2.2.2 x hx)⟩

/-- Midpoint quadrature accumulation using `Jet2` box derivative bound:
given `fm.Has (f ((a+b)/2))`, `J.Has f a b`, and `hI.Has (b - a)`, computes a rigorous enclosure
of `∫ x in a..b, f x` via `h * fm ± (M2 * h^3 / 24)`! -/
def midTerm (fm : Iv) (d2 : Iv) (dy : SN) : Iv :=
  let m2 := d2.maxAbs
  let h2 := nmulUp dy.mag dy.mag
  let h3 := nmulUp h2 dy.mag
  let err := ndivUp (nmulUp m2 h3) 24
  (fm.mul (Iv.pt dy)).add (Iv.symm err)

theorem Has.midTerm {fm : Iv} {J : Jet2} {dy : SN} {f : ℝ → ℝ} {a b : ℝ}
    (hab : a ≤ b) (hdy : dy.toReal = b - a) (hdy_nn : dy.neg = false)
    (hfm : fm.Has (f ((a + b) / 2))) (hJ : J.Has f a b) :
    (midTerm fm J.d2 dy).Has (∫ x in a..b, f x) := by
  have hmid := midpoint_rule_bound hab
    (fun x _ => (hJ.1 x).continuousAt.continuousWithinAt)
    (fun x _ => (hJ.1 x).hasDerivAt)
    (fun x _ => (hJ.2.1 x).hasDerivAt)
    (fun x hx => (hJ.2.2.2.2 x hx).abs_le_maxAbs)
  have hbase : (fm.mul (Iv.pt dy)).Has ((b - a) * f ((a + b) / 2)) := by
    rw [mul_comm, ← hdy]; exact hfm.mul Iv.Has.pt
  have hdy_eq : (dy.mag : ℝ) / S = b - a := by rw [← hdy]; simp [SN.toReal, hdy_nn]
  have herr : ((J.d2.maxAbs : ℝ) / S) * (b - a) ^ 3 / 24 ≤
      ((ndivUp (nmulUp J.d2.maxAbs (nmulUp (nmulUp dy.mag dy.mag) dy.mag)) 24 : ℕ) : ℝ) / S := by
    have hh2 : (b - a) ^ 2 ≤ ((nmulUp dy.mag dy.mag : ℕ) : ℝ) / S := by
      rw [← hdy_eq, _root_.sq]; exact le_nmulUp _ _
    have hh3 : (b - a) ^ 3 ≤ ((nmulUp (nmulUp dy.mag dy.mag) dy.mag : ℕ) : ℝ) / S := by
      calc (b - a) ^ 3 = (b - a) ^ 2 * (b - a) := by ring
        _ ≤ (((nmulUp dy.mag dy.mag : ℕ) : ℝ) / S) * ((dy.mag : ℝ) / S) := by
            rw [hdy_eq]; exact mul_le_mul_of_nonneg_right hh2 (sub_nonneg.mpr hab)
        _ ≤ _ := le_nmulUp _ _
    have hm3 : ((J.d2.maxAbs : ℝ) / S) * (b - a) ^ 3 ≤
        ((nmulUp J.d2.maxAbs (nmulUp (nmulUp dy.mag dy.mag) dy.mag) : ℕ) : ℝ) / S := by
      calc _ ≤ ((J.d2.maxAbs : ℝ) / S) * (((nmulUp (nmulUp dy.mag dy.mag) dy.mag : ℕ) : ℝ) / S) :=
            mul_le_mul_of_nonneg_left hh3 (by positivity)
        _ ≤ _ := le_nmulUp _ _
    exact (div_le_div_of_nonneg_right hm3 (by norm_num : (0 : ℝ) ≤ 24)).trans
      (by simpa using le_ndivUp _ (by omega : 0 < 24))
  have hdiff : (Iv.symm (ndivUp (nmulUp J.d2.maxAbs (nmulUp (nmulUp dy.mag dy.mag) dy.mag)) 24)).Has
      ((∫ x in a..b, f x) - (b - a) * f ((a + b) / 2)) := by
    have hle := hmid.trans herr
    have hpair := abs_le.mp hle
    exact ⟨by simp [Iv.symm, SN.toReal_negOf]; linarith, by simp [Iv.symm, SN.toReal_pos]; linarith⟩
  have hsum := hbase.add hdiff
  simpa only [add_sub_cancel] using hsum

end Jet2

/-! ### Part 4: Sigmoid Jet2, Taylor Remainder for `Z(y)`, and Moment-Based `soloVal` / `soloJet2` -/

/-- Monotone sigmoid enclosure from `(R, Rinv)` where `R = exp(L)`, `Rinv = exp(-L)`.
Uses `1/(1 + Rinv_hi) ≤ R/(1+R) ≤ R_hi/(1 + R_hi)` with fallback when `R` or `Rinv` is huge. -/
def sigmoidVal (R Rinv : Iv) : Iv × Iv :=
  -- Lower bound on w1 = R/(1+R) = 1/(1+Rinv):
  -- Using R.lo / (1 + R.lo) and 1 / (1 + Rinv.hi), take max!
  let lo1 := if !R.lo.neg then SN.divPosDn R.lo (Nat.add S R.lo.mag) else SN.zero
  let lo2 := if !Rinv.hi.neg then SN.divPosDn SN.one (Nat.add S Rinv.hi.mag) else SN.zero
  let w1_lo := SN.max lo1 lo2
  -- Upper bound on w1: min of R.hi / (1 + R.hi) and 1 / (1 + Rinv.lo) and 1!
  let hi1 := if !R.hi.neg then SN.divPosUp R.hi (Nat.add S R.hi.mag) else SN.one
  let hi2 := if !Rinv.lo.neg then SN.divPosUp SN.one (Nat.add S Rinv.lo.mag) else SN.one
  let w1_hi := SN.min SN.one (SN.min hi1 hi2)
  let w1 : Iv := ⟨w1_lo, w1_hi⟩
  let w0 : Iv := ⟨SN.sub SN.one w1_hi, SN.sub SN.one w1_lo⟩
  (w0, w1)

theorem sigmoidVal_sound {R Rinv : Iv} {L : ℝ}
    (hR : R.Has (Real.exp L)) (hRinv : Rinv.Has (Real.exp (-L))) :
    let (w0, w1) := sigmoidVal R Rinv
    w0.Has (1 - Real.exp L / (1 + Real.exp L)) ∧ w1.Has (Real.exp L / (1 + Real.exp L)) := by
  have he : 0 < Real.exp L := Real.exp_pos L
  have hen : 0 < Real.exp (-L) := Real.exp_pos (-L)
  have h1e : 0 < 1 + Real.exp L := by linarith
  have hw1_alt : Real.exp L / (1 + Real.exp L) = 1 / (1 + Real.exp (-L)) := by
    rw [Real.exp_neg]; field_simp; ring
  have hw1_le1 : Real.exp L / (1 + Real.exp L) ≤ 1 := (div_le_one h1e).mpr (by linarith)
  have hw1_nn : 0 ≤ Real.exp L / (1 + Real.exp L) := div_nonneg he.le h1e.le
  have hlo1 : (if !R.lo.neg then SN.divPosDn R.lo (Nat.add S R.lo.mag) else SN.zero).toReal ≤
      Real.exp L / (1 + Real.exp L) := by
    split_ifs with h
    · have hn : R.lo.neg = false := Bool.eq_false_iff.mpr (by simpa using h)
      have hd : 0 < Nat.add S R.lo.mag := by rw [Nat.add_eq]; unfold S; omega
      refine (SN.divPosDn_le R.lo hd).trans ?_
      have hrl : R.lo.toReal = (R.lo.mag : ℝ) / S := by simp [SN.toReal, hn]
      have hden : ((Nat.add S R.lo.mag : ℕ) : ℝ) / S = 1 + R.lo.toReal := by
        rw [hrl, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
      rw [hden]
      have h1r : 0 < 1 + R.lo.toReal := by rw [hrl]; positivity
      rw [div_le_div_iff₀ h1r h1e]
      nlinarith [hR.1]
    · simp [SN.toReal_zero]; exact hw1_nn
  have hlo2 : (if !Rinv.hi.neg then SN.divPosDn SN.one (Nat.add S Rinv.hi.mag) else SN.zero).toReal ≤
      Real.exp L / (1 + Real.exp L) := by
    rw [hw1_alt]
    split_ifs with h
    · have hn : Rinv.hi.neg = false := Bool.eq_false_iff.mpr (by simpa using h)
      have hd : 0 < Nat.add S Rinv.hi.mag := by rw [Nat.add_eq]; unfold S; omega
      refine (SN.divPosDn_le SN.one hd).trans ?_
      have hrh : Rinv.hi.toReal = (Rinv.hi.mag : ℝ) / S := by simp [SN.toReal, hn]
      have hden : ((Nat.add S Rinv.hi.mag : ℕ) : ℝ) / S = 1 + Rinv.hi.toReal := by
        rw [hrh, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
      rw [hden, SN.toReal_one]
      exact one_div_le_one_div_of_le (by linarith) (by linarith [hRinv.2])
    · simp [SN.toReal_zero]; positivity
  have hhi1 : Real.exp L / (1 + Real.exp L) ≤
      (if !R.hi.neg then SN.divPosUp R.hi (Nat.add S R.hi.mag) else SN.one).toReal := by
    split_ifs with h
    · have hn : R.hi.neg = false := Bool.eq_false_iff.mpr (by simpa using h)
      have hd : 0 < Nat.add S R.hi.mag := by rw [Nat.add_eq]; unfold S; omega
      refine le_trans ?_ (SN.le_divPosUp R.hi hd)
      have hrh : R.hi.toReal = (R.hi.mag : ℝ) / S := by simp [SN.toReal, hn]
      have hden : ((Nat.add S R.hi.mag : ℕ) : ℝ) / S = 1 + R.hi.toReal := by
        rw [hrh, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
      rw [hden]
      have h1r : 0 < 1 + R.hi.toReal := by rw [hrh]; positivity
      rw [div_le_div_iff₀ h1e h1r]
      nlinarith [hR.2]
    · simpa [SN.toReal_one] using hw1_le1
  have hhi2 : Real.exp L / (1 + Real.exp L) ≤
      (if !Rinv.lo.neg then SN.divPosUp SN.one (Nat.add S Rinv.lo.mag) else SN.one).toReal := by
    rw [hw1_alt]
    split_ifs with h
    · have hn : Rinv.lo.neg = false := Bool.eq_false_iff.mpr (by simpa using h)
      have hd : 0 < Nat.add S Rinv.lo.mag := by rw [Nat.add_eq]; unfold S; omega
      refine le_trans ?_ (SN.le_divPosUp SN.one hd)
      have hrl : Rinv.lo.toReal = (Rinv.lo.mag : ℝ) / S := by simp [SN.toReal, hn]
      have hden : ((Nat.add S Rinv.lo.mag : ℕ) : ℝ) / S = 1 + Rinv.lo.toReal := by
        rw [hrl, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
      rw [hden, SN.toReal_one]
      have h1r : 0 < 1 + Rinv.lo.toReal := by rw [hrl]; positivity
      exact one_div_le_one_div_of_le h1r (by linarith [hRinv.1])
    · simpa [SN.toReal_one, hw1_alt] using hw1_le1
  have hw1 : (sigmoidVal R Rinv).2.Has (Real.exp L / (1 + Real.exp L)) := by
    refine ⟨?_, ?_⟩
    · simp only [sigmoidVal, SN.toReal_max]; exact max_le hlo1 hlo2
    · simp only [sigmoidVal, SN.toReal_min, SN.toReal_one]; exact le_min hw1_le1 (le_min hhi1 hhi2)
  have hw1_lo : (sigmoidVal R Rinv).2.lo.toReal ≤ Real.exp L / (1 + Real.exp L) := hw1.1
  have hw1_hi : Real.exp L / (1 + Real.exp L) ≤ (sigmoidVal R Rinv).2.hi.toReal := hw1.2
  refine ⟨⟨?_, ?_⟩, hw1⟩
  · change (SN.sub SN.one (sigmoidVal R Rinv).2.hi).toReal ≤ _
    rw [SN.toReal_sub, SN.toReal_one]; linarith
  · change _ ≤ (SN.sub SN.one (sigmoidVal R Rinv).2.lo).toReal
    rw [SN.toReal_sub, SN.toReal_one]; linarith

/-- Jet2 sigmoid from `(R, Rinv)` and log-ratio derivatives `(d1, d2)`. -/
def sigmoidJet2 (R Rinv d1 d2 : Iv) : Jet2 × Jet2 :=
  let (w0_v, w1_v) := sigmoidVal R Rinv
  let p := w0_v.mul w1_v
  let w1_d1 := p.mul d1
  let w1_d2 := p.mul (d2.add ((w0_v.sub w1_v).mul d1.sq))
  (⟨w0_v, w1_d1.neg, w1_d2.neg⟩, ⟨w1_v, w1_d1, w1_d2⟩)

theorem sigmoidJet2_sound {R Rinv d1 d2 : Iv} {L : ℝ → ℝ} {a b : ℝ}
    (hL1 : ∀ x : ℝ, DifferentiableAt ℝ L x)
    (hL2 : ∀ x : ℝ, DifferentiableAt ℝ (deriv L) x)
    (hR : ∀ x ∈ Icc a b, R.Has (Real.exp (L x)))
    (hRinv : ∀ x ∈ Icc a b, Rinv.Has (Real.exp (-(L x))))
    (hd1 : ∀ x ∈ Icc a b, d1.Has (deriv L x))
    (hd2 : ∀ x ∈ Icc a b, d2.Has (deriv (deriv L) x)) :
    let (w0, w1) := sigmoidJet2 R Rinv d1 d2
    w0.Has (fun x => 1 - Real.exp (L x) / (1 + Real.exp (L x))) a b ∧
    w1.Has (fun x => Real.exp (L x) / (1 + Real.exp (L x))) a b := by
  let f : ℝ → ℝ := fun x => Real.exp (L x) / (1 + Real.exp (L x))
  have hden_ne : ∀ x : ℝ, 1 + Real.exp (L x) ≠ 0 := fun x => (by linarith [Real.exp_pos (L x)] : 0 < 1 + Real.exp (L x)).ne'
  have hf_deriv : ∀ x : ℝ, HasDerivAt f ((1 - f x) * f x * deriv L x) x := fun x => by
    have he : HasDerivAt (fun t => Real.exp (L t)) (Real.exp (L x) * deriv L x) x := (hL1 x).hasDerivAt.exp
    have hd : HasDerivAt (fun t => Real.exp (L t) / (1 + Real.exp (L t))) _ x :=
      he.div ((hasDerivAt_const x (1 : ℝ)).add he) (hden_ne x)
    convert hd using 1
    simp only [f]; field_simp [hden_ne x]; ring
  have hf_diff : ∀ x : ℝ, DifferentiableAt ℝ f x := fun x => (hf_deriv x).differentiableAt
  have hfd1_eq : deriv f = fun x => (1 - f x) * f x * deriv L x := funext fun x => (hf_deriv x).deriv
  have hf2_deriv : ∀ x : ℝ, HasDerivAt (deriv f)
      ((1 - f x) * f x * (deriv (deriv L) x + ((1 - f x) - f x) * (deriv L x) ^ 2)) x := fun x => by
    rw [hfd1_eq]
    have hp : HasDerivAt (fun t => (1 - f t) * f t) (((1 - f x) - f x) * ((1 - f x) * f x * deriv L x)) x := by
      have h1 : HasDerivAt (fun t => (1 - f t) * f t)
          ((0 - (1 - f x) * f x * deriv L x) * f x + (1 - f x) * ((1 - f x) * f x * deriv L x)) x :=
        ((hasDerivAt_const x (1 : ℝ)).sub (hf_deriv x)).mul (hf_deriv x)
      convert h1 using 1; ring
    have h2 : HasDerivAt (fun t => (1 - f t) * f t * deriv L t) _ x := hp.mul (hL2 x).hasDerivAt
    convert h2 using 1; ring
  have hfd2_eq : deriv (deriv f) = fun x =>
      (1 - f x) * f x * (deriv (deriv L) x + ((1 - f x) - f x) * (deriv L x) ^ 2) :=
    funext fun x => (hf2_deriv x).deriv
  have hw1 : (sigmoidJet2 R Rinv d1 d2).2.Has f a b := by
    refine ⟨hf_diff, fun x => (hf2_deriv x).differentiableAt, ?_, ?_, ?_⟩
    · intro x hx; exact (sigmoidVal_sound (hR x hx) (hRinv x hx)).2
    · intro x hx
      rw [hfd1_eq]
      have hs := sigmoidVal_sound (hR x hx) (hRinv x hx)
      exact (hs.1.mul hs.2).mul (hd1 x hx)
    · intro x hx
      rw [hfd2_eq]
      have hs := sigmoidVal_sound (hR x hx) (hRinv x hx)
      exact (hs.1.mul hs.2).mul ((hd2 x hx).add ((hs.1.sub hs.2).mul (hd1 x hx).sq))
  have hw0 : (sigmoidJet2 R Rinv d1 d2).1.Has (fun x => 1 - f x) a b := by
    have h1 : deriv (fun x => 1 - f x) = fun x => -deriv f x := funext fun x => by
      have hd : HasDerivAt (fun t => 1 - f t) (0 - (1 - f x) * f x * deriv L x) x :=
        (hasDerivAt_const x (1 : ℝ)).sub (hf_deriv x)
      rw [hd.deriv, hfd1_eq]; ring
    have h2 : deriv (deriv (fun x => 1 - f x)) = fun x => -deriv (deriv f) x := by
      rw [h1]; exact funext fun _ => deriv.neg
    refine ⟨fun x => (differentiableAt_const 1).sub (hf_diff x),
      by rw [h1]; exact fun x => (hf2_deriv x).differentiableAt.neg,
      fun x hx => (sigmoidVal_sound (hR x hx) (hRinv x hx)).1,
      fun x hx => by rw [h1]; exact (hw1.2.2.2.1 x hx).neg,
      fun x hx => by rw [h2]; exact (hw1.2.2.2.2 x hx).neg⟩
  exact ⟨hw0, hw1⟩

/-- Remainder bound for degree-`K` Taylor expansion of `exp(t)`:
`|exp t - ∑_{n=0}^{K-1} t^n / n!| ≤ |t|^K / K! * exp |t|`. -/
theorem abs_exp_sub_sum_le (t : ℝ) (K : ℕ) :
    |Real.exp t - ∑ n ∈ Finset.range K, t ^ n / (Nat.factorial n : ℝ)| ≤
      |t| ^ K / (Nat.factorial K : ℝ) * Real.exp |t| := by
  -- Proof by induction on K using integral remainder or `Real.exp_bound'`?
  -- Direct 10-line induction on K: for t ≥ 0 and t < 0, integrate `|f_K'(u)| ≤ |f_{K-1}(u)|` from 0 to t!
  have hnonneg : ∀ K : ℕ, ∀ u : ℝ, 0 ≤ u →
      |Real.exp u - ∑ n ∈ Finset.range K, u ^ n / (Nat.factorial n : ℝ)| ≤
        u ^ K / (Nat.factorial K : ℝ) * Real.exp u := by
    intro K
    induction K with
    | zero => intro u hu; simp [abs_of_pos (Real.exp_pos u)]
    | succ K ih =>
      intro u hu
      let g : ℝ → ℝ := fun x => Real.exp x - ∑ n ∈ Finset.range (K + 1), x ^ n / (Nat.factorial n : ℝ)
      have hg0 : g 0 = 0 := by
        simp [g, Finset.sum_range_succ']
      have hg' : ∀ x, HasDerivAt g (Real.exp x - ∑ n ∈ Finset.range K, x ^ n / (Nat.factorial n : ℝ)) x := fun x => by
        have hsum : HasDerivAt (fun y : ℝ => ∑ n ∈ Finset.range (K + 1), y ^ n / (Nat.factorial n : ℝ))
            (∑ n ∈ Finset.range K, x ^ n / (Nat.factorial n : ℝ)) x := by
          have h1 : (fun y : ℝ => ∑ n ∈ Finset.range (K + 1), y ^ n / (Nat.factorial n : ℝ)) =
              fun y => (∑ n ∈ Finset.range K, y ^ (n + 1) / (Nat.factorial (n + 1) : ℝ)) + 1 := by
            ext y; rw [Finset.sum_range_succ']; simp
          rw [h1]
          have hd : HasDerivAt (fun y : ℝ => ∑ n ∈ Finset.range K, y ^ (n + 1) / (Nat.factorial (n + 1) : ℝ))
              (∑ n ∈ Finset.range K, x ^ n / (Nat.factorial n : ℝ)) x :=
            HasDerivAt.fun_sum fun n _ => by
              have h1 := (hasDerivAt_pow (n + 1) x).div_const (Nat.factorial (n + 1) : ℝ)
              convert h1 using 1
              rw [Nat.factorial_succ, Nat.cast_mul, Nat.add_sub_cancel]
              have hne : ((n + 1 : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n)
              field_simp [hne]
          simpa using hd.add_const (1 : ℝ)
        exact (Real.hasDerivAt_exp x).sub hsum
      have hbound : ∀ x ∈ Icc 0 u, |Real.exp x - ∑ n ∈ Finset.range K, x ^ n / (Nat.factorial n : ℝ)| ≤
          x ^ K / (Nat.factorial K : ℝ) * Real.exp u := fun x hx =>
        (ih x hx.1).trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hx.2)
          (div_nonneg (pow_nonneg hx.1 K) (Nat.cast_nonneg _)))
      have hcont : Continuous (fun x => Real.exp x - ∑ n ∈ Finset.range K, x ^ n / (Nat.factorial n : ℝ)) := by
        fun_prop
      have hftc : g u = ∫ x in (0 : ℝ)..u, (Real.exp x - ∑ n ∈ Finset.range K, x ^ n / (Nat.factorial n : ℝ)) := by
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hg' x) (hcont.intervalIntegrable 0 u), hg0, sub_zero]
      have hint_pow : ∫ x in (0 : ℝ)..u, (x ^ K / (Nat.factorial K : ℝ) * Real.exp u) =
          u ^ (K + 1) / (Nat.factorial (K + 1) : ℝ) * Real.exp u := by
        have hF : ∀ x ∈ uIcc 0 u, HasDerivAt (fun y : ℝ => y ^ (K + 1) / (Nat.factorial (K + 1) : ℝ) * Real.exp u)
            (x ^ K / (Nat.factorial K : ℝ) * Real.exp u) x := fun x _ => by
          have h1 : HasDerivAt (fun y : ℝ => y ^ (K + 1) / (Nat.factorial (K + 1) : ℝ) * Real.exp u) _ x :=
            ((hasDerivAt_pow (K + 1) x).div_const (Nat.factorial (K + 1) : ℝ)).mul_const (Real.exp u)
          convert h1 using 1
          rw [Nat.factorial_succ, Nat.cast_mul, Nat.add_sub_cancel]
          have hne : ((K + 1 : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero K)
          field_simp [hne]
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
          ((by fun_prop : Continuous (fun x : ℝ => x ^ K / (Nat.factorial K : ℝ) * Real.exp u)).intervalIntegrable 0 u)]
        simp
      rw [show Real.exp u - ∑ n ∈ Finset.range (K + 1), u ^ n / (Nat.factorial n : ℝ) = g u from rfl,
          hftc, ← hint_pow]
      exact (intervalIntegral.abs_integral_le_integral_abs hu).trans
        (intervalIntegral.integral_mono_on hu (hcont.abs.intervalIntegrable 0 u)
          ((by fun_prop : Continuous (fun x : ℝ => x ^ K / (Nat.factorial K : ℝ) * Real.exp u)).intervalIntegrable 0 u)
          hbound)
  -- Same induction for t ≤ 0 (using |exp(-x)| ≤ 1 ≤ exp(|t|)):
  have hnonpos : ∀ K : ℕ, ∀ u : ℝ, 0 ≤ u →
      |Real.exp (-u) - ∑ n ∈ Finset.range K, (-u) ^ n / (Nat.factorial n : ℝ)| ≤
        u ^ K / (Nat.factorial K : ℝ) * Real.exp u := by
    intro K
    induction K with
    | zero =>
      intro u hu
      simp only [Finset.range_zero, Finset.sum_empty, sub_zero, pow_zero, Nat.factorial_zero,
        Nat.cast_one, div_one, one_mul, abs_of_pos (Real.exp_pos _)]
      exact Real.exp_le_exp.mpr (by linarith)
    | succ K ih =>
      intro u hu
      let g : ℝ → ℝ := fun x => Real.exp (-x) - ∑ n ∈ Finset.range (K + 1), (-x) ^ n / (Nat.factorial n : ℝ)
      have hg0 : g 0 = 0 := by simp [g, Finset.sum_range_succ']
      have hg' : ∀ x, HasDerivAt g (-(Real.exp (-x) - ∑ n ∈ Finset.range K, (-x) ^ n / (Nat.factorial n : ℝ))) x := fun x => by
        have hsum : HasDerivAt (fun y : ℝ => ∑ n ∈ Finset.range (K + 1), (-y) ^ n / (Nat.factorial n : ℝ))
            (-(∑ n ∈ Finset.range K, (-x) ^ n / (Nat.factorial n : ℝ))) x := by
          have h1 : (fun y : ℝ => ∑ n ∈ Finset.range (K + 1), (-y) ^ n / (Nat.factorial n : ℝ)) =
              fun y => (∑ n ∈ Finset.range K, (-y) ^ (n + 1) / (Nat.factorial (n + 1) : ℝ)) + 1 := by
            ext y; rw [Finset.sum_range_succ']; simp
          rw [h1, ← Finset.sum_neg_distrib]
          have hd : HasDerivAt (fun y : ℝ => ∑ n ∈ Finset.range K, (-y) ^ (n + 1) / (Nat.factorial (n + 1) : ℝ))
              (∑ n ∈ Finset.range K, -((-x) ^ n / (Nat.factorial n : ℝ))) x :=
            HasDerivAt.fun_sum fun n _ => by
              have h1 := ((hasDerivAt_neg x).pow (n + 1)).div_const (Nat.factorial (n + 1) : ℝ)
              convert h1 using 1
              rw [Nat.factorial_succ, Nat.cast_mul, Nat.add_sub_cancel]
              have hne : ((n + 1 : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero n)
              field_simp [hne]
          simpa using hd.add_const (1 : ℝ)
        have hex := (hasDerivAt_neg x).exp
        convert hex.sub hsum using 1; ring
      have hcont : Continuous (fun x => -(Real.exp (-x) - ∑ n ∈ Finset.range K, (-x) ^ n / (Nat.factorial n : ℝ))) := by
        fun_prop
      have hftc : g u = ∫ x in (0 : ℝ)..u, -(Real.exp (-x) - ∑ n ∈ Finset.range K, (-x) ^ n / (Nat.factorial n : ℝ)) := by
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hg' x) (hcont.intervalIntegrable 0 u), hg0, sub_zero]
      have hbound : ∀ x ∈ Icc 0 u, |-(Real.exp (-x) - ∑ n ∈ Finset.range K, (-x) ^ n / (Nat.factorial n : ℝ))| ≤
          x ^ K / (Nat.factorial K : ℝ) * Real.exp u := fun x hx => by
        rw [abs_neg]
        exact (ih x hx.1).trans (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr hx.2)
          (div_nonneg (pow_nonneg hx.1 K) (Nat.cast_nonneg _)))
      have hint_pow : ∫ x in (0 : ℝ)..u, (x ^ K / (Nat.factorial K : ℝ) * Real.exp u) =
          u ^ (K + 1) / (Nat.factorial (K + 1) : ℝ) * Real.exp u := by
        have hF : ∀ x ∈ uIcc 0 u, HasDerivAt (fun y : ℝ => y ^ (K + 1) / (Nat.factorial (K + 1) : ℝ) * Real.exp u)
            (x ^ K / (Nat.factorial K : ℝ) * Real.exp u) x := fun x _ => by
          have h1 : HasDerivAt (fun y : ℝ => y ^ (K + 1) / (Nat.factorial (K + 1) : ℝ) * Real.exp u) _ x :=
            ((hasDerivAt_pow (K + 1) x).div_const (Nat.factorial (K + 1) : ℝ)).mul_const (Real.exp u)
          convert h1 using 1
          rw [Nat.factorial_succ, Nat.cast_mul, Nat.add_sub_cancel]
          have hne : ((K + 1 : ℕ) : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero K)
          field_simp [hne]
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hF
          ((by fun_prop : Continuous (fun x : ℝ => x ^ K / (Nat.factorial K : ℝ) * Real.exp u)).intervalIntegrable 0 u)]
        simp
      rw [show Real.exp (-u) - ∑ n ∈ Finset.range (K + 1), (-u) ^ n / (Nat.factorial n : ℝ) = g u from rfl,
          hftc, ← hint_pow]
      exact (intervalIntegral.abs_integral_le_integral_abs hu).trans
        (intervalIntegral.integral_mono_on hu (hcont.abs.intervalIntegrable 0 u)
          ((by fun_prop : Continuous (fun x : ℝ => x ^ K / (Nat.factorial K : ℝ) * Real.exp u)).intervalIntegrable 0 u)
          hbound)
  rcases le_total 0 t with ht | ht
  · rw [abs_of_nonneg ht]; exact hnonneg K t ht
  · rw [abs_of_nonpos ht]
    simpa [neg_neg] using hnonpos K (-t) (neg_nonneg.mpr ht)

/-- Continuous-`t` quadratic nonpositivity test `A + B*r + C*r^2 ≤ 0` on `r ∈ [0, h]`,
using pure `SN` arithmetic (`quadOkB`), with exact sign-directed rounding for `C < 0`. -/
def quadOkB (A B C : SN) (h : SN) : Bool :=
  let v0 := SN.leB A SN.zero
  let bh := SN.mulUp B h
  let h2 := if C.neg then SN.mulDn h h else SN.mulUp h h
  let ch2 := SN.mulUp C h2
  let vh := SN.leB (SN.add (SN.add A bh) ch2) SN.zero
  let interior :=
    if C.neg && !B.neg then
      let twoCh := SN.mulDn (SN.add C C) h
      if !SN.leB SN.zero (SN.add B twoCh) then
        let b2 := SN.mulUp B B
        let fourA := SN.add (SN.add A A) (SN.add A A)
        let fourAC := SN.mulDn fourA C
        SN.leB b2 fourAC
      else true
    else true
  v0 && vh && interior

theorem quadOkB_sound {A B C h : SN} {a b c step : ℝ}
    (hh : 0 < step) (hstep : h.toReal = step) (hA : a ≤ A.toReal)
    (hB : b ≤ B.toReal) (hC : c ≤ C.toReal) (hok : quadOkB A B C h = true) :
    ∀ r ∈ Icc 0 step, a + b * r + c * r ^ 2 ≤ 0 := by
  intro r hr
  have h1 : a + b * r + c * r ^ 2 ≤ A.toReal + B.toReal * r + C.toReal * r ^ 2 := by
    nlinarith [hr.1, sq_nonneg r]
  refine h1.trans ?_
  unfold quadOkB at hok
  simp only [Bool.and_eq_true] at hok
  obtain ⟨⟨hv0, hvh⟩, hint⟩ := hok
  have hA0 : A.toReal ≤ 0 := by simpa [SN.toReal_zero] using (SN.leB_iff A SN.zero).mp hv0
  have hEnd : A.toReal + B.toReal * step + C.toReal * step ^ 2 ≤ 0 := by
    have hle := (SN.leB_iff _ SN.zero).mp hvh
    rw [SN.toReal_zero, SN.toReal_add, SN.toReal_add] at hle
    have hbh : B.toReal * step ≤ (SN.mulUp B h).toReal := hstep ▸ SN.le_mulUp B h
    have hch2 : C.toReal * step ^ 2 ≤ (SN.mulUp C (if C.neg then SN.mulDn h h else SN.mulUp h h)).toReal := by
      split_ifs with hCn
      · have hC_np : C.toReal ≤ 0 := by simp [SN.toReal, hCn]; positivity
        have hh2 : (SN.mulDn h h).toReal ≤ step ^ 2 := by rw [sq, ← hstep]; exact SN.mulDn_le h h
        exact (mul_le_mul_of_nonpos_left hh2 hC_np).trans (SN.le_mulUp C (SN.mulDn h h))
      · have hC_nn : 0 ≤ C.toReal := by
          have : C.neg = false := Bool.eq_false_iff.mpr hCn
          simp [SN.toReal, this]; positivity
        have hh2 : step ^ 2 ≤ (SN.mulUp h h).toReal := by rw [sq, ← hstep]; exact SN.le_mulUp h h
        exact (mul_le_mul_of_nonneg_left hh2 hC_nn).trans (SN.le_mulUp C (SN.mulUp h h))
    linarith
  exact quad_le_zero_on_Icc hh.le hA0 hEnd (by
    intro hCneg hBpos hcrit
    have hCn : C.neg = true := by
      cases hc : C.neg
      · exfalso; have : 0 ≤ C.toReal := by simp [SN.toReal, hc]; positivity
        linarith
      · rfl
    have hBn : B.neg = false := by
      cases hb : B.neg
      · rfl
      · exfalso; have : B.toReal ≤ 0 := by simp [SN.toReal, hb]; positivity
        linarith
    have htrigger : SN.leB SN.zero (SN.add B (SN.mulDn (SN.add C C) h)) = false := by
      by_contra hnot
      have ht : SN.leB SN.zero (SN.add B (SN.mulDn (SN.add C C) h)) = true :=
        Bool.eq_true_of_not_eq_false hnot
      have hge := (SN.leB_iff _ _).mp ht
      rw [SN.toReal_zero, SN.toReal_add] at hge
      have h2ch : (SN.mulDn (SN.add C C) h).toReal ≤ (C.toReal + C.toReal) * step := by
        rw [← SN.toReal_add, ← hstep]; exact SN.mulDn_le (SN.add C C) h
      linarith
    simp only [hCn, hBn, Bool.not_false, if_true, htrigger] at hint
    have hdisc := (SN.leB_iff _ _).mp hint
    have hb2 : B.toReal ^ 2 ≤ (SN.mulUp B B).toReal := by rw [sq]; exact SN.le_mulUp B B
    have h4ac : (SN.mulDn (SN.add (SN.add A A) (SN.add A A)) C).toReal ≤ 4 * A.toReal * C.toReal := by
      refine (SN.mulDn_le _ _).trans_eq ?_
      simp only [SN.toReal_add]; ring
    linarith) hr.1 hr.2

/-! ### Part 5: Moment-Based `BandData`, `Z_fn`, `soloVal`, and `soloJet2` -/

/-- Certified moments of a shifted band `a(s) - c0` on `s ∈ (0, 1)` for a `z`-box. -/
structure BandData where
  c0 : SN
  R : ℕ
  mus : Fin 12 → Iv
  raws : Fin 15 → Iv

noncomputable def Z_fn (a : ℝ → ℝ) (c0 y : ℝ) : ℝ :=
  avg (fun s => Real.exp ((y - c0) * (a s - c0) - (a s - c0) ^ 2 / 2))

noncomputable def Z_mom (a : ℝ → ℝ) (c0 : ℝ) (j : ℕ) (y : ℝ) : ℝ :=
  avg (fun s => (a s - c0) ^ j * Real.exp ((y - c0) * (a s - c0) - (a s - c0) ^ 2 / 2))

def BandData.Has (B : BandData) (a : ℝ → ℝ) : Prop :=
  (∃ l r, Arc a l r) ∧
  (∀ s ∈ Ioo (0 : ℝ) 1, |a s - B.c0.toReal| ≤ (B.R : ℝ) / S) ∧
  (∀ k : Fin 12, (B.mus k).Has (avg (fun s => (a s - B.c0.toReal) ^ k.val * Real.exp (-((a s - B.c0.toReal) ^ 2) / 2)))) ∧
  (∀ k : Fin 15, (B.raws k).Has (avg (fun s => (a s - B.c0.toReal) ^ k.val)))

theorem Z_mom_zero (a : ℝ → ℝ) (c0 y : ℝ) : Z_mom a c0 0 y = Z_fn a c0 y := by
  simp [Z_mom, Z_fn]

theorem den_eq_phi_mul_Z_fn {a : ℝ → ℝ} (c0 y : ℝ) :
    den a y = phi (y - c0) * Z_fn a c0 y := by
  unfold den Z_fn avg
  rw [← integral_const_mul]
  congr 1; ext s; dsimp only
  rw [phi_eq, phi_eq]
  have h1 : -((y - a s) ^ 2) / 2 = -((y - c0) ^ 2) / 2 + ((y - c0) * (a s - c0) - (a s - c0) ^ 2 / 2) := by ring
  rw [h1, Real.exp_add]; ring

theorem num_sub_c0_eq {a : ℝ → ℝ} {l r : ℝ} (ha : Arc a l r) (c0 y : ℝ) :
    num a y - c0 * den a y = phi (y - c0) * Z_mom a c0 1 y := by
  have hphi : Small (fun s => phi (y - a s)) :=
    ((small_const y).sub ha.small).comp continuous_phi
  unfold num den Z_mom avg
  rw [← integral_const_mul, ← integral_const_mul, ← integral_sub (ha.small.mul hphi).int ((small_const c0).mul hphi).int]
  congr 1; ext s; dsimp only
  rw [phi_eq, phi_eq]
  have h1 : -((y - a s) ^ 2) / 2 = -((y - c0) ^ 2) / 2 + ((y - c0) * (a s - c0) - (a s - c0) ^ 2 / 2) := by ring
  rw [h1, Real.exp_add]; ring

theorem Z_fn_pos {a : ℝ → ℝ} {l r : ℝ} (ha : Arc a l r) (c0 y : ℝ) : 0 < Z_fn a c0 y := by
  have hd := den_pos ha y
  rw [den_eq_phi_mul_Z_fn c0 y] at hd
  exact pos_of_mul_pos_right hd (phi_pos _).le

theorem solo_eq_c0_add_Z_ratio {a : ℝ → ℝ} {l r : ℝ} (ha : Arc a l r) (c0 y : ℝ) :
    solo a y = c0 + Z_mom a c0 1 y / Z_fn a c0 y := by
  have hden := (den_pos ha y).ne'
  have hZ := (Z_fn_pos ha c0 y).ne'
  have h1 := num_sub_c0_eq ha c0 y
  have h2 := den_eq_phi_mul_Z_fn (a := a) c0 y
  unfold solo
  field_simp [hden, hZ]
  linarith [congrArg (fun t => t * Z_fn a c0 y) h1, congrArg (fun t => t * Z_mom a c0 1 y) h2]

theorem Z_mom_hasDerivAt {a : ℝ → ℝ} (ha : Small a) (c0 : ℝ) (j : ℕ) (y : ℝ) :
    HasDerivAt (Z_mom a c0 j) (Z_mom a c0 (j + 1) y) y := by
  obtain ⟨M, hM_bd⟩ := ha.bound
  have hM_nn : 0 ≤ M := by
    have hnon : ∃ s, |a s| ≤ M := by
      by_contra h
      push_neg at h
      have hne : ∀ᵐ s ∂Shape.uniform, False := hM_bd.mono fun s hs => not_lt.mpr hs (h s)
      have h0 : Shape.uniform Set.univ = 0 := by
        have h' : Shape.uniform {s : ℝ | ¬False} = 0 := ae_iff.mp hne
        simp only [not_false_eq_true, setOf_true] at h'
        exact h'
      have h1 : Shape.uniform Set.univ = 1 := measure_univ
      exact one_ne_zero (h1.symm.trans h0)
    obtain ⟨s, hs⟩ := hnon
    exact (abs_nonneg _).trans hs
  let C : ℝ := M + |c0|
  have hC_nn : 0 ≤ C := add_nonneg hM_nn (abs_nonneg _)
  have hax : ∀ᵐ s ∂Shape.uniform, |a s - c0| ≤ C := hM_bd.mono fun s hs => by
    calc |a s - c0| ≤ |a s| + |c0| := abs_sub _ _
      _ ≤ M + |c0| := add_le_add_right hs _
  let F : ℝ → ℝ → ℝ := fun t s => (a s - c0) ^ j * Real.exp ((t - c0) * (a s - c0) - (a s - c0) ^ 2 / 2)
  let F' : ℝ → ℝ → ℝ := fun t s => (a s - c0) ^ (j + 1) * Real.exp ((t - c0) * (a s - c0) - (a s - c0) ^ 2 / 2)
  let bound : ℝ → ℝ := fun _ => C ^ (j + 1) * Real.exp ((|y - c0| + 1) * C)
  have hma := ha.meas
  have hF_meas : ∀ᶠ t in 𝓝 y, AEStronglyMeasurable (F t) Shape.uniform :=
    Filter.Eventually.of_forall fun t => (by fun_prop : Measurable (F t)).aestronglyMeasurable
  have hF_int : Integrable (F y) Shape.uniform := by
    have hsm : Small (F y) :=
      ((ha.sub (small_const c0)).pow j).mul
        ((ha.sub (small_const c0)).comp (by fun_prop : Continuous fun x => Real.exp ((y - c0) * x - x ^ 2 / 2)))
    exact hsm.int
  have hF'_meas : AEStronglyMeasurable (F' y) Shape.uniform := (by fun_prop : Measurable (F' y)).aestronglyMeasurable
  have hF'_dom : ∀ᵐ s ∂Shape.uniform, ∀ t ∈ Metric.ball y 1, ‖F' t s‖ ≤ bound s := by
    filter_upwards [hax] with s hx t ht
    have ht_dist : |t - y| < 1 := by simpa [Real.dist_eq] using Metric.mem_ball.mp ht
    have htc : |t - c0| ≤ |y - c0| + 1 := by
      have : t - c0 = (t - y) + (y - c0) := by ring
      rw [this]; linarith [abs_add_le (t - y) (y - c0)]
    rw [Real.norm_eq_abs, abs_mul, abs_pow, abs_of_pos (Real.exp_pos _)]
    refine mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) hx (j + 1)) ?_ (Real.exp_pos _).le (pow_nonneg hC_nn (j + 1))
    apply Real.exp_le_exp.mpr
    have h1 : (t - c0) * (a s - c0) ≤ (|y - c0| + 1) * C := by
      calc (t - c0) * (a s - c0) ≤ |t - c0| * |a s - c0| := by rw [← abs_mul]; exact le_abs_self _
        _ ≤ (|y - c0| + 1) * C := mul_le_mul htc hx (abs_nonneg _) (by linarith [abs_nonneg (y - c0)])
    linarith [sq_nonneg (a s - c0)]
  have hF_deriv : ∀ᵐ s ∂Shape.uniform, ∀ t ∈ Metric.ball y 1, HasDerivAt (fun u => F u s) (F' t s) t :=
    Filter.Eventually.of_forall fun s t _ => by
      have hlin : HasDerivAt (fun u : ℝ => (u - c0) * (a s - c0) - (a s - c0) ^ 2 / 2) (a s - c0) t := by
        have := (((hasDerivAt_id t).sub_const c0).mul_const (a s - c0)).sub_const ((a s - c0) ^ 2 / 2)
        simpa using this
      have hexp := (hlin.exp).const_mul ((a s - c0) ^ j)
      convert hexp using 1
      simp only [F', pow_succ]; ring
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := Shape.uniform)
    (x₀ := y) (F := F) (F' := F') (ε := 1) one_pos
    hF_meas hF_int hF'_meas hF'_dom (integrable_const _) hF_deriv).2

theorem varSolo_eq_Z_ratio {a : ℝ → ℝ} {l r : ℝ} (ha : Arc a l r) (c0 y : ℝ) :
    varSolo a y = Z_mom a c0 2 y / Z_fn a c0 y - (Z_mom a c0 1 y / Z_fn a c0 y) ^ 2 := by
  have h1 : HasDerivAt (solo a) (varSolo a y) y := hasDerivAt_solo ha y
  have h2 : HasDerivAt (fun t => c0 + Z_mom a c0 1 t / Z_fn a c0 t)
      (Z_mom a c0 2 y / Z_fn a c0 y - (Z_mom a c0 1 y / Z_fn a c0 y) ^ 2) y := by
    have hZ0 : HasDerivAt (Z_fn a c0) (Z_mom a c0 1 y) y := by
      simpa only [← funext (Z_mom_zero a c0)] using Z_mom_hasDerivAt ha.small c0 0 y
    have hZ1 : HasDerivAt (Z_mom a c0 1) (Z_mom a c0 2 y) y := Z_mom_hasDerivAt ha.small c0 1 y
    have hq := (hZ1.div hZ0 (Z_fn_pos ha c0 y).ne').const_add c0
    convert hq using 1
    have hZ := (Z_fn_pos ha c0 y).ne'
    field_simp [hZ]
  have heq : solo a = fun t => c0 + Z_mom a c0 1 t / Z_fn a c0 t :=
    funext fun t => solo_eq_c0_add_Z_ratio ha c0 t
  rw [heq] at h1
  exact h1.unique h2

/-- Divide `SN` by a positive natural number `k` (no extra `S` multiplication!). -/
def SN.divNatDn (a : SN) (k : ℕ) : SN :=
  if a.neg then ⟨true, ndivUp a.mag k⟩ else ⟨false, ndivDn a.mag k⟩

def SN.divNatUp (a : SN) (k : ℕ) : SN :=
  if a.neg then ⟨true, ndivDn a.mag k⟩ else ⟨false, ndivUp a.mag k⟩

theorem SN.divNatDn_le (a : SN) {k : ℕ} (hk : 0 < k) :
    (a.divNatDn k).toReal ≤ a.toReal / (k : ℝ) := by
  rcases a with ⟨_ | _, m⟩ <;> simp only [SN.divNatDn, SN.toReal, Bool.false_eq_true, if_true, if_false]
  · exact ndivDn_le m hk
  · rw [neg_div, neg_le_neg_iff]; exact le_ndivUp m hk

theorem SN.le_divNatUp (a : SN) {k : ℕ} (hk : 0 < k) :
    a.toReal / (k : ℝ) ≤ (a.divNatUp k).toReal := by
  rcases a with ⟨_ | _, m⟩ <;> simp only [SN.divNatUp, SN.toReal, Bool.false_eq_true, if_true, if_false]
  · exact le_ndivUp m hk
  · rw [neg_div, neg_le_neg_iff]; exact ndivDn_le m hk

def Iv.divNat (I : Iv) (k : ℕ) : Iv := ⟨I.lo.divNatDn k, I.hi.divNatUp k⟩

theorem Iv.Has.divNat {I : Iv} {x : ℝ} {k : ℕ} (hk : 0 < k) (hx : I.Has x) :
    (I.divNat k).Has (x / (k : ℝ)) :=
  ⟨(I.lo.divNatDn_le hk).trans (div_le_div_of_nonneg_right hx.1 (Nat.cast_nonneg k)),
   (div_le_div_of_nonneg_right hx.2 (Nat.cast_nonneg k)).trans (I.hi.le_divNatUp hk)⟩

def Rpow (R : ℕ) : ℕ → ℕ
  | 0 => S
  | 1 => R
  | 2 => nmulUp R R
  | 3 => nmulUp (nmulUp R R) R
  | _ => nmulUp (nmulUp R R) (nmulUp R R)

def npow8Up (n : ℕ) : ℕ :=
  let n2 := nmulUp n n
  let n4 := nmulUp n2 n2
  nmulUp n4 n4

def Z_mom_rem (R Y j : ℕ) : ℕ :=
  let YR := nmulUp Y R
  let eYR := Iv.expUpSN (SN.pos YR)
  let r0 := ndivUp (nmulUp (npow8Up Y) (nmulUp (npow8Up R) (Rpow R j))) 40320
  nmulUp r0 eYR.mag

private theorem pow2_le_nmulUp (n : ℕ) : ((n : ℝ) / S) ^ 2 ≤ ((nmulUp n n : ℕ) : ℝ) / S := by
  rw [sq]; exact le_nmulUp n n

private theorem pow4_le_nmulUp (n : ℕ) :
    ((n : ℝ) / S) ^ 4 ≤ ((nmulUp (nmulUp n n) (nmulUp n n) : ℕ) : ℝ) / S := by
  calc ((n : ℝ) / S) ^ 4 = ((n : ℝ) / S) ^ 2 * ((n : ℝ) / S) ^ 2 := by ring
    _ ≤ _ := mul_le_mul (pow2_le_nmulUp n) (pow2_le_nmulUp n) (by positivity) (by positivity)
    _ ≤ _ := le_nmulUp _ _

private theorem pow8_le_npow8Up (n : ℕ) : ((n : ℝ) / S) ^ 8 ≤ ((npow8Up n : ℕ) : ℝ) / S := by
  unfold npow8Up
  calc ((n : ℝ) / S) ^ 8 = ((n : ℝ) / S) ^ 4 * ((n : ℝ) / S) ^ 4 := by ring
    _ ≤ _ := mul_le_mul (pow4_le_nmulUp n) (pow4_le_nmulUp n) (by positivity) (by positivity)
    _ ≤ _ := le_nmulUp _ _

private theorem Rpow_ge (R : ℕ) {j : ℕ} (hj : j ≤ 4) :
    ((R : ℝ) / S) ^ j ≤ ((Rpow R j : ℕ) : ℝ) / S := by
  match j with
  | 0 => simp only [Rpow, pow_zero, div_self S_pos.ne', le_refl]
  | 1 => simp only [Rpow, pow_one, le_refl]
  | 2 => exact pow2_le_nmulUp R
  | 3 =>
    dsimp only [Rpow]
    calc ((R : ℝ) / S) ^ 3 = ((R : ℝ) / S) ^ 2 * ((R : ℝ) / S) := by ring
      _ ≤ ((nmulUp R R : ℕ) : ℝ) / S * ((R : ℝ) / S) := mul_le_mul_of_nonneg_right (pow2_le_nmulUp R) (by positivity)
      _ ≤ _ := le_nmulUp (nmulUp R R) R
  | 4 => exact pow4_le_nmulUp R
  | n + 5 => omega

private theorem Z_mom_rem_ge (R Y : ℕ) {j : ℕ} (hj : j ≤ 4)
    (hexp : 0 < expNegDn (nmulUp Y R)) :
    ((Y : ℝ) / S) ^ 8 * (((R : ℝ) / S) ^ 8 * ((R : ℝ) / S) ^ j) / 40320 *
      Real.exp (((Y : ℝ) / S) * ((R : ℝ) / S)) ≤ ((Z_mom_rem R Y j : ℕ) : ℝ) / S := by
  unfold Z_mom_rem
  have hYR : ((Y : ℝ) / S) * ((R : ℝ) / S) ≤ ((nmulUp Y R : ℕ) : ℝ) / S := le_nmulUp Y R
  have heYR : Real.exp (((Y : ℝ) / S) * ((R : ℝ) / S)) ≤
      ((Iv.expUpSN (SN.pos (nmulUp Y R))).mag : ℝ) / S := by
    have h1 := (Real.exp_le_exp.mpr hYR).trans (Iv.le_expUpSN (SN.pos (nmulUp Y R)) (Or.inr hexp))
    have hneg : (Iv.expUpSN (SN.pos (nmulUp Y R))).neg = false := by
      simp [Iv.expUpSN, SN.pos, Nat.blt_eq.mpr hexp, SN.divPosUp, SN.one]
    simpa [SN.toReal, hneg] using h1
  have hR8j : ((R : ℝ) / S) ^ 8 * ((R : ℝ) / S) ^ j ≤ ((nmulUp (npow8Up R) (Rpow R j) : ℕ) : ℝ) / S :=
    (mul_le_mul (pow8_le_npow8Up R) (Rpow_ge R hj) (by positivity) (by positivity)).trans (le_nmulUp _ _)
  have hnum : ((Y : ℝ) / S) ^ 8 * (((R : ℝ) / S) ^ 8 * ((R : ℝ) / S) ^ j) ≤
      ((nmulUp (npow8Up Y) (nmulUp (npow8Up R) (Rpow R j)) : ℕ) : ℝ) / S :=
    (mul_le_mul (pow8_le_npow8Up Y) hR8j (by positivity) (by positivity)).trans (le_nmulUp _ _)
  have hr0 : ((Y : ℝ) / S) ^ 8 * (((R : ℝ) / S) ^ 8 * ((R : ℝ) / S) ^ j) / 40320 ≤
      ((ndivUp (nmulUp (npow8Up Y) (nmulUp (npow8Up R) (Rpow R j))) 40320 : ℕ) : ℝ) / S :=
    (div_le_div_of_nonneg_right hnum (by norm_num : (0 : ℝ) ≤ 40320)).trans
      (by simpa using le_ndivUp _ (by norm_num : 0 < 40320))
  exact (mul_le_mul hr0 heYR (Real.exp_pos _).le (by positivity)).trans (le_nmulUp _ _)

/-- Taylor approximation of `Z_mom a c0 j y` of degree 8 (`K = 8`) from `B : BandData`. -/
def Z_mom_iv (B : BandData) (yc : Iv) (j : ℕ) (hj : j ≤ 4) : Iv :=
  let y1 := yc
  let y2 := y1.mul y1
  let y3 := y2.mul y1
  let y4 := y2.mul y2
  let y5 := y4.mul y1
  let y6 := y4.mul y2
  let y7 := y6.mul y1
  let d := fun (n : ℕ) (hn : n < 8) => B.mus ⟨n + j, by omega⟩
  let s0 := d 0 (by omega)
  let s1 := s0.add (y1.mul (d 1 (by omega)))
  let s2 := s1.add ((y2.mul (d 2 (by omega))).divNat 2)
  let s3 := s2.add ((y3.mul (d 3 (by omega))).divNat 6)
  let s4 := s3.add ((y4.mul (d 4 (by omega))).divNat 24)
  let s5 := s4.add ((y5.mul (d 5 (by omega))).divNat 120)
  let s6 := s5.add ((y6.mul (d 6 (by omega))).divNat 720)
  let s7 := s6.add ((y7.mul (d 7 (by omega))).divNat 5040)
  s7.add (Iv.symm (Z_mom_rem B.R yc.maxAbs j))

theorem Z_mom_iv_sound {B : BandData} {a : ℝ → ℝ} {yc : Iv} {y : ℝ} {j : ℕ} (hj : j ≤ 4)
    (hB : B.Has a) (hyc : yc.Has (y - B.c0.toReal))
    (hexp : 0 < expNegDn (nmulUp yc.maxAbs B.R)) :
    (Z_mom_iv B yc j hj).Has (Z_mom a B.c0.toReal j y) := by
  obtain ⟨⟨l, r, harc⟩, hR_bd, hmus, _⟩ := hB
  have ha : Small a := harc.small
  let c0 := B.c0.toReal
  let t : ℝ := y - c0
  let x : ℝ → ℝ := fun s => a s - c0
  have hx_small : Small x := ha.sub (small_const c0)
  have hY : |t| ≤ (yc.maxAbs : ℝ) / S := hyc.abs_le_maxAbs
  have hY_nn : 0 ≤ (yc.maxAbs : ℝ) / S := by positivity
  have hR_nn : 0 ≤ (B.R : ℝ) / S := by positivity
  -- Termwise sum enclosure for n = 0..7:
  let mu : ℕ → ℝ := fun k => avg (fun s => (x s) ^ k * Real.exp (-((x s) ^ 2) / 2))
  have hmu_has : ∀ n (hn : n < 8), (B.mus ⟨n + j, by omega⟩).Has (mu (n + j)) := fun n hn =>
    hmus ⟨n + j, by omega⟩
  have ht2 : (yc.mul yc).Has (t ^ 2) := by rw [sq]; exact hyc.mul hyc
  have ht3 : ((yc.mul yc).mul yc).Has (t ^ 3) := by rw [pow_succ]; exact ht2.mul hyc
  have ht4 : ((yc.mul yc).mul (yc.mul yc)).Has (t ^ 4) := by
    have : t ^ 4 = t ^ 2 * t ^ 2 := by ring
    rw [this]; exact ht2.mul ht2
  have ht5 : (((yc.mul yc).mul (yc.mul yc)).mul yc).Has (t ^ 5) := by
    have : t ^ 5 = t ^ 4 * t := by ring
    rw [this]; exact ht4.mul hyc
  have ht6 : (((yc.mul yc).mul (yc.mul yc)).mul (yc.mul yc)).Has (t ^ 6) := by
    have : t ^ 6 = t ^ 4 * t ^ 2 := by ring
    rw [this]; exact ht4.mul ht2
  have ht7 : ((((yc.mul yc).mul (yc.mul yc)).mul (yc.mul yc)).mul yc).Has (t ^ 7) := by
    have : t ^ 7 = t ^ 6 * t := by ring
    rw [this]; exact ht6.mul hyc
  have hS7_has :
      ((((((((B.mus ⟨0 + j, by omega⟩).add (yc.mul (B.mus ⟨1 + j, by omega⟩))).add
        (((yc.mul yc).mul (B.mus ⟨2 + j, by omega⟩)).divNat 2)).add
        ((((yc.mul yc).mul yc).mul (B.mus ⟨3 + j, by omega⟩)).divNat 6)).add
        ((((yc.mul yc).mul (yc.mul yc)).mul (B.mus ⟨4 + j, by omega⟩)).divNat 24)).add
        (((((yc.mul yc).mul (yc.mul yc)).mul yc).mul (B.mus ⟨5 + j, by omega⟩)).divNat 120)).add
        (((((yc.mul yc).mul (yc.mul yc)).mul (yc.mul yc)).mul (B.mus ⟨6 + j, by omega⟩)).divNat 720)).add
        ((((((yc.mul yc).mul (yc.mul yc)).mul (yc.mul yc)).mul yc).mul (B.mus ⟨7 + j, by omega⟩)).divNat 5040)).Has
      (∑ n ∈ Finset.range 8, t ^ n / (Nat.factorial n : ℝ) * mu (n + j)) := by
    have hsum_eq : ∑ n ∈ Finset.range 8, t ^ n / (Nat.factorial n : ℝ) * mu (n + j) =
        mu (0 + j) + t * mu (1 + j) + t ^ 2 * mu (2 + j) / 2 + t ^ 3 * mu (3 + j) / 6 +
        t ^ 4 * mu (4 + j) / 24 + t ^ 5 * mu (5 + j) / 120 + t ^ 6 * mu (6 + j) / 720 +
        t ^ 7 * mu (7 + j) / 5040 := by
      norm_num [Finset.sum_range_succ, Nat.factorial]; ring
    rw [hsum_eq]
    exact (((((((hmu_has 0 (by omega)).add (hyc.mul (hmu_has 1 (by omega)))).add
      ((ht2.mul (hmu_has 2 (by omega))).divNat (by omega))).add
      ((ht3.mul (hmu_has 3 (by omega))).divNat (by omega))).add
      ((ht4.mul (hmu_has 4 (by omega))).divNat (by omega))).add
      ((ht5.mul (hmu_has 5 (by omega))).divNat (by omega))).add
      ((ht6.mul (hmu_has 6 (by omega))).divNat (by omega))).add
      ((ht7.mul (hmu_has 7 (by omega))).divNat (by omega))
  -- Exact integral difference: Z_mom - sum_8 = avg[(x s)^j * exp(-x^2/2) * (exp(t*x) - sum_8)]
  have hdiff_eq : Z_mom a c0 j y - ∑ n ∈ Finset.range 8, t ^ n / (Nat.factorial n : ℝ) * mu (n + j) =
      avg (fun s => (x s) ^ j * Real.exp (-((x s) ^ 2) / 2) *
        (Real.exp (t * x s) - ∑ n ∈ Finset.range 8, (t * x s) ^ n / (Nat.factorial n : ℝ))) := by
    have hterm_int : ∀ n : ℕ, Integrable (fun s => t ^ n / (Nat.factorial n : ℝ) *
        ((x s) ^ (n + j) * Real.exp (-((x s) ^ 2) / 2))) Shape.uniform := fun n => by
      have hs : Small (fun s => (x s) ^ (n + j) * Real.exp (-((x s) ^ 2) / 2)) :=
        (hx_small.pow (n + j)).mul (hx_small.comp (by fun_prop : Continuous fun u => Real.exp (-(u ^ 2) / 2)))
      exact ((small_const _).mul hs).int
    have hZ_int : Integrable (fun s => (x s) ^ j * Real.exp (t * x s - (x s) ^ 2 / 2)) Shape.uniform :=
      ((hx_small.pow j).mul (hx_small.comp (by fun_prop : Continuous fun u => Real.exp (t * u - u ^ 2 / 2)))).int
    have hsum_avg : ∑ n ∈ Finset.range 8, t ^ n / (Nat.factorial n : ℝ) * mu (n + j) =
        avg (fun s => ∑ n ∈ Finset.range 8, t ^ n / (Nat.factorial n : ℝ) *
          ((x s) ^ (n + j) * Real.exp (-((x s) ^ 2) / 2))) := by
      unfold mu avg
      rw [integral_finset_sum _ (fun n _ => hterm_int n)]
      refine Finset.sum_congr rfl fun n _ => ?_
      rw [integral_const_mul]
    rw [hsum_avg]; unfold Z_mom avg
    rw [← integral_sub hZ_int (integrable_finset_sum _ (fun n _ => hterm_int n))]
    congr 1; ext s; dsimp only
    have hterm1 : x s ^ j * Real.exp (t * x s - x s ^ 2 / 2) =
        x s ^ j * Real.exp (-((x s) ^ 2) / 2) * Real.exp (t * x s) := by
      rw [mul_assoc, ← Real.exp_add]; congr 2; ring
    have hterm2 : ∑ i ∈ Finset.range 8, t ^ i / (Nat.factorial i : ℝ) * (x s ^ (i + j) * Real.exp (-((x s) ^ 2) / 2)) =
        x s ^ j * Real.exp (-((x s) ^ 2) / 2) * ∑ n ∈ Finset.range 8, (t * x s) ^ n / (Nat.factorial n : ℝ) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun n _ => ?_
      rw [mul_pow, pow_add]; ring
    rw [hterm1, hterm2, ← mul_sub]
  -- Pointwise remainder bound on `(0, 1)`:
  let Y_R : ℝ := (yc.maxAbs : ℝ) / S
  let R_R : ℝ := (B.R : ℝ) / S
  have hrem_pt : ∀ s ∈ Ioo (0 : ℝ) 1,
      |(x s) ^ j * Real.exp (-((x s) ^ 2) / 2) *
        (Real.exp (t * x s) - ∑ n ∈ Finset.range 8, (t * x s) ^ n / (Nat.factorial n : ℝ))| ≤
      Y_R ^ 8 * (R_R ^ 8 * R_R ^ j) / 40320 * Real.exp (Y_R * R_R) := fun s hs => by
    have hxs : |x s| ≤ R_R := hR_bd s hs
    have htx : |t * x s| ≤ Y_R * R_R := by rw [abs_mul]; exact mul_le_mul hY hxs (abs_nonneg _) hY_nn
    have hex1 : Real.exp (-((x s) ^ 2) / 2) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg (x s)])
    have htail := abs_exp_sub_sum_le (t * x s) 8
    have hfact : (Nat.factorial 8 : ℝ) = 40320 := by norm_num [Nat.factorial]
    rw [hfact] at htail
    rw [abs_mul, abs_mul, abs_pow, abs_of_pos (Real.exp_pos _)]
    have h1 : |x s| ^ j * Real.exp (-((x s) ^ 2) / 2) ≤ R_R ^ j := by
      calc |x s| ^ j * Real.exp (-((x s) ^ 2) / 2) ≤ R_R ^ j * 1 :=
            mul_le_mul (pow_le_pow_left₀ (abs_nonneg _) hxs j) hex1 (Real.exp_pos _).le (pow_nonneg hR_nn j)
        _ = R_R ^ j := mul_one _
    have h2 : |t * x s| ^ 8 / 40320 * Real.exp |t * x s| ≤
        (Y_R * R_R) ^ 8 / 40320 * Real.exp (Y_R * R_R) :=
      mul_le_mul (div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) htx 8) (by norm_num))
        (Real.exp_le_exp.mpr htx) (Real.exp_pos _).le (by positivity)
    calc |x s| ^ j * Real.exp (-((x s) ^ 2) / 2) * |Real.exp (t * x s) - _|
        ≤ R_R ^ j * ((Y_R * R_R) ^ 8 / 40320 * Real.exp (Y_R * R_R)) :=
          mul_le_mul h1 (htail.trans h2) (abs_nonneg _) (pow_nonneg hR_nn j)
      _ = Y_R ^ 8 * (R_R ^ 8 * R_R ^ j) / 40320 * Real.exp (Y_R * R_R) := by rw [mul_pow]; ring
  have hrem_int : |Z_mom a c0 j y - ∑ n ∈ Finset.range 8, t ^ n / (Nat.factorial n : ℝ) * mu (n + j)| ≤
      Y_R ^ 8 * (R_R ^ 8 * R_R ^ j) / 40320 * Real.exp (Y_R * R_R) := by
    rw [hdiff_eq]
    have hbd_int : Integrable (fun _ : ℝ => Y_R ^ 8 * (R_R ^ 8 * R_R ^ j) / 40320 * Real.exp (Y_R * R_R)) Shape.uniform :=
      integrable_const _
    have hf_int : Integrable (fun s => |(x s) ^ j * Real.exp (-((x s) ^ 2) / 2) *
        (Real.exp (t * x s) - ∑ n ∈ Finset.range 8, (t * x s) ^ n / (Nat.factorial n : ℝ))|) Shape.uniform := by
      refine Integrable.mono' hbd_int ?_ ?_
      · have := ha.meas; exact (by fun_prop : Measurable _).aestronglyMeasurable
      · filter_upwards [Shape.uniform_ae] with s hs
        rw [Real.norm_eq_abs, abs_abs]; exact hrem_pt s hs
    calc |avg _| ≤ avg (fun s => |_|) := by
          unfold avg
          exact le_trans (by rw [← Real.norm_eq_abs]; exact norm_integral_le_integral_norm _)
            (le_of_eq (integral_congr_ae (.of_forall fun _ => Real.norm_eq_abs _)))
      _ ≤ avg (fun _ => Y_R ^ 8 * (R_R ^ 8 * R_R ^ j) / 40320 * Real.exp (Y_R * R_R)) := by
          unfold avg; apply integral_mono_ae hf_int hbd_int
          filter_upwards [Shape.uniform_ae] with s hs; exact hrem_pt s hs
      _ = _ := avg_const _
  -- Show `Z_mom_rem B.R yc.maxAbs j` upper bounds the remainder:
  have hrem_le : Y_R ^ 8 * (R_R ^ 8 * R_R ^ j) / 40320 * Real.exp (Y_R * R_R) ≤
      ((Z_mom_rem B.R yc.maxAbs j : ℕ) : ℝ) / S :=
    Z_mom_rem_ge B.R yc.maxAbs hj hexp
  have hsymm : (Iv.symm (Z_mom_rem B.R yc.maxAbs j)).Has
      (Z_mom a c0 j y - ∑ n ∈ Finset.range 8, t ^ n / (Nat.factorial n : ℝ) * mu (n + j)) := by
    have hpair := abs_le.mp (hrem_int.trans hrem_le)
    exact ⟨by simp [Iv.symm, SN.toReal_negOf]; linarith, by simp [Iv.symm, SN.toReal_pos]; linarith⟩
  have htot := hS7_has.add hsymm
  rw [add_sub_cancel] at htot
  unfold Z_mom_iv
  exact htot

/-- Shared-precomputation `Z_mom_iv` (definitionally equal to `Z_mom_iv` when instantiated with `yc`'s powers & `eYR`!). -/
def Z_mom_iv_shared (B : BandData) (y1 y2 y3 y4 y5 y6 y7 : Iv) (Y8 R8 eYR : ℕ) (j : ℕ) (hj : j ≤ 4) : Iv :=
  let d := fun (n : ℕ) (hn : n < 8) => B.mus ⟨n + j, by omega⟩
  let s0 := d 0 (by omega)
  let s1 := s0.add (y1.mul (d 1 (by omega)))
  let s2 := s1.add ((y2.mul (d 2 (by omega))).divNat 2)
  let s3 := s2.add ((y3.mul (d 3 (by omega))).divNat 6)
  let s4 := s3.add ((y4.mul (d 4 (by omega))).divNat 24)
  let s5 := s4.add ((y5.mul (d 5 (by omega))).divNat 120)
  let s6 := s5.add ((y6.mul (d 6 (by omega))).divNat 720)
  let s7 := s6.add ((y7.mul (d 7 (by omega))).divNat 5040)
  let rem := nmulUp (ndivUp (nmulUp Y8 (nmulUp R8 (Rpow B.R j))) 40320) eYR
  s7.add (Iv.symm rem)

/-- Scalar-only `soloVal` (`(Z, solo, var)`) at midpoint `ym` — shares `y1..y7, Y8, R8, eYR` across `Z0..Z2`! -/
def soloVal (B : BandData) (y : Iv) : Iv × Iv × Iv :=
  let yc := y.sub (Iv.pt B.c0)
  let y2 := yc.mul yc; let y3 := y2.mul yc; let y4 := y2.mul y2
  let y5 := y4.mul yc; let y6 := y4.mul y2; let y7 := y6.mul yc
  let Y := yc.maxAbs; let Y8 := npow8Up Y; let R8 := npow8Up B.R
  let eYR := (Iv.expUpSN (SN.pos (nmulUp Y B.R))).mag
  let Z0 := Z_mom_iv_shared B yc y2 y3 y4 y5 y6 y7 Y8 R8 eYR 0 (by omega)
  let Z1 := Z_mom_iv_shared B yc y2 y3 y4 y5 y6 y7 Y8 R8 eYR 1 (by omega)
  let Z2 := Z_mom_iv_shared B yc y2 y3 y4 y5 y6 y7 Y8 R8 eYR 2 (by omega)
  let m1 := Z1.divPos Z0
  let m2 := Z2.divPos Z0
  let soloI := (Iv.pt B.c0).add m1
  let varI := (m2.sub m1.sq).clampNN
  (Z0, soloI, varI)

/-- Cumulant-based `soloJet2` (`(Z_j, solo_j, var_j)`) on box `[y0, y1]`:
shares `y1..y7, Y8, R8, eYR` across all 5 moments `Z0..Z4`! -/
def soloJet2 (B : BandData) (y : Iv) : Jet2 × Jet2 × Jet2 :=
  let yc := y.sub (Iv.pt B.c0)
  let y2 := yc.mul yc; let y3 := y2.mul yc; let y4 := y2.mul y2
  let y5 := y4.mul yc; let y6 := y4.mul y2; let y7 := y6.mul yc
  let Y := yc.maxAbs; let Y8 := npow8Up Y; let R8 := npow8Up B.R
  let eYR := (Iv.expUpSN (SN.pos (nmulUp Y B.R))).mag
  let Z0 := Z_mom_iv_shared B yc y2 y3 y4 y5 y6 y7 Y8 R8 eYR 0 (by omega)
  let Z1 := Z_mom_iv_shared B yc y2 y3 y4 y5 y6 y7 Y8 R8 eYR 1 (by omega)
  let Z2 := Z_mom_iv_shared B yc y2 y3 y4 y5 y6 y7 Y8 R8 eYR 2 (by omega)
  let Z3 := Z_mom_iv_shared B yc y2 y3 y4 y5 y6 y7 Y8 R8 eYR 3 (by omega)
  let Z4 := Z_mom_iv_shared B yc y2 y3 y4 y5 y6 y7 Y8 R8 eYR 4 (by omega)
  let m1 := Z1.divPos Z0
  let m2 := Z2.divPos Z0
  let m3 := Z3.divPos Z0
  let m4 := Z4.divPos Z0
  let m1_2 := m1.sq
  let m1_3 := m1_2.mul m1
  let m1_4 := m1_2.sq
  let soloV := (Iv.pt B.c0).add m1
  let varV := (m2.sub m1_2).clampNN
  -- κ3 = m3 - 3*m1*m2 + 2*m1^3
  let t31 := m1.mul m2
  let three_m1m2 := (t31.add t31).add t31
  let two_m1_3 := m1_3.add m1_3
  let k3 := (m3.sub three_m1m2).add two_m1_3
  -- κ4 = m4 - 4*m1*m3 - 3*m2^2 + 12*m1^2*m2 - 6*m1^4
  let m1m3 := m1.mul m3
  let four_m1m3 := (m1m3.add m1m3).add (m1m3.add m1m3)
  let m2_2 := m2.sq
  let three_m2_2 := (m2_2.add m2_2).add m2_2
  let m12m2 := m1_2.mul m2
  let three_m12m2 := (m12m2.add m12m2).add m12m2
  let six_m12m2 := three_m12m2.add three_m12m2
  let twelve_m12m2 := six_m12m2.add six_m12m2
  let three_m1_4 := (m1_4.add m1_4).add m1_4
  let six_m1_4 := three_m1_4.add three_m1_4
  let k4 := (((m4.sub four_m1m3).sub three_m2_2).add twelve_m12m2).sub six_m1_4
  (⟨Z0, Z1, Z2⟩, ⟨soloV, varV, k3⟩, ⟨varV, k3, k4⟩)

/-- Boolean precondition guards checked directly inside `decide +kernel`. -/
def posOkB (I : Iv) : Bool :=
  !I.lo.neg && Nat.blt 0 I.lo.mag && !I.hi.neg && Nat.blt 0 I.hi.mag

def expOkB (a : SN) : Bool :=
  a.neg || Nat.blt 0 (expNegDn a.mag)

theorem expOkB_iff (a : SN) : expOkB a = true ↔ a.neg = true ∨ 0 < expNegDn a.mag := by
  unfold expOkB; simp [Bool.or_eq_true, Nat.blt_eq]

theorem soloVal_sound {B : BandData} {a : ℝ → ℝ} {yI : Iv} {y : ℝ}
    (hB : B.Has a) (hy : yI.Has y)
    (hexp : 0 < expNegDn (nmulUp (yI.sub (Iv.pt B.c0)).maxAbs B.R))
    (hZ0 : posOkB (Z_mom_iv B (yI.sub (Iv.pt B.c0)) 0 (by omega)) = true) :
    let (Z0, soloI, varI) := soloVal B yI
    Z0.Has (Z_fn a B.c0.toReal y) ∧ soloI.Has (solo a y) ∧ varI.Has (varSolo a y) := by
  have hyc : (yI.sub (Iv.pt B.c0)).Has (y - B.c0.toReal) := hy.sub Iv.Has.pt
  have h0 : (Z_mom_iv B (yI.sub (Iv.pt B.c0)) 0 (by omega)).Has (Z_fn a B.c0.toReal y) := by
    simpa [Z_mom_zero] using Z_mom_iv_sound (j := 0) (by omega) hB hyc hexp
  have h1 := Z_mom_iv_sound (j := 1) (by omega) hB hyc hexp
  have h2 := Z_mom_iv_sound (j := 2) (by omega) hB hyc hexp
  have hm1 := h1.divPos h0 hZ0
  have hm2 := h2.divPos h0 hZ0
  obtain ⟨l, r, harc⟩ := hB.1
  refine ⟨h0, ?_, ?_⟩
  · rw [solo_eq_c0_add_Z_ratio harc B.c0.toReal y]; exact Iv.Has.pt.add hm1
  · have hnn : 0 ≤ varSolo a y := varSolo_nonneg harc y
    rw [varSolo_eq_Z_ratio harc B.c0.toReal y] at hnn ⊢
    exact (hm2.sub hm1.sq).clampNN hnn

theorem soloJet2_sound {B : BandData} {a : ℝ → ℝ} {yI : Iv} {y0 y1 : ℝ}
    (hB : B.Has a) (hy : ∀ y ∈ Icc y0 y1, yI.Has y)
    (hexp : 0 < expNegDn (nmulUp (yI.sub (Iv.pt B.c0)).maxAbs B.R))
    (hZ0 : posOkB (Z_mom_iv B (yI.sub (Iv.pt B.c0)) 0 (by omega)) = true) :
    let (Zj, sj, vj) := soloJet2 B yI
    Zj.Has (Z_fn a B.c0.toReal) y0 y1 ∧
    sj.Has (solo a) y0 y1 ∧
    vj.Has (varSolo a) y0 y1 := by
  let c0 := B.c0.toReal
  obtain ⟨l, r, ha⟩ := hB.1
  have hZd : ∀ j (y : ℝ), HasDerivAt (Z_mom a c0 j) (Z_mom a c0 (j + 1) y) y :=
    fun j y => Z_mom_hasDerivAt ha.small c0 j y
  have hZ0_eq : Z_fn a c0 = Z_mom a c0 0 := funext fun y => (Z_mom_zero a c0 y).symm
  have hZ_d1 : deriv (Z_fn a c0) = Z_mom a c0 1 := by
    rw [hZ0_eq]; exact funext fun y => (hZd 0 y).deriv
  have hZ_d2 : deriv (deriv (Z_fn a c0)) = Z_mom a c0 2 := by
    rw [hZ_d1]; exact funext fun y => (hZd 1 y).deriv
  -- Cumulant derivatives:
  let m : ℕ → ℝ → ℝ := fun j y => Z_mom a c0 j y / Z_fn a c0 y
  have hm_deriv : ∀ j y, HasDerivAt (m j) (m (j + 1) y - m j y * m 1 y) y := fun j y => by
    have hZ0d : HasDerivAt (Z_fn a c0) (Z_mom a c0 1 y) y := by rw [hZ0_eq]; exact hZd 0 y
    have hq := (hZd j y).div hZ0d (Z_fn_pos ha c0 y).ne'
    convert hq using 1
    simp only [m]; have hZp := (Z_fn_pos ha c0 y).ne'; field_simp [hZp]
  have hsolo_d1 : deriv (solo a) = varSolo a := funext fun y => (hasDerivAt_solo ha y).deriv
  let k3_fn : ℝ → ℝ := fun y => m 3 y - 3 * (m 1 y * m 2 y) + 2 * (m 1 y) ^ 3
  let k4_fn : ℝ → ℝ := fun y => m 4 y - 4 * (m 1 y * m 3 y) - 3 * (m 2 y) ^ 2 +
      12 * ((m 1 y) ^ 2 * m 2 y) - 6 * (m 1 y) ^ 4
  have hvar_eq : varSolo a = fun y => m 2 y - (m 1 y) ^ 2 := funext fun y => varSolo_eq_Z_ratio ha c0 y
  have hvar_deriv : ∀ y, HasDerivAt (varSolo a) (k3_fn y) y := fun y => by
    rw [hvar_eq]
    have h1 := (hm_deriv 2 y).sub ((hm_deriv 1 y).pow 2)
    convert h1 using 1; simp only [k3_fn]; ring
  have hk3_deriv : ∀ y, HasDerivAt k3_fn (k4_fn y) y := fun y => by
    have h3 := hm_deriv 3 y
    have h12 := ((hm_deriv 1 y).mul (hm_deriv 2 y)).const_mul 3
    have h13 := ((hm_deriv 1 y).pow 3).const_mul 2
    have htot := (h3.sub h12).add h13
    convert htot using 1; simp only [k4_fn]; ring
  have hvar_d1 : deriv (varSolo a) = k3_fn := funext fun y => (hvar_deriv y).deriv
  have hvar_d2 : deriv (deriv (varSolo a)) = k4_fn := by
    rw [hvar_d1]; exact funext fun y => (hk3_deriv y).deriv
  have hsolo_d2 : deriv (deriv (solo a)) = k3_fn := by rw [hsolo_d1, hvar_d1]
  have hZ_has : ∀ j (hj : j ≤ 4) y, y ∈ Icc y0 y1 →
      (Z_mom_iv B (yI.sub (Iv.pt B.c0)) j hj).Has (Z_mom a c0 j y) := fun j hj y hy' =>
    Z_mom_iv_sound hj hB ((hy y hy').sub Iv.Has.pt) hexp
  have hm_has : ∀ j (hj : j ≤ 4) y, y ∈ Icc y0 y1 →
      ((Z_mom_iv B (yI.sub (Iv.pt B.c0)) j hj).divPos
        (Z_mom_iv B (yI.sub (Iv.pt B.c0)) 0 (by omega))).Has (m j y) := fun j hj y hy' => by
    have h0 : (Z_mom_iv B (yI.sub (Iv.pt B.c0)) 0 (by omega)).Has (Z_fn a c0 y) := by
      simpa [Z_mom_zero] using hZ_has 0 (by omega) y hy'
    exact (hZ_has j hj y hy').divPos h0 hZ0
  have hvar_has : ∀ y ∈ Icc y0 y1, (soloJet2 B yI).2.2.v.Has (varSolo a y) := fun y hy' => by
    simp only [soloJet2]
    have hnn : 0 ≤ varSolo a y := varSolo_nonneg ha y
    rw [varSolo_eq_Z_ratio ha c0 y] at hnn ⊢
    exact ((hm_has 2 (by omega) y hy').sub (hm_has 1 (by omega) y hy').sq).clampNN hnn
  have hk3_has : ∀ y ∈ Icc y0 y1, (soloJet2 B yI).2.2.d1.Has (k3_fn y) := fun y hy' => by
    simp only [soloJet2, k3_fn]
    have h1 := hm_has 1 (by omega) y hy'
    have h2 := hm_has 2 (by omega) y hy'
    have h3 := hm_has 3 (by omega) y hy'
    have h12 := h1.mul h2
    have h1_3 : (h1.sq.mul h1) = h1.sq.mul h1 := rfl
    have heq : m 3 y - 3 * (m 1 y * m 2 y) + 2 * (m 1 y) ^ 3 =
        (m 3 y - ((m 1 y * m 2 y + m 1 y * m 2 y) + m 1 y * m 2 y)) +
        ((m 1 y) ^ 2 * m 1 y + (m 1 y) ^ 2 * m 1 y) := by ring
    rw [heq]
    exact (h3.sub ((h12.add h12).add h12)).add ((h1.sq.mul h1).add (h1.sq.mul h1))
  have hk4_has : ∀ y ∈ Icc y0 y1, (soloJet2 B yI).2.2.d2.Has (k4_fn y) := fun y hy' => by
    simp only [soloJet2, k4_fn]
    have h1 := hm_has 1 (by omega) y hy'
    have h2 := hm_has 2 (by omega) y hy'
    have h3 := hm_has 3 (by omega) y hy'
    have h4 := hm_has 4 (by omega) y hy'
    have h1_2 := h1.sq
    have h1_4 := h1_2.sq
    have h13 := h1.mul h3
    have h2_2 := h2.sq
    have h12_2 := h1_2.mul h2
    have heq : m 4 y - 4 * (m 1 y * m 3 y) - 3 * (m 2 y) ^ 2 +
          12 * ((m 1 y) ^ 2 * m 2 y) - 6 * (m 1 y) ^ 4 =
        (((m 4 y - ((m 1 y * m 3 y + m 1 y * m 3 y) + (m 1 y * m 3 y + m 1 y * m 3 y))) -
          ((m 2 y) ^ 2 + (m 2 y) ^ 2 + (m 2 y) ^ 2)) +
          (((((m 1 y) ^ 2 * m 2 y + (m 1 y) ^ 2 * m 2 y) + (m 1 y) ^ 2 * m 2 y) +
            (((m 1 y) ^ 2 * m 2 y + (m 1 y) ^ 2 * m 2 y) + (m 1 y) ^ 2 * m 2 y)) +
           ((((m 1 y) ^ 2 * m 2 y + (m 1 y) ^ 2 * m 2 y) + (m 1 y) ^ 2 * m 2 y) +
            (((m 1 y) ^ 2 * m 2 y + (m 1 y) ^ 2 * m 2 y) + (m 1 y) ^ 2 * m 2 y)))) -
        ((((m 1 y) ^ 2) ^ 2 + ((m 1 y) ^ 2) ^ 2 + ((m 1 y) ^ 2) ^ 2) +
         (((m 1 y) ^ 2) ^ 2 + ((m 1 y) ^ 2) ^ 2 + ((m 1 y) ^ 2) ^ 2)) := by ring
    rw [heq]
    have h3_12 := (h12_2.add h12_2).add h12_2
    have h6_12 := h3_12.add h3_12
    have h12_12 := h6_12.add h6_12
    have h3_14 := (h1_4.add h1_4).add h1_4
    have h6_14 := h3_14.add h3_14
    exact (((h4.sub ((h13.add h13).add (h13.add h13))).sub ((h2_2.add h2_2).add h2_2)).add h12_12).sub h6_14
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨fun y => by rw [hZ0_eq]; exact (hZd 0 y).differentiableAt,
      fun y => by rw [hZ_d1]; exact (hZd 1 y).differentiableAt,
      fun y hy' => by simpa [Z_mom_zero] using hZ_has 0 (by omega) y hy',
      fun y hy' => by rw [hZ_d1]; exact hZ_has 1 (by omega) y hy',
      fun y hy' => by rw [hZ_d2]; exact hZ_has 2 (by omega) y hy'⟩
  · refine ⟨fun y => (hasDerivAt_solo ha y).differentiableAt,
      fun y => by rw [hsolo_d1]; exact (hvar_deriv y).differentiableAt,
      fun y hy' => by
        rw [solo_eq_c0_add_Z_ratio ha c0 y]
        exact Iv.Has.pt.add (hm_has 1 (by omega) y hy'),
      fun y hy' => by rw [hsolo_d1]; exact hvar_has y hy',
      fun y hy' => by rw [hsolo_d2]; exact hk3_has y hy'⟩
  · refine ⟨fun y => (hvar_deriv y).differentiableAt,
      fun y => by rw [hvar_d1]; exact (hk3_deriv y).differentiableAt,
      hvar_has,
      fun y hy' => by rw [hvar_d1]; exact hk3_has y hy',
      fun y hy' => by rw [hvar_d2]; exact hk4_has y hy'⟩

/-- Unrolled 7-element `SN` sum (purely computable in `decide +kernel`, zero `Finset.fold`!). -/
def sum7 (f : Fin 7 → SN) : SN :=
  SN.add (SN.add (SN.add (f 0) (f 1)) (SN.add (f 2) (f 3)))
    (SN.add (SN.add (f 4) (f 5)) (f 6))

theorem toReal_sum7 (f : Fin 7 → SN) :
    (sum7 f).toReal = ∑ p : Fin 7, (f p).toReal := by
  simp only [sum7, SN.toReal_add, Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero]
  dsimp [Fin.succ]; ring

/-- Covariance + Minkowski variance upper bound with `sqrt` witness (`zero sqrt` in kernel!).
Given `C_ivs : Fin 8 → Iv` (enclosing `C_0..C_7`), `rem : ℕ` (`rem/S`), `B : BandData`,
and witness `s_up : ℕ` (`s_up/S`), checks `V_main ≤ (s_up/S)^2` and returns `v_hi := (s_up + err)^2`! -/
def varCovV (C_ivs : Fin 8 → Iv) (B : BandData) : SN :=
  let mid := fun (p : Fin 7) =>
    let I := C_ivs ⟨p.val + 1, by omega⟩
    (SN.add I.lo I.hi).divNatDn 2
  sum7 fun p => sum7 fun q =>
    let prod := (Iv.pt (mid p)).mul (Iv.pt (mid q))
    let rp := B.raws ⟨p.val + 1, by omega⟩
    let rq := B.raws ⟨q.val + 1, by omega⟩
    let rpq := B.raws ⟨p.val + q.val + 2, by omega⟩
    (prod.mul (rpq.sub (rp.mul rq))).hi

def rPow7 (R : ℕ) (p : Fin 7) : ℕ :=
  match p.val with
  | 0 => R
  | 1 => nmulUp R R
  | 2 => nmulUp (nmulUp R R) R
  | 3 => nmulUp (nmulUp R R) (nmulUp R R)
  | 4 => nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) R
  | 5 => nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)
  | _ => nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)) R

private theorem rPow7_ge (R : ℕ) (p : Fin 7) :
    ((R : ℝ) / S) ^ (p.val + 1) ≤ ((rPow7 R p : ℕ) : ℝ) / S := by
  have hRnn : (0 : ℝ) ≤ (R : ℝ) / S := by positivity
  have h2 := pow2_le_nmulUp R
  have h3 : ((R : ℝ) / S) ^ 3 ≤ ((nmulUp (nmulUp R R) R : ℕ) : ℝ) / S := by
    calc ((R : ℝ) / S) ^ 3 = ((R : ℝ) / S) ^ 2 * ((R : ℝ) / S) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right h2 hRnn
      _ ≤ _ := le_nmulUp _ _
  have h4 := pow4_le_nmulUp R
  have h5 : ((R : ℝ) / S) ^ 5 ≤ ((nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) R : ℕ) : ℝ) / S := by
    calc ((R : ℝ) / S) ^ 5 = ((R : ℝ) / S) ^ 4 * ((R : ℝ) / S) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right h4 hRnn
      _ ≤ _ := le_nmulUp _ _
  have h6 : ((R : ℝ) / S) ^ 6 ≤ ((nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R) : ℕ) : ℝ) / S := by
    calc ((R : ℝ) / S) ^ 6 = ((R : ℝ) / S) ^ 4 * ((R : ℝ) / S) ^ 2 := by ring
      _ ≤ _ := mul_le_mul h4 h2 (by positivity) (by positivity)
      _ ≤ _ := le_nmulUp _ _
  have h7 : ((R : ℝ) / S) ^ 7 ≤
      ((nmulUp (nmulUp (nmulUp (nmulUp R R) (nmulUp R R)) (nmulUp R R)) R : ℕ) : ℝ) / S := by
    calc ((R : ℝ) / S) ^ 7 = ((R : ℝ) / S) ^ 6 * ((R : ℝ) / S) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right h6 hRnn
      _ ≤ _ := le_nmulUp _ _
  rcases p with ⟨p, hp⟩
  match p with
  | 0 => dsimp only [rPow7]; rw [zero_add, pow_one]
  | 1 => exact h2
  | 2 => exact h3
  | 3 => exact h4
  | 4 => exact h5
  | 5 => exact h6
  | 6 => exact h7
  | n + 7 => omega

/-- Pure structural kernel-reducible upper bound on `√n`: `n ≤ (natSqrtUp n)^2`. -/
def natSqrtLoop (n : ℕ) : ℕ → ℕ → ℕ → ℕ
  | 0, _, hi => hi
  | k + 1, lo, hi =>
    let mid := (Nat.add lo hi) / 2
    if Nat.ble n (Nat.mul mid mid) then natSqrtLoop n k lo mid
    else natSqrtLoop n k mid hi

def natSqrtUp (n : ℕ) : ℕ :=
  if Nat.ble n (Nat.mul S S) then natSqrtLoop n 40 0 S
  else Nat.add n 1

private lemma le_natSqrtLoop_sq (n : ℕ) : ∀ k lo hi, n ≤ hi * hi → n ≤ natSqrtLoop n k lo hi * natSqrtLoop n k lo hi
  | 0, _, _, h => h
  | k + 1, lo, hi, h => by
    unfold natSqrtLoop; dsimp only
    split_ifs with hle
    · exact le_natSqrtLoop_sq n k lo _ (Nat.ble_eq.mp hle)
    · exact le_natSqrtLoop_sq n k _ hi h

private lemma le_natSqrtUp_sq (n : ℕ) : n ≤ natSqrtUp n * natSqrtUp n := by
  unfold natSqrtUp
  split_ifs with hle
  · exact le_natSqrtLoop_sq n 40 0 S (Nat.ble_eq.mp hle)
  · nlinarith

/-- Tight upper bound on `sd ((a s - B.c0)^ (p+1))`: uses `min (rPow7 B.R p) (√(Var_hi))`
computed directly from `B.raws` with zero extra certificate witnesses! -/
def sdPow7 (B : BandData) (p : Fin 7) : ℕ :=
  let rp := rPow7 B.R p
  let v_hi := ((B.raws ⟨2 * p.val + 2, by omega⟩).sub
    ((B.raws ⟨p.val + 1, by omega⟩).sq)).hi
  let sp := if v_hi.neg then 0 else natSqrtUp (Nat.mul v_hi.mag S)
  min rp sp

private lemma var_nn {f : ℝ → ℝ} (hf : Small f) : 0 ≤ Cal.variance f := by
  have heq : Cal.variance f = avg (fun s => (f s - avg f) ^ 2) := by
    have h1 : (fun s => (f s - avg f) ^ 2) = fun s => (f s) ^ 2 - 2 * avg f * f s + (avg f) ^ 2 := by
      ext s; ring
    rw [h1, avg_add ((hf.pow 2).sub ((small_const _).mul hf)) (small_const _),
        avg_sub (hf.pow 2) ((small_const _).mul hf), avg_scale (2 * avg f) f, avg_const]
    unfold Cal.variance; ring
  rw [heq]; exact integral_nonneg fun _ => sq_nonneg _

private lemma sd_add_le {f g : ℝ → ℝ} (hf : Small f) (hg : Small g) :
    sd (fun s => f s + g s) ≤ sd f + sd g := by
  have hcov : Cal.variance (fun s => f s + g s) =
      Cal.variance f + 2 * (Cal.cross f g - avg f * avg g) + Cal.variance g := by
    have h1 : avg (fun s => f s + g s) = avg f + avg g := avg_add hf hg
    have h2 : avg (fun s => (f s + g s) ^ 2) =
        avg (fun s => (f s) ^ 2) + 2 * Cal.cross f g + avg (fun s => (g s) ^ 2) := by
      have hex : (fun s => (f s + g s) ^ 2) = fun s => (f s) ^ 2 + 2 * (f s * g s) + (g s) ^ 2 := by
        ext s; ring
      rw [hex, avg_add ((hf.pow 2).add ((small_const 2).mul (hf.mul hg))) (hg.pow 2),
          avg_add (hf.pow 2) ((small_const 2).mul (hf.mul hg)),
          avg_scale 2 (fun t => f t * g t)]
      rfl
    unfold Cal.variance; rw [h1, h2]; ring
  have hcs := (abs_le.mp (Cal.cross_error hf hg)).2
  have hvf : 0 ≤ Cal.variance f := var_nn hf
  have hvg : 0 ≤ Cal.variance g := var_nn hg
  have hsq : Cal.variance (fun s => f s + g s) ≤ (sd f + sd g) ^ 2 := by
    rw [hcov]
    have hsf2 : (sd f) ^ 2 = Cal.variance f := Real.sq_sqrt hvf
    have hsg2 : (sd g) ^ 2 = Cal.variance g := Real.sq_sqrt hvg
    nlinarith [Real.sqrt_nonneg (Cal.variance f), Real.sqrt_nonneg (Cal.variance g)]
  have hnn : 0 ≤ sd f + sd g := add_nonneg (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
  rw [sd, ← Real.sqrt_sq hnn]
  exact Real.sqrt_le_sqrt hsq

private lemma sd_scale_le (c : ℝ) (f : ℝ → ℝ) :
    sd (fun s => c * f s) ≤ |c| * sd f := by
  have hv : Cal.variance (fun s => c * f s) = c ^ 2 * Cal.variance f := by
    unfold Cal.variance
    have hsq : (fun s => (c * f s) ^ 2) = fun s => c ^ 2 * (f s) ^ 2 := by ext s; ring
    rw [hsq, avg_scale (c ^ 2) (fun s => (f s) ^ 2), avg_scale c f]; ring
  rw [sd, sd, hv, Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq_eq_abs]

private lemma small_finset_lin (T : Finset ℕ) (c : ℕ → ℝ) (f : ℕ → ℝ → ℝ)
    (hf : ∀ p ∈ T, Small (f p)) : Small (fun s => ∑ p ∈ T, c p * f p s) := by
  induction T using Finset.induction_on with
  | empty => simpa using small_const 0
  | insert b u hb ihu =>
    have h1 : (fun t => ∑ p ∈ insert b u, c p * f p t) =
        fun t => c b * f b t + ∑ p ∈ u, c p * f p t := by ext t; exact Finset.sum_insert hb
    rw [h1]
    exact ((small_const (c b)).mul (hf b (Finset.mem_insert_self b u))).add
      (ihu (fun p hp => hf p (Finset.mem_insert_of_mem hp)))

private lemma sd_finset_sum_le (T : Finset ℕ) (c : ℕ → ℝ) (f : ℕ → ℝ → ℝ)
    (hf : ∀ p ∈ T, Small (f p)) :
    sd (fun s => ∑ p ∈ T, c p * f p s) ≤ ∑ p ∈ T, |c p| * sd (f p) := by
  induction T using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty, sd, Cal.variance, avg, integral_zero, sq, mul_zero, sub_self,
      Real.sqrt_zero, le_refl]
  | insert a s ha ih =>
    have hfa : Small (f a) := hf a (Finset.mem_insert_self a s)
    have hfs : ∀ p ∈ s, Small (f p) := fun p hp => hf p (Finset.mem_insert_of_mem hp)
    have hsmall_s : Small (fun t => ∑ p ∈ s, c p * f p t) := small_finset_lin s c f hfs
    have h1 : (fun t => ∑ p ∈ insert a s, c p * f p t) =
        fun t => c a * f a t + ∑ p ∈ s, c p * f p t := by ext t; exact Finset.sum_insert ha
    rw [h1, Finset.sum_insert ha]
    exact (sd_add_le ((small_const (c a)).mul hfa) hsmall_s).trans
      (add_le_add (sd_scale_le (c a) (f a)) (ih hfs))

lemma sdPow7_ge {B : BandData} {a : ℝ → ℝ} (hB : B.Has a) (p : Fin 7) :
    sd (fun s => (a s - B.c0.toReal) ^ (p.val + 1)) ≤ (sdPow7 B p : ℝ) / S := by
  have hB_un := hB
  obtain ⟨⟨l, r, harc⟩, hR_bd, _, hraws⟩ := hB_un
  let x : ℝ → ℝ := fun s => a s - B.c0.toReal
  have hx : Small x := harc.small.sub (small_const B.c0.toReal)
  have hxp : Small (fun s => (x s) ^ (p.val + 1)) := hx.pow (p.val + 1)
  have hS : (0 : ℝ) < S := by unfold S; norm_num
  have h_rp : sd (fun s => (x s) ^ (p.val + 1)) ≤ (rPow7 B.R p : ℝ) / S := by
    have hbd : ∀ s ∈ Ioo (0 : ℝ) 1, |(x s) ^ (p.val + 1)| ≤ (rPow7 B.R p : ℝ) / S := fun s hs => by
      rw [abs_pow]
      exact (pow_le_pow_left₀ (abs_nonneg _) (hR_bd s hs) (p.val + 1)).trans (rPow7_ge B.R p)
    have havg : avg (fun s => ((x s) ^ (p.val + 1)) ^ 2) ≤ ((rPow7 B.R p : ℝ) / S) ^ 2 := by
      rw [← avg_const (((rPow7 B.R p : ℝ) / S) ^ 2)]
      apply integral_mono_ae (hxp.pow 2).int (small_const _).int
      filter_upwards [uniform_ae] with s hs
      rw [← sq_abs]
      exact pow_le_pow_left₀ (abs_nonneg _) (hbd s hs) 2
    have hvar : Cal.variance (fun s => (x s) ^ (p.val + 1)) ≤ ((rPow7 B.R p : ℝ) / S) ^ 2 := by
      unfold Cal.variance; linarith [sq_nonneg (avg (fun s => (x s) ^ (p.val + 1)))]
    rw [sd, ← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ (rPow7 B.R p : ℝ) / S)]
    exact Real.sqrt_le_sqrt hvar
  set v_hi := ((B.raws ⟨2 * p.val + 2, by omega⟩).sub ((B.raws ⟨p.val + 1, by omega⟩).sq)).hi
  set sp := if v_hi.neg then 0 else natSqrtUp (Nat.mul v_hi.mag S)
  have h_sp : sd (fun s => (x s) ^ (p.val + 1)) ≤ (sp : ℝ) / S := by
    have hpow2 : (fun s => ((x s) ^ (p.val + 1)) ^ 2) = fun s => (x s) ^ (2 * p.val + 2) := by
      ext s; rw [← pow_mul]; congr 1; omega
    have hvar_eq : Cal.variance (fun s => (x s) ^ (p.val + 1)) =
        avg (fun s => (x s) ^ (2 * p.val + 2)) - (avg (fun s => (x s) ^ (p.val + 1))) ^ 2 := by
      unfold Cal.variance; rw [hpow2]
    have hv_hi : Cal.variance (fun s => (x s) ^ (p.val + 1)) ≤ v_hi.toReal := by
      rw [hvar_eq]
      exact ((hraws ⟨2 * p.val + 2, by omega⟩).sub ((hraws ⟨p.val + 1, by omega⟩).sq)).2
    have hvar_le : Cal.variance (fun s => (x s) ^ (p.val + 1)) ≤ ((sp : ℝ) / S) ^ 2 := by
      dsimp only [sp]
      split_ifs with hneg
      · have hv_np : v_hi.toReal ≤ 0 := by
          unfold SN.toReal; simp only [hneg, ↓reduceIte]; linarith [show (0 : ℝ) ≤ (v_hi.mag : ℝ) / S by positivity]
        simp only [Nat.cast_zero, zero_div, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow]
        linarith
      · have hv_eq : v_hi.toReal = (v_hi.mag : ℝ) / S := by
          unfold SN.toReal; simp only [hneg, Bool.false_eq_true, ↓reduceIte]
        have hnat : v_hi.mag * S ≤ natSqrtUp (v_hi.mag * S) * natSqrtUp (v_hi.mag * S) :=
          le_natSqrtUp_sq (v_hi.mag * S)
        have hR : (v_hi.mag : ℝ) * S ≤ ((natSqrtUp (v_hi.mag * S) : ℕ) : ℝ) ^ 2 := by
          rw [sq]; exact_mod_cast hnat
        have hdiv : (v_hi.mag : ℝ) / S ≤ (((natSqrtUp (v_hi.mag * S) : ℕ) : ℝ) / S) ^ 2 := by
          rw [div_pow, div_le_div_iff₀ hS (sq_pos_of_pos hS)]
          nlinarith
        exact hv_hi.trans (hv_eq ▸ hdiv)
    rw [sd, ← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ (sp : ℝ) / S)]
    exact Real.sqrt_le_sqrt hvar_le
  unfold sdPow7
  change sd (fun s => (x s) ^ (p.val + 1)) ≤ ((min (rPow7 B.R p) sp : ℕ) : ℝ) / S
  rcases min_cases (rPow7 B.R p) sp with ⟨hmin, _⟩ | ⟨hmin, _⟩ <;> rw [hmin]
  · exact h_rp
  · exact h_sp

def varCovSd (C_ivs : Fin 8 → Iv) (rem : ℕ) (B : BandData) (s_up : ℕ) : SN :=
  let mid := fun (p : Fin 7) =>
    let I := C_ivs ⟨p.val + 1, by omega⟩
    (SN.add I.lo I.hi).divNatDn 2
  let hw := fun (p : Fin 7) =>
    let I := C_ivs ⟨p.val + 1, by omega⟩
    let m := mid p
    SN.max (SN.sub m I.lo) (SN.sub I.hi m)
  SN.add (SN.pos s_up) (SN.add (SN.pos rem) (sum7 fun p => SN.mulUp (hw p) (SN.pos (sdPow7 B p))))

def varCovUpper (C_ivs : Fin 8 → Iv) (rem : ℕ) (B : BandData) (s_up : ℕ) : Bool × SN :=
  let ok := SN.leB (varCovV C_ivs B) (SN.pos (nmulDn s_up s_up))
  let sd_hi := varCovSd C_ivs rem B s_up
  (ok, SN.mulUp sd_hi sd_hi)

theorem varCovUpper_sound {C_ivs : Fin 8 → Iv} {rem s_up : ℕ} {B : BandData} {a h : ℝ → ℝ}
    {C : ℕ → ℝ} (hB : B.Has a) (hh : Small h)
    (hC : ∀ p : Fin 8, (C_ivs p).Has (C p.val))
    (happrox : ∀ s ∈ Ioo (0 : ℝ) 1,
      |h s - ∑ p ∈ Finset.range 8, C p * (a s - B.c0.toReal) ^ p| ≤ (rem : ℝ) / S)
    (hok : (varCovUpper C_ivs rem B s_up).1 = true) :
    Cal.variance h ≤ (varCovUpper C_ivs rem B s_up).2.toReal := by
  have hB_un := hB
  obtain ⟨⟨l, r, harc⟩, hR_bd, _, hraws⟩ := hB_un
  have ha : Small a := harc.small
  let x : ℝ → ℝ := fun s => a s - B.c0.toReal
  have hx : Small x := ha.sub (small_const B.c0.toReal)
  have hxp_small : ∀ p : ℕ, Small (fun s => (x s) ^ p) := fun p => hx.pow p
  let mid : Fin 7 → SN := fun p => (SN.add (C_ivs ⟨p.val + 1, by omega⟩).lo (C_ivs ⟨p.val + 1, by omega⟩).hi).divNatDn 2
  let hw : Fin 7 → SN := fun p =>
    SN.max (SN.sub (mid p) (C_ivs ⟨p.val + 1, by omega⟩).lo) (SN.sub (C_ivs ⟨p.val + 1, by omega⟩).hi (mid p))
  let m_fn : ℕ → ℝ := fun p => if hp : 1 ≤ p ∧ p ≤ 7 then (mid ⟨p - 1, by omega⟩).toReal else 0
  let w_fn : ℕ → ℝ := fun p => if hp : 1 ≤ p ∧ p ≤ 7 then (hw ⟨p - 1, by omega⟩).toReal else 0
  have hCw : ∀ p ∈ Finset.Icc 1 7, |C p - m_fn p| ≤ w_fn p := by
    intro p hp
    rw [Finset.mem_Icc] at hp
    let pf : Fin 7 := ⟨p - 1, by omega⟩
    have hpf : (⟨pf.val + 1, by omega⟩ : Fin 8) = ⟨p, by omega⟩ := Fin.ext (by dsimp [pf]; omega)
    have hCp := hC ⟨p, by omega⟩
    have hlo : (C_ivs ⟨pf.val + 1, by omega⟩).lo.toReal ≤ C p := by rw [hpf]; exact hCp.1
    have hhi : C p ≤ (C_ivs ⟨pf.val + 1, by omega⟩).hi.toReal := by rw [hpf]; exact hCp.2
    simp only [m_fn, w_fn, hp, and_self, ↓reduceDIte, hw, SN.toReal_max, SN.toReal_sub]
    rw [abs_le]
    exact ⟨by linarith [le_max_left ((mid pf).toReal - (C_ivs ⟨pf.val + 1, by omega⟩).lo.toReal)
                         ((C_ivs ⟨pf.val + 1, by omega⟩).hi.toReal - (mid pf).toReal)],
           by linarith [le_max_right ((mid pf).toReal - (C_ivs ⟨pf.val + 1, by omega⟩).lo.toReal)
                         ((C_ivs ⟨pf.val + 1, by omega⟩).hi.toReal - (mid pf).toReal)]⟩
  -- V_main ≤ (s_up / S)^2:
  have hV_le : ∑ p ∈ Finset.Icc 1 7, ∑ q ∈ Finset.Icc 1 7,
      m_fn p * m_fn q * (avg (fun s => (x s) ^ (p + q)) - avg (fun s => (x s) ^ p) * avg (fun s => (x s) ^ q)) ≤
      ((s_up : ℝ) / S) ^ 2 := by
    have hbij : ∀ (g : ℕ → ℝ), ∑ p ∈ Finset.Icc 1 7, g p = ∑ p : Fin 7, g (p.val + 1) := fun g => by
      symm; refine Finset.sum_bij (fun p _ => p.val + 1) ?_ ?_ ?_ ?_
      · intro p _; dsimp only; rw [Finset.mem_Icc]; omega
      · intro p1 _ p2 _ h; dsimp only at h; exact Fin.ext (by omega)
      · intro k hk; rw [Finset.mem_Icc] at hk; exact ⟨⟨k - 1, by omega⟩, Finset.mem_univ _, by dsimp only; omega⟩
      · intro _ _; rfl
    rw [hbij]
    have hinner : ∀ p : Fin 7,
        (∑ q ∈ Finset.Icc 1 7, m_fn (p.val + 1) * m_fn q *
          (avg (fun s => (x s) ^ (p.val + 1 + q)) - avg (fun s => (x s) ^ (p.val + 1)) * avg (fun s => (x s) ^ q))) ≤
        (sum7 fun q => (((Iv.pt (mid p)).mul (Iv.pt (mid q))).mul
          ((B.raws ⟨p.val + q.val + 2, by omega⟩).sub
            ((B.raws ⟨p.val + 1, by omega⟩).mul (B.raws ⟨q.val + 1, by omega⟩)))).hi).toReal := by
      intro p; rw [hbij, toReal_sum7]
      refine Finset.sum_le_sum fun q _ => ?_
      have hp_mem : 1 ≤ p.val + 1 ∧ p.val + 1 ≤ 7 := by omega
      have hq_mem : 1 ≤ q.val + 1 ∧ q.val + 1 ≤ 7 := by omega
      simp only [m_fn, hp_mem, hq_mem, and_self, ↓reduceDIte, Nat.add_sub_cancel]
      have hpq : p.val + 1 + (q.val + 1) = p.val + q.val + 2 := by omega
      rw [hpq]
      have hcov : ((B.raws ⟨p.val + q.val + 2, by omega⟩).sub
          ((B.raws ⟨p.val + 1, by omega⟩).mul (B.raws ⟨q.val + 1, by omega⟩))).Has
          (avg (fun s => (x s) ^ (p.val + q.val + 2)) -
            avg (fun s => (x s) ^ (p.val + 1)) * avg (fun s => (x s) ^ (q.val + 1))) :=
        (hraws ⟨p.val + q.val + 2, by omega⟩).sub ((hraws ⟨p.val + 1, by omega⟩).mul (hraws ⟨q.val + 1, by omega⟩))
      exact ((Iv.Has.pt.mul Iv.Has.pt).mul hcov).2
    have hsum_le : (∑ p : Fin 7, ∑ q ∈ Finset.Icc 1 7,
        m_fn (p.val + 1) * m_fn q *
          (avg (fun s => (x s) ^ (p.val + 1 + q)) - avg (fun s => (x s) ^ (p.val + 1)) * avg (fun s => (x s) ^ q))) ≤
        (varCovV C_ivs B).toReal := by
      unfold varCovV; rw [toReal_sum7]; exact Finset.sum_le_sum fun p _ => hinner p
    have hok_le : (varCovV C_ivs B).toReal ≤ (SN.pos (nmulDn s_up s_up)).toReal :=
      (SN.leB_iff (varCovV C_ivs B) (SN.pos (nmulDn s_up s_up))).mp hok
    have hsq_le : (SN.pos (nmulDn s_up s_up)).toReal ≤ ((s_up : ℝ) / S) ^ 2 := by
      rw [SN.toReal_pos, sq]; exact nmulDn_le s_up s_up
    exact hsum_le.trans (hok_le.trans hsq_le)
  -- Split `h - C 0 = g_main + (g_delta + g_tail)` and apply Minkowski (`sd_add_le`):
  let g_main  : ℝ → ℝ := fun s => ∑ p ∈ Finset.Icc 1 7, m_fn p * (x s) ^ p
  let g_delta : ℝ → ℝ := fun s => ∑ p ∈ Finset.Icc 1 7, (C p - m_fn p) * (x s) ^ p
  let g_tail  : ℝ → ℝ := fun s => h s - ∑ p ∈ Finset.range 8, C p * (x s) ^ p
  have hsmall_lin : ∀ (c : ℕ → ℝ) (T : Finset ℕ), Small (fun s => ∑ p ∈ T, c p * (x s) ^ p) := fun c T => by
    induction T using Finset.induction_on with
    | empty => simpa using small_const 0
    | insert a s ha ih =>
      have h1 : (fun t => ∑ p ∈ insert a s, c p * (x t) ^ p) =
          fun t => c a * (x t) ^ a + ∑ p ∈ s, c p * (x t) ^ p := by ext t; exact Finset.sum_insert ha
      rw [h1]; exact ((small_const (c a)).mul (hxp_small a)).add ih
  have hg_main_sm : Small g_main := hsmall_lin m_fn (Finset.Icc 1 7)
  have hg_delta_sm : Small g_delta := hsmall_lin (fun p => C p - m_fn p) (Finset.Icc 1 7)
  have hg_tail_sm : Small g_tail := hh.sub (hsmall_lin C (Finset.range 8))
  have hsd_eq : sd h = sd (fun s => g_main s + (g_delta s + g_tail s)) := by
    have hsplit : ∀ s, ∑ p ∈ Finset.range 8, C p * (x s) ^ p =
        C 0 + ∑ p ∈ Finset.Icc 1 7, C p * (x s) ^ p := fun s => by
      rw [Finset.sum_range_succ', pow_zero, mul_one, add_comm]
      congr 1
    have heq : (fun s => g_main s + (g_delta s + g_tail s)) = fun s => h s - C 0 := by
      ext s; simp only [g_main, g_delta, g_tail, hsplit, sub_mul, Finset.sum_sub_distrib]; ring
    rw [heq]; unfold sd; congr 1
    have havg : avg (fun s => h s - C 0) = avg h - C 0 := by
      rw [avg_sub hh (small_const (C 0)), avg_const]
    have hsq : avg (fun s => (h s - C 0) ^ 2) = avg (fun s => (h s) ^ 2) - 2 * C 0 * avg h + (C 0) ^ 2 := by
      have h1 : (fun s => (h s - C 0) ^ 2) = fun s => (h s) ^ 2 - 2 * C 0 * h s + (C 0) ^ 2 := by ext s; ring
      rw [h1, avg_add ((hh.pow 2).sub ((small_const _).mul hh)) (small_const _),
          avg_sub (hh.pow 2) ((small_const _).mul hh), avg_scale (2 * C 0) h, avg_const]
    unfold Cal.variance; rw [hsq, havg]; ring
  have hsd_main : sd g_main ≤ (s_up : ℝ) / S := by
    have h0 := variance_poly_cov_bound (P := 7) (C := m_fn) (m := m_fn) (w := fun _ => 0)
      (R := (B.R : ℝ) / S) (rem := 0) (V_cap := ((s_up : ℝ) / S) ^ 2)
      hg_main_sm hx (by positivity) le_rfl hR_bd (fun _ _ => by simp)
      (fun s _ => by
        have hsp : ∑ p ∈ Finset.range 8, m_fn p * (x s) ^ p = g_main s := by
          rw [Finset.sum_range_succ']
          have hm0 : m_fn 0 = 0 := by simp [m_fn]
          rw [hm0, zero_mul, add_zero]
          refine Finset.sum_bij (fun k _ => k + 1) ?_ ?_ ?_ ?_
          · intro k hk; dsimp only; rw [Finset.mem_Icc]; rw [Finset.mem_range] at hk; omega
          · intro _ _ _ _ h; dsimp only at h; omega
          · intro k hk; rw [Finset.mem_Icc] at hk; exact ⟨k - 1, Finset.mem_range.mpr (by omega), by dsimp only; omega⟩
          · intro _ _; rfl
        rw [hsp, sub_self, abs_zero])
      (sq_nonneg _) hV_le
    simp only [zero_mul, Finset.sum_const_zero, add_zero,
      Real.sqrt_sq (by positivity : (0 : ℝ) ≤ (s_up : ℝ) / S)] at h0
    rw [sd, ← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ (s_up : ℝ) / S)]
    exact Real.sqrt_le_sqrt h0
  have hsd_tail : sd g_tail ≤ (rem : ℝ) / S := by
    have havg : avg (fun s => (g_tail s) ^ 2) ≤ ((rem : ℝ) / S) ^ 2 := by
      rw [← avg_const (((rem : ℝ) / S) ^ 2)]
      apply integral_mono_ae (hg_tail_sm.pow 2).int (small_const _).int
      filter_upwards [uniform_ae] with s hs
      rw [← sq_abs]
      exact pow_le_pow_left₀ (abs_nonneg _) (happrox s hs) 2
    have hvar : Cal.variance g_tail ≤ ((rem : ℝ) / S) ^ 2 := by
      unfold Cal.variance; linarith [sq_nonneg (avg g_tail)]
    rw [sd, ← Real.sqrt_sq (by positivity : (0 : ℝ) ≤ (rem : ℝ) / S)]
    exact Real.sqrt_le_sqrt hvar
  have hsd_delta : sd g_delta ≤ (sum7 fun p => SN.mulUp (hw p) (SN.pos (sdPow7 B p))).toReal := by
    have h1 := sd_finset_sum_le (Finset.Icc 1 7) (fun p => C p - m_fn p) (fun p s => (x s) ^ p)
      (fun p _ => hxp_small p)
    have hbij : ∑ p ∈ Finset.Icc 1 7, |C p - m_fn p| * sd (fun s => (x s) ^ p) =
        ∑ p : Fin 7, |C (p.val + 1) - m_fn (p.val + 1)| * sd (fun s => (x s) ^ (p.val + 1)) := by
      symm; refine Finset.sum_bij (fun p _ => p.val + 1) ?_ ?_ ?_ ?_
      · intro p _; dsimp only; rw [Finset.mem_Icc]; omega
      · intro p1 _ p2 _ h; dsimp only at h; exact Fin.ext (by omega)
      · intro k hk; rw [Finset.mem_Icc] at hk; exact ⟨⟨k - 1, by omega⟩, Finset.mem_univ _, by dsimp only; omega⟩
      · intro _ _; rfl
    rw [hbij] at h1
    refine h1.trans ?_
    rw [toReal_sum7]
    refine Finset.sum_le_sum fun p _ => ?_
    have hp_mem : 1 ≤ p.val + 1 ∧ p.val + 1 ≤ 7 := by omega
    have hCw_p : |C (p.val + 1) - m_fn (p.val + 1)| ≤ (hw p).toReal := by
      have := hCw (p.val + 1) (Finset.mem_Icc.mpr hp_mem)
      simpa only [w_fn, hp_mem, and_self, ↓reduceDIte, Nat.add_sub_cancel] using this
    have hhw_nn : 0 ≤ (hw p).toReal := (abs_nonneg _).trans hCw_p
    have hsd_p : sd (fun s => (x s) ^ (p.val + 1)) ≤ (sdPow7 B p : ℝ) / S := sdPow7_ge hB p
    exact (mul_le_mul hCw_p hsd_p (Real.sqrt_nonneg _) hhw_nn).trans
      (by simpa [SN.toReal_pos] using SN.le_mulUp (hw p) (SN.pos (sdPow7 B p)))
  have hsd_tot : sd h ≤ (varCovSd C_ivs rem B s_up).toReal := by
    have htr := (sd_add_le hg_main_sm (hg_delta_sm.add hg_tail_sm)).trans
      (add_le_add_left (sd_add_le hg_delta_sm hg_tail_sm) (sd g_main))
    rw [← hsd_eq] at htr
    unfold varCovSd; simp only [SN.toReal_add, SN.toReal_pos]
    linarith [htr, hsd_main, hsd_delta, hsd_tail]
  have hv_eq : Cal.variance h = (sd h) ^ 2 := (Real.sq_sqrt (var_nn hh)).symm
  rw [hv_eq]
  exact (pow_le_pow_left₀ (Real.sqrt_nonneg _) hsd_tot 2).trans (by
    rw [sq]; exact SN.le_mulUp (varCovSd C_ivs rem B s_up) (varCovSd C_ivs rem B s_up))

/-! ### Part 6: `invS2Pi`, Branch-Safe Sigmoid, and Fused A/B-Frame `y`-Shift Evaluators -/

/-- Exact `2^40` enclosure of `1 / √(2π) ≈ 0.39894228040143267794`. -/
def invS2Pi : Iv := ⟨SN.pos 438641676112, SN.pos 438641676113⟩

/-- Exact `2^40` enclosure of `2c = 0.4 = 2/5`. -/
def twoC : Iv := ⟨SN.pos 439804651110, SN.pos 439804651111⟩

/-- Exact `2^40` enclosure of `-2c = -0.4`. -/
def negTwoC : Iv := ⟨SN.negOf 439804651111, SN.negOf 439804651110⟩

/-- Exact `2^40` enclosure of `0.5 = 1/2` (exact at `2^40`!). -/
def halfSN : SN := SN.pos 549755813888
def negHalfSN : SN := SN.negOf 549755813888
def twoSN : SN := SN.pos 2199023255552
def negTwoSN : SN := SN.negOf 2199023255552

theorem invS2Pi_sound : invS2Pi.Has (1 / Real.sqrt (2 * Real.pi)) := by
  have hpi_lo : (3.141592653589793 : ℝ) < Real.pi := by
    have := Real.pi_gt_d20; linarith
  have hpi_hi : Real.pi < (3.141592653589794 : ℝ) := by
    have := Real.pi_lt_d20; linarith
  have h2pi_pos : 0 < 2 * Real.pi := by linarith
  have hsq_pos : 0 < Real.sqrt (2 * Real.pi) := Real.sqrt_pos.mpr h2pi_pos
  constructor
  · simp only [invS2Pi, SN.toReal_pos, S]
    rw [le_div_iff₀ hsq_pos]
    have h1 : ((438641676112 : ℝ) / 1099511627776) ^ 2 * (2 * Real.pi) ≤ 1 := by
      have hnum : ((438641676112 : ℝ) / 1099511627776) ^ 2 * (2 * 3.141592653589794) ≤ 1 := by norm_num
      have hsqnn : (0 : ℝ) ≤ ((438641676112 : ℝ) / 1099511627776) ^ 2 := by positivity
      nlinarith
    have h2 : ((438641676112 : ℝ) / 1099511627776 * Real.sqrt (2 * Real.pi)) ^ 2 ≤ 1 ^ 2 := by
      rw [mul_pow, Real.sq_sqrt h2pi_pos.le]; linarith
    nlinarith [hsq_pos]
  · simp only [invS2Pi, SN.toReal_pos, S]
    rw [div_le_iff₀ hsq_pos]
    have h1 : (1 : ℝ) ≤ ((438641676113 : ℝ) / 1099511627776) ^ 2 * (2 * Real.pi) := by
      have hnum : (1 : ℝ) ≤ ((438641676113 : ℝ) / 1099511627776) ^ 2 * (2 * 3.141592653589793) := by norm_num
      have hsqnn : (0 : ℝ) ≤ ((438641676113 : ℝ) / 1099511627776) ^ 2 := by positivity
      nlinarith
    have h2 : (1 : ℝ) ^ 2 ≤ ((438641676113 : ℝ) / 1099511627776 * Real.sqrt (2 * Real.pi)) ^ 2 := by
      rw [mul_pow, Real.sq_sqrt h2pi_pos.le]; linarith
    nlinarith [hsq_pos]

theorem twoC_sound : twoC.Has (0.4 : ℝ) := by
  constructor <;> norm_num [twoC, SN.toReal_pos, S]

theorem negTwoC_sound : negTwoC.Has (-0.4 : ℝ) := by
  constructor <;> norm_num [negTwoC, SN.toReal_negOf, S]

theorem halfSN_eq : halfSN.toReal = 0.5 := by norm_num [halfSN, SN.toReal_pos, S]
theorem negHalfSN_eq : negHalfSN.toReal = -0.5 := by norm_num [negHalfSN, SN.toReal_negOf, S]
theorem twoSN_eq : twoSN.toReal = 2 := by norm_num [twoSN, SN.toReal_pos, S]
theorem negTwoSN_eq : negTwoSN.toReal = -2 := by norm_num [negTwoSN, SN.toReal_negOf, S]

/-- Branch-safe `sigmoid(pref * exp(quad))` that NEVER evaluates `exp(+large)`!
Returns `(ok, w0, w1)`. -/
def sigmoidSafeVal (pref prefInv quad : Iv) : Bool × Iv × Iv :=
  if quad.hi.neg then
    -- quad ≤ 0: evaluate only exp(quad) (negative arg, zero overflow!)
    let e := quad.exp
    let R := pref.mul e
    let lo1 := if !R.lo.neg then SN.divPosDn R.lo (Nat.add S R.lo.mag) else SN.zero
    let hi1 := if !R.hi.neg then SN.divPosUp R.hi (Nat.add S R.hi.mag) else SN.one
    let w1 : Iv := ⟨lo1, SN.min SN.one hi1⟩
    let w0 : Iv := ⟨SN.sub SN.one w1.hi, SN.sub SN.one w1.lo⟩
    (true, w0, w1)
  else if !quad.lo.neg then
    -- quad ≥ 0: evaluate only exp(-quad) (negative arg, zero overflow!)
    let en := quad.neg.exp
    let Rinv := prefInv.mul en
    let lo2 := if !Rinv.hi.neg then SN.divPosDn SN.one (Nat.add S Rinv.hi.mag) else SN.zero
    let hi2 := if !Rinv.lo.neg then SN.divPosUp SN.one (Nat.add S Rinv.lo.mag) else SN.one
    let w1 : Iv := ⟨lo2, SN.min SN.one hi2⟩
    let w0 : Iv := ⟨SN.sub SN.one w1.hi, SN.sub SN.one w1.lo⟩
    (true, w0, w1)
  else
    -- 0 ∈ quad (tiny!): evaluate both exp(quad) and exp(-quad)
    let ok := expOkB quad.hi && expOkB quad.neg.hi
    let R := pref.mul quad.exp
    let Rinv := prefInv.mul quad.neg.exp
    let (w0, w1) := sigmoidVal R Rinv
    (ok, w0, w1)

def sigmoidSafeJet2 (pref prefInv quad d1 d2 : Iv) : Bool × Jet2 × Jet2 :=
  let (ok, w0_v, w1_v) := sigmoidSafeVal pref prefInv quad
  let p := w0_v.mul w1_v
  let w1_d1 := p.mul d1
  let w1_d2 := p.mul (d2.add ((w0_v.sub w1_v).mul d1.sq))
  (ok, ⟨w0_v, w1_d1.neg, w1_d2.neg⟩, ⟨w1_v, w1_d1, w1_d2⟩)

/-- Precomputed per-`u`-bin constants for `y`-shift `u`-cancellation (`y_A = yt + α*du`, `y_B = y_A + 0.4*u`). -/
structure UBinParams where
  u_m : SN
  du_iv : Iv        -- [-half_step, +half_step]
  u_iv : Iv         -- [u_m - half_step, u_m + half_step]
  one_p_u : Iv      -- 1 + u_iv
  inv1u : Iv        -- 1 / (1 + u_iv)
  inv_one_p_um : Iv -- 1 / (1 + u_m)
  q_corr : Iv       -- [min((1+r_lo)e^{-r_lo}, (1+r_hi)e^{-r_hi}), 1]
  alpha : SN
  alpha_p_2c : Iv   -- alpha + 0.4
  twoC_um : Iv      -- 0.4 * u_m
  c_q2_du2 : Iv     -- 0.5 * (alpha^2 - (alpha + 0.4)^2) * du_iv^2
  u_m_div_M : Iv    -- (1 + u_m) * q_corr / M
  M_div_u_m : Iv    -- M / ((1 + u_m) * q_corr)
  M : Iv
  deriving Repr, DecidableEq

/-- Output of scalar-only midpoint evaluation (`fusedEvalVal`). -/
structure MidOut where
  ok : Bool
  neg_drB : Iv
  avg_GB : Iv
  avg_dGA : Iv
  avg_dGB : Iv
  CA0 : Iv
  CA1 : Iv
  CA2 : Iv
  CA3 : Iv
  CA4 : Iv
  CB0 : Iv
  CB1 : Iv
  CB2 : Iv
  CB3 : Iv
  CB4 : Iv

/-- Output of `Jet2` box evaluation (`fusedEvalBox`):
`Jet2` for 4 scalars + `CA[0..4], CB[0..4]`, factored 0th-order for `CA[5..7], CB[5..7]` + `remA, remB`. -/
structure BoxOut where
  ok : Bool
  neg_drB_d2 : Iv
  avg_GB_d2 : Iv
  avg_dGA_d2 : Iv
  avg_dGB_d2 : Iv
  CA_d2 : Fin 5 → Iv
  CA_hi5 : Iv
  CA_hi6 : Iv
  CA_hi7 : Iv
  remA : ℕ
  CB_d2 : Fin 5 → Iv
  CB_hi5 : Iv
  CB_hi6 : Iv
  CB_hi7 : Iv
  remB : ℕ

/-- FUSED A/B-frame SCALAR-ONLY evaluation at midpoint `yt = Iv.pt ym`! -/
def fusedEvalVal (BA BB : BandData) (P : UBinParams) (yt : Iv) : MidOut :=
  let yA := yt.add ((Iv.pt P.alpha).mul P.du_iv)
  let yB := (yt.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)
  let dA0 := yt.sub (Iv.pt BA.c0)
  let dB0 := (yt.add P.twoC_um).sub (Iv.pt BB.c0)
  let c_lin := ((dA0.mul (Iv.pt P.alpha)).sub (dB0.mul P.alpha_p_2c)).add P.inv_one_p_um
  let quadA := (((Iv.pt halfSN).mul (dA0.sq.sub dB0.sq)).add (c_lin.mul P.du_iv)).add P.c_q2_du2

  let ycA := yA.sub (Iv.pt BA.c0)
  let ycB := yB.sub (Iv.pt BB.c0)
  let (ZA, soloA, varA) := soloVal BA yA
  let (ZB, soloB, varB) := soloVal BB yB
  let ok0 := Nat.blt 0 (expNegDn (nmulUp ycA.maxAbs BA.R)) &&
             Nat.blt 0 (expNegDn (nmulUp ycB.maxAbs BB.R)) &&
             posOkB ZA && posOkB ZB

  let eA_arg := (Iv.pt negHalfSN).mul ycA.sq
  let eB_arg := (Iv.pt negHalfSN).mul ycB.sq
  let denA := (eA_arg.exp.mul invS2Pi).mul ZA
  let denB := (eB_arg.exp.mul invS2Pi).mul ZB

  let pref := P.u_m_div_M.mul (ZB.divPos ZA)
  let prefInv := P.M_div_u_m.mul (ZA.divPos ZB)
  let (ok_sig, wA, wB) := sigmoidSafeVal pref prefInv quadA

  -- Tight intersection: M * wB * denA = (1 + u) * wA * denB!
  let MwB1 := (P.M.mul wB).mul denA
  let MwB2 := (P.one_p_u.mul wA).mul denB
  let MwB_denA := MwB1.inter MwB2
  let wA_denB := MwB_denA.mul P.inv1u

  let gap := (soloB.sub (twoC.mul P.u_iv)).sub soloA
  let hA := wB.mul gap
  let hB := wA.neg.mul gap

  let one_m_vB := Iv.one.sub varB
  let one_m_vA := Iv.one.sub varA
  let yB_m_sB := yB.sub soloB
  let yA_m_sA := yA.sub soloA

  -- Exact signs: dhA_fac = -2c*(1 - varB) + wA*gap*(inv1u - 2c*(yB - soloB))
  let dhA_fac := (negTwoC.mul one_m_vB).add ((wA.mul gap).mul (P.inv1u.sub (twoC.mul yB_m_sB)))
  let dhB_fac := (twoC.mul one_m_vA).add ((wB.mul gap).mul (P.inv1u.sub (twoC.mul yA_m_sA)))

  let M_dhA_denA := MwB_denA.mul dhA_fac
  let dhB_denB := wA_denB.mul dhB_fac

  let ig_neg_drB := ((Iv.pt negTwoSN).mul hB).mul dhB_denB
  let ig_avg_GB := ((Iv.pt halfSN).mul (wA_denB.neg.mul gap)).mul
    ((hB.mul yB_m_sB).sub ((Iv.pt twoSN).mul one_m_vB))
  let ig_avg_dGA := M_dhA_denA.mul ((hA.mul yA_m_sA).sub one_m_vA)
  let ig_avg_dGB := dhB_denB.mul ((hB.mul yB_m_sB).sub one_m_vB)

  -- CA[0..4] at midpoint:
  let baseA := M_dhA_denA.divPos ZA
  let A0 := (hA.add soloA).sub (Iv.pt BA.c0)
  let b0A := (A0.mul ycA).sub Iv.one
  let b1A := (A0.add ycA).neg
  let ycA2 := ycA.sq; let ycA3 := ycA2.mul ycA; let ycA4 := ycA2.sq
  let CA0 := baseA.mul b0A
  let CA1 := baseA.mul (b1A.add (b0A.mul ycA))
  let CA2 := baseA.mul ((Iv.one.add (b1A.mul ycA)).add ((b0A.mul ycA2).divNat 2))
  let CA3 := baseA.mul ((ycA.add ((b1A.mul ycA2).divNat 2)).add ((b0A.mul ycA3).divNat 6))
  let CA4 := baseA.mul (((ycA2.divNat 2).add ((b1A.mul ycA3).divNat 6)).add ((b0A.mul ycA4).divNat 24))

  -- CB[0..4] at midpoint:
  let baseB := dhB_denB.divPos ZB
  let B0 := (hB.add soloB).sub (Iv.pt BB.c0)
  let b0B := (B0.mul ycB).sub Iv.one
  let b1B := (B0.add ycB).neg
  let ycB2 := ycB.sq; let ycB3 := ycB2.mul ycB; let ycB4 := ycB2.sq
  let CB0 := baseB.mul b0B
  let CB1 := baseB.mul (b1B.add (b0B.mul ycB))
  let CB2 := baseB.mul ((Iv.one.add (b1B.mul ycB)).add ((b0B.mul ycB2).divNat 2))
  let CB3 := baseB.mul ((ycB.add ((b1B.mul ycB2).divNat 2)).add ((b0B.mul ycB3).divNat 6))
  let CB4 := baseB.mul (((ycB2.divNat 2).add ((b1B.mul ycB3).divNat 6)).add ((b0B.mul ycB4).divNat 24))

  ⟨ok0 && ok_sig, ig_neg_drB, ig_avg_GB, ig_avg_dGA, ig_avg_dGB,
   CA0, CA1, CA2, CA3, CA4, CB0, CB1, CB2, CB3, CB4⟩

/-- FUSED A/B-frame `Jet2` box evaluation on `yt = [y0, y1]`! -/
def fusedEvalBox (BA BB : BandData) (P : UBinParams) (yt : Iv) : BoxOut :=
  let yA_v := yt.add ((Iv.pt P.alpha).mul P.du_iv)
  let yB_v := (yt.add P.twoC_um).add (P.alpha_p_2c.mul P.du_iv)
  let yA_j := Jet2.var yA_v
  let yB_j := Jet2.var yB_v
  let dA0 := yt.sub (Iv.pt BA.c0)
  let dB0 := (yt.add P.twoC_um).sub (Iv.pt BB.c0)
  let c_lin := ((dA0.mul (Iv.pt P.alpha)).sub (dB0.mul P.alpha_p_2c)).add P.inv_one_p_um
  let quadA := (((Iv.pt halfSN).mul (dA0.sq.sub dB0.sq)).add (c_lin.mul P.du_iv)).add P.c_q2_du2

  let ycA_v := yA_v.sub (Iv.pt BA.c0)
  let ycB_v := yB_v.sub (Iv.pt BB.c0)
  let (ZA, soloA, varA) := soloJet2 BA yA_v
  let (ZB, soloB, varB) := soloJet2 BB yB_v
  let ok0 := Nat.blt 0 (expNegDn (nmulUp ycA_v.maxAbs BA.R)) &&
             Nat.blt 0 (expNegDn (nmulUp ycB_v.maxAbs BB.R)) &&
             posOkB ZA.v && posOkB ZB.v &&
             posOkB ZA.v.sq && posOkB ZB.v.sq

  let ycA_j := yA_j.sub (Jet2.const (Iv.pt BA.c0))
  let ycB_j := yB_j.sub (Jet2.const (Iv.pt BB.c0))
  let denA := ((Jet2.const (Iv.pt negHalfSN)).mul ycA_j.sq).exp.mul ((Jet2.const invS2Pi).mul ZA)
  let denB := ((Jet2.const (Iv.pt negHalfSN)).mul ycB_j.sq).exp.mul ((Jet2.const invS2Pi).mul ZB)

  let pref := P.u_m_div_M.mul (ZB.v.divPos ZA.v)
  let prefInv := P.M_div_u_m.mul (ZA.v.divPos ZB.v)
  let gap := (soloB.sub (Jet2.const (twoC.mul P.u_iv))).sub soloA
  let (ok_sig, wA, wB) := sigmoidSafeJet2 pref prefInv quadA gap.v (varB.v.sub varA.v)

  let MwB1 := ((Jet2.const P.M).mul wB).mul denA
  let MwB2 := ((Jet2.const P.one_p_u).mul wA).mul denB
  let MwB_denA := MwB1.inter MwB2
  let wA_denB := MwB_denA.mul (Jet2.const P.inv1u)

  let hA := wB.mul gap
  let hB := wA.neg.mul gap

  let oneJ := Jet2.const Iv.one
  let one_m_vB := oneJ.sub varB
  let one_m_vA := oneJ.sub varA
  let yB_m_sB := yB_j.sub soloB
  let yA_m_sA := yA_j.sub soloA
  let twoCJ := Jet2.const twoC
  let inv1uJ := Jet2.const P.inv1u

  let dhA_fac := ((Jet2.const negTwoC).mul one_m_vB).add
    ((wA.mul gap).mul (inv1uJ.sub (twoCJ.mul yB_m_sB)))
  let dhB_fac := (twoCJ.mul one_m_vA).add
    ((wB.mul gap).mul (inv1uJ.sub (twoCJ.mul yA_m_sA)))

  let M_dhA_denA := MwB_denA.mul dhA_fac
  let dhB_denB := wA_denB.mul dhB_fac

  let ig_neg_drB := ((Jet2.const (Iv.pt negTwoSN)).mul hB).mul dhB_denB
  let ig_avg_GB := ((Jet2.const (Iv.pt halfSN)).mul (wA_denB.neg.mul gap)).mul
    ((hB.mul yB_m_sB).sub ((Jet2.const (Iv.pt twoSN)).mul one_m_vB))
  let ig_avg_dGA := M_dhA_denA.mul ((hA.mul yA_m_sA).sub one_m_vA)
  let ig_avg_dGB := dhB_denB.mul ((hB.mul yB_m_sB).sub one_m_vB)

  -- CA[0..4] as Jet2 (for d2), CA[5..7] factored 0th-order + remA:
  let divNatJ := fun (J : Jet2) (k : ℕ) =>
    Jet2.mk (J.v.divNat k) (J.d1.divNat k) (J.d2.divNat k)
  let baseA := M_dhA_denA.divPos ZA
  let A0 := (hA.add soloA).sub (Jet2.const (Iv.pt BA.c0))
  let b0A := (A0.mul ycA_j).sub oneJ
  let b1A := (A0.add ycA_j).neg
  let ycA2 := ycA_j.sq; let ycA3 := ycA2.mul ycA_j; let ycA4 := ycA2.sq
  let CA0 := baseA.mul b0A
  let CA1 := baseA.mul (b1A.add (b0A.mul ycA_j))
  let CA2 := baseA.mul ((oneJ.add (b1A.mul ycA_j)).add (divNatJ (b0A.mul ycA2) 2))
  let CA3 := baseA.mul ((ycA_j.add (divNatJ (b1A.mul ycA2) 2)).add (divNatJ (b0A.mul ycA3) 6))
  let CA4 := baseA.mul (((divNatJ ycA2 2).add (divNatJ (b1A.mul ycA3) 6)).add (divNatJ (b0A.mul ycA4) 24))
  let ycA3v := ycA3.v; let ycA4v := ycA4.v; let ycA5v := ycA4v.mul ycA_v
  let CA_hi5 := baseA.v.mul (((ycA3v.divNat 6).add ((b1A.v.mul ycA4v).divNat 24)).add ((b0A.v.mul ycA5v).divNat 120))
  let CA_hi6 := baseA.v.mul ((ycA4v.divNat 24).add ((b1A.v.mul ycA5v).divNat 120))
  let CA_hi7 := baseA.v.mul (ycA5v.divNat 120)
  -- remA_v = |baseA| * |brA| * (|ycA|^6 / 720) * exp(|ycA|*RA) * RA^6
  let xA_iv := Iv.symm BA.R
  let brA_max := (((A0.v.sub xA_iv).mul (ycA_v.sub xA_iv)).sub Iv.one).maxAbs
  let YA := ycA_v.maxAbs
  let YAR := nmulUp YA BA.R
  let ok_rA := Nat.blt 0 (expNegDn YAR)
  let eYAR := (Iv.expUpSN (SN.pos YAR)).mag
  let YA2 := nmulUp YA YA; let YA6 := nmulUp (nmulUp YA2 YA2) YA2
  let RA2 := nmulUp BA.R BA.R; let RA6 := nmulUp (nmulUp RA2 RA2) RA2
  let remA := nmulUp (nmulUp baseA.v.maxAbs brA_max)
    (nmulUp (ndivUp (nmulUp YA6 RA6) 720) eYAR)

  -- CB[0..4] as Jet2 (for d2), CB[5..7] factored 0th-order + remB:
  let baseB := dhB_denB.divPos ZB
  let B0 := (hB.add soloB).sub (Jet2.const (Iv.pt BB.c0))
  let b0B := (B0.mul ycB_j).sub oneJ
  let b1B := (B0.add ycB_j).neg
  let ycB2 := ycB_j.sq; let ycB3 := ycB2.mul ycB_j; let ycB4 := ycB2.sq
  let CB0 := baseB.mul b0B
  let CB1 := baseB.mul (b1B.add (b0B.mul ycB_j))
  let CB2 := baseB.mul ((oneJ.add (b1B.mul ycB_j)).add (divNatJ (b0B.mul ycB2) 2))
  let CB3 := baseB.mul ((ycB_j.add (divNatJ (b1B.mul ycB2) 2)).add (divNatJ (b0B.mul ycB3) 6))
  let CB4 := baseB.mul (((divNatJ ycB2 2).add (divNatJ (b1B.mul ycB3) 6)).add (divNatJ (b0B.mul ycB4) 24))
  let ycB3v := ycB3.v; let ycB4v := ycB4.v; let ycB5v := ycB4v.mul ycB_v
  let CB_hi5 := baseB.v.mul (((ycB3v.divNat 6).add ((b1B.v.mul ycB4v).divNat 24)).add ((b0B.v.mul ycB5v).divNat 120))
  let CB_hi6 := baseB.v.mul ((ycB4v.divNat 24).add ((b1B.v.mul ycB5v).divNat 120))
  let CB_hi7 := baseB.v.mul (ycB5v.divNat 120)
  let xB_iv := Iv.symm BB.R
  let brB_max := (((B0.v.sub xB_iv).mul (ycB_v.sub xB_iv)).sub Iv.one).maxAbs
  let YB := ycB_v.maxAbs
  let YBR := nmulUp YB BB.R
  let ok_rB := Nat.blt 0 (expNegDn YBR)
  let eYBR := (Iv.expUpSN (SN.pos YBR)).mag
  let YB2 := nmulUp YB YB; let YB6 := nmulUp (nmulUp YB2 YB2) YB2
  let RB2 := nmulUp BB.R BB.R; let RB6 := nmulUp (nmulUp RB2 RB2) RB2
  let remB := nmulUp (nmulUp baseB.v.maxAbs brB_max)
    (nmulUp (ndivUp (nmulUp YB6 RB6) 720) eYBR)

  let CA_d2 : Fin 5 → Iv := fun i =>
    match i.val with | 0 => CA0.d2 | 1 => CA1.d2 | 2 => CA2.d2 | 3 => CA3.d2 | _ => CA4.d2
  let CB_d2 : Fin 5 → Iv := fun i =>
    match i.val with | 0 => CB0.d2 | 1 => CB1.d2 | 2 => CB2.d2 | 3 => CB3.d2 | _ => CB4.d2

  ⟨ok0 && ok_sig && ok_rA && ok_rB,
   ig_neg_drB.d2, ig_avg_GB.d2, ig_avg_dGA.d2, ig_avg_dGB.d2,
   CA_d2, CA_hi5, CA_hi6, CA_hi7, remA,
   CB_d2, CB_hi5, CB_hi6, CB_hi7, remB⟩

end Witsenhausen.Anchor.Discharge.CalLinksKernel
