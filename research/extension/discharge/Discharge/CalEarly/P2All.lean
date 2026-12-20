import Discharge.CalEarly.P2Z0Ok
import Discharge.CalEarly.P2Z1Ok
import Discharge.CalEarly.P2Z2Ok
import Discharge.CalEarly.P2Z3Ok
import Discharge.CalEarly.P2Z4Ok
import Discharge.CalEarly.P2Z5Ok
import Discharge.CalEarly.P2Z6Ok
import Discharge.CalEarly.P2Z7Ok
import Discharge.CalEarly.P2Z8Ok
import Discharge.CalEarly.P2Z9Ok
import Discharge.CalEarly.P2Z10Ok
import Discharge.CalEarly.P2Z11Ok
import Discharge.CalEarly.P2Z12Ok
import Discharge.CalEarly.P2Z13Ok
import Discharge.CalEarly.P2Z14Ok
import Discharge.CalEarly.P2Z15Ok
import Discharge.CalEarly.P2Z16Ok
import Discharge.CalEarly.P2Z17Ok
import Discharge.CalEarly.P2Z18Ok
import Discharge.CalEarly.P2Z19Ok
import Discharge.CalEarly.P2Z20Ok
import Discharge.CalEarly.P2Z21Ok
import Discharge.CalEarly.P2Z22Ok
import Discharge.CalEarly.P2Z23Ok
import Discharge.CalEarly.P2Z24Ok
import Discharge.CalEarly.P2Z25Ok
import Discharge.CalEarly.P2Z26Ok
import Discharge.CalEarly.P2Z27Ok
import Discharge.CalEarly.P2Z28Ok
import Discharge.CalEarly.P2Z29Ok
import Discharge.CalEarly.P2Z30Ok
import Discharge.CalEarly.P2Z31Ok
import Discharge.CalEarly.P2Z32Ok
import Discharge.CalEarly.P2Z33Ok
import Discharge.CalEarly.P2Z34Ok
import Discharge.CalEarly.P2Z35Ok
import Discharge.CalEarly.P2Z36Ok
import Discharge.CalEarly.P2Z37Ok
import Discharge.CalEarly.P2Z38Ok
import Discharge.CalEarly.P2Z39Ok
import Discharge.CalEarly.P2Z40Ok
import Discharge.CalEarly.P2Z41Ok
import Discharge.CalEarly.P2Z42Ok
import Discharge.CalEarly.P2Z43Ok
import Discharge.CalEarly.P2Z44Ok
import Discharge.CalEarly.P2Z45Ok
import Discharge.CalEarly.P2Z46Ok
import Discharge.CalEarly.P2Z47Ok
import Discharge.CalEarly.P2Z48Ok
import Discharge.CalEarly.P2Z49Ok
import Discharge.CalEarly.P2Z50Ok
import Discharge.CalEarly.P2Z51Ok
import Discharge.CalEarly.P2Z52Ok
import Discharge.CalEarly.P2Z53Ok
import Discharge.CalEarly.P2Z54Ok
import Discharge.CalEarly.P2Z55Ok
import Discharge.CalEarly.P2Z56Ok
import Discharge.CalEarly.P2Z57Ok
import Discharge.CalEarly.P2Z58Ok
import Discharge.CalEarly.P2Z59Ok
import Discharge.CalEarly.P2Z60Ok
import Discharge.CalEarly.P2Z61Ok
import Discharge.CalEarly.P2Z62Ok
import Discharge.CalEarly.P2Z63Ok
import Discharge.CalEarly.P2Z64Ok
import Discharge.CalEarly.P2Z65Ok
import Discharge.CalEarly.P2Z66Ok
import Discharge.CalEarly.P2Z67Ok
import Discharge.CalEarly.P2Z68Ok
import Discharge.CalEarly.P2Z69Ok
import Discharge.CalEarly.P2Z70Ok
import Discharge.CalEarly.P2Z71Ok
import Discharge.CalEarly.P2Z72Ok
import Discharge.CalEarly.P2Z73Ok
import Discharge.CalEarly.P2Z74Ok
import Discharge.CalEarly.P2Z75Ok
import Discharge.CalEarly.P2Z76Ok
import Discharge.CalEarly.P2Z77Ok
import Discharge.CalEarly.P2Z78Ok
import Discharge.CalEarly.P2Z79Ok
import Discharge.CalEarly.P2Z80Ok
import Discharge.CalEarly.P2Z81Ok
import Discharge.CalEarly.P2Z82Ok
import Discharge.CalEarly.P2Z83Ok
import Discharge.CalEarly.P2Z84Ok
import Discharge.CalEarly.P2Z85Ok
import Discharge.CalEarly.P2Z86Ok
import Discharge.CalEarly.P2Z87Ok
import Discharge.CalEarly.P2Z88Ok
import Discharge.CalEarly.P2Z89Ok
import Discharge.CalEarly.P2Z90Ok
import Discharge.CalEarly.P2Z91Ok
import Discharge.CalEarly.P2Z92Ok
import Discharge.CalEarly.P2Z93Ok
import Discharge.CalEarly.P2Z94Ok
import Discharge.CalEarly.P2Z95Ok
import Discharge.CalEarly.P2Z96Ok
import Discharge.CalEarly.P2Z97Ok
import Discharge.CalEarly.P2Z98Ok
import Discharge.CalEarly.P2Z99Ok
import Discharge.CalEarly.P2Z100Ok
import Discharge.CalEarly.P2Z101Ok
import Discharge.CalEarly.P2Z102Ok
import Discharge.CalEarly.P2Z103Ok

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2All

