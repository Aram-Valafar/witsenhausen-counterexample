import AnchorTripleTests
import Discharge.Exp
import Discharge.Phi
import Discharge.Triples

/-! Core fixed-point engine, degree-6 Taylor model (`TM6`), and soundness lemmas
for `CalibrationCells.triples.total`.

All kernel computations use pure `Nat` and `SN := Bool × ℕ` at scale
`S = 2^44 = 17592186044416` with zero `Int` operations, big constants on the
left of `Nat.mul`, and `bindN` only on recursive loop accumulators. -/

open MeasureTheory ProbabilityTheory Function Filter Set
open scoped ENNReal NNReal Topology

namespace Witsenhausen.Anchor.Discharge.TriplesCert

open Witsenhausen.Anchor Witsenhausen.Anchor.Triple Witsenhausen.Anchor.Cal
open Witsenhausen.Anchor.Shape

/-! ### Part 1: Pure-`Nat` / `SN` Fixed-Point Arithmetic at Scale `S = 2^44` -/

def S : ℕ := 17592186044416
def S1 : ℕ := 17592186044415
def S32 : ℕ := 562949953421312
def R32 : ℕ := 549755813888 -- S / 32 = 2^39

theorem S_eq : S = 2 ^ 44 := by decide
theorem S_pos : (0 : ℝ) < (S : ℝ) := by unfold S; norm_num
theorem S1_eq : S1 + 1 = S := by decide
theorem S32_eq : S32 = 32 * S := by decide
theorem R32_eq : 32 * R32 = S := by decide

/-- Strict forcing helper for recursive `Nat` loop accumulators ONLY. -/
def bindN {α : Type} (n : ℕ) (f : ℕ → α) : α :=
  match n with
  | 0 => f 0
  | k + 1 => f (k + 1)

theorem bindN_eq {α : Type} (n : ℕ) (f : ℕ → α) : bindN n f = f n := by
  cases n <;> rfl

theorem nat_div_le_real (a d : ℕ) (hd : 0 < d) :
    ((Nat.div a d : ℕ) : ℝ) ≤ (a : ℝ) / (d : ℝ) := by
  rw [le_div_iff₀ (Nat.cast_pos.mpr hd)]
  exact_mod_cast Nat.div_mul_le_self a d

theorem real_le_nat_div_up (a d : ℕ) (hd : 0 < d) :
    (a : ℝ) / (d : ℝ) ≤ ((Nat.div (Nat.add (Nat.sub d 1) a) d : ℕ) : ℝ) := by
  rw [div_le_iff₀ (Nat.cast_pos.mpr hd)]
  have h1 : a ≤ (d - 1 + a) / d * d := by
    have hmod := Nat.div_add_mod (d - 1 + a) d
    have hlt := Nat.mod_lt (d - 1 + a) hd
    have hmul : d * ((d - 1 + a) / d) = (d - 1 + a) / d * d := Nat.mul_comm _ _
    omega
  exact_mod_cast h1

def nmulDn (a b : ℕ) : ℕ := Nat.div (Nat.mul a b) S
def nmulUp (a b : ℕ) : ℕ := Nat.div (Nat.add S1 (Nat.mul a b)) S
def ndivDn (a d : ℕ) : ℕ := Nat.div a d
def ndivUp (a d : ℕ) : ℕ := Nat.div (Nat.add (Nat.sub d 1) a) d
def nsdivDn (a b : ℕ) : ℕ := Nat.div (Nat.mul S a) b
def nsdivUp (a b : ℕ) : ℕ := Nat.div (Nat.add (Nat.sub b 1) (Nat.mul S a)) b

theorem nmulDn_le (a b : ℕ) :
    ((nmulDn a b : ℕ) : ℝ) / S ≤ ((a : ℝ) / S) * ((b : ℝ) / S) := by
  have h := nat_div_le_real (Nat.mul a b) S (by decide)
  have h1 := div_le_div_of_nonneg_right h S_pos.le
  refine h1.trans_eq ?_
  simp only [Nat.mul_eq, Nat.cast_mul]; ring

theorem le_nmulUp (a b : ℕ) :
    ((a : ℝ) / S) * ((b : ℝ) / S) ≤ ((nmulUp a b : ℕ) : ℝ) / S := by
  have h := real_le_nat_div_up (Nat.mul a b) S (by decide)
  have h1 := div_le_div_of_nonneg_right h S_pos.le
  have hS1 : Nat.sub S 1 = S1 := by decide
  rw [hS1] at h1
  refine le_trans (le_of_eq ?_) h1
  simp only [Nat.mul_eq, Nat.cast_mul]; ring

theorem ndivDn_le (a : ℕ) {d : ℕ} (hd : 0 < d) :
    ((ndivDn a d : ℕ) : ℝ) / S ≤ ((a : ℝ) / S) / (d : ℝ) := by
  have h := nat_div_le_real a d hd
  have h1 := div_le_div_of_nonneg_right h S_pos.le
  simpa [ndivDn, div_div, mul_comm] using h1

theorem le_ndivUp (a : ℕ) {d : ℕ} (hd : 0 < d) :
    ((a : ℝ) / S) / (d : ℝ) ≤ ((ndivUp a d : ℕ) : ℝ) / S := by
  have h := real_le_nat_div_up a d hd
  have h1 := div_le_div_of_nonneg_right h S_pos.le
  simpa [ndivUp, div_div, mul_comm] using h1

theorem nsdivDn_le (a : ℕ) {b : ℕ} (hb : 0 < b) :
    ((nsdivDn a b : ℕ) : ℝ) / S ≤ ((a : ℝ) / S) / ((b : ℝ) / S) := by
  have h := nat_div_le_real (Nat.mul S a) b hb
  have h1 := div_le_div_of_nonneg_right h S_pos.le
  refine h1.trans_eq ?_
  have hS := S_pos.ne'
  simp only [Nat.mul_eq, Nat.cast_mul]; field_simp

theorem le_nsdivUp (a : ℕ) {b : ℕ} (hb : 0 < b) :
    ((a : ℝ) / S) / ((b : ℝ) / S) ≤ ((nsdivUp a b : ℕ) : ℝ) / S := by
  have h := real_le_nat_div_up (Nat.mul S a) b hb
  have h1 := div_le_div_of_nonneg_right h S_pos.le
  refine le_trans ?_ h1
  have hS := S_pos.ne'
  simp only [Nat.mul_eq, Nat.cast_mul]; field_simp; rfl

/-- Signed fixed-point number at scale `S = 2^44`. -/
structure SN where
  neg : Bool
  mag : ℕ
  deriving DecidableEq, Repr

namespace SN

def zero : SN := ⟨false, 0⟩
def one : SN := ⟨false, S⟩
def pos (n : ℕ) : SN := ⟨false, n⟩
def negOf (n : ℕ) : SN := ⟨true, n⟩

noncomputable def toReal (a : SN) : ℝ :=
  if a.neg then -((a.mag : ℝ) / (S : ℝ)) else (a.mag : ℝ) / (S : ℝ)

@[simp] theorem toReal_zero : zero.toReal = 0 := by simp [zero, toReal]
@[simp] theorem toReal_one : one.toReal = 1 := by simp [one, toReal, div_self S_pos.ne']
theorem toReal_pos (n : ℕ) : (pos n).toReal = (n : ℝ) / S := rfl
theorem toReal_negOf (n : ℕ) : (negOf n).toReal = -((n : ℝ) / S) := rfl

theorem abs_toReal (a : SN) : |a.toReal| = (a.mag : ℝ) / S := by
  rcases a with ⟨_ | _, m⟩ <;> simp [toReal, abs_of_nonneg (div_nonneg (Nat.cast_nonneg _) S_pos.le)]

def opp (a : SN) : SN := ⟨!a.neg, a.mag⟩

theorem toReal_opp (a : SN) : (opp a).toReal = -a.toReal := by
  rcases a with ⟨_ | _, m⟩ <;> simp [opp, toReal]

def add (a b : SN) : SN :=
  if a.neg == b.neg then ⟨a.neg, Nat.add a.mag b.mag⟩
  else if Nat.ble b.mag a.mag then ⟨a.neg, Nat.sub a.mag b.mag⟩
  else ⟨b.neg, Nat.sub b.mag a.mag⟩

def sub (a b : SN) : SN := add a (opp b)

theorem toReal_add (a b : SN) : (add a b).toReal = a.toReal + b.toReal := by
  rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩
  · simp only [add, toReal, beq_self_eq_true, Bool.false_eq_true, if_true, if_false, Nat.add_eq]
    push_cast; ring
  · unfold add
    simp only [show (false == true) = false from rfl, Bool.false_eq_true, if_false]
    by_cases h : Nat.ble bm am = true
    · simp only [h, if_true, toReal, Bool.false_eq_true, if_false, Nat.sub_eq]
      rw [Nat.cast_sub (Nat.le_of_ble_eq_true h)]; ring
    · simp only [h, if_false, toReal, Bool.false_eq_true, if_true, Nat.sub_eq]
      have hle : am ≤ bm := le_of_lt (Nat.lt_of_not_ge (fun hc => h (Nat.ble_eq_true_of_le hc)))
      rw [Nat.cast_sub hle]; ring
  · unfold add
    simp only [show (true == false) = false from rfl, Bool.false_eq_true, if_false]
    by_cases h : Nat.ble bm am = true
    · simp only [h, if_true, toReal, Bool.false_eq_true, if_false, Nat.sub_eq]
      rw [Nat.cast_sub (Nat.le_of_ble_eq_true h)]; ring
    · simp only [h, if_false, toReal, Bool.false_eq_true, if_true, Nat.sub_eq]
      have hle : am ≤ bm := le_of_lt (Nat.lt_of_not_ge (fun hc => h (Nat.ble_eq_true_of_le hc)))
      rw [Nat.cast_sub hle]; ring
  · simp only [add, toReal, beq_self_eq_true, if_true, Nat.add_eq]
    push_cast; ring

theorem toReal_sub (a b : SN) : (sub a b).toReal = a.toReal - b.toReal := by
  rw [sub, toReal_add, toReal_opp, sub_eq_add_neg]

def le (a b : SN) : Bool :=
  match a.neg, b.neg with
  | true, false => true
  | false, true => Nat.beq a.mag 0 && Nat.beq b.mag 0
  | false, false => Nat.ble a.mag b.mag
  | true, true => Nat.ble b.mag a.mag

theorem le_sound {a b : SN} (h : le a b = true) : a.toReal ≤ b.toReal := by
  rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩ <;> simp only [le, toReal] at h ⊢
  · simp only [Bool.false_eq_true, if_false]
    exact div_le_div_of_nonneg_right (Nat.cast_le.mpr (Nat.le_of_ble_eq_true h)) S_pos.le
  · simp only [Bool.and_eq_true, Nat.beq_eq] at h
    simp [h.1, h.2]
  · simp only [Bool.false_eq_true, if_true, if_false]
    have ha : (0 : ℝ) ≤ (am : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
    have hb : (0 : ℝ) ≤ (bm : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
    linarith
  · simp only [if_true, neg_le_neg_iff]
    exact div_le_div_of_nonneg_right (Nat.cast_le.mpr (Nat.le_of_ble_eq_true h)) S_pos.le

def smin (a b : SN) : SN := if le a b then a else b
def smax (a b : SN) : SN := if le a b then b else a

theorem smin_le_left (a b : SN) : (smin a b).toReal ≤ a.toReal := by
  unfold smin; split_ifs with h
  · exact le_rfl
  · rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩ <;> simp only [le, toReal] at h ⊢
    · simp only [Bool.false_eq_true, if_false]
      have : bm ≤ am := le_of_lt (Nat.lt_of_not_ge (fun hc => h (Nat.ble_eq_true_of_le hc)))
      exact div_le_div_of_nonneg_right (Nat.cast_le.mpr this) S_pos.le
    · simp only [Bool.false_eq_true, if_true, if_false]
      have ha : (0 : ℝ) ≤ (am : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
      have hb : (0 : ℝ) ≤ (bm : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
      linarith
    · simp at h
    · simp only [if_true, neg_le_neg_iff]
      have : am ≤ bm := le_of_lt (Nat.lt_of_not_ge (fun hc => h (Nat.ble_eq_true_of_le hc)))
      exact div_le_div_of_nonneg_right (Nat.cast_le.mpr this) S_pos.le

theorem smin_le_right (a b : SN) : (smin a b).toReal ≤ b.toReal := by
  unfold smin; split_ifs with h
  · exact le_sound h
  · exact le_rfl

theorem left_le_smax (a b : SN) : a.toReal ≤ (smax a b).toReal := by
  unfold smax; split_ifs with h
  · exact le_sound h
  · exact le_rfl

theorem right_le_smax (a b : SN) : b.toReal ≤ (smax a b).toReal := by
  unfold smax; split_ifs with h
  · exact le_rfl
  · have := smin_le_left a b
    unfold smin at this; simp only [h] at this
    exact this

def mulTrunc (a b : SN) : SN := ⟨a.neg != b.neg, nmulDn a.mag b.mag⟩

theorem abs_mulTrunc_sub (a b : SN) :
    |a.toReal * b.toReal - (mulTrunc a b).toReal| ≤ 1 / (S : ℝ) := by
  have hlo := nmulDn_le a.mag b.mag
  have hhi : ((a.mag : ℝ) / S) * ((b.mag : ℝ) / S) ≤ ((nmulDn a.mag b.mag : ℕ) : ℝ) / S + 1 / S := by
    have h1 : a.mag * b.mag < (a.mag * b.mag / S + 1) * S := by
      have hm := Nat.div_add_mod (a.mag * b.mag) S
      have hlt := Nat.mod_lt (a.mag * b.mag) (by decide : 0 < S)
      nlinarith
    have hS : (0 : ℝ) < S := S_pos
    have h3 : ((a.mag : ℝ) * b.mag) / ((S : ℝ) * S) ≤ ((nmulDn a.mag b.mag : ℕ) : ℝ) / S + 1 / S := by
      rw [div_le_iff₀ (mul_pos hS hS)]
      have hdiv_eq : nmulDn a.mag b.mag = a.mag * b.mag / S := rfl
      rw [hdiv_eq]
      have : (((a.mag * b.mag / S : ℕ) : ℝ) / S + 1 / S) * ((S : ℝ) * S) =
          (((a.mag * b.mag / S + 1 : ℕ) : ℝ)) * S := by
        simp only [Nat.cast_add, Nat.cast_one]; field_simp
      rw [this]; exact_mod_cast h1.le
    simpa [div_mul_div_comm] using h3
  rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩ <;>
    simp only [mulTrunc, toReal, bne_self_eq_false, Bool.false_eq_true, if_true, if_false,
      show (false != true) = true from rfl, show (true != false) = true from rfl] at * <;>
    rw [abs_le] <;> constructor <;> linarith

def mulDn (a b : SN) : SN :=
  if a.neg == b.neg then ⟨false, nmulDn a.mag b.mag⟩
  else ⟨true, nmulUp a.mag b.mag⟩

def mulUp (a b : SN) : SN :=
  if a.neg == b.neg then ⟨false, nmulUp a.mag b.mag⟩
  else ⟨true, nmulDn a.mag b.mag⟩

theorem mulDn_le (a b : SN) : (mulDn a b).toReal ≤ a.toReal * b.toReal := by
  have h1 := nmulDn_le a.mag b.mag
  have h2 := le_nmulUp a.mag b.mag
  rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩ <;>
    simp only [mulDn, toReal, beq_self_eq_true, Bool.false_eq_true, if_true, if_false,
      show (false == true) = false from rfl, show (true == false) = false from rfl] at * <;>
    linarith

theorem le_mulUp (a b : SN) : a.toReal * b.toReal ≤ (mulUp a b).toReal := by
  have h1 := nmulDn_le a.mag b.mag
  have h2 := le_nmulUp a.mag b.mag
  rcases a with ⟨_ | _, am⟩ <;> rcases b with ⟨_ | _, bm⟩ <;>
    simp only [mulUp, toReal, beq_self_eq_true, Bool.false_eq_true, if_true, if_false,
      show (false == true) = false from rfl, show (true == false) = false from rfl] at * <;>
    linarith

def divNatTrunc (a : SN) (d : ℕ) : SN := ⟨a.neg, ndivDn a.mag d⟩

theorem abs_divNatTrunc_sub (a : SN) {d : ℕ} (hd : 0 < d) :
    |a.toReal / (d : ℝ) - (divNatTrunc a d).toReal| ≤ 1 / (S : ℝ) := by
  have hlo := ndivDn_le a.mag hd
  have hhi : ((a.mag : ℝ) / S) / (d : ℝ) ≤ ((ndivDn a.mag d : ℕ) : ℝ) / S + 1 / S := by
    have h1 : a.mag < (a.mag / d + 1) * d := by
      have hm := Nat.div_add_mod a.mag d
      have hlt := Nat.mod_lt a.mag hd
      nlinarith
    have h2 : (a.mag : ℝ) / d ≤ ((a.mag / d : ℕ) : ℝ) + 1 := by
      rw [div_le_iff₀ (Nat.cast_pos.mpr hd)]
      exact_mod_cast h1.le
    have h3 := div_le_div_of_nonneg_right h2 S_pos.le
    simpa [ndivDn, div_div, mul_comm, add_div] using h3
  rcases a with ⟨_ | _, am⟩ <;> simp only [divNatTrunc, toReal, Bool.false_eq_true, if_true, if_false] at *
  · rw [abs_le]; constructor <;> linarith
  · rw [neg_div, abs_le]; constructor <;> linarith

def divNatDn (a : SN) (d : ℕ) : SN :=
  if a.neg then ⟨true, ndivUp a.mag d⟩ else ⟨false, ndivDn a.mag d⟩

def divNatUp (a : SN) (d : ℕ) : SN :=
  if a.neg then ⟨true, ndivDn a.mag d⟩ else ⟨false, ndivUp a.mag d⟩

theorem divNatDn_le (a : SN) {d : ℕ} (hd : 0 < d) :
    (divNatDn a d).toReal ≤ a.toReal / (d : ℝ) := by
  rcases a with ⟨_ | _, am⟩ <;> simp only [divNatDn, toReal, Bool.false_eq_true, if_true, if_false]
  · exact ndivDn_le am hd
  · rw [neg_div, neg_le_neg_iff]; exact le_ndivUp am hd

theorem le_divNatUp (a : SN) {d : ℕ} (hd : 0 < d) :
    a.toReal / (d : ℝ) ≤ (divNatUp a d).toReal := by
  rcases a with ⟨_ | _, am⟩ <;> simp only [divNatUp, toReal, Bool.false_eq_true, if_true, if_false]
  · exact le_ndivUp am hd
  · rw [neg_div, neg_le_neg_iff]; exact ndivDn_le am hd

def divPosDn (a : SN) (b : ℕ) : SN :=
  if a.neg then ⟨true, nsdivUp a.mag b⟩ else ⟨false, nsdivDn a.mag b⟩

def divPosUp (a : SN) (b : ℕ) : SN :=
  if a.neg then ⟨true, nsdivDn a.mag b⟩ else ⟨false, nsdivUp a.mag b⟩

theorem divPosDn_le (a : SN) {b : ℕ} (hb : 0 < b) :
    (divPosDn a b).toReal ≤ a.toReal / ((b : ℝ) / S) := by
  rcases a with ⟨_ | _, am⟩ <;> simp only [divPosDn, toReal, Bool.false_eq_true, if_true, if_false]
  · exact nsdivDn_le am hb
  · rw [neg_div, neg_le_neg_iff]; exact le_nsdivUp am hb

theorem le_divPosUp (a : SN) {b : ℕ} (hb : 0 < b) :
    a.toReal / ((b : ℝ) / S) ≤ (divPosUp a b).toReal := by
  rcases a with ⟨_ | _, am⟩ <;> simp only [divPosUp, toReal, Bool.false_eq_true, if_true, if_false]
  · exact le_nsdivUp am hb
  · rw [neg_div, neg_le_neg_iff]; exact nsdivDn_le am hb

end SN

/-! ### Part 2: Closed Intervals `IV` on `SN` -/

structure IV where
  lo : SN
  hi : SN
  deriving DecidableEq, Repr

namespace IV

def Mem (I : IV) (x : ℝ) : Prop := I.lo.toReal ≤ x ∧ x ≤ I.hi.toReal

def add (A B : IV) : IV := ⟨SN.add A.lo B.lo, SN.add A.hi B.hi⟩
def sub (A B : IV) : IV := ⟨SN.sub A.lo B.hi, SN.sub A.hi B.lo⟩

theorem mem_add {A B : IV} {x y : ℝ} (hx : A.Mem x) (hy : B.Mem y) :
    (add A B).Mem (x + y) :=
  ⟨by rw [add, SN.toReal_add]; linarith [hx.1, hy.1],
   by rw [add, SN.toReal_add]; linarith [hx.2, hy.2]⟩

theorem mem_sub {A B : IV} {x y : ℝ} (hx : A.Mem x) (hy : B.Mem y) :
    (sub A B).Mem (x - y) :=
  ⟨by rw [sub, SN.toReal_sub]; linarith [hx.1, hy.2],
   by rw [sub, SN.toReal_sub]; linarith [hx.2, hy.1]⟩

def mul (A B : IV) : IV :=
  let c1 := SN.mulDn A.lo B.lo; let c2 := SN.mulDn A.lo B.hi
  let c3 := SN.mulDn A.hi B.lo; let c4 := SN.mulDn A.hi B.hi
  let d1 := SN.mulUp A.lo B.lo; let d2 := SN.mulUp A.lo B.hi
  let d3 := SN.mulUp A.hi B.lo; let d4 := SN.mulUp A.hi B.hi
  ⟨SN.smin (SN.smin c1 c2) (SN.smin c3 c4),
   SN.smax (SN.smax d1 d2) (SN.smax d3 d4)⟩

theorem mul_mem_quad {a1 a2 b1 b2 x y : ℝ} (hx : a1 ≤ x ∧ x ≤ a2) (hy : b1 ≤ y ∧ y ≤ b2) :
    min (min (a1 * b1) (a1 * b2)) (min (a2 * b1) (a2 * b2)) ≤ x * y ∧
    x * y ≤ max (max (a1 * b1) (a1 * b2)) (max (a2 * b1) (a2 * b2)) := by
  constructor
  · rcases le_total 0 y with hy0 | hy0
    · have h1 : a1 * y ≤ x * y := mul_le_mul_of_nonneg_right hx.1 hy0
      rcases le_total 0 a1 with ha0 | ha0
      · exact (min_le_left _ _).trans ((min_le_left _ _).trans
          ((mul_le_mul_of_nonneg_left hy.1 ha0).trans h1))
      · exact (min_le_left _ _).trans ((min_le_right _ _).trans
          ((mul_le_mul_of_nonpos_left hy.2 ha0).trans h1))
    · have h1 : a2 * y ≤ x * y := mul_le_mul_of_nonpos_right hx.2 hy0
      rcases le_total 0 a2 with ha0 | ha0
      · exact (min_le_right _ _).trans ((min_le_left _ _).trans
          ((mul_le_mul_of_nonneg_left hy.1 ha0).trans h1))
      · exact (min_le_right _ _).trans ((min_le_right _ _).trans
          ((mul_le_mul_of_nonpos_left hy.2 ha0).trans h1))
  · rcases le_total 0 y with hy0 | hy0
    · have h1 : x * y ≤ a2 * y := mul_le_mul_of_nonneg_right hx.2 hy0
      rcases le_total 0 a2 with ha0 | ha0
      · exact (h1.trans (mul_le_mul_of_nonneg_left hy.2 ha0)).trans
          ((le_max_right _ _).trans (le_max_right _ _))
      · exact (h1.trans (mul_le_mul_of_nonpos_left hy.1 ha0)).trans
          ((le_max_left _ _).trans (le_max_right _ _))
    · have h1 : x * y ≤ a1 * y := mul_le_mul_of_nonpos_right hx.1 hy0
      rcases le_total 0 a1 with ha0 | ha0
      · exact (h1.trans (mul_le_mul_of_nonneg_left hy.2 ha0)).trans
          ((le_max_right _ _).trans (le_max_left _ _))
      · exact (h1.trans (mul_le_mul_of_nonpos_left hy.1 ha0)).trans
          ((le_max_left _ _).trans (le_max_left _ _))

theorem mem_mul {A B : IV} {x y : ℝ} (hx : A.Mem x) (hy : B.Mem y) :
    (mul A B).Mem (x * y) := by
  obtain ⟨hlo, hhi⟩ := mul_mem_quad hx hy
  constructor
  · refine le_trans ?_ hlo
    simp only [mul, le_min_iff]
    exact ⟨⟨(SN.smin_le_left _ _).trans ((SN.smin_le_left _ _).trans (SN.mulDn_le _ _)),
            (SN.smin_le_left _ _).trans ((SN.smin_le_right _ _).trans (SN.mulDn_le _ _))⟩,
           ⟨(SN.smin_le_right _ _).trans ((SN.smin_le_left _ _).trans (SN.mulDn_le _ _)),
            (SN.smin_le_right _ _).trans ((SN.smin_le_right _ _).trans (SN.mulDn_le _ _))⟩⟩
  · refine hhi.trans ?_
    simp only [mul, max_le_iff]
    exact ⟨⟨(SN.le_mulUp _ _).trans ((SN.left_le_smax _ _).trans (SN.left_le_smax _ _)),
            (SN.le_mulUp _ _).trans ((SN.right_le_smax _ _).trans (SN.left_le_smax _ _))⟩,
           ⟨(SN.le_mulUp _ _).trans ((SN.left_le_smax _ _).trans (SN.right_le_smax _ _)),
            (SN.le_mulUp _ _).trans ((SN.right_le_smax _ _).trans (SN.right_le_smax _ _))⟩⟩

def divNat (A : IV) (d : ℕ) : IV := ⟨SN.divNatDn A.lo d, SN.divNatUp A.hi d⟩

theorem mem_divNat {A : IV} {x : ℝ} {d : ℕ} (hd : 0 < d) (hx : A.Mem x) :
    (divNat A d).Mem (x / (d : ℝ)) :=
  ⟨(SN.divNatDn_le A.lo hd).trans (div_le_div_of_nonneg_right hx.1 (Nat.cast_nonneg d)),
   (div_le_div_of_nonneg_right hx.2 (Nat.cast_nonneg d)).trans (SN.le_divNatUp A.hi hd)⟩

def absUp (A : IV) : ℕ := max A.lo.mag A.hi.mag

theorem abs_le_absUp {A : IV} {x : ℝ} (hx : A.Mem x) :
    |x| ≤ (absUp A : ℝ) / S := by
  have h1 : |A.lo.toReal| ≤ (absUp A : ℝ) / S := by
    rw [SN.abs_toReal]; exact div_le_div_of_nonneg_right (Nat.cast_le.mpr (le_max_left _ _)) S_pos.le
  have h2 : |A.hi.toReal| ≤ (absUp A : ℝ) / S := by
    rw [SN.abs_toReal]; exact div_le_div_of_nonneg_right (Nat.cast_le.mpr (le_max_right _ _)) S_pos.le
  rw [abs_le] at h1 h2 ⊢
  exact ⟨by linarith [h1.1, hx.1], by linarith [h2.2, hx.2]⟩

end IV

/-! ### Part 3: Fast Pure-`Nat` `expNegDn` / `expNegUp` / `expPosDn` / `expPosUp` -/

theorem exp_neg_taylor_7_8 {u : ℝ} (hu : 0 ≤ u) :
    1 - u + u ^ 2 / 2 - u ^ 3 / 6 + u ^ 4 / 24 - u ^ 5 / 120 + u ^ 6 / 720 - u ^ 7 / 5040 ≤
      Real.exp (-u) ∧
    Real.exp (-u) ≤
      1 - u + u ^ 2 / 2 - u ^ 3 / 6 + u ^ 4 / 24 - u ^ 5 / 120 + u ^ 6 / 720 - u ^ 7 / 5040 +
        u ^ 8 / 40320 := by
  have step_ge : ∀ (f f' : ℝ → ℝ), f 0 = 0 → (∀ t, HasDerivAt f (f' t) t) →
      (∀ t ≥ 0, 0 ≤ f' t) → ∀ t ≥ 0, 0 ≤ f t := fun f f' h0 hd hp t ht => by
    have hm : MonotoneOn f (Ici 0) := monotoneOn_of_deriv_nonneg (convex_Ici 0)
      (fun x _ => (hd x).continuousAt.continuousWithinAt)
      (fun x _ => (hd x).differentiableAt.differentiableWithinAt)
      (fun x hx => by rw [(hd x).deriv]; exact hp x (le_of_lt (by simpa using hx)))
    rw [← h0]; exact hm left_mem_Ici ht ht
  have h0 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) := fun t _ => (Real.exp_pos _).le
  have h1 : ∀ t ≥ (0 : ℝ), 0 ≤ 1 - Real.exp (-t) :=
    step_ge _ _ (by simp)
      (fun t => by convert (hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_neg t).exp using 1; ring) h0
  have h2 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) - (1 - t) :=
    step_ge _ _ (by simp)
      (fun t => by convert (hasDerivAt_neg t).exp.sub ((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)) using 1; ring) h1
  have h3 : ∀ t ≥ (0 : ℝ), 0 ≤ (1 - t + t ^ 2 / 2) - Real.exp (-t) :=
    step_ge _ _ (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2) (-1 + t) t := by
          convert ((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2) using 1; ring
        convert hp.sub (hasDerivAt_neg t).exp using 1; ring) h2
  have h4 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6) :=
    step_ge _ _ (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6) (-1 + t - t ^ 2 / 2) t := by
          convert (((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6) using 1; ring
        convert (hasDerivAt_neg t).exp.sub hp using 1; ring) h3
  have h5 : ∀ t ≥ (0 : ℝ), 0 ≤ (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24) - Real.exp (-t) :=
    step_ge _ _ (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24)
            (-1 + t - t ^ 2 / 2 + t ^ 3 / 6) t := by
          convert ((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6)).add
            ((hasDerivAt_pow 4 t).div_const 24) using 1; ring
        convert hp.sub (hasDerivAt_neg t).exp using 1; ring) h4
  have h6 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120) :=
    step_ge _ _ (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120)
            (-1 + t - t ^ 2 / 2 + t ^ 3 / 6 - t ^ 4 / 24) t := by
          convert (((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6)).add
            ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 5 t).div_const 120) using 1; ring
        convert (hasDerivAt_neg t).exp.sub hp using 1; ring) h5
  have h7 : ∀ t ≥ (0 : ℝ), 0 ≤ (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720) - Real.exp (-t) :=
    step_ge _ _ (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120 + x ^ 6 / 720)
            (-1 + t - t ^ 2 / 2 + t ^ 3 / 6 - t ^ 4 / 24 + t ^ 5 / 120) t := by
          convert ((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6)).add
            ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 5 t).div_const 120)).add
            ((hasDerivAt_pow 6 t).div_const 720) using 1; ring
        convert hp.sub (hasDerivAt_neg t).exp using 1; ring) h6
  have h8 : ∀ t ≥ (0 : ℝ), 0 ≤ Real.exp (-t) - (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040) :=
    step_ge _ _ (by simp)
      (fun t => by
        have hp : HasDerivAt (fun x : ℝ => 1 - x + x ^ 2 / 2 - x ^ 3 / 6 + x ^ 4 / 24 - x ^ 5 / 120 + x ^ 6 / 720 - x ^ 7 / 5040)
            (-1 + t - t ^ 2 / 2 + t ^ 3 / 6 - t ^ 4 / 24 + t ^ 5 / 120 - t ^ 6 / 720) t := by
          convert (((((((hasDerivAt_const t (1 : ℝ)).sub (hasDerivAt_id t)).add
            ((hasDerivAt_pow 2 t).div_const 2)).sub ((hasDerivAt_pow 3 t).div_const 6)).add
            ((hasDerivAt_pow 4 t).div_const 24)).sub ((hasDerivAt_pow 5 t).div_const 120)).add
            ((hasDerivAt_pow 6 t).div_const 720)).sub ((hasDerivAt_pow 7 t).div_const 5040) using 1; ring
        convert (hasDerivAt_neg t).exp.sub hp using 1; ring) h7
  have h9 : ∀ t ≥ (0 : ℝ), 0 ≤ (1 - t + t ^ 2 / 2 - t ^ 3 / 6 + t ^ 4 / 24 - t ^ 5 / 120 + t ^ 6 / 720 - t ^ 7 / 5040 + t ^ 8 / 40320) - Real.exp (-t) :=
    step_ge _ _ (by simp)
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

