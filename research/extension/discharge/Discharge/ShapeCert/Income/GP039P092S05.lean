import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP039P092

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P092S05

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_1 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 39 92 39460 39495 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_2 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 39 92 39496 39531 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_3 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 39 92 39532 39567 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_4 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 39 92 39568 39603 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_5 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 39 92 39604 39639 :=
    scanned GP039P092.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP039P092S05
