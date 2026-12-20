import Discharge.StripCert.B20a
import Discharge.StripCert.B20b
import Discharge.StripCert.B20c
import Discharge.StripCert.B20d

namespace Witsenhausen.Anchor.Discharge.StripCert

open Witsenhausen.Anchor

theorem block_20 (j : Fin 1024) : ∃ v p k, StripPrice.Cell (⟨20, by decide⟩, j) v p k := by
  by_cases h0 : j.val < 256
  · exact block_20a j (by omega) h0
  by_cases h1 : j.val < 512
  · exact block_20b j (by omega) h1
  by_cases h2 : j.val < 768
  · exact block_20c j (by omega) h2
  exact block_20d j (by omega) j.isLt

end Witsenhausen.Anchor.Discharge.StripCert
