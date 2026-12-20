import Discharge.ShapeCert.Trials.Debit

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit

open Shape

/-- Equal scaling of mass and debt keeps the unallocated mass adjustment
exact. Three nonnegative multipliers can fit both masses and the impulse. -/
structure Point where
    mass : ℤ
    debt : ℤ

noncomputable def Point.vertex (p : Point) : Vertex :=
    ⟨p.mass / (2 ^ 68 : ℝ), p.debt / (2 ^ 68 : ℝ)⟩

def ratio : Grade → ℤ
    | .small => 50
    | .medium => 125
    | .wide => 550
    | .outer => 2000
    | .extreme => 8000

theorem ratio_eq (h : Grade) : (ratio h : ℝ) = h.allowance := by
    cases h <;> norm_num [ratio, Grade.allowance]

def qualifies (h : Grade) (s : ℤ) : Bool :=
    decide (s ≤ ratio h * (2 ^ 24 - s) ∧ 2 ^ 24 - s ≤ ratio h * s)

theorem qualifies_ok {r : Rate} {b : Book Bin} {j : TrialIndex}
        {e : Prices} {h : Grade} (v : r.Valid b e j) (u : qualifies h r.share = true) :
        Grade.Both (b.share j) (1 - b.share j) h.allowance := by
    rw [qualifies, decide_eq_true_eq] at u
    have k : (r.share : ℝ) ≤ (ratio h : ℝ) * (2 ^ 24 - r.share) ∧
            2 ^ 24 - (r.share : ℝ) ≤ (ratio h : ℝ) * r.share := by
        exact_mod_cast u
    rw [ratio_eq] at k
    rw [Grade.Both, Book.share, v.share]
    constructor <;> linarith only [k]

def sum3 {α : Type} [Add α] (f : Fin 3 → α) := f 0 + f 1 + f 2

theorem sum3_eq {α : Type} [AddCommMonoid α] (f : Fin 3 → α) :
        sum3 f = ∑ i, f i := by
    rw [Fin.sum_univ_three]
    rfl

structure Mixture where
    ray : Fin 3 → Rate
    weight : Fin 3 → ℤ

namespace Mixture

variable (u : Mixture)

def fee (x y : Point) (p d : ℤ) :=
    sum3 (fun i => u.weight i * (u.ray i).base) +
    (p * 2 ^ 116 - sum3 (fun i => u.weight i * (u.ray i).slope)) * d -
    2 ^ 91 * (x.mass + y.mass - sum3 u.weight)

def fits (x y : Point) (p : ℤ) (h : Grade) : Bool :=
    let good (i : Fin 3) := decide (0 ≤ u.weight i) && qualifies h (u.ray i).share
    good 0 && good 1 && good 2 &&
    decide (sum3 (fun i => u.weight i * (u.ray i).share) ≤ x.mass * 2 ^ 24 ∧
        sum3 (fun i => u.weight i * (2 ^ 24 - (u.ray i).share)) ≤ y.mass * 2 ^ 24 ∧
        (x.debt + y.debt) * 2 ^ 93 ≤ u.fee x y p 5 ∧
        (x.debt + y.debt) * 2 ^ 93 ≤ u.fee x y p 10)

private theorem check_fee {x y : Point} {e : Prices} {d : ℤ}
        (h : (x.debt + y.debt) * 2 ^ 93 ≤ u.fee x y e.impulse d) :
        x.vertex.debt + y.vertex.debt ≤
        (∑ i, (u.weight i / (2 ^ 68 : ℝ)) * ((u.ray i).base / (2 ^ 93 : ℝ))) +
        (e.bid.impulse - ∑ i, (u.weight i / (2 ^ 68 : ℝ)) *
            ((u.ray i).slope / (2 ^ 93 : ℝ))) * d -
        0.25 * (x.vertex.mass + y.vertex.mass - ∑ i, u.weight i / (2 ^ 68 : ℝ)) := by
    have hk := Int.cast_le (R := ℝ) |>.mpr h
    unfold fee at hk
    simp only [sum3, Point.vertex, Prices.bid, Anchor.scale, Fin.sum_univ_three] at hk ⊢
    push_cast at hk
    linarith only [hk]

theorem valid {x y : Point} {e : Prices} {b : Book Bin} {h : Grade}
        (k : Fin 3 → TrialIndex) (proof : ∀ i, (u.ray i).Valid b e (k i))
        (check : u.fits x y e.impulse h = true) :
        Dual b e.bid h x.vertex.mass y.vertex.mass (x.vertex.debt + y.vertex.debt) := by
    simp only [fits, Bool.and_eq_true, decide_eq_true_eq] at check
    obtain ⟨⟨⟨e0, e1⟩, e2⟩, l, r, v, w⟩ := check
    have ok (i : Fin 3) : 0 ≤ u.weight i ∧ qualifies h (u.ray i).share = true := by
        fin_cases i
        · exact e0
        · exact e1
        exact e2
    apply dual_of_trials k (fun i => u.weight i / (2 ^ 68 : ℝ))
        (fun i => (u.ray i).base / (2 ^ 93 : ℝ)) (fun i => (u.ray i).slope / (2 ^ 93 : ℝ))
    · intro i
      exact div_nonneg (Int.cast_nonneg.mpr (ok i).1) (by positivity)
    · exact fun i => qualifies_ok (proof i) (ok i).2
    · exact fun i => (proof i).lower
    · have hl := Int.cast_le (R := ℝ) |>.mpr l
      simp only [Book.share, fun i => (proof i).share, Point.vertex, Fin.sum_univ_three,
          sum3] at hl ⊢
      push_cast at hl
      linarith only [hl]
    · have hr := Int.cast_le (R := ℝ) |>.mpr r
      simp only [Book.share, fun i => (proof i).share, Point.vertex, Fin.sum_univ_three,
          sum3] at hr ⊢
      push_cast at hr
      linarith only [hr]
    rintro d (rfl | rfl)
    · simpa only [Int.cast_ofNat] using u.check_fee (e := e) v
    simpa only [Int.cast_ofNat] using u.check_fee (e := e) w

end Mixture

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Debit