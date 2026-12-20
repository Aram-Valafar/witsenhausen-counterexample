import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN020P033

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN020P033S08

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_10 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-20) 33 (-20172) (-20121) :=
    scanned GN020P033.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_11 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-20) 33 (-20120) (-20069) :=
    scanned GN020P033.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_12 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-20) 33 (-20068) (-20017) :=
    scanned GN020P033.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_13 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-20) 33 (-20016) (-19969) :=
    scanned GN020P033.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN020P033S08
