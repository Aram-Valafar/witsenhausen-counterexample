import Discharge.CalEarly.P3Z0Ok
import Discharge.CalEarly.P3Z1Ok
import Discharge.CalEarly.P3Z2Ok
import Discharge.CalEarly.P3Z3Ok
import Discharge.CalEarly.P3Z4Ok
import Discharge.CalEarly.P3Z5Ok
import Discharge.CalEarly.P3Z6Ok
import Discharge.CalEarly.P3Z7Ok
import Discharge.CalEarly.P3Z8Ok
import Discharge.CalEarly.P3Z9Ok
import Discharge.CalEarly.P3Z10Ok
import Discharge.CalEarly.P3Z11Ok
import Discharge.CalEarly.P3Z12Ok
import Discharge.CalEarly.P3Z13Ok
import Discharge.CalEarly.P3Z14Ok
import Discharge.CalEarly.P3Z15Ok
import Discharge.CalEarly.P3Z16Ok
import Discharge.CalEarly.P3Z17Ok
import Discharge.CalEarly.P3Z18Ok
import Discharge.CalEarly.P3Z19Ok
import Discharge.CalEarly.P3Z20Ok
import Discharge.CalEarly.P3Z21Ok
import Discharge.CalEarly.P3Z22Ok
import Discharge.CalEarly.P3Z23Ok
import Discharge.CalEarly.P3Z24Ok
import Discharge.CalEarly.P3Z25Ok
import Discharge.CalEarly.P3Z26Ok
import Discharge.CalEarly.P3Z27Ok
import Discharge.CalEarly.P3Z28Ok
import Discharge.CalEarly.P3Z29Ok
import Discharge.CalEarly.P3Z30Ok
import Discharge.CalEarly.P3Z31Ok
import Discharge.CalEarly.P3Z32Ok
import Discharge.CalEarly.P3Z33Ok
import Discharge.CalEarly.P3Z34Ok
import Discharge.CalEarly.P3Z35Ok
import Discharge.CalEarly.P3Z36Ok
import Discharge.CalEarly.P3Z37Ok
import Discharge.CalEarly.P3Z38Ok
import Discharge.CalEarly.P3Z39Ok
import Discharge.CalEarly.P3Z40Ok
import Discharge.CalEarly.P3Z41Ok
import Discharge.CalEarly.P3Z42Ok
import Discharge.CalEarly.P3Z43Ok
import Discharge.CalEarly.P3Z44Ok
import Discharge.CalEarly.P3Z45Ok
import Discharge.CalEarly.P3Z46Ok
import Discharge.CalEarly.P3Z47Ok
import Discharge.CalEarly.P3Z48Ok
import Discharge.CalEarly.P3Z49Ok
import Discharge.CalEarly.P3Z50Ok
import Discharge.CalEarly.P3Z51Ok
import Discharge.CalEarly.P3Z52Ok
import Discharge.CalEarly.P3Z53Ok
import Discharge.CalEarly.P3Z54Ok
import Discharge.CalEarly.P3Z55Ok
import Discharge.CalEarly.P3Z56Ok
import Discharge.CalEarly.P3Z57Ok
import Discharge.CalEarly.P3Z58Ok
import Discharge.CalEarly.P3Z59Ok
import Discharge.CalEarly.P3Z60Ok
import Discharge.CalEarly.P3Z61Ok
import Discharge.CalEarly.P3Z62Ok
import Discharge.CalEarly.P3Z63Ok
import Discharge.CalEarly.P3Z64Ok
import Discharge.CalEarly.P3Z65Ok
import Discharge.CalEarly.P3Z66Ok
import Discharge.CalEarly.P3Z67Ok
import Discharge.CalEarly.P3Z68Ok
import Discharge.CalEarly.P3Z69Ok
import Discharge.CalEarly.P3Z70Ok
import Discharge.CalEarly.P3Z71Ok
import Discharge.CalEarly.P3Z72Ok
import Discharge.CalEarly.P3Z73Ok
import Discharge.CalEarly.P3Z74Ok
import Discharge.CalEarly.P3Z75Ok
import Discharge.CalEarly.P3Z76Ok
import Discharge.CalEarly.P3Z77Ok
import Discharge.CalEarly.P3Z78Ok
import Discharge.CalEarly.P3Z79Ok
import Discharge.CalEarly.P3Z80Ok
import Discharge.CalEarly.P3Z81Ok
import Discharge.CalEarly.P3Z82Ok
import Discharge.CalEarly.P3Z83Ok
import Discharge.CalEarly.P3Z84Ok
import Discharge.CalEarly.P3Z85Ok
import Discharge.CalEarly.P3Z86Ok
import Discharge.CalEarly.P3Z87Ok
import Discharge.CalEarly.P3Z88Ok
import Discharge.CalEarly.P3Z89Ok
import Discharge.CalEarly.P3Z90Ok
import Discharge.CalEarly.P3Z91Ok
import Discharge.CalEarly.P3Z92Ok
import Discharge.CalEarly.P3Z93Ok
import Discharge.CalEarly.P3Z94Ok
import Discharge.CalEarly.P3Z95Ok
import Discharge.CalEarly.P3Z96Ok
import Discharge.CalEarly.P3Z97Ok
import Discharge.CalEarly.P3Z98Ok
import Discharge.CalEarly.P3Z99Ok
import Discharge.CalEarly.P3Z100Ok
import Discharge.CalEarly.P3Z101Ok
import Discharge.CalEarly.P3Z102Ok
import Discharge.CalEarly.P3Z103Ok
import Discharge.CalEarly.P3Z104Ok
import Discharge.CalEarly.P3Z105Ok
import Discharge.CalEarly.P3Z106Ok
import Discharge.CalEarly.P3Z107Ok
import Discharge.CalEarly.P3Z108Ok
import Discharge.CalEarly.P3Z109Ok
import Discharge.CalEarly.P3Z110Ok
import Discharge.CalEarly.P3Z111Ok

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3All

