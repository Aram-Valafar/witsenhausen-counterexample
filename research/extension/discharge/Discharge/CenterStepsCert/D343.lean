import Discharge.CenterStepsCert.Q343

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands343 : RangeOK (bandsAt Q343 343) 0 841 :=
    checkRange% 0 841 5

theorem gap343 : Verified 343 := ⟨Q343, prices343, bands343⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
