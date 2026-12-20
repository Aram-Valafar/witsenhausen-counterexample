import Discharge.StripCert.B19a
import Discharge.StripCert.B19b
import Discharge.StripCert.B19c
import Discharge.StripCert.B19d

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor

theorem block_19 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨19, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 256
  · exact block_19a j (by omega) h0
  by_cases h1 : j.val < 512
  · exact block_19b j (by omega) h1
  by_cases h2 : j.val < 768
  · exact block_19c j (by omega) h2
  exact block_19d j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert
