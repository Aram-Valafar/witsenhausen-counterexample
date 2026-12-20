import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN013P040

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_5 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-13) 40 (-12884) (-12825) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_6 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-13) 40 (-12824) (-12801) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range200_0 : Slice (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-13) 40 (-13824) (-12801) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_0 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13824) (-13657) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_1 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13656) (-13585) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_2 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13584) (-13529) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_3 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-13) 40 (-13528) (-13485) :=
    scanned GN013P040.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN013P040S01
