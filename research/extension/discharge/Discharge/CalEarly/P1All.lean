import Discharge.CalEarly.P1Z0Ok
import Discharge.CalEarly.P1Z1Ok
import Discharge.CalEarly.P1Z2Ok
import Discharge.CalEarly.P1Z3Ok
import Discharge.CalEarly.P1Z4Ok
import Discharge.CalEarly.P1Z5Ok
import Discharge.CalEarly.P1Z6Ok
import Discharge.CalEarly.P1Z7Ok
import Discharge.CalEarly.P1Z8Ok
import Discharge.CalEarly.P1Z9Ok
import Discharge.CalEarly.P1Z10Ok
import Discharge.CalEarly.P1Z11Ok
import Discharge.CalEarly.P1Z12Ok
import Discharge.CalEarly.P1Z13Ok
import Discharge.CalEarly.P1Z14Ok
import Discharge.CalEarly.P1Z15Ok
import Discharge.CalEarly.P1Z16Ok
import Discharge.CalEarly.P1Z17Ok
import Discharge.CalEarly.P1Z18Ok
import Discharge.CalEarly.P1Z19Ok
import Discharge.CalEarly.P1Z20Ok
import Discharge.CalEarly.P1Z21Ok
import Discharge.CalEarly.P1Z22Ok
import Discharge.CalEarly.P1Z23Ok
import Discharge.CalEarly.P1Z24Ok
import Discharge.CalEarly.P1Z25Ok
import Discharge.CalEarly.P1Z26Ok
import Discharge.CalEarly.P1Z27Ok
import Discharge.CalEarly.P1Z28Ok
import Discharge.CalEarly.P1Z29Ok
import Discharge.CalEarly.P1Z30Ok
import Discharge.CalEarly.P1Z31Ok
import Discharge.CalEarly.P1Z32Ok
import Discharge.CalEarly.P1Z33Ok
import Discharge.CalEarly.P1Z34Ok
import Discharge.CalEarly.P1Z35Ok
import Discharge.CalEarly.P1Z36Ok
import Discharge.CalEarly.P1Z37Ok
import Discharge.CalEarly.P1Z38Ok
import Discharge.CalEarly.P1Z39Ok
import Discharge.CalEarly.P1Z40Ok
import Discharge.CalEarly.P1Z41Ok
import Discharge.CalEarly.P1Z42Ok
import Discharge.CalEarly.P1Z43Ok
import Discharge.CalEarly.P1Z44Ok
import Discharge.CalEarly.P1Z45Ok
import Discharge.CalEarly.P1Z46Ok
import Discharge.CalEarly.P1Z47Ok
import Discharge.CalEarly.P1Z48Ok
import Discharge.CalEarly.P1Z49Ok
import Discharge.CalEarly.P1Z50Ok
import Discharge.CalEarly.P1Z51Ok
import Discharge.CalEarly.P1Z52Ok
import Discharge.CalEarly.P1Z53Ok
import Discharge.CalEarly.P1Z54Ok
import Discharge.CalEarly.P1Z55Ok
import Discharge.CalEarly.P1Z56Ok
import Discharge.CalEarly.P1Z57Ok
import Discharge.CalEarly.P1Z58Ok
import Discharge.CalEarly.P1Z59Ok
import Discharge.CalEarly.P1Z60Ok
import Discharge.CalEarly.P1Z61Ok
import Discharge.CalEarly.P1Z62Ok
import Discharge.CalEarly.P1Z63Ok
import Discharge.CalEarly.P1Z64Ok
import Discharge.CalEarly.P1Z65Ok
import Discharge.CalEarly.P1Z66Ok
import Discharge.CalEarly.P1Z67Ok
import Discharge.CalEarly.P1Z68Ok
import Discharge.CalEarly.P1Z69Ok
import Discharge.CalEarly.P1Z70Ok
import Discharge.CalEarly.P1Z71Ok
import Discharge.CalEarly.P1Z72Ok
import Discharge.CalEarly.P1Z73Ok
import Discharge.CalEarly.P1Z74Ok
import Discharge.CalEarly.P1Z75Ok
import Discharge.CalEarly.P1Z76Ok
import Discharge.CalEarly.P1Z77Ok
import Discharge.CalEarly.P1Z78Ok
import Discharge.CalEarly.P1Z79Ok
import Discharge.CalEarly.P1Z80Ok
import Discharge.CalEarly.P1Z81Ok
import Discharge.CalEarly.P1Z82Ok
import Discharge.CalEarly.P1Z83Ok
import Discharge.CalEarly.P1Z84Ok
import Discharge.CalEarly.P1Z85Ok
import Discharge.CalEarly.P1Z86Ok
import Discharge.CalEarly.P1Z87Ok
import Discharge.CalEarly.P1Z88Ok
import Discharge.CalEarly.P1Z89Ok
import Discharge.CalEarly.P1Z90Ok
import Discharge.CalEarly.P1Z91Ok
import Discharge.CalEarly.P1Z92Ok
import Discharge.CalEarly.P1Z93Ok
import Discharge.CalEarly.P1Z94Ok
import Discharge.CalEarly.P1Z95Ok
import Discharge.CalEarly.P1Z96Ok
import Discharge.CalEarly.P1Z97Ok
import Discharge.CalEarly.P1Z98Ok

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1All

open CalLinksKernel CalSheetNumeric.Short

