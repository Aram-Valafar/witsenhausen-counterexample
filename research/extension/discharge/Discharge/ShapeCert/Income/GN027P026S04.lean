import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S04

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_20 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-27) 26 (-27384) (-27361) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_21 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-27) 26 (-27360) (-27337) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_22 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-27) 26 (-27336) (-27313) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_23 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-27) 26 (-27312) (-27289) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_24 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-27) 26 (-27288) (-27265) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S04
