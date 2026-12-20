import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q190 : CenterTable.NatTree := centerColumns% 190

theorem prices190 : RangeOK (pricesAt Q190 190) 0 144 :=
    checkRange% 0 144 2

end Witsenhausen.Anchor.Discharge.CenterStepsCert
