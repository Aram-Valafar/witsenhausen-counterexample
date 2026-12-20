import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP030P083

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP030P083S07

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range410_11 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 30 83 30632 30683 :=
    scanned GP030P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_12 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 30 83 30684 30739 :=
    scanned GP030P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_13 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 30 83 30740 30803 :=
    scanned GP030P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_14 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 30 83 30804 30879 :=
    scanned GP030P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_15 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 30 83 30880 30979 :=
    scanned GP030P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range410_16 : Slice (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 30 83 30980 31183 :=
    scanned GP030P083.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP030P083S07
