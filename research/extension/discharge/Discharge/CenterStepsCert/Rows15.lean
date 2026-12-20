import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows15 : RangeOK rowAt 15 20 :=
    checkRange% 15 20 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
