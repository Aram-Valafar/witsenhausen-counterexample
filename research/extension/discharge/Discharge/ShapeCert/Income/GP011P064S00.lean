import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP011P064

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP011P064S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range010_0 : Slice (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 11 64 10752 11775 :=
    scanned GP011P064.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_0 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 64 10752 10831 :=
    scanned GP011P064.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_1 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 64 10832 10899 :=
    scanned GP011P064.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_2 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 64 10900 10959 :=
    scanned GP011P064.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_3 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 64 10960 11011 :=
    scanned GP011P064.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_4 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 11 64 11012 11059 :=
    scanned GP011P064.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP011P064S00