def sq8Dn (t0 : ℕ) : ℕ :=
  let t1 := nmulDn t0 t0; let t2 := nmulDn t1 t1
  let t3 := nmulDn t2 t2; let t4 := nmulDn t3 t3
  let t5 := nmulDn t4 t4; let t6 := nmulDn t5 t5
  let t7 := nmulDn t6 t6; nmulDn t7 t7

def sq8Up (t0 : ℕ) : ℕ :=
  let t1 := nmulUp t0 t0; let t2 := nmulUp t1 t1
  let t3 := nmulUp t2 t2; let t4 := nmulUp t3 t3
  let t5 := nmulUp t4 t4; let t6 := nmulUp t5 t5
  let t7 := nmulUp t6 t6; nmulUp t7 t7

theorem sq8Dn_le {a : ℕ} {x : ℝ} (h : (a : ℝ) / S ≤ x) :
    ((sq8Dn a : ℕ) : ℝ) / S ≤ x ^ 256 := by
  have step : ∀ (m : ℕ) (y : ℝ), (m : ℝ) / S ≤ y → ((nmulDn m m : ℕ) : ℝ) / S ≤ y ^ 2 := fun m y hm => by
    have hm0 : (0 : ℝ) ≤ (m : ℝ) / S := div_nonneg (Nat.cast_nonneg _) S_pos.le
    rw [sq]; exact (nmulDn_le m m).trans (mul_le_mul hm hm hm0 (hm0.trans hm))
  have h1 := step _ _ h
  have h2 := step _ _ h1; have h3 := step _ _ h2; have h4 := step _ _ h3
  have h5 := step _ _ h4; have h6 := step _ _ h5; have h7 := step _ _ h6
  have h8 := step _ _ h7
  refine h8.trans_eq ?_; ring

theorem le_sq8Up {a : ℕ} {x : ℝ} (hx : 0 ≤ x) (h : x ≤ (a : ℝ) / S) :
    x ^ 256 ≤ ((sq8Up a : ℕ) : ℝ) / S := by
  have step : ∀ (m : ℕ) (y : ℝ), 0 ≤ y → y ≤ (m : ℝ) / S → y ^ 2 ≤ ((nmulUp m m : ℕ) : ℝ) / S := fun m y hy hm => by
    rw [sq]; exact (mul_le_mul hm hm hy (hy.trans hm)).trans (le_nmulUp m m)
  have h1 := step _ _ hx h
  have h2 := step _ _ (by positivity) h1; have h3 := step _ _ (by positivity) h2
  have h4 := step _ _ (by positivity) h3; have h5 := step _ _ (by positivity) h4
  have h6 := step _ _ (by positivity) h5; have h7 := step _ _ (by positivity) h6
  have h8 := step _ _ (by positivity) h7
  refine le_trans ?_ h8; exact le_of_eq (by ring)

def expNegDn (n : ℕ) : ℕ :=
  if Nat.ble S32 n then 0
  else
    let u := ndivUp n 256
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
    sq8Dn (Nat.sub pos neg)

def expNegUp (n : ℕ) : ℕ :=
  if Nat.ble S32 n then 1
  else
    let u := ndivDn n 256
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
    sq8Up (Nat.sub pos neg)

theorem expNegDn_le (n : ℕ) :
    ((expNegDn n : ℕ) : ℝ) / S ≤ Real.exp (-((n : ℝ) / S)) := by
  unfold expNegDn
  split_ifs with h
  · simp; exact (Real.exp_pos _).le
  · set u := ndivUp n 256
    set uR : ℝ := (u : ℝ) / S
    have huR_ge : ((n : ℝ) / S) / 256 ≤ uR := by
      simpa [u, uR] using le_ndivUp n (by decide : 0 < 256)
    have huR_nn : 0 ≤ uR := div_nonneg (Nat.cast_nonneg _) S_pos.le
    have h2d : ((nmulDn u u : ℕ) : ℝ) / S ≤ uR ^ 2 := by simpa [sq] using nmulDn_le u u
    have h2u : uR ^ 2 ≤ ((nmulUp u u : ℕ) : ℝ) / S := by simpa [sq] using le_nmulUp u u
    have h3u : uR ^ 3 ≤ ((nmulUp (nmulUp u u) u : ℕ) : ℝ) / S := by
      calc uR ^ 3 = uR ^ 2 * uR := by ring
        _ ≤ (((nmulUp u u : ℕ) : ℝ) / S) * uR := mul_le_mul_of_nonneg_right h2u huR_nn
        _ ≤ _ := le_nmulUp _ _
    have h4d : ((nmulDn (nmulDn u u) (nmulDn u u) : ℕ) : ℝ) / S ≤ uR ^ 4 := by
      calc _ ≤ _ * _ := nmulDn_le _ _
        _ ≤ uR ^ 2 * uR ^ 2 := mul_le_mul h2d h2d (div_nonneg (Nat.cast_nonneg _) S_pos.le) (sq_nonneg _)
        _ = uR ^ 4 := by ring
    have h4u : uR ^ 4 ≤ ((nmulUp (nmulUp u u) (nmulUp u u) : ℕ) : ℝ) / S := by
      calc uR ^ 4 = uR ^ 2 * uR ^ 2 := by ring
        _ ≤ _ * _ := mul_le_mul h2u h2u (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        _ ≤ _ := le_nmulUp _ _
    have h5u : uR ^ 5 ≤ ((nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) u : ℕ) : ℝ) / S := by
      calc uR ^ 5 = uR ^ 4 * uR := by ring
        _ ≤ _ * uR := mul_le_mul_of_nonneg_right h4u huR_nn
        _ ≤ _ := le_nmulUp _ _
    have h6d : ((nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u) : ℕ) : ℝ) / S ≤ uR ^ 6 := by
      calc _ ≤ _ * _ := nmulDn_le _ _
        _ ≤ uR ^ 4 * uR ^ 2 := mul_le_mul h4d h2d (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by positivity)
        _ = uR ^ 6 := by ring
    have h6u : uR ^ 6 ≤ ((nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u) : ℕ) : ℝ) / S := by
      calc uR ^ 6 = uR ^ 4 * uR ^ 2 := by ring
        _ ≤ _ * _ := mul_le_mul h4u h2u (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        _ ≤ _ := le_nmulUp _ _
    have h7u : uR ^ 7 ≤ ((nmulUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u)) u : ℕ) : ℝ) / S := by
      calc uR ^ 7 = uR ^ 6 * uR := by ring
        _ ≤ _ * uR := mul_le_mul_of_nonneg_right h6u huR_nn
        _ ≤ _ := le_nmulUp _ _
    set pos := Nat.add (Nat.add (Nat.add S (ndivDn (nmulDn u u) 2))
      (ndivDn (nmulDn (nmulDn u u) (nmulDn u u)) 24))
      (ndivDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u)) 720)
    set neg := Nat.add (Nat.add (Nat.add u (ndivUp (nmulUp (nmulUp u u) u) 6))
      (ndivUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) u) 120))
      (ndivUp (nmulUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u)) u) 5040)
    have ht0 : ((Nat.sub pos neg : ℕ) : ℝ) / S ≤ Real.exp (-uR) := by
      by_cases hpn : neg ≤ pos
      · have hsub : ((Nat.sub pos neg : ℕ) : ℝ) / S = (pos : ℝ) / S - (neg : ℝ) / S := by
          simp only [Nat.sub_eq, Nat.cast_sub hpn, sub_div]
        rw [hsub]
        have hp : (pos : ℝ) / S ≤ 1 + uR ^ 2 / 2 + uR ^ 4 / 24 + uR ^ 6 / 720 := by
          have : (pos : ℝ) / S = 1 + ((ndivDn (nmulDn u u) 2 : ℕ) : ℝ) / S +
              ((ndivDn (nmulDn (nmulDn u u) (nmulDn u u)) 24 : ℕ) : ℝ) / S +
              ((ndivDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u)) 720 : ℕ) : ℝ) / S := by
            simp only [pos, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
          rw [this]
          have a2 := (ndivDn_le (nmulDn u u) (by decide : 0 < 2)).trans (div_le_div_of_nonneg_right h2d (by norm_num))
          have a4 := (ndivDn_le _ (by decide : 0 < 24)).trans (div_le_div_of_nonneg_right h4d (by norm_num))
          have a6 := (ndivDn_le _ (by decide : 0 < 720)).trans (div_le_div_of_nonneg_right h6d (by norm_num))
          norm_num at a2 a4 a6; linarith
        have hn : uR + uR ^ 3 / 6 + uR ^ 5 / 120 + uR ^ 7 / 5040 ≤ (neg : ℝ) / S := by
          have : (neg : ℝ) / S = uR + ((ndivUp (nmulUp (nmulUp u u) u) 6 : ℕ) : ℝ) / S +
              ((ndivUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) u) 120 : ℕ) : ℝ) / S +
              ((ndivUp (nmulUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u)) u) 5040 : ℕ) : ℝ) / S := by
            simp only [neg, uR, Nat.add_eq, Nat.cast_add, add_div]
          rw [this]
          have a3 := (div_le_div_of_nonneg_right h3u (by norm_num : (0 : ℝ) ≤ 6)).trans
            (by simpa using le_ndivUp _ (by decide : 0 < 6))
          have a5 := (div_le_div_of_nonneg_right h5u (by norm_num : (0 : ℝ) ≤ 120)).trans
            (by simpa using le_ndivUp _ (by decide : 0 < 120))
          have a7 := (div_le_div_of_nonneg_right h7u (by norm_num : (0 : ℝ) ≤ 5040)).trans
            (by simpa using le_ndivUp _ (by decide : 0 < 5040))
          linarith
        linarith [(exp_neg_taylor_7_8 huR_nn).1]
      · have : Nat.sub pos neg = 0 := Nat.sub_eq_zero_of_le (le_of_not_ge hpn)
        rw [this]; simp; exact (Real.exp_pos _).le
    refine (sq8Dn_le ht0).trans ?_
    rw [← Real.exp_nat_mul]
    exact Real.exp_le_exp.mpr (by push_cast; linarith)

theorem exp_neg_32_le : Real.exp (-32) ≤ 1 / (S : ℝ) := by
  unfold S; exp_bound

theorem le_expNegUp (n : ℕ) :
    Real.exp (-((n : ℝ) / S)) ≤ ((expNegUp n : ℕ) : ℝ) / S := by
  unfold expNegUp
  split_ifs with h
  · have hn : 32 ≤ (n : ℝ) / S := by
      rw [le_div_iff₀ S_pos]
      have : S32 ≤ n := Nat.le_of_ble_eq_true h
      rw [S32_eq] at this
      exact_mod_cast this
    exact (Real.exp_le_exp.mpr (by linarith : -((n : ℝ) / S) ≤ -32)).trans (by simpa [one_div] using exp_neg_32_le)
  · set u := ndivDn n 256
    set uR : ℝ := (u : ℝ) / S
    have huR_le : uR ≤ ((n : ℝ) / S) / 256 := by
      simpa [u, uR] using ndivDn_le n (by decide : 0 < 256)
    have huR_nn : 0 ≤ uR := div_nonneg (Nat.cast_nonneg _) S_pos.le
    have h2d : ((nmulDn u u : ℕ) : ℝ) / S ≤ uR ^ 2 := by simpa [sq] using nmulDn_le u u
    have h2u : uR ^ 2 ≤ ((nmulUp u u : ℕ) : ℝ) / S := by simpa [sq] using le_nmulUp u u
    have h3d : ((nmulDn (nmulDn u u) u : ℕ) : ℝ) / S ≤ uR ^ 3 := by
      calc _ ≤ _ * uR := nmulDn_le _ _
        _ ≤ uR ^ 2 * uR := mul_le_mul_of_nonneg_right h2d huR_nn
        _ = uR ^ 3 := by ring
    have h4d : ((nmulDn (nmulDn u u) (nmulDn u u) : ℕ) : ℝ) / S ≤ uR ^ 4 := by
      calc _ ≤ _ * _ := nmulDn_le _ _
        _ ≤ uR ^ 2 * uR ^ 2 := mul_le_mul h2d h2d (div_nonneg (Nat.cast_nonneg _) S_pos.le) (sq_nonneg _)
        _ = uR ^ 4 := by ring
    have h4u : uR ^ 4 ≤ ((nmulUp (nmulUp u u) (nmulUp u u) : ℕ) : ℝ) / S := by
      calc uR ^ 4 = uR ^ 2 * uR ^ 2 := by ring
        _ ≤ _ * _ := mul_le_mul h2u h2u (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        _ ≤ _ := le_nmulUp _ _
    have h5d : ((nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) u : ℕ) : ℝ) / S ≤ uR ^ 5 := by
      calc _ ≤ _ * uR := nmulDn_le _ _
        _ ≤ uR ^ 4 * uR := mul_le_mul_of_nonneg_right h4d huR_nn
        _ = uR ^ 5 := by ring
    have h6d : ((nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u) : ℕ) : ℝ) / S ≤ uR ^ 6 := by
      calc _ ≤ _ * _ := nmulDn_le _ _
        _ ≤ uR ^ 4 * uR ^ 2 := mul_le_mul h4d h2d (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by positivity)
        _ = uR ^ 6 := by ring
    have h6u : uR ^ 6 ≤ ((nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u) : ℕ) : ℝ) / S := by
      calc uR ^ 6 = uR ^ 4 * uR ^ 2 := by ring
        _ ≤ _ * _ := mul_le_mul h4u h2u (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        _ ≤ _ := le_nmulUp _ _
    have h7d : ((nmulDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u)) u : ℕ) : ℝ) / S ≤ uR ^ 7 := by
      calc _ ≤ _ * uR := nmulDn_le _ _
        _ ≤ uR ^ 6 * uR := mul_le_mul_of_nonneg_right h6d huR_nn
        _ = uR ^ 7 := by ring
    have h8u : uR ^ 8 ≤ ((nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp (nmulUp u u) (nmulUp u u)) : ℕ) : ℝ) / S := by
      calc uR ^ 8 = uR ^ 4 * uR ^ 4 := by ring
        _ ≤ _ * _ := mul_le_mul h4u h4u (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        _ ≤ _ := le_nmulUp _ _
    set pos := Nat.add (Nat.add (Nat.add (Nat.add S (ndivUp (nmulUp u u) 2))
      (ndivUp (nmulUp (nmulUp u u) (nmulUp u u)) 24))
      (ndivUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u)) 720))
      (ndivUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp (nmulUp u u) (nmulUp u u))) 40320)
    set neg := Nat.add (Nat.add (Nat.add u (ndivDn (nmulDn (nmulDn u u) u) 6))
      (ndivDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) u) 120))
      (ndivDn (nmulDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u)) u) 5040)
    have ht0 : Real.exp (-uR) ≤ ((Nat.sub pos neg : ℕ) : ℝ) / S := by
      have hp : 1 + uR ^ 2 / 2 + uR ^ 4 / 24 + uR ^ 6 / 720 + uR ^ 8 / 40320 ≤ (pos : ℝ) / S := by
        have : (pos : ℝ) / S = 1 + ((ndivUp (nmulUp u u) 2 : ℕ) : ℝ) / S +
            ((ndivUp (nmulUp (nmulUp u u) (nmulUp u u)) 24 : ℕ) : ℝ) / S +
            ((ndivUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp u u)) 720 : ℕ) : ℝ) / S +
            ((ndivUp (nmulUp (nmulUp (nmulUp u u) (nmulUp u u)) (nmulUp (nmulUp u u) (nmulUp u u))) 40320 : ℕ) : ℝ) / S := by
          simp only [pos, Nat.add_eq, Nat.cast_add, add_div, div_self S_pos.ne']
        rw [this]
        have a2 := (div_le_div_of_nonneg_right h2u (by norm_num : (0 : ℝ) ≤ 2)).trans (by simpa using le_ndivUp _ (by decide : 0 < 2))
        have a4 := (div_le_div_of_nonneg_right h4u (by norm_num : (0 : ℝ) ≤ 24)).trans (by simpa using le_ndivUp _ (by decide : 0 < 24))
        have a6 := (div_le_div_of_nonneg_right h6u (by norm_num : (0 : ℝ) ≤ 720)).trans (by simpa using le_ndivUp _ (by decide : 0 < 720))
        have a8 := (div_le_div_of_nonneg_right h8u (by norm_num : (0 : ℝ) ≤ 40320)).trans (by simpa using le_ndivUp _ (by decide : 0 < 40320))
        linarith
      have hn : (neg : ℝ) / S ≤ uR + uR ^ 3 / 6 + uR ^ 5 / 120 + uR ^ 7 / 5040 := by
        have : (neg : ℝ) / S = uR + ((ndivDn (nmulDn (nmulDn u u) u) 6 : ℕ) : ℝ) / S +
            ((ndivDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) u) 120 : ℕ) : ℝ) / S +
            ((ndivDn (nmulDn (nmulDn (nmulDn (nmulDn u u) (nmulDn u u)) (nmulDn u u)) u) 5040 : ℕ) : ℝ) / S := by
          simp only [neg, uR, Nat.add_eq, Nat.cast_add, add_div]
        rw [this]
        have a3 := (ndivDn_le _ (by decide : 0 < 6)).trans (div_le_div_of_nonneg_right h3d (by norm_num))
        have a5 := (ndivDn_le _ (by decide : 0 < 120)).trans (div_le_div_of_nonneg_right h5d (by norm_num))
        have a7 := (ndivDn_le _ (by decide : 0 < 5040)).trans (div_le_div_of_nonneg_right h7d (by norm_num))
        norm_num at a3 a5 a7; linarith
      have hdiff : Real.exp (-uR) ≤ (pos : ℝ) / S - (neg : ℝ) / S := by
        linarith [(exp_neg_taylor_7_8 huR_nn).2]
      have hpn : neg ≤ pos := by
        have hpos_gt : (0 : ℝ) < (pos : ℝ) / S - (neg : ℝ) / S := (Real.exp_pos _).trans_le hdiff
        have : (neg : ℝ) < (pos : ℝ) := by
          rw [← sub_pos]; have := mul_pos hpos_gt S_pos
          rw [sub_mul, div_mul_cancel₀ _ S_pos.ne', div_mul_cancel₀ _ S_pos.ne'] at this; exact this
        exact_mod_cast this.le
      have hsub : ((Nat.sub pos neg : ℕ) : ℝ) / S = (pos : ℝ) / S - (neg : ℝ) / S := by
        simp only [Nat.sub_eq, Nat.cast_sub hpn, sub_div]
      rw [hsub]; exact hdiff
    refine le_trans ?_ (le_sq8Up (Real.exp_pos _).le ht0)
    rw [← Real.exp_nat_mul]
    exact Real.exp_le_exp.mpr (by push_cast; linarith)

def expPosDn (n : ℕ) : ℕ := nsdivDn S (expNegUp n)
def expPosUp (n : ℕ) : ℕ :=
  let d := expNegDn n
  if Nat.beq d 0 then 0 else nsdivUp S d

theorem expPosDn_le (n : ℕ) :
    ((expPosDn n : ℕ) : ℝ) / S ≤ Real.exp ((n : ℝ) / S) := by
  have hup := le_expNegUp n
  have hpos : 0 < expNegUp n := by
    by_contra h0
    have heq : expNegUp n = 0 := Nat.eq_zero_of_not_pos h0
    rw [heq] at hup; simp at hup; linarith [Real.exp_pos (-((n : ℝ) / S))]
  have h1 := nsdivDn_le S hpos
  refine h1.trans ?_
  rw [div_self S_pos.ne', one_div]
  rw [show Real.exp ((n : ℝ) / S) = (Real.exp (-((n : ℝ) / S)))⁻¹ by rw [Real.exp_neg, inv_inv]]
  exact inv_anti₀ (Real.exp_pos _) hup

theorem le_expPosUp (n : ℕ) (hd : 0 < expNegDn n) :
    Real.exp ((n : ℝ) / S) ≤ ((expPosUp n : ℕ) : ℝ) / S := by
  unfold expPosUp
  have hne : Nat.beq (expNegDn n) 0 = false := by
    cases h : expNegDn n with
    | zero => omega
    | succ _ => rfl
  simp only [hne, Bool.false_eq_true, if_false]
  have hdn := expNegDn_le n
  have h1 := le_nsdivUp S hd
  refine le_trans ?_ h1
  rw [div_self S_pos.ne', one_div]
  rw [show Real.exp ((n : ℝ) / S) = (Real.exp (-((n : ℝ) / S)))⁻¹ by rw [Real.exp_neg, inv_inv]]
  exact inv_anti₀ (div_pos (Nat.cast_pos.mpr hd) S_pos) hdn

def expSNDn (x : SN) : ℕ := if x.neg then expNegDn x.mag else expPosDn x.mag
def expSNUp (x : SN) : ℕ := if x.neg then expNegUp x.mag else expPosUp x.mag

theorem expSNDn_le (x : SN) : ((expSNDn x : ℕ) : ℝ) / S ≤ Real.exp x.toReal := by
  rcases x with ⟨_ | _, m⟩ <;> simp only [expSNDn, SN.toReal, Bool.false_eq_true, if_true, if_false]
  · exact expPosDn_le m
  · exact expNegDn_le m

theorem le_expSNUp (x : SN) (hx : x.neg = false → 0 < expNegDn x.mag) :
    Real.exp x.toReal ≤ ((expSNUp x : ℕ) : ℝ) / S := by
  rcases x with ⟨_ | _, m⟩ <;> simp only [expSNUp, SN.toReal, Bool.false_eq_true, if_true, if_false]
  · exact le_expPosUp m (hx rfl)
  · exact le_expNegUp m

/-! ### Part 4: Taylor Remainder Bound for `exp` -/

theorem abs_exp_sub_taylor_le (N : ℕ) (x : ℝ) :
    |Real.exp x - ∑ n ∈ Finset.range N, x ^ n / (n.factorial : ℝ)| ≤
      |x| ^ N / (N.factorial : ℝ) * Real.exp |x| := by
  have hrem : ∀ (k : ℕ) (y : ℝ),
      Real.exp y - ∑ n ∈ Finset.range k, y ^ n / (n.factorial : ℝ) =
        match k with
        | 0 => Real.exp y
        | m + 1 => ∫ t in (0 : ℝ)..y, (y - t) ^ m / (m.factorial : ℝ) * Real.exp t := by
    intro k
    induction k with
    | zero => intro y; simp
    | succ m ih =>
      intro y
      cases m with
      | zero =>
        simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero,
          Nat.factorial_zero, Nat.cast_one, div_one, one_mul]
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt
          (fun t _ => Real.hasDerivAt_exp t) ((by fun_prop : Continuous Real.exp).intervalIntegrable 0 y)
        rw [hftc, Real.exp_zero]
      | succ j =>
        rw [Finset.sum_range_succ, ← sub_sub, ih y]
        have hderiv : ∀ t ∈ uIcc (0 : ℝ) y,
            HasDerivAt (fun t => -((y - t) ^ (j + 1) / ((j + 1).factorial : ℝ) * Real.exp t))
              ((y - t) ^ j / (j.factorial : ℝ) * Real.exp t -
               (y - t) ^ (j + 1) / ((j + 1).factorial : ℝ) * Real.exp t) t := by
          intro t _
          have h1 : HasDerivAt (fun t => (y - t) ^ (j + 1)) ((j + 1 : ℝ) * (y - t) ^ j * (-1)) t := by
            simpa [Nat.add_sub_cancel] using
              ((hasDerivAt_const t y).sub (hasDerivAt_id t)).pow (j + 1)
          have h2 := ((h1.div_const (((j + 1).factorial : ℝ))).mul (Real.hasDerivAt_exp t)).neg
          convert h2 using 1
          have hf : (((j + 1).factorial : ℝ)) = (j + 1 : ℝ) * (j.factorial : ℝ) := by
            rw [Nat.factorial_succ]; push_cast; ring
          have hfp : (j + 1 : ℝ) ≠ 0 := by positivity
          have hjf : (j.factorial : ℝ) ≠ 0 := by positivity
          rw [hf]; field_simp; ring
        have hint : IntervalIntegrable
            (fun t => (y - t) ^ j / (j.factorial : ℝ) * Real.exp t -
              (y - t) ^ (j + 1) / ((j + 1).factorial : ℝ) * Real.exp t) volume 0 y :=
          (by fun_prop : Continuous _).intervalIntegrable 0 y
        have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint
        rw [intervalIntegral.integral_sub
          ((by fun_prop : Continuous _).intervalIntegrable 0 y)
          ((by fun_prop : Continuous _).intervalIntegrable 0 y)] at hftc
        simp only [sub_self, zero_pow (Nat.succ_ne_zero j), zero_div, zero_mul, neg_zero,
          sub_zero, Real.exp_zero, mul_one, sub_neg_eq_add, zero_add] at hftc
        linarith
  cases N with
  | zero =>
    simp only [Finset.range_zero, Finset.sum_empty, sub_zero, pow_zero, Nat.factorial_zero,
      Nat.cast_one, div_one, one_mul, abs_of_pos (Real.exp_pos x)]
    exact Real.exp_le_exp.mpr (le_abs_self x)
  | succ m =>
    rw [hrem (m + 1) x]
    dsimp only
    rcases le_total 0 x with hx | hx
    · have hle := intervalIntegral.abs_integral_le_integral_abs (μ := volume) hx
        (f := fun t => (x - t) ^ m / (m.factorial : ℝ) * Real.exp t)
      refine hle.trans ?_
      have hmono := intervalIntegral.integral_mono_on (μ := volume) hx
        ((by fun_prop : Continuous fun t => |(x - t) ^ m / (m.factorial : ℝ) * Real.exp t|).intervalIntegrable 0 x)
        ((by fun_prop : Continuous fun t => (x - t) ^ m / (m.factorial : ℝ) * Real.exp |x|).intervalIntegrable 0 x)
        (fun t ht => by
          rw [abs_mul, abs_div, abs_pow, abs_of_nonneg (by linarith [ht.2]),
            abs_of_pos (by positivity : (0 : ℝ) < m.factorial), abs_of_pos (Real.exp_pos t)]
          exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (ht.2.trans (le_abs_self x)))
            (div_nonneg (pow_nonneg (by linarith [ht.2]) m) (by positivity)))
      refine hmono.trans ?_
      have hftc : (∫ t in (0 : ℝ)..x, (x - t) ^ m / (m.factorial : ℝ) * Real.exp |x|) =
          x ^ (m + 1) / ((m + 1).factorial : ℝ) * Real.exp |x| := by
        have hd : ∀ t ∈ uIcc (0 : ℝ) x,
            HasDerivAt (fun t => -((x - t) ^ (m + 1) / ((m + 1).factorial : ℝ) * Real.exp |x|))
              ((x - t) ^ m / (m.factorial : ℝ) * Real.exp |x|) t := by
          intro t _
          have h1 : HasDerivAt (fun t => (x - t) ^ (m + 1)) ((m + 1 : ℝ) * (x - t) ^ m * (-1)) t := by
            simpa [Nat.add_sub_cancel] using ((hasDerivAt_const t x).sub (hasDerivAt_id t)).pow (m + 1)
          convert ((h1.div_const (((m + 1).factorial : ℝ))).mul_const (Real.exp |x|)).neg using 1
          have hf : (((m + 1).factorial : ℝ)) = (m + 1 : ℝ) * (m.factorial : ℝ) := by
            rw [Nat.factorial_succ]; push_cast; ring
          have hfp : (m + 1 : ℝ) ≠ 0 := by positivity
          have hmf : (m.factorial : ℝ) ≠ 0 := by positivity
          rw [hf]; field_simp
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd ((by fun_prop : Continuous _).intervalIntegrable 0 x)]
        simp [zero_pow (Nat.succ_ne_zero m)]
      rw [hftc, abs_of_nonneg hx]
    · rw [intervalIntegral.integral_symm, abs_neg]
      have hle := intervalIntegral.abs_integral_le_integral_abs (μ := volume) hx
        (f := fun t => (x - t) ^ m / (m.factorial : ℝ) * Real.exp t)
      refine hle.trans ?_
      have hmono := intervalIntegral.integral_mono_on (μ := volume) hx
        ((by fun_prop : Continuous fun t => |(x - t) ^ m / (m.factorial : ℝ) * Real.exp t|).intervalIntegrable x 0)
        ((by fun_prop : Continuous fun t => (t - x) ^ m / (m.factorial : ℝ) * Real.exp |x|).intervalIntegrable x 0)
        (fun t ht => by
          rw [abs_mul, abs_div, abs_pow, abs_sub_comm, abs_of_nonneg (by linarith [ht.1]),
            abs_of_pos (by positivity : (0 : ℝ) < m.factorial), abs_of_pos (Real.exp_pos t)]
          exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (ht.2.trans (abs_nonneg x)))
            (div_nonneg (pow_nonneg (by linarith [ht.1]) m) (by positivity)))
      refine hmono.trans ?_
      have hftc : (∫ t in x..(0 : ℝ), (t - x) ^ m / (m.factorial : ℝ) * Real.exp |x|) =
          (-x) ^ (m + 1) / ((m + 1).factorial : ℝ) * Real.exp |x| := by
        have hd : ∀ t ∈ uIcc x (0 : ℝ),
            HasDerivAt (fun t => (t - x) ^ (m + 1) / ((m + 1).factorial : ℝ) * Real.exp |x|)
              ((t - x) ^ m / (m.factorial : ℝ) * Real.exp |x|) t := by
          intro t _
          have h1 : HasDerivAt (fun t => (t - x) ^ (m + 1)) ((m + 1 : ℝ) * (t - x) ^ m * 1) t := by
            simpa [Nat.add_sub_cancel] using ((hasDerivAt_id t).sub (hasDerivAt_const t x)).pow (m + 1)
          convert (h1.div_const (((m + 1).factorial : ℝ))).mul_const (Real.exp |x|) using 1
          have hf : (((m + 1).factorial : ℝ)) = (m + 1 : ℝ) * (m.factorial : ℝ) := by
            rw [Nat.factorial_succ]; push_cast; ring
          have hfp : (m + 1 : ℝ) ≠ 0 := by positivity
          have hmf : (m.factorial : ℝ) ≠ 0 := by positivity
          rw [hf]; field_simp
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hd ((by fun_prop : Continuous _).intervalIntegrable x 0)]
        simp [zero_pow (Nat.succ_ne_zero m)]
      rw [hftc, abs_of_nonpos hx]

