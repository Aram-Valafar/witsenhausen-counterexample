import Discharge.ShapeCert.Income.GP133P190
import Discharge.ShapeCert.Income.GP133P191Done
import Discharge.ShapeCert.Income.GP133P192Done
import Discharge.ShapeCert.Income.GP133P193Done
import Discharge.ShapeCert.Income.GP133P194
import Discharge.ShapeCert.Income.GP134P190
import Discharge.ShapeCert.Income.GP134P191Done
import Discharge.ShapeCert.Income.GP134P192Done
import Discharge.ShapeCert.Income.GP134P193Done
import Discharge.ShapeCert.Income.GP134P194Done
import Discharge.ShapeCert.Income.GP134P195
import Discharge.ShapeCert.Income.GP135P191
import Discharge.ShapeCert.Income.GP135P192Done
import Discharge.ShapeCert.Income.GP135P193Done
import Discharge.ShapeCert.Income.GP135P194Done
import Discharge.ShapeCert.Income.GP135P195Done
import Discharge.ShapeCert.Income.GP135P196
import Discharge.ShapeCert.Income.GP136P192
import Discharge.ShapeCert.Income.GP136P193Done
import Discharge.ShapeCert.Income.GP136P194Done
import Discharge.ShapeCert.Income.GP136P195Done
import Discharge.ShapeCert.Income.GP136P196Done
import Discharge.ShapeCert.Income.GP136P197
import Discharge.ShapeCert.Income.GP137P193
import Discharge.ShapeCert.Income.GP137P194Done
import Discharge.ShapeCert.Income.GP137P195Done
import Discharge.ShapeCert.Income.GP137P196Done
import Discharge.ShapeCert.Income.GP137P197

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.F530

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private theorem strip530P133 : RowDone Charts.extra .late₂ .third false 133 :=
    checkedRow 133 190 194 (by decide +kernel)
        (Segment.join 192
        (Segment.join 191
        (Segment.join 190
        (Segment.one GP133P190.paid530)
        (Segment.one GP133P191Done.paid530))
        (Segment.one GP133P192Done.paid530))
        (Segment.join 193
        (Segment.one GP133P193Done.paid530)
        (Segment.one GP133P194.paid530)))

private theorem strip530P134 : RowDone Charts.extra .late₂ .third false 134 :=
    checkedRow 134 190 195 (by decide +kernel)
        (Segment.join 192
        (Segment.join 191
        (Segment.join 190
        (Segment.one GP134P190.paid530)
        (Segment.one GP134P191Done.paid530))
        (Segment.one GP134P192Done.paid530))
        (Segment.join 194
        (Segment.join 193
        (Segment.one GP134P193Done.paid530)
        (Segment.one GP134P194Done.paid530))
        (Segment.one GP134P195.paid530)))

private theorem strip530P135 : RowDone Charts.extra .late₂ .third false 135 :=
    checkedRow 135 191 196 (by decide +kernel)
        (Segment.join 193
        (Segment.join 192
        (Segment.join 191
        (Segment.one GP135P191.paid530)
        (Segment.one GP135P192Done.paid530))
        (Segment.one GP135P193Done.paid530))
        (Segment.join 195
        (Segment.join 194
        (Segment.one GP135P194Done.paid530)
        (Segment.one GP135P195Done.paid530))
        (Segment.one GP135P196.paid530)))

private theorem strip530P136 : RowDone Charts.extra .late₂ .third false 136 :=
    checkedRow 136 192 197 (by decide +kernel)
        (Segment.join 194
        (Segment.join 193
        (Segment.join 192
        (Segment.one GP136P192.paid530)
        (Segment.one GP136P193Done.paid530))
        (Segment.one GP136P194Done.paid530))
        (Segment.join 196
        (Segment.join 195
        (Segment.one GP136P195Done.paid530)
        (Segment.one GP136P196Done.paid530))
        (Segment.one GP136P197.paid530)))

private theorem strip530P137 : RowDone Charts.extra .late₂ .third false 137 :=
    checkedRow 137 193 197 (by decide +kernel)
        (Segment.join 195
        (Segment.join 194
        (Segment.join 193
        (Segment.one GP137P193.paid530)
        (Segment.one GP137P194Done.paid530))
        (Segment.one GP137P195Done.paid530))
        (Segment.join 196
        (Segment.one GP137P196Done.paid530)
        (Segment.one GP137P197.paid530)))

theorem frame530 : Complete Charts.extra .late₂ .third false :=
    checkedFrame 133 137 (by decide +kernel)
        (Segment.join 135
        (Segment.join 134
        (Segment.join 133
        (Segment.one strip530P133)
        (Segment.one strip530P134))
        (Segment.one strip530P135))
        (Segment.join 136
        (Segment.one strip530P136)
        (Segment.one strip530P137)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.F530
