import Discharge.ValueSecondCheb

namespace Witsenhausen.Anchor.Discharge.ValueSecondPrice.P2

set_option maxRecDepth 16000 in
set_option maxHeartbeats 20000000 in
theorem check : check_stat_band 2 = true := by decide +kernel

end Witsenhausen.Anchor.Discharge.ValueSecondPrice.P2
