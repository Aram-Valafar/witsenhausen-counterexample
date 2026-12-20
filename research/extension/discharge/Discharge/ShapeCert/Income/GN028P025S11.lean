import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN028P025

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S11

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_12 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28602) (-28579) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_13 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28578) (-28555) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_14 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28554) (-28531) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_15 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28530) (-28507) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_16 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-28) 25 (-28506) (-28483) :=
    scanned GN028P025.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN028P025S11
