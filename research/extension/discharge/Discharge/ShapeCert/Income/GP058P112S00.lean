import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP058P112

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP058P112S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 58 112 58880 59903 :=
    scanned GP058P112.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_0 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 58 112 58880 58999 :=
    scanned GP058P112.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_1 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 58 112 59000 59119 :=
    scanned GP058P112.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_2 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 58 112 59120 59239 :=
    scanned GP058P112.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_3 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 58 112 59240 59359 :=
    scanned GP058P112.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_4 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 58 112 59360 59479 :=
    scanned GP058P112.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP058P112S00
