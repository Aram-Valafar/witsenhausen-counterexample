import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN026P026

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P026S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range400_4 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-26) 26 (-26920) (-26833) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range400_5 : Slice (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-26) 26 (-26832) (-26113) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_0 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-27136) (-27113) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_1 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-27112) (-27089) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_2 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-27088) (-27065) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range500_3 : Slice (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-26) 26 (-27064) (-27041) :=
    scanned GN026P026.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN026P026S03
