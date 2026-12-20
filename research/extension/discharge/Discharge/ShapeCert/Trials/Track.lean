import Discharge.ShapeCert.Trials.Rows

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

/-- `r` is the exact scalar. Evaluating `v` at a given atom incurs at most
`e` error, and `b` bounds every packed coefficient. -/
structure Tracks (n : ℤ) (v : Row) (r : ℤ) (s : ℕ) (b e : ℤ) : Prop extends Small v s b where
    error : |eval n v - r| ≤ e

namespace Tracks

variable {u v : Row} {s t : ℕ} {b c d e f r z n : ℤ}

theorem relax (h : Tracks n v r s b e) (hs : s ≤ t) (hb : b ≤ d) (he : e ≤ f) :
        Tracks n v r t d f :=
    ⟨h.toSmall.relax hs hb, h.error.trans he⟩

theorem add (h : Tracks n u r s b e) (w : Tracks n v c t d f) :
        Tracks n (u + v) (r + c) (max s t) (b + d) (e + f) := by
    refine ⟨h.toSmall.add w.toSmall, ?_⟩
    rw [eval_add, add_sub_add_comm]
    exact (abs_add_le _ _).trans (add_le_add h.error w.error)

theorem sub (h : Tracks n u r s b e) (w : Tracks n v c t d f) :
        Tracks n (u - v) (r - c) (max s t) (b + d) (e + f) := by
    refine ⟨h.toSmall.sub w.toSmall, ?_⟩
    rw [eval_sub, sub_sub_sub_comm]
    exact (abs_sub _ _).trans (add_le_add h.error w.error)

theorem mul (h : Tracks n v r s b e) (a : ℤ) :
        Tracks n (fun k => a * v k) (a * r) s (|a| * b) (|a| * e) := by
    refine ⟨h.toSmall.mul a, ?_⟩
    rw [eval_mul, ← mul_sub, abs_mul]
    exact mul_le_mul_of_nonneg_left h.error (abs_nonneg _)

theorem x (h : Tracks n v r s b e) (hn : n.natAbs ≤ 15000) (hz : |z| ≤ 200)
        (hs : s ≤ 55) :
        Tracks n (X z v) ((n + 2048 * z) * r) (s + 1) (2 ^ 19 * b)
            (2 ^ 23 * b + 2 ^ 19 * e) := by
    refine ⟨h.toSmall.x hz, ?_⟩
    have a : |n + 2048 * z| ≤ 2 ^ 19 := by
        rw [abs_le] at hz ⊢
        omega
    apply (abs_sub_le _ ((n + 2048 * z) * eval n v) _).trans
    apply add_le_add (x_error h.toSmall hs hn z)
    rw [← mul_sub, abs_mul]
    exact mul_le_mul a h.error (abs_nonneg _) (by decide)

def scalar (n z : ℤ) (g : ℤ → ℤ) := sumSites fun j => densityCode n (j - z) * g j

theorem from_m {g : ℤ → ℤ} (hz : |z| ≤ 200) (h : ∀ j, |j| ≤ 900 → |g j| ≤ b) :
        Tracks n (M z g) (scalar n z g) 35 (2 ^ 148 * b) 0 := by
    refine ⟨m_small hz h, ?_⟩
    rw [eval_m, scalar, sub_self, abs_zero]

theorem from_y {g : ℤ → ℤ} (hn : n.natAbs ≤ 15000) (hz : |z| ≤ 200)
        (h : ∀ j, |j| ≤ 900 → |g j| ≤ b) :
        Tracks n (Y z (M z g)) (scalar n z (weighted g)) 35 (2 ^ 25 * (2 ^ 148 * b))
            (2 ^ 182 * b) := by
    refine ⟨(m_small hz h).y hz, ?_⟩
    have a := y_error hn hz h
    rw [eval_m] at a
    exact a

end Tracks

abbrev Predict := ℤ → ℤ

def Bounded (p : Predict) := ∀ j, |j| ≤ 900 → |p j| ≤ 6 * 2 ^ 128

