import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 21 (refs 42, 43). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_42 : TRefSpec := allRefs.getD 42 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_42_valid : (allRefs.getD 42 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_42) rfl (by decide +kernel)

private def rSpec_43 : TRefSpec := allRefs.getD 43 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_43_valid : (allRefs.getD 43 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_43) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
