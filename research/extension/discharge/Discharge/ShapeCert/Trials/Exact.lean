import Discharge.ShapeCert.Trials.Track

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence

variable {n z : ℤ} {p w : Predict}

open Tracks

private theorem scalar_add (n z : ℤ) (u v : Predict) :
        scalar n z (fun j => u j + v j) = scalar n z u + scalar n z v := by
    simp only [scalar, sumSites, mul_add, Finset.sum_add_distrib]
    ring

private theorem scalar_sub (n z : ℤ) (u v : Predict) :
        scalar n z (fun j => u j - v j) = scalar n z u - scalar n z v := by
    simp only [scalar, sumSites, mul_sub, Finset.sum_sub_distrib, Finset.sum_add_distrib]
    ring

private theorem scalar_mul (n z a : ℤ) (u : Predict) :
        scalar n z (fun j => a * u j) = a * scalar n z u := by
    have e (j : ℤ) : densityCode n (j - z) * (a * u j) =
            a * (densityCode n (j - z) * u j) := mul_left_comm _ _ _
    simp only [scalar, sumSites, e, mul_add, Finset.mul_sum]

set_option exponentiation.threshold 320 in
theorem exact_eq (a z : ℤ) (p w : Predict) (s : Bool) :
        exactLine (a - 2048 * z) z p w s =
            2 * reverseCode s a z w - reverseCode s a z p := by
    let c := intercept p w
    let b := gradient p w
    let l := fun j => c j + a * (b j + a * leading j)
    let d := fun j => weighted c j + a * (weighted b j + a * weighted leading j)
    let out := if s then fun j =>
            d j - a * l j + 81920 ^ 2 * (b j + 2 * (a * leading j))
        else fun j => 81920 * l j
    have id : out = fun j => 2 * polynomial s a (w j) j - polynomial s a (p j) j := by
        funext j
        cases s <;> simp only [out, d, l, b, c, weighted, polynomial, intercept, gradient,
            leading, if_true, if_false, Bool.false_eq_true] <;> ring
    calc
        _ = scalar (a - 2048 * z) z out := by
            cases s <;> simp only [exactLine, sub_add_cancel, out, d, l, scalar_add, scalar_sub,
                scalar_mul, if_true, if_false, Bool.false_eq_true] <;> rfl
        _ = _ := by rw [id, scalar_sub, scalar_mul]; rfl

theorem line_error {a : ℤ} (hn : (a - 2048 * z).natAbs ≤ 15000) (hz : |z| ≤ 200)
        (hp : Bounded p) (hw : Bounded w) (s : Bool) :
        |eval (a - 2048 * z) ((moments z p w).line z s) -
            (2 * reverseCode s a z w - reverseCode s a z p)| ≤ 2 ^ 510 := by
    rw [← exact_eq]
    exact (line_track hn hz hp hw s).error

end Witsenhausen.Anchor.Discharge.ShapeCert.Transform.Fixed.Recurrence