import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP013P066

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P066S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range310_8 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13184 13219 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_9 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13220 13255 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_10 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13256 13295 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_11 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13296 13335 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_12 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 13 66 13336 13379 :=
    scanned GP013P066.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP013P066S03
