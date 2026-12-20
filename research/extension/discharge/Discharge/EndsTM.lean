import Discharge.Fix

/-! Taylor models for the endpoint risks.

A model `T` stands for functions `f v t` on `|v| ≤ h`, `|t| ≤ t0`: its list
`T.c` of pairs `(p, q)` is the polynomial `∑ (p + q t) vᵏ` in units of `2⁻⁶⁴`,
and `|f v t - P v t| ≤ e0 + e1 |t|`. Products, the exponential and the inverse
fold every `t²` term into `e1`, so the error stays proportional to `|t|` and
the constant error stays at the rounding level. `ok` records the side
conditions checked during evaluation. -/

namespace Witsenhausen.Anchor.Discharge.EndsTM

open Real

/-- The scale `2^64`. -/
def Bn : ℕ := 18446744073709551616

theorem Bn_eq : (Bn : ℝ) = 2 ^ 64 := by norm_num [Bn]

theorem Bn_pos : (0 : ℝ) < Bn := by rw [Bn_eq]; positivity

noncomputable def F (a : ℤ) : ℝ := a / (Bn : ℝ)
noncomputable def G (n : ℕ) : ℝ := n / (Bn : ℝ)

theorem G_nonneg (n : ℕ) : 0 ≤ G n := div_nonneg (Nat.cast_nonneg n) Bn_pos.le

theorem G_add (a b : ℕ) : G (a + b) = G a + G b := by unfold G; push_cast; ring

theorem G_mono {a b : ℕ} (h : a ≤ b) : G a ≤ G b := by
    unfold G; gcongr

theorem F_add (a b : ℤ) : F (a + b) = F a + F b := by unfold F; push_cast; ring
theorem F_neg (a : ℤ) : F (-a) = -F a := by unfold F; push_cast; ring
theorem F_zero : F 0 = 0 := by simp [F]

theorem abs_F (a : ℤ) : |F a| = G a.natAbs := by
    unfold F G
    rw [abs_div, abs_of_pos Bn_pos, Nat.cast_natAbs, Int.cast_abs]

/-- `⌈a b / 2^64⌉`. -/
def upN (a b : ℕ) : ℕ := (a * b + (Bn - 1)) / Bn

/-- `⌈a / d⌉`. -/
def cdivN (a d : ℕ) : ℕ := (a + (d - 1)) / d

theorem le_cdivN (a : ℕ) {d : ℕ} (hd : 0 < d) : (a : ℝ) / d ≤ (cdivN a d : ℕ) := by
    rw [div_le_iff₀ (by exact_mod_cast hd)]
    have h := Nat.lt_div_mul_add (a := a + (d - 1)) hd
    unfold cdivN
    generalize (a + (d - 1)) / d = q at h ⊢
    have : a ≤ q * d := by
        generalize q * d = m at h
        omega
    exact_mod_cast this

theorem Bn_natpos : 0 < Bn := by norm_num [Bn]

theorem G_mul_le (a b : ℕ) : G a * G b ≤ G (upN a b) := by
    have h := le_cdivN (a * b) Bn_natpos
    have e : upN a b = cdivN (a * b) Bn := rfl
    rw [e]
    unfold G
    have hB := Bn_pos
    calc (a : ℝ) / Bn * (b / Bn) = ((a * b : ℕ) : ℝ) / Bn / Bn := by push_cast; ring
        _ ≤ _ := by gcongr

theorem G_cdiv_le (a : ℕ) {d : ℕ} (hd : 0 < d) : G a / d ≤ G (cdivN a d) := by
    have h := le_cdivN a hd
    unfold G
    have hB := Bn_pos
    calc (a : ℝ) / Bn / d = (a : ℝ) / d / Bn := by ring
        _ ≤ _ := by gcongr

/-- Floor division by `2^64` loses less than one unit. -/
theorem F_ediv (A : ℤ) : 0 ≤ (A : ℝ) / (Bn : ℝ) ^ 2 - F (A / (Bn : ℤ)) ∧
        (A : ℝ) / (Bn : ℝ) ^ 2 - F (A / (Bn : ℤ)) ≤ G 1 := by
    have hB : (0 : ℤ) < Bn := by exact_mod_cast Bn_natpos
    have h1 := Int.ediv_mul_le A hB.ne'
    have h2 := Int.lt_ediv_add_one_mul_self A hB
    have hBr := Bn_pos
    have k1 : ((A / (Bn : ℤ) : ℤ) : ℝ) * Bn ≤ A := by exact_mod_cast h1
    have k2 : (A : ℝ) < ((A / (Bn : ℤ) : ℤ) + 1) * Bn := by exact_mod_cast h2
    unfold F G
    constructor
    · rw [sub_nonneg, div_le_div_iff₀ hBr (by positivity)]
      nlinarith
    · rw [sub_le_iff_le_add, div_add_div _ _ hBr.ne' hBr.ne', div_le_div_iff₀ (by positivity)
        (by positivity)]
      push_cast
      nlinarith

/-! ### Polynomials -/

noncomputable def aff (x : ℤ × ℤ) (t : ℝ) : ℝ := F x.1 + F x.2 * t

noncomputable def eval : List (ℤ × ℤ) → ℝ → ℝ → ℝ
    | [], _, _ => 0
    | x :: r, v, t => aff x t + v * eval r v t

structure Dom where
    h : ℕ
    t0 : ℕ
    D : ℕ

def bound (d : Dom) : List (ℤ × ℤ) → ℕ
    | [] => 0
    | x :: r => x.1.natAbs + upN x.2.natAbs d.t0 + upN d.h (bound d r)

def In (d : Dom) (v t : ℝ) : Prop := |v| ≤ G d.h ∧ |t| ≤ G d.t0

theorem abs_aff_le (d : Dom) (x : ℤ × ℤ) {t : ℝ} (ht : |t| ≤ G d.t0) :
        |aff x t| ≤ G x.1.natAbs + G (upN x.2.natAbs d.t0) := by
    unfold aff
    calc |F x.1 + F x.2 * t| ≤ |F x.1| + |F x.2| * |t| := by
            rw [← abs_mul]; exact abs_add_le _ _
        _ ≤ G x.1.natAbs + G x.2.natAbs * G d.t0 := by
            rw [abs_F, abs_F]; gcongr; exact G_nonneg _
        _ ≤ _ := by gcongr; exact G_mul_le _ _

theorem abs_eval_le (d : Dom) {v t : ℝ} (hd : In d v t) :
        ∀ c, |eval c v t| ≤ G (bound d c)
    | [] => by simp [eval, bound, G]
    | x :: r => by
        have ih := abs_eval_le d hd r
        unfold eval bound
        rw [G_add, G_add]
        calc |aff x t + v * eval r v t| ≤ |aff x t| + |v| * |eval r v t| := by
                rw [← abs_mul]; exact abs_add_le _ _
            _ ≤ (G x.1.natAbs + G (upN x.2.natAbs d.t0)) + G d.h * G (bound d r) :=
                add_le_add (abs_aff_le d x hd.2) (mul_le_mul hd.1 ih (abs_nonneg _) (G_nonneg _))
            _ ≤ _ := by gcongr; exact G_mul_le _ _

/-! ### Models -/

structure TM where
    c : List (ℤ × ℤ)
    e0 : ℕ
    e1 : ℕ
    ok : Bool
    deriving Repr, DecidableEq

def TM.Has (d : Dom) (T : TM) (f : ℝ → ℝ → ℝ) : Prop :=
    T.ok = true → ∀ v t, In d v t → |f v t - eval T.c v t| ≤ G T.e0 + G T.e1 * |t|

/-- A constant `F m ± G r`. -/
def cst (m : ℤ) (r : ℕ) : TM := ⟨[(m, 0)], r, 0, true⟩

