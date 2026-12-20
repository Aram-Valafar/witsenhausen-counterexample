import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows0 : RangeOK rowAt 0 5 :=
    checkRange% 0 5 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
