import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows30 : RangeOK rowAt 30 35 :=
    checkRange% 30 35 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
