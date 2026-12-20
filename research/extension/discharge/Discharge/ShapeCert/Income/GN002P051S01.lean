import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN002P051

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN002P051S01

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range110_5 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-2) 51 (-2252) (-2209) :=
    scanned GN002P051.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_6 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-2) 51 (-2208) (-2169) :=
    scanned GN002P051.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_7 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-2) 51 (-2168) (-2129) :=
    scanned GN002P051.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_8 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-2) 51 (-2128) (-2093) :=
    scanned GN002P051.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range110_9 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false (-2) 51 (-2092) (-2057) :=
    scanned GN002P051.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN002P051S01
