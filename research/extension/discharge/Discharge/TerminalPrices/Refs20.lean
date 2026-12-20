import Discharge.TerminalPrices.Data

/-! Certified `TRefSpec.Valid` shard 20 (refs 40, 41). -/

namespace Witsenhausen.Anchor.Discharge.TerminalPrices

open Witsenhausen.Anchor.Discharge.TriplesCert
open Witsenhausen.Anchor.Discharge.BinaryQCore

private def rSpec_40 : TRefSpec := allRefs.getD 40 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_40_valid : (allRefs.getD 40 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_40) rfl (by decide +kernel)

private def rSpec_41 : TRefSpec := allRefs.getD 41 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩
theorem ref_41_valid : (allRefs.getD 41 ⟨0, 0, 0, 0, 0, 0, 0, 0, SN.zero, SN.zero, 0, 0⟩).Valid :=
  TRefSpec.of_qEvalBox (r := rSpec_41) rfl (by decide +kernel)

end Witsenhausen.Anchor.Discharge.TerminalPrices
