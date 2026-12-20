import Discharge.CalEarly.P0Z0Ok
import Discharge.CalEarly.P0Z1Ok
import Discharge.CalEarly.P0Z2Ok
import Discharge.CalEarly.P0Z3Ok
import Discharge.CalEarly.P0Z4Ok
import Discharge.CalEarly.P0Z5Ok
import Discharge.CalEarly.P0Z6Ok
import Discharge.CalEarly.P0Z7Ok
import Discharge.CalEarly.P0Z8Ok
import Discharge.CalEarly.P0Z9Ok
import Discharge.CalEarly.P0Z10Ok
import Discharge.CalEarly.P0Z11Ok
import Discharge.CalEarly.P0Z12Ok
import Discharge.CalEarly.P0Z13Ok
import Discharge.CalEarly.P0Z14Ok
import Discharge.CalEarly.P0Z15Ok
import Discharge.CalEarly.P0Z16Ok
import Discharge.CalEarly.P0Z17Ok
import Discharge.CalEarly.P0Z18Ok
import Discharge.CalEarly.P0Z19Ok
import Discharge.CalEarly.P0Z20Ok
import Discharge.CalEarly.P0Z21Ok
import Discharge.CalEarly.P0Z22Ok
import Discharge.CalEarly.P0Z23Ok
import Discharge.CalEarly.P0Z24Ok
import Discharge.CalEarly.P0Z25Ok
import Discharge.CalEarly.P0Z26Ok
import Discharge.CalEarly.P0Z27Ok
import Discharge.CalEarly.P0Z28Ok
import Discharge.CalEarly.P0Z29Ok
import Discharge.CalEarly.P0Z30Ok
import Discharge.CalEarly.P0Z31Ok
import Discharge.CalEarly.P0Z32Ok
import Discharge.CalEarly.P0Z33Ok
import Discharge.CalEarly.P0Z34Ok

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0All

open CalLinksKernel CalSheetNumeric.Short

set_option maxRecDepth 8000
set_option maxHeartbeats 4000000

private theorem cover : Block 0 ⟨true,S⟩ ⟨false,S⟩ :=
    Block.join
        (Block.join
            (Block.join
                (Block.join
                    (Block.join (P0Z0Ok.block_ok) (P0Z1Ok.block_ok))
                    (Block.join (P0Z2Ok.block_ok) (P0Z3Ok.block_ok)))
                (Block.join
                    (Block.join (P0Z4Ok.block_ok) (P0Z5Ok.block_ok))
                    (Block.join (P0Z6Ok.block_ok) (P0Z7Ok.block_ok))))
            (Block.join
                (Block.join
                    (Block.join (P0Z8Ok.block_ok) (P0Z9Ok.block_ok))
                    (Block.join (P0Z10Ok.block_ok) (P0Z11Ok.block_ok)))
                (Block.join
                    (Block.join (P0Z12Ok.block_ok) (P0Z13Ok.block_ok))
                    (Block.join
                        (P0Z14Ok.block_ok)
                        (Block.join (P0Z15Ok.block_ok) (P0Z16Ok.block_ok))))))
        (Block.join
            (Block.join
                (Block.join
                    (Block.join (P0Z17Ok.block_ok) (P0Z18Ok.block_ok))
                    (Block.join (P0Z19Ok.block_ok) (P0Z20Ok.block_ok)))
                (Block.join
                    (Block.join (P0Z21Ok.block_ok) (P0Z22Ok.block_ok))
                    (Block.join
                        (P0Z23Ok.block_ok)
                        (Block.join (P0Z24Ok.block_ok) (P0Z25Ok.block_ok)))))
            (Block.join
                (Block.join
                    (Block.join (P0Z26Ok.block_ok) (P0Z27Ok.block_ok))
                    (Block.join (P0Z28Ok.block_ok) (P0Z29Ok.block_ok)))
                (Block.join
                    (Block.join (P0Z30Ok.block_ok) (P0Z31Ok.block_ok))
                    (Block.join
                        (P0Z32Ok.block_ok)
                        (Block.join (P0Z33Ok.block_ok) (P0Z34Ok.block_ok))))))

theorem pair_ok {θ t : ℝ} (hz : |16 * θ / 3| ≤ 1) (ht : |t| ≤ tiltLimit 0) :
        Target 0 θ t := by
    obtain ⟨a,b⟩ := abs_le.mp hz
    exact cover (by norm_num [SN.toReal,S]; exact a) (by norm_num [SN.toReal,S]; exact b) ht

end Witsenhausen.Anchor.Discharge.CalEarly.P0All
