import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 8 (refs 16, 17). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_16 : TRefSpec := allRefs.getD 16 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_16_valid : (allRefs.getD 16 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_16) rfl (by decide +kernel)

private def rSpec_17 : TRefSpec := allRefs.getD 17 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_17_valid : (allRefs.getD 17 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_17) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
