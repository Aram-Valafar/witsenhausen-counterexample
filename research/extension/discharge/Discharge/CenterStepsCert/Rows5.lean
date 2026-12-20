import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows5 : RangeOK rowAt 5 10 :=
    checkRange% 5 10 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
