import Discharge.CenterStepsCert.Q346

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands346 : RangeOK (bandsAt Q346 346) 0 841 :=
    checkRange% 0 841 5

theorem gap346 : Verified 346 := ⟨Q346, prices346, bands346⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
