import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN035P018

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range200_0 : Slice (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-35) 18 (-36352) (-35329) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_0 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-35) 18 (-36352) (-36185) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_1 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-35) 18 (-36184) (-36113) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_2 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-35) 18 (-36112) (-36057) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_3 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-35) 18 (-36056) (-36013) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_4 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-35) 18 (-36012) (-35973) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018S00
