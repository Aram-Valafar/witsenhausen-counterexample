import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 0 (refs 0, 1). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_0 : TRefSpec := allRefs.getD 0 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_0_valid : (allRefs.getD 0 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_0) rfl (by decide +kernel)

private def rSpec_1 : TRefSpec := allRefs.getD 1 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_1_valid : (allRefs.getD 1 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_1) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
