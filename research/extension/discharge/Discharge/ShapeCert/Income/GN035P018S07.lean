import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN035P018

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35792) (-35741) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_6 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35740) (-35689) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_7 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35688) (-35637) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_8 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35636) (-35585) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_9 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-35) 18 (-35584) (-35533) :=
    scanned GN035P018.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN035P018S07
