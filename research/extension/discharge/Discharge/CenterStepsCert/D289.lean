import Discharge.CenterStepsCert.Q289

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands289 : RangeOK (bandsAt Q289 289) 0 841 :=
    checkRange% 0 841 5

theorem gap289 : Verified 289 := ⟨Q289, prices289, bands289⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
