import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 23 (refs 46, 47). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_46 : TRefSpec := allRefs.getD 46 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_46_valid : (allRefs.getD 46 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_46) rfl (by decide +kernel)

private def rSpec_47 : TRefSpec := allRefs.getD 47 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_47_valid : (allRefs.getD 47 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_47) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