theorem eval_single (x : ℤ × ℤ) (v t : ℝ) : eval [x] v t = aff x t := by
    simp [eval]

theorem has_cst (d : Dom) {m : ℤ} {r : ℕ} {x : ℝ} (h : |x - F m| ≤ G r) :
        (cst m r).Has d (fun _ _ => x) := by
    intro _ v t _
    simp only [cst, eval_single, aff, F_zero, zero_mul, add_zero]
    simp only [G, Nat.cast_zero, zero_div, zero_mul, add_zero]
    exact h

/-- The variable `F m + v`. -/
def var (m : ℤ) : TM := ⟨[(m, 0), (Bn, 0)], 0, 0, true⟩

theorem has_var (d : Dom) (m : ℤ) : (var m).Has d (fun v _ => F m + v) := by
    intro _ v t _
    simp only [var, eval, aff, F_zero, zero_mul, add_zero, mul_zero]
    have : F (Bn : ℤ) = 1 := by unfold F; push_cast; exact div_self Bn_pos.ne'
    rw [this, mul_one, sub_self, abs_zero]
    exact add_nonneg (G_nonneg _) (mul_nonneg (G_nonneg _) (abs_nonneg _))

/-- The phase variable `t`. -/
def tvar : TM := ⟨[(0, Bn)], 0, 0, true⟩

theorem has_tvar (d : Dom) : tvar.Has d (fun _ t => t) := by
    intro _ v t _
    simp only [tvar, eval_single, aff, F_zero, zero_add]
    have : F (Bn : ℤ) = 1 := by unfold F; push_cast; exact div_self Bn_pos.ne'
    rw [this, one_mul, sub_self, abs_zero]
    exact add_nonneg (G_nonneg _) (mul_nonneg (G_nonneg _) (abs_nonneg _))

def widen (T : TM) (a b : ℕ) (ok : Bool) : TM := ⟨T.c, T.e0 + a, T.e1 + b, T.ok && ok⟩

theorem has_widen {d : Dom} {T : TM} {f g : ℝ → ℝ → ℝ} {a b : ℕ} {ok : Bool}
        (hT : T.Has d f)
        (hg : ok = true → ∀ v t, In d v t → |g v t - f v t| ≤ G a + G b * |t|) :
        (widen T a b ok).Has d g := by
    intro hok v t hd
    simp only [widen, Bool.and_eq_true] at hok
    have h1 := hT hok.1 v t hd
    have h2 := hg hok.2 v t hd
    simp only [widen, G_add]
    calc |g v t - eval T.c v t| ≤ |g v t - f v t| + |f v t - eval T.c v t| := abs_sub_le _ _ _
        _ ≤ _ := by linarith

/-! ### Sums -/

def addL : List (ℤ × ℤ) → List (ℤ × ℤ) → List (ℤ × ℤ)
    | [], l => l
    | x :: a, [] => x :: a
    | x :: a, y :: b => (x.1 + y.1, x.2 + y.2) :: addL a b

theorem eval_addL (v t : ℝ) : ∀ a b, eval (addL a b) v t = eval a v t + eval b v t
    | [], l => by simp [addL, eval]
    | x :: a, [] => by simp [addL, eval]
    | x :: a, y :: b => by
        simp only [addL, eval, eval_addL v t a b, aff, F_add]
        ring

def add (A B : TM) : TM := ⟨addL A.c B.c, A.e0 + B.e0, A.e1 + B.e1, A.ok && B.ok⟩

theorem has_add {d : Dom} {A B : TM} {f g : ℝ → ℝ → ℝ} (hA : A.Has d f) (hB : B.Has d g) :
        (add A B).Has d (fun v t => f v t + g v t) := by
    intro hok v t hd
    simp only [add, Bool.and_eq_true] at hok
    have h1 := hA hok.1 v t hd
    have h2 := hB hok.2 v t hd
    simp only [add, eval_addL, G_add]
    calc |f v t + g v t - (eval A.c v t + eval B.c v t)|
            = |(f v t - eval A.c v t) + (g v t - eval B.c v t)| := by ring_nf
        _ ≤ |f v t - eval A.c v t| + |g v t - eval B.c v t| := abs_add_le _ _
        _ ≤ _ := by linarith

def negL (a : List (ℤ × ℤ)) : List (ℤ × ℤ) := a.map fun x => (-x.1, -x.2)

theorem eval_negL (v t : ℝ) : ∀ a, eval (negL a) v t = -eval a v t
    | [] => by simp [negL, eval]
    | x :: a => by
        have := eval_negL v t a
        simp only [negL, List.map_cons] at this ⊢
        simp only [eval, this, aff, F_neg]
        ring

def neg (A : TM) : TM := ⟨negL A.c, A.e0, A.e1, A.ok⟩

theorem has_neg {d : Dom} {A : TM} {f : ℝ → ℝ → ℝ} (hA : A.Has d f) :
        (neg A).Has d (fun v t => -f v t) := by
    intro hok v t hd
    have h1 := hA hok v t hd
    simp only [neg, eval_negL]
    rw [show -f v t - -eval A.c v t = -(f v t - eval A.c v t) by ring, abs_neg]
    exact h1

def sub (A B : TM) : TM := add A (neg B)

theorem has_sub {d : Dom} {A B : TM} {f g : ℝ → ℝ → ℝ} (hA : A.Has d f) (hB : B.Has d g) :
        (sub A B).Has d (fun v t => f v t - g v t) := by
    have := has_add hA (has_neg hB)
    simpa only [sub_eq_add_neg] using this

/-- Add the exact constant `F k`. -/
def addc (A : TM) (k : ℤ) : TM := add A ⟨[(k, 0)], 0, 0, true⟩

theorem has_addc {d : Dom} {A : TM} {f : ℝ → ℝ → ℝ} (hA : A.Has d f) (k : ℤ) :
        (addc A k).Has d (fun v t => f v t + F k) :=
    has_add hA (has_cst d (by simp [G]))

/-! ### Products

`mulR` multiplies exactly, at scale `2^128` and with a `t²` part; `reduce`
rounds back to `2^64`, folds `t²` into the `|t|` error and truncates in `v`. -/

noncomputable def affR (x : ℤ × ℤ × ℤ) (t : ℝ) : ℝ :=
    (x.1 + x.2.1 * t + x.2.2 * t ^ 2) / (Bn : ℝ) ^ 2

noncomputable def evalR : List (ℤ × ℤ × ℤ) → ℝ → ℝ → ℝ
    | [], _, _ => 0
    | x :: r, v, t => affR x t + v * evalR r v t

def addR : List (ℤ × ℤ × ℤ) → List (ℤ × ℤ × ℤ) → List (ℤ × ℤ × ℤ)
    | [], l => l
    | x :: a, [] => x :: a
    | x :: a, y :: b => (x.1 + y.1, x.2.1 + y.2.1, x.2.2 + y.2.2) :: addR a b

theorem evalR_addR (v t : ℝ) : ∀ a b, evalR (addR a b) v t = evalR a v t + evalR b v t
    | [], l => by simp [addR, evalR]
    | x :: a, [] => by simp [addR, evalR]
    | x :: a, y :: b => by
        simp only [addR, evalR, evalR_addR v t a b, affR]
        push_cast; ring

def scaleR (x : ℤ × ℤ) (l : List (ℤ × ℤ)) : List (ℤ × ℤ × ℤ) :=
    l.map fun y => (x.1 * y.1, x.1 * y.2 + x.2 * y.1, x.2 * y.2)

