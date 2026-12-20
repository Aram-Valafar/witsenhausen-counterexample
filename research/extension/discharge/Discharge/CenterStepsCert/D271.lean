import Discharge.CenterStepsCert.Q271

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands271 : RangeOK (bandsAt Q271 271) 0 841 :=
    checkRange% 0 841 5

theorem gap271 : Verified 271 := ⟨Q271, prices271, bands271⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
