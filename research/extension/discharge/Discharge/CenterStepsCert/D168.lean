import Discharge.CenterStepsCert.Q168

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands168 : RangeOK (bandsAt Q168 168) 0 841 :=
    checkRange% 0 841 5

theorem gap168 : Verified 168 := ⟨Q168, prices168, bands168⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
