import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 16 (refs 32, 33). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_32 : TRefSpec := allRefs.getD 32 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_32_valid : (allRefs.getD 32 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_32) rfl (by decide +kernel)

private def rSpec_33 : TRefSpec := allRefs.getD 33 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_33_valid : (allRefs.getD 33 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_33) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
