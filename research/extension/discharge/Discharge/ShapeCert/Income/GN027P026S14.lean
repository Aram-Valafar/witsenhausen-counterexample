import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN027P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S14

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range500_27 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27218) (-27195) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_28 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27194) (-27171) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_29 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27170) (-27147) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_30 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-27) 26 (-27146) (-27137) :=
    scanned GN027P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN027P026S14
