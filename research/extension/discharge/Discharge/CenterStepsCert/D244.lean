import Discharge.CenterStepsCert.Q244

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands244 : RangeOK (bandsAt Q244 244) 0 841 :=
    checkRange% 0 841 5

theorem gap244 : Verified 244 := ⟨Q244, prices244, bands244⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
