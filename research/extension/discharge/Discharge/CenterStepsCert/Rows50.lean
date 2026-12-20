import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows50 : RangeOK rowAt 50 55 :=
    checkRange% 50 55 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
