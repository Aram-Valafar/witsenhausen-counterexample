import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 26 (refs 52, 53). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_52 : TRefSpec := allRefs.getD 52 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_52_valid : (allRefs.getD 52 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_52) rfl (by decide +kernel)

private def rSpec_53 : TRefSpec := allRefs.getD 53 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_53_valid : (allRefs.getD 53 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_53) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
