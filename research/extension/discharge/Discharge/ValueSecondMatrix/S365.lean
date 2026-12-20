import Discharge.ValueSecondMatrix.Chunks

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.S365

set_option maxHeartbeats 40000000
set_option maxRecDepth 8192

run_cmd Chunks.buildShard 33273 40 4

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.S365