theorem evalR_scaleR (v t : ℝ) (x : ℤ × ℤ) : ∀ l, evalR (scaleR x l) v t = aff x t * eval l v t
    | [] => by simp [scaleR, evalR, eval]
    | y :: l => by
        have := evalR_scaleR v t x l
        simp only [scaleR, List.map_cons] at this ⊢
        simp only [evalR, eval, this, affR, aff, F]
        have hB : (Bn : ℝ) ≠ 0 := Bn_pos.ne'
        push_cast
        field_simp
        ring

def mulR : List (ℤ × ℤ) → List (ℤ × ℤ) → List (ℤ × ℤ × ℤ)
    | [], _ => []
    | x :: a, l => addR (scaleR x l) ((0, 0, 0) :: mulR a l)

theorem evalR_mulR (v t : ℝ) (l : List (ℤ × ℤ)) :
        ∀ a, evalR (mulR a l) v t = eval a v t * eval l v t
    | [] => by simp [mulR, evalR, eval]
    | x :: a => by
        simp only [mulR, evalR_addR, evalR_scaleR, evalR, evalR_mulR v t l a, eval, affR]
        push_cast; ring

def tail0 (d : Dom) : List (ℤ × ℤ × ℤ) → ℕ
    | [] => 0
    | x :: r => cdivN x.1.natAbs Bn + upN d.h (tail0 d r)

def tail1 (d : Dom) : List (ℤ × ℤ × ℤ) → ℕ
    | [] => 0
    | x :: r => cdivN (x.2.1.natAbs * Bn + x.2.2.natAbs * d.t0) (Bn * Bn) + upN d.h (tail1 d r)

def reduce (d : Dom) : ℕ → List (ℤ × ℤ × ℤ) → List (ℤ × ℤ) × ℕ × ℕ
    | _, [] => ([], 0, 0)
    | 0, x :: r => ([], tail0 d (x :: r), tail1 d (x :: r))
    | k + 1, x :: r =>
        let s := reduce d k r
        ((x.1 / (Bn : ℤ), x.2.1 / (Bn : ℤ)) :: s.1, 1 + upN d.h s.2.1,
            1 + cdivN (x.2.2.natAbs * d.t0) (Bn * Bn) + upN d.h s.2.2)

theorem G_cube (a : ℕ) : (a : ℝ) / (Bn : ℝ) ^ 3 ≤ G (cdivN a (Bn * Bn)) := by
    have h := G_cdiv_le a (Nat.mul_pos Bn_natpos Bn_natpos)
    unfold G at h ⊢
    calc (a : ℝ) / (Bn : ℝ) ^ 3 = (a : ℝ) / Bn / ((Bn * Bn : ℕ) : ℝ) := by push_cast; ring
        _ ≤ _ := h

theorem abs_t_sq {t : ℝ} {d : Dom} (ht : |t| ≤ G d.t0) : t ^ 2 ≤ G d.t0 * |t| := by
    rw [← sq_abs, sq]
    exact mul_le_mul_of_nonneg_right ht (abs_nonneg _)

theorem abs_affR_le (d : Dom) (x : ℤ × ℤ × ℤ) {t : ℝ} (ht : |t| ≤ G d.t0) :
        |affR x t| ≤ G (cdivN x.1.natAbs Bn) +
            G (cdivN (x.2.1.natAbs * Bn + x.2.2.natAbs * d.t0) (Bn * Bn)) * |t| := by
    have hB := Bn_pos
    have k0 : (x.1.natAbs : ℝ) / Bn ^ 2 ≤ G (cdivN x.1.natAbs Bn) := by
        have := G_cdiv_le x.1.natAbs Bn_natpos
        unfold G at this; calc _ = (x.1.natAbs : ℝ) / Bn / Bn := by ring
            _ ≤ _ := this
    have k1 := G_cube (x.2.1.natAbs * Bn + x.2.2.natAbs * d.t0)
    have t2 := abs_t_sq ht
    have ea : |(x.1 : ℝ)| = x.1.natAbs := by rw [Nat.cast_natAbs, Int.cast_abs]
    have eb : |(x.2.1 : ℝ)| = x.2.1.natAbs := by rw [Nat.cast_natAbs, Int.cast_abs]
    have ec : |(x.2.2 : ℝ)| = x.2.2.natAbs := by rw [Nat.cast_natAbs, Int.cast_abs]
    unfold affR
    rw [abs_div, abs_of_pos (by positivity : (0:ℝ) < (Bn:ℝ)^2)]
    have num : |(x.1 : ℝ) + x.2.1 * t + x.2.2 * t ^ 2| ≤
            x.1.natAbs + (x.2.1.natAbs + x.2.2.natAbs * G d.t0) * |t| := by
        calc _ ≤ |(x.1 : ℝ)| + |(x.2.1 : ℝ)| * |t| + |(x.2.2 : ℝ)| * t ^ 2 := by
                    have q1 := abs_add_le ((x.1 : ℝ) + x.2.1 * t) (x.2.2 * t ^ 2)
                    have q2 := abs_add_le (x.1 : ℝ) (x.2.1 * t)
                    have q3 : |(x.2.1 : ℝ) * t| = |(x.2.1 : ℝ)| * |t| := abs_mul _ _
                    have q4 : |(x.2.2 : ℝ) * t ^ 2| = |(x.2.2 : ℝ)| * t ^ 2 := by
                        rw [abs_mul, abs_of_nonneg (sq_nonneg t)]
                    linarith
            _ ≤ _ := by
                    rw [ea, eb, ec]
                    have := mul_le_mul_of_nonneg_left t2 (Nat.cast_nonneg x.2.2.natAbs)
                    nlinarith
    have e2 : ((x.2.1.natAbs * Bn + x.2.2.natAbs * d.t0 : ℕ) : ℝ) / (Bn : ℝ) ^ 3 =
            ((x.2.1.natAbs : ℝ) + x.2.2.natAbs * G d.t0) / Bn ^ 2 := by
        unfold G; push_cast; field_simp
    rw [e2] at k1
    calc _ ≤ (x.1.natAbs + (x.2.1.natAbs + x.2.2.natAbs * G d.t0) * |t|) / (Bn : ℝ) ^ 2 := by
                gcongr
        _ = (x.1.natAbs : ℝ) / Bn ^ 2 + ((x.2.1.natAbs : ℝ) + x.2.2.natAbs * G d.t0) / Bn ^ 2 * |t| := by
                ring
        _ ≤ _ := by gcongr

theorem tail_le (d : Dom) {v t : ℝ} (hd : In d v t) :
        ∀ l, |evalR l v t| ≤ G (tail0 d l) + G (tail1 d l) * |t|
    | [] => by simp [evalR, tail0, tail1, G]
    | x :: r => by
        have ih := tail_le d hd r
        have hx := abs_affR_le d x hd.2
        have m0 := G_mul_le d.h (tail0 d r)
        have m1 := G_mul_le d.h (tail1 d r)
        simp only [evalR, tail0, tail1, G_add]
        have hv : |v * evalR r v t| ≤ G d.h * (G (tail0 d r) + G (tail1 d r) * |t|) := by
            rw [abs_mul]; exact mul_le_mul hd.1 ih (abs_nonneg _) (G_nonneg _)
        have ht := abs_nonneg t
        calc _ ≤ |affR x t| + |v * evalR r v t| := abs_add_le _ _
            _ ≤ _ := by nlinarith

