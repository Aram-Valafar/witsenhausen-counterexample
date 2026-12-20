import Batteries.Tactic.OpenPrivate
import Discharge.ScalarIntegrals

/-! Pointwise form of the fifteen-band grid estimate. Reuse the same atom list,
quadrature and integer reads as the integrated scalar energy estimate. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMoments

open Frozen hiding total
open ScalarIntegrals ScalarIntegrals.Fixed

open private matches15 ScalarIntegrals.moment read_error table_ok table_size chain table_error moment_error
    ScalarIntegrals.mass_eq balanced forecast_cap from Discharge.ScalarIntegrals in
theorem sample (p k : ℕ) (hk : k < 512) :
        let y := (↑(p+k : ℕ) : ℝ) / 608
        let D := read 608 p k 0 (total 608 p 0 Fifteen.atoms)
        let A := read 608 p k 1 (total 608 p 1 Fifteen.atoms)
        let g := large.num y / large.den y
        |g| ≤ 60 ∧ |(D : ℝ) / T - large.den y| ≤ 5e-67 ∧
        |(A : ℝ) / T - (60 + g) * large.den y| ≤ 5e-67 := by
    have h : Valid bands15 large := ⟨matches15, Fifteen.spec.1, le_rfl⟩
    have bound (l : ℕ) (hl : l ≤ 2) :
            |(read 608 p k l (total 608 p l Fifteen.atoms) : ℝ) / T -
                ScalarIntegrals.moment large (↑(p+k : ℕ) / 608) l| ≤ 5e-67 := by
        rw [Fifteen.spec.2.1, Nat.cast_add]
        have a := read_error (by decide : 384 ≤ 608) p hk _ (table_ok h) (table_size h) hl
        rw [Nat.cast_ofNat] at a
        exact (chain (chain a (table_error h _ hl))
            (moment_error large_disc h.size _ hl)).trans (by norm_num)
    have a := bound 0 (by decide)
    have b := bound 1 (by decide)
    rw [ScalarIntegrals.mass_eq] at a
    rw [balanced large_disc, ScalarIntegrals.mass_eq] at b
    exact ⟨forecast_cap large_disc _, a, b⟩

end Witsenhausen.Anchor.Discharge.ValueSecondMoments
