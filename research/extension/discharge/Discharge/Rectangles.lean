import AnchorAdvance
import Discharge.Fix
import Discharge.Normal
import Discharge.Phi

/-! `CalibrationCells.tail.induction.rectangles`: the reciprocal tile cover that
closes the tail induction for every finite rank.

The rank domain `q ∈ [0, 1/39]`, `t ∈ [max 0.005 3.96q, 0.12+7.95q]` is split by
a quadtree into 494 tiles (`local/tail_chain.py`). On each tile the closed-form
checks are evaluated in outward-rounded fixed-point intervals. Each distance `D`
is ruled out directly, or by nine witness displacements on Gaussian zones whose
stake exceeds the risk, by bisection in `D`. The kernel runs the whole check. -/

namespace Witsenhausen.Anchor.Discharge.Rectangles

open MeasureTheory ProbabilityTheory Real
open Fix Excess
open Set (Icc Ioc Ioo Iio Ici mem_iInter Ioc_union_Ioc_eq_Ioc)

noncomputable section

/-! ### Fixed-point intervals

An interval `⟨lo, hi⟩` holds `x` when `val lo ≤ x ≤ val hi`. Every operation
rounds outward, so membership propagates through the tile formulas. -/

structure Iv where
    lo : ℤ
    hi : ℤ

def Iv.Mem (a : Iv) (x : ℝ) : Prop := val a.lo ≤ x ∧ x ≤ val a.hi

theorem val_min (a b : ℤ) : val (min a b) = min (val a) (val b) := by
    rcases le_total a b with h|h
    · rw [min_eq_left h, min_eq_left (val_le h)]
    · rw [min_eq_right h, min_eq_right (val_le h)]

theorem val_max (a b : ℤ) : val (max a b) = max (val a) (val b) := by
    rcases le_total a b with h|h
    · rw [max_eq_right h, max_eq_right (val_le h)]
    · rw [max_eq_left h, max_eq_left (val_le h)]

/-- Strict-evaluation helpers for kernel reduction (`decide +kernel`). -/
def bindN {α : Type} (n : ℕ) (f : ℕ → α) : α :=
    match n with
    | 0 => f 0
    | k + 1 => f (k + 1)

theorem bindN_eq {α : Type} (n : ℕ) (f : ℕ → α) : bindN n f = f n := by
    cases n <;> rfl

def bindZ {α : Type} (z : ℤ) (f : ℤ → α) : α :=
    match z with
    | .ofNat n => f (.ofNat n)
    | .negSucc n => f (.negSucc n)

theorem bindZ_eq {α : Type} (z : ℤ) (f : ℤ → α) : bindZ z f = f z := by
    cases z <;> rfl

def bindIv {α : Type} (x : Iv) (f : Iv → α) : α :=
    match x with
    | ⟨a, b⟩ => bindZ a fun a' => bindZ b fun b' => f ⟨a', b'⟩

theorem bindIv_eq {α : Type} (x : Iv) (f : Iv → α) : bindIv x f = f x := by
    cases x with | mk a b => simp only [bindIv, bindZ_eq]

/-- Newton's method for the integer square root, from `2^44` down, strictly forced. -/
def nwt (n x : ℕ) : ℕ → ℕ
    | 0 => x
    | f+1 =>
        bindN (Nat.div (Nat.add x (Nat.div n x)) 2) fun y =>
            if Nat.blt y x then nwt n y f else x

def isqrt (n : ℕ) : ℕ := bindN n fun m => nwt m 17592186044416 64

/-- `√(val a)`, rounded down. -/
def sqrtDn (a : ℤ) : ℤ :=
    bindZ a fun a' =>
        if 0 < a' then
            bindN (a' * one).toNat fun k =>
                bindN (isqrt k) fun s =>
                    if s * s ≤ k then s else 0
        else 0

/-- `√(val a)`, rounded up. -/
def sqrtUp (a : ℤ) : ℤ :=
    bindZ a fun a' =>
        if 0 < a' then
            bindN (a' * one).toNat fun k =>
                bindN (isqrt k) fun s =>
                    if k ≤ s * s then s
                    else if k ≤ (s + 1) * (s + 1) then s + 1
                    else a' + one
        else 0

private theorem val_sq_nat (s : ℕ) : val (s:ℤ) ^ 2 = ((s*s : ℕ) : ℝ) / 2^80 := by
    unfold val; push_cast; ring

private theorem val_scaled (a : ℤ) (h : 0 ≤ a) : val a = (((a*one).toNat : ℕ) : ℝ) / 2^80 := by
    have e : (((a*one).toNat : ℕ) : ℤ) = a*one := Int.toNat_of_nonneg (mul_nonneg h (by norm_num [one]))
    have e' : (((a*one).toNat : ℕ) : ℝ) = (a:ℝ) * one := by exact_mod_cast e
    rw [e', one_eq]; unfold val; field_simp

theorem sqrtDn_le (a : ℤ) : val (sqrtDn a) ≤ Real.sqrt (val a) := by
    unfold sqrtDn
    simp only [bindZ_eq, bindN_eq]
    split_ifs with h1 h2
    · refine (le_abs_self _).trans (Real.abs_le_sqrt ?_)
      rw [val_sq_nat, val_scaled a h1.le]
      gcongr
    · simp only [val, Int.cast_zero, zero_div]
      exact Real.sqrt_nonneg _
    · simp only [val, Int.cast_zero, zero_div]
      exact Real.sqrt_nonneg _

theorem le_sqrtUp (a : ℤ) : Real.sqrt (val a) ≤ val (sqrtUp a) := by
    have o : (0:ℤ) < one := by norm_num [one]
    rcases le_or_gt a 0 with ha|ha
    · have v : val a ≤ 0 := by
          have := val_le ha
          rwa [show val 0 = 0 by simp [val]] at this
      rw [Real.sqrt_eq_zero'.mpr v]
      unfold sqrtUp
      simp only [bindZ_eq, bindN_eq, if_neg (not_lt.mpr ha), val, Int.cast_zero, zero_div, le_refl]
    have key : ∀ s : ℕ, (a*one).toNat ≤ s*s → Real.sqrt (val a) ≤ val (s:ℤ) := by
        intro s hs
        rw [Real.sqrt_le_left (by unfold val; positivity)]
        rw [val_sq_nat, val_scaled a ha.le]
        gcongr
    unfold sqrtUp
    simp only [bindZ_eq, bindN_eq, if_pos ha]
    split_ifs with h1 h2
    · exact key _ h1
    · have := key _ h2
      push_cast at this ⊢
      exact this
    · rw [val_add, val_one]
      have x0 : 0 ≤ val a := val_nonneg ha.le
      nlinarith [Real.sq_sqrt x0, Real.sqrt_nonneg (val a)]

namespace Iv

def add (a b : Iv) : Iv := ⟨a.lo + b.lo, a.hi + b.hi⟩
def sub (a b : Iv) : Iv := ⟨a.lo - b.hi, a.hi - b.lo⟩
def neg (a : Iv) : Iv := ⟨-a.hi, -a.lo⟩
def mul (a b : Iv) : Iv :=
    bindIv a fun a' => bindIv b fun b' =>
        bindZ (mulDn a'.lo b'.lo) fun d1 => bindZ (mulDn a'.lo b'.hi) fun d2 =>
        bindZ (mulDn a'.hi b'.lo) fun d3 => bindZ (mulDn a'.hi b'.hi) fun d4 =>
        bindZ (mulUp a'.lo b'.lo) fun u1 => bindZ (mulUp a'.lo b'.hi) fun u2 =>
        bindZ (mulUp a'.hi b'.lo) fun u3 => bindZ (mulUp a'.hi b'.hi) fun u4 =>
        ⟨Min.min (Min.min d1 d2) (Min.min d3 d4), Max.max (Max.max u1 u2) (Max.max u3 u4)⟩
/-- `1/x`, sound when `0 < lo`. -/
def inv (a : Iv) : Iv := ⟨divDn one a.hi, divUp one a.lo⟩
def div (a b : Iv) : Iv := mul a (inv b)
def sq (a : Iv) : Iv :=
    bindIv a fun a' =>
        if 0 ≤ a'.lo then ⟨mulDn a'.lo a'.lo, mulUp a'.hi a'.hi⟩
        else if a'.hi ≤ 0 then ⟨mulDn a'.hi a'.hi, mulUp a'.lo a'.lo⟩
        else ⟨0, Max.max (mulUp a'.lo a'.lo) (mulUp a'.hi a'.hi)⟩
def max (a b : Iv) : Iv := ⟨Max.max a.lo b.lo, Max.max a.hi b.hi⟩
def min (a b : Iv) : Iv := ⟨Min.min a.lo b.lo, Min.min a.hi b.hi⟩
def exp (a : Iv) : Iv := ⟨expDnN a.lo, expUpN a.hi⟩
def sqrt (a : Iv) : Iv := ⟨sqrtDn a.lo, sqrtUp a.hi⟩
/-- `log x`, sound when `0 < lo`: `1 - 1/x ≤ log x ≤ x - 1`. -/
def log (a : Iv) : Iv := ⟨one - divUp one a.lo, a.hi - one⟩

variable {a b : Iv} {x y : ℝ}

theorem mem_add (ha : a.Mem x) (hb : b.Mem y) : (add a b).Mem (x+y) := by
    simp only [Mem, add, val_add] at *
    constructor <;> linarith [ha.1, ha.2, hb.1, hb.2]

theorem mem_sub (ha : a.Mem x) (hb : b.Mem y) : (sub a b).Mem (x-y) := by
    simp only [Mem, sub, val_sub] at *
    constructor <;> linarith [ha.1, ha.2, hb.1, hb.2]

theorem mem_neg (ha : a.Mem x) : (neg a).Mem (-x) := by
    simp only [Mem, neg, val_neg] at *
    constructor <;> linarith [ha.1, ha.2]

private theorem bilin {x y A B C D : ℝ} (hx : A ≤ x ∧ x ≤ B) (hy : C ≤ y ∧ y ≤ D) :
        Min.min (Min.min (A*C) (A*D)) (Min.min (B*C) (B*D)) ≤ x*y ∧
        x*y ≤ Max.max (Max.max (A*C) (A*D)) (Max.max (B*C) (B*D)) := by
    have side : ∀ P : ℝ, Min.min (P*C) (P*D) ≤ P*y ∧ P*y ≤ Max.max (P*C) (P*D) := by
        intro P
        rcases le_total 0 P with h|h
        · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_left hy.1 h),
              (mul_le_mul_of_nonneg_left hy.2 h).trans (le_max_right _ _)⟩
        · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_left hy.2 h),
              (mul_le_mul_of_nonpos_left hy.1 h).trans (le_max_left _ _)⟩
    have mid : Min.min (A*y) (B*y) ≤ x*y ∧ x*y ≤ Max.max (A*y) (B*y) := by
        rcases le_total 0 y with h|h
        · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_right hx.1 h),
              (mul_le_mul_of_nonneg_right hx.2 h).trans (le_max_right _ _)⟩
        · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_right hx.2 h),
              (mul_le_mul_of_nonpos_right hx.1 h).trans (le_max_left _ _)⟩
    exact ⟨(min_le_min (side A).1 (side B).1).trans mid.1,
        mid.2.trans (max_le_max (side A).2 (side B).2)⟩

