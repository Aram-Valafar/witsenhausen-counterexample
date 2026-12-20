import Discharge.ShapeCert.Trials.Gauss
import Discharge.Normal

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Gauss

open Shape Cal Set

/-- Integer scale for a density and cumulative probability. -/
def unit : ℕ := 10 ^ 32

structure Row where
    fl : ℕ
    fh : ℕ
    pl : ℕ
    ph : ℕ

def Row.Contains (r : Row) (x : ℝ) : Prop :=
    sourcePDF x * unit ∈ Icc (r.fl : ℝ) r.fh ∧ F x * unit ∈ Icc (r.pl : ℝ) r.ph

def start : Row :=
    ⟨79788456080286535587 * 10 ^ 11, 79788456080286535589 * 10 ^ 11,
        unit / 2, unit / 2⟩

theorem start_ok : start.Contains 0 := by
    have prob : F 0 = 1 / 2 := by
        rw [F_tail, survival_eq, zero_div, Discharge.Q_zero]
        norm_num
    have pdf : sourcePDF 0 = (Real.sqrt (2 * Real.pi))⁻¹ / 5 := by
        change ProbabilityTheory.gaussianPDFReal 0 25 0 = _
        rw [source_pdf, mul_zero, phi_zero_eq]
    have lo : (0.398942280401432677935 : ℝ) ≤ (Real.sqrt (2 * Real.pi))⁻¹ := by
        rw [le_inv_comm₀ (by norm_num) (by positivity)]
        apply Real.sqrt_le_iff.mpr
        exact ⟨by norm_num, by linarith only [Real.pi_lt_d20]⟩
    have hi : (Real.sqrt (2 * Real.pi))⁻¹ ≤ (0.398942280401432677945 : ℝ) := by
        rw [inv_le_comm₀ (by positivity) (by norm_num)]
        apply Real.le_sqrt_of_sq_le
        linarith only [Real.pi_gt_d20]
    simp only [Row.Contains, start, prob, pdf, unit, mem_Icc]
    generalize (Real.sqrt (2 * Real.pi))⁻¹ = x at *
    norm_num
    constructor <;> linarith only [lo, hi]

def evenPart (a b : ℕ) := 120 * b ^ 3 + 12 * a ^ 2 * b
def oddPart (a b : ℕ) := 60 * a * b ^ 2 + a ^ 3

def checkDensity (a b : ℕ) (r t : Row) : Bool :=
    let e := evenPart a b
    let o := oddPart a b
    let m := b ^ 7 + a ^ 7
    decide (t.fl * (e + o) + r.fl * o ≤ r.fl * e ∧
        r.fh * e * m ≤ t.fh * (e + o) * b ^ 7 + r.fh * o * m)

def numerator (d x h : ℕ) :=
    let b := 25 * d ^ 2
    let a := x * h
    let c := h ^ 2 * b
    let u := a ^ 2 + 2 * c
    let v := a * u + 3 * c * a
    let w := a * v + 4 * c * u
    let z := a * w + 5 * c * v
    h * (720 * b ^ 5 + 360 * b ^ 4 * a + 120 * b ^ 3 * u +
        30 * b ^ 2 * v + 6 * b * w + z)

def denominatorN (d : ℕ) := 720 * (25 * d ^ 2) ^ 5 * d

def errorN (d h : ℕ) := 2 * 720 * 25 ^ 5 * d ^ 4 * h ^ 7

def checkProbability (d x h : ℕ) (r t : Row) : Bool :=
    let n := numerator d x h
    let m := denominatorN d
    decide (t.pl * m ≤ r.pl * m + t.fl * n ∧
        r.ph * m + t.fh * n + r.fh * errorN d h ≤ t.ph * m)

def checkStep (d x h : ℕ) (r t : Row) : Bool :=
    decide (2 * h ≤ d ∧ x + h ≤ 36 * d) &&
    checkDensity (h * (2 * x + h)) (50 * d ^ 2) r t &&
    checkProbability d x h r t

private theorem poly_eq (a : ℕ) {b : ℕ} (hb : 0 < b) :
        (evenPart a b : ℝ) + oddPart a b = (b : ℝ) ^ 3 * poly (a / (b : ℝ)) ∧
        (evenPart a b : ℝ) - oddPart a b = (b : ℝ) ^ 3 * poly (-(a / (b : ℝ))) := by
    simp only [evenPart, oddPart, poly]
    push_cast
    constructor <;> field_simp <;> ring

private theorem numerical_eq {d : ℕ} (hd : 0 < d) (x h : ℕ) :
        (numerator d x h : ℝ) = denominatorN d * integralPoly (x / (d : ℝ)) (h / (d : ℝ)) ∧
        (errorN d h : ℝ) = denominatorN d * (2 * (h / (d : ℝ)) ^ 7) := by
    simp only [numerator, errorN, denominatorN, integralPoly, c2, c3, c4, c5, c6]
    push_cast
    constructor <;> field_simp <;> ring

