import Discharge.CenterTable.BinaryCore
import Discharge.CenterTable.Binary.S0
import Discharge.CenterTable.Binary.S1
import Discharge.CenterTable.Binary.S2
import Discharge.CenterTable.Binary.S3

/-! Proves `CenterCells.table.binary` (`BinaryChecks D`, 16/34 leaves). -/

open Witsenhausen.Anchor
open Witsenhausen.Anchor.CGrid

namespace Witsenhausen.Anchor.Discharge.CenterTable

theorem binary_valid : BinaryChecks D := by
  refine binary_of_tables fun dOff hdOff ki hk1 hk45 => ?_
  by_cases h0 : dOff < 58
  · exact Binary.knot_bound_S0 dOff (Nat.zero_le _) h0 ki hk1 hk45
  by_cases h1 : dOff < 116
  · exact Binary.knot_bound_S1 dOff (by omega) h1 ki hk1 hk45
  by_cases h2 : dOff < 174
  · exact Binary.knot_bound_S2 dOff (by omega) h2 ki hk1 hk45
  exact Binary.knot_bound_S3 dOff (by omega) hdOff ki hk1 hk45

end Witsenhausen.Anchor.Discharge.CenterTable
