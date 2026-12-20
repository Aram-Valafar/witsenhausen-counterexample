import Discharge.CenterStepsCert.Q293

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands293 : RangeOK (bandsAt Q293 293) 0 841 :=
    checkRange% 0 841 5

theorem gap293 : Verified 293 := ⟨Q293, prices293, bands293⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