private theorem density_sound {a b : ℕ} {r t : Row} {x y : ℝ}
        (hb : 0 < b) (ha : a ≤ b) (f : sourcePDF x * unit ∈ Icc (r.fl : ℝ) r.fh)
        (k : checkDensity a b r t = true)
        (e : sourcePDF y * poly (a / (b : ℝ)) ∈
            Icc (sourcePDF x * poly (-(a / (b : ℝ))))
                (sourcePDF x * poly (-(a / (b : ℝ))) * (1 + (a / (b : ℝ)) ^ 7))) :
        sourcePDF y * unit ∈ Icc (t.fl : ℝ) t.fh := by
    let q := a / (b : ℝ)
    let p := evenPart a b
    let o := oddPart a b
    have v : (p : ℝ) - o = (b : ℝ) ^ 3 * poly (-q) := (poly_eq a hb).2
    have w : (p : ℝ) + o = (b : ℝ) ^ 3 * poly q := (poly_eq a hb).1
    have hq : q ∈ Icc (0 : ℝ) 1 := by
        unfold q
        exact ⟨by positivity, (div_le_one (by positivity)).mpr (by exact_mod_cast ha)⟩
    have nz : 0 < (p : ℝ) + o := by
        rw [w]
        have := hq.1
        unfold poly
        positivity
    have pos : 0 ≤ (p : ℝ) - o := by
        rw [v]
        exact mul_nonneg (by positivity) (zero_le_one.trans (denominator hq))
    have k1 : (t.fl : ℝ) * (p + (o : ℝ)) + r.fl * (o : ℝ) ≤ r.fl * (p : ℝ) := by
        exact_mod_cast (of_decide_eq_true k).1
    have k2 : (r.fh : ℝ) * p * ((b : ℝ) ^ 7 + (a : ℝ) ^ 7) ≤
            t.fh * (p + (o : ℝ)) * (b : ℝ) ^ 7 + r.fh * (o : ℝ) * ((b : ℝ) ^ 7 + (a : ℝ) ^ 7) := by
        exact_mod_cast (of_decide_eq_true k).2
    have t1 : 0 ≤ (unit : ℝ) * b ^ 3 := by positivity
    have hl : sourcePDF x * unit * (p - (o : ℝ)) ≤ sourcePDF y * unit * (p + (o : ℝ)) := by
        rw [v, w]
        linarith only [mul_le_mul_of_nonneg_right e.1 t1]
    have hu : sourcePDF y * unit * (p + (o : ℝ)) ≤
            sourcePDF x * unit * (p - (o : ℝ)) * (1 + q ^ 7) := by
        rw [v, w]
        unfold q
        linarith only [mul_le_mul_of_nonneg_right e.2 t1]
    constructor
    · apply le_of_mul_le_mul_right _ nz
      linarith only [k1, mul_le_mul_of_nonneg_right f.1 pos, hl]
    apply le_of_mul_le_mul_right _ nz
    have m : 0 ≤ 1 + q ^ 7 := by unfold q; positivity
    apply hu.trans
    apply (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right f.2 pos) m).trans
    have qq : (1 + q ^ 7) * (b : ℝ) ^ 7 = (b : ℝ) ^ 7 + (a : ℝ) ^ 7 := by
        unfold q
        field_simp
    apply le_of_mul_le_mul_right _ (by positivity : 0 < (b : ℝ) ^ 7)
    rw [mul_assoc _ (1 + q ^ 7), qq]
    linarith only [k2]

private theorem probability_sound {d x h : ℕ} {r t : Row} {y : ℝ} (hd : 0 < d)
        (start : r.Contains (x / (d : ℝ))) (f : sourcePDF y * unit ∈ Icc (t.fl : ℝ) t.fh)
        (k : checkProbability d x h r t = true)
        (e : F y - F (x / (d : ℝ)) ∈
            Icc (sourcePDF y * integralPoly (x / (d : ℝ)) (h / (d : ℝ)))
                (sourcePDF y * integralPoly (x / (d : ℝ)) (h / (d : ℝ)) +
                    2 * sourcePDF (x / (d : ℝ)) * (h / (d : ℝ)) ^ 7)) :
        F y * unit ∈ Icc (t.pl : ℝ) t.ph := by
    let m := denominatorN d
    let n := numerator d x h
    let u := errorN d h
    have den : 0 < (m : ℝ) := by unfold m denominatorN; positivity
    have a : (t.pl : ℝ) * m ≤ r.pl * (m : ℝ) + t.fl * (n : ℝ) := by
        exact_mod_cast (of_decide_eq_true k).1
    have b : (r.ph : ℝ) * m + t.fh * (n : ℝ) + r.fh * (u : ℝ) ≤ t.ph * (m : ℝ) := by
        exact_mod_cast (of_decide_eq_true k).2
    have z : 0 ≤ (unit : ℝ) * m := by positivity
    have nm : (n : ℝ) = m * integralPoly (x / (d : ℝ)) (h / (d : ℝ)) :=
        (numerical_eq hd x h).1
    have um : (u : ℝ) = m * (2 * (h / (d : ℝ)) ^ 7) := (numerical_eq hd x h).2
    have l := mul_le_mul_of_nonneg_right f.1 (Nat.cast_nonneg (α := ℝ) n)
    have v := mul_le_mul_of_nonneg_right f.2 (Nat.cast_nonneg (α := ℝ) n)
    have w := mul_le_mul_of_nonneg_right start.1.2 (Nat.cast_nonneg (α := ℝ) u)
    rw [nm] at a b l v
    rw [um] at b w
    constructor <;> apply le_of_mul_le_mul_right _ den
    · linarith only [a, l, mul_le_mul_of_nonneg_right start.2.1 den.le,
          mul_le_mul_of_nonneg_right e.1 z]
    linarith only [b, v, w, mul_le_mul_of_nonneg_right start.2.2 den.le,
        mul_le_mul_of_nonneg_right e.2 z]

