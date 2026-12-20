import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP094P151

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP094P151S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 94 151 96104 96223 :=
    scanned GP094P151.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 94 151 96224 96767 :=
    scanned GP094P151.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP094P151S01
