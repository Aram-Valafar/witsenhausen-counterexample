import Discharge.CoreStepsCert

open MeasureTheory Set
namespace Witsenhausen.Anchor.Discharge.CoreStepsCert
open Parameters Reference CentralNorm Panel CoreShrinkWitness

noncomputable section
set_option maxHeartbeats 1200000
set_option exponentiation.threshold 512
set_option maxRecDepth 2200

namespace Envelope
namespace Numeric

/-! Directed arithmetic for the observation estimates. All entries are
nonnegative fixed-point numbers. Upper and lower products are distinct
because the likelihood occurs in both numerators and denominators. -/
structure Bound where
    n : ℕ
    deriving DecidableEq

namespace Bound

def scale : ℕ := 2^512

def val (a : Bound) := (a.n : ℝ) / scale

instance (n : ℕ) : OfNat Bound n := ⟨⟨n*scale⟩⟩
instance : Add Bound := ⟨fun a b => ⟨a.n + b.n⟩⟩
instance : Sub Bound := ⟨fun a b => ⟨a.n - b.n⟩⟩
instance : Mul Bound := ⟨fun a b => ⟨(a.n*b.n + (scale-1)) >>> 512⟩⟩
instance : LE Bound := ⟨fun a b => a.n ≤ b.n⟩
instance (a b : Bound) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.n ≤ b.n))
instance : Max Bound := ⟨fun a b => ⟨max a.n b.n⟩⟩
instance : Min Bound := ⟨fun a b => ⟨min a.n b.n⟩⟩

def down (a b : Bound) : Bound := ⟨(a.n*b.n) >>> 512⟩
def times (m : ℕ) (a : Bound) : Bound := ⟨m*a.n⟩
def div (a b : Bound) : Bound := ⟨(a.n * scale + (b.n - 1)) / b.n⟩
def per (a : Bound) (b : ℕ) : Bound := ⟨(a.n + (b-1)) / b⟩
def ofRatio (x n : ℕ) : Bound := ⟨(x*scale + (n-1)) / n⟩
def lowRatio (x n : ℕ) : Bound := ⟨x*scale/n⟩

theorem scale_pos : 0 < scale := by unfold scale; positivity
theorem scale_real : (0:ℝ) < scale := by exact_mod_cast scale_pos

theorem nonneg (a : Bound) : 0 ≤ a.val := div_nonneg (Nat.cast_nonneg _) scale_real.le

theorem pos {a : Bound} (ha : 0 < a.n) : 0 < a.val :=
    div_pos (by exact_mod_cast ha) scale_real

theorem mono {a b : Bound} (h : a ≤ b) : a.val ≤ b.val :=
    div_le_div_of_nonneg_right (Nat.cast_le.mpr h) scale_real.le

