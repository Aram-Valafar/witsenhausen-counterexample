import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP027P081

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range510_4 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27847 27860 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_5 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27861 27873 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_6 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27874 27886 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_7 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27887 27899 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_8 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 81 27900 27912 :=
    scanned GP027P081.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P081S07
