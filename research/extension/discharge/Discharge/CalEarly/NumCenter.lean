import Discharge.CalEarly.NumTable

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early

open Cal Tabulate

set_option maxHeartbeats 800000000
set_option maxRecDepth 48000
set_option Elab.async false

open Lean Elab Command in
run_cmd
    let c := fun i => Tabulate.gap (earlyData i) (earlyScheme.frame i)
        (place (m:=3) false 0) (place (m:=3) true 0)
    let f ← `(fun i => Tabulate.gap (earlyData i) (earlyScheme.frame i)
        (place (m:=3) false 0) (place (m:=3) true 0))
    verifyColumn false c f (← `(earlyScheme.tolerance)) "center"

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early
