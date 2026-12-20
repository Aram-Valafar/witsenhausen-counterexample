import Discharge.CenterStepsCert.Q220

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands220 : RangeOK (bandsAt Q220 220) 0 841 :=
    checkRange% 0 841 5

theorem gap220 : Verified 220 := ⟨Q220, prices220, bands220⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
