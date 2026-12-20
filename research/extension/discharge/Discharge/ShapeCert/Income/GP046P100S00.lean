import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP046P100

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP046P100S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 46 100 46592 47615 :=
    scanned GP046P100.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_0 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 46 100 46592 46711 :=
    scanned GP046P100.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_1 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 46 100 46712 46831 :=
    scanned GP046P100.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_2 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 46 100 46832 46951 :=
    scanned GP046P100.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_3 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 46 100 46952 47071 :=
    scanned GP046P100.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_4 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 46 100 47072 47191 :=
    scanned GP046P100.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP046P100S00