theorem mem_mul (ha : a.Mem x) (hb : b.Mem y) : (mul a b).Mem (x*y) := by
    obtain ⟨l, h⟩ := bilin ha hb
    simp only [Mem, mul, bindIv_eq, bindZ_eq, val_min, val_max]
    constructor
    · refine le_trans ?_ l
      exact min_le_min (min_le_min (mulDn_le _ _) (mulDn_le _ _))
          (min_le_min (mulDn_le _ _) (mulDn_le _ _))
    · refine h.trans ?_
      exact max_le_max (max_le_max (le_mulUp _ _) (le_mulUp _ _))
          (max_le_max (le_mulUp _ _) (le_mulUp _ _))

theorem mem_inv (ha : a.Mem x) (hp : 0 < a.lo) : (inv a).Mem x⁻¹ := by
    have l0 := val_pos hp
    have x0 : 0 < x := l0.trans_le ha.1
    have h0 : 0 < a.hi := pos_of_val (x0.trans_le ha.2)
    simp only [Mem, inv]
    constructor
    · refine (divDn_le one h0).trans ?_
      rw [val_one, one_div]
      exact inv_anti₀ x0 ha.2
    · refine le_trans ?_ (le_divUp one hp)
      rw [val_one, one_div]
      exact inv_anti₀ l0 ha.1

theorem mem_div (ha : a.Mem x) (hb : b.Mem y) (hp : 0 < b.lo) : (div a b).Mem (x/y) := by
    rw [div_eq_mul_inv]
    exact mem_mul ha (mem_inv hb hp)

theorem mem_sq (ha : a.Mem x) : (sq a).Mem (x^2) := by
    unfold sq
    rw [bindIv_eq]
    split_ifs with h1 h2
    · have l := val_nonneg h1
      simp only [Mem] at *
      constructor
      · exact (mulDn_le _ _).trans (by nlinarith [ha.1])
      · exact le_trans (by nlinarith [ha.1, ha.2]) (le_mulUp _ _)
    · have u := val_le h2
      rw [show val 0 = 0 by simp [val]] at u
      simp only [Mem] at *
      constructor
      · exact (mulDn_le _ _).trans (by nlinarith [ha.2])
      · exact le_trans (by nlinarith [ha.1, ha.2]) (le_mulUp _ _)
    · simp only [Mem, val_max] at *
      constructor
      · rw [show val 0 = 0 by simp [val]]; positivity
      · rcases le_total 0 x with h|h
        · exact le_trans (by nlinarith [ha.2]) ((le_mulUp a.hi a.hi).trans (le_max_right _ _))
        · exact le_trans (by nlinarith [ha.1]) ((le_mulUp a.lo a.lo).trans (le_max_left _ _))

theorem mem_max (ha : a.Mem x) (hb : b.Mem y) : (max a b).Mem (Max.max x y) := by
    simp only [Mem, max, val_max] at *
    exact ⟨max_le_max ha.1 hb.1, max_le_max ha.2 hb.2⟩

theorem mem_min (ha : a.Mem x) (hb : b.Mem y) : (min a b).Mem (Min.min x y) := by
    simp only [Mem, min, val_min] at *
    exact ⟨min_le_min ha.1 hb.1, min_le_min ha.2 hb.2⟩

theorem mem_exp (ha : a.Mem x) : (exp a).Mem (Real.exp x) := by
    simp only [Mem, exp] at *
    exact ⟨(expDnN_le _).trans (Real.exp_le_exp.mpr ha.1),
        (Real.exp_le_exp.mpr ha.2).trans (le_expUpN _)⟩

theorem mem_sqrt (ha : a.Mem x) : (sqrt a).Mem (Real.sqrt x) := by
    simp only [Mem, sqrt] at *
    exact ⟨(sqrtDn_le _).trans (Real.sqrt_le_sqrt ha.1),
        (Real.sqrt_le_sqrt ha.2).trans (le_sqrtUp _)⟩

theorem mem_log (ha : a.Mem x) (hp : 0 < a.lo) : (log a).Mem (Real.log x) := by
    have l0 := val_pos hp
    have x0 : 0 < x := l0.trans_le ha.1
    simp only [Mem, log, val_sub, val_one] at *
    constructor
    · have i := le_divUp one hp
      rw [val_one, one_div] at i
      have := Real.one_sub_inv_le_log_of_pos x0
      have : x⁻¹ ≤ (val a.lo)⁻¹ := inv_anti₀ l0 ha.1
      linarith
    · linarith [Real.log_le_sub_one_of_pos x0, ha.2]

end Iv

/-! ### Constants and grid boxes -/

/-- `n/d` with outward rounding. -/
def ratI (n : ℤ) (d : ℕ) : Iv := ⟨n*one / d, -((-(n*one)) / d)⟩

theorem mem_ratI (n : ℤ) {d : ℕ} (hd : 0 < d) : (ratI n d).Mem ((n:ℝ)/d) := by
    have d0 : (0:ℤ) < d := by exact_mod_cast hd
    have e : val (n*one) = n := by unfold val; push_cast; rw [one_eq]; field_simp
    constructor
    · have := val_ediv_le (n*one) d0
      rw [e] at this; push_cast at this; exact this
    · have := le_val_ediv_up (n*one) d0
      rw [e] at this; push_cast at this; exact this

theorem mem_rat (n : ℤ) {d : ℕ} (hd : 0 < d) {x : ℝ} (hx : (n:ℝ)/d = x) : (ratI n d).Mem x :=
    hx ▸ mem_ratI n hd

noncomputable def qv (i k : ℕ) : ℝ := i / (39 * 2^k)
noncomputable def tv (j k : ℕ) : ℝ := j / (3 * 2^k)

/-- The tile of the grid box `(i, j, k)`. -/
noncomputable def mk (i j k : ℕ) : Tile :=
    ⟨qv i k, qv (i+1) k, max (tv j k) (max 0.005 (3.96 * qv i k)),
        min (tv (j+1) k) (0.12 + 7.95 * qv (i+1) k)⟩

structure Box where
    q0 : Iv
    Q : Iv
    L : Iv
    H : Iv

def box (i j k : ℕ) : Box :=
    ⟨ratI i (39*2^k), ratI (i+1) (39*2^k),
        Iv.max (ratI j (3*2^k)) (Iv.max (ratI 1 200) (Iv.mul (ratI 396 100) (ratI i (39*2^k)))),
        Iv.min (ratI (j+1) (3*2^k)) (Iv.add (ratI 12 100) (Iv.mul (ratI 795 100) (ratI (i+1) (39*2^k))))⟩

/-- The box intervals hold the tile's corners. -/
structure Box.Holds (b : Box) (B : Tile) : Prop where
    q0 : b.q0.Mem B.q₀
    Q : b.Q.Mem B.Q
    L : b.L.Mem B.L
    H : b.H.Mem B.H

theorem qv_mem (i k : ℕ) : (ratI i (39*2^k)).Mem (qv i k) :=
    mem_rat _ (by positivity) (by unfold qv; push_cast; ring)

theorem tv_mem (j k : ℕ) : (ratI j (3*2^k)).Mem (tv j k) :=
    mem_rat _ (by positivity) (by unfold tv; push_cast; ring)

theorem box_holds (i j k : ℕ) : (box i j k).Holds (mk i j k) where
    q0 := qv_mem i k
    Q := by have := qv_mem (i+1) k; push_cast at this; exact this
    L := Iv.mem_max (tv_mem j k) (Iv.mem_max (mem_rat 1 (by norm_num) (by norm_num))
        (Iv.mem_mul (mem_rat 396 (by norm_num) (by norm_num)) (qv_mem i k)))
    H := by
        have a := qv_mem (i+1) k
        have b := tv_mem (j+1) k
        push_cast at a b
        exact Iv.mem_min b (Iv.mem_add (mem_rat 12 (by norm_num) (by norm_num))
            (Iv.mem_mul (mem_rat 795 (by norm_num) (by norm_num)) a))

/-! ### Tile formulas -/

section Formulas

variable (b : Box)

open Iv

def c (n : ℤ) (d : ℕ) : Iv := ratI n d

def hI := add (c 6 100) (mul (c 375 100) b.Q)
def rcI := mul b.Q (add (div (hI b) (c 10 1)) (mul (c 4 100) b.Q))
def vI := div b.H (c 13 1)
def eI := div (mul (c 25 1) (sq b.Q)) (add (c 1 1) b.L)
def m0I := sub (div (mul b.L (add (c 2 1) b.L)) (c 50 1)) (mul (c 3 1000) (sq b.Q))
def argI := mul (add (c 1 1) b.H) (add (c 1 1) (div (mul (c 25 1) (sq b.Q)) (sq (add (c 1 1) b.L))))
def m1I := add (div (mul b.H (add (c 2 1) b.H)) (c 50 1)) (mul (sq b.Q) (log (argI b)))
def cutI := sqrt (add (sq (mul (c 33 10) b.Q)) (mul (c 2 1) (m1I b)))
def trialI := add (cutI b) (mul (c 33 10) b.Q)
def debitI := add (sq (eI b)) (mul (c 25 1) (add (mul (c 89 100000) (sq (trialI b)))
    (mul (c 49 100000) (sq (add (trialI b) (sqrt (mul (c 2 1) (rcI b))))))))
def gapI := sub (sub (trialI b) (vI b)) (mul (c 2 1) (eI b))
def limitI := add (div (add (trialI b) (vI b)) (c 2 1)) (div (debitI b) (mul (c 2 1) (gapI b)))
def leftI := sub b.L (hI b)
def rightI := min (limitI b) (sub b.H (mul (c 29 10) b.q0))
def splitI := max (c 0 1) (div (sub (sq (trialI b)) (mul (c 25 1) (rcI b))) (mul (c 2 1) (trialI b)))
def earlyI := sqrt (add (sq (max (c 0 1) (max (neg (leftI b)) (min (splitI b) (rightI b)))))
    (mul (c 25 1) (rcI b)))
def lateI := add (eI b) (sqrt (add (sq (sub (sub (trialI b) (splitI b)) (eI b))) (debitI b)))
def boundHi : ℤ :=
    if (rightI b).hi < (splitI b).lo then (earlyI b).hi else Max.max (earlyI b).hi (lateI b).hi

/-- Positive denominators and logarithm argument. -/
def sides : Bool :=
    decide (0 < (add (c 1 1) b.L).lo) && decide (0 < (sq (add (c 1 1) b.L)).lo) &&
    decide (0 < (argI b).lo) && decide (0 < (mul (c 2 1) (gapI b)).lo) &&
    decide (0 < (mul (c 2 1) (trialI b)).lo)

end Formulas

theorem cm (n : ℤ) (d : ℕ) {x : ℝ} (hd : 0 < d := by norm_num) (hx : (n:ℝ)/d = x := by norm_num) :
        (c n d).Mem x := mem_rat n hd hx

section Sound

variable {b : Box} {B : Tile} (hb : b.Holds B)
include hb

open Iv

theorem hI_mem : (hI b).Mem B.h := mem_add (cm 6 100) (mem_mul (cm 375 100) hb.Q)

theorem rcI_mem : (rcI b).Mem B.riskCap :=
    mem_mul hb.Q (mem_add (mem_div (hI_mem hb) (cm 10 1) (by decide)) (mem_mul (cm 4 100) hb.Q))

theorem vI_mem : (vI b).Mem B.v := mem_div hb.H (cm 13 1) (by decide)

