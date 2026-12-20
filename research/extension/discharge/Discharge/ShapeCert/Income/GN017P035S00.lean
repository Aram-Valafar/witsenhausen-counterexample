import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN017P035

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P035S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range200_0 : Slice (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-17) 35 (-17920) (-16897) :=
    scanned GN017P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_0 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 35 (-17920) (-17897) :=
    scanned GN017P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_1 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 35 (-17896) (-17869) :=
    scanned GN017P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_2 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 35 (-17868) (-17841) :=
    scanned GN017P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_3 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 35 (-17840) (-17813) :=
    scanned GN017P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_4 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-17) 35 (-17812) (-17781) :=
    scanned GN017P035.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN017P035S00
