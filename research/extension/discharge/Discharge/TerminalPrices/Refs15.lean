import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 15 (refs 30, 31). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_30 : TRefSpec := allRefs.getD 30 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_30_valid : (allRefs.getD 30 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_30) rfl (by decide +kernel)

private def rSpec_31 : TRefSpec := allRefs.getD 31 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_31_valid : (allRefs.getD 31 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_31) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
