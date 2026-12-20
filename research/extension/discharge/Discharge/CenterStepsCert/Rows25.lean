import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem rows25 : RangeOK rowAt 25 30 :=
    checkRange% 25 30 1

end Witsenhausen.Anchor.Discharge.CenterStepsCert
