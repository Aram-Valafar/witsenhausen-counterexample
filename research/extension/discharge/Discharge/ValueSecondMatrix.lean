import Discharge.ValueSecondPrice
import Discharge.ValueSecondMatrix.Interior
import Discharge.ValueSecondMatrix.Totals

/-! Gram certificate for the large sheet, with one phase for each exterior band. -/

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix

open Frozen ValueSecondWitness

theorem second_matrix :
    ∀ X : Layout 7, wider.accepts X → valid X.cuts large.R →
      ∃ C : Fin (72 * 608) → Column 7,
        (∀ j, ColumnTests large X t j (C j)) ∧
        ∀ a b, (∑ j, (C j).Z t large.h a * (C j).Z t large.h b) ≤ N a b :=
  matrix_of_chunks Totals.valid Totals.bound
    (columns ValueSecondPrice.checked ValueSecondPrice.stationary
      (Interior.bounds ValueSecondPrice.checked ValueSecondPrice.stationary))

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix
