import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 22 (refs 44, 45). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_44 : TRefSpec := allRefs.getD 44 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_44_valid : (allRefs.getD 44 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_44) rfl (by decide +kernel)

private def rSpec_45 : TRefSpec := allRefs.getD 45 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_45_valid : (allRefs.getD 45 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_45) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
