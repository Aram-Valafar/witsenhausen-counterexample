import Discharge.StripCert.B18a
import Discharge.StripCert.B18b
import Discharge.StripCert.B18c
import Discharge.StripCert.B18d

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor

theorem block_18 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨18, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 256
  · exact block_18a j (by omega) h0
  by_cases h1 : j.val < 512
  · exact block_18b j (by omega) h1
  by_cases h2 : j.val < 768
  · exact block_18c j (by omega) h2
  exact block_18d j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert
