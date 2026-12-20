import Discharge.ShapeCert.Income.GP034P088S00
import Discharge.ShapeCert.Income.GP034P088S01
import Discharge.ShapeCert.Income.GP034P088S02
import Discharge.ShapeCert.Income.GP034P088S03
import Discharge.ShapeCert.Income.GP034P088S04
import Discharge.ShapeCert.Income.GP034P088S05
import Discharge.ShapeCert.Income.GP034P088S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P088Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 34 88 :=
    GP034P088S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 34 88 :=
    (Slice.join 35003
        (Slice.join 34779
        (Slice.join 34583
        (Slice.join 34483
        GP034P088S00.range310_0
        GP034P088S00.range310_1)
        (Slice.join 34659
        GP034P088S00.range310_2
        (Slice.join 34723
        GP034P088S00.range310_3
        GP034P088S00.range310_4)))
        (Slice.join 34879
        (Slice.join 34831
        GP034P088S01.range310_5
        GP034P088S01.range310_6)
        (Slice.join 34923
        GP034P088S01.range310_7
        (Slice.join 34963
        GP034P088S01.range310_8
        GP034P088S01.range310_9))))
        (Slice.join 35171
        (Slice.join 35075
        (Slice.join 35039
        GP034P088S02.range310_10
        GP034P088S02.range310_11)
        (Slice.join 35107
        GP034P088S02.range310_12
        (Slice.join 35139
        GP034P088S02.range310_13
        GP034P088S02.range310_14)))
        (Slice.join 35259
        (Slice.join 35203
        GP034P088S03.range310_15
        (Slice.join 35231
        GP034P088S03.range310_16
        GP034P088S03.range310_17))
        (Slice.join 35287
        GP034P088S03.range310_18
        (Slice.join 35315
        GP034P088S03.range310_19
        GP034P088S04.range310_20)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 34 88 :=
    (Slice.join 35087
        (Slice.join 34915
        (Slice.join 34735
        GP034P088S04.range410_0
        (Slice.join 34835
        GP034P088S04.range410_1
        GP034P088S04.range410_2))
        (Slice.join 34979
        GP034P088S04.range410_3
        (Slice.join 35035
        GP034P088S04.range410_4
        GP034P088S05.range410_5)))
        (Slice.join 35219
        (Slice.join 35135
        GP034P088S05.range410_6
        (Slice.join 35179
        GP034P088S05.range410_7
        GP034P088S05.range410_8))
        (Slice.join 35259
        GP034P088S05.range410_9
        (Slice.join 35295
        GP034P088S06.range410_10
        GP034P088S06.range410_11))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP034P088Done
