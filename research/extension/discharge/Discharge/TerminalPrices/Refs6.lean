import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 6 (refs 12, 13). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_12 : TRefSpec := allRefs.getD 12 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_12_valid : (allRefs.getD 12 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_12) rfl (by decide +kernel)

private def rSpec_13 : TRefSpec := allRefs.getD 13 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_13_valid : (allRefs.getD 13 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_13) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
