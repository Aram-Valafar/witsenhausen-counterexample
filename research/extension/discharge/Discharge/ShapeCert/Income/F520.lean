import Discharge.ShapeCert.Income.GP077P133Done
import Discharge.ShapeCert.Income.GP078P133Done
import Discharge.ShapeCert.Income.GP078P134Done
import Discharge.ShapeCert.Income.GP079P134Done
import Discharge.ShapeCert.Income.GP079P135Done
import Discharge.ShapeCert.Income.GP080P135Done
import Discharge.ShapeCert.Income.GP080P136Done
import Discharge.ShapeCert.Income.GP081P136Done
import Discharge.ShapeCert.Income.GP081P137Done
import Discharge.ShapeCert.Income.GP082P137Done

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.F520

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private theorem strip520P77 : RowDone Charts.extra .late₂ .second false 77 :=
    checkedRow 77 133 133 (by decide +kernel)
        (Segment.one GP077P133Done.paid520)

private theorem strip520P78 : RowDone Charts.extra .late₂ .second false 78 :=
    checkedRow 78 133 134 (by decide +kernel)
        (Segment.join 133
        (Segment.one GP078P133Done.paid520)
        (Segment.one GP078P134Done.paid520))

private theorem strip520P79 : RowDone Charts.extra .late₂ .second false 79 :=
    checkedRow 79 134 135 (by decide +kernel)
        (Segment.join 134
        (Segment.one GP079P134Done.paid520)
        (Segment.one GP079P135Done.paid520))

private theorem strip520P80 : RowDone Charts.extra .late₂ .second false 80 :=
    checkedRow 80 135 136 (by decide +kernel)
        (Segment.join 135
        (Segment.one GP080P135Done.paid520)
        (Segment.one GP080P136Done.paid520))

private theorem strip520P81 : RowDone Charts.extra .late₂ .second false 81 :=
    checkedRow 81 136 137 (by decide +kernel)
        (Segment.join 136
        (Segment.one GP081P136Done.paid520)
        (Segment.one GP081P137Done.paid520))

private theorem strip520P82 : RowDone Charts.extra .late₂ .second false 82 :=
    checkedRow 82 137 137 (by decide +kernel)
        (Segment.one GP082P137Done.paid520)

theorem frame520 : Complete Charts.extra .late₂ .second false :=
    checkedFrame 77 82 (by decide +kernel)
        (Segment.join 79
        (Segment.join 78
        (Segment.join 77
        (Segment.one strip520P77)
        (Segment.one strip520P78))
        (Segment.one strip520P79))
        (Segment.join 81
        (Segment.join 80
        (Segment.one strip520P80)
        (Segment.one strip520P81))
        (Segment.one strip520P82)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.F520
