import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP082P138

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P138S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 82 138 83456 84479 :=
    scanned GP082P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range030_0 : Slice (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 82 138 83456 84479 :=
    scanned GP082P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 82 138 83456 84479 :=
    scanned GP082P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range230_0 : Slice (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 82 138 83456 84479 :=
    scanned GP082P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 82 138 83456 83575 :=
    scanned GP082P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 82 138 83576 83695 :=
    scanned GP082P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 82 138 83696 83815 :=
    scanned GP082P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 82 138 83816 83935 :=
    scanned GP082P138.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP082P138S00
