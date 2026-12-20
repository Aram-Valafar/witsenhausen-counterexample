import Discharge.StripCert.B21a
import Discharge.StripCert.B21b
import Discharge.StripCert.B21c
import Discharge.StripCert.B21d

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor

theorem block_21 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨21, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 256
  · exact block_21a j (by omega) h0
  by_cases h1 : j.val < 512
  · exact block_21b j (by omega) h1
  by_cases h2 : j.val < 768
  · exact block_21c j (by omega) h2
  exact block_21d j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert
