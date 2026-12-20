import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_24 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 28108 28120 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_25 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 28121 28133 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_26 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 28134 28146 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_27 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 28147 28159 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081S11