open CalLinksKernel CalSheetNumeric.Short

set_option maxRecDepth 8000
set_option maxHeartbeats 4000000

private theorem cover : Block 2 ⟨true,S⟩ ⟨false,S⟩ :=
    Block.join
        (Block.join
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P2Z0Ok.block_ok)
                            (Block.join (P2Z1Ok.block_ok) (P2Z2Ok.block_ok)))
                        (Block.join
                            (P2Z3Ok.block_ok)
                            (Block.join (P2Z4Ok.block_ok) (P2Z5Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P2Z6Ok.block_ok)
                            (Block.join (P2Z7Ok.block_ok) (P2Z8Ok.block_ok)))
                        (Block.join
                            (Block.join (P2Z9Ok.block_ok) (P2Z10Ok.block_ok))
                            (Block.join (P2Z11Ok.block_ok) (P2Z12Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P2Z13Ok.block_ok)
                            (Block.join (P2Z14Ok.block_ok) (P2Z15Ok.block_ok)))
                        (Block.join
                            (P2Z16Ok.block_ok)
                            (Block.join (P2Z17Ok.block_ok) (P2Z18Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P2Z19Ok.block_ok)
                            (Block.join (P2Z20Ok.block_ok) (P2Z21Ok.block_ok)))
                        (Block.join
                            (Block.join (P2Z22Ok.block_ok) (P2Z23Ok.block_ok))
                            (Block.join (P2Z24Ok.block_ok) (P2Z25Ok.block_ok))))))
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P2Z26Ok.block_ok)
                            (Block.join (P2Z27Ok.block_ok) (P2Z28Ok.block_ok)))
                        (Block.join
                            (P2Z29Ok.block_ok)
                            (Block.join (P2Z30Ok.block_ok) (P2Z31Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P2Z32Ok.block_ok)
                            (Block.join (P2Z33Ok.block_ok) (P2Z34Ok.block_ok)))
                        (Block.join
                            (Block.join (P2Z35Ok.block_ok) (P2Z36Ok.block_ok))
                            (Block.join (P2Z37Ok.block_ok) (P2Z38Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P2Z39Ok.block_ok)
                            (Block.join (P2Z40Ok.block_ok) (P2Z41Ok.block_ok)))
                        (Block.join
                            (P2Z42Ok.block_ok)
                            (Block.join (P2Z43Ok.block_ok) (P2Z44Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P2Z45Ok.block_ok)
                            (Block.join (P2Z46Ok.block_ok) (P2Z47Ok.block_ok)))
                        (Block.join
                            (Block.join (P2Z48Ok.block_ok) (P2Z49Ok.block_ok))
                            (Block.join (P2Z50Ok.block_ok) (P2Z51Ok.block_ok)))))))
        (Block.join
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P2Z52Ok.block_ok)
                            (Block.join (P2Z53Ok.block_ok) (P2Z54Ok.block_ok)))
                        (Block.join
                            (P2Z55Ok.block_ok)
                            (Block.join (P2Z56Ok.block_ok) (P2Z57Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P2Z58Ok.block_ok)
                            (Block.join (P2Z59Ok.block_ok) (P2Z60Ok.block_ok)))
                        (Block.join
                            (Block.join (P2Z61Ok.block_ok) (P2Z62Ok.block_ok))
                            (Block.join (P2Z63Ok.block_ok) (P2Z64Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P2Z65Ok.block_ok)
                            (Block.join (P2Z66Ok.block_ok) (P2Z67Ok.block_ok)))
                        (Block.join
                            (P2Z68Ok.block_ok)
                            (Block.join (P2Z69Ok.block_ok) (P2Z70Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P2Z71Ok.block_ok)
                            (Block.join (P2Z72Ok.block_ok) (P2Z73Ok.block_ok)))
                        (Block.join
                            (Block.join (P2Z74Ok.block_ok) (P2Z75Ok.block_ok))
                            (Block.join (P2Z76Ok.block_ok) (P2Z77Ok.block_ok))))))
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P2Z78Ok.block_ok)
                            (Block.join (P2Z79Ok.block_ok) (P2Z80Ok.block_ok)))
                        (Block.join
                            (P2Z81Ok.block_ok)
                            (Block.join (P2Z82Ok.block_ok) (P2Z83Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P2Z84Ok.block_ok)
                            (Block.join (P2Z85Ok.block_ok) (P2Z86Ok.block_ok)))
                        (Block.join
                            (Block.join (P2Z87Ok.block_ok) (P2Z88Ok.block_ok))
                            (Block.join (P2Z89Ok.block_ok) (P2Z90Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P2Z91Ok.block_ok)
                            (Block.join (P2Z92Ok.block_ok) (P2Z93Ok.block_ok)))
                        (Block.join
                            (P2Z94Ok.block_ok)
                            (Block.join (P2Z95Ok.block_ok) (P2Z96Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P2Z97Ok.block_ok)
                            (Block.join (P2Z98Ok.block_ok) (P2Z99Ok.block_ok)))
                        (Block.join
                            (Block.join (P2Z100Ok.block_ok) (P2Z101Ok.block_ok))
                            (Block.join (P2Z102Ok.block_ok) (P2Z103Ok.block_ok)))))))

theorem pair_ok {θ t : ℝ} (hz : |16 * θ / 3| ≤ 1) (ht : |t| ≤ tiltLimit 2) :
        Target 2 θ t := by
    obtain ⟨a,b⟩ := abs_le.mp hz
    exact cover (by norm_num [SN.toReal,S]; exact a) (by norm_num [SN.toReal,S]; exact b) ht

end Witsenhausen.Anchor.Discharge.CalEarly.P2All
