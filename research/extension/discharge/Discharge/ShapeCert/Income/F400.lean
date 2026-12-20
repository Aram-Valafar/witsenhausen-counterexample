import Discharge.ShapeCert.Income.GN039P014Done
import Discharge.ShapeCert.Income.GN038P014Done
import Discharge.ShapeCert.Income.GN038P015Done
import Discharge.ShapeCert.Income.GN037P015Done
import Discharge.ShapeCert.Income.GN037P016Done
import Discharge.ShapeCert.Income.GN036P016Done
import Discharge.ShapeCert.Income.GN036P017Done
import Discharge.ShapeCert.Income.GN035P017Done
import Discharge.ShapeCert.Income.GN035P018Done
import Discharge.ShapeCert.Income.GN034P018Done
import Discharge.ShapeCert.Income.GN034P019Done
import Discharge.ShapeCert.Income.GN033P019Done
import Discharge.ShapeCert.Income.GN033P020Done
import Discharge.ShapeCert.Income.GN032P020Done
import Discharge.ShapeCert.Income.GN032P021Done
import Discharge.ShapeCert.Income.GN031P021Done
import Discharge.ShapeCert.Income.GN031P022Done
import Discharge.ShapeCert.Income.GN030P022Done
import Discharge.ShapeCert.Income.GN030P023Done
import Discharge.ShapeCert.Income.GN029P023Done
import Discharge.ShapeCert.Income.GN029P024Done
import Discharge.ShapeCert.Income.GN028P024Done
import Discharge.ShapeCert.Income.GN028P025Done
import Discharge.ShapeCert.Income.GN027P025Done
import Discharge.ShapeCert.Income.GN027P026Done
import Discharge.ShapeCert.Income.GN026P026Done
import Discharge.ShapeCert.Income.GN026P027Done
import Discharge.ShapeCert.Income.GN025P027Done
import Discharge.ShapeCert.Income.GN025P028Done
import Discharge.ShapeCert.Income.GN024P028Done
import Discharge.ShapeCert.Income.GN024P029Done
import Discharge.ShapeCert.Income.GN023P029Done
import Discharge.ShapeCert.Income.GN023P030Done
import Discharge.ShapeCert.Income.GN022P030Done
import Discharge.ShapeCert.Income.GN022P031Done
import Discharge.ShapeCert.Income.GN021P031Done
import Discharge.ShapeCert.Income.GN021P032Done
import Discharge.ShapeCert.Income.GN020P032Done
import Discharge.ShapeCert.Income.GN020P033Done
import Discharge.ShapeCert.Income.GN019P033Done
import Discharge.ShapeCert.Income.GN019P034Done
import Discharge.ShapeCert.Income.GN018P034Done
import Discharge.ShapeCert.Income.GN018P035Done
import Discharge.ShapeCert.Income.GN017P035Done
import Discharge.ShapeCert.Income.GN017P036Done
import Discharge.ShapeCert.Income.GN016P036Done
import Discharge.ShapeCert.Income.GN016P037Done
import Discharge.ShapeCert.Income.GN015P037Done
import Discharge.ShapeCert.Income.GN015P038Done
import Discharge.ShapeCert.Income.GN014P038Done
import Discharge.ShapeCert.Income.GN014P039Done

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.F400

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private theorem strip400N39 : RowDone Charts.extra .late₁ .central false (-39) :=
    checkedRow (-39) 14 14 (by decide +kernel)
        (Segment.one GN039P014Done.paid400)

private theorem strip400N38 : RowDone Charts.extra .late₁ .central false (-38) :=
    checkedRow (-38) 14 15 (by decide +kernel)
        (Segment.join 14
        (Segment.one GN038P014Done.paid400)
        (Segment.one GN038P015Done.paid400))

private theorem strip400N37 : RowDone Charts.extra .late₁ .central false (-37) :=
    checkedRow (-37) 15 16 (by decide +kernel)
        (Segment.join 15
        (Segment.one GN037P015Done.paid400)
        (Segment.one GN037P016Done.paid400))

