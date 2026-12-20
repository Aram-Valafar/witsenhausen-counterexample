import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows45 : RangeOK rowAt 45 50 :=
    checkRange% 45 50 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
