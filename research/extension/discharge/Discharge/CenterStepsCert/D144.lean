import Discharge.CenterStepsCert.Q144

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands144 : RangeOK (bandsAt Q144 144) 0 841 :=
    checkRange% 0 841 5

theorem gap144 : Verified 144 := ⟨Q144, prices144, bands144⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