private theorem strip400N36 : RowDone Charts.extra .late₁ .central false (-36) :=
    checkedRow (-36) 16 17 (by decide +kernel)
        (Segment.join 16
        (Segment.one GN036P016Done.paid400)
        (Segment.one GN036P017Done.paid400))

private theorem strip400N35 : RowDone Charts.extra .late₁ .central false (-35) :=
    checkedRow (-35) 17 18 (by decide +kernel)
        (Segment.join 17
        (Segment.one GN035P017Done.paid400)
        (Segment.one GN035P018Done.paid400))

private theorem strip400N34 : RowDone Charts.extra .late₁ .central false (-34) :=
    checkedRow (-34) 18 19 (by decide +kernel)
        (Segment.join 18
        (Segment.one GN034P018Done.paid400)
        (Segment.one GN034P019Done.paid400))

private theorem strip400N33 : RowDone Charts.extra .late₁ .central false (-33) :=
    checkedRow (-33) 19 20 (by decide +kernel)
        (Segment.join 19
        (Segment.one GN033P019Done.paid400)
        (Segment.one GN033P020Done.paid400))

private theorem strip400N32 : RowDone Charts.extra .late₁ .central false (-32) :=
    checkedRow (-32) 20 21 (by decide +kernel)
        (Segment.join 20
        (Segment.one GN032P020Done.paid400)
        (Segment.one GN032P021Done.paid400))

private theorem strip400N31 : RowDone Charts.extra .late₁ .central false (-31) :=
    checkedRow (-31) 21 22 (by decide +kernel)
        (Segment.join 21
        (Segment.one GN031P021Done.paid400)
        (Segment.one GN031P022Done.paid400))

private theorem strip400N30 : RowDone Charts.extra .late₁ .central false (-30) :=
    checkedRow (-30) 22 23 (by decide +kernel)
        (Segment.join 22
        (Segment.one GN030P022Done.paid400)
        (Segment.one GN030P023Done.paid400))

private theorem strip400N29 : RowDone Charts.extra .late₁ .central false (-29) :=
    checkedRow (-29) 23 24 (by decide +kernel)
        (Segment.join 23
        (Segment.one GN029P023Done.paid400)
        (Segment.one GN029P024Done.paid400))

private theorem strip400N28 : RowDone Charts.extra .late₁ .central false (-28) :=
    checkedRow (-28) 24 25 (by decide +kernel)
        (Segment.join 24
        (Segment.one GN028P024Done.paid400)
        (Segment.one GN028P025Done.paid400))

private theorem strip400N27 : RowDone Charts.extra .late₁ .central false (-27) :=
    checkedRow (-27) 25 26 (by decide +kernel)
        (Segment.join 25
        (Segment.one GN027P025Done.paid400)
        (Segment.one GN027P026Done.paid400))

private theorem strip400N26 : RowDone Charts.extra .late₁ .central false (-26) :=
    checkedRow (-26) 26 27 (by decide +kernel)
        (Segment.join 26
        (Segment.one GN026P026Done.paid400)
        (Segment.one GN026P027Done.paid400))

private theorem strip400N25 : RowDone Charts.extra .late₁ .central false (-25) :=
    checkedRow (-25) 27 28 (by decide +kernel)
        (Segment.join 27
        (Segment.one GN025P027Done.paid400)
        (Segment.one GN025P028Done.paid400))

private theorem strip400N24 : RowDone Charts.extra .late₁ .central false (-24) :=
    checkedRow (-24) 28 29 (by decide +kernel)
        (Segment.join 28
        (Segment.one GN024P028Done.paid400)
        (Segment.one GN024P029Done.paid400))

private theorem strip400N23 : RowDone Charts.extra .late₁ .central false (-23) :=
    checkedRow (-23) 29 30 (by decide +kernel)
        (Segment.join 29
        (Segment.one GN023P029Done.paid400)
        (Segment.one GN023P030Done.paid400))

private theorem strip400N22 : RowDone Charts.extra .late₁ .central false (-22) :=
    checkedRow (-22) 30 31 (by decide +kernel)
        (Segment.join 30
        (Segment.one GN022P030Done.paid400)
        (Segment.one GN022P031Done.paid400))

