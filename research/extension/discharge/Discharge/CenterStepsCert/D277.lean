import Discharge.CenterStepsCert.Q277

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands277 : RangeOK (bandsAt Q277 277) 0 841 :=
    checkRange% 0 841 5

theorem gap277 : Verified 277 := ⟨Q277, prices277, bands277⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