theorem step_sound {d x h : ℕ} {r t : Row} (hd : 0 < d)
        (start : r.Contains (x / (d : ℝ))) (ok : checkStep d x h r t = true) :
        t.Contains ((x + h : ℕ) / (d : ℝ)) := by
    simp only [checkStep, Bool.and_eq_true, decide_eq_true_eq] at ok
    obtain ⟨⟨⟨hs, hx⟩, hc⟩, hp⟩ := ok
    have hy : x / (d : ℝ) + h / (d : ℝ) ≤ 36 := by
        rw [← add_div, div_le_iff₀ (by positivity)]
        exact_mod_cast hx
    have hh : h / (d : ℝ) ≤ 0.5 := by
        rw [div_le_iff₀ (by positivity)]
        linarith only [show (2 : ℝ) * h ≤ d by exact_mod_cast hs]
    have hq : h * (2 * x + h) ≤ 50 * d ^ 2 := by
        have e : 2 * x + h ≤ 72 * d := by omega
        have k := Nat.mul_le_mul hs e
        nlinarith only [k, Nat.zero_le (d ^ 2)]
    have eq : (↑(h * (2 * x + h) : ℕ) : ℝ) / ↑(50 * d ^ 2 : ℕ) =
            h / (d : ℝ) * (2 * (x / (d : ℝ)) + h / (d : ℝ)) / 50 := by
        push_cast
        field_simp
    have v := density_step (by positivity) (by positivity) hy hh
    dsimp only at v
    rw [← eq] at v
    have f := density_sound (by positivity) hq start.1 hc v
    rw [Nat.cast_add, add_div]
    exact ⟨f, probability_sound hd start f hp (probability_step (by positivity)
        (by positivity) hy)⟩

end Witsenhausen.Anchor.Discharge.ShapeCert.Gauss


namespace Witsenhausen.Anchor.Discharge.ShapeCert.Gauss

def checkBlock (test : ℕ → Bool) : ℕ → ℕ → Bool
    | 0, start => test start
    | depth + 1, start =>
        checkBlock test depth start && checkBlock test depth (start + 2 ^ depth)

theorem block_ok {test : ℕ → Bool} {depth start i : ℕ}
        (h : checkBlock test depth start = true) (l : start ≤ i) (r : i < start + 2 ^ depth) :
        test i = true := by
    induction depth generalizing start with
    | zero =>
        rw [pow_zero] at r
        have : i = start := by omega
        subst i
        exact h
    | succ n ih =>
        simp only [checkBlock, Bool.and_eq_true] at h
        rw [pow_succ] at r
        rcases lt_or_ge i (start + 2 ^ n) with u | u
        · exact ih h.1 l u
        exact ih h.2 u (by omega)

def read (data : ℕ → ℕ) (i : ℕ) : Row :=
    let block := data (i / 32)
    let word := block >>> (448 * (i % 32))
    ⟨word % 2 ^ 112, (word >>> 112) % 2 ^ 112, (word >>> 224) % 2 ^ 112,
        (word >>> 336) % 2 ^ 112⟩

def stepAt (data : ℕ → ℕ) (i : ℕ) : Bool :=
    checkStep 8192 (16 * i) 16 (read data i) (read data (i + 1))

theorem table_at {data : ℕ → ℕ} {i : ℕ}
        (base : read data 0 = start) (ok : ∀ j < i, stepAt data j = true) :
        (read data i).Contains (↑(16 * i : ℕ) / (8192 : ℝ)) := by
    induction i with
    | zero =>
        rw [base, Nat.mul_zero, Nat.cast_zero, zero_div]
        exact start_ok
    | succ i ih =>
        rw [Nat.mul_succ]
        exact step_sound (d := 8192) (by decide) (ih fun j p => ok j (Nat.lt_succ_of_lt p))
            (ok i (Nat.lt_succ_self _))

end Witsenhausen.Anchor.Discharge.ShapeCert.Gauss
