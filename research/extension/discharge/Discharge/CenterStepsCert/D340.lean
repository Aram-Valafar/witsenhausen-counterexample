import Discharge.CenterStepsCert.Q340

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem bands340 : RangeOK (bandsAt Q340 340) 0 841 :=
    checkRange% 0 841 5

theorem gap340 : Verified 340 := ⟨Q340, prices340, bands340⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
