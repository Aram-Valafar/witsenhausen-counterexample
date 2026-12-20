import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows20 : RangeOK rowAt 20 25 :=
    checkRange% 20 25 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
