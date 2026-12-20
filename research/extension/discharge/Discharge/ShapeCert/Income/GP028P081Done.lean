import Discharge.ShapeCert.Income.GP028P081S00
import Discharge.ShapeCert.Income.GP028P081S01
import Discharge.ShapeCert.Income.GP028P081S02
import Discharge.ShapeCert.Income.GP028P081S03
import Discharge.ShapeCert.Income.GP028P081S04
import Discharge.ShapeCert.Income.GP028P081S05
import Discharge.ShapeCert.Income.GP028P081S06
import Discharge.ShapeCert.Income.GP028P081S07
import Discharge.ShapeCert.Income.GP028P081S08
import Discharge.ShapeCert.Income.GP028P081S09
import Discharge.ShapeCert.Income.GP028P081S10
import Discharge.ShapeCert.Income.GP028P081S11
import Discharge.ShapeCert.Income.GP028P081S12
import Discharge.ShapeCert.Income.GP028P081S13
import Discharge.ShapeCert.Income.GP028P081S14
import Discharge.ShapeCert.Income.GP028P081S15
import Discharge.ShapeCert.Income.GP028P081S16
import Discharge.ShapeCert.Income.GP028P081S17

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 28 81 :=
    GP028P081S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 28 81 :=
    (Slice.join 28507
        (Slice.join 28327
        (Slice.join 28243
        (Slice.join 28187
        GP028P081S00.range310_0
        (Slice.join 28215
        GP028P081S00.range310_1
        GP028P081S00.range310_2))
        (Slice.join 28271
        GP028P081S00.range310_3
        (Slice.join 28299
        GP028P081S00.range310_4
        GP028P081S01.range310_5)))
        (Slice.join 28411
        (Slice.join 28355
        GP028P081S01.range310_6
        (Slice.join 28383
        GP028P081S01.range310_7
        GP028P081S01.range310_8))
        (Slice.join 28443
        GP028P081S01.range310_9
        (Slice.join 28475
        GP028P081S02.range310_10
        GP028P081S02.range310_11))))
        (Slice.join 28735
        (Slice.join 28611
        (Slice.join 28539
        GP028P081S02.range310_12
        (Slice.join 28575
        GP028P081S02.range310_13
        GP028P081S02.range310_14))
        (Slice.join 28651
        GP028P081S03.range310_15
        (Slice.join 28691
        GP028P081S03.range310_16
        GP028P081S03.range310_17)))
        (Slice.join 28891
        (Slice.join 28783
        GP028P081S03.range310_18
        (Slice.join 28835
        GP028P081S03.range310_19
        GP028P081S04.range310_20))
        (Slice.join 29031
        (Slice.join 28955
        GP028P081S04.range310_21
        GP028P081S04.range310_22)
        (Slice.join 29131
        GP028P081S04.range310_23
        GP028P081S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 28 81 :=
    (Slice.join 28491
        (Slice.join 28303
        (Slice.join 28231
        (Slice.join 28195
        GP028P081S04.range410_0
        GP028P081S05.range410_1)
        (Slice.join 28267
        GP028P081S05.range410_2
        GP028P081S05.range410_3))
        (Slice.join 28375
        (Slice.join 28339
        GP028P081S05.range410_4
        GP028P081S05.range410_5)
        (Slice.join 28411
        GP028P081S06.range410_6
        (Slice.join 28451
        GP028P081S06.range410_7
        GP028P081S06.range410_8))))
        (Slice.join 28691
        (Slice.join 28583
        (Slice.join 28535
        GP028P081S06.range410_9
        GP028P081S06.range410_10)
        (Slice.join 28635
        GP028P081S07.range410_11
        GP028P081S07.range410_12))
        (Slice.join 28831
        (Slice.join 28755
        GP028P081S07.range410_13
        GP028P081S07.range410_14)
        (Slice.join 28931
        GP028P081S07.range410_15
        (Slice.join 29135
        GP028P081S07.range410_16
        GP028P081S08.range410_17)))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 28 81 :=
    (Slice.join 28484
        (Slice.join 28315
        (Slice.join 28237
        (Slice.join 28198
        (Slice.join 28172
        GP028P081S08.range510_0
        (Slice.join 28185
        GP028P081S08.range510_1
        GP028P081S08.range510_2))
        (Slice.join 28211
        GP028P081S08.range510_3
        (Slice.join 28224
        GP028P081S08.range510_4
        GP028P081S09.range510_5)))
        (Slice.join 28276
        (Slice.join 28250
        GP028P081S09.range510_6
        (Slice.join 28263
        GP028P081S09.range510_7
        GP028P081S09.range510_8))
        (Slice.join 28289
        GP028P081S09.range510_9
        (Slice.join 28302
        GP028P081S10.range510_10
        GP028P081S10.range510_11))))
        (Slice.join 28393
        (Slice.join 28354
        (Slice.join 28328
        GP028P081S10.range510_12
        (Slice.join 28341
        GP028P081S10.range510_13
        GP028P081S10.range510_14))
        (Slice.join 28367
        GP028P081S11.range510_15
        (Slice.join 28380
        GP028P081S11.range510_16
        GP028P081S11.range510_17)))
        (Slice.join 28432
        (Slice.join 28406
        GP028P081S11.range510_18
        (Slice.join 28419
        GP028P081S11.range510_19
        GP028P081S12.range510_20))
        (Slice.join 28458
        (Slice.join 28445
        GP028P081S12.range510_21
        GP028P081S12.range510_22)
        (Slice.join 28471
        GP028P081S12.range510_23
        GP028P081S12.range510_24)))))
        (Slice.join 28653
        (Slice.join 28562
        (Slice.join 28523
        (Slice.join 28497
        GP028P081S13.range510_25
        (Slice.join 28510
        GP028P081S13.range510_26
        GP028P081S13.range510_27))
        (Slice.join 28536
        GP028P081S13.range510_28
        (Slice.join 28549
        GP028P081S13.range510_29
        GP028P081S14.range510_30)))
        (Slice.join 28601
        (Slice.join 28575
        GP028P081S14.range510_31
        (Slice.join 28588
        GP028P081S14.range510_32
        GP028P081S14.range510_33))
        (Slice.join 28627
        (Slice.join 28614
        GP028P081S14.range510_34
        GP028P081S15.range510_35)
        (Slice.join 28640
        GP028P081S15.range510_36
        GP028P081S15.range510_37))))
        (Slice.join 28731
        (Slice.join 28692
        (Slice.join 28666
        GP028P081S15.range510_38
        (Slice.join 28679
        GP028P081S15.range510_39
        GP028P081S16.range510_40))
        (Slice.join 28705
        GP028P081S16.range510_41
        (Slice.join 28718
        GP028P081S16.range510_42
        GP028P081S16.range510_43)))
        (Slice.join 28771
        (Slice.join 28744
        GP028P081S16.range510_44
        (Slice.join 28757
        GP028P081S17.range510_45
        GP028P081S17.range510_46))
        (Slice.join 28807
        (Slice.join 28787
        GP028P081S17.range510_47
        GP028P081S17.range510_48)
        (Slice.join 28833
        GP028P081S17.range510_49
        GP028P081S17.range510_50))))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP028P081Done
