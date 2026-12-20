import Discharge.ShapeCert.Trials.Numeric

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Gauss

open Shape Cal Set

/-- Obtain the tightest integer enclosure from one step of the check. -/
def nextRow (d x h : ℕ) (r : Row) : Row :=
    let a := h * (2 * x + h)
    let b := 50 * d ^ 2
    let e := evenPart a b
    let o := oddPart a b
    let fl := r.fl * (e - o) / (e + o)
    let den := (e + o) * b ^ 7
    let fh := (r.fh * (e - o) * (b ^ 7 + a ^ 7) + den - 1) / den
    let n := numerator d x h
    let m := denominatorN d
    let pl := r.pl + fl * n / m
    let ph := r.ph + (fh * n + r.fh * errorN d h + m - 1) / m
    ⟨fl, fh, pl, ph⟩

private theorem ceil_le (n : ℕ) {d : ℕ} (hd : 0 < d) : n ≤ (n + d - 1) / d * d := by
    have t := Nat.mod_add_div (n + d - 1) d
    have u := Nat.mod_lt (n + d - 1) hd
    rw [mul_comm]
    omega

private theorem ratio_bound {d x h : ℕ} (hs : 2 * h ≤ d) (hx : x + h ≤ 36 * d) :
        oddPart (h * (2 * x + h)) (50 * d ^ 2) ≤
            evenPart (h * (2 * x + h)) (50 * d ^ 2) := by
    let a := h * (2 * x + h)
    let b := 50 * d ^ 2
    have u : a ≤ b := by
        have k := Nat.mul_le_mul hs (show 2 * x + h ≤ 72 * d by omega)
        unfold a b
        nlinarith only [k, Nat.zero_le (d ^ 2)]
    change 60 * a * b ^ 2 + a ^ 3 ≤ 120 * b ^ 3 + 12 * a ^ 2 * b
    linarith only [Nat.mul_le_mul_right (b ^ 2) u, Nat.pow_le_pow_left u 3,
        Nat.zero_le (a ^ 2 * b), Nat.zero_le (b ^ 3)]

theorem next_ok {d x h : ℕ} {r : Row} (hd : 0 < d) (hs : 2 * h ≤ d) (hx : x + h ≤ 36 * d)
        (p : r.Contains (x / (d : ℝ))) :
        (nextRow d x h r).Contains (↑(x + h : ℕ) / (d : ℝ)) := by
    apply step_sound hd p
    let a := h * (2 * x + h)
    let b := 50 * d ^ 2
    let e := evenPart a b
    let o := oddPart a b
    let t := nextRow d x h r
    let k := b ^ 7 + a ^ 7
    let m := denominatorN d
    let n := numerator d x h
    have s : o ≤ e := ratio_bound hs hx
    have den : 0 < (e + o) * b ^ 7 := by unfold e evenPart b; positivity
    have dm : 0 < m := by unfold m denominatorN; positivity
    simp only [checkStep, Bool.and_eq_true, decide_eq_true_eq]
    refine ⟨⟨⟨hs, hx⟩, ?_⟩, ?_⟩
    · apply decide_eq_true
      change t.fl * (e + o) + r.fl * o ≤ r.fl * e ∧
          r.fh * e * k ≤ t.fh * (e + o) * b ^ 7 + r.fh * o * k
      constructor
      · have l : t.fl * (e + o) ≤ r.fl * (e - o) := Nat.div_mul_le_self _ _
        apply (Nat.add_le_add_right l (r.fl * o)).trans_eq
        rw [← Nat.mul_add, Nat.sub_add_cancel s]
      have u : r.fh * (e - o) * k ≤ t.fh * ((e + o) * b ^ 7) := ceil_le _ den
      rw [← Nat.mul_assoc] at u
      apply le_trans _ (Nat.add_le_add_right u (r.fh * o * k))
      rw [← Nat.add_mul, ← Nat.mul_add, Nat.sub_add_cancel s]
    apply decide_eq_true
    change t.pl * m ≤ r.pl * m + t.fl * n ∧
        r.ph * m + t.fh * n + r.fh * errorN d h ≤ t.ph * m
    constructor
    · change (r.pl + t.fl * n / m) * m ≤ _
      rw [Nat.add_mul]
      exact Nat.add_le_add_left (Nat.div_mul_le_self _ _) _
    change _ ≤ (r.ph + (t.fh * n + r.fh * errorN d h + m - 1) / m) * m
    rw [Nat.add_mul, Nat.add_assoc]
    exact Nat.add_le_add_left (ceil_le _ dm) _

end Witsenhausen.Anchor.Discharge.ShapeCert.Gauss