@[simp] theorem val_zero : (0 : Bound).val = 0 := by change ((↑(0*scale : ℕ):ℝ)/scale) = _; simp
@[simp] theorem val_one : (1 : Bound).val = 1 := by
    change ((↑(1*scale : ℕ):ℝ)/scale) = _
    simp [scale_real.ne']

@[simp] theorem val_add (a b : Bound) : (a+b).val = a.val+b.val := by
    simp [val,show (a+b).n = a.n+b.n from rfl,add_div]

@[simp] theorem val_times (m : ℕ) (a : Bound) : (times m a).val = m*a.val := by
    simp [times,val,mul_div_assoc]

@[simp] theorem val_max (a b : Bound) : (max a b).val = max a.val b.val := by
    rcases le_total a.n b.n with h|h
    · rw [max_eq_right (mono (a:=a) (b:=b) h)]
      simp [val,show (max a b).n = b.n from max_eq_right h]
    rw [max_eq_left (mono (a:=b) (b:=a) h)]
    simp [val,show (max a b).n = a.n from max_eq_left h]

@[simp] theorem val_min (a b : Bound) : (min a b).val = min a.val b.val := by
    rcases le_total a.n b.n with h|h
    · rw [min_eq_left (mono (a:=a) (b:=b) h)]
      simp [val,show (min a b).n = a.n from min_eq_left h]
    rw [min_eq_right (mono (a:=b) (b:=a) h)]
    simp [val,show (min a b).n = b.n from min_eq_right h]

@[simp] theorem val_sub (a b : Bound) : (a-b).val = max (a.val-b.val) 0 := by
    rcases le_total a.n b.n with h|h
    · rw [max_eq_right (sub_nonpos.mpr (mono (a:=a) (b:=b) h))]
      simp [val,show (a-b).n = 0 from Nat.sub_eq_zero_of_le h]
    rw [max_eq_left (sub_nonneg.mpr (mono (a:=b) (b:=a) h))]
    simp [val,show (a-b).n = a.n-b.n from rfl, Nat.cast_sub h,sub_div]

private theorem ceil (n m : ℕ) (hm : 0 < m) : n ≤ ((n+(m-1))/m)*m := by
    have h := Nat.mod_lt (n+(m-1)) hm
    have k := Nat.mod_add_div (n+(m-1)) m
    rw [Nat.mul_comm m] at k
    omega

theorem mul_val (a b : Bound) : a.val * b.val ≤ (a*b).val := by
    have h : a.n*b.n ≤ (a*b).n*scale := by
        change _ ≤ ((a.n*b.n+(scale-1)) >>> 512)*scale
        rw [Nat.shiftRight_eq_div_pow]
        exact ceil _ scale scale_pos
    have k : (a.n:ℝ)*b.n ≤ ((a*b).n:ℝ)*scale := by exact_mod_cast h
    unfold val
    rw [div_mul_div_comm,div_le_div_iff₀ (mul_pos scale_real scale_real) scale_real,
        ← mul_assoc]
    exact mul_le_mul_of_nonneg_right k scale_real.le

theorem val_down (a b : Bound) : (down a b).val ≤ a.val * b.val := by
    have h : (down a b).n*scale ≤ a.n*b.n := by
        simp only [down,Nat.shiftRight_eq_div_pow]
        exact Nat.div_mul_le_self _ scale
    have k : ((down a b).n:ℝ)*scale ≤ (a.n:ℝ)*b.n := by exact_mod_cast h
    unfold val
    rw [div_mul_div_comm,div_le_div_iff₀ scale_real (mul_pos scale_real scale_real),
        ← mul_assoc]
    exact mul_le_mul_of_nonneg_right k scale_real.le

theorem div_val (a b : Bound) (hb : 0 < b.n) : a.val / b.val ≤ (a.div b).val := by
    have h : (a.n:ℝ)*scale ≤ ((a.div b).n:ℝ)*b.n := by
        exact_mod_cast (show a.n*scale ≤ (a.div b).n*b.n from ceil _ b.n hb)
    unfold val
    rw [div_div_div_cancel_right₀ scale_real.ne',
        div_le_div_iff₀ (by exact_mod_cast hb) scale_real]
    exact h

theorem per_val (a : Bound) {m : ℕ} (hm : 0 < m) : a.val / m ≤ (a.per m).val := by
    have h : (a.n:ℝ) ≤ ((a.per m).n:ℝ)*m := by
        exact_mod_cast (show a.n ≤ (a.per m).n*m from ceil _ m hm)
    unfold val
    rw [div_le_iff₀ (by exact_mod_cast hm),div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right h scale_real.le

theorem ratio_high (x : ℕ) {n : ℕ} (hn : 0 < n) :
        (x:ℝ) / n ≤ (ofRatio x n).val := by
    rw [val,div_le_div_iff₀ (by exact_mod_cast hn) scale_real]
    exact_mod_cast (show x*scale ≤ (ofRatio x n).n*n from ceil _ n hn)

theorem ratio_low (x : ℕ) {n : ℕ} (hn : 0 < n) :
        (lowRatio x n).val ≤ (x:ℝ) / n := by
    rw [val,div_le_div_iff₀ scale_real (by exact_mod_cast hn)]
    exact_mod_cast (show (lowRatio x n).n*n ≤ x*scale from Nat.div_mul_le_self _ _)

end Bound

/-- A scaled absolute bound. The scale can be the secant length, preserving
arbitrarily small steps without an absolute rounding error. -/
def Fits (x : ℝ) (b : Bound) (t : ℝ := 1) : Prop := |x| ≤ b.val * t

namespace Fits

variable {a b : Bound} {s t x y : ℝ}

theorem plain (h : Fits x a) : |x| ≤ a.val := by simpa [Fits] using h

theorem of_abs (h : |x| ≤ a.val) : Fits x a := by simpa [Fits] using h

theorem add (hx : Fits x a t) (hy : Fits y b t) : Fits (x+y) (a+b) t := by
    unfold Fits
    rw [Bound.val_add,add_mul]
    exact (abs_add_le _ _).trans (add_le_add hx hy)

theorem sub (hx : Fits x a t) (hy : Fits y b t) : Fits (x-y) (a+b) t := by
    unfold Fits
    rw [Bound.val_add,add_mul]
    exact (abs_sub _ _).trans (add_le_add hx hy)

theorem mul (hx : Fits x a) (hy : Fits y b t) (ht : 0 ≤ t) : Fits (x*y) (a*b) t := by
    rw [Fits,abs_mul]
    exact (mul_le_mul hx.plain hy (abs_nonneg _) a.nonneg).trans
        (by rw [← mul_assoc]; exact mul_le_mul_of_nonneg_right (a.mul_val b) ht)

theorem prod (hx : Fits x a) (hy : Fits y b) : Fits (x*y) (a*b) :=
    hx.mul hy zero_le_one

theorem scale (m : ℕ) (hx : Fits x a t) : Fits (m*x) (Bound.times m a) t := by
    rw [Fits,abs_mul, Nat.abs_cast, Bound.val_times,mul_assoc]
    exact mul_le_mul_of_nonneg_left hx (Nat.cast_nonneg _)

theorem per (hx : Fits x a t) {m : ℕ} (hm : 0 < m) (ht : 0 ≤ t) :
        Fits (x/m) (a.per m) t := by
    rw [Fits,abs_div,Nat.abs_cast]
    refine (div_le_div_of_nonneg_right hx (Nat.cast_nonneg _)).trans ?_
    rw [mul_div_right_comm]
    exact mul_le_mul_of_nonneg_right (a.per_val hm) ht

end Fits


/-- The observation mesh in units of 1/128. It ends at 56, with the
last short cells next to the exterior strip. -/
def tick (i : ℕ) : ℕ :=
    if i < 1152 then 2*i
    else if i < 1728 then 2304+4*(i-1152)
    else if i < 2272 then 4608+2*(i-1728)
    else 5696+8*(i-2272)

def knot (i : ℕ) : ℝ := (tick i : ℝ)/128

structure Reading where
    low : Bound
    high : Bound
    floor : Bound

def Reading.Valid (r : Reading) (i : ℕ) : Prop :=
    ∀ y ∈ Icc (knot i) (knot (i+1)),
        CoreStart.receiver y ∈ Icc r.low.val r.high.val ∧
        r.floor.val ≤ fixedTotal false y

end Numeric
end Envelope
end
end Witsenhausen.Anchor.Discharge.CoreStepsCert
