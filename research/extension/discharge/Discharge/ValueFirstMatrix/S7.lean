import Discharge.ValueFirstMatrix.SiteEval

namespace Witsenhausen.Anchor.Discharge.ValueFirstMatrix.S7

set_option maxHeartbeats 40000000
set_option maxRecDepth 8192

run_cmd Chunks.buildShard 5881 840 16

end Witsenhausen.Anchor.Discharge.ValueFirstMatrix.S7
