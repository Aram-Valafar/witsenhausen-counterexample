import Discharge.CenterStepsCert.Q193

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands193 : RangeOK (bandsAt Q193 193) 0 841 :=
    checkRange% 0 841 5

theorem gap193 : Verified 193 := ⟨Q193, prices193, bands193⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
