import Discharge.CenterStepsCert.Q242

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands242 : RangeOK (bandsAt Q242 242) 0 841 :=
    checkRange% 0 841 5

theorem gap242 : Verified 242 := ⟨Q242, prices242, bands242⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
