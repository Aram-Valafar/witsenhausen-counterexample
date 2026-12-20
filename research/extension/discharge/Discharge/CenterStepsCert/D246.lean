import Discharge.CenterStepsCert.Q246

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands246 : RangeOK (bandsAt Q246 246) 0 841 :=
    checkRange% 0 841 5

theorem gap246 : Verified 246 := ⟨Q246, prices246, bands246⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
