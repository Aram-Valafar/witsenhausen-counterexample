import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 5 (refs 10, 11). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_10 : TRefSpec := allRefs.getD 10 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_10_valid : (allRefs.getD 10 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_10) rfl (by decide +kernel)

private def rSpec_11 : TRefSpec := allRefs.getD 11 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_11_valid : (allRefs.getD 11 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_11) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
