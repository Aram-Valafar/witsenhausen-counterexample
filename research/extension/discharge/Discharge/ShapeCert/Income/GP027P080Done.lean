import Discharge.ShapeCert.Income.GP027P080S00
import Discharge.ShapeCert.Income.GP027P080S01
import Discharge.ShapeCert.Income.GP027P080S02
import Discharge.ShapeCert.Income.GP027P080S03
import Discharge.ShapeCert.Income.GP027P080S04
import Discharge.ShapeCert.Income.GP027P080S05
import Discharge.ShapeCert.Income.GP027P080S06
import Discharge.ShapeCert.Income.GP027P080S07
import Discharge.ShapeCert.Income.GP027P080S08
import Discharge.ShapeCert.Income.GP027P080S09
import Discharge.ShapeCert.Income.GP027P080S10
import Discharge.ShapeCert.Income.GP027P080S11
import Discharge.ShapeCert.Income.GP027P080S12
import Discharge.ShapeCert.Income.GP027P080S13
import Discharge.ShapeCert.Income.GP027P080S14
import Discharge.ShapeCert.Income.GP027P080S15
import Discharge.ShapeCert.Income.GP027P080S16
import Discharge.ShapeCert.Income.GP027P080S17

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080Done

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 27 80 :=
    GP027P080S00.range210_0

theorem paid310 : Done (Earns Charts.extra .double₂ .first false)
        .double₂ .first false 27 80 :=
    (Slice.join 27483
        (Slice.join 27303
        (Slice.join 27219
        (Slice.join 27163
        GP027P080S00.range310_0
        (Slice.join 27191
        GP027P080S00.range310_1
        GP027P080S00.range310_2))
        (Slice.join 27247
        GP027P080S00.range310_3
        (Slice.join 27275
        GP027P080S00.range310_4
        GP027P080S01.range310_5)))
        (Slice.join 27387
        (Slice.join 27331
        GP027P080S01.range310_6
        (Slice.join 27359
        GP027P080S01.range310_7
        GP027P080S01.range310_8))
        (Slice.join 27419
        GP027P080S01.range310_9
        (Slice.join 27451
        GP027P080S02.range310_10
        GP027P080S02.range310_11))))
        (Slice.join 27711
        (Slice.join 27587
        (Slice.join 27515
        GP027P080S02.range310_12
        (Slice.join 27551
        GP027P080S02.range310_13
        GP027P080S02.range310_14))
        (Slice.join 27627
        GP027P080S03.range310_15
        (Slice.join 27667
        GP027P080S03.range310_16
        GP027P080S03.range310_17)))
        (Slice.join 27867
        (Slice.join 27759
        GP027P080S03.range310_18
        (Slice.join 27811
        GP027P080S03.range310_19
        GP027P080S04.range310_20))
        (Slice.join 28007
        (Slice.join 27931
        GP027P080S04.range310_21
        GP027P080S04.range310_22)
        (Slice.join 28107
        GP027P080S04.range310_23
        GP027P080S04.range310_24)))))

theorem paid410 : Done (Earns Charts.extra .late₁ .first false)
        .late₁ .first false 27 80 :=
    (Slice.join 27467
        (Slice.join 27279
        (Slice.join 27207
        (Slice.join 27171
        GP027P080S04.range410_0
        GP027P080S05.range410_1)
        (Slice.join 27243
        GP027P080S05.range410_2
        GP027P080S05.range410_3))
        (Slice.join 27351
        (Slice.join 27315
        GP027P080S05.range410_4
        GP027P080S05.range410_5)
        (Slice.join 27387
        GP027P080S06.range410_6
        (Slice.join 27427
        GP027P080S06.range410_7
        GP027P080S06.range410_8))))
        (Slice.join 27667
        (Slice.join 27559
        (Slice.join 27511
        GP027P080S06.range410_9
        GP027P080S06.range410_10)
        (Slice.join 27611
        GP027P080S07.range410_11
        GP027P080S07.range410_12))
        (Slice.join 27807
        (Slice.join 27731
        GP027P080S07.range410_13
        GP027P080S07.range410_14)
        (Slice.join 27907
        GP027P080S07.range410_15
        (Slice.join 28111
        GP027P080S07.range410_16
        GP027P080S08.range410_17)))))

theorem paid510 : Done (Earns Charts.extra .late₂ .first false)
        .late₂ .first false 27 80 :=
    (Slice.join 27460
        (Slice.join 27291
        (Slice.join 27213
        (Slice.join 27174
        (Slice.join 27148
        GP027P080S08.range510_0
        (Slice.join 27161
        GP027P080S08.range510_1
        GP027P080S08.range510_2))
        (Slice.join 27187
        GP027P080S08.range510_3
        (Slice.join 27200
        GP027P080S08.range510_4
        GP027P080S09.range510_5)))
        (Slice.join 27252
        (Slice.join 27226
        GP027P080S09.range510_6
        (Slice.join 27239
        GP027P080S09.range510_7
        GP027P080S09.range510_8))
        (Slice.join 27265
        GP027P080S09.range510_9
        (Slice.join 27278
        GP027P080S10.range510_10
        GP027P080S10.range510_11))))
        (Slice.join 27369
        (Slice.join 27330
        (Slice.join 27304
        GP027P080S10.range510_12
        (Slice.join 27317
        GP027P080S10.range510_13
        GP027P080S10.range510_14))
        (Slice.join 27343
        GP027P080S11.range510_15
        (Slice.join 27356
        GP027P080S11.range510_16
        GP027P080S11.range510_17)))
        (Slice.join 27408
        (Slice.join 27382
        GP027P080S11.range510_18
        (Slice.join 27395
        GP027P080S11.range510_19
        GP027P080S12.range510_20))
        (Slice.join 27434
        (Slice.join 27421
        GP027P080S12.range510_21
        GP027P080S12.range510_22)
        (Slice.join 27447
        GP027P080S12.range510_23
        GP027P080S12.range510_24)))))
        (Slice.join 27629
        (Slice.join 27538
        (Slice.join 27499
        (Slice.join 27473
        GP027P080S13.range510_25
        (Slice.join 27486
        GP027P080S13.range510_26
        GP027P080S13.range510_27))
        (Slice.join 27512
        GP027P080S13.range510_28
        (Slice.join 27525
        GP027P080S13.range510_29
        GP027P080S14.range510_30)))
        (Slice.join 27577
        (Slice.join 27551
        GP027P080S14.range510_31
        (Slice.join 27564
        GP027P080S14.range510_32
        GP027P080S14.range510_33))
        (Slice.join 27603
        (Slice.join 27590
        GP027P080S14.range510_34
        GP027P080S15.range510_35)
        (Slice.join 27616
        GP027P080S15.range510_36
        GP027P080S15.range510_37))))
        (Slice.join 27707
        (Slice.join 27668
        (Slice.join 27642
        GP027P080S15.range510_38
        (Slice.join 27655
        GP027P080S15.range510_39
        GP027P080S16.range510_40))
        (Slice.join 27681
        GP027P080S16.range510_41
        (Slice.join 27694
        GP027P080S16.range510_42
        GP027P080S16.range510_43)))
        (Slice.join 27747
        (Slice.join 27720
        GP027P080S16.range510_44
        (Slice.join 27733
        GP027P080S17.range510_45
        GP027P080S17.range510_46))
        (Slice.join 27783
        (Slice.join 27763
        GP027P080S17.range510_47
        GP027P080S17.range510_48)
        (Slice.join 27809
        GP027P080S17.range510_49
        GP027P080S17.range510_50))))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP027P080Done
