import Discharge.CenterStepsCert.Ranges

namespace Witsenhausen.Anchor.Discharge.CenterStepsCert

set_option maxHeartbeats 0
set_option maxRecDepth 8192
set_option Elab.async false

noncomputable def Q357 : CenterTable.NatTree := .leaf 0

theorem prices357 : RangeOK (pricesAt Q357 357) 0 144 :=
    checkRange% 0 144 2

theorem bands357 : RangeOK (bandsAt Q357 357) 0 841 :=
    checkRange% 0 841 5

theorem gap357 : Verified 357 := ⟨Q357, prices357, bands357⟩

end Witsenhausen.Anchor.Discharge.CenterStepsCert
