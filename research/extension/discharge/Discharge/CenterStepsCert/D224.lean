import Discharge.CenterStepsCert.Q224

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands224 : RangeOK (bandsAt Q224 224) 0 841 :=
    checkRange% 0 841 5

theorem gap224 : Verified 224 := ⟨Q224, prices224, bands224⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
