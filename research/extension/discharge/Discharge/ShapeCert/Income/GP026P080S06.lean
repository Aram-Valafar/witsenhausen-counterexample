import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP026P080

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S06

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_10 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 26 80 27068 27103 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 26 80 27104 27135 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_0 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26112 26761 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_1 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26762 26786 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_2 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26787 26806 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range510_3 : Slice (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 26 80 26807 26822 :=
    scanned GP026P080.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP026P080S06
