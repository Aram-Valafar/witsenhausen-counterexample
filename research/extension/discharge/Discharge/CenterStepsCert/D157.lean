import Discharge.CenterStepsCert.Q157

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands157 : RangeOK (bandsAt Q157 157) 0 841 :=
    checkRange% 0 841 5

theorem gap157 : Verified 157 := ⟨Q157, prices157, bands157⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
