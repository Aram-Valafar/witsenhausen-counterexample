import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP093P151

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP093P151S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 151 95608 95727 :=
    scanned GP093P151.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 93 151 95728 95743 :=
    scanned GP093P151.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP093P151S01