theorem reduce_le (d : Dom) {v t : ℝ} (hd : In d v t) :
        ∀ k l, |evalR l v t - eval (reduce d k l).1 v t| ≤
            G (reduce d k l).2.1 + G (reduce d k l).2.2 * |t|
    | _, [] => by simp [reduce, evalR, eval, G]
    | 0, x :: r => by
        simpa [reduce, eval] using tail_le d hd (x :: r)
    | k + 1, x :: r => by
        have ih := reduce_le d hd k r
        simp only [reduce, evalR, eval, G_add]
        set s := reduce d k r
        have m0 := G_mul_le d.h s.2.1
        have m1 := G_mul_le d.h s.2.2
        obtain ⟨a0, a1⟩ := F_ediv x.1
        obtain ⟨b0, b1⟩ := F_ediv x.2.1
        have tc : (x.2.2.natAbs : ℝ) / (Bn : ℝ) ^ 2 * t ^ 2 ≤
                G (cdivN (x.2.2.natAbs * d.t0) (Bn * Bn)) * |t| := by
            have k := G_cube (x.2.2.natAbs * d.t0)
            have t2 := abs_t_sq hd.2
            have : (x.2.2.natAbs : ℝ) / (Bn : ℝ) ^ 2 * (G d.t0 * |t|) =
                    ((x.2.2.natAbs * d.t0 : ℕ) : ℝ) / (Bn : ℝ) ^ 3 * |t| := by
                unfold G; push_cast; field_simp
            calc _ ≤ (x.2.2.natAbs : ℝ) / (Bn : ℝ) ^ 2 * (G d.t0 * |t|) := by
                        gcongr
                _ = _ := this
                _ ≤ _ := by gcongr
        have hc : |(x.2.2 : ℝ) * t ^ 2 / (Bn : ℝ) ^ 2| ≤
                (x.2.2.natAbs : ℝ) / (Bn : ℝ) ^ 2 * t ^ 2 := by
            have ec : |(x.2.2 : ℝ)| = x.2.2.natAbs := by rw [Nat.cast_natAbs, Int.cast_abs]
            rw [abs_div, abs_mul, abs_of_nonneg (sq_nonneg t),
                abs_of_pos (pow_pos Bn_pos 2), ec]
            exact le_of_eq (by ring)
        have e : affR x t - aff (x.1 / (Bn : ℤ), x.2.1 / (Bn : ℤ)) t =
                ((x.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.1 / (Bn : ℤ))) +
                ((x.2.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.2.1 / (Bn : ℤ))) * t +
                (x.2.2 : ℝ) * t ^ 2 / (Bn : ℝ) ^ 2 := by
            unfold affR aff; ring
        have hv : |v * (evalR r v t - eval s.1 v t)| ≤ G d.h * (G s.2.1 + G s.2.2 * |t|) := by
            rw [abs_mul]; exact mul_le_mul hd.1 ih (abs_nonneg _) (G_nonneg _)
        have hb : |((x.2.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.2.1 / (Bn : ℤ))) * t| ≤ G 1 * |t| := by
            rw [abs_mul, abs_of_nonneg b0]; exact mul_le_mul_of_nonneg_right b1 (abs_nonneg _)
        have ha : |(x.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.1 / (Bn : ℤ))| ≤ G 1 := by
            rw [abs_of_nonneg a0]; exact a1
        have ht := abs_nonneg t
        calc _ = |(affR x t - aff (x.1 / (Bn : ℤ), x.2.1 / (Bn : ℤ)) t) +
                    v * (evalR r v t - eval s.1 v t)| := by ring_nf
            _ ≤ |(x.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.1 / (Bn : ℤ))| +
                    |((x.2.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.2.1 / (Bn : ℤ))) * t| +
                    |(x.2.2 : ℝ) * t ^ 2 / (Bn : ℝ) ^ 2| +
                    |v * (evalR r v t - eval s.1 v t)| := by
                rw [e]
                have := abs_add_le ((x.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.1 / (Bn : ℤ)) +
                    ((x.2.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.2.1 / (Bn : ℤ))) * t +
                    (x.2.2 : ℝ) * t ^ 2 / (Bn : ℝ) ^ 2) (v * (evalR r v t - eval s.1 v t))
                have := abs_add_le ((x.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.1 / (Bn : ℤ)) +
                    ((x.2.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.2.1 / (Bn : ℤ))) * t)
                    ((x.2.2 : ℝ) * t ^ 2 / (Bn : ℝ) ^ 2)
                have := abs_add_le ((x.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.1 / (Bn : ℤ)))
                    (((x.2.1 : ℝ) / (Bn : ℝ) ^ 2 - F (x.2.1 / (Bn : ℤ))) * t)
                linarith
            _ ≤ _ := by nlinarith

theorem prod_err {a b α0 α1 β0 β1 s S : ℝ} (ha : |a| ≤ α0 + α1 * s) (hb : |b| ≤ β0 + β1 * s)
        (hs : 0 ≤ s) (hS : s ≤ S) (h1 : 0 ≤ α1) (h3 : 0 ≤ β1) (h0 : 0 ≤ α0) (h2 : 0 ≤ β0) :
        |a * b| ≤ α0 * β0 + (α0 * β1 + α1 * β0 + α1 * β1 * S) * s := by
    rw [abs_mul]
    have k1 := mul_le_mul ha hb (abs_nonneg _) (by positivity)
    have hss : s * s ≤ S * s := mul_le_mul_of_nonneg_right hS hs
    have k2 := mul_le_mul_of_nonneg_left hss (mul_nonneg h1 h3)
    nlinarith

def mul (d : Dom) (X Y : TM) : TM :=
    let s := reduce d (d.D + 1) (mulR X.c Y.c)
    let B1 := bound d X.c
    let B2 := bound d Y.c
    ⟨s.1, s.2.1 + upN X.e0 B2 + upN B1 Y.e0 + upN X.e0 Y.e0,
        s.2.2 + upN X.e1 B2 + upN B1 Y.e1 + upN X.e0 Y.e1 + upN X.e1 Y.e0 + upN (upN X.e1 Y.e1) d.t0,
        X.ok && Y.ok⟩

theorem has_mul {d : Dom} {X Y : TM} {f g : ℝ → ℝ → ℝ} (hX : X.Has d f) (hY : Y.Has d g) :
        (mul d X Y).Has d (fun v t => f v t * g v t) := by
    intro hok v t hd
    simp only [mul, Bool.and_eq_true] at hok ⊢
    have h1 := hX hok.1 v t hd
    have h2 := hY hok.2 v t hd
    have hP := abs_eval_le d hd X.c
    have hQ := abs_eval_le d hd Y.c
    have hr := reduce_le d hd (d.D + 1) (mulR X.c Y.c)
    rw [evalR_mulR] at hr
    set P := eval X.c v t
    set Q := eval Y.c v t
    set s := reduce d (d.D + 1) (mulR X.c Y.c)
    have ht := abs_nonneg t
    have hab := prod_err h1 h2 ht hd.2 (G_nonneg _) (G_nonneg _) (G_nonneg _) (G_nonneg _)
    have haQ : |(f v t - P) * Q| ≤ (G X.e0 + G X.e1 * |t|) * G (bound d Y.c) := by
        rw [abs_mul]
        exact mul_le_mul h1 hQ (abs_nonneg _) (add_nonneg (G_nonneg _) (mul_nonneg (G_nonneg _) ht))
    have hPb : |P * (g v t - Q)| ≤ G (bound d X.c) * (G Y.e0 + G Y.e1 * |t|) := by
        rw [abs_mul]; exact mul_le_mul hP h2 (abs_nonneg _) (G_nonneg _)
    have u1 := G_mul_le X.e0 (bound d Y.c)
    have u2 := G_mul_le (bound d X.c) Y.e0
    have u3 := G_mul_le X.e0 Y.e0
    have u4 := G_mul_le X.e1 (bound d Y.c)
    have u5 := G_mul_le (bound d X.c) Y.e1
    have u6 := G_mul_le X.e0 Y.e1
    have u7 := G_mul_le X.e1 Y.e0
    have u8 := G_mul_le X.e1 Y.e1
    have u9 := G_mul_le (upN X.e1 Y.e1) d.t0
    have u10 : G X.e1 * G Y.e1 * G d.t0 ≤ G (upN (upN X.e1 Y.e1) d.t0) :=
        (mul_le_mul_of_nonneg_right u8 (G_nonneg _)).trans u9
    have key : f v t * g v t - eval s.1 v t = (f v t - P) * (g v t - Q) + (f v t - P) * Q +
            P * (g v t - Q) + (P * Q - eval s.1 v t) := by ring
    rw [key]
    simp only [G_add]
    have e1 := abs_add_le ((f v t - P) * (g v t - Q) + (f v t - P) * Q + P * (g v t - Q))
        (P * Q - eval s.1 v t)
    have e2 := abs_add_le ((f v t - P) * (g v t - Q) + (f v t - P) * Q) (P * (g v t - Q))
    have e3 := abs_add_le ((f v t - P) * (g v t - Q)) ((f v t - P) * Q)
    have p1 := mul_le_mul_of_nonneg_right u4 ht
    have p2 := mul_le_mul_of_nonneg_right u5 ht
    have p3 := mul_le_mul_of_nonneg_right u6 ht
    have p4 := mul_le_mul_of_nonneg_right u7 ht
    have p5 := mul_le_mul_of_nonneg_right u10 ht
    nlinarith

