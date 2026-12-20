import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN033P019

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P019S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_10 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 19 (-33940) (-33853) :=
    scanned GN033P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_11 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 19 (-33852) (-33281) :=
    scanned GN033P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_0 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-33) 19 (-34304) (-34253) :=
    scanned GN033P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_1 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-33) 19 (-34252) (-34201) :=
    scanned GN033P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_2 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-33) 19 (-34200) (-34149) :=
    scanned GN033P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_3 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-33) 19 (-34148) (-34089) :=
    scanned GN033P019.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P019S02
