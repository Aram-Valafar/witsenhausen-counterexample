import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP020P073

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P073S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range010_0 : Slice (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 20 73 19968 20991 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range210_0 : Slice (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 20 73 19968 20991 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_0 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 20 73 19968 19995 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_1 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 20 73 19996 20023 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_2 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 20 73 20024 20051 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_3 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 20 73 20052 20079 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range310_4 : Slice (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 20 73 20080 20107 :=
    scanned GP020P073.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP020P073S00
