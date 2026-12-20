import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 17 (refs 34, 35). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_34 : TRefSpec := allRefs.getD 34 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_34_valid : (allRefs.getD 34 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_34) rfl (by decide +kernel)

private def rSpec_35 : TRefSpec := allRefs.getD 35 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_35_valid : (allRefs.getD 35 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_35) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
