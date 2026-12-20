import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

theorem sums0 : RangeOK (sumAt 0) 0 737 :=
    checkRange% 0 737 3

end Witsenhausen.Anchor.Discharge.CenterStepsCert
