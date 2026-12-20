import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 3 (refs 6, 7). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_6 : TRefSpec := allRefs.getD 6 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_6_valid : (allRefs.getD 6 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_6) rfl (by decide +kernel)

private def rSpec_7 : TRefSpec := allRefs.getD 7 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_7_valid : (allRefs.getD 7 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_7) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
