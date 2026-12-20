import Discharge.CenterStepsCert.Q331

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands331 : RangeOK (bandsAt Q331 331) 0 841 :=
    checkRange% 0 841 5

theorem gap331 : Verified 331 := ⟨Q331, prices331, bands331⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
