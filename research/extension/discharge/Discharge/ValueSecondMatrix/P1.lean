import Discharge.ValueSecondCheb

namespace Witsenhausen.Anchor.Discharge.ValueSecondPrice.P1

set_option maxRecDepth 16000 in
set_option maxHeartbeats 20000000 in
theorem check : check_stat_band 1 = true := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondPrice.P1