theorem eI_mem (s : sides b = true) : (eI b).Mem B.e := by
    simp only [sides, Bool.and_eq_true, decide_eq_true_eq] at s
    exact mem_div (mem_mul (cm 25 1) (mem_sq hb.Q)) (mem_add (cm 1 1) hb.L) s.1.1.1.1

theorem m0I_mem : (m0I b).Mem B.m₀ :=
    mem_sub (mem_div (mem_mul hb.L (mem_add (cm 2 1) hb.L)) (cm 50 1) (by decide))
        (mem_mul (cm 3 1000) (mem_sq hb.Q))

theorem m1I_mem (s : sides b = true) : (m1I b).Mem B.m₁ := by
    simp only [sides, Bool.and_eq_true, decide_eq_true_eq] at s
    exact mem_add (mem_div (mem_mul hb.H (mem_add (cm 2 1) hb.H)) (cm 50 1) (by decide))
        (mem_mul (mem_sq hb.Q) (mem_log (mem_mul (mem_add (cm 1 1) hb.H) (mem_add (cm 1 1)
            (mem_div (mem_mul (cm 25 1) (mem_sq hb.Q)) (mem_sq (mem_add (cm 1 1) hb.L))
                s.1.1.1.2))) s.1.1.2))

theorem cutI_mem (s : sides b = true) : (cutI b).Mem B.cut :=
    mem_sqrt (mem_add (mem_sq (mem_mul (cm 33 10) hb.Q)) (mem_mul (cm 2 1) (m1I_mem hb s)))

theorem trialI_mem (s : sides b = true) : (trialI b).Mem B.trial :=
    mem_add (cutI_mem hb s) (mem_mul (cm 33 10) hb.Q)

theorem debitI_mem (s : sides b = true) : (debitI b).Mem B.debit :=
    mem_add (mem_sq (eI_mem hb s)) (mem_mul (cm 25 1) (mem_add (mem_mul (cm 89 100000)
        (mem_sq (trialI_mem hb s))) (mem_mul (cm 49 100000) (mem_sq (mem_add (trialI_mem hb s)
            (mem_sqrt (mem_mul (cm 2 1) (rcI_mem hb))))))))

theorem gapI_mem (s : sides b = true) : (gapI b).Mem (B.trial-B.v-2*B.e) :=
    mem_sub (mem_sub (trialI_mem hb s) (vI_mem hb)) (mem_mul (cm 2 1) (eI_mem hb s))

