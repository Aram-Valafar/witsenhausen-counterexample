import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GP091P148

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP091P148S00

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range020_0 : Slice (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 91 148 92672 93695 :=
    scanned GP091P148.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range030_0 : Slice (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 91 148 92672 93695 :=
    scanned GP091P148.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range220_0 : Slice (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 91 148 92672 93695 :=
    scanned GP091P148.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range230_0 : Slice (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 91 148 92672 93695 :=
    scanned GP091P148.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_0 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 91 148 92672 92791 :=
    scanned GP091P148.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_1 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 91 148 92792 92911 :=
    scanned GP091P148.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_2 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 91 148 92912 93031 :=
    scanned GP091P148.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range320_3 : Slice (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 91 148 93032 93151 :=
    scanned GP091P148.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP091P148S00
