import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 27 (refs 54, 55). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_54 : TRefSpec := allRefs.getD 54 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_54_valid : (allRefs.getD 54 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_54) rfl (by decide +kernel)

private def rSpec_55 : TRefSpec := allRefs.getD 55 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_55_valid : (allRefs.getD 55 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_55) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
