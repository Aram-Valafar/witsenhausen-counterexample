import Discharge.CenterStepsCert.Q151

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands151 : RangeOK (bandsAt Q151 151) 0 841 :=
    checkRange% 0 841 5

theorem gap151 : Verified 151 := ⟨Q151, prices151, bands151⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
