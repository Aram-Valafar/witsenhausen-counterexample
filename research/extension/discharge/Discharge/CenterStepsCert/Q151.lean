import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q151 : CenterTable.NatTree := centerColumns% 151

theorem prices151 : RangeOK (pricesAt Q151 151) 0 144 :=
    checkRange% 0 144 2

end Witsenhausen.Anchor.Discharge.CenterStepsCert
