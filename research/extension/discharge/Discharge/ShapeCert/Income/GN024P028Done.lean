import Discharge.ShapeCert.Income.GN024P028S00
import Discharge.ShapeCert.Income.GN024P028S01
import Discharge.ShapeCert.Income.GN024P028S02
import Discharge.ShapeCert.Income.GN024P028S03
import Discharge.ShapeCert.Income.GN024P028S04
import Discharge.ShapeCert.Income.GN024P028S05

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P028Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid200 : Done (Earns Charts.extra .double₁ .central false)
        .double₁ .central false (-24) 28 :=
    GN024P028S00.range200_0

theorem paid300 : Done (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-24) 28 :=
    (Slice.join (-24913)
        (Slice.join (-25009)
        (Slice.join (-25065)
        GN024P028S00.range300_0
        (Slice.join (-25037)
        GN024P028S00.range300_1
        GN024P028S00.range300_2))
        (Slice.join (-24981)
        GN024P028S00.range300_3
        (Slice.join (-24949)
        GN024P028S00.range300_4
        GN024P028S01.range300_5)))
        (Slice.join (-24785)
        (Slice.join (-24877)
        GN024P028S01.range300_6
        (Slice.join (-24833)
        GN024P028S01.range300_7
        GN024P028S01.range300_8))
        (Slice.join (-24725)
        GN024P028S01.range300_9
        (Slice.join (-24637)
        GN024P028S02.range300_10
        GN024P028S02.range300_11))))

theorem paid400 : Done (Earns Charts.extra .late₁ .central false)
        .late₁ .central false (-24) 28 :=
    (Slice.join (-24933)
        (Slice.join (-25037)
        GN024P028S02.range400_0
        (Slice.join (-24985)
        GN024P028S02.range400_1
        GN024P028S02.range400_2))
        (Slice.join (-24873)
        GN024P028S02.range400_3
        (Slice.join (-24785)
        GN024P028S03.range400_4
        GN024P028S03.range400_5)))

theorem paid500 : Done (Earns Charts.extra .late₂ .central false)
        .late₂ .central false (-24) 28 :=
    (Slice.join (-24945)
        (Slice.join (-25017)
        (Slice.join (-25065)
        GN024P028S03.range500_0
        (Slice.join (-25041)
        GN024P028S03.range500_1
        GN024P028S03.range500_2))
        (Slice.join (-24993)
        GN024P028S03.range500_3
        (Slice.join (-24969)
        GN024P028S04.range500_4
        GN024P028S04.range500_5)))
        (Slice.join (-24873)
        (Slice.join (-24921)
        GN024P028S04.range500_6
        (Slice.join (-24897)
        GN024P028S04.range500_7
        GN024P028S04.range500_8))
        (Slice.join (-24825)
        (Slice.join (-24849)
        GN024P028S05.range500_9
        GN024P028S05.range500_10)
        (Slice.join (-24796)
        GN024P028S05.range500_11
        GN024P028S05.range500_12))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN024P028Done
