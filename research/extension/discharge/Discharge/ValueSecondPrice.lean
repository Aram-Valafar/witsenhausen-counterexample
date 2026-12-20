import Discharge.ValueSecondChecked
import Discharge.ValueSecondMatrix.P0
import Discharge.ValueSecondMatrix.P1
import Discharge.ValueSecondMatrix.P2
import Discharge.ValueSecondMatrix.P3
import Discharge.ValueSecondMatrix.P4
import Discharge.ValueSecondMatrix.P5
import Discharge.ValueSecondMatrix.P6
import Discharge.ValueSecondMatrix.P7

namespace Witsenhausen.Anchor.Discharge.ValueSecondPrice

open Frozen ValueSecondWitness Set
open scoped Interval
noncomputable section

theorem checked : ValueSecondSheetR.Checked :=
    ⟨ValueSecondSheetR.grid, ValueSecondSheetR.series⟩

theorem stationary : Stationary := by
    intro i
    fin_cases i
    · exact P0.check
    · exact P1.check
    · exact P2.check
    · exact P3.check
    · exact P4.check
    · exact P5.check
    · exact P6.check
    · exact P7.check

theorem second_ties (X : Layout 7) (_ : wider.accepts X) (_ : valid X.cuts large.R) :
        ∀ k, |large.fee k (large.cuts k)| ≤ 2 * t.H k := ties checked

theorem second_quadratic (X : Layout 7) (hX : wider.accepts X) (hv : valid X.cuts large.R) :
        ∀ i x, x ∈ part X.cuts large.R i → ∀ u, X.box large.R i x u →
            (u - large.curve i x)^2 ≤ large.score t i x u := quadratic checked stationary hX hv

theorem second_steep (X : Layout 7) (hX : wider.accepts X) (hv : valid X.cuts large.R) :
        ∀ k z, z ∈ [[large.cuts k, X.cuts k]] →
            2 * t.c k * sourcePDF z ≤ deriv (large.fee k) z := steep checked stationary hX hv


end
end Witsenhausen.Anchor.Discharge.ValueSecondPrice
