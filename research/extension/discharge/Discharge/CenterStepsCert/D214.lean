import Discharge.CenterStepsCert.Q214

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands214 : RangeOK (bandsAt Q214 214) 0 841 :=
    checkRange% 0 841 5

theorem gap214 : Verified 214 := ⟨Q214, prices214, bands214⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