/-! ### Constants -/

theorem F_ediv_nat (n : ℕ) (hn : 0 < n) : |1 / (n : ℝ) - F ((Bn : ℤ) / (n : ℤ))| ≤ G 1 := by
    have hn' : (0 : ℤ) < n := by exact_mod_cast hn
    have h1 := Int.ediv_mul_le (Bn : ℤ) hn'.ne'
    have h2 := Int.lt_ediv_add_one_mul_self (Bn : ℤ) hn'
    have hB := Bn_pos
    have hnr : (0 : ℝ) < n := by exact_mod_cast hn
    have k1 : (((Bn : ℤ) / (n : ℤ) : ℤ) : ℝ) * n ≤ Bn := by exact_mod_cast h1
    have k2 : (Bn : ℝ) < ((((Bn : ℤ) / (n : ℤ) : ℤ) : ℝ) + 1) * n := by exact_mod_cast h2
    unfold F G
    rw [abs_le]
    constructor
    · rw [neg_le_sub_iff_le_add, div_add_div _ _ hnr.ne' hB.ne', div_le_div_iff₀ hB (by positivity)]
      push_cast; nlinarith
    · rw [sub_le_iff_le_add, div_add_div _ _ hB.ne' hB.ne', div_le_div_iff₀ hnr (by positivity)]
      push_cast; nlinarith

/-- `1/n`. -/
def recip (n : ℕ) : TM := cst ((Bn : ℤ) / (n : ℤ)) 1

theorem has_recip (d : Dom) {n : ℕ} (hn : 0 < n) : (recip n).Has d (fun _ _ => 1 / (n : ℝ)) :=
    has_cst d (F_ediv_nat n hn)

def one : TM := cst Bn 0

theorem F_Bn : F (Bn : ℤ) = 1 := by unfold F; push_cast; exact div_self Bn_pos.ne'

theorem has_one (d : Dom) : one.Has d (fun _ _ => 1) := has_cst d (by simp [F_Bn, G])

/-- `x` known to lie in `[F lo, F hi]`. -/
def ivc (lo hi : ℤ) : TM := cst ((lo + hi) / 2) (max (hi - (lo + hi) / 2) ((lo + hi) / 2 - lo)).toNat

theorem has_ivc (d : Dom) {lo hi : ℤ} {x : ℝ} (h1 : F lo ≤ x) (h2 : x ≤ F hi) :
        (ivc lo hi).Has d (fun _ _ => x) := by
    apply has_cst d
    set m := (lo + hi) / 2
    have hm : (max (hi - m) (m - lo)).toNat = ((max (hi - m) (m - lo)).toNat : ℤ) := rfl
    unfold F G at *
    have hB := Bn_pos
    have e : (((max (hi - m) (m - lo)).toNat : ℕ) : ℝ) = (((max (hi - m) (m - lo)).toNat : ℤ) : ℝ) := rfl
    rw [e, abs_le]
    have k : (max (hi - m) (m - lo) : ℤ) ≤ (max (hi - m) (m - lo)).toNat := Int.self_le_toNat _
    have k1 : ((hi - m : ℤ) : ℝ) ≤ (((max (hi - m) (m - lo)).toNat : ℤ) : ℝ) := by
        exact_mod_cast (le_max_left _ _).trans k
    have k2 : ((m - lo : ℤ) : ℝ) ≤ (((max (hi - m) (m - lo)).toNat : ℤ) : ℝ) := by
        exact_mod_cast (le_max_right _ _).trans k
    push_cast at k1 k2
    constructor
    · rw [neg_le_sub_iff_le_add]
      calc (m : ℝ) / Bn ≤ (lo : ℝ) / Bn + (((max (hi - m) (m - lo)).toNat : ℤ) : ℝ) / Bn := by
                rw [← add_div]; gcongr; linarith
        _ ≤ _ := by linarith
    · rw [sub_le_iff_le_add]
      calc x ≤ (hi : ℝ) / Bn := h2
        _ ≤ _ := by rw [← add_div]; gcongr; linarith

/-! ### Scalar exponential, from `Fix` -/

def sh24 : ℤ := 16777216

def expLo (m : ℤ) : ℤ := Fix.expDnN (m / sh24) * sh24
def expHi (m : ℤ) : ℤ := Fix.expUpN (-((-m) / sh24)) * sh24

theorem F_sh (a : ℤ) : F (a * sh24) = Fix.val a := by
    unfold F Fix.val sh24; push_cast; rw [Bn_eq]; ring

theorem exp_mem (m : ℤ) : F (expLo m) ≤ exp (F m) ∧ exp (F m) ≤ F (expHi m) := by
    have hs : (0 : ℤ) < sh24 := by norm_num [sh24]
    have a1 := Fix.ediv_le m hs
    have a2 := Fix.le_ediv_up m hs
    have v1 : Fix.val (m / sh24) ≤ F m := by
        unfold Fix.val F; rw [Bn_eq]
        have : ((sh24 : ℤ) : ℝ) = 2 ^ 24 := by norm_num [sh24]
        rw [this] at a1
        calc ((m / sh24 : ℤ) : ℝ) / 2 ^ 40 ≤ (m : ℝ) / 2 ^ 24 / 2 ^ 40 := by gcongr
            _ = _ := by ring
    have v2 : F m ≤ Fix.val (-((-m) / sh24)) := by
        unfold Fix.val F; rw [Bn_eq]
        have : ((sh24 : ℤ) : ℝ) = 2 ^ 24 := by norm_num [sh24]
        rw [this] at a2
        calc (m : ℝ) / 2 ^ 64 = (m : ℝ) / 2 ^ 24 / 2 ^ 40 := by ring
            _ ≤ _ := by gcongr
    unfold expLo expHi
    rw [F_sh, F_sh]
    exact ⟨(Fix.expDnN_le _).trans (exp_le_exp.mpr v1), (exp_le_exp.mpr v2).trans (Fix.le_expUpN _)⟩

/-! ### Range -/

def rng (d : Dom) (T : TM) : ℕ := bound d T.c + T.e0 + upN T.e1 d.t0

