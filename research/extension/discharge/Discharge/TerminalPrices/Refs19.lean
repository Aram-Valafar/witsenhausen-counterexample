import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 19 (refs 38, 39). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_38 : TRefSpec := allRefs.getD 38 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_38_valid : (allRefs.getD 38 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_38) rfl (by decide +kernel)

private def rSpec_39 : TRefSpec := allRefs.getD 39 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_39_valid : (allRefs.getD 39 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_39) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
