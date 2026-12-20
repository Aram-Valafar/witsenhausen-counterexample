import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 14 (refs 28, 29). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_28 : TRefSpec := allRefs.getD 28 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_28_valid : (allRefs.getD 28 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_28) rfl (by decide +kernel)

private def rSpec_29 : TRefSpec := allRefs.getD 29 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_29_valid : (allRefs.getD 29 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_29) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
