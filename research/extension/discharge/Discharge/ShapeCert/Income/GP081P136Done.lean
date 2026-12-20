import Discharge.ShapeCert.Income.GP081P136S00
import Discharge.ShapeCert.Income.GP081P136S01
import Discharge.ShapeCert.Income.GP081P136S02
import Discharge.ShapeCert.Income.GP081P136S03
import Discharge.ShapeCert.Income.GP081P136S04
import Discharge.ShapeCert.Income.GP081P136S05
import Discharge.ShapeCert.Income.GP081P136S06

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P136Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 81 136 :=
    GP081P136S00.range020_0

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 81 136 :=
    GP081P136S00.range030_0

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 81 136 :=
    GP081P136S00.range220_0

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 81 136 :=
    GP081P136S00.range230_0

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 81 136 :=
    (Slice.join 82911
        (Slice.join 82671
        (Slice.join 82551
        GP081P136S00.range320_0
        GP081P136S00.range320_1)
        (Slice.join 82791
        GP081P136S00.range320_2
        GP081P136S00.range320_3))
        (Slice.join 83151
        (Slice.join 83031
        GP081P136S01.range320_4
        GP081P136S01.range320_5)
        (Slice.join 83271
        GP081P136S01.range320_6
        (Slice.join 83391
        GP081P136S01.range320_7
        GP081P136S01.range320_8))))

theorem paid420 : Done (Earns Charts.extra .late₁ .second false)
        .late₁ .second false 81 136 :=
    (Slice.join 82911
        (Slice.join 82671
        (Slice.join 82551
        GP081P136S01.range420_0
        GP081P136S02.range420_1)
        (Slice.join 82791
        GP081P136S02.range420_2
        GP081P136S02.range420_3))
        (Slice.join 83151
        (Slice.join 83031
        GP081P136S02.range420_4
        GP081P136S02.range420_5)
        (Slice.join 83271
        GP081P136S03.range420_6
        (Slice.join 83391
        GP081P136S03.range420_7
        GP081P136S03.range420_8))))

theorem paid520 : Done (Earns Charts.extra .late₂ .second false)
        .late₂ .second false 81 136 :=
    (Slice.join 82809
        (Slice.join 82599
        (Slice.join 82515
        (Slice.join 82473
        GP081P136S03.range520_0
        GP081P136S03.range520_1)
        (Slice.join 82557
        GP081P136S03.range520_2
        GP081P136S04.range520_3))
        (Slice.join 82683
        (Slice.join 82641
        GP081P136S04.range520_4
        GP081P136S04.range520_5)
        (Slice.join 82725
        GP081P136S04.range520_6
        (Slice.join 82767
        GP081P136S04.range520_7
        GP081P136S04.range520_8))))
        (Slice.join 82977
        (Slice.join 82893
        (Slice.join 82851
        GP081P136S05.range520_9
        GP081P136S05.range520_10)
        (Slice.join 82935
        GP081P136S05.range520_11
        GP081P136S05.range520_12))
        (Slice.join 83071
        (Slice.join 83021
        GP081P136S05.range520_13
        GP081P136S05.range520_14)
        (Slice.join 83133
        GP081P136S06.range520_15
        (Slice.join 83221
        GP081P136S06.range520_16
        GP081P136S06.range520_17)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP081P136Done
