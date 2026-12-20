import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 13 (refs 26, 27). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_26 : TRefSpec := allRefs.getD 26 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_26_valid : (allRefs.getD 26 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_26) rfl (by decide +kernel)

private def rSpec_27 : TRefSpec := allRefs.getD 27 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_27_valid : (allRefs.getD 27 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_27) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