/-! ### Part 5: Degree-6 Pure-`Nat`/`SN` Taylor Model (`TM6`) on `[-r, r]` -/

structure TM6 where
  c0 : SN
  c1 : SN
  c2 : SN
  c3 : SN
  c4 : SN
  c5 : SN
  c6 : SN
  err : ℕ
  deriving Repr

namespace TM6

noncomputable def poly (m : TM6) (t : ℝ) : ℝ :=
  m.c0.toReal + m.c1.toReal * t + m.c2.toReal * t ^ 2 + m.c3.toReal * t ^ 3 +
  m.c4.toReal * t ^ 4 + m.c5.toReal * t ^ 5 + m.c6.toReal * t ^ 6

def Valid (m : TM6) (s0 r : ℝ) (f : ℝ → ℝ) : Prop :=
  ∀ t, |t| ≤ r → |f (s0 + t) - m.poly t| ≤ (m.err : ℝ) / S

def const (v : SN) : TM6 := ⟨v, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 0⟩
def var (s0 : SN) : TM6 := ⟨s0, SN.one, SN.zero, SN.zero, SN.zero, SN.zero, SN.zero, 0⟩
def zero : TM6 := const SN.zero

theorem valid_const (v : SN) (s0 r : ℝ) : (const v).Valid s0 r (fun _ => v.toReal) := by
  intro t _; simp [const, poly]

theorem valid_var (s0 : SN) (r : ℝ) : (var s0).Valid s0.toReal r id := by
  intro t _; simp [var, poly]

def add (a b : TM6) : TM6 :=
  ⟨SN.add a.c0 b.c0, SN.add a.c1 b.c1, SN.add a.c2 b.c2, SN.add a.c3 b.c3,
   SN.add a.c4 b.c4, SN.add a.c5 b.c5, SN.add a.c6 b.c6, Nat.add a.err b.err⟩

def sub (a b : TM6) : TM6 :=
  ⟨SN.sub a.c0 b.c0, SN.sub a.c1 b.c1, SN.sub a.c2 b.c2, SN.sub a.c3 b.c3,
   SN.sub a.c4 b.c4, SN.sub a.c5 b.c5, SN.sub a.c6 b.c6, Nat.add a.err b.err⟩

theorem valid_add {a b : TM6} {s0 r : ℝ} {f g : ℝ → ℝ}
    (ha : a.Valid s0 r f) (hb : b.Valid s0 r g) :
    (add a b).Valid s0 r (fun x => f x + g x) := by
  intro t ht
  have h1 := ha t ht; have h2 := hb t ht
  have hp : (add a b).poly t = a.poly t + b.poly t := by
    simp only [add, poly, SN.toReal_add]; ring
  rw [hp, show f (s0 + t) + g (s0 + t) - (a.poly t + b.poly t) =
      (f (s0 + t) - a.poly t) + (g (s0 + t) - b.poly t) by ring]
  change _ ≤ ((Nat.add a.err b.err : ℕ) : ℝ) / S
  have hadd : ((Nat.add a.err b.err : ℕ) : ℝ) / S = (a.err : ℝ) / S + (b.err : ℝ) / S := by
    simp only [Nat.add_eq, Nat.cast_add, add_div]
  rw [hadd]
  exact (abs_add_le _ _).trans (add_le_add h1 h2)

theorem valid_sub {a b : TM6} {s0 r : ℝ} {f g : ℝ → ℝ}
    (ha : a.Valid s0 r f) (hb : b.Valid s0 r g) :
    (sub a b).Valid s0 r (fun x => f x - g x) := by
  intro t ht
  have h1 := ha t ht; have h2 := hb t ht
  have hp : (sub a b).poly t = a.poly t - b.poly t := by
    simp only [sub, poly, SN.toReal_sub]; ring
  rw [hp, show f (s0 + t) - g (s0 + t) - (a.poly t - b.poly t) =
      (f (s0 + t) - a.poly t) - (g (s0 + t) - b.poly t) by ring]
  change _ ≤ ((Nat.add a.err b.err : ℕ) : ℝ) / S
  have hadd : ((Nat.add a.err b.err : ℕ) : ℝ) / S = (a.err : ℝ) / S + (b.err : ℝ) / S := by
    simp only [Nat.add_eq, Nat.cast_add, add_div]
  rw [hadd]
  exact (abs_sub _ _).trans (add_le_add h1 h2)

def polyBound (m : TM6) (r : ℕ) : ℕ :=
  let r1 := r
  let r2 := nmulUp r1 r
  let r3 := nmulUp r2 r
  let r4 := nmulUp r3 r
  let r5 := nmulUp r4 r
  let r6 := nmulUp r5 r
  Nat.add m.c0.mag
    (Nat.add (nmulUp m.c1.mag r1)
      (Nat.add (nmulUp m.c2.mag r2)
        (Nat.add (nmulUp m.c3.mag r3)
          (Nat.add (nmulUp m.c4.mag r4)
            (Nat.add (nmulUp m.c5.mag r5) (nmulUp m.c6.mag r6))))))

def bound (m : TM6) (r : ℕ) : ℕ := Nat.add (polyBound m r) m.err

theorem abs_poly_le (m : TM6) (r : ℕ) {t : ℝ} (ht : |t| ≤ (r : ℝ) / S) :
    |m.poly t| ≤ (polyBound m r : ℝ) / S := by
  set rR : ℝ := (r : ℝ) / S
  have hr0 : 0 ≤ rR := div_nonneg (Nat.cast_nonneg _) S_pos.le
  have ht0 : 0 ≤ |t| := abs_nonneg t
  have hpow : ∀ k, |t| ^ k ≤ rR ^ k := fun k => pow_le_pow_left₀ ht0 ht k
  have hr2 : rR ^ 2 ≤ ((nmulUp r r : ℕ) : ℝ) / S := by simpa [sq] using le_nmulUp r r
  have hr3 : rR ^ 3 ≤ ((nmulUp (nmulUp r r) r : ℕ) : ℝ) / S := by
    calc rR ^ 3 = rR ^ 2 * rR := by ring
      _ ≤ _ * rR := mul_le_mul_of_nonneg_right hr2 hr0
      _ ≤ _ := le_nmulUp _ _
  have hr4 : rR ^ 4 ≤ ((nmulUp (nmulUp (nmulUp r r) r) r : ℕ) : ℝ) / S := by
    calc rR ^ 4 = rR ^ 3 * rR := by ring
      _ ≤ _ * rR := mul_le_mul_of_nonneg_right hr3 hr0
      _ ≤ _ := le_nmulUp _ _
  have hr5 : rR ^ 5 ≤ ((nmulUp (nmulUp (nmulUp (nmulUp r r) r) r) r : ℕ) : ℝ) / S := by
    calc rR ^ 5 = rR ^ 4 * rR := by ring
      _ ≤ _ * rR := mul_le_mul_of_nonneg_right hr4 hr0
      _ ≤ _ := le_nmulUp _ _
  have hr6 : rR ^ 6 ≤ ((nmulUp (nmulUp (nmulUp (nmulUp (nmulUp r r) r) r) r) r : ℕ) : ℝ) / S := by
    calc rR ^ 6 = rR ^ 5 * rR := by ring
      _ ≤ _ * rR := mul_le_mul_of_nonneg_right hr5 hr0
      _ ≤ _ := le_nmulUp _ _
  have hterm : ∀ (c : SN) (k : ℕ) (rk : ℕ), rR ^ k ≤ (rk : ℝ) / S →
      |c.toReal * t ^ k| ≤ ((nmulUp c.mag rk : ℕ) : ℝ) / S := by
    intro c k rk hrk
    rw [abs_mul, abs_pow, SN.abs_toReal]
    exact (mul_le_mul_of_nonneg_left ((hpow k).trans hrk)
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp c.mag rk)
  have h0 : |m.c0.toReal| ≤ (m.c0.mag : ℝ) / S := le_of_eq (SN.abs_toReal _)
  have h1 := hterm m.c1 1 r (by rw [pow_one])
  have h2 := hterm m.c2 2 _ hr2
  have h3 := hterm m.c3 3 _ hr3
  have h4 := hterm m.c4 4 _ hr4
  have h5 := hterm m.c5 5 _ hr5
  have h6 := hterm m.c6 6 _ hr6
  unfold poly polyBound
  simp only [Nat.add_eq, Nat.cast_add, add_div]
  have habs : |m.c0.toReal + m.c1.toReal * t + m.c2.toReal * t ^ 2 + m.c3.toReal * t ^ 3 +
      m.c4.toReal * t ^ 4 + m.c5.toReal * t ^ 5 + m.c6.toReal * t ^ 6| ≤
      |m.c0.toReal| + |m.c1.toReal * t| + |m.c2.toReal * t ^ 2| + |m.c3.toReal * t ^ 3| +
      |m.c4.toReal * t ^ 4| + |m.c5.toReal * t ^ 5| + |m.c6.toReal * t ^ 6| := by
    refine (abs_add_le _ _).trans (add_le_add ?_ le_rfl)
    refine (abs_add_le _ _).trans (add_le_add ?_ le_rfl)
    refine (abs_add_le _ _).trans (add_le_add ?_ le_rfl)
    refine (abs_add_le _ _).trans (add_le_add ?_ le_rfl)
    refine (abs_add_le _ _).trans (add_le_add ?_ le_rfl)
    exact abs_add_le _ _
  simp only [pow_one] at h1
  linarith

theorem abs_valid_le {m : TM6} {s0 : ℝ} {r : ℕ} {f : ℝ → ℝ}
    (hm : m.Valid s0 ((r : ℝ) / S) f) {t : ℝ} (ht : |t| ≤ (r : ℝ) / S) :
    |f (s0 + t)| ≤ (m.bound r : ℝ) / S := by
  have h1 := hm t ht
  have h2 := abs_poly_le m r ht
  have h3 : |f (s0 + t)| ≤ |f (s0 + t) - m.poly t| + |m.poly t| := by
    simpa [sub_add_cancel] using abs_add_le (f (s0 + t) - m.poly t) (m.poly t)
  unfold bound
  simp only [Nat.add_eq, Nat.cast_add, add_div]
  linarith

def scale (k : SN) (m : TM6) : TM6 :=
  ⟨SN.mulTrunc k m.c0, SN.mulTrunc k m.c1, SN.mulTrunc k m.c2, SN.mulTrunc k m.c3,
   SN.mulTrunc k m.c4, SN.mulTrunc k m.c5, SN.mulTrunc k m.c6,
   Nat.add (nmulUp k.mag m.err) 7⟩

theorem valid_scale {k : SN} {m : TM6} {s0 : ℝ} {r : ℝ} {f : ℝ → ℝ}
    (hr : r ≤ 1) (hm : m.Valid s0 r f) :
    (scale k m).Valid s0 r (fun x => k.toReal * f x) := by
  intro t ht
  have ht1 : |t| ≤ 1 := ht.trans hr
  have htp : ∀ n, |t ^ n| ≤ 1 := fun n => by rw [abs_pow]; exact pow_le_one₀ (abs_nonneg t) ht1
  have hdiff : k.toReal * f (s0 + t) - (scale k m).poly t =
      k.toReal * (f (s0 + t) - m.poly t) +
      ((k.toReal * m.c0.toReal - (SN.mulTrunc k m.c0).toReal) +
       (k.toReal * m.c1.toReal - (SN.mulTrunc k m.c1).toReal) * t +
       (k.toReal * m.c2.toReal - (SN.mulTrunc k m.c2).toReal) * t ^ 2 +
       (k.toReal * m.c3.toReal - (SN.mulTrunc k m.c3).toReal) * t ^ 3 +
       (k.toReal * m.c4.toReal - (SN.mulTrunc k m.c4).toReal) * t ^ 4 +
       (k.toReal * m.c5.toReal - (SN.mulTrunc k m.c5).toReal) * t ^ 5 +
       (k.toReal * m.c6.toReal - (SN.mulTrunc k m.c6).toReal) * t ^ 6) := by
    simp only [scale, poly]; ring
  rw [hdiff]
  have hmain : |k.toReal * (f (s0 + t) - m.poly t)| ≤ ((nmulUp k.mag m.err : ℕ) : ℝ) / S := by
    rw [abs_mul, SN.abs_toReal]
    exact (mul_le_mul_of_nonneg_left (hm t ht) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp k.mag m.err)
  have hmul : ∀ (c : SN) (n : ℕ), |(k.toReal * c.toReal - (SN.mulTrunc k c).toReal) * t ^ n| ≤ 1 / S := by
    intro c n; rw [abs_mul]
    calc _ ≤ (1 / (S : ℝ)) * 1 := mul_le_mul (SN.abs_mulTrunc_sub k c) (htp n) (abs_nonneg _) (by positivity)
      _ = 1 / S := mul_one _
  have h0 := SN.abs_mulTrunc_sub k m.c0
  have h1 : |(k.toReal * m.c1.toReal - (SN.mulTrunc k m.c1).toReal) * t| ≤ 1 / S := by
    simpa using hmul m.c1 1
  have h2 := hmul m.c2 2; have h3 := hmul m.c3 3
  have h4 := hmul m.c4 4; have h5 := hmul m.c5 5; have h6 := hmul m.c6 6
  have htot : ((Nat.add (nmulUp k.mag m.err) 7 : ℕ) : ℝ) / S =
      ((nmulUp k.mag m.err : ℕ) : ℝ) / S + 7 / S := by
    simp only [Nat.add_eq, Nat.cast_add, add_div]; norm_num
  rw [show ((scale k m).err : ℝ) / S = ((Nat.add (nmulUp k.mag m.err) 7 : ℕ) : ℝ) / S from rfl, htot]
  refine (abs_add_le _ _).trans ?_
  set e0 := k.toReal * m.c0.toReal - (SN.mulTrunc k m.c0).toReal
  set e1 := (k.toReal * m.c1.toReal - (SN.mulTrunc k m.c1).toReal) * t
  set e2 := (k.toReal * m.c2.toReal - (SN.mulTrunc k m.c2).toReal) * t ^ 2
  set e3 := (k.toReal * m.c3.toReal - (SN.mulTrunc k m.c3).toReal) * t ^ 3
  set e4 := (k.toReal * m.c4.toReal - (SN.mulTrunc k m.c4).toReal) * t ^ 4
  set e5 := (k.toReal * m.c5.toReal - (SN.mulTrunc k m.c5).toReal) * t ^ 5
  set e6 := (k.toReal * m.c6.toReal - (SN.mulTrunc k m.c6).toReal) * t ^ 6
  have hsum : |e0 + e1 + e2 + e3 + e4 + e5 + e6| ≤ 7 / (S : ℝ) := by
    have ha := abs_add_le (e0 + e1 + e2 + e3 + e4 + e5) e6
    have hb := abs_add_le (e0 + e1 + e2 + e3 + e4) e5
    have hc := abs_add_le (e0 + e1 + e2 + e3) e4
    have hd := abs_add_le (e0 + e1 + e2) e3
    have he := abs_add_le (e0 + e1) e2
    have hf := abs_add_le e0 e1
    have h7 : (7 : ℝ) / S = 1 / S + 1 / S + 1 / S + 1 / S + 1 / S + 1 / S + 1 / S := by ring
    linarith
  linarith

def scaleErr (k : SN) (ke : ℕ) (r : ℕ) (m : TM6) : TM6 :=
  let s := scale k m
  ⟨s.c0, s.c1, s.c2, s.c3, s.c4, s.c5, s.c6, Nat.add s.err (nmulUp ke (bound m r))⟩