theorem limitI_mem (s : sides b = true) : (limitI b).Mem B.limit := by
    have s' := s
    simp only [sides, Bool.and_eq_true, decide_eq_true_eq] at s'
    have g2 : (mul (c 2 1) (gapI b)).Mem (2*(B.trial-B.v-2*B.e)) := mem_mul (cm 2 1) (gapI_mem hb s)
    exact mem_add (mem_div (mem_add (trialI_mem hb s) (vI_mem hb)) (cm 2 1) (by decide))
        (mem_div (debitI_mem hb s) g2 s'.1.2)

theorem leftI_mem : (leftI b).Mem B.left := mem_sub hb.L (hI_mem hb)

theorem rightI_mem (s : sides b = true) : (rightI b).Mem B.right :=
    mem_min (limitI_mem hb s) (mem_sub hb.H (mem_mul (cm 29 10) hb.q0))

theorem splitI_mem (s : sides b = true) : (splitI b).Mem B.split := by
    have s' := s
    simp only [sides, Bool.and_eq_true, decide_eq_true_eq] at s'
    exact mem_max (cm 0 1) (mem_div (mem_sub (mem_sq (trialI_mem hb s))
        (mem_mul (cm 25 1) (rcI_mem hb))) (mem_mul (cm 2 1) (trialI_mem hb s)) s'.2)

theorem earlyI_mem (s : sides b = true) : (earlyI b).Mem B.early :=
    mem_sqrt (mem_add (mem_sq (mem_max (cm 0 1) (mem_max (mem_neg (leftI_mem hb))
        (mem_min (splitI_mem hb s) (rightI_mem hb s))))) (mem_mul (cm 25 1) (rcI_mem hb)))

theorem lateI_mem (s : sides b = true) : (lateI b).Mem B.late :=
    mem_add (eI_mem hb s) (mem_sqrt (mem_add (mem_sq (mem_sub (mem_sub (trialI_mem hb s)
        (splitI_mem hb s)) (eI_mem hb s))) (debitI_mem hb s)))

theorem bound_le (s : sides b = true) : B.bound ≤ val (boundHi b) := by
    have e := earlyI_mem hb s
    have l := lateI_mem hb s
    have r := rightI_mem hb s
    have p := splitI_mem hb s
    unfold Tile.bound boundHi
    split_ifs with h1 h2 h2
    · exact e.2
    · rw [val_max]; exact e.2.trans (le_max_left _ _)
    · exact absurd (r.2.trans_lt ((val_lt h2).trans_le p.1)) h1
    · rw [val_max]; exact max_le_max e.2 l.2

omit hb in
theorem bound_nonneg : 0 ≤ B.bound := by
    unfold Tile.bound Tile.early
    split_ifs
    · exact Real.sqrt_nonneg _
    · exact (Real.sqrt_nonneg _).trans (le_max_left _ _)

end Sound

/-! ### The closed-form checks -/

section Checks

open Iv

variable (b : Box)

/-- `Check` without its conditional `cost`, and the condition that makes the rest vacuous. -/
def basicOk : Bool :=
    sides b && decide (0 < (m0I b).lo) && decide ((cutI b).hi < (c 2 10).lo) &&
    decide ((vI b).hi + 2*(eI b).hi < (trialI b).lo) &&
    decide ((limitI b).hi < (add (c 6 100) (mul (c 42 10) b.q0)).lo)

def vacuous : Bool := decide ((rightI b).hi < (leftI b).lo)

def costOk : Bool :=
    decide ((rightI b).hi + (eI b).hi < (trialI b).lo) &&
    decide (boundHi b < (add (mul (c 6 100) (add (c 1 1) b.L)) (mul (c 375 100) b.q0)).lo)

def fireI (k : Iv) := add (mul k b.q0) (sqrt (add (mul (sq k) (sq b.q0)) (mul (c 2 1) (m0I b))))

def trigOk : Bool :=
    decide ((min (add (rightI b) (mul (c 315 100) b.Q)) (add (vI b) (mul (c 75 10) b.Q))).hi <
        (fireI b (c 244 100)).lo) &&
    decide ((add (rightI b) (mul (c 315 100) b.Q)).hi < (fireI b (c 26 10)).lo)

end Checks

section ChecksSound

variable {b : Box} {B : Tile} (hb : b.Holds B)
include hb

open Iv

omit hb in
theorem basic_sides (h : basicOk b = true) : sides b = true := by
    simp only [basicOk, Bool.and_eq_true] at h
    exact h.1.1.1.1

theorem not_left_le (h : basicOk b = true) (v : vacuous b = true) : ¬ B.left ≤ B.right := by
    simp only [vacuous, decide_eq_true_eq] at v
    exact not_le.mpr ((rightI_mem hb (basic_sides h)).2.trans_lt
        ((val_lt v).trans_le (leftI_mem hb).1))

theorem check_sound (h : basicOk b = true) (face : 0 ≤ B.q₀) (low : 0.005 ≤ B.L)
        (cost : B.left ≤ B.right → costOk b = true) : B.Check := by
    have s := basic_sides h
    simp only [basicOk, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨⟨⟨_, hm⟩, hc⟩, hw⟩, hl⟩ := h
    have v := vI_mem hb
    have e := eI_mem hb s
    have t := trialI_mem hb s
    refine ⟨face, low, (val_pos hm).trans_le (m0I_mem hb).1, ?_, ?_, ?_, ?_⟩
    · exact (cutI_mem hb s).2.trans_lt ((val_lt hc).trans_le (cm 2 10).1)
    · have := val_lt hw
      rw [val_add, show val (2*(eI b).hi) = 2*val (eI b).hi by unfold val; push_cast; ring] at this
      linarith [v.2, e.2, t.1]
    · exact (limitI_mem hb s).2.trans_lt ((val_lt hl).trans_le
          (mem_add (cm 6 100) (mem_mul (cm 42 10) hb.q0)).1)
    · intro lr
      have k := cost lr
      simp only [costOk, Bool.and_eq_true, decide_eq_true_eq] at k
      constructor
      · have := val_lt k.1
        rw [val_add] at this
        linarith [(rightI_mem hb s).2, e.2, t.1]
      · exact (bound_le hb s).trans_lt ((val_lt k.2).trans_le
            (mem_add (mem_mul (cm 6 100) (mem_add (cm 1 1) hb.L)) (mem_mul (cm 375 100) hb.q0)).1)

theorem fireI_mem {k : ℝ} {K : Iv} (hk : K.Mem k) :
        (fireI b K).Mem (k*B.q₀+Real.sqrt (k^2*B.q₀^2+2*B.m₀)) :=
    mem_add (mem_mul hk hb.q0) (mem_sqrt (mem_add (mem_mul (mem_sq hk) (mem_sq hb.q0))
        (mem_mul (cm 2 1) (m0I_mem hb))))

theorem triggers_sound (h : basicOk b = true) (tr : B.left ≤ B.right → trigOk b = true) :
        Triggers B := by
    have s := basic_sides h
    have r := rightI_mem hb s
    constructor
    · intro lr
      have k := tr lr
      simp only [trigOk, Bool.and_eq_true, decide_eq_true_eq] at k
      exact (mem_min (mem_add r (mem_mul (cm 315 100) hb.Q)) (mem_add (vI_mem hb)
          (mem_mul (cm 75 10) hb.Q))).2.trans_lt ((val_lt k.1).trans_le (fireI_mem hb (cm 244 100)).1)
    · intro lr
      have k := tr lr
      simp only [trigOk, Bool.and_eq_true, decide_eq_true_eq] at k
      exact (mem_add r (mem_mul (cm 315 100) hb.Q)).2.trans_lt
          ((val_lt k.2).trans_le (fireI_mem hb (cm 26 10)).1)

end ChecksSound

/-- Four times the sample points, and four times their `back`. -/
def p4 : Fin 9 → ℤ := ![-7, -4, -1, 2, 4, 6, 8, 10, 12]
def b4 : Fin 9 → ℤ := ![7, 4, 1, 0, 0, 0, 0, 0, 0]

theorem point_eq (i : Fin 9) : point i = (p4 i : ℝ)/4 := by
    fin_cases i <;> norm_num [point, p4]

theorem back_eq (i : Fin 9) : back (point i) = (b4 i : ℝ)/4 := by
    fin_cases i <;> norm_num [point, b4, back]


/-! ### Zone masses

Each zone contains an open interval tiled by bins of width `1/64`. On a bin the
Gaussian density lies above its tangent at the midpoint, less a quadratic
debit, which gives a mass bound in fixed point. -/

/-- Lower mass of the bin of width `1/64` with midpoint `c/128`. -/
def binDn (c : ℤ) : ℤ := 39894 * expDnN (-((c*c+1)*one / 32768) - 1) / 6400000

def binSum (a : ℤ) : ℕ → ℤ
    | 0 => 0
    | n+1 => binSum a n + binDn (2*(a+n)+1)

private theorem midpoint_mass (m : ℝ) :
        phi 0 * Real.exp (-(m^2 + (1/128)^2)/2) / 64 ≤
            noise.real (Ioc (m-1/128) (m+1/128)) := by
    let A := phi 0 * Real.exp (-(m^2 + (1/128)^2)/2)
    let f := fun x => A * ((1+m^2) - m*x)
    have h : m-1/128 ≤ m+1/128 := by linarith
    have cf : Continuous f := by unfold f; fun_prop
    have cp : Continuous phi := continuous_phi
    have e : ∫ x in m-1/128..m+1/128, f x = A/64 := by
        unfold f
        rw [intervalIntegral.integral_const_mul,
            intervalIntegral.integral_sub intervalIntegrable_const
                ((continuous_const.mul continuous_id').intervalIntegrable _ _),
            intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul,
            integral_id]
        ring
    rw [noise_real_eq, ← intervalIntegral.integral_of_le h, ← e]
    apply intervalIntegral.integral_mono_on h (cf.intervalIntegrable _ _)
        (cp.intervalIntegrable _ _)
    intro x hx
    have pos : 0 ≤ A := mul_nonneg (phi_pos _).le (Real.exp_pos _).le
    have t : 1+m^2-m*x ≤ Real.exp (m^2-m*x) := by linarith only [Real.add_one_le_exp (m^2-m*x)]
    apply (mul_le_mul_of_nonneg_left t pos).trans
    unfold A
    rw [mul_assoc, ← Real.exp_add, phi_exp x]
    apply mul_le_mul_of_nonneg_left _ (phi_pos _).le
    apply Real.exp_le_exp.mpr
    nlinarith only [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hx.2)]

theorem binDn_le (c : ℤ) :
        val (binDn c) ≤ noise.real (Ioc ((c:ℝ)/128 - 1/128) ((c:ℝ)/128 + 1/128)) := by
    have M := midpoint_mass ((c:ℝ)/128)
    set A : ℤ := -((c*c+1)*one / 32768) - 1 with hA
    have lA : val A ≤ -(((c:ℝ)/128)^2 + (1/128)^2)/2 := by
        have k3 : ((c*c+1)*one : ℤ) < 32768 * ((c*c+1)*one / 32768) + 32768 := by omega
        have k4 : (((c*c+1)*one : ℤ) : ℝ) < 32768 * ((((c*c+1)*one / 32768 : ℤ)) : ℝ) + 32768 := by
            exact_mod_cast k3
        unfold val
        rw [hA]
        push_cast at k4 ⊢
        rw [one_eq] at k4
        rw [div_le_iff₀ (by positivity)]
        nlinarith
    have he := (expDnN_le A).trans (Real.exp_le_exp.mpr lA)
    have hd := val_ediv_le (39894 * expDnN A) (by norm_num : (0:ℤ) < 6400000)
    have hm : val (39894 * expDnN A) = 39894 * val (expDnN A) := by unfold val; push_cast; ring
    rw [hm] at hd
    have p := phi_zero_gt
    have ex := Real.exp_pos (-(((c:ℝ)/128)^2 + (1/128)^2)/2)
    unfold binDn
    push_cast at hd
    calc _ ≤ _ := hd
        _ ≤ 39894 * Real.exp (-(((c:ℝ)/128)^2 + (1/128)^2)/2) / 6400000 := by gcongr
        _ ≤ _ := by
            refine le_trans ?_ M
            rw [div_le_div_iff₀ (by norm_num) (by norm_num)]
            nlinarith

theorem binSum_le (a : ℤ) (n : ℕ) :
        val (binSum a n) ≤ noise.real (Ioc ((a:ℝ)/64) (((a:ℝ)+n)/64)) := by
    induction n with
    | zero => simp [binSum, val]
    | succ n ih =>
        have u : Ioc ((a:ℝ)/64) (((a:ℝ)+n)/64) ∪ Ioc (((a:ℝ)+n)/64) (((a:ℝ)+(n+1:ℕ))/64) =
                Ioc ((a:ℝ)/64) (((a:ℝ)+(n+1:ℕ))/64) :=
            Ioc_union_Ioc_eq_Ioc (by have : (0:ℝ) ≤ n := n.cast_nonneg; linarith)
                (by push_cast; linarith)
        rw [← u, measureReal_union (Set.Ioc_disjoint_Ioc_of_le le_rfl) measurableSet_Ioc, binSum, val_add]
        have k := binDn_le (2*(a+n)+1)
        have e1 : ((2*(a+n)+1 : ℤ) : ℝ)/128 - 1/128 = ((a:ℝ)+n)/64 := by push_cast; ring
        have e2 : ((2*(a+n)+1 : ℤ) : ℝ)/128 + 1/128 = ((a:ℝ)+(n+1:ℕ))/64 := by push_cast; ring
        rw [e1, e2] at k
        linarith

def zA : Fin 9 → ℤ := ![64, 16, -32, -64, -96, -128, -160, -192, -320]
def zN : Fin 9 → ℕ := ![48, 48, 48, 32, 32, 32, 32, 32, 128]

/-- Lower masses of the nine zones, in units of `2^-40`. -/
def wZ : Fin 9 → ℤ := ![130392045343, 266775723296, 319035445361, 164792081283, 100983809313,
    48438539639, 18185058806, 5342835623, 1483710957]

theorem zone_sub (i : Fin 9) :
        Ioo ((zA i : ℝ)/64) (((zA i : ℝ)+zN i)/64) ⊆ zone i := by
    have A : ∀ i : Fin 9, zA i + (zN i : ℤ) ≤ -16 * p4 i := by decide
    have K : ∀ i k : Fin 9, i < k → -16 * p4 k ≤ zA i := by decide
    intro x hx
    refine ⟨?_, ?_⟩
    · rw [Set.mem_Iio, point_eq]
      have a : ((zA i : ℝ) + zN i) ≤ -16 * p4 i := by exact_mod_cast A i
      linarith [hx.2]
    · simp only [mem_iInter]
      intro k hk
      rw [Set.mem_Ici, point_eq]
      have a : -16 * (p4 k : ℝ) ≤ zA i := by exact_mod_cast K i k hk
      linarith [hx.1]

theorem zone_ge (i : Fin 9) : val (wZ i) ≤ noise.real (zone i) := by
    have w : wZ i ≤ binSum (zA i) (zN i) := by fin_cases i <;> decide +kernel
    have k := binSum_le (zA i) (zN i)
    have e : noise.real (Ioc ((zA i : ℝ)/64) (((zA i : ℝ)+zN i)/64)) =
            noise.real (Ioo ((zA i : ℝ)/64) (((zA i : ℝ)+zN i)/64)) := by
        rw [noise_real_eq, noise_real_eq]
        exact setIntegral_congr_set Ioo_ae_eq_Ioc.symm
    exact (val_le w).trans (k.trans (e.le.trans (measureReal_mono (zone_sub i))))

/-! ### Displacement cells

A cell `D ∈ [d, Dc]` is ruled out either directly (`passes`) or by nine
witness displacements whose stake exceeds the largest admissible risk. -/

section Cell

open Iv

variable (b : Box) (d Dc : ℤ) (i : Fin 9)

def qI : Iv := ⟨b.q0.lo, b.Q.hi⟩
def DI : Iv := ⟨d, Dc⟩

def rh : ℤ := (rightI b).hi
def mid : ℤ := Max.max d (Min.min (rh b) Dc)
def debitHi : ℤ := (rcI b).hi + -((-(mulUp (mid b d Dc) (2*rh b - mid b d Dc))) / 25)

def passOk : Bool :=
    decide (6*b.Q.hi < d-(vI b).hi) && decide (5*(vI b).hi < d-(vI b).hi) &&
    decide (debitHi b d Dc < mulDn (c 42 1000).lo (mulDn (d-(vI b).hi) (d-(vI b).hi)))

def zI : Iv := c (p4 i) 4
def nI : Iv := c (b4 i) 4
def npI : Iv := c (4 + b4 i) 4
def n2I : Iv := c (b4 i * b4 i) 32

def priorOk : Bool :=
    decide ((div (vI b) (c 2 1)).hi ≤ (sub (DI d Dc) (mul (qI b) (zI i))).lo)
def lZ : ℤ := (sub (c 1 25) (div (add (DI d Dc) (mul (qI b) (nI i))) (c 13 1))).lo
def marginI : Iv := sub (m0I b) (mul (DI d Dc) (sub (div (DI d Dc) (c 2 1)) (mul (qI b) (zI i))))
def EZ : ℤ :=
    if 0 < (marginI b d Dc i).lo
    then Min.min (divDn (marginI b d Dc i).lo (sq (qI b)).hi) (40*one)
    else divDn (marginI b d Dc i).lo (sq (qI b)).lo
def expOk : Bool :=
    if 0 ≤ EZ b d Dc i then decide (mulUp (EZ b d Dc i) (sq (qI b)).hi ≤ (marginI b d Dc i).lo)
    else decide (mulUp (EZ b d Dc i) (sq (qI b)).lo ≤ (marginI b d Dc i).lo)
def shiftI : Iv := div (sq (qI b)) (mul (c 13 1) ⟨lZ b d Dc i, lZ b d Dc i⟩)
def dval : ℤ :=
    (mulDn (d - (shiftI b d Dc i).hi) (expDnN (EZ b d Dc i)) -
        mulUp (mul (qI b) (npI i)).hi (expUpN (n2I i).hi)) * one /
        (expUpN (n2I i).hi + expDnN (EZ b d Dc i)) - 4
def lhsI (x : ℤ) : Iv := mul (add (mul (qI b) (npI i)) ⟨x, x⟩) (exp (n2I i))
def rhsI (x : ℤ) : Iv :=
    mul (sub (sub (DI d Dc) (shiftI b d Dc i)) ⟨x, x⟩) (exp ⟨EZ b d Dc i, EZ b d Dc i⟩)
def pointOk : Bool :=
    priorOk b d Dc i && decide (0 < lZ b d Dc i) &&
    decide (0 < (mul (c 13 1) ⟨lZ b d Dc i, lZ b d Dc i⟩).lo) && expOk b d Dc i &&
    decide (0 < dval b d Dc i) &&
    decide ((lhsI b i (dval b d Dc i)).hi ≤ (rhsI b d Dc i (dval b d Dc i)).lo)

/-- The witness displacement at sample point `i`, zero when it fails. -/
def dZ : ℤ := if pointOk b d Dc i then dval b d Dc i else 0

def term : ℤ := mulDn (wZ i) (mulDn (dZ b d Dc i) (dZ b d Dc i))

def stakeLo : ℤ :=
    term b d Dc 0 + term b d Dc 1 + term b d Dc 2 + term b d Dc 3 + term b d Dc 4 +
    term b d Dc 5 + term b d Dc 6 + term b d Dc 7 + term b d Dc 8

def cellOk : Bool := passOk b d Dc || decide (debitHi b d Dc < stakeLo b d Dc)

def ruleOut (d Dc : ℤ) : ℕ → Bool
    | 0 => cellOk b d Dc
    | f+1 => cellOk b d Dc || (ruleOut d ((d+Dc)/2) f && ruleOut ((d+Dc)/2) Dc f)

end Cell

/-! ### Soundness of a displacement cell -/

private theorem clamp_quad {D a z R : ℝ} (h1 : a ≤ D) (h2 : D ≤ z) :
        D*(2*R-D) ≤ (max a (min R z))*(2*R - max a (min R z)) := by
    rcases le_total R z with h|h
    · rw [min_eq_left h]
      rcases le_total a R with g|g
      · rw [max_eq_right g]; nlinarith [sq_nonneg (R-D)]
      · rw [max_eq_left g]; nlinarith
    · rw [min_eq_right h, max_eq_right (h1.trans h2)]; nlinarith

private theorem val_smul (n a : ℤ) : val (n*a) = n*val a := by unfold val; push_cast; ring

private theorem val_two (a : ℤ) : val (2*a) = 2*val a := by
    have := val_smul 2 a; push_cast at this; exact this

theorem zone_sum (g : Fin 9 → ℝ) :
        ∑ i, g i = g 0 + (g 1 + (g 2 + (g 3 + (g 4 + (g 5 + (g 6 + (g 7 + (g 8 + 0)))))))) := by
    rw [Fin.sum_univ_def, show List.finRange 9 = [0,1,2,3,4,5,6,7,8] from by decide]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]

section CellSound

variable {b : Box} {B : Tile} (hb : b.Holds B) (s : sides b = true) {d Dc : ℤ}
include hb s

open Iv

theorem debit_le {D r : ℝ} (hD : D ∈ Icc (val d) (val Dc)) (h0 : 0 ≤ D)
        (hr : r ≤ B.riskCap+D*(2*B.right-D)/25) : r ≤ val (debitHi b d Dc) := by
    have R := (rightI_mem hb s).2
    have rc := (rcI_mem hb).2
    have a : D*(2*B.right-D) ≤ D*(2*val (rh b)-D) := by
        have := mul_le_mul_of_nonneg_left (show B.right ≤ val (rh b) from R) h0
        nlinarith
    have q := clamp_quad (R := val (rh b)) hD.1 hD.2
    have m : val (mid b d Dc) = max (val d) (min (val (rh b)) (val Dc)) := by
        simp only [mid, val_max, val_min]
    have u := le_mulUp (mid b d Dc) (2*rh b - mid b d Dc)
    rw [val_sub, val_two, m] at u
    have w := le_val_ediv_up (mulUp (mid b d Dc) (2*rh b - mid b d Dc)) (by norm_num : (0:ℤ) < 25)
    unfold debitHi
    rw [val_add]
    push_cast at w
    linarith

theorem pass_sound (hQ : 0 ≤ B.Q) (h : passOk b d Dc = true) {D r : ℝ}
        (hD : D ∈ Icc (val d) (val Dc)) (h0 : 0 ≤ D)
        (hr : r ≤ B.riskCap+D*(2*B.right-D)/25) : passes B D r := by
    simp only [passOk, Bool.and_eq_true, decide_eq_true_eq] at h
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    have v := (vI_mem hb).2
    have Q := hb.Q.2
    have g : val (d-(vI b).hi) ≤ D-B.v := by rw [val_sub]; linarith [hD.1]
    have g1 := val_lt h1
    have g2 := val_lt h2
    rw [val_smul] at g1 g2
    push_cast at g1 g2
    have gp : 0 < val (d-(vI b).hi) := by linarith
    refine ⟨by linarith, by linarith, ?_⟩
    have k := (debit_le hb s hD h0 hr).trans_lt (val_lt h3)
    have c42 := (cm 42 1000 (x := 0.042)).1
    have X0 : 0 ≤ val (mulDn (d-(vI b).hi) (d-(vI b).hi)) :=
        val_nonneg (Int.ediv_nonneg (mul_self_nonneg _) (by norm_num [one]))
    have X1 := mulDn_le (d-(vI b).hi) (d-(vI b).hi)
    have m1 := mulDn_le (c 42 1000).lo (mulDn (d-(vI b).hi) (d-(vI b).hi))
    have sq1 : val (d-(vI b).hi) * val (d-(vI b).hi) ≤ (D-B.v)^2 := by nlinarith
    nlinarith

omit s in
theorem sample_sound (i : Fin 9) {q D : ℝ} (hq : q ∈ Icc B.q₀ B.Q) (hD : D ∈ Icc (val d) (val Dc)) :
        Sample B q D (point i) (val (dZ b d Dc i)) := by
    unfold dZ
    split_ifs with h
    · right
      refine ⟨val (lZ b d Dc i), val (EZ b d Dc i), ?_⟩
      simp only [pointOk, Bool.and_eq_true, decide_eq_true_eq] at h
      obtain ⟨⟨⟨⟨⟨hp, hl⟩, hl13⟩, he⟩, hd⟩, hbal⟩ := h
      simp only [priorOk, decide_eq_true_eq] at hp
      have qm : (qI b).Mem q := ⟨hb.q0.1.trans hq.1, hq.2.trans hb.Q.2⟩
      have Dm : (DI d Dc).Mem D := hD
      have zm : (zI i).Mem (point i) := cm (p4 i) 4 (hx := by rw [point_eq]; norm_num)
      have nm : (nI i).Mem (back (point i)) := cm (b4 i) 4 (hx := by rw [back_eq]; norm_num)
      have npm : (npI i).Mem (1 + back (point i)) :=
          cm (4 + b4 i) 4 (hx := by rw [back_eq]; push_cast; ring)
      have n2m : (n2I i).Mem ((back (point i))^2/2) :=
          cm (b4 i * b4 i) 32 (hx := by rw [back_eq]; push_cast; ring)
      have lm : (⟨lZ b d Dc i, lZ b d Dc i⟩ : Iv).Mem (val (lZ b d Dc i)) := ⟨le_rfl, le_rfl⟩
      have Em : (⟨EZ b d Dc i, EZ b d Dc i⟩ : Iv).Mem (val (EZ b d Dc i)) := ⟨le_rfl, le_rfl⟩
      have dm : (⟨dval b d Dc i, dval b d Dc i⟩ : Iv).Mem (val (dval b d Dc i)) := ⟨le_rfl, le_rfl⟩
      have sm : (shiftI b d Dc i).Mem (q^2/(13*val (lZ b d Dc i))) :=
          mem_div (mem_sq qm) (mem_mul (cm 13 1 (x := 13)) lm) hl13
      refine ⟨val_pos hd, val_pos hl, ?_, ?_, ?_, ?_⟩
      · exact (mem_sub (cm 1 25 (x := 1/25)) (mem_div (mem_add Dm (mem_mul qm nm)) (cm 13 1 (x := 13)) (by decide))).1
      · exact (mem_div (vI_mem hb) (cm 2 1 (x := 2)) (by decide)).2.trans
            ((val_le hp).trans (mem_sub Dm (mem_mul qm zm)).1)
      · have mg := (mem_sub (m0I_mem hb) (mem_mul Dm (mem_sub (mem_div Dm (cm 2 1 (x := 2)) (by decide))
            (mem_mul qm zm)))).1
        have q2 := mem_sq qm
        unfold expOk at he
        split_ifs at he with hE
        · have e0 := val_nonneg hE
          have k := le_mulUp (EZ b d Dc i) (sq (qI b)).hi
          have k2 := val_le (of_decide_eq_true he)
          unfold marginI at k2
          nlinarith [q2.2]
        · have e0 : val (EZ b d Dc i) < 0 := by
              have := val_lt (not_le.mp hE); simpa [val] using this
          have k := le_mulUp (EZ b d Dc i) (sq (qI b)).lo
          have k2 := val_le (of_decide_eq_true he)
          unfold marginI at k2
          nlinarith [q2.1]
      · have L := (mem_mul (mem_add (mem_mul qm npm) dm) (mem_exp n2m)).2
        have Rr := (mem_mul (mem_sub (mem_sub Dm sm) dm) (mem_exp Em)).1
        exact L.trans ((val_le hbal).trans Rr)
    · left; simp [val]

omit hb s in
theorem stake_ge : val (stakeLo b d Dc) ≤ stake (fun i => val (dZ b d Dc i)) := by
    have t : ∀ i, val (term b d Dc i) ≤ noise.real (zone i) * (val (dZ b d Dc i))^2 := by
        intro i
        have X0 : 0 ≤ val (mulDn (dZ b d Dc i) (dZ b d Dc i)) :=
            val_nonneg (Int.ediv_nonneg (mul_self_nonneg _) (by norm_num [one]))
        have X1 := mulDn_le (dZ b d Dc i) (dZ b d Dc i)
        have m := mulDn_le (wZ i) (mulDn (dZ b d Dc i) (dZ b d Dc i))
        have w := zone_ge i
        have n0 : 0 ≤ noise.real (zone i) := measureReal_nonneg
        unfold term
        calc _ ≤ _ := m
            _ ≤ noise.real (zone i) * val (mulDn (dZ b d Dc i) (dZ b d Dc i)) :=
                mul_le_mul_of_nonneg_right w X0
            _ ≤ _ := by rw [pow_two]; exact mul_le_mul_of_nonneg_left X1 n0
    unfold stake stakeLo
    rw [zone_sum (fun i => noise.real (zone i) * (val (dZ b d Dc i))^2)]
    simp only [val_add]
    linarith [t 0, t 1, t 2, t 3, t 4, t 5, t 6, t 7, t 8]

theorem cell_sound (hQ : 0 ≤ B.Q) (h : cellOk b d Dc = true) {q D r : ℝ}
        (hq : q ∈ Icc B.q₀ B.Q) (hD : D ∈ Icc (val d) (val Dc)) (h0 : 0 ≤ D)
        (hr : r ≤ B.riskCap+D*(2*B.right-D)/25) :
        passes B D r ∨ ∃ e : Fin 9 → ℝ, (∀ i, Sample B q D (point i) (e i)) ∧ r < stake e := by
    simp only [cellOk, Bool.or_eq_true, decide_eq_true_eq] at h
    rcases h with h|h
    · exact Or.inl (pass_sound hb s hQ h hD h0 hr)
    · exact Or.inr ⟨_, fun i => sample_sound hb i hq hD,
          ((debit_le hb s hD h0 hr).trans_lt (val_lt h)).trans_le stake_ge⟩

end CellSound

theorem ruleOut_sound {b : Box} {B : Tile} (hb : b.Holds B) (s : sides b = true) (hQ : 0 ≤ B.Q) :
        ∀ (f : ℕ) (d Dc : ℤ), ruleOut b d Dc f = true → ∀ {q D r : ℝ},
        q ∈ Icc B.q₀ B.Q → D ∈ Icc (val d) (val Dc) → 0 ≤ D →
        r ≤ B.riskCap+D*(2*B.right-D)/25 →
        passes B D r ∨ ∃ e : Fin 9 → ℝ, (∀ i, Sample B q D (point i) (e i)) ∧ r < stake e := by
    intro f
    induction f with
    | zero => intro d Dc h q D r hq hD h0 hr; exact cell_sound hb s hQ h hq hD h0 hr
    | succ f ih =>
        intro d Dc h q D r hq hD h0 hr
        simp only [ruleOut, Bool.or_eq_true, Bool.and_eq_true] at h
        rcases h with h|⟨h1, h2⟩
        · exact cell_sound hb s hQ h hq hD h0 hr
        · rcases le_total D (val ((d+Dc)/2)) with m|m
          · exact ih _ _ h1 hq ⟨hD.1, m⟩ h0 hr
          · exact ih _ _ h2 hq ⟨m, hD.2⟩ h0 hr

/-! ### Tiles and the quadtree cover -/

section Tiles

open Iv

variable (b : Box)

def startI : Iv := add (c 12 1000) (mul (c 875 1000) b.q0)
def stopI : Iv := add (vI b) (max (mul (c 6 1) b.Q)
    (max (div ⟨0, boundHi b⟩ (sqrt (c 105 100))) (mul (c 5 1) (vI b))))

def tileOk (fuel : ℕ) : Bool :=
    basicOk b && (vacuous b || (costOk b && trigOk b &&
        (decide ((stopI b).hi < (startI b).lo) || ruleOut b (startI b).lo (stopI b).hi fuel)))

end Tiles

/-- What a cover tile must satisfy. -/
def Good (B : Tile) : Prop := B.Check ∧ Displacements B ∧ Triggers B

theorem tile_sound {b : Box} {B : Tile} (hb : b.Holds B) {fuel : ℕ} (h : tileOk b fuel = true)
        (face : 0 ≤ B.q₀) (low : 0.005 ≤ B.L) (hQ : 0 ≤ B.Q) : Good B := by
    simp only [tileOk, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h
    obtain ⟨hbasic, rest⟩ := h
    have s := basic_sides hbasic
    rcases rest with v | ⟨⟨hc, ht⟩, hd⟩
    · have nl := not_left_le hb hbasic v
      exact ⟨check_sound hb hbasic face low (fun lr => absurd lr nl), fun lr => absurd lr nl,
          triggers_sound hb hbasic (fun lr => absurd lr nl)⟩
    refine ⟨check_sound hb hbasic face low (fun _ => hc), ?_,
        triggers_sound hb hbasic (fun _ => ht)⟩
    intro lr q hq D hD r hr0 hr
    have st := (Iv.mem_add (cm 12 1000 (x := 0.012)) (Iv.mem_mul (cm 875 1000 (x := 0.875)) hb.q0)).1
    have bm : (⟨0, boundHi b⟩ : Iv).Mem B.bound :=
        ⟨by simpa [val] using bound_nonneg, bound_le hb s⟩
    have sp : (stopI b).Mem (stop B) :=
        Iv.mem_add (vI_mem hb) (Iv.mem_max (Iv.mem_mul (cm 6 1) hb.Q) (Iv.mem_max
            (Iv.mem_div bm (Iv.mem_sqrt (cm 105 100 (x := 1.05))) (by decide))
            (Iv.mem_mul (cm 5 1) (vI_mem hb))))
    have h0 : 0 ≤ D := by linarith [hD.1]
    rcases hd with e | ro
    · exfalso
      have := val_lt e
      unfold startI at this
      linarith [hD.1, hD.2, st, sp.2]
    · exact ruleOut_sound hb s hQ _ _ _ ro hq ⟨st.trans hD.1, hD.2.trans sp.2⟩ h0 hr

inductive QT where
    | leaf
    | none
    | node (a b c d : QT)

def checkTree : QT → ℕ → ℕ → ℕ → Bool
    | .leaf, i, j, k => tileOk (box i j k) (min 14 (5 + k/2))
    | .none, i, j, k => decide ((box i j k).H.hi < (box i j k).L.lo)
    | .node a b c d, i, j, k =>
        checkTree a (2*i) (2*j) (k+1) && checkTree b (2*i) (2*j+1) (k+1) &&
        checkTree c (2*i+1) (2*j) (k+1) && checkTree d (2*i+1) (2*j+1) (k+1)

def leaves : QT → ℕ → ℕ → ℕ → List (ℕ × ℕ × ℕ)
    | .leaf, i, j, k => [(i, j, k)]
    | .none, _, _, _ => []
    | .node a b c d, i, j, k =>
        leaves a (2*i) (2*j) (k+1) ++ leaves b (2*i) (2*j+1) (k+1) ++
        leaves c (2*i+1) (2*j) (k+1) ++ leaves d (2*i+1) (2*j+1) (k+1)

theorem qv_half (i k : ℕ) : qv (2*i) (k+1) = qv i k ∧ qv (2*i+2) (k+1) = qv (i+1) k := by
    unfold qv; push_cast; constructor <;> (rw [pow_succ]; field_simp)

theorem tv_half (j k : ℕ) : tv (2*j) (k+1) = tv j k ∧ tv (2*j+2) (k+1) = tv (j+1) k := by
    unfold tv; push_cast; constructor <;> (rw [pow_succ]; field_simp)

theorem cover (T : QT) : ∀ i j k, checkTree T i j k = true → ∀ q t, Domain q t →
        q ∈ Icc (qv i k) (qv (i+1) k) → t ∈ Icc (tv j k) (tv (j+1) k) →
        ∃ x ∈ leaves T i j k, (mk x.1 x.2.1 x.2.2).Contains q t ∧ Good (mk x.1 x.2.1 x.2.2) := by
    induction T with
    | leaf =>
        intro i j k h q t hD hq ht
        have q0 : 0 ≤ qv i k := by unfold qv; positivity
        have lt : max (tv j k) (max 0.005 (3.96 * qv i k)) ≤ t :=
            max_le ht.1 (max_le (le_trans (le_max_left _ _) hD.2.1)
                (le_trans (by nlinarith [hq.1]) (le_trans (le_max_right _ _) hD.2.1)))
        have tl : t ≤ min (tv (j+1) k) (0.12 + 7.95 * qv (i+1) k) :=
            le_min ht.2 (by linarith [hD.2.2.1, hq.2])
        refine ⟨(i, j, k), List.mem_singleton_self _, ⟨hq, lt, tl⟩, ?_⟩
        exact tile_sound (box_holds i j k) h q0 (le_trans (le_max_left _ _) (le_max_right _ _))
            (by unfold mk qv; positivity)
    | none =>
        intro i j k h q t hD hq ht
        exfalso
        simp only [checkTree, decide_eq_true_eq] at h
        have hb := box_holds i j k
        have lt : (mk i j k).L ≤ t :=
            max_le ht.1 (max_le (le_trans (le_max_left _ _) hD.2.1)
                (le_trans (by nlinarith [hq.1]) (le_trans (le_max_right _ _) hD.2.1)))
        have tl : t ≤ (mk i j k).H := le_min ht.2 (by linarith [hD.2.2.1, hq.2])
        linarith [hb.H.2, hb.L.1, val_lt h]
    | node a b c d ha hb hc hd =>
        intro i j k h q t hD hq ht
        simp only [checkTree, Bool.and_eq_true] at h
        obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
        obtain ⟨q1, q2⟩ := qv_half i k
        obtain ⟨t1, t2⟩ := tv_half j k
        have qm := qv (2*i+1) (k+1)
        simp only [leaves, List.mem_append]
        rcases le_total q (qv (2*i+1) (k+1)) with x|x <;>
        rcases le_total t (tv (2*j+1) (k+1)) with y|y
        · obtain ⟨p, m, r⟩ := ha _ _ _ h1 q t hD ⟨q1 ▸ hq.1, x⟩ ⟨t1 ▸ ht.1, y⟩
          exact ⟨p, Or.inl (Or.inl (Or.inl m)), r⟩
        · obtain ⟨p, m, r⟩ := hb _ _ _ h2 q t hD ⟨q1 ▸ hq.1, x⟩
              ⟨y, by rw [show 2*j+1+1 = 2*j+2 by ring, t2]; exact ht.2⟩
          exact ⟨p, Or.inl (Or.inl (Or.inr m)), r⟩
        · obtain ⟨p, m, r⟩ := hc _ _ _ h3 q t hD
              ⟨x, by rw [show 2*i+1+1 = 2*i+2 by ring, q2]; exact hq.2⟩ ⟨t1 ▸ ht.1, y⟩
          exact ⟨p, Or.inl (Or.inr m), r⟩
        · obtain ⟨p, m, r⟩ := hd _ _ _ h4 q t hD
              ⟨x, by rw [show 2*i+1+1 = 2*i+2 by ring, q2]; exact hq.2⟩
              ⟨y, by rw [show 2*j+1+1 = 2*j+2 by ring, t2]; exact ht.2⟩
          exact ⟨p, Or.inr m, r⟩


end

/-! ### Strict-forced fast evaluator equivalent to `checkTree` -/

section FastEval

open Iv

structure TileCache where
    Qhi : ℤ
    vHi : ℤ
    vHalfHi : ℤ
    rcHi : ℤ
    rh : ℤ
    m0 : Iv
    q : Iv
    q2 : Iv
    c42Lo : ℤ
    c1_25 : Iv
    c13 : Iv
    c2 : Iv
    eN2_0 : Iv
    eN2_1 : Iv
    eN2_2 : Iv
    eN2_z : Iv

def expN2C (tc : TileCache) (i : Fin 9) : Iv :=
    match i.val with
    | 0 => tc.eN2_0
    | 1 => tc.eN2_1
    | 2 => tc.eN2_2
    | _ => tc.eN2_z

def termFast (tc : TileCache) (d Dc : ℤ) (i : Fin 9) : ℤ :=
    bindIv (mul tc.q (zI i)) fun qz =>
    bindZ (sub ⟨d, Dc⟩ qz).lo fun pLo =>
    if ¬ (tc.vHalfHi ≤ pLo) then mulDn (wZ i) (mulDn 0 0)
    else
    bindZ (sub tc.c1_25 (div (add ⟨d, Dc⟩ (mul tc.q (nI i))) tc.c13)).lo fun lv =>
    if ¬ (0 < lv) then mulDn (wZ i) (mulDn 0 0)
    else
    bindIv (mul tc.c13 ⟨lv, lv⟩) fun l13 =>
    if ¬ (0 < l13.lo) then mulDn (wZ i) (mulDn 0 0)
    else
    bindZ (sub tc.m0 (mul ⟨d, Dc⟩ (sub (div ⟨d, Dc⟩ tc.c2) qz))).lo fun mgLo =>
    bindZ (if 0 < mgLo then Min.min (divDn mgLo tc.q2.hi) (40 * one) else divDn mgLo tc.q2.lo) fun ev =>
    if ¬ (if 0 ≤ ev then mulUp ev tc.q2.hi ≤ mgLo else mulUp ev tc.q2.lo ≤ mgLo) then
        mulDn (wZ i) (mulDn 0 0)
    else
    bindIv (div tc.q2 l13) fun sh =>
    bindIv (mul tc.q (npI i)) fun qnp =>
    bindIv (expN2C tc i) fun eN2 =>
    bindZ (expDnN ev) fun eDn =>
    bindZ ((mulDn (d - sh.hi) eDn - mulUp qnp.hi eN2.hi) * one / (eN2.hi + eDn) - 4) fun dv =>
    if ¬ (0 < dv) then mulDn (wZ i) (mulDn 0 0)
    else
    bindZ (expUpN ev) fun eUp =>
    if (mul (add qnp ⟨dv, dv⟩) eN2).hi ≤ (mul (sub (sub ⟨d, Dc⟩ sh) ⟨dv, dv⟩) ⟨eDn, eUp⟩).lo then
        mulDn (wZ i) (mulDn dv dv)
    else mulDn (wZ i) (mulDn 0 0)

def cellOkFast (tc : TileCache) (d Dc : ℤ) : Bool :=
    bindZ (Max.max d (Min.min tc.rh Dc)) fun m =>
    bindZ (tc.rcHi + -((-(mulUp m (2 * tc.rh - m))) / 25)) fun deb =>
    bindZ (d - tc.vHi) fun dv =>
    let pass := decide (6 * tc.Qhi < dv) && decide (5 * tc.vHi < dv) &&
        decide (deb < mulDn tc.c42Lo (mulDn dv dv))
    if pass then true
    else
        bindZ (termFast tc d Dc 0) fun t0 =>
        bindZ (termFast tc d Dc 1) fun t1 =>
        bindZ (termFast tc d Dc 2) fun t2 =>
        bindZ (termFast tc d Dc 3) fun t3 =>
        bindZ (termFast tc d Dc 4) fun t4 =>
        bindZ (termFast tc d Dc 5) fun t5 =>
        bindZ (termFast tc d Dc 6) fun t6 =>
        bindZ (termFast tc d Dc 7) fun t7 =>
        bindZ (termFast tc d Dc 8) fun t8 =>
        decide (deb < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8)

def ruleOutFast (tc : TileCache) (d Dc : ℤ) : ℕ → Bool
    | 0 => cellOkFast tc d Dc
    | f + 1 =>
        if cellOkFast tc d Dc then true
        else bindZ ((d + Dc) / 2) fun m => ruleOutFast tc d m f && ruleOutFast tc m Dc f

def tileOkFast (e0 e1 e2 ez : Iv) (b : Box) (fuel : ℕ) : Bool :=
    bindIv b.q0 fun q0 => bindIv b.Q fun Q => bindIv b.L fun L => bindIv b.H fun H =>
    let c1 := c 1 1
    let c2 := c 2 1
    let c25 := c 25 1
    bindIv (add c1 L) fun oneL =>
    bindIv (sq oneL) fun oneL2 =>
    bindIv (sq Q) fun Q2 =>
    bindIv (mul c25 Q2) fun n25Q2 =>
    bindIv (add (c 6 100) (mul (c 375 100) Q)) fun h =>
    bindIv (mul Q (add (div h (c 10 1)) (mul (c 4 100) Q))) fun rc =>
    bindIv (div H (c 13 1)) fun v =>
    bindIv (div n25Q2 oneL) fun e =>
    bindIv (sub (div (mul L (add c2 L)) (c 50 1)) (mul (c 3 1000) Q2)) fun m0 =>
    bindIv (mul (add c1 H) (add c1 (div n25Q2 oneL2))) fun arg =>
    bindIv (add (div (mul H (add c2 H)) (c 50 1)) (mul Q2 (log arg))) fun m1 =>
    bindIv (mul (c 33 10) Q) fun q33 =>
    bindIv (sqrt (add (sq q33) (mul c2 m1))) fun cut =>
    bindIv (add cut q33) fun tr =>
    bindIv (sq tr) fun tr2 =>
    bindIv (add (sq e) (mul c25 (add (mul (c 89 100000) tr2)
        (mul (c 49 100000) (sq (add tr (sqrt (mul c2 rc)))))))) fun deb =>
    bindIv (sub (sub tr v) (mul c2 e)) fun gap =>
    bindIv (mul c2 gap) fun gap2 =>
    bindIv (mul c2 tr) fun tr_2 =>
    if ¬ (0 < oneL.lo ∧ 0 < oneL2.lo ∧ 0 < arg.lo ∧ 0 < gap2.lo ∧ 0 < tr_2.lo) then false
    else
    bindIv (add (div (add tr v) c2) (div deb gap2)) fun lim =>
    if ¬ (0 < m0.lo ∧ cut.hi < (c 2 10).lo ∧ v.hi + 2 * e.hi < tr.lo ∧
        lim.hi < (add (c 6 100) (mul (c 42 10) q0)).lo) then false
    else
    bindIv (sub L h) fun lft =>
    bindIv (min lim (sub H (mul (c 29 10) q0))) fun rgt =>
    if rgt.hi < lft.lo then true
    else
    bindIv (max (c 0 1) (div (sub tr2 (mul c25 rc)) tr_2)) fun spl =>
    bindIv (sqrt (add (sq (max (c 0 1) (max (neg lft) (min spl rgt)))) (mul c25 rc))) fun ear =>
    bindIv (add e (sqrt (add (sq (sub (sub tr spl) e)) deb))) fun lat =>
    bindZ (if rgt.hi < spl.lo then ear.hi else Max.max ear.hi lat.hi) fun bHi =>
    if ¬ (rgt.hi + e.hi < tr.lo ∧ bHi < (add (mul (c 6 100) oneL) (mul (c 375 100) q0)).lo) then false
    else
    let fire (k : Iv) := add (mul k q0) (sqrt (add (mul (sq k) (sq q0)) (mul c2 m0)))
    if ¬ ((min (add rgt (mul (c 315 100) Q)) (add v (mul (c 75 10) Q))).hi < (fire (c 244 100)).lo ∧
        (add rgt (mul (c 315 100) Q)).hi < (fire (c 26 10)).lo) then false
    else
    bindZ (add (c 12 1000) (mul (c 875 1000) q0)).lo fun stLo =>
    bindZ (add v (max (mul (c 6 1) Q)
        (max (div ⟨0, bHi⟩ (sqrt (c 105 100))) (mul (c 5 1) v)))).hi fun spHi =>
    if spHi < stLo then true
    else
    bindIv ⟨q0.lo, Q.hi⟩ fun qi =>
    bindIv (sq qi) fun q2 =>
    bindZ (div v c2).hi fun vhh =>
    let tc : TileCache := ⟨Q.hi, v.hi, vhh, rc.hi, rgt.hi, m0, qi, q2,
        (c 42 1000).lo, c 1 25, c 13 1, c2, e0, e1, e2, ez⟩
    ruleOutFast tc stLo spHi fuel

def checkTreeFastAux (e0 e1 e2 ez : Iv) : QT → ℕ → ℕ → ℕ → Bool
    | .leaf, i, j, k => tileOkFast e0 e1 e2 ez (box i j k) (Min.min 14 (5 + k / 2))
    | .none, i, j, k =>
        bindIv (box i j k).H fun H => bindIv (box i j k).L fun L => decide (H.hi < L.lo)
    | .node a b c d, i, j, k =>
        checkTreeFastAux e0 e1 e2 ez a (2 * i) (2 * j) (k + 1) &&
        checkTreeFastAux e0 e1 e2 ez b (2 * i) (2 * j + 1) (k + 1) &&
        checkTreeFastAux e0 e1 e2 ez c (2 * i + 1) (2 * j) (k + 1) &&
        checkTreeFastAux e0 e1 e2 ez d (2 * i + 1) (2 * j + 1) (k + 1)

def checkTreeFast (T : QT) (i j k : ℕ) : Bool :=
    bindIv (Iv.exp (n2I 0)) fun e0 =>
    bindIv (Iv.exp (n2I 1)) fun e1 =>
    bindIv (Iv.exp (n2I 2)) fun e2 =>
    bindIv (Iv.exp (n2I 3)) fun ez =>
    checkTreeFastAux e0 e1 e2 ez T i j k

private theorem expN2C_eq (tc : TileCache) (h0 : tc.eN2_0 = Iv.exp (n2I 0))
    (h1 : tc.eN2_1 = Iv.exp (n2I 1)) (h2 : tc.eN2_2 = Iv.exp (n2I 2)) (hz : tc.eN2_z = Iv.exp (n2I 3))
    (i : Fin 9) : expN2C tc i = Iv.exp (n2I i) := by
    fin_cases i <;> simp [expN2C, h0, h1, h2, hz, n2I, b4]

private theorem termFast_eq (b : Box) (d Dc : ℤ) (i : Fin 9) :
    let tc : TileCache := ⟨b.Q.hi, (vI b).hi, (div (vI b) (c 2 1)).hi, (rcI b).hi, (rightI b).hi,
        m0I b, qI b, sq (qI b), (c 42 1000).lo, c 1 25, c 13 1, c 2 1,
        Iv.exp (n2I 0), Iv.exp (n2I 1), Iv.exp (n2I 2), Iv.exp (n2I 3)⟩
    termFast tc d Dc i = term b d Dc i := by
    intro tc
    have he := expN2C_eq tc rfl rfl rfl rfl i
    unfold termFast
    simp only [bindIv_eq, bindZ_eq, he, tc]
    change (if ¬ ((div (vI b) (c 2 1)).hi ≤ (sub (DI d Dc) (mul (qI b) (zI i))).lo) then mulDn (wZ i) (mulDn 0 0)
      else if ¬ (0 < lZ b d Dc i) then mulDn (wZ i) (mulDn 0 0)
      else if ¬ (0 < (mul (c 13 1) ⟨lZ b d Dc i, lZ b d Dc i⟩).lo) then mulDn (wZ i) (mulDn 0 0)
      else if ¬ (if 0 ≤ EZ b d Dc i then mulUp (EZ b d Dc i) (sq (qI b)).hi ≤ (marginI b d Dc i).lo
        else mulUp (EZ b d Dc i) (sq (qI b)).lo ≤ (marginI b d Dc i).lo) then mulDn (wZ i) (mulDn 0 0)
      else if ¬ (0 < dval b d Dc i) then mulDn (wZ i) (mulDn 0 0)
      else if (lhsI b i (dval b d Dc i)).hi ≤ (rhsI b d Dc i (dval b d Dc i)).lo then
        mulDn (wZ i) (mulDn (dval b d Dc i) (dval b d Dc i))
      else mulDn (wZ i) (mulDn 0 0)) = term b d Dc i
    unfold term dZ pointOk priorOk expOk
    split_ifs <;> simp_all [Bool.and_eq_true, decide_eq_true_eq] <;> omega

private theorem cellOkFast_eq (b : Box) (d Dc : ℤ) :
    let tc : TileCache := ⟨b.Q.hi, (vI b).hi, (div (vI b) (c 2 1)).hi, (rcI b).hi, (rightI b).hi,
        m0I b, qI b, sq (qI b), (c 42 1000).lo, c 1 25, c 13 1, c 2 1,
        Iv.exp (n2I 0), Iv.exp (n2I 1), Iv.exp (n2I 2), Iv.exp (n2I 3)⟩
    cellOkFast tc d Dc = cellOk b d Dc := by
    intro tc
    unfold cellOkFast cellOk passOk debitHi mid rh stakeLo
    simp only [bindZ_eq, tc]
    simp only [termFast_eq]
    cases (decide (6 * b.Q.hi < d - (vI b).hi) && decide (5 * (vI b).hi < d - (vI b).hi) &&
        decide ((rcI b).hi + -(-mulUp (Max.max d (Min.min (rightI b).hi Dc))
            (2 * (rightI b).hi - Max.max d (Min.min (rightI b).hi Dc)) / 25) <
          mulDn (c 42 1000).lo (mulDn (d - (vI b).hi) (d - (vI b).hi)))) <;> rfl

private theorem ruleOutFast_eq (b : Box) (d Dc : ℤ) (f : ℕ) :
    let tc : TileCache := ⟨b.Q.hi, (vI b).hi, (div (vI b) (c 2 1)).hi, (rcI b).hi, (rightI b).hi,
        m0I b, qI b, sq (qI b), (c 42 1000).lo, c 1 25, c 13 1, c 2 1,
        Iv.exp (n2I 0), Iv.exp (n2I 1), Iv.exp (n2I 2), Iv.exp (n2I 3)⟩
    ruleOutFast tc d Dc f = ruleOut b d Dc f := by
    intro tc
    induction f generalizing d Dc with
    | zero => exact cellOkFast_eq b d Dc
    | succ f ih =>
        unfold ruleOutFast ruleOut
        rw [cellOkFast_eq b d Dc]
        simp only [bindZ_eq, ih]
        cases cellOk b d Dc <;> rfl

private theorem tileOkFast_eq (b : Box) (fuel : ℕ) :
    tileOkFast (Iv.exp (n2I 0)) (Iv.exp (n2I 1)) (Iv.exp (n2I 2)) (Iv.exp (n2I 3)) b fuel = tileOk b fuel := by
    unfold tileOkFast
    simp only [bindIv_eq, bindZ_eq]
    change (if ¬ (0 < (add (c 1 1) b.L).lo ∧ 0 < (sq (add (c 1 1) b.L)).lo ∧
        0 < (argI b).lo ∧ 0 < (mul (c 2 1) (gapI b)).lo ∧ 0 < (mul (c 2 1) (trialI b)).lo) then false
      else if ¬ (0 < (m0I b).lo ∧ (cutI b).hi < (c 2 10).lo ∧
        (vI b).hi + 2 * (eI b).hi < (trialI b).lo ∧
        (limitI b).hi < (add (c 6 100) (mul (c 42 10) b.q0)).lo) then false
      else if (rightI b).hi < (leftI b).lo then true
      else if ¬ ((rightI b).hi + (eI b).hi < (trialI b).lo ∧
        boundHi b < (add (mul (c 6 100) (add (c 1 1) b.L)) (mul (c 375 100) b.q0)).lo) then false
      else if ¬ ((min (add (rightI b) (mul (c 315 100) b.Q)) (add (vI b) (mul (c 75 10) b.Q))).hi <
          (fireI b (c 244 100)).lo ∧
        (add (rightI b) (mul (c 315 100) b.Q)).hi < (fireI b (c 26 10)).lo) then false
      else if (stopI b).hi < (startI b).lo then true
      else ruleOutFast ⟨b.Q.hi, (vI b).hi, (div (vI b) (c 2 1)).hi, (rcI b).hi, (rightI b).hi,
        m0I b, qI b, sq (qI b), (c 42 1000).lo, c 1 25, c 13 1, c 2 1,
        Iv.exp (n2I 0), Iv.exp (n2I 1), Iv.exp (n2I 2), Iv.exp (n2I 3)⟩
        (startI b).lo (stopI b).hi fuel) = tileOk b fuel
    rw [ruleOutFast_eq]
    unfold tileOk basicOk sides vacuous costOk trigOk
    split_ifs <;> simp_all [not_lt, decide_eq_false]

theorem checkTreeFast_eq (T : QT) (i j k : ℕ) :
    checkTreeFast T i j k = checkTree T i j k := by
    unfold checkTreeFast
    simp only [bindIv_eq]
    induction T generalizing i j k with
    | leaf => exact tileOkFast_eq (box i j k) (Min.min 14 (5 + k / 2))
    | none => simp only [checkTreeFastAux, checkTree, bindIv_eq]
    | node a b c d ha hb hc hd =>
        simp only [checkTreeFastAux, checkTree, ha, hb, hc, hd]

end FastEval

/-! ### The certificate -/

set_option maxRecDepth 100000

def t00 : QT := (.node (.node (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf)) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf))
theorem t00_ok : checkTree t00 0 0 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t01 : QT := (.node (.node .leaf (.node .leaf .leaf .leaf .leaf) .leaf .leaf) (.node (.node (.node .none .none .leaf .none) .none .leaf .none) .none (.node .leaf .leaf .leaf .leaf) .none) .leaf (.node .leaf (.node .leaf .none .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf)))
theorem t01_ok : checkTree t01 0 1 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t02 : QT := (.node (.node .none .leaf .none .leaf) (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf))
theorem t02_ok : checkTree t02 1 0 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t03 : QT := (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf))
theorem t03_ok : checkTree t03 1 1 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t0 : QT := .node t00 t01 t02 t03
def t10 : QT := (.node .none .none (.node .none .none (.node .none .none .leaf .none) .none) .none)
theorem t10_ok : checkTree t10 0 2 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t11 : QT := .none
theorem t11_ok : checkTree t11 0 3 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t12 : QT := (.node (.node (.node .leaf .leaf .leaf .leaf) .none .leaf (.node .leaf .none .leaf .none)) .none (.node .leaf (.node .leaf .leaf .leaf .leaf) .leaf .leaf) (.node (.node .none .none .leaf .none) .none (.node .leaf .none .leaf .leaf) .none))
theorem t12_ok : checkTree t12 1 2 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t13 : QT := .none
theorem t13_ok : checkTree t13 1 3 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t1 : QT := .node t10 t11 t12 t13
def t20 : QT := (.node .none (.node .leaf .leaf .leaf .leaf) .none (.node .none .leaf .none .leaf))
theorem t20_ok : checkTree t20 2 0 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t21 : QT := (.node (.node .leaf (.node .leaf .leaf .leaf .leaf) .leaf .leaf) (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) .leaf) (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf)) (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf)))
theorem t21_ok : checkTree t21 2 1 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t22 : QT := (.node .none .leaf .none .none)
theorem t22_ok : checkTree t22 3 0 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t23a : QT := (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf))
def t23b : QT := (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf))
def t23c : QT := (.node .leaf (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf))
def t23d : QT := (.node (.node .leaf .leaf .leaf (.node .leaf .leaf .leaf .leaf)) (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf)) (.node .leaf (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf)) (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf (.node .leaf .leaf .leaf .leaf))))
theorem t23a_ok : checkTree t23a 6 2 3 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t23b_ok : checkTree t23b 6 3 3 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t23c_ok : checkTree t23c 7 2 3 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t23d_ok : checkTree t23d 7 3 3 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t23 : QT := .node t23a t23b t23c t23d
theorem t23_ok : checkTree t23 3 1 2 = true := by
    simp only [t23, checkTree, Nat.reduceMul, Nat.reduceAdd,
        t23a_ok, t23b_ok, t23c_ok, t23d_ok, Bool.and_self]
