import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 24 (refs 48, 49). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_48 : TRefSpec := allRefs.getD 48 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_48_valid : (allRefs.getD 48 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_48) rfl (by decide +kernel)

private def rSpec_49 : TRefSpec := allRefs.getD 49 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_49_valid : (allRefs.getD 49 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_49) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
