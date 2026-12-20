import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 9 (refs 18, 19). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_18 : TRefSpec := allRefs.getD 18 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_18_valid : (allRefs.getD 18 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_18) rfl (by decide +kernel)

private def rSpec_19 : TRefSpec := allRefs.getD 19 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_19_valid : (allRefs.getD 19 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_19) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