private theorem strip400N21 : RowDone Charts.extra .late₁ .central false (-21) :=
    checkedRow (-21) 31 32 (by decide +kernel)
        (Segment.join 31
        (Segment.one GN021P031Done.paid400)
        (Segment.one GN021P032Done.paid400))

private theorem strip400N20 : RowDone Charts.extra .late₁ .central false (-20) :=
    checkedRow (-20) 32 33 (by decide +kernel)
        (Segment.join 32
        (Segment.one GN020P032Done.paid400)
        (Segment.one GN020P033Done.paid400))

private theorem strip400N19 : RowDone Charts.extra .late₁ .central false (-19) :=
    checkedRow (-19) 33 34 (by decide +kernel)
        (Segment.join 33
        (Segment.one GN019P033Done.paid400)
        (Segment.one GN019P034Done.paid400))

private theorem strip400N18 : RowDone Charts.extra .late₁ .central false (-18) :=
    checkedRow (-18) 34 35 (by decide +kernel)
        (Segment.join 34
        (Segment.one GN018P034Done.paid400)
        (Segment.one GN018P035Done.paid400))

private theorem strip400N17 : RowDone Charts.extra .late₁ .central false (-17) :=
    checkedRow (-17) 35 36 (by decide +kernel)
        (Segment.join 35
        (Segment.one GN017P035Done.paid400)
        (Segment.one GN017P036Done.paid400))

private theorem strip400N16 : RowDone Charts.extra .late₁ .central false (-16) :=
    checkedRow (-16) 36 37 (by decide +kernel)
        (Segment.join 36
        (Segment.one GN016P036Done.paid400)
        (Segment.one GN016P037Done.paid400))

private theorem strip400N15 : RowDone Charts.extra .late₁ .central false (-15) :=
    checkedRow (-15) 37 38 (by decide +kernel)
        (Segment.join 37
        (Segment.one GN015P037Done.paid400)
        (Segment.one GN015P038Done.paid400))

private theorem strip400N14 : RowDone Charts.extra .late₁ .central false (-14) :=
    checkedRow (-14) 38 39 (by decide +kernel)
        (Segment.join 38
        (Segment.one GN014P038Done.paid400)
        (Segment.one GN014P039Done.paid400))

theorem frame400 : Complete Charts.extra .late₁ .central false :=
    checkedFrame (-39) (-14) (by decide +kernel)
        (Segment.join (-27)
        (Segment.join (-33)
        (Segment.join (-36)
        (Segment.join (-38)
        (Segment.join (-39)
        (Segment.one strip400N39)
        (Segment.one strip400N38))
        (Segment.join (-37)
        (Segment.one strip400N37)
        (Segment.one strip400N36)))
        (Segment.join (-34)
        (Segment.join (-35)
        (Segment.one strip400N35)
        (Segment.one strip400N34))
        (Segment.one strip400N33)))
        (Segment.join (-30)
        (Segment.join (-31)
        (Segment.join (-32)
        (Segment.one strip400N32)
        (Segment.one strip400N31))
        (Segment.one strip400N30))
        (Segment.join (-28)
        (Segment.join (-29)
        (Segment.one strip400N29)
        (Segment.one strip400N28))
        (Segment.one strip400N27))))
        (Segment.join (-20)
        (Segment.join (-23)
        (Segment.join (-25)
        (Segment.join (-26)
        (Segment.one strip400N26)
        (Segment.one strip400N25))
        (Segment.join (-24)
        (Segment.one strip400N24)
        (Segment.one strip400N23)))
        (Segment.join (-21)
        (Segment.join (-22)
        (Segment.one strip400N22)
        (Segment.one strip400N21))
        (Segment.one strip400N20)))
        (Segment.join (-17)
        (Segment.join (-18)
        (Segment.join (-19)
        (Segment.one strip400N19)
        (Segment.one strip400N18))
        (Segment.one strip400N17))
        (Segment.join (-15)
        (Segment.join (-16)
        (Segment.one strip400N16)
        (Segment.one strip400N15))
        (Segment.one strip400N14)))))

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.F400