def intercept (p w : Predict) (j : ℤ) := 81920 ^ 2 * (2 * w j ^ 2 - p j ^ 2)

def gradient (p w : Predict) (j : ℤ) := -2 * 81920 * 2 ^ 128 * (2 * w j - p j)

def leading (_ : ℤ) := (2 : ℤ) ^ 256

set_option exponentiation.threshold 350

variable {n z : ℤ} {p w : Predict}

theorem intercept_bound (hp : Bounded p) (hw : Bounded w) (j : ℤ) (hj : |j| ≤ 900) :
        |intercept p w j| ≤ 2 ^ 297 := by
    have a := pow_le_pow_left₀ (abs_nonneg _) (hp j hj) 2
    have b := pow_le_pow_left₀ (abs_nonneg _) (hw j hj) 2
    rw [sq_abs] at a b
    rw [intercept, abs_le]
    constructor <;> linarith only [a, b, sq_nonneg (p j), sq_nonneg (w j)]

theorem gradient_bound (hp : Bounded p) (hw : Bounded w) (j : ℤ) (hj : |j| ≤ 900) :
        |gradient p w j| ≤ 2 ^ 279 := by
    have a := abs_le.mp (hp j hj)
    have b := abs_le.mp (hw j hj)
    rw [gradient, abs_le]
    constructor <;> linarith only [a, b]

theorem leading_bound (j : ℤ) (_ : |j| ≤ 900) : |leading j| ≤ 2 ^ 256 := by
    rw [leading, abs_of_nonneg (by positivity)]

structure Blend where
    c : Row
    b : Row
    a : Row

def moments (z : ℤ) (p w : Predict) : Blend :=
    ⟨M z (intercept p w), M z (gradient p w), M z leading⟩

def Blend.horner (m : Blend) (z : ℤ) :=
    m.c + X z (m.b + X z m.a)

def Blend.line (m : Blend) (z : ℤ) (s : Bool) : Row :=
    let l := m.horner z
    if s then
        let t : Blend := ⟨Y z m.c, Y z m.b, Y z m.a⟩
        let u := m.b + (fun k => 2 * X z m.a k)
        t.horner z - X z l + fun k => 81920 ^ 2 * u k
    else fun k => 81920 * l k

def exactLine (n z : ℤ) (p w : Predict) (s : Bool) :=
    let a := n + 2048 * z
    let C := Tracks.scalar n z
    let c := intercept p w
    let b := gradient p w
    let l := C c + a * (C b + a * C leading)
    if s then
        let D := fun g => C (weighted g)
        D c + a * (D b + a * D leading) - a * l +
            81920 ^ 2 * (C b + 2 * (a * C leading))
    else 81920 * l

theorem line_track (hn : n.natAbs ≤ 15000) (hz : |z| ≤ 200)
        (hp : Bounded p) (hw : Bounded w) (s : Bool) :
        Tracks n ((moments z p w).line z s) (exactLine n z p w s) 38 (2 ^ 481) (2 ^ 510) := by
    have C := Tracks.from_m (n := n) hz (intercept_bound hp hw)
    have B := Tracks.from_m (n := n) hz (gradient_bound hp hw)
    have A := Tracks.from_m (n := n) hz leading_bound
    have L := C.add ((B.add (A.x hn hz (by decide))).x hn hz (by decide))
    cases s
    · exact (L.mul 81920).relax (by decide) (by decide +kernel) (by decide +kernel)
    have D := Tracks.from_y hn hz (intercept_bound hp hw)
    have E := Tracks.from_y hn hz (gradient_bound hp hw)
    have F := Tracks.from_y hn hz leading_bound
    have P := D.add ((E.add (F.x hn hz (by decide))).x hn hz (by decide))
    have Q := (B.add ((A.x hn hz (by decide)).mul 2)).mul (81920 ^ 2)
    have T := (P.sub (L.x hn hz (by decide))).add Q
    exact T.relax (by decide) (by decide +kernel) (by decide +kernel)
end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence