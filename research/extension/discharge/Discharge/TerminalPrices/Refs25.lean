import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 25 (refs 50, 51). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_50 : TRefSpec := allRefs.getD 50 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_50_valid : (allRefs.getD 50 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_50) rfl (by decide +kernel)

private def rSpec_51 : TRefSpec := allRefs.getD 51 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_51_valid : (allRefs.getD 51 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_51) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