def t2 : QT := .node t20 t21 t22 t23
def t30 : QT := (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) .leaf) (.node .leaf .leaf .leaf .leaf))
theorem t30_ok : checkTree t30 2 2 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t31 : QT := (.node .none .none (.node .leaf .none .leaf .leaf) .none)
theorem t31_ok : checkTree t31 2 3 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t32a : QT := (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf)) (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) .leaf))
def t32b : QT := (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) .leaf)
def t32c0 : QT := (.node .leaf (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf))
def t32c1 : QT := (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) .leaf))
def t32c2 : QT := (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf)) (.node .leaf .leaf .leaf .leaf))
def t32c3 : QT := (.node (.node .leaf .leaf .leaf .leaf) (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf)) (.node .leaf (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf)) (.node .leaf (.node .leaf (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf)) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf)))
def t32c : QT := .node t32c0 t32c1 t32c2 t32c3
def t32d0 : QT := (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) .leaf)
def t32d1 : QT := (.node .leaf .leaf .leaf .leaf)
def t32d2 : QT := (.node (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) .leaf) (.node .leaf .leaf .leaf .leaf) (.node (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) .leaf) (.node .leaf .leaf .leaf .leaf) (.node (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) .leaf)) (.node .leaf .leaf (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf))) (.node (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf)))
def t32d3 : QT := (.node (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf))
def t32d : QT := .node t32d0 t32d1 t32d2 t32d3
theorem t32a_ok : checkTree t32a 6 4 3 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t32b_ok : checkTree t32b 6 5 3 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t32c0_ok : checkTree t32c0 14 8 4 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t32c1_ok : checkTree t32c1 14 9 4 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t32c2_ok : checkTree t32c2 15 8 4 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t32c3_ok : checkTree t32c3 15 9 4 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t32d0_ok : checkTree t32d0 14 10 4 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t32d1_ok : checkTree t32d1 14 11 4 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t32d2_ok : checkTree t32d2 15 10 4 = true := by rw [← checkTreeFast_eq]; decide +kernel
theorem t32d3_ok : checkTree t32d3 15 11 4 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t32 : QT := .node t32a t32b t32c t32d
theorem t32_ok : checkTree t32 3 2 2 = true := by
    simp only [t32, t32c, t32d, checkTree, Nat.reduceMul, Nat.reduceAdd, t32a_ok, t32b_ok,
        t32c0_ok, t32c1_ok, t32c2_ok, t32c3_ok,
        t32d0_ok, t32d1_ok, t32d2_ok, t32d3_ok, Bool.and_self]
