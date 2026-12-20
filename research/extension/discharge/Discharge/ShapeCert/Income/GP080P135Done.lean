import Discharge.ShapeCert.Income.GP080P135S00
import Discharge.ShapeCert.Income.GP080P135S01
import Discharge.ShapeCert.Income.GP080P135S02
import Discharge.ShapeCert.Income.GP080P135S03
import Discharge.ShapeCert.Income.GP080P135S04
import Discharge.ShapeCert.Income.GP080P135S05
import Discharge.ShapeCert.Income.GP080P135S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P135Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 80 135 :=
    GP080P135S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 80 135 :=
    GP080P135S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 80 135 :=
    GP080P135S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 80 135 :=
    GP080P135S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 80 135 :=
    (Slice.join 81887
        (Slice.join 81647
        (Slice.join 81527
        GP080P135S00.range320_0
        GP080P135S00.range320_1)
        (Slice.join 81767
        GP080P135S00.range320_2
        GP080P135S00.range320_3))
        (Slice.join 82127
        (Slice.join 82007
        GP080P135S01.range320_4
        GP080P135S01.range320_5)
        (Slice.join 82247
        GP080P135S01.range320_6
        (Slice.join 82367
        GP080P135S01.range320_7
        GP080P135S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 80 135 :=
    (Slice.join 81887
        (Slice.join 81647
        (Slice.join 81527
        GP080P135S01.range420_0
        GP080P135S02.range420_1)
        (Slice.join 81767
        GP080P135S02.range420_2
        GP080P135S02.range420_3))
        (Slice.join 82127
        (Slice.join 82007
        GP080P135S02.range420_4
        GP080P135S02.range420_5)
        (Slice.join 82247
        GP080P135S03.range420_6
        (Slice.join 82367
        GP080P135S03.range420_7
        GP080P135S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 80 135 :=
    (Slice.join 81785
        (Slice.join 81575
        (Slice.join 81491
        (Slice.join 81449
        GP080P135S03.range520_0
        GP080P135S03.range520_1)
        (Slice.join 81533
        GP080P135S03.range520_2
        GP080P135S04.range520_3))
        (Slice.join 81659
        (Slice.join 81617
        GP080P135S04.range520_4
        GP080P135S04.range520_5)
        (Slice.join 81701
        GP080P135S04.range520_6
        (Slice.join 81743
        GP080P135S04.range520_7
        GP080P135S04.range520_8))))
        (Slice.join 81953
        (Slice.join 81869
        (Slice.join 81827
        GP080P135S05.range520_9
        GP080P135S05.range520_10)
        (Slice.join 81911
        GP080P135S05.range520_11
        GP080P135S05.range520_12))
        (Slice.join 82047
        (Slice.join 81997
        GP080P135S05.range520_13
        GP080P135S05.range520_14)
        (Slice.join 82109
        GP080P135S06.range520_15
        (Slice.join 82197
        GP080P135S06.range520_16
        GP080P135S06.range520_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP080P135Done
