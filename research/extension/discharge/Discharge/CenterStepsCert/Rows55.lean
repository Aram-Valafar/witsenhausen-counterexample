import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows55 : RangeOK rowAt 55 58 :=
    checkRange% 55 58 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