def t33 : QT := (.node (.node .leaf .leaf .leaf .leaf) (.node .none .none .leaf .none) (.node (.node .leaf .leaf .leaf .leaf) .leaf (.node .leaf .leaf .leaf .leaf) (.node .leaf .leaf .leaf .leaf)) (.node .leaf .none (.node .leaf .leaf .leaf .leaf) (.node .leaf .none .leaf .leaf)))
theorem t33_ok : checkTree t33 3 3 2 = true := by rw [← checkTreeFast_eq]; decide +kernel
def t3 : QT := .node t30 t31 t32 t33
def tree : QT := .node t0 t1 t2 t3

theorem tree_ok : checkTree tree 0 0 0 = true := by
    have e : ∀ (a b c d : QT) (i j k : ℕ), checkTree (.node a b c d) i j k =
            (checkTree a (2*i) (2*j) (k+1) && checkTree b (2*i) (2*j+1) (k+1) &&
            checkTree c (2*i+1) (2*j) (k+1) && checkTree d (2*i+1) (2*j+1) (k+1)) :=
        fun _ _ _ _ _ _ _ => rfl
    simp only [tree, t0, t1, t2, t3, e, Nat.reduceMul, Nat.reduceAdd, Bool.and_eq_true,
        t00_ok, t01_ok, t02_ok, t03_ok, t10_ok, t11_ok, t12_ok, t13_ok,
        t20_ok, t21_ok, t22_ok, t23_ok, t30_ok, t31_ok, t32_ok, t33_ok, and_self]

