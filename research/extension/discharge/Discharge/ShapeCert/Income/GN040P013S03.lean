import Discharge.ShapeCert.Income.StreamScan
import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.GN040P013

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN040P013S03

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

theorem range300_15 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-40) 13 (-40564) (-40541) :=
    scanned GN040P013.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_16 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-40) 13 (-40540) (-40517) :=
    scanned GN040P013.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_17 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-40) 13 (-40516) (-40493) :=
    scanned GN040P013.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_18 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-40) 13 (-40492) (-40469) :=
    scanned GN040P013.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

theorem range300_19 : Slice (Earns Charts.extra .double₂ .central false)
        .double₂ .central false (-40) 13 (-40468) (-40449) :=
    scanned GN040P013.valid (by
        rw [← Stream.scanFast_eq]
        decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GN040P013S03
