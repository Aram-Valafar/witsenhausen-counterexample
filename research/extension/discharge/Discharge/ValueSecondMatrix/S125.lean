import Discharge.ValueSecondMatrix.Chunks

namespace Witsenhausen.Anchor.Discharge.ValueSecondMatrix.S125

set_option maxHeartbeats 40000000
set_option maxRecDepth 8192

run_cmd Chunks.buildShard 20001 160 16

end Witsenhausen.Anchor.Discharge.ValueSecondMatrix.S125