theorem leaves_length : (leaves tree 0 0 0).length ≤ 532 := by decide +kernel

/-- `CalibrationCells.tail.induction.rectangles`: 494 reciprocal tiles cover the
closed rank domain, each with its checks, displacement witnesses and triggers. -/
theorem rectangles : Coverage := by
    let x (n : ℕ) := (leaves tree 0 0 0).getD n (0, 0, 0)
    refine ⟨fun n => mk (x n).1 (x n).2.1 (x n).2.2, ?_⟩
    intro q t hD
    have hq : q ∈ Icc (qv 0 0) (qv (0+1) 0) := by
        unfold qv; norm_num; exact hD.1
    have ht : t ∈ Icc (tv 0 0) (tv (0+1) 0) := by
        unfold tv; norm_num
        exact ⟨by linarith [le_max_left (0.005:ℝ) (3.96*q), hD.2.1], hD.2.2.2⟩
    obtain ⟨y, hy, hc, hg⟩ := cover tree 0 0 0 tree_ok q t hD hq ht
    obtain ⟨n, hn, e⟩ := List.getElem_of_mem hy
    refine ⟨⟨n, lt_of_lt_of_le hn leaves_length⟩, ?_⟩
    have g : x n = y := by
        simp only [x]
        rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hn, Option.getD_some, e]
    simp only [g]
    exact ⟨hc, hg.1, hg.2.1, hg.2.2⟩

end Witsenhausen.Anchor.Discharge.Rectangles
