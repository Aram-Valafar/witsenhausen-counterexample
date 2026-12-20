import Discharge.ShapeCert.Income.GP031P085S00
import Discharge.ShapeCert.Income.GP031P085S01
import Discharge.ShapeCert.Income.GP031P085S02
import Discharge.ShapeCert.Income.GP031P085S03
import Discharge.ShapeCert.Income.GP031P085S04
import Discharge.ShapeCert.Income.GP031P085S05
import Discharge.ShapeCert.Income.GP031P085S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP031P085Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 31 85 :=
    GP031P085S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 31 85 :=
    (Slice.join 31931
        (Slice.join 31707
        (Slice.join 31511
        (Slice.join 31411
        GP031P085S00.range310_0
        GP031P085S00.range310_1)
        (Slice.join 31587
        GP031P085S00.range310_2
        (Slice.join 31651
        GP031P085S00.range310_3
        GP031P085S00.range310_4)))
        (Slice.join 31807
        (Slice.join 31759
        GP031P085S01.range310_5
        GP031P085S01.range310_6)
        (Slice.join 31851
        GP031P085S01.range310_7
        (Slice.join 31891
        GP031P085S01.range310_8
        GP031P085S01.range310_9))))
        (Slice.join 32099
        (Slice.join 32003
        (Slice.join 31967
        GP031P085S02.range310_10
        GP031P085S02.range310_11)
        (Slice.join 32035
        GP031P085S02.range310_12
        (Slice.join 32067
        GP031P085S02.range310_13
        GP031P085S02.range310_14)))
        (Slice.join 32187
        (Slice.join 32131
        GP031P085S03.range310_15
        (Slice.join 32159
        GP031P085S03.range310_16
        GP031P085S03.range310_17))
        (Slice.join 32215
        GP031P085S03.range310_18
        (Slice.join 32243
        GP031P085S03.range310_19
        GP031P085S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 31 85 :=
    (Slice.join 32015
        (Slice.join 31843
        (Slice.join 31663
        GP031P085S04.range410_0
        (Slice.join 31763
        GP031P085S04.range410_1
        GP031P085S04.range410_2))
        (Slice.join 31907
        GP031P085S04.range410_3
        (Slice.join 31963
        GP031P085S04.range410_4
        GP031P085S05.range410_5)))
        (Slice.join 32147
        (Slice.join 32063
        GP031P085S05.range410_6
        (Slice.join 32107
        GP031P085S05.range410_7
        GP031P085S05.range410_8))
        (Slice.join 32187
        GP031P085S05.range410_9
        (Slice.join 32223
        GP031P085S06.range410_10
        GP031P085S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP031P085Done
