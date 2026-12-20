import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 2 (refs 4, 5). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_4 : TRefSpec := allRefs.getD 4 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_4_valid : (allRefs.getD 4 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_4) rfl (by decide +kernel)

private def rSpec_5 : TRefSpec := allRefs.getD 5 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_5_valid : (allRefs.getD 5 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_5) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
