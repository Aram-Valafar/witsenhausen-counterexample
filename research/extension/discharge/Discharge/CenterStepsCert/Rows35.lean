import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows35 : RangeOK rowAt 35 40 :=
    checkRange% 35 40 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
