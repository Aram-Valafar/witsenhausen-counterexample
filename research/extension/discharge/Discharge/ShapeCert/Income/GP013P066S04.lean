import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP013P066

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P066S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_13 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13380 13427 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_14 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13428 13479 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_15 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13480 13535 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_16 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13536 13599 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_17 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13600 13679 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_18 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13680 13783 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P066S04