theorem rng_le {d : Dom} {T : TM} {f : ℝ → ℝ → ℝ} (h : T.Has d f) (hok : T.ok = true)
        {v t : ℝ} (hd : In d v t) : |f v t| ≤ G (rng d T) := by
    have h1 := h hok v t hd
    have h2 := abs_eval_le d hd T.c
    have h3 := G_mul_le T.e1 d.t0
    have h4 := mul_le_mul_of_nonneg_left hd.2 (G_nonneg T.e1)
    unfold rng; rw [G_add, G_add]
    calc |f v t| ≤ |f v t - eval T.c v t| + |eval T.c v t| := by
            have := abs_add_le (f v t - eval T.c v t) (eval T.c v t); simpa using this
        _ ≤ _ := by linarith

/-! ### Exponential -/

noncomputable def expH (x : ℝ) : ℕ → ℕ → ℝ
    | 0, _ => 1
    | n + 1, j => 1 + x * expH x n (j + 1) * (1 / ((j + 1 : ℕ) : ℝ))

theorem expH_eq (x : ℝ) : ∀ n j, expH x n j =
        ∑ i ∈ Finset.range (n + 1), x ^ i * (j.factorial : ℝ) / ((j + i).factorial : ℝ)
    | 0, j => by
        have hf : (j.factorial : ℝ) ≠ 0 := by positivity
        simp [expH, hf]
    | n + 1, j => by
        rw [expH, expH_eq x n (j + 1), Finset.sum_range_succ' _ (n + 1)]
        have hf : (j.factorial : ℝ) ≠ 0 := by positivity
        simp only [pow_zero, one_mul, add_zero, div_self hf]
        rw [add_comm, Finset.mul_sum, Finset.sum_mul]
        congr 1
        refine Finset.sum_congr rfl fun i _ => ?_
        have h1 : ((j + 1).factorial : ℝ) = (j + 1) * j.factorial := by
            push_cast [Nat.factorial_succ]; ring
        have h2 : j + 1 + i = j + (i + 1) := by ring
        rw [h1, h2, pow_succ]
        have : ((j + 1 : ℕ) : ℝ) ≠ 0 := by positivity
        push_cast at this ⊢
        field_simp

def expHT (d : Dom) (X : TM) : ℕ → ℕ → TM
    | 0, _ => one
    | n + 1, j => add one (mul d (mul d X (expHT d X n (j + 1))) (recip (j + 1)))

theorem has_expHT {d : Dom} {X : TM} {f : ℝ → ℝ → ℝ} (hX : X.Has d f) :
        ∀ n j, (expHT d X n j).Has d (fun v t => expH (f v t) n j)
    | 0, j => by simpa [expHT, expH] using has_one d
    | n + 1, j => by
        have := has_add (has_one d) (has_mul (has_mul hX (has_expHT hX n (j + 1)))
            (has_recip d (Nat.succ_pos j)))
        simpa [expHT, expH] using this

def expT (d : Dom) (K : ℕ) (X : TM) : TM :=
    let m := (X.c.headD (0, 0)).1
    let Y := addc X (-m)
    let g := rng d Y
    let rem := cdivN (g ^ K * (K + 1)) (Bn ^ (K - 1) * (K.factorial * K))
    mul d (widen (expHT d Y (K - 1) 0) rem 0 (decide (g ≤ Bn) && decide (0 < K) && Y.ok))
        (ivc (expLo m) (expHi m))

theorem has_expT {d : Dom} {K : ℕ} {X : TM} {f : ℝ → ℝ → ℝ} (hX : X.Has d f) :
        (expT d K X).Has d (fun v t => exp (f v t)) := by
    set m := (X.c.headD (0, 0)).1
    have hY := has_addc hX (-m)
    set Y := addc X (-m)
    set g := rng d Y
    have hE : (widen (expHT d Y (K - 1) 0) (cdivN (g ^ K * (K + 1)) (Bn ^ (K - 1) * (K.factorial * K)))
            0 (decide (g ≤ Bn) && decide (0 < K) && Y.ok)).Has d (fun v t => exp (f v t + F (-m))) := by
        refine has_widen (has_expHT hY (K - 1) 0) fun hok v t hd => ?_
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hok
        obtain ⟨⟨hg, hK⟩, hYok⟩ := hok
        obtain ⟨k, rfl⟩ : ∃ k, K = k + 1 := ⟨K - 1, by omega⟩
        set x := f v t + F (-m)
        have hx := rng_le hY hYok hd
        have hg1 : G g ≤ 1 := by
            have := G_mono hg; rwa [show G Bn = 1 by unfold G; exact div_self Bn_pos.ne'] at this
        have hb := Real.exp_bound (hx.trans hg1) hK
        have he : expH x (k + 1 - 1) 0 = ∑ i ∈ Finset.range (k + 1), x ^ i / (i.factorial : ℝ) := by
            rw [expH_eq]; simp
        rw [he, show G 0 = 0 by simp [G], zero_mul, add_zero]
        refine hb.trans ?_
        have hc := G_cdiv_le (g ^ (k + 1) * (k + 1 + 1))
            (d := Bn ^ (k + 1 - 1) * ((k + 1).factorial * (k + 1)))
            (Nat.mul_pos (pow_pos Bn_natpos _) (Nat.mul_pos (Nat.factorial_pos _) (Nat.succ_pos k)))
        refine le_trans ?_ hc
        have hB := Bn_pos
        calc |x| ^ (k + 1) * (((k + 1).succ : ℕ) / (((k + 1).factorial : ℕ) * ((k + 1 : ℕ) : ℝ)))
                ≤ G g ^ (k + 1) * (((k + 1).succ : ℕ) / (((k + 1).factorial : ℕ) * ((k + 1 : ℕ) : ℝ))) := by
                    gcongr
            _ = _ := by
                    unfold G
                    simp only [Nat.add_sub_cancel, Nat.succ_eq_add_one]
                    have hB' : (Bn : ℝ) ≠ 0 := Bn_pos.ne'
                    push_cast
                    rw [div_pow, pow_succ (Bn : ℝ) k]
                    field_simp
    have hc := has_ivc d (exp_mem m).1 (exp_mem m).2
    have := has_mul hE hc
    refine fun hok v t hd => ?_
    have h := this hok v t hd
    simp only [F_neg] at h
    rw [← exp_add, show f v t + -F m + F m = f v t by ring] at h
    exact h

/-! ### Inverse -/

noncomputable def invH (u : ℝ) : ℕ → ℝ
    | 0 => 1
    | n + 1 => 1 - u * invH u n

theorem invH_mul (u : ℝ) : ∀ n, invH u n * (1 + u) = 1 - (-u) ^ (n + 1)
    | 0 => by simp [invH]
    | n + 1 => by
        have := invH_mul u n
        simp only [invH]
        rw [pow_succ]
        linear_combination (-u) * this

def invHT (d : Dom) (U : TM) : ℕ → TM
    | 0 => one
    | n + 1 => sub one (mul d U (invHT d U n))

theorem has_invHT {d : Dom} {U : TM} {u : ℝ → ℝ → ℝ} (hU : U.Has d u) :
        ∀ n, (invHT d U n).Has d (fun v t => invH (u v t) n)
    | 0 => by simpa [invHT, invH] using has_one d
    | n + 1 => by simpa [invHT, invH] using has_sub (has_one d) (has_mul hU (has_invHT hU n))

/-- `1/F m` for `m > 0`, rounded down. -/
theorem F_inv (m : ℤ) (hm : 0 < m) :
        |(F m)⁻¹ - F ((Bn : ℤ) * Bn / m)| ≤ G 1 := by
    have h1 := Int.ediv_mul_le ((Bn : ℤ) * Bn) hm.ne'
    have h2 := Int.lt_ediv_add_one_mul_self ((Bn : ℤ) * Bn) hm
    have hB := Bn_pos
    have hmr : (0 : ℝ) < m := by exact_mod_cast hm
    have k1 : ((((Bn : ℤ) * Bn / m : ℤ)) : ℝ) * m ≤ (Bn : ℝ) * Bn := by exact_mod_cast h1
    have k2 : (Bn : ℝ) * Bn < ((((Bn : ℤ) * Bn / m : ℤ) : ℝ) + 1) * m := by exact_mod_cast h2
    unfold F G
    rw [inv_div, abs_le]
    constructor
    · rw [neg_le_sub_iff_le_add, div_add_div _ _ hmr.ne' hB.ne', div_le_div_iff₀ hB (by positivity)]
      push_cast; nlinarith
    · rw [sub_le_iff_le_add, div_add_div _ _ hB.ne' hB.ne', div_le_div_iff₀ hmr (by positivity)]
      push_cast; nlinarith

def invT (d : Dom) (K : ℕ) (X : TM) : TM :=
    let m := (X.c.headD (0, 0)).1
    let im : TM := cst ((Bn : ℤ) * Bn / m) 1
    let U := mul d (addc X (-m)) im
    let g := rng d U
    let rem := 2 * cdivN (g ^ (K + 1)) (Bn ^ K)
    mul d (widen (invHT d U K) rem 0 (decide (0 < m) && decide (2 * g ≤ Bn) && U.ok)) im

theorem has_invT {d : Dom} {K : ℕ} {X : TM} {f : ℝ → ℝ → ℝ} (hX : X.Has d f) :
        (invT d K X).Has d (fun v t => (f v t)⁻¹) := by
    set m := (X.c.headD (0, 0)).1 with hm_def
    by_cases hm : 0 < m
    swap
    · intro hok
      exfalso
      simp only [invT, mul, widen, Bool.and_eq_true, decide_eq_true_eq] at hok
      exact hm hok.1.2.1.1
    have him := has_cst d (F_inv m hm)
    have hU := has_mul (has_addc hX (-m)) him
    set U := mul d (addc X (-m)) (cst ((Bn : ℤ) * Bn / m) 1)
    set g := rng d U
    have hFm : 0 < F m := by unfold F; exact div_pos (by exact_mod_cast hm) Bn_pos
    have hE : (widen (invHT d U K) (2 * cdivN (g ^ (K + 1)) (Bn ^ K)) 0
            (decide (0 < m) && decide (2 * g ≤ Bn) && U.ok)).Has d
            (fun v t => (1 + (f v t + F (-m)) * (F m)⁻¹)⁻¹) := by
        refine has_widen (has_invHT hU K) fun hok2 v t hd => ?_
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hok2
        obtain ⟨⟨_, hg⟩, hUok⟩ := hok2
        set u := (f v t + F (-m)) * (F m)⁻¹
        have hu := rng_le hU hUok hd
        have hg2 : 2 * G g ≤ 1 := by
            have := G_mono hg
            rw [show G Bn = 1 by unfold G; exact div_self Bn_pos.ne', show G (2 * g) = 2 * G g by
                unfold G; push_cast; ring] at this
            exact this
        have hu2 : |u| ≤ 1 / 2 := by linarith
        have h1u : 1 / 2 ≤ 1 + u := by linarith [neg_abs_le u]
        have hne : (1 + u) ≠ 0 := by linarith
        have e : (1 + u)⁻¹ - invH u K = (-u) ^ (K + 1) / (1 + u) := by
            have := invH_mul u K
            field_simp
            linarith
        rw [e, show G 0 = 0 by simp [G], zero_mul, add_zero, abs_div, abs_pow, abs_neg,
            abs_of_pos (by linarith : (0:ℝ) < 1 + u)]
        have hc := G_cdiv_le (g ^ (K + 1)) (pow_pos Bn_natpos K)
        have hp : |u| ^ (K + 1) ≤ G g ^ (K + 1) := pow_le_pow_left₀ (abs_nonneg _) hu _
        have e2 : G g ^ (K + 1) = G (g ^ (K + 1)) / ((Bn ^ K : ℕ) : ℝ) := by
            have hB' : (Bn : ℝ) ≠ 0 := Bn_pos.ne'
            unfold G; push_cast; rw [div_pow, pow_succ (Bn : ℝ) K]; field_simp
        have hG2 : G (2 * cdivN (g ^ (K + 1)) (Bn ^ K)) = 2 * G (cdivN (g ^ (K + 1)) (Bn ^ K)) := by
            unfold G; push_cast; ring
        rw [hG2]
        calc |u| ^ (K + 1) / (1 + u) ≤ |u| ^ (K + 1) / (1 / 2) := by gcongr
            _ = 2 * |u| ^ (K + 1) := by ring
            _ ≤ 2 * (G (g ^ (K + 1)) / ((Bn ^ K : ℕ) : ℝ)) := by rw [← e2]; gcongr
            _ ≤ _ := by gcongr
    have hfin := has_mul hE him
    intro hok v t hd
    have := hfin hok v t hd
    have hf : (f v t)⁻¹ = (1 + (f v t + F (-m)) * (F m)⁻¹)⁻¹ * (F m)⁻¹ := by
        rw [← mul_inv]; congr 1; rw [F_neg]; field_simp; ring
    beta_reduce
    rw [hf]
    exact this

/-! ### Integration over `|v| ≤ 2^-s` -/

noncomputable def pevalK (k : ℕ) (c : List (ℤ × ℤ)) (v t : ℝ) : ℝ := v ^ k * eval c v t

theorem eval_cont (t : ℝ) : ∀ c, Continuous fun v => eval c v t
    | [] => by simp only [eval]; exact continuous_const
    | x :: r => by simp only [eval]; exact continuous_const.add (continuous_id.mul (eval_cont t r))

def intAux (s : ℕ) : ℕ → List (ℤ × ℤ) → ℤ × ℤ × ℕ
    | _, [] => (0, 0, 0)
    | k, x :: r =>
        let a := intAux s (k + 1) r
        if k % 2 = 0 then
            let D : ℤ := ((k + 1) * 2 ^ (s * (k + 1)) : ℕ)
            (a.1 + 2 * x.1 / D, a.2.1 + 2 * x.2 / D, a.2.2 + 1)
        else a

theorem integral_pow_sym (h : ℝ) (k : ℕ) :
        ∫ v in -h..h, v ^ k = if k % 2 = 0 then 2 * h ^ (k + 1) / (k + 1) else 0 := by
    rw [integral_pow]
    split_ifs with hk
    · have : (-h) ^ (k + 1) = -h ^ (k + 1) := by
          rw [neg_pow, Odd.neg_one_pow (by rw [Nat.odd_add_one, Nat.not_odd_iff_even]; exact Nat.even_iff.mpr hk)]
          ring
      rw [this]; ring
    · have : (-h) ^ (k + 1) = h ^ (k + 1) := by
          rw [neg_pow, Even.neg_one_pow (by rw [Nat.even_add_one, Nat.not_even_iff_odd]; exact Nat.odd_iff.mpr (by omega))]
          ring
      rw [this]; ring

theorem F_div_round (x : ℤ) (D : ℕ) (hD : 0 < D) :
        |2 * F x / D - F (2 * x / (D : ℤ))| ≤ G 1 := by
    have hD' : (0 : ℤ) < D := by exact_mod_cast hD
    have h1 := Int.ediv_mul_le (2 * x) hD'.ne'
    have h2 := Int.lt_ediv_add_one_mul_self (2 * x) hD'
    have hB := Bn_pos
    have hDr : (0 : ℝ) < D := by exact_mod_cast hD
    have k1 : (((2 * x / (D : ℤ)) : ℤ) : ℝ) * D ≤ 2 * x := by exact_mod_cast h1
    have k2 : (2 * x : ℝ) < ((((2 * x / (D : ℤ)) : ℤ) : ℝ) + 1) * D := by exact_mod_cast h2
    unfold F G
    rw [abs_le]
    constructor
    · rw [neg_le_sub_iff_le_add]
      rw [show 2 * ((x : ℝ) / Bn) / D = 2 * x / D / Bn by ring]
      rw [div_add_div _ _ hB.ne' hB.ne', div_le_div_iff₀ hB (by positivity)]
      have : (((2 * x / (D : ℤ)) : ℤ) : ℝ) ≤ 2 * x / D := by
          rw [le_div_iff₀ hDr]; linarith
      nlinarith
    · rw [sub_le_iff_le_add]
      rw [show 2 * ((x : ℝ) / Bn) / D = 2 * x / D / Bn by ring]
      rw [div_add_div _ _ hB.ne' hB.ne', div_le_div_iff₀ hB (by positivity)]
      have : 2 * x / (D : ℝ) < (((2 * x / (D : ℤ)) : ℤ) : ℝ) + 1 := by
          rw [div_lt_iff₀ hDr]; linarith
      push_cast; nlinarith

theorem intAux_le (s : ℕ) (t : ℝ) : ∀ k c,
        |(∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), pevalK k c v t) -
            (F (intAux s k c).1 + F (intAux s k c).2.1 * t)| ≤
            G (intAux s k c).2.2 + G (intAux s k c).2.2 * |t|
    | _, [] => by simp [pevalK, eval, intAux, F, G]
    | k, x :: r => by
        have ih := intAux_le s t (k + 1) r
        have split : (fun v => pevalK k (x :: r) v t) =
                fun v => aff x t * v ^ k + pevalK (k + 1) r v t := by
            ext v; simp only [pevalK, eval]; ring
        have i1 : IntervalIntegrable (fun v : ℝ => aff x t * v ^ k) MeasureTheory.volume
                (-(1 / 2 ^ s : ℝ)) (1 / 2 ^ s) := (continuous_const.mul (continuous_pow k)).intervalIntegrable _ _
        have i2 : IntervalIntegrable (fun v => pevalK (k + 1) r v t) MeasureTheory.volume
                (-(1 / 2 ^ s : ℝ)) (1 / 2 ^ s) :=
            ((continuous_pow (k + 1)).mul (eval_cont t r)).intervalIntegrable _ _
        rw [split, intervalIntegral.integral_add i1 i2, intervalIntegral.integral_const_mul,
            integral_pow_sym]
        simp only [intAux]
        set a := intAux s (k + 1) r
        split_ifs with hk
        · set D := (k + 1) * 2 ^ (s * (k + 1))
          have hD : 0 < D := Nat.mul_pos (Nat.succ_pos k) (pow_pos two_pos _)
          have r1 := F_div_round x.1 D hD
          have r2 := F_div_round x.2 D hD
          have eD : aff x t * (2 * (1 / 2 ^ s : ℝ) ^ (k + 1) / (k + 1)) =
                  2 * F x.1 / D + (2 * F x.2 / D) * t := by
              unfold aff; simp only [D]; push_cast; rw [div_pow, ← pow_mul]; field_simp; ring
          rw [eD, F_add, F_add, G_add]
          have ht := abs_nonneg t
          have r2t : |(2 * F x.2 / D - F (2 * x.2 / (D : ℤ))) * t| ≤ G 1 * |t| := by
              rw [abs_mul]; exact mul_le_mul_of_nonneg_right r2 ht
          calc _ = |((2 * F x.1 / D - F (2 * x.1 / (D : ℤ))) +
                    (2 * F x.2 / D - F (2 * x.2 / (D : ℤ))) * t) +
                    ((∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), pevalK (k + 1) r v t) -
                    (F a.1 + F a.2.1 * t))| := by ring_nf
              _ ≤ _ := by
                  have := abs_add_le ((2 * F x.1 / D - F (2 * x.1 / (D : ℤ))) +
                      (2 * F x.2 / D - F (2 * x.2 / (D : ℤ))) * t)
                      ((∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), pevalK (k + 1) r v t) - (F a.1 + F a.2.1 * t))
                  have := abs_add_le (2 * F x.1 / D - F (2 * x.1 / (D : ℤ)))
                      ((2 * F x.2 / D - F (2 * x.2 / (D : ℤ))) * t)
                  linarith
        · simpa using ih

