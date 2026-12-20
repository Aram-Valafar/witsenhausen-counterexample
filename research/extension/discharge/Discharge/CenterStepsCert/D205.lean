import Discharge.CenterStepsCert.Q205

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands205 : RangeOK (bandsAt Q205 205) 0 841 :=
    checkRange% 0 841 5

theorem gap205 : Verified 205 := ⟨Q205, prices205, bands205⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
