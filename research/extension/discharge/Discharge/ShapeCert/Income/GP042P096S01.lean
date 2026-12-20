import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP042P096

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP042P096S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range120_5 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 42 96 43096 43215 :=
    scanned GP042P096.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_6 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 42 96 43216 43351 :=
    scanned GP042P096.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_7 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 42 96 43352 43511 :=
    scanned GP042P096.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range120_8 : Slice (Earns Charts.extra .split₂ .second false)
        .split₂ .second false 42 96 43512 43519 :=
    scanned GP042P096.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 42 96 42496 43519 :=
    scanned GP042P096.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP042P096S01