open CalLinksKernel CalSheetNumeric.Short

set_option maxRecDepth 8000
set_option maxHeartbeats 4000000

private theorem cover : Block 3 ⟨true,S⟩ ⟨false,S⟩ :=
    Block.join
        (Block.join
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P3Z0Ok.block_ok)
                            (Block.join (P3Z1Ok.block_ok) (P3Z2Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z3Ok.block_ok) (P3Z4Ok.block_ok))
                            (Block.join (P3Z5Ok.block_ok) (P3Z6Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P3Z7Ok.block_ok)
                            (Block.join (P3Z8Ok.block_ok) (P3Z9Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z10Ok.block_ok) (P3Z11Ok.block_ok))
                            (Block.join (P3Z12Ok.block_ok) (P3Z13Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P3Z14Ok.block_ok)
                            (Block.join (P3Z15Ok.block_ok) (P3Z16Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z17Ok.block_ok) (P3Z18Ok.block_ok))
                            (Block.join (P3Z19Ok.block_ok) (P3Z20Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P3Z21Ok.block_ok)
                            (Block.join (P3Z22Ok.block_ok) (P3Z23Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z24Ok.block_ok) (P3Z25Ok.block_ok))
                            (Block.join (P3Z26Ok.block_ok) (P3Z27Ok.block_ok))))))
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P3Z28Ok.block_ok)
                            (Block.join (P3Z29Ok.block_ok) (P3Z30Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z31Ok.block_ok) (P3Z32Ok.block_ok))
                            (Block.join (P3Z33Ok.block_ok) (P3Z34Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P3Z35Ok.block_ok)
                            (Block.join (P3Z36Ok.block_ok) (P3Z37Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z38Ok.block_ok) (P3Z39Ok.block_ok))
                            (Block.join (P3Z40Ok.block_ok) (P3Z41Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P3Z42Ok.block_ok)
                            (Block.join (P3Z43Ok.block_ok) (P3Z44Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z45Ok.block_ok) (P3Z46Ok.block_ok))
                            (Block.join (P3Z47Ok.block_ok) (P3Z48Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P3Z49Ok.block_ok)
                            (Block.join (P3Z50Ok.block_ok) (P3Z51Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z52Ok.block_ok) (P3Z53Ok.block_ok))
                            (Block.join (P3Z54Ok.block_ok) (P3Z55Ok.block_ok)))))))
        (Block.join
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P3Z56Ok.block_ok)
                            (Block.join (P3Z57Ok.block_ok) (P3Z58Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z59Ok.block_ok) (P3Z60Ok.block_ok))
                            (Block.join (P3Z61Ok.block_ok) (P3Z62Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P3Z63Ok.block_ok)
                            (Block.join (P3Z64Ok.block_ok) (P3Z65Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z66Ok.block_ok) (P3Z67Ok.block_ok))
                            (Block.join (P3Z68Ok.block_ok) (P3Z69Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P3Z70Ok.block_ok)
                            (Block.join (P3Z71Ok.block_ok) (P3Z72Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z73Ok.block_ok) (P3Z74Ok.block_ok))
                            (Block.join (P3Z75Ok.block_ok) (P3Z76Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P3Z77Ok.block_ok)
                            (Block.join (P3Z78Ok.block_ok) (P3Z79Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z80Ok.block_ok) (P3Z81Ok.block_ok))
                            (Block.join (P3Z82Ok.block_ok) (P3Z83Ok.block_ok))))))
            (Block.join
                (Block.join
                    (Block.join
                        (Block.join
                            (P3Z84Ok.block_ok)
                            (Block.join (P3Z85Ok.block_ok) (P3Z86Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z87Ok.block_ok) (P3Z88Ok.block_ok))
                            (Block.join (P3Z89Ok.block_ok) (P3Z90Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P3Z91Ok.block_ok)
                            (Block.join (P3Z92Ok.block_ok) (P3Z93Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z94Ok.block_ok) (P3Z95Ok.block_ok))
                            (Block.join (P3Z96Ok.block_ok) (P3Z97Ok.block_ok)))))
                (Block.join
                    (Block.join
                        (Block.join
                            (P3Z98Ok.block_ok)
                            (Block.join (P3Z99Ok.block_ok) (P3Z100Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z101Ok.block_ok) (P3Z102Ok.block_ok))
                            (Block.join (P3Z103Ok.block_ok) (P3Z104Ok.block_ok))))
                    (Block.join
                        (Block.join
                            (P3Z105Ok.block_ok)
                            (Block.join (P3Z106Ok.block_ok) (P3Z107Ok.block_ok)))
                        (Block.join
                            (Block.join (P3Z108Ok.block_ok) (P3Z109Ok.block_ok))
                            (Block.join (P3Z110Ok.block_ok) (P3Z111Ok.block_ok)))))))

theorem pair_ok {θ t : ℝ} (hz : |16 * θ / 3| ≤ 1) (ht : |t| ≤ tiltLimit 3) :
        Target 3 θ t := by
    obtain ⟨a,b⟩ := abs_le.mp hz
    exact cover (by norm_num [SN.toReal,S]; exact a) (by norm_num [SN.toReal,S]; exact b) ht

end Witsenhausen.Anchor.Discharge.CalEarly.P3All
