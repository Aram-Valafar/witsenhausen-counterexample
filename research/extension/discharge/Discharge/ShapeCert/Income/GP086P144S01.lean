import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP086P144

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP086P144S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 86 144 88440 88559 :=
    scanned GP086P144.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_5 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 86 144 88560 88575 :=
    scanned GP086P144.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_0 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 86 144 87552 88575 :=
    scanned GP086P144.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP086P144S01
