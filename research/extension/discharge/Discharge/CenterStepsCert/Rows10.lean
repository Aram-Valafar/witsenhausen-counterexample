import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows10 : RangeOK rowAt 10 15 :=
    checkRange% 10 15 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
