import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 10 (refs 20, 21). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_20 : TRefSpec := allRefs.getD 20 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_20_valid : (allRefs.getD 20 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_20) rfl (by decide +kernel)

private def rSpec_21 : TRefSpec := allRefs.getD 21 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_21_valid : (allRefs.getD 21 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_21) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
