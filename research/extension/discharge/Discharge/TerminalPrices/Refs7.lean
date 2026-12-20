import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 7 (refs 14, 15). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_14 : TRefSpec := allRefs.getD 14 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_14_valid : (allRefs.getD 14 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_14) rfl (by decide +kernel)

private def rSpec_15 : TRefSpec := allRefs.getD 15 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_15_valid : (allRefs.getD 15 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_15) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
