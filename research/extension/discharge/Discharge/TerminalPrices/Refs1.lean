import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 1 (refs 2, 3). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_2 : TRefSpec := allRefs.getD 2 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_2_valid : (allRefs.getD 2 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_2) rfl (by decide +kernel)

private def rSpec_3 : TRefSpec := allRefs.getD 3 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_3_valid : (allRefs.getD 3 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_3) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
