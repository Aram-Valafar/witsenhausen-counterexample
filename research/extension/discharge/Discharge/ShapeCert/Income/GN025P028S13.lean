import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN025P028

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S13

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_22 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25290) (-25267) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_23 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25266) (-25243) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_24 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25242) (-25219) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_25 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25218) (-25195) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_26 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-25) 28 (-25194) (-25171) :=
    scanned GN025P028.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN025P028S13
