import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN033P020

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P020S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_5 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33924) (-33889) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_6 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33888) (-33857) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_7 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33856) (-33825) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_8 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33824) (-33797) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_9 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-33) 20 (-33796) (-33769) :=
    scanned GN033P020.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN033P020S01
