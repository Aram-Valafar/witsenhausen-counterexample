import Discharge.ShapeCert.Income.GP024P077Done
import Discharge.ShapeCert.Income.GP024P078Done
import Discharge.ShapeCert.Income.GP025P078Done
import Discharge.ShapeCert.Income.GP025P079Done
import Discharge.ShapeCert.Income.GP026P079Done
import Discharge.ShapeCert.Income.GP026P080Done
import Discharge.ShapeCert.Income.GP027P080Done
import Discharge.ShapeCert.Income.GP027P081Done
import Discharge.ShapeCert.Income.GP028P081Done
import Discharge.ShapeCert.Income.GP028P082Done
import Discharge.ShapeCert.Income.GP029P082Done

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.F510

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private theorem strip510P24 : RowDone Charts.extra .late₂ .first false 24 :=
    checkedRow 24 77 78 (by decide +kernel)
        (Segment.join 77
        (Segment.one GP024P077Done.paid510)
        (Segment.one GP024P078Done.paid510))

private theorem strip510P25 : RowDone Charts.extra .late₂ .first false 25 :=
    checkedRow 25 78 79 (by decide +kernel)
        (Segment.join 78
        (Segment.one GP025P078Done.paid510)
        (Segment.one GP025P079Done.paid510))

private theorem strip510P26 : RowDone Charts.extra .late₂ .first false 26 :=
    checkedRow 26 79 80 (by decide +kernel)
        (Segment.join 79
        (Segment.one GP026P079Done.paid510)
        (Segment.one GP026P080Done.paid510))

private theorem strip510P27 : RowDone Charts.extra .late₂ .first false 27 :=
    checkedRow 27 80 81 (by decide +kernel)
        (Segment.join 80
        (Segment.one GP027P080Done.paid510)
        (Segment.one GP027P081Done.paid510))

private theorem strip510P28 : RowDone Charts.extra .late₂ .first false 28 :=
    checkedRow 28 81 82 (by decide +kernel)
        (Segment.join 81
        (Segment.one GP028P081Done.paid510)
        (Segment.one GP028P082Done.paid510))

private theorem strip510P29 : RowDone Charts.extra .late₂ .first false 29 :=
    checkedRow 29 82 82 (by decide +kernel)
        (Segment.one GP029P082Done.paid510)

theorem frame510 : Complete Charts.extra .late₂ .first false :=
    checkedFrame 24 29 (by decide +kernel)
        (Segment.join 26
        (Segment.join 25
        (Segment.join 24
        (Segment.one strip510P24)
        (Segment.one strip510P25))
        (Segment.one strip510P26))
        (Segment.join 28
        (Segment.join 27
        (Segment.one strip510P27)
        (Segment.one strip510P28))
        (Segment.one strip510P29)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.F510
