import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 4 (refs 8, 9). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_8 : TRefSpec := allRefs.getD 8 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_8_valid : (allRefs.getD 8 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_8) rfl (by decide +kernel)

private def rSpec_9 : TRefSpec := allRefs.getD 9 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_9_valid : (allRefs.getD 9 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_9) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
