import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 12 (refs 24, 25). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_24 : TRefSpec := allRefs.getD 24 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_24_valid : (allRefs.getD 24 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_24) rfl (by decide +kernel)

private def rSpec_25 : TRefSpec := allRefs.getD 25 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_25_valid : (allRefs.getD 25 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_25) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
