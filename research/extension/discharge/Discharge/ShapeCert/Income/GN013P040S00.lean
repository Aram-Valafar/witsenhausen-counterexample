import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN013P040

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range010_0 : Slice (Earns Charts.extra .split₁ .first false)
        .split₁ .first false (-13) 40 (-13824) (-12801) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_0 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-13) 40 (-13824) (-13125) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_1 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-13) 40 (-13124) (-13065) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_2 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-13) 40 (-13064) (-13005) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_3 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-13) 40 (-13004) (-12945) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_4 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-13) 40 (-12944) (-12885) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S00
