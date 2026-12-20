import Discharge.ShapeCert.Income.GN029P024Done
import Discharge.ShapeCert.Income.GN028P024Done
import Discharge.ShapeCert.Income.GN028P025Done
import Discharge.ShapeCert.Income.GN027P025Done
import Discharge.ShapeCert.Income.GN027P026Done
import Discharge.ShapeCert.Income.GN026P026Done
import Discharge.ShapeCert.Income.GN026P027Done
import Discharge.ShapeCert.Income.GN025P027Done
import Discharge.ShapeCert.Income.GN025P028Done
import Discharge.ShapeCert.Income.GN024P028Done
import Discharge.ShapeCert.Income.GN024P029Done

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.F500

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private theorem strip500N29 : RowDone Charts.extra .late₂ .central false (-29) :=
    checkedRow (-29) 24 24 (by decide +kernel)
        (Segment.one GN029P024Done.paid500)

private theorem strip500N28 : RowDone Charts.extra .late₂ .central false (-28) :=
    checkedRow (-28) 24 25 (by decide +kernel)
        (Segment.join 24
        (Segment.one GN028P024Done.paid500)
        (Segment.one GN028P025Done.paid500))

private theorem strip500N27 : RowDone Charts.extra .late₂ .central false (-27) :=
    checkedRow (-27) 25 26 (by decide +kernel)
        (Segment.join 25
        (Segment.one GN027P025Done.paid500)
        (Segment.one GN027P026Done.paid500))

private theorem strip500N26 : RowDone Charts.extra .late₂ .central false (-26) :=
    checkedRow (-26) 26 27 (by decide +kernel)
        (Segment.join 26
        (Segment.one GN026P026Done.paid500)
        (Segment.one GN026P027Done.paid500))

private theorem strip500N25 : RowDone Charts.extra .late₂ .central false (-25) :=
    checkedRow (-25) 27 28 (by decide +kernel)
        (Segment.join 27
        (Segment.one GN025P027Done.paid500)
        (Segment.one GN025P028Done.paid500))

private theorem strip500N24 : RowDone Charts.extra .late₂ .central false (-24) :=
    checkedRow (-24) 28 29 (by decide +kernel)
        (Segment.join 28
        (Segment.one GN024P028Done.paid500)
        (Segment.one GN024P029Done.paid500))

theorem frame500 : Complete Charts.extra .late₂ .central false :=
    checkedFrame (-29) (-24) (by decide +kernel)
        (Segment.join (-27)
        (Segment.join (-28)
        (Segment.join (-29)
        (Segment.one strip500N29)
        (Segment.one strip500N28))
        (Segment.one strip500N27))
        (Segment.join (-25)
        (Segment.join (-26)
        (Segment.one strip500N26)
        (Segment.one strip500N25))
        (Segment.one strip500N24)))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.F500
