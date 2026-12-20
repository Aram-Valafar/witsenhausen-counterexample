import Discharge.CalSheetNumeric

namespace Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early.S17

open Tabulate

set_option maxHeartbeats 800000000
set_option maxRecDepth 48000
set_option Elab.async false

def frame (j : Fin 2) := earlyScheme.frame (if j = 0 then 17 else 56)

run_cmd Receipt.emit (d := 1) (n := 8) frame ``frame

end Witsenhausen.Anchor.Discharge.CalSheetNumeric.Early.S17
