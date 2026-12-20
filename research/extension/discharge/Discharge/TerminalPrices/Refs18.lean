import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 18 (refs 36, 37). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_36 : TRefSpec := allRefs.getD 36 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_36_valid : (allRefs.getD 36 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_36) rfl (by decide +kernel)

private def rSpec_37 : TRefSpec := allRefs.getD 37 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_37_valid : (allRefs.getD 37 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_37) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
