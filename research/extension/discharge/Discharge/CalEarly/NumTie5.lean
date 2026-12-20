import Discharge.CalEarly.NumTable

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early

open Cal Tabulate

set_option maxHeartbeats 800000000
set_option maxRecDepth 48000
set_option Elab.async false

open Lean Elab Command in
run_cmd
    let f ← `(fun j => (earlyData j).ties 5)
    verifyColumn false (fun j => (earlyData j).ties 5) f (← `(earlyScheme.tolerance)) "bound5"

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early
