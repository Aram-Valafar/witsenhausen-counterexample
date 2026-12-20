import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN023P030

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN023P030S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-23) 30 (-23504) (-23453) :=
    scanned GN023P030.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_6 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-23) 30 (-23452) (-23401) :=
    scanned GN023P030.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_7 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-23) 30 (-23400) (-23349) :=
    scanned GN023P030.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_8 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-23) 30 (-23348) (-23297) :=
    scanned GN023P030.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_9 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-23) 30 (-23296) (-23245) :=
    scanned GN023P030.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN023P030S07