def intT (s : ℕ) (X : TM) : TM :=
    let a := intAux s 0 X.c
    ⟨[(a.1, a.2.1)], a.2.2 + cdivN (2 * X.e0) (2 ^ s), a.2.2 + cdivN (2 * X.e1) (2 ^ s), X.ok⟩

/-- The integral of a model over `|v| ≤ 2^-s`, as a model in `t` alone. -/
theorem has_intT {d : Dom} {s : ℕ} (hh : G d.h = 1 / 2 ^ s) {X : TM} {f : ℝ → ℝ → ℝ}
        (hX : X.Has d f) (hf : ∀ t, |t| ≤ G d.t0 → Continuous fun v => f v t) (d' : Dom)
        (ht0 : d'.t0 = d.t0) :
        (intT s X).Has d' (fun _ t => ∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), f v t) := by
    intro hok w t hd'
    have ht : |t| ≤ G d.t0 := ht0 ▸ hd'.2
    have hh0 : (0 : ℝ) ≤ 1 / 2 ^ s := by positivity
    have ha := intAux_le s t 0 X.c
    simp only [pevalK, pow_zero, one_mul] at ha
    have hP : Continuous fun v => eval X.c v t := eval_cont t X.c
    have bnd : ∀ v ∈ Set.uIoc (-(1 / 2 ^ s : ℝ)) (1 / 2 ^ s),
            ‖f v t - eval X.c v t‖ ≤ G X.e0 + G X.e1 * |t| := by
        intro v hv
        rw [Set.uIoc_of_le (by linarith)] at hv
        refine hX hok v t ⟨?_, ht⟩
        rw [hh, abs_le]; exact ⟨hv.1.le, hv.2⟩
    have hI := intervalIntegral.norm_integral_le_of_norm_le_const bnd
    rw [intervalIntegral.integral_sub ((hf t ht).intervalIntegrable _ _) (hP.intervalIntegrable _ _)]
        at hI
    rw [Real.norm_eq_abs, abs_of_nonneg (by linarith : (0:ℝ) ≤ 1 / 2 ^ s - -(1 / 2 ^ s))] at hI
    simp only [intT, eval_single, aff, G_add]
    have c0 := G_cdiv_le (2 * X.e0) (pow_pos two_pos s)
    have c1 := G_cdiv_le (2 * X.e1) (pow_pos two_pos s)
    have e0 : (G X.e0 + G X.e1 * |t|) * (1 / 2 ^ s - -(1 / 2 ^ s) : ℝ) =
            G (2 * X.e0) / ((2 ^ s : ℕ) : ℝ) + G (2 * X.e1) / ((2 ^ s : ℕ) : ℝ) * |t| := by
        unfold G; push_cast; field_simp; ring
    rw [e0] at hI
    have := mul_le_mul_of_nonneg_right c1 (abs_nonneg t)
    calc _ = |((∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), f v t) -
                (∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), eval X.c v t)) +
                ((∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), eval X.c v t) -
                (F (intAux s 0 X.c).1 + F (intAux s 0 X.c).2.1 * t))| := by ring_nf
        _ ≤ _ := by
            have := abs_add_le ((∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), f v t) -
                (∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), eval X.c v t))
                ((∫ v in -(1 / 2 ^ s : ℝ)..(1 / 2 ^ s), eval X.c v t) -
                (F (intAux s 0 X.c).1 + F (intAux s 0 X.c).2.1 * t))
            nlinarith

end Witsenhausen.Anchor.Discharge.EndsTM