set_option maxRecDepth 8000
set_option maxHeartbeats 4000000

private theorem cover : Block 1 ⟨true,S⟩ ⟨false,S⟩ :=
    Block.join
        (Block.join
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P1Z0Ok.block_ok)
                            (Block.join (P1Z1Ok.block_ok) (P1Z2Ok.block_ok)))
                        (Block.join
                            (P1Z3Ok.block_ok)
                            (Block.join (P1Z4Ok.block_ok) (P1Z5Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P1Z6Ok.block_ok)
                            (Block.join (P1Z7Ok.block_ok) (P1Z8Ok.block_ok)))
                        (Block.join
                            (P1Z9Ok.block_ok)
                            (Block.join (P1Z10Ok.block_ok) (P1Z11Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P1Z12Ok.block_ok)
                            (Block.join (P1Z13Ok.block_ok) (P1Z14Ok.block_ok)))
                        (Block.join
                            (P1Z15Ok.block_ok)
                            (Block.join (P1Z16Ok.block_ok) (P1Z17Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P1Z18Ok.block_ok)
                            (Block.join (P1Z19Ok.block_ok) (P1Z20Ok.block_ok)))
                        (Block.join
                            (P1Z21Ok.block_ok)
                            (Block.join (P1Z22Ok.block_ok) (P1Z23Ok.block_ok))))))
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P1Z24Ok.block_ok)
                            (Block.join (P1Z25Ok.block_ok) (P1Z26Ok.block_ok)))
                        (Block.join
                            (P1Z27Ok.block_ok)
                            (Block.join (P1Z28Ok.block_ok) (P1Z29Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P1Z30Ok.block_ok)
                            (Block.join (P1Z31Ok.block_ok) (P1Z32Ok.block_ok)))
                        (Block.join
                            (P1Z33Ok.block_ok)
                            (Block.join (P1Z34Ok.block_ok) (P1Z35Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P1Z36Ok.block_ok)
                            (Block.join (P1Z37Ok.block_ok) (P1Z38Ok.block_ok)))
                        (Block.join
                            (P1Z39Ok.block_ok)
                            (Block.join (P1Z40Ok.block_ok) (P1Z41Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P1Z42Ok.block_ok)
                            (Block.join (P1Z43Ok.block_ok) (P1Z44Ok.block_ok)))
                        (Block.join
                            (Block.join (P1Z45Ok.block_ok) (P1Z46Ok.block_ok))
                            (Block.join (P1Z47Ok.block_ok) (P1Z48Ok.block_ok)))))))
        (Block.join
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P1Z49Ok.block_ok)
                            (Block.join (P1Z50Ok.block_ok) (P1Z51Ok.block_ok)))
                        (Block.join
                            (P1Z52Ok.block_ok)
                            (Block.join (P1Z53Ok.block_ok) (P1Z54Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P1Z55Ok.block_ok)
                            (Block.join (P1Z56Ok.block_ok) (P1Z57Ok.block_ok)))
                        (Block.join
                            (P1Z58Ok.block_ok)
                            (Block.join (P1Z59Ok.block_ok) (P1Z60Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P1Z61Ok.block_ok)
                            (Block.join (P1Z62Ok.block_ok) (P1Z63Ok.block_ok)))
                        (Block.join
                            (P1Z64Ok.block_ok)
                            (Block.join (P1Z65Ok.block_ok) (P1Z66Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P1Z67Ok.block_ok)
                            (Block.join (P1Z68Ok.block_ok) (P1Z69Ok.block_ok)))
                        (Block.join
                            (Block.join (P1Z70Ok.block_ok) (P1Z71Ok.block_ok))
                            (Block.join (P1Z72Ok.block_ok) (P1Z73Ok.block_ok))))))
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P1Z74Ok.block_ok)
                            (Block.join (P1Z75Ok.block_ok) (P1Z76Ok.block_ok)))
                        (Block.join
                            (P1Z77Ok.block_ok)
                            (Block.join (P1Z78Ok.block_ok) (P1Z79Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P1Z80Ok.block_ok)
                            (Block.join (P1Z81Ok.block_ok) (P1Z82Ok.block_ok)))
                        (Block.join
                            (P1Z83Ok.block_ok)
                            (Block.join (P1Z84Ok.block_ok) (P1Z85Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P1Z86Ok.block_ok)
                            (Block.join (P1Z87Ok.block_ok) (P1Z88Ok.block_ok)))
                        (Block.join
                            (P1Z89Ok.block_ok)
                            (Block.join (P1Z90Ok.block_ok) (P1Z91Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P1Z92Ok.block_ok)
                            (Block.join (P1Z93Ok.block_ok) (P1Z94Ok.block_ok)))
                        (Block.join
                            (Block.join (P1Z95Ok.block_ok) (P1Z96Ok.block_ok))
                            (Block.join (P1Z97Ok.block_ok) (P1Z98Ok.block_ok)))))))

theorem pair_ok {θ t : ℝ} (hz : |16 * θ / 3| ≤ 1) (ht : |t| ≤ tiltLimit 1) :
        Target 1 θ t := by
    obtain ⟨a,b⟩ := abs_le.mp hz
    exact cover (by norm_num [SN.toReal,S]; exact a) (by norm_num [SN.toReal,S]; exact b) ht

end Witsenhausen.Anchor.Discharge.CalEarly.P1All
