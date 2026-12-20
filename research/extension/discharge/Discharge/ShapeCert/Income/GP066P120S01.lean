import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP066P120

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P120S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 66 120 67072 67391 :=
    scanned GP066P120.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 66 120 67392 67583 :=
    scanned GP066P120.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 66 120 67584 67775 :=
    scanned GP066P120.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 66 120 67776 67967 :=
    scanned GP066P120.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_4 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 66 120 67968 68095 :=
    scanned GP066P120.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP066P120S01