theorem valid_scaleErr {c : ℝ} {k : SN} {ke r : ℕ} {m : TM6} {s0 : ℝ} {f : ℝ → ℝ}
    (hr : (r : ℝ) / S ≤ 1) (hc : |c - k.toReal| ≤ (ke : ℝ) / S)
    (hm : m.Valid s0 ((r : ℝ) / S) f) :
    (scaleErr k ke r m).Valid s0 ((r : ℝ) / S) (fun x => c * f x) := by
  intro t ht
  have h1 := valid_scale (k := k) hr hm t ht
  have h2 := abs_valid_le hm ht
  unfold scaleErr
  have hpoly : (TM6.mk (scale k m).c0 (scale k m).c1 (scale k m).c2 (scale k m).c3
      (scale k m).c4 (scale k m).c5 (scale k m).c6
      (Nat.add (scale k m).err (nmulUp ke (bound m r)))).poly t = (scale k m).poly t := rfl
  dsimp only
  rw [hpoly]
  have h3 : c * f (s0 + t) - (scale k m).poly t =
      (k.toReal * f (s0 + t) - (scale k m).poly t) + (c - k.toReal) * f (s0 + t) := by ring
  rw [h3]
  have h4 : |(c - k.toReal) * f (s0 + t)| ≤ ((nmulUp ke (bound m r) : ℕ) : ℝ) / S := by
    rw [abs_mul]
    exact (mul_le_mul hc h2 (abs_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp ke (bound m r))
  have herr : ((Nat.add (scale k m).err (nmulUp ke (bound m r)) : ℕ) : ℝ) / S =
      ((scale k m).err : ℝ) / S + ((nmulUp ke (bound m r) : ℕ) : ℝ) / S := by
    simp only [Nat.add_eq, Nat.cast_add, add_div]
  rw [herr]
  exact (abs_add_le _ _).trans (add_le_add h1 h4)

def divNat (m : TM6) (d : ℕ) : TM6 :=
  ⟨SN.divNatTrunc m.c0 d, SN.divNatTrunc m.c1 d, SN.divNatTrunc m.c2 d,
   SN.divNatTrunc m.c3 d, SN.divNatTrunc m.c4 d, SN.divNatTrunc m.c5 d,
   SN.divNatTrunc m.c6 d, Nat.add (ndivUp m.err d) 7⟩

theorem valid_divNat {m : TM6} {d : ℕ} {s0 r : ℝ} {f : ℝ → ℝ}
    (hd : 0 < d) (hr : r ≤ 1) (hm : m.Valid s0 r f) :
    (divNat m d).Valid s0 r (fun x => f x / (d : ℝ)) := by
  intro t ht
  have ht1 : |t| ≤ 1 := ht.trans hr
  have htp : ∀ n, |t ^ n| ≤ 1 := fun n => by rw [abs_pow]; exact pow_le_one₀ (abs_nonneg t) ht1
  have hdiff : f (s0 + t) / (d : ℝ) - (divNat m d).poly t =
      (f (s0 + t) - m.poly t) / (d : ℝ) +
      ((m.c0.toReal / d - (SN.divNatTrunc m.c0 d).toReal) +
       (m.c1.toReal / d - (SN.divNatTrunc m.c1 d).toReal) * t +
       (m.c2.toReal / d - (SN.divNatTrunc m.c2 d).toReal) * t ^ 2 +
       (m.c3.toReal / d - (SN.divNatTrunc m.c3 d).toReal) * t ^ 3 +
       (m.c4.toReal / d - (SN.divNatTrunc m.c4 d).toReal) * t ^ 4 +
       (m.c5.toReal / d - (SN.divNatTrunc m.c5 d).toReal) * t ^ 5 +
       (m.c6.toReal / d - (SN.divNatTrunc m.c6 d).toReal) * t ^ 6) := by
    simp only [divNat, poly]; ring
  rw [hdiff]
  have hmain : |(f (s0 + t) - m.poly t) / (d : ℝ)| ≤ ((ndivUp m.err d : ℕ) : ℝ) / S := by
    rw [abs_div, abs_of_pos (Nat.cast_pos.mpr hd : (0 : ℝ) < (d : ℝ))]
    exact (div_le_div_of_nonneg_right (hm t ht) (Nat.cast_nonneg d)).trans (le_ndivUp m.err hd)
  have hdv : ∀ (c : SN) (n : ℕ), |(c.toReal / (d : ℝ) - (SN.divNatTrunc c d).toReal) * t ^ n| ≤ 1 / S := by
    intro c n; rw [abs_mul]
    calc _ ≤ (1 / (S : ℝ)) * 1 := mul_le_mul (SN.abs_divNatTrunc_sub c hd) (htp n) (abs_nonneg _) (by positivity)
      _ = 1 / S := mul_one _
  have h0 := SN.abs_divNatTrunc_sub m.c0 hd
  have h1 : |(m.c1.toReal / d - (SN.divNatTrunc m.c1 d).toReal) * t| ≤ 1 / S := by simpa using hdv m.c1 1
  have h2 := hdv m.c2 2; have h3 := hdv m.c3 3
  have h4 := hdv m.c4 4; have h5 := hdv m.c5 5; have h6 := hdv m.c6 6
  have htot : ((Nat.add (ndivUp m.err d) 7 : ℕ) : ℝ) / S =
      ((ndivUp m.err d : ℕ) : ℝ) / S + 7 / S := by
    simp only [Nat.add_eq, Nat.cast_add, add_div]; norm_num
  rw [show ((divNat m d).err : ℝ) / S = ((Nat.add (ndivUp m.err d) 7 : ℕ) : ℝ) / S from rfl, htot]
  refine (abs_add_le _ _).trans ?_
  set e0 := m.c0.toReal / (d : ℝ) - (SN.divNatTrunc m.c0 d).toReal
  set e1 := (m.c1.toReal / (d : ℝ) - (SN.divNatTrunc m.c1 d).toReal) * t
  set e2 := (m.c2.toReal / (d : ℝ) - (SN.divNatTrunc m.c2 d).toReal) * t ^ 2
  set e3 := (m.c3.toReal / (d : ℝ) - (SN.divNatTrunc m.c3 d).toReal) * t ^ 3
  set e4 := (m.c4.toReal / (d : ℝ) - (SN.divNatTrunc m.c4 d).toReal) * t ^ 4
  set e5 := (m.c5.toReal / (d : ℝ) - (SN.divNatTrunc m.c5 d).toReal) * t ^ 5
  set e6 := (m.c6.toReal / (d : ℝ) - (SN.divNatTrunc m.c6 d).toReal) * t ^ 6
  have hsum : |e0 + e1 + e2 + e3 + e4 + e5 + e6| ≤ 7 / (S : ℝ) := by
    have ha := abs_add_le (e0 + e1 + e2 + e3 + e4 + e5) e6
    have hb := abs_add_le (e0 + e1 + e2 + e3 + e4) e5
    have hc := abs_add_le (e0 + e1 + e2 + e3) e4
    have hd1 := abs_add_le (e0 + e1 + e2) e3
    have he := abs_add_le (e0 + e1) e2
    have hf := abs_add_le e0 e1
    have h7 : (7 : ℝ) / S = 1 / S + 1 / S + 1 / S + 1 / S + 1 / S + 1 / S + 1 / S := by ring
    linarith
  linarith

def mulTail (r : ℕ) (a b : TM6) : ℕ :=
  let r2 := nmulUp r r
  let r4 := nmulUp r2 r2
  let r6 := nmulUp r4 r2
  let r7 := nmulUp r6 r
  let r8 := nmulUp r4 r4
  let r9 := nmulUp r8 r
  let r10 := nmulUp r8 r2
  let r11 := nmulUp r10 r
  let r12 := nmulUp r6 r6
  let t7 := Nat.add (Nat.add (Nat.add (Nat.add (Nat.add (nmulUp a.c1.mag b.c6.mag) (nmulUp a.c2.mag b.c5.mag))
              (nmulUp a.c3.mag b.c4.mag)) (nmulUp a.c4.mag b.c3.mag))
              (nmulUp a.c5.mag b.c2.mag)) (nmulUp a.c6.mag b.c1.mag)
  let t8 := Nat.add (Nat.add (Nat.add (Nat.add (nmulUp a.c2.mag b.c6.mag) (nmulUp a.c3.mag b.c5.mag))
              (nmulUp a.c4.mag b.c4.mag)) (nmulUp a.c5.mag b.c3.mag)) (nmulUp a.c6.mag b.c2.mag)
  let t9 := Nat.add (Nat.add (Nat.add (nmulUp a.c3.mag b.c6.mag) (nmulUp a.c4.mag b.c5.mag))
              (nmulUp a.c5.mag b.c4.mag)) (nmulUp a.c6.mag b.c3.mag)
  let t10 := Nat.add (Nat.add (nmulUp a.c4.mag b.c6.mag) (nmulUp a.c5.mag b.c5.mag)) (nmulUp a.c6.mag b.c4.mag)
  let t11 := Nat.add (nmulUp a.c5.mag b.c6.mag) (nmulUp a.c6.mag b.c5.mag)
  let t12 := nmulUp a.c6.mag b.c6.mag
  Nat.add (Nat.add (Nat.add (Nat.add (Nat.add (nmulUp t7 r7) (nmulUp t8 r8))
    (nmulUp t9 r9)) (nmulUp t10 r10)) (nmulUp t11 r11)) (nmulUp t12 r12)

def mul (r : ℕ) (a b : TM6) : TM6 :=
  let c0 := SN.mulTrunc a.c0 b.c0
  let c1 := SN.add (SN.mulTrunc a.c0 b.c1) (SN.mulTrunc a.c1 b.c0)
  let c2 := SN.add (SN.add (SN.mulTrunc a.c0 b.c2) (SN.mulTrunc a.c1 b.c1)) (SN.mulTrunc a.c2 b.c0)
  let c3 := SN.add (SN.add (SN.add (SN.mulTrunc a.c0 b.c3) (SN.mulTrunc a.c1 b.c2))
              (SN.mulTrunc a.c2 b.c1)) (SN.mulTrunc a.c3 b.c0)
  let c4 := SN.add (SN.add (SN.add (SN.add (SN.mulTrunc a.c0 b.c4) (SN.mulTrunc a.c1 b.c3))
              (SN.mulTrunc a.c2 b.c2)) (SN.mulTrunc a.c3 b.c1)) (SN.mulTrunc a.c4 b.c0)
  let c5 := SN.add (SN.add (SN.add (SN.add (SN.add (SN.mulTrunc a.c0 b.c5) (SN.mulTrunc a.c1 b.c4))
              (SN.mulTrunc a.c2 b.c3)) (SN.mulTrunc a.c3 b.c2)) (SN.mulTrunc a.c4 b.c1)) (SN.mulTrunc a.c5 b.c0)
  let c6 := SN.add (SN.add (SN.add (SN.add (SN.add (SN.add (SN.mulTrunc a.c0 b.c6) (SN.mulTrunc a.c1 b.c5))
              (SN.mulTrunc a.c2 b.c4)) (SN.mulTrunc a.c3 b.c3)) (SN.mulTrunc a.c4 b.c2))
              (SN.mulTrunc a.c5 b.c1)) (SN.mulTrunc a.c6 b.c0)
  let ba := polyBound a r
  let bb := polyBound b r
  let err := Nat.add (Nat.add (Nat.add (Nat.add (mulTail r a b) 28) (nmulUp a.err bb)) (nmulUp b.err ba)) (nmulUp a.err b.err)
  ⟨c0, c1, c2, c3, c4, c5, c6, err⟩

set_option maxHeartbeats 800000 in
theorem valid_mul {r : ℕ} {a b : TM6} {s0 : ℝ} {f g : ℝ → ℝ}
    (hr : (r : ℝ) / S ≤ 1)
    (ha : a.Valid s0 ((r : ℝ) / S) f) (hb : b.Valid s0 ((r : ℝ) / S) g) :
    (mul r a b).Valid s0 ((r : ℝ) / S) (fun x => f x * g x) := by
  intro t ht
  set rR : ℝ := (r : ℝ) / S
  have hr0 : 0 ≤ rR := div_nonneg (Nat.cast_nonneg _) S_pos.le
  have ht1 : |t| ≤ 1 := ht.trans hr
  have htp1 : ∀ n, |t| ^ n ≤ 1 := fun n => pow_le_one₀ (abs_nonneg t) ht1
  have hpr : ∀ n, |t| ^ n ≤ rR ^ n := fun n => pow_le_pow_left₀ (abs_nonneg t) ht n
  set r2 := nmulUp r r; set r4 := nmulUp r2 r2; set r6 := nmulUp r4 r2
  set r7 := nmulUp r6 r; set r8 := nmulUp r4 r4; set r9 := nmulUp r8 r
  set r10 := nmulUp r8 r2; set r11 := nmulUp r10 r; set r12 := nmulUp r6 r6
  have hr2 : rR ^ 2 ≤ (r2 : ℝ) / S := by simpa [sq] using le_nmulUp r r
  have hr4 : rR ^ 4 ≤ (r4 : ℝ) / S := by
    calc rR ^ 4 = rR ^ 2 * rR ^ 2 := by ring
      _ ≤ _ * _ := mul_le_mul hr2 hr2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      _ ≤ _ := le_nmulUp r2 r2
  have hr6 : rR ^ 6 ≤ (r6 : ℝ) / S := by
    calc rR ^ 6 = rR ^ 4 * rR ^ 2 := by ring
      _ ≤ _ * _ := mul_le_mul hr4 hr2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      _ ≤ _ := le_nmulUp r4 r2
  have hr7 : rR ^ 7 ≤ (r7 : ℝ) / S := by
    calc rR ^ 7 = rR ^ 6 * rR := by ring
      _ ≤ _ * rR := mul_le_mul_of_nonneg_right hr6 hr0
      _ ≤ _ := le_nmulUp r6 r
  have hr8 : rR ^ 8 ≤ (r8 : ℝ) / S := by
    calc rR ^ 8 = rR ^ 4 * rR ^ 4 := by ring
      _ ≤ _ * _ := mul_le_mul hr4 hr4 (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      _ ≤ _ := le_nmulUp r4 r4
  have hr9 : rR ^ 9 ≤ (r9 : ℝ) / S := by
    calc rR ^ 9 = rR ^ 8 * rR := by ring
      _ ≤ _ * rR := mul_le_mul_of_nonneg_right hr8 hr0
      _ ≤ _ := le_nmulUp r8 r
  have hr10 : rR ^ 10 ≤ (r10 : ℝ) / S := by
    calc rR ^ 10 = rR ^ 8 * rR ^ 2 := by ring
      _ ≤ _ * _ := mul_le_mul hr8 hr2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      _ ≤ _ := le_nmulUp r8 r2
  have hr11 : rR ^ 11 ≤ (r11 : ℝ) / S := by
    calc rR ^ 11 = rR ^ 10 * rR := by ring
      _ ≤ _ * rR := mul_le_mul_of_nonneg_right hr10 hr0
      _ ≤ _ := le_nmulUp r10 r
  have hr12 : rR ^ 12 ≤ (r12 : ℝ) / S := by
    calc rR ^ 12 = rR ^ 6 * rR ^ 6 := by ring
      _ ≤ _ * _ := mul_le_mul hr6 hr6 (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
      _ ≤ _ := le_nmulUp r6 r6
  have hfg : f (s0 + t) * g (s0 + t) - (mul r a b).poly t =
      (a.poly t * b.poly t - (mul r a b).poly t) +
      (f (s0 + t) - a.poly t) * b.poly t +
      (g (s0 + t) - b.poly t) * a.poly t +
      (f (s0 + t) - a.poly t) * (g (s0 + t) - b.poly t) := by ring
  have he1 : |(f (s0 + t) - a.poly t) * b.poly t| ≤ ((nmulUp a.err (polyBound b r) : ℕ) : ℝ) / S := by
    rw [abs_mul]
    exact (mul_le_mul (ha t ht) (abs_poly_le b r ht) (abs_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp a.err (polyBound b r))
  have he2 : |(g (s0 + t) - b.poly t) * a.poly t| ≤ ((nmulUp b.err (polyBound a r) : ℕ) : ℝ) / S := by
    rw [abs_mul]
    exact (mul_le_mul (hb t ht) (abs_poly_le a r ht) (abs_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp b.err (polyBound a r))
  have he3 : |(f (s0 + t) - a.poly t) * (g (s0 + t) - b.poly t)| ≤ ((nmulUp a.err b.err : ℕ) : ℝ) / S := by
    rw [abs_mul]
    exact (mul_le_mul (ha t ht) (hb t ht) (abs_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp a.err b.err)
  have hd : ∀ (x y : SN) (n : ℕ), |(x.toReal * y.toReal - (SN.mulTrunc x y).toReal) * t ^ n| ≤ 1 / S := by
    intro x y n; rw [abs_mul, abs_pow]
    calc _ ≤ (1 / (S : ℝ)) * 1 := mul_le_mul (SN.abs_mulTrunc_sub x y) (htp1 n) (pow_nonneg (abs_nonneg t) n) (by positivity)
      _ = 1 / S := mul_one _
  have hprod : ∀ (x y : SN), |x.toReal * y.toReal| ≤ ((nmulUp x.mag y.mag : ℕ) : ℝ) / S := by
    intro x y; rw [abs_mul, SN.abs_toReal, SN.abs_toReal]; exact le_nmulUp x.mag y.mag
  set D := fun (x y : SN) => x.toReal * y.toReal - (SN.mulTrunc x y).toReal
  set R0 := D a.c0 b.c0
  set R1 := (D a.c0 b.c1 + D a.c1 b.c0) * t
  set R2 := (D a.c0 b.c2 + D a.c1 b.c1 + D a.c2 b.c0) * t ^ 2
  set R3 := (D a.c0 b.c3 + D a.c1 b.c2 + D a.c2 b.c1 + D a.c3 b.c0) * t ^ 3
  set R4 := (D a.c0 b.c4 + D a.c1 b.c3 + D a.c2 b.c2 + D a.c3 b.c1 + D a.c4 b.c0) * t ^ 4
  set R5 := (D a.c0 b.c5 + D a.c1 b.c4 + D a.c2 b.c3 + D a.c3 b.c2 + D a.c4 b.c1 + D a.c5 b.c0) * t ^ 5
  set R6 := (D a.c0 b.c6 + D a.c1 b.c5 + D a.c2 b.c4 + D a.c3 b.c3 + D a.c4 b.c2 + D a.c5 b.c1 + D a.c6 b.c0) * t ^ 6
  set T7 := (a.c1.toReal * b.c6.toReal + a.c2.toReal * b.c5.toReal + a.c3.toReal * b.c4.toReal +
             a.c4.toReal * b.c3.toReal + a.c5.toReal * b.c2.toReal + a.c6.toReal * b.c1.toReal) * t ^ 7
  set T8 := (a.c2.toReal * b.c6.toReal + a.c3.toReal * b.c5.toReal + a.c4.toReal * b.c4.toReal +
             a.c5.toReal * b.c3.toReal + a.c6.toReal * b.c2.toReal) * t ^ 8
  set T9 := (a.c3.toReal * b.c6.toReal + a.c4.toReal * b.c5.toReal + a.c5.toReal * b.c4.toReal +
             a.c6.toReal * b.c3.toReal) * t ^ 9
  set T10 := (a.c4.toReal * b.c6.toReal + a.c5.toReal * b.c5.toReal + a.c6.toReal * b.c4.toReal) * t ^ 10
  set T11 := (a.c5.toReal * b.c6.toReal + a.c6.toReal * b.c5.toReal) * t ^ 11
  set T12 := (a.c6.toReal * b.c6.toReal) * t ^ 12
  have hpoly_eq : a.poly t * b.poly t - (mul r a b).poly t =
      (R0 + R1 + R2 + R3 + R4 + R5 + R6) + (T7 + T8 + T9 + T10 + T11 + T12) := by
    simp only [R0, R1, R2, R3, R4, R5, R6, T7, T8, T9, T10, T11, T12, D, mul, poly, SN.toReal_add]
    ring
  have hR_le : |R0 + R1 + R2 + R3 + R4 + R5 + R6| ≤ (28 : ℝ) / S := by
    have b0 : |R0| ≤ 1 / S := SN.abs_mulTrunc_sub a.c0 b.c0
    have b1 : |R1| ≤ 2 / S := by
      have h1a : |D a.c0 b.c1 * t| ≤ 1 / S := by simpa [D] using hd a.c0 b.c1 1
      have h1b : |D a.c1 b.c0 * t| ≤ 1 / S := by simpa [D] using hd a.c1 b.c0 1
      rw [show R1 = D a.c0 b.c1 * t + D a.c1 b.c0 * t by ring]
      have h2s : (2 : ℝ) / S = 1 / S + 1 / S := by ring
      exact (abs_add_le _ _).trans (by linarith)
    have b2 : |R2| ≤ 3 / S := by
      rw [show R2 = D a.c0 b.c2 * t^2 + D a.c1 b.c1 * t^2 + D a.c2 b.c0 * t^2 by ring]
      have := abs_add_le (D a.c0 b.c2 * t^2 + D a.c1 b.c1 * t^2) (D a.c2 b.c0 * t^2)
      have := abs_add_le (D a.c0 b.c2 * t^2) (D a.c1 b.c1 * t^2)
      have h3s : (3 : ℝ) / S = 1 / S + 1 / S + 1 / S := by ring
      linarith [hd a.c0 b.c2 2, hd a.c1 b.c1 2, hd a.c2 b.c0 2]
    have b3 : |R3| ≤ 4 / S := by
      rw [show R3 = D a.c0 b.c3 * t^3 + D a.c1 b.c2 * t^3 + D a.c2 b.c1 * t^3 + D a.c3 b.c0 * t^3 by ring]
      have := abs_add_le (D a.c0 b.c3 * t^3 + D a.c1 b.c2 * t^3 + D a.c2 b.c1 * t^3) (D a.c3 b.c0 * t^3)
      have := abs_add_le (D a.c0 b.c3 * t^3 + D a.c1 b.c2 * t^3) (D a.c2 b.c1 * t^3)
      have := abs_add_le (D a.c0 b.c3 * t^3) (D a.c1 b.c2 * t^3)
      have h4s : (4 : ℝ) / S = 1 / S + 1 / S + 1 / S + 1 / S := by ring
      linarith [hd a.c0 b.c3 3, hd a.c1 b.c2 3, hd a.c2 b.c1 3, hd a.c3 b.c0 3]
    have b4 : |R4| ≤ 5 / S := by
      rw [show R4 = D a.c0 b.c4 * t^4 + D a.c1 b.c3 * t^4 + D a.c2 b.c2 * t^4 + D a.c3 b.c1 * t^4 + D a.c4 b.c0 * t^4 by ring]
      have := abs_add_le (D a.c0 b.c4 * t^4 + D a.c1 b.c3 * t^4 + D a.c2 b.c2 * t^4 + D a.c3 b.c1 * t^4) (D a.c4 b.c0 * t^4)
      have := abs_add_le (D a.c0 b.c4 * t^4 + D a.c1 b.c3 * t^4 + D a.c2 b.c2 * t^4) (D a.c3 b.c1 * t^4)
      have := abs_add_le (D a.c0 b.c4 * t^4 + D a.c1 b.c3 * t^4) (D a.c2 b.c2 * t^4)
      have := abs_add_le (D a.c0 b.c4 * t^4) (D a.c1 b.c3 * t^4)
      have h5s : (5 : ℝ) / S = 1 / S + 1 / S + 1 / S + 1 / S + 1 / S := by ring
      linarith [hd a.c0 b.c4 4, hd a.c1 b.c3 4, hd a.c2 b.c2 4, hd a.c3 b.c1 4, hd a.c4 b.c0 4]
    have b5 : |R5| ≤ 6 / S := by
      rw [show R5 = D a.c0 b.c5 * t^5 + D a.c1 b.c4 * t^5 + D a.c2 b.c3 * t^5 + D a.c3 b.c2 * t^5 + D a.c4 b.c1 * t^5 + D a.c5 b.c0 * t^5 by ring]
      have := abs_add_le (D a.c0 b.c5 * t^5 + D a.c1 b.c4 * t^5 + D a.c2 b.c3 * t^5 + D a.c3 b.c2 * t^5 + D a.c4 b.c1 * t^5) (D a.c5 b.c0 * t^5)
      have := abs_add_le (D a.c0 b.c5 * t^5 + D a.c1 b.c4 * t^5 + D a.c2 b.c3 * t^5 + D a.c3 b.c2 * t^5) (D a.c4 b.c1 * t^5)
      have := abs_add_le (D a.c0 b.c5 * t^5 + D a.c1 b.c4 * t^5 + D a.c2 b.c3 * t^5) (D a.c3 b.c2 * t^5)
      have := abs_add_le (D a.c0 b.c5 * t^5 + D a.c1 b.c4 * t^5) (D a.c2 b.c3 * t^5)
      have := abs_add_le (D a.c0 b.c5 * t^5) (D a.c1 b.c4 * t^5)
      have h6s : (6 : ℝ) / S = 1 / S + 1 / S + 1 / S + 1 / S + 1 / S + 1 / S := by ring
      linarith [hd a.c0 b.c5 5, hd a.c1 b.c4 5, hd a.c2 b.c3 5, hd a.c3 b.c2 5, hd a.c4 b.c1 5, hd a.c5 b.c0 5]
    have b6 : |R6| ≤ 7 / S := by
      rw [show R6 = D a.c0 b.c6 * t^6 + D a.c1 b.c5 * t^6 + D a.c2 b.c4 * t^6 + D a.c3 b.c3 * t^6 + D a.c4 b.c2 * t^6 + D a.c5 b.c1 * t^6 + D a.c6 b.c0 * t^6 by ring]
      have := abs_add_le (D a.c0 b.c6 * t^6 + D a.c1 b.c5 * t^6 + D a.c2 b.c4 * t^6 + D a.c3 b.c3 * t^6 + D a.c4 b.c2 * t^6 + D a.c5 b.c1 * t^6) (D a.c6 b.c0 * t^6)
      have := abs_add_le (D a.c0 b.c6 * t^6 + D a.c1 b.c5 * t^6 + D a.c2 b.c4 * t^6 + D a.c3 b.c3 * t^6 + D a.c4 b.c2 * t^6) (D a.c5 b.c1 * t^6)
      have := abs_add_le (D a.c0 b.c6 * t^6 + D a.c1 b.c5 * t^6 + D a.c2 b.c4 * t^6 + D a.c3 b.c3 * t^6) (D a.c4 b.c2 * t^6)
      have := abs_add_le (D a.c0 b.c6 * t^6 + D a.c1 b.c5 * t^6 + D a.c2 b.c4 * t^6) (D a.c3 b.c3 * t^6)
      have := abs_add_le (D a.c0 b.c6 * t^6 + D a.c1 b.c5 * t^6) (D a.c2 b.c4 * t^6)
      have := abs_add_le (D a.c0 b.c6 * t^6) (D a.c1 b.c5 * t^6)
      have h7s : (7 : ℝ) / S = 1 / S + 1 / S + 1 / S + 1 / S + 1 / S + 1 / S + 1 / S := by ring
      linarith [hd a.c0 b.c6 6, hd a.c1 b.c5 6, hd a.c2 b.c4 6, hd a.c3 b.c3 6, hd a.c4 b.c2 6, hd a.c5 b.c1 6, hd a.c6 b.c0 6]
    have := abs_add_le (R0 + R1 + R2 + R3 + R4 + R5) R6
    have := abs_add_le (R0 + R1 + R2 + R3 + R4) R5
    have := abs_add_le (R0 + R1 + R2 + R3) R4
    have := abs_add_le (R0 + R1 + R2) R3
    have := abs_add_le (R0 + R1) R2
    have := abs_add_le R0 R1
    have h28 : (28 : ℝ) / S = 1 / S + 2 / S + 3 / S + 4 / S + 5 / S + 6 / S + 7 / S := by ring
    linarith
  set t7 := Nat.add (Nat.add (Nat.add (Nat.add (Nat.add (nmulUp a.c1.mag b.c6.mag) (nmulUp a.c2.mag b.c5.mag))
              (nmulUp a.c3.mag b.c4.mag)) (nmulUp a.c4.mag b.c3.mag))
              (nmulUp a.c5.mag b.c2.mag)) (nmulUp a.c6.mag b.c1.mag)
  set t8 := Nat.add (Nat.add (Nat.add (Nat.add (nmulUp a.c2.mag b.c6.mag) (nmulUp a.c3.mag b.c5.mag))
              (nmulUp a.c4.mag b.c4.mag)) (nmulUp a.c5.mag b.c3.mag)) (nmulUp a.c6.mag b.c2.mag)
  set t9 := Nat.add (Nat.add (Nat.add (nmulUp a.c3.mag b.c6.mag) (nmulUp a.c4.mag b.c5.mag))
              (nmulUp a.c5.mag b.c4.mag)) (nmulUp a.c6.mag b.c3.mag)
  set t10 := Nat.add (Nat.add (nmulUp a.c4.mag b.c6.mag) (nmulUp a.c5.mag b.c5.mag)) (nmulUp a.c6.mag b.c4.mag)
  set t11 := Nat.add (nmulUp a.c5.mag b.c6.mag) (nmulUp a.c6.mag b.c5.mag)
  set t12 := nmulUp a.c6.mag b.c6.mag
  have hT7 : |T7| ≤ ((nmulUp t7 r7 : ℕ) : ℝ) / S := by
    rw [show T7 = _ * t^7 from rfl, abs_mul, abs_pow]
    refine (mul_le_mul ?_ ((hpr 7).trans hr7) (pow_nonneg (abs_nonneg t) 7)
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp t7 r7)
    simp only [t7, Nat.add_eq, Nat.cast_add, add_div]
    have := abs_add_le (a.c1.toReal * b.c6.toReal + a.c2.toReal * b.c5.toReal + a.c3.toReal * b.c4.toReal + a.c4.toReal * b.c3.toReal + a.c5.toReal * b.c2.toReal) (a.c6.toReal * b.c1.toReal)
    have := abs_add_le (a.c1.toReal * b.c6.toReal + a.c2.toReal * b.c5.toReal + a.c3.toReal * b.c4.toReal + a.c4.toReal * b.c3.toReal) (a.c5.toReal * b.c2.toReal)
    have := abs_add_le (a.c1.toReal * b.c6.toReal + a.c2.toReal * b.c5.toReal + a.c3.toReal * b.c4.toReal) (a.c4.toReal * b.c3.toReal)
    have := abs_add_le (a.c1.toReal * b.c6.toReal + a.c2.toReal * b.c5.toReal) (a.c3.toReal * b.c4.toReal)
    have := abs_add_le (a.c1.toReal * b.c6.toReal) (a.c2.toReal * b.c5.toReal)
    linarith [hprod a.c1 b.c6, hprod a.c2 b.c5, hprod a.c3 b.c4, hprod a.c4 b.c3, hprod a.c5 b.c2, hprod a.c6 b.c1]
  have hT8 : |T8| ≤ ((nmulUp t8 r8 : ℕ) : ℝ) / S := by
    rw [show T8 = _ * t^8 from rfl, abs_mul, abs_pow]
    refine (mul_le_mul ?_ ((hpr 8).trans hr8) (pow_nonneg (abs_nonneg t) 8)
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp t8 r8)
    simp only [t8, Nat.add_eq, Nat.cast_add, add_div]
    have := abs_add_le (a.c2.toReal * b.c6.toReal + a.c3.toReal * b.c5.toReal + a.c4.toReal * b.c4.toReal + a.c5.toReal * b.c3.toReal) (a.c6.toReal * b.c2.toReal)
    have := abs_add_le (a.c2.toReal * b.c6.toReal + a.c3.toReal * b.c5.toReal + a.c4.toReal * b.c4.toReal) (a.c5.toReal * b.c3.toReal)
    have := abs_add_le (a.c2.toReal * b.c6.toReal + a.c3.toReal * b.c5.toReal) (a.c4.toReal * b.c4.toReal)
    have := abs_add_le (a.c2.toReal * b.c6.toReal) (a.c3.toReal * b.c5.toReal)
    linarith [hprod a.c2 b.c6, hprod a.c3 b.c5, hprod a.c4 b.c4, hprod a.c5 b.c3, hprod a.c6 b.c2]
  have hT9 : |T9| ≤ ((nmulUp t9 r9 : ℕ) : ℝ) / S := by
    rw [show T9 = _ * t^9 from rfl, abs_mul, abs_pow]
    refine (mul_le_mul ?_ ((hpr 9).trans hr9) (pow_nonneg (abs_nonneg t) 9)
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp t9 r9)
    simp only [t9, Nat.add_eq, Nat.cast_add, add_div]
    have := abs_add_le (a.c3.toReal * b.c6.toReal + a.c4.toReal * b.c5.toReal + a.c5.toReal * b.c4.toReal) (a.c6.toReal * b.c3.toReal)
    have := abs_add_le (a.c3.toReal * b.c6.toReal + a.c4.toReal * b.c5.toReal) (a.c5.toReal * b.c4.toReal)
    have := abs_add_le (a.c3.toReal * b.c6.toReal) (a.c4.toReal * b.c5.toReal)
    linarith [hprod a.c3 b.c6, hprod a.c4 b.c5, hprod a.c5 b.c4, hprod a.c6 b.c3]
  have hT10 : |T10| ≤ ((nmulUp t10 r10 : ℕ) : ℝ) / S := by
    rw [show T10 = _ * t^10 from rfl, abs_mul, abs_pow]
    refine (mul_le_mul ?_ ((hpr 10).trans hr10) (pow_nonneg (abs_nonneg t) 10)
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp t10 r10)
    simp only [t10, Nat.add_eq, Nat.cast_add, add_div]
    have := abs_add_le (a.c4.toReal * b.c6.toReal + a.c5.toReal * b.c5.toReal) (a.c6.toReal * b.c4.toReal)
    have := abs_add_le (a.c4.toReal * b.c6.toReal) (a.c5.toReal * b.c5.toReal)
    linarith [hprod a.c4 b.c6, hprod a.c5 b.c5, hprod a.c6 b.c4]
  have hT11 : |T11| ≤ ((nmulUp t11 r11 : ℕ) : ℝ) / S := by
    rw [show T11 = _ * t^11 from rfl, abs_mul, abs_pow]
    refine (mul_le_mul ?_ ((hpr 11).trans hr11) (pow_nonneg (abs_nonneg t) 11)
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp t11 r11)
    simp only [t11, Nat.add_eq, Nat.cast_add, add_div]
    exact (abs_add_le _ _).trans (add_le_add (hprod a.c5 b.c6) (hprod a.c6 b.c5))
  have hT12 : |T12| ≤ ((nmulUp t12 r12 : ℕ) : ℝ) / S := by
    rw [show T12 = _ * t^12 from rfl, abs_mul, abs_pow]
    exact (mul_le_mul (hprod a.c6 b.c6) ((hpr 12).trans hr12) (pow_nonneg (abs_nonneg t) 12)
      (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp t12 r12)
  rw [hfg, hpoly_eq]
  have hsum : |((R0 + R1 + R2 + R3 + R4 + R5 + R6) + (T7 + T8 + T9 + T10 + T11 + T12)) +
      (f (s0 + t) - a.poly t) * b.poly t + (g (s0 + t) - b.poly t) * a.poly t +
      (f (s0 + t) - a.poly t) * (g (s0 + t) - b.poly t)| ≤
      |R0 + R1 + R2 + R3 + R4 + R5 + R6| + (|T7| + |T8| + |T9| + |T10| + |T11| + |T12|) +
      |(f (s0 + t) - a.poly t) * b.poly t| + |(g (s0 + t) - b.poly t) * a.poly t| +
      |(f (s0 + t) - a.poly t) * (g (s0 + t) - b.poly t)| := by
    have := abs_add_le (((R0 + R1 + R2 + R3 + R4 + R5 + R6) + (T7 + T8 + T9 + T10 + T11 + T12)) +
      (f (s0 + t) - a.poly t) * b.poly t + (g (s0 + t) - b.poly t) * a.poly t)
      ((f (s0 + t) - a.poly t) * (g (s0 + t) - b.poly t))
    have := abs_add_le (((R0 + R1 + R2 + R3 + R4 + R5 + R6) + (T7 + T8 + T9 + T10 + T11 + T12)) +
      (f (s0 + t) - a.poly t) * b.poly t) ((g (s0 + t) - b.poly t) * a.poly t)
    have := abs_add_le ((R0 + R1 + R2 + R3 + R4 + R5 + R6) + (T7 + T8 + T9 + T10 + T11 + T12))
      ((f (s0 + t) - a.poly t) * b.poly t)
    have := abs_add_le (R0 + R1 + R2 + R3 + R4 + R5 + R6) (T7 + T8 + T9 + T10 + T11 + T12)
    have := abs_add_le (T7 + T8 + T9 + T10 + T11) T12
    have := abs_add_le (T7 + T8 + T9 + T10) T11
    have := abs_add_le (T7 + T8 + T9) T10
    have := abs_add_le (T7 + T8) T9
    have := abs_add_le T7 T8
    linarith
  have htail_eq : (mulTail r a b : ℝ) / S =
      ((nmulUp t7 r7 : ℕ) : ℝ) / S + ((nmulUp t8 r8 : ℕ) : ℝ) / S +
      ((nmulUp t9 r9 : ℕ) : ℝ) / S + ((nmulUp t10 r10 : ℕ) : ℝ) / S +
      ((nmulUp t11 r11 : ℕ) : ℝ) / S + ((nmulUp t12 r12 : ℕ) : ℝ) / S := by
    change ((Nat.add (Nat.add (Nat.add (Nat.add (Nat.add (nmulUp t7 r7) (nmulUp t8 r8))
      (nmulUp t9 r9)) (nmulUp t10 r10)) (nmulUp t11 r11)) (nmulUp t12 r12) : ℕ) : ℝ) / S = _
    simp only [Nat.add_eq, Nat.cast_add, add_div]
  have herr_eq : ((mul r a b).err : ℝ) / S =
      (mulTail r a b : ℝ) / S + (28 : ℝ) / S +
      ((nmulUp a.err (polyBound b r) : ℕ) : ℝ) / S +
      ((nmulUp b.err (polyBound a r) : ℕ) : ℝ) / S + ((nmulUp a.err b.err : ℕ) : ℝ) / S := by
    unfold mul; simp only [Nat.add_eq, Nat.cast_add, Nat.cast_ofNat, add_div]
  rw [herr_eq, htail_eq]
  linarith

def exp (r : ℕ) (a : TM6) : TM6 :=
  let g : TM6 := ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩
  let B := bound g r
  let h6 := add (const SN.one) (divNat g 6)
  let h5 := add (const SN.one) (mul r g (divNat h6 5))
  let h4 := add (const SN.one) (mul r g (divNat h5 4))
  let h3 := add (const SN.one) (mul r g (divNat h4 3))
  let h2 := add (const SN.one) (mul r g (divNat h3 2))
  let h1 := add (const SN.one) (mul r g h2)
  let b2 := nmulUp B B
  let b4 := nmulUp b2 b2
  let b7 := nmulUp (nmulUp b4 b2) B
  let rem := nmulUp (ndivUp b7 5040) (expPosUp B)
  let acc : TM6 := ⟨h1.c0, h1.c1, h1.c2, h1.c3, h1.c4, h1.c5, h1.c6, Nat.add h1.err rem⟩
  let eLo := expSNDn a.c0
  let eHi := expSNUp a.c0
  let eMid := Nat.div (Nat.add eLo eHi) 2
  let eRad := Nat.add (Nat.div (Nat.add (Nat.sub eHi eLo) 1) 2) 1
  scaleErr (SN.pos eMid) eRad r acc

set_option maxRecDepth 2000 in
theorem valid_exp {r : ℕ} {a : TM6} {s0 : ℝ} {f : ℝ → ℝ}
    (hr : (r : ℝ) / S ≤ 1)
    (hB : 0 < expNegDn (bound ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩ r))
    (hc0 : a.c0.neg = false → 0 < expNegDn a.c0.mag)
    (ha : a.Valid s0 ((r : ℝ) / S) f) :
    (exp r a).Valid s0 ((r : ℝ) / S) (fun x => Real.exp (f x)) := by
  set g : TM6 := ⟨SN.zero, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6, a.err⟩
  set gf : ℝ → ℝ := fun x => f x - a.c0.toReal
  have hg : g.Valid s0 ((r : ℝ) / S) gf := by
    intro t ht
    have h := ha t ht
    have hp : g.poly t = a.poly t - a.c0.toReal := by simp [g, poly]; ring
    rw [hp, show gf (s0 + t) - (a.poly t - a.c0.toReal) = f (s0 + t) - a.poly t by simp [gf]]
    exact h
  set B := bound g r
  set m6 := add (const SN.one) (divNat g 6)
  set m5 := add (const SN.one) (mul r g (divNat m6 5))
  set m4 := add (const SN.one) (mul r g (divNat m5 4))
  set m3 := add (const SN.one) (mul r g (divNat m4 3))
  set m2 := add (const SN.one) (mul r g (divNat m3 2))
  set m1 := add (const SN.one) (mul r g m2)
  have h6 := valid_add (valid_const SN.one s0 _) (valid_divNat (by decide : 0 < 6) hr hg)
  have h5 := valid_add (valid_const SN.one s0 _) (valid_mul hr hg (valid_divNat (by decide : 0 < 5) hr h6))
  have h4 := valid_add (valid_const SN.one s0 _) (valid_mul hr hg (valid_divNat (by decide : 0 < 4) hr h5))
  have h3 := valid_add (valid_const SN.one s0 _) (valid_mul hr hg (valid_divNat (by decide : 0 < 3) hr h4))
  have h2 := valid_add (valid_const SN.one s0 _) (valid_mul hr hg (valid_divNat (by decide : 0 < 2) hr h3))
  have h1 := valid_add (valid_const SN.one s0 _) (valid_mul hr hg h2)
  set b2 := nmulUp B B
  set b4 := nmulUp b2 b2
  set b7 := nmulUp (nmulUp b4 b2) B
  set rem := nmulUp (ndivUp b7 5040) (expPosUp B)
  set acc : TM6 := ⟨m1.c0, m1.c1, m1.c2, m1.c3, m1.c4, m1.c5, m1.c6, Nat.add m1.err rem⟩
  have hacc : acc.Valid s0 ((r : ℝ) / S) (fun x => Real.exp (gf x)) := by
    intro t ht
    have hpoly_val := h1 t ht
    have hhorner : (1 : ℝ) + gf (s0 + t) * (1 + gf (s0 + t) * ((1 + gf (s0 + t) * ((1 + gf (s0 + t) * ((1 + gf (s0 + t) * ((1 + gf (s0 + t) / (6 : ℕ)) / (5 : ℕ))) / (4 : ℕ))) / (3 : ℕ))) / (2 : ℕ))) =
        ∑ n ∈ Finset.range 7, (gf (s0 + t)) ^ n / (n.factorial : ℝ) := by
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial]
      norm_num; ring
    have hgf_le : |gf (s0 + t)| ≤ (B : ℝ) / S := abs_valid_le hg ht
    have hrem : |Real.exp (gf (s0 + t)) - ∑ n ∈ Finset.range 7, (gf (s0 + t)) ^ n / (n.factorial : ℝ)| ≤
        (rem : ℝ) / S := by
      refine (abs_exp_sub_taylor_le 7 (gf (s0 + t))).trans ?_
      set BR : ℝ := (B : ℝ) / S
      have hBR0 : 0 ≤ BR := div_nonneg (Nat.cast_nonneg _) S_pos.le
      have h7 : |gf (s0 + t)| ^ 7 ≤ (b7 : ℝ) / S := by
        have hp7 : |gf (s0 + t)| ^ 7 ≤ BR ^ 7 := pow_le_pow_left₀ (abs_nonneg _) hgf_le 7
        have hb2 : BR ^ 2 ≤ (b2 : ℝ) / S := by simpa [sq] using le_nmulUp B B
        have hb4 : BR ^ 4 ≤ (b4 : ℝ) / S := by
          calc BR ^ 4 = BR ^ 2 * BR ^ 2 := by ring
            _ ≤ _ * _ := mul_le_mul hb2 hb2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
            _ ≤ _ := le_nmulUp b2 b2
        have hb6 : BR ^ 6 ≤ ((nmulUp b4 b2 : ℕ) : ℝ) / S := by
          calc BR ^ 6 = BR ^ 4 * BR ^ 2 := by ring
            _ ≤ _ * _ := mul_le_mul hb4 hb2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
            _ ≤ _ := le_nmulUp b4 b2
        refine hp7.trans ?_
        calc BR ^ 7 = BR ^ 6 * BR := by ring
          _ ≤ _ * BR := mul_le_mul_of_nonneg_right hb6 hBR0
          _ ≤ _ := le_nmulUp _ B
      have hdiv : |gf (s0 + t)| ^ 7 / ((7 : ℕ).factorial : ℝ) ≤ ((ndivUp b7 5040 : ℕ) : ℝ) / S := by
        have hf7 : ((7 : ℕ).factorial : ℝ) = (5040 : ℕ) := by norm_num [Nat.factorial]
        rw [hf7]
        exact (div_le_div_of_nonneg_right h7 (by norm_num)).trans (le_ndivUp b7 (by decide : 0 < 5040))
      have hexpB : Real.exp |gf (s0 + t)| ≤ ((expPosUp B : ℕ) : ℝ) / S :=
        (Real.exp_le_exp.mpr hgf_le).trans (le_expPosUp B hB)
      exact (mul_le_mul hdiv hexpB (Real.exp_pos _).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp _ _)
    have hpoly_val : |∑ n ∈ Finset.range 7, (gf (s0 + t)) ^ n / (n.factorial : ℝ) - m1.poly t| ≤
        (m1.err : ℝ) / S := by
      have hv := h1 t ht
      simp only [SN.toReal_one] at hv
      rwa [hhorner] at hv
    have hacc_poly : acc.poly t = m1.poly t := rfl
    rw [hacc_poly]
    have htr : |Real.exp (gf (s0 + t)) - m1.poly t| ≤
        |Real.exp (gf (s0 + t)) - ∑ n ∈ Finset.range 7, (gf (s0 + t)) ^ n / (n.factorial : ℝ)| +
        |∑ n ∈ Finset.range 7, (gf (s0 + t)) ^ n / (n.factorial : ℝ) - m1.poly t| := by
      simpa [sub_add_sub_cancel] using abs_add_le
        (Real.exp (gf (s0 + t)) - ∑ n ∈ Finset.range 7, (gf (s0 + t)) ^ n / (n.factorial : ℝ))
        (∑ n ∈ Finset.range 7, (gf (s0 + t)) ^ n / (n.factorial : ℝ) - m1.poly t)
    have herr_eq : (acc.err : ℝ) / S = (m1.err : ℝ) / S + (rem : ℝ) / S := by
      simp only [acc, Nat.add_eq, Nat.cast_add, add_div]
    rw [herr_eq]; linarith
  have heLo := expSNDn_le a.c0
  have heHi := le_expSNUp a.c0 hc0
  set eLo := expSNDn a.c0
  set eHi := expSNUp a.c0
  have he_le : eLo ≤ eHi := by
    have : (eLo : ℝ) / S ≤ (eHi : ℝ) / S := heLo.trans heHi
    have : (eLo : ℝ) ≤ (eHi : ℝ) := (div_le_div_iff_of_pos_right S_pos).mp this
    exact_mod_cast this
  set eMid := Nat.div (Nat.add eLo eHi) 2
  set eRad := Nat.add (Nat.div (Nat.add (Nat.sub eHi eLo) 1) 2) 1
  have hmid : |Real.exp a.c0.toReal - (SN.pos eMid).toReal| ≤ (eRad : ℝ) / S := by
    rw [SN.toReal_pos, abs_le]
    have heMid_eq : eMid = (eLo + eHi) / 2 := rfl
    have heRad_eq : eRad = (eHi - eLo + 1) / 2 + 1 := rfl
    have h2 : (eMid : ℝ) - (eRad : ℝ) ≤ (eLo : ℝ) := by
      have : eMid ≤ eLo + eRad := by omega
      have : (eMid : ℝ) ≤ (eLo : ℝ) + (eRad : ℝ) := by exact_mod_cast this
      linarith
    have h3 : (eHi : ℝ) ≤ (eMid : ℝ) + (eRad : ℝ) := by
      have : eHi ≤ eMid + eRad := by omega
      exact_mod_cast this
    constructor
    · have : ((eMid : ℝ) - (eRad : ℝ)) / S ≤ (eLo : ℝ) / S := div_le_div_of_nonneg_right h2 S_pos.le
      rw [sub_div] at this; linarith
    · have : (eHi : ℝ) / S ≤ ((eMid : ℝ) + (eRad : ℝ)) / S := div_le_div_of_nonneg_right h3 S_pos.le
      rw [add_div] at this; linarith
  have hfin := valid_scaleErr hr hmid hacc
  intro t ht
  have := hfin t ht
  simpa only [gf, ← Real.exp_add, add_sub_cancel] using this

def int32 (m : TM6) : SN × ℕ :=
  let t0 := m.c0
  let t2 := SN.divNatTrunc m.c2 3072
  let t4 := SN.divNatTrunc m.c4 5242880
  let t6 := SN.divNatTrunc m.c6 7516192768
  let s := SN.add (SN.add (SN.add t0 t2) t4) t6
  let v := SN.divNatTrunc s 16
  let e := Nat.add (ndivUp (Nat.add m.err 3) 16) 1
  (v, e)

theorem int32_sound {m : TM6} {s0 : ℝ} {f : ℝ → ℝ}
    (hf : Continuous f) (hm : m.Valid s0 (1 / 32) f) :
    |(∫ x in (s0 - 1 / 32)..(s0 + 1 / 32), f x) - (int32 m).1.toReal| ≤ ((int32 m).2 : ℝ) / S := by
  have hpoly_cont : Continuous m.poly := by unfold poly; fun_prop
  have hf_shift_cont : Continuous (fun t => f (s0 + t)) := hf.comp (continuous_const.add continuous_id)
  have hpoly_int : (∫ t in (-(1 / 32) : ℝ)..(1 / 32), m.poly t) =
      (m.c0.toReal + m.c2.toReal / 3072 + m.c4.toReal / 5242880 + m.c6.toReal / 7516192768) / 16 := by
    unfold poly
    have hderiv : ∀ t ∈ uIcc (-(1 / 32) : ℝ) (1 / 32),
        HasDerivAt (fun t => m.c0.toReal * t + m.c1.toReal * t ^ 2 / 2 + m.c2.toReal * t ^ 3 / 3 +
            m.c3.toReal * t ^ 4 / 4 + m.c4.toReal * t ^ 5 / 5 + m.c5.toReal * t ^ 6 / 6 +
            m.c6.toReal * t ^ 7 / 7)
          (m.c0.toReal + m.c1.toReal * t + m.c2.toReal * t ^ 2 + m.c3.toReal * t ^ 3 +
           m.c4.toReal * t ^ 4 + m.c5.toReal * t ^ 5 + m.c6.toReal * t ^ 6) t := by
      intro t _
      have d0 := (hasDerivAt_id t).const_mul m.c0.toReal
      have d1 := ((hasDerivAt_pow 2 t).const_mul m.c1.toReal).div_const 2
      have d2 := ((hasDerivAt_pow 3 t).const_mul m.c2.toReal).div_const 3
      have d3 := ((hasDerivAt_pow 4 t).const_mul m.c3.toReal).div_const 4
      have d4 := ((hasDerivAt_pow 5 t).const_mul m.c4.toReal).div_const 5
      have d5 := ((hasDerivAt_pow 6 t).const_mul m.c5.toReal).div_const 6
      have d6 := ((hasDerivAt_pow 7 t).const_mul m.c6.toReal).div_const 7
      convert (((((d0.add d1).add d2).add d3).add d4).add d5).add d6 using 1
      ring
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv (hpoly_cont.intervalIntegrable _ _)]
    ring
  have hshift : (∫ x in (s0 - 1 / 32)..(s0 + 1 / 32), f x) =
      ∫ t in (-(1 / 32) : ℝ)..(1 / 32), f (s0 + t) := by
    have := intervalIntegral.integral_comp_add_left f s0 (a := -(1 / 32)) (b := 1 / 32)
    simp only [sub_eq_add_neg] at this ⊢; exact this.symm
  rw [hshift]
  have herr : |(∫ t in (-(1 / 32) : ℝ)..(1 / 32), f (s0 + t)) -
      (∫ t in (-(1 / 32) : ℝ)..(1 / 32), m.poly t)| ≤ ((m.err : ℝ) / S) / 16 := by
    rw [← intervalIntegral.integral_sub (hf_shift_cont.intervalIntegrable _ _) (hpoly_cont.intervalIntegrable _ _)]
    have hle := intervalIntegral.abs_integral_le_integral_abs (μ := volume) (a := -(1 / 32 : ℝ)) (b := 1 / 32) (by norm_num)
      (f := fun t => f (s0 + t) - m.poly t)
    refine hle.trans ?_
    have hmono := intervalIntegral.integral_mono_on (μ := volume) (by norm_num : -(1 / 32 : ℝ) ≤ 1 / 32)
      ((hf_shift_cont.sub hpoly_cont).abs.intervalIntegrable _ _)
      (continuous_const.intervalIntegrable _ _)
      (fun t ht => hm t (abs_le.mpr ht))
    refine hmono.trans ?_
    rw [intervalIntegral.integral_const, smul_eq_mul]; linarith
  rw [hpoly_int] at herr
  set t2 := SN.divNatTrunc m.c2 3072
  set t4 := SN.divNatTrunc m.c4 5242880
  set t6 := SN.divNatTrunc m.c6 7516192768
  set s := SN.add (SN.add (SN.add m.c0 t2) t4) t6
  have hs_diff : |(m.c0.toReal + m.c2.toReal / 3072 + m.c4.toReal / 5242880 + m.c6.toReal / 7516192768) - s.toReal| ≤
      3 / (S : ℝ) := by
    simp only [s, SN.toReal_add]
    have e2 : |m.c2.toReal / 3072 - t2.toReal| ≤ 1 / S := by
      simpa using SN.abs_divNatTrunc_sub m.c2 (by decide : 0 < 3072)
    have e4 : |m.c4.toReal / 5242880 - t4.toReal| ≤ 1 / S := by
      simpa using SN.abs_divNatTrunc_sub m.c4 (by decide : 0 < 5242880)
    have e6 : |m.c6.toReal / 7516192768 - t6.toReal| ≤ 1 / S := by
      simpa using SN.abs_divNatTrunc_sub m.c6 (by decide : 0 < 7516192768)
    rw [show m.c0.toReal + m.c2.toReal / 3072 + m.c4.toReal / 5242880 + m.c6.toReal / 7516192768 -
        (m.c0.toReal + t2.toReal + t4.toReal + t6.toReal) =
        (m.c2.toReal / 3072 - t2.toReal) + (m.c4.toReal / 5242880 - t4.toReal) +
        (m.c6.toReal / 7516192768 - t6.toReal) by ring]
    have := abs_add_le ((m.c2.toReal / 3072 - t2.toReal) + (m.c4.toReal / 5242880 - t4.toReal))
      (m.c6.toReal / 7516192768 - t6.toReal)
    have := abs_add_le (m.c2.toReal / 3072 - t2.toReal) (m.c4.toReal / 5242880 - t4.toReal)
    have h3s : (3 : ℝ) / S = 1 / S + 1 / S + 1 / S := by ring
    linarith
  have hv_diff : |s.toReal / 16 - (SN.divNatTrunc s 16).toReal| ≤ 1 / (S : ℝ) := by
    simpa using SN.abs_divNatTrunc_sub s (by decide : 0 < 16)
  have h16 : |((m.c0.toReal + m.c2.toReal / 3072 + m.c4.toReal / 5242880 + m.c6.toReal / 7516192768) / 16) -
      (SN.divNatTrunc s 16).toReal| ≤ (3 / (S : ℝ)) / 16 + 1 / (S : ℝ) := by
    have hsplit : (m.c0.toReal + m.c2.toReal / 3072 + m.c4.toReal / 5242880 + m.c6.toReal / 7516192768) / 16 -
        (SN.divNatTrunc s 16).toReal =
        ((m.c0.toReal + m.c2.toReal / 3072 + m.c4.toReal / 5242880 + m.c6.toReal / 7516192768) - s.toReal) / 16 +
        (s.toReal / 16 - (SN.divNatTrunc s 16).toReal) := by ring
    rw [hsplit]
    have hdiv : |((m.c0.toReal + m.c2.toReal / 3072 + m.c4.toReal / 5242880 + m.c6.toReal / 7516192768) - s.toReal) / 16| ≤
        (3 / (S : ℝ)) / 16 := by
      rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 16)]
      exact div_le_div_of_nonneg_right hs_diff (by norm_num)
    exact (abs_add_le _ _).trans (add_le_add hdiv hv_diff)
  have hcomb : ((m.err : ℝ) / S) / 16 + (3 / (S : ℝ)) / 16 + 1 / (S : ℝ) ≤
      ((int32 m).2 : ℝ) / S := by
    simp only [int32, Nat.add_eq, Nat.cast_add, add_div]
    have hnd := le_ndivUp (Nat.add m.err 3) (by decide : 0 < 16)
    simp only [Nat.add_eq, Nat.cast_add, add_div] at hnd
    norm_num at hnd ⊢; linarith
  have htr : |(∫ t in (-(1 / 32) : ℝ)..(1 / 32), f (s0 + t)) - (int32 m).1.toReal| ≤
      |(∫ t in (-(1 / 32) : ℝ)..(1 / 32), f (s0 + t)) - (∫ t in (-(1 / 32) : ℝ)..(1 / 32), m.poly t)| +
      |(∫ t in (-(1 / 32) : ℝ)..(1 / 32), m.poly t) - (int32 m).1.toReal| := by
    simpa [sub_add_sub_cancel] using abs_add_le
      ((∫ t in (-(1 / 32) : ℝ)..(1 / 32), f (s0 + t)) - (∫ t in (-(1 / 32) : ℝ)..(1 / 32), m.poly t))
      ((∫ t in (-(1 / 32) : ℝ)..(1 / 32), m.poly t) - (int32 m).1.toReal)
  rw [hpoly_int] at htr
  have heq_v : (int32 m).1 = SN.divNatTrunc s 16 := rfl
  rw [heq_v] at htr ⊢
  have h16_eq : ((m.err : ℝ) / S) / 16 + (3 / (S : ℝ)) / 16 + 1 / (S : ℝ) =
      ((m.err : ℝ) / S) / 16 + ((3 / (S : ℝ)) / 16 + 1 / (S : ℝ)) := by ring
  linarith

end TM6

/-! ### Part 6: Integral Over `[-1, 1]` via 32 Subintervals and Band Moment Formula -/

def subCenter (j : ℕ) : SN :=
  SN.add (SN.negOf S) (SN.pos (Nat.mul (Nat.add (Nat.mul 2 j) 1) R32))

theorem subCenter_toReal (j : ℕ) :
    (subCenter j).toReal = -1 + (2 * (j : ℝ) + 1) / 32 := by
  rw [subCenter, SN.toReal_add, SN.toReal_negOf, SN.toReal_pos, div_self S_pos.ne']
  have hR : (R32 : ℝ) / S = 1 / 32 := by
    have : (32 : ℝ) * (R32 : ℝ) = (S : ℝ) := by exact_mod_cast R32_eq
    field_simp [S_pos.ne']; linarith
  simp only [Nat.mul_eq, Nat.add_eq, Nat.cast_mul, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one]
  rw [mul_div_assoc, hR]; ring

theorem integral_split_32 {f : ℝ → ℝ} (hf : Continuous f) :
    (∫ s in (-1 : ℝ)..1, f s) =
      ∑ j ∈ Finset.range 32,
        ∫ s in ((subCenter j).toReal - 1 / 32)..((subCenter j).toReal + 1 / 32), f s := by
  let pt : ℕ → ℝ := fun k => -1 + (k : ℝ) / 16
  have hadj := intervalIntegral.sum_integral_adjacent_intervals (μ := volume) (a := pt) (n := 32)
    (fun k _ => hf.intervalIntegrable _ _)
  have hpt0 : pt 0 = -1 := by simp [pt]
  have hpt32 : pt 32 = 1 := by unfold pt; norm_num
  rw [hpt0, hpt32] at hadj
  rw [← hadj]
  apply Finset.sum_congr rfl
  intro j _
  have hl : (subCenter j).toReal - 1 / 32 = pt j := by rw [subCenter_toReal]; unfold pt; ring
  have hr : (subCenter j).toReal + 1 / 32 = pt (j + 1) := by
    rw [subCenter_toReal]; unfold pt; push_cast; ring
  rw [hl, hr]

/-- Band moment ratio identity: cancels `h * (phi 0 / 5) * exp(-m^2 / 50)` between numerator and denominator. -/
theorem band_moment_ratio {C : Curve} (hmir : C.mirror = false) (hab : C.a < C.b) (n : ℕ) :
    let c0 := C.coeff 0
    let m := (C.a + C.b) / 2
    let h := (C.b - C.a) / 2
    let u : ℝ → ℝ := fun s => ∑ j ∈ Finset.Ico 1 16,
      (if hj : j < 16 then C.coeff ⟨j, hj⟩ * Reference.mode s j else 0)
    let w : ℝ → ℝ := fun s => Real.exp (-(2 * m * h * s + h ^ 2 * s ^ 2) / 50)
    avg (fun t => (C.signal t - c0) ^ n * Real.exp (-((C.signal t - c0) ^ 2 / 2))) =
      (∫ s in (-1 : ℝ)..1, u s ^ n * Real.exp (-(u s ^ 2 / 2)) * w s) /
      (∫ s in (-1 : ℝ)..1, w s) := by
  intro c0 m h u w
  have hh_pos : 0 < h := by unfold h; linarith
  have hmass_pos : 0 < mass C.a C.b := Witsenhausen.Anchor.source_Ioo hab
  have havg_eq : ∀ (g : ℝ → ℝ), Continuous g →
      mass C.a C.b * avg (fun t => g (Shape.Q C.a C.b t)) =
        (h * sourcePDF 0 * Real.exp (-(m ^ 2 / 50))) * ∫ s in (-1 : ℝ)..1, g (m + h * s) * w s := by
    intro g hg
    unfold avg
    have hpush := Shape.Q_push hab hg.measurable
    rw [← hpush]
    have hsrc : (∫ x in Ioo C.a C.b, g x ∂source) = ∫ x in C.a..C.b, g x * sourcePDF x := by
      rw [source_integral measurableSet_Ioo,
        setIntegral_congr_set Ioo_ae_eq_Ioc, ← intervalIntegral.integral_of_le hab.le]
      congr 1; ext x; ring
    rw [hsrc]
    have hcomp := intervalIntegral.integral_comp_mul_add
      (fun x => g x * sourcePDF x) (a := -1) (b := 1) hh_pos.ne' m
    have ha_eq : h * (-1) + m = C.a := by unfold m h; ring
    have hb_eq : h * 1 + m = C.b := by unfold m h; ring
    rw [ha_eq, hb_eq] at hcomp
    have hmul : (∫ x in C.a..C.b, g x * sourcePDF x) =
        h * ∫ s in (-1 : ℝ)..1, g (m + h * s) * sourcePDF (m + h * s) := by
      have := congrArg (h * ·) hcomp
      dsimp only at this
      rw [smul_eq_mul, ← mul_assoc, mul_inv_cancel₀ hh_pos.ne', one_mul] at this
      rw [← this]; congr 1
      apply intervalIntegral.integral_congr; intro s _; dsimp only; rw [add_comm]
    rw [hmul, ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
    apply intervalIntegral.integral_congr
    intro s _
    dsimp only
    have hpdf : sourcePDF (m + h * s) = sourcePDF 0 * Real.exp (-(m ^ 2 / 50)) * w s := by
      unfold w
      rw [sourcePDF_exp (m + h * s), mul_assoc, ← Real.exp_add]
      congr 2; ring
    rw [hpdf]; ring
  have h1 := havg_eq (fun _ => 1) continuous_const
  simp only [avg_const, mul_one, one_mul] at h1
  have hden_pos : 0 < ∫ s in (-1 : ℝ)..1, w s := by
    have hfac : 0 < h * sourcePDF 0 * Real.exp (-(m ^ 2 / 50)) := by
      have := sourcePDF_pos 0; positivity
    exact pos_of_mul_pos_right (h1 ▸ hmass_pos) hfac.le
  have hphys : ∀ s, C.physical (m + h * s) - c0 = u s := by
    intro s
    have hup : C.up (m + h * s) = s := by
      unfold Curve.up m h
      have hne : C.b - C.a ≠ 0 := (sub_pos.mpr hab).ne'
      field_simp; ring
    simp only [Curve.physical, hmir, Bool.false_eq_true, if_false, hup]
    have hfin : (∑ j : Fin 16, C.coeff j * Reference.mode s j.val) =
        ∑ x ∈ Finset.range 16, (if hj : x < 16 then C.coeff ⟨x, hj⟩ * Reference.mode s x else 0) := by
      rw [← Fin.sum_univ_eq_sum_range]
      apply Finset.sum_congr rfl
      intro j _; simp [j.isLt]
    rw [hfin]
    have hsplit : ∑ x ∈ Finset.range 16, (if hj : x < 16 then C.coeff ⟨x, hj⟩ * Reference.mode s x else 0) =
        C.coeff 0 * Reference.mode s 0 +
        ∑ j ∈ Finset.Ico 1 16, (if hj : j < 16 then C.coeff ⟨j, hj⟩ * Reference.mode s j else 0) := by
      have h0 : Finset.range 16 = insert 0 (Finset.Ico 1 16) := by decide
      rw [h0, Finset.sum_insert (by decide)]
      simp
    rw [hsplit]
    simp only [Reference.mode, mul_one, c0, u]; ring
  have hnum := havg_eq (fun x => (C.physical x - c0) ^ n * Real.exp (-((C.physical x - c0) ^ 2 / 2)))
    (by have hc := C.smooth_physical.continuous; fun_prop)
  have hnum2 : mass C.a C.b * avg (fun t => (C.signal t - c0) ^ n * Real.exp (-((C.signal t - c0) ^ 2 / 2))) =
      (h * sourcePDF 0 * Real.exp (-(m ^ 2 / 50))) *
      ∫ s in (-1 : ℝ)..1, u s ^ n * Real.exp (-(u s ^ 2 / 2)) * w s := by
    simpa only [Curve.signal, hphys] using hnum
  have hfac_ne : h * sourcePDF 0 * Real.exp (-(m ^ 2 / 50)) ≠ 0 := by
    have := sourcePDF_pos 0; positivity
  rw [eq_div_iff hden_pos.ne']
  rw [h1] at hnum2
  have hcancel : (h * sourcePDF 0 * Real.exp (-(m ^ 2 / 50))) *
      ((∫ s in (-1 : ℝ)..1, w s) *
        avg (fun t => (C.signal t - c0) ^ n * Real.exp (-((C.signal t - c0) ^ 2 / 2)))) =
      (h * sourcePDF 0 * Real.exp (-(m ^ 2 / 50))) *
      ∫ s in (-1 : ℝ)..1, u s ^ n * Real.exp (-(u s ^ 2 / 2)) * w s := by
    linarith [hnum2]
  have h2 := mul_left_cancel₀ hfac_ne hcancel
  linarith

/-! ### Part 7: Band Moment Data Structure and Pure-`Nat` Node Price Evaluator -/

structure BandTable where
  cLo : Fin 7 → SN
  cHi : Fin 7 → SN
  minMassDn : Fin 7 → ℕ
  maxMassUp : Fin 7 → ℕ
  errUp : Fin 7 → ℕ
  mLo : Fin 7 → Fin 15 → SN
  mHi : Fin 7 → Fin 15 → SN

structure BandTable.Valid (T : BandTable) : Prop where
  c_mem : ∀ b, (IV.mk (T.cLo b) (T.cHi b)).Mem (centerOf b)
  minM_le : ∀ b, ((T.minMassDn b : ℕ) : ℝ) / S ≤ minMass b
  maxM_ge : ∀ b, maxMass b ≤ ((T.maxMassUp b : ℕ) : ℝ) / S
  err_ge : ∀ b, Triple.error b ≤ ((T.errUp b : ℕ) : ℝ) / S
  ref_bound : ∀ b t, |ref b t| ≤ 0.13
  mom_mem : ∀ b (n : Fin 15),
    (IV.mk (T.mLo b n) (T.mHi b n)).Mem
      (avg (fun t => (ref b t) ^ n.val * Real.exp (-((ref b t) ^ 2 / 2))))

def wRad : ℕ := 2286984185775 -- ceil(0.13 * S)
def gapPen : ℕ := 387119719 -- ceil(0.0169 / 768 * S)
def slopeDn : ℕ := expNegDn 343597383680 -- exp(-15/768) lower bound

theorem wRad_ge : (0.13 : ℝ) ≤ (wRad : ℝ) / S := by unfold wRad S; norm_num
theorem gapPen_ge : (0.0169 : ℝ) * Triple.radius ≤ (gapPen : ℝ) / S := by
  unfold Triple.radius gapPen S; norm_num
theorem slopeDn_le : (slopeDn : ℝ) / S ≤ Real.exp (-15 * Triple.radius) := by
  have h := expNegDn_le 343597383680
  have heq : (343597383680 : ℝ) / S = 15 * Triple.radius := by
    unfold Triple.radius S; norm_num
  simpa [slopeDn, heq] using h

def factNat : Fin 15 → ℕ
  | ⟨0, _⟩ => 1 | ⟨1, _⟩ => 1 | ⟨2, _⟩ => 2 | ⟨3, _⟩ => 6 | ⟨4, _⟩ => 24
  | ⟨5, _⟩ => 120 | ⟨6, _⟩ => 720 | ⟨7, _⟩ => 5040 | ⟨8, _⟩ => 40320
  | ⟨9, _⟩ => 362880 | ⟨10, _⟩ => 3628800 | ⟨11, _⟩ => 39916800
  | ⟨12, _⟩ => 479001600 | ⟨13, _⟩ => 6227020800 | ⟨14, _⟩ => 87178291200

theorem factNat_eq (n : Fin 15) : factNat n = n.val.factorial := by
  fin_cases n <;> decide

def evalBandPQAux (T : BandTable) (b : Fin 7) (zIv : IV) :
    (k : ℕ) → k ≤ 14 → IV → IV → IV → IV × IV
  | 0, _, _, pAcc, qAcc => (pAcc, qAcc)
  | k + 1, hk, zp, pAcc, qAcc =>
    let idx : Fin 15 := ⟨14 - (k + 1), by omega⟩
    let idx1 : Fin 15 := ⟨15 - (k + 1), by omega⟩
    let fn := factNat idx
    let tp := IV.divNat (IV.mul ⟨T.mLo b idx, T.mHi b idx⟩ zp) fn
    let tq := IV.divNat (IV.mul ⟨T.mLo b idx1, T.mHi b idx1⟩ zp) fn
    let pAcc' := IV.add pAcc tp
    let qAcc' := IV.add qAcc tq
    let zp' := if k == 0 then zp else IV.mul zp zIv
    evalBandPQAux T b zIv k (by omega) zp' pAcc' qAcc'

def evalBandPQ (T : BandTable) (b : Fin 7) (zIv : IV) : IV × IV :=
  let (pSum, qSum) := evalBandPQAux T b zIv 14 le_rfl ⟨SN.one, SN.one⟩ ⟨SN.zero, SN.zero⟩ ⟨SN.zero, SN.zero⟩
  let azUp := IV.absUp zIv
  let waz := nmulUp wRad azUp
  let eWaz := expPosUp waz
  let w2 := nmulUp waz waz
  let w4 := nmulUp w2 w2
  let w8 := nmulUp w4 w4
  let w12 := nmulUp w8 w4
  let w14 := nmulUp w12 w2
  let remP := nmulUp (ndivUp w14 87178291200) eWaz
  let remQ := nmulUp wRad remP
  let errP := Nat.add (nmulUp (nmulUp eWaz (Nat.add azUp wRad)) (T.errUp b)) remP
  let errQ := Nat.add (nmulUp (nmulUp eWaz (Nat.add S (nmulUp wRad (Nat.add azUp wRad)))) (T.errUp b)) remQ
  (⟨SN.sub pSum.lo (SN.pos errP), SN.add pSum.hi (SN.pos errP)⟩,
   ⟨SN.sub qSum.lo (SN.pos errQ), SN.add qSum.hi (SN.pos errQ)⟩)

theorem evalBandPQ_sound {T : BandTable} (hT : T.Valid) (b : Fin 7) {zIv : IV} {z : ℝ}
    (hz : zIv.Mem z) (hew : 0 < expNegDn (nmulUp wRad (IV.absUp zIv)))
    {p q : ℝ}
    (hp : |p - Triple.moment (ref b) z| ≤ mod₀ z * Triple.error b)
    (hq : |q - tilted (ref b) z| ≤ mod₁ z * Triple.error b) :
    (evalBandPQ T b zIv).1.Mem p ∧ (evalBandPQ T b zIv).2.Mem q := by
  have hloop : ∀ (k : ℕ) (hk : k ≤ 14) (zp pAcc qAcc : IV),
      (0 < k → zp.Mem (z ^ (14 - k))) →
      pAcc.Mem (∑ j ∈ Finset.range (14 - k),
        avg (fun t => (ref b t) ^ j * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)) →
      qAcc.Mem (∑ j ∈ Finset.range (14 - k),
        avg (fun t => (ref b t) ^ (j + 1) * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)) →
      (evalBandPQAux T b zIv k hk zp pAcc qAcc).1.Mem
        (∑ j ∈ Finset.range 14,
          avg (fun t => (ref b t) ^ j * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)) ∧
      (evalBandPQAux T b zIv k hk zp pAcc qAcc).2.Mem
        (∑ j ∈ Finset.range 14,
          avg (fun t => (ref b t) ^ (j + 1) * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)) := by
    intro k
    induction k with
    | zero =>
      intro hk zp pAcc qAcc _ hpA hqA
      simpa [evalBandPQAux] using ⟨hpA, hqA⟩
    | succ k ih =>
      intro hk zp pAcc qAcc hzp0 hpA hqA
      have hzp := hzp0 (Nat.succ_pos k)
      simp only [evalBandPQAux]
      set j := 14 - (k + 1)
      have hj1 : 14 - k = j + 1 := by omega
      have hfn_pos : 0 < factNat ⟨j, by omega⟩ := by
        rw [factNat_eq]; exact Nat.factorial_pos _
      have htp : (IV.divNat (IV.mul ⟨T.mLo b ⟨j, by omega⟩, T.mHi b ⟨j, by omega⟩⟩ zp)
          (factNat ⟨j, by omega⟩)).Mem
          (avg (fun t => (ref b t) ^ j * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)) := by
        have hm := IV.mem_divNat hfn_pos (IV.mem_mul (hT.mom_mem b ⟨j, by omega⟩) hzp)
        simpa [factNat_eq] using hm
      have hidx1_eq : (⟨15 - (k + 1), by omega⟩ : Fin 15) = ⟨j + 1, by omega⟩ := by
        ext; simp only [j]; omega
      have htq : (IV.divNat (IV.mul ⟨T.mLo b ⟨15 - (k + 1), by omega⟩, T.mHi b ⟨15 - (k + 1), by omega⟩⟩ zp)
          (factNat ⟨j, by omega⟩)).Mem
          (avg (fun t => (ref b t) ^ (j + 1) * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)) := by
        rw [hidx1_eq]
        have hm := IV.mem_divNat hfn_pos (IV.mem_mul (hT.mom_mem b ⟨j + 1, by omega⟩) hzp)
        simpa [factNat_eq] using hm
      have hpA' : (IV.add pAcc (IV.divNat (IV.mul ⟨T.mLo b ⟨j, by omega⟩, T.mHi b ⟨j, by omega⟩⟩ zp)
          (factNat ⟨j, by omega⟩))).Mem
          (∑ i ∈ Finset.range (14 - k),
            avg (fun t => (ref b t) ^ i * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ i / (i.factorial : ℝ)) := by
        rw [hj1, Finset.sum_range_succ]; exact IV.mem_add hpA htp
      have hqA' : (IV.add qAcc (IV.divNat (IV.mul ⟨T.mLo b ⟨15 - (k + 1), by omega⟩, T.mHi b ⟨15 - (k + 1), by omega⟩⟩ zp)
          (factNat ⟨j, by omega⟩))).Mem
          (∑ i ∈ Finset.range (14 - k),
            avg (fun t => (ref b t) ^ (i + 1) * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ i / (i.factorial : ℝ)) := by
        rw [hj1, Finset.sum_range_succ]; exact IV.mem_add hqA htq
      cases k with
      | zero =>
        simp only [beq_self_eq_true, if_true]
        exact ih (by omega) zp _ _ (fun h => absurd h (Nat.lt_irrefl 0)) hpA' hqA'
      | succ k' =>
        simp only [show (Nat.succ k' == 0) = false from rfl, Bool.false_eq_true, if_false]
        have hzp' : (IV.mul zp zIv).Mem (z ^ (14 - (k' + 1))) := by
          rw [hj1, pow_succ]
          exact IV.mem_mul hzp hz
        exact ih (by omega) _ _ _ (fun _ => hzp') hpA' hqA'
  have hsum := hloop 14 le_rfl ⟨SN.one, SN.one⟩ ⟨SN.zero, SN.zero⟩ ⟨SN.zero, SN.zero⟩
    (fun _ => by simp [IV.Mem]) (by simp [IV.Mem]) (by simp [IV.Mem])
  set azUp := IV.absUp zIv
  set waz := nmulUp wRad azUp
  set eWaz := expPosUp waz
  have haz : |z| ≤ (azUp : ℝ) / S := IV.abs_le_absUp hz
  have hwaz : 0.13 * |z| ≤ (waz : ℝ) / S :=
    (mul_le_mul wRad_ge haz (abs_nonneg z) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp wRad azUp)
  have heWaz : Real.exp (0.13 * |z|) ≤ (eWaz : ℝ) / S :=
    (Real.exp_le_exp.mpr hwaz).trans (le_expPosUp waz hew)
  set w2 := nmulUp waz waz
  set w4 := nmulUp w2 w2
  set w8 := nmulUp w4 w4
  set w12 := nmulUp w8 w4
  set w14 := nmulUp w12 w2
  set remP := nmulUp (ndivUp w14 87178291200) eWaz
  have hremP : (0.13 * |z|) ^ 14 / ((14 : ℕ).factorial : ℝ) * Real.exp (0.13 * |z|) ≤ (remP : ℝ) / S := by
    set wR : ℝ := (waz : ℝ) / S
    have hp14 : (0.13 * |z|) ^ 14 ≤ wR ^ 14 := pow_le_pow_left₀ (by positivity) hwaz 14
    have h2 : wR ^ 2 ≤ (w2 : ℝ) / S := by simpa [sq] using le_nmulUp waz waz
    have h4 : wR ^ 4 ≤ (w4 : ℝ) / S := by
      calc wR ^ 4 = wR ^ 2 * wR ^ 2 := by ring
        _ ≤ _ * _ := mul_le_mul h2 h2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        _ ≤ _ := le_nmulUp w2 w2
    have h8 : wR ^ 8 ≤ (w8 : ℝ) / S := by
      calc wR ^ 8 = wR ^ 4 * wR ^ 4 := by ring
        _ ≤ _ * _ := mul_le_mul h4 h4 (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        _ ≤ _ := le_nmulUp w4 w4
    have h12 : wR ^ 12 ≤ (w12 : ℝ) / S := by
      calc wR ^ 12 = wR ^ 8 * wR ^ 4 := by ring
        _ ≤ _ * _ := mul_le_mul h8 h4 (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        _ ≤ _ := le_nmulUp w8 w4
    have h14 : wR ^ 14 ≤ (w14 : ℝ) / S := by
      calc wR ^ 14 = wR ^ 12 * wR ^ 2 := by ring
        _ ≤ _ * _ := mul_le_mul h12 h2 (sq_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
        _ ≤ _ := le_nmulUp w12 w2
    have hfac14 : ((14 : ℕ).factorial : ℝ) = (87178291200 : ℕ) := by norm_num [Nat.factorial]
    rw [hfac14]
    have hdiv := (div_le_div_of_nonneg_right (hp14.trans h14) (by norm_num : (0 : ℝ) ≤ (87178291200 : ℕ))).trans
      (le_ndivUp w14 (by decide : 0 < 87178291200))
    exact (mul_le_mul hdiv heWaz (Real.exp_pos _).le (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp _ _)
  have hsmall_ref : Small (ref b) := by
    have hb : (trial b 0).a < (trial b 0).b := triples_base b
    exact (small_cont ((trial b 0).smooth_physical.continuous.comp (Q_cont hb))).sub (small_const _)
  have hsmall_term : ∀ j, Small (fun t => (ref b t) ^ j * Real.exp (-((ref b t) ^ 2 / 2))) := fun j =>
    (hsmall_ref.comp (continuous_pow j)).mul
      (hsmall_ref.comp (by fun_prop : Continuous fun u : ℝ => Real.exp (-(u ^ 2 / 2))))
  have hmom_tay : |Triple.moment (ref b) z - ∑ j ∈ Finset.range 14,
      avg (fun t => (ref b t) ^ j * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)| ≤
      (remP : ℝ) / S := by
    have hsum_avg : (∑ j ∈ Finset.range 14,
        avg (fun t => (ref b t) ^ j * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)) =
        avg (fun t => (∑ j ∈ Finset.range 14, (z * ref b t) ^ j / (j.factorial : ℝ)) *
          Real.exp (-((ref b t) ^ 2 / 2))) := by
      unfold avg
      have hterm_eq : ∀ j : ℕ,
          (∫ t, (ref b t) ^ j * Real.exp (-((ref b t) ^ 2 / 2)) ∂uniform) * z ^ j / (j.factorial : ℝ) =
          ∫ t, ((z * ref b t) ^ j / (j.factorial : ℝ)) * Real.exp (-((ref b t) ^ 2 / 2)) ∂uniform := by
        intro j
        rw [div_eq_mul_inv, mul_assoc, ← integral_mul_const]
        congr 1; ext t; rw [mul_pow]; ring
      simp_rw [hterm_eq]
      rw [← integral_finset_sum _ (fun j _ => by
        have hi := (hsmall_term j).int.mul_const (z ^ j / (j.factorial : ℝ))
        convert hi using 1; ext t; rw [mul_pow]; ring)]
      congr 1; ext t; rw [Finset.sum_mul]
    rw [hsum_avg, Triple.moment, ← avg_sub (hsmall_ref.comp (likelihood_cont z))
      ((hsmall_ref.comp (by fun_prop : Continuous fun u : ℝ => ∑ j ∈ Finset.range 14, (z * u) ^ j / (j.factorial : ℝ))).mul
        (hsmall_ref.comp (by fun_prop : Continuous fun u : ℝ => Real.exp (-(u ^ 2 / 2)))))]
    refine abs_integral_le_integral_abs.trans ?_
    have hle : (∫ t, |likelihood z (ref b t) -
        (∑ j ∈ Finset.range 14, (z * ref b t) ^ j / (j.factorial : ℝ)) *
          Real.exp (-((ref b t) ^ 2 / 2))| ∂uniform) ≤
        ∫ _t, (remP : ℝ) / S ∂uniform := by
      apply integral_mono_ae
      · exact ((hsmall_ref.comp (likelihood_cont z)).sub
          ((hsmall_ref.comp (by fun_prop : Continuous fun u : ℝ => ∑ j ∈ Finset.range 14, (z * u) ^ j / (j.factorial : ℝ))).mul
            (hsmall_ref.comp (by fun_prop : Continuous fun u : ℝ => Real.exp (-(u ^ 2 / 2)))))).abs.int
      · exact integrable_const _
      · filter_upwards with t
        have heq : likelihood z (ref b t) - (∑ j ∈ Finset.range 14, (z * ref b t) ^ j / (j.factorial : ℝ)) *
            Real.exp (-((ref b t) ^ 2 / 2)) =
            (Real.exp (z * ref b t) - ∑ j ∈ Finset.range 14, (z * ref b t) ^ j / (j.factorial : ℝ)) *
              Real.exp (-((ref b t) ^ 2 / 2)) := by
          unfold likelihood
          have hex : Real.exp (z * ref b t - ref b t ^ 2 / 2) =
              Real.exp (z * ref b t) * Real.exp (-(ref b t ^ 2 / 2)) := by
            rw [← Real.exp_add]; congr 1
          rw [hex]; ring
        rw [heq, abs_mul, abs_of_pos (Real.exp_pos _)]
        have he1 : Real.exp (-((ref b t) ^ 2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg (ref b t)])
        have hub : |z * ref b t| ≤ 0.13 * |z| := by
          rw [abs_mul, mul_comm]; exact mul_le_mul_of_nonneg_right (hT.ref_bound b t) (abs_nonneg z)
        have h1 := (abs_exp_sub_taylor_le 14 (z * ref b t)).trans
          (mul_le_mul (div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) hub 14) (by positivity))
            (Real.exp_le_exp.mpr hub) (Real.exp_pos _).le (by positivity))
        calc _ ≤ ((0.13 * |z|) ^ 14 / ((14 : ℕ).factorial : ℝ) * Real.exp (0.13 * |z|)) * 1 :=
              mul_le_mul h1 he1 (Real.exp_pos _).le (by positivity)
          _ ≤ (remP : ℝ) / S := by linarith
    simpa [avg_const] using hle
  have htilt_tay : |tilted (ref b) z - ∑ j ∈ Finset.range 14,
      avg (fun t => (ref b t) ^ (j + 1) * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)| ≤
      ((nmulUp wRad remP : ℕ) : ℝ) / S := by
    have hsum_avg : (∑ j ∈ Finset.range 14,
        avg (fun t => (ref b t) ^ (j + 1) * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)) =
        avg (fun t => ref b t * (∑ j ∈ Finset.range 14, (z * ref b t) ^ j / (j.factorial : ℝ)) *
          Real.exp (-((ref b t) ^ 2 / 2))) := by
      unfold avg
      have hterm_eq : ∀ j : ℕ,
          (∫ t, (ref b t) ^ (j + 1) * Real.exp (-((ref b t) ^ 2 / 2)) ∂uniform) * z ^ j / (j.factorial : ℝ) =
          ∫ t, ref b t * ((z * ref b t) ^ j / (j.factorial : ℝ)) * Real.exp (-((ref b t) ^ 2 / 2)) ∂uniform := by
        intro j
        rw [div_eq_mul_inv, mul_assoc, ← integral_mul_const]
        congr 1; ext t; rw [pow_succ, mul_pow]; ring
      simp_rw [hterm_eq]
      rw [← integral_finset_sum _ (fun j _ => by
        have hi := (hsmall_term (j + 1)).int.mul_const (z ^ j / (j.factorial : ℝ))
        convert hi using 1; ext t; rw [pow_succ, mul_pow]; ring)]
      congr 1; ext t; rw [Finset.mul_sum, Finset.sum_mul]
    rw [hsum_avg, tilted, ← avg_sub (hsmall_ref.mul (hsmall_ref.comp (likelihood_cont z)))
      ((hsmall_ref.mul (hsmall_ref.comp (by fun_prop : Continuous fun u : ℝ => ∑ j ∈ Finset.range 14, (z * u) ^ j / (j.factorial : ℝ)))).mul
        (hsmall_ref.comp (by fun_prop : Continuous fun u : ℝ => Real.exp (-(u ^ 2 / 2)))))]
    refine abs_integral_le_integral_abs.trans ?_
    have hle : (∫ t, |ref b t * likelihood z (ref b t) -
        ref b t * (∑ j ∈ Finset.range 14, (z * ref b t) ^ j / (j.factorial : ℝ)) *
          Real.exp (-((ref b t) ^ 2 / 2))| ∂uniform) ≤
        ∫ _t, ((nmulUp wRad remP : ℕ) : ℝ) / S ∂uniform := by
      apply integral_mono_ae
      · exact ((hsmall_ref.mul (hsmall_ref.comp (likelihood_cont z))).sub
          ((hsmall_ref.mul (hsmall_ref.comp (by fun_prop : Continuous fun u : ℝ => ∑ j ∈ Finset.range 14, (z * u) ^ j / (j.factorial : ℝ)))).mul
            (hsmall_ref.comp (by fun_prop : Continuous fun u : ℝ => Real.exp (-(u ^ 2 / 2)))))).abs.int
      · exact integrable_const _
      · filter_upwards with t
        have heq : ref b t * likelihood z (ref b t) -
            ref b t * (∑ j ∈ Finset.range 14, (z * ref b t) ^ j / (j.factorial : ℝ)) *
              Real.exp (-((ref b t) ^ 2 / 2)) =
            ref b t * ((Real.exp (z * ref b t) - ∑ j ∈ Finset.range 14, (z * ref b t) ^ j / (j.factorial : ℝ)) *
              Real.exp (-((ref b t) ^ 2 / 2))) := by
          unfold likelihood
          have hex : Real.exp (z * ref b t - ref b t ^ 2 / 2) =
              Real.exp (z * ref b t) * Real.exp (-(ref b t ^ 2 / 2)) := by
            rw [← Real.exp_add]; congr 1
          rw [hex]; ring
        rw [heq, abs_mul, abs_mul, abs_of_pos (Real.exp_pos _)]
        have he1 : Real.exp (-((ref b t) ^ 2 / 2)) ≤ 1 := Real.exp_le_one_iff.mpr (by nlinarith [sq_nonneg (ref b t)])
        have hub : |z * ref b t| ≤ 0.13 * |z| := by
          rw [abs_mul, mul_comm]; exact mul_le_mul_of_nonneg_right (hT.ref_bound b t) (abs_nonneg z)
        have h1 := (abs_exp_sub_taylor_le 14 (z * ref b t)).trans
          (mul_le_mul (div_le_div_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) hub 14) (by positivity))
            (Real.exp_le_exp.mpr hub) (Real.exp_pos _).le (by positivity))
        have h2 : |Real.exp (z * ref b t) - ∑ j ∈ Finset.range 14, (z * ref b t) ^ j / (j.factorial : ℝ)| *
            Real.exp (-((ref b t) ^ 2 / 2)) ≤ (remP : ℝ) / S := by
          calc _ ≤ ((0.13 * |z|) ^ 14 / ((14 : ℕ).factorial : ℝ) * Real.exp (0.13 * |z|)) * 1 :=
                mul_le_mul h1 he1 (Real.exp_pos _).le (by positivity)
            _ ≤ (remP : ℝ) / S := by linarith
        exact (mul_le_mul ((hT.ref_bound b t).trans wRad_ge) h2 (by positivity)
          (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp wRad remP)
    simpa [avg_const] using hle
  have herr_nn : 0 ≤ Triple.error b := by
    unfold Triple.error
    have h4 : 0 ≤ (fixedRate (bandIndex b)).offset := by
      fin_cases b <;>
        simp +decide only [fixedRate, bandIndex, Matrix.cons_val, Matrix.cons_val_zero,
          Matrix.cons_val_one, Fin.isValue, Fin.reduceFinMk] <;>
        norm_num
    have h5 : 0 ≤ Triple.change b := by
      fin_cases b <;>
        simp +decide only [Triple.change, bandIndex, Matrix.cons_val, Matrix.cons_val_zero,
          Matrix.cons_val_one, Fin.isValue, Fin.reduceFinMk] <;>
        norm_num
    linarith
  have hmod0 : mod₀ z * Triple.error b ≤
      ((nmulUp (nmulUp eWaz (Nat.add azUp wRad)) (T.errUp b) : ℕ) : ℝ) / S := by
    unfold mod₀
    have h1 : |z| + 0.13 ≤ ((Nat.add azUp wRad : ℕ) : ℝ) / S := by
      simp only [Nat.add_eq, Nat.cast_add, add_div]; linarith [wRad_ge]
    have h2 := (mul_le_mul heWaz h1 (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp eWaz (Nat.add azUp wRad))
    exact (mul_le_mul h2 (hT.err_ge b) herr_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp _ _)
  have hmod1 : mod₁ z * Triple.error b ≤
      ((nmulUp (nmulUp eWaz (Nat.add S (nmulUp wRad (Nat.add azUp wRad)))) (T.errUp b) : ℕ) : ℝ) / S := by
    unfold mod₁
    have h1 : 1 + 0.13 * (|z| + 0.13) ≤ ((Nat.add S (nmulUp wRad (Nat.add azUp wRad)) : ℕ) : ℝ) / S := by
      have hss : ((S : ℕ) : ℝ) / (S : ℝ) = 1 := div_self S_pos.ne'
      have hadd : ((Nat.add S (nmulUp wRad (Nat.add azUp wRad)) : ℕ) : ℝ) / S =
          1 + ((nmulUp wRad (Nat.add azUp wRad) : ℕ) : ℝ) / S := by
        simp only [Nat.add_eq, Nat.cast_add, add_div, hss]
      rw [hadd]
      have ha : |z| + 0.13 ≤ ((Nat.add azUp wRad : ℕ) : ℝ) / S := by
        simp only [Nat.add_eq, Nat.cast_add, add_div]; linarith [wRad_ge]
      have hb := (mul_le_mul wRad_ge ha (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
        (le_nmulUp wRad (Nat.add azUp wRad))
      linarith
    have h2 := (mul_le_mul heWaz h1 (by positivity) (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp eWaz _)
    exact (mul_le_mul h2 (hT.err_ge b) herr_nn (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans
      (le_nmulUp _ _)
  have hp_tot : |p - ∑ j ∈ Finset.range 14,
      avg (fun t => (ref b t) ^ j * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)| ≤
      ((Nat.add (nmulUp (nmulUp eWaz (Nat.add azUp wRad)) (T.errUp b)) remP : ℕ) : ℝ) / S := by
    have htr := abs_add_le (p - Triple.moment (ref b) z)
      (Triple.moment (ref b) z - ∑ j ∈ Finset.range 14,
        avg (fun t => (ref b t) ^ j * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ))
    simp only [sub_add_sub_cancel] at htr
    have hadd : ((Nat.add (nmulUp (nmulUp eWaz (Nat.add azUp wRad)) (T.errUp b)) remP : ℕ) : ℝ) / S =
        ((nmulUp (nmulUp eWaz (Nat.add azUp wRad)) (T.errUp b) : ℕ) : ℝ) / S + (remP : ℝ) / S := by
      simp only [Nat.add_eq, Nat.cast_add, add_div]
    rw [hadd]
    exact htr.trans (add_le_add (hp.trans hmod0) hmom_tay)
  have hq_tot : |q - ∑ j ∈ Finset.range 14,
      avg (fun t => (ref b t) ^ (j + 1) * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ)| ≤
      ((Nat.add (nmulUp (nmulUp eWaz (Nat.add S (nmulUp wRad (Nat.add azUp wRad)))) (T.errUp b))
        (nmulUp wRad remP) : ℕ) : ℝ) / S := by
    have htr := abs_add_le (q - tilted (ref b) z)
      (tilted (ref b) z - ∑ j ∈ Finset.range 14,
        avg (fun t => (ref b t) ^ (j + 1) * Real.exp (-((ref b t) ^ 2 / 2))) * z ^ j / (j.factorial : ℝ))
    simp only [sub_add_sub_cancel] at htr
    have hadd : ((Nat.add (nmulUp (nmulUp eWaz (Nat.add S (nmulUp wRad (Nat.add azUp wRad)))) (T.errUp b))
        (nmulUp wRad remP) : ℕ) : ℝ) / S =
        ((nmulUp (nmulUp eWaz (Nat.add S (nmulUp wRad (Nat.add azUp wRad)))) (T.errUp b) : ℕ) : ℝ) / S +
        ((nmulUp wRad remP : ℕ) : ℝ) / S := by
      simp only [Nat.add_eq, Nat.cast_add, add_div]
    rw [hadd]
    exact htr.trans (add_le_add (hq.trans hmod1) htilt_tay)
  rw [abs_le] at hp_tot hq_tot
  have hsum1 := hsum.1
  have hsum2 := hsum.2
  unfold evalBandPQ
  dsimp only
  constructor
  · exact ⟨by rw [SN.toReal_sub, SN.toReal_pos]; linarith [hsum1.1, hp_tot.1],
           by rw [SN.toReal_add, SN.toReal_pos]; linarith [hsum1.2, hp_tot.2]⟩
  · exact ⟨by rw [SN.toReal_sub, SN.toReal_pos]; linarith [hsum2.1, hq_tot.1],
           by rw [SN.toReal_add, SN.toReal_pos]; linarith [hsum2.2, hq_tot.2]⟩

/-! ### Part 8: Rescaled Node Price Evaluator and Soundness -/

def tIvOf (k : ℕ) : IV :=
  let num2 := Nat.add (Nat.mul 2 k) 1
  if Nat.ble 3840 num2 then
    let d := Nat.sub num2 3840
    let lo := ndivDn (Nat.mul S d) 768
    let hi := ndivUp (Nat.mul S d) 768
    ⟨SN.pos lo, SN.pos hi⟩
  else
    let d := Nat.sub 3840 num2
    let lo := ndivUp (Nat.mul S d) 768
    let hi := ndivDn (Nat.mul S d) 768
    ⟨SN.negOf lo, SN.negOf hi⟩

theorem tIvOf_mem (k : ℕ) :
    (tIvOf k).Mem (-5 + ((k : ℝ) + 0.5) / 384) := by
  unfold tIvOf
  have hval : -5 + ((k : ℝ) + 0.5) / 384 = ((2 * (k : ℝ) + 1) - 3840) / 768 := by ring
  rw [hval]
  dsimp only
  split_ifs with h
  · have hle : 3840 ≤ 2 * k + 1 := Nat.le_of_ble_eq_true h
    set d := Nat.sub (Nat.add (Nat.mul 2 k) 1) 3840
    have hd : (d : ℝ) = 2 * (k : ℝ) + 1 - 3840 := by
      have : d = (2 * k + 1) - 3840 := rfl
      rw [this, Nat.cast_sub hle]; push_cast; ring
    have hmul_div : ((Nat.mul S d : ℕ) : ℝ) / S / ((768 : ℕ) : ℝ) = (d : ℝ) / 768 := by
      have h1 : (Nat.mul S d : ℕ) = S * d := rfl
      rw [h1, Nat.cast_mul, mul_div_cancel_left₀ _ S_pos.ne']; push_cast; rfl
    constructor
    · have h1 := ndivDn_le (Nat.mul S d) (by decide : 0 < 768)
      rw [hmul_div, hd] at h1; exact h1
    · have h1 := le_ndivUp (Nat.mul S d) (by decide : 0 < 768)
      rw [hmul_div, hd] at h1; exact h1
  · have hlt : 2 * k + 1 ≤ 3840 := le_of_lt (Nat.lt_of_not_ge (fun hc => h (Nat.ble_eq_true_of_le hc)))
    set d := Nat.sub 3840 (Nat.add (Nat.mul 2 k) 1)
    have hd : (d : ℝ) = 3840 - (2 * (k : ℝ) + 1) := by
      have : d = 3840 - (2 * k + 1) := rfl
      rw [this, Nat.cast_sub hlt]; push_cast; ring
    have hmul_div : ((Nat.mul S d : ℕ) : ℝ) / S / ((768 : ℕ) : ℝ) = (d : ℝ) / 768 := by
      have h1 : (Nat.mul S d : ℕ) = S * d := rfl
      rw [h1, Nat.cast_mul, mul_div_cancel_left₀ _ S_pos.ne']; push_cast; rfl
    constructor
    · have h1 := le_ndivUp (Nat.mul S d) (by decide : 0 < 768)
      rw [hmul_div, hd] at h1
      rw [SN.toReal_negOf]; linarith
    · have h1 := ndivDn_le (Nat.mul S d) (by decide : 0 < 768)
      rw [hmul_div, hd] at h1
      rw [SN.toReal_negOf]; linarith

def snPosMag (a : SN) : ℕ := if a.neg then 0 else a.mag

theorem snPosMag_le (a : SN) (h : 0 < snPosMag a) :
    ((snPosMag a : ℕ) : ℝ) / S ≤ a.toReal := by
  rcases a with ⟨_ | _, m⟩ <;> simp [snPosMag, SN.toReal] at h ⊢

def divQbyP (qIv : IV) (pLo pHi : ℕ) : IV :=
  let lo := if qIv.lo.neg then SN.divPosDn qIv.lo pLo else SN.divPosDn qIv.lo pHi
  let hi := if qIv.hi.neg then SN.divPosUp qIv.hi pHi else SN.divPosUp qIv.hi pLo
  ⟨lo, hi⟩

theorem divQbyP_mem {qIv : IV} {q p : ℝ} {pLo pHi : ℕ}
    (hq : qIv.Mem q) (hpLo : 0 < pLo) (hpl : ((pLo : ℕ) : ℝ) / S ≤ p)
    (hph : p ≤ ((pHi : ℕ) : ℝ) / S) :
    (divQbyP qIv pLo pHi).Mem (q / p) := by
  have hp_pos : 0 < p := (div_pos (Nat.cast_pos.mpr hpLo) S_pos).trans_le hpl
  have hpHi_pos : 0 < pHi := by
    have : (0 : ℝ) < (pHi : ℝ) / S := hp_pos.trans_le hph
    have : (0 : ℝ) < (pHi : ℝ) := (div_pos_iff_of_pos_right S_pos).mp this
    exact_mod_cast this
  unfold divQbyP
  dsimp only
  constructor
  · change (if qIv.lo.neg then SN.divPosDn qIv.lo pLo else SN.divPosDn qIv.lo pHi).toReal ≤ q / p
    by_cases h1 : qIv.lo.neg = true
    · simp only [h1, if_true]
      refine (SN.divPosDn_le qIv.lo hpLo).trans ?_
      have hq1 : qIv.lo.toReal ≤ 0 := by
        simp only [SN.toReal, h1, if_true]
        linarith [div_nonneg (Nat.cast_nonneg qIv.lo.mag) S_pos.le]
      have hdiv : qIv.lo.toReal / ((pLo : ℝ) / S) ≤ qIv.lo.toReal / p := by
        rw [div_le_div_iff₀ (div_pos (Nat.cast_pos.mpr hpLo) S_pos) hp_pos]; nlinarith
      exact hdiv.trans (div_le_div_of_nonneg_right hq.1 hp_pos.le)
    · have hnf : qIv.lo.neg = false := Bool.eq_false_iff.mpr h1
      simp only [hnf, Bool.false_eq_true, if_false]
      refine (SN.divPosDn_le qIv.lo hpHi_pos).trans ?_
      have hq1 : 0 ≤ qIv.lo.toReal := by
        simp only [SN.toReal, hnf, Bool.false_eq_true, if_false]
        exact div_nonneg (Nat.cast_nonneg _) S_pos.le
      have hdiv : qIv.lo.toReal / ((pHi : ℝ) / S) ≤ qIv.lo.toReal / p := by
        rw [div_le_div_iff₀ (div_pos (Nat.cast_pos.mpr hpHi_pos) S_pos) hp_pos]; nlinarith
      exact hdiv.trans (div_le_div_of_nonneg_right hq.1 hp_pos.le)
  · change q / p ≤ (if qIv.hi.neg then SN.divPosUp qIv.hi pHi else SN.divPosUp qIv.hi pLo).toReal
    by_cases h2 : qIv.hi.neg = true
    · simp only [h2, if_true]
      refine le_trans ?_ (SN.le_divPosUp qIv.hi hpHi_pos)
      have hq2 : qIv.hi.toReal ≤ 0 := by
        simp only [SN.toReal, h2, if_true]
        linarith [div_nonneg (Nat.cast_nonneg qIv.hi.mag) S_pos.le]
      have hdiv : qIv.hi.toReal / p ≤ qIv.hi.toReal / ((pHi : ℝ) / S) := by
        rw [div_le_div_iff₀ hp_pos (div_pos (Nat.cast_pos.mpr hpHi_pos) S_pos)]; nlinarith
      exact (div_le_div_of_nonneg_right hq.2 hp_pos.le).trans hdiv
    · have hnf : qIv.hi.neg = false := Bool.eq_false_iff.mpr h2
      simp only [hnf, Bool.false_eq_true, if_false]
      refine le_trans ?_ (SN.le_divPosUp qIv.hi hpLo)
      have hq2 : 0 ≤ qIv.hi.toReal := by
        simp only [SN.toReal, hnf, Bool.false_eq_true, if_false]
        exact div_nonneg (Nat.cast_nonneg _) S_pos.le
      have hdiv : qIv.hi.toReal / p ≤ qIv.hi.toReal / ((pLo : ℝ) / S) := by
        rw [div_le_div_iff₀ hp_pos (div_pos (Nat.cast_pos.mpr hpLo) S_pos)]; nlinarith
      exact (div_le_div_of_nonneg_right hq.2 hp_pos.le).trans hdiv

def nodePrice (T : BandTable) (i : Index) (k : ℕ) : ℕ :=
  let bL := Triple.left i
  let bM := Triple.middle i
  let bR := Triple.right i
  let tIv := tIvOf k
  let dLIv := IV.sub ⟨T.cLo bM, T.cHi bM⟩ ⟨T.cLo bL, T.cHi bL⟩
  let dRIv := IV.sub ⟨T.cLo bR, T.cHi bR⟩ ⟨T.cLo bM, T.cHi bM⟩
  let zLIv := IV.add tIv dLIv
  let zRIv := IV.sub tIv dRIv
  if Nat.beq (expNegDn (nmulUp wRad (IV.absUp zLIv))) 0 then 0
  else if Nat.beq (expNegDn (nmulUp wRad (IV.absUp tIv))) 0 then 0
  else if Nat.beq (expNegDn (nmulUp wRad (IV.absUp zRIv))) 0 then 0
  else
    let pqL := evalBandPQ T bL zLIv
    let pqM := evalBandPQ T bM tIv
    let pqR := evalBandPQ T bR zRIv
    let pLLo := snPosMag pqL.1.lo; let pLHi := snPosMag pqL.1.hi
    let pMLo := snPosMag pqM.1.lo; let pMHi := snPosMag pqM.1.hi
    let pRLo := snPosMag pqR.1.lo; let pRHi := snPosMag pqR.1.hi
    if Nat.beq pLLo 0 || Nat.beq pMLo 0 || Nat.beq pRLo 0 then 0
    else
      let rLIv := divQbyP pqL.2 pLLo pLHi
      let rMIv := divQbyP pqM.2 pMLo pMHi
      let rRIv := divQbyP pqR.2 pRLo pRHi
      let dGap := SN.sub (SN.sub (SN.add dLIv.lo rMIv.lo) rLIv.hi) (SN.pos gapPen)
      let eGap := SN.sub (SN.sub (SN.add dRIv.lo rRIv.lo) rMIv.hi) (SN.pos gapPen)
      let dLo := snPosMag dGap
      let eLo := snPosMag eGap
      if Nat.beq dLo 0 || Nat.beq eLo 0 then 0
      else
        let t2Up := nmulUp (IV.absUp tIv) (IV.absUp tIv)
        let diffIv := IV.sub dLIv dRIv
        let dtIv := IV.mul diffIv tIv
        let twoDtUp := SN.add dtIv.hi dtIv.hi
        let numArg2Up := SN.add (SN.pos t2Up) twoDtUp
        let numArgUp := SN.divNatUp numArg2Up 2
        let expNumDn := expSNDn (SN.opp numArgUp)
        let dL2Iv := IV.mul dLIv dLIv
        let dLtIv := IV.mul dLIv tIv
        let eL2Iv := IV.add dL2Iv (IV.add dLtIv dLtIv)
        let eLIv := IV.divNat eL2Iv 2
        let dR2Iv := IV.mul dRIv dRIv
        let dRtIv := IV.mul dRIv tIv
        let eR2Iv := IV.sub dR2Iv (IV.add dRtIv dRtIv)
        let eRIv := IV.divNat eR2Iv 2
        let negEL1 := SN.opp eLIv.lo
        let negER1 := SN.opp eRIv.lo
        if (!negEL1.neg && Nat.beq (expNegDn negEL1.mag) 0) ||
           (!negER1.neg && Nat.beq (expNegDn negER1.mag) 0) then 0
        else
          let rLDn := expSNDn (SN.opp eLIv.hi)
          let rLUp := expSNUp negEL1
          let rRDn := expSNDn (SN.opp eRIv.hi)
          let rRUp := expSNUp negER1
          let a0Dn := nmulDn (T.minMassDn bL) pLLo
          let c0Dn := nmulDn (T.minMassDn bR) pRLo
          let b0Up := nmulUp (T.maxMassUp bM) pMHi
          let uLDn := nmulDn a0Dn rLDn
          let uLUp := nmulUp a0Dn rLUp
          let uRDn := nmulDn c0Dn rRDn
          let uRUp := nmulUp c0Dn rRUp
          let denF := Nat.add (Nat.add uLUp b0Up) uRUp
          let denL := Nat.add uLDn b0Up
          let denR := Nat.add uRDn b0Up
          if Nat.beq denF 0 || Nat.beq denL 0 || Nat.beq denR 0 then 0
          else
            let numF := nmulDn (nmulDn a0Dn c0Dn) expNumDn
            let factorDn := nsdivDn numF denF
            let d2 := nmulDn dLo dLo
            let e2 := nmulDn eLo eLo
            let term1 := Nat.mul 2 (nmulDn dLo eLo)
            let pFrac := nsdivDn uLDn denL
            let qFrac := nsdivDn uRDn denR
            let term2 := nmulDn slopeDn (Nat.add (nmulDn pFrac d2) (nmulDn qFrac e2))
            let brkDn := Nat.add term1 term2
            nmulDn factorDn brkDn

theorem sample_mono_gap {a a' b b' c c' d d' e e' : ℝ}
    (ha : 0 < a) (ha' : a ≤ a') (hb : 0 < b') (hb' : b' ≤ b)
    (hc : 0 < c) (hc' : c ≤ c') (hd : 0 ≤ d) (hd' : d ≤ gapLow d')
    (he : 0 ≤ e) (he' : e ≤ gapLow e') :
    a * c / (a + b + c) * (2 * d * e + (a / (a + b) * Real.exp (-15 * Triple.radius)) * d ^ 2 +
      (c / (b + c) * Real.exp (-15 * Triple.radius)) * e ^ 2) ≤
    Triple.sample a' b' c' d' e' := by
  have ha'_pos : 0 < a' := ha.trans_le ha'
  have hb_pos : 0 < b := hb.trans_le hb'
  have hc'_pos : 0 < c' := hc.trans_le hc'
  have hfac : a * c / (a + b + c) ≤ a' * c' / (a' + b' + c') := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (sub_nonneg.mpr ha') (mul_pos hc hb_pos).le,
               mul_nonneg (sub_nonneg.mpr hc') (mul_pos ha hb_pos).le,
               mul_nonneg (sub_nonneg.mpr hb') (mul_pos ha hc).le,
               mul_nonneg (sub_nonneg.mpr ha') (mul_pos hc hc'_pos).le,
               mul_nonneg (sub_nonneg.mpr hc') (mul_pos ha ha'_pos).le]
  have hp : a / (a + b) ≤ a' / (a' + b') := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (sub_nonneg.mpr ha') hb_pos.le, mul_nonneg (sub_nonneg.mpr hb') ha.le]
  have hq : c / (b + c) ≤ c' / (b' + c') := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [mul_nonneg (sub_nonneg.mpr hc') hb_pos.le, mul_nonneg (sub_nonneg.mpr hb') hc.le]
  have hbrk : 2 * d * e + (a / (a + b) * Real.exp (-15 * Triple.radius)) * d ^ 2 +
      (c / (b + c) * Real.exp (-15 * Triple.radius)) * e ^ 2 ≤
      Triple.bracket a' b' c' d' e' := by
    unfold Triple.bracket
    have h1 : 2 * d * e ≤ 2 * gapLow d' * gapLow e' := by
      have : 2 * d ≤ 2 * gapLow d' := by linarith
      exact mul_le_mul this he' he (by linarith)
    have h2 : (a / (a + b) * Real.exp (-15 * Triple.radius)) * d ^ 2 ≤
        (a' / (a' + b') * Real.exp (-15 * Triple.radius)) * gapLow d' ^ 2 :=
      mul_le_mul (mul_le_mul_of_nonneg_right hp (Real.exp_pos _).le)
        (pow_le_pow_left₀ hd hd' 2) (sq_nonneg d) (mul_nonneg (div_nonneg ha'_pos.le (by positivity)) (Real.exp_pos _).le)
    have h3 : (c / (b + c) * Real.exp (-15 * Triple.radius)) * e ^ 2 ≤
        (c' / (b' + c') * Real.exp (-15 * Triple.radius)) * gapLow e' ^ 2 :=
      mul_le_mul (mul_le_mul_of_nonneg_right hq (Real.exp_pos _).le)
        (pow_le_pow_left₀ he he' 2) (sq_nonneg e) (mul_nonneg (div_nonneg hc'_pos.le (by positivity)) (Real.exp_pos _).le)
    linarith
  unfold Triple.sample
  have hbrk_nn : 0 ≤ 2 * d * e + (a / (a + b) * Real.exp (-15 * Triple.radius)) * d ^ 2 +
      (c / (b + c) * Real.exp (-15 * Triple.radius)) * e ^ 2 := by
    have hre : 0 ≤ Real.exp (-15 * Triple.radius) := (Real.exp_pos _).le
    have h1 : 0 ≤ 2 * d * e := by nlinarith
    have h2 : 0 ≤ a / (a + b) * Real.exp (-15 * Triple.radius) * d ^ 2 :=
      mul_nonneg (mul_nonneg (div_nonneg ha.le (by linarith)) hre) (sq_nonneg d)
    have h3 : 0 ≤ c / (b + c) * Real.exp (-15 * Triple.radius) * e ^ 2 :=
      mul_nonneg (mul_nonneg (div_nonneg hc.le (by linarith)) hre) (sq_nonneg e)
    linarith
  exact mul_le_mul hfac hbrk hbrk_nn (div_nonneg (mul_pos ha'_pos hc'_pos).le (by linarith))

noncomputable def tripleScale (i : Index) : ℝ :=
  phi 0 * Real.exp (-(((centerOf (Triple.middle i) - centerOf (Triple.left i)) ^ 2 +
    (centerOf (Triple.right i) - centerOf (Triple.middle i)) ^ 2) / 2))

theorem tripleScale_pos (i : Index) : 0 < tripleScale i :=
  mul_pos (phi_pos 0) (Real.exp_pos _)

theorem minMass_pos (b : BandNo) : 0 < minMass b := by
  unfold minMass; apply Witsenhausen.Anchor.source_Ioo
  fin_cases b <;>
    simp +decide only [innerBand, signed, fixedBoxes, fixedCaps, flipBounds, Fin.snoc, Fin.castLT,
      Fin.isValue] <;>
    norm_num

set_option maxHeartbeats 800000 in
theorem nodePrice_sound {T : BandTable} (hT : T.Valid) (i : Index) (k : Node)
    {a b c x y z : ℝ}
    (ha : Observation (Triple.left i) (location i k) a x)
    (hb : Observation (Triple.middle i) (location i k) b y)
    (hc : Observation (Triple.right i) (location i k) c z) :
    tripleScale i * ((nodePrice T i k.val : ℕ) : ℝ) / S ≤
      Triple.sample a b c (y - x) (z - y) := by
  obtain ⟨mL, hmL, pL, qL, hpL_pos, hpL, hqL, ha_eq, hx_eq⟩ := ha
  obtain ⟨mM, hmM, pM, qM, hpM_pos, hpM, hqM, hb_eq, hy_eq⟩ := hb
  obtain ⟨mR, hmR, pR, qR, hpR_pos, hpR, hqR, hc_eq, hz_eq⟩ := hc
  have hmL_pos : 0 < mL := (minMass_pos _).trans_le hmL.1
  have hmM_pos : 0 < mM := (minMass_pos _).trans_le hmM.1
  have hmR_pos : 0 < mR := (minMass_pos _).trans_le hmR.1
  have ha_pos : 0 < a := by rw [ha_eq]; exact mul_pos (mul_pos hmL_pos (phi_pos _)) hpL_pos
  have hb_pos : 0 < b := by rw [hb_eq]; exact mul_pos (mul_pos hmM_pos (phi_pos _)) hpM_pos
  have hc_pos : 0 < c := by rw [hc_eq]; exact mul_pos (mul_pos hmR_pos (phi_pos _)) hpR_pos
  have hsample_nn : 0 ≤ Triple.sample a b c (y - x) (z - y) := by
    unfold Triple.sample
    exact mul_nonneg (div_nonneg (mul_pos ha_pos hc_pos).le (by positivity))
      (bracket_nn ha_pos hb_pos hc_pos _ _)
  unfold nodePrice
  dsimp only
  set bL := Triple.left i; set bM := Triple.middle i; set bR := Triple.right i
  set tIv := tIvOf k.val
  set dLIv := IV.sub ⟨T.cLo bM, T.cHi bM⟩ ⟨T.cLo bL, T.cHi bL⟩
  set dRIv := IV.sub ⟨T.cLo bR, T.cHi bR⟩ ⟨T.cLo bM, T.cHi bM⟩
  set zLIv := IV.add tIv dLIv
  set zRIv := IV.sub tIv dRIv
  split_ifs with g1 g2 g3 g4 g5 g6 g7
  · simpa using hsample_nn
  · simpa using hsample_nn
  · simpa using hsample_nn
  · simpa using hsample_nn
  · simpa using hsample_nn
  · simpa using hsample_nn
  · simpa using hsample_nn
  · have hewL : 0 < expNegDn (nmulUp wRad (IV.absUp zLIv)) := by
      have : expNegDn (nmulUp wRad (IV.absUp zLIv)) ≠ 0 := by simpa [Nat.beq_eq] using g1
      omega
    have hewM : 0 < expNegDn (nmulUp wRad (IV.absUp tIv)) := by
      have : expNegDn (nmulUp wRad (IV.absUp tIv)) ≠ 0 := by simpa [Nat.beq_eq] using g2
      omega
    have hewR : 0 < expNegDn (nmulUp wRad (IV.absUp zRIv)) := by
      have : expNegDn (nmulUp wRad (IV.absUp zRIv)) ≠ 0 := by simpa [Nat.beq_eq] using g3
      omega
    set tR : ℝ := -5 + ((k.val : ℝ) + 0.5) / 384
    set dLR : ℝ := centerOf bM - centerOf bL
    set dRR : ℝ := centerOf bR - centerOf bM
    have ht_mem : tIv.Mem tR := tIvOf_mem k.val
    have hdL_mem : dLIv.Mem dLR := IV.mem_sub (hT.c_mem bM) (hT.c_mem bL)
    have hdR_mem : dRIv.Mem dRR := IV.mem_sub (hT.c_mem bR) (hT.c_mem bM)
    have hzL_eq : location i k - centerOf bL = tR + dLR := by
      unfold location Triple.center tR dLR bM bL; ring
    have hzM_eq : location i k - centerOf bM = tR := by
      unfold location Triple.center tR bM; ring
    have hzR_eq : location i k - centerOf bR = tR - dRR := by
      unfold location Triple.center tR dRR bR bM; ring
    have hzL_mem : zLIv.Mem (location i k - centerOf bL) := hzL_eq ▸ IV.mem_add ht_mem hdL_mem
    have hzM_mem : tIv.Mem (location i k - centerOf bM) := hzM_eq ▸ ht_mem
    have hzR_mem : zRIv.Mem (location i k - centerOf bR) := hzR_eq ▸ IV.mem_sub ht_mem hdR_mem
    have hpqL := evalBandPQ_sound hT bL hzL_mem hewL (by simpa using hpL) (by simpa using hqL)
    have hpqM := evalBandPQ_sound hT bM hzM_mem hewM (by simpa using hpM) (by simpa using hqM)
    have hpqR := evalBandPQ_sound hT bR hzR_mem hewR (by simpa using hpR) (by simpa using hqR)
    set pLIv := (evalBandPQ T bL zLIv).1; set qLIv := (evalBandPQ T bL zLIv).2
    set pMIv := (evalBandPQ T bM tIv).1; set qMIv := (evalBandPQ T bM tIv).2
    set pRIv := (evalBandPQ T bR zRIv).1; set qRIv := (evalBandPQ T bR zRIv).2
    set pLLo := snPosMag pLIv.lo; set pLHi := snPosMag pLIv.hi
    set pMLo := snPosMag pMIv.lo; set pMHi := snPosMag pMIv.hi
    set pRLo := snPosMag pRIv.lo; set pRHi := snPosMag pRIv.hi
    have hpLLo_pos : 0 < pLLo := by
      simp only [Bool.or_eq_true, Nat.beq_eq, not_or] at g4; omega
    have hpMLo_pos : 0 < pMLo := by
      simp only [Bool.or_eq_true, Nat.beq_eq, not_or] at g4; omega
    have hpRLo_pos : 0 < pRLo := by
      simp only [Bool.or_eq_true, Nat.beq_eq, not_or] at g4; omega
    have hpL_lo : (pLLo : ℝ) / S ≤ pL := (snPosMag_le pLIv.lo hpLLo_pos).trans hpqL.1.1
    have hpM_lo : (pMLo : ℝ) / S ≤ pM := (snPosMag_le pMIv.lo hpMLo_pos).trans hpqM.1.1
    have hpR_lo : (pRLo : ℝ) / S ≤ pR := (snPosMag_le pRIv.lo hpRLo_pos).trans hpqR.1.1
    have hpL_hi : pL ≤ (pLHi : ℝ) / S := by
      have hpos : 0 < pLIv.hi.toReal := hpL_pos.trans_le hpqL.1.2
      have hneg : pLIv.hi.neg = false := by
        cases h : pLIv.hi.neg
        · rfl
        · simp [SN.toReal, h] at hpos; linarith [div_nonneg (Nat.cast_nonneg pLIv.hi.mag) S_pos.le]
      simpa [pLHi, snPosMag, hneg, SN.toReal] using hpqL.1.2
    have hpM_hi : pM ≤ (pMHi : ℝ) / S := by
      have hpos : 0 < pMIv.hi.toReal := hpM_pos.trans_le hpqM.1.2
      have hneg : pMIv.hi.neg = false := by
        cases h : pMIv.hi.neg
        · rfl
        · simp [SN.toReal, h] at hpos; linarith [div_nonneg (Nat.cast_nonneg pMIv.hi.mag) S_pos.le]
      simpa [pMHi, snPosMag, hneg, SN.toReal] using hpqM.1.2
    have hpR_hi : pR ≤ (pRHi : ℝ) / S := by
      have hpos : 0 < pRIv.hi.toReal := hpR_pos.trans_le hpqR.1.2
      have hneg : pRIv.hi.neg = false := by
        cases h : pRIv.hi.neg
        · rfl
        · simp [SN.toReal, h] at hpos; linarith [div_nonneg (Nat.cast_nonneg pRIv.hi.mag) S_pos.le]
      simpa [pRHi, snPosMag, hneg, SN.toReal] using hpqR.1.2
    set rLIv := divQbyP qLIv pLLo pLHi
    set rMIv := divQbyP qMIv pMLo pMHi
    set rRIv := divQbyP qRIv pRLo pRHi
    have hrL := divQbyP_mem hpqL.2 hpLLo_pos hpL_lo hpL_hi
    have hrM := divQbyP_mem hpqM.2 hpMLo_pos hpM_lo hpM_hi
    have hrR := divQbyP_mem hpqR.2 hpRLo_pos hpR_lo hpR_hi
    set dGap := SN.sub (SN.sub (SN.add dLIv.lo rMIv.lo) rLIv.hi) (SN.pos gapPen)
    set eGap := SN.sub (SN.sub (SN.add dRIv.lo rRIv.lo) rMIv.hi) (SN.pos gapPen)
    set dLo := snPosMag dGap; set eLo := snPosMag eGap
    have hdLo_pos : 0 < dLo := by simp only [Bool.or_eq_true, Nat.beq_eq, not_or] at g5; omega
    have heLo_pos : 0 < eLo := by simp only [Bool.or_eq_true, Nat.beq_eq, not_or] at g5; omega
    have hd_le_gap : (dLo : ℝ) / S ≤ gapLow (y - x) := by
      refine le_max_of_le_left ?_
      have h1 := snPosMag_le dGap hdLo_pos
      simp only [dGap, SN.toReal_sub, SN.toReal_add, SN.toReal_pos] at h1
      have hyx : y - x = dLR + qM / pM - qL / pL := by rw [hy_eq, hx_eq]; unfold dLR bM bL; ring
      linarith [hdL_mem.1, hrM.1, hrL.2, gapPen_ge]
    have he_le_gap : (eLo : ℝ) / S ≤ gapLow (z - y) := by
      refine le_max_of_le_left ?_
      have h1 := snPosMag_le eGap heLo_pos
      simp only [eGap, SN.toReal_sub, SN.toReal_add, SN.toReal_pos] at h1
      have hzy : z - y = dRR + qR / pR - qM / pM := by rw [hz_eq, hy_eq]; unfold dRR bR bM; ring
      linarith [hdR_mem.1, hrR.1, hrM.2, gapPen_ge]
    set t2Up := nmulUp (IV.absUp tIv) (IV.absUp tIv)
    set diffIv := IV.sub dLIv dRIv
    set dtIv := IV.mul diffIv tIv
    set numArgUp := SN.divNatUp (SN.add (SN.pos t2Up) (SN.add dtIv.hi dtIv.hi)) 2
    set expNumDn := expSNDn (SN.opp numArgUp)
    have hnumArg : (tR ^ 2 + 2 * (dLR - dRR) * tR) / 2 ≤ numArgUp.toReal := by
      have ht2 : tR ^ 2 ≤ (t2Up : ℝ) / S := by
        have ha := IV.abs_le_absUp ht_mem
        calc tR ^ 2 = |tR| * |tR| := by rw [← sq, sq_abs]
          _ ≤ _ * _ := mul_le_mul ha ha (abs_nonneg _) (div_nonneg (Nat.cast_nonneg _) S_pos.le)
          _ ≤ _ := le_nmulUp _ _
      have hdt := (IV.mem_mul (IV.mem_sub hdL_mem hdR_mem) ht_mem).2
      have hsum : tR ^ 2 + 2 * (dLR - dRR) * tR ≤ (SN.add (SN.pos t2Up) (SN.add dtIv.hi dtIv.hi)).toReal := by
        rw [SN.toReal_add, SN.toReal_pos, SN.toReal_add]; linarith
      exact (div_le_div_of_nonneg_right hsum (by norm_num)).trans
        (SN.le_divNatUp _ (by decide : 0 < 2))
    have hexpNum : (expNumDn : ℝ) / S ≤ Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2)) := by
      refine (expSNDn_le (SN.opp numArgUp)).trans (Real.exp_le_exp.mpr ?_)
      rw [SN.toReal_opp]; linarith
    set dL2Iv := IV.mul dLIv dLIv; set dLtIv := IV.mul dLIv tIv
    set eLIv := IV.divNat (IV.add dL2Iv (IV.add dLtIv dLtIv)) 2
    set dR2Iv := IV.mul dRIv dRIv; set dRtIv := IV.mul dRIv tIv
    set eRIv := IV.divNat (IV.sub dR2Iv (IV.add dRtIv dRtIv)) 2
    set eLR : ℝ := (dLR ^ 2 + 2 * dLR * tR) / 2
    set eRR : ℝ := (dRR ^ 2 - 2 * dRR * tR) / 2
    have heL_mem : eLIv.Mem eLR := by
      have hsq : dL2Iv.Mem (dLR * dLR) := IV.mem_mul hdL_mem hdL_mem
      have hpr : dLtIv.Mem (dLR * tR) := IV.mem_mul hdL_mem ht_mem
      have h2 := IV.mem_divNat (by decide : 0 < 2) (IV.mem_add hsq (IV.mem_add hpr hpr))
      convert h2 using 1; unfold eLR; ring
    have heR_mem : eRIv.Mem eRR := by
      have hsq : dR2Iv.Mem (dRR * dRR) := IV.mem_mul hdR_mem hdR_mem
      have hpr : dRtIv.Mem (dRR * tR) := IV.mem_mul hdR_mem ht_mem
      have h2 := IV.mem_divNat (by decide : 0 < 2) (IV.mem_sub hsq (IV.mem_add hpr hpr))
      convert h2 using 1; unfold eRR; ring
    set negEL1 := SN.opp eLIv.lo; set negER1 := SN.opp eRIv.lo
    have hnegEL1 : negEL1.neg = false → 0 < expNegDn negEL1.mag := by
      intro hnf; simp only [Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true', Nat.beq_eq, not_or] at g6
      have h1 := g6.1; simp only [hnf, not_and] at h1; have := h1 trivial; omega
    have hnegER1 : negER1.neg = false → 0 < expNegDn negER1.mag := by
      intro hnf; simp only [Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true', Nat.beq_eq, not_or] at g6
      have h2 := g6.2; simp only [hnf, not_and] at h2; have := h2 trivial; omega
    set rLDn := expSNDn (SN.opp eLIv.hi); set rLUp := expSNUp negEL1
    set rRDn := expSNDn (SN.opp eRIv.hi); set rRUp := expSNUp negER1
    have hrL_dn : (rLDn : ℝ) / S ≤ Real.exp (-eLR) :=
      (expSNDn_le _).trans (Real.exp_le_exp.mpr (by rw [SN.toReal_opp]; linarith [heL_mem.2]))
    have hrL_up : Real.exp (-eLR) ≤ (rLUp : ℝ) / S :=
      (Real.exp_le_exp.mpr (by rw [SN.toReal_opp]; linarith [heL_mem.1])).trans (le_expSNUp negEL1 hnegEL1)
    have hrR_dn : (rRDn : ℝ) / S ≤ Real.exp (-eRR) :=
      (expSNDn_le _).trans (Real.exp_le_exp.mpr (by rw [SN.toReal_opp]; linarith [heR_mem.2]))
    have hrR_up : Real.exp (-eRR) ≤ (rRUp : ℝ) / S :=
      (Real.exp_le_exp.mpr (by rw [SN.toReal_opp]; linarith [heR_mem.1])).trans (le_expSNUp negER1 hnegER1)
    set a0Dn := nmulDn (T.minMassDn bL) pLLo
    set c0Dn := nmulDn (T.minMassDn bR) pRLo
    set b0Up := nmulUp (T.maxMassUp bM) pMHi
    have ha0_le : (a0Dn : ℝ) / S ≤ mL * pL :=
      (nmulDn_le _ _).trans (mul_le_mul ((hT.minM_le bL).trans hmL.1) hpL_lo
        (div_nonneg (Nat.cast_nonneg _) S_pos.le) hmL_pos.le)
    have hc0_le : (c0Dn : ℝ) / S ≤ mR * pR :=
      (nmulDn_le _ _).trans (mul_le_mul ((hT.minM_le bR).trans hmR.1) hpR_lo
        (div_nonneg (Nat.cast_nonneg _) S_pos.le) hmR_pos.le)
    have hb0_ge : mM * pM ≤ (b0Up : ℝ) / S :=
      (mul_le_mul (hmM.2.trans (hT.maxM_ge bM)) hpM_hi hpM_pos.le
        (div_nonneg (Nat.cast_nonneg _) S_pos.le)).trans (le_nmulUp _ _)
    by_cases ha0z : a0Dn = 0
    · have h0 : nmulDn (nmulDn a0Dn c0Dn) expNumDn = 0 := by
        rw [ha0z]; change (0 * c0Dn / S * expNumDn) / S = 0; simp
      have h1 : nsdivDn (nmulDn (nmulDn a0Dn c0Dn) expNumDn) (Nat.add (Nat.add (nmulUp a0Dn rLUp) b0Up) (nmulUp c0Dn rRUp)) = 0 := by
        rw [h0]; change (S * 0) / _ = 0; simp
      have h2 : nmulDn (nsdivDn (nmulDn (nmulDn a0Dn c0Dn) expNumDn) (Nat.add (Nat.add (nmulUp a0Dn rLUp) b0Up) (nmulUp c0Dn rRUp)))
          (Nat.add (Nat.mul 2 (nmulDn dLo eLo)) (nmulDn slopeDn (Nat.add (nmulDn (nsdivDn (nmulDn a0Dn rLDn) (Nat.add (nmulDn a0Dn rLDn) b0Up)) (nmulDn dLo dLo))
            (nmulDn (nsdivDn (nmulDn c0Dn rRDn) (Nat.add (nmulDn c0Dn rRDn) b0Up)) (nmulDn eLo eLo))))) = 0 := by
        rw [h1]; change (0 * _) / S = 0; simp
      rw [h2]; simpa using hsample_nn
    by_cases hc0z : c0Dn = 0
    · have h0 : nmulDn (nmulDn a0Dn c0Dn) expNumDn = 0 := by
        rw [hc0z]; change (a0Dn * 0 / S * expNumDn) / S = 0; simp
      have h1 : nsdivDn (nmulDn (nmulDn a0Dn c0Dn) expNumDn) (Nat.add (Nat.add (nmulUp a0Dn rLUp) b0Up) (nmulUp c0Dn rRUp)) = 0 := by
        rw [h0]; change (S * 0) / _ = 0; simp
      have h2 : nmulDn (nsdivDn (nmulDn (nmulDn a0Dn c0Dn) expNumDn) (Nat.add (Nat.add (nmulUp a0Dn rLUp) b0Up) (nmulUp c0Dn rRUp)))
          (Nat.add (Nat.mul 2 (nmulDn dLo eLo)) (nmulDn slopeDn (Nat.add (nmulDn (nsdivDn (nmulDn a0Dn rLDn) (Nat.add (nmulDn a0Dn rLDn) b0Up)) (nmulDn dLo dLo))
            (nmulDn (nsdivDn (nmulDn c0Dn rRDn) (Nat.add (nmulDn c0Dn rRDn) b0Up)) (nmulDn eLo eLo))))) = 0 := by
        rw [h1]; change (0 * _) / S = 0; simp
      rw [h2]; simpa using hsample_nn
    have ha0_pos : (0 : ℝ) < (a0Dn : ℝ) / S := div_pos (Nat.cast_pos.mpr (Nat.pos_of_ne_zero ha0z)) S_pos
    have hc0_pos : (0 : ℝ) < (c0Dn : ℝ) / S := div_pos (Nat.cast_pos.mpr (Nat.pos_of_ne_zero hc0z)) S_pos
    have hb0_pos : (0 : ℝ) < (b0Up : ℝ) / S := (mul_pos hmM_pos hpM_pos).trans_le hb0_ge
    set a_lo := ((a0Dn : ℝ) / S) * phi (tR + dLR)
    set b_hi := ((b0Up : ℝ) / S) * phi tR
    set c_lo := ((c0Dn : ℝ) / S) * phi (tR - dRR)
    have ha_lo_pos : 0 < a_lo := mul_pos ha0_pos (phi_pos _)
    have hc_lo_pos : 0 < c_lo := mul_pos hc0_pos (phi_pos _)
    have ha_lo_le : a_lo ≤ a := by
      rw [ha_eq, hzL_eq, mul_right_comm]
      exact mul_le_mul_of_nonneg_right ha0_le (phi_pos _).le
    have hb_le_hi : b ≤ b_hi := by
      rw [hb_eq, hzM_eq, mul_right_comm]
      exact mul_le_mul_of_nonneg_right hb0_ge (phi_pos _).le
    have hc_lo_le : c_lo ≤ c := by
      rw [hc_eq, hzR_eq, mul_right_comm]
      exact mul_le_mul_of_nonneg_right hc0_le (phi_pos _).le
    have hmono := sample_mono_gap ha_lo_pos ha_lo_le hb_pos hb_le_hi hc_lo_pos hc_lo_le
      (div_nonneg (Nat.cast_nonneg _) S_pos.le) hd_le_gap
      (div_nonneg (Nat.cast_nonneg _) S_pos.le) he_le_gap
    refine le_trans ?_ hmono
    have hphiL : phi (tR + dLR) = phi tR * Real.exp (-eLR) := by
      rw [phi_exp (tR + dLR), phi_exp tR, mul_assoc, ← Real.exp_add]; congr 2; unfold eLR; ring
    have hphiR : phi (tR - dRR) = phi tR * Real.exp (-eRR) := by
      rw [phi_exp (tR - dRR), phi_exp tR, mul_assoc, ← Real.exp_add]; congr 2; unfold eRR; ring
    have hphiNum : phi (tR + dLR) * phi (tR - dRR) =
        tripleScale i * phi tR * Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2)) := by
      unfold tripleScale
      rw [phi_exp (tR + dLR), phi_exp (tR - dRR), phi_exp tR]
      have h1 : Real.exp (-((tR + dLR) ^ 2 / 2)) * Real.exp (-((tR - dRR) ^ 2 / 2)) =
          Real.exp (-((dLR ^ 2 + dRR ^ 2) / 2)) * Real.exp (-(tR ^ 2 / 2)) *
            Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2)) := by
        simp only [← Real.exp_add]; congr 1; ring
      change phi 0 * Real.exp (-((tR + dLR) ^ 2 / 2)) * (phi 0 * Real.exp (-((tR - dRR) ^ 2 / 2))) =
        phi 0 * Real.exp (-((dLR ^ 2 + dRR ^ 2) / 2)) * (phi 0 * Real.exp (-(tR ^ 2 / 2))) *
          Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2))
      calc phi 0 * Real.exp (-((tR + dLR) ^ 2 / 2)) * (phi 0 * Real.exp (-((tR - dRR) ^ 2 / 2)))
          = phi 0 * phi 0 * (Real.exp (-((tR + dLR) ^ 2 / 2)) * Real.exp (-((tR - dRR) ^ 2 / 2))) := by ring
        _ = phi 0 * phi 0 * (Real.exp (-((dLR ^ 2 + dRR ^ 2) / 2)) * Real.exp (-(tR ^ 2 / 2)) *
            Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2))) := by rw [h1]
        _ = _ := by ring
    set uLDn := nmulDn a0Dn rLDn; set uLUp := nmulUp a0Dn rLUp
    set uRDn := nmulDn c0Dn rRDn; set uRUp := nmulUp c0Dn rRUp
    set denF := Nat.add (Nat.add uLUp b0Up) uRUp
    set denL := Nat.add uLDn b0Up
    set denR := Nat.add uRDn b0Up
    have hdenF_pos : 0 < denF := by simp only [Bool.or_eq_true, Nat.beq_eq, not_or] at g7; omega
    have hdenL_pos : 0 < denL := by simp only [Bool.or_eq_true, Nat.beq_eq, not_or] at g7; omega
    have hdenR_pos : 0 < denR := by simp only [Bool.or_eq_true, Nat.beq_eq, not_or] at g7; omega
    have huL_dn : (uLDn : ℝ) / S ≤ ((a0Dn : ℝ) / S) * Real.exp (-eLR) :=
      (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_left hrL_dn ha0_pos.le)
    have huL_up : ((a0Dn : ℝ) / S) * Real.exp (-eLR) ≤ (uLUp : ℝ) / S :=
      (mul_le_mul_of_nonneg_left hrL_up ha0_pos.le).trans (le_nmulUp _ _)
    have huR_dn : (uRDn : ℝ) / S ≤ ((c0Dn : ℝ) / S) * Real.exp (-eRR) :=
      (nmulDn_le _ _).trans (mul_le_mul_of_nonneg_left hrR_dn hc0_pos.le)
    have huR_up : ((c0Dn : ℝ) / S) * Real.exp (-eRR) ≤ (uRUp : ℝ) / S :=
      (mul_le_mul_of_nonneg_left hrR_up hc0_pos.le).trans (le_nmulUp _ _)
    set numF := nmulDn (nmulDn a0Dn c0Dn) expNumDn
    set factorDn := nsdivDn numF denF
    have hfactor_le : tripleScale i * ((factorDn : ℝ) / S) ≤ a_lo * c_lo / (a_lo + b_hi + c_lo) := by
      have h1 : ((factorDn : ℝ) / S) ≤
          (((a0Dn : ℝ) / S) * ((c0Dn : ℝ) / S) * Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2))) /
          (((a0Dn : ℝ) / S) * Real.exp (-eLR) + ((b0Up : ℝ) / S) + ((c0Dn : ℝ) / S) * Real.exp (-eRR)) := by
        have hns := nsdivDn_le numF hdenF_pos
        have hnum : (numF : ℝ) / S ≤ ((a0Dn : ℝ) / S) * ((c0Dn : ℝ) / S) * Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2)) := by
          calc (numF : ℝ) / S ≤ (((nmulDn a0Dn c0Dn : ℕ) : ℝ) / S) * ((expNumDn : ℝ) / S) := nmulDn_le _ _
            _ ≤ (((a0Dn : ℝ) / S) * ((c0Dn : ℝ) / S)) * Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2)) :=
              mul_le_mul (nmulDn_le a0Dn c0Dn) hexpNum (div_nonneg (Nat.cast_nonneg _) S_pos.le) (by positivity)
        have hden : ((a0Dn : ℝ) / S) * Real.exp (-eLR) + ((b0Up : ℝ) / S) + ((c0Dn : ℝ) / S) * Real.exp (-eRR) ≤
            (denF : ℝ) / S := by
          simp only [denF, Nat.add_eq, Nat.cast_add, add_div]; linarith
        refine hns.trans ?_
        have hden_pos : 0 < ((a0Dn : ℝ) / S) * Real.exp (-eLR) + ((b0Up : ℝ) / S) + ((c0Dn : ℝ) / S) * Real.exp (-eRR) := by
          positivity
        calc ((numF : ℝ) / S) / ((denF : ℝ) / S)
            ≤ ((numF : ℝ) / S) / (((a0Dn : ℝ) / S) * Real.exp (-eLR) + ((b0Up : ℝ) / S) + ((c0Dn : ℝ) / S) * Real.exp (-eRR)) :=
              div_le_div_of_nonneg_left (div_nonneg (Nat.cast_nonneg _) S_pos.le) hden_pos hden
          _ ≤ _ := div_le_div_of_nonneg_right hnum hden_pos.le
      have hmul := mul_le_mul_of_nonneg_left h1 (tripleScale_pos i).le
      refine hmul.trans_eq ?_
      have hph_ne : phi tR ≠ 0 := (phi_pos tR).ne'
      have hnum_eq : a_lo * c_lo =
          tripleScale i * (((a0Dn : ℝ) / S) * ((c0Dn : ℝ) / S) * Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2))) * phi tR := by
        simp only [a_lo, c_lo]
        calc ((a0Dn : ℝ) / S) * phi (tR + dLR) * (((c0Dn : ℝ) / S) * phi (tR - dRR))
            = ((a0Dn : ℝ) / S) * ((c0Dn : ℝ) / S) * (phi (tR + dLR) * phi (tR - dRR)) := by ring
          _ = ((a0Dn : ℝ) / S) * ((c0Dn : ℝ) / S) *
              (tripleScale i * phi tR * Real.exp (-((tR ^ 2 + 2 * (dLR - dRR) * tR) / 2))) := by rw [hphiNum]
          _ = _ := by ring
      have hden_eq : a_lo + b_hi + c_lo =
          (((a0Dn : ℝ) / S) * Real.exp (-eLR) + ((b0Up : ℝ) / S) + ((c0Dn : ℝ) / S) * Real.exp (-eRR)) * phi tR := by
        simp only [a_lo, b_hi, c_lo, hphiL, hphiR]; ring
      rw [hnum_eq, hden_eq, mul_div_mul_right _ _ hph_ne]; ring
    set d2 := nmulDn dLo dLo; set e2 := nmulDn eLo eLo
    set term1 := Nat.mul 2 (nmulDn dLo eLo)
    set pFrac := nsdivDn uLDn denL; set qFrac := nsdivDn uRDn denR
    set term2 := nmulDn slopeDn (Nat.add (nmulDn pFrac d2) (nmulDn qFrac e2))
    set brkDn := Nat.add term1 term2
    have hbrk_le : (brkDn : ℝ) / S ≤
        2 * ((dLo : ℝ) / S) * ((eLo : ℝ) / S) +
        (a_lo / (a_lo + b_hi) * Real.exp (-15 * Triple.radius)) * ((dLo : ℝ) / S) ^ 2 +
        (c_lo / (b_hi + c_lo) * Real.exp (-15 * Triple.radius)) * ((eLo : ℝ) / S) ^ 2 := by
      have ht1 : (term1 : ℝ) / S ≤ 2 * ((dLo : ℝ) / S) * ((eLo : ℝ) / S) := by
        have h := nmulDn_le dLo eLo
        have heq : (term1 : ℝ) / S = 2 * ((nmulDn dLo eLo : ℕ) : ℝ) / S := by
          simp only [term1, Nat.mul_eq, Nat.cast_mul, Nat.cast_ofNat]
        rw [heq, mul_div_assoc]; linarith only [h]
      have hpF : (pFrac : ℝ) / S ≤ a_lo / (a_lo + b_hi) := by
        have hph_ne : phi tR ≠ 0 := (phi_pos tR).ne'
        have hrat : a_lo / (a_lo + b_hi) =
            (((a0Dn : ℝ) / S) * Real.exp (-eLR)) / (((a0Dn : ℝ) / S) * Real.exp (-eLR) + ((b0Up : ℝ) / S)) := by
          simp only [a_lo, b_hi, hphiL]; field_simp [hph_ne]
        rw [hrat]
        refine (nsdivDn_le uLDn hdenL_pos).trans ?_
        have hdenL_eq : (denL : ℝ) / S = (uLDn : ℝ) / S + (b0Up : ℝ) / S := by
          simp only [denL, Nat.add_eq, Nat.cast_add, add_div]
        rw [hdenL_eq]
        have hd1 : 0 < (uLDn : ℝ) / S + (b0Up : ℝ) / S := add_pos_of_nonneg_of_pos (div_nonneg (Nat.cast_nonneg _) S_pos.le) hb0_pos
        have hd2 : 0 < ((a0Dn : ℝ) / S) * Real.exp (-eLR) + (b0Up : ℝ) / S := add_pos (mul_pos ha0_pos (Real.exp_pos _)) hb0_pos
        rw [div_le_div_iff₀ hd1 hd2]
        have hm := mul_le_mul_of_nonneg_right huL_dn hb0_pos.le
        linarith only [hm]
      have hqF : (qFrac : ℝ) / S ≤ c_lo / (b_hi + c_lo) := by
        have hph_ne : phi tR ≠ 0 := (phi_pos tR).ne'
        have hrat : c_lo / (b_hi + c_lo) =
            (((c0Dn : ℝ) / S) * Real.exp (-eRR)) / (((b0Up : ℝ) / S) + ((c0Dn : ℝ) / S) * Real.exp (-eRR)) := by
          simp only [c_lo, b_hi, hphiR]; field_simp [hph_ne]
        rw [hrat]
        refine (nsdivDn_le uRDn hdenR_pos).trans ?_
        have hdenR_eq : (denR : ℝ) / S = (uRDn : ℝ) / S + (b0Up : ℝ) / S := by
          simp only [denR, Nat.add_eq, Nat.cast_add, add_div]
        rw [hdenR_eq]
        have hd1 : 0 < (uRDn : ℝ) / S + (b0Up : ℝ) / S := add_pos_of_nonneg_of_pos (div_nonneg (Nat.cast_nonneg _) S_pos.le) hb0_pos
        have hd2 : 0 < (b0Up : ℝ) / S + ((c0Dn : ℝ) / S) * Real.exp (-eRR) := add_pos hb0_pos (mul_pos hc0_pos (Real.exp_pos _))
        rw [div_le_div_iff₀ hd1 hd2]
        have hm := mul_le_mul_of_nonneg_right huR_dn hb0_pos.le
        linarith only [hm]
      have hd2_le : (d2 : ℝ) / S ≤ ((dLo : ℝ) / S) ^ 2 := by simpa [sq] using nmulDn_le dLo dLo
      have he2_le : (e2 : ℝ) / S ≤ ((eLo : ℝ) / S) ^ 2 := by simpa [sq] using nmulDn_le eLo eLo
      have hpd : ((nmulDn pFrac d2 : ℕ) : ℝ) / S ≤ (a_lo / (a_lo + b_hi)) * ((dLo : ℝ) / S) ^ 2 :=
        (nmulDn_le _ _).trans (mul_le_mul hpF hd2_le (div_nonneg (Nat.cast_nonneg _) S_pos.le)
          (div_nonneg ha_lo_pos.le (add_pos ha_lo_pos (mul_pos hb0_pos (phi_pos _))).le))
      have hqe : ((nmulDn qFrac e2 : ℕ) : ℝ) / S ≤ (c_lo / (b_hi + c_lo)) * ((eLo : ℝ) / S) ^ 2 :=
        (nmulDn_le _ _).trans (mul_le_mul hqF he2_le (div_nonneg (Nat.cast_nonneg _) S_pos.le)
          (div_nonneg hc_lo_pos.le (add_pos (mul_pos hb0_pos (phi_pos _)) hc_lo_pos).le))
      have ht2 : (term2 : ℝ) / S ≤ Real.exp (-15 * Triple.radius) *
          ((a_lo / (a_lo + b_hi)) * ((dLo : ℝ) / S) ^ 2 + (c_lo / (b_hi + c_lo)) * ((eLo : ℝ) / S) ^ 2) := by
        refine (nmulDn_le _ _).trans ?_
        have hadd : ((Nat.add (nmulDn pFrac d2) (nmulDn qFrac e2) : ℕ) : ℝ) / S ≤
            (a_lo / (a_lo + b_hi)) * ((dLo : ℝ) / S) ^ 2 + (c_lo / (b_hi + c_lo)) * ((eLo : ℝ) / S) ^ 2 := by
          simp only [Nat.add_eq, Nat.cast_add, add_div]; linarith only [hpd, hqe]
        exact mul_le_mul slopeDn_le hadd (div_nonneg (Nat.cast_nonneg _) S_pos.le) (Real.exp_pos _).le
      simp only [brkDn, Nat.add_eq, Nat.cast_add, add_div]
      linarith only [ht1, ht2]
    have hprod : tripleScale i * (((nmulDn factorDn brkDn : ℕ) : ℝ) / S) ≤
        (tripleScale i * ((factorDn : ℝ) / S)) * ((brkDn : ℝ) / S) := by
      have h := nmulDn_le factorDn brkDn
      have h1 := mul_le_mul_of_nonneg_left h (tripleScale_pos i).le
      linarith only [h1]
    have hfac_nn : 0 ≤ a_lo * c_lo / (a_lo + b_hi + c_lo) :=
      div_nonneg (mul_pos ha_lo_pos hc_lo_pos).le (add_pos (add_pos ha_lo_pos (mul_pos hb0_pos (phi_pos _))) hc_lo_pos).le
    have hfin := mul_le_mul hfactor_le hbrk_le (div_nonneg (Nat.cast_nonneg _) S_pos.le) hfac_nn
    rw [mul_div_assoc]
    exact hprod.trans hfin

/-! ### Part 9: Sharded Range Sum and Main Assembly Theorem -/

def sumRangeAux (T : BandTable) (i : Index) (lo : ℕ) : ℕ → ℕ → ℕ
  | 0, acc => acc
  | n + 1, acc =>
    let v := nodePrice T i (Nat.add lo n)
    bindN (Nat.add acc v) fun acc' => sumRangeAux T i lo n acc'

def sumRange (T : BandTable) (i : Index) (lo hi : ℕ) : ℕ :=
  sumRangeAux T i lo (Nat.sub hi lo) 0

theorem sumRangeAux_eq (T : BandTable) (i : Index) (lo n acc : ℕ) :
    sumRangeAux T i lo n acc = acc + ∑ j ∈ Finset.range n, nodePrice T i (lo + j) := by
  induction n generalizing acc with
  | zero => simp [sumRangeAux]
  | succ n ih =>
    simp only [sumRangeAux, bindN_eq]
    rw [ih (Nat.add acc (nodePrice T i (Nat.add lo n))), Finset.sum_range_succ]
    simp only [Nat.add_eq]; omega

theorem sumRange_eq (T : BandTable) (i : Index) (lo hi : ℕ) (hle : lo ≤ hi) :
    sumRange T i lo hi = ∑ k ∈ Finset.Ico lo hi, nodePrice T i k := by
  unfold sumRange
  rw [sumRangeAux_eq, zero_add]
  have hsub : Nat.sub hi lo = hi - lo := rfl
  rw [hsub]
  have heq : ∑ j ∈ Finset.range (hi - lo), nodePrice T i (lo + j) =
      ∑ k ∈ Finset.Ico lo hi, nodePrice T i k := by
    rw [← Nat.Ico_zero_eq_range]
    have h1 := Finset.sum_Ico_add' (fun k => nodePrice T i k) 0 (hi - lo) lo
    simp only [zero_add, Nat.sub_add_cancel hle] at h1
    simpa only [add_comm] using h1
  exact heq

theorem sumRange_split (T : BandTable) (i : Index) (lo mid hi : ℕ)
    (h1 : lo ≤ mid) (h2 : mid ≤ hi) :
    sumRange T i lo hi = sumRange T i lo mid + sumRange T i mid hi := by
  rw [sumRange_eq T i lo hi (h1.trans h2), sumRange_eq T i lo mid h1, sumRange_eq T i mid hi h2]
  exact (Finset.sum_Ico_consecutive (fun k => nodePrice T i k) h1 h2).symm

theorem triple_of_sumRange {T : BandTable} (hT : T.Valid) (i : Index)
    (lo hi : ℕ) (hle : lo ≤ hi) (hhi : hi ≤ 3840)
    (target : ℕ) (hsum : target ≤ sumRange T i lo hi)
    (hpart : Triple.part i ≤ Triple.weight * tripleScale i * ((target : ℝ) / S)) :
    ∃ price : Triple.Node → ℝ,
      Triple.part i ≤ ∑ k, Triple.weight * price k ∧
      ∀ k a b c x y z,
        Observation (Triple.left i) (location i k) a x →
        Observation (Triple.middle i) (location i k) b y →
        Observation (Triple.right i) (location i k) c z →
        price k ≤ Triple.sample a b c (y - x) (z - y) := by
  refine ⟨fun k => if lo ≤ k.val ∧ k.val < hi then tripleScale i * ((nodePrice T i k.val : ℕ) : ℝ) / S else 0,
    ?_, ?_⟩
  · rw [← Finset.mul_sum]
    have hsum_eq : (∑ k : Triple.Node,
        (if lo ≤ k.val ∧ k.val < hi then tripleScale i * ((nodePrice T i k.val : ℕ) : ℝ) / S else 0)) =
        tripleScale i * ((sumRange T i lo hi : ℕ) : ℝ) / S := by
      rw [sumRange_eq T i lo hi hle]
      rw [Fin.sum_univ_eq_sum_range (fun k => if lo ≤ k ∧ k < hi then
        tripleScale i * ((nodePrice T i k : ℕ) : ℝ) / S else 0)]
      have hflt : (∑ k ∈ Finset.range 3840,
          if lo ≤ k ∧ k < hi then tripleScale i * ((nodePrice T i k : ℕ) : ℝ) / S else 0) =
          ∑ k ∈ Finset.Ico lo hi, tripleScale i * ((nodePrice T i k : ℕ) : ℝ) / S := by
        rw [← Finset.sum_filter]
        apply Finset.sum_congr _ (fun _ _ => rfl)
        ext k; simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ico]
        omega
      rw [hflt, Nat.cast_sum, Finset.mul_sum, Finset.sum_div]
    rw [hsum_eq]
    have hwt_nn : 0 ≤ Triple.weight := by unfold Triple.weight; positivity
    have hmono : ((target : ℝ) / S) ≤ ((sumRange T i lo hi : ℕ) : ℝ) / S :=
      div_le_div_of_nonneg_right (Nat.cast_le.mpr hsum) S_pos.le
    calc Triple.part i ≤ Triple.weight * tripleScale i * ((target : ℝ) / S) := hpart
      _ ≤ Triple.weight * tripleScale i * (((sumRange T i lo hi : ℕ) : ℝ) / S) :=
          mul_le_mul_of_nonneg_left hmono (mul_nonneg hwt_nn (tripleScale_pos i).le)
      _ = Triple.weight * (tripleScale i * ((sumRange T i lo hi : ℕ) : ℝ) / S) := by ring
  · intro k a b c x y z ha hb hc
    dsimp only
    split_ifs with hk
    · exact nodePrice_sound hT i k ha hb hc
    · obtain ⟨mL, hmL, pL, qL, hpL_pos, _, _, ha_eq, _⟩ := ha
      obtain ⟨mM, hmM, pM, qM, hpM_pos, _, _, hb_eq, _⟩ := hb
      obtain ⟨mR, hmR, pR, qR, hpR_pos, _, _, hc_eq, _⟩ := hc
      have hmL_pos : 0 < mL := (minMass_pos _).trans_le hmL.1
      have hmM_pos : 0 < mM := (minMass_pos _).trans_le hmM.1
      have hmR_pos : 0 < mR := (minMass_pos _).trans_le hmR.1
      have ha_pos : 0 < a := by rw [ha_eq]; exact mul_pos (mul_pos hmL_pos (phi_pos _)) hpL_pos
      have hb_pos : 0 < b := by rw [hb_eq]; exact mul_pos (mul_pos hmM_pos (phi_pos _)) hpM_pos
      have hc_pos : 0 < c := by rw [hc_eq]; exact mul_pos (mul_pos hmR_pos (phi_pos _)) hpR_pos
      unfold Triple.sample
      exact mul_nonneg (div_nonneg (mul_pos ha_pos hc_pos).le (by positivity))
        (bracket_nn ha_pos hb_pos hc_pos _ _)

end Witsenhausen.Anchor.Discharge.TriplesCert
