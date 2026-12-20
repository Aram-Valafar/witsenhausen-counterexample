import Discharge.ShapeCert.Income.GP025P078S00
import Discharge.ShapeCert.Income.GP025P078S01
import Discharge.ShapeCert.Income.GP025P078S02
import Discharge.ShapeCert.Income.GP025P078S03
import Discharge.ShapeCert.Income.GP025P078S04
import Discharge.ShapeCert.Income.GP025P078S05
import Discharge.ShapeCert.Income.GP025P078S06
import Discharge.ShapeCert.Income.GP025P078S07
import Discharge.ShapeCert.Income.GP025P078S08
import Discharge.ShapeCert.Income.GP025P078S09
import Discharge.ShapeCert.Income.GP025P078S10
import Discharge.ShapeCert.Income.GP025P078S11
import Discharge.ShapeCert.Income.GP025P078S12
import Discharge.ShapeCert.Income.GP025P078S13
import Discharge.ShapeCert.Income.GP025P078S14
import Discharge.ShapeCert.Income.GP025P078S15
import Discharge.ShapeCert.Income.GP025P078S16
import Discharge.ShapeCert.Income.GP025P078S17

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 25 78 :=
    GP025P078S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 25 78 :=
    (Slice.join 25435
        (Slice.join 25255
        (Slice.join 25171
        (Slice.join 25115
        GP025P078S00.range310_0
        (Slice.join 25143
        GP025P078S00.range310_1
        GP025P078S00.range310_2))
        (Slice.join 25199
        GP025P078S00.range310_3
        (Slice.join 25227
        GP025P078S00.range310_4
        GP025P078S01.range310_5)))
        (Slice.join 25339
        (Slice.join 25283
        GP025P078S01.range310_6
        (Slice.join 25311
        GP025P078S01.range310_7
        GP025P078S01.range310_8))
        (Slice.join 25371
        GP025P078S01.range310_9
        (Slice.join 25403
        GP025P078S02.range310_10
        GP025P078S02.range310_11))))
        (Slice.join 25663
        (Slice.join 25539
        (Slice.join 25467
        GP025P078S02.range310_12
        (Slice.join 25503
        GP025P078S02.range310_13
        GP025P078S02.range310_14))
        (Slice.join 25579
        GP025P078S03.range310_15
        (Slice.join 25619
        GP025P078S03.range310_16
        GP025P078S03.range310_17)))
        (Slice.join 25819
        (Slice.join 25711
        GP025P078S03.range310_18
        (Slice.join 25763
        GP025P078S03.range310_19
        GP025P078S04.range310_20))
        (Slice.join 25959
        (Slice.join 25883
        GP025P078S04.range310_21
        GP025P078S04.range310_22)
        (Slice.join 26059
        GP025P078S04.range310_23
        GP025P078S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 25 78 :=
    (Slice.join 25419
        (Slice.join 25231
        (Slice.join 25159
        (Slice.join 25123
        GP025P078S04.range410_0
        GP025P078S05.range410_1)
        (Slice.join 25195
        GP025P078S05.range410_2
        GP025P078S05.range410_3))
        (Slice.join 25303
        (Slice.join 25267
        GP025P078S05.range410_4
        GP025P078S05.range410_5)
        (Slice.join 25339
        GP025P078S06.range410_6
        (Slice.join 25379
        GP025P078S06.range410_7
        GP025P078S06.range410_8))))
        (Slice.join 25619
        (Slice.join 25511
        (Slice.join 25463
        GP025P078S06.range410_9
        GP025P078S06.range410_10)
        (Slice.join 25563
        GP025P078S07.range410_11
        GP025P078S07.range410_12))
        (Slice.join 25759
        (Slice.join 25683
        GP025P078S07.range410_13
        GP025P078S07.range410_14)
        (Slice.join 25859
        GP025P078S07.range410_15
        (Slice.join 26063
        GP025P078S07.range410_16
        GP025P078S08.range410_17)))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 25 78 :=
    (Slice.join 25412
        (Slice.join 25243
        (Slice.join 25165
        (Slice.join 25126
        (Slice.join 25100
        GP025P078S08.range510_0
        (Slice.join 25113
        GP025P078S08.range510_1
        GP025P078S08.range510_2))
        (Slice.join 25139
        GP025P078S08.range510_3
        (Slice.join 25152
        GP025P078S08.range510_4
        GP025P078S09.range510_5)))
        (Slice.join 25204
        (Slice.join 25178
        GP025P078S09.range510_6
        (Slice.join 25191
        GP025P078S09.range510_7
        GP025P078S09.range510_8))
        (Slice.join 25217
        GP025P078S09.range510_9
        (Slice.join 25230
        GP025P078S10.range510_10
        GP025P078S10.range510_11))))
        (Slice.join 25321
        (Slice.join 25282
        (Slice.join 25256
        GP025P078S10.range510_12
        (Slice.join 25269
        GP025P078S10.range510_13
        GP025P078S10.range510_14))
        (Slice.join 25295
        GP025P078S11.range510_15
        (Slice.join 25308
        GP025P078S11.range510_16
        GP025P078S11.range510_17)))
        (Slice.join 25360
        (Slice.join 25334
        GP025P078S11.range510_18
        (Slice.join 25347
        GP025P078S11.range510_19
        GP025P078S12.range510_20))
        (Slice.join 25386
        (Slice.join 25373
        GP025P078S12.range510_21
        GP025P078S12.range510_22)
        (Slice.join 25399
        GP025P078S12.range510_23
        GP025P078S12.range510_24)))))
        (Slice.join 25581
        (Slice.join 25490
        (Slice.join 25451
        (Slice.join 25425
        GP025P078S13.range510_25
        (Slice.join 25438
        GP025P078S13.range510_26
        GP025P078S13.range510_27))
        (Slice.join 25464
        GP025P078S13.range510_28
        (Slice.join 25477
        GP025P078S13.range510_29
        GP025P078S14.range510_30)))
        (Slice.join 25529
        (Slice.join 25503
        GP025P078S14.range510_31
        (Slice.join 25516
        GP025P078S14.range510_32
        GP025P078S14.range510_33))
        (Slice.join 25555
        (Slice.join 25542
        GP025P078S14.range510_34
        GP025P078S15.range510_35)
        (Slice.join 25568
        GP025P078S15.range510_36
        GP025P078S15.range510_37))))
        (Slice.join 25659
        (Slice.join 25620
        (Slice.join 25594
        GP025P078S15.range510_38
        (Slice.join 25607
        GP025P078S15.range510_39
        GP025P078S16.range510_40))
        (Slice.join 25633
        GP025P078S16.range510_41
        (Slice.join 25646
        GP025P078S16.range510_42
        GP025P078S16.range510_43)))
        (Slice.join 25699
        (Slice.join 25672
        GP025P078S16.range510_44
        (Slice.join 25685
        GP025P078S17.range510_45
        GP025P078S17.range510_46))
        (Slice.join 25735
        (Slice.join 25715
        GP025P078S17.range510_47
        GP025P078S17.range510_48)
        (Slice.join 25761
        GP025P078S17.range510_49
        GP025P078S17.range510_50))))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP025P078Done
