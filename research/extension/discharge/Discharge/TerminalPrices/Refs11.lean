import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 11 (refs 22, 23). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_22 : TRefSpec := allRefs.getD 22 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_22_valid : (allRefs.getD 22 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_22) rfl (by decide +kernel)

private def rSpec_23 : TRefSpec := allRefs.getD 23 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_23_valid : (allRefs.getD 23 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_23) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
