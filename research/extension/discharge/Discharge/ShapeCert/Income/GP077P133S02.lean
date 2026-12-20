import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP077P133

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP077P133S02

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range420_2 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 77 133 78576 78695 :=
    scanned GP077P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_3 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 77 133 78696 78815 :=
    scanned GP077P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_4 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 77 133 78816 78935 :=
    scanned GP077P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_5 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 77 133 78936 79055 :=
    scanned GP077P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range420_6 : Slice (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 77 133 79056 79175 :=
    scanned GP077P133.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP077P133S02
