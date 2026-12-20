import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN019P034

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN019P034S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-19) 34 (-19408) (-19357) :=
    scanned GN019P034.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_6 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-19) 34 (-19356) (-19305) :=
    scanned GN019P034.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_7 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-19) 34 (-19304) (-19253) :=
    scanned GN019P034.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_8 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-19) 34 (-19252) (-19201) :=
    scanned GN019P034.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_9 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-19) 34 (-19200) (-19149) :=
    scanned GN019P034.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN019P034S07
