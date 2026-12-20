import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP047P102

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP047P102S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 47 102 47616 48639 :=
    scanned GP047P102.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_0 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 47 102 47616 47847 :=
    scanned GP047P102.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_1 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 47 102 47848 48015 :=
    scanned GP047P102.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_2 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 47 102 48016 48151 :=
    scanned GP047P102.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_3 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 47 102 48152 48271 :=
    scanned GP047P102.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_4 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 47 102 48272 48391 :=
    scanned GP047P102.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP047P102S00